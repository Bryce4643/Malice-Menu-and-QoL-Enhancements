// ============================================================================
//  Weapons
//  Weapons: giving them, aiming, explosions, weapon mods, thrown weapons and
//  gun effects.
//
//  In this file:
//    Giving Weapons                               6
//    Weapon Info                                  22
//    Aiming And Targets                           11
//    Explosions And Impacts                       10
//    Weapon Mods                                  19
//    Thrown Weapons                               9
//    Gun Effects                                  10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Giving Weapons
// ============================================================================

// Runs weapon carry limits, removal, storage and restore. Careful: this C does not know where the original gets
// edx, r8, r9, rcx from; the ELF uses the exact code.
int64 update_weapon_inventory_options() {
    Vec128 vector_1, vector_2, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_29, vector_31;
    Vec128 vector_32;
    double amount_1, amount_22;
    int64 value_1, player_inventory, player_inventory_2, i, game_global_pointer, j, result, player_inventory_3, value_7, value_12, value_13,
        value_14, player_inventory_4, current_weapon_inventory_list;
    int64 player_inventory_5, value_15, k, value_20, value_21, value_23, value_25, value_26, value_27, value_28, value_30, entity,
        current_held_weapon_action_handle, value_36;
    int64 entity_2, current_weapon_shared_block, value_39, ii, entity_4, current_weapon_shared_block_2, current_weapon_shared_block_3,
        current_weapon_shared_block_4, value_44, typed_pool_entry, value_45, value_50, value_51, value_52;
    int64 value_54, value_55, mm, n, value_57, game_global_pointer_2, game_global_pointer_3, value_60, explosion, value_61, value_67,
        value_70, value_72, value_73;
    int64 value_76, typed_pool_entry_3, value_86, current_weapon_shared_block_5, kk, value_88, value_89, value_90, nn, value_91, i1,
        value_94, value_95, i2;
    int64 value_96, i4, value_102, i7, entity_5, i5, i3, value_103, i8, entity_6, i6, value_105, value_106, value_107;
    int64 value_108, value_110, value_111;
    int is_valid, value_2, value_3, value_4, value_5, weapon_index, value_6, value_8, value_9, is_valid_2, value_11, weapon_index_2,
        value_17, value_18;
    int item_hash, weapon_index_3, value_22, value_24, value_29, value_32, value_38, value_48, value_49, value_53, cast_ray_2, value_59,
        item_table_index, value_62;
    int value_68, entity_health, value_77, current_menu_frame_counter, value_78, value_82, value_83, value_85, value_92, value_93, value_99,
        value_100, value_101, entity_proofs;
    int value_104;
    uint32 value_10;
    int32 value_16, value_37, value_41, value_47, value_56, value_74;
    uint32 value_19, value_31, value_33, value_43, value_46, vehicle_seat_occupant, value_66, value_69, value_71, value_79, value_80,
        value_81, value_84;
    uint64 m, value_42, ped_2, value_64, value_65, jj, value_98, value_109;
    char value_34, value_35, is_ped_ragdoll, value_40, is_ped_ragdoll_2, value_97, is_ped_shooting, entity_can_be_damaged;
    Vec128 vector_3;
    int128 wide_1, current_pressed_pad_buttons, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, model_hash_3;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_23, amount_24, amount_25, amount_26;
    int is_entity_in_vehicle_2, is_known_vehicle_model_2;
    bool value_58, value_63, value_75, value_87;
    Vec256 vector_28, vector_30;
    const char *text;
    uint8 *text_2;
    uint8 *utf8_string;
    uint8 *append_number_2;
    uint8 *text_3;
    uint32 *pointer_1;
    uint8 *text_4;
    uint8 *utf8_string_2;
    uint8 *append_number_3;
    uint8 *text_5;
    uint32 *current_weapon_inventory_list_2;
    int *current_weapon_inventory_list_3;
    uint8 *entity_3;
    int128 *pointer_2;
    char *text_6;
    uint8 *text_7;
    int128 *pointer_3;
    uint32 *pointer_4;
    uint8 *typed_pool_entry_2;
    char *text_1;
    Vec128 *pointer_5;
    uint16 *pointer_6;
    Vec256 *current_protected_ped_list;
    uint64 *pointer_7;
    const char *text_8;
    uint64 buffer_1[782];
    uint64 buffer_2[2];
    float buffer_3[3];
    float model_hash[3];
    uint8 buffer_4[56];
    float model_hash_2[3];
    int64 buffer_5[2];
    float entity_7[3];
    uint8 *entity_8;
    int128 buffer_6[2];
    uint8 *game_global_pointer_4;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_50 = 0;
    value_51 = 0;
    value_52 = 0;
    value_53 = 0;
    amount_1 = 0.0;
    memset(&vector_28, 0, sizeof(vector_28));
    value_1 = weapons_long_2f17c0;
    if (weapons_int_2f17b8 != 0 || weapons_long_2f17c0 != 0) {
        if (weapons_int_2f17b8) {
            player_inventory = get_player_inventory();
            value_1 = weapons_long_2f17c0;
            player_inventory_2 = player_inventory;
        } else {
            player_inventory_2 = 0;
        }
        if (value_1 && value_1 != player_inventory_2) {
            is_valid = is_valid_pointer(value_1);
            text = "changed by the game: left";
            if (is_valid && AT(uint32, value_1, 964) == 64 && AT(uint32, value_1, 968) == 64) {
                text = "restored";
                AT(uint64, value_1, 964) = weapons_long_2f17c8;
            }
            write_log_line("weap carry: inv %x limits %s", value_1, text);
            weapons_long_2f17c0 = 0;
        }
        if (player_inventory_2) {
            for (i = 964; i != 972; i += 4) {
                value_2 = AT(uint32, player_inventory_2, i);
                if (value_2 != 64) {
                    *(uint32 *)((char *)&weapons_long_2f17c0 + i - 956) = value_2;
                    AT(uint32, player_inventory_2, i) = 64;
                    weapons_long_2f17c0 = player_inventory_2;
                    write_log_line("weap carry: inv %x +%x %d -> max", player_inventory_2, i, value_2);
                }
            }
        }
    }
    if (weapon_protection_request || (value_3 = HIGH32(weapon_effect_switch_pair), game_global_pointer = 1,
                                      (uint32)weapon_effect_switch_pair != 0 && HIGH32(weapon_effect_switch_pair) == 0)) {
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        value_3 = HIGH32(weapon_effect_switch_pair);
    }
    (*(uint64 *)0x9200000E78) = game_global_pointer;
    (*(uint64 *)0x9200000E70) = (weapon_protection_request | value_3) != 0;
    for (j = 0; j != 12; j += 4) {
        if ((uint32)weapon_effect_switch_pair)
            value_4 = *(uint32 *)((char *)&weapons_data_2c9000 + j);
        else
            value_4 = (j == 0 && HIGH32(weapon_effect_switch_pair) != 0) << 9;
        AT(uint32, j, 0x9200000E64LL) = value_4 | *(uint32 *)((char *)&data_2f1718 + j);
        if (j != 8)
            AT(uint32, j, 0x9200000E80LL) = value_4;
    }
    (*(uint64 *)0x9200000E74) = weapon_effect_switch_pair != 0;
    if (weapons_int_2f17d8 || held_weapon_action_handle || weapons_int_2f1808 || is_weapon_test_blocked || storm_job_mode == 1 ||
        *(uint32 *)weapon_shared_block || weapons_int_2f1818 || weapons_int_2f181c || weapons_int_2f1820 | is_blast_protection_requested ||
        weapons_int_2f1850 | weapons_int_2f185c || (uint32)weapon_effect_switch_pair || weapon_protection_request || weapons_int_2e0860 ||
        int_2e0bd0[0] || int_2f17a4 | weapons_int_2f1920 || int_2f17ac | weapons_int_2f1938 || data_2cec50 ||
        (result = weapon_inventory_list, AT(uint32, weapon_inventory_list, 4)) || *(uint32 *)weapon_inventory_list) {
        result = get_player_position(&model_hash_3, &value_109);
        if ((uint32)result) {
            game_global_pointer_4 = (uint8 *)read_game_global_pointer(GAME_E0DBCB0);
            get_ped_vehicle(&model_hash_3, buffer_2);
            call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_28);
            entity_8 = (uint8 *)get_entity_from_handle(buffer_2);
            *(uint64 *)entity_7 = get_entity_from_handle(&vector_28);
            if (int_2f17a4) {
                value_5 = int_2f17a8;
                weapon_index = find_weapon_index(int_2f17a8);
                memset((Vec256 *)&weapons_int_2f1920, 0, 0x14u);
                value_6 = int_2f17a4;
                weapons_int_2f1920 = int_2f17a4;
                if ((uint32)(weapon_index - 64) >= 0x28)
                    value_5 = 0;
                weapon_give_step_at = menu_frame_counter - 4;
                if (weapon_index < 0)
                    value_5 = 0;
                weapons_int_2f1930 = value_5;
                int_2f17a4 = 0;
                int_2f17a8 = 0;
            } else {
                value_6 = weapons_int_2f1920;
            }
            if (value_6 && (uint32)(menu_frame_counter - weapon_give_step_at) >= 4) {
                player_inventory_3 = get_player_inventory();
                if (player_inventory_3) {
                    value_7 = AT(uint64, player_inventory_3, 952);
                    value_8 = AT(uint32, player_inventory_3, 8);
                    value_9 = AT(uint32, player_inventory_3, 948);
                } else {
                    value_8 = 0;
                    value_7 = 0;
                    value_9 = 0;
                }
                is_valid_2 = is_valid_pointer(value_7);
                value_10 = weapons_int_2f1930;
                if (is_valid_2) {
                    value_11 = 1024;
                    value_12 = weapons_int_2f1924;
                    vector_29.m128_i32[0] = value_9;
                    vector_32.m128_i32[0] = weapons_int_2f1930;
                    if (value_9 < 1024)
                        value_11 = value_9;
                    value_13 = value_11;
                    while (1) {
                        while (1) {
                            while (1) {
                                if (value_12++ >= value_13) {
                                    value_9 = vector_29.m128_i32[0];
                                    value_10 = vector_32.m128_i32[0];
                                    goto LABEL_70;
                                }
                                weapons_int_2f1924 = value_12;
                                value_14 = *(uint64 *)(value_7 + 8 * value_12 - 8);
                                if ((uint32)is_valid_pointer(value_14)) {
                                    if (AT(uint64, value_14, 72) == GAME_A7685F0 && AT(uint32, value_14, 88) == value_8 &&
                                        AT(uint32, value_14, 92) == value_8) {
                                        vector_31.m128_i32[0] = get_item_hash(value_14);
                                        weapon_index_2 = find_weapon_index(vector_31.m128_i32[0]);
                                        if (weapon_index_2 >= 0 && (uint32)(weapon_index_2 - 104) >= 7)
                                            break;
                                    }
                                }
                            }
                            if ((uint32)(weapon_index_2 - 64) <= 0x27)
                                break;
                            if (AT(uint32, value_14, 80) == -1)
                                goto LABEL_457;
                        }
                        if (vector_32.m128_i32[0] && vector_31.m128_i32[0] != vector_32.m128_i32[0])
                            break;
                        weapons_int_2f1930 = vector_31.m128_i32[0];
                        vector_32.m128_i32[0] = vector_31.m128_i32[0];
                    }
                LABEL_457:
                    weapons_moved_count += move_item_to_slot(value_14, value_8, 0, -1);
                    weapon_give_step_at = menu_frame_counter;
                } else {
                LABEL_70:
                    write_log_line("weap put back: %d of %d items (kept %x)", (uint32)weapons_moved_count, (uint32)value_9, value_10, 0.0);
                    if (weapons_int_2f1920 == 1 || weapons_moved_count) {
                        text_2 = translate_text("Put back in storage: ");
                        utf8_string = copy_utf8_string(&weapon_message_text, &weapons_data_2f19c4, text_2);
                        append_number_2 = append_number(utf8_string, weapons_moved_count);
                        text_3 = translate_text(" weapons");
                        copy_utf8_string(append_number_2, &weapon_name_text, text_3);
                        set_game_text_translated(&weapon_message_text);
                        if (weapons_moved_count || weapons_int_2f1920 != 1)
                            play_ui_sound(3);
                        else
                            show_refusal_message(&weapon_message_text);
                    }
                    weapons_int_2f1920 = 0;
                }
            }
            player_inventory_4 = get_player_inventory();
            player_inventory_5 = player_inventory_4;
            if (player_inventory_4) {
                value_15 = AT(uint64, player_inventory_4, 952);
                value_16 = AT(uint32, player_inventory_4, 8);
            } else {
                value_15 = 0;
                value_16 = 0;
            }
            if (int_2f17ac) {
                amount_1 = *(double *)&model_hash_3;
                *(uint128 *)buffer_4 = model_hash_3;
                *(Vec256 *)&buffer_4[16] = block_244b40;
                *(uint64 *)&buffer_4[48] = 1;
                value_107 = 0;
                int_2f17ac = 0;
                memset((Vec256 *)&weapons_int_2f1938, 0, 0x28u);
                weapons_int_2f1938 = 1;
                weapon_remove_next_at = menu_frame_counter + 11;
                call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, buffer_4, 8u, &vector_30);
            }
            value_17 = weapons_int_2f1938;
            if (weapons_int_2f1938) {
                if (!game_blocking_state_flags ||
                    (weapons_int_2f1938 = 0,
                     write_log_line("weap remove stopped (state %x) after %d", game_blocking_state_flags, removed_weapon_count),
                     (value_17 = weapons_int_2f1938) != 0)) {
                    LOW32(current_weapon_inventory_list) = menu_frame_counter;
                    if (player_inventory_5) {
                        LOW32(current_weapon_inventory_list) = menu_frame_counter - weapon_remove_next_at;
                        if (menu_frame_counter - weapon_remove_next_at >= 4) {
                            vector_31.m128_i32[0] = value_16;
                            value_18 = 1024;
                            weapon_remove_next_at = menu_frame_counter;
                            value_19 = AT(uint32, player_inventory_5, 948);
                            LOW32(value_111) = weapon_remove_step_count;
                            if (value_19 < 0x400)
                                value_18 = value_19;
                            if (value_17 == 1 && weapon_remove_step_count < 300) {
                                vector_32.m128_u64[0] = weapons_long_2f1958;
                                vector_29.m128_i32[0] = weapons_int_2f1950;
                                if ((uint32)is_valid_pointer(value_15)) {
                                    for (k = 0; value_18 != k; ++k) {
                                        value_20 = *(uint64 *)(value_15 + 8 * k);
                                        if ((uint32)is_valid_pointer(value_20)) {
                                            if (AT(uint64, value_20, 72) == GAME_A7685F0 &&
                                                AT(uint32, value_20, 88) == vector_31.m128_i32[0]) {
                                                item_hash = get_item_hash(value_20);
                                                weapon_index_3 = find_weapon_index(item_hash);
                                                if (weapon_index_3 >= 0 && (uint32)(weapon_index_3 - 104) >= 7 &&
                                                    (value_20 != vector_32.m128_u64[0] ||
                                                     (uint32)(menu_frame_counter - vector_29.m128_i32[0]) >= 0x1E)) {
                                                    pointer_4 = (uint32 *)((char *)&data_26f930 + 28 * (uint32)weapon_index_3);
                                                    weapon_remove_step_count = value_111 + 1;
                                                    weapons_long_2f1958 = value_20;
                                                    weapons_int_2f1950 = menu_frame_counter;
                                                    if (AT(uint32, value_20, 92)) {
                                                        weapons_returned_to_storage +=
                                                            move_item_to_slot(value_20, vector_31.m128_i32[0], 0, -1);
                                                    } else {
                                                        query_item_by_guid(&model_hash_3, value_20);
                                                        ++removed_weapon_count;
                                                    }
                                                    text_8 = "owned: to storage";
                                                    if (!AT(uint32, value_20, 92))
                                                        text_8 = "unowned: removed";
                                                    write_log_line("weap remove %x (%s)", *pointer_4, text_8, amount_1);
                                                    goto LABEL_113;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            weapons_int_2f1938 = 2;
                            value_21 = player_inventory_5 + 400;
                            value_22 = weapons_int_2f193c;
                            while (value_22 <= 110) {
                                value_23 = value_22;
                                value_24 = value_22 + 1;
                                pointer_1 = &weapons_data_26f93c;
                                value_25 = 28LL * value_22;
                                weapons_int_2f193c = value_22 + 1;
                                value_26 = value_22 & (uint32) ~(value_22 >> 31);
                                value_27 = *(uint32 *)((char *)&data_26f930 + value_25 + 12);
                                value_28 = -1;
                                while (value_28 - value_26 != -1) {
                                    ++value_28;
                                    value_75 = *pointer_1 == (uint32)value_27;
                                    pointer_1 += 7;
                                    if (value_75)
                                        goto LABEL_107;
                                }
                                value_28 = value_26;
                            LABEL_107:
                                value_22 = value_24;
                                if (value_28 >= value_23 && value_27 != 0 && (uint64)(value_23 - 111) < 0xFFFFFFFFFFFFFFF9LL &&
                                    (uint64)(value_23 - 59) < 0xFFFFFFFFFFFFFFFCLL) {
                                    value_29 = game_834A90(value_21, value_27);
                                    value_22 = weapons_int_2f193c;
                                    if (value_29 > 0) {
                                        *(uint128 *)buffer_4 = model_hash_3;
                                        *(uint64 *)&buffer_4[16] = value_27;
                                        *(uint64 *)&buffer_4[24] = 0;
                                        *(uint64 *)&buffer_4[32] = 999229322;
                                        call_native_guarded(NATIVE_SET_PED_AMMO_BY_TYPE, buffer_4, 5u, &vector_30);
                                        goto LABEL_113;
                                    }
                                }
                            }
                            weapons_int_2f1938 = 0;
                            write_log_line("weap remove all: %d removed, %d owned back to storage, %d steps", removed_weapon_count,
                                           weapons_returned_to_storage, weapon_remove_step_count);
                            text_4 = translate_text("Weapons removed: ");
                            utf8_string_2 = copy_utf8_string(&weapon_name_text, &weapons_data_2f1a02, text_4);
                            append_number_3 = append_number(utf8_string_2, removed_weapon_count + weapons_returned_to_storage);
                            text_5 = translate_text(" weapons");
                            copy_utf8_string(append_number_3, &int_2f1a10, text_5);
                            set_game_text_translated(&weapon_name_text);
                            if (weapons_returned_to_storage + removed_weapon_count)
                                play_ui_sound(3);
                            else
                                show_refusal_message(&weapon_name_text);
                        }
                    }
                }
            }
        LABEL_113:
            if (data_2cec50) {
                data_2cec50 = 0;
                current_weapon_inventory_list_2 = (uint32 *)weapon_inventory_list;
                memset((Vec256 *)weapon_inventory_list, 0, 0x250u);
                *current_weapon_inventory_list_2 = menu_frame_counter + 90;
                play_ui_sound(3);
            }
            value_30 = 52;
            for (m = 0;; ++m) {
                current_weapon_inventory_list_3 = (int *)weapon_inventory_list;
                if (m >= AT(uint32, weapon_inventory_list, 4))
                    break;
                value_31 = *(uint32 *)(weapon_inventory_list + 4 * m + 108);
                if (value_31) {
                    LOW32(current_weapon_inventory_list) = menu_frame_counter;
                    if (menu_frame_counter >= value_31) {
                        *(uint32 *)(weapon_inventory_list + 4 * m + 108) = 0;
                        if (get_entity_from_handle(&current_weapon_inventory_list_3[value_30])) {
                            *(uint64 *)buffer_4 = *(uint64 *)(weapon_inventory_list + value_30 * 4);
                            *(uint64 *)&buffer_4[8] = *(uint64 *)(weapon_inventory_list + value_30 * 4 + 8);
                            *(uint64 *)&buffer_4[16] = 1;
                            call_native_guarded(NATIVE_SET_ALLOW_ANY_WEAPON_DROP, buffer_4, 3u, &vector_30);
                            *(uint64 *)&buffer_4[16] = 0;
                            *(uint64 *)vector_30.m256_f32 = 0;
                            *(uint64 *)&buffer_4[24] = 1;
                            call_native_guarded(NATIVE_GET_BEST_PED_WEAPON, buffer_4, 4u, &vector_30);
                            if (LOW32(vector_30.m256_f32[0]) != -1569615261 && LOW32(vector_30.m256_f32[0]) &&
                                LOW32(vector_30.m256_f32[0]) != 1435859023) {
                                *(uint64 *)&buffer_4[16] = LOW32(vector_30.m256_f32[0]);
                                *(Vec256 *)&buffer_4[24] = block_244d80;
                                value_107 = 0;
                                call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, buffer_4, 8u, &vector_30);
                            }
                        }
                    }
                }
                value_30 += 4;
            }
            value_32 = *(uint32 *)weapon_inventory_list;
            if (*(uint32 *)weapon_inventory_list) {
                if (menu_frame_counter - value_32 < 30 ||
                    (memset((Vec256 *)weapon_inventory_list, 0, 0x250u), (value_32 = *current_weapon_inventory_list_3) != 0)) {
                    LOW32(current_weapon_inventory_list) = menu_frame_counter;
                    if (menu_frame_counter - value_32 < 0 && (uint32)current_weapon_inventory_list_3[1] <= 0x17) {
                        value_62 = 2;
                        vehicle_seat_occupant = 0;
                        LOW32(buffer_6[0]) = 2;
                        vector_32.m128_i32[0] = HIGH32(value_109);
                        vector_31.m128_i32[0] = value_109;
                        while (vehicle_seat_occupant <= 0x257 && value_62 && AT(uint32, weapon_inventory_list, 4) < 0x18u) {
                            ped_2 = get_ped_by_pool_index(vehicle_seat_occupant);
                            if ((uint32)is_ped_a_free_target(ped_2, game_global_pointer_4, *(int64 *)entity_7)) {
                                get_entity_coords_2d(ped_2, (float *)&wide_7);
                                if ((float)((float)((float)(*(float *)&wide_7 - vector_31.m128_f32[0]) *
                                                    (float)(*(float *)&wide_7 - vector_31.m128_f32[0])) +
                                            (float)((float)(*((float *)&wide_7 + 1) - vector_32.m128_f32[0]) *
                                                    (float)(*((float *)&wide_7 + 1) - vector_32.m128_f32[0]))) <= 3600.0) {
                                    current_weapon_inventory_list = weapon_inventory_list;
                                    value_63 = 1;
                                    value_64 = 0;
                                    value_65 = AT(uint32, weapon_inventory_list, 4);
                                    while (value_64 < value_65 && value_63)
                                        value_63 = *(uint32 *)(weapon_inventory_list + 4 * value_64++ + 12) != AT(uint32, ped_2, 156);
                                    if (value_63) {
                                        --value_62;
                                        AT(uint32, weapon_inventory_list, 4) = value_65 + 1;
                                        *(uint32 *)(current_weapon_inventory_list + 4 * value_65 + 12) = AT(uint32, ped_2, 156);
                                        value_66 = AT(uint32, current_weapon_inventory_list, 8);
                                        AT(uint32, current_weapon_inventory_list, 8) = value_66 + 1;
                                        if ((uint32)run_event_as_ped_thread(ped_2, weapons_data_27b5b0[value_66 % 5])) {
                                            if ((uint32)get_entity_handle_limited(ped_2, weapon_inventory_list + 16 * value_65 + 208,
                                                                                  (int *)buffer_6)) {
                                                LOW32(current_weapon_inventory_list) = weapon_inventory_list;
                                                *(uint32 *)(weapon_inventory_list + 4 * value_65 + 108) = menu_frame_counter + 15;
                                            }
                                        }
                                    }
                                }
                            }
                            ++vehicle_seat_occupant;
                        }
                    }
                }
            }
            if (weapons_int_2f17d8) {
                LOW8(value_33) = 0;
                if (!entity_8 && !is_menu_open)
                    value_33 = ((uint32)pressed_pad_buttons >> 9) & 1;
            } else {
                LOW8(value_33) = 0;
            }
            value_75 = weapons_int_2f1800 == 0;
            weapons_int_2f1800 = (uint8)value_33;
            value_34 = value_33 & value_75;
            if (held_weapon_action_handle) {
                entity = get_entity_from_handle(&weapon_target_entity);
                if (entity == held_weapon_action_handle)
                    goto LABEL_139;
                held_weapon_action_handle = 0;
            }
            entity = 0;
        LABEL_139:
            if (!(value_34 & 1 | (entity != 0)))
                goto LABEL_161;
            get_camera_position_rotation(&wide_7, buffer_6);
            current_held_weapon_action_handle = held_weapon_action_handle;
            if (!held_weapon_action_handle) {
                value_36 = 0;
                *(uint128 *)buffer_4 = 0u;
                *(uint128 *)vector_30.m256_f32 = 0u;
                while (value_36 != 3) {
                    wide_2 = *((uint32 *)&wide_7 + value_36);
                    wide_3 = *((uint32 *)buffer_6 + value_36);
                    *((float *)buffer_5 + value_36) = (float)(*(float *)&wide_3 * 0.5) + *((float *)&wide_7 + value_36);
                    model_hash_2[value_36++] = (float)(*(float *)&wide_3 * (float)weapons_int_2cb264) + *(float *)&wide_2;
                }
                if (!(uint32)cast_ray((int)buffer_5, (int)model_hash_2, 31, (int)&model_hash_3, (int)buffer_4, (int)&vector_30))
                    goto LABEL_161;
                entity_2 = get_entity_from_handle(&vector_30);
                if (!(uint32)is_entity_valid_gun_target(entity_2, &vector_30, game_global_pointer_4, entity_8, *(int64 *)entity_7))
                    goto LABEL_161;
                vector_15 = (Vec128) * (uint32 *)&buffer_4[4];
                vector_15.m128_f32[0] =
                    (float)((float)(*(float *)&buffer_4[8] - *((float *)&wide_7 + 2)) *
                            (float)(*(float *)&buffer_4[8] - *((float *)&wide_7 + 2))) +
                    (float)((float)((float)(*(float *)buffer_4 - *(float *)&wide_7) * (float)(*(float *)buffer_4 - *(float *)&wide_7)) +
                            (float)((float)(*(float *)&buffer_4[4] - *((float *)&wide_7 + 1)) *
                                    (float)(*(float *)&buffer_4[4] - *((float *)&wide_7 + 1))));
                vector_16 = vector_15;
                vector_16.m128_i32[0] = sqrtf(vector_15.m128_f32[0]);
                vector_17 = (Vec128) * ((uint32 *)&weapons_data_243398 + (AT(uint8, entity_2, 48) == 2));
                weapon_target_entity = *(uint128 *)vector_30.m256_f32;
                vector_18 = (Vec128)0x41700000u;
                held_weapon_action_handle = entity_2;
                weapon_action_started_at = 0;
                vector_18.m128_i32[0] = minf(15.0, vector_16.m128_f32[0]);
                weapons_int_2f17f8 = v_blendvps(vector_18, vector_17, v_cmpltss(vector_16, vector_17)).m128_u32[0];
                play_ui_sound(3);
                current_held_weapon_action_handle = held_weapon_action_handle;
            }
            value_35 = AT(uint8, current_held_weapon_action_handle, 48);
            if (!get_entity_coords(&weapon_target_entity, buffer_4))
                goto LABEL_161;
            if ((uint8)value_33) {
                vector_2 = (Vec128)(uint32)weapons_int_2f17f8;
                if (int_2f1a10) {
                    vector_3.m128i_i64[0] = 0x40000000800LL;
                    vector_3.m128i_i64[1] = 0x40000000800LL;
                    LOW32(wide_1) = 1048576000;
                    DWORD1(wide_1) = 1048576000;
                    DWORD2(wide_1) = 1048576000;
                    HIGH32(wide_1) = 1048576000;
                    vector_4 = vector_1;
                    current_pressed_pad_buttons = (uint32)pressed_pad_buttons;
                    DWORD1(current_pressed_pad_buttons) = pressed_pad_buttons;
                    current_weapon_inventory_list = AT(uint8, held_weapon_action_handle, 48) == 2;
                    vector_5 = (Vec128)(*(uint128 *)&PUT_DOWN(v_pcmpeqd(
                                            (Vec128)(current_pressed_pad_buttons & JOIN128(0x40000000800LL, 0x40000000800LL)), vector_3)) &
                                        wide_1);
                    vector_2.m128_f32[0] = *(float *)&weapons_int_2f17f8 + v_hsubps(vector_5, vector_5).m128_f32[0];
                    vector_4.m128_i32[0] = minf((float)weapons_int_2cb264, vector_2.m128_f32[0]);
                    vector_2.m128_i32[0] =
                        v_blendvps(vector_4, (Vec128) * ((uint32 *)&weapons_data_2442e0 + current_weapon_inventory_list),
                                   v_cmpltss(vector_2, (Vec128) * ((uint32 *)&weapons_data_2442e0 + current_weapon_inventory_list)))
                            .m128_u32[0];
                    weapons_int_2f17f8 = vector_2.m128_i32[0];
                }
                vector_6 = (Vec128)DWORD1(buffer_6[0]);
                vector_7 = (Vec128)DWORD2(buffer_6[0]);
                vector_7.m128_f32[0] = (float)(vector_2.m128_f32[0] * *((float *)buffer_6 + 2)) + *((float *)&wide_7 + 2);
                vector_6.m128_f32[0] =
                    (float)((float)(vector_2.m128_f32[0] * *((float *)buffer_6 + 1)) + *((float *)&wide_7 + 1)) - *(float *)&buffer_4[4];
                vector_8 = vector_7;
                vector_8.m128_f32[0] = vector_7.m128_f32[0] - *(float *)&buffer_4[8];
                vector_9 = vector_6;
                vector_9.m128_f32[0] = vector_6.m128_f32[0] * 8.0;
                amount_2 =
                    (float)((float)((float)(vector_2.m128_f32[0] * *(float *)buffer_6) + *(float *)&wide_7) - *(float *)buffer_4) * 8.0;
                vector_10 = vector_8;
                vector_10.m128_f32[0] = (float)(vector_7.m128_f32[0] - *(float *)&buffer_4[8]) * 8.0;
                vector_11 = vector_9;
                vector_11.m128_f32[0] = (float)(vector_10.m128_f32[0] * vector_10.m128_f32[0]) +
                                        (float)((float)(amount_2 * amount_2) + (float)(vector_9.m128_f32[0] * vector_9.m128_f32[0]));
                amount_3 = sqrtf(vector_11.m128_f32[0]);
                vector_12 = vector_11;
                vector_12.m128_f32[0] = amount_3;
                if (amount_3 <= 300.0) {
                    amount_4 = 45.0 / amount_3;
                    if (amount_3 > 45.0) {
                        amount_2 = amount_2 * amount_4;
                        vector_9.m128_f32[0] = vector_9.m128_f32[0] * amount_4;
                    }
                    amount_5 = vector_10.m128_f32[0] * amount_4;
                    vector_13 = vector_10;
                    vector_13.m128_f32[0] = amount_5;
                    vector_14 = v_blendvps(vector_10, vector_13, v_cmpltss((Vec128)0x42340000u, vector_12));
                    if (value_35 == 3) {
                        vector_31.m128_f32[0] = amount_2;
                        vector_32.m128_i32[0] = vector_9.m128_i32[0];
                        vector_29 = vector_14;
                        is_ped_ragdoll = call_native_int(NATIVE_IS_PED_RAGDOLL, &weapon_target_entity, 2, 0, 0, 0);
                        vector_14.m128_i32[0] = vector_29.m128_i32[0];
                        vector_9.m128_i32[0] = vector_32.m128_i32[0];
                        amount_2 = vector_31.m128_f32[0];
                        if ((is_ped_ragdoll & 1) == 0 && (uint32)(menu_frame_counter - weapon_action_started_at) >= 0x15) {
                            add_explosion_toward_target((float *)buffer_4, &value_109);
                            vector_14.m128_i32[0] = vector_29.m128_i32[0];
                            vector_9.m128_i32[0] = vector_32.m128_i32[0];
                            amount_2 = vector_31.m128_f32[0];
                            weapon_action_started_at = menu_frame_counter;
                        }
                    }
                    set_entity_velocity(&weapon_target_entity, value_35 != 3, amount_2, vector_9.m128_f32[0], vector_14.m128_f32[0]);
                LABEL_161:
                    if (weapons_int_2f1808 || is_weapon_test_blocked || storm_job_mode == 1) {
                        if (weapons_int_2cb26c >= 10) {
                            if (weapons_int_2cb26c <= 80) {
                                vector_19 = vector_1;
                                vector_19.m128_f32[0] = (float)weapons_int_2cb26c;
                            } else {
                                vector_19 = (Vec128)0x42A00000u;
                            }
                        } else {
                            vector_19 = (Vec128)0x41200000u;
                        }
                        current_weapon_shared_block = weapon_shared_block;
                        vector_31 = vector_19;
                        if (!*(uint32 *)weapon_shared_block || *(float *)&weapons_int_2f1a14 != vector_19.m128_f32[0]) {
                            get_camera_position_rotation(buffer_4, &vector_30);
                            vector_20 = (Vec128) * (uint64 *)vector_30.m256_f32;
                            current_weapon_shared_block = weapon_shared_block;
                            vector_21 = v_mulps(vector_20, vector_20);
                            vector_22.m128_i32[0] = vector_21.m128_i32[1];
                            *(uint64 *)((char *)vector_22.m128_u64 + 4) = JOIN64(vector_21.m128_u32[3], vector_21.m128_u32[1]);
                            vector_22.m128_i32[3] = vector_21.m128_i32[3];
                            vector_23 = vector_22;
                            vector_23.m128_f32[0] =
                                sqrtf((float)(vector_20.m128_f32[0] * vector_20.m128_f32[0]) + vector_22.m128_f32[0]) + 0.0099999998;
                            if (!*(uint32 *)weapon_shared_block) {
                                vector_32 = (Vec128) * (uint64 *)vector_30.m256_f32;
                                vector_29 = vector_23;
                                memset((Vec256 *)weapon_shared_block, 0, 0x350u);
                                vector_23.m128_i32[0] = vector_29.m128_i32[0];
                                vector_20 = vector_32;
                            }
                            vector_23.m128_i32[1] = vector_23.m128_i32[0];
                            vector_23.m128_i32[2] = vector_23.m128_i32[0];
                            vector_23.m128_i32[3] = vector_23.m128_i32[0];
                            value_37 = vector_31.m128_i32[0];
                            vector_24.m128_i32[0] = vector_31.m128_i32[0];
                            vector_24.m128_i32[1] = vector_31.m128_i32[0];
                            vector_24.m128_i32[2] = vector_31.m128_i32[0];
                            vector_24.m128_i32[3] = vector_31.m128_i32[0];
                            AT(uint64, current_weapon_shared_block, 8) =
                                v_fmadd213ps(vector_24, v_divps(vector_20, vector_23), (Vec128)value_109).m128_u64[0];
                            AT(float, current_weapon_shared_block, 16) = amount_25 + 10.0;
                            *(uint32 *)current_weapon_shared_block = 1;
                            weapons_int_2f1a14 = value_37;
                        }
                        if (_bittest(&pressed_pad_buttons, 8u) && !is_menu_open) {
                            value_56 = 1065353216;
                        } else {
                            if (!weapons_int_2f1a18 || is_menu_open)
                                goto LABEL_178;
                            value_56 = 1045220557;
                        }
                        vector_32.m128_i32[0] = value_56;
                        *(uint128 *)buffer_4 = 0u;
                        get_camera_position_rotation(&wide_7, buffer_6);
                        amount_7 = vector_31.m128_f32[0];
                        for (n = 0; n != 3; ++n) {
                            amount_8 = *((float *)buffer_6 + n);
                            amount_9 = (float)(amount_8 * 0.5) + *((float *)&wide_7 + n);
                            amount_10 = (float)(amount_7 * amount_8) + *((float *)&wide_7 + n);
                            *((float *)buffer_5 + n) = amount_9;
                            model_hash_2[n] = amount_10;
                        }
                        cast_ray_2 = cast_ray((int)buffer_5, (int)model_hash_2, 31, (int)&model_hash_3, (int)buffer_4, (int)&vector_30);
                        amount_11 = vector_31.m128_f32[0];
                        if (cast_ray_2)
                            amount_11 = sqrtf((float)((float)(*(float *)&buffer_4[8] - *((float *)&wide_7 + 2)) *
                                                      (float)(*(float *)&buffer_4[8] - *((float *)&wide_7 + 2))) +
                                              (float)((float)((float)(*(float *)buffer_4 - *(float *)&wide_7) *
                                                              (float)(*(float *)buffer_4 - *(float *)&wide_7)) +
                                                      (float)((float)(*(float *)&buffer_4[4] - *((float *)&wide_7 + 1)) *
                                                              (float)(*(float *)&buffer_4[4] - *((float *)&wide_7 + 1)))));
                        amount_12 = vector_32.m128_f32[0];
                        current_weapon_shared_block = weapon_shared_block;
                        value_57 = 0;
                        amount_13 = maxf(12.0, amount_11);
                        while (value_57 != 12) {
                            amount_14 = 2.0;
                            if (value_57 != 8)
                                amount_14 = 0.0;
                            *(float *)(current_weapon_shared_block + value_57 + 8) =
                                (float)(amount_12 *
                                        (float)((float)(amount_14 + (float)((float)(amount_13 * *(float *)((char *)buffer_6 + value_57)) +
                                                                            *(float *)((char *)&wide_7 + value_57))) -
                                                *(float *)(current_weapon_shared_block + value_57 + 8))) +
                                *(float *)(current_weapon_shared_block + value_57 + 8);
                            value_57 += 4;
                        }
                    LABEL_178:
                        if (is_weapon_test_blocked || storm_job_mode == 1) {
                            AT(uint64, current_weapon_shared_block, 8) = tornado_position;
                            AT(float, current_weapon_shared_block, 16) = *(float *)&tornado_height + 2.0;
                        }
                        if (weapons_int_2cb270 <= 0) {
                            value_38 = 1086324736;
                        } else {
                            if (weapons_int_2cb270 <= 10) {
                                *(float *)&value_111 = (float)((float)weapons_int_2cb270 * 3.0) + 3.0;
                                goto LABEL_187;
                            }
                            value_38 = 1107558400;
                        }
                        LOW32(value_111) = value_38;
                    LABEL_187:
                        LOW32(buffer_6[0]) = 2;
                        vector_32.m128_i32[0] = weapons_int_2f1a1c;
                        vector_29.m128_i32[0] = weapons_int_2f1a20;
                        vector_31.m128_u64[0] = 0;
                        weapons_int_2f1a1c = weapons_int_2f1a20;
                        value_39 = 32;
                        for (ii = 800;; ++ii) {
                            if (ii == 848) {
                                if (is_weapon_test_blocked || storm_job_mode == 1) {
                                    LOW32(current_weapon_inventory_list) = 60;
                                    if (!(menu_frame_counter % 0x3Cu))
                                        write_log_line("tornado holds %d", 48 - vector_31.m128_i32[0]);
                                }
                                *(float *)&value_108 = *(float *)&value_111 * 0.1;
                                value_41 = 16;
                                value_42 = 0;
                                value_110 = 1;
                                while (2) {
                                    if ((uint32)value_42 > 0x2F || !value_41) {
                                        value_47 = vector_31.m128_i32[0];
                                        if (!vector_31.m128_i32[0] || (menu_frame_counter & 3) != 0)
                                            goto LABEL_226;
                                        LOW8(current_weapon_inventory_list) = 1;
                                        amount_26 = *(float *)&current_weapon_inventory_list;
                                        if (weapons_int_2f1a20 == 1) {
                                            value_55 = GAME_DC27180;
                                            value_110 = 0;
                                            goto LABEL_407;
                                        }
                                        if ((weapons_int_2f1a20 & 0xFFFFFFFE) == 2) {
                                        LABEL_308:
                                            value_55 = GAME_E0ECE80;
                                            amount_26 = 0.0;
                                        } else {
                                            value_55 = GAME_EB99520;
                                            if (weapons_int_2f1a20 == 4) {
                                                amount_26 = 0.0;
                                                value_67 = 2;
                                            } else {
                                                value_68 = AT(uint32, weapon_shared_block, 4);
                                                AT(uint32, weapon_shared_block, 4) = value_68 + 1;
                                                value_69 = value_68 % 3;
                                                if (value_68 % 3) {
                                                    if (value_69 == 1)
                                                        goto LABEL_308;
                                                    amount_26 = 0.0;
                                                } else {
                                                    value_55 = GAME_DC27180;
                                                }
                                                value_67 = value_69;
                                            }
                                            value_110 = value_67;
                                        }
                                    LABEL_407:
                                        vector_32.m128_u64[0] = read_game_global_pointer(value_55);
                                        if (!vector_32.m128_u64[0])
                                            goto LABEL_226;
                                        value_78 = value_110;
                                        value_79 = 0;
                                        value_80 = *(uint32 *)(vector_32.m128_u64[0] + 12);
                                        value_111 = 0;
                                        value_81 = value_80;
                                        if ((uint32)value_110 == 2) {
                                            if (*(uint32 *)(vector_32.m128_u64[0] + 8) != 272 || value_80 == 0)
                                                goto LABEL_226;
                                            value_81 = (value_80 >> 2) + 1;
                                            value_82 = AT(uint32, weapon_shared_block, 20) + (value_80 >> 2) + 1;
                                            value_111 = AT(uint32, weapon_shared_block, 20);
                                            AT(uint32, weapon_shared_block, 20) = value_82;
                                            value_78 = value_110;
                                        }
                                        value_83 = 30000;
                                        if (value_81 < 0x7530)
                                            value_83 = value_81;
                                        value_84 = (value_80 == 0) + value_80;
                                        vector_29.m128_i32[0] = value_83;
                                        LOW32(value_108) = value_78 + 2;
                                        amount_23 = *((float *)&value_109 + 1);
                                        amount_24 = *(float *)&value_109;
                                        value_85 = 2;
                                        while (2) {
                                            if (value_79 >= vector_29.m128_i32[0] || !value_85 || !value_47)
                                                goto LABEL_226;
                                            typed_pool_entry_2 = (uint8 *)get_typed_pool_entry(
                                                vector_32.m128_i64[0], (value_79 + (uint32)value_111) % value_84, value_108);
                                            if (typed_pool_entry_2 != *(uint8 **)entity_7) {
                                                typed_pool_entry_3 = (int64)typed_pool_entry_2;
                                                if (typed_pool_entry_2 != entity_8 && typed_pool_entry_2 &&
                                                    typed_pool_entry_2 != game_global_pointer_4 &&
                                                    get_squared_distance_to_entity(typed_pool_entry_2, (float *)(weapon_shared_block + 8),
                                                                                   (float *)&wide_7) <= 3600.0) {
                                                    if ((uint32)value_110 == 2 && (is_weapon_test_blocked || storm_job_mode == 1)) {
                                                        value_86 = 0;
                                                        while (AT(uint32, tornado_debris_table, 1168) != value_86) {
                                                            value_75 = *(uint64 *)(tornado_debris_table + 8 * value_86++ + 512) ==
                                                                       typed_pool_entry_3;
                                                            if (value_75)
                                                                goto LABEL_453;
                                                        }
                                                    }
                                                    if ((!LOW8(amount_26) || (uint32)is_entity_vehicle(typed_pool_entry_3)) &&
                                                        ((uint32)value_110 != 1 || (uint32)is_ped_safe_to_use(typed_pool_entry_3))) {
                                                        if (LOW8(amount_26)) {
                                                            if (is_known_vehicle_model(typed_pool_entry_3))
                                                                goto LABEL_453;
                                                        } else if ((uint32)value_110 == 2 &&
                                                                   ((float)((float)((float)(*(float *)&wide_7 - amount_24) *
                                                                                    (float)(*(float *)&wide_7 - amount_24)) +
                                                                            (float)((float)(*((float *)&wide_7 + 1) - amount_23) *
                                                                                    (float)(*((float *)&wide_7 + 1) - amount_23))) < 1.0 ||
                                                                    !(uint32)can_control_entity(typed_pool_entry_3))) {
                                                            goto LABEL_453;
                                                        }
                                                        value_87 = 1;
                                                        for (jj = 0; jj <= 0x2F && value_87; ++jj)
                                                            value_87 = *(uint64 *)&buffer_4[8 * jj] != typed_pool_entry_3;
                                                        if (value_87 &&
                                                            (uint32)get_entity_handle_limited(typed_pool_entry_3, &vector_30,
                                                                                              (int *)buffer_6) &&
                                                            matches_target_filter(typed_pool_entry_3, &vector_30, weapons_int_2f1a20)) {
                                                            current_weapon_shared_block_5 = weapon_shared_block;
                                                            for (kk = 0; kk != 384; kk += 8) {
                                                                if (!*(uint64 *)(weapon_shared_block + 2 * kk + 32) &&
                                                                    !*(uint64 *)(weapon_shared_block + 2 * kk + 40)) {
                                                                    --value_47;
                                                                    *(uint64 *)(weapon_shared_block + 2 * kk + 32) =
                                                                        *(uint64 *)vector_30.m256_f32;
                                                                    *(uint64 *)(current_weapon_shared_block_5 + 2 * kk + 40) =
                                                                        *(uint64 *)&vector_30.m256_f32[2];
                                                                    *(uint64 *)&buffer_4[kk] = typed_pool_entry_3;
                                                                    break;
                                                                }
                                                            }
                                                        }
                                                        value_85 = buffer_6[0];
                                                    }
                                                }
                                            }
                                        LABEL_453:
                                            ++value_79;
                                            continue;
                                        }
                                    }
                                    current_weapon_shared_block_4 = weapon_shared_block;
                                    value_43 = AT(uint32, weapon_shared_block, 24);
                                    AT(uint32, weapon_shared_block, 24) = value_43 + 1;
                                    LOW32(current_weapon_inventory_list) = 48;
                                    value_44 = value_43 % 0x30;
                                    typed_pool_entry = *(uint64 *)&buffer_4[8 * value_44];
                                    if (!typed_pool_entry)
                                        goto LABEL_220;
                                    vector_29.m128_u64[0] = value_42;
                                    get_squared_distance_to_entity(typed_pool_entry, (float *)(current_weapon_shared_block_4 + 8),
                                                                   (float *)&wide_7);
                                    vector_32.m128_i32[0] = value_41 - 1;
                                    value_45 = 16 * value_44;
                                    pointer_2 = (int128 *)(current_weapon_shared_block_4 + 16 * value_44 + 32);
                                    if (AT(uint8, typed_pool_entry, 48) == 3) {
                                        is_entity_in_vehicle_2 = is_entity_in_vehicle(pointer_2);
                                        LOW32(current_weapon_inventory_list) = weapon_shared_block;
                                        if (is_entity_in_vehicle_2) {
                                            *(uint128 *)(weapon_shared_block + value_45 + 32) = 0u;
                                            goto LABEL_219;
                                        }
                                        is_ped_ragdoll_2 = call_native_int(NATIVE_IS_PED_RAGDOLL,
                                                                           (int128 *)(weapon_shared_block + value_45 + 32), 2, 0, 0, 0);
                                        pointer_2 = (int128 *)(weapon_shared_block + value_45 + 32);
                                        if ((is_ped_ragdoll_2 & 1) == 0) {
                                            drag_entity_toward_point(pointer_2, (float *)&wide_7, (float *)(weapon_shared_block + 8),
                                                                     (uint8 *)(weapon_shared_block + value_44 + 800), *(float *)&value_108);
                                        LABEL_219:
                                            value_41 = vector_32.m128_i32[0];
                                            LOW32(value_42) = vector_29.m128_i32[0];
                                        LABEL_220:
                                            value_42 = (uint32)(value_42 + 1);
                                            continue;
                                        }
                                        amount_6 = *(float *)&value_111;
                                        value_46 = 0;
                                    } else {
                                        amount_6 = *(float *)&value_111;
                                        value_46 = 1;
                                    }
                                    break;
                                }
                                apply_tornado_pull(pointer_2, (float *)&wide_7, value_46, amount_6);
                                goto LABEL_219;
                            }
                            entity_3 = (uint8 *)get_entity_from_handle((uint64 *)(value_39 + weapon_shared_block));
                            if (!entity_3)
                                break;
                            entity_4 = (int64)entity_3;
                            if (entity_3 == *(uint8 **)entity_7)
                                break;
                            if (entity_3 == entity_8)
                                break;
                            if (entity_3 == game_global_pointer_4)
                                break;
                            value_40 = entity_3[48];
                            if ((uint8)(value_40 - 5) < 0xFDu)
                                break;
                            current_weapon_shared_block_2 = weapon_shared_block;
                            if (get_squared_distance_to_entity(entity_3, (float *)(weapon_shared_block + 8), (float *)&wide_7) > 4900.0)
                                break;
                            if (vector_32.m128_i32[0] != vector_29.m128_i32[0]) {
                                if (!matches_target_filter(entity_4, value_39 + current_weapon_shared_block_2, weapons_int_2f1a20))
                                    break;
                                value_40 = AT(uint8, entity_4, 48);
                            }
                            if (value_40 == 2) {
                                if (!(uint32)is_entity_vehicle(entity_4))
                                    break;
                                value_40 = AT(uint8, entity_4, 48);
                            }
                            if (value_40 == 3 && !(uint32)is_ped_safe_to_use(entity_4))
                                break;
                        LABEL_196:
                            buffer_1[ii] = entity_4;
                            value_39 += 16;
                        }
                        current_weapon_shared_block_3 = weapon_shared_block;
                        entity_4 = 0;
                        AT(uint128, weapon_shared_block, value_39) = 0u;
                        AT(uint8, current_weapon_shared_block_3, ii) = 0;
                        vector_31.m128_u64[0] = (uint32)(vector_31.m128_i32[0] + 1);
                        goto LABEL_196;
                    }
                    if (*(uint32 *)weapon_shared_block)
                        memset((Vec256 *)weapon_shared_block, 0, 0x350u);
                LABEL_226:
                    if (is_blast_protection_requested) {
                        if (menu_frame_counter - weapons_int_2f183c < 0 && model_hash_3 == protected_blast_position) {
                            if (!(menu_frame_counter % 0xAu))
                                set_blast_protection(1);
                        } else {
                            if (get_entity_from_handle(&protected_blast_position))
                                set_blast_protection(0);
                            is_blast_protection_requested = 0;
                        }
                    }
                    if (weapons_int_2f1818 || weapons_int_2f181c) {
                        if (entity_8) {
                        LABEL_237:
                            vector_25.m128_u64[0] = 0;
                            weapons_block_2f1a30 = 0u;
                            weapons_block_2f1a60 = 0u;
                            weapons_int_2f1a7c = 0;
                            weapons_int_2f1a4c = 0;
                            weapons_int_2f1a74 = 1;
                            goto LABEL_238;
                        }
                    } else if (entity_8 || !weapons_int_2f1820) {
                        goto LABEL_237;
                    }
                    if (weapons_int_2f1818 || weapons_int_2f181c) {
                        value_58 = (pressed_pad_buttons & 0x8000u) != 0 && (pressed_pad_buttons & 2) == 0 && is_menu_open == 0;
                        value_59 = weapons_int_2f1a74;
                        weapons_int_2f1a74 = value_58;
                        memset(&vector_30, 0, sizeof(vector_30));
                        *(uint64 *)&buffer_6[0] = 0x3F80000000000000LL;
                        if (weapons_int_2f1a7c) {
                            if (weapons_int_2cb274 <= 0) {
                                amount_15 = 1.0;
                            } else if (weapons_int_2cb274 <= 10) {
                                amount_15 = (float)weapons_int_2cb274;
                            } else {
                                amount_15 = 10.0;
                            }
                            vector_31.m128_f32[0] = amount_15;
                            if (get_entity_from_handle(&weapons_block_2f1a60))
                                set_entity_velocity(&weapons_block_2f1a60, 1,
                                                    (float)((float)(vector_31.m128_f32[0] * 5.0) + 8.0) * *(float *)&weapon_aim_offset_pair,
                                                    (float)((float)(vector_31.m128_f32[0] * 5.0) + 8.0) *
                                                        *((float *)&weapon_aim_offset_pair + 1),
                                                    (float)(vector_31.m128_f32[0] * 1.5) + 4.0);
                            if (!--weapons_int_2f1a7c)
                            LABEL_374:
                                weapons_block_2f1a60 = 0u;
                        } else {
                            if (value_59 != 0 || !value_58 || !(uint32)get_player_facing_direction(buffer_6) ||
                                !(uint32)is_current_weapon_supported(&model_hash_3))
                                goto LABEL_364;
                            game_global_pointer_2 = read_game_global_pointer(GAME_DC27180);
                            game_global_pointer_3 = game_global_pointer_2;
                            if (game_global_pointer_2)
                                value_60 = AT(uint64, game_global_pointer_2, 32);
                            else
                                value_60 = 0;
                            value_70 = 0;
                            wide_7 = 0u;
                            wide_8 = 0u;
                            call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &wide_7);
                            vector_31.m128_u64[0] = get_entity_from_handle(&wide_7);
                            if (value_60) {
                                value_71 = AT(uint32, game_global_pointer_3, 12);
                                value_70 = 700;
                                if (value_71 < 0x2BC)
                                    value_70 = value_71;
                            }
                            value_72 = 0;
                            value_108 = 0;
                            amount_26 = *((float *)buffer_6 + 1);
                            vector_29.m128_i32[0] = value_109;
                            LOW32(value_110) = buffer_6[0];
                            entity_7[0] = *((float *)&value_109 + 1);
                            vector_32.m128_i32[0] = 1101135872;
                            *(float *)&value_111 = amount_25;
                            while (value_70 != value_72) {
                                if ((~*(uint32 *)(value_60 + 4 * value_72) & 0x1FFFF) == 0) {
                                    value_73 = *(uint64 *)game_global_pointer_3 + value_72 * AT(uint32, game_global_pointer_3, 8);
                                    if (AT(uint8, value_73, 48) == 2 && value_73 != vector_31.m128_u64[0]) {
                                        get_entity_coords_2d(*(uint64 *)game_global_pointer_3 +
                                                                 value_72 * AT(uint32, game_global_pointer_3, 8),
                                                             (float *)buffer_4);
                                        amount_16 = *(float *)&buffer_4[4] - entity_7[0];
                                        amount_17 = *(float *)buffer_4 - vector_29.m128_f32[0];
                                        amount_18 = (float)(amount_17 * amount_17) + (float)(amount_16 * amount_16);
                                        if (vector_32.m128_f32[0] > amount_18 &&
                                            (float)((float)(AT(float, value_73, 120) - *(float *)&value_111) *
                                                    (float)(AT(float, value_73, 120) - *(float *)&value_111)) < 9.0 &&
                                            (float)((float)(amount_17 * *(float *)&value_110) + (float)(amount_16 * amount_26)) >
                                                (float)(sqrtf(amount_18) * 0.30000001)) {
                                            amount_24 = (float)(amount_17 * amount_17) + (float)(amount_16 * amount_16);
                                            is_known_vehicle_model_2 = is_known_vehicle_model(value_73);
                                            value_74 = LOW32(amount_24);
                                            value_75 = !is_known_vehicle_model_2;
                                            if (is_known_vehicle_model_2)
                                                value_74 = vector_32.m128_i32[0];
                                            value_76 = value_108;
                                            vector_32.m128_i32[0] = value_74;
                                            if (value_75)
                                                value_76 = value_73;
                                            value_108 = value_76;
                                        }
                                    }
                                }
                                ++value_72;
                            }
                            if (value_108) {
                                LOW32(buffer_5[0]) = 1;
                                if ((uint32)get_entity_handle_limited(value_108, &weapons_block_2f1a60, (int *)buffer_5)) {
                                    weapons_int_2f1a70 = call_native_int(NATIVE_GET_ENTITY_HEALTH, &weapons_block_2f1a60, 2, 0, 0, 0);
                                    weapons_int_2f1a78 = menu_frame_counter;
                                    *(uint128 *)buffer_4 = weapons_block_2f1a60;
                                    call_native_guarded(NATIVE_CLEAR_ENTITY_LAST_DAMAGE_ENTITY, buffer_4, 2u, &vector_30);
                                }
                            } else {
                            LABEL_364:
                                if (weapons_block_2f1a60 == 0)
                                    goto LABEL_375;
                                if (!get_entity_from_handle(&weapons_block_2f1a60) ||
                                    (uint32)(menu_frame_counter - weapons_int_2f1a78) >= 0x15)
                                    goto LABEL_374;
                                *(uint128 *)buffer_4 = weapons_block_2f1a60;
                                *(uint128 *)&buffer_4[16] = model_hash_3;
                                *(uint128 *)&buffer_4[32] = 0u;
                                call_native_guarded(NATIVE_HAS_ENTITY_BEEN_DAMAGED_BY_ENTITY, buffer_4, 6u, &vector_30);
                                if ((LOW8(vector_30.m256_f32[0]) & 1) != 0 ||
                                    weapons_int_2f1a70 >
                                        (int)call_native_int(NATIVE_GET_ENTITY_HEALTH, &weapons_block_2f1a60, 2, 0, 0, 0)) {
                                    if (weapons_int_2f181c && get_entity_coords(&weapons_block_2f1a60, &wide_7))
                                        explode_with_player_protected(&model_hash_3, (int64 *)&wide_7);
                                    if (weapons_int_2f1818) {
                                        get_player_facing_direction(buffer_6);
                                        weapon_aim_offset_pair = *(uint64 *)&buffer_6[0];
                                        weapons_int_2f1a7c = 3;
                                        goto LABEL_375;
                                    }
                                    goto LABEL_374;
                                }
                            }
                        }
                    }
                LABEL_375:
                    vector_25.m128_u64[0] = 0;
                    memset(&vector_30, 0, sizeof(vector_30));
                    buffer_6[0] = model_hash_3;
                    call_native_guarded(NATIVE_GET_MELEE_TARGET_FOR_PED, buffer_6, 2u, &vector_30);
                    wide_4 = *(uint128 *)vector_30.m256_f32;
                    if (*(uint128 *)vector_30.m256_f32 == 0) {
                        wide_4 = 0u;
                    } else if (*(uint128 *)vector_30.m256_f32 != weapons_block_2f1a30) {
                        weapons_block_2f1a30 = *(uint128 *)vector_30.m256_f32;
                        weapon_ammo_native_result = call_native_int(NATIVE_GET_ENTITY_HEALTH, (int128 *)&vector_30, 2, 0, 0, 0);
                        weapons_int_2f1a4c = 0;
                        wide_4 = *(uint128 *)vector_30.m256_f32;
                    }
                    if (wide_4 != 0)
                        weapons_int_2f1a44 = menu_frame_counter;
                    if (!get_entity_from_handle(&weapons_block_2f1a30) || (uint32)(menu_frame_counter - weapons_int_2f1a44) > 0x1E) {
                    LABEL_238:
                        value_48 = 0;
                        if (weapons_int_2f1850 > 0 && weapons_int_2f1850 <= 9)
                            value_48 = weapons_int_2f1850;
                        value_49 = weapons_int_2f1858[0];
                        if (value_48 == weapons_int_2f185c) {
                            switch (weapons_int_2f1858[0]) {
                            case 3:
                                get_camera_position_rotation(buffer_4, &vector_30);
                                if (explosive_retry_count && get_entity_from_handle(&explosive_entity)) {
                                    --explosive_retry_count;
                                    vector_25.m128_i32[1] = 0;
                                    vector_25.m128_f32[0] = 35.0 * vector_30.m256_f32[0];
                                    set_entity_velocity(&explosive_entity, 0, 35.0 * vector_30.m256_f32[0], 35.0 * vector_30.m256_f32[1],
                                                        (float)(35.0 * vector_30.m256_f32[2]) + 3.0);
                                }
                                if (!entity_8 && (uint32)(menu_frame_counter - weapons_int_2f1864) >= 8 &&
                                    (call_native_int(NATIVE_IS_PED_SHOOTING, &model_hash_3, 2, 0, 0, 0) & 1) != 0 &&
                                    (uint32)has_free_script_handle_slots()) {
                                    item_table_index = find_item_table_index(explosive_model_hash);
                                    vector_26.m128_i32[0] = 1075838976;
                                    vector_26.m128_i32[1] = 1075838976;
                                    vector_26.m128_i32[2] = 1075838976;
                                    vector_26.m128_i32[3] = 1075838976;
                                    vector_25.m128_u64[0] = LOW32(amount_25);
                                    vector_25.m128_f32[0] = amount_25 + 0.40000001;
                                    *(uint64 *)&wide_7 =
                                        v_fmadd213ps(vector_26, (Vec128) * (uint64 *)vector_30.m256_f32, (Vec128)value_109).m128_u64[0];
                                    *((float *)&wide_7 + 2) = (float)(vector_30.m256_f32[2] * 2.5) + (float)(amount_25 + 0.40000001);
                                    if (item_table_index != 0 && game_global_pointer_4 != 0) {
                                        explosion =
                                            create_explosion(item_table_index, &wide_7, game_global_pointer_4, &explosive_model_request);
                                        weapons_int_2f1864 = menu_frame_counter;
                                        if (explosion) {
                                            value_61 = 4 * (weapons_int_2f1908++ & 7u);
                                            pointer_3 = (int128 *)&weapons_int_2f1858[value_61 + 8];
                                            delete_entity_by_handle(pointer_3);
                                            get_entity_script_handle(explosion, pointer_3);
                                            vector_25 = (Vec128)*pointer_3;
                                            explosive_entity = *pointer_3;
                                            explosive_retry_count = 3;
                                        }
                                    } else {
                                        weapons_int_2f1864 = menu_frame_counter;
                                    }
                                }
                                break;
                            case 2:
                                vector_25.m128_u64[0] = 0;
                                memset(buffer_4, 0, 32);
                                *(uint64 *)vector_30.m256_f32 = explosive_model_request;
                                *(uint64 *)&vector_30.m256_f32[2] = (uint32)weapons_int_2f1918;
                                call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &vector_30, 2u, buffer_4);
                                if ((buffer_4[0] & 1) != 0) {
                                    weapons_int_2f1858[0] = 3;
                                    play_ui_sound(3);
                                } else if ((uint32)++weapon_wait_frame_count >= 0x12D) {
                                    weapons_int_2f1850 = 0;
                                    text_6 = "The outfit did not load in time";
                                LABEL_261:
                                    text_7 = translate_text(text_6);
                                    show_refusal_message(text_7);
                                }
                                break;
                            case 1:
                                if ((uint32)call_native_one_argument(NATIVE_HAS_MODEL_LOADED, explosive_model_hash)) {
                                    vector_25.m128_u64[0] = 0;
                                    memset(buffer_4, 0, 32);
                                    explosive_model_request = game_2EC0430(explosive_model_hash, 0);
                                    weapons_int_2f1918 = value_53;
                                    if ((uint32)explosive_model_request) {
                                        vector_25.m128_u64[0] = *(uint64 *)buffer_4;
                                        game_1D07E80(&explosive_model_request, 0, &weapons_data_2f1a90, value_50, value_51, value_52,
                                                     *(double *)buffer_4, *(uint32 *)buffer_4, *(uint32 *)&buffer_4[8],
                                                     *(uint32 *)&buffer_4[16], *(uint32 *)&buffer_4[24], *(uint32 *)buffer_4,
                                                     *(uint32 *)&buffer_4[8], *(uint32 *)&buffer_4[16], *(uint32 *)&buffer_4[24]);
                                        weapons_int_2f1858[0] = 2;
                                    LABEL_257:
                                        weapon_wait_frame_count = 0;
                                        break;
                                    }
                                    text_6 = "This model has no outfit";
                                    weapons_int_2f1850 = 0;
                                    goto LABEL_261;
                                }
                                if ((uint32)++weapon_wait_frame_count >= 0x12D) {
                                    weapons_int_2f1850 = 0;
                                    text_6 = "The model did not load in time";
                                    goto LABEL_261;
                                }
                                break;
                            default:
                                break;
                            }
                        } else {
                            if (weapons_int_2f1858[0] >= 2) {
                                game_2EEE7D0(&explosive_model_request);
                                value_49 = weapons_int_2f1858[0];
                            }
                            if (value_49 > 0)
                                call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, explosive_model_hash);
                            weapons_int_2f1858[0] = 0;
                            if (!value_48) {
                                for (mm = 0; mm != 32; mm += 4)
                                    delete_entity_by_handle((int128 *)&weapons_int_2f1858[mm + 8]);
                            }
                            weapons_int_2f185c = value_48;
                            explosive_retry_count = 0;
                            value_54 = weapons_data_27b5d0[value_48];
                            *(uint128 *)vector_30.m256_f32 = (uint64)value_54;
                            if (value_48) {
                                if ((uint32)call_native_one_argument(NATIVE_IS_MODEL_VALID, value_54) &&
                                    (uint32)call_native_one_argument(NATIVE_IS_MODEL_A_PED, value_54)) {
                                    call_native_guarded(NATIVE_REQUEST_MODEL, &vector_30, 2u, buffer_4);
                                    explosive_model_hash = value_54;
                                    weapons_int_2f1858[0] = 1;
                                    goto LABEL_257;
                                }
                                weapons_int_2f1850 = 0;
                                text_6 = "Not a valid ped model";
                                goto LABEL_261;
                            }
                        }
                        if ((uint32)weapon_effect_switch_pair) {
                            value_88 = model_hash_3;
                            if (!int_2e0bd0[0])
                                goto LABEL_495;
                            value_89 = weapons_long_2e0be8;
                            if (weapons_long_2e0be8 == (uint64)model_hash_3) {
                                value_90 = weapons_long_2e0bf0;
                                if (weapons_long_2e0bf0 == *((uint64 *)&model_hash_3 + 1))
                                    goto LABEL_494;
                            }
                        } else {
                            if (!int_2e0bd0[0])
                                goto LABEL_491;
                            value_89 = weapons_long_2e0be8;
                        }
                        *(uint64 *)buffer_4 = value_89;
                        *(uint64 *)&buffer_4[8] = weapons_long_2e0bf0;
                        if (get_entity_from_handle(&weapons_long_2e0be8)) {
                            text_1 = (char *)&weapons_data_2e0bd4;
                            for (nn = 0; nn != 4; nn += 2) {
                                value_91 = *text_1;
                                *(uint64 *)&buffer_4[16] = *(uint16 *)((char *)&weapons_data_27b620 + nn);
                                *(uint64 *)&buffer_4[24] = value_91;
                                call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, buffer_4, 4u, &vector_30);
                                ++text_1;
                            }
                            if (weapons_byte_2e0bd6)
                                vector_31.m128_i32[0] = get_interior_at_entity(&weapons_long_2e0be8);
                            else
                                vector_31.m128_i32[0] = 0;
                            for (i1 = 0; i1 != 2; ++i1) {
                                value_92 = (uint8)weapons_byte_2e0bd6;
                                if (_bittest(&value_92, i1)) {
                                    if ((uint32)(menu_frame_counter - int_2e0bd0[i1 + 4]) < 0x1E ||
                                        (value_93 = int_2e0bd0[i1 + 2]) != 0 && vector_31.m128_i32[0] == value_93) {
                                        value_94 = 0;
                                        value_95 = NATIVE_DISABLE_WEAPON_SELECTION_FOR_PED;
                                        if (!i1)
                                            value_94 = 197;
                                        *(uint64 *)&buffer_4[16] = value_94;
                                        *(uint64 *)&buffer_4[24] = i1 ^ 1;
                                        if (!i1)
                                            value_95 = NATIVE_SET_PED_CONFIG_FLAG;
                                        call_native_guarded(value_95, buffer_4, 4u, &vector_30);
                                    }
                                }
                            }
                        }
                        pointer_5 = (Vec128 *)&weapons_data_2e0bf8;
                        for (i2 = 0; i2 != 8; ++i2) {
                            if (get_entity_from_handle(pointer_5)) {
                                vector_25 = *pointer_5;
                                value_96 = (uint32)int_2e0bd0[i2 + 44];
                                *(Vec128 *)buffer_4 = *pointer_5;
                                *(uint64 *)&buffer_4[16] = value_96;
                                *(uint64 *)&buffer_4[24] = 0;
                                call_native_guarded(NATIVE_SET_ENTITY_PROOFS, buffer_4, 4u, &vector_30);
                                *(uint64 *)&buffer_4[16] = *((char *)&int_2e0bd0[42] + i2);
                                call_native_guarded(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, buffer_4, 3u, &vector_30);
                            }
                            ++pointer_5;
                        }
                        memset((Vec256 *)int_2e0bd0, 0, 0xD8u);
                    LABEL_491:
                        if (!(uint32)weapon_effect_switch_pair)
                            goto LABEL_509;
                        value_88 = model_hash_3;
                        if (int_2e0bd0[0]) {
                            value_90 = *((uint64 *)&model_hash_3 + 1);
                        LABEL_494:
                            value_97 = 0;
                            goto LABEL_496;
                        }
                    LABEL_495:
                        value_90 = *((uint64 *)&model_hash_3 + 1);
                        value_97 = 1;
                        int_2e0bd0[0] = 1;
                        weapons_long_2e0be8 = value_88;
                        weapons_long_2e0bf0 = *((uint64 *)&model_hash_3 + 1);
                    LABEL_496:
                        value_98 = 0;
                        pointer_6 = (uint16 *)&weapons_data_27b620;
                        *(uint64 *)buffer_4 = value_88;
                        *(uint64 *)&buffer_4[8] = value_90;
                        vector_32.m128_i32[0] = game_blocking_state_flags;
                        vector_31.m128_u64[0] = ((game_blocking_state_flags & 0x3C) == 0) + 2LL;
                        while (vector_31.m128_u64[0] != value_98 && (value_97 || menu_frame_counter % 0x1Eu == 3)) {
                            *(uint64 *)&buffer_4[16] = *pointer_6;
                            call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, buffer_4, 3u, &vector_30);
                            value_99 = LOW8(vector_30.m256_f32[0]) & 1;
                            value_100 = value_98 < 2;
                            if (value_98 <= 1 && (uint8)value_97 | (value_99 != value_100)) {
                                *((uint8 *)&int_2e0bd0[1] + value_98) = value_99;
                            } else if (value_99 != value_100) {
                                weapons_byte_2e0bd6 |= 1u;
                                weapons_int_2e0bd8 = get_interior_at_entity(&model_hash_3);
                                weapons_int_2e0be0 = menu_frame_counter;
                            }
                            if (value_99 != value_100) {
                                *(uint64 *)&buffer_4[24] = value_98 < 2;
                                call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, buffer_4, 4u, &vector_30);
                            }
                            ++value_98;
                            ++pointer_6;
                        }
                        if ((vector_32.m128_i8[0] & 0x3C) == 0) {
                            *(uint64 *)&buffer_4[16] = 0;
                            call_native_guarded(NATIVE_IS_WEAPON_SELECTION_DISABLED_FOR_PED, buffer_4, 3u, &vector_30);
                            if ((LOW8(vector_30.m256_f32[0]) & 1) != 0 && (uint32)(menu_frame_counter - weapons_int_2e0be4) >= 0xF) {
                                *(uint64 *)&buffer_4[16] = 0;
                                call_native_guarded(NATIVE_ENABLE_WEAPON_SELECTION_FOR_PED, buffer_4, 3u, &vector_30);
                                weapons_byte_2e0bd6 |= 2u;
                                weapons_int_2e0bdc = get_interior_at_entity(&model_hash_3);
                                weapons_int_2e0be4 = menu_frame_counter;
                            }
                            if (!is_menu_open) {
                                for (i3 = 0; i3 != 20; i3 += 4) {
                                    value_103 = *(uint32 *)((char *)&weapons_data_27b630 + i3);
                                    *(uint64 *)buffer_4 = 0;
                                    *(uint64 *)&buffer_4[8] = value_103;
                                    *(uint64 *)&buffer_4[16] = 0;
                                    call_native_guarded(NATIVE_ENABLE_CONTROL_ACTION, buffer_4, 3u, &vector_30);
                                }
                            }
                            is_ped_shooting = call_native_int(NATIVE_IS_PED_SHOOTING, &model_hash_3, 2, 0, 0, 0);
                            value_101 = weapons_int_2e0ca4;
                            weapons_int_2e0ca4 = is_ped_shooting & 1;
                            if ((is_ped_shooting & 1) != 0 && !value_101) {
                                buffer_6[0] = 0u;
                                get_camera_position_rotation(buffer_5, model_hash_2);
                                vector_25.m128_u64[0] = 1056964608;
                                for (i4 = 0; i4 != 3; ++i4) {
                                    wide_5 = LOW32(model_hash_2[i4]);
                                    amount_21 = *((float *)buffer_5 + i4);
                                    model_hash[i4] = (float)(*(float *)&wide_5 * 300.0) + amount_21;
                                    buffer_3[i4] = (float)(*(float *)&wide_5 * 0.5) + amount_21;
                                }
                                if ((uint32)cast_ray((int)buffer_3, (int)model_hash, 31, (int)&model_hash_3, (int)&wide_7, (int)buffer_6)) {
                                    entity_5 = get_entity_from_handle(buffer_6);
                                    if (entity_5) {
                                        if ((AT(uint8, entity_5, 48) & 0xFE) == 2) {
                                            entity_can_be_damaged = call_native_int(NATIVE_GET_ENTITY_CAN_BE_DAMAGED, buffer_6, 2, 0, 0, 0);
                                            entity_proofs = call_native_int(NATIVE_GET_ENTITY_PROOFS, buffer_6, 2, 0, 0, 0);
                                            if (int_2ceabc) {
                                                for (i5 = 0; i5 != 1792; i5 += 112) {
                                                    if (*(uint32 *)((char *)&data_2e0140 + i5 + 16) &&
                                                        are_handles_equal((char *)&data_2e0140 + i5, buffer_6))
                                                        goto LABEL_509;
                                                }
                                            }
                                            value_104 = entity_can_be_damaged & 1;
                                            if (value_104 == 0 || entity_proofs != 0) {
                                                for (i6 = 0; i6 != 32; i6 += 4) {
                                                    if (*(uint128 *)&int_2e0bd0[i6 + 10] == buffer_6[0])
                                                        goto LABEL_509;
                                                }
                                                value_105 = weapons_int_2e0ca0++ & 7;
                                                pointer_7 = (uint64 *)((char *)&int_2e0bd0[10] + (uint32)(16 * value_105));
                                                if (get_entity_from_handle(pointer_7)) {
                                                    value_106 = (uint32)int_2e0bd0[value_105 + 44];
                                                    *(uint128 *)buffer_4 = *(uint128 *)pointer_7;
                                                    *(uint64 *)&buffer_4[16] = value_106;
                                                    *(uint64 *)&buffer_4[24] = 0;
                                                    call_native_guarded(NATIVE_SET_ENTITY_PROOFS, buffer_4, 4u, &vector_30);
                                                    *(uint64 *)&buffer_4[16] = *((char *)&int_2e0bd0[42] + value_105);
                                                    call_native_guarded(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, buffer_4, 3u, &vector_30);
                                                }
                                                wide_6 = buffer_6[0];
                                                vector_25.m128_u64[0] = 0;
                                                *pointer_7 = *(uint64 *)&buffer_6[0];
                                                *(uint64 *)((char *)&int_2e0bd0[12] + (uint32)(16 * value_105)) = *((uint64 *)&wide_6 + 1);
                                                *((uint8 *)&int_2e0bd0[42] + value_105) = value_104;
                                                int_2e0bd0[value_105 + 44] = entity_proofs;
                                                *(uint128 *)buffer_4 = wide_6;
                                                *(uint128 *)&buffer_4[16] = 0u;
                                                call_native_guarded(NATIVE_SET_ENTITY_PROOFS, buffer_4, 4u, &vector_30);
                                                *(uint64 *)&buffer_4[16] = 1;
                                                call_native_guarded(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, buffer_4, 3u, &vector_30);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    LABEL_509:
                        if (!weapon_protection_request || (game_blocking_state_flags & 0x3C) != 0) {
                            if (weapons_int_2f1aa0 && !weapon_protection_request) {
                                for (i7 = 0; i7 != 896; i7 += 56) {
                                    if (*(uint32 *)((char *)&protected_ped_list + i7 + 16))
                                        remove_ped_protection((int128 *)((char *)&protected_ped_list + i7), *(double *)vector_25.m128_u64);
                                }
                            }
                            result = (uint32)weapon_protection_request;
                            weapons_int_2f1aa0 = weapon_protection_request;
                            return result;
                        }
                        weapons_int_2f1aa0 = 1;
                        if (player_protection_mode)
                            goto LABEL_525;
                        *(uint64 *)vector_30.m256_f32 = 0;
                        *(uint64 *)buffer_4 = "LEONIDA_HURT";
                        *(uint64 *)&buffer_4[8] = &weapon_effect_choice;
                        call_native_guarded(NATIVE_ADD_RELATIONSHIP_GROUP, buffer_4, 2u, &vector_30);
                        player_protection_mode = weapon_effect_choice == 0 ? -1 : weapon_effect_choice;
                        write_log_line("hurt protected: relationship group %x", weapon_effect_choice);
                        if (player_protection_mode) {
                            if (player_protection_mode != -1) {
                            LABEL_525:
                                if (menu_frame_counter % 0x1Eu == 13) {
                                    wide_7 = 0u;
                                    wide_8 = 0u;
                                    memset(buffer_6, 0, sizeof(buffer_6));
                                    call_native_guarded(NATIVE_PLAYER_PED_ID, 0, 0, &wide_7);
                                    *(uint128 *)buffer_4 = wide_7;
                                    call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, buffer_4, 2u, buffer_6);
                                    value_102 = LOW32(buffer_6[0]);
                                    if (LOW32(buffer_6[0])) {
                                        *(uint64 *)buffer_4 = 3;
                                        *(uint64 *)&buffer_4[8] = (uint32)player_protection_mode;
                                        *(uint64 *)&buffer_4[16] = LOW32(buffer_6[0]);
                                        call_native_guarded(NATIVE_SET_RELATIONSHIP_BETWEEN_GROUPS, buffer_4, 3u, &vector_30);
                                        *(uint64 *)buffer_4 = 3;
                                        *(uint64 *)&buffer_4[8] = value_102;
                                        *(uint64 *)&buffer_4[16] = (uint32)player_protection_mode;
                                        call_native_guarded(NATIVE_SET_RELATIONSHIP_BETWEEN_GROUPS, buffer_4, 3u, &vector_30);
                                    }
                                }
                                goto LABEL_548;
                            }
                            player_protection_mode = 0;
                        }
                    LABEL_548:
                        if (menu_frame_counter % 0x1Eu == 7 && *(uint128 *)vector_28.m256_f32 != 0)
                            unprotect_ped_for_damage(&vector_28, game_global_pointer_4);
                        if (_bittest(&pressed_pad_buttons, 8u)) {
                            wide_7 = 0u;
                            wide_8 = 0u;
                            *(uint64 *)buffer_4 = call_native_no_result_buffer(NATIVE_GET_PLAYER_INDEX, 0, 0);
                            *(uint64 *)&buffer_4[8] = &wide_7;
                            call_native_guarded(NATIVE_GET_PLAYER_TARGET_ENTITY, buffer_4, 2u, &vector_30);
                            if ((LOW8(vector_30.m256_f32[0]) & 1) != 0 && wide_7 != 0)
                                unprotect_ped_for_damage(&wide_7, game_global_pointer_4);
                        }
                        *(uint128 *)buffer_4 = model_hash_3;
                        *(uint128 *)vector_30.m256_f32 = 0u;
                        call_native_guarded(NATIVE_GET_MELEE_TARGET_FOR_PED, buffer_4, 2u, &vector_30);
                        if (*(uint128 *)vector_30.m256_f32 != 0) {
                            wide_7 = *(uint128 *)vector_30.m256_f32;
                            unprotect_ped_for_damage(&wide_7, game_global_pointer_4);
                        }
                        amount_22 = *(double *)&model_hash_3;
                        *(uint64 *)vector_30.m256_f32 = 0;
                        *(uint128 *)buffer_4 = model_hash_3;
                        *(uint64 *)&buffer_4[16] = 33;
                        result = menu_frame_counter / 0x1Eu;
                        if (menu_frame_counter % 0x1Eu == 11) {
                            result = call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, buffer_4, 3u, &vector_30);
                            if ((LOW8(vector_30.m256_f32[0]) & 1) == 0) {
                                *(uint64 *)&buffer_4[24] = 1;
                                result = call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, buffer_4, 4u, &vector_30);
                            }
                        }
                        current_protected_ped_list = (Vec256 *)&protected_ped_list;
                        for (i8 = 0; i8 != 16; ++i8) {
                            if (current_protected_ped_list->m256i_i32[4]) {
                                entity_6 = get_entity_from_handle(current_protected_ped_list);
                                result = current_protected_ped_list->m256i_u32[4];
                                if ((uint32)result) {
                                    if (entity_6 && AT(uint32, entity_6, 156) == (uint32)result) {
                                        result = 15 * ((menu_frame_counter + (int)i8) / 0xFu) - menu_frame_counter;
                                        if ((uint32)result == (uint32)i8)
                                            result = protect_ped_from_harm((int128 *)current_protected_ped_list->m256i_i8, entity_6, 0, 0,
                                                                           amount_22);
                                    } else {
                                        result = (int64)memset(current_protected_ped_list, 0, 0x38u);
                                    }
                                }
                            }
                            current_protected_ped_list = (Vec256 *)((char *)current_protected_ped_list + 56);
                        }
                        return result;
                    }
                    get_entity_coords(&weapons_block_2f1a30, buffer_5);
                    entity_health = call_native_int(NATIVE_GET_ENTITY_HEALTH, &weapons_block_2f1a30, 2, 0, 0, 0);
                    value_77 = weapons_int_2f1a4c;
                    if (weapon_ammo_native_result > entity_health && weapons_int_2f1a4c == 0) {
                        if ((uint32)is_current_weapon_supported(&model_hash_3)) {
                            vector_25.m128_u64[0] = buffer_5[0];
                            vector_31 = (Vec128)(uint64)buffer_5[0];
                            vector_32 = (Vec128)value_109;
                            if (entity_health > 0 &&
                                (weapons_int_2f1820 ||
                                 weapons_int_2f1818 &&
                                     (call_native_int(NATIVE_IS_PED_RAGDOLL, &weapons_block_2f1a30, 2, 0, 0, 0) & 1) == 0)) {
                                *(uint128 *)buffer_4 = weapons_block_2f1a30;
                                *(uint64 *)&buffer_4[16] = 0;
                                *(uint128 *)&buffer_4[24] = model_hash_3;
                                vector_25.m128_u64[0] = 0;
                                *(uint128 *)&buffer_4[40] = 0u;
                                call_native_guarded(NATIVE_SET_ENTITY_HEALTH, buffer_4, 7u, &wide_7);
                            }
                            if (weapons_int_2f181c)
                                explode_with_player_protected(&model_hash_3, buffer_5);
                            if (!weapons_int_2f1818) {
                                weapons_int_2f1a4c = 0;
                                weapon_ammo_native_result = entity_health;
                                goto LABEL_238;
                            }
                            vector_25 = v_subps(vector_31, vector_32);
                            vector_27.m128_f32[0] = sqrtf((float)(vector_25.m128_f32[0] * vector_25.m128_f32[0]) +
                                                          AS_FLOAT(v_mulps(vector_25, vector_25).m128_i32[1])) +
                                                    0.0099999998;
                            vector_27.m128_f32[1] = vector_27.m128_f32[0];
                            vector_27.m128_f32[2] = vector_27.m128_f32[0];
                            vector_27.m128_f32[3] = vector_27.m128_f32[0];
                            vector_25.m128_u64[0] = v_divps(vector_25, vector_27).m128_u64[0];
                            weapon_direction_vector = vector_25.m128_u64[0];
                            weapons_int_2f1a4c = 4;
                            current_menu_frame_counter = menu_frame_counter;
                            weapons_int_2f1a48 = menu_frame_counter;
                            weapon_ammo_native_result = entity_health;
                        LABEL_395:
                            if (menu_frame_counter != current_menu_frame_counter) {
                                if (weapons_int_2cb274 <= 0)
                                    amount_19 = 1.0;
                                else
                                    amount_19 = weapons_int_2cb274 <= 10 ? (float)weapons_int_2cb274 : 10.0;
                                amount_20 = (float)(amount_19 * 4.0) + 6.0;
                                vector_25.m128_i32[1] = 0;
                                vector_25.m128_f32[0] = amount_20 * *(float *)&weapon_direction_vector;
                                set_entity_velocity(&weapons_block_2f1a30, 0, amount_20 * *(float *)&weapon_direction_vector,
                                                    amount_20 * *((float *)&weapon_direction_vector + 1), amount_19 + 2.0);
                                if (!--weapons_int_2f1a4c) {
                                    vector_25.m128_u64[0] = 0;
                                    weapons_block_2f1a30 = 0u;
                                }
                            }
                            goto LABEL_238;
                        }
                        value_77 = weapons_int_2f1a4c;
                    }
                    weapon_ammo_native_result = entity_health;
                    if (!value_77)
                        goto LABEL_238;
                    current_menu_frame_counter = weapons_int_2f1a48;
                    goto LABEL_395;
                }
            } else {
                set_entity_velocity(&weapon_target_entity, value_35 != 3,
                                    (float)((float)weapon_force_multiplier * 10.0) * *(float *)buffer_6,
                                    (float)((float)weapon_force_multiplier * 10.0) * *((float *)buffer_6 + 1),
                                    (float)((float)((float)weapon_force_multiplier * 10.0) * *((float *)buffer_6 + 2)) + 2.0);
            }
            held_weapon_action_handle = 0;
            goto LABEL_161;
        }
    }
    return result;
}

// Runs the game event for the weapon at a table index.
int64 give_weapon_by_index(int arg_1, uint32 ammo_to_add) {
    return trigger_game_script_event(arg_1, weapons_data_271260[arg_1], ammo_to_add);
}

// Gives a ped a weapon through a game script event and logs it.
int64 give_ped_weapon_by_hash(uint64 *pointer_1, int arg_1) {
    int64 value_1, entity, value_6, entity_2;
    int value_2;
    uint64 i, value_4, value_5;
    uint32 value_3, as_ped_thread;
    Vec128 vector_1;
    uint32 *pointer_2;
    uint16 *pointer_3;
    char buffer_1[20];
    uint64 *pointer_4;
    uint128 *pointer_5;

    value_1 = (*(uint64 *)GAME_C71EE78);
    pointer_4 = pointer_1;
    entity = get_entity_from_handle(pointer_1);
    value_2 = -1;
    pointer_2 = &data_26f930;
    for (i = 0; arg_1 && i < 0x6F; ++i) {
        if (*pointer_2 == arg_1)
            value_2 = i;
        pointer_2 += 7;
    }
    if (value_1)
        value_3 = (*(uint64 *)GAME_C71EE80);
    else
        value_3 = 0;
    value_4 = value_3;
    pointer_3 = (uint16 *)(value_1 + 16);
    as_ped_thread = 0;
    value_5 = 0;
    value_6 = 0;
    while (value_2 >= 0) {
        if (value_5 >= value_4 || (uint32)value_4 > 0xFFF || value_6) {
            if (entity && value_6 && *(uint64 *)value_6 == GAME_A72FA80) {
                pointer_5 = (uint128 *)(value_6 + 24);
                entity_2 = entity;
                memcpy(buffer_1, (char *)(value_6 + 24), sizeof(buffer_1));
                vector_1 = v_pmovsxwq((Vec128)0x1F40000u);
                AT(uint32, value_6, 24) = arg_1;
                vector_1.m128i_i32[0] = weapons_data_271260[value_2];
                AT(Vec128, value_6, 28) = vector_1;
                as_ped_thread = run_event_as_ped_thread(entity_2, 135732626);
                memcpy(pointer_5, buffer_1, 0x14u);
                write_log_line("arm %x spec %x: %d", *pointer_4, arg_1, as_ped_thread);
            }
            return as_ped_thread;
        }
        if (*((uint32 *)pointer_3 - 4) == 135732626 && *pointer_3 == 1)
            value_6 = **((uint64 **)pointer_3 - 1);
        else
            value_6 = 0;
        ++value_5;
        pointer_3 += 12;
    }
    return as_ped_thread;
}

// Probably: finds the next weapon in the player's inventory and optionally equips it.
int64 cycle_to_next_weapon(int128 *remote_player_record, int arg_1, int arg_2) {
    int64 player_inventory, player_inventory_2, value_1, i, value_5, result, value_7;
    uint32 value_2;
    uint64 value_3, value_4;
    int item_hash, weapon_index, vehicle_ped_is, value_6;

    player_inventory = get_player_inventory();
    player_inventory_2 = player_inventory;
    if (player_inventory) {
        value_1 = AT(uint64, player_inventory, 952);
        value_6 = AT(uint32, player_inventory, 8);
    } else {
        value_1 = 0;
        value_6 = 0;
    }
    vehicle_ped_is = get_vehicle_ped_is_in(remote_player_record);
    value_7 = 0;
    if (player_inventory_2) {
        value_2 = AT(uint32, player_inventory_2, 948);
        value_3 = 1024;
        if (value_2 < 0x400)
            value_3 = value_2;
    } else {
        value_3 = 0;
    }
    value_4 = 0;
    for (i = 0;; i = value_5) {
        if (!arg_1) {
            result = 0;
        LABEL_31:
            int_2f17a0 = 0;
            return result;
        }
        if (!(uint32)is_valid_pointer(value_1) || value_4 >= value_3)
            break;
        value_5 = *(uint64 *)(value_1 + 8 * value_4);
        if (!(uint32)is_valid_pointer(value_5))
            goto LABEL_20;
        if (AT(uint64, value_5, 72) != GAME_A7685F0)
            goto LABEL_20;
        if (AT(uint32, value_5, 88) != value_6)
            goto LABEL_20;
        item_hash = get_item_hash(value_5);
        weapon_index = find_weapon_index(item_hash);
        if (weapon_index < 0 || (uint32)classify_weapon_index(weapon_index) != arg_1)
            goto LABEL_20;
        if (AT(uint32, value_5, 92)) {
            value_7 = (uint32)value_7 | 2;
        LABEL_20:
            value_5 = i;
            goto LABEL_21;
        }
        value_7 = (uint32)value_7 | 1;
        if (i && (uint32)get_item_hash(i) != vehicle_ped_is)
            goto LABEL_20;
    LABEL_21:
        ++value_4;
    }
    if (!i) {
        result = value_7;
        goto LABEL_31;
    }
    int_2f17a0 = get_item_hash(i);
    if (arg_2)
        query_item_by_guid(remote_player_record, i);
    return value_7;
}

// Returns the amount for a table item, or 5 for a special range.
int64 get_table_item_ammo_room(int arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((uint64)(arg_1 - 59LL) > 0xFFFFFFFFFFFFFFFBLL)
        return 5;
    else
        return get_ammo_to_add(*((uint32 *)&data_26f930 + 7 * arg_1), 250, value_1);
}

// Returns how much ammo can be added, limited by the maximum.
int64 get_ammo_to_add(int arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_3;
    int64 value_2, value_4, value_5, value_6, player_inventory, value_8, player_inventory_2, value_9, value_10;
    int value_7;
    int64 *pointer_1;

    value_1 = arg_2;
    value_2 = game_1ED7BE0(arg_1, arg_2, arg_3);
    value_3 = 0;
    if ((uint32)is_valid_pointer(value_2))
        value_4 = AT(uint64, value_2, 40);
    else
        value_4 = 0;
    if ((uint32)is_valid_pointer(value_4) && AT(uint16, value_4, 272)) {
        pointer_1 = *(int64 **)(value_4 + 264);
        value_3 = 0;
        if ((uint32)is_valid_pointer(pointer_1) && (value_5 = *pointer_1, (uint32)is_valid_pointer(value_5)))
            value_6 = AT(uint64, value_5, 40);
        else
            value_6 = 0;
        if ((uint32)is_valid_pointer(value_6)) {
            value_7 = AT(uint32, value_6, 28);
            if (value_7) {
                player_inventory = get_player_inventory();
                if (player_inventory) {
                    value_8 = AT(uint64, player_inventory, 408);
                    player_inventory_2 = player_inventory;
                    if ((uint32)is_valid_pointer(value_8)) {
                        value_9 = game_42B0080(value_8, value_7, 0);
                        if (value_9 == -1) {
                            value_10 = (uint32)arg_2;
                        } else {
                            value_10 = value_9 - (int)game_834A90(player_inventory_2 + 400, value_7);
                            if (value_10 < (uint32)arg_2)
                                value_1 = value_10;
                        }
                        value_3 = 0;
                        if (value_10 > 0)
                            return value_1;
                    }
                }
            }
        }
    }
    return value_3;
}

// ============================================================================
//  Weapon Info
// ============================================================================

// Walks an entity's current slot to the object of type 1 it holds, if valid.
int64 get_entity_weapon_object(int64 arg_1) {
    int64 value_1, value_2, value_3, result;
    int is_valid;

    value_1 = AT(uint64, arg_1, 216);
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    value_2 = *(uint8 *)(value_1 + (*(uint64 *)GAME_EA7DAC8) + 192);
    value_3 = value_2 == 255 ? 0LL : *(uint64 *)(value_1 + 8 * value_2 + 16);
    if (!(uint32)is_valid_pointer(value_3) || AT(uint8, value_3, 240) != 1 || !(uint32)is_valid_pointer(AT(uint64, value_3, 32)))
        return 0;
    is_valid = is_valid_pointer(AT(uint64, value_3, 104));
    result = 0;
    if (is_valid)
        return value_3;
    return result;
}

// Returns a validated object from a ped component.
int64 get_ped_weapon_manager(int64 arg_1) {
    int64 entity_component_checked, value_1, result;
    int is_valid;

    entity_component_checked = get_entity_component_checked((int64 (*)(uint64))game_798130, arg_1);
    if (entity_component_checked)
        value_1 = game_792A50(entity_component_checked + 5136, 0);
    else
        value_1 = 0;
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    is_valid = is_valid_pointer(AT(uint64, value_1, 832));
    result = 0;
    if (is_valid)
        return value_1;
    return result;
}

// Finds a weapon hash in the table of 111 entries.
int64 find_weapon_index(int item_hash) {
    int64 value_1, result;
    uint32 *pointer_1;

    pointer_1 = &data_26f930;
    value_1 = 0;
    result = -1;
    while (value_1 != 111) {
        if (*pointer_1 == item_hash)
            return (uint32)value_1;
        ++value_1;
        pointer_1 += 7;
    }
    return result;
}

// Probably: tests weapon flag bits to classify how it fires.
int64 is_instant_hit_weapon(uint32 arg_1) {
    int64 result;

    result = 0;
    if ((arg_1 & 0x8000u) == 0) {
        if ((arg_1 & 0x10000) != 0)
            LOW8(result) = arg_1 < 0x4000000;
        else
            LOW8(result) = arg_1 < 0x7C0000 || (arg_1 & 0x20000) != 0;
        return (uint8)result;
    }
    return result;
}

// Copies the damage and range values of a weapon from the game table.
int64 read_weapon_stats(uint32 arg_1, int64 text) {
    int64 game_global_pointer, value_2, value_3;
    uint32 value_1;
    int128 wide_1;
    float amount_1;

    game_global_pointer = read_game_global_pointer(GAME_DB455F0);
    value_1 = 0;
    if (game_global_pointer && arg_1 < (*(uint64 *)GAME_DB455F8)) {
        value_2 = 192LL * arg_1;
        wide_1 = *(uint128 *)(game_global_pointer + value_2 + 4);
        value_3 = *(uint64 *)(game_global_pointer + value_2 + 32);
        amount_1 = maxf(*(float *)(game_global_pointer + value_2 + 48), *(float *)&wide_1);
        *(uint128 *)text = wide_1;
        AT(uint64, text, 16) = value_3;
        AT(float, text, 24) = amount_1;
        return 1;
    }
    return value_1;
}

// Returns the weapon's damage, scaled by one of two multipliers.
float get_weapon_damage_value(int64 text, int64 text_2) {
    return AT(float, text_2, 24) * *(float *)(text + 4LL * ((AT(uint8, text_2, 44) & 0x10) == 0) + 16);
}

// Checks that a weapon's table entry has no blast or special values.
int64 is_plain_bullet_weapon(uint32 arg_1) {
    int64 game_global_pointer, value_1;
    int64 result;

    game_global_pointer = read_game_global_pointer(GAME_DB455F0);
    result = 0;
    if (game_global_pointer) {
        if (arg_1 < (*(uint64 *)GAME_DB455F8)) {
            value_1 = 192LL * arg_1;
            if (*(float *)(game_global_pointer + value_1 + 68) <= 0.0 && *(float *)(game_global_pointer + value_1 + 52) <= 0.0)
                return *(uint8 *)(game_global_pointer + value_1 + 133) == 0;
        }
    }
    return result;
}

// Returns a ped's current object and slot number below five.
int64 get_ped_weapon_object(int64 entity, int *pointer_1) {
    int64 entity_extension, value_1;
    int value_2;

    if ((uint32)is_entity_vehicle(entity))
        entity_extension = get_entity_extension(entity, 0x12u);
    else
        entity_extension = 0;
    if ((uint32)is_valid_pointer(entity_extension))
        value_1 = AT(uint64, entity_extension, 240);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1) && (value_2 = AT(uint32, entity_extension, 236), value_2 < 5)) {
        *pointer_1 = value_2;
        if (value_2)
            return value_1;
    } else {
        *pointer_1 = 0;
    }
    return 0;
}

// Looks up a weapon index and classifies it.
int64 is_weapon_hash_usable(int64 item_hash) {
    int weapon_index;

    weapon_index = find_weapon_index(item_hash);
    if (weapon_index < 0)
        return 0;
    else
        return classify_weapon_index(weapon_index);
}

// Returns a class from 0 to 2 for a weapon table index.
int64 classify_weapon_index(int weapon_index) {
    int64 result, value_2;
    uint64 value_1;
    int value_3;

    if ((uint64)(weapon_index - 64LL) < 0x28)
        return 1;
    value_1 = (uint32)(weapon_index - 55);
    if ((uint32)value_1 > 0x37 || (value_2 = 0xFE00000000000FLL, result = 0, !_bittest64(&value_2, value_1))) {
        value_3 = weapons_data_272fba[weapon_index >> 3];
        return 2 - ((uint32)_bittest(&value_3, weapon_index & 7) - 1);
    }
    return result;
}

// Probably: checks whether the weapon index is in two ranges.
int64 is_long_gun_weapon(int64 vehicle_ped_is) {
    int weapon_index;

    weapon_index = find_weapon_index(vehicle_ped_is);
    if (weapon_index < 0)
        return 0;
    if ((uint32)(weapon_index - 64) >= 0x1C)
        return (uint32)(weapon_index - 92) < 0xC;
    return 1;
}

// Records an item's original value in a list of up to 20 before it is changed.
char remember_item_original_value(uint32 arg_1, int64 arg_2) {
    int64 current_saved_item_original_count, value_1, item_info;
    uint32 *current_saved_item_original_values;

    current_saved_item_original_count = (uint32)saved_item_original_count;
    current_saved_item_original_values = &saved_item_original_values;
    value_1 = 0;
    item_info = saved_item_original_count & (uint32) ~(saved_item_original_count >> 31);
    while (item_info != value_1) {
        if (*current_saved_item_original_values == arg_1) {
            LOW32(item_info) = value_1;
            break;
        }
        ++value_1;
        current_saved_item_original_values += 2;
    }
    LOW8(item_info) = (uint32)item_info == saved_item_original_count && (uint32)item_info < 0x14;
    if ((uint8)item_info == 1) {
        item_info = find_item_info_by_hash(arg_1);
        if (item_info) {
            *((uint32 *)&saved_item_original_values + 2 * current_saved_item_original_count) = arg_1;
            LOW16(item_info) = AT(uint16, item_info, 48);
            *((uint16 *)&saved_item_original_values + 4 * current_saved_item_original_count + 2) = item_info;
            *((uint16 *)&saved_item_original_values + 4 * current_saved_item_original_count + 3) = arg_2;
            saved_item_original_count = current_saved_item_original_count + 1;
        }
    }
    return item_info;
}

// Checks the held weapon is flagged in the item table.
int64 is_current_weapon_supported(int64 model_hash) {
    int vehicle_ped_is;
    uint32 value_1;
    uint64 i;
    char *text_1;

    vehicle_ped_is = get_vehicle_ped_is_in((int128 *)model_hash);
    value_1 = 1;
    if (vehicle_ped_is && vehicle_ped_is != 1435859023)
        value_1 = vehicle_ped_is == -1569615261;
    text_1 = (char *)&data_26f930;
    for (i = 0; i <= 0x6E && !value_1; ++i) {
        value_1 = 0;
        if (*(uint32 *)text_1 == vehicle_ped_is)
            value_1 = text_1[25] & 1;
        text_1 += 28;
    }
    return value_1;
}

// Removes a ped's damage protections and logs what was set. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
uint8 *unprotect_ped_for_damage(uint64 *pointer_1, uint8 *game_global_pointer) {
    double amount_1;
    uint32 value_1;
    int64 value_2, value_3;
    uint8 *result;
    uint8 *ped_2;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    result = (uint8 *)get_entity_from_handle(pointer_1);
    if (result) {
        ped_2 = result;
        if (result != game_global_pointer && result[48] == 3) {
            result = (uint8 *)is_ped_safe_to_use(result);
            if ((uint32)result) {
                result = (uint8 *)get_story_character_kind(ped_2);
                if (!(uint32)result) {
                    value_1 = *((uint32 *)ped_2 + 39);
                    result = (uint8 *)game_9F3320(value_1);
                    if (result) {
                        value_2 = 16;
                        result = &protected_ped_list;
                        while (value_2 != 912) {
                            if (*(uint32 *)((char *)&protected_ped_list + value_2) == value_1 &&
                                *(uint64 *)((char *)&protected_ped_list + value_2 - 16) == *pointer_1)
                                return result;
                            value_2 += 56;
                        }
                        value_3 = 56LL * (weapons_int_2f1aa8++ & 0xF);
                        text_1 = (char *)&protected_ped_list + value_3;
                        if (*(uint32 *)((char *)&protected_ped_list + value_3 + 16))
                            remove_ped_protection((int128 *)((char *)&protected_ped_list + value_3), amount_1);
                        *(uint64 *)text_1 = *pointer_1;
                        *((uint64 *)text_1 + 1) = pointer_1[1];
                        *((uint32 *)text_1 + 4) = value_1;
                        text_1[54] = 0;
                        protect_ped_from_harm((int128 *)text_1, ped_2, 1u, 0, amount_1);
                        return (uint8 *)write_log_line("hurt protected: ped %x unlocked (proofs %x/%x, max injury %d, pcf %x, group %x)",
                                                       value_1, *((uint32 *)text_1 + 5), *((uint32 *)text_1 + 6), *((uint32 *)text_1 + 12),
                                                       (uint8)text_1[52], *((uint32 *)text_1 + 9));
                    }
                }
            }
        }
    }
    return result;
}

// Checks a hash against a short or longer list.
int64 is_hash_in_list(int arg_1, int arg_2) {
    int64 result, i;

    result = 0;
    for (i = 0; 16 * (uint32)(arg_2 != 0) + 20LL != i; i += 4) {
        if (arg_1 == *(uint32 *)((char *)&weapons_data_27b800 + i))
            return 1;
    }
    return result;
}

// Probably: returns the model data object only if it belongs to the given owner.
int64 get_owned_weapon_object(int64 arg_1, int64 arg_2) {
    int64 value_1, result;

    if (arg_1)
        value_1 = game_417710(AT(uint32, arg_1, 156));
    else
        value_1 = 0;
    if (!(uint32)is_valid_pointer(value_1))
        return 0;
    result = 0;
    if (AT(uint64, value_1, 16) == arg_2)
        return value_1;
    return result;
}

// Returns the flag byte of a weapon from the item table.
int64 get_weapon_type_flags(int vehicle_ped_is) {
    int64 result, i;

    result = 16;
    for (i = 0; i != 3108; i += 28) {
        if (*(uint32 *)((char *)&data_26f930 + i) == vehicle_ped_is)
            result = *((uint8 *)&data_26f930 + i + 25);
    }
    if (vehicle_ped_is == 1435859023)
        result = 16;
    if (!vehicle_ped_is)
        result = 16;
    if (vehicle_ped_is == -1569615261)
        return 16;
    return result;
}

// Returns a flags address inside the ped's current weapon object.
int64 get_weapon_flags_pointer(int64 entity) {
    int64 value_1, value_2, result, value_3, value_5, value_6;
    uint64 value_4;
    int is_valid;

    value_1 = game_8D3E50(AT(uint32, entity, 156));
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 48);
    else
        value_2 = 0;
    if (!(uint32)is_valid_pointer(value_2) || value_2 + 6LL * (*(uint64 *)GAME_C54EF60) == -24)
        return 0;
    result = 0;
    value_3 = 0;
    while (value_3 != 6) {
        value_4 = *(uint8 *)(value_2 + 6LL * (*(uint64 *)GAME_C54EF60) + 24 + value_3++);
        if (value_4 <= 0x1D) {
            value_5 = *(uint64 *)(value_2 + 8 * value_4 + 160);
            is_valid = is_valid_pointer(value_5);
            value_6 = value_5 + 1612;
            result = 0;
            if (is_valid)
                return value_6;
            return result;
        }
    }
    return result;
}

// Probably: returns the current weapon object if it is one of two hashes and has valid values.
int64 get_held_special_weapon(int64 arg_1) {
    int64 result;
    int value_1;

    result = get_vehicle_pool_entry(arg_1);
    if (!result)
        return 0;
    value_1 = AT(uint32, result, 136);
    if (value_1 != 2062723350 && value_1 != -718766388)
        return 0;
    if (AT(float, result, 208) == 0.0 && AT(float, result, 212) == 0.0)
        return 0;
    return result;
}

// Returns the translated weapon name for a hash, or a question mark.
char *get_weapon_name(int arg_1) {
    int64 i;
    uint16 *pointer_1;

    pointer_1 = (uint16 *)&weapons_data_28093e;
    for (i = 0; i != 312; i += 12) {
        ++pointer_1;
        if (*(uint32 *)&text_26ea10[i] == arg_1)
            return translate_text(&data_27f670[*pointer_1]);
    }
    return "?";
}

// Probably: returns a weapon related value unless a flag excludes it. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 get_ped_weapon_value_1b9d0d(int64 entity) {
    int64 entity_extension, value_1, value_2;

    if ((uint32)get_vehicle_draw_handler(entity, &value_2) == 1)
        entity_extension = 0;
    else
        entity_extension = get_entity_extension(entity, 0x10u);
    if ((uint32)is_valid_pointer(entity_extension))
        value_1 = AT(uint64, entity_extension, 24);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1) && AT(uint8, value_1, 181))
        return 0;
    else
        return value_2;
}

// Probably: looks up a data pointer for the ped's current item.
int64 get_weapon_info_pointer(int64 entity) {
    int64 value_1, value_2;
    int64 *pointer_1;
    int64 buffer_1[3];

    game_401050(GAME_EAB6F10);
    if (!(uint32)get_vehicle_draw_handler(entity, buffer_1) &&
        (value_2 = buffer_1[0], pointer_1 = (int64 *)game_D0D030(buffer_1[0] + 432, 321178074), (uint32)is_valid_pointer(pointer_1)) &&
        (uint32)is_draw_handler_ready(pointer_1, value_2)) {
        value_1 = *pointer_1;
    } else {
        value_1 = 0;
    }
    game_401000(GAME_EAB6F10);
    return value_1;
}

// ============================================================================
//  Aiming And Targets
// ============================================================================

// Follows up on an aimbot target with water jet knocks until it is down.
int64 finish_off_aimbot_target(float *pointer_1) {
    int64 value_1, game_global_pointer, result;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12;
    char is_ped_ragdoll;
    int128 wide_1;

    value_1 = long_2ee140;
    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    result = (uint32)aimbot_finish_wait_count;
    if (aimbot_finish_wait_count && (uint32)(menu_frame_counter - int_2ee14c) >= 0xA) {
        --aimbot_finish_wait_count;
        int_2ee14c = menu_frame_counter;
        result = AT(uint32, value_1, 156);
        if ((uint32)result == aimbot_target_key && AT(uint8, value_1, 48) == 3) {
            result = is_ped_safe_to_use(value_1);
            if ((uint32)result) {
                if (!game_global_pointer || (result = aimbot_target_key & 0x1FFFF, AT(uint8, game_global_pointer, result) < 5u)) {
                    get_entity_script_handle(value_1, &wide_1);
                    transform_bound_vertex(value_1, &amount_5, 0.0, 0.0, 0.0);
                    amount_1 = amount_6 - pointer_1[1];
                    amount_2 = amount_5 - *pointer_1;
                    amount_4 = sqrtf((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1));
                    amount_3 = amount_4;
                    if (amount_4 >= 4.0) {
                        amount_12 = amount_4;
                        amount_8 = amount_6;
                        amount_9 = amount_5;
                        amount_10 = amount_1;
                        amount_11 = amount_2;
                        is_ped_ragdoll = call_native_int(NATIVE_IS_PED_RAGDOLL, &wide_1, 2, 0, 0, 0);
                        amount_3 = amount_12;
                        if ((is_ped_ragdoll & 1) == 0) {
                            add_explosion_at_position(amount_9 - (float)(0.80000001 * (float)(amount_11 / amount_12)),
                                                      amount_8 - (float)(0.80000001 * (float)(amount_10 / amount_12)), amount_7 + -1.0,
                                                      0.0);
                            result = (uint32)aimbot_finish_count;
                            if ((uint32)aimbot_finish_count <= 5) {
                                ++aimbot_finish_count;
                                return write_log_line("aimbot: knock jet at ped %x (%d m, %d left)", aimbot_target_key, (int)amount_12,
                                                      aimbot_finish_wait_count);
                            }
                            return result;
                        }
                    }
                    result = (uint32)aimbot_finish_count;
                    if (amount_3 >= 4.0 && (uint32)aimbot_finish_count < 6) {
                        ++aimbot_finish_count;
                        result = write_log_line("aimbot: ped %x down (%d jets left)", aimbot_target_key, aimbot_finish_wait_count);
                    }
                }
            }
        }
        aimbot_finish_wait_count = 0;
    }
    return result;
}

// Scans nearby peds and picks the best visible one to aim at.
int64 find_aimbot_target(float *pointer_1, float *pointer_2, float *pointer_3, uint64 *pointer_4, int arg_1) {
    int64 value_1, value_3, entity, game_global_pointer, value_6, value_8, game_global_pointer_2, current_aimbot_target_limit, value_10,
        value_11, ped_2, game_global_pointer_3, value_12, value_13;
    int64 value_14, valid_model_data, valid_model_data_2, value_15, value_18, value_22, i, value_23, value_24;
    uint32 value_2, value_9, vehicle_seat_occupant, value_17, value_26;
    uint16 value_4;
    uint64 value_5, value_7, ped, value_16;
    int is_valid, player_wanted_level, is_valid_2, value_20, value_25, value_27, player_wanted_level_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15;
    bool value_19, value_21;
    int is_entity_type_state_three_2;
    int128 wide_1, tracked_entity_slot, wide_2;
    Vec256 vector_1;
    int64 *pointer_5;
    float *pointer_6;
    uint64 buffer_1[34];
    uint64 buffer_2[4];
    float model_hash[3];
    float *pointer_7;
    float *pointer_8;
    float *pointer_9;
    int64 *model_hash_2;

    pointer_7 = pointer_1;
    value_27 = arg_1;
    model_hash_2 = pointer_4;
    pointer_9 = pointer_3;
    pointer_8 = pointer_2;
    memset(&vector_1, 0, sizeof(vector_1));
    wide_2 = 0u;
    memset(buffer_2, 0, sizeof(buffer_2));
    buffer_1[0] = read_game_global_pointer(GAME_E0DBCB0);
    value_1 = 0;
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_2);
    buffer_1[1] = get_entity_from_handle(buffer_2);
    value_2 = 2;
    while (1) {
        value_3 = value_2;
        if (value_1 == 512)
            break;
        entity = get_entity_from_handle((uint64 *)(value_1 + bodyguard_handles));
        buffer_1[value_2] = entity;
        value_2 -= (entity == 0) - 1;
        value_1 += 16;
    }
    game_global_pointer = read_game_global_pointer(GAME_B570508);
    value_4 = 300;
    if ((*(uint64 *)GAME_B570510) < 0x12Cu)
        value_4 = (*(uint64 *)GAME_B570510);
    value_5 = 0;
    value_6 = 0;
    value_7 = value_4;
    pointer_5 = (int64 *)(game_global_pointer + 8);
    while (game_global_pointer) {
        if (value_5 >= value_7 || value_6)
            goto LABEL_15;
        if (*((uint32 *)pointer_5 - 2) == 1862763509)
            value_6 = *pointer_5;
        else
            value_6 = 0;
        ++value_5;
        pointer_5 += 2;
    }
    value_6 = 0;
LABEL_15:
    is_valid = is_valid_pointer(value_6);
    value_8 = 0;
    if (is_valid)
        value_8 = value_6;
    value_24 = value_8;
    game_global_pointer_2 = read_game_global_pointer(GAME_E0ECE80);
    if (aimbot_target_limit <= 0 || aimbot_target_limit > 8) {
        pointer_6 = (float *)&weapons_data_243bb0;
        current_aimbot_target_limit = value_27 == 0;
    } else {
        current_aimbot_target_limit = aimbot_target_limit;
        pointer_6 = (float *)&weapons_data_279af0;
    }
    amount_14 = pointer_6[current_aimbot_target_limit];
    amount_13 = (float)weapons_int_2caed0;
    if (weapons_int_2ee214) {
        player_wanted_level = call_native_with_arguments(NATIVE_GET_PLAYER_WANTED_LEVEL, 2u, *model_hash_2, model_hash_2[1], 0, 0);
        LOW8(player_wanted_level) = player_wanted_level > 0;
        player_wanted_level_2 = player_wanted_level;
    } else {
        player_wanted_level_2 = 0;
    }
    value_25 = 2;
    if (!game_global_pointer_2) {
        value_9 = 0;
        goto LABEL_34;
    }
    value_9 = AT(uint32, game_global_pointer_2, 12);
    if (value_9 <= 0xFFF) {
    LABEL_34:
        vehicle_seat_occupant = 0;
        value_26 = value_9;
        while (1) {
            if (vehicle_seat_occupant == value_9)
                goto LABEL_26;
            ped = get_ped_by_pool_index(vehicle_seat_occupant);
            if (ped) {
                ped_2 = ped;
                if (AT(uint8, ped, 48) == 3)
                    break;
            }
        LABEL_62:
            ++vehicle_seat_occupant;
        }
        amount_15 = 0.0;
        transform_bound_vertex(ped, &amount_10, 0.0, 0.0, 0.30000001);
        amount_1 = amount_11 - pointer_7[1];
        amount_2 = amount_10 - *pointer_7;
        amount_3 = amount_12 - pointer_7[2];
        amount_4 = sqrtf((float)(amount_3 * amount_3) + (float)((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1)));
        amount_5 = amount_4 + 0.0099999998;
        if (amount_4 <= 150.0) {
            amount_6 = sqrtf((float)((float)(amount_12 - pointer_9[2]) * (float)(amount_12 - pointer_9[2])) +
                             (float)((float)((float)(amount_10 - *pointer_9) * (float)(amount_10 - *pointer_9)) +
                                     (float)((float)(amount_11 - pointer_9[1]) * (float)(amount_11 - pointer_9[1]))));
            if (amount_6 >= 1.0) {
                amount_7 = (float)(amount_3 * pointer_8[2]) + (float)((float)(amount_2 * *pointer_8) + (float)(amount_1 * pointer_8[1]));
                if (weapons_int_2caed0 > 149 || amount_6 <= amount_13) {
                    if ((float)(amount_7 / amount_5) <= amount_14) {
                        if (!value_27 || aimbot_target_limit || amount_6 >= 40.0)
                            goto LABEL_49;
                        amount_8 = (float)(amount_6 / -40.0) + 1.0;
                    } else {
                        amount_8 = (float)(amount_7 / amount_5) + 2.0;
                    }
                    amount_15 = amount_8;
                }
            }
        }
    LABEL_49:
        if (*((float *)&wide_2 + 3) >= amount_15)
            goto LABEL_61;
        game_global_pointer_3 = read_game_global_pointer(GAME_B4F6398);
        value_12 = AT(uint64, ped_2, 32);
        value_13 = 0;
        while (value_3 != value_13) {
            if (ped_2 == buffer_1[value_13++])
                goto LABEL_61;
        }
        if (!value_12)
            goto LABEL_61;
        value_14 = AT(uint64, value_12, 96);
        if (value_14 == 0xFBF1DAE41545B75DLL || value_14 == 0x6B13B6B43F959856LL ||
            game_global_pointer_3 && *(uint8 *)(game_global_pointer_3 + (AT(uint32, ped_2, 156) & 0x1FFFF)) > 4u)
            goto LABEL_61;
        if (!(uint32)is_ped_safe_to_use(ped_2) || (uint32)get_story_character_kind(ped_2) ||
            !weapons_int_2caed4 && AT(uint32, value_12, 612) != -156825994)
            goto LABEL_61;
        valid_model_data = get_valid_model_data(GAME_CODE_411560, ped_2);
        valid_model_data_2 = get_valid_model_data(GAME_82DE50, ped_2);
        if (weapons_int_2caed8 == 0 && valid_model_data != 0 && (AT(uint8, valid_model_data, 16) & 0x20) != 0)
            goto LABEL_61;
        if (valid_model_data_2) {
            value_15 = AT(uint64, valid_model_data_2, 80);
            if (!value_15)
                value_15 = AT(uint64, valid_model_data_2, 64);
        } else {
            value_15 = 0;
        }
        is_valid_2 = is_valid_pointer(value_15);
        if (value_24 && is_valid_2) {
            value_16 = AT(uint16, value_6, 326);
            value_17 = 0;
            if (value_16 <= 0x12B)
                value_17 = *(uint8 *)(value_15 + value_16 + 20);
            value_18 = AT(uint16, value_15, 326);
            value_19 = (uint16)value_18 <= 0x12Bu && (uint8)(*(uint8 *)(value_6 + value_18 + 20) - 1) < 2u;
            if (value_15 == value_24)
                goto LABEL_61;
            if (value_17 - 1 < 2)
                goto LABEL_61;
            if (value_19)
                goto LABEL_61;
            value_21 = AT(uint32, value_15, 16) == -1533126372 || AT(uint32, value_15, 16) == -1384412141;
            if (!weapons_int_2caedc && value_21)
                goto LABEL_61;
            value_20 = 2;
            if (value_17 > 3)
                goto LABEL_88;
            if (!is_entity_type_state_three(ped_2)) {
                value_20 = 2 * value_21 + 1;
            LABEL_88:
                if (value_20 == 2 || !weapons_int_2ee214 || ((uint8)player_wanted_level_2 & (value_20 == 3)) != 0 ||
                    (uint32)get_entity_handle_limited(ped_2, &tracked_entity_slot, &value_25) &&
                        (call_native_int(NATIVE_IS_PED_IN_COMBAT, &tracked_entity_slot, 4, *model_hash_2, model_hash_2[1], 0) & 1) != 0) {
                    value_22 = 3;
                    for (i = 3; i-- != 0; value_22 = i) {
                        amount_9 = *((float *)&wide_2 + i);
                        if (amount_15 <= amount_9)
                            break;
                        value_23 = *(uint64 *)&vector_1.m256_f32[2 * i];
                        *((float *)&wide_2 + value_22) = amount_9;
                        *(uint64 *)&vector_1.m256_f32[2 * value_22] = value_23;
                    }
                    wide_1 = LOW32(amount_15);
                    *(uint64 *)&vector_1.m256_f32[2 * value_22] = ped_2;
                    *((uint32 *)&wide_2 + value_22) = wide_1;
                }
            }
        } else {
            is_entity_type_state_three_2 = is_entity_type_state_three(ped_2);
            value_20 = 1;
            if (!is_entity_type_state_three_2)
                goto LABEL_88;
        }
    LABEL_61:
        value_9 = value_26;
        goto LABEL_62;
    }
LABEL_26:
    value_10 = 0;
    amount_10 = *pointer_9;
    amount_11 = pointer_9[1];
    amount_12 = pointer_9[2] + 0.60000002;
    while (value_10 != 4) {
        value_11 = *(uint64 *)&vector_1.m256_f32[2 * value_10];
        if (!value_11)
            break;
        get_aim_bone_position(*(uint8 **)&vector_1.m256_f32[2 * value_10++], model_hash);
        if (!(uint32)cast_ray((int)&amount_10, (int)model_hash, 1, (int)model_hash_2, (int)&tracked_entity_slot, 0))
            return value_11;
    }
    return 0;
}

// Computes the world position of the ped bone to aim at.
char get_aim_bone_position(uint8 *pointer_1, float *pointer_2) {
    int64 value_1, value_2, value_3, drawable_bounds_cache_2, value_5;
    uint32 value_4;

    transform_bound_vertex(pointer_1, pointer_2, 0.0, 0.0, weapons_data_243948[weapons_int_2ee218 == 0]);
    if (!weapons_int_2ee218 && (pointer_1[176] & 0x10) != 0 &&
        (value_1 = (*(int64(**)(uint8 *))(*(uint64 *)pointer_1 + 176LL))(pointer_1)) != 0) {
        value_2 = *(uint64 *)value_1;
        value_3 = AT(uint64, value_1, 24);
        value_4 = AT(uint32, value_1, 472);
    } else {
        value_3 = 0;
        value_2 = 0;
        value_4 = 0;
    }
    LOW8(drawable_bounds_cache_2) = value_2 != 0 && value_3 != 0 && value_4 - 1 < 0xFFF;
    if ((uint8)drawable_bounds_cache_2 == 1) {
        drawable_bounds_cache_2 = get_drawable_bounds_cache(value_3);
        if (drawable_bounds_cache_2) {
            value_5 = AT(int16, drawable_bounds_cache_2, 20);
            if (value_5 >= 0) {
                LOW32(drawable_bounds_cache_2) =
                    *(int16 *)(value_2 + 96LL * value_4 + 2LL * *(uint16 *)(drawable_bounds_cache_2 + 2 * value_5 + 22) + 48);
                if ((int)drawable_bounds_cache_2 >= 0 && value_4 > (uint32)drawable_bounds_cache_2)
                    LOW8(drawable_bounds_cache_2) = transform_bound_vertex(
                        (int64)pointer_1, pointer_2, *(float *)(48LL * (uint32)drawable_bounds_cache_2 + 48LL * value_4 + value_2 + 64),
                        *(float *)(48LL * (uint32)drawable_bounds_cache_2 + 48LL * value_4 + value_2 + 68),
                        *(float *)(48LL * (uint32)drawable_bounds_cache_2 + 48LL * value_4 + value_2 + 72));
            }
        }
    }
    return drawable_bounds_cache_2;
}

// Checks an entity is not excluded and is a usable kind.
int64 is_entity_valid_gun_target(int64 entity, int64 text, int64 entity_2, int64 is_ped_shooting, int64 arg_1) {
    int64 result;
    int value_1;
    int is_entity_in_vehicle_2;

    result = 0;
    if (entity != 0 && entity != entity_2 && entity != is_ped_shooting && entity != arg_1) {
        value_1 = AT(uint8, entity, 48);
        switch (value_1) {
        case 4:
            return can_control_entity(entity);
        case 3:
            is_entity_in_vehicle_2 = is_entity_in_vehicle(text);
            break;
        case 2:
            is_entity_in_vehicle_2 = is_known_vehicle_model(entity);
            break;
        default:
            return result;
        }
        return !is_entity_in_vehicle_2;
    }
    return result;
}

// Checks an entity matches the chosen target type.
int64 matches_target_filter(int64 typed_pool_entry, int64 text, int arg_1) {
    int value_1;
    int64 result;

    if (!arg_1)
        return 1;
    value_1 = AT(uint8, typed_pool_entry, 48);
    if (arg_1 == 4 || arg_1 == 1)
        return 2 * (arg_1 != 1) + 2 == value_1;
    result = 0;
    if (value_1 == 3)
        return call_native_int(NATIVE_IS_PED_HUMAN, (int128 *)text, 2, 0, 0, 0) & 1 ^ (arg_1 != 2);
    return result;
}

// Checks a human ped is not protected and not in the excluded list.
int64 is_ped_valid_hit_target(int64 ped) {
    int64 value_1;
    uint32 value_2, i;
    uint64 *bodyguard_handle;

    value_1 = AT(uint64, ped, 32);
    if (value_1) {
        value_2 = 0;
        for (i = 0; AT(uint8, ped, 48) == 3 && AT(uint32, value_1, 612) == -156825994 && i <= 0x1F; ++i) {
            bodyguard_handle = (uint64 *)get_bodyguard_handle(i);
            if (bodyguard_handle && get_entity_from_handle(bodyguard_handle) == ped)
                return (uint32)get_story_character_kind(ped) == 0;
        }
    } else {
        return 0;
    }
    return value_2;
}

// Finds how close a path segment passes to a ped's bones.
float get_distance_to_ped_bones(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 *pointer_1) {
    int64 ped_skeleton, value_1, value_2, value_3, drawable_bounds_cache_2, value_4, value_5, value_6, value_9, i, value_15, value_16,
        value_17, text;
    int64 value_18, value_19, value_20, value_21, value_22, value_23, model_hash, value_24;
    float amount_1, result, amount_2, squared_distance_to_segment, amount_3, amount_4;
    int16 value_7;
    int value_8, value_12, value_14, value_25;
    uint32 value_10, value_11;
    uint64 value_13;
    Vec256 vector_1;
    float *pointer_2;
    float *pointer_3;
    uint64 *pointer_4;
    uint32 *pointer_5;
    float buffer_1[120];

    value_19 = arg_4;
    value_17 = arg_3;
    text = arg_2;
    value_20 = arg_1;
    ped_skeleton = get_ped_skeleton((uint8 *)arg_1);
    if (ped_skeleton) {
        value_1 = *(uint64 *)ped_skeleton;
        value_2 = AT(uint64, ped_skeleton, 24);
        value_3 = AT(uint32, ped_skeleton, 472);
    } else {
        value_2 = 0;
        value_1 = 0;
        value_3 = 0;
    }
    if ((uint32)is_valid_pointer(value_1)) {
        drawable_bounds_cache_2 = 0;
        if ((uint32)is_valid_pointer(value_2) && (uint32)(value_3 - 1) <= 0xFFE)
            drawable_bounds_cache_2 = get_drawable_bounds_cache(value_2);
    } else {
        drawable_bounds_cache_2 = 0;
    }
    amount_1 = 0.12249999;
    value_15 = 0;
    value_4 = 0;
    value_21 = value_3;
    memset(&vector_1, 0, sizeof(vector_1));
    result = 1000000000.0;
    *pointer_1 = -2127307239;
    value_5 = value_1 + (uint32)(96 * value_3) + 48;
    value_22 = value_5;
    value_6 = value_1 + (uint32)(48 * value_3);
    pointer_2 = buffer_1;
    value_23 = value_6;
    amount_4 = 1000000000.0;
    while (drawable_bounds_cache_2) {
        if (value_4 >= AT(int16, drawable_bounds_cache_2, 18))
            return amount_4;
        value_7 = *(uint16 *)(value_5 + 2LL * *(uint16 *)(drawable_bounds_cache_2 + 2 * value_4 + 22));
        if (value_7 >= 0 && (uint32)value_3 > value_7) {
            amount_3 = amount_1;
            value_8 = *(char *)(drawable_bounds_cache_2 + value_4 + 102);
            value_24 = value_4;
            transform_bound_vertex(value_20, &buffer_1[3 * value_4], *(float *)(value_23 + 48LL * (uint32)value_7 + 64),
                                   *(float *)(value_23 + 48LL * (uint32)value_7 + 68), *(float *)(value_23 + 48LL * (uint32)value_7 + 72));
            amount_1 = amount_3;
            value_9 = value_8;
            value_4 = value_24;
            value_25 = value_8;
            value_10 = 0;
            value_16 = value_9;
            *((uint8 *)vector_1.m256_f32 + value_24) = 1;
            pointer_3 = &buffer_1[3 * value_9];
            value_18 = (uint32)value_9;
            while (1) {
                value_11 = 1;
                if ((value_16 & 0x80u) == 0LL)
                    value_11 = 2 - (*((uint8 *)vector_1.m256_f32 + value_18) == 0);
                if (value_10 >= value_11)
                    break;
                for (i = 0; i != 3; ++i) {
                    amount_2 = pointer_2[i];
                    if (value_10)
                        amount_2 = (float)(amount_2 + pointer_3[i]) * 0.5;
                    *((float *)&model_hash + i) = amount_2;
                }
                amount_3 = amount_1;
                squared_distance_to_segment = get_squared_distance_to_segment(&model_hash, text, value_17);
                if (amount_4 > squared_distance_to_segment) {
                    pointer_4 = (uint64 *)value_19;
                    amount_4 = squared_distance_to_segment;
                    *pointer_4 = model_hash;
                }
                value_12 = value_25;
                value_4 = value_24;
                amount_1 = amount_3;
                if (!value_10)
                    value_12 = value_24;
                value_13 = 0;
                value_14 = *(uint32 *)(AT(uint64, drawable_bounds_cache_2, 8) +
                                       80LL * *(uint16 *)(drawable_bounds_cache_2 + 2LL * value_12 + 22) + 28);
                pointer_5 = &weapons_data_27b6f0;
                while (amount_1 > squared_distance_to_segment && value_13 < 9) {
                    if (value_14 == *pointer_5) {
                        amount_1 = squared_distance_to_segment;
                        *pointer_1 = value_14;
                    }
                    ++value_13;
                    ++pointer_5;
                }
                ++value_10;
            }
            result = 1000000000.0;
            LOW32(value_3) = value_21;
            value_5 = value_22;
        }
        ++value_4;
        pointer_2 += 3;
    }
    return result;
}

// Finds the ped the weapon editor should work on.
int64 resolve_weapon_editor_target(uint64 *model_hash, int arg_1) {
    int value_1, value_3;
    uint32 value_2;
    int64 entity;
    uint64 *bodyguard_slot;
    uint64 *bodyguard_handle;
    uint64 *bodyguard_handle_2;
    uint8 buffer_1[36];

    value_1 = arg_1;
    if (arg_1 >= 0 || weapon_editor_target_kind) {
        if (arg_1 < 0 && weapon_editor_target_kind == 2) {
            if (weapon_editor_player_choice <= 0) {
                value_3 = 0;
                value_1 = 49;
                while (value_3 != 49) {
                    bodyguard_slot = (uint64 *)get_bodyguard_slot(value_3);
                    if (get_entity_from_handle(bodyguard_slot)) {
                        value_1 = value_3;
                        break;
                    }
                    ++value_3;
                }
            } else {
                value_1 = weapon_editor_player_choice - 1;
            }
            int_2f24e0 = value_1;
        }
        if (value_1 < 0)
            bodyguard_handle = (uint64 *)get_bodyguard_handle(-1);
        else
            bodyguard_handle = (uint64 *)get_bodyguard_slot(value_1);
        bodyguard_handle_2 = bodyguard_handle;
        value_2 = 0;
        if (bodyguard_handle) {
            entity = get_entity_from_handle(bodyguard_handle);
            if (entity) {
                if (AT(uint8, entity, 48) == 3) {
                    *model_hash = *bodyguard_handle_2;
                    model_hash[1] = bodyguard_handle_2[1];
                    return 1;
                }
            }
        }
    } else {
        return (uint32)get_player_position((int128 *)model_hash, buffer_1);
    }
    return value_2;
}

// Scans peds for the bone nearest to the aim line.
uint8 *find_aimed_ped_bone(float *pointer_1, float *pointer_2, int arg_1, float *pointer_3, int64 text, int64 model_hash) {
    int64 game_global_pointer, game_global_pointer_2, game_global_pointer_3, ped_2, value_2, value_5, value_6, value_7,
        drawable_bounds_cache_2, value_9;
    uint32 vehicle_seat_occupant, value_1, value_8, value_10;
    uint64 ped;
    int64 value_3;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int value_11;
    uint8 *value_4;
    float buffer_1[3];
    uint8 *pointer_4;
    float *pointer_5;
    float *pointer_6;

    pointer_5 = (float *)text;
    pointer_6 = pointer_3;
    value_11 = arg_1;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    game_global_pointer_2 = read_game_global_pointer(GAME_B4F6398);
    game_global_pointer_3 = read_game_global_pointer(GAME_E0ECE80);
    vehicle_seat_occupant = 0;
    value_1 = 0;
    if (game_global_pointer_3)
        value_1 = AT(uint32, game_global_pointer_3, 12);
    pointer_4 = 0;
    while (value_1 <= 0xFFF && vehicle_seat_occupant < value_1) {
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        if (ped) {
            ped_2 = ped;
            value_2 = AT(uint64, ped, 32);
            if (value_2) {
                if (ped_2 != game_global_pointer && AT(uint32, value_2, 612) == -156825994 && !(uint32)get_story_character_kind(ped_2)) {
                    if (game_global_pointer_2)
                        value_3 = *(uint8 *)(game_global_pointer_2 + (AT(uint32, ped_2, 156) & 0x1FFFF)) >= 5u;
                    else
                        LOW32(value_3) = 0;
                    if (value_3 == value_11) {
                        transform_bound_vertex(ped_2, buffer_1, 0.0, 0.0, 0.64999998);
                        amount_1 = buffer_1[1] - pointer_1[1];
                        amount_2 = buffer_1[0] - *pointer_1;
                        amount_3 = buffer_1[2] - pointer_1[2];
                        amount_4 =
                            sqrtf((float)(amount_3 * amount_3) + (float)((float)(amount_2 * amount_2) + (float)(amount_1 * amount_1)));
                        amount_5 = amount_4 + 0.0099999998;
                        if (amount_4 > 2.0 && amount_4 < 120.0) {
                            amount_6 = (float)(amount_3 * pointer_2[2]) +
                                       (float)((float)(amount_2 * *pointer_2) + (float)(amount_1 * pointer_2[1]));
                            if ((float)(amount_6 / amount_5) > *pointer_6) {
                                amount_7 = amount_6 / amount_5;
                                if (!is_entity_type_state_three(ped_2) && (value_11 || !(uint32)is_ped_free_to_target(ped_2, model_hash))) {
                                    pointer_4 = (uint8 *)ped_2;
                                    *pointer_6 = amount_7;
                                }
                            }
                        }
                    }
                }
            }
        }
        ++vehicle_seat_occupant;
    }
    value_4 = pointer_4;
    if (pointer_4) {
        transform_bound_vertex(pointer_4, pointer_5, 0.0, 0.0, 0.64999998);
        if ((value_4[176] & 0x10) != 0 && (value_5 = (*(int64(**)(uint8 *))(*(uint64 *)value_4 + 176LL))(value_4)) != 0) {
            value_6 = *(uint64 *)value_5;
            value_7 = AT(uint64, value_5, 24);
            value_8 = AT(uint32, value_5, 472);
        } else {
            value_7 = 0;
            value_6 = 0;
            value_8 = 0;
        }
        if (value_6 != 0 && value_7 != 0 && value_8 - 1 < 0xFFF) {
            drawable_bounds_cache_2 = get_drawable_bounds_cache(value_7);
            if (drawable_bounds_cache_2) {
                value_9 = AT(int16, drawable_bounds_cache_2, 20);
                if (value_9 >= 0) {
                    value_10 = *(int16 *)(value_6 + 96LL * value_8 + 2LL * *(uint16 *)(drawable_bounds_cache_2 + 2 * value_9 + 22) + 48);
                    if ((value_10 & 0x80000000) == 0 && value_8 > value_10)
                        transform_bound_vertex((int64)value_4, pointer_5, *(float *)(48LL * value_10 + 48LL * value_8 + value_6 + 64),
                                               *(float *)(48LL * value_10 + 48LL * value_8 + value_6 + 68),
                                               *(float *)(48LL * value_10 + 48LL * value_8 + value_6 + 72));
                }
            }
        }
    }
    return value_4;
}

// Checks that an entity is a live ped or vehicle that may be targeted.
int64 is_valid_weapon_target(int64 entity, int64 model_hash) {
    int value_1, is_entity_vehicle_2;

    value_1 = AT(uint8, entity, 48);
    if (value_1 == 2) {
        is_entity_vehicle_2 = is_entity_vehicle(entity);
    } else {
        if (value_1 != 3)
            goto LABEL_6;
        is_entity_vehicle_2 = is_ped_safe_to_use(entity);
    }
    if (!is_entity_vehicle_2)
        return 0;
LABEL_6:
    if (is_entity_type_state_three(entity))
        return 0;
    if (AT(uint8, entity, 48) == 3)
        return (uint32)is_ped_free_to_target(entity, model_hash) ^ 1;
    else
        return 1;
}

extern _UNKNOWN loc_2E;

// Finds another unvisited ped within 20 units of a point.
uint64 find_next_chain_target(int64 entity, float *pointer_1, int64 arg_1, int arg_2) {
    int64 game_global_pointer, game_global_pointer_2, value_2, value_4, value_6, i, value_7, value_8;
    int value_1, value_3, value_10, value_11;
    uint32 value_5;
    uint64 result, value_9;
    float amount_1, amount_2;

    value_11 = arg_2;
    game_global_pointer = read_game_global_pointer(GAME_DC27178);
    game_global_pointer_2 = game_global_pointer;
    value_1 = 0;
    if (game_global_pointer)
        value_2 = AT(uint64, game_global_pointer, 32);
    else
        value_2 = 0;
    value_3 = value_11;
    value_4 = arg_1;
    if (entity)
        value_1 = AT(uint32, entity, 156);
    if (value_2) {
        value_5 = AT(uint32, game_global_pointer, 12);
        value_6 = 256;
        if (value_5 < 0x100)
            value_6 = value_5;
    } else {
        value_6 = 0;
    }
    result = 0;
    for (i = 0; value_6 != i; ++i) {
        if ((~*(uint32 *)(value_2 + 4 * i) & 0x1FFFF) == 0) {
            value_7 = *(uint64 *)game_global_pointer_2;
            value_8 = i * AT(uint32, game_global_pointer_2, 8);
            value_9 = *(uint64 *)(*(uint64 *)game_global_pointer_2 + value_8 + 8) & 0xFFFFFFFFFFFFFFF0LL;
            if (value_9) {
                if (*((uint8 *)&loc_2E + (*(uint64 *)(*(uint64 *)game_global_pointer_2 + value_8 + 8) & 0xFFFFFFFFFFFFFFF0LL) + 2) == 4 &&
                    (*(uint8 *)(value_7 + value_8 + 32) & 0x20) == 0 && *(uint32 *)(value_7 + value_8 + 44) == value_1) {
                    if (value_3) {
                        *(uint32 *)(value_4 + 4LL * ((uint32)i >> 5)) |= 1 << i;
                    } else {
                        value_10 = *(uint32 *)(value_4 + 4LL * ((uint32)i >> 5));
                        if (!_bittest(&value_10, i)) {
                            get_entity_coords_2d(value_9, &amount_1);
                            value_4 = arg_1;
                            value_3 = value_11;
                            result = 0;
                            if ((float)((float)((float)(amount_1 - *pointer_1) * (float)(amount_1 - *pointer_1)) +
                                        (float)((float)(amount_2 - pointer_1[1]) * (float)(amount_2 - pointer_1[1]))) < 400.0)
                                return value_9;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Explosions And Impacts
// ============================================================================

// Probably: calls a twelve-argument native with a position, type and sizes.
int64 create_explosion_at(int128 *pointer_1, uint32 arg_1, float amount_1, float amount_2, float amount_3, float amount_4) {
    int128 wide_1, wide_2, wide_3;
    int64 value_1, value_3, value_4, value_5;
    float amount_5, amount_6, amount_7;
    int value_2;
    uint8 buffer_1[32];

    wide_2 = 0u;
    wide_3 = 0u;
    wide_1 = *pointer_1;
    value_1 = arg_1;
    amount_5 = amount_1;
    amount_6 = amount_2;
    amount_7 = amount_3;
    value_2 = 0;
    value_3 = LOW32(amount_4);
    value_4 = -1;
    value_5 = 1;
    *(uint64 *)&wide_3 = 3212836864LL;
    return call_native_guarded(NATIVE_TASK_START_SCENARIO_AT_POSITION, &wide_1, 0xCu, buffer_1);
}

// Creates an explosion at the given coordinates.
int64 add_explosion_at_position(float amount_1, float amount_2, float amount_3, float amount_4) {
    int128 wide_1, wide_2;
    int64 value_1, value_2;
    float buffer_1[4];
    uint8 buffer_2[32];

    buffer_1[0] = amount_1;
    buffer_1[1] = amount_2;
    buffer_1[2] = amount_3;
    buffer_1[3] = 0.0;
    wide_1 = 0xAu;
    wide_2 = 0u;
    value_1 = 1;
    value_2 = LOW32(amount_4);
    return call_native_guarded(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, buffer_1, 8u, buffer_2);
}

// Probably: walks a pool and applies force to entities near a point.
int64 push_nearby_entities(float *pointer_1, float *pointer_2, int arg_1, uint64 *pointer_3, uint32 arg_2, float amount_1, float amount_2,
                           float amount_3) {
    int64 game_global_pointer, game_global_pointer_2, value_1, entity, value_6, ped_2, result, value_8, value_14, value_15, text, value_17,
        game_global_pointer_3, value_19;
    int64 text_2, value_21;
    uint32 value_2, i, value_9, value_10, value_11, value_13, value_18;
    uint64 value_3, value_5, ped;
    int value_4, value_7, value_12, value_16, value_20;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16, amount_17;
    float amount_18, amount_19;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint128 buffer_1[2];
    float *pointer_6;
    float *pointer_7;
    uint64 *pointer_8;
    float buffer_2[3];

    pointer_7 = pointer_1;
    value_18 = arg_2;
    value_20 = arg_1;
    amount_14 = amount_3;
    amount_15 = amount_2;
    pointer_6 = pointer_2;
    amount_16 = amount_1;
    text_2 = 0x4E6E6B284E6E6B28LL;
    if (*pointer_3)
        get_entity_coords_2d(*pointer_3, (float *)&text_2);
    game_global_pointer = read_game_global_pointer(GAME_DC27180);
    game_global_pointer_2 = game_global_pointer;
    pointer_8 = pointer_3;
    if (game_global_pointer && (value_1 = AT(uint64, game_global_pointer, 32)) != 0) {
        value_2 = AT(uint32, game_global_pointer, 12);
        value_3 = 700;
        if (value_2 < 0x2BC)
            value_3 = value_2;
    } else {
        value_1 = 0;
        value_3 = 0;
    }
    amount_16 = amount_16 * amount_16;
    value_4 = 6;
    value_5 = 0;
    value_21 = value_1;
    while (value_5 < value_3 && value_4) {
        if ((~*(uint32 *)(value_1 + 4 * value_5) & 0x1FFFF) == 0) {
            entity = *(uint64 *)game_global_pointer_2 + value_5 * AT(uint32, game_global_pointer_2, 8);
            if (AT(uint8, entity, 48) == 2 && entity != pointer_8[1]) {
                get_entity_coords_2d(*(uint64 *)game_global_pointer_2 + value_5 * AT(uint32, game_global_pointer_2, 8), buffer_2);
                amount_4 = buffer_2[1] - pointer_7[1];
                amount_5 = buffer_2[0] - *pointer_7;
                amount_6 = AT(float, entity, 120) - pointer_7[2];
                if (amount_16 >=
                    (float)((float)(amount_6 * amount_6) + (float)((float)(amount_5 * amount_5) + (float)(amount_4 * amount_4)))) {
                    amount_19 = (float)(amount_5 * amount_5) + (float)(amount_4 * amount_4);
                    amount_18 = amount_5;
                    amount_17 = amount_4;
                    if ((uint32)is_entity_vehicle(entity)) {
                        if (!is_known_vehicle_model(entity)) {
                            value_6 = game_417710(AT(uint32, entity, 156));
                            if (!value_6 || !AT(uint8, value_6, 332)) {
                                amount_19 = sqrtf(amount_19) + 0.0099999998;
                                get_entity_script_handle(entity, &wide_5);
                                set_entity_velocity(&wide_5, 1, (float)(amount_15 * (float)(amount_18 / amount_19)) + *pointer_6,
                                                    (float)(amount_15 * (float)(amount_17 / amount_19)) + pointer_6[1], amount_14);
                                --value_4;
                            }
                        }
                    }
                }
                value_1 = value_21;
            }
        }
        ++value_5;
    }
    game_global_pointer_3 = read_game_global_pointer(GAME_B4F6398);
    value_19 = text_2;
    amount_13 = amount_14 * 0.75;
    value_7 = 6;
    pointer_4 = pointer_8;
    for (i = 0; i <= 0x257 && value_7; ++i) {
        ped = get_ped_by_pool_index(i);
        if (ped) {
            ped_2 = ped;
            if (ped != *pointer_4 && ped != pointer_4[2] && AT(uint8, ped, 48) == 3) {
                get_entity_coords_2d(ped, buffer_2);
                amount_7 = buffer_2[0] - *pointer_7;
                amount_8 = AT(float, ped_2, 120) - pointer_7[2];
                *(float *)&wide_1 = buffer_2[1];
                *((float *)&wide_1 + 1) = buffer_2[1];
                amount_9 = buffer_2[1] - pointer_7[1];
                if (amount_16 >=
                    (float)((float)(amount_8 * amount_8) + (float)((float)(amount_7 * amount_7) + (float)(amount_9 * amount_9)))) {
                    amount_19 = (float)(amount_7 * amount_7) + (float)(amount_9 * amount_9);
                    HIGH32(wide_1) = (uint128) * (uint64 *)buffer_2 >> 96;
                    DWORD2(wide_1) = HIGH32(wide_1);
                    wide_4 = wide_1;
                    amount_18 = amount_7;
                    amount_17 = amount_9;
                    wide_3 = *(uint64 *)buffer_2;
                    if ((uint32)is_ped_safe_to_use(ped_2)) {
                        LOW32(value_21) = value_7;
                        get_entity_script_handle(ped_2, &wide_5);
                        wide_2 = wide_5;
                        value_15 = 0;
                        buffer_1[0] = 0u;
                        call_native_guarded(NATIVE_GET_VEHICLE_PED_IS_USING, &wide_2, 3u, buffer_1);
                        if (buffer_1[0] != 0)
                            goto LABEL_33;
                        value_17 = AT(uint32, ped_2, 156);
                        call_native_guarded(NATIVE_IS_PED_RAGDOLL, &wide_2, 2u, buffer_1);
                        if ((buffer_1[0] & 1) != 0 ||
                            game_global_pointer_3 && (uint8)(*(uint8 *)(game_global_pointer_3 + (value_17 & 0x1FFFF)) - 5) <= 1u) {
                            amount_19 = sqrtf(amount_19) + 0.0099999998;
                            get_entity_script_handle(ped_2, &wide_5);
                            set_entity_velocity(
                                &wide_5, 0, (float)(0.44999999 * (float)(amount_15 * (float)(amount_18 / amount_19))) + *pointer_6,
                                (float)(0.44999999 * (float)(amount_15 * (float)(amount_17 / amount_19))) + pointer_6[1], amount_13);
                            value_7 = value_21 - 1;
                        } else {
                            if (!value_20) {
                                value_20 = 0;
                            LABEL_33:
                                value_7 = value_21;
                                continue;
                            }
                            if ((float)((float)((float)(*(float *)&wide_3 - *(float *)&value_19) *
                                                (float)(*(float *)&wide_3 - *(float *)&value_19)) +
                                        (float)((float)(*(float *)&wide_4 - *((float *)&value_19 + 1)) *
                                                (float)(*(float *)&wide_4 - *((float *)&value_19 + 1)))) <= 16.0)
                                goto LABEL_33;
                            text = wide_3;
                            value_16 = AT(uint32, ped_2, 120);
                            add_explosion_toward_target((float *)&text, (uint64 *)pointer_7);
                            --value_20;
                            value_7 = value_21 - 1;
                        }
                    }
                }
            }
        }
    }
    result = read_game_global_pointer(GAME_EB99520);
    if (result) {
        pointer_5 = *(uint64 **)(result + 32);
        value_8 = result;
        if (pointer_5) {
            value_9 = AT(uint32, result, 12);
            value_10 = 0;
            result = value_9 / value_18;
            if (value_9) {
                value_11 = result + 1;
                value_12 = 10;
                pointer_8 = pointer_5;
                LOW32(value_21) = result + 1;
                while (AT(uint32, value_8, 8) == 272 && value_10 < value_11 && value_12) {
                    value_13 = weapons_int_2ee750++ % value_9;
                    result = (uint32) ~*((uint32 *)pointer_5 + value_13);
                    if ((result & 0x1FFFF) == 0) {
                        value_14 = *(uint64 *)value_8 + 272LL * value_13;
                        if (AT(uint8, value_14, 48) == 4) {
                            get_entity_coords_2d(*(uint64 *)value_8 + 272LL * value_13, buffer_2);
                            result = (int64)pointer_7;
                            amount_10 = buffer_2[1] - pointer_7[1];
                            amount_11 = buffer_2[0] - *pointer_7;
                            amount_12 = AT(float, value_14, 120) - pointer_7[2];
                            if (amount_16 >= (float)((float)(amount_12 * amount_12) +
                                                     (float)((float)(amount_11 * amount_11) + (float)(amount_10 * amount_10)))) {
                                amount_19 = (float)(amount_11 * amount_11) + (float)(amount_10 * amount_10);
                                amount_18 = amount_11;
                                amount_17 = amount_10;
                                result = can_control_entity(value_14);
                                if ((uint32)result) {
                                    amount_19 = sqrtf(amount_19) + 0.0099999998;
                                    get_entity_script_handle(value_14, &wide_5);
                                    result = set_entity_velocity(
                                        &wide_5, 1, (float)(0.69999999 * (float)(amount_15 * (float)(amount_18 / amount_19))) + *pointer_6,
                                        (float)(0.69999999 * (float)(amount_15 * (float)(amount_17 / amount_19))) + pointer_6[1],
                                        amount_14);
                                    --value_12;
                                }
                            }
                            pointer_5 = pointer_8;
                            value_11 = value_21;
                        }
                    }
                    ++value_10;
                }
            }
        }
    }
    return result;
}

// Creates an explosion just short of an entity on the line from a point.
int64 add_explosion_toward_target(float *pointer_1, uint64 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    float amount_1, amount_2;
    uint64 value_1;
    int value_2;
    int128 wide_1, wide_2;
    int64 value_3, value_4;
    uint8 buffer_1[32];

    vector_1 = (Vec128) * (uint64 *)pointer_1;
    amount_1 = pointer_1[2] + -1.0;
    vector_2 = v_subps(vector_1, (Vec128)*pointer_2);
    vector_3.m128_f32[0] =
        sqrtf((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + AS_FLOAT(v_mulps(vector_2, vector_2).m128_i32[1])) + 0.0099999998;
    vector_3.m128_f32[1] = vector_3.m128_f32[0];
    vector_3.m128_f32[2] = vector_3.m128_f32[0];
    vector_3.m128_f32[3] = vector_3.m128_f32[0];
    vector_4 = v_divps(vector_2, vector_3);
    vector_3.m128_i32[0] = 1061997773;
    vector_3.m128_i32[1] = 1061997773;
    vector_3.m128_i32[2] = 1061997773;
    vector_3.m128_i32[3] = 1061997773;
    value_1 = v_fmadd213ps(vector_3, vector_4, vector_1).m128_u64[0];
    amount_2 = amount_1;
    value_2 = 0;
    wide_1 = 0xAu;
    wide_2 = 0u;
    value_3 = 1;
    value_4 = 0;
    return call_native_guarded(NATIVE_ADD_EXPLOSION_WITH_USER_VFX, &value_1, 8u, buffer_1);
}

// Unfreezes an entity once and moves it step by step toward a point.
int64 drag_entity_toward_point(int128 *pointer_1, float *pointer_2, float *pointer_3, uint8 *pointer_4, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    int128 wide_1;
    int64 value_1;
    uint128 buffer_1[2];
    uint8 buffer_2[36];

    amount_2 = amount_1;
    if (!*pointer_4) {
        wide_1 = *pointer_1;
        value_1 = 0;
        buffer_1[0] = wide_1;
        buffer_1[1] = 0u;
        amount_10 = amount_1;
        call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, buffer_1, 4u, buffer_2);
        call_native_guarded(NATIVE_FREEZE_ENTITY_POSITION, &wide_1, 3u, buffer_2);
        amount_2 = amount_10;
        *pointer_4 = 1;
    }
    amount_3 = pointer_2[1];
    amount_4 = pointer_2[2];
    amount_5 = pointer_3[1] - amount_3;
    amount_6 = *pointer_3 - *pointer_2;
    amount_7 = pointer_3[2] - amount_4;
    amount_8 = sqrtf((float)(amount_7 * amount_7) + (float)((float)(amount_6 * amount_6) + (float)(amount_5 * amount_5))) + 0.0099999998;
    amount_9 = 0.0;
    if (amount_8 >= 3.0)
        amount_9 = minf(amount_2, amount_8 + -3.0) / amount_8;
    return set_entity_position(pointer_1, (float)(amount_9 * amount_6) + *pointer_2, (float)(amount_9 * amount_5) + amount_3,
                               (float)(amount_9 * amount_7) + amount_4, 1000000000.0);
}

// Saves and protects the player, then creates an owned explosion.
int64 explode_with_player_protected(int128 *model_hash, int64 *pointer_1) {
    int64 game_global_pointer, value_1, value_4;
    int128 wide_1, wide_2;
    int value_2, value_3;
    Vec256 vector_1;
    uint8 buffer_1[64];

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (is_blast_protection_requested == 0 && game_global_pointer != 0) {
        protected_blast_position = *model_hash;
        is_blast_protection_requested = 1;
        weapons_int_2f1838 = int_2ee6c8 == 0;
        weapons_int_2f182c = call_native_int(NATIVE_GET_ENTITY_PROOFS, model_hash, 2, 0, 0, 0);
        weapons_int_2f1830 = call_native_int(NATIVE_GET_ENTITY_CAN_BE_DAMAGED, model_hash, 2, 0, 0, 0) & 1;
        weapons_int_2f1834 = get_ped_weapon_state_flag(game_global_pointer);
    }
    weapons_int_2f183c = menu_frame_counter + 45;
    set_blast_protection(1);
    wide_2 = *model_hash;
    vector_1 = block_244ae0;
    value_4 = 1053609165;
    wide_1 = *((uint32 *)pointer_1 + 2);
    value_1 = *pointer_1;
    value_2 = wide_1;
    value_3 = 0;
    return call_native_guarded(NATIVE_ADD_OWNED_EXPLOSION, &wide_2, 9u, buffer_1);
}

// Applies or restores the player's proofs around the explosion.
int64 set_blast_protection(int arg_1) {
    int64 value_1, result, value_3, value_4;
    int value_2;
    int128 current_protected_blast_position;
    uint8 buffer_1[32];

    value_1 = 255;
    if (!arg_1)
        value_1 = (uint32)weapons_int_2f182c;
    current_protected_blast_position = protected_blast_position;
    value_3 = value_1;
    value_4 = 0;
    call_native_guarded(NATIVE_SET_ENTITY_PROOFS, &current_protected_blast_position, 4u, buffer_1);
    value_2 = 0;
    if (!arg_1)
        value_2 = weapons_int_2f1830;
    value_3 = value_2;
    result = call_native_guarded(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, &current_protected_blast_position, 3u, buffer_1);
    if (weapons_int_2f1838) {
        value_3 = (weapons_int_2f1834 | arg_1) == 0;
        return call_native_guarded(NATIVE_SET_PED_CAN_ARM_IK, &current_protected_blast_position, 3u, buffer_1);
    }
    return result;
}

// Builds a launch velocity from a source toward a target.
int64 compute_launch_velocity(float *pointer_1, float *pointer_2, int arg_1, int64 arg_2) {
    int64 result;
    Vec128 vector_1, vector_2, vector_3;
    float amount_1, amount_2, amount_3;
    int32 value_1;

    result = 0;
    vector_1 = v_subps((Vec128) * (uint64 *)pointer_2, (Vec128) * (uint64 *)pointer_1);
    amount_1 = pointer_2[2] - pointer_1[2];
    *(float *)&value_1 = sqrtf((float)(amount_1 * amount_1) + (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                                      AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1])));
    if (*(float *)&value_1 >= 0.001) {
        vector_2.m128_i32[0] = 1095237632;
        if (arg_1)
            vector_2.m128_i32[0] = 1099694080;
        vector_3.m128_i32[0] = value_1;
        vector_3.m128_i32[1] = value_1;
        vector_3.m128_i32[2] = value_1;
        vector_3.m128_i32[3] = value_1;
        amount_2 = amount_1 / *(float *)&value_1;
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        *(uint64 *)arg_2 = v_mulps(vector_2, v_divps(vector_1, vector_3)).m128_u64[0];
        if (arg_1)
            amount_3 = (float)(amount_2 * 17.5) + 0.5;
        else
            amount_3 = (float)(amount_2 + 0.16) * 12.5;
        AT(float, arg_2, 8) = amount_3;
        return 1;
    }
    return result;
}

// Applies a strong force to a struck ped or vehicle and logs it.
int64 launch_hit_entity(int128 *job_entity, int64 *pointer_1, float *pointer_2, int64 arg_1) {
    int64 result, entity, value_2, value_3;
    int value_1, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    Vec256 vector_1;
    float amount_1, amount_2, amount_3, amount_4;

    result = get_entity_from_handle(job_entity);
    if (result) {
        entity = result;
        result = is_entity_owned_by_online(result);
        if (!(uint32)result) {
            value_1 = AT(uint8, entity, 48);
            if ((uint8)value_1 == 3) {
                result = is_ped_safe_to_use(entity);
                if (!(uint32)result)
                    return result;
                LOW8(value_1) = AT(uint8, entity, 48);
            }
            if ((uint8)value_1 != 2 || (result = is_entity_vehicle(entity), (uint32)result)) {
                if (!are_handles_equal(job_entity, &weapons_long_2f1af8) || (result = (uint32)(menu_frame_counter - weapons_int_2f1b1c),
                                                                             (uint32)result >= 5 * (uint32)(is_frame_rate_high != 0) + 5)) {
                    result = get_entity_coords(job_entity, &amount_1);
                    if ((uint32)result) {
                        if ((float)((float)((float)(amount_3 - pointer_2[2]) * (float)(amount_3 - pointer_2[2])) +
                                    (float)((float)((float)(amount_1 - *pointer_2) * (float)(amount_1 - *pointer_2)) +
                                            (float)((float)(amount_2 - pointer_2[1]) * (float)(amount_2 - pointer_2[1])))) < 5625.0) {
                            result = call_native_int(NATIVE_DOES_ENTITY_HAVE_PHYSICS, job_entity, 2, 0, 0, 0);
                            if ((result & 1) != 0) {
                                result = call_native_int(NATIVE_GET_ENTITY_MASS, job_entity, 2, 0, 0, 0);
                                if (*(float *)&result < 20000.0) {
                                    wide_1 = *job_entity;
                                    amount_4 = *(float *)&result;
                                    wide_3 = wide_1;
                                    value_2 = 3;
                                    wide_4 = 0u;
                                    wide_5 = 0u;
                                    vector_1 = block_244f20;
                                    wide_2 = *((uint32 *)pointer_1 + 2);
                                    value_3 = *pointer_1;
                                    value_4 = wide_2;
                                    value_5 = 0;
                                    call_native_no_result_buffer(NATIVE_APPLY_FORCE_TO_ENTITY, &wide_3, 13);
                                    weapons_long_2f1af8 = *job_entity;
                                    weapons_int_2f1b1c = menu_frame_counter;
                                    result = (uint32)launched_entity_count;
                                    if (launched_entity_count <= 19) {
                                        ++launched_entity_count;
                                        return write_log_line("attack force: %s launch, type %d, %d kg", (const char *)arg_1,
                                                              AT(uint8, entity, 48), (int)amount_4);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Creates an explosion owned by an entity at a position.
int64 add_owned_explosion(int128 *model_hash, int64 *pointer_1, uint32 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1, value_4;
    int value_2, value_3;
    Vec256 vector_1;

    wide_2 = *model_hash;
    value_4 = arg_1;
    vector_1 = block_244e40;
    wide_1 = *((uint32 *)pointer_1 + 2);
    value_1 = *pointer_1;
    value_2 = wide_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_ADD_OWNED_EXPLOSION, &wide_2, 9);
}

// ============================================================================
//  Weapon Mods
// ============================================================================

// Reads the hash of an object's current item or its default.
int64 get_weapon_model_hash(int64 ped_weapon_manager) {
    int64 value_1, value_3, value_4, value_5, value_6, value_7;
    uint32 value_2;

    value_1 = AT(uint64, ped_weapon_manager, 40);
    value_2 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_3 = AT(uint64, value_1, 40);
    else
        value_3 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        value_4 = AT(uint32, ped_weapon_manager, 20);
        if ((uint32)value_4 >= AT(uint16, value_3, 272) ||
            ((value_5 = *(uint64 *)(AT(uint64, value_3, 264) + 8 * value_4), !(uint32)is_valid_pointer(value_5))
                 ? (value_6 = 0)
                 : (value_6 = AT(uint64, value_5, 16)),
             !(uint32)is_valid_pointer(value_6) || (value_2 = AT(uint32, value_6, 224)) == 0)) {
            value_7 = AT(uint64, value_3, 16);
            value_2 = 0;
            if ((uint32)is_valid_pointer(value_7))
                return AT(uint32, value_7, 40);
        }
    }
    return value_2;
}

extern Vec256 ymmword_2F2600;
extern Vec256 ymmword_2F2620;
extern Vec256 ymmword_2F25A0;

// Gives the next queued weapon attachment or finish and verifies it.
int64 apply_next_weapon_mod(int64 *pointer_1) {
    int64 result, value_1, value_2, value_3, value_6, value_7, value_10, value_11;
    uint32 value_4;
    int value_5, value_8, value_9, slot_mod_options, value_12, value_13;
    Vec256 vector_1, vector_2;
    char value_14;
    Vec256 *current_applying_mod_record;
    uint8 *text;
    uint8 *text_2;
    uint64 buffer_1[4];
    uint64 buffer_2[2];

    result = (uint32)weapon_mod_queue[0];
    if (weapon_mod_queue[0] == 1 && HIGH_INT32(weapon_mod_queue_counts) < (int)weapon_mod_queue_counts) {
        value_1 = (uint32)weapon_mod_queue[HIGH_INT32(weapon_mod_queue_counts) + 6];
        value_2 = 32 * (uint32) * ((uint8 *)&weapon_mod_queue[38] + HIGH_INT32(weapon_mod_queue_counts));
        value_3 = weapon_editor_data + value_2 + 56;
        value_4 = *(uint32 *)value_3;
        value_14 = *(uint8 *)(weapon_editor_data + value_2 + 86);
        value_5 = 0;
        slot_mod_options = count_slot_mod_options(weapon_editor_data + 32, value_4);
        value_13 = 0;
        value_12 = 0;
        while ((slot_mod_options & ~(slot_mod_options >> 31)) != value_5) {
            if ((uint32)get_slot_mod_option(weapon_editor_data + 32, *(uint32 *)value_3, value_5, &found_mod_record)) {
                if (value_1 && LOW32(ymmword_2F2600.m256_f32[4]) == (uint32)value_1) {
                    weapons_block_2f25a0 = weapons_block_2f2620;
                    weapons_block_2f2580 = found_mod_record;
                    value_12 = 1;
                } else if (!value_14 || (LOW8(ymmword_2F2620.m256_f32[2]) & 1) != 0) {
                    weapons_block_2f25e0 = weapons_block_2f2620;
                    applying_mod_record = found_mod_record;
                    value_13 = 1;
                }
            }
            ++value_5;
        }
        if (value_13 != 0 && value_14 == 0) {
            if (weapons_int_2f2418 == 1)
                goto LABEL_35;
            weapons_int_2f2418 = 1;
            current_applying_mod_record = &applying_mod_record;
            value_8 = 0;
            value_9 = 0;
            weapon_mod_applied_at = menu_frame_counter;
            goto LABEL_34;
        }
        if (value_1 != 0 && value_12 == 0) {
            if (weapons_int_2f2418 == 2)
                goto LABEL_35;
            weapons_int_2f2418 = 2;
            current_applying_mod_record = 0;
            value_8 = value_1;
            weapon_mod_applied_at = menu_frame_counter;
            value_9 = *(uint32 *)value_3;
        LABEL_34:
            if (!(uint32)add_or_take_weapon_mod(current_applying_mod_record, value_8, value_9)) {
            LABEL_36:
                write_log_line("wed: %s %x failed (sent %d)", *(const char **)(value_3 + 16), value_1, weapons_int_2f2418);
                ++HIGH32(weapon_mod_queue_counts);
                weapons_int_2f2418 = 0;
                result = (uint32)int_2f241c++;
                if (!(uint32)result) {
                    text = translate_text("The game refused this item");
                    set_game_text_translated(text);
                    text_2 = translate_text("The game refused this item");
                    return show_refusal_message(text_2);
                }
                return result;
            }
        LABEL_35:
            result = (uint32)(menu_frame_counter - weapon_mod_applied_at);
            if ((uint32)result < 0x97)
                return result;
            goto LABEL_36;
        }
        if (value_13)
            send_weapon_mod_request((int128 *)&applying_mod_record, 0);
        if (value_1 && (LOW8(ymmword_2F25A0.m256_f32[2]) & 1) == 0)
            send_weapon_mod_request((int128 *)&weapons_block_2f2580, 1u);
        result = write_log_line("wed: %s = %x (%d in the slot)", *(const char **)(value_3 + 16), value_1, slot_mod_options);
        ++HIGH32(weapon_mod_queue_counts);
        weapons_int_2f2418 = 0;
    } else {
        value_6 = *pointer_1;
        buffer_2[0] = *pointer_1;
        value_7 = pointer_1[1];
        buffer_2[1] = value_7;
        *(uint128 *)vector_2.m256_f32 = (*(int128 *)0x2413E0LL);
        *(uint128 *)&vector_2.m256_f32[4] = (*(int128 *)0x2413E0LL);
        value_10 = 1;
        value_11 = 0;
        memset(&vector_1, 0, sizeof(vector_1));
        if (weapon_mod_queue[0] != 4) {
            if (weapon_mod_queue[0] == 3) {
                result = (uint32)(menu_frame_counter - weapon_mod_applied_at);
                if ((uint32)result < 3)
                    return result;
                *(uint64 *)vector_2.m256_f32 = 2725352035LL;
                call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, buffer_2, 8u, &vector_1);
                weapon_mod_queue[0] = 4;
            } else {
                if (weapon_mod_queue[0] != 1)
                    return result;
                weapon_mod_queue[0] = 3;
            }
            result = (uint32)menu_frame_counter;
            weapon_mod_applied_at = menu_frame_counter;
            return result;
        }
        result = (uint32)(menu_frame_counter - weapon_mod_applied_at);
        if ((uint32)result > 8 * (uint32)(is_frame_rate_high != 0) + 8) {
            buffer_1[0] = value_6;
            buffer_1[1] = value_7;
            buffer_1[2] = 1;
            call_native_guarded(NATIVE_SET_ALLOW_ANY_WEAPON_DROP, buffer_1, 3u, &vector_1);
            *(uint64 *)vector_2.m256_f32 = AT(uint32, weapon_editor_data, 4);
            call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, buffer_2, 8u, &vector_1);
            refresh_fitted_mods();
            weapon_mod_queue[0] = 0;
            weapon_mod_applied_at = menu_frame_counter;
            ++game_native_call_count;
            return play_ui_sound(3);
        }
    }
    return result;
}

// Reads the current weapon and lists its attachment slots and what is fitted.
int64 build_weapon_mod_slots(int128 *remote_player_record) {
    int64 entity, player_inventory, player_inventory_2, current_weapon_editor_data, result, current_weapon_editor_data_2, value_4, value_5,
        current_weapon_editor_data_3, record, value_6, value_7, current_weapon_editor_data_4, value_10;
    int64 value_11, current_weapon_editor_data_5, value_17, j, value_18, value_19, k, value_22, value_24, value_26, value_28, value_31,
        value_36, value_37;
    int64 value_39, value_40, value_41, value_42, value_43, value_44, value_45, value_47;
    uint32 value_1, hash_string_append_2, hash_string_append_3, hash_string_append_4, hash_string_append_6;
    uint16 value_2, value_8, value_9;
    uint64 value_3, i, value_13, value_15, m;
    bool value_12, value_38;
    int value_14, value_16, value_21, hash_string_append_5, value_23, value_27, value_29, value_30, value_32, value_46;
    char value_20, value_33, value_35, value_49;
    uint8 value_25, value_34;
    int128 wide_1, wide_2, wide_3;
    Vec256 vector_1;
    int16 value_48;
    uint8 *pointer_1;
    uint32 *pointer_2;
    uint32 *current_weapon_editor_data_6;
    uint128 *n;

    entity = get_entity_from_handle(remote_player_record);
    if (entity == read_game_global_pointer(GAME_E0DBCB0))
        player_inventory = get_player_inventory();
    else
        player_inventory = get_ped_weapon_inventory(remote_player_record);
    player_inventory_2 = player_inventory;
    current_weapon_editor_data = weapon_editor_data;
    wide_2 = *remote_player_record;
    value_40 = weapon_editor_data + 16;
    wide_3 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    *(uint32 *)weapon_editor_data = -1;
    AT(uint32, current_weapon_editor_data, 48) = 0;
    result = get_vehicle_ped_is_in(remote_player_record);
    AT(uint32, weapon_editor_data, 4) = result;
    if (player_inventory_2) {
        if ((uint32)result != -1569615261) {
            if ((uint32)result) {
                if ((uint32)result != 1435859023) {
                    result = call_native_guarded(NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT, &wide_2, 5u, &vector_1);
                    if ((LOW8(vector_1.m256_f32[0]) & 1) != 0) {
                        current_weapon_editor_data_2 = weapon_editor_data;
                        AT(uint32, weapon_editor_data, 12) = AT(uint32, player_inventory_2, 8);
                        result = find_record_by_hash(AT(uint32, current_weapon_editor_data_2, 4));
                        value_1 = 0;
                        if (result) {
                            value_2 = 8;
                            if (AT(uint16, result, 32) < 8u)
                                value_2 = AT(uint16, result, 32);
                            value_3 = value_2;
                        } else {
                            value_3 = 0;
                        }
                        value_4 = 4;
                        for (i = 0; i < value_3 && !value_1; ++i) {
                            value_5 = AT(uint64, result, 24);
                            value_1 = 0;
                            if (AT(uint16, value_5, value_4) == 0xFFFF)
                                value_1 = *(uint32 *)(value_5 + value_4 - 4);
                            value_4 += 12;
                        }
                        if (value_1) {
                            result = find_fitted_slot_mod(weapon_editor_data + 16, value_1, &weapons_block_2f2650);
                            current_weapon_editor_data_3 = weapon_editor_data;
                            AT(uint32, weapon_editor_data, 8) = result;
                            if ((uint32)result) {
                                AT(uint128, current_weapon_editor_data_3, 32) = weapons_block_2f2650;
                                record = find_record_by_hash(result);
                                value_6 = 0;
                                if (record)
                                    value_7 = AT(uint64, record, 24);
                                else
                                    value_7 = 0;
                                if ((uint64)(value_7 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                                    value_8 = AT(uint16, record, 32);
                                    value_9 = 40;
                                    if (value_8 < 0x28u)
                                        value_9 = value_8;
                                    value_6 = value_9;
                                }
                                current_weapon_editor_data_4 = weapon_editor_data;
                                value_47 = value_6;
                                value_10 = 0;
                                value_42 = (uint32)value_6;
                                value_11 = 12LL * (uint32)value_6;
                                pointer_1 = (uint8 *)(weapon_editor_data + 87);
                                while (value_11 != value_10) {
                                    value_12 = *(uint16 *)(value_7 + value_10 + 4) == 0xFFFF;
                                    *(uint32 *)(pointer_1 - 31) = AT(uint32, value_7, value_10);
                                    *(uint128 *)(pointer_1 - 27) = 0u;
                                    *(uint128 *)(pointer_1 - 17) = 0u;
                                    *(pointer_1 - 1) = value_12;
                                    *pointer_1 = 0;
                                    pointer_1 += 32;
                                    value_10 += 12;
                                }
                                AT(uint32, current_weapon_editor_data_4, 48) = value_47;
                                refresh_fitted_mods();
                                current_weapon_editor_data_5 = weapon_editor_data;
                                pointer_2 = &data_26f930;
                                value_13 = 0;
                                value_14 = -1;
                                while (value_13 <= 0x6E && value_14 < 0) {
                                    value_14 = -1;
                                    if (*pointer_2 == AT(uint32, weapon_editor_data, 4))
                                        value_14 = value_13;
                                    ++value_13;
                                    pointer_2 += 7;
                                }
                                hash_string_append_6 = 0;
                                if (value_14 >= 0) {
                                    value_15 = weapons_data_27b9e0[value_14];
                                    if (value_15 <= 0x2C) {
                                        hash_string_append_2 = hash_string_append(0, "slotid_weaponmod_");
                                        hash_string_append_3 =
                                            hash_string_append(hash_string_append_2,
                                                               (uint8 *)&weapons_data_27ba50 + *((int *)&weapons_data_27ba50 + value_15));
                                        hash_string_append_6 = hash_string_append(hash_string_append_3, "_");
                                    }
                                }
                                value_16 = AT(uint32, current_weapon_editor_data_5, 48);
                                value_17 = current_weapon_editor_data_5 + 56;
                                value_44 = value_17;
                                value_43 = value_16 & (uint32) ~(value_16 >> 31);
                                for (j = 0; j != value_43; j = value_41 + 1) {
                                    value_41 = j;
                                    value_18 = 32 * j;
                                    *(uint16 *)(value_17 + value_18 + 26) = -14333;
                                    *(uint64 *)(value_17 + value_18 + 16) = "Signature";
                                    *(uint8 *)(value_17 + value_18 + 28) = 1;
                                    value_19 = value_17 + value_18;
                                    value_20 = -56;
                                    value_21 = AT(uint32, value_17, value_18);
                                    for (k = 0; k != 18; ++k) {
                                        if (*((uint32 *)&weapons_data_27bc70 + 2 * k) == value_21) {
                                            AT(uint8, value_19, 26) = *((uint8 *)&weapons_data_27bc70 + 8 * k + 4);
                                            AT(uint64, value_19, 16) = (char *)weapons_data_27bb04 +
                                                                       weapons_data_27bb04[*((uint8 *)&weapons_data_27bc70 + 8 * k + 5)];
                                            value_20 = k + 100;
                                            AT(uint8, value_19, 27) = k + 100;
                                        }
                                    }
                                    if (hash_string_append_6) {
                                        value_22 = 0;
                                        for (m = 0; value_20 == -56 && m < 0x21; ++m) {
                                            hash_string_append_4 = hash_string_append(
                                                hash_string_append_6, &weapons_data_27bb34[*(int *)&weapons_data_27bb34[value_22]]);
                                            if ((uint32)finish_joaat_hash(hash_string_append_4) == value_21 ||
                                                (hash_string_append_5 = hash_string_append(hash_string_append_4, "_default"),
                                                 value_23 = finish_joaat_hash(hash_string_append_5), value_20 = -56,
                                                 value_23 == value_21)) {
                                                AT(uint8, value_19, 26) = 0;
                                                value_24 = 669259789;
                                                AT(uint64, value_19, 16) =
                                                    (char *)&weapons_data_27bbb8 + *(int *)((char *)&weapons_data_27bbb8 + value_22);
                                                AT(uint8, value_19, 27) = m;
                                                AT(uint8, value_19, 29) = weapons_data_27bc40[m] & 7;
                                                value_25 = _bittest64(&value_24, m);
                                                if (!AT(uint32, value_19, 4))
                                                    value_25 = 1;
                                                value_20 = m;
                                                AT(uint8, value_19, 28) = value_25;
                                            }
                                            value_22 += 4;
                                        }
                                    }
                                    value_17 = value_44;
                                }
                                build_weapon_mod_options(-1);
                                current_weapon_editor_data_6 = (uint32 *)weapon_editor_data;
                                value_26 = 0;
                                value_27 = 0;
                                value_28 = weapon_editor_data + 56;
                                while (value_26 != value_42) {
                                    value_29 = *(uint32 *)(value_28 + 32 * value_26 + 4);
                                    value_30 = *(uint32 *)(value_28 + 32 * value_26 + 8);
                                    value_31 = *(uint64 *)(value_28 + 32 * value_26);
                                    value_46 = *(uint32 *)(value_28 + 32 * value_26 + 20);
                                    value_45 = *(uint64 *)(value_28 + 32 * value_26 + 12);
                                    value_32 = *(uint16 *)(value_28 + 32 * value_26 + 24);
                                    value_33 = *(uint8 *)(value_28 + 32 * value_26 + 26);
                                    value_34 = *(uint8 *)(value_28 + 32 * value_26 + 27);
                                    value_35 = *(uint8 *)(value_28 + 32 * value_26 + 28);
                                    value_48 = *(uint16 *)(value_28 + 32 * value_26 + 29);
                                    value_49 = *(uint8 *)(value_28 + 32 * value_26 + 31);
                                    if (value_32 && (value_32 != 1 || value_29 != value_30 || value_35 != 0)) {
                                        value_36 = value_27++;
                                        value_37 = value_36 << 32;
                                        for (n = (uint128 *)(value_28 + 32 * value_36);; n -= 2) {
                                            value_38 = value_36-- == 0;
                                            if (value_38 || *((uint8 *)n - 5) <= value_34)
                                                break;
                                            wide_1 = *(n - 1);
                                            value_37 -= 0x100000000LL;
                                            *n = *(n - 2);
                                            n[1] = wide_1;
                                        }
                                        value_39 = value_37 >> 27;
                                        AT(uint64, value_28, value_39) = value_31;
                                        *(uint32 *)(value_28 + value_39 + 8) = value_30;
                                        *(uint64 *)(value_28 + value_39 + 12) = value_45;
                                        *(uint32 *)(value_28 + value_39 + 20) = value_46;
                                        *(uint16 *)(value_28 + value_39 + 24) = value_32;
                                        *(uint8 *)(value_28 + value_39 + 26) = value_33;
                                        *(uint8 *)(value_28 + value_39 + 27) = value_34;
                                        *(uint8 *)(value_28 + value_39 + 28) = value_35;
                                        *(uint16 *)(value_28 + value_39 + 29) = value_48;
                                        *(uint8 *)(value_28 + value_39 + 31) = value_49;
                                    }
                                    ++value_26;
                                }
                                current_weapon_editor_data_6[12] = value_27;
                                *current_weapon_editor_data_6 = 3 * (value_27 != 0) - 1;
                                return write_log_line("wed: who %d spec %x kit %x slots %d of %d", weapon_editor_target_kind,
                                                      current_weapon_editor_data_6[1], current_weapon_editor_data_6[2], value_27, value_47);
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Probably: queues and gives a component to the held weapon if it lacks it.
int64 add_component_to_weapon(int128 *remote_player_record) {
    int64 ped_weapon_inventory, value_3, current_weapon_component_data, value_4, value_6;
    int vehicle_ped_is, value_2, vehicle_ped_is_2, value_5;
    uint32 value_1;
    int128 wide_1;
    Vec256 vector_1;
    uint8 buffer_1[40];

    ped_weapon_inventory = get_ped_weapon_inventory(remote_player_record);
    vehicle_ped_is = get_vehicle_ped_is_in(remote_player_record);
    value_1 = 0;
    value_2 = AT(uint32, weapon_component_data, 576);
    wide_1 = *remote_player_record;
    memset(&vector_1, 0, sizeof(vector_1));
    value_3 = weapon_component_data + ((uint8)(value_2 & 7) << 6);
    *(uint64 *)buffer_1 = value_3;
    memset(&buffer_1[8], 0, 32);
    value_6 = 0;
    if (ped_weapon_inventory) {
        vehicle_ped_is_2 = vehicle_ped_is;
        if (vehicle_ped_is != -1569615261) {
            if (vehicle_ped_is) {
                if (vehicle_ped_is != 1435859023 && value_2 <= 7) {
                    call_native_guarded(NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT, &wide_1, 5u, &vector_1);
                    if ((LOW8(vector_1.m256_f32[0]) & 1) != 0) {
                        AT(uint32, value_3, 16) = vehicle_ped_is_2;
                        current_weapon_component_data = weapon_component_data;
                        *(uint32 *)(weapon_component_data + 4LL * AT(int, weapon_component_data, 576) + 512) =
                            AT(uint32, ped_weapon_inventory, 8);
                        value_4 = AT(int, current_weapon_component_data, 576);
                        value_5 = menu_frame_counter + 12;
                        AT(uint32, current_weapon_component_data, 576) = value_4 + 1;
                        *(uint32 *)(current_weapon_component_data + 4 * value_4 + 544) = value_5;
                        *(Vec256 *)buffer_1 = block_244b40;
                        *(uint64 *)&buffer_1[32] = 1;
                        call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, &wide_1, 8u, &vector_1);
                        return 1;
                    }
                }
            }
        }
    }
    return value_1;
}

// Builds the queue of slots to change for one, all or matching items.
int64 queue_weapon_mod_changes(int arg_1, int arg_2, uint32 arg_3) {
    int64 current_weapon_editor_data, j, current_weapon_editor_data_2, value_1, value_2, i, current_weapon_editor_data_3, value_4, value_5,
        value_8, current_weapon_editor_data_4, value_10;
    uint32 value_3;
    int component_item_hash, value_6, value_9;
    uint64 value_7;
    int64 result;
    uint8 *pointer_1;
    uint8 *pointer_2;

    weapons_int_2f2418 = 0;
    weapon_mod_queue_counts = 0;
    if (arg_1 == -1) {
        current_weapon_editor_data_2 = weapon_editor_data;
        value_1 = 0;
        pointer_2 = (uint8 *)(weapon_editor_data + 82);
        while (value_1 < AT(int, current_weapon_editor_data_2, 48)) {
            if (*pointer_2 && *(uint32 *)(pointer_2 - 22))
                push_weapon_mod_change(value_1, 0);
            ++value_1;
            pointer_2 += 32;
        }
    } else {
        current_weapon_editor_data = weapon_editor_data;
        if (arg_1 < 0) {
            value_2 = 0;
            for (i = 0; i < AT(int, current_weapon_editor_data, 48); ++i) {
                value_3 = *(uint32 *)(current_weapon_editor_data + 2 * value_2 + 60);
                weapon_mod_slot_selections[value_2] = value_3;
                if (value_3) {
                    component_item_hash = get_component_item_hash(value_3);
                    current_weapon_editor_data = weapon_editor_data;
                } else {
                    component_item_hash = 0;
                }
                *(uint32 *)((char *)&weapon_mod_slot_option_counts + value_2 * 4) = component_item_hash;
                ++value_2;
            }
            build_weapon_mod_options(-2);
            current_weapon_editor_data_3 = weapon_editor_data;
            value_4 = 0;
            value_5 = weapon_editor_data + 56;
            current_weapon_editor_data_4 = weapon_editor_data;
            value_10 = weapon_editor_data + 56;
            while (value_4 < AT(int, current_weapon_editor_data_3, 48)) {
                value_6 = weapon_mod_slot_selections[value_4];
                value_7 = 0;
                value_8 = value_5 + 32 * value_4;
                while (arg_1 == -3 && value_7 < 0xD) {
                    value_9 = *(uint32 *)value_8;
                    if (value_7 > 5) {
                        if (value_9 == weapons_data_27c120[value_7 - 6])
                            value_6 = 0;
                    } else if (value_9 == weapons_data_27c0f0[2 * value_7]) {
                        value_6 = weapons_data_27c0f0[2 * value_7 + 1];
                    }
                    ++value_7;
                }
                if (arg_1 == -3 && AT(uint8, value_8, 27) == 0xC8)
                    value_6 = 0;
                if (value_6 != AT(uint32, value_8, 4)) {
                    push_weapon_mod_change(value_4, value_6);
                    value_5 = value_10;
                    current_weapon_editor_data_3 = current_weapon_editor_data_4;
                }
                ++value_4;
            }
        } else {
            pointer_1 = (uint8 *)(weapon_editor_data + 84);
            for (j = 0; j < AT(int, current_weapon_editor_data, 48); ++j) {
                if (*((uint32 *)pointer_1 - 7) == arg_2 && (arg_3 || *pointer_1))
                    push_weapon_mod_change(j, arg_3);
                pointer_1 += 32;
            }
        }
    }
    result = (uint32)weapon_mod_queue_counts != 0;
    weapon_mod_queue[0] = weapon_mod_queue_counts != 0;
    return result;
}

// Sends a request to add or remove an attachment and logs a refusal.
int64 add_or_take_weapon_mod(int64 arg_1, int arg_2, int arg_3) {
    int value_1, value_3;
    int64 current_weapon_editor_data, inventory_validate_item_list, inventory_create_item_collection_2;
    uint64 inventory_create_item_collection;
    uint32 value_2;
    const char *text;

    value_1 = arg_2;
    memset((Vec256 *)&weapon_mod_table, 0, 0x50u);
    memset((Vec256 *)&weapon_item_info, 0, 0x30u);
    int_2f2530 = 94815133;
    int_2f2550 = 1;
    if (arg_1) {
        weapon_mod_table = (int64)&data_27b9a0;
        int_2f253c = AT(uint32, arg_1, 16);
        memcpy(&data_2f2540, (char *)arg_1, 0x10u);
        current_weapon_editor_data = weapon_editor_data;
    } else {
        current_weapon_editor_data = weapon_editor_data;
        weapon_mod_table = (int64)&weapons_data_27b9c0;
        weapons_int_2f254c = arg_2;
        memcpy(&weapons_data_2f2554, (char *)(weapon_editor_data + 32), sizeof(weapons_data_2f2554));
        weapons_int_2f2564 = arg_3;
    }
    long_2eb5d0 = 0x100000001LL;
    int_2eb5d8 = 8;
    long_2eb5f0 = (int64)&weapon_mod_table;
    inventory_validate_item_list = (uint32)call_native_with_arguments(NATIVE_INVENTORY_VALIDATE_ITEM_LIST, 3u,
                                                                      AT(uint32, current_weapon_editor_data, 12), &weapon_item_info, 0, 0);
    if (!inventory_validate_item_list) {
        inventory_create_item_collection = call_native_with_arguments(NATIVE_INVENTORY_CREATE_ITEM_COLLECTION_BY_SLOT, 3u,
                                                                      AT(uint32, weapon_editor_data, 12), 94815133, -1, 0);
        if (inventory_create_item_collection <= 0xE) {
            inventory_create_item_collection_2 = inventory_create_item_collection;
            if (call_native_with_arguments(NATIVE_INVENTORY_COMPARE_GUIDS, 3u, inventory_create_item_collection, &weapon_mod_table, 0, 0) >=
                0) {
                call_native_with_arguments(NATIVE_INVENTORY_APPLY_ITEM_COLLECTION, 3u, inventory_create_item_collection_2, 0, 0, 0);
                return 1;
            }
            call_native_with_arguments(NATIVE_INVENTORY_DESTROY_ITEM_COLLECTION, 3u, inventory_create_item_collection_2, 0, 0, 0);
        }
    }
    text = "take";
    if (arg_1)
        value_1 = AT(uint32, arg_1, 16);
    else
        text = "add";
    value_3 = value_1;
    value_2 = 0;
    write_log_line("wed: %s %x refused (check %x)", text, value_3, inventory_validate_item_list);
    return value_2;
}

// Asks how many attachments fit a slot, at most 32.
int64 count_slot_mod_options(int64 arg_1, uint32 arg_2) {
    int64 value_1, result;
    uint32 buffer_1[8];
    uint64 buffer_2[4];

    value_1 = AT(uint32, weapon_editor_data, 12);
    memset(buffer_1, 0, sizeof(buffer_1));
    buffer_2[0] = value_1;
    buffer_2[1] = arg_1;
    buffer_2[2] = arg_2;
    call_native_guarded(NATIVE_INVENTORY_GET_CHILDREN_IN_SLOT_COUNT, buffer_2, 3u, buffer_1);
    result = 32;
    if (buffer_1[0] < 32)
        return buffer_1[0];
    return result;
}

// Fetches one attachment record for a slot.
int64 get_slot_mod_option(int64 arg_1, uint32 arg_2, int arg_3, uint128 *pointer_1) {
    int64 value_1;
    uint64 buffer_1[6];
    uint8 buffer_2[48];

    value_1 = AT(uint32, weapon_editor_data, 12);
    memset(buffer_2, 0, 32);
    buffer_1[0] = value_1;
    buffer_1[1] = arg_1;
    buffer_1[2] = arg_2;
    buffer_1[3] = arg_3;
    buffer_1[4] = pointer_1;
    pointer_1[2] = 0u;
    pointer_1[3] = 0u;
    *pointer_1 = 0u;
    pointer_1[1] = 0u;
    call_native_guarded(NATIVE_INVENTORY_GET_CHILDREN_IN_SLOT_ITEM, buffer_1, 5u, buffer_2);
    return buffer_2[0] & 1;
}

// Probably: calls a native with the ped, component and reason hash.
int64 send_weapon_mod_request(int128 *pointer_1, uint32 arg_1) {
    uint64 buffer_1[4];
    uint8 buffer_2[32];

    weapons_block_2f2640 = *pointer_1;
    buffer_1[0] = AT(uint32, weapon_editor_data, 12);
    buffer_1[1] = &weapons_block_2f2640;
    buffer_1[2] = arg_1;
    buffer_1[3] = 94815133;
    memset(buffer_2, 0, sizeof(buffer_2));
    return call_native_guarded(NATIVE_INVENTORY_EQUIP_ITEM_WITH_GUID, buffer_1, 4u, buffer_2);
}

// Updates each slot with the component currently fitted.
int64 refresh_fitted_mods(void) {
    int64 current_weapon_editor_data, value_1, i, result;
    int fitted_slot_mod;
    uint8 buffer_1[96];

    current_weapon_editor_data = weapon_editor_data;
    value_1 = 0;
    for (i = 0;; ++i) {
        result = AT(int, current_weapon_editor_data, 48);
        if (i >= result)
            break;
        fitted_slot_mod =
            find_fitted_slot_mod(current_weapon_editor_data + 32, *(uint32 *)(current_weapon_editor_data + value_1 + 56), buffer_1);
        current_weapon_editor_data = weapon_editor_data;
        *(uint32 *)(weapon_editor_data + value_1 + 60) = fitted_slot_mod;
        value_1 += 32;
    }
    return result;
}

// Returns the component in a slot that is marked as equipped.
int64 find_fitted_slot_mod(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int slot_mod_options, value_1, value_2;

    slot_mod_options = count_slot_mod_options(arg_1, arg_2);
    value_1 = 0;
    value_2 = slot_mod_options & ~(slot_mod_options >> 31);
    while (1) {
        if (value_2 == value_1)
            return 0;
        if ((uint32)get_slot_mod_option(arg_1, arg_2, value_1, (uint128 *)arg_3) && (AT(uint8, arg_3, 40) & 1) != 0)
            break;
        ++value_1;
    }
    return AT(uint32, arg_3, 16);
}

// Collects and names the available attachments for one or all slots.
int64 build_weapon_mod_options(int64 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_2, value_4, value_5, i, value_6, value_7, value_9, value_10, value_11, value_12,
        value_13, value_14;
    int64 value_15, value_16, value_17, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27;
    uint32 value_1, remap_component_hash_2, component_item_hash, value_28;
    int value_3, is_valid, value_8, component_definition, remap_component_hash_3, value_18;

    value_27 = arg_1;
    game_global_pointer = read_game_global_pointer(GAME_E0EDB10);
    game_global_pointer_2 = game_global_pointer;
    value_1 = 0;
    if (game_global_pointer)
        value_2 = AT(uint64, game_global_pointer, 88);
    else
        value_2 = 0;
    if ((int)value_27 > 0)
        value_1 = value_27;
    if ((int)value_27 < 0)
        value_3 = AT(uint32, weapon_editor_data, 48);
    else
        value_3 = value_27 + 1;
    is_valid = is_valid_pointer(value_2);
    value_4 = 0;
    if (is_valid)
        value_23 = AT(uint16, game_global_pointer_2, 96);
    else
        value_23 = 0;
    value_25 = value_2;
    value_20 = value_1;
    value_26 = value_3;
    value_21 = 4LL * value_1;
    value_5 = 32LL * value_1;
    for (i = 0; i != value_23; i = value_22 + 1) {
        value_6 = 104 * i;
        value_24 = value_4;
        value_22 = i;
        value_7 = *(uint64 *)(value_2 + 104 * i + 8);
        if ((uint32)is_valid_pointer(value_7)) {
            value_8 = value_27;
            value_19 = AT(uint16, value_7, 48);
            if ((uint16)(value_19 - 17) >= 0xFFF0u) {
                value_9 = AT(uint64, value_7, 40);
                value_10 = value_26;
                if ((uint64)(value_9 - 0x10000) >> 16 <= 0x7FFFFFFE) {
                    remap_component_hash_2 = AT(uint32, value_25, value_6);
                    value_11 = 0;
                    value_28 = remap_component_hash_2;
                    while (value_11 != value_19) {
                        value_12 = value_20;
                        value_13 = 0;
                        while (value_12 < value_10) {
                            value_14 = value_5 + weapon_editor_data;
                            if (*(uint32 *)(value_9 + 4 * value_11) != *(uint32 *)(value_5 + weapon_editor_data + 8 * value_13 + 56))
                                goto LABEL_36;
                            if (*(uint8 *)(value_14 + 8 * value_13 + 82) == 1) {
                                component_definition = find_component_definition(remap_component_hash_2, &value_18);
                                remap_component_hash_2 = value_28;
                                value_10 = value_26;
                                value_8 = value_27;
                                if (!component_definition)
                                    goto LABEL_36;
                            } else if (*(uint8 *)(value_14 + 8 * value_13 + 83) == 0xC8) {
                                remap_component_hash_3 = remap_component_hash(remap_component_hash_2);
                                remap_component_hash_2 = value_28;
                                value_10 = value_26;
                                value_8 = value_27;
                                if (remap_component_hash_3 == value_28)
                                    goto LABEL_36;
                            }
                            if (value_8 == -1) {
                                value_16 = value_5 + weapon_editor_data;
                                ++*(uint16 *)(value_16 + 8 * value_13 + 80);
                                *(uint32 *)(value_16 + 8 * value_13 + 64) = remap_component_hash_2;
                            } else if (value_8 == -2) {
                                if (!*(uint8 *)(value_5 + weapon_editor_data + 8 * value_13 + 82) &&
                                    *(uint8 *)(value_5 + weapon_editor_data + 8 * value_13 + 85)) {
                                    component_item_hash = get_component_item_hash(remap_component_hash_2);
                                    value_15 = value_13 + value_21;
                                    if (component_item_hash <= *(uint32 *)((char *)&weapon_mod_slot_option_counts + value_13 + value_21)) {
                                        value_8 = value_27;
                                        value_10 = value_26;
                                        remap_component_hash_2 = value_28;
                                    } else {
                                        remap_component_hash_2 = value_28;
                                        *(uint32 *)((char *)&weapon_mod_slot_option_counts + value_15) = component_item_hash;
                                        value_8 = value_27;
                                        value_10 = value_26;
                                        *(uint32 *)((char *)&weapon_mod_slot_selections + value_15) = remap_component_hash_2;
                                    }
                                }
                            } else if (value_8 >= 0 && (int)value_24 < 136) {
                                value_17 = (int)value_24;
                                value_24 = (uint32)(value_24 + 1);
                                *(uint32 *)(weapon_mod_option_list + 4 * value_17 + 12) = remap_component_hash_2;
                            }
                        LABEL_36:
                            ++value_12;
                            value_13 += 4;
                        }
                        ++value_11;
                    }
                }
                value_2 = value_25;
            }
        }
        value_4 = value_24;
    }
    return (uint32)value_4;
}

// Binary searches component definitions and returns the bank item hash.
int64 get_component_item_hash(uint32 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, result, value_5, value_7;
    int value_2, value_3, value_4, is_valid;
    uint32 value_6;
    uint32 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_E0F0030);
    game_global_pointer_2 = game_global_pointer;
    if (game_global_pointer)
        value_1 = AT(uint64, game_global_pointer, 48);
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint16, game_global_pointer_2, 56) - 1;
    else
        value_2 = -1;
    result = 0;
    value_3 = 0;
    while (value_3 <= value_2) {
        value_4 = (value_3 + value_2) >> 1;
        value_5 = 40LL * value_4;
        value_6 = AT(uint32, value_1, value_5);
        if (value_6 == arg_1) {
            value_7 = *(uint64 *)(value_1 + value_5 + 24);
            is_valid = is_valid_pointer(value_7);
            result = 0;
            if (is_valid && *(uint16 *)(value_1 + value_5 + 32))
                pointer_1 = *(uint32 **)(value_7 + 16);
            else
                pointer_1 = 0;
            if ((uint64)(pointer_1 - 0x4000) >> 16 <= 0x7FFFFFFE && *pointer_1 == 2084597891)
                return (uint32)pointer_1[1];
            return result;
        }
        if (value_6 > arg_1)
            value_2 = value_4 - 1;
        else
            value_3 = value_4 + 1;
    }
    return result;
}

// Binary searches the component definition table by hash.
int64 find_component_definition(uint32 remap_component_hash_2, uint32 *pointer_1) {
    int64 game_global_pointer, value_1, result, value_5, value_7;
    int value_2, value_3, value_4, value_8, value_9, value_10;
    uint32 value_6, i;

    game_global_pointer = read_game_global_pointer(GAME_E0EDB10);
    if (!game_global_pointer) {
        *pointer_1 = 0;
        goto LABEL_5;
    }
    value_1 = AT(uint64, game_global_pointer, 272);
    *pointer_1 = 0;
    if (!value_1) {
    LABEL_5:
        value_2 = -1;
        value_1 = 0;
        goto LABEL_6;
    }
    value_2 = AT(uint16, game_global_pointer, 280) - 1;
LABEL_6:
    value_3 = 0;
    result = 0;
    do {
        if (value_3 > value_2)
            break;
        value_4 = (value_3 + value_2) >> 1;
        value_5 = 48LL * value_4;
        value_6 = AT(uint32, value_1, value_5);
        if (value_6 == remap_component_hash_2) {
            value_7 = *(uint64 *)(value_1 + value_5 + 16);
            value_8 = *(uint32 *)(value_1 + value_5 + 24);
            if ((uint16)value_8 >= 0x10u)
                LOW16(value_8) = 16;
            for (i = 0; value_7 && i < (uint16)value_8; ++i) {
                if (AT(uint16, value_7, 16)) {
                    if (*(uint32 *)value_7 == 14460646) {
                        *pointer_1 = **(uint32 **)(value_7 + 8);
                    } else if (*(uint32 *)value_7 == 1930979378) {
                        result = **(uint32 **)(value_7 + 8);
                    }
                }
                value_7 += 24;
            }
        } else {
            value_9 = value_4 - 1;
            value_10 = value_4 + 1;
            if (remap_component_hash_2 < value_6) {
                value_10 = value_3;
                value_2 = value_9;
            }
            value_3 = value_10;
        }
    } while (value_6 != remap_component_hash_2);
    return result;
}

// Replaces a hash using a 120 pair table.
int64 remap_component_hash(uint32 arg_1) {
    int64 result, value_1, value_2;

    result = arg_1;
    value_1 = 0;
    while (value_1 != 120) {
        value_2 = value_1 + 1;
        if (weapons_data_27bd00[2 * value_1++] == arg_1)
            return weapons_data_27bd00[2 * value_2 - 1];
    }
    return result;
}

// Builds a readable name for an optic reticle material and tint.
int64 name_optic_reticle_tint(char *text_1, int64 text, int64 arg_1) {
    int value_1, hash_string_append_5;
    int64 i, value_2, result, value_3, value_4, value_6;
    uint32 hash_string_append_2, hash_string_append_3, hash_string_append_4, hash_string_append_6;
    char value_5;
    uint8 *text_2;
    char *text_3;
    uint8 *text_4;
    uint8 *text_5;
    char *text_6;
    char *j;
    char *text_7;
    uint8 *append_string_2;
    uint8 *append_string_3;

    value_1 = arg_1;
    for (i = 0; i != 12; i += 4) {
        value_2 = i + 4;
        if (*(uint32 *)((char *)&weapons_data_27c0c0 + i) == value_1) {
            text_2 = translate_text(&weapons_data_27c0cc[*(int *)&weapons_data_27c0cc[value_2 - 4]]);
            return (int64)copy_utf8_string(text_1, text, text_2);
        }
    }
    value_3 = 0;
    hash_string_append_2 = hash_string_append(0, "weapondeco_material_opticreticle_");
    hash_string_append_6 = hash_string_append_2;
LABEL_6:
    if (value_3 == 9)
        return 0;
    text_3 = weapons_pointer_225220[value_3];
    value_6 = value_3;
    hash_string_append_3 = hash_string_append(hash_string_append_2, text_3);
    hash_string_append_4 = hash_string_append(hash_string_append_3, "_tint_");
    value_4 = 0;
    do {
        if (value_4 == 48) {
            hash_string_append_2 = hash_string_append_6;
            value_3 = value_6 + 1;
            goto LABEL_6;
        }
        text_4 = *(uint8 **)((char *)&weapons_pointer_225270 + value_4);
        hash_string_append_5 = hash_string_append(hash_string_append_4, text_4);
        value_4 += 8;
    } while ((uint32)finish_joaat_hash(hash_string_append_5) != value_1);
    if (value_6 == 8) {
        text_5 = translate_text("Tyrone's dot");
        text_6 = text_1;
        j = copy_utf8_string(text_1, text - 12, text_5);
    } else {
        text_6 = text_1;
        text_7 = text_3 + 2;
        for (j = text_1 + 2;; ++j) {
            value_5 = *(text_7 - 2);
            if (value_5 == 95)
                break;
            *(j - 2) = value_5;
            ++text_7;
        }
        *(j - 2) = 32;
        *(j - 1) = *text_7;
        *j = 0;
    }
    append_string_2 = append_string(j, " (");
    if (*text_6 >= 97)
        *text_6 -= 32;
    append_string_3 = append_string(append_string_2, text_4);
    result = (int64)append_string(append_string_3, ")");
    *append_string_2 -= 32;
    return result;
}

// Works out which oil or varnish finish a material hash is.
int64 identify_wood_finish(int arg_1) {
    uint32 hash_string_append_2, hash_string_append_3, hash_string_append_4, hash_string_append_6, hash_string_append_7;
    int value_1, hash_string_append_5, value_4;
    int64 value_2;
    char value_3;
    char *text;
    int16 buffer_1[21];

    hash_string_append_2 = hash_string_append(0, "weapondeco_material_wood_");
    value_1 = 0;
    hash_string_append_7 = hash_string_append_2;
    while (1) {
        if (value_1 == 2)
            return 0;
        text = "varnish_";
        value_4 = value_1;
        if (!value_1)
            text = "oil_";
        hash_string_append_3 = hash_string_append(hash_string_append_2, text);
        value_2 = 0;
        hash_string_append_6 = hash_string_append_3;
    LABEL_6:
        if (value_2 != 3)
            break;
        hash_string_append_2 = hash_string_append_7;
        value_1 = value_4 + 1;
    }
    hash_string_append_4 =
        hash_string_append(hash_string_append_3, (uint8 *)&weapons_data_27c0d8 + *((int *)&weapons_data_27c0d8 + value_2));
    value_3 = 50;
    for (buffer_1[0] = 49;; LOW8(buffer_1[0]) = value_3++) {
        if (value_3 == 55) {
            hash_string_append_3 = hash_string_append_6;
            ++value_2;
            goto LABEL_6;
        }
        hash_string_append_5 = hash_string_append(hash_string_append_4, buffer_1);
        if ((uint32)finish_joaat_hash(hash_string_append_5) == arg_1)
            return (uint32)(value_2 + 4 * value_4 + 1);
    }
}

// Appends a slot and component to the change queue.
int64 push_weapon_mod_change(char arg_1, int arg_2) {
    int64 result;

    result = (int)weapon_mod_queue_counts;
    if ((int)weapon_mod_queue_counts <= 31LL) {
        *((uint8 *)&weapon_mod_queue[38] + (int)weapon_mod_queue_counts) = arg_1;
        result = (int)weapon_mod_queue_counts;
        LOW32(weapon_mod_queue_counts) = weapon_mod_queue_counts + 1;
        weapon_mod_queue[result + 6] = arg_2;
    }
    return result;
}

// Checks that at least two of four slots are free.
int64 has_two_free_effect_slots(void) {
    uint32 value_1;
    int64 i;

    value_1 = 0;
    for (i = 0; i != 864; i += 216)
        value_1 += AT(uint32, spawn_parent_table, i) == 0;
    return value_1 >= 2;
}

// ============================================================================
//  Thrown Weapons
// ============================================================================

// Checks whether the weapon's table index falls in two special ranges.
int64 is_thrown_weapon(int64 item_hash) {
    int weapon_index;

    weapon_index = find_weapon_index(item_hash);
    if (weapon_index < 0)
        return 0;
    if ((uint32)(weapon_index - 59) > 0xFFFFFFFB)
        return 1;
    return (uint32)(weapon_index - 92) < 0xC;
}

// Raycasts along the camera beyond the player to find the aim point.
int64 find_throw_aim_point(int64 model_hash, int64 arg_1, uint32 arg_2, int64 model_hash_2, int64 arg_3) {
    int value_1;
    float amount_1, amount_2, amount_3;
    int64 i, j, result, text;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[13];

    value_1 = arg_3;
    get_camera_position_rotation(buffer_2, buffer_3);
    amount_1 = 0.0;
    for (i = 0; i != 3; ++i)
        amount_1 = (float)((float)(*(float *)(arg_1 + 4 * i) - buffer_2[i]) * buffer_3[i]) + amount_1;
    for (j = 0; j != 3; ++j) {
        amount_2 = buffer_2[j];
        amount_3 = buffer_3[j];
        buffer_1[j] = (float)(amount_3 * amount_1) + amount_2;
        *(float *)(model_hash_2 + 4 * j) = (float)(amount_3 * 100.0) + amount_2;
    }
    result = cast_ray((int)buffer_1, model_hash_2, arg_2, model_hash, (int)&text, value_1);
    if ((uint32)result) {
        *(uint64 *)model_hash_2 = text;
    }
    return result;
}

// Computes the arc velocity of a given speed to reach a target.
void solve_ballistic_velocity(float *pointer_1, float *pointer_2, float amount_1) {
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;

    amount_2 = *pointer_1;
    amount_3 = pointer_1[2];
    amount_4 = amount_1 * amount_1;
    amount_5 = sqrtf((float)(amount_2 * amount_2) + (float)(pointer_1[1] * pointer_1[1])) + 0.001;
    amount_6 = (float)(amount_4 * amount_4) + (float)((float)((float)((float)(amount_5 * 9.8100004) * amount_5) +
                                                              (float)((float)(amount_1 * amount_1) * (float)(amount_3 + amount_3))) *
                                                      -9.8100004);
    if (amount_6 <= 0.0)
        amount_7 = (float)(amount_3 / amount_5) + 0.34999999;
    else
        amount_7 = (float)(amount_4 - sqrtf(amount_6)) / (float)(amount_5 * 9.8100004);
    amount_8 = amount_1 / sqrtf((float)(amount_7 * amount_7) + 1.0);
    *pointer_2 = (float)(amount_2 / amount_5) * amount_8;
    pointer_2[1] = (float)(pointer_1[1] / amount_5) * amount_8;
    pointer_2[2] = amount_7 * amount_8;
}

// Moves the thrown weapon back to the hand and ends after a time limit.
int64 update_thrown_weapon_return(int64 arg_1, int64 remote_player_record) {
    uint32 value_1, value_4;
    int64 value_2, result, value_5, text, value_6, value_7, value_8;
    bool value_3;
    Vec256 vector_1;
    uint8 buffer_1[32];
    uint64 buffer_2[3];

    value_1 = menu_frame_counter - AT(uint32, arg_1, 52);
    text = *(uint64 *)remote_player_record;
    value_6 = AT(uint64, remote_player_record, 8);
    value_7 = arg_1 + 32;
    value_2 = AT(int, arg_1, 56);
    buffer_2[0] = text;
    buffer_2[1] = value_6;
    value_8 = value_2;
    result = AT(uint32, arg_1, 48);
    value_5 = 0;
    buffer_2[2] = result;
    vector_1 = block_244d80;
    if (value_2 >= 0) {
        result = call_native_no_result_buffer(NATIVE_SET_AMMO_IN_CLIP, &text, 4);
        if ((result & 1) != 0)
            AT(uint32, arg_1, 56) = -1;
    }
    if (!AT(uint8, arg_1, 93) ||
        (result = get_vehicle_ped_is_in((int128 *)remote_player_record), value_3 = (uint32)result == AT(uint32, arg_1, 48),
         AT(uint8, arg_1, 93) = (uint32)result != AT(uint32, arg_1, 48), value_3) ||
        (result = call_native_guarded(NATIVE_SET_CURRENT_PED_WEAPON, buffer_2, 8u, buffer_1), !AT(uint8, arg_1, 93))) {
        if (AT(int, arg_1, 56) < 0)
            goto LABEL_11;
    }
    result = 60;
    value_4 = 120;
    if (!is_frame_rate_high)
        value_4 = 60;
    if (value_1 > value_4)
    LABEL_11:
        AT(uint8, arg_1, 88) = 0;
    return result;
}

// Stops the throw and begins bringing the weapon back.
int64 start_thrown_weapon_return(int64 tracked_entity_slot, int64 arg_1, int arg_2, char arg_3) {
    int value_1;
    int128 *tracked_entity_slot_2;
    const char *text_1;

    text_1 = *(const char **)&arg_2;
    value_1 = 0;
    toggle_thrown_weapon_parts(tracked_entity_slot, 0);
    while (value_1 != 2) {
        tracked_entity_slot_2 = (int128 *)arg_1;
        if (!value_1)
            tracked_entity_slot_2 = (int128 *)(tracked_entity_slot + 16);
        if (get_entity_from_handle(tracked_entity_slot_2))
            call_native_int(NATIVE_SET_ALLOW_WEAPON_FOR_PED, tracked_entity_slot_2, 4, AT(uint32, tracked_entity_slot, 48), 1, 0);
        ++value_1;
    }
    delete_tracked_entity((uint64 *)tracked_entity_slot, 4u);
    write_log_line("weapon throw: %x back after %d ms (%s)", AT(uint32, tracked_entity_slot, 48),
                   (int)(float)(AT(float, tracked_entity_slot, 84) * 1000.0), text_1);
    AT(uint8, tracked_entity_slot, 88) = 3;
    AT(uint32, tracked_entity_slot, 52) = menu_frame_counter;
    AT(uint8, tracked_entity_slot, 93) = arg_3;
    return update_thrown_weapon_return(tracked_entity_slot, arg_1);
}

// Gives the returned weapon back and reports if it is not back yet.
int64 reequip_thrown_weapon(int64 arg_1) {
    int64 result;
    uint8 *text;

    call_native_int(NATIVE_SET_ALLOW_WEAPON_FOR_PED, (int128 *)(arg_1 + 16), 4, AT(uint32, arg_1, 48), 0, 0);
    toggle_thrown_weapon_parts(arg_1, 1);
    result = call_native_int(NATIVE_GET_SELECTED_PED_WEAPON, (int128 *)(arg_1 + 16), 2, 0, 0, 0);
    if (AT(uint32, arg_1, 48) == (uint32)result) {
        if (AT(uint8, arg_1, 90)) {
            if (AT(float, arg_1, 84) > 0.5) {
                text = translate_text("This weapon is not back yet");
                show_refusal_message(text);
            }
        }
        AT(uint8, arg_1, 90) = 0;
        return call_native_int(NATIVE_HIDE_PED_EQUIPPED_WEAPONS, (int128 *)(arg_1 + 16), 4, 2, 1, 0);
    } else {
        AT(uint8, arg_1, 90) = 1;
    }
    return result;
}

// Advances a thrown weapon and handles hits on peds and cars.
int64 update_thrown_weapon_flight(int64 arg_1, int64 arg_2, uint64 arg_3, uint128 *pointer_1, int arg_4) {
    int64 game_global_pointer, entity, game_global_pointer_2, ped_2, ped_4, value_2, text, valid_model_data, entity_2, value_5, value_11,
        current_thrown_weapon_shared_block, value_13, value_14;
    int64 value_15, value_16, value_18, value_19, value_20, game_global_pointer_3, entity_3, text_2, model_hash_2, entity_4, entity_5;
    uint32 vehicle_seat_occupant, value_6, value_9, value_10, value_23;
    int value_1, value_3, random_below, vehicle_kind, entity_health, value_12, value_17, value_21, value_22, value_24;
    uint64 ped_3, model_hash;
    float amount_1, squared_distance_to_segment, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    char value_4;
    bool is_entity_type_state_three_2;
    int16 value_7;
    uint16 value_8;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int128 wide_1, wide_2, wide_3, job_entity, wide_4, wide_5;
    int128 *pointer_2;
    int64 *pointer_3;
    uint8 buffer_1[40];
    float buffer_2[3];
    uint128 *pointer_4;

    model_hash_2 = arg_1;
    value_22 = arg_4;
    vector_7.m128_u64[0] = arg_3;
    text_2 = arg_2;
    pointer_4 = pointer_1;
    wide_1 = 0u;
    wide_2 = 0u;
    entity_5 = get_entity_from_handle(pointer_1);
    game_global_pointer = read_game_global_pointer(GAME_B4F6398);
    vehicle_seat_occupant = 0;
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &wide_1);
    entity = get_entity_from_handle(&wide_1);
    game_global_pointer_2 = game_global_pointer;
    value_1 = 0;
    ped_2 = 0;
    vector_6.m128_u64[0] = entity;
    entity_3 = 0;
    wide_4 = 0u;
    game_global_pointer_3 = game_global_pointer_2;
    amount_9 = 1000000000.0;
    value_23 = 0;
    while (vehicle_seat_occupant != 600) {
        ped_3 = get_ped_by_pool_index(vehicle_seat_occupant);
        ped_4 = ped_3;
        if (ped_3)
            value_2 = AT(uint64, ped_3, 32);
        else
            value_2 = 0;
        if (!value_2 || ped_4 == entity_5 || ped_4 == vector_6.m128_u64[0] || AT(uint32, value_2, 612) != -156825994)
            goto LABEL_14;
        get_entity_coords_2d(ped_4, buffer_2);
        buffer_2[2] = AT(float, ped_4, 120);
        if (get_squared_distance_to_segment(buffer_2, text_2, vector_7.m128_i64[0]) > 4.0) {
            ped_4 = ped_2;
            goto LABEL_15;
        }
        if (!(uint32)is_ped_safe_to_use(ped_4) || (uint32)is_entity_owned_by_online(ped_4) ||
            game_global_pointer_3 && *(uint8 *)(game_global_pointer_3 + (AT(uint32, ped_4, 156) & 0x1FFFF)) > 4u ||
            (text = text_2, amount_10 = get_distance_to_ped_bones(ped_4, text_2, vector_7.m128_i64[0], &model_hash, &value_21),
             amount_1 = get_squared_distance_to_segment(&model_hash, text, text), amount_10 > 0.16000001) ||
            amount_1 > amount_9) {
        LABEL_14:
            ped_4 = ped_2;
            goto LABEL_15;
        }
        amount_10 = amount_1;
        valid_model_data = get_valid_model_data(GAME_CODE_411560, ped_4);
        if (valid_model_data && (AT(uint8, valid_model_data, 16) & 0x20) != 0 &&
            (value_24 = 1, (uint32)get_entity_handle_limited(ped_4, &job_entity, &value_24)) && get_ped_vehicle(&job_entity, &wide_3)) {
            LOW8(entity_4) = value_22 != 0;
            entity_2 = get_entity_from_handle(&wide_3);
            if (!((uint8)entity_4 | (entity_2 == 0))) {
                entity_4 = entity_2;
                if ((uint32)get_vehicle_kind(entity_2) == 2 ||
                    !(uint32)cast_ray(text_2, (int)&model_hash, 262146, model_hash_2, (int)&wide_5, 0)) {
                    entity_2 = entity_4;
                } else {
                    squared_distance_to_segment = get_squared_distance_to_segment(&model_hash, &wide_5, &wide_5);
                    entity_2 = entity_4;
                    if (squared_distance_to_segment > 0.039999999)
                        goto LABEL_14;
                }
            }
        } else {
            entity_2 = 0;
        }
        value_1 = value_21;
        entity_3 = entity_2;
        wide_4 = model_hash;
        amount_9 = amount_10;
    LABEL_15:
        ++vehicle_seat_occupant;
        ped_2 = ped_4;
    }
    if (!ped_2)
        return ped_2 != 0;
    value_24 = 1;
    value_3 = value_1;
    *(uint128 *)buffer_1 = 0u;
    LOW8(text_2) = value_1 == 885341815;
    value_4 = AT(uint8, model_hash_2, 89);
    random_below = get_random_below_1049e0(0x64u);
    is_entity_type_state_three_2 = is_entity_type_state_three(ped_2) && (uint32)is_ped_valid_hit_target(ped_2) == 0;
    if (entity_3) {
        vehicle_kind = get_vehicle_kind(entity_3);
        LOW8(vehicle_kind) = vehicle_kind == 2;
        LOW32(entity_5) = vehicle_kind;
    } else {
        LOW32(entity_5) = 0;
    }
    if (!(uint32)get_entity_handle_limited(ped_2, &wide_5, &value_24))
        return ped_2 != 0;
    if (is_entity_type_state_three_2) {
        value_5 = entity_3;
        value_6 = value_4 != 0 || value_3 == 885341815;
    } else {
        value_5 = entity_3;
        if (value_3 == 885341815) {
            if (value_4) {
                value_3 = 885341815;
                value_6 = (random_below < AT(uint8, model_hash_2, 89) + 12) + 3;
            } else if (random_below >= 3) {
                if ((uint32)random_below >= 0x26)
                    value_6 = ((uint32)random_below < 0x49) + 1;
                else
                    value_6 = 3;
            } else {
                value_6 = 4;
                value_3 = 885341815;
            }
        } else if (value_4) {
            value_6 = 3 * (random_below < 2) + 1;
        } else {
            value_6 = 0;
        }
    }
    entity_health = call_native_int(NATIVE_GET_ENTITY_HEALTH, &wide_5, 2, 0, 0, 0);
    value_7 = 40;
    if (value_3 == 885341815)
        value_7 = 100;
    value_8 = (uint16)(value_7 * (AT(uint8, model_hash_2, 89) + 20)) / 0x14u;
    vector_1 = (Vec128)AT(uint64, model_hash_2, 60);
    vector_2 = (Vec128)AT(uint32, model_hash_2, 68);
    vector_6 = vector_1;
    vector_2.m128_f32[0] =
        (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) +
        (float)((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1]));
    value_9 = value_8;
    amount_2 = sqrtf(vector_2.m128_f32[0]);
    vector_3 = vector_2;
    vector_3.m128_f32[0] = amount_2;
    if (value_6 <= 3 && entity_health - 25 < value_8) {
        value_9 = 0;
        if (entity_health >= 26)
            value_9 = entity_health - 25;
    }
    vector_4 = vector_3;
    vector_4.m128_f32[0] = amount_2 + 0.0099999998;
    job_entity = wide_5;
    *(uint64 *)buffer_1 = value_9;
    *(uint128 *)&buffer_1[16] = *pointer_4;
    *(uint64 *)&buffer_1[32] = 1;
    value_20 = 1435859023;
    if (value_9) {
        vector_7 = vector_4;
        call_native_no_result_buffer(NATIVE_APPLY_DAMAGE_TO_PED, &job_entity, 8);
        vector_4.m128_i32[0] = vector_7.m128_i32[0];
    }
    vector_4.m128_i32[1] = vector_4.m128_i32[0];
    vector_4.m128_i32[2] = vector_4.m128_i32[0];
    vector_4.m128_i32[3] = vector_4.m128_i32[0];
    if (((uint8)entity_5 & (value_6 != 0)) == 1) {
        vector_7 = vector_4;
        call_native_int(NATIVE_KNOCK_PED_OFF_VEHICLE, &wide_5, 2, 0, 0, 0);
        vector_4 = vector_7;
    }
    vector_6 = v_divps(vector_6, vector_4);
    if (value_6 == 4) {
        *(uint64 *)buffer_1 = 0;
        *(uint128 *)&buffer_1[8] = *pointer_4;
        *(uint128 *)&buffer_1[24] = 0u;
        call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, &job_entity, 7);
    }
    vector_7 = v_movshdup(vector_6);
    if (entity_5 & 1 | (value_5 == 0) || (value_6 & 6) != 2) {
        if (value_5 || value_6) {
            if (value_6 && entity_5 & 1 | (value_5 == 0) | (value_6 != 1)) {
                if (!(entity_5 & 1 | (value_5 == 0)))
                    goto LABEL_85;
                current_thrown_weapon_shared_block = thrown_weapon_shared_block;
                vector_5 = vector_6;
                value_12 = AT(uint32, thrown_weapon_shared_block, 792);
                AT(uint32, thrown_weapon_shared_block, 792) = value_12 + 1;
                value_13 = 32 * (value_12 & 3u);
                *(uint64 *)(current_thrown_weapon_shared_block + value_13 + 576) = wide_5;
                value_14 = *((uint64 *)&wide_5 + 1);
                *(uint64 *)(current_thrown_weapon_shared_block + value_13 + 584) = *((uint64 *)&wide_5 + 1);
                *(uint64 *)(current_thrown_weapon_shared_block + value_13 + 592) = vector_5.m128_u64[0];
                *(uint32 *)(current_thrown_weapon_shared_block + value_13 + 600) = menu_frame_counter;
                *(uint8 *)(current_thrown_weapon_shared_block + value_13 + 604) = value_6;
                *(uint8 *)(current_thrown_weapon_shared_block + value_13 + 605) = 0;
                if (value_6 > 3)
                    goto LABEL_85;
                *(uint64 *)&wide_3 = wide_5;
                *((uint64 *)&wide_3 + 1) = value_14;
                pointer_3 = &weapons_long_2f1cb0;
                weapons_long_2f1cb0 = 0xBB84349E22BLL;
                weapons_int_2f1cb8 = 3600;
                call_native_int(NATIVE_SET_PED_CAN_RAGDOLL, &wide_5, 3, 1, 0, 0);
                value_15 = NATIVE_REQUEST_RAGDOLL_FOR_PED;
                value_16 = 3;
            LABEL_78:
                call_native_no_result_buffer(value_15, &wide_3, value_16);
                goto LABEL_85;
            }
        } else if ((uint32)ensure_anim_dictionary_loaded(0xBDB0C7D5)) {
            amount_3 = AT(float, ped_2, 84);
            amount_4 = AT(float, ped_2, 80);
            amount_5 = (float)(amount_4 * vector_6.m128_f32[0]) + (float)(amount_3 * vector_7.m128_f32[0]);
            if (amount_5 >= -0.60000002) {
                if (amount_5 <= 0.60000002)
                    value_11 = ((float)((float)(amount_3 * vector_6.m128_f32[0]) - (float)(amount_4 * vector_7.m128_f32[0])) < 0.0) | 2LL;
                else
                    value_11 = 1;
            } else {
                value_11 = 0;
            }
            play_task_animation(&wide_5, -1112487979, weapons_data_240ee0[value_11], 0, 1, 1.0, 0.050000001);
            goto LABEL_85;
        }
        wide_3 = wide_5;
        value_19 = 3;
        pointer_3 = (int64 *)wide_4;
        value_18 = value_23;
        value_16 = 5;
        value_15 = NATIVE_TRIGGER_PED_FLINCH_AT_COORD;
        goto LABEL_78;
    }
    value_10 = 12000;
    if (value_6 == 3)
        value_10 = 600000;
    play_clip_on_ped(ped_2, &wide_5, value_10);
LABEL_85:
    value_17 = 1065353216;
    if ((entity_5 & 1) == 0)
        value_17 = 1072064102;
    if (!value_5)
        value_17 = 1065353216;
    LOW32(entity_5) = value_17;
    write_log_line("weapon throw: hits a ped, head %d, car %d, health %d - %d, fate %d", (uint8)text_2, value_5 != 0, (uint32)entity_health,
                   value_9, value_6, wide_1, wide_2, wide_3, pointer_3, value_18, value_19);
    amount_6 = *(float *)&entity_5;
    pointer_2 = (int128 *)model_hash_2;
    LOW32(amount_7) = vector_6.m128_i32[0] ^ 0x80000000;
    LOW32(amount_8) = vector_7.m128_i32[0] ^ 0x80000000;
    AT(uint8, model_hash_2, 88) = 2;
    set_entity_velocity(pointer_2, 1, amount_6 * amount_7, amount_6 * amount_8, -1.5);
    return ped_2 != 0;
}

// Hides or restores five parts of the weapon, checking each first.
void toggle_thrown_weapon_parts(int64 arg_1, int arg_2) {
    int64 i, value_1, value_5, value_6;
    int128 wide_1, wide_2;
    int value_2, memcmp_2, value_4;
    uint8 value_3;
    uint128 *pointer_1;
    uint128 buffer_1[4];

    for (i = 0; i != 5; ++i) {
        buffer_1[0] = 0u;
        wide_1 = AT(uint128, arg_1, 16);
        value_6 = 0;
        value_1 = weapons_data_27b7e8[i];
        wide_2 = wide_1;
        pointer_1 = buffer_1;
        value_5 = value_1;
        if (arg_2 && (call_native_no_result_buffer(NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT, &wide_2, 5) & 1) != 0) {
            memcmp_2 = memcmp(buffer_1, (uint64 *)(arg_1 + 32), 0x10u);
            value_4 = AT(uint8, arg_1, 91);
            value_3 = memcmp_2 == 0;
            if (value_3 == _bittest(&value_4, i))
                continue;
        } else {
            value_2 = AT(uint8, arg_1, 91);
            if (!_bittest(&value_2, i))
                continue;
            value_3 = 0;
        }
        call_native_int(NATIVE_SET_PED_WEAPON_ATTACH_POINT_VISIBILITY, (int128 *)(arg_1 + 16), 4, value_1, value_3 ^ 1u, 0);
        AT(uint8, arg_1, 91) ^= 1 << i;
    }
}

// Computes a position after a time with velocity and gravity.
int64 predict_ballistic_point(int64 text, int64 arg_1, int64 arg_2, float amount_1, float amount_2) {
    int64 result;
    float amount_3;

    for (result = 0; result != 3; ++result) {
        amount_3 = amount_2 * (float)((float)(amount_1 * 0.5) * amount_2);
        if (result != 2)
            amount_3 = 0.0;
        *(float *)(arg_2 + 4 * result) =
            (float)((float)(amount_2 * *(float *)(arg_1 + 4 * result)) + *(float *)(text + 4 * result)) - amount_3;
    }
    return result;
}

// ============================================================================
//  Gun Effects
// ============================================================================

// Deletes the second gun of dual wield and logs why.
int64 drop_left_hand_gun(int64 arg_1) {
    int64 result;

    long_2c9180 = 0;
    if (get_entity_from_handle(&left_hand_gun_handle)) {
        remove_from_spawned_list(&left_hand_gun_handle);
        delete_tracked_entity(&left_hand_gun_handle, 4u);
    }
    write_log_line("dual: left gun %x gone (%s), it fired %u; arm posed %u, for clothes %u, missed %u", int_2cb2e8, (const char *)arg_1,
                   int_2cb338, cloth_pose_apply_count, int_2c9190, int_2c9194);
    left_hand_gun_handle = 0u;
    int_2cb288 = 0;
    long_2cb33c = 0;
    int_2cb334 = 0;
    result = (uint32)menu_frame_counter;
    int_2cb2ec = menu_frame_counter;
    return result;
}

extern Vec256 ymmword_2CB292;

// Mirrors bone transforms to pose the arm for the second gun.
void pose_left_arm_for_second_gun(int64 arg_1, int64 arg_2) {
    Vec128 normalize_vector4_2, vector_1, vector_2, vector_3, vector_4, normalize_vector4_3, normalize_vector4_4, vector_5;
    int128 wide_1;

    if (arg_2 && (uint32)get_bone_transform_by_hash(arg_1, -1285899645, &vector_2, &vector_3) &&
        (uint32)get_bone_transform_by_hash(arg_1, int_2cb28c, &normalize_vector4_4, &vector_5)) {
        normalize_vector4_2 = v_mulps(vector_2, (Vec128)block_240d20);
        normalize_vector4_3 = normalize_vector4_2;
        *(double *)normalize_vector4_2.m128_u64 =
            AS(double, rotate_vector_by_quaternion(AS(vec_f4, *(double *)normalize_vector4_2.m128_u64),
                                                   AS(vec_f4, *(double *)v_subps(vector_5, vector_3).m128_u64)));
        vector_4 = normalize_vector4_2;
        if (dot_product_4d(AS(vec_f4, normalize_vector4_2), AS(vec_f4, normalize_vector4_2)) <= 0.040000003) {
            vector_1.m128_u64[1] = normalize_vector4_3.m128_u64[1];
            multiply_quaternions(AS(vec_f4, normalize_vector4_3), AS(vec_f4, normalize_vector4_4));
            *(double *)vector_1.m128_u64 = AS(double, ((vec_f4 (*)())normalize_vector4)());
            normalize_vector4_4 = v_mulps(vector_1, (Vec128)block_241b20);
            vector_5 = v_mulps(vector_4, (Vec128)weapons_block_2419b0);
            AT(uint32, arg_2, 88) = vector_5.m128_i32[2];
            AT(uint64, arg_2, 80) = vector_5.m128_u64[0];
            AT(Vec128, arg_2, 96) = normalize_vector4_4;
            wide_1 = *(uint128 *)&ymmword_2CB292.m256_f32[4];
            AT(uint128, arg_2, 48) = *(uint128 *)ymmword_2CB292.m256_f32;
            AT(uint128, arg_2, 64) = wide_1;
            AT(uint16, arg_2, 330) = short_2cb290;
        }
    }
}

// Returns the held weapon unless its type flags or distance exclude it.
int64 get_weapon_allowed_for_effect(int64 model_hash, float amount_1) {
    uint32 vehicle_ped_is, value_1;
    char weapon_type_flags;

    vehicle_ped_is = get_vehicle_ped_is_in((int128 *)model_hash);
    weapon_type_flags = get_weapon_type_flags(vehicle_ped_is);
    value_1 = 0;
    if ((weapon_type_flags & 0x13) == 0 && ((weapon_type_flags & 4) == 0 || amount_1 > 100.0 && !is_entity_in_vehicle(model_hash)))
        return vehicle_ped_is;
    return value_1;
}

// Releases held objects and clears three state values.
int64 reset_gun_effect_state(void) {
    int64 result;

    result = release_gun_held_entity();
    gun_effect_wait_count = 0;
    int_2f4be8 = 0;
    gun_effect_stage = 0;
    return result;
}

// Per frame handling of the gun modes, loadout and entity info.
char update_weapon_effects(double amount_1) {
    int64 current_weapon_shared_state, game_global_pointer, i, is_ped_shooting, is_ped_shooting_2, value_8, value_13, value_15, value_16,
        entity, value_18, player_inventory, value_22, value_26;
    int64 value_27, value_29, current_weapon_shared_state_3, current_weapon_shared_state_4, current_weapon_shared_state_5,
        current_current_vehicle_handle, current_current_vehicle_handle_2, current_weapon_target_name_text, current_weapon_shared_state_6,
        entity_2, j, k, entity_3, entity_4;
    int64 entity_5, current_weapon_color_choice, value_43, m, entity_6, current_weapon_shared_state_8, entity_7, entity_8, entity_9,
        current_weapon_shared_state_9, value_52, value_55, entity_10, entity_11;
    int64 current_weapon_shared_state_10, current_weapon_shared_state_11, current_weapon_shared_state_12, current_weapon_shared_state_13,
        entity_12, entity_13, model_hash, value_64, vehicle_max_number, value_67, typed_pool_entry_2, n, entity_14,
        current_weapon_shared_state_14;
    int64 current_weapon_shared_state_15, value_73, current_weapon_shared_state_16, game_global_pointer_2, held_special_weapon,
        recipe_token_entry, recipe_token_entry_2, model_hash_2, jj, value_82, model_hash_3, value_83, current_weapon_shared_state_17,
        current_weapon_shared_state_18;
    int64 value_86, value_87, current_weapon_shared_state_19, value_88, text_24, entity_15, current_weapon_target_name_text_3,
        game_global_pointer_3, is_ped_shooting_4, value_98;
    int is_entity_in_vehicle_2, value_48, value_51, is_entity_in_vehicle_3, is_entity_type_state_three_2;
    int vehicle_ped_is, weapon_type_flags, value_2, value_7, value_9, value_11, value_14, value_17, value_20, value_21, value_24, value_25,
        value_28, give_weapon;
    int value_30, atan2_approx_5, value_40, is_ped_safe_to_use_2, value_41, value_42, value_44, cast_ray_2, value_45, value_46, value_47,
        value_50, value_53, value_54;
    int value_58, current_menu_frame_counter, value_59, value_61, value_62, value_66, current_weapon_target_name_text_2, value_71,
        entity_handle_limited, value_72, ped_gender_letter, entity_health, value_78, value_79;
    int value_81, vehicle_ped_is_2, value_84, random_below_2, value_85, weapon_type_flags_2, value_97, value_99;
    uint32 value_1, value_3, value_5, value_10, value_19, value_23, ammo_to_add, value_31, value_34, value_37, weapon_allowed,
        weapon_allowed_2, weapon_allowed_3, value_69;
    uint32 weapon_allowed_4, value_75, value_76, value_77, closest_paint_token, value_90, value_93;
    int32 value_4, value_33, value_70;
    bool value_6, value_32, value_60, value_65;
    char value_12, value_35, value_36, value_39, value_56, value_57, value_63, is_vehicle_seat_free, value_74, value_80, value_96;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38;
    int8 value_38;
    double atan2_approx_2, atan2_approx_3, atan2_approx_6, atan2_approx_7, amount_6;
    float amount_2, amount_3, amount_4, amount_5, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    float amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27,
        amount_28, amount_29, amount_30;
    float amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41,
        amount_42, amount_43, amount_44;
    float amount_45;
    int128 atan2_approx_4, wide_1, wide_2, wide_3, wide_4, is_ped_shooting_3, wide_5, wide_6, wide_7, wide_8, wide_9, model_hash_7;
    int64 value_49;
    Vec128 random_below, vector_32;
    uint32 value_68;
    uint64 typed_pool_entry, chain_target, to_option_index, ii, value_89, model_hash_5, model_hash_6, value_91, value_92, value_94,
        value_95;
    uint32 *current_weapon_shared_state_2;
    uint64 *pointer_1;
    uint32 *pointer_2;
    void *blocked_reason_text;
    uint32 *current_weapon_shared_state_7;
    int128 *job_entity;
    uint8 *aimed_ped_bone;
    uint32 *pointer_3;
    char *indexed_color;
    char *indexed_color_2;
    uint8 *aimed_ped_bone_2;
    uint64 *pointer_4;
    char *catalog_entry_name;
    uint64 *pointer_5;
    const char *text;
    const char *text_2;
    char *text_3;
    const char *text_4;
    uint8 *format_string_2;
    uint8 *text_5;
    uint8 *text_6;
    uint64 *pointer_6;
    uint8 *text_7;
    char *text_8;
    uint8 *text_9;
    const char *text_10;
    char *text_11;
    uint8 *text_12;
    char *text_13;
    uint8 *text_14;
    uint8 *text_15;
    uint8 *text_16;
    const char *text_17;
    char *text_18;
    uint8 *text_19;
    uint8 *text_20;
    char *text_21;
    char *text_22;
    uint8 *text_23;
    uint64 buffer_1[10];
    uint64 buffer_2[2];
    uint32 buffer_3[3];
    uint32 model_hash_4[3];
    uint128 buffer_4[2];
    uint8 buffer_5[56];

    // Never set in the original either: leftovers of the registers.
    value_29 = 0;
    value_82 = 0;
    current_weapon_shared_state = weapon_shared_state;
    LOW32(game_global_pointer) = AT(uint32, weapon_shared_state, 44) | AT(uint32, weapon_shared_state, 96) |
                                 AT(uint32, weapon_shared_state, 20) | AT(uint32, weapon_shared_state, 16) |
                                 AT(uint32, weapon_shared_state, 12) | AT(uint32, weapon_shared_state, 8) | *(uint32 *)weapon_shared_state |
                                 AT(uint32, weapon_shared_state, 4);
    if (!weapons_int_2eb2bc)
        AT(uint32, weapon_shared_state, 28) = 0;
    if (!weapons_int_2eb288)
        AT(uint32, current_weapon_shared_state, 140) = 0;
    for (i = 0; i != 16; ++i)
        LOW32(game_global_pointer) = weapon_effect_toggles[i] | game_global_pointer;
    if (!(uint32)game_global_pointer)
        return game_global_pointer;
    LOW32(game_global_pointer) = get_player_position(&model_hash_7, &value_94);
    if (!(uint32)game_global_pointer)
        return game_global_pointer;
    entity_15 = get_entity_from_handle(&model_hash_7);
    is_entity_in_vehicle_2 = is_entity_in_vehicle(&model_hash_7);
    vehicle_ped_is = get_vehicle_ped_is_in(&model_hash_7);
    weapon_type_flags = get_weapon_type_flags(vehicle_ped_is);
    if (!is_menu_open) {
        if (!is_entity_in_vehicle_2) {
            if ((BYTE1(pressed_pad_buttons) & ((weapon_type_flags & 0x11) == 0)) != 1)
                goto LABEL_14;
            goto LABEL_13;
        }
        if ((uint32)call_native_one_argument(NATIVE_IS_PLAYER_FREE_AIMING, 0))
        LABEL_13:
            AT(uint32, weapon_shared_state, 136) = menu_frame_counter | 1;
    }
LABEL_14:
    if (is_menu_open || (value_2 = AT(uint32, weapon_shared_state, 136)) == 0) {
        value_1 = 0;
    } else {
        value_3 = menu_frame_counter - value_2 + 1;
        value_1 = 4 * (is_frame_rate_high != 0) + 4;
        LOW8(value_1) = value_3 <= value_1;
    }
    vector_33.m128_i32[0] = value_1;
    value_4 = (uint8)value_1;
    is_ped_shooting = call_native_no_result_buffer(NATIVE_IS_PED_SHOOTING, &model_hash_7, 2);
    current_weapon_shared_state_2 = (uint32 *)weapon_shared_state;
    is_ped_shooting_2 = is_ped_shooting;
    vector_38.m128_i32[0] = value_4;
    value_99 = weapons_int_2eb28c;
    if ((uint8)value_4) {
        LOW8(is_ped_shooting) = AT(uint32, weapon_shared_state, 24) == 0;
        vector_31.m128_i32[0] = is_ped_shooting;
    } else {
        vector_31.m128_i32[0] = 0;
    }
    value_5 = vector_38.m128_i32[0];
    AT(uint32, weapon_shared_state, 24) = vector_38.m128_i32[0];
    if ((is_ped_shooting_2 & 1) == 0 && (is_entity_in_vehicle_2 | is_menu_open || int_2eb2b4 ||
                                         (value_5 = (uint32)pressed_pad_buttons >> 9,
                                          (((weapon_type_flags & 0x13) == 0) & (uint8)((uint32)pressed_pad_buttons >> 9)) == 0))) {
        current_weapon_shared_state_2[8] = 0;
        LOW8(game_global_pointer_3) = 1;
        vector_32.m128i_i32[0] = 0;
        vector_36.m128_i32[0] = 0;
    } else {
        value_6 = current_weapon_shared_state_2[8] == 0;
        current_weapon_shared_state_2[8] = 1;
        LOW8(value_5) = value_6;
        LOW8(game_global_pointer_3) = !value_6;
        vector_32.m128i_i32[0] = value_5;
        value_7 = menu_frame_counter | 1;
        current_weapon_shared_state_2[37] = menu_frame_counter | 1;
        LOW8(value_7) = 1;
        vector_36.m128_i32[0] = value_7;
    }
    LOW32(value_8) = vector_38.m128_i32[0];
    weapon_type_flags_2 = weapon_type_flags;
    is_ped_shooting_4 = is_ped_shooting_2;
    if (weapons_int_2eb290 != 1) {
        if (weapons_int_2eb290 != 2)
            goto LABEL_35;
        value_9 = current_weapon_shared_state_2[37];
        if (!value_9)
            goto LABEL_35;
        value_10 = 30;
        if (!is_frame_rate_high)
            value_10 = 15;
        value_8 = menu_frame_counter - value_9 + 1 <= value_10;
    }
    if ((uint32)value_8) {
        value_11 = 1;
        value_12 = 0;
        goto LABEL_37;
    }
LABEL_35:
    if (!*current_weapon_shared_state_2)
        goto LABEL_41;
    value_11 = 0;
    value_12 = 1;
LABEL_37:
    if (!(uint32)take_button_press(8)) {
        value_13 = 1050253722;
        if (value_12)
            value_13 = LOW32(data_240c30[slow_motion_level & 3]);
        buffer_1[0] = value_13;
        call_native_no_result_buffer(NATIVE_SET_TIME_SCALE, buffer_1, 1);
        current_weapon_shared_state_2 = (uint32 *)weapon_shared_state;
        *(uint32 *)weapon_shared_state = value_11;
    }
LABEL_41:
    value_14 = vector_38.m128_i8[0] & (weapons_int_2eb294 != 0);
    if (current_weapon_shared_state_2[1] == value_14)
        goto LABEL_48;
    if ((vector_38.m128_i8[0] & (weapons_int_2eb294 != 0)) != 0) {
        buffer_1[0] = 2253777601LL;
        call_native_no_result_buffer(NATIVE_SET_TIMECYCLE_MODIFIER_BY_HASH, buffer_1, 1);
        buffer_1[0] = 1065353216;
        value_15 = NATIVE_SET_TIMECYCLE_MODIFIER_STRENGTH;
        pointer_1 = buffer_1;
        value_16 = 1;
    LABEL_46:
        call_native_no_result_buffer(value_15, pointer_1, value_16);
        goto LABEL_47;
    }
    if (!is_weapon_particle_effect_on) {
        value_15 = NATIVE_CLEAR_TIMECYCLE_MODIFIER;
        pointer_1 = 0;
        value_16 = 0;
        goto LABEL_46;
    }
LABEL_47:
    current_weapon_shared_state_2 = (uint32 *)weapon_shared_state;
    AT(uint32, weapon_shared_state, 4) = value_14;
LABEL_48:
    LOW32(entity) = current_weapon_shared_state_2[2];
    if (weapons_int_2eb298) {
        value_17 = value_99;
        if ((uint32)entity) {
            LOW32(entity) = menu_frame_counter / 0x1Eu;
            if (menu_frame_counter % 0x1Eu)
                goto LABEL_57;
        }
    } else {
        value_17 = value_99;
        if (!(uint32)entity)
            goto LABEL_57;
    }
    *(uint128 *)buffer_5 = model_hash_7;
    *(uint64 *)&buffer_5[16] = weapons_int_2eb298 == 0;
    *(uint128 *)&buffer_5[24] = 0u;
    call_native_no_result_buffer(NATIVE_SET_PED_CURRENT_WEAPON_VISIBLE, buffer_5, 5);
    LOW32(entity) = weapons_int_2eb298;
    AT(uint32, weapon_shared_state, 8) = weapons_int_2eb298;
    if (*(uint64 *)&buffer_5[16]) {
        memset(buffer_4, 0, sizeof(buffer_4));
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_4);
        entity = get_entity_from_handle(buffer_4);
        if (entity) {
            LOW32(entity) = is_ped_safe_to_use(entity);
            if ((uint32)entity) {
                *(uint128 *)buffer_5 = buffer_4[0];
                entity = call_native_no_result_buffer(NATIVE_SET_PED_CURRENT_WEAPON_VISIBLE, buffer_5, 5);
            }
        }
    }
LABEL_57:
    if (int_2eb2b4 && !(is_menu_open | is_entity_in_vehicle_2) && (weapon_effect_flags |= 0x200u, _bittest(&pressed_pad_buttons, 9u))) {
        LOW8(entity) = 1;
        vector_34.m128_i32[0] = entity;
        if (!weapon_effect_switch_pair) {
            *(uint128 *)buffer_5 = 0u;
            call_native_no_result_buffer(NATIVE_DISABLE_PLAYER_FIRING, buffer_5, 2);
        }
    } else {
        vector_34.m128_i32[0] = 0;
    }
    LOW32(value_18) = 60;
    value_19 = 120;
    if (weapons_int_2eb2bc) {
        if (!is_frame_rate_high)
            value_19 = 60;
        LOW32(value_18) = menu_frame_counter % value_19;
        if (menu_frame_counter % value_19 == 11) {
            player_inventory = get_player_inventory();
            if ((int)count_parachutes(player_inventory) <= 0) {
                value_20 = AT(uint32, weapon_shared_state, 28);
                if (value_20 <= 2) {
                    AT(uint32, weapon_shared_state, 28) = value_20 + 1;
                    give_parachute();
                }
            } else {
                AT(uint32, weapon_shared_state, 28) = 0;
            }
        }
    }
    value_21 = AT(uint32, weapon_shared_state, 44);
    LOW32(value_22) = 6;
    if (value_21) {
        value_23 = 12;
        if (!is_frame_rate_high)
            value_23 = 6;
        if (menu_frame_counter - AT(uint32, weapon_shared_state, 72) >= value_23) {
            value_24 = value_21 - 1;
            value_25 = value_21 + 1;
            value_26 = value_24;
            value_27 = (int64)value_24 << 32;
            pointer_2 = (uint32 *)((char *)&data_26f930 + 28 * value_24);
            while (value_26 <= 110) {
                value_28 = *(uint32 *)(weapon_shared_state + 4LL * ((value_25 - 2) >> 5) + 56);
                if (_bittest(&value_28, value_25 - 2) && !(uint32)is_entity_query_true(&model_hash_7, *pointer_2)) {
                    if (!game_blocking_state_flags) {
                        ammo_to_add = get_ammo_to_add(*((uint32 *)&data_26f930 + 7 * (value_27 >> 32)), 250, value_29);
                        give_weapon = give_weapon_by_index(value_25 - 2, ammo_to_add);
                        current_weapon_shared_state_4 = weapon_shared_state;
                        AT(uint32, weapon_shared_state, 48) += give_weapon;
                        AT(uint32, current_weapon_shared_state_4, 44) = value_25;
                        AT(uint32, current_weapon_shared_state_4, 72) = menu_frame_counter;
                        goto LABEL_87;
                    }
                    break;
                }
                ++value_26;
                ++value_25;
                pointer_2 += 7;
                value_27 += 0x100000000LL;
            }
            current_weapon_shared_state_3 = weapon_shared_state;
            *(uint8 *)format_string(&weapons_data_2f5160, &weapons_data_2f519f, "Loadout restored: %d given",
                                    AT(uint32, weapon_shared_state, 48)) = 0;
            AT(uint32, current_weapon_shared_state_3, 44) = 0;
            set_game_text_translated(&weapons_data_2f5160);
            if (game_blocking_state_flags) {
                blocked_reason_text = (void *)get_blocked_reason_text(game_blocking_state_flags);
                show_refusal_message(blocked_reason_text);
            } else {
                play_ui_sound(3);
            }
        LABEL_87:
            value_17 = value_99;
            LOW32(value_22) = 6;
        }
    }
    current_weapon_shared_state_5 = weapon_shared_state;
    value_30 = AT(uint32, weapon_shared_state, 96);
    if (value_30) {
        current_current_vehicle_handle = current_vehicle_handle;
        if (current_vehicle_handle == 0 || current_vehicle_handle == AT(uint128, weapon_shared_state, 600)) {
            LOW32(value_18) = 1800;
            if (!is_frame_rate_high)
                LOW32(value_18) = 900;
            if (menu_frame_counter - value_30 <= (int)value_18)
                goto LABEL_99;
        } else {
            value_31 = AT(uint32, weapon_shared_state, 100);
            AT(uint32, weapon_shared_state, 100) = value_31 + 1;
            value_18 = 16 * (value_31 % 6);
            current_current_vehicle_handle_2 = current_weapon_shared_state_5 + value_18 + 504;
            if (*(uint128 *)current_current_vehicle_handle_2 != 0) {
                value_22 = current_weapon_shared_state_5 + value_18 + 504;
                delete_entity_by_handle_15446a((uint128 *)value_22, &model_hash_7);
                current_current_vehicle_handle = current_vehicle_handle;
                current_weapon_shared_state_5 = weapon_shared_state;
            }
            *(uint64 *)current_current_vehicle_handle_2 = current_current_vehicle_handle;
            AT(uint64, current_current_vehicle_handle_2, 8) = *((uint64 *)&current_vehicle_handle + 1);
        }
        AT(uint32, current_weapon_shared_state_5, 96) = 0;
        held_weapon_hash_seen = AT(uint32, current_weapon_shared_state_5, 40);
    }
LABEL_99:
    if (value_17 == 6) {
        AT(uint32, current_weapon_shared_state_5, 20) = 0;
    LABEL_102:
        value_32 = 0;
    LABEL_103:
        memset((Vec256 *)(current_weapon_shared_state_5 + 248), 0, 0x100u);
        LOW32(value_22) = current_weapon_shared_state_5 + 624;
        value_33 = 1;
        memset((Vec256 *)(current_weapon_shared_state_5 + 624), 0, 0x10u);
        goto LABEL_104;
    }
    AT(uint32, current_weapon_shared_state_5, 12) = 0;
    if (value_17 == 12)
        goto LABEL_102;
    AT(uint32, current_weapon_shared_state_5, 20) = 0;
    value_32 = value_17 == 11;
    if (value_17 != 11 || !vector_33.m128_i8[0])
        goto LABEL_103;
    value_33 = 0;
    value_32 = 1;
LABEL_104:
    if (!weapons_int_2eb2a4)
        AT(uint32, current_weapon_shared_state_5, 16) = 0;
    if (value_17 == 10) {
        LOW32(value_18) = 600;
        if (!is_frame_rate_high)
            LOW32(value_18) = 300;
        if (menu_frame_counter - AT(uint32, current_weapon_shared_state_5, 156) + 1 > (uint32)value_18)
            AT(uint32, current_weapon_shared_state_5, 36) = 0;
    } else {
        AT(uint32, current_weapon_shared_state_5, 36) = 0;
        if (value_17 == 13 && vector_33.m128_i8[0]) {
            LOW32(value_18) = menu_frame_counter % 0xFu;
            LOW8(value_22) = menu_frame_counter % 0xFu == 0;
            goto LABEL_115;
        }
    }
    AT(uint32, current_weapon_shared_state_5, 52) = -1;
    LOW32(value_22) = 0;
LABEL_115:
    if ((is_ped_shooting_4 & 1) != 0) {
        value_34 = menu_frame_counter - AT(uint32, current_weapon_shared_state_5, 88);
        LOW8(value_34) = value_34 >= 8;
        value_93 = value_34;
    } else {
        value_93 = 0;
    }
    if (vector_32.m128i_i8[0] & 1 | (value_17 == 0) | ((vector_36.m128_i8[0] & 1) == 0)) {
        LOW8(value_18) = (vector_32.m128i_i8[0] | (value_17 == 0)) ^ (value_17 == 0);
    } else {
        LOW32(value_18) = 0;
        if (value_17 != 9 && value_17 != 12)
            LOW8(value_18) = (uint32)(menu_frame_counter - AT(uint32, current_weapon_shared_state_5, 144)) >= 8;
    }
    if (vector_38.m128_i32[0]) {
        value_35 = 1;
        if (!weapons_int_2eb29c && !weapons_int_2eb2a8)
            value_35 = weapons_int_2eb2ac != 0 || value_32;
    } else {
        value_35 = 0;
    }
    value_36 = value_22 | value_18 | value_93;
    LOW8(game_global_pointer) = value_36 | value_35 | vector_34.m128_i8[0];
    if ((game_global_pointer & 1) == 0 && !AT(uint32, current_weapon_shared_state_5, 12) &&
        !AT(uint32, current_weapon_shared_state_5, 20) && !AT(uint32, current_weapon_shared_state_5, 16) &&
        !AT(uint32, current_weapon_shared_state_5, 140) && !AT(uint32, current_weapon_shared_state_5, 36))
        return game_global_pointer;
    LOW32(wide_7) = value_22;
    vector_30.m128_i32[0] = value_33;
    value_96 = value_18 | value_93;
    value_97 = value_18;
    buffer_4[0] = 0u;
    get_camera_position_rotation(&value_92, &value_95);
    vector_1.m128_i32[0] = 1067030938;
    vector_1.m128_i32[1] = 1067030938;
    vector_1.m128_i32[2] = 1067030938;
    vector_1.m128_i32[3] = 1067030938;
    vector_33 = (Vec128)value_94;
    vector_35 = (Vec128)value_95;
    current_weapon_target_name_text = (int64)buffer_2;
    vector_29 = v_fmadd213ps(vector_1, (Vec128)value_95, (Vec128)value_94);
    value_91 = vector_29.m128_u64[0];
    *(float *)&value_98 = amount_44;
    *(float *)&current_weapon_target_name_text_3 = amount_43;
    amount_42 = (float)(amount_44 * 1.2) + (float)(amount_43 + 0.60000002);
    amount_38 = amount_42;
    get_ped_vehicle(&model_hash_7, buffer_2);
    is_ped_shooting_4 = get_entity_from_handle(buffer_2);
    current_weapon_shared_state_7 = (uint32 *)weapon_shared_state;
    vector_37.m128_f32[0] = vector_35.m128_f32[0] * 35.0;
    amount_45 = vector_35.m128_f32[1] * 35.0;
    vector_35 = v_movshdup(vector_33);
    *(float *)&value_98 = (float)(*(float *)&value_98 * 35.0) + 2.0;
    while (current_weapon_shared_state_7[9] && current_weapon_shared_state_7[38] != spooner_slot_cursor) {
        job_entity = (int128 *)(spawned_entity_handles + 16 * (current_weapon_shared_state_7[38] & 0x1Fu));
        entity_2 = get_entity_from_handle(job_entity);
        if (entity_2) {
            if (AT(uint8, entity_2, 48) == 4) {
                current_weapon_target_name_text = (int64)buffer_5;
                if (get_entity_coords(job_entity, buffer_5) &&
                    (float)((float)((float)(*(float *)buffer_5 - vector_33.m128_f32[0]) *
                                    (float)(*(float *)buffer_5 - vector_33.m128_f32[0])) +
                            (float)((float)(*(float *)&buffer_5[4] - vector_35.m128_f32[0]) *
                                    (float)(*(float *)&buffer_5[4] - vector_35.m128_f32[0]))) < 64.0) {
                    current_weapon_target_name_text = 1;
                    set_entity_velocity(job_entity, 1, vector_37.m128_f32[0], amount_45, *(float *)&value_98);
                    --AT(uint32, weapon_shared_state, 36);
                }
            }
        }
        current_weapon_shared_state_7 = (uint32 *)weapon_shared_state;
        ++AT(uint32, weapon_shared_state, 152);
    }
    value_6 = value_35 == 0;
    value_37 = 30;
    value_38 = vector_31.m128_i8[0];
    if (!value_6) {
        if (weapons_int_2eb29c) {
            if ((uint32)(menu_frame_counter - current_weapon_shared_state_7[23]) >= 8) {
                current_weapon_target_name_text = (int64)&value_95;
                *(uint32 *)buffer_5 = 1065328050;
                if (find_aimed_ped_bone((float *)&value_92, (float *)&value_95, 0, (float *)buffer_5, &text_24, &model_hash_7)) {
                    weapon_allowed = get_weapon_allowed_for_effect(
                        (int64)&model_hash_7, (float)((float)(amount_39 - *(float *)&current_weapon_target_name_text_3) *
                                                      (float)(amount_39 - *(float *)&current_weapon_target_name_text_3)) +
                                                  (float)((float)((float)(*(float *)&text_24 - vector_33.m128_f32[0]) *
                                                                  (float)(*(float *)&text_24 - vector_33.m128_f32[0])) +
                                                          (float)((float)(*((float *)&text_24 + 1) - vector_35.m128_f32[0]) *
                                                                  (float)(*((float *)&text_24 + 1) - vector_35.m128_f32[0]))));
                    if (weapon_allowed) {
                        current_weapon_target_name_text = (int64)&value_91;
                        shoot_bullet_between_points(&model_hash_7, (int64 *)&value_91, &text_24, weapon_allowed, 0x64u);
                        AT(uint32, weapon_shared_state, 92) = menu_frame_counter;
                    }
                }
            }
        }
    }
    if (value_38) {
        if (weapons_int_2eb2a8) {
            current_weapon_target_name_text = (int64)&value_95;
            LOW32(wide_9) = 1063675494;
            aimed_ped_bone = find_aimed_ped_bone((float *)&value_92, (float *)&value_95, 0, (float *)&wide_9, &text_24, &model_hash_7);
            if (aimed_ped_bone != 0 && entity_15 != 0) {
                vector_2 = (Vec128)(uint32)text_24;
                vector_2.m128_f32[0] = *(float *)&text_24 - *(float *)&value_92;
                vector_33 = vector_2;
                *(float *)&value_98 = *((float *)&text_24 + 1) - *((float *)&value_92 + 1);
                vector_35.m128_f32[0] = amount_39 - amount_41;
                atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(vector_2.m128_u64[0] ^ 0x8000000080000000LL)),
                                                         AS(vec_f4, *((float *)&text_24 + 1) - *((float *)&value_92 + 1))));
                vector_37.m128_i32[0] = LOW32(atan2_approx_2);
                atan2_approx_3 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(AT(uint32, entity_15, 80) ^ 0x8000000080000000LL)),
                                                         AS(vec_f4, AT(float, entity_15, 84))));
                amount_2 = vector_37.m128_f32[0] - *(float *)&atan2_approx_3;
                vector_3 = (Vec128)vector_37.m128_u32[0];
                vector_3.m128_f32[0] = amount_2;
                if (amount_2 <= 3.1415927) {
                    vector_4 = vector_3;
                    vector_4.m128_f32[0] = amount_2 + 6.2831855;
                    vector_3 = v_blendvps(vector_3, vector_4, v_cmpltss(vector_3, (Vec128)0xC0490FDB));
                } else {
                    vector_3.m128_f32[0] = amount_2 + -6.2831855;
                }
                vector_37 = vector_3;
                *(double *)&atan2_approx_4 =
                    AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE((uint64)vector_35.m128_u32[0])),
                                            AS(vec_f4, sqrtf((float)(vector_33.m128_f32[0] * vector_33.m128_f32[0]) +
                                                             (float)(*(float *)&value_98 * *(float *)&value_98)))));
                current_weapon_target_name_text = (int64)buffer_5;
                atan2_approx_5 = atan2_approx_4;
                LOW32(atan2_approx_4) = vector_37.m128_i32[0];
                DWORD2(atan2_approx_4) = atan2_approx_5;
                DWORD1(atan2_approx_4) = 0;
                HIGH32(atan2_approx_4) = 0;
                *(uint128 *)buffer_5 = atan2_approx_4;
                call_native_no_result_buffer(NATIVE_CUT_GAMEPLAY_CAM_TO_RELATIVE_HEADING_AND_PITCH, buffer_5, 2);
            }
        }
    }
    wide_9 = 0u;
    if (!(value_36 & 1 | ((vector_38.m128_i8[0] & 1) == 0)))
        value_36 = weapons_int_2eb2ac != 0;
    value_39 = value_97;
    for (j = 0; j != 3; ++j) {
        wide_1 = *((uint32 *)&value_95 + j);
        amount_3 = (float)(*(float *)&wide_1 * 300.0) + *((float *)&value_92 + j);
        *(float *)&buffer_3[j] = (float)(*(float *)&wide_1 * 0.5) + *((float *)&value_92 + j);
        *(float *)&model_hash_4[j] = amount_3;
    }
    LOW32(current_weapon_target_name_text_3) = 1;
    if ((value_36 & 1) != 0) {
        pointer_3 = buffer_4;
        current_weapon_target_name_text = (int64)model_hash_4;
        vector_33.m128_i32[0] = cast_ray((int)buffer_3, (int)model_hash_4, 31, (int)&model_hash_7, (int)buffer_4, (int)&wide_9);
        if (!vector_33.m128_i32[0])
            pointer_3 = model_hash_4;
    } else {
        pointer_3 = model_hash_4;
        vector_33.m128_i32[0] = 0;
    }
    for (k = 0; k != 3; ++k)
        *((uint32 *)&model_hash_6 + k) = pointer_3[k];
    if (vector_33.m128_i32[0])
        entity_3 = get_entity_from_handle(&wide_9);
    else
        entity_3 = 0;
    entity_4 = entity_3;
    vector_37.m128_u64[0] = entity_3;
    if (entity_3 == is_ped_shooting_4)
        entity_4 = 0;
    if (entity_3 == entity_15)
        entity_4 = 0;
    value_98 = entity_4;
    if (((entity_4 != 0) & (uint8)wide_7) == 1) {
        value_40 = AT(uint8, entity_3, 48);
        if (value_40 == 3) {
            is_ped_safe_to_use_2 = is_ped_safe_to_use(entity_3);
        } else {
            if (value_40 != 2) {
            LABEL_185:
                current_weapon_target_name_text = (int64)&wide_9;
                amount_4 = AS_FLOAT(call_native_no_result_buffer(NATIVE_GET_ENTITY_SPEED, &wide_9, 2));
                value_41 = (int)(float)((float)(amount_4 * 3.5999999) + 0.5);
                if (AT(uint32, weapon_shared_state, 52) != value_41) {
                    current_weapon_target_name_text = (int64)&weapons_data_2f51df;
                    *(uint8 *)format_string(&weapons_data_2f51a0, &weapons_data_2f51df, "Speed %d km/h~n~%d mph", value_41,
                                            (int)(float)((float)(amount_4 * 2.2369001) + 0.5)) = 0;
                    set_game_text_translated(&weapons_data_2f51a0);
                    AT(uint32, weapon_shared_state, 52) = value_41;
                }
                goto LABEL_187;
            }
            is_ped_safe_to_use_2 = is_entity_vehicle(entity_3);
        }
        if (!is_ped_safe_to_use_2)
            goto LABEL_187;
        goto LABEL_185;
    }
LABEL_187:
    value_89 = vector_29.m128_u64[0];
    amount_36 = amount_42;
    if (vector_38.m128_i32[0]) {
        if (!(vector_34.m128_i8[0] | (weapons_int_2eb2ac != 0))) {
            entity_5 = 0;
        LABEL_200:
            if (weapons_int_2eb2ac) {
                if ((uint32)get_theme_color(3, weapon_color_choice == 8, (int *)&wide_8)) {
                    value_42 = 67;
                } else {
                    if (weapon_color_choice > 7)
                        current_weapon_color_choice = 0;
                    else
                        current_weapon_color_choice = weapon_color_choice;
                    value_42 = data_242870[current_weapon_color_choice];
                }
                if (entity_5 && (uint32)is_valid_pointer(AT(uint64, entity_5, 32))) {
                    indexed_color = get_indexed_color(value_42);
                    value_43 = AT(uint64, entity_5, 32);
                    indexed_color_2 = indexed_color;
                    vector_6 = (Vec128)AT(uint32, value_43, 64);
                    vector_6.m128_i32[0] = maxf(vector_6.m128_f32[0], AT(float, value_43, 68));
                    weapons_int_2f52b0 =
                        v_blendvps((Vec128)0x3E99999Au, v_blendvps((Vec128)0x3E99999Au, vector_6, v_cmpltss(vector_6, (Vec128)0x3FC00000u)),
                                   v_cmpltss((Vec128)0x3D4CCCCDu, vector_6))
                            .m128_u32[0];
                    unpack_packed_position(GAME_DC269A0, buffer_5);
                    for (m = 0; m != 12; m += 4) {
                        value_44 = (uint8)*indexed_color_2;
                        wide_2 = *(uint32 *)((char *)&model_hash_6 + m);
                        wide_3 = *(uint32 *)((char *)&raycast_hit_position_xy + m);
                        ++indexed_color_2;
                        *(float *)((char *)&beam_weapon_data + m + 8) = (float)((float)value_44 * (float)value_44) / 65025.0;
                        *(uint32 *)((char *)&beam_weapon_data + m + 20) = wide_2;
                        *(uint32 *)((char *)&beam_weapon_data + m + 32) = wide_3;
                    }
                    beam_weapon_data = entity_5;
                    beam_weapon_color_value = vector_33.m128_i32[0];
                    beam_weapon_length = get_vector_distance(buffer_5, &model_hash_6);
                    current_weapon_target_name_text = (*(uint64 *)GAME_EB99614);
                    set_render_callback(draw_beam_weapon_effect, (*(uint64 *)GAME_EB99614));
                    value_39 = value_97;
                } else {
                    current_weapon_target_name_text = (int64)&model_hash_6;
                    draw_world_line(&value_89, &model_hash_6, value_42);
                }
            }
            goto LABEL_214;
        }
    } else if (!vector_34.m128_i8[0]) {
        goto LABEL_234;
    }
    *(uint128 *)buffer_5 = model_hash_7;
    *(uint64 *)&buffer_5[16] = 0;
    if (value_38 || !(menu_frame_counter % 0xFu) || !get_entity_from_handle(&weapon_aimed_entity)) {
        current_weapon_target_name_text = (int64)buffer_5;
        weapon_aimed_entity = 0u;
        call_native_guarded(NATIVE_GET_CURRENT_PED_WEAPON_ENTITY_INDEX, buffer_5, 3u, &weapon_aimed_entity);
    }
    if (get_entity_from_handle(&weapon_aimed_entity) &&
        (current_weapon_target_name_text = (int64)&wide_8, get_entity_coords(&weapon_aimed_entity, &wide_8))) {
        vector_5.m128_i32[0] = 1056964608;
        vector_5.m128_i32[1] = 1056964608;
        vector_5.m128_i32[2] = 1056964608;
        vector_5.m128_i32[3] = 1056964608;
        entity_5 = get_entity_from_handle(&weapon_aimed_entity);
        value_89 = v_fmadd213ps(vector_5, (Vec128)value_95, (Vec128)(uint64)wide_8).m128_u64[0];
        amount_36 = (float)(0.5 * amount_44) + *((float *)&wide_8 + 2);
    } else {
        entity_5 = 0;
    }
    if (vector_38.m128_i32[0])
        goto LABEL_200;
LABEL_214:
    if (vector_34.m128_i8[0]) {
        vector_7 = (Vec128)value_95;
        amount_5 = amount_44;
        if ((menu_frame_counter & 1) == 0) {
            vector_8.m128_i32[0] = HIGH32(value_95);
            vector_8.m128_i32[1] = HIGH32(value_95);
            vector_8.m128_i32[2] = (uint128)value_95 >> 96;
            vector_8.m128_i32[3] = vector_8.m128_i32[2];
            vector_35.m128_f32[0] = amount_44;
            vector_38 = (Vec128)value_95;
            vector_34 = vector_8;
            atan2_approx_6 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE((uint64)LOW32(amount_44))),
                                                     AS(vec_f4, sqrtf((float)(*(float *)&value_95 * *(float *)&value_95) +
                                                                      (float)(*((float *)&value_95 + 1) * *((float *)&value_95 + 1))))));
            amount_45 = *(float *)&atan2_approx_6;
            atan2_approx_7 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(vector_38.m128_u64[0] ^ 0x8000000080000000LL)),
                                                     AS(vec_f4, vector_34.m128_f32[0])));
            *(uint64 *)&amount_6 = LOW32(amount_45);
            current_weapon_target_name_text = 4193330267LL;
            *(float *)&amount_6 = amount_45 + -1.5707963;
            play_effect_at_position(amount_6, atan2_approx_7, AS_DOUBLE(1065353216), 1224094893, 4193330267LL, &value_89);
            vector_7 = vector_38;
            amount_5 = vector_35.m128_f32[0];
        }
        current_weapon_shared_state_6 = menu_frame_counter % 0xAu;
        if (!(menu_frame_counter % 0xAu)) {
            vector_9.m128_i32[0] = 1094713344;
            vector_9.m128_i32[1] = 1094713344;
            vector_9.m128_i32[2] = 1094713344;
            vector_9.m128_i32[3] = 1094713344;
            current_weapon_target_name_text = (int64)&model_hash_5;
            wide_8 = 0u;
            wide_6 = 0u;
            model_hash_5 = v_fmadd213ps(vector_9, vector_7, vector_29).m128_u64[0];
            amount_37 = (float)(amount_5 * 12.0) + amount_42;
            cast_ray_2 = cast_ray((int)&value_91, (int)&model_hash_5, 31, (int)&model_hash_7, (int)&wide_8, (int)&wide_6);
            if (cast_ray_2)
                entity_6 = get_entity_from_handle(&wide_6);
            else
                entity_6 = 0;
            vector_38.m128_f32[0] = *(float *)&wide_8 - *(float *)&value_94;
            vector_35.m128_f32[0] = *((float *)&wide_8 + 1) - *((float *)&value_94 + 1);
            if (!entity_6 || entity_6 == entity_15 || entity_6 == is_ped_shooting_4) {
                if (!cast_ray_2) {
                LABEL_233:
                    value_39 = value_97;
                    goto LABEL_234;
                }
            } else {
                current_weapon_target_name_text = (int64)&model_hash_7;
                if ((uint32)is_valid_weapon_target(entity_6, &model_hash_7)) {
                    current_weapon_target_name_text = (int64)buffer_5;
                    *(uint128 *)buffer_5 = wide_6;
                    *(uint64 *)&buffer_5[16] = 1065353216;
                    *(uint128 *)&buffer_5[24] = 0u;
                    call_native_no_result_buffer(NATIVE_START_ENTITY_FIRE, buffer_5, 5);
                }
                if (!cast_ray_2)
                    goto LABEL_233;
                current_weapon_target_name_text = (int64)&model_hash_7;
                if (!(uint32)is_valid_weapon_target(entity_6, &model_hash_7))
                    goto LABEL_233;
            }
            if ((float)((float)(vector_38.m128_f32[0] * vector_38.m128_f32[0]) + (float)(vector_35.m128_f32[0] * vector_35.m128_f32[0])) >
                16.0) {
                current_weapon_shared_state_6 = menu_frame_counter % 0x14u;
                if (!(menu_frame_counter % 0x14u)) {
                    current_weapon_target_name_text = (int64)&wide_8;
                    add_owned_explosion(&model_hash_7, (int64 *)&wide_8, 2u);
                }
            }
            goto LABEL_233;
        }
    }
LABEL_234:
    current_weapon_shared_state_8 = weapon_shared_state;
    value_45 = AT(uint32, weapon_shared_state, 140);
    if (value_45) {
        current_weapon_shared_state_6 = (uint32)(menu_frame_counter - value_45 + 1);
        if (!is_frame_rate_high)
            value_37 = 15;
        if ((uint32)current_weapon_shared_state_6 >= value_37) {
            current_weapon_target_name_text = weapon_shared_state + 184;
            add_owned_explosion(&model_hash_7, (int64 *)(weapon_shared_state + 184), 0);
            current_weapon_shared_state_8 = weapon_shared_state;
            AT(uint32, weapon_shared_state, 140) = 0;
        }
    }
    value_46 = AT(uint32, current_weapon_shared_state_8, 12);
    if (value_46) {
        amount_7 = *((float *)&value_94 + 1);
        vector_10 = (Vec128)AT(uint32, current_weapon_shared_state_8, 164);
        amount_8 = *(float *)&value_94;
        amount_9 = amount_43;
        current_weapon_shared_state_6 = 0;
        LOW8(current_weapon_target_name_text) = is_frame_rate_high == 0;
        vector_10.m128_f32[0] = vector_10.m128_f32[0] - *((float *)&value_94 + 1);
        amount_10 = AT(float, current_weapon_shared_state_8, 160) - *(float *)&value_94;
        amount_11 = AT(float, current_weapon_shared_state_8, 168) - amount_43;
        vector_11 = vector_10;
        amount_12 = sqrtf((float)(amount_11 * amount_11) +
                          (float)((float)(amount_10 * amount_10) + (float)(vector_10.m128_f32[0] * vector_10.m128_f32[0])));
        vector_11.m128_f32[0] = amount_12;
        if (amount_12 < 1.5 || is_ped_shooting_4 != 0 ||
            (value_47 = value_46 - 1, (AT(uint32, current_weapon_shared_state_8, 12) = value_47) == 0)) {
            AT(uint32, current_weapon_shared_state_8, 12) = 0;
        } else {
            LOW8(current_weapon_shared_state_6) = current_weapon_target_name_text;
            vector_12 = (Vec128) * ((uint32 *)&weapons_data_242da0 + current_weapon_shared_state_6);
            vector_13 = vector_12;
            vector_13.m128_f32[0] = vector_12.m128_f32[0] / amount_12;
            vector_14 = v_cmpltss(vector_12, vector_11);
            vector_12.m128_i32[0] = 1065353216;
            vector_12.m128_i32[1] = 1065353216;
            vector_12.m128_i32[2] = 1065353216;
            vector_12.m128_i32[3] = 1065353216;
            amount_13 = v_blendvps(vector_12, vector_13, vector_14).m128_f32[0];
            set_entity_position(&model_hash_7, (float)(amount_13 * amount_10) + amount_8,
                                (float)(amount_13 * vector_10.m128_f32[0]) + amount_7, (float)(amount_13 * amount_11) + amount_9,
                                1000000000.0);
            current_weapon_shared_state_8 = weapon_shared_state;
        }
    }
    if (AT(uint32, current_weapon_shared_state_8, 20) != 2)
        goto LABEL_267;
    entity_7 = get_entity_from_handle((uint64 *)(current_weapon_shared_state_8 + 216));
    current_weapon_shared_state_8 = weapon_shared_state;
    if (AT(uint64, weapon_shared_state, 216) || AT(uint64, weapon_shared_state, 224)) {
        if (!entity_7 || (current_weapon_target_name_text = (int64)buffer_5,
                          value_48 = get_entity_coords((int128 *)(weapon_shared_state + 216), buffer_5),
                          current_weapon_shared_state_8 = weapon_shared_state, !value_48))
            AT(uint32, current_weapon_shared_state_8, 20) = 0;
    } else if (!entity_7) {
        *(uint64 *)buffer_5 = AT(uint64, weapon_shared_state, 172);
        *(uint32 *)&buffer_5[8] = AT(uint32, weapon_shared_state, 180);
    }
    if (AT(uint32, current_weapon_shared_state_8, 20)) {
        entity_8 = get_entity_from_handle((uint64 *)(current_weapon_shared_state_8 + 232));
        current_weapon_shared_state_8 = weapon_shared_state;
        if (entity_8) {
            current_weapon_target_name_text = (int64)&wide_8;
            entity_9 = entity_8;
            if (get_entity_coords((int128 *)(weapon_shared_state + 232), &wide_8)) {
                amount_14 = *(float *)buffer_5 - *(float *)&wide_8;
                amount_15 = *(float *)&buffer_5[4] - *((float *)&wide_8 + 1);
                amount_16 = *(float *)&buffer_5[8] - *((float *)&wide_8 + 2);
                amount_17 =
                    sqrtf((float)(amount_16 * amount_16) + (float)((float)(amount_14 * amount_14) + (float)(amount_15 * amount_15)));
                amount_18 = amount_17 + 0.0099999998;
                amount_20 = minf(25.0, (float)((float)(amount_17 + 0.0099999998) + -3.0) * 3.0);
                amount_19 = amount_20;
                if (amount_20 > 0.0) {
                    if (AT(uint8, entity_9, 48) == 3) {
                        amount_40 = amount_20;
                        *(float *)&wide_7 = amount_17 + 0.0099999998;
                        vector_31.m128_i32[0] = DWORD1(wide_8);
                        amount_45 = *(float *)&wide_8;
                        vector_34.m128_f32[0] = *(float *)buffer_5 - *(float *)&wide_8;
                        vector_35.m128_f32[0] = *(float *)&buffer_5[8] - *((float *)&wide_8 + 2);
                        vector_38.m128_f32[0] = *(float *)&buffer_5[4] - *((float *)&wide_8 + 1);
                        if ((call_native_int(NATIVE_IS_PED_RAGDOLL, (int128 *)(weapon_shared_state + 232), 2, 0, 0, 0) & 1) == 0) {
                            if (!(menu_frame_counter % 0x14u) &&
                                (float)((float)((float)(amount_45 - *(float *)&value_94) * (float)(amount_45 - *(float *)&value_94)) +
                                        (float)((float)(vector_31.m128_f32[0] - *((float *)&value_94 + 1)) *
                                                (float)(vector_31.m128_f32[0] - *((float *)&value_94 + 1)))) > 64.0) {
                                add_explosion_toward_target((float *)&wide_8, (uint64 *)buffer_5);
                            }
                            goto LABEL_266;
                        }
                        amount_15 = vector_38.m128_f32[0];
                        amount_16 = vector_35.m128_f32[0];
                        amount_14 = vector_34.m128_f32[0];
                        amount_18 = *(float *)&wide_7;
                        amount_19 = amount_40;
                        value_49 = AT(uint8, entity_9, 48) != 3;
                    } else {
                        LOW32(value_49) = 1;
                    }
                    set_entity_velocity((int128 *)(weapon_shared_state + 232), value_49, amount_19 * (float)(amount_14 / amount_18),
                                        amount_19 * (float)(amount_15 / amount_18),
                                        (float)(amount_19 * (float)(amount_16 / amount_18)) + 1.0);
                }
            LABEL_266:
                current_weapon_target_name_text = (int64)&wide_8;
                draw_world_line(buffer_5, &wide_8, 1u);
                current_weapon_shared_state_8 = weapon_shared_state;
                goto LABEL_267;
            }
            current_weapon_shared_state_8 = weapon_shared_state;
        }
    }
    AT(uint32, current_weapon_shared_state_8, 20) = 0;
LABEL_267:
    value_50 = value_99;
    if (AT(uint32, current_weapon_shared_state_8, 16)) {
        if (get_entity_from_handle((uint64 *)(current_weapon_shared_state_8 + 200))) {
            current_weapon_shared_state_9 = weapon_shared_state;
            value_6 = (AT(uint32, weapon_shared_state, 16))-- == 1;
            if (value_6 || (current_weapon_target_name_text = (int64)buffer_5,
                            value_51 = get_entity_coords((int128 *)(current_weapon_shared_state_9 + 200), buffer_5),
                            current_weapon_shared_state_9 = weapon_shared_state, !value_51)) {
                AT(uint32, current_weapon_shared_state_9, 16) = 0;
            } else {
                current_weapon_target_name_text = 0;
                amount_21 = (float)((float)(300.0 * *((float *)&value_95 + 1)) + *((float *)&value_92 + 1)) - *(float *)&buffer_5[4];
                amount_22 = (float)((float)(300.0 * *(float *)&value_95) + *(float *)&value_92) - *(float *)buffer_5;
                amount_23 = (float)((float)(300.0 * amount_44) + amount_41) - *(float *)&buffer_5[8];
                amount_24 =
                    sqrtf((float)(amount_23 * amount_23) + (float)((float)(amount_22 * amount_22) + (float)(amount_21 * amount_21))) +
                    0.0099999998;
                set_entity_velocity((int128 *)(weapon_shared_state + 200), 0, (float)(amount_22 / amount_24) * 45.0,
                                    (float)(amount_21 / amount_24) * 45.0, (float)(amount_23 / amount_24) * 45.0);
            }
        } else {
            current_weapon_shared_state_6 = weapon_shared_state;
            if (AT(uint64, weapon_shared_state, 200) || AT(uint64, weapon_shared_state, 208)) {
                AT(uint32, weapon_shared_state, 16) = 0;
            } else {
                chain_target = find_next_chain_target(entity_15, (float *)&value_94, weapon_shared_state + 104, 0);
                get_entity_script_handle(chain_target, weapon_shared_state + 200);
                current_weapon_shared_state_15 = weapon_shared_state;
                current_weapon_target_name_text = 540;
                value_72 = AT(uint32, weapon_shared_state, 16);
                AT(uint32, weapon_shared_state, 16) = value_72 - 1;
                current_weapon_shared_state_6 = 270;
                if (!is_frame_rate_high)
                    current_weapon_target_name_text = 270;
                if (value_72 <= (int)current_weapon_target_name_text && !AT(uint64, current_weapon_shared_state_15, 200) &&
                    !AT(uint64, current_weapon_shared_state_15, 208))
                    AT(uint32, current_weapon_shared_state_15, 16) = 0;
            }
        }
    }
    LOW8(game_global_pointer) = (vector_32.m128i_i8[0] ^ 1) & vector_36.m128_i8[0] | vector_30.m128_i8[0];
    if ((game_global_pointer & 1) != 0)
        goto LABEL_306;
    vector_15.m128_i32[0] = 1094713344;
    vector_15.m128_i32[1] = 1094713344;
    vector_15.m128_i32[2] = 1094713344;
    vector_15.m128_i32[3] = 1094713344;
    value_52 = 624;
    value_53 = 0;
    value_54 = 0;
    value_55 = 0;
    vector_38.m128_u64[0] = 0;
    vector_16 = v_fmadd213ps(vector_15, (Vec128)value_95, (Vec128)value_92);
    vector_30 = (Vec128)value_92;
    wide_7 = value_95;
    amount_35 = amount_44;
    *(uint64 *)&wide_6 = vector_16.m128_u64[0];
    vector_36 = vector_16;
    amount_40 = amount_41;
    vector_34.m128_f32[0] = *(float *)&value_95 * 40.0;
    LOW32(wide_4) = HIGH32(value_95);
    DWORD1(wide_4) = HIGH32(value_95);
    DWORD2(wide_4) = (uint128)value_95 >> 96;
    HIGH32(wide_4) = DWORD2(wide_4);
    wide_5 = wide_4;
    amount_45 = (float)(amount_44 * 12.0) + amount_41;
    *((float *)&wide_6 + 2) = amount_45;
    *(float *)vector_32.m128i_i32 = *((float *)&value_95 + 1) * 40.0;
    vector_17.m128_i32[0] = vector_16.m128_i32[1];
    *(uint64 *)((char *)vector_17.m128_u64 + 4) = JOIN64(vector_16.m128_u32[3], vector_16.m128_u32[1]);
    vector_17.m128_i32[3] = vector_16.m128_i32[3];
    vector_31 = vector_17;
    vector_35.m128_f32[0] = (float)(amount_44 * 40.0) + 2.0;
    while (value_55 != 256) {
        entity_10 = get_entity_from_handle((uint64 *)(weapon_shared_state + value_55 + 248));
        if (entity_10) {
            entity_11 = entity_10;
            value_56 = AT(uint8, entity_10, 48);
            if (value_56 != 2)
                goto LABEL_283;
            if ((uint32)is_entity_vehicle(entity_11)) {
                value_56 = AT(uint8, entity_11, 48);
            LABEL_283:
                if (value_56 != 3 || (uint32)is_ped_safe_to_use(entity_11))
                    goto LABEL_286;
            }
        }
        entity_11 = 0;
    LABEL_286:
        if (entity_11 == is_ped_shooting_4 || !entity_11 || entity_11 == entity_15 ||
            (current_weapon_target_name_text = (int64)&wide_6,
             get_squared_distance_to_entity(entity_11, (float *)&wide_6, (float *)&wide_8) > 1600.0)) {
            current_weapon_shared_state_10 = weapon_shared_state;
            *(uint128 *)(weapon_shared_state + value_55 + 248) = 0u;
            AT(uint8, current_weapon_shared_state_10, value_52) = 0;
            vector_38.m128_u64[0] = (uint32)(vector_38.m128_i32[0] + 1);
            goto LABEL_291;
        }
        value_57 = AT(uint8, entity_11, 48);
        if (!(uint8)game_global_pointer_3) {
            current_weapon_target_name_text = value_57 != 3;
            set_entity_velocity((int128 *)(weapon_shared_state + value_55 + 248), current_weapon_target_name_text, vector_34.m128_f32[0],
                                *(float *)vector_32.m128i_i32, vector_35.m128_f32[0]);
            current_weapon_shared_state_11 = weapon_shared_state;
            *(uint128 *)(weapon_shared_state + value_55 + 248) = 0u;
            AT(uint8, current_weapon_shared_state_11, value_52) = 0;
            goto LABEL_291;
        }
        if (value_57 != 3)
            goto LABEL_294;
        is_entity_in_vehicle_3 = is_entity_in_vehicle(weapon_shared_state + value_55 + 248);
        current_weapon_shared_state_12 = weapon_shared_state;
        if (is_entity_in_vehicle_3) {
            *(uint128 *)(weapon_shared_state + value_55 + 248) = 0u;
            AT(uint8, current_weapon_shared_state_12, value_52) = 0;
            goto LABEL_291;
        }
        if ((call_native_int(NATIVE_IS_PED_RAGDOLL, (int128 *)(weapon_shared_state + value_55 + 248), 2, 0, 0, 0) & 1) != 0) {
        LABEL_294:
            vector_18 = vector_31;
            vector_19 = (Vec128)LOW32(amount_45);
            current_weapon_target_name_text = 0;
            vector_18.m128_f32[0] = (float)(vector_31.m128_f32[0] - *((float *)&wide_8 + 1)) * 3.0;
            amount_25 = (float)(vector_36.m128_f32[0] - *(float *)&wide_8) * 3.0;
            vector_19.m128_f32[0] = (float)(amount_45 - *((float *)&wide_8 + 2)) * 3.0;
            vector_20 = vector_18;
            vector_20.m128_i32[0] = sqrtf((float)(vector_19.m128_f32[0] * vector_19.m128_f32[0]) +
                                          (float)((float)(amount_25 * amount_25) + (float)(vector_18.m128_f32[0] * vector_18.m128_f32[0])));
            amount_26 = 30.0 / vector_20.m128_f32[0];
            if (vector_20.m128_f32[0] > 30.0) {
                amount_25 = amount_25 * amount_26;
                vector_18.m128_f32[0] = vector_18.m128_f32[0] * amount_26;
            }
            amount_27 = vector_19.m128_f32[0] * amount_26;
            vector_21 = vector_19;
            vector_21.m128_f32[0] = amount_27;
            LOW8(current_weapon_target_name_text) = value_57 != 3;
            set_entity_velocity((int128 *)(weapon_shared_state + value_55 + 248), current_weapon_target_name_text, amount_25,
                                vector_18.m128_f32[0],
                                v_blendvps(vector_19, vector_21, v_cmpltss((Vec128)0x41F00000u, vector_20)).m128_f32[0] + 0.5);
        } else {
            current_weapon_target_name_text = 3;
            current_weapon_shared_state_6 = (menu_frame_counter + value_54) % 3u;
            if (menu_frame_counter - 3 * ((menu_frame_counter + value_54) / 3u) == value_53) {
                current_weapon_target_name_text = (int64)&wide_8;
                drag_entity_toward_point((int128 *)(weapon_shared_state + value_55 + 248), (float *)&wide_8, (float *)&wide_6,
                                         (uint8 *)(value_52 + weapon_shared_state), 1.5);
            }
        }
    LABEL_291:
        value_55 += 16;
        ++value_52;
        ++value_54;
        --value_53;
    }
    value_50 = value_99;
    LOW8(game_global_pointer) = vector_38.m128_i32[0] != 0;
    if (((vector_38.m128_i32[0] != 0) & (uint8)game_global_pointer_3) == 0 || (menu_frame_counter & 7) != 0)
        goto LABEL_305;
    current_weapon_target_name_text = (uint32)weapons_int_2eb2c8;
    vector_31.m128_i32[0] = weapons_int_2eb2c8;
    if (weapons_int_2eb2c8 == 1) {
        LOW32(model_hash_5) = 2;
        vector_34.m128_i32[0] = 2;
        value_64 = GAME_DC27180;
        value_65 = 0;
        goto LABEL_366;
    }
    if ((weapons_int_2eb2c8 & 0xFFFFFFFE) == 2 || (LOW32(current_weapon_target_name_text_3) = 2, weapons_int_2eb2c8 == 4)) {
        LOW32(model_hash_5) = 2;
        goto LABEL_380;
    }
    value_77 = AT(uint32, weapon_shared_state, 616);
    AT(uint32, weapon_shared_state, 616) = value_77 + 1;
    value_65 = 0;
    LOW32(model_hash_5) = 2;
    LOW32(current_weapon_target_name_text_3) = value_77 % 3;
    if (value_77 % 3) {
    LABEL_380:
        amount_30 = 0.0;
        value_64 = GAME_EB99520;
        value_65 = (uint32)current_weapon_target_name_text_3 != 1;
        if ((uint32)current_weapon_target_name_text_3 == 1)
            value_64 = GAME_E0ECE80;
        LOW8(amount_30) = (uint32)current_weapon_target_name_text_3 == 1;
        amount_45 = amount_30;
        vector_36.m128_i32[0] = 0;
        vector_34.m128_i32[0] = 4 - LOW32(amount_30);
    } else {
        vector_34.m128_i32[0] = 2;
        value_64 = GAME_DC27180;
    LABEL_366:
        vector_36.m128_i32[0] = 1;
        amount_45 = 0.0;
    }
    game_global_pointer = read_game_global_pointer(value_64);
    game_global_pointer_3 = game_global_pointer;
    if (game_global_pointer) {
        LOW32(game_global_pointer) = AT(uint32, game_global_pointer_3, 12);
        vector_35.m128_i32[0] = game_global_pointer;
        if ((uint32)game_global_pointer) {
            value_68 = 0;
            current_weapon_target_name_text_3 = 0;
            value_69 = vector_35.m128_i32[0];
            if (value_65) {
                LOW8(game_global_pointer) = game_global_pointer_3;
                if (AT(uint32, game_global_pointer_3, 8) != 272)
                    goto LABEL_305;
                current_weapon_target_name_text = AT(uint32, weapon_shared_state, 620);
                value_69 = ((uint32)vector_35.m128_i32[0] >> 2) + 1;
                current_weapon_shared_state_6 = (uint32)(current_weapon_target_name_text + ((uint32)vector_35.m128_i32[0] >> 2) + 1);
                current_weapon_target_name_text_3 = current_weapon_target_name_text;
                AT(uint32, weapon_shared_state, 620) = current_weapon_shared_state_6;
            }
            vector_24 = v_movshdup(vector_30);
            value_70 = 30000;
            if (value_69 < 0x7530)
                value_70 = value_69;
            vector_32.m128i_i32[0] = value_70;
            vector_28 = vector_24;
            LOW32(game_global_pointer) = 2;
            current_weapon_target_name_text_2 = current_weapon_target_name_text_3;
            while (value_68 < vector_32.m128i_i32[0] && (uint32)game_global_pointer && vector_38.m128_i32[0]) {
                current_weapon_target_name_text = (value_68 + current_weapon_target_name_text_2) % vector_35.m128_i32[0];
                typed_pool_entry = get_typed_pool_entry(game_global_pointer_3, current_weapon_target_name_text, vector_34.m128_i32[0]);
                if (typed_pool_entry) {
                    typed_pool_entry_2 = typed_pool_entry;
                    if (!is_entity_type_state_three(typed_pool_entry) && !(uint32)get_story_character_kind(typed_pool_entry_2) &&
                        (!vector_36.m128_i8[0] || (uint32)is_entity_vehicle(typed_pool_entry_2)) &&
                        (!LOW8(amount_45) || (uint32)is_ped_safe_to_use(typed_pool_entry_2))) {
                        current_weapon_target_name_text = (int64)&wide_8;
                        get_entity_coords_2d(typed_pool_entry_2, (float *)&wide_8);
                        amount_31 = AT(float, typed_pool_entry_2, 120) - amount_40;
                        amount_32 = (float)(amount_31 * amount_35) +
                                    (float)((float)((float)(*(float *)&wide_8 - vector_30.m128_f32[0]) * *(float *)&wide_7) +
                                            (float)((float)(*((float *)&wide_8 + 1) - vector_28.m128_f32[0]) * *(float *)&wide_5));
                        if (amount_32 >= 2.0 && amount_32 <= 50.0 &&
                            (float)((float)((float)(amount_31 * amount_31) +
                                            (float)((float)((float)(*(float *)&wide_8 - vector_30.m128_f32[0]) *
                                                            (float)(*(float *)&wide_8 - vector_30.m128_f32[0])) +
                                                    (float)((float)(*((float *)&wide_8 + 1) - vector_28.m128_f32[0]) *
                                                            (float)(*((float *)&wide_8 + 1) - vector_28.m128_f32[0])))) -
                                    (float)(amount_32 * amount_32)) <= 64.0) {
                            value_71 = 0;
                            for (n = 248; n != 504; n += 16) {
                                entity_14 = get_entity_from_handle((uint64 *)(n + weapon_shared_state));
                                value_71 |= entity_14 == typed_pool_entry_2;
                            }
                            if (value_71) {
                                value_50 = value_99;
                                current_weapon_target_name_text_2 = current_weapon_target_name_text_3;
                            } else {
                                current_weapon_target_name_text = (int64)buffer_5;
                                entity_handle_limited = get_entity_handle_limited(typed_pool_entry_2, buffer_5, (int *)&model_hash_5);
                                value_50 = value_99;
                                current_weapon_target_name_text_2 = current_weapon_target_name_text_3;
                                if (entity_handle_limited) {
                                    current_weapon_target_name_text = (int64)buffer_5;
                                    if ((uint32)is_entity_valid_gun_target(typed_pool_entry_2, buffer_5, entity_15, is_ped_shooting_4, 0)) {
                                        if (!LOW8(amount_45) || (current_weapon_target_name_text = (int64)&model_hash_7,
                                                                 !(uint32)is_ped_free_to_target(typed_pool_entry_2, &model_hash_7))) {
                                            current_weapon_target_name_text = (int64)buffer_5;
                                            if (matches_target_filter(typed_pool_entry_2, buffer_5, vector_31.m128_i32[0])) {
                                                current_weapon_shared_state_14 = weapon_shared_state;
                                                current_weapon_shared_state_6 = 0;
                                                pointer_4 = (uint64 *)(weapon_shared_state + 256);
                                                while (current_weapon_shared_state_6 != 16) {
                                                    if (!*(pointer_4 - 1) && !*pointer_4) {
                                                        *(pointer_4 - 1) = *(uint64 *)buffer_5;
                                                        current_weapon_target_name_text = *(uint64 *)&buffer_5[8];
                                                        *pointer_4 = *(uint64 *)&buffer_5[8];
                                                        *(uint8 *)(current_weapon_shared_state_14 + current_weapon_shared_state_6 + 624) =
                                                            0;
                                                        vector_38.m128_u64[0] = (uint32)(vector_38.m128_i32[0] - 1);
                                                        break;
                                                    }
                                                    ++current_weapon_shared_state_6;
                                                    pointer_4 += 2;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                LOW32(game_global_pointer) = model_hash_5;
                ++value_68;
            }
        }
    }
LABEL_305:
    value_39 = value_97;
LABEL_306:
    if ((value_96 & 1) == 0)
        return game_global_pointer;
    if (vector_33.m128_i32[0])
        vector_36.m128_f32[0] =
            (float)((float)(*((float *)buffer_4 + 2) - amount_43) * (float)(*((float *)buffer_4 + 2) - amount_43)) +
            (float)((float)((float)(*(float *)buffer_4 - *(float *)&value_94) * (float)(*(float *)buffer_4 - *(float *)&value_94)) +
                    (float)((float)(*((float *)buffer_4 + 1) - *((float *)&value_94 + 1)) *
                            (float)(*((float *)buffer_4 + 1) - *((float *)&value_94 + 1))));
    else
        vector_36.m128_i32[0] = 1315859240;
    value_58 = 0;
    if ((value_39 & 1) != 0)
        value_58 = value_50;
    value_97 = value_58;
    if ((value_39 & 1) != 0) {
        current_menu_frame_counter = menu_frame_counter;
        current_weapon_shared_state_13 = weapon_shared_state;
    } else {
        current_weapon_shared_state_13 = weapon_shared_state;
        current_menu_frame_counter = AT(uint32, weapon_shared_state, 144);
    }
    value_6 = (uint8)value_93 == 0;
    AT(uint32, current_weapon_shared_state_13, 144) = current_menu_frame_counter;
    if (!value_6) {
        AT(uint32, current_weapon_shared_state_13, 88) = menu_frame_counter;
        entity_12 = vector_37.m128_u64[0];
        if (weapon_effect_toggles[0]) {
            if (value_98) {
                current_weapon_target_name_text = (int64)&model_hash_7;
                if ((uint32)is_valid_weapon_target(vector_37.m128_i64[0], &model_hash_7)) {
                    current_weapon_target_name_text = (int64)buffer_5;
                    *(uint128 *)buffer_5 = wide_9;
                    *(uint64 *)&buffer_5[16] = 1065353216;
                    *(uint128 *)&buffer_5[24] = 0u;
                    call_native_no_result_buffer(NATIVE_START_ENTITY_FIRE, buffer_5, 5);
                }
            }
        }
        if (vector_33.m128_i32[0]) {
            if (weapon_effect_toggles[0]) {
                if (vector_36.m128_f32[0] > 25.0) {
                    if (!value_98 || (current_weapon_target_name_text = (int64)&model_hash_7,
                                      (uint32)is_valid_weapon_target(entity_12, &model_hash_7))) {
                        current_weapon_target_name_text = (int64)buffer_4;
                        add_owned_explosion(&model_hash_7, (int64 *)buffer_4, 2u);
                    }
                }
            }
        }
        if (weapon_damage_choice > 0 && vector_33.m128_i32[0] && weapon_damage_choice <= 11) {
            current_weapon_target_name_text = weapons_data_27d990[2 * weapon_damage_choice + 1];
            play_effect_at_position(0.0, 0.0, AS_DOUBLE(1065353216), weapons_data_27d990[2 * weapon_damage_choice],
                                    current_weapon_target_name_text, buffer_4);
        }
        if (weapons_int_2eb2b8) {
            current_weapon_target_name_text = 1388476703;
            play_effect_at_position(0.0, 0.0, AS_DOUBLE(1050253722), 1330805820, 1388476703, &value_91);
        }
        if (weapons_int_2eb2a0) {
            weapon_allowed_2 = get_weapon_allowed_for_effect(&model_hash_7, vector_36.m128_f32[0]);
            if (weapon_allowed_2) {
                weapon_allowed_3 = weapon_allowed_2;
                vector_38 = (Vec128)model_hash_6;
                vector_22 = v_subps((Vec128)model_hash_6, vector_29);
                amount_28 = (float)(vector_22.m128_f32[0] * vector_22.m128_f32[0]) + AS_FLOAT(v_mulps(vector_22, vector_22).m128_i32[1]);
                vector_23 = (Vec128)value_90;
                LOW32(game_global_pointer_3) = vector_23.m128_i32[0];
                amount_29 = (float)(sqrtf((float)((float)(vector_23.m128_f32[0] - amount_42) * (float)(vector_23.m128_f32[0] - amount_42)) +
                                          amount_28) *
                                    0.035) /
                            100.0;
                vector_23.m128_f32[0] = amount_29;
                vector_35 = vector_23;
                vector_23.m128_f32[0] = amount_29;
                vector_23.m128_f32[1] = amount_29;
                vector_23.m128_f32[2] = amount_29;
                vector_23.m128_f32[3] = amount_29;
                vector_34 = vector_23;
                value_59 = 9;
                vector_23.m128_i32[0] = -100;
                vector_23.m128_i32[1] = -100;
                vector_23.m128_i32[2] = -100;
                vector_23.m128_i32[3] = -100;
                vector_32 = (Vec128)vector_23;
                while (1) {
                    value_60 = value_59-- == 0;
                    if (value_60)
                        break;
                    random_below = (Vec128)(uint32)get_random_below_1049e0(0xC9u);
                    random_below.m128i_i32[1] = get_random_below_1049e0(0xC9u);
                    *(uint64 *)buffer_5 =
                        v_fmadd213ps(v_cvtdq2ps((Vec128)v_paddd(random_below, vector_32)), vector_34, vector_38).m128_u64[0];
                    current_weapon_target_name_text = (int64)&value_91;
                    *(float *)&buffer_5[8] = (float)(vector_35.m128_f32[0] * (float)(int)(get_random_below_1049e0(0xC9u) - 100)) +
                                             *(float *)&game_global_pointer_3;
                    shoot_bullet_between_points(&model_hash_7, (int64 *)&value_91, (int64 *)buffer_5, weapon_allowed_3, 0x19u);
                }
            }
        }
    }
    value_61 = 120;
    if (value_97 == 1 && value_98 && !is_entity_type_state_three(vector_37.m128_i64[0])) {
        value_66 = *(uint8 *)(vector_37.m128_u64[0] + 48);
        if (value_66 == 4) {
            if (!(uint32)can_control_entity(vector_37.m128_i64[0]))
                goto LABEL_340;
        } else if (value_66 == 3) {
            if (!(uint32)is_ped_safe_to_use(vector_37.m128_i64[0]))
                goto LABEL_340;
            current_weapon_target_name_text = (int64)&model_hash_7;
            if ((uint32)is_ped_free_to_target(vector_37.m128_i64[0], &model_hash_7) || is_entity_in_vehicle(&wide_9))
                goto LABEL_340;
        } else {
            if (value_66 != 2 || !(uint32)is_entity_vehicle(vector_37.m128_i64[0]) || is_known_vehicle_model(vector_37.m128_i64[0]))
                goto LABEL_340;
            HIGH32(value_88) = 0;
            current_weapon_target_name_text = 2;
            vehicle_max_number =
                (int)call_native_with_arguments(NATIVE_GET_VEHICLE_MAX_NUMBER_OF_PASSENGERS, 2u, wide_9, *((int64 *)&wide_9 + 1), 0, 0);
            value_67 = -1;
            while (value_67 < vehicle_max_number && value_67 <= 15) {
                HIGH32(value_88) = 0;
                current_weapon_target_name_text = 3;
                is_vehicle_seat_free =
                    call_native_with_arguments(NATIVE_IS_VEHICLE_SEAT_FREE, 3u, wide_9, *((int64 *)&wide_9 + 1), value_67++, 0);
                if ((is_vehicle_seat_free & 1) == 0)
                    goto LABEL_340;
            }
        }
        remove_entity_from_world(vector_37.m128_i64[0]);
        play_ui_sound(3);
    }
LABEL_340:
    entity_13 = vector_37.m128_u64[0];
    value_62 = value_97;
    if (((uint8)value_93 & (value_99 == 2)) == 1 && (weapon_type_flags_2 & 2) == 0) {
        if (value_98) {
            current_weapon_target_name_text = (int64)&wide_9;
            if ((uint32)is_entity_valid_gun_target(vector_37.m128_i64[0], &wide_9, entity_15, is_ped_shooting_4, 0)) {
                current_weapon_target_name_text = (int64)&model_hash_7;
                if (!(uint32)is_ped_free_to_target(entity_13, &model_hash_7)) {
                    value_63 = AT(uint8, entity_13, 48);
                    if (value_63 == 3 && (call_native_int(NATIVE_IS_PED_RAGDOLL, &wide_9, 2, 0, 0, 0) & 1) == 0 &&
                        vector_36.m128_f32[0] > 64.0)
                        add_explosion_toward_target((float *)buffer_4, &value_94);
                    current_weapon_target_name_text = value_63 != 3;
                    set_entity_velocity(&wide_9, current_weapon_target_name_text, 40.0 * *(float *)&value_95,
                                        40.0 * *((float *)&value_95 + 1), (float)(40.0 * amount_44) + 3.0);
                }
            }
        }
    }
    if (value_62 == 3) {
        LOW32(wide_8) = 1065269330;
        current_weapon_target_name_text = (int64)buffer_5;
        aimed_ped_bone_2 = find_aimed_ped_bone((float *)&value_92, (float *)&value_95, 1, (float *)&wide_8, &text_24, &model_hash_7);
        memset(buffer_5, 0, sizeof(buffer_5));
        get_entity_script_handle(aimed_ped_bone_2, buffer_5);
        if (aimed_ped_bone_2 && *(uint128 *)buffer_5 != 0 && (uint32)is_ped_safe_to_use(aimed_ped_bone_2)) {
            call_native_no_result_buffer(NATIVE_RESURRECT_PED, buffer_5, 2);
            *(uint64 *)&buffer_5[16] = call_native_no_result_buffer(NATIVE_GET_PED_MAX_HEALTH, buffer_5, 2);
            call_native_no_result_buffer(NATIVE_SET_ENTITY_HEALTH, buffer_5, 7);
            *(uint64 *)&buffer_5[16] = 0;
            current_weapon_target_name_text = (int64)buffer_5;
            call_native_no_result_buffer(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, buffer_5, 4);
            if (has_free_task_slots()) {
                current_weapon_target_name_text = (int64)buffer_5;
                *(uint64 *)&buffer_5[16] = 1092616192;
                *(uint64 *)&buffer_5[24] = 10;
                call_native_no_result_buffer(NATIVE_TASK_WANDER_STANDARD, buffer_5, 4);
            }
            play_ui_sound(3);
            entity_13 = vector_37.m128_u64[0];
        }
        goto LABEL_466;
    }
    if (value_62 == 4 && value_98) {
        if ((uint32)is_entity_vehicle(entity_13)) {
            current_weapon_target_name_text = (int64)&wide_9;
            call_native_no_result_buffer(NATIVE_SET_VEHICLE_FIXED, &wide_9, 2);
        }
        goto LABEL_466;
    }
    if (value_62 != 5)
        goto LABEL_466;
    if (value_98)
        model_hash = get_model_hash_by_handle(&wide_9);
    else
        model_hash = 0;
    catalog_entry_name = data_265828;
    to_option_index = 0;
    value_73 = 0;
    while (model_hash && to_option_index <= 0x9BB && !*catalog_entry_name) {
        if (AT(uint64, local_player_slot_table, value_73) == model_hash)
            catalog_entry_name = get_catalog_entry_name(to_option_index);
        ++to_option_index;
        value_73 += 12;
    }
    entity_13 = vector_37.m128_u64[0];
    pointer_5 = &data_2668f0;
    for (ii = 0; model_hash && ii <= 0x146; ++ii) {
        if (*catalog_entry_name)
            goto LABEL_444;
        if (*pointer_5 == model_hash)
            catalog_entry_name = (char *)&data_26eb50 + *((uint16 *)pointer_5 + 7);
        pointer_5 += 2;
    }
    if (model_hash) {
    LABEL_444:
        if (*(uint8 *)(vector_37.m128_u64[0] + 48) == 3 && !*catalog_entry_name) {
            ped_gender_letter = get_ped_gender_letter(*(uint64 *)(vector_37.m128_u64[0] + 32));
            text = "(F)";
            if (!ped_gender_letter)
                text = catalog_entry_name;
            catalog_entry_name = "(M)";
            if (ped_gender_letter != 77)
                catalog_entry_name = (char *)text;
        }
        goto LABEL_458;
    }
    if (value_98) {
    LABEL_458:
        value_74 = AT(uint8, entity_13, 48);
        text_2 = "Object";
        text_3 = "Vehicle";
        if (value_74 == 3)
            text_2 = "Ped";
        if (value_74 != 2)
            text_3 = (char *)text_2;
        entity_health = call_native_int(NATIVE_GET_ENTITY_HEALTH, &wide_9, 2, 0, 0, 0);
        is_entity_type_state_three_2 = is_entity_type_state_three(vector_37.m128_i64[0]);
        amount_33 = sqrtf(vector_36.m128_f32[0]);
        text_4 = " (mission)";
        LOW32(value_88) = entity_health;
        entity_13 = vector_37.m128_u64[0];
        current_weapon_target_name_text = (int64)&weapon_target_name_text;
        if (!is_entity_type_state_three_2)
            text_4 = data_265828;
        format_string_2 = (uint8 *)format_string((int64)&weapon_target_info_text, (int64)&weapon_target_name_text,
                                                 "%s %s~n~model %x~n~health %d%s~n~%d m", text_3, catalog_entry_name, model_hash, value_88,
                                                 text_4, (int)amount_33);
        goto LABEL_465;
    }
    amount_34 = sqrtf(vector_36.m128_f32[0]);
    text_10 = "Nothing in 300 m";
    current_weapon_target_name_text = (int64)&weapon_target_name_text;
    if (vector_33.m128_i32[0])
        text_10 = "Map~n~%d m";
    format_string_2 = (uint8 *)format_string(&weapon_target_info_text, &weapon_target_name_text, text_10, (uint32)(int)amount_34);
LABEL_465:
    value_62 = value_97;
    *format_string_2 = 0;
    set_game_text_translated(&weapon_target_info_text);
LABEL_466:
    if (value_62 == 6 && vector_33.m128_i32[0] && !is_ped_shooting_4 && vector_36.m128_f32[0] > 25.0 && vector_36.m128_f32[0] < 3600.0) {
        LOW8(game_global_pointer) = 60;
        current_weapon_shared_state_16 = weapon_shared_state;
        if (!is_frame_rate_high)
            value_61 = 60;
        AT(uint32, weapon_shared_state, 12) = value_61;
        AT(uint64, current_weapon_shared_state_16, 160) = v_subps((Vec128) * (uint64 *)&buffer_4[0], (Vec128)value_95).m128_u64[0];
        AT(float, current_weapon_shared_state_16, 168) = *((float *)buffer_4 + 2) + 0.2;
        goto LABEL_474;
    }
    if (value_62 == 7 && value_98) {
        if (!(uint32)is_entity_vehicle(entity_13) || is_entity_type_state_three(entity_13))
            goto LABEL_499;
        current_weapon_target_name_text = (int64)buffer_5;
        game_global_pointer_2 = read_game_global_pointer(GAME_EB69488);
        get_entity_coords_2d(entity_13, (float *)buffer_5);
        value_75 = 0;
        value_76 = 0;
        if (game_global_pointer_2) {
            value_76 = 4096;
            if (AT(uint32, game_global_pointer_2, 12) < 0x1000u)
                value_76 = AT(uint32, game_global_pointer_2, 12);
        }
        LOW32(game_global_pointer_3) = *(uint32 *)&buffer_5[4];
        vector_38.m128_i32[0] = *(uint32 *)buffer_5;
        while (1) {
            if (value_76 == value_75) {
                entity_13 = vector_37.m128_u64[0];
                value_62 = 7;
                goto LABEL_499;
            }
            held_special_weapon = get_held_special_weapon(value_75);
            if (held_special_weapon) {
                if ((float)((float)((float)(AT(float, held_special_weapon, 208) - vector_38.m128_f32[0]) *
                                    (float)(AT(float, held_special_weapon, 208) - vector_38.m128_f32[0])) +
                            (float)((float)(AT(float, held_special_weapon, 212) - *(float *)&game_global_pointer_3) *
                                    (float)(AT(float, held_special_weapon, 212) - *(float *)&game_global_pointer_3))) < 25.0)
                    break;
            }
            ++value_75;
        }
        value_60 = value_75 < value_76;
        entity_13 = vector_37.m128_u64[0];
        value_62 = 7;
        if (value_60) {
            text_5 = translate_text("Paint gun: personal vehicles are skipped (their paint is saved)");
            set_game_text_translated(text_5);
            text_6 = translate_text("Paint gun: personal vehicles are skipped (their paint is saved)");
            show_refusal_message(text_6);
        } else {
        LABEL_499:
            if ((uint32)is_entity_vehicle(entity_13) && !is_entity_type_state_three(entity_13)) {
                value_78 = value_62;
                value_79 = 0;
                closest_paint_token = 0;
                *(uint32 *)buffer_5 = 0;
                while (1) {
                    current_weapon_target_name_text = (int64)buffer_5;
                    recipe_token_entry = find_recipe_token_entry(-38467381, (uint32 *)buffer_5);
                    if (!recipe_token_entry)
                        break;
                    recipe_token_entry_2 = recipe_token_entry;
                    if ((uint32)get_token_paint_data(recipe_token_entry)) {
                        if (!(uint32)get_random_below_1049e0(++value_79))
                            closest_paint_token = AT(uint32, recipe_token_entry_2, 28);
                    }
                }
                if (closest_paint_token) {
                    current_weapon_target_name_text = closest_paint_token;
                    apply_vehicle_recipe_token(&wide_9, closest_paint_token, 0, 2);
                    play_ui_sound(3);
                }
                entity_13 = vector_37.m128_u64[0];
                value_62 = value_78;
            }
        }
    }
    if (value_62 == 8 && value_98) {
        LOW32(game_global_pointer) = is_entity_vehicle(entity_13);
        if ((uint32)game_global_pointer) {
            LOW32(game_global_pointer) = is_known_vehicle_model(entity_13);
            if (!(uint32)game_global_pointer) {
                LOW32(game_global_pointer) = is_entity_type_state_three(entity_13);
                if (!(uint32)game_global_pointer) {
                    *(uint128 *)buffer_5 = wide_9;
                    *(uint64 *)&buffer_5[16] = 1;
                    call_native_no_result_buffer(NATIVE_SET_VEHICLE_DOORS_LOCKED, buffer_5, 3);
                    current_weapon_target_name_text = 1;
                    LOW8(game_global_pointer) = set_vehicle_doors_or_parts(&wide_9, 1);
                }
            }
        }
        goto LABEL_474;
    }
    if (value_62 == 9 && value_98) {
        LOW32(game_global_pointer) = is_entity_type_state_three(entity_13);
        if ((uint32)game_global_pointer)
            goto LABEL_474;
        LOW32(game_global_pointer) = get_story_character_kind(entity_13);
        if ((uint32)game_global_pointer)
            goto LABEL_474;
        *(uint64 *)&wide_8 = 0x3F80000000000000LL;
        get_player_facing_direction(&wide_8);
        vector_25.m128_i32[0] = 1082130432;
        vector_25.m128_i32[1] = 1082130432;
        vector_25.m128_i32[2] = 1082130432;
        vector_25.m128_i32[3] = 1082130432;
        *(uint64 *)buffer_5 = v_fmadd213ps(vector_25, (Vec128)(uint64)wide_8, (Vec128)value_94).m128_u64[0];
        *(float *)&buffer_5[8] = amount_43 + -0.89999998;
        value_80 = AT(uint8, value_98, 48);
        if (value_80 == 3) {
            if (!(uint32)is_ped_safe_to_use(entity_13) ||
                (current_weapon_target_name_text = (int64)&model_hash_7, (uint32)is_ped_free_to_target(entity_13, &model_hash_7))) {
                value_80 = AT(uint8, value_98, 48);
                goto LABEL_523;
            }
            text_13 = "Duplicate: the last copy is still loading";
            if (!guard_spawn_state)
                text_13 = "Duplicate: the copy appears next to you";
            text_14 = translate_text(text_13);
            set_game_text_translated(text_14);
            current_weapon_target_name_text = 0;
            start_protection_detail_spawn(&wide_9, 0, 1);
        } else {
        LABEL_523:
            if (value_80 == 4) {
                model_hash_3 = get_model_hash_by_handle(&wide_9);
                if (!(uint32)can_control_entity(entity_13) || game_7DBE80(AT(uint32, entity_13, 156)) ||
                    !(uint32)find_item_table_index(model_hash_3) || !has_two_free_effect_slots() ||
                    (text_22 = translate_text("copy"), current_weapon_target_name_text = (int64)buffer_5,
                     !(uint32)queue_object_spawn(model_hash_3, buffer_5, 0, 0, text_22))) {
                    text_11 = "Duplicate: this prop cannot be copied";
                    if (!has_two_free_effect_slots())
                        text_11 = "Spawn queue full";
                    text_12 = translate_text(text_11);
                    show_refusal_message(text_12);
                }
            } else if (value_80 == 2 && !is_known_vehicle_model(entity_13)) {
                model_hash_2 = get_model_hash_by_handle(&wide_9);
                value_81 = -1;
                pointer_6 = &data_2668f0;
                for (jj = 0; jj != 327; ++jj) {
                    if (*pointer_6 == model_hash_2)
                        value_81 = jj;
                    pointer_6 += 2;
                }
                if (AT(uint32, weapon_shared_state, 96) || forced_weapon_hash || ped_model_picker_choice >= 0) {
                    text_15 = translate_text("Duplicate: a car is still spawning");
                    set_game_text_translated(text_15);
                    text_16 = translate_text("Duplicate: a car is still spawning");
                    show_refusal_message(text_16);
                } else {
                    AT(uint32, weapon_shared_state, 40) = held_weapon_hash_seen;
                    held_weapon_hash_seen = 0;
                    text_23 = translate_text("Duplicate: the copy appears in front of you");
                    set_game_text_translated(text_23);
                    current_weapon_shared_state_19 = weapon_shared_state;
                    AT(uint128, weapon_shared_state, 600) = current_vehicle_handle;
                    AT(uint32, current_weapon_shared_state_19, 96) = menu_frame_counter | 1;
                    if (value_81 < 0)
                        forced_weapon_hash = model_hash_2;
                    else
                        ped_model_picker_choice = value_81;
                }
                entity_13 = vector_37.m128_u64[0];
            }
        }
        value_62 = 9;
    }
    if (value_62 != 10) {
        LOW8(game_global_pointer) = vector_33.m128_i32[0] == 0;
        if (vector_33.m128_i32[0] == 0 || value_62 != 12)
            goto LABEL_474;
        current_weapon_shared_state_17 = weapon_shared_state;
        if (AT(uint32, weapon_shared_state, 20) == 1) {
            if (value_98) {
                text_17 = "Tether: this target cannot be tied";
                if (wide_9 != AT(uint128, weapon_shared_state, 216)) {
                    current_weapon_target_name_text = (int64)&wide_9;
                    if ((uint32)is_entity_valid_gun_target(entity_13, &wide_9, entity_15, is_ped_shooting_4, 0)) {
                        current_weapon_target_name_text = (int64)&model_hash_7;
                        if (!(uint32)is_ped_free_to_target(entity_13, &model_hash_7)) {
                            current_weapon_shared_state_18 = weapon_shared_state;
                            AT(uint128, weapon_shared_state, 232) = wide_9;
                            AT(uint32, current_weapon_shared_state_18, 20) = 2;
                            play_ui_sound(3);
                            text_18 = "Tether: tied (red line). The next shot sets a new anchor";
                        LABEL_597:
                            text_20 = translate_text(text_18);
                            LOW8(game_global_pointer) = set_game_text_translated(text_20);
                            goto LABEL_474;
                        }
                    }
                }
            } else {
                text_17 = "Tether: nothing to tie there";
            }
            text_21 = (char *)text_17;
            goto LABEL_601;
        }
        value_86 = value_98;
        value_87 = wide_9;
        if (!value_98)
            value_87 = 0;
        AT(uint64, weapon_shared_state, 216) = value_87;
        if (value_86)
            value_86 = *((uint64 *)&wide_9 + 1);
        AT(uint64, current_weapon_shared_state_17, 224) = value_86;
        AT(uint32, current_weapon_shared_state_17, 20) = 1;
        AT(uint64, current_weapon_shared_state_17, 172) = *(uint64 *)&buffer_4[0];
        AT(uint32, current_weapon_shared_state_17, 180) = DWORD2(buffer_4[0]);
        play_ui_sound(3);
        text_18 = "Tether: anchor set. Now shoot a car, a ped on foot or a loose prop";
        goto LABEL_597;
    }
    if (weapon_tint_choice <= 0 || weapon_tint_choice > 49)
        random_below_2 = get_random_below_1049e0(0x31u);
    else
        random_below_2 = weapon_tint_choice - 1;
    vector_26.m128_i32[0] = 0x40000000;
    vector_26.m128_i32[1] = 0x40000000;
    vector_26.m128_i32[2] = 0x40000000;
    vector_26.m128_i32[3] = 0x40000000;
    vector_27.m128_i32[0] = 1108082688;
    vector_27.m128_i32[1] = 1108082688;
    vector_27.m128_i32[2] = 1108082688;
    vector_27.m128_i32[3] = 1108082688;
    *(uint64 *)&wide_8 = v_mulps((Vec128)value_95, vector_27).m128_u64[0];
    *(uint64 *)buffer_5 = v_fmadd213ps(vector_26, (Vec128)value_95, vector_29).m128_u64[0];
    *(float *)&buffer_5[8] = (float)(amount_44 * 2.0) + amount_42;
    *((float *)&wide_8 + 2) = (float)(amount_44 * 35.0) + 2.0;
    if (!has_two_free_effect_slots() ||
        (current_weapon_target_name_text = (int64)buffer_5,
         !(uint32)queue_object_spawn(*((uint64 *)&data_279520 + 2 * random_below_2), (int64)buffer_5, (int64)&wide_8, 0,
                                     &data_2792d0[*((uint16 *)&data_279520 + 8 * random_below_2 + 4)]))) {
        if (has_two_free_effect_slots()) {
            text_19 = 0;
        LABEL_602:
            LOW8(game_global_pointer) = show_refusal_message(text_19);
            goto LABEL_474;
        }
        text_21 = "Spawn queue full";
    LABEL_601:
        text_19 = translate_text(text_21);
        goto LABEL_602;
    }
    game_global_pointer = weapon_shared_state;
    current_weapon_target_name_text = (int64)&spooner_slot_cursor;
    value_85 = AT(uint32, weapon_shared_state, 36);
    if (value_85)
        current_weapon_target_name_text = weapon_shared_state + 152;
    current_weapon_shared_state_6 = *(uint32 *)current_weapon_target_name_text;
    AT(uint32, weapon_shared_state, 152) = current_weapon_shared_state_6;
    AT(uint32, game_global_pointer, 36) = value_85 + 1;
    AT(uint32, game_global_pointer, 156) = menu_frame_counter | 1;
LABEL_474:
    if ((uint8)value_93) {
        if (chosen_bullet_type > 0 && chosen_bullet_type <= 5) {
            if (chosen_bullet_type) {
                LOW8(current_weapon_shared_state_6) = vector_36.m128_f32[0] <= 100.0;
                if (chosen_bullet_type > 2 ||
                    (LOW8(current_weapon_shared_state_6) = (is_ped_shooting_4 != 0) | current_weapon_shared_state_6,
                     !(uint8)current_weapon_shared_state_6)) {
                    weapon_allowed_4 = weapons_data_27d9f0[chosen_bullet_type];
                    if (game_1ED7BE0(weapon_allowed_4, current_weapon_target_name_text, current_weapon_shared_state_6)) {
                        current_weapon_target_name_text = (int64)&value_91;
                        shoot_bullet_between_points(&model_hash_7, (int64 *)&value_91, (int64 *)&model_hash_6, weapon_allowed_4, 0x1Eu);
                    } else {
                        text_7 = translate_text("Weapon not loaded yet");
                        show_refusal_message(text_7);
                    }
                }
            }
        }
        if (weapons_int_2eb2a4) {
            LOW8(current_weapon_shared_state_6) = vector_36.m128_f32[0] <= 100.0;
            if (vector_36.m128_f32[0] > 100.0 && is_ped_shooting_4 == 0 && AT(uint32, weapon_shared_state, 16) == 0) {
                if (!game_1ED7BE0(535772349, current_weapon_target_name_text, current_weapon_shared_state_6) || chosen_bullet_type ||
                    weapons_int_2eb288 ||
                    (vehicle_ped_is_2 = get_vehicle_ped_is_in(&model_hash_7), (get_weapon_type_flags(vehicle_ped_is_2) & 0x17) != 0)) {
                    if (game_1ED7BE0(535772349, current_weapon_target_name_text, value_82)) {
                        if (chosen_bullet_type) {
                            text_8 = "Turn off Bullet type and Airstrike first";
                        } else {
                            text_8 = "Turn off Bullet type and Airstrike first";
                            if (!weapons_int_2eb288)
                                text_8 = "Hold a plain gun";
                        }
                    } else {
                        text_8 = "Rocket not loaded yet";
                    }
                    text_9 = translate_text(text_8);
                    show_refusal_message(text_9);
                } else {
                    value_83 = weapon_shared_state + 104;
                    memset((Vec256 *)(weapon_shared_state + 104), 0, 0x20u);
                    find_next_chain_target(entity_15, (float *)&value_94, value_83, 1);
                    current_weapon_target_name_text = (int64)&value_91;
                    shoot_bullet_between_points(&model_hash_7, (int64 *)&value_91, (int64 *)&model_hash_6, 0x1FEF3CBDu, 0x64u);
                    current_weapon_shared_state_6 = weapon_shared_state;
                    value_84 = 600;
                    if (!is_frame_rate_high)
                        value_84 = 300;
                    AT(uint32, weapon_shared_state, 16) = value_84;
                    AT(uint128, current_weapon_shared_state_6, 200) = 0u;
                }
            }
        }
        LOW8(game_global_pointer) = weapons_int_2eb288;
        if (vector_33.m128_i32[0]) {
            if (weapons_int_2eb288) {
                if (vector_36.m128_f32[0] > 100.0) {
                    LOW8(game_global_pointer) = weapon_shared_state;
                    if (!AT(uint32, weapon_shared_state, 140)) {
                        vector_38 = (Vec128) * (uint64 *)&buffer_4[0];
                        *(uint64 *)buffer_5 = *(uint64 *)&buffer_4[0];
                        LOW32(is_ped_shooting_4) = DWORD2(buffer_4[0]);
                        *(float *)&buffer_5[8] = *((float *)buffer_4 + 2) + 40.0;
                        if (game_1ED7BE0(535772349, current_weapon_target_name_text, current_weapon_shared_state_6))
                            shoot_bullet_between_points(&model_hash_7, (int64 *)buffer_5, (int64 *)buffer_4, 0x1FEF3CBDu, 0x64u);
                        is_ped_shooting_3 = (uint32)is_ped_shooting_4;
                        game_global_pointer = weapon_shared_state;
                        AT(uint64, weapon_shared_state, 184) = vector_38.m128_u64[0];
                        AT(uint32, game_global_pointer, 192) = is_ped_shooting_3;
                        AT(uint32, game_global_pointer, 140) = menu_frame_counter | 1;
                    }
                }
            }
        }
    }
    return game_global_pointer;
}

extern Vec256 ymmword_2F4BB0;

// Releases the held entity, restoring its state.
int64 release_gun_held_entity(void) {
    int64 result;

    result = delete_gun_attached_object();
    if ((uint32)gun_effect_state_words) {
        result = get_entity_from_handle(&ymmword_2F4BB0.m256_f32[4]);
        if (result)
            result = call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)&ymmword_2F4BB0.m256_f32[4], 3, 1, 0, 0);
    }
    if (gun_effect_stage == 4)
        gun_effect_stage = 0;
    *(uint128 *)&ymmword_2F4BB0.m256_f32[4] = 0u;
    gun_effect_kind = 0;
    gun_effect_state_words = 0;
    return result;
}

// Removes and deletes the object attached by the gun mode.
int64 delete_gun_attached_object(void) {
    if (get_entity_from_handle(&gun_held_entities))
        call_native_int(NATIVE_DETACH_ENTITY, (int128 *)&gun_held_entities, 4, 1, 1, 0);
    remove_from_spawned_list(&gun_held_entities);
    return delete_tracked_entity(&gun_held_entities, 4u);
}

// Ends an active effect, restores the held entity and shows a message.
int64 cancel_weapon_effect_state(int64 text) {
    int current_is_weapon_effect_object_on;
    int64 entity;

    current_is_weapon_effect_object_on = is_weapon_effect_object_on;
    if ((uint32)(is_weapon_effect_object_on - 1) <= 1) {
        game_2EEE7D0(&weapon_effect_model_request);
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, -1171422140);
        current_is_weapon_effect_object_on = is_weapon_effect_object_on;
    }
    if (current_is_weapon_effect_object_on == 3) {
        entity = get_entity_from_handle(&weapon_effect_target);
        if ((uint32)is_entity_vehicle(entity))
            call_native_int(NATIVE_SET_VEHICLE_FORWARD_SPEED, &weapon_effect_target, 4, 0, 0, 0);
    }
    delete_spawned_entity(&weapon_effect_entity);
    is_weapon_effect_object_on = 0;
    if (text)
        return show_refusal_message((void *)text);
    else
        return play_ui_sound(3);
}

// Draws the effect for a type 4 object using the beam drawing callback.
int64 draw_beam_weapon_effect(int64 arg_1) {
    int64 result;
    uint8 buffer_1[28];

    if (AT(uint8, beam_weapon_data, 48) == 4) {
        unpack_packed_position(beam_weapon_data + 112, buffer_1);
        return draw_effect_at_object(arg_1, buffer_1, draw_weapon_beam_geometry, AS(vec_f4, 0.28));
    }
    return result;
}

// Builds the glowing beam and impact geometry for the weapon effect.
int64 draw_weapon_beam_geometry(int64 arg_1, int64 arg_2) {
    float amount_1, amount_2, flicker_factor, amount_3;
    int64 i, j, result;
    bool value_1;
    float buffer_1[3];
    uint32 buffer_2[3];
    float buffer_3[3];
    float buffer_4[3];

    amount_1 = *(float *)&weapons_int_2f52b0;
    for (i = 0; i != 3; ++i) {
        buffer_3[i] = *(float *)(arg_1 + 20 + i * 4);
        *(float *)&buffer_2[i] = *(float *)((char *)&beam_weapon_data + i * 4 + 20) - *(float *)(arg_2 + i * 4);
        buffer_1[i] = amount_1 * *(float *)(i * 4 + GAME_DC26980);
    }
    amount_2 = *(float *)&beam_weapon_length;
    if (beam_weapon_color_value)
        clip_length_at_plane(buffer_3, GAME_DC26980, buffer_2, &weapons_data_2f52a0, AS(vec_f4, *(float *)&beam_weapon_length));
    for (j = 0; j != 3; ++j)
        buffer_4[j] = (float)(amount_2 * *(float *)(4 * j + GAME_DC26980)) + buffer_3[j];
    value_1 = AT(uint32, arg_1, 16) == 0;
    amount_3 = amount_2;
    draw_glow_line(arg_1, buffer_1, &beam_weapon_line_style, weapons_data_243960[value_1], data_243c90[value_1]);
    draw_beam_between_points(arg_1, buffer_1, buffer_4, beam_weapon_color_value, &beam_weapon_line_style);
    if (beam_weapon_color_value) {
        amount_3 = (float)((float)(amount_3 * 0.02) + 1.0) * 0.44999999;
        flicker_factor = get_flicker_factor(0);
        return draw_beam_impact(arg_1, buffer_4, &weapons_data_2f52a0, &beam_weapon_line_style, amount_3, flicker_factor);
    }
    return result;
}

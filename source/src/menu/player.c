// ============================================================================
//  Player
//  Options for the player: character swapping, size, wanted level, protection
//  and wounds.
//
//  In this file:
//    Player Info                                  7
//    Character Swapping                           21
//    Size Changing                                4
//    Protection And Stats                         12
//    Wanted Level                                 11
//    Wounds And Damage                            6
//    Ped Options                                  7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Player Info
// ============================================================================

// Gets the handle of the player's ped.
int64 get_player_ped(uint64 *job_entity) {
    int64 value_1, value_2;
    uint64 buffer_1[6];

    memset(buffer_1, 0, 32);
    call_native_with_result(NATIVE_PLAYER_PED_ID, 0, 0, (char *)buffer_1);
    value_1 = buffer_1[0];
    *job_entity = buffer_1[0];
    value_2 = buffer_1[1];
    job_entity[1] = buffer_1[1];
    return value_1 | value_2;
}

// Gets the player's ped and its coordinates.
int64 get_player_position(int128 *model_hash, int64 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1;
    uint64 buffer_1[4];

    if (!get_player_ped(model_hash))
        return 0;
    wide_2 = *model_hash;
    value_1 = 1;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_ENTITY_COORDS, &wide_2, 3u, buffer_1);
    wide_1 = LOW32(buffer_1[1]);
    *(uint64 *)arg_1 = buffer_1[0];
    AT(uint32, arg_1, 8) = wide_1;
    return 1;
}

// Returns the player's forward direction on the ground.
int64 get_player_facing_direction(uint64 *pointer_1) {
    int64 game_global_pointer, result;
    Vec128 vector_1, vector_2;
    float amount_1;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    result = 0;
    if (game_global_pointer) {
        vector_1 = (Vec128)AT(uint64, game_global_pointer, 80);
        amount_1 = sqrtf((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + AS_FLOAT(v_mulps(vector_1, vector_1).m128_i32[1]));
        vector_2.m128_f32[0] = amount_1;
        if (amount_1 >= 0.0099999998) {
            vector_2.m128_f32[1] = amount_1;
            vector_2.m128_f32[2] = amount_1;
            vector_2.m128_f32[3] = amount_1;
            *pointer_1 = v_divps(vector_1, vector_2).m128_u64[0];
            return 1;
        }
    }
    return result;
}

// Checks the player's speed is near zero and a second state native is false.
int64 is_player_standing_still() {
    uint32 value_1;
    float model_hash, amount_1, amount_2;

    value_1 = 0;
    call_native_vector_result(NATIVE_GET_ENTITY_SPEED_VECTOR, &resized_player_handle, 0, &model_hash);
    if ((float)((float)(amount_2 * amount_2) + (float)((float)(model_hash * model_hash) + (float)(amount_1 * amount_1))) < 0.0099999998)
        return (call_native_int(NATIVE_IS_ENTITY_IN_AIR, &resized_player_handle, 2, 0, 0, 0) & 1) == 0;
    return value_1;
}

// Returns the player ped only when it is a normal human type and not an animal.
int64 get_player_if_human(int64 arg_1) {
    int64 entity, entity_2, value_1, result;

    entity = get_entity_from_handle((uint64 *)arg_1);
    entity_2 = entity;
    if (entity)
        value_1 = AT(uint64, entity, 32);
    else
        value_1 = 0;
    if (!(uint32)is_valid_pointer(value_1) || (int)get_protagonist_index(value_1) >= 0)
        return 0;
    result = 0;
    if (AT(uint32, value_1, 612) == -156825994)
        return entity_2;
    return result;
}

// Returns the player or other tracked ped only when it is an animal.
int64 get_player_animal_ped() {
    int64 entity, value_1, entity_2, value_2, entity_3;
    int protagonist_index;
    Vec256 vector_1;

    memset(&vector_1, 0, sizeof(vector_1));
    entity = get_entity_from_handle(&new_player_ped_handle);
    if (!entity || (value_1 = AT(uint64, entity, 32), entity_2 = entity, (int)get_protagonist_index(value_1) < 0)) {
        value_2 = 0;
        call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &vector_1);
        entity_3 = get_entity_from_handle(&vector_1);
        if (!entity_3)
            return value_2;
        value_1 = AT(uint64, entity_3, 32);
        entity_2 = entity_3;
    }
    protagonist_index = get_protagonist_index(value_1);
    value_2 = 0;
    if (protagonist_index >= 0)
        return entity_2;
    return value_2;
}

// Checks the player ped's model class against one hash.
int64 is_player_model_human(void) {
    int64 game_global_pointer, value_2;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    value_1 = 0;
    if ((uint32)is_valid_pointer(game_global_pointer))
        value_2 = AT(uint64, game_global_pointer, 32);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2))
        return AT(uint32, value_2, 612) == -156825994;
    return value_1;
}

// ============================================================================
//  Character Swapping
// ============================================================================

// Swaps Jason and Lucia by changing body info and clothes without a reload.
char soft_swap_character(uint64 *pointer_1) {
    int64 current_swap_outfit_table, value_1, value_3, value_4, value_5, current_swap_outfit_table_2, value_8, value_9, entity, entity_2,
        entity_3, value_12, value_14, entity_4;
    int64 value_15, value_16, ready_outfit_list, ready_outfit_list_2, value_18, entity_5, ready_outfit_list_3, value_20, value_22, value_23,
        value_24, value_25, value_27, value_28;
    int64 current_swap_slot_table, entity_6, value_31, value_36;
    uint32 value_2, value_17, value_19, value_30, compare_worn_items_2, value_32, value_33, value_34, value_35;
    double amount_1;
    int64 value_6;
    uint64 value_7;
    int item_table_index, value_10, value_11, value_13, value_21, value_26;
    bool value_29;
    int128 wide_1, wide_2, wide_3;
    uint64 *pointer_2;
    uint32 *pointer_3;
    int64 *pointer_4;
    int *current_applied_swap_models;
    int *item_table_value;
    int *item_table_value_2;
    int *current_soft_swap_reload_stage;
    const char *text;
    const char *text_2;
    int128 *pointer_5;
    uint32 *pointer_6;
    uint32 *ready_outfit_list_4;
    const char *text_3;
    char *text_4;
    uint64 buffer_1[2];
    uint64 *pointer_7;
    int128 *pointer_8;
    int128 *pointer_9;
    int64 *pointer_10;
    int *current_applied_swap_models_2;

    // Never set in the original either: leftovers of the registers.
    value_24 = 0;
    value_25 = 0;
    current_swap_outfit_table = (int64)&wide_3 + 8;
    pointer_2 = pointer_1 + 1;
    pointer_9 = (int128 *)pointer_1;
    pointer_3 = &player_data_2d1840;
    pointer_4 = (int64 *)&player_data_2df8b0;
    current_applied_swap_models = &applied_swap_models;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    wide_3 = 0u;
    amount_1 = 0.0;
    pointer_7 = pointer_2;
    wide_1 = 0u;
    wide_2 = 0u;
    while (value_1 != 1088) {
        if (!*(pointer_3 - 36))
            goto LABEL_40;
        LOW32(current_swap_outfit_table) = *(pointer_3 - 14);
        if ((game_blocking_state_flags & 5) != 0) {
            if (!(uint32)current_swap_outfit_table) {
                *(pointer_3 - 35) = 0;
                *(pointer_3 - 20) = 0;
                *(pointer_3 - 16) = 0;
                *(pointer_3 - 12) = 0;
                current_applied_swap_models_2 = current_applied_swap_models;
                value_4 = value_1;
                value_5 = value_3;
                clear_swap_record(value_2);
                merge_swap_outfit_lists(value_2, 0);
                current_applied_swap_models = current_applied_swap_models_2;
                LOW32(current_swap_outfit_table) = *(pointer_3 - 14);
                value_3 = value_5;
                value_1 = value_4;
            }
            if ((game_blocking_state_flags & 4) != 0 && (current_swap_outfit_table & 4) == 0) {
                LOW32(value_6) = 0;
                if (!is_character_swap_paused)
                    value_6 = AT(uint32, swap_slot_table, value_3) != 0;
                *(pointer_3 - 13) = value_6;
            }
            *(pointer_3 - 14) = game_blocking_state_flags & 5 | current_swap_outfit_table;
            LOW8(current_swap_outfit_table) = menu_frame_counter;
            current_swap_outfit_table_2 = swap_outfit_table;
            *(pointer_3 - 18) = menu_frame_counter;
            AT(uint32, current_swap_outfit_table_2, value_1) = 0;
        } else if ((uint32)current_swap_outfit_table) {
            if (*(pointer_3 - 13) && *(pointer_3 - 35))
                *(pointer_3 - 13) = 2;
            if (!AT(uint32, swap_slot_table, value_3)) {
                *(pointer_3 - 35) = 0;
                *(pointer_3 - 20) = 0;
            }
            *(pointer_3 - 14) = 0;
            LOW8(current_swap_outfit_table) = menu_frame_counter;
            *(pointer_3 - 18) = menu_frame_counter;
        }
        if (!pointer_9)
            goto LABEL_40;
        current_applied_swap_models_2 = current_applied_swap_models;
        value_7 = *((uint64 *)pointer_3 - 17);
        value_36 = value_3;
        pointer_10 = pointer_4;
        item_table_value = (int *)find_item_table_value(value_7);
        item_table_value_2 = item_table_value;
        if (item_table_value) {
            item_table_index = *(pointer_3 - 25);
            if (*item_table_value != item_table_index) {
                if (get_table_object_by_index(item_table_index, 1))
                    *item_table_value_2 = *(pointer_3 - 25);
            }
        }
        value_8 = *((uint64 *)pointer_3 - 17);
        value_9 = *((uint64 *)pointer_3 - 3);
        if (AT(uint64, value_9, 96) != value_8)
            AT(uint64, value_9, 96) = value_8;
        apply_saved_body_values(value_2, saved_body_slot);
        if (*((uint64 *)pointer_3 - 15) != *(uint64 *)pointer_9 ||
            (current_soft_swap_reload_stage = &soft_swap_stage, *((uint64 *)pointer_3 - 14) != *pointer_7))
            current_soft_swap_reload_stage = &soft_swap_reload_stage;
        value_10 = *current_soft_swap_reload_stage;
        pointer_4 = pointer_10;
        current_applied_swap_models = current_applied_swap_models_2;
        value_3 = value_36;
        if (is_character_swap_paused || menu_command_code ||
            !*(pointer_3 - 14) && (uint32)(menu_frame_counter - *(pointer_3 - 18)) > 0x12C ||
            (value_11 = *(pointer_3 - 12)) != 0 && value_10 && value_10 != value_11)
            *(uint64 *)(pointer_3 - 13) = 0;
        if (is_model_change_locked || is_redress_pending || pending_character_choice || (uint32)outfit_apply_stage ||
            pending_outfit_item != 0) {
            *(uint64 *)(pointer_3 - 13) = 0;
        LABEL_39:
            LOW8(current_swap_outfit_table) = swap_outfit_table;
            AT(uint32, swap_outfit_table, value_1) = 0;
            goto LABEL_40;
        }
        entity = get_entity_from_handle(pointer_9);
        if (*(pointer_3 - 21)) {
            pointer_4 = pointer_10;
            current_applied_swap_models = current_applied_swap_models_2;
            value_3 = value_36;
            if ((int)*(pointer_3 - 35) <= 2 && *(pointer_3 - 7) <= 0xCu && !*(pointer_3 - 14) &&
                (uint32)(menu_frame_counter - *(pointer_3 - 18)) >= 0x12D && (uint32)(menu_frame_counter - *(pointer_3 - 23)) >= 0x5B &&
                entity != 0 && AT(uint64, entity, 32) == *((uint64 *)pointer_3 - 3)) {
                LOW32(current_swap_outfit_table) = get_ped_head_item(entity);
                value_3 = value_36;
                current_applied_swap_models = current_applied_swap_models_2;
                pointer_4 = pointer_10;
                LOW8(current_swap_outfit_table) = (uint32)current_swap_outfit_table == *(pointer_3 - 21);
                goto LABEL_57;
            }
        } else {
            pointer_4 = pointer_10;
            current_applied_swap_models = current_applied_swap_models_2;
            value_3 = value_36;
        }
        LOW8(current_swap_outfit_table) = 0;
    LABEL_57:
        if ((uint32)(menu_frame_counter - *(pointer_3 - 24)) > 0x2C || (uint8)current_swap_outfit_table) {
            *(pointer_3 - 24) = menu_frame_counter;
            buffer_1[0] = *((uint64 *)pointer_3 - 16);
            buffer_1[1] = 0;
            call_native_guarded(NATIVE_REQUEST_MODEL, buffer_1, 2u, &wide_1);
            if (!*(pointer_3 - 14))
                merge_swap_outfit_lists(value_2, 1);
            entity_2 = get_entity_from_handle(pointer_9);
            entity_3 = entity_2;
            if (entity_2)
                value_12 = AT(uint64, entity_2, 32);
            else
                value_12 = 0;
            pointer_4 = pointer_10;
            current_applied_swap_models = current_applied_swap_models_2;
            value_3 = value_36;
            if (value_12 != *pointer_10) {
                *pointer_10 = value_12;
                if (value_12) {
                    text = "Jason";
                    text_2 = "the swap's";
                    if (!value_1)
                        text = "Lucia";
                    if (value_12 != *((uint64 *)pointer_3 - 3))
                        text_2 = "NOT the swap's";
                    entity_6 = entity_2;
                    if (item_table_value_2)
                        value_13 = *item_table_value_2;
                    else
                        value_13 = 0;
                    value_14 = value_12;
                    write_log_line("soft swap %s: player body info %x is %s, protagonist map value %x (swap's %x)", text, value_12, text_2,
                                   value_13, *(pointer_3 - 25));
                    pointer_4 = pointer_10;
                    current_applied_swap_models = current_applied_swap_models_2;
                    value_3 = value_36;
                    entity_3 = entity_6;
                    value_12 = value_14;
                }
            }
            if (value_12 == *((uint64 *)pointer_3 - 3)) {
                current_swap_outfit_table = (int64)pointer_7;
                pointer_5 = pointer_9;
                if (!entity_3)
                    goto LABEL_39;
            } else {
                if (!(uint64)wide_3) {
                    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, &wide_1);
                    amount_1 = *(double *)&wide_1;
                    wide_3 = wide_1;
                }
                entity_4 = get_entity_from_handle(&wide_3);
                pointer_4 = pointer_10;
                current_applied_swap_models = current_applied_swap_models_2;
                value_3 = value_36;
                if (!entity_4)
                    goto LABEL_39;
                entity_3 = entity_4;
                value_15 = AT(uint64, entity_4, 32);
                current_swap_outfit_table = (int64)&wide_3 + 8;
                pointer_5 = &wide_3;
                if (value_15 != *((uint64 *)pointer_3 - 3))
                    goto LABEL_39;
            }
            if (!*current_applied_swap_models)
                goto LABEL_39;
            if (AT(uint32, swap_outfit_table, value_1) &&
                (*(uint64 *)(swap_outfit_table + value_1 + 16) != *(uint64 *)pointer_5 ||
                 *(uint64 *)(swap_outfit_table + value_1 + 24) != *(uint64 *)current_swap_outfit_table))
                AT(uint32, swap_outfit_table, value_1) = 0;
            if (!DWORD1(outfits_block_2d1528) && !(uint32)outfit_change_busy_state && !(uint32)model_change_stage &&
                !pending_character_swap_steps && !soft_swap_stage && !soft_swap_reload_stage && !soft_swap_wait_stage &&
                !outfit_apply_stage && !menu_command_code) {
                value_16 = *(uint64 *)pointer_5;
                entity_6 = entity_3;
                value_31 = value_1;
                pointer_8 = pointer_5;
                if (*((uint64 *)pointer_3 - 15) != value_16 || *((uint64 *)pointer_3 - 14) != *(uint64 *)current_swap_outfit_table) {
                    *((uint64 *)pointer_3 - 15) = value_16;
                    *((uint64 *)pointer_3 - 14) = *(uint64 *)current_swap_outfit_table;
                    *(pointer_3 - 35) = 0;
                    *(pointer_3 - 20) = 0;
                    *(pointer_3 - 18) = menu_frame_counter;
                    *(pointer_3 - 16) = 0;
                    *(pointer_3 - 12) = 0;
                    LOW32(current_swap_outfit_table) = 1;
                    if (!*(pointer_3 - 13)) {
                        LOW32(current_swap_outfit_table) = 0;
                        if (!is_character_swap_paused)
                            current_swap_outfit_table = AT(uint32, swap_slot_table, value_36) != 0;
                    }
                    *(pointer_3 - 13) = current_swap_outfit_table;
                    clear_swap_record(value_2);
                }
                value_30 = 0;
                value_35 = 0;
                value_17 = value_2;
                ready_outfit_list = get_ready_outfit_list((uint32) * (pointer_3 - 22), &value_30);
                ready_outfit_list_2 = get_ready_outfit_list(*(uint32 *)(*((uint64 *)pointer_3 - 3) + 104LL), &value_35);
                value_18 = *((uint64 *)pointer_3 - 2);
                pointer_6 = pointer_3;
                if (ready_outfit_list_2 != value_18)
                    pointer_6 = &value_35;
                entity_5 = entity_6;
                ready_outfit_list_3 = ready_outfit_list;
                if (!value_18)
                    pointer_6 = &value_35;
                value_33 = 0;
                value_34 = 0;
                ready_outfit_list_4 = (uint32 *)ready_outfit_list_2;
                value_19 = *pointer_6;
                value_35 = *pointer_6;
                compare_worn_items_2 =
                    compare_worn_items(entity_6, ready_outfit_list_3, value_30, ready_outfit_list_2, value_35, &value_34);
                LOW32(current_swap_outfit_table) = get_ped_head_item(entity_5);
                if ((uint32)current_swap_outfit_table == *(pointer_3 - 21) && *(pointer_3 - 21) != 0) {
                    value_33 = 1;
                    value_20 = 1;
                } else {
                    value_20 = value_33;
                }
                value_21 = *(pointer_3 - 14);
                value_2 = value_17;
                if (value_21 != 0 && (uint32)value_20 == 0)
                    goto LABEL_129;
                if (!((uint32)value_20 | value_21)) {
                    if (*(pointer_3 - 13) != 0 && value_34 != 0)
                        *(pointer_3 - 12) = value_34;
                    *(pointer_3 - 13) = 0;
                }
                if ((uint32)value_20 != 0 || AT(uint32, swap_outfit_table, value_31) == 0) {
                    value_22 = value_34;
                    if ((uint32)value_20 == 0 && value_34 != 0) {
                        value_23 = value_32;
                        *(pointer_3 - 19) = value_34;
                    } else {
                        value_22 = (uint32) * (pointer_3 - 19);
                        value_23 = value_32;
                        if (!(uint32)value_22) {
                            value_22 = 0;
                            if (ready_outfit_list_4) {
                                if (value_19)
                                    value_22 = *ready_outfit_list_4;
                            }
                        }
                    }
                    value_2 = value_17;
                    value_29 = pointer_8 != pointer_9;
                    keep_character_look(value_17, pointer_8, compare_worn_items_2, value_23, value_20, value_22, amount_1);
                    LOW8(current_swap_outfit_table) = value_29;
                    goto LABEL_129;
                }
                value_2 = value_17;
                if ((uint32)(menu_frame_counter - *(uint32 *)(swap_outfit_table + value_31 + 8)) >= 0x2D &&
                    (uint32)(menu_frame_counter - *(pointer_3 - 23)) >= 0x15) {
                    if (compare_worn_items_2) {
                        LOW8(current_swap_outfit_table) = *(pointer_3 - 15) == 0 || (uint32)current_swap_outfit_table != 0;
                        if ((uint8)current_swap_outfit_table == 1) {
                            LOW32(current_swap_outfit_table) = dress_swap_in_game_clothes(value_17, pointer_8);
                            if ((int)current_swap_outfit_table <= 0) {
                                if ((uint32)current_swap_outfit_table) {
                                    current_swap_outfit_table = swap_outfit_table;
                                    value_2 = value_17;
                                    text_3 = "given up, their packs did not come";
                                    if ((uint32)(menu_frame_counter - *(uint32 *)(swap_outfit_table + value_31 + 8)) > 0x1C2)
                                        goto LABEL_131;
                                } else {
                                    current_swap_outfit_table = swap_outfit_table;
                                    value_2 = value_17;
                                    value_26 = *(uint32 *)(swap_outfit_table + value_31 + 4);
                                    *(uint32 *)(swap_outfit_table + value_31 + 4) = value_26 + 1;
                                    text_3 = "refused three times";
                                    if (value_26 >= 2) {
                                    LABEL_131:
                                        value_27 = value_31;
                                        value_28 = value_36;
                                        AT(uint32, current_swap_outfit_table, value_31) = 0;
                                        current_swap_slot_table = swap_slot_table;
                                        *(uint32 *)(swap_slot_table + value_28 + 8) = value_32;
                                        text_4 = "Jason";
                                        if (!value_27)
                                            text_4 = "Lucia";
                                        LOW8(current_swap_outfit_table) =
                                            write_log_line("soft swap %s: clothes merge %s", text_4, text_3, current_swap_slot_table,
                                                           value_24, value_25, amount_1, wide_1, wide_2);
                                    }
                                }
                            }
                        }
                    }
                }
            LABEL_129:
                pointer_4 = pointer_10;
                current_applied_swap_models = current_applied_swap_models_2;
                value_3 = value_36;
                value_1 = value_31;
            }
        }
    LABEL_40:
        pointer_3 += 38;
        value_3 += 2308;
        ++value_2;
        value_1 += 544;
        ++pointer_4;
        ++current_applied_swap_models;
    }
    return current_swap_outfit_table;
}

// Returns which of two stored protagonist models a ped has.
int64 find_protagonist_model_slot(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3;
    uint32 *pointer_1;

    value_1 = -1;
    if ((uint32)is_valid_pointer(arg_1)) {
        if (previous_player_ped_handle == 0 && !is_character_change_running()) {
            if ((uint32)is_ped_safe_to_use(arg_1)) {
                value_2 = AT(uint64, arg_1, 32);
                if ((uint32)is_valid_pointer(value_2)) {
                    value_3 = 0;
                    pointer_1 = (uint32 *)(local_player_slot_table + 8);
                    while (value_3 != 2) {
                        if (AT(uint64, value_2, 96) == *((uint64 *)pointer_1 - 1) && AT(uint32, value_2, 104) == *pointer_1)
                            return (uint32)value_3;
                        ++value_3;
                        pointer_1 += 3;
                    }
                }
            }
        }
    }
    return value_1;
}

// Probably: tells whether either of two change states is active.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/menu/player.s.
int64 is_character_change_running(void) {
    return (character_swap_records | int_2d1848) != 0;
}
#endif

// Clears the record kept for one swapped character.
int64 clear_swap_record(uint32 arg_1) {
    int64 result, value_1;

    result = swap_record_table;
    value_1 = 288LL * arg_1;
    AT(uint128, swap_record_table, value_1) = 0u;
    *(uint64 *)(result + value_1 + 16) = 0;
    *(uint32 *)(result + value_1 + 24) = 0;
    return result;
}

// Combines or restores a body's and the story's outfit lists.
int64 merge_swap_outfit_lists(int arg_1, int arg_2) {
    int64 model_outfit_entry, result, value_2, value_5, value_7, value_10;
    int value_1, value_3, value_4, value_8;
    uint64 value_6, value_9;
    uint32 value_11;
    int *pointer_1;
    char **pointer_2;
    int64 *pointer_3;
    char *text_1;
    char *text_2;
    char *text;

    pointer_1 = &character_swap_records[38 * arg_1];
    model_outfit_entry = find_model_outfit_entry(*(uint32 *)(*((uint64 *)pointer_1 + 15) + 104LL));
    if (arg_2)
        result = find_model_outfit_entry(pointer_1[14]);
    else
        result = 0;
    pointer_2 = (char **)(model_outfit_entry + 16);
    pointer_3 = (int64 *)(model_outfit_entry + 16);
    if (!model_outfit_entry)
        pointer_3 = 0;
    if (arg_2 || !model_outfit_entry) {
        if (arg_2) {
            if (model_outfit_entry) {
                if (result) {
                    value_2 = AT(uint64, model_outfit_entry, 16);
                    if (value_2 != *((uint64 *)pointer_1 + 16) && model_outfit_entry != result) {
                        if (value_2) {
                            if (AT(uint64, result, 16)) {
                                value_3 = AT(uint32, model_outfit_entry, 12);
                                if (value_3) {
                                    value_4 = AT(uint32, result, 12);
                                    if (value_4) {
                                        if ((uint32)(value_4 + value_3) <= 0x3FF) {
                                            text_1 = *(char **)(result + 16);
                                            value_9 = AT(uint32, model_outfit_entry, 12);
                                            value_10 = AT(uint32, result, 12);
                                            value_11 = value_4 + value_3;
                                            result = game_9D0100((uint32)(32 * (value_4 + value_3)), 16);
                                            if (result) {
                                                text_2 = text_1;
                                                value_5 = result;
                                                memcpy((uint128 *)result, *pointer_2, (uint32)(32 * value_9));
                                                memcpy((uint128 *)((uint32)(32 * value_9) + value_5), text_2, (uint32)(32 * value_10));
                                                value_6 = value_9;
                                                value_7 = 32 * value_9;
                                                while (value_6 < value_11) {
                                                    value_8 = value_7;
                                                    ++value_6;
                                                    value_7 += 32;
                                                    *(uint32 *)(value_5 + (value_8 & 0xFFFFFFE0) + 24) = 0;
                                                }
                                                text = "Jason";
                                                *((uint64 *)pointer_1 + 17) = AT(uint64, model_outfit_entry, 16);
                                                pointer_1[36] = value_9;
                                                *((uint64 *)pointer_1 + 16) = value_5;
                                                *pointer_3 = value_5;
                                                AT(uint32, model_outfit_entry, 12) = value_11;
                                                AT(uint32, model_outfit_entry, 8) = value_11;
                                                if (!arg_1)
                                                    text = "Lucia";
                                                return write_log_line("soft swap %s: the body's %d outfits + the story's %d", text, value_9,
                                                                      value_10);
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
    } else {
        result = *((uint64 *)pointer_1 + 16);
        if (result) {
            if (*pointer_2 == (char *)result) {
                value_1 = pointer_1[36];
                AT(uint32, model_outfit_entry, 8) = value_1;
                AT(uint32, model_outfit_entry, 12) = value_1;
                result = *((uint64 *)pointer_1 + 17);
                AT(uint64, model_outfit_entry, 16) = result;
            }
        }
    }
    return result;
}

// Writes the stored body values of a character back.
int *apply_saved_body_values(uint32 arg_1, int arg_2) {
    int64 value_1, i, value_3, value_4, value_5;
    int16 value_2;
    int *result;

    result = (int *)(soft_swap_voice_records + 328LL * arg_1);
    value_1 = *(uint64 *)&character_swap_records[38 * arg_1 + 30];
    for (i = 0; i < *result; ++i) {
        value_2 = *((uint16 *)result + i + 18);
        value_3 = *(uint64 *)&result[32 * (arg_2 <= ((value_2 & 0x10) != 0)) + 18 + 2 * i];
        if ((value_2 & 8) != 0 && (value_4 = *((uint16 *)result + i + 2), AT(uint64, value_1, value_4) != value_3)) {
            AT(uint64, value_1, value_4) = value_3;
        } else if ((value_2 & 4) != 0) {
            value_5 = *((uint16 *)result + i + 2);
            if (AT(uint32, value_1, value_5) != (uint32)value_3)
                AT(uint32, value_1, value_5) = value_3;
        }
    }
    return result;
}

// Gives a swapped character its look with the game's clothes.
int64 dress_swap_in_game_clothes(uint32 arg_1, int64 arg_2) {
    int64 value_1, value_3, i, current_swap_outfit_table, value_4, value_5, value_6, j, current_swap_slot_table_2, value_8, value_9,
        value_10, value_11, value_12;
    int64 value_14, value_15, value_16, value_18;
    uint32 value_2, item_category_hash, value_13;
    int is_not_player_ped_2;
    int item_category_hash_2, item_category_hash_3, apply_outfit_to_ped_2, value_17;
    char value_7;
    bool item_category_hash_4;
    uint32 *pointer_1;
    uint32 *current_swap_slot_table;
    int *pointer_2;
    uint128 *pointer_3;
    char *text;

    value_1 = 544LL * arg_1;
    value_16 = arg_1;
    pointer_1 = (uint32 *)(swap_outfit_table + value_1 + 32);
    value_2 = AT(uint32, swap_outfit_table, value_1);
    is_not_player_ped_2 = is_not_player_ped((uint64 *)arg_2);
    value_17 = 0;
    if (!(uint32)load_outfit_items(pointer_1, value_2, 2u, is_not_player_ped_2, 0))
        return -1;
    value_3 = value_1 + 32;
    for (i = 0;; ++i) {
        current_swap_outfit_table = swap_outfit_table;
        if (i >= *(int *)(swap_outfit_table + 544LL * arg_1))
            break;
        item_category_hash = get_item_category_hash(*(uint32 *)(value_3 + swap_outfit_table + 8 * i));
        value_17 |= (uint32)get_item_slot_category(item_category_hash) - 3 < 2;
    }
    value_4 = 0;
    value_5 = 0;
    value_18 = 2308LL * arg_1;
    while (1) {
        current_swap_slot_table = (uint32 *)swap_slot_table;
        value_6 = swap_slot_table + value_18;
        if (value_5 >= AT(int, swap_slot_table, value_18))
            break;
        value_14 = (int)value_4;
        value_15 = value_4;
        item_category_hash_2 = get_item_category_hash(*(uint32 *)(value_6 + 8 * value_5 + 12));
        item_category_hash_3 = item_category_hash_2;
        if (item_category_hash_2)
            value_7 = (value_17 == 0) | ((uint32)get_category_layer_value(item_category_hash_2) != 0);
        else
            value_7 = 1;
        current_swap_outfit_table = swap_outfit_table;
        for (j = 0; j < AT(int, current_swap_outfit_table, value_1) && (value_7 & 1) != 0; ++j) {
            if (item_category_hash_3) {
                item_category_hash_4 =
                    (uint32)get_item_category_hash(*(uint32 *)(value_3 + current_swap_outfit_table + 8 * j)) == item_category_hash_3;
                current_swap_outfit_table = swap_outfit_table;
                value_7 = !item_category_hash_4;
            } else {
                value_7 = 1;
            }
        }
        if ((value_7 & 1) != 0) {
            current_swap_slot_table_2 = swap_slot_table;
            value_8 = swap_slot_table + value_18;
            value_4 = (uint32)(value_15 + 1);
            *(uint32 *)(swap_slot_table + 8 * value_14 + 6936) = *(uint32 *)(swap_slot_table + value_18 + 8 * value_5 + 12);
            *(uint32 *)(current_swap_slot_table_2 + 8 * value_14 + 6940) = *(uint32 *)(value_8 + 8 * value_5 + 16);
        } else {
            value_4 = value_15;
        }
        ++value_5;
    }
    value_9 = current_swap_outfit_table + value_1 + 36;
    pointer_2 = (int *)(value_1 + current_swap_outfit_table);
    value_10 = swap_slot_table + 8LL * (int)value_4 + 6940;
    value_11 = 0;
    value_12 = (int64)(int)value_4 << 32;
    while (value_11 < *pointer_2 && (int)value_4 + value_11 < 255) {
        value_12 += 0x100000000LL;
        *(uint32 *)(value_10 + 8 * value_11 - 4) = *(uint32 *)(value_9 + 8 * value_11 - 4);
        *(uint32 *)(value_10 + 8 * value_11) = *(uint32 *)(value_9 + 8 * value_11);
        ++value_11;
    }
    value_13 = value_11 + value_4;
    current_swap_slot_table[1731] = value_11 + value_4;
    current_swap_slot_table[1732] = AT(uint32, value_6, 4);
    outfit_apply_slot = 3;
    copy_memory(current_swap_slot_table + 2244, (const void *)(value_6 + 2052), 0x100u);
    apply_outfit_to_ped_2 = apply_outfit_to_ped(arg_2, -3);
    outfit_apply_slot = arg_1;
    if (apply_outfit_to_ped_2) {
        pointer_3 = (uint128 *)(swap_slot_table + value_18 + 12);
        memcpy(pointer_3, (char *)(swap_slot_table + 6936), value_12 >> 29);
        *((uint32 *)pointer_3 - 3) = value_13;
        *((uint32 *)pointer_3 - 1) = 0;
        text = "Jason";
        AT(uint32, swap_outfit_table, value_1) = 0;
        LOW32(kept_look_state) = 1;
        character_swap_records[38 * value_16 + 13] = menu_frame_counter;
        if (!arg_1)
            text = "Lucia";
        write_log_line("soft swap %s: its look + the game's clothes on (%d items)", text, value_13);
        return 1;
    }
    return 0;
}

// Stores and restores a character's outfit across swaps and game changes.
char keep_character_look(uint32 arg_1, int64 arg_2, int64 compare_worn_items_2, int64 arg_3, int64 arg_4, int64 arg_5, double amount_1) {
    int64 value_1, value_7, capture_ped_appearance_4, value_8, value_9, current_swap_outfit_table, current_outfit_work_buffer, value_11,
        value_12, entity, capture_ped_appearance_6, value_14, current_swap_slot_table, current_outfit_work_buffer_2;
    int64 value_15, j, value_17, value_19, entity_2, value_21, value_22, value_23, value_27, value_28, value_29, value_30, item_info_record,
        value_31;
    int64 current_worn_item_buffer, value_33, value_34, value_35, k, value_37, value_39, value_40, value_41, value_44, value_49, value_52,
        value_55, current_outfit_work_buffer_3;
    int64 value_57, value_61, ped_wardrobe_container, current_swap_outfit_table_2, value_64, value_65, value_68, value_72, value_73,
        current_swap_slot_table_2, current_captured_outfit_header, value_74, value_75, value_76;
    int64 value_77, value_78, value_79, value_80;
    int value_2, value_3, value_4, compare_worn_items_3, ped_head_item, value_6, capture_ped_appearance_2, value_10, item_category_hash,
        compare_worn_items_4, value_13, capture_ped_appearance_5, value_18, value_20;
    int is_appearance_asset_ready_2, value_24, value_26, worn_items, item_category_hash_2, value_32, value_36, value_38, value_42, value_43,
        value_45, value_46, value_47, value_48;
    int value_50, is_appearance_asset_ready_3, item_category_hash_3, value_58, capture_ped_appearance_7, value_59, value_60, value_62,
        value_63, current_is_look_keeping_requested, value_67, value_69, current_menu_frame_counter, value_71;
    int is_appearance_asset_ready_4, value_81, capture_ped_appearance_8, value_83;
    uint32 value_5, capture_ped_appearance_3, value_25, value_51, value_53, value_82;
    int value_16;
    uint64 i, value_66;
    float amount_2;
    bool value_54, value_56, value_70;
    Vec256 vector_1, vector_2;
    const char *text;
    int *pointer_1;
    const char *text_2;
    int *pointer_2;
    uint64 *pointer_3;
    uint64 *pointer_4;
    const char *text_3;
    Vec256 *pointer_5;
    const char *text_4;
    uint32 *pointer_6;
    uint32 *pointer_7;
    int *pointer_8;
    int *current_soft_swap_reload_stage;
    uint128 *pointer_9;
    char *text_1;
    char *text_5;
    int *pointer_10;
    uint64 *pointer_11;
    uint32 *pointer_12;
    uint32 *pointer_13;
    char *text_6;
    Vec256 *pointer_14;
    uint64 buffer_1[2];
    int *pointer_15;
    const char *text_7;
    uint32 *pointer_16;
    int *pointer_17;
    uint64 *pointer_18;

    value_1 = arg_1;
    value_81 = arg_5;
    value_82 = arg_1;
    text = "lock outfit";
    value_2 = arg_4;
    pointer_1 = &character_swap_records[38 * arg_1];
    if (arg_1 < 2)
        text = "soft swap";
    value_77 = arg_1;
    pointer_18 = (uint64 *)arg_2;
    if (!(uint32)arg_4 && int_2e0010) {
        value_3 = *(uint32 *)(swap_slot_table + 2308LL * arg_1 + 8);
        if (!value_3 || (uint32)arg_3 == value_3 || (uint32)(menu_frame_counter - last_look_change_frame) < 0x12D)
            goto LABEL_34;
        value_2 = 1;
        pointer_17 = &character_swap_records[38 * arg_1];
        value_4 = arg_3;
        compare_worn_items_3 = compare_worn_items_2;
        write_log_line("lock outfit %s: the game changed the look", &aLucia_2[7 * arg_1]);
        LOW32(compare_worn_items_2) = compare_worn_items_3;
        value_1 = arg_1;
        arg_2 = (int64)pointer_18;
        LOW32(arg_3) = value_4;
    }
    if (value_82 >= 2 || value_2 == 0) {
        if (value_2) {
            pointer_1[27] = arg_3;
            goto LABEL_19;
        }
    LABEL_34:
        ped_head_item = menu_frame_counter - pointer_1[13];
        if ((uint32)ped_head_item >= 0x1C3) {
            pointer_1[1] = 0;
            pointer_1[16] = 0;
        }
        if (!(uint32)compare_worn_items_2)
            return ped_head_item;
        LOW8(ped_head_item) = swap_slot_table;
        value_12 = 2308 * value_1;
        if ((uint32)arg_3 == *(uint32 *)(swap_slot_table + 2308 * value_1 + 8))
            return ped_head_item;
        if (value_82 <= 1) {
            value_80 = 2308 * value_1;
            compare_worn_items_4 = compare_worn_items_2;
            value_13 = arg_3;
            entity = get_entity_from_handle((uint64 *)arg_2);
            ped_head_item = get_ped_head_item(entity);
            if (ped_head_item) {
                LOW32(compare_worn_items_2) = compare_worn_items_4;
                arg_2 = (int64)pointer_18;
                value_12 = value_80;
                LOW32(arg_3) = value_13;
                pointer_1[21] = 1;
            } else {
                LOW32(compare_worn_items_2) = compare_worn_items_4;
                arg_2 = (int64)pointer_18;
                value_12 = value_80;
                LOW32(arg_3) = value_13;
                if (pointer_1[21])
                    return ped_head_item;
            }
            if (pointer_1[19] == (uint32)arg_3) {
                if ((uint32)pointer_1[20] > 2)
                    return ped_head_item;
            } else {
                pointer_1[19] = arg_3;
                pointer_1[20] = 0;
            }
        }
        LOW32(value_78) = compare_worn_items_2;
        LOW32(value_76) = arg_3;
        memset(&vector_1, 0, sizeof(vector_1));
        capture_ped_appearance_5 = capture_ped_appearance((int128 *)arg_2);
        if (capture_ped_appearance_5 <= 0) {
        LABEL_202:
            LOW8(ped_head_item) = value_82 >= 2;
            if (value_82 >= 2 || capture_ped_appearance_5 > 0) {
                LOW8(ped_head_item) = swap_slot_table;
                *(uint32 *)(swap_slot_table + value_12 + 8) = value_76;
                pointer_1[20] = 0;
            } else {
                ++pointer_1[20];
            }
            return ped_head_item;
        }
        text_7 = text;
        current_captured_outfit_header = (uint32)captured_outfit_header;
        LOW32(value_79) = save_outfit_tag_maps(ped_appearance_data, capture_ped_appearance_5);
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_captured_outfit_header, 1u, &vector_1);
        capture_ped_appearance_6 = (uint32)capture_ped_appearance_5;
        capture_ped_appearance_8 = capture_ped_appearance_5;
        pointer_17 = &character_swap_records[38 * arg_1];
        if (value_82 > 1) {
            pointer_1[24] = 0;
            goto LABEL_169;
        }
        value_14 = (uint32)pointer_1[24];
        if (pointer_1[24]) {
            current_swap_slot_table = swap_slot_table;
            pointer_3 = pointer_18;
            if (is_character_swap_paused)
                goto LABEL_168;
            current_outfit_work_buffer_2 = outfit_work_buffer;
            memset(&vector_2, 0, sizeof(vector_2));
            value_15 = swap_slot_table + value_12;
            value_16 = AT(uint32, swap_slot_table, value_12) == capture_ped_appearance_8;
            for (i = 0; value_16 && i < (uint32)capture_ped_appearance_5; ++i) {
                for (j = 0;; ++j) {
                    if (capture_ped_appearance_5 == j) {
                        value_16 = 0;
                        goto LABEL_66;
                    }
                    value_17 = (uint32)j >> 5;
                    amount_2 = vector_2.m256_f32[value_17];
                    if (!_bittest((const int *)&amount_2, j) &&
                        *(uint32 *)(value_15 + 8 * i + 12) == *(uint32 *)(current_outfit_work_buffer_2 + 8 * j) &&
                        *(uint32 *)(value_15 + 8 * i + 16) == *(uint32 *)(current_outfit_work_buffer_2 + 8 * j + 4)) {
                        break;
                    }
                }
                value_18 = (1 << j) | LOW32(amount_2);
                value_16 = 1;
                LOW32(vector_2.m256_f32[value_17]) = value_18;
            LABEL_66:;
            }
            if (!value_16) {
                value_71 = value_76;
                value_72 = 3LL * (uint32)active_outfit_base_slot;
                if (LOW32(outfit_base_slots[value_72].m256_f32[3]) &&
                    (pointer_14 = &outfit_base_slots[value_72], value_73 = *(uint32 *)(*((uint64 *)pointer_1 + 15) + 104LL),
                     *(uint64 *)outfit_base_slots[value_72].m256_f32 == value_73) &&
                    *(uint64 *)&pointer_14[2].m256_f32[4] == (value_14 | (value_73 << 32)) &&
                    (is_appearance_asset_ready_4 = is_appearance_asset_ready((int64)&pointer_14[2].m256_f32[4]), value_71 = value_76,
                     is_appearance_asset_ready_4)) {
                    outfit_apply_slot = value_82;
                    if ((uint32)apply_outfit_to_ped(pointer_18, -3)) {
                        LOW32(kept_look_state) = 1;
                        pointer_1[13] = menu_frame_counter;
                        pointer_1[24] = 0;
                        LOW8(ped_head_item) = write_log_line("soft swap %s: pre-load look back on held base (%d items)",
                                                             &aLucia_2[7 * value_1], AT(uint32, swap_slot_table, value_12));
                        return ped_head_item;
                    }
                    value_71 = value_76;
                    ped_head_item = pointer_1[26] + 1;
                    pointer_1[26] = ped_head_item;
                    if ((uint32)ped_head_item < 3)
                        return ped_head_item;
                } else {
                    ped_head_item = pointer_1[25] + 1;
                    pointer_1[25] = ped_head_item;
                    if ((uint32)ped_head_item < 6)
                        return ped_head_item;
                }
                current_swap_slot_table_2 = swap_slot_table;
                pointer_1[24] = 0;
                *(uint32 *)(current_swap_slot_table_2 + value_12 + 8) = value_71;
                LOW8(ped_head_item) =
                    write_log_line("soft swap %s: pre-load look unavailable, ready outfit left on", &aLucia_2[7 * value_1]);
                return ped_head_item;
            }
        } else {
            current_swap_slot_table = swap_slot_table;
        }
        pointer_3 = pointer_18;
    LABEL_168:
        pointer_1[24] = 0;
        if (!AT(uint32, current_swap_slot_table, value_12)) {
            value_54 = 1;
            if (*pointer_3 == (uint64)previous_player_ped_handle)
                value_54 = pointer_18[1] != *((uint64 *)&previous_player_ped_handle + 1);
        LABEL_170:
            value_55 = 0;
            LOW32(value_79) = value_79 - capture_ped_appearance_8;
            while (capture_ped_appearance_6 != value_55) {
                current_outfit_work_buffer_3 = outfit_work_buffer;
                value_56 = value_82 != 0;
                value_57 = value_12 + 16 + swap_slot_table;
                *(uint32 *)(value_57 + 8 * value_55 - 4) = *(uint32 *)(outfit_work_buffer + 8 * value_55);
                *(uint32 *)(value_57 + 8 * value_55) = *(uint32 *)(current_outfit_work_buffer_3 + 8 * value_55 + 4);
                if (is_look_keeping_requested != 0 && !value_54 && !value_56) {
                    item_category_hash_3 = get_item_category_hash(*(uint32 *)(current_outfit_work_buffer_3 + 8 * value_55));
                    if (item_category_hash_3 == -2041904210 || item_category_hash_3 == -2084809462)
                        *((uint32 *)&player_data_2e0020 + 2 * is_look_keeping_requested + (item_category_hash_3 == -2084809462) - 2) =
                            *(uint32 *)(outfit_work_buffer + 8 * value_55);
                }
                ++value_55;
            }
            value_58 = value_79;
            capture_ped_appearance_7 = capture_ped_appearance_8;
            value_59 = 0;
            pointer_9 = (uint128 *)(swap_slot_table + value_12 + 2052);
            if ((int)value_79 < 33)
                value_59 = value_79;
            AT(uint32, swap_slot_table, value_12) = capture_ped_appearance_8;
            *((uint32 *)pointer_9 - 512) = value_59;
            memcpy(pointer_9, (char *)(outfit_work_buffer + 8 * capture_ped_appearance_6), 8LL * value_59);
            write_log_line("%s %s: look stored (%d items, %d worn, %d tag pairs)", text_7, &aLucia_2[7 * value_77],
                           capture_ped_appearance_7, value_78, value_58);
            if (!value_54)
                goto LABEL_201;
            value_60 = value_82;
            value_61 = 120274932;
            memset(&vector_2, 0, sizeof(vector_2));
            if (!value_82)
                value_61 = 3495461279LL;
            buffer_1[0] = value_61;
            buffer_1[1] = 0;
            call_native_guarded(NATIVE_GET_ACTIVE_PERSCHAR_OUTFIT_HASH, buffer_1, 2u, &vector_2);
            ped_wardrobe_container = get_ped_wardrobe_container(value_60, LOW32(vector_2.m256_f32[0]));
            value_80 = value_12;
            if (ped_wardrobe_container) {
                value_62 = AT(uint32, ped_wardrobe_container, 76);
                current_swap_outfit_table_2 = swap_outfit_table;
                if (value_62) {
                    value_63 = 60;
                    value_64 = value_77;
                    if (value_62 < 60)
                        value_63 = AT(uint32, ped_wardrobe_container, 76);
                    text_1 = *(char **)(ped_wardrobe_container + 80);
                    LOW32(value_78) = value_63;
                    memcpy((uint128 *)(swap_outfit_table + 544 * value_77 + 32), text_1, 8LL * value_63);
                    goto LABEL_189;
                }
            } else {
                current_swap_outfit_table_2 = swap_outfit_table;
            }
            value_64 = value_77;
            LOW32(value_78) = 0;
        LABEL_189:
            current_is_look_keeping_requested = is_look_keeping_requested;
            text_5 = (char *)&player_data_2e0020 + 8 * is_look_keeping_requested - 8;
            pointer_10 = (int *)(value_80 + swap_slot_table);
            value_79 = swap_slot_table + value_80 + 12;
            value_65 = 544 * value_64;
            value_66 = 0;
            pointer_16 = (uint32 *)(current_swap_outfit_table_2 + value_65);
            pointer_11 = pointer_18;
            while (!value_82 && value_66 <= 1 && current_is_look_keeping_requested) {
                value_67 = *(uint32 *)&text_5[4 * value_66];
                if (value_67) {
                    if (!(uint32)do_pairs_contain_item(value_79, *pointer_10, value_67)) {
                        pointer_12 = pointer_16;
                        value_68 = (int)value_78;
                        value_69 = value_78 + 1;
                        pointer_16[2 * (int)value_78 + 8] = value_67;
                        LOW32(value_78) = value_69;
                        pointer_12[2 * value_68 + 9] = 1155669136;
                    }
                    pointer_11 = pointer_18;
                }
                ++value_66;
            }
            pointer_13 = pointer_16;
            *pointer_16 = value_78;
            current_menu_frame_counter = menu_frame_counter;
            pointer_13[1] = 0;
            value_70 = value_82 == 0;
            pointer_13[2] = current_menu_frame_counter;
            *((uint64 *)pointer_13 + 2) = *pointer_11;
            *((uint64 *)pointer_13 + 3) = pointer_11[1];
            text_6 = "Jason";
            if (value_70)
                text_6 = "Lucia";
            write_log_line("soft swap %s: the save's clothes for the body (%d items)", text_6, 0.0);
            value_12 = value_80;
        LABEL_201:
            pointer_1 = pointer_17;
            capture_ped_appearance_5 = capture_ped_appearance_8;
            goto LABEL_202;
        }
    LABEL_169:
        value_54 = 0;
        goto LABEL_170;
    }
    *(uint32 *)(swap_outfit_table + 544 * value_1) = 0;
    if (pointer_1[22] || (uint32)(menu_frame_counter - pointer_1[18]) < 0x12D || (uint32)arg_3 == pointer_1[27]) {
        pointer_1[27] = arg_3;
        value_5 = pointer_1[29];
    } else {
        if ((uint32)(menu_frame_counter - pointer_1[28]) <= 0x1C2)
            value_5 = pointer_1[29] + 1;
        else
            value_5 = 1;
        pointer_1[29] = value_5;
        pointer_1[28] = menu_frame_counter;
        pointer_1[1] = 0;
        pointer_1[16] = 0;
        pointer_1[27] = arg_3;
    }
    if (value_5 >= 0xD) {
        ped_head_item = menu_frame_counter - pointer_1[28];
        if ((uint32)ped_head_item < 0x1C3)
            return ped_head_item;
    }
LABEL_19:
    ped_head_item = pointer_1[1];
    if (ped_head_item < 3)
        goto LABEL_23;
    value_6 = pointer_1[16];
    if (value_6) {
        if (value_6 != (uint32)arg_3) {
            pointer_1[1] = 0;
            pointer_1[16] = 0;
        LABEL_23:
            if (value_82 > 1)
                goto LABEL_74;
            goto LABEL_24;
        }
    } else {
        pointer_1[16] = arg_3;
    }
    if (value_82 > 1)
        return ped_head_item;
    if (pointer_1[22])
        return ped_head_item;
    if (pointer_1[23] != 2)
        return ped_head_item;
    LOW8(ped_head_item) = ped_head_item != 3;
    if ((uint8)ped_head_item | (value_81 == 0))
        return ped_head_item;
    LOW8(ped_head_item) = value_81;
    if (pointer_1[24] != value_81)
        return ped_head_item;
    pointer_1[23] = 1;
    write_log_line("soft swap %s: final ready outfit retry after load", &aLucia_2[7 * value_1]);
    arg_2 = (int64)pointer_18;
LABEL_24:
    if ((uint32)(menu_frame_counter - pointer_1[18]) >= 0x12D) {
        if (*(uint32 *)(swap_slot_table + 2308 * value_1)) {
            capture_ped_appearance_2 = capture_ped_appearance((int128 *)arg_2);
            arg_2 = (int64)pointer_18;
            if (capture_ped_appearance_2 > 0) {
                capture_ped_appearance_3 = capture_ped_appearance_2;
                text_2 = text;
                *(uint64 *)vector_1.m256_f32 = (uint32)captured_outfit_header;
                call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &vector_1, 1u, &vector_2);
                value_7 = value_1;
                capture_ped_appearance_4 = capture_ped_appearance_3;
                value_8 = 0;
                value_9 = 544 * value_7;
                while (1) {
                    current_swap_outfit_table = swap_outfit_table;
                    value_10 = AT(uint32, swap_outfit_table, value_9);
                    if (capture_ped_appearance_4 == value_8 || value_10 >= 64)
                        break;
                    item_category_hash = get_item_category_hash(*(uint32 *)(outfit_work_buffer + 8 * value_8));
                    if (item_category_hash && !(uint32)get_category_layer_value(item_category_hash)) {
                        current_outfit_work_buffer = outfit_work_buffer;
                        pointer_2 = (int *)(swap_outfit_table + value_9);
                        pointer_2[2 * AT(int, swap_outfit_table, value_9) + 8] = *(uint32 *)(outfit_work_buffer + 8 * value_8);
                        value_11 = *pointer_2;
                        LOW32(current_outfit_work_buffer) = *(uint32 *)(current_outfit_work_buffer + 8 * value_8 + 4);
                        *pointer_2 = value_11 + 1;
                        pointer_2[2 * value_11 + 9] = current_outfit_work_buffer;
                    }
                    ++value_8;
                }
                pointer_4 = pointer_18;
                *(uint64 *)(swap_outfit_table + value_9 + 16) = *pointer_18;
                *(uint64 *)(current_swap_outfit_table + value_9 + 24) = pointer_4[1];
                value_1 = value_77;
                *(uint32 *)(current_swap_outfit_table + value_9 + 8) = menu_frame_counter;
                *(uint32 *)(current_swap_outfit_table + value_9 + 4) = 0;
                write_log_line("%s %s: the game's clothes kept for the body (%d items)", text_2, &aLucia_2[7 * value_1], value_10);
                arg_2 = (int64)pointer_4;
                text = text_2;
            }
        }
    }
LABEL_74:
    value_19 = swap_record_table + 288 * value_1;
    if (is_character_swap_paused) {
        value_20 = 2308 * value_1;
        LOW8(value_20) = *(uint32 *)(swap_slot_table + 2308 * value_1) > 0;
        LOW32(value_79) = value_20;
    } else {
        LOW32(value_79) = 0;
    }
    if (*(uint64 *)value_19 != *(uint64 *)arg_2 || AT(uint64, value_19, 8) != AT(uint64, arg_2, 8)) {
        clear_swap_record(value_82);
        arg_2 = (int64)pointer_18;
        *(uint64 *)value_19 = *pointer_18;
        AT(uint64, value_19, 8) = AT(uint64, arg_2, 8);
    }
    value_80 = value_19;
    text_7 = text;
    if ((value_81 == 0) | (uint8)value_79 ^ 1)
        goto LABEL_92;
    entity_2 = get_entity_from_handle((uint64 *)arg_2);
    if (entity_2)
        value_21 = AT(uint64, entity_2, 32);
    else
        value_21 = 0;
    select_outfit_base_slot(pointer_18);
    text_3 = "keep look: no base outfit held for this body: its ready outfit";
    value_22 = 3LL * (uint32)active_outfit_base_slot;
    if (LOW32(outfit_base_slots[value_22].m256_f32[3]) && (uint32)is_valid_pointer(value_21)) {
        pointer_5 = &outfit_base_slots[value_22];
        value_23 = AT(uint32, value_21, 104);
        text_4 = text_7;
        value_19 = value_80;
        if (*(uint64 *)pointer_5->m256_f32 == value_23) {
            is_appearance_asset_ready_2 = is_appearance_asset_ready((int64)&pointer_5[2].m256_f32[4]);
            value_1 = value_77;
            arg_2 = (int64)pointer_18;
            LOW8(value_24) = 1;
            LOW32(value_79) = value_24;
            if (is_appearance_asset_ready_2)
                goto LABEL_92;
            value_25 = AT(uint32, value_19, 20);
            AT(uint32, value_19, 20) = value_25 + 1;
            if (value_25 < 6) {
                value_26 = -1;
                goto LABEL_135;
            }
            text_3 = "keep look: the base outfit does not load: its ready outfit";
        }
    } else {
        value_19 = value_80;
    }
    LOW32(value_79) = 0;
    write_log_line(text_3, amount_1);
    value_1 = value_77;
    arg_2 = (int64)pointer_18;
LABEL_92:
    AT(uint32, value_19, 20) = 0;
    pointer_17 = &character_swap_records[38 * arg_1];
    worn_items = read_worn_items(arg_2, worn_item_buffer);
    capture_ped_appearance_8 = 0;
    value_27 = worn_items & (uint32) ~(worn_items >> 31);
    value_28 = 2308 * value_1;
    value_29 = 0;
    value_75 = value_28;
    value_78 = value_28 + 16;
    while (value_29 != value_27) {
        value_30 = 16 * value_29;
        item_category_hash_2 = *(uint32 *)(worn_item_buffer + 16 * value_29 + 8);
        item_info_record = find_item_info_record(item_category_hash_2);
        if (item_info_record && (value_31 = item_info_record, (AT(uint8, item_info_record, 19) & 1) == 0) &&
            !(uint32)get_category_layer_value(item_category_hash_2) &&
            ((AT(uint8, value_31, 18) | 4) == 6 || item_category_hash_2 == -1903641378 || item_category_hash_2 == -121936450 ||
             item_category_hash_2 == 1214179380 || item_category_hash_2 == 595955150) &&
            capture_ped_appearance_8 <= 31) {
            current_worn_item_buffer = worn_item_buffer;
            value_32 = *(uint32 *)(worn_item_buffer + 16 * value_29);
            value_33 = capture_ped_appearance_8++;
            kept_look_item_pairs[2 * value_33] = value_32;
            kept_look_item_pairs[2 * value_33 + 1] = *(uint32 *)(current_worn_item_buffer + value_30 + 4);
        } else if ((uint8)value_79 && *(uint32 *)(worn_item_buffer + value_30 + 8) == -2041904210) {
            pointer_6 = (uint32 *)(value_30 + worn_item_buffer);
            value_34 = value_78 + swap_slot_table;
            value_35 = AT(uint32, swap_slot_table, value_75) & (uint32) ~(AT(int, swap_slot_table, value_75) >> 31);
            for (k = 0; value_35 != k; ++k) {
                if (*(uint32 *)(value_34 + 8 * k - 4) == *pointer_6)
                    *(uint32 *)(value_34 + 8 * k) = pointer_6[1];
            }
        }
        ++value_29;
    }
    pointer_1 = pointer_17;
    value_1 = value_77;
    pointer_7 = (uint32 *)value_80;
    if ((uint8)value_79) {
        value_36 = AT(uint32, swap_slot_table, value_75);
        pointer_8 = (int *)(swap_slot_table + value_75);
        if (value_82 == 2 || AT(uint32, value_80, 24)) {
            pointer_15 = (int *)(swap_slot_table + value_75);
            value_37 = (int64)(pointer_8 + 3);
            value_38 = AT(uint32, value_80, 16);
            value_39 = 0;
            value_74 = 0;
            value_78 = value_80 + 28;
            value_40 = value_36 & (uint32) ~(value_36 >> 31);
            value_36 = 0;
            value_76 = value_40;
            LOW32(pointer_16) = value_38;
            value_41 = value_75 + swap_slot_table + 16;
            while (value_76 != value_39) {
                value_42 = *(uint32 *)(value_41 + 8 * value_39 - 4);
                value_43 = value_36;
                if ((uint32)do_pairs_contain_item(value_78, (int)pointer_16, value_42) &&
                    !(uint32)do_pairs_contain_item(kept_look_item_pairs, capture_ped_appearance_8, value_42)) {
                    value_36 = value_43;
                    value_74 = (uint32)(value_74 + 1);
                } else {
                    *(uint32 *)(value_37 + 8LL * value_43) = value_42;
                    value_36 = value_43 + 1;
                    *(uint32 *)(value_37 + 8LL * value_43 + 4) = *(uint32 *)(value_41 + 8 * value_39);
                }
                ++value_39;
            }
            pointer_7 = (uint32 *)value_80;
            value_44 = 0;
            value_75 = 0;
            value_76 = capture_ped_appearance_8 & (uint32) ~(capture_ped_appearance_8 >> 31);
            while (value_76 != value_44 && value_36 <= 254) {
                value_45 = kept_look_item_pairs[2 * value_44];
                if (value_82 <= 1 && (value_46 = value_36, value_47 = do_pairs_contain_item(value_78, (int)pointer_16, value_45),
                                      value_36 = value_46, value_47)) {
                    pointer_7 = (uint32 *)value_80;
                } else {
                    value_48 = value_36;
                    if (!(uint32)do_pairs_contain_item(value_37, value_36, value_45)) {
                        value_49 = value_48++;
                        *(uint32 *)(value_37 + 8 * value_49) = value_45;
                        *(uint32 *)(value_37 + 8 * value_49 + 4) = kept_look_item_pairs[2 * value_44 + 1];
                        value_75 = (uint32)(value_75 + 1);
                    }
                    pointer_7 = (uint32 *)value_80;
                    value_36 = value_48;
                }
                ++value_44;
            }
            pointer_1 = pointer_17;
            value_1 = value_77;
            pointer_8 = pointer_15;
            value_50 = ((uint32)value_74 << 8) | value_75;
        } else {
            value_50 = 0;
        }
        *pointer_8 = value_36;
        write_log_line("keep look %d: game look has %d accessories (%d before), +%d -%d, stored look %d items", value_82,
                       capture_ped_appearance_8, pointer_7[4], (uint8)value_50, value_50 >> 8, value_36);
    }
    value_26 = (uint8)value_79;
    copy_memory(pointer_7 + 7, kept_look_item_pairs, 0x100u);
    arg_2 = (int64)pointer_18;
    text_4 = text_7;
    pointer_7[4] = capture_ped_appearance_8;
    pointer_7[6] = 1;
LABEL_135:
    if (value_82 <= 1 && value_26)
        *(uint32 *)(swap_outfit_table + 544 * value_1) = 0;
    if (value_26 < 0) {
        LOW8(ped_head_item) = menu_frame_counter;
        pointer_1[13] = menu_frame_counter;
        return ped_head_item;
    }
    value_51 = value_82;
    ++pointer_1[1];
    outfit_apply_slot = value_51;
    pointer_1[13] = menu_frame_counter;
    if (value_51 > 1 || !*(uint32 *)(swap_outfit_table + 544 * value_1) ||
        (value_52 = 3LL * (uint32)active_outfit_base_slot, !LOW32(outfit_base_slots[value_52].m256_f32[3])) ||
        *(uint64 *)outfit_base_slots[value_52].m256_f32 != *(uint32 *)(*((uint64 *)pointer_1 + 15) + 104LL) ||
        (is_appearance_asset_ready_3 = is_appearance_asset_ready((int64)&outfit_base_slots[value_52 + 2].m256_f32[4]),
         arg_2 = (int64)pointer_18, !is_appearance_asset_ready_3) ||
        (ped_head_item = dress_swap_in_game_clothes(value_82, pointer_18), arg_2 = (int64)pointer_18, ped_head_item <= 0)) {
        if (!value_81 || value_26) {
            if (*(uint32 *)(swap_slot_table + 2308 * value_1) && (uint32)apply_outfit_to_ped(arg_2, -3)) {
                LOW32(kept_look_state) = 1;
                write_log_line("%s %s: protagonist / game outfit on the body, its own look back (%d items)", text_4, &aLucia_2[7 * value_1],
                               *(uint32 *)(swap_slot_table + 2308 * value_1));
            LABEL_162:
                LOW8(ped_head_item) = swap_slot_table;
                *(uint32 *)(swap_slot_table + 2308 * value_1 + 8) = 0;
                return ped_head_item;
            }
            if (!value_81) {
                --pointer_1[1];
                if (value_82 <= 1)
                    *(uint32 *)(swap_outfit_table + 544 * value_1) = 0;
                goto LABEL_162;
            }
        }
        current_soft_swap_reload_stage = &soft_swap_reload_stage;
        value_53 = value_81;
        if (!value_83)
            current_soft_swap_reload_stage = &soft_swap_stage;
        is_look_reapply_allowed = value_83 ^ 1;
        *current_soft_swap_reload_stage = value_81;
        write_log_line("%s %s: protagonist / game outfit on the body, its ready outfit %x back", text_4, &aLucia_2[7 * value_1], value_53,
                       amount_1);
        if (value_82 <= 1 && pointer_1[23] && *(uint32 *)(swap_slot_table + 2308 * value_1) && !is_character_swap_paused) {
            pointer_1[24] = value_81;
            AT(uint64, pointer_1, 25) = 0;
        }
        goto LABEL_162;
    }
    return ped_head_item;
}

// Makes another ped the player.
int64 take_over_ped(int128 *pointer_1, int arg_1) {
    int64 entity, text, value_3;
    uint32 value_1;
    uint64 model_hash;
    bool value_2;
    Vec256 vector_1;
    int128 wide_1, wide_2;
    uint128 buffer_1[2];

    text = 0;
    wide_1 = *pointer_1;
    wide_2 = 0u;
    value_3 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    entity = get_entity_from_handle(pointer_1);
    value_1 = 0;
    if ((uint32)can_take_over_ped(entity)) {
        model_hash = get_model_hash_by_handle(pointer_1);
        if (!(uint32)is_model_allowed(model_hash)) {
            call_native_guarded(NATIVE_CHANGE_PLAYER_TO_PED, &text, 6u, &vector_1);
            if (*(uint64 *)vector_1.m256_f32) {
                buffer_1[0] = *pointer_1;
                buffer_1[1] = 0u;
                call_native_guarded(NATIVE_CLEAR_PED_TASKS_IMMEDIATELY, buffer_1, 4u, &vector_1);
                ped_takeover_until_frame = menu_frame_counter + 60;
                value_2 = v_ptestz((Vec128)(target_player_ped_handle ^ previous_player_ped_handle),
                                   (Vec128)(target_player_ped_handle ^ previous_player_ped_handle)) != 0;
                if (!value_2) {
                    if (get_model_hash_by_handle(&target_player_ped_handle) == *(uint64 *)local_player_slot_table ||
                        get_model_hash_by_handle(&target_player_ped_handle) == AT(uint64, local_player_slot_table, 12))
                        target_ped_model_hash = get_model_hash_by_handle(&target_player_ped_handle);
                    if (!get_entity_from_handle(&new_player_ped_handle))
                        new_player_ped_handle = target_player_ped_handle;
                }
                set_entity_position(pointer_1, *(float *)&player_saved_position, *((float *)&player_saved_position + 1),
                                    *(float *)&player_int_2d1638, 1000000000.0);
                if (previous_player_ped_handle != 0 && previous_player_ped_handle != *pointer_1)
                    delete_entity_by_handle(&previous_player_ped_handle);
                if (!value_2 && get_entity_from_handle(&target_player_ped_handle))
                    set_entity_position(&target_player_ped_handle, *(float *)&player_saved_position + 1.5,
                                        *((float *)&player_saved_position + 1), *(float *)&player_int_2d1638, 1000000000.0);
                if (arg_1)
                    previous_player_ped_handle = *pointer_1;
                play_ui_sound(3);
                return 1;
            }
        }
    }
    return value_1;
}

// Checks that a ped can become the player.
int64 can_take_over_ped(int64 entity) {
    int64 value_1;
    int value_2;

    LOW32(value_1) = 0;
    if (entity) {
        value_2 = AT(uint32, entity, 156);
        if ((uint32)is_ped_safe_to_use(entity)) {
            if (game_A2F170(value_2))
                return game_4788D0(value_2) != 0;
        }
    }
    return (uint32)value_1;
}

// Returns the protagonist slot of a ped, unless a button overrides it.
int64 get_protagonist_slot_choice(int64 arg_1) {
    int protagonist_model_slot;

    protagonist_model_slot = find_protagonist_model_slot(arg_1);
    if (protagonist_model_slot < 0)
        return -1;
    else
        return protagonist_model_slot | (uint32) - ((uint32)take_button_press(16) != 0);
}

// Returns whether a ped is the first or second protagonist or neither.
int64 get_protagonist_index(int64 arg_1) {
    int is_valid, value_1;
    int64 result;

    is_valid = is_valid_pointer(arg_1);
    result = -1;
    if (is_valid) {
        value_1 = AT(uint32, arg_1, 104);
        if (value_1) {
            result = 0;
            if (value_1 != AT(uint32, local_player_slot_table, 8))
                return 2 * (uint32)(value_1 == AT(uint32, local_player_slot_table, 20)) - 1;
        }
    }
    return result;
}

// Stores the soft swap status text and redraws.
int64 set_soft_swap_status(int64 text) {
    int64 result;

    result = (int64)copy_utf8_string(&soft_swap_status_text, &soft_swap_status_size, text);
    ++game_native_call_count;
    return result;
}

// Turns off the soft swap to Lucia or Jason and restores what it changed.
int64 undo_soft_character_swap(uint32 arg_1) {
    int64 value_1;
    int *pointer_1;
    char *text;
    char *text_2;
    char *text_3;
    uint8 *text_4;

    value_1 = 38LL * arg_1;
    clear_swap_record(arg_1);
    *(uint32 *)(swap_outfit_table + 544LL * arg_1) = 0;
    if (character_swap_records[value_1]) {
        pointer_1 = &character_swap_records[value_1];
        merge_swap_outfit_lists(arg_1, 0);
        apply_saved_body_values(arg_1, 2);
        restore_soft_swap_model_map(*((uint64 *)pointer_1 + 1), *((uint64 *)pointer_1 + 2), pointer_1[10], *((uint64 *)pointer_1 + 15));
        *pointer_1 = 0;
        publish_soft_swap_state(arg_1);
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, *(uint64 *)&character_swap_records[value_1 + 4]);
        text = "Jason";
        text_2 = "Jason off (load your save)";
        if (!arg_1) {
            text = "Lucia";
            text_2 = "Lucia off (load your save)";
        }
        write_log_line("soft swap off: %s", text);
    } else {
        text_3 = "Jason";
        if (!arg_1)
            text_3 = "Lucia";
        write_log_line("soft swap off: %s was not on", text_3);
        text_2 = "off (was not on)";
    }
    text_4 = translate_text(text_2);
    return set_soft_swap_status(text_4);
}

// Returns the text naming the current swapped model: Mandy, Vicky or a model.
int64 get_swapped_model_name() {
    char *text;
    char *text_2;

    if ((uint32)((*(uint64 *)0x9200000848) - 4) < 0xFFFFFFFD)
        return 0;
    text = "a model";
    text_2 = "Mandy";
    if ((*(uint64 *)0x9200000848) == 2)
        text = "Vicky";
    if ((*(uint64 *)0x9200000848) != 1)
        text_2 = text;
    return (int64)translate_text(text_2);
}

// Restores the model map value and model info field changed by a soft swap.
int64 restore_soft_swap_model_map(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    int value_1;
    int64 value_2, result;
    int *item_table_value;
    int *item_table_value_2;

    item_table_value = (int *)find_item_table_value(arg_1);
    item_table_value_2 = item_table_value;
    if (item_table_value)
        value_1 = *item_table_value;
    else
        value_1 = 0;
    if (arg_4)
        value_2 = AT(uint64, arg_4, 96);
    else
        LOW32(value_2) = 0;
    result = write_log_line("soft swap undo: map slot %x %x -> %x, info %x +0x60 %x -> %x", (uint32)item_table_value, value_1, arg_3, arg_4,
                            value_2, arg_2);
    if (item_table_value_2)
        *item_table_value_2 = arg_3;
    if (arg_4 && AT(uint64, arg_4, 96) == arg_1) {
        result = get_protagonist_index(arg_4);
        if ((int)result < 0)
            AT(uint64, arg_4, 96) = arg_2;
    }
    return result;
}

// Swaps the protagonist's model and voice to the other one through model info edits.
int64 apply_soft_character_swap(uint32 arg_1, int64 arg_2, int64 arg_3, int64 table_object, int arg_4) {
    int64 value_1, current_swap_outfit_table, value_2, current_local_player_slot_table, current_swap_slot_table, value_4, value_5,
        current_soft_swap_voice_records, table_object_2, k, value_13;
    int value_3, value_6, value_9, value_11, j, value_12;
    uint32 value_7;
    uint64 value_8, i;
    bool value_10;
    int *pointer_1;
    int *pointer_2;
    char *text;
    char *text_2;
    const char *text_3;
    char *text_4;
    uint8 *text_5;
    int *pointer_3;

    value_1 = arg_1;
    current_swap_outfit_table = swap_outfit_table;
    value_2 = 38LL * arg_1;
    *(uint128 *)&character_swap_records[value_2 + 30] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 34] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 24] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 28] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 16] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 20] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 8] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 12] = 0u;
    *(uint128 *)&character_swap_records[value_2] = 0u;
    *(uint128 *)&character_swap_records[value_2 + 4] = 0u;
    *(uint32 *)(current_swap_outfit_table + 544LL * arg_1) = 0;
    pointer_3 = &character_swap_records[value_2];
    clear_swap_record(arg_1);
    current_local_player_slot_table = local_player_slot_table;
    value_3 = arg_4;
    value_13 = arg_3;
    *(uint64 *)&character_swap_records[value_2 + 2] = *(uint64 *)(local_player_slot_table + 12 * value_1);
    *(uint64 *)&character_swap_records[value_2 + 4] = arg_2;
    character_swap_records[value_2 + 10] = AT(uint32, table_object, 92);
    character_swap_records[value_2 + 11] = AT(uint32, arg_3, 92);
    *(uint64 *)&character_swap_records[value_2 + 30] = arg_3;
    character_swap_records[value_2] = 1;
    current_swap_slot_table = swap_slot_table;
    value_4 = 2308 * value_1;
    character_swap_records[value_2 + 14] = *(uint32 *)(current_local_player_slot_table + 12 * value_1 + 8);
    character_swap_records[value_2 + 15] = value_3;
    AT(uint32, current_swap_slot_table, value_4) = 0;
    *(uint32 *)(current_swap_slot_table + value_4 + 8) = 0;
    value_5 = 328 * value_1;
    current_soft_swap_voice_records = soft_swap_voice_records;
    *(uint32 *)(soft_swap_voice_records + 328 * value_1) = 0;
    if (table_object == arg_3) {
        write_log_line("soft swap voice: the protagonist's model info not found, voice not copied", 0.0);
        value_7 = arg_1;
    } else {
        pointer_1 = (int *)(value_5 + current_soft_swap_voice_records);
        value_6 = 120274932;
        value_7 = arg_1;
        pointer_2 = pointer_1;
        if (!arg_1)
            value_6 = -799506017;
        value_8 = 0;
        value_9 = 0;
        while (value_8 <= 0x3F8) {
            if (value_9 >= 6) {
                value_11 = AT(uint32, value_13, 612);
                goto LABEL_27;
            }
            value_10 = 0;
            if ((value_8 & 4) == 0 && (uint64)(AT(uint64, table_object, value_8) - 188809216LL) <= 0x1FFFF)
                value_10 = (uint64)(AT(uint64, value_13, value_8) - 188743672LL) < 0x40008;
            if ((value_8 & 0x3F4) != 0x60 && (value_8 == 380 || value_10 || AT(uint32, table_object, value_8) == value_6)) {
                patch_voice_info_field(pointer_2, table_object, value_13, value_8, 4 * value_10 + 4);
                value_9 = *pointer_2;
            }
            value_8 += 4LL;
        }
        value_11 = AT(uint32, value_13, 612);
        if (!value_9) {
            value_12 = AT(uint32, value_13, 612);
            write_log_line("soft swap voice: personality %x not in the protagonist's model info: dump", value_6);
            for (i = 0; i <= 0x1FF; i += 32LL) {
                for (j = 0; j != 2; ++j) {
                    table_object_2 = value_13;
                    text = "T";
                    if (!j) {
                        table_object_2 = table_object;
                        text = "P";
                    }
                    write_log_line("%s+%x %x %x %x %x", text, i, AT(uint64, table_object_2, i), *(uint64 *)(table_object_2 + i + 8),
                                   *(uint64 *)(table_object_2 + i + 16), 0.0, *(uint64 *)(table_object_2 + i + 24));
                }
            }
            value_7 = arg_1;
            value_11 = value_12;
        }
    LABEL_27:
        value_5 = 328 * value_1;
        if (value_11 == -156825994) {
            for (k = 0; k != 10; ++k)
                patch_voice_info_field(pointer_2, table_object, value_13, player_data_271420[2 * k], player_data_271420[2 * k + 1]);
        }
    }
    publish_soft_swap_state(value_7);
    text_2 = "Jason";
    text_3 = "ON for Jason: now load a save";
    if (!value_7) {
        text_2 = "Lucia";
        text_3 = "ON for Lucia: now load a save";
    }
    write_log_line("soft swap ON: %s %x -> body %x", text_2, *((uint64 *)pointer_3 + 1), arg_2);
    write_log_line("soft swap ON: map value %x -> %x", pointer_3[10], pointer_3[11]);
    write_log_line("soft swap ON: info %x +0x60: %x -> %x, protagonist head %x", value_13, AT(uint64, value_13, 96),
                   *((uint64 *)pointer_3 + 1), pointer_3[15]);
    text_4 = "ON (voice not found): load a save";
    if (AT(uint32, soft_swap_voice_records, value_5))
        text_4 = (char *)text_3;
    text_5 = translate_text(text_4);
    return set_soft_swap_status(text_5);
}

// Records and logs one changed field of the voice model info.
void patch_voice_info_field(int *pointer_1, int64 table_object, int64 arg_1, int arg_2, int16 arg_3) {
    int64 value_1, value_2, value_3;

    value_1 = *pointer_1;
    if (value_1 != 16) {
        *((uint16 *)pointer_1 + value_1 + 2) = arg_2;
        *((uint16 *)pointer_1 + value_1 + 18) = arg_3;
        *pointer_1 = value_1 + 1;
        if ((arg_3 & 8) != 0) {
            value_2 = AT(uint64, table_object, arg_2);
            *(uint64 *)&pointer_1[2 * value_1 + 50] = value_2;
            value_3 = AT(uint64, arg_1, arg_2);
        } else {
            value_2 = AT(uint32, table_object, arg_2);
            *(uint64 *)&pointer_1[2 * value_1 + 50] = value_2;
            value_3 = AT(uint32, arg_1, arg_2);
        }
        *(uint64 *)&pointer_1[2 * value_1 + 18] = value_3;
        write_log_line("soft swap voice: info +%x (%d B) %x -> %x", arg_2, arg_3 & 0xF, value_3, value_2);
    }
}

// Writes the soft swap values to shared memory for the loader.
int64 publish_soft_swap_state(uint32 arg_1) {
    int64 result, value_1;
    uint64 value_2;

    result = 2 * arg_1;
    value_1 = 38LL * arg_1;
    if (character_swap_records[value_1]) {
        *(uint64 *)(8 * result + 0x92000008D8LL) = *(uint64 *)&character_swap_records[value_1 + 4];
        value_2 = ((uint64) * (uint8 *)(soft_swap_voice_records + 328LL * arg_1) << 32) | (uint32)character_swap_records[value_1 + 10] |
                  0x5357320000000000LL;
    } else {
        *(uint64 *)(8 * result + 0x92000008D8LL) = 0;
        value_2 = 0;
    }
    *(uint64 *)(8 * result + 0x92000008D0LL) = value_2;
    return result;
}

// Returns 1 or 2 according to the current character's model.
int64 get_player_character_number(void) {
    int64 player_index;

    player_index = call_native_no_result_buffer(NATIVE_GET_PLAYER_INDEX, 0, 0);
    return (uint32)((uint32)call_native_no_result_buffer(NATIVE_VI_GET_PLAYER_CHARACTER_HASH, &player_index, 1) != 120274932) + 1;
}

// Undoes the temporary invincibility or visibility reason and logs.
int64 restore_visibility_after_swap(int64 entity) {
    int64 value_1, current_swap_hidden_state, result;

    if ((uint32)possession_state || swap_hidden_state) {
        value_1 = game_1A42400(entity);
        if ((uint32)possession_state == 0 || value_1 != 0) {
            current_swap_hidden_state = swap_hidden_state;
            if (swap_hidden_state) {
                if ((uint32)is_valid_pointer(value_1))
                    game_3AD2390(value_1 + 16, 3, current_swap_hidden_state);
            }
        } else {
            call_native_int(NATIVE_SET_ENTITY_VISIBLE, &swapped_player_ped, 3, 1, 0, 0);
        }
        result =
            write_log_line("invisible show direct %d key %x visible %d", possession_state, swap_hidden_state, AT(uint8, entity, 52) & 1);
        LOW32(possession_state) = 0;
        swap_hidden_state = 0;
    }
    return result;
}

// ============================================================================
//  Size Changing
// ============================================================================

// Restores the player's original size values and logs the reset.
int64 reset_player_size(int arg_1) {
    int64 entity, result, value_2, value_3;
    int value_1;

    entity = get_entity_from_handle(resized_player_handle);
    result = is_valid_pointer(entity);
    if ((uint32)result) {
        if (entity == resized_player_object) {
            value_1 = AT(uint32, entity, 156);
            if (value_1 == resized_player_model_value) {
                result = find_entity_physics_record(entity, value_1);
                if (!result)
                    return result;
                value_2 = result;
                result = is_size_override_intact(result);
                if ((uint32)result) {
                    if (arg_1)
                        correct_player_height_offset(AT(float, value_2, 48));
                    AT(uint8, value_2, 16) &= ~1u;
                    AT(uint32, value_2, 52) = player_int_2ceb4c;
                    game_5E8E190(value_2);
                    value_3 = game_4113B0(resized_player_model_value);
                    AT(uint8, value_3, 556) |= 0x20u;
                    result = write_log_line("player size reset");
                }
            }
        }
    }
    resized_player_object = 0;
    int_2ceb54 = 0;
    return result;
}

// Applies and maintains the chosen player size scale and height correction.
char update_player_size(int64 entity) {
    Vec128 vector_1, current_resized_player_scale_value, vector_2, vector_3, vector_4, vector_5, current_resized_player_scale_value_2,
        current_resized_player_scale_value_3, current_resized_player_scale_value_4, current_resized_player_scale_value_5, vector_6,
        vector_7, vector_8;
    int value_1, current_player_size_percent, wanted_player_size, value_2, current_player_size_percent_2, value_3, value_7,
        current_player_size_percent_3, wanted_player_size_2;
    int64 current_height_corrected_player, current_resized_player_object, entity_physics_record, entity_physics_record_2,
        entity_physics_record_3, entity_2, value_8, model_hash, entity_physics_record_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int128 wide_1, wide_2, wide_3;
    bool value_4, value_6;
    char value_5;
    uint64 buffer_1[3];

    if (player_size_percent < 100 || player_size_percent >= 3001) {
        value_1 = 3000;
        if (player_size_percent < 100)
            value_1 = 100;
        player_size_percent = value_1;
    }
    current_player_size_percent = player_size_percent;
    current_height_corrected_player = height_corrected_player;
    if (height_corrected_player) {
        height_corrected_player = 0;
        if (current_height_corrected_player == entity && (uint32)(menu_frame_counter - player_int_2ceb64) <= 3 &&
            AT(uint32, entity, 156) == height_corrected_model_value && get_entity_from_handle(&resized_player_handle) == entity &&
            !get_ped_vehicle(&resized_player_handle, buffer_1)) {
            if (find_entity_physics_record(entity, height_corrected_model_value)) {
                if ((uint32)is_player_standing_still()) {
                    LOW32(wide_3) = *(uint32 *)(*(uint64 *)(game_4113B0(height_corrected_model_value) + 2328) + 40LL);
                    call_native_vector_result(NATIVE_GET_ENTITY_COORDS, &resized_player_handle, 1, &model_hash);
                    if ((float)((float)((float)(*(float *)&model_hash - *(float *)&corrected_position_x) *
                                        (float)(*(float *)&model_hash - *(float *)&corrected_position_x)) +
                                (float)((float)(*((float *)&model_hash + 1) - *(float *)&corrected_position_y) *
                                        (float)(*((float *)&model_hash + 1) - *(float *)&corrected_position_y))) < 0.0024999999 &&
                        fabs(amount_6 - *(float *)&player_int_2ceb74) < 0.035 &&
                        *(float *)&wide_3 > (float)(*(float *)&corrected_player_height + -0.0020000001) &&
                        (float)(*(float *)&corrected_player_height + 0.0020000001) > *(float *)&wide_3) {
                        wide_1 = (uint32)wide_3;
                        *(float *)&wide_1 = *(float *)&wide_3 + *(float *)&player_height_offset_delta;
                        wide_2 = wide_1;
                        *(float *)&wide_2 = (float)(*(float *)&wide_3 + *(float *)&player_height_offset_delta) - amount_6;
                        amount_2 = fabs(*(float *)&wide_2);
                        if (amount_2 < 1.55 && amount_2 > 0.0040000002) {
                            amount_6 = amount_6 + *(float *)&wide_2;
                            wide_3 = wide_2;
                            call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &resized_player_handle, 8, &model_hash, 1, 0);
                            write_log_line("player size idle correction mm %d", (int)(float)(*(float *)&wide_3 * 1000.0));
                        }
                    }
                }
            }
        }
    }
    wanted_player_size = get_wanted_player_size();
    value_2 = 0;
    if (wanted_player_size)
        current_player_size_percent = resize_ride_state;
    current_resized_player_object = resized_player_object;
    LOW8(value_2) = wanted_player_size != 0;
    if (resized_player_object) {
        if (int_2ceb54 != value_2) {
            current_resized_player_object = 0;
            LOW8(entity_physics_record) = reset_player_size(0);
            if (resized_player_object)
                return entity_physics_record;
        }
    }
    LOW8(entity_physics_record) = current_player_size_percent == 100;
    if (current_resized_player_object)
        LOW8(entity_physics_record) = current_resized_player_object != entity;
    if ((uint8)entity_physics_record)
        return entity_physics_record;
    LOW32(wide_3) = AT(uint32, entity, 156);
    entity_physics_record = find_entity_physics_record(entity, wide_3);
    if (!entity_physics_record)
        return entity_physics_record;
    entity_physics_record_2 = entity_physics_record;
    current_player_size_percent_2 = current_player_size_percent;
    if (!resized_player_object)
        goto LABEL_28;
    LOW8(entity_physics_record) = wide_3;
    if (resized_player_model_value != (uint32)wide_3 ||
        (wanted_player_size_2 = wanted_player_size, LOW32(entity_physics_record) = is_size_override_intact(entity_physics_record_2),
         wanted_player_size = wanted_player_size_2, !(uint32)entity_physics_record)) {
        resized_player_object = 0;
    LABEL_28:
        if (current_player_size_percent == 100)
            return entity_physics_record;
        amount_1 = AT(float, entity_physics_record_2, 48);
        current_player_size_percent_2 = 0;
        LOW8(entity_physics_record) = 1;
        goto LABEL_41;
    }
    amount_1 = AT(float, entity_physics_record_2, 48);
    if (current_player_size_percent == 100) {
        if ((float)((float)(amount_1 * 2.0) + 0.000099999997) >= *(float *)&resized_player_scale_value) {
            LOW8(entity_physics_record) = reset_player_size(1);
            return entity_physics_record;
        }
        LOW8(current_player_size_percent_2) = 1;
    } else {
        current_player_size_percent_2 = 0;
    }
    LOW8(entity_physics_record) = 0;
LABEL_41:
    if (amount_1 >= 0.5 && amount_1 <= 1.5) {
        value_3 = 100;
        if (wanted_player_size)
            value_3 = 10;
        if (current_player_size_percent >= value_3 && current_player_size_percent < 3001) {
            vector_8.m128_f32[0] = amount_1;
            wanted_player_size_2 = wanted_player_size;
            if ((uint8)entity_physics_record) {
                value_4 = (AT(uint8, entity_physics_record_2, 16) & 1) == 0;
                entity_physics_record_4 = entity_physics_record_2;
                if (!value_4)
                    return entity_physics_record;
                get_entity_script_handle(entity, &resized_player_handle);
                entity_physics_record = get_entity_from_handle(&resized_player_handle);
                if (entity_physics_record != entity)
                    return entity_physics_record;
                current_player_size_percent_3 = current_player_size_percent_2;
                value_5 = wanted_player_size_2 != 0;
                LOW8(entity_physics_record) = get_ped_vehicle(&resized_player_handle, buffer_1) == 0;
                if (value_5 == (uint8)entity_physics_record)
                    return entity_physics_record;
                entity_physics_record_3 = entity_physics_record_4;
                resized_player_object = entity;
                int_2ceb54 = value_2;
                vector_1 = (Vec128)vector_8.m128_u32[0];
                resized_player_model_value = wide_3;
                player_long_2ceb30 = entity_physics_record_4;
                current_resized_player_scale_value = (Vec128)vector_8.m128_u32[0];
                player_int_2ceb4c = AT(uint32, entity_physics_record_4, 52);
                resized_player_scale_value = vector_8.m128_i32[0];
            } else {
                current_player_size_percent_3 = current_player_size_percent_2;
                entity_physics_record_3 = entity_physics_record_2;
                value_6 = wanted_player_size_2 != 0;
                if (value_6 == (get_ped_vehicle(&resized_player_handle, buffer_1) == 0)) {
                    LOW8(entity_physics_record) = reset_player_size(0);
                    return entity_physics_record;
                }
                current_resized_player_scale_value = (Vec128)(uint32)resized_player_scale_value;
                vector_1 = (Vec128)vector_8.m128_u32[0];
            }
            vector_2.m128_f32[0] = (float)((float)current_player_size_percent / 100.0) * vector_1.m128_f32[0];
            if (current_resized_player_scale_value.m128_f32[0] == vector_2.m128_f32[0]) {
                LOW8(entity_physics_record) = (uint8)remember_scaled_entity(entity, wide_3, vector_2.m128_f32[0]);
            } else {
                amount_3 = vector_1.m128_f32[0];
                if (((integrity_block_frame != 0) & (uint8)current_player_size_percent_3) == 0) {
                    vector_3.m128_i32[0] = 1048576000;
                    vector_3.m128_i32[1] = 1048576000;
                    vector_3.m128_i32[2] = 1048576000;
                    vector_3.m128_i32[3] = 1048576000;
                    vector_4.m128_i32[0] = 1028443341;
                    vector_4.m128_i32[1] = 1028443341;
                    vector_4.m128_i32[2] = 1028443341;
                    vector_4.m128_i32[3] = 1028443341;
                    vector_5 = vector_1;
                    vector_5.m128_f32[0] = vector_1.m128_f32[0] + vector_1.m128_f32[0];
                    amount_3 = vector_1.m128_f32[0] *
                               v_blendvps(vector_4, vector_3, v_cmpless(vector_5, current_resized_player_scale_value)).m128_f32[0];
                }
                if (!wanted_player_size_2) {
                    current_resized_player_scale_value_2 = current_resized_player_scale_value;
                    current_resized_player_scale_value_2.m128_f32[0] = current_resized_player_scale_value.m128_f32[0] + amount_3;
                    current_resized_player_scale_value_3 = current_resized_player_scale_value_2;
                    current_resized_player_scale_value_3.m128_f32[0] =
                        (float)(current_resized_player_scale_value.m128_f32[0] + amount_3) + 0.0000099999997;
                    vector_2 = v_blendvps(v_blendvps(current_resized_player_scale_value_2, vector_2,
                                                     v_cmpnltss(current_resized_player_scale_value_3, vector_2)),
                                          vector_2, v_cmpnless(vector_1, current_resized_player_scale_value));
                }
                amount_4 = current_resized_player_scale_value.m128_f32[0] - amount_3;
                current_resized_player_scale_value_4 = current_resized_player_scale_value;
                current_resized_player_scale_value_4.m128_f32[0] = amount_4;
                current_resized_player_scale_value_5 = current_resized_player_scale_value_4;
                current_resized_player_scale_value_5.m128_f32[0] = amount_4 + -0.0000099999997;
                vector_6 = vector_1;
                vector_6.m128_f32[0] = vector_1.m128_f32[0] + vector_1.m128_f32[0];
                vector_7 = v_blendvps(
                    vector_2,
                    v_blendvps(vector_2, current_resized_player_scale_value_4, v_cmpltss(vector_2, current_resized_player_scale_value_5)),
                    v_cmpltss(vector_6, current_resized_player_scale_value));
                vector_8 = vector_7;
                if (!wanted_player_size_2) {
                    correct_player_height_offset(vector_8.m128_f32[0]);
                    vector_7.m128_i32[0] = vector_8.m128_i32[0];
                }
                entity_2 = entity;
                value_7 = wide_3;
                AT(uint32, entity_physics_record_3, 52) = vector_7.m128_i32[0];
                resized_player_scale_value = vector_7.m128_i32[0];
                remember_scaled_entity(entity_2, value_7, vector_7.m128_f32[0]);
                AT(uint8, entity_physics_record_3, 16) |= 1u;
                game_5E8E190(entity_physics_record_3);
                value_8 = game_4113B0(value_7);
                amount_5 = vector_8.m128_f32[0];
                AT(uint8, value_8, 556) |= 0x20u;
                LOW8(entity_physics_record) = write_log_line("player size request %d scale x10000 %d", current_player_size_percent,
                                                             (int)(float)((float)(amount_5 * 10000.0) + 0.5));
            }
        }
    }
    return entity_physics_record;
}

// Checks that the tracked object still holds the size value the menu wrote.
int64 is_size_override_intact(int64 arg_1) {
    int64 result;

    result = 0;
    if (resized_player_object && arg_1 == player_long_2ceb30 && (AT(uint8, arg_1, 16) & 1) != 0)
        return v_cmpeqss((Vec128)(uint32)resized_player_scale_value, (Vec128)AT(uint32, arg_1, 52)).m128_u8[0] & 1;
    return result;
}

// Adjusts the standing height after scaling while the player is steady.
int64 correct_player_height_offset(float amount_1) {
    int64 result, value_1;
    float amount_2, amount_3, amount_4;
    int value_2, value_3, value_4;

    result = game_4113B0(resized_player_model_value);
    if (*(float *)&resized_player_scale_value > 0.0) {
        value_1 = result;
        result = AT(uint64, result, 2328);
        amount_2 = AT(float, result, 40);
        if (amount_2 > 0.0 && amount_2 < 100.0 && fabs((float)(AT(float, value_1, 120) - AT(float, value_1, 1592)) - amount_2) < 0.035 &&
            amount_1 <= 45.0 && amount_1 >= 0.5 && AT(float, value_1, 1624) > 0.75) {
            amount_3 = *(float *)&resized_player_scale_value;
            amount_4 = AT(float, result, 40);
            value_3 = AT(uint32, value_1, 120);
            value_4 = AT(uint32, value_1, 1592);
            result = is_player_standing_still();
            if ((uint32)result) {
                height_corrected_player = resized_player_object;
                height_corrected_model_value = resized_player_model_value;
                result = (uint32)menu_frame_counter;
                player_int_2ceb64 = menu_frame_counter;
                corrected_position_x = AT(uint32, value_1, 112);
                value_2 = AT(uint32, value_1, 116);
                player_height_offset_delta = value_4;
                player_int_2ceb74 = value_3;
                corrected_position_y = value_2;
                *(float *)&corrected_player_height = amount_4 * (float)(amount_1 / amount_3);
            }
        }
    }
    return result;
}

// ============================================================================
//  Protection And Stats
// ============================================================================

// Makes a ped unhurtable and saves what it was before.
int64 protect_ped_from_harm(int128 *pointer_1, int64 arg_1, uint32 arg_2, int arg_3, double amount_1) {
    int value_1, is_valid_2, is_valid_3, value_8, is_valid_4, value_9, value_13, value_20;
    int64 value_2, value_3, value_4, value_5, value_6, is_valid, value_7, value_12, result, value_15, is_valid_5, value_16, value_17,
        value_18;
    uint64 value_10;
    char value_11;
    uint32 value_14, value_19;
    int128 wide_1, wide_2, wide_3, wide_4;
    Vec256 vector_1, vector_2;
    int128 *pointer_2;
    int128 *pointer_3;
    uint16 *pointer_4;

    pointer_2 = pointer_1;
    value_1 = *((uint32 *)pointer_1 + 4);
    value_20 = arg_3;
    value_2 = game_11A4EB0(value_1, amount_1);
    value_3 = *((uint32 *)pointer_2 + 4);
    value_18 = value_2;
    value_4 = game_9F3320(value_3);
    if ((uint32)is_valid_pointer(value_4))
        value_5 = AT(uint64, value_4, 32);
    else
        value_5 = 0;
    value_6 = value_18;
    value_19 = arg_2;
    value_15 = value_5;
    if (arg_2) {
        value_16 = arg_1;
        is_valid = (uint32)is_valid_pointer(value_18);
        is_valid_2 = is_valid_pointer(value_5);
        value_7 = value_18;
        is_valid_3 = is_valid_2;
        is_valid_5 = is_valid;
        *((uint8 *)pointer_2 + 53) = is_valid + 2 * is_valid_2;
        if ((uint32)is_valid) {
            *((uint32 *)pointer_2 + 5) = AT(uint32, value_7, 16);
            *((uint32 *)pointer_2 + 6) = AT(uint32, value_7, 20);
            *((uint64 *)pointer_2 + 5) = AT(uint64, value_7, 24);
        }
        *((uint32 *)pointer_2 + 7) = get_ped_weapon_value(value_16);
        if (is_valid_3)
            value_8 = AT(uint32, value_5, 180);
        else
            value_8 = 6;
        pointer_3 = pointer_2;
        *((uint32 *)pointer_2 + 12) = value_8;
        pointer_4 = (uint16 *)&player_data_268446;
        value_10 = 0;
        value_11 = 0;
        while (2 * (uint64)((*(uint64 *)0x9200000834) >> 7) + 4 > value_10) {
            value_12 = *pointer_4;
            wide_4 = *pointer_3;
            value_17 = value_12;
            memset(&vector_2, 0, sizeof(vector_2));
            call_native_guarded(NATIVE_GET_PED_CONFIG_FLAG, &wide_4, 3u, &vector_2);
            ++pointer_4;
            value_13 = ((LOW8(vector_2.m256_f32[0]) ^ (value_10 >= 4)) & 1) << value_10;
            ++value_10;
            value_11 |= value_13;
        }
        *((uint8 *)pointer_3 + 52) = value_11;
        value_9 = value_20;
        value_6 = value_18;
        is_valid_4 = is_valid_5;
        pointer_2 = pointer_3;
    } else {
        is_valid_4 = is_valid_pointer(value_18);
        value_9 = value_20;
    }
    if (is_valid_4 && ((AT(uint16, value_6, 16) & 0xFFF) != 0 || AT(uint32, value_6, 20) || AT(uint64, value_6, 24))) {
        *(uint128 *)vector_2.m256_f32 = *pointer_2;
        *(uint128 *)&vector_2.m256_f32[4] = 0u;
        call_native_guarded(NATIVE_SET_ENTITY_PROOFS, &vector_2, 4u, &wide_4);
        *(uint64 *)&vector_2.m256_f32[4] = 1;
        call_native_guarded(NATIVE_SET_ENTITY_CAN_BE_DAMAGED, &vector_2, 3u, &wide_4);
        AT(uint32, value_6, 20) = 0;
        AT(uint64, value_6, 24) = 0;
    }
    if ((uint32)is_valid_pointer(value_15) && AT(int, value_15, 180) <= 5) {
        *(uint128 *)vector_2.m256_f32 = *pointer_2;
        call_native_guarded(NATIVE_RESET_PED_MENTAL_STATE, &vector_2, 2u, &wide_4);
    }
    result = set_ped_protection_flags(pointer_2, *((uint8 *)pointer_2 + 52), 0);
    value_14 = value_19;
    if (!value_9) {
        if (player_protection_mode) {
            result = value_19 | *((uint32 *)pointer_2 + 9);
            if (value_19 | *((uint32 *)pointer_2 + 9)) {
                wide_2 = 0u;
                wide_3 = 0u;
                memset(&vector_1, 0, sizeof(vector_1));
                call_native_guarded(NATIVE_PLAYER_PED_ID, 0, 0, &wide_2);
                *(uint128 *)&vector_2.m256_f32[4] = *pointer_2;
                *(uint128 *)vector_2.m256_f32 = wide_2;
                result = call_native_guarded(NATIVE_GET_RELATIONSHIP_BETWEEN_PEDS, &vector_2, 4u, &vector_1);
                if (LOW32(vector_1.m256_f32[0]) <= 2) {
                    wide_1 = *pointer_2;
                    *(uint64 *)&wide_4 = 0;
                    *(uint128 *)vector_2.m256_f32 = wide_1;
                    call_native_guarded(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &vector_2, 2u, &wide_4);
                    result = (uint32)player_protection_mode;
                    if (player_protection_mode != (uint32)wide_4) {
                        if (!*((uint32 *)pointer_2 + 9))
                            *((uint32 *)pointer_2 + 9) = wide_4;
                        *(uint64 *)&vector_2.m256_f32[4] = result;
                        result = call_native_guarded(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, &vector_2, 3u, &wide_4);
                    }
                }
            }
        }
        if (value_14) {
            if (player_int_2e0ddc) {
                wide_2 = 0u;
                wide_3 = 0u;
                memset(&vector_1, 0, sizeof(vector_1));
                *(uint128 *)vector_2.m256_f32 = *pointer_2;
                call_native_guarded(NATIVE_GET_PERSCHAR_INDEX_FROM_PED_INDEX, &vector_2, 2u, &wide_2);
                result = wide_2;
                if (wide_2 != 0) {
                    *(uint128 *)vector_2.m256_f32 = wide_2;
                    call_native_guarded(NATIVE_GET_PERSCHAR_INFO_HASH, &vector_2, 2u, &vector_1);
                    result = *(uint64 *)vector_1.m256_f32;
                    if (LOW32(vector_1.m256_f32[0])) {
                        *((uint32 *)pointer_2 + 8) = LOW32(vector_1.m256_f32[0]);
                        *(uint128 *)vector_2.m256_f32 = (uint32)result;
                        call_native_guarded(NATIVE_SET_PERSCHAR_CAN_BE_KILLED, &vector_2, 2u, &wide_4);
                        return write_log_line("hurt protected: story character %x can be killed", *((uint32 *)pointer_2 + 8));
                    }
                }
            }
        }
    }
    return result;
}

// Restores the protection settings saved for a ped.
int64 remove_ped_protection(int128 *pointer_1, double amount_1) {
    int64 entity, entity_2, value_2, value_4, value_5, value_6;
    int value_1, value_3;
    int128 wide_1;
    uint8 buffer_1[64];

    entity = get_entity_from_handle(pointer_1);
    if (entity) {
        value_1 = AT(uint32, entity, 156);
        entity_2 = entity;
        if (value_1 == *((uint32 *)pointer_1 + 4)) {
            value_2 = game_11A4EB0(value_1, amount_1);
            if ((uint32)is_valid_pointer(value_2) && (*((uint8 *)pointer_1 + 53) & 1) != 0) {
                value_3 = *((uint32 *)pointer_1 + 5);
                if ((value_3 & 0x10) != 0 && *((uint32 *)pointer_1 + 7) && !(uint32)get_ped_weapon_value(entity_2))
                    value_3 &= ~0x10u;
                AT(uint32, value_2, 16) = value_3;
                AT(uint32, value_2, 20) = *((uint32 *)pointer_1 + 6);
                AT(uint64, value_2, 24) = *((uint64 *)pointer_1 + 5);
            }
            if ((*((uint8 *)pointer_1 + 53) & 2) != 0) {
                value_4 = *((int *)pointer_1 + 12);
                if (value_4 <= 5) {
                    wide_1 = *pointer_1;
                    value_6 = value_4;
                    call_native_guarded(NATIVE_SET_PED_MIN_INJURY_LEVEL, &wide_1, 3u, buffer_1);
                }
            }
            set_ped_protection_flags(pointer_1, *((uint8 *)pointer_1 + 52), 1);
            value_5 = *((uint32 *)pointer_1 + 9);
            if (*((uint32 *)pointer_1 + 9)) {
                wide_1 = *pointer_1;
                value_6 = value_5;
                call_native_guarded(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 3u, buffer_1);
            }
        }
    }
    if (*((uint32 *)pointer_1 + 8)) {
        wide_1 = *((uint32 *)pointer_1 + 8);
        call_native_guarded(NATIVE_SET_PERSCHAR_CAN_BE_KILLED, &wide_1, 2u, buffer_1);
    }
    return (int64)memset((Vec256 *)pointer_1, 0, 0x38u);
}

// Sets or clears six ped config flags.
int64 set_ped_protection_flags(int128 *pointer_1, int arg_1, int arg_2) {
    uint64 i;
    int64 value_1, result, value_3;
    uint8 value_2;
    int128 wide_1;
    int64 value_4;
    uint16 *pointer_2;
    uint8 buffer_1[32];

    pointer_2 = (uint16 *)&player_data_268446;
    for (i = 0; i != 6; ++i) {
        value_1 = *pointer_2;
        wide_1 = *pointer_1;
        value_3 = value_1;
        result = i >= 4;
        value_2 = _bittest(&arg_1, i);
        value_4 = arg_2 != (uint32)result;
        if (value_2)
            result = call_native_guarded(NATIVE_SET_PED_CONFIG_FLAG, &wide_1, 4u, buffer_1);
        ++pointer_2;
    }
    return result;
}

// Reads two stats of a selected group and bumps the menu revision when they change.
int64 update_stat_group_counter(uint32 arg_1, int arg_2) {
    int64 result, value_2, value_4;
    int value_1, value_3;
    char **pointer_1;

    int_2ca7d8 = arg_1;
    int_2ca7dc = data_240ed0[arg_1];
    result = 0xFFFFFFFFLL;
    int_2ca7e0 = arg_2;
    long_2ca7e8 = 0xFFFFFFFFLL;
    int_2ca7f0 = 2139081118;
    if (arg_1 >= 2) {
        value_1 = 0;
        value_2 = 0;
        value_3 = 0;
        pointer_1 = &(&pointer_222c50)[3 * (int)arg_1];
        while (value_2 != 2) {
            value_4 = *((uint32 *)pointer_1 + value_2 + 3);
            if (!*((uint32 *)pointer_1 + value_2 + 3))
                break;
            value_1 += call_native_with_arguments(NATIVE_COLLECTABLE_CATEGORY_GET_NUM_FOUND, 2u, value_4, 0, 0, 0);
            value_3 += call_native_with_arguments(NATIVE_COLLECTABLE_CATEGORY_GET_COUNT, 2u, value_4, 0, 0, 0);
            ++value_2;
        }
        result = (int64)stat_group_counters;
        if (value_1 != stat_group_counters[2 * arg_1] || value_3 != stat_group_counters[2 * arg_1 + 1]) {
            stat_group_counters[2 * arg_1] = value_1;
            stat_group_counters[2 * arg_1 + 1] = value_3;
            ++game_native_call_count;
        }
    }
    return result;
}

// Adds a parachute to the inventory if there is none.
int64 give_parachute(void) {
    int64 player_inventory, player_inventory_2;
    uint32 value_1;
    int parachutes;

    player_inventory = get_player_inventory();
    value_1 = 0;
    if (player_inventory) {
        player_inventory_2 = player_inventory;
        if ((int)count_parachutes(player_inventory) <= 0) {
            game_3AFC1E0(&player_data_2ebba0, player_inventory_2, 42421479, 1, 3163816904LL, 0);
            parachutes = count_parachutes(player_inventory_2);
            write_log_line("tw chute give: now %d", parachutes);
            return 1;
        }
    }
    return value_1;
}

// Sets invincibility and nine ped flags or proofs on or off.
int64 set_player_invincibility_and_proofs(int128 *pointer_1, int64 arg_1) {
    int64 result, value_1, value_2, value_3, value_4;
    int128 wide_1;

    wide_1 = *pointer_1;
    value_4 = 0;
    set_player_invincible(pointer_1, arg_1);
    value_3 = (uint32)arg_1;
    result = call_native_no_result_buffer(NATIVE_SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, &wide_1, 3);
    value_1 = 0;
    value_2 = 1065353216;
    if ((uint32)arg_1)
        value_2 = 0;
    while (value_1 != 9) {
        value_3 = data_27a012[value_1];
        value_4 = value_2;
        result = call_native_no_result_buffer(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, &wide_1, 4);
        ++value_1;
    }
    return result;
}

// Probably: finds a data block for the ped model and refills its encrypted values.
int64 refill_ped_model_stats(int64 arg_1) {
    int64 result, value_2, value_3, value_4;
    uint32 value_1;

    result = get_entity_from_handle((uint64 *)arg_1);
    if (result && AT(uint8, result, 48) == 3) {
        value_1 = AT(uint32, result, 156);
        value_2 = game_9F3320(value_1);
        if (value_2 && (value_3 = AT(uint64, value_2, 32)) != 0 && (value_4 = AT(uint64, value_3, 104)) != 0)
            refill_encrypted_stat_values(value_4);
        else
            game_530C3B0(value_1);
        result = game_5421A0(value_1);
        if (result)
            LOW8(result) = refill_encrypted_stat_values(result + 68912);
    }
    return result;
}

// Finds the ped's special ability meter entry and returns its index and two values.
int64 find_focus_meter(int64 tracked_entity_slot, uint32 *pointer_1, uint32 *pointer_2) {
    int64 entity, value_2, i;
    uint32 value_1;
    float *pointer_3;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    value_1 = -1;
    if (entity) {
        value_2 = game_9856F0(AT(uint32, entity, 156));
        if (value_2) {
            for (i = 0; i != 2; ++i) {
                pointer_3 = *(float **)(value_2 + 8 * i + 112);
                if (pointer_3 && *((uint32 *)pointer_3 + 30) == 2 && pointer_3[21] > 0.0) {
                    value_1 = i;
                    *pointer_1 = *((uint32 *)pointer_3 + 20);
                    *pointer_2 = *((uint32 *)pointer_3 + 21);
                    return value_1;
                }
            }
        }
    }
    return value_1;
}

// Sets or clears invincibility, removing the reason it added.
int64 set_player_invincible(int64 tracked_entity_slot, uint32 arg_1) {
    int64 entity, value_1, result, value_2;

    entity = get_entity_from_handle((uint64 *)tracked_entity_slot);
    if (entity)
        value_1 = game_1A42400(entity);
    else
        value_1 = 0;
    result = is_valid_pointer(value_1);
    if (!(uint32)result) {
        value_2 = arg_1;
        return call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)tracked_entity_slot, 3, value_2, 0, 0);
    }
    if (arg_1) {
        if (AT(uint32, value_1, 44))
            return result;
        player_invincibility_key = (uint32)get_zero_value() | 0x48391B8700000000LL;
        value_2 = 1;
        return call_native_int(NATIVE_SET_ENTITY_INVINCIBLE, (int128 *)tracked_entity_slot, 3, value_2, 0, 0);
    }
    if (player_invincibility_key) {
        game_3AD2390(value_1 + 16, 1, player_invincibility_key);
        player_invincibility_key = 0;
        return write_log_line("god off: %d reasons to be invincible left", AT(uint32, value_1, 44));
    }
    return result;
}

// Probably: decodes obfuscated maximums and writes them as current values.
char refill_encrypted_stat_values(int64 arg_1) {
    int64 value_1, value_2, value_3, value_9;
    char result;
    bool value_4;
    float decode_obfuscated_float_2, amount_1, decode_obfuscated_float_3, amount_2;
    uint32 value_5;
    uint64 value_6, i, value_8;
    int value_7;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_2 = AT(uint32, arg_1, 4);
    pointer_1 = *(uint32 **)(arg_1 + 8);
    result = pointer_1 == 0;
    if (pointer_1 != 0 && (uint32)(value_2 - 65) >= 0xFFFFFFC0) {
        value_9 = AT(uint8, arg_1, 84);
        value_3 = AT(uint64, arg_1, 8);
        value_8 = AT(uint32, arg_1, 4);
        while (1) {
            value_4 = value_2-- == 0;
            if (value_4)
                break;
            decode_obfuscated_float_3 = decode_obfuscated_float(value_3, 0xCu, 0x10u, 18, 3);
            decode_obfuscated_float_2 = decode_obfuscated_float(value_3, 0x1Cu, 0x20u, 17, 5) * decode_obfuscated_float_3;
            if (decode_obfuscated_float_2 > 0.0 && decode_obfuscated_float_2 < 1000000.0 &&
                decode_obfuscated_float(value_3, 0x14u, 0x18u, 17, 4) < decode_obfuscated_float_2) {
                value_5 = __ROR4__(AT(uint32, value_3, 24), 17);
                value_1 = value_5 ^ __ROR4__(__ROR4__(~LOW32(decode_obfuscated_float_2), 16), (value_5 & 0xF) + 4);
                AT(uint32, value_3, 20) = value_1;
            }
            value_3 += 68;
        }
        value_6 = value_8;
        if ((uint32)value_8 <= (uint32)value_9)
            value_7 = -1;
        else
            value_7 = pointer_1[17 * value_9];
        pointer_2 = pointer_1;
        amount_2 = AT(float, arg_1, 72);
        amount_1 = AT(float, arg_1, 80);
        while (1) {
            value_4 = value_6-- == 0;
            if (value_4)
                break;
            game_23FAE60(pointer_2);
            pointer_2 += 17;
        }
        pointer_3 = 0;
        for (i = 0; value_7 != -1 && i < value_8 && !pointer_3; ++i) {
            pointer_3 = 0;
            if (*pointer_1 == value_7)
                pointer_3 = pointer_1;
            pointer_1 += 17;
        }
        return game_23FB080(arg_1, pointer_3, value_1, value_8, amount_1, amount_2);
    }
    return result;
}

// Reapplies the saved ped state once if one is pending.
int64 restore_saved_ped_protection(void) {
    int64 result;

    if (ped_damage_multiplier_table) {
        result = apply_ped_protection_state(&block_2ee6e8, int_2ee6e0 == 0, AS_DOUBLE(int_2ee6f8), *(float *)&int_2ee6fc);
        ped_damage_multiplier_table = 0;
    }
    return result;
}

// Sets two ped config flags and one more native with the saved values.
int64 apply_ped_protection_state(int128 *pointer_1, uint32 arg_1, double amount_1, float amount_2) {
    int128 wide_1, wide_2;
    int64 value_1, value_2;
    float amount_3;
    uint8 buffer_1[44];

    wide_1 = *pointer_1;
    amount_3 = amount_2;
    wide_2 = wide_1;
    value_1 = 7;
    value_2 = LOW32(amount_1);
    call_native_guarded(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, &wide_2, 4u, buffer_1);
    value_1 = 8;
    value_2 = LOW32(amount_3);
    call_native_guarded(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, &wide_2, 4u, buffer_1);
    value_1 = arg_1;
    return call_native_guarded(NATIVE_SET_PED_CAN_ARM_IK, &wide_2, 3u, buffer_1);
}

// ============================================================================
//  Wanted Level
// ============================================================================

// Returns the requested player size when allowed, else zero.
int64 get_wanted_player_size(void) {
    int64 result;

    result = 0;
    if (!integrity_block_frame) {
        result = (uint32)resize_ride_state;
        if ((uint32)(resize_ride_state - 10) >= 0xBF)
            result = 0;
        if (ped_size_option)
            return 0;
    }
    return result;
}

// Calls the set wanted level native.
int64 set_wanted_level(int128 *pointer_1, int arg_1) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    return call_native_no_result_buffer(NATIVE_SET_WANTED_LEVEL_FOR_PED, &wide_1, 3);
}

extern Vec256 ymmword_2EAA68;

// Returns true if a never wanted or locked wanted switch is on.
int64 is_wanted_level_held(void) {
    return (int_2ea874 | LOW8(ymmword_2EAA68.m256_f32[0]) & 4) != 0;
}

// Raises the maximum if needed and sets the wanted level from 0 to 6.
int64 apply_chosen_wanted_level(int64 arg_1, int arg_2) {
    int value_1, value_2, wanted_level_points;

    value_1 = 0;
    if (arg_2 > 0)
        value_1 = arg_2;
    value_2 = 6;
    if (value_1 < 6)
        value_2 = value_1;
    if (arg_2 > 0 && value_2 > (int)call_native_no_result_buffer(NATIVE_GET_MAX_WANTED_LEVEL, 0, 0)) {
        if ((uint32)arg_2 < 6)
            wanted_level_points = get_wanted_level_points(value_2 + 1) - 1;
        else
            wanted_level_points = get_wanted_level_points(6);
        set_max_wanted_points(wanted_level_points);
    }
    return set_wanted_level((int128 *)arg_1, value_2);
}

// Clears police state for the player and sets wanted level zero.
int64 clear_wanted_level_completely(uint128 *job_entity) {
    int64 result, value_1, game_global_pointer, value_3, value_4, value_6, value_9, i, value_10, value_11;
    int is_entity_on_native_check_2, is_entity_on_native_check_3, value_2, value_5, value_7, value_12;
    int128 wide_1, wide_2, wide_3;
    uint32 value_8;
    int *pointer_1;
    int128 *pointer_2;

    result = get_entity_from_handle(job_entity);
    if (result) {
        value_1 = result;
        is_entity_on_native_check_2 = is_entity_on_native_check(job_entity);
        wide_1 = *job_entity;
        is_entity_on_native_check_3 = is_entity_on_native_check_2;
        pointer_2 = job_entity;
        wide_2 = wide_1;
        value_10 = 298468673;
        wide_3 = 0u;
        call_native_no_result_buffer(NATIVE_CLEAR_PED_LAW_RECORDS_FOR_FACTION, &wide_2, 5);
        call_native_no_result_buffer(NATIVE_DISCARD_CRIMES_OF_PED, &wide_2, 2);
        call_native_no_result_buffer(NATIVE_CLEAR_PLAYER_WANTED_LEVEL, &wide_2, 2);
        remove_police_incident(is_entity_on_native_check_3);
        value_2 = AT(uint32, value_1, 156);
        game_global_pointer = read_game_global_pointer(GAME_D174880);
        if (game_global_pointer) {
            value_3 = *(uint64 *)game_global_pointer;
            if (*(uint64 *)game_global_pointer) {
                value_4 = AT(uint64, game_global_pointer, 32);
                if (value_4) {
                    value_5 = value_2;
                    value_6 = AT(uint32, game_global_pointer, 8);
                    value_7 = AT(uint32, game_global_pointer, 40);
                    value_8 = AT(uint32, game_global_pointer, 12);
                    value_9 = 4096;
                    value_12 = value_5;
                    value_11 = value_6;
                    if (value_8 < 0x1000)
                        value_9 = value_8;
                    pointer_1 = (int *)(value_3 + 11308);
                    for (i = 0; value_9 != i; ++i) {
                        if ((value_7 & ~*(uint32 *)(value_4 + 4 * i)) == 0 && *(pointer_1 - 109) == value_5 && *(pointer_1 - 53) == 1) {
                            remove_police_incident(*pointer_1);
                            value_6 = value_11;
                            value_5 = value_12;
                        }
                        pointer_1 = (int *)((char *)pointer_1 + value_6);
                    }
                }
            }
        }
        value_10 = 0;
        call_native_no_result_buffer(NATIVE_CLEAR_PED_LAW_JURISDICTION, &wide_2, 3);
        return set_wanted_level(pointer_2, 0);
    }
    return result;
}

// Returns the player's current wanted level.
int64 get_wanted_level(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_no_result_buffer(NATIVE_GET_PLAYER_WANTED_LEVEL, &wide_1, 2);
}

// Probably: queries a native with an id and returns one field of the result.
int64 get_police_incident_id(int arg_1) {
    uint32 value_1;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint8 buffer_1[64];
    uint64 buffer_2[4];

    value_1 = 0;
    buffer_2[0] = arg_1;
    buffer_2[1] = buffer_1;
    buffer_2[2] = 0;
    wide_3 = 0u;
    wide_4 = 0u;
    wide_1 = 0u;
    wide_2 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    if (arg_1 != -1 && (call_native_no_result_buffer(NATIVE_GET_WANTED_INCIDENT_INFO, buffer_2, 3) & 1) != 0)
        return HIGH32(wide_1);
    return value_1;
}

// Probably: if the given id exists, calls a native to remove it.
int64 remove_police_incident(int arg_1) {
    int64 result;
    uint64 buffer_1[2];

    result = arg_1;
    buffer_1[0] = arg_1;
    buffer_1[1] = 0;
    if (arg_1 != -1) {
        result = call_native_no_result_buffer(NATIVE_IS_INCIDENT_VALID, buffer_1, 2);
        if ((result & 1) != 0)
            return call_native_no_result_buffer(NATIVE_DELETE_INCIDENT, buffer_1, 1);
    }
    return result;
}

// Calls a native that converts a wanted level into a value.
int64 get_wanted_level_points(int arg_1) {
    int64 text;

    text = arg_1;
    return call_native_no_result_buffer(NATIVE_GET_WANTED_LEVEL_THRESHOLD, &text, 1);
}

// Calls a set maximum wanted native with a points value.
int64 set_max_wanted_points(int arg_1) {
    int64 text;

    text = arg_1;
    return call_native_no_result_buffer(NATIVE_SET_MAX_WANTED_SCORE, &text, 1);
}

// Raises the wanted level to a minimum when that option is on.
void raise_wanted_to_minimum(int64 model_hash, int arg_1) {
    if (player_int_2cb168) {
        if ((int)get_wanted_level((int128 *)model_hash) < arg_1)
            apply_chosen_wanted_level(model_hash, arg_1);
    }
}

// ============================================================================
//  Wounds And Damage
// ============================================================================

// Tracks and removes the player's wounds and restores ones that were gone when switched back.
void update_wound_healing(uint64 *pointer_1) {
    int64 current_wound_healing_ped, entity, game_global_pointer, model_hash, current_wound_data_address, value_2, vehicle_type_data,
        value_3, value_4, value_5, value_6, i, value_12, j;
    int64 vehicle_part_definition, vehicle_part_definition_2, matching_wound, value_16, value_17, value_18, value_19,
        vehicle_part_definition_4, value_21, value_25, value_26, value_27, value_30, value_32;
    int64 value_39, value_40, value_46, vehicle_type_data_2, value_47, value_48, game_global_pointer_2, entity_2,
        current_wound_healing_ped_2, value_50, value_51, vehicle_type_data_3;
    bool value_1, is_wound_expired_2, value_20, value_35, value_36, value_37, value_43, value_52;
    int value_7, value_9, value_10, value_13, value_15, value_23, value_28, value_29, value_31, value_33, value_34, value_38, value_41,
        value_45;
    int value_49;
    int value_8;
    float amount_1, amount_2, amount_3, amount_4;
    uint32 value_11, value_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint64 value_22, k;
    int value_24;
    char value_42;
    uint8 value_44;
    Vec256 vector_1, vector_2;
    uint64 *vehicle_part_definition_3;
    Vec256 *pointer_2;
    void *matching_wound_2;
    uint8 buffer_1[28];
    uint64 *pointer_3;

    if (!pointer_1 || !is_wound_healing_enabled || is_wound_healing_blocked || wound_healing_mode == 1) {
        if (wound_healing_ped) {
            game_401050(GAME_EAB6F10);
            restore_ped_wounds(wound_data_address);
            restore_ped_wounds(wound_data_address + 20392);
            wound_healing_ped = 0;
            goto LABEL_7;
        }
        return;
    }
    if ((menu_frame_counter & 7) != 5)
        return;
    game_401050(GAME_EAB6F10);
    current_wound_healing_ped = wound_healing_ped;
    entity = get_entity_from_handle(pointer_1);
    wide_6 = 0u;
    wide_5 = 0u;
    memset(buffer_1, 0, sizeof(buffer_1));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    game_global_pointer = read_game_global_pointer(GAME_D17DB58);
    model_hash = get_model_hash_by_handle(pointer_1);
    game_global_pointer_2 = game_global_pointer;
    if (entity == 0 || model_hash == 0 || game_global_pointer == 0 || !(uint32)is_ped_safe_to_use(entity))
        goto LABEL_7;
    if (!current_wound_healing_ped || (value_1 = 1, *(uint64 *)current_wound_healing_ped != model_hash)) {
        current_wound_data_address = wound_data_address;
        value_1 = 1;
        value_2 = *(uint64 *)wound_data_address;
        if (*(uint64 *)wound_data_address != model_hash) {
            if (AT(uint64, wound_data_address, 20392) == model_hash || current_wound_healing_ped == wound_data_address) {
                value_2 = AT(uint64, wound_data_address, 20392);
                current_wound_data_address = wound_data_address + 20392;
            }
            value_1 = value_2 == model_hash;
        }
        current_wound_healing_ped = current_wound_data_address;
        wound_healing_ped = current_wound_data_address;
    }
    if (is_wound_healing_reset_requested)
        AT(uint32, current_wound_healing_ped, 24) = 0;
    if (!value_1 || is_wound_healing_reset_requested) {
        restore_ped_wounds(current_wound_healing_ped);
        *(uint64 *)current_wound_healing_ped = model_hash;
        is_wound_healing_reset_requested = 0;
    }
    AT(uint64, current_wound_healing_ped, 8) = *pointer_1;
    AT(uint64, current_wound_healing_ped, 16) = pointer_1[1];
    vehicle_type_data = get_vehicle_type_data(entity);
    value_3 = game_18563B0(AT(uint32, entity, 156));
    value_4 = AT(uint32, entity, 156);
    value_5 = value_3;
    entity_2 = entity;
    value_6 = game_9875E0(value_4);
    if (value_5) {
        for (i = 0; i != 2; ++i) {
            value_7 = *(uint32 *)(value_5 + 4 * i + 676);
            value_8 = *(uint32 *)(current_wound_healing_ped + 4 * i + 28);
            if (value_7 + 100 >= value_8) {
                if (value_7 <= 10000 && value_7 > value_8)
                    *(uint32 *)(current_wound_healing_ped + 4 * i + 28) = value_7;
            } else {
                value_9 = *(uint32 *)(current_wound_healing_ped + 4 * i + 36);
                value_10 = value_9;
                if (value_9 > value_7)
                    value_10 = value_7 + 1;
                if (!value_9)
                    value_10 = value_7 + 1;
                *(uint32 *)(current_wound_healing_ped + 4 * i + 36) = value_10;
                call_wound_slot_setter(i, value_5, value_8);
            }
        }
    }
    if (value_6) {
        amount_1 = AT(float, value_6, 2416);
        if (amount_1 <= 1.0) {
            amount_2 = AT(float, value_6, 2428);
            if (amount_1 > amount_2) {
                if (AT(uint32, current_wound_healing_ped, 44))
                    amount_2 = AT(float, current_wound_healing_ped, 48);
                AT(float, current_wound_healing_ped, 48) = amount_2;
                AT(uint32, current_wound_healing_ped, 44) = 1;
                AT(uint32, value_6, 2428) = AT(uint32, value_6, 2416);
            }
        }
    }
    if (vehicle_type_data) {
        value_11 = AT(uint32, vehicle_type_data, 5120);
        value_12 = 64;
        if (value_11 < 0x40)
            value_12 = value_11;
        value_13 = 0;
        for (j = 0; 40 * value_12 != j; j += 40) {
            if (*(float *)(vehicle_type_data + j + 28) > 0.0) {
                *(uint32 *)(vehicle_type_data + j + 28) = 0;
                value_13 = 1;
            }
        }
        value_52 = value_13 == 0;
    } else {
        value_52 = 1;
    }
    value_14 = 0;
    value_51 = current_wound_healing_ped + 52;
    value_49 = 0;
    pointer_3 = 0;
    current_wound_healing_ped_2 = current_wound_healing_ped;
    vehicle_type_data_3 = vehicle_type_data;
    while (1) {
        vehicle_part_definition = get_vehicle_part_definition(vehicle_type_data, value_14);
        if (!vehicle_part_definition)
            break;
        vehicle_part_definition_2 = vehicle_part_definition;
        vehicle_part_definition_3 = (uint64 *)vehicle_part_definition;
        matching_wound = find_matching_wound(current_wound_healing_ped, vehicle_part_definition);
        value_16 = *((uint32 *)vehicle_part_definition_3 + 156);
        if ((uint32)value_16 >= (*(uint64 *)GAME_D17DB54))
            value_17 = 0;
        else
            value_17 = *(uint64 *)(game_global_pointer_2 + 8 * value_16);
        if (!(uint32)is_valid_pointer(value_17) || AT(uint32, value_17, 4) || (vehicle_part_definition_3[16] & 4) != 0)
            goto LABEL_97;
        if (!matching_wound) {
            value_21 = AT(int, current_wound_healing_ped, 24);
            if (value_21 == 124)
                goto LABEL_97;
            value_22 = 0;
            value_23 = 0;
            value_50 = value_21;
            while (value_22 <= 0x1AF) {
                if (BYTE5(vehicle_part_definition_3[value_22 / 8 + 33])) {
                    value_24 = 1;
                    if (*(float *)&vehicle_part_definition_3[value_22 / 8 + 21] <= 0.0)
                        value_24 = !is_wound_expired((float *)&vehicle_part_definition_3[value_22 / 8 + 18]);
                } else {
                    value_24 = 0;
                }
                value_23 |= value_24;
                value_22 += 144LL;
            }
            if (!value_23) {
                current_wound_healing_ped = current_wound_healing_ped_2;
            LABEL_97:
                vehicle_type_data = vehicle_type_data_3;
                goto LABEL_98;
            }
            value_25 = value_50;
            value_26 = value_51;
            AT(uint32, current_wound_healing_ped_2, 24) = value_50 + 1;
            value_27 = 164 * value_25;
            wide_2 = *((uint32 *)vehicle_part_definition_3 + 2);
            wide_3 = *((uint32 *)vehicle_part_definition_3 + 29);
            wide_4 = *vehicle_part_definition_3;
            value_28 = *((uint32 *)vehicle_part_definition_3 + 156);
            LOW32(value_25) = *((uint32 *)vehicle_part_definition_3 + 33);
            value_29 = AT(uint32, value_17, 12);
            matching_wound = value_26 + value_27;
            *(uint128 *)(value_26 + value_27 + 96) = 0u;
            *(uint128 *)(value_26 + value_27 + 112) = 0u;
            *(uint128 *)(value_26 + value_27 + 64) = 0u;
            *(uint128 *)(value_26 + value_27 + 80) = 0u;
            *(uint128 *)(value_26 + value_27 + 32) = 0u;
            *(uint128 *)(value_26 + value_27 + 48) = 0u;
            AT(uint128, value_26, value_27) = 0u;
            *(uint128 *)(value_26 + value_27 + 16) = 0u;
            *(uint32 *)(value_26 + value_27 + 128) = 0;
            value_30 = value_26 + value_27;
            *(uint64 *)(value_26 + value_27 + 132) = wide_4;
            *(uint32 *)(value_26 + value_27 + 140) = wide_2;
            *(uint32 *)(value_26 + value_27 + 144) = 0;
            *(uint32 *)(value_26 + value_27 + 148) = wide_3;
            *(uint32 *)(value_26 + value_27 + 152) = value_28;
            *(uint32 *)(value_26 + value_27 + 156) = value_25;
            *(uint32 *)(value_26 + value_27 + 160) = 0;
            vehicle_part_definition_2 = entity_2;
            game_85519B0(value_30, entity_2, vehicle_part_definition_3, *(float *)&wide_2, *(float *)&wide_3);
            for (k = 0; k < 54; k += 18LL) {
                if (BYTE5(vehicle_part_definition_3[k + 33])) {
                    AT(uint32, matching_wound, 124) = vehicle_part_definition_3[k + 23];
                    AT(uint8, matching_wound, 160) = vehicle_part_definition_3[k + 34];
                    AT(uint32, matching_wound, 144) = vehicle_part_definition_3[k + 18];
                }
            }
            if ((value_29 & 0x402) != 0 && (*(uint64 *)GAME_D1C6644) > 0.0)
                AT(float, matching_wound, 28) = AT(float, matching_wound, 28) / (*(uint64 *)GAME_D1C6644);
            ++value_49;
        }
        value_18 = 18;
        value_19 = (matching_wound - value_51) % 164;
        *((uint8 *)vector_1.m256_f32 + (matching_wound - value_51) / 164) = 1;
        while ((uint64)(value_18 * 8 - 144) < 0x1B0) {
            if (BYTE5(vehicle_part_definition_3[value_18 + 15])) {
                amount_3 = *(float *)&vehicle_part_definition_3[value_18];
                if (amount_3 > (float)(AT(float, matching_wound, 144) + 5.0)) {
                    game_2BD4550(&vehicle_part_definition_3[value_18], vehicle_part_definition_2, value_19);
                    amount_3 = *(float *)&vehicle_part_definition_3[value_18];
                }
                *(float *)&value_50 = amount_3;
                LOW8(vehicle_part_definition_3[value_18 + 16]) = 1;
                is_wound_expired_2 = is_wound_expired((float *)&vehicle_part_definition_3[value_18]);
                wide_1 = (uint32)value_50;
                BYTE4(vehicle_part_definition_3[value_18 + 15]) |= is_wound_expired_2;
                AT(uint32, matching_wound, 144) = wide_1;
            }
            value_18 += 18;
        }
        if (AT(uint8, matching_wound, 162)) {
            *((uint32 *)vehicle_part_definition_3 + 29) = AT(uint32, matching_wound, 148);
            AT(uint8, matching_wound, 162) = 0;
        }
        *((uint8 *)vehicle_part_definition_3 + 128) |= 0x80u;
        value_20 = !value_52;
        current_wound_healing_ped = current_wound_healing_ped_2;
        amount_4 = (*(uint64 *)GAME_EBC53A4) - AT(float, matching_wound, 144);
        vehicle_type_data = vehicle_type_data_3;
        *((float *)vehicle_part_definition_3 + 164) = amount_4;
        if (value_20) {
            game_2BDC5B0(vehicle_type_data, vehicle_part_definition_3, value_19);
            game_2BD63C0(vehicle_type_data, vehicle_part_definition_3, 0);
        }
        vehicle_part_definition_4 = (int64)pointer_3;
        if (pointer_3) {
            if (*((uint32 *)vehicle_part_definition_3 + 24) < *((uint32 *)pointer_3 + 24))
                vehicle_part_definition_4 = (int64)vehicle_part_definition_3;
            pointer_3 = (uint64 *)vehicle_part_definition_4;
        } else {
            pointer_3 = vehicle_part_definition_3;
        }
    LABEL_98:
        ++value_14;
    }
    value_31 = AT(uint32, current_wound_healing_ped, 24);
    pointer_2 = &vector_1;
    value_32 = 0;
    value_33 = 0;
    while (164LL * (value_31 & (uint32) ~(AT(int, current_wound_healing_ped, 24) >> 31)) != value_32) {
        value_34 = 0;
        if (!LOW8(pointer_2->m256_f32[0]))
            value_34 = *(uint8 *)(current_wound_healing_ped + value_32 + 213) == 0;
        value_33 += value_34;
        pointer_2 = (Vec256 *)((char *)pointer_2 + 1);
        value_32 += 164;
    }
    value_35 = 0;
    value_36 = value_33 != 0;
    value_37 = value_33 <= value_49;
    value_38 = 0;
    if ((*(uint64 *)GAME_D18FAA6) == 512)
        value_35 = (game_blocking_state_flags & 8) == 0;
    value_39 = value_51;
    LOW8(value_15) = value_37 && value_36;
    value_40 = 0;
    value_41 = 0;
    while (2) {
        if (value_40 < value_31) {
            value_42 = *((uint8 *)vector_1.m256_f32 + value_40);
            value_43 = value_42 == 0;
            if (!(uint8)value_15)
                goto LABEL_112;
            if (value_42) {
                AT(uint8, value_39, 161) = 0;
                goto LABEL_116;
            }
            value_43 = 1;
            if (AT(uint8, value_39, 161)) {
            LABEL_112:
                AT(uint8, value_39, 161) = value_43;
                if (value_35 && value_43) {
                    value_44 = AT(uint8, value_39, 162);
                    if (value_44 < 4u || (menu_frame_counter & 0x1F8) == 0) {
                        value_45 = value_15;
                        value_50 = (uint32)(value_44 == 0) + value_38;
                        AT(uint8, value_39, 162) = (value_44 < 4u) + value_44;
                        AT(uint8, value_39, 163) = 1;
                        game_8556CB0(entity_2, value_39, (AT(uint32, value_39, 156) == 0) + AT(uint32, value_39, 156),
                                     AT(float, value_39, 144));
                        value_15 = value_45;
                        current_wound_healing_ped = current_wound_healing_ped_2;
                        value_38 = value_50;
                    }
                }
            LABEL_116:
                if (value_40 != value_41)
                    copy_memory((void *)(value_51 + 164LL * value_41), (const void *)value_39, 0xA4u);
                value_31 = AT(uint32, current_wound_healing_ped, 24);
                ++value_41;
            }
            ++value_40;
            value_39 += 164;
            continue;
        }
        break;
    }
    AT(uint32, current_wound_healing_ped, 24) = value_41;
    if (value_38)
        write_log_line("wounds: %d of %d were gone, back", value_38, value_41);
    value_46 = (int64)pointer_3;
    vehicle_type_data_2 = vehicle_type_data_3;
    if (pointer_3) {
        if (AT(uint32, vehicle_type_data_3, 5140) >= 0x7Du) {
            matching_wound_2 = (void *)find_matching_wound(current_wound_healing_ped, pointer_3);
            if (matching_wound_2) {
                value_47 = value_51;
                value_48 = AT(int, current_wound_healing_ped, 24) - 1LL;
                AT(uint32, current_wound_healing_ped, 24) = value_48;
                copy_memory(matching_wound_2, (const void *)(164 * value_48 + value_47), 0xA4u);
                game_302FFA0(vehicle_type_data_2, value_46);
            }
        }
    }
LABEL_7:
    game_401000(GAME_EAB6F10);
}

// Probably: writes a per-index float value on a ped, remembering it for two player slots.
int64 set_ped_damage_multiplier(int64 tracked_entity_slot, int arg_1, int arg_2) {
    uint32 value_1;
    int64 result;
    int value_2;

    value_1 = 0;
    if (arg_2)
        return call_native_int(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, (int128 *)tracked_entity_slot, 4, arg_1, value_1, 0);
    value_1 = 1065353216;
    if (is_invisibility_enabled && !is_player_control_blocked) {
        value_2 = 132224;
        value_1 = data_2443c8[!_bittest(&value_2, arg_1)];
    }
    if ((uint32)(arg_1 - 7) <= 1 && ((int *)&ped_damage_multiplier_table)[0] &&
        are_handles_equal(&block_2ee6e8, (uint64 *)tracked_entity_slot))
        ((int *)&ped_damage_multiplier_table)[arg_1 + 1] = value_1;
    if (!is_player_control_blocked)
        return call_native_int(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, (int128 *)tracked_entity_slot, 4, arg_1, value_1, 0);
    result = 138646;
    if (!_bittest((const int *)&result, arg_1))
        return call_native_int(NATIVE_SET_PED_DAMAGE_TYPE_MODIFIER, (int128 *)tracked_entity_slot, 4, arg_1, value_1, 0);
    return result;
}

// Writes a saved wound and damage snapshot back onto the ped and clears the record.
int64 restore_ped_wounds(int64 arg_1) {
    int64 entity, entity_2, vehicle_type_data, value_2, i, result, value_4, matching_wound, value_5;
    uint32 value_1;
    int value_3;
    uint64 j;
    int128 wide_1;

    entity = get_entity_from_handle((uint64 *)(arg_1 + 8));
    value_1 = 0;
    if (entity) {
        entity_2 = entity;
        vehicle_type_data = get_vehicle_type_data(entity);
        value_2 = game_18563B0(AT(uint32, entity_2, 156));
        value_5 = game_9875E0(AT(uint32, entity_2, 156));
        if (value_2) {
            for (i = 0; i != 2; ++i) {
                value_3 = *(uint32 *)(arg_1 + 4 * i + 36);
                if (value_3) {
                    if (value_3 <= *(uint32 *)(value_2 + 4 * i + 676))
                        call_wound_slot_setter(i, value_2, value_3 - 1);
                }
            }
        }
        if (value_5 && AT(uint32, arg_1, 44))
            AT(uint32, value_5, 2428) = AT(uint32, arg_1, 48);
    } else {
        vehicle_type_data = 0;
    }
    while (1) {
        result = get_vehicle_part_definition(vehicle_type_data, value_1);
        if (!result)
            break;
        value_4 = result;
        matching_wound = find_matching_wound(arg_1, result);
        if (matching_wound) {
            if (AT(uint8, matching_wound, 163)) {
                game_302FFA0(vehicle_type_data, value_4);
                --value_1;
            } else {
                for (j = 0; j < 0x1B0; j += 144LL) {
                    if (*(uint8 *)(value_4 + j + 269)) {
                        *(uint8 *)(value_4 + j + 272) = AT(uint8, matching_wound, 160);
                        *(uint8 *)(value_4 + j + 268) = 0;
                        wide_1 = (*(uint64 *)GAME_EBC53A4);
                        *(uint32 *)(value_4 + j + 156) = (*(uint64 *)GAME_EBC53A4);
                        *(uint32 *)(value_4 + j + 152) = wide_1;
                    }
                }
                AT(uint8, value_4, 128) &= ~0x80u;
            }
        }
        ++value_1;
    }
    AT(uint128, arg_1, 20) = 0u;
    AT(uint128, arg_1, 36) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
    return result;
}

// Calls one of two fixed game functions to set a ped damage slot.
int64 call_wound_slot_setter(int arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1;

    value_1 = 31762992;
    if (!arg_1)
        value_1 = 99164880;
    return ((int64 (*)(int64, uint64))value_1)(arg_2, arg_3);
}

// Finds a wound entry with the same type and nearly the same position.
int64 find_matching_wound(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    int64 i, result;

    value_1 = arg_1 + 164LL * AT(int, arg_1, 24) + 52;
    for (i = arg_1 + 184;; i += 164) {
        result = i - 132;
        if (i - 132 >= value_1)
            break;
        if (AT(uint32, i, 20) == AT(uint32, arg_2, 624) && fabs(*(float *)i - *(float *)arg_2) < 0.0099999998 &&
            fabs(AT(float, i, 4) - AT(float, arg_2, 4)) < 0.0099999998 && fabs(AT(float, i, 8) - AT(float, arg_2, 8)) < 0.0099999998) {
            return result;
        }
    }
    return 0;
}

// Checks whether a wound's age has passed its start time plus lifetime.
int64 is_wound_expired(float *pointer_1) {
    float amount_1, amount_2;
    int64 result;

    amount_1 = pointer_1[11];
    result = 0;
    if (amount_1 >= 0.0) {
        amount_2 = pointer_1[16];
        if (amount_2 >= 0.0)
            return *pointer_1 >= (float)(amount_1 + amount_2);
    }
    return result;
}

// ============================================================================
//  Ped Options
// ============================================================================

// Applies a toggle callback to the current ped and undoes it on the previous ped when it changes.
int64 apply_toggle_to_ped(int arg_1, int64 arg_2, uint64 *model_hash, void (*pointer_1)(uint64 *, int64), int arg_3) {
    int64 result;

    if (*(uint32 *)arg_2) {
        if (arg_1) {
            result = are_handles_equal((uint64 *)(arg_2 + 8), model_hash);
            if ((uint32)result) {
                if (!arg_3)
                    return result;
                pointer_1(model_hash, 2);
                goto LABEL_11;
            }
        }
        result = get_entity_from_handle((uint64 *)(arg_2 + 8));
        if (result)
            result = ((int64 (*)(int64, uint64))pointer_1)(arg_2 + 8, 0);
        *(uint32 *)arg_2 = 0;
    }
    if (!arg_1)
        return result;
    pointer_1(model_hash, 1);
LABEL_11:
    *(uint32 *)arg_2 = 1;
    AT(uint64, arg_2, 8) = *model_hash;
    result = model_hash[1];
    AT(uint64, arg_2, 16) = result;
    return result;
}

// Toggles ped config flag 3 and related behaviour, restoring the earlier flag value.
int64 set_ped_config_flag_option(int64 tracked_entity_slot, int arg_1) {
    int64 value_1;
    char value_2;
    int64 value_3;

    value_1 = 1;
    if (arg_1) {
        value_2 = 0;
        if (arg_1 == 1)
            player_int_2f4dd8 = call_native_int(NATIVE_GET_PED_CONFIG_FLAG, (int128 *)tracked_entity_slot, 3, 3, 0, 0) & 1;
        value_3 = 1;
    } else {
        value_2 = 1;
        value_3 = is_player_control_blocked != 0;
    }
    call_native_int(NATIVE_SET_PED_CAN_BE_KNOCKED_OFF_VEHICLE, (int128 *)tracked_entity_slot, 3, value_3, 0, 0);
    if (value_2)
        value_1 = (uint32)player_int_2f4dd8;
    return call_native_int(NATIVE_SET_PED_CONFIG_FLAG, (int128 *)tracked_entity_slot, 4, 3, value_1, 0);
}

// Probably: sets a small float value on the ped when on and zero when off.
int64 set_ped_float_option(int64 tracked_entity_slot, int arg_1) {
    int64 value_1;

    value_1 = 1028443341;
    if (!arg_1)
        value_1 = 0;
    return call_native_int(NATIVE_SET_PED_CAPSULE, (int128 *)tracked_entity_slot, 4, value_1, arg_1 != 0, 0);
}

// Probably: passes an on/off switch to a ped native.
int64 set_ped_bool_option(int64 tracked_entity_slot, int arg_1) {
    return call_native_int(NATIVE_DISABLE_PED_PAIN_AUDIO, (int128 *)tracked_entity_slot, 3, arg_1 != 0, 0, 0);
}

// Probably: flips a flag in the ped's internal data and calls a game function to refresh it.
int64 set_ped_animation_speed_flag(int64 arg_1, int arg_2) {
    int64 entity, ped_movement_data, result, value_3, value_4;
    int value_1, value_2;
    bool buffer_1[41];

    entity = get_entity_from_handle((uint64 *)arg_1);
    ped_movement_data = get_ped_movement_data(entity);
    result = is_valid_pointer(ped_movement_data);
    if ((uint32)result && (!arg_2 || !AT(uint32, ped_movement_data, 24))) {
        value_1 = 0;
        buffer_1[0] = arg_2 != 0;
        value_2 = AT(uint32, ped_movement_data, 26152);
        if (value_2) {
            value_3 = AT(uint64, ped_movement_data, 26160);
            value_4 = AT(uint64, ped_movement_data, 7856);
            result = is_valid_pointer(value_3);
            if ((uint32)result) {
                LOW8(value_1) = arg_2 != 0;
                if (AT(uint32, ped_movement_data, 24) != value_1 && (uint32)is_valid_pointer(value_4)) {
                    AT(uint8, value_4, 1162) = 1;
                    value_2 = AT(uint32, ped_movement_data, 26152);
                }
                result = game_2B2B600(value_2, value_3, buffer_1);
                if (AT(uint32, ped_movement_data, 24) != value_1)
                    AT(uint32, ped_movement_data, 84) = 0;
            }
        }
    }
    return result;
}

// Probably: switches a ped state on or off, skipping if a check native already says so.
int64 set_ped_state_toggle(int64 tracked_entity_slot, int arg_1) {
    int64 result;

    if (!arg_1)
        return call_native_int(NATIVE_SET_PED_USING_ACTION_MODE, (int128 *)tracked_entity_slot, 4, arg_1 != 0, 0xFFFFFFFFLL, 0);
    result = call_native_int(NATIVE_IS_PED_USING_ACTION_MODE, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
    if ((result & 1) == 0)
        return call_native_int(NATIVE_SET_PED_USING_ACTION_MODE, (int128 *)tracked_entity_slot, 4, arg_1 != 0, 0xFFFFFFFFLL, 0);
    return result;
}

// Probably: sets a ped float to a large value when on and back to default when off.
int64 set_ped_limit_value(int64 tracked_entity_slot, int arg_1) {
    int64 result, value_1;

    result = tracked_entity_slot;
    value_1 = 1203982336;
    if (arg_1)
        return call_native_int(NATIVE_SET_PED_MAX_TIME_UNDERWATER, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
    if (!int_2ee0b4) {
        value_1 = 3212836864LL;
        return call_native_int(NATIVE_SET_PED_MAX_TIME_UNDERWATER, (int128 *)tracked_entity_slot, 3, value_1, 0, 0);
    }
    return result;
}

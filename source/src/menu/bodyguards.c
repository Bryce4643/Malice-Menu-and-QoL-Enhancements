// ============================================================================
//  Bodyguards
//  Spawning, arming and commanding the bodyguards and the convoy of cars that
//  follows the player.
//
//  In this file:
//    Spawning And Removing                        8
//    Finding Guards                               5
//    Orders And Combat                            10
//    Convoy                                       9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Spawning And Removing
// ============================================================================

// Removes the map blip stored in a bodyguard record.
int64 release_guard_blip(int arg_1) {
    return remove_blip_if_possible((uint32 *)(bodyguard_handle_list + 104LL * arg_1 + 96));
}

// Releases a stored ped and removes its record from the list.
int64 release_guard_record(int arg_1) {
    int64 value_1, entity, entity_2, result, value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    int128 tracked_entity_slot[4];

    value_1 = arg_1;
    wide_1 = *(uint128 *)(tracked_prop_list + 72LL * arg_1 + 8232);
    wide_3 = *(uint128 *)(tracked_prop_list + 72LL * arg_1 + 8264);
    wide_2 = *(uint128 *)(tracked_prop_list + 72LL * arg_1 + 8248);
    tracked_entity_slot[0] = *(uint128 *)(tracked_prop_list + 72LL * arg_1 + 8216);
    tracked_entity_slot[1] = wide_1;
    tracked_entity_slot[2] = wide_2;
    tracked_entity_slot[3] = wide_3;
    value_3 = *(uint64 *)(tracked_prop_list + 72LL * arg_1 + 8280);
    entity = get_entity_from_handle(tracked_entity_slot);
    if (entity) {
        entity_2 = entity;
        if ((uint32)is_ped_safe_to_use(entity)) {
            if (!is_entity_script_owned(entity_2))
                call_entity_task_native(tracked_entity_slot);
            call_native_int(NATIVE_REMOVE_ALL_NO_COLLISION_ENTITIES, tracked_entity_slot, 2, 0, 0, 0);
            if (BYTE4(value_3))
                call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, tracked_entity_slot, 3, 0, 0, 0);
            if (BYTE5(value_3))
                call_native_int(NATIVE_SET_PED_CONFIG_FLAG, tracked_entity_slot, 4, 67, 0, 0);
        }
    }
    marked_prop_count -= arg_1 < marked_prop_count;
    result = tracked_prop_count - 1LL;
    value_2 = 72LL * arg_1 + tracked_prop_list + 8288;
    --tracked_prop_count;
    while (value_1 < result) {
        ++value_1;
        *(uint64 *)(value_2 - 8) = AT(uint64, value_2, 64);
        wide_5 = AT(uint128, value_2, 16);
        wide_4 = *(uint128 *)value_2;
        wide_6 = AT(uint128, value_2, 48);
        *(uint128 *)(value_2 - 40) = AT(uint128, value_2, 32);
        *(uint128 *)(value_2 - 40 + 16) = wide_6;
        *(uint128 *)(value_2 - 72) = wide_4;
        *(uint128 *)(value_2 - 72 + 16) = wide_5;
        value_2 += 72;
    }
    return result;
}

// Deletes one bodyguard with its blip and clears its records.
int64 remove_bodyguard_slot(uint32 tracked_entity_slot) {
    int64 result, current_picked_up_entity_records, value_1, value_2, entity, current_bodyguard_handles, value_3, spawned_entity_state,
        entity_2, value_6, value_7, entity_3, spawned_entity_slot;
    int current_scaled_bodyguard_mask, ped_relationship_group_hash, guard_mode_value, value_4, value_5;
    uint64 job_entity[3];

    result = 0;
    if (tracked_entity_slot <= 0x1F) {
        current_scaled_bodyguard_mask = scaled_bodyguard_mask;
        if (_bittest(&current_scaled_bodyguard_mask, tracked_entity_slot)) {
            current_picked_up_entity_records = picked_up_entity_records;
            value_1 = 72LL * tracked_entity_slot;
            value_7 = tracked_entity_slot;
            value_2 = 16LL * tracked_entity_slot;
            value_6 = picked_up_entity_records + value_1;
            entity = get_entity_from_handle((uint64 *)(value_2 + bodyguard_handles));
            current_bodyguard_handles = bodyguard_handles;
            if (entity) {
                entity_3 = entity;
                spawned_entity_slot = current_picked_up_entity_records + value_1 + 2304;
                value_3 = 16LL * tracked_entity_slot;
                if (is_same_handle(spawned_entity_slot, (uint64 *)(bodyguard_handles + value_2))) {
                    restore_entity_record(entity_3, current_bodyguard_handles + value_2, 2u, tracked_entity_slot, spawned_entity_slot, 0);
                    current_bodyguard_handles = bodyguard_handles;
                }
            } else {
                value_3 = 16LL * tracked_entity_slot;
            }
            AT(uint128, value_6, 2304) = 0u;
            spawned_entity_state = get_spawned_entity_state(2, tracked_entity_slot, (int64 *)(value_3 + current_bodyguard_handles), 0);
            entity_2 = get_entity_from_handle((uint64 *)(value_3 + bodyguard_handles));
            if (spawned_entity_state != 0 && entity_2 != 0 && AT(uint8, entity_2, 48) == 3 && (uint32)is_ped_safe_to_use(entity_2) &&
                (uint32)get_guard_mode_value(spawned_entity_state + 68)) {
                ped_relationship_group_hash =
                    call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, (int128 *)(value_3 + bodyguard_handles), 2, 0, 0, 0);
                guard_mode_value = get_guard_mode_value(spawned_entity_state + 68);
                value_4 = 1269650476;
                if (guard_mode_value == 1)
                    value_4 = -1538724068;
                if (value_4 == ped_relationship_group_hash) {
                    if (!get_player_ped(job_entity))
                        return 0;
                    set_guard_combat_mode(spawned_entity_state, job_entity, 0);
                } else {
                    AT(uint32, spawned_entity_state, 68) = 0;
                    AT(uint8, spawned_entity_state, 72) = 0;
                    AT(uint16, spawned_entity_state, 73) = 0;
                    AT(uint8, spawned_entity_state, 75) = 0;
                }
            }
            result = 1;
            value_5 = ~(1 << tracked_entity_slot);
            scaled_bodyguard_mask &= value_5;
            spawned_ped_first_mask &= value_5;
            spawned_ped_second_mask &= value_5;
            AT(uint128, bodyguard_handles, value_3) = 0u;
            spawned_ped_slot_ids[value_7] = -1;
            if (spawned_entity_state) {
                *(uint128 *)spawned_entity_state = 0u;
                AT(uint32, spawned_entity_state, 68) = 0;
                AT(uint8, spawned_entity_state, 72) = 0;
                AT(uint16, spawned_entity_state, 73) = 0;
                AT(uint8, spawned_entity_state, 75) = 0;
            }
        }
    }
    return result;
}

// Begins spawning a guard group after checking the model and cap.
int64 start_protection_detail_spawn(int128 *model_hash, int64 arg_1, int arg_2) {
    int current_bodyguard_formation_choice;
    uint64 model_hash_2;
    float amount_1;
    int128 wide_1, current_guard_model_hash;
    Vec256 vector_1;
    int64 value_1;
    uint8 *text;

    value_1 = 0;
    current_guard_model_hash = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (guard_spawn_state) {
        text = translate_text("Already spawning");
        return show_refusal_message(text);
    }
    current_bodyguard_formation_choice = 0;
    if (bodyguard_formation_choice > 0 && bodyguard_formation_choice <= 6)
        current_bodyguard_formation_choice = bodyguard_formation_choice;
    guard_spawn_type = arg_1;
    guards_left_to_spawn = arg_2;
    guard_spawn_wait_frames = 0;
    spawned_guard_count = 0;
    is_guard_spawn_in_flight = (__lzcnt(arg_1) | __lzcnt(current_bodyguard_formation_choice)) >> 5;
    bodyguards_int_2ee9dc = get_random_below_1049e0(0x10000u);
    if (is_guard_spawn_in_flight) {
        model_hash_2 = get_model_hash_by_handle(model_hash);
    } else if (current_bodyguard_formation_choice > 5) {
        model_hash_2 = picked_guard_model;
    } else {
        model_hash_2 = data_279d70[current_bodyguard_formation_choice];
    }
    guard_model_hash = model_hash_2;
    if (!model_hash_2 || (uint32)is_model_allowed(model_hash_2)) {
        is_guard_spawn_in_flight = 0;
        return finish_protection_detail_spawn(0);
    }
    if (!is_guard_spawn_in_flight) {
        current_guard_model_hash = (uint64)guard_model_hash;
        call_native_guarded(NATIVE_REQUEST_MODEL, &current_guard_model_hash, 2u, &vector_1);
        guard_spawn_state = 1;
        if (!(uint32)pick_guard_outfit())
            return finish_protection_detail_spawn(0);
    LABEL_18:
        guard_spawn_state = 2;
        return write_log_line("pd spawn: guard %d n %d model %x cap %d", arg_1, arg_2, guard_model_hash, is_guard_spawn_in_flight);
    }
    call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_1);
    amount_1 = vector_1.m256_f32[0];
    guard_spawn_weapon_choice = LOW32(vector_1.m256_f32[0]);
    if (LOW16(vector_1.m256_f32[0]) != 0xFFFF) {
        bodyguards_long_2ee9e0 = (LOW16(vector_1.m256_f32[0]) << 7) + 189818224LL;
        wide_1 = *model_hash;
        *(uint64 *)vector_1.m256_f32 = 0;
        current_guard_model_hash = wide_1;
        value_1 = LOW32(amount_1);
        call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &current_guard_model_hash, 3u, &vector_1);
        if ((LOW8(vector_1.m256_f32[0]) & 1) == 0)
            return finish_protection_detail_spawn(0);
        capture_and_repair_outfit(model_hash, guard_spawn_weapon_choice);
        if ((LOW8(vector_1.m256_f32[0]) & 1) == 0 || !(uint8)game_6048470(guard_spawn_weapon_choice, 6, 0.0))
            return finish_protection_detail_spawn(0);
        guard_model_request = *(uint128 *)bodyguards_long_2ee9e0;
        goto LABEL_18;
    }
    is_guard_spawn_in_flight = 0;
    return finish_protection_detail_spawn(0);
}

// Cleans up and clears one guard record.
int64 remove_guard_slot(uint32 arg_1) {
    delete_spawned_entity((uint128 *)(bodyguard_handle_list + 104LL * (int)arg_1));
    return release_guard_blip(arg_1);
}

// Releases the model and reports how many guards were made.
int64 finish_protection_detail_spawn(int arg_1) {
    int current_is_guard_spawn_in_flight, current_guard_spawn_state;
    Vec256 vector_1;
    int64 current_guard_spawn_weapon_choice;
    uint8 *text;

    memset(&vector_1, 0, sizeof(vector_1));
    current_guard_spawn_weapon_choice = (uint32)guard_spawn_weapon_choice;
    current_is_guard_spawn_in_flight = is_guard_spawn_in_flight;
    if (guard_spawn_state >= 2 && is_guard_spawn_in_flight == 0) {
        game_2EEE7D0(&guard_model_request);
        current_is_guard_spawn_in_flight = is_guard_spawn_in_flight;
    }
    if (current_is_guard_spawn_in_flight) {
        call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &current_guard_spawn_weapon_choice, 1u, &vector_1);
    } else if (guard_spawn_state > 0) {
        call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, guard_model_hash);
    }
    write_log_line("pd spawn end: made %d", spawned_guard_count);
    current_guard_spawn_state = guard_spawn_state;
    guard_spawn_state = 0;
    if (arg_1 && spawned_guard_count)
        return play_ui_sound(3);
    if (current_guard_spawn_state > 2)
        text = 0;
    else
        text = translate_text("Model did not load");
    return show_refusal_message(text);
}

// Chooses the next outfit variation for a spawned guard and applies it. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
int64 pick_guard_outfit(void) {
    uint32 value_1, value_10;
    uint64 value_2;
    int value_9, value_11;
    int64 value_3, ready_outfit_list, ready_outfit_list_2, value_4, value_5, value_6, value_7, value_8;
    char is_valid;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_1 = 0;
    value_10 = 0;
    value_2 = game_2EC0430(guard_model_hash, 0);
    value_3 = (uint32)value_2;
    if (int_2eea10 != 0 && guard_spawn_type != 0 && (uint32)value_2 != 0) {
        ready_outfit_list = get_ready_outfit_list(HIGH32(value_2), &value_10);
        value_1 = value_10;
        ready_outfit_list_2 = ready_outfit_list;
    } else {
        ready_outfit_list_2 = 0;
    }
    is_valid = is_valid_pointer(ready_outfit_list_2);
    value_6 = value_1 - 2;
    LOW8(value_6) = is_valid & ((uint32)value_6 < 0xFFF);
    if ((uint8)value_6 == 1) {
        value_7 = (bodyguards_int_2ee9dc + spawned_guard_count) % value_1;
        value_8 = game_2EC0430(guard_model_hash, *(uint32 *)(ready_outfit_list_2 + 32 * value_7));
        value_9 = value_11;
        if ((uint32)value_8)
            value_2 = value_8;
        value_3 = (uint32)value_2;
        if ((uint32)value_8)
            write_log_line("guard look %d: outfit %d of %d (%x)", spawned_guard_count, value_7, value_1, (uint32)value_2, 0.0);
    } else {
        value_9 = value_11;
    }
    *(uint64 *)&guard_model_request = value_2;
    DWORD2(guard_model_request) = value_9;
    if (!value_3)
        return 0;
    game_1D07E80(&guard_model_request, 0, &bodyguards_data_2eea00, value_6, value_4, value_5, 0.0, 0, 0, 0, 0, 0, 0, 0, 0);
    return 1;
}

// Releases the stored group and clears its flag.
int64 remove_bodyguard_group(void) {
    int64 result;

    call_native_one_argument(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, AT(uint64, job_spawn_shared_state, 16));
    result = job_spawn_shared_state;
    *(uint32 *)job_spawn_shared_state = 0;
    return result;
}

// ============================================================================
//  Finding Guards
// ============================================================================

// Returns a bodyguard record, or the first one in use.
int64 get_bodyguard_slot(int arg_1) {
    uint32 value_1;
    int64 value_2, value_3;

    value_1 = arg_1;
    if (arg_1 < 0) {
        value_2 = 0;
        value_1 = 49;
        value_3 = 0;
        while (value_2 != 49) {
            if (get_entity_from_handle((uint64 *)(value_3 + bodyguard_handle_list))) {
                value_1 = value_2;
                return bodyguard_handle_list + 104LL * value_1;
            }
            ++value_2;
            value_3 += 104;
        }
    }
    return bodyguard_handle_list + 104LL * value_1;
}

// Returns the handle entry of a bodyguard by index, or the selected one for -1.
int64 get_bodyguard_handle(int arg_1) {
    int64 result;

    if (arg_1 < 0) {
        result = 0;
        if (selected_spooner_list == 2)
            return bodyguard_handles + 16LL * selected_spooner_index;
    } else {
        result = 0;
        if ((uint32)arg_1 < 0x20)
            return bodyguard_handles + 16LL * (uint32)arg_1;
    }
    return result;
}

// Tells whether an entity is one of the 32 bodyguards.
int64 is_entity_a_bodyguard(int64 ped) {
    uint32 value_1;
    int64 i;

    value_1 = 0;
    for (i = 0; i != 512; i += 16) {
        if (AT(uint128, bodyguard_handles, i) != 0 && get_entity_from_handle((uint64 *)(i + bodyguard_handles)) == ped)
            return 1;
    }
    return value_1;
}

// Returns the first empty of 32 stored entity slots or -1.
int64 find_free_bodyguard_slot(void) {
    int64 value_1, value_3;
    uint32 value_2;

    value_1 = 0;
    value_2 = -1;
    value_3 = 0;
    while (value_1 != 32) {
        if (!get_entity_from_handle((uint64 *)(value_3 + menu_job_work_area)))
            return (uint32)value_1;
        ++value_1;
        value_3 += 24;
    }
    return value_2;
}

// Returns the title showing which bodyguard is being edited.
char *get_bodyguard_page_title(void *pointer_1) {
    int64 bodyguard_slot;
    int entity_ped_gender;
    uint8 *text;
    uint8 *utf8_string;

    if (dress_target_mode == 2 && !dress_bodyguard_number)
        return translate_text("ALL BODYGUARDS");
    if (dress_target_mode == 2) {
        text = translate_text("Bodyguard ");
        pointer_1 = &bodyguard_title_buffer;
        utf8_string = copy_utf8_string(&bodyguard_title_buffer, &bodyguards_data_2f6c78, text);
        append_number(utf8_string, dress_bodyguard_number);
        bodyguard_slot = get_bodyguard_slot(dress_bodyguard_number - 1);
        entity_ped_gender = get_entity_ped_gender(bodyguard_slot);
        append_gender_tag(&bodyguard_title_buffer, entity_ped_gender);
    } else if (dress_target_mode == 3) {
        return &bodyguard_name_title;
    }
    return (char *)pointer_1;
}

// ============================================================================
//  Orders And Combat
// ============================================================================

// Applies invincibility, health, armour and weapons to a bodyguard.
int64 equip_bodyguard(int arg_1, int128 *model_hash, int arg_2) {
    int128 wide_1, wide_2, wide_3;
    int64 i, value_1, value_2, current_bodyguard_handle_list, value_4, result, entity, value_6, current_bodyguard_count_limit, value_7,
        value_8;
    int j, value_3, value_5, value_9, value_10;
    uint8 is_valid, is_valid_2;
    Vec256 vector_1, vector_2;
    int64 *pointer_1;

    value_10 = arg_2;
    value_9 = arg_1;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    value_8 = arg_1;
    wide_1 = *model_hash;
    value_7 = 104LL * arg_1;
    pointer_1 = (int64 *)(bodyguard_handle_list + value_7);
    wide_2 = wide_1;
    wide_3 = 0u;
    call_native_with_arguments(NATIVE_SET_ENTITY_INVINCIBLE, 3u, AT(uint64, bodyguard_handle_list, value_7),
                               *(uint64 *)(bodyguard_handle_list + value_7 + 8), bodyguard_weapon_hash, 0);
    set_ped_hostile_flags(pointer_1);
    if (bodyguard_model_hash && is_model_loaded()) {
        call_native_guarded(NATIVE_GET_PED_GROUP_INDEX, &wide_2, 2u, &vector_1);
        wide_2 = *(uint128 *)pointer_1;
        wide_3 = *(uint128 *)vector_1.m256_f32;
        call_native_guarded(NATIVE_SET_PED_AS_GROUP_MEMBER, &wide_2, 4u, &vector_2);
        call_native_with_arguments(NATIVE_SET_PED_CAN_TELEPORT_TO_GROUP_LEADER, 5u, *pointer_1, pointer_1[1], *(int64 *)vector_1.m256_f32,
                                   *(int64 *)&vector_1.m256_f32[2]);
    }
    for (i = 0; i != 11; ++i) {
        wide_2 = *(uint128 *)pointer_1;
        wide_3 = bodyguards_data_27145b[i];
        call_native_guarded(NATIVE_SET_PED_COMBAT_ATTRIBUTES, &wide_2, 4u, &vector_2);
    }
    for (j = 0; j != 2; ++j) {
        wide_2 = *(uint128 *)pointer_1;
        value_1 = 19;
        if (!j)
            value_1 = 8;
        wide_3 = (uint64)value_1;
        call_native_guarded(NATIVE_SET_PED_COMBAT_ATTRIBUTES, &wide_2, 4u, &vector_2);
    }
    value_2 = 0;
    call_native_with_arguments(NATIVE_SET_PED_COMBAT_ABILITY, 3u, *pointer_1, pointer_1[1], 2, 0);
    call_native_with_arguments(NATIVE_SET_PED_COMBAT_RANGE, 3u, *pointer_1, pointer_1[1], 1, 0);
    call_native_with_arguments(NATIVE_SET_PED_COMBAT_MOVEMENT, 3u, *pointer_1, pointer_1[1], 2, 0);
    call_native_with_arguments(NATIVE_SET_PED_ACCURACY, 3u, *pointer_1, pointer_1[1], 60, 0);
    wide_2 = *(uint128 *)pointer_1;
    wide_3 = 8u;
    call_native_guarded(NATIVE_SET_COMBAT_FLOAT, &wide_2, 4u, &vector_2);
    call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *pointer_1, pointer_1[1], 1, 0);
    call_native_with_arguments(NATIVE_SET_PED_KEEP_TASK, 3u, *pointer_1, pointer_1[1], 1, 0);
    while (value_2 != 4) {
        call_native_with_arguments(NATIVE_SET_PED_CONFIG_FLAG, 4u, *pointer_1, pointer_1[1],
                                   *(uint16 *)((char *)&bodyguards_data_2406f0 + value_2), 1);
        value_2 += 2;
    }
    value_3 = value_10;
    current_bodyguard_handle_list = bodyguard_handle_list;
    value_4 = value_7;
    *(uint64 *)(bodyguard_handle_list + value_7 + 16) = 2 * (uint32)(value_10 == 0);
    *(uint32 *)(current_bodyguard_handle_list + value_4 + 36) = 0;
    value_5 = value_9;
    result = (uint32)(menu_frame_counter + 11 * (value_9 % 8));
    *(uint32 *)(current_bodyguard_handle_list + value_4 + 52) = 0;
    *(uint32 *)(current_bodyguard_handle_list + value_4 + 40) = result;
    *(uint32 *)(current_bodyguard_handle_list + value_4 + 28) = -2;
    if (value_3) {
        entity = get_entity_from_handle(pointer_1);
        value_6 = entity ? game_1EDFF60(AT(uint32, entity, 156)) : 0LL;
        is_valid = (uint32)is_valid_pointer(value_6) ? is_valid_pointer(AT(uint64, value_6, 24)) : 0;
        is_valid_2 = is_valid;
        write_log_line("guard %d: inventory %d", value_8, is_valid);
        result = (uint32)bodyguard_count_limit;
        if (is_valid_2) {
            if (bodyguard_count_limit > 0) {
                if (bodyguard_count_limit > 6)
                    current_bodyguard_count_limit = 0;
                else
                    current_bodyguard_count_limit = bodyguard_count_limit;
                return give_guard_weapon(value_5, data_271470[current_bodyguard_count_limit]);
            }
        }
    }
    return result;
}

// Sets relationship group and three attributes on a ped.
int64 set_ped_hostile_flags(uint64 *pointer_1) {
    int64 value_1, value_2, result;
    uint8 buffer_1[32];
    int64 buffer_2[10];

    value_1 = 0;
    buffer_2[0] = *pointer_1;
    value_2 = pointer_1[1];
    memset(buffer_1, 0, sizeof(buffer_1));
    buffer_2[1] = value_2;
    buffer_2[3] = 1;
    result = call_native_with_arguments(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, 3u, buffer_2[0], value_2, 2756243228LL, 0);
    while (value_1 != 3) {
        buffer_2[2] = data_27c9f0[value_1];
        result = call_native_guarded(NATIVE_SET_PED_COMBAT_ATTRIBUTES, buffer_2, 4u, buffer_1);
        ++value_1;
    }
    return result;
}

// Arms a bodyguard and remembers the weapon in its record.
int64 give_guard_weapon(int arg_1, int arg_2) {
    int64 value_1, result;

    value_1 = 104LL * arg_1;
    result = give_ped_weapon_by_hash((uint64 *)(value_1 + bodyguard_handle_list), arg_2);
    if ((uint32)result) {
        result = bodyguard_handle_list;
        *(uint32 *)(bodyguard_handle_list + value_1 + 16) = 1;
        *(uint32 *)(result + value_1 + 32) = arg_2;
    }
    return result;
}

// Returns a record's mode byte if below three, else zero.
int64 get_guard_mode_value(int64 arg_1) {
    uint8 value_1;

    value_1 = 0;
    if ((uint8)AT(uint32, arg_1, 4) < 3u)
        return (uint8)AT(uint32, arg_1, 4);
    return value_1;
}

// Changes a bodyguard's relationship group according to the chosen mode.
void set_guard_combat_mode(int64 spawned_entity_state, uint64 *tracked_entity_slot, uint32 arg_1) {
    int64 entity;
    int ped_relationship_group_hash;
    char value_1;
    uint32 value_2;

    if (spawned_entity_state) {
        if (arg_1 != (uint32)get_guard_mode_value(spawned_entity_state + 68) &&
            !is_same_handle(spawned_entity_state, tracked_entity_slot)) {
            entity = get_entity_from_handle((uint64 *)spawned_entity_state);
            if (entity) {
                if (AT(uint8, entity, 48) == 3) {
                    if ((uint32)is_ped_safe_to_use(entity)) {
                        ped_relationship_group_hash =
                            call_native_int(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, (int128 *)spawned_entity_state, 2, 0, 0, 0);
                        if (arg_1 <= 2) {
                            value_1 = AT(uint8, spawned_entity_state, 72);
                            if (arg_1) {
                                if (!value_1)
                                    AT(uint32, spawned_entity_state, 68) = ped_relationship_group_hash;
                                value_2 = 1269650476;
                                AT(uint8, spawned_entity_state, 72) = arg_1;
                                if (arg_1 == 1)
                                    value_2 = -1538724068;
                            } else {
                                if (!value_1)
                                    return;
                                value_2 = AT(uint32, spawned_entity_state, 68);
                                AT(uint32, spawned_entity_state, 68) = 0;
                                AT(uint8, spawned_entity_state, 72) = 0;
                                AT(uint16, spawned_entity_state, 73) = 0;
                                AT(uint8, spawned_entity_state, 75) = 0;
                            }
                            if (value_2 != ped_relationship_group_hash)
                                call_native_int(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, (int128 *)spawned_entity_state, 3, value_2, 0, 0);
                        }
                    }
                }
            }
        }
    }
}

// Cleans up or deletes guard entries and their vehicles and logs the count.
int64 sweep_protection_detail(int64 model_hash, uint32 arg_1, int arg_2) {
    uint32 value_1, value_2, value_13;
    int64 vehicle_seat_occupant, game_global_pointer, ped_2, current_bodyguard_handle_list, value_6, entity, value_9, game_global_pointer_2,
        entity_2, value_10;
    int value_3, value_4, story_character_kind, value_7, value_11, value_12, value_14;
    uint64 ped, value_5, i, j, value_8;
    int are_handles_equal_2;
    int128 wide_1, wide_2;
    bool value_15;
    uint64 *current_protection_detail_members;
    uint64 *current_protection_detail_members_2;
    uint64 *current_protection_detail_members_3;
    uint64 *current_protection_detail_members_4;
    int128 *current_protection_detail_members_5;
    char *text_1;
    uint64 buffer_1[5];
    int128 *model_hash_2;

    value_1 = arg_1;
    model_hash_2 = (int128 *)model_hash;
    vehicle_seat_occupant = 0;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_1);
    game_global_pointer_2 = read_game_global_pointer(GAME_E0DBCB0);
    entity_2 = get_entity_from_handle(buffer_1);
    game_global_pointer = read_game_global_pointer(GAME_E0ECE80);
    value_14 = 0;
    if (game_global_pointer) {
        value_2 = AT(uint32, game_global_pointer, 12);
        value_3 = 4096;
        if (value_2 < 0x1000)
            value_3 = value_2;
        value_14 = value_3;
    }
    value_15 = arg_2 != 0 && arg_1 != 3;
    value_4 = 0;
    value_10 = 8;
    value_12 = arg_2;
    value_13 = arg_1;
    while ((uint32)vehicle_seat_occupant != value_14) {
        value_9 = vehicle_seat_occupant;
        ped = get_ped_by_pool_index(vehicle_seat_occupant);
        ped_2 = ped;
        story_character_kind = 0;
        if (ped && ped != game_global_pointer_2 && ped != entity_2 && AT(uint8, ped, 48) == 3)
            story_character_kind = get_story_character_kind(ped);
        if ((value_1 & story_character_kind) != 0) {
            if (value_15) {
                if ((uint32)is_tracked_menu_entity(ped_2))
                    goto LABEL_40;
                ++value_4;
            LABEL_17:
                remove_entity_from_world(ped_2);
                goto LABEL_40;
            }
            ++value_4;
            if (arg_2)
                goto LABEL_17;
            value_11 = value_4;
            wide_2 = 0u;
            get_entity_script_handle(ped_2, &wide_2);
            value_5 = 8;
            current_bodyguard_handle_list = bodyguard_handle_list;
            if (story_character_kind == 2)
                value_5 = 50;
            are_handles_equal_2 = 0;
            current_protection_detail_members = &protection_detail_members;
            for (i = 0; i < value_5 && !are_handles_equal_2; ++i) {
                current_protection_detail_members_2 = current_protection_detail_members;
                if (story_character_kind == 2)
                    current_protection_detail_members_2 = (uint64 *)current_bodyguard_handle_list;
                are_handles_equal_2 = are_handles_equal(&wide_2, current_protection_detail_members_2);
                current_bodyguard_handle_list += 104;
                current_protection_detail_members += 2;
            }
            current_protection_detail_members_3 = &protection_detail_members;
            value_6 = 0;
            for (j = 0; j < value_5 && !are_handles_equal_2; ++j) {
                current_protection_detail_members_4 = (uint64 *)(value_6 + bodyguard_handle_list);
                if (story_character_kind != 2)
                    current_protection_detail_members_4 = current_protection_detail_members_3;
                entity = get_entity_from_handle(current_protection_detail_members_4);
                are_handles_equal_2 = 0;
                if (!entity) {
                    current_protection_detail_members_5 = (int128 *)(value_6 + bodyguard_handle_list);
                    if (story_character_kind != 2)
                        current_protection_detail_members_5 = (int128 *)current_protection_detail_members_3;
                    *current_protection_detail_members_5 = wide_2;
                    if (story_character_kind == 2)
                        equip_bodyguard(j, model_hash_2, 0);
                    else
                        set_ped_hostile_flags(&wide_2);
                    are_handles_equal_2 = 1;
                }
                value_6 += 104;
                current_protection_detail_members_3 += 2;
            }
            arg_2 = value_12;
            value_1 = value_13;
            value_4 = value_11;
        }
    LABEL_40:
        vehicle_seat_occupant = (uint32)(value_9 + 1);
    }
    value_7 = value_4;
    if (arg_2) {
        text_1 = (char *)&bodyguards_data_2ee798;
        value_8 = 0;
        wide_1 = 0u;
        while (value_8 != 50) {
            if (((uint8)value_1 & (value_8 < 8)) == 1)
                *(uint128 *)(text_1 - 8) = wide_1;
            if (value_1 >= 2) {
                release_guard_blip(value_8);
                wide_1 = 0u;
                *(uint128 *)(bodyguard_handle_list + value_10 - 8) = 0u;
            }
            value_10 += 104;
            ++value_8;
            text_1 += 16;
        }
    }
    return write_log_line("pd sweep what %d del %d: %d", value_1, arg_2, value_7);
}

// Checks a guard is beyond the set distance from the player.
int64 is_guard_too_far(int arg_1) {
    int64 game_global_pointer, entity;
    int64 result;
    float amount_1, amount_2, amount_3, amount_4, amount_5;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    entity = get_entity_from_handle((uint64 *)(bodyguard_handle_list + 104LL * arg_1));
    result = 0;
    if (entity != 0 && bodyguards_int_2cb0bc > 0 && game_global_pointer != 0) {
        amount_5 = (float)bodyguards_int_2cb0bc;
        get_entity_coords_2d(game_global_pointer, &amount_1);
        get_entity_coords_2d(entity, &amount_3);
        return (float)((float)((float)(amount_1 - amount_3) * (float)(amount_1 - amount_3)) +
                       (float)((float)(amount_2 - amount_4) * (float)(amount_2 - amount_4))) > (float)(amount_5 * amount_5);
    }
    return result;
}

// Writes Me, Bodyguard N, the ped's name or Ped for an occupant.
int64 write_occupant_name(int64 text, int64 bodyguard_slot, int64 model_hash) {
    int64 entity, value_1;
    int catalog_index;
    char *text_2;
    uint8 *text_3;
    uint64 *current_bodyguard_handle_list;
    uint8 *text_4;
    uint8 *append_string_2;

    entity = get_entity_from_handle((uint64 *)bodyguard_slot);
    if (are_handles_equal((uint64 *)bodyguard_slot, (uint64 *)model_hash)) {
        text_2 = "Me";
    } else {
        value_1 = -50;
        current_bodyguard_handle_list = (uint64 *)bodyguard_handle_list;
        while (value_1) {
            if (are_handles_equal((uint64 *)bodyguard_slot, current_bodyguard_handle_list)) {
                text_4 = translate_text("Bodyguard ");
                append_string_2 = append_string((uint8 *)text, text_4);
                return (int64)append_number(append_string_2, (int)value_1 + 51);
            }
            ++value_1;
            current_bodyguard_handle_list += 13;
        }
        if (entity) {
            catalog_index = find_catalog_index_of_ped(entity);
            return (int64)build_ped_display_name((uint8 *)text, catalog_index, (uint64 *)bodyguard_slot);
        }
        text_2 = "Ped";
    }
    text_3 = translate_text(text_2);
    return (int64)append_string((uint8 *)text, text_3);
}

// Sets combat attributes on a companion ped and optionally syncs a task.
int64 setup_bodyguard_attributes(int64 *job_entity, int64 model_hash, int arg_1) {
    int64 value_1, i, value_2, value_3, result;

    value_1 = 0;
    call_native_with_arguments(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, 3u, *job_entity, job_entity[1], 1269650476, 0);
    while (value_1 != 8)
        call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, *job_entity, job_entity[1], data_2447e8[value_1++], 1);
    for (i = 0;; ++i) {
        value_2 = *job_entity;
        value_3 = job_entity[1];
        if (i == 3)
            break;
        call_native_with_arguments(NATIVE_SET_PED_COMBAT_ATTRIBUTES, 4u, value_2, value_3, data_27c9f0[i], 0);
    }
    call_native_with_arguments(NATIVE_SET_PED_COMBAT_ABILITY, 3u, value_2, value_3, 2, 0);
    call_native_with_arguments(NATIVE_SET_PED_ACCURACY, 3u, *job_entity, job_entity[1], 40, 0);
    result = call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *job_entity, job_entity[1], 1, 0);
    if (arg_1) {
        result = has_free_task_slots();
        if ((uint32)result)
            return call_native_with_format(NATIVE_TASK_COMBAT_PED, (int128 *)job_entity, data_27d6f0, 8, (int128 *)model_hash);
    }
    return result;
}

// Probably: sets one combat attribute and one flag on a ped.
int64 set_ped_hostile_attributes(uint64 *pointer_1) {
    call_native_with_arguments(NATIVE_SET_PED_RELATIONSHIP_GROUP_HASH, 3u, *pointer_1, pointer_1[1], 2756243228LL, 0);
    return call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, *pointer_1, pointer_1[1], 1, 0);
}

// ============================================================================
//  Convoy
// ============================================================================

extern Vec256 ymmword_2EED78;

// Drives bodyguard orders, walk styles and the car convoy.
int64 update_guards_and_convoy() {
    int value_1, value_4, current_convoy_spawn_request_2, value_6, value_7, value_9, vehicle_kind_3, convoy_cars,
        current_convoy_spawn_request_3, value_15, value_16, current_convoy_pending_car_slot, value_19, convoy_cars_2;
    int value_22, value_23, current_convoy_pending_car_slot_2, point, ground_height, is_spawn_spot_clear_2, value_32,
        is_ped_table_value_below, task_convoy_follow_2, value_47, point_2, is_spawn_spot_clear_3, convoy_car_distance_5, value_48;
    int value_50, value_51, value_60, current_animation_request_state, current_animation_run_stage, parked_animation_index,
        current_parked_animation_count, current_parked_animation_count_2, value_77, value_78, value_79, has_vehicle_attached_part_2,
        value_87, request_garage_car_spawn_2;
    int value_105, value_106, value_108, value_110;
    int64 current_convoy_spawn_request, result, current_guard_shared_state, entity, game_global_pointer, value_2, i,
        current_bodyguard_handle_list, current_guard_shared_state_3, value_3, entity_2, entity_3, vehicle_kind,
        current_convoy_option_choice;
    int64 value_8, game_global_pointer_2, entity_4, value_13, entity_6, n, value_17, value_18, value_24, current_current_vehicle_handle,
        entity_7, entity_8, value_27, entity_9;
    int64 entity_10, ii, value_30, value_31, entity_11, entity_12, entity_14, current_menu_job_work_area, value_41, value_42, entity_15,
        value_43, entity_16, entity_17;
    int64 current_convoy_spawn_request_4, current_convoy_leader_trail, value_49, value_52, value_53, value_54, entity_18, entity_19,
        entity_20, entity_21, entity_22, entity_23, game_global_pointer_3, value_59;
    int64 value_61, value_64, value_65, value_66, value_67, current_guard_list_rows, value_68, current_guard_list_rows_2, value_69,
        current_guard_list_rows_3, value_70, value_71, value_73, value_74;
    int64 value_75, value_76, entity_24, value_80, value_81, game_global_pointer_4, value_83, value_85, entity_25, value_86,
        game_global_pointer_5, game_global_pointer_6, value_88, mm;
    int64 value_91, value_92, value_93, value_95, nn, vehicle_model_info, value_96, vehicle_model_info_2, value_99, entity_26, value_100,
        value_101, value_103, value_104;
    int64 current_convoy_spawn_request_5, entity_27, vehicle_kind_4, entity_28;
    int128 wide_1, current_convoy_last_player_vehicle, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12,
        wide_13, wide_14;
    int128 wide_15, wide_16, model_hash, jj;
    char is_ped_shooting, value_20, value_37, value_55, current_convoy_trail_flag, is_vehicle_attached_to_trailer_2;
    uint8 value_5, is_vehicle_attached_to_trailer, value_63, value_109;
    uint32 j, k, value_26, value_28, value_29, value_45, value_46, value_82, value_89, value_94, value_97, value_102, value_107;
    uint64 value_10, value_12, m, current_follow_anchor_position_xy, value_33, value_34, value_35, value_36, value_38, kk, value_44,
        value_62, value_72, value_84;
    uint64 value_98;
    bool value_11, vehicle_kind_2, entity_5, value_21, entity_13, value_56, value_57, value_58, value_90;
    float amount_1, amount_2, convoy_car_distance, convoy_car_distance_2, amount_4, amount_5, amount_6, amount_7, convoy_car_distance_3,
        convoy_car_distance_4, amount_8, amount_9, amount_10, atan2_approx_2;
    float amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20,
        convoy_car_distance_6, amount_21;
    int64 value_14, value_39, value_40;
    int are_handles_equal_2, has_free_task_slots_2, are_handles_equal_3, are_handles_equal_4;
    uint128 wide_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_9, vector_10, vector_12;
    int32 value_25;
    double amount_3;
    Vec128 vector_8;
    Vec256 vector_11;
    uint64 *current_guard_shared_state_2;
    uint32 *pointer_1;
    uint8 *text;
    char *text_2;
    uint8 *text_3;
    char *text_4;
    uint64 *current_convoy_car_records;
    char *text_5;
    uint8 *text_6;
    uint8 *text_7;
    uint8 *text_8;
    char *tracked_entity_slot;
    uint32 *current_follow_anchor_position_z;
    int64 *current_picked_guard_model;
    uint64 *pointer_2;
    char *text_1;
    int128 *pointer_3;
    int128 *job_entity;
    int128 *tracked_entity_slot_2;
    int128 *pointer_4;
    const char *text_9;
    int128 *pointer_5;
    const char *text_10;
    char *catalog_group_text;
    uint8 *append_number_2;
    uint8 *text_11;
    char *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 *text_15;
    char *text_16;
    uint8 *text_17;
    char *text_18;
    uint8 *text_19;
    uint8 *text_20;
    uint8 *text_21;
    char *text_22;
    uint8 *text_23;
    uint64 *current_animated_ped_handles;
    uint8 *write_occupant_name_2;
    uint8 *append_string_2;
    uint8 *text_24;
    uint8 *write_occupant_name_3;
    uint8 *append_string_3;
    uint8 *i1;
    uint8 *text_25;
    uint8 *text_26;
    uint8 *text_27;
    uint8 *text_28;
    uint8 *text_29;
    int128 buffer_1[2];
    uint8 buffer_2[64];
    uint32 buffer_3[12];

    // Never set in the original either: leftovers of the registers.
    value_13 = 0;
    value_17 = 0;
    value_27 = 0;
    current_convoy_spawn_request = (uint32)convoy_spawn_request;
    if (integrity_block_frame)
        LOW8(value_1) = bodyguards_int_2eeac0 != integrity_block_frame;
    else
        value_1 = 0;
    result = get_player_position(&model_hash, &amount_18);
    if (!(uint32)result)
        return result;
    convoy_spawn_request = 0;
    if ((uint8)value_1)
        bodyguards_int_2eeac0 = integrity_block_frame;
    value_110 = value_1;
    current_convoy_spawn_request_5 = current_convoy_spawn_request;
    wide_1 = model_hash;
    memset(&vector_11, 0, sizeof(vector_11));
    is_ped_shooting = call_native_with_arguments(NATIVE_IS_PED_SHOOTING, 2u, model_hash, *((int64 *)&model_hash + 1), 0, 0);
    current_guard_shared_state = guard_shared_state;
    if ((is_ped_shooting & 1) != 0) {
        AT(uint32, guard_shared_state, 20) = menu_frame_counter;
        AT(uint8, current_guard_shared_state, 225) = 1;
    }
    if (AT(uint8, current_guard_shared_state, 224)) {
        entity = get_entity_from_handle((uint64 *)current_guard_shared_state);
        game_global_pointer = read_game_global_pointer(GAME_B4F6398);
        if (int_2eea80 && int_2cb0ac && integrity_block_frame == 0 && entity != 0 &&
            (!game_global_pointer || *(uint8 *)(game_global_pointer + (AT(uint32, entity, 156) & 0x1FFFF)) <= 4u) &&
            (uint32)(menu_frame_counter - AT(uint32, guard_shared_state, 16)) <= 0x3C && guard_spawned_ped == 0) {
            if (bodyguard_model_hash && (menu_frame_counter & 7) == 5) {
                value_2 = 0;
                for (i = 0; i != 50; ++i) {
                    current_bodyguard_handle_list = bodyguard_handle_list;
                    if (get_entity_from_handle((uint64 *)(bodyguard_handle_list + value_2))) {
                        if (*(uint32 *)(bodyguard_handle_list + value_2 + 16) == 2) {
                            if (*(uint32 *)(bodyguard_handle_list + value_2 + 32)) {
                                if (!(uint32)is_playing_menu_animation((uint64 *)(current_bodyguard_handle_list + value_2)) &&
                                    !is_handle_registered((uint128 *)(current_bodyguard_handle_list + value_2))) {
                                    get_ped_vehicle((int128 *)(current_bodyguard_handle_list + value_2), buffer_1);
                                    get_vehicle_model_class_values(current_bodyguard_handle_list + value_2, buffer_3, &value_107);
                                    if (buffer_1[0] == 0 &&
                                        (!*(uint8 *)(guard_shared_state + i + 226) ||
                                         (uint32)(menu_frame_counter - *(uint32 *)(guard_shared_state + 4 * i + 24)) >= 0x5A &&
                                             (buffer_3[0] != 90 || value_107 >= 3))) {
                                        if (!has_free_task_slots())
                                            break;
                                        wide_16 = AT(uint128, current_bodyguard_handle_list, value_2);
                                        *(uint128 *)buffer_2 = wide_1;
                                        *(uint128 *)&buffer_2[16] = *(uint128 *)guard_shared_state;
                                        *(Vec256 *)&buffer_2[32] = bodyguards_block_244980;
                                        value_104 = 3607063905LL;
                                        call_native_guarded(NATIVE_TASK_GO_TO_ENTITY_WHILE_AIMING_AT_ENTITY, &wide_16, 0xBu, &vector_11);
                                        current_guard_shared_state_2 = (uint64 *)guard_shared_state;
                                        *(uint8 *)(guard_shared_state + i + 226) = 1;
                                        *((uint32 *)current_guard_shared_state_2 + i + 6) = menu_frame_counter;
                                        write_log_line("r46b hold: guard %d aims at %x (last cmd %x status %d)", i,
                                                       *current_guard_shared_state_2, buffer_3[0], value_107);
                                    }
                                }
                            }
                        }
                    }
                    value_2 += 104;
                }
            }
        } else {
            current_guard_shared_state_3 = guard_shared_state;
            value_3 = 0;
            pointer_1 = (uint32 *)(bodyguard_handle_list + 44);
            while (value_3 != 50) {
                if (*(uint8 *)(current_guard_shared_state_3 + value_3 + 226)) {
                    *(uint8 *)(current_guard_shared_state_3 + value_3 + 226) = 0;
                    *pointer_1 = 0;
                    *(pointer_1 - 1) = menu_frame_counter;
                }
                ++value_3;
                pointer_1 += 26;
            }
            AT(uint8, current_guard_shared_state_3, 224) = 0;
        }
    }
    buffer_1[1] = 0u;
    get_ped_vehicle(&model_hash, buffer_1);
    LOW8(value_4) = 1;
    value_105 = value_4;
    if (buffer_1[0] == 0) {
        current_convoy_spawn_request_2 = current_convoy_spawn_request_5;
        value_5 = value_110;
    } else {
        entity_2 = get_entity_from_handle(buffer_1);
        current_convoy_spawn_request_2 = current_convoy_spawn_request_5;
        value_5 = value_110;
        if (entity_2) {
            entity_3 = entity_2;
            vehicle_kind = get_vehicle_kind(entity_2);
            value_105 = 0;
            LOW8(vehicle_kind) = (uint32)vehicle_kind < 3;
            vehicle_kind_4 = vehicle_kind;
            goto LABEL_45;
        }
    }
    entity_3 = 0;
    vehicle_kind_4 = 0;
LABEL_45:
    value_6 = bodyguards_int_2cb0c4;
    if (bodyguards_int_2cb0c4 < 0) {
        for (j = 0; value_6 < 0 && j <= 0x146; ++j) {
            value_9 = j != 18;
            value_6 = -value_9 | 0x12;
            bodyguards_int_2cb0c4 = value_6;
        }
    }
    if (!(value_5 | (int_2eea74 == 0))) {
        LOW8(value_7) = is_game_flag_set();
        if (value_7) {
            int_2eea74 = 0;
            text = translate_text("Not allowed in a VI2GETHER session");
            show_refusal_message(text);
        }
    }
    value_109 = value_5 ^ 1;
    if (((value_5 ^ 1) & (current_convoy_spawn_request_2 != 1)) == 0)
        int_2eea74 = 0;
    if (convoy_option_choice) {
        current_convoy_option_choice = convoy_option_choice;
        convoy_option_choice = 0;
        value_8 = current_convoy_option_choice - 1;
        if ((*((uint8 *)&data_2668f0 + 16 * value_8 + 13) & 0xF) != 0) {
            text_2 = "Convoy cars: cars, trucks and bikes only";
        LABEL_54:
            text_3 = translate_text(text_2);
            show_refusal_message(text_3);
            goto LABEL_62;
        }
        bodyguards_int_2cb0c4 = value_8;
        play_ui_sound(3);
        if (bodyguards_byte_2eeac8 == 1) {
            if ((int)count_convoy_cars() > 7) {
                text_2 = "The convoy is full (8 cars)";
                goto LABEL_54;
            }
            LOW32(convoy_car_count) = convoy_car_count + 1;
        }
    }
LABEL_62:
    entity_28 = entity_3;
    if (current_convoy_spawn_request_2 == 5) {
        if ((uint8)vehicle_kind_4) {
            if ((int)count_convoy_cars() < 8) {
                HIGH32(convoy_car_count) = 1;
                LOW32(convoy_car_count) = convoy_car_count + 1;
                bodyguards_byte_2eeac8 = 1;
                int_2eea74 = 1;
                goto LABEL_125;
            }
            text_4 = "The convoy is full (8 cars)";
        } else {
            text_4 = "Get into the lead vehicle";
        }
        goto LABEL_124;
    }
    if ((current_convoy_spawn_request_2 & 0xFFFFFFFE) != 6)
        goto LABEL_125;
    wide_16 = 0u;
    *(uint128 *)buffer_2 = 0u;
    memset(&vector_11, 0, sizeof(vector_11));
    call_native_with_result(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, (char *)&vector_11);
    if (current_convoy_spawn_request_2 == 6) {
        entity_27 = get_entity_from_handle(&vector_11);
        game_global_pointer_2 = read_game_global_pointer(GAME_DC27180);
        if (!game_global_pointer_2)
            goto LABEL_101;
        value_10 = AT(uint64, game_global_pointer_2, 32);
        value_11 = *(uint64 *)game_global_pointer_2 == 0;
        *(uint64 *)&jj = *(uint64 *)game_global_pointer_2;
        vector_12.m128_u64[0] = value_10;
        if (value_11 || value_10 == 0)
            goto LABEL_101;
        value_12 = 0;
        value_103 = 0;
        vector_10.m128_u64[0] = game_global_pointer_2;
        amount_13 = amount_18;
        amount_20 = amount_19;
        vector_9.m128_i32[0] = 1153957888;
        while (value_12 < AT(uint32, game_global_pointer_2, 12) && value_12 < 0x400) {
            vehicle_kind_2 = 1;
            entity_4 = jj + value_12 * AT(uint32, game_global_pointer_2, 8);
            if ((~*(uint32 *)(vector_12.m128_u64[0] + 4 * value_12) & 0x1FFFF) == 0 && entity_4 != entity_3 && entity_4 != entity_27 &&
                (uint32)is_entity_vehicle(entity_4) && !is_entity_type_state_three(entity_4) && (uint32)get_vehicle_seat_count(entity_4)) {
                vehicle_kind_2 = (uint32)get_vehicle_kind(entity_4) - 3 < 0xFFFFFFFE;
            }
            for (k = 0; !vehicle_kind_2 && k < (uint32)get_vehicle_seat_count(entity_4) && k < 0x10; ++k)
                vehicle_kind_2 = (uint32)get_vehicle_seat_occupant(entity_4, k, value_13) != 0x1FFFF;
            entity_5 = !vehicle_kind_2;
            current_convoy_car_records = &convoy_car_records;
            for (m = 0; entity_5 && m < 8; ++m) {
                entity_5 = get_entity_from_handle(current_convoy_car_records) != entity_4;
                current_convoy_car_records += 8;
            }
            if (entity_5) {
                get_entity_coords_2d(entity_4, (float *)buffer_3);
                entity_3 = entity_28;
                game_global_pointer_2 = vector_10.m128_u64[0];
                amount_1 = *(float *)buffer_3 - amount_13;
                if (vector_9.m128_f32[0] > (float)((float)(amount_1 * amount_1) + (float)((float)(*(float *)&buffer_3[1] - amount_20) *
                                                                                          (float)(*(float *)&buffer_3[1] - amount_20)))) {
                    vector_9.m128_f32[0] = (float)(amount_1 * amount_1) + (float)((float)(*(float *)&buffer_3[1] - amount_20) *
                                                                                  (float)(*(float *)&buffer_3[1] - amount_20));
                    value_103 = entity_4;
                }
            } else {
                entity_3 = entity_28;
                game_global_pointer_2 = vector_10.m128_u64[0];
            }
            ++value_12;
        }
        if (!value_103) {
        LABEL_101:
            entity_6 = 0;
            goto LABEL_102;
        }
        get_entity_script_handle(value_103, &wide_16);
    } else {
        wide_16 = *(uint128 *)vector_11.m256_f32;
    }
    entity_6 = get_entity_from_handle(&wide_16);
LABEL_102:
    LOW32(value_14) = 0;
    if ((uint32)is_entity_vehicle(entity_6)) {
        vehicle_kind_3 = get_vehicle_kind(entity_6);
        if (vehicle_kind_3 != 3)
            value_14 = vehicle_kind_3 != 4;
    }
    for (n = 0; n != 512; n += 64) {
        if (get_entity_from_handle((char *)&convoy_car_records + n) == entity_6)
            LOW32(value_14) = 0;
    }
    if (!value_14 || convoy_extra_car != 0) {
        entity_3 = entity_28;
        if (!value_14) {
            text_4 = "No car of yours to add";
            if ((uint32)current_convoy_spawn_request_5 == 6)
                text_4 = "No empty car within 40 m";
            goto LABEL_124;
        }
    LABEL_119:
        text_4 = "The convoy is full (8 cars)";
        if ((int)count_convoy_cars() < 8)
            text_4 = "A spawn is on its way: try again in a moment";
    LABEL_124:
        text_7 = translate_text(text_4);
        show_refusal_message(text_7);
        goto LABEL_125;
    }
    convoy_cars = count_convoy_cars();
    current_convoy_spawn_request_3 = current_convoy_spawn_request_5;
    entity_3 = entity_28;
    if (convoy_cars > 7)
        goto LABEL_119;
    bodyguards_byte_2eeac8 = 1;
    convoy_extra_car = wide_16;
    int_2eea74 = 1;
    if (get_entity_from_handle(&current_vehicle_handle) == entity_6)
        current_vehicle_handle = 0u;
    text_5 = "Your car joins the convoy once you are out of it";
    if (current_convoy_spawn_request_3 == 6)
        text_5 = "Convoy car added";
    text_6 = translate_text(text_5);
    set_game_text_translated(text_6);
LABEL_125:
    if (bodyguards_byte_2eeac8 & 1 | (int_2eea74 == 0)) {
        if (((uint8)bodyguards_byte_2eeac8 & (int_2eea74 == 0)) == 1) {
            convoy_car_count = 0;
            bodyguards_byte_2eeac8 = 0;
            convoy_extra_car = 0u;
            if (convoy_pending_car_slot == 1)
                is_convoy_update_pending = 1;
            else
                convoy_pending_car_slot = 0;
            if (ped_spawn_request_state && ped_spawn_request_kind == 9)
                cancel_ped_spawn();
            text_1 = (char *)&bodyguards_data_2eeb28;
            for (ii = 0; ii != 8; ++ii) {
                if (*(uint128 *)(text_1 - 8) != 0)
                    remove_convoy_car(ii, &model_hash);
                text_1 += 64;
            }
        }
    } else if ((uint8)vehicle_kind_4) {
        bodyguards_byte_2eeac8 = 1;
        value_15 = bodyguards_int_2cb0c8;
        value_16 = 8 - count_convoy_cars();
        if (value_15 < value_16)
            value_16 = bodyguards_int_2cb0c8;
        LOW32(convoy_car_count) = value_16 + convoy_car_count;
    } else {
        int_2eea74 = 0;
        text_8 = translate_text("Get into the lead vehicle");
        show_refusal_message(text_8);
    }
    if (convoy_last_menu_choice != bodyguards_int_2cb0c8) {
        value_19 = bodyguards_int_2cb0c8;
        value_20 = bodyguards_byte_2eeac8;
        convoy_last_menu_choice = bodyguards_int_2cb0c8;
        if (((uint8)vehicle_kind_4 & (uint8)bodyguards_byte_2eeac8 & 1) != 0) {
            convoy_cars_2 = count_convoy_cars();
            value_21 = value_19 <= convoy_cars_2;
            value_22 = value_19 - convoy_cars_2;
            if (!value_21)
                LOW32(convoy_car_count) = value_22 + convoy_car_count;
        }
        value_23 = 7;
        current_convoy_pending_car_slot_2 = convoy_pending_car_slot;
        while ((value_20 & 1) != 0 && !current_convoy_pending_car_slot_2 && (int)count_convoy_cars() > convoy_last_menu_choice &&
               value_23 != -1) {
            if (is_convoy_slot_used(value_23)) {
                remove_convoy_car(value_23, &model_hash);
                value_20 = bodyguards_byte_2eeac8;
                current_convoy_pending_car_slot_2 = convoy_pending_car_slot;
            } else {
                value_20 = 1;
                current_convoy_pending_car_slot_2 = 0;
            }
            --value_23;
        }
    }
    entity_26 = get_entity_from_handle(&convoy_extra_car);
    if (!entity_26) {
        convoy_extra_car = 0u;
        current_convoy_pending_car_slot = convoy_pending_car_slot;
        if (!convoy_pending_car_slot)
            goto LABEL_158;
    LABEL_152:
        tracked_entity_slot = (char *)&convoy_car_records + 64 * (int64)convoy_current_car_index;
        if (current_convoy_pending_car_slot != 2) {
            if (current_convoy_pending_car_slot != 1) {
                if (*((uint128 *)tracked_entity_slot + 1) == 0) {
                    if (ped_spawn_request_state && ped_spawn_request_kind == 9)
                        goto LABEL_239;
                } else {
                    pointer_2 = tracked_entity_slot + 16;
                    entity_9 = get_entity_from_handle((uint64 *)&convoy_car_records + 8 * (int64)convoy_current_car_index);
                    entity_10 = get_entity_from_handle(pointer_2);
                    if (is_ped_vehicle_driver(entity_9, entity_10)) {
                        convoy_pending_car_slot = 0;
                        has_no_convoy_cars = convoy_car_count == 0;
                        goto LABEL_239;
                    }
                    value_29 = 60;
                    if (!is_frame_rate_high)
                        value_29 = 30;
                    if (menu_frame_counter - convoy_option_used_at <= value_29)
                        goto LABEL_239;
                }
            LABEL_238:
                fail_convoy_car_spawn(&model_hash);
                goto LABEL_239;
            }
            value_24 = *((uint64 *)&bodyguards_block_2eeb00 + 1);
            current_current_vehicle_handle = bodyguards_block_2eeb00;
            if (bodyguards_block_2eeb00 == 0) {
                value_24 = *((uint64 *)&current_vehicle_handle + 1);
                current_current_vehicle_handle = current_vehicle_handle;
                if (current_vehicle_handle == 0 || are_handles_equal(&current_vehicle_handle, &convoy_last_player_vehicle)) {
                LABEL_207:
                    entity_3 = entity_28;
                    if (convoy_change_value == bodyguards_int_2eeaec) {
                        value_28 = 1800;
                        if (!is_frame_rate_high)
                            value_28 = 900;
                        if (menu_frame_counter - convoy_option_used_at <= value_28)
                            goto LABEL_239;
                    }
                    if (is_convoy_update_pending) {
                        convoy_pending_car_slot = 0;
                        goto LABEL_239;
                    }
                    goto LABEL_238;
                }
                *(uint64 *)&bodyguards_block_2eeb00 = current_current_vehicle_handle;
                *((uint64 *)&bodyguards_block_2eeb00 + 1) = value_24;
            }
            if (!is_vehicle_spawn_pending()) {
                are_handles_equal_2 = are_handles_equal(&current_vehicle_handle, &bodyguards_block_2eeb00);
                *(uint64 *)&jj = current_current_vehicle_handle;
                if (are_handles_equal_2) {
                    current_convoy_last_player_vehicle = convoy_last_player_vehicle;
                    int_2e34b0 = 0;
                    int_2e34b4 = 0;
                    current_vehicle_handle = convoy_last_player_vehicle;
                } else {
                    current_convoy_last_player_vehicle = current_vehicle_handle;
                }
                value_30 = 0;
                follow_target_handle = current_convoy_last_player_vehicle;
                while (value_30 != 128) {
                    if (are_handles_equal((char *)&spawned_ped_handles + value_30, &bodyguards_block_2eeb00))
                        *(uint128 *)((char *)&spawned_ped_handles + value_30) = 0u;
                    value_30 += 16;
                }
                if (is_convoy_update_pending) {
                    delete_entity_by_handle_15446a(&bodyguards_block_2eeb00, &model_hash);
                    convoy_pending_car_slot = 0;
                    entity_3 = entity_28;
                } else {
                    convoy_pending_car_slot = 2;
                    *(uint64 *)tracked_entity_slot = jj;
                    *((uint64 *)tracked_entity_slot + 1) = value_24;
                    entity_3 = entity_28;
                    convoy_option_used_at = menu_frame_counter;
                }
                goto LABEL_239;
            }
            goto LABEL_207;
        }
        entity_7 = get_entity_from_handle((uint64 *)&convoy_car_records + 8 * (int64)convoy_current_car_index);
        if (!entity_7)
            goto LABEL_238;
        entity_8 = entity_7;
        value_26 = 1200;
        if (!is_frame_rate_high)
            value_26 = 600;
        if (menu_frame_counter - convoy_option_used_at > value_26)
            goto LABEL_238;
        if (!(uint32)is_entity_vehicle(entity_7) || ped_spawn_request_state ||
            (uint32)get_vehicle_seat_occupant(entity_8, 0, value_27) != 0x1FFFF)
            goto LABEL_239;
        if (!*((uint8 *)&convoy_car_records + 64 * (int64)convoy_current_car_index + 56)) {
            call_native_int(NATIVE_SET_VEHICLE_ON_GROUND_PROPERLY, (int128 *)tracked_entity_slot, 5, 1, 0, 0);
            call_native_int(NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, (int128 *)tracked_entity_slot, 3, 1, 0, 0);
        }
        if (bodyguard_formation_choice <= 0 || bodyguard_formation_choice > 5) {
            if (bodyguard_formation_choice != 6)
                goto LABEL_235;
            current_picked_guard_model = &picked_guard_model;
        } else {
            current_picked_guard_model = (int64 *)((char *)&data_279d70 + 8 * bodyguard_formation_choice);
        }
        value_31 = *current_picked_guard_model;
        if (*current_picked_guard_model && (uint32)get_target_ped_gender(*current_picked_guard_model)) {
        LABEL_236:
            if ((uint32)request_ped_spawn(value_31, 1, 9, convoy_current_car_index)) {
                convoy_pending_car_slot = 3;
                goto LABEL_239;
            }
            goto LABEL_238;
        }
    LABEL_235:
        value_31 = 0x4C526F3BBA2D8444LL;
        goto LABEL_236;
    }
    current_convoy_pending_car_slot = convoy_pending_car_slot;
    if (convoy_pending_car_slot)
        goto LABEL_152;
    if ((uint32)get_vehicle_seat_occupant(entity_26, 0, value_17) == 0x1FFFF) {
        convoy_current_car_index = find_free_convoy_slot();
        value_18 = (int64)convoy_current_car_index << 6;
        convoy_pending_car_slot = 2;
        *(uint128 *)((char *)&convoy_car_records + value_18) = convoy_extra_car;
        *((uint8 *)&convoy_car_records + value_18 + 56) = 1;
        convoy_option_used_at = menu_frame_counter;
        is_convoy_update_pending = 0;
        convoy_extra_car = 0u;
        goto LABEL_239;
    }
LABEL_158:
    if (bodyguards_byte_2eeac8 != 1 || (int)convoy_car_count <= 0)
        goto LABEL_239;
    if (!(uint8)vehicle_kind_4) {
        convoy_car_count = 0;
        goto LABEL_239;
    }
    if (bodyguards_int_2cb0c4 < 0 || ped_spawn_request_state || *(uint32 *)spawn_mod_data || ped_model_picker_choice >= 0 ||
        forced_weapon_hash || is_spawn_request_pending || (is_spawn_request_busy & 1) != 0 || AT(uint32, spawn_queue_state, 1880) ||
        is_vehicle_spawn_pending()) {
        goto LABEL_239;
    }
    LOW32(wide_2) = 0x80000000;
    DWORD1(wide_2) = 0x80000000;
    DWORD2(wide_2) = 0x80000000;
    HIGH32(wide_2) = 0x80000000;
    for (jj = 0x41200000u;; jj = wide_3) {
        vector_1 = (Vec128)AT(uint64, entity_28, 80);
        LOW32(entity_27) = AT(uint32, entity_28, 120);
        vector_2 = v_mulps(vector_1, vector_1);
        vector_12 = vector_1;
        vector_4.m128_i32[0] = vector_2.m128_i32[1];
        *(uint64 *)((char *)vector_4.m128_u64 + 4) = JOIN64(vector_2.m128_u32[3], vector_2.m128_u32[1]);
        vector_4.m128_i32[3] = vector_2.m128_i32[3];
        vector_3 = vector_4;
        vector_3.m128_f32[0] = sqrtf((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + vector_4.m128_f32[0]) + 0.001;
        vector_10 = vector_3;
        get_entity_coords_2d(entity_28, (float *)&wide_16);
        vector_3.m128_i32[0] = vector_10.m128_i32[0];
        vector_3.m128_i32[1] = vector_10.m128_i32[0];
        vector_3.m128_i32[2] = vector_10.m128_i32[0];
        vector_3.m128_i32[3] = vector_10.m128_i32[0];
        vector_9 = v_divps(vector_12, vector_3);
        point = find_point_on_trail_behind(&follow_anchor_position_xy, &vector_11, *(float *)&jj);
        vector_5.m128_i32[0] = vector_9.m128_i32[1];
        *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_9.m128_u32[3], vector_9.m128_u32[1]);
        vector_5.m128_i32[3] = vector_9.m128_i32[3];
        if (point) {
            current_follow_anchor_position_xy = follow_anchor_position_xy;
            value_25 = DWORD1(wide_16);
            if ((float)((float)(vector_9.m128_f32[0] * (float)(*(float *)&follow_anchor_position_xy - *(float *)&wide_16)) +
                        (float)(vector_9.m128_f32[1] * (float)(*((float *)&follow_anchor_position_xy + 1) - *((float *)&wide_16 + 1)))) <=
                -3.0) {
                amount_2 = *(float *)&follow_anchor_position_z;
                vector_12 = (Vec128)LOW32(vector_11.m256_f32[1]);
                vector_10 = (Vec128)(LOW32(vector_11.m256_f32[0]) ^ wide_2);
                goto LABEL_176;
            }
        } else {
            value_25 = DWORD1(wide_16);
        }
        vector_6.m128_i32[0] = jj;
        vector_6.m128_i32[1] = jj;
        vector_6.m128_i32[2] = jj;
        vector_6.m128_i32[3] = jj;
        vector_12 = vector_5;
        *(uint64 *)vector_11.m256_f32 = vector_9.m128_u64[0];
        vector_10 = (Vec128)(*(uint128 *)&vector_9 ^ wide_2);
        vector_7 = (Vec128)(uint32)wide_16;
        vector_7.m128_i32[1] = value_25;
        amount_2 = *(float *)&entity_27;
        current_follow_anchor_position_xy = v_fnmadd231ps(vector_7, vector_9, vector_6).m128_u64[0];
        follow_anchor_position_xy = current_follow_anchor_position_xy;
        follow_anchor_position_z = entity_27;
    LABEL_176:
        LOW32(amount_3) = HIGH32(current_follow_anchor_position_xy);
        HIGH32(amount_3) = HIGH32(current_follow_anchor_position_xy);
        ground_height = get_ground_height_at(buffer_3, *(double *)&current_follow_anchor_position_xy, amount_3, amount_2 + 3.0);
        current_follow_anchor_position_z = (uint32 *)&follow_anchor_position_z;
        if (ground_height == 2)
            current_follow_anchor_position_z = buffer_3;
        *(float *)&follow_anchor_position_z = *(float *)current_follow_anchor_position_z + 0.60000002;
        follow_anchor_heading = AS(int, atan2_approx(AS(vec_f4, *(double *)vector_10.m128_u64), AS(vec_f4, *(double *)vector_12.m128_u64)));
        is_spawn_spot_clear_2 = is_spawn_spot_clear((float *)&follow_anchor_position_xy, &vector_11, entity_28);
        if (*(float *)&jj >= 100.0 || is_spawn_spot_clear_2)
            break;
        wide_3 = jj;
        *(float *)&wide_3 = *(float *)&jj + 5.0;
    }
    is_spawn_request_pending = 1;
    is_spawn_request_busy = 1;
    if (HIGH32(convoy_car_count)) {
        request_garage_car_spawn_2 = request_garage_car_spawn(convoy_vehicle_choice - 1);
        entity_3 = entity_28;
        if (!request_garage_car_spawn_2) {
            is_spawn_request_pending = 0;
            convoy_car_count = 0;
            is_spawn_request_busy = 0;
            text_29 = translate_text("No car saved in this Garage slot");
            show_refusal_message(text_29);
            goto LABEL_239;
        }
    } else {
        ped_model_picker_choice = bodyguards_int_2cb0c4;
        entity_3 = entity_28;
    }
    convoy_pending_car_slot = 1;
    convoy_current_car_index = find_free_convoy_slot();
    convoy_option_used_at = menu_frame_counter;
    bodyguards_int_2eeaec = convoy_change_value;
    convoy_last_player_vehicle = current_vehicle_handle;
    bodyguards_block_2eeb00 = 0u;
    LOW32(convoy_car_count) = convoy_car_count - 1;
    *(int64 *)((char *)&convoy_car_count + 4) = 0;
LABEL_239:
    vector_10.m128_i32[0] = menu_frame_counter % 0x1Eu;
    value_32 = 140 / ((convoy_follower_count == 0) + convoy_follower_count) - 13;
    if (value_32 >= bodyguards_int_2cb0cc)
        value_32 = bodyguards_int_2cb0cc;
    if (convoy_follow_speed != value_32) {
        value_53 = 0;
        convoy_follow_speed = value_32;
        while (value_53 != 512) {
            *(uint128 *)((char *)&convoy_car_records + value_53 + 32) = 0u;
            value_53 += 64;
        }
    }
    if (((uint8)vehicle_kind_4 & (vector_10.m128_i32[0] == 11)) == 1) {
        value_33 = 1;
        pointer_3 = (int128 *)&bodyguards_data_2eeb60;
        while (!convoy_pending_car_slot && value_33 < 8) {
            convoy_car_distance = get_convoy_car_distance(value_33, entity_3);
            value_34 = value_33 - 1;
            *(float *)&jj = convoy_car_distance + 8.0;
            convoy_car_distance_2 = get_convoy_car_distance(value_34, entity_3);
            if (convoy_car_distance_2 > *(float *)&jj) {
                wide_4 = pointer_3[3];
                wide_6 = pointer_3[1];
                wide_5 = *pointer_3;
                wide_8 = *(pointer_3 - 3);
                wide_7 = *(pointer_3 - 4);
                *(uint128 *)&buffer_2[16] = pointer_3[2];
                *(uint128 *)&buffer_2[32] = wide_4;
                wide_9 = *(pointer_3 - 2);
                wide_10 = *(pointer_3 - 1);
                wide_16 = wide_5;
                *(uint128 *)buffer_2 = wide_6;
                *pointer_3 = wide_7;
                pointer_3[1] = wide_8;
                wide_12 = *(uint128 *)buffer_2;
                wide_11 = wide_16;
                pointer_3[2] = wide_9;
                pointer_3[3] = wide_10;
                wide_14 = *(uint128 *)&buffer_2[32];
                wide_13 = *(uint128 *)&buffer_2[16];
                *(pointer_3 - 4) = wide_11;
                *(pointer_3 - 3) = wide_12;
                *(pointer_3 - 2) = wide_13;
                *(pointer_3 - 1) = wide_14;
            }
            pointer_3 += 4;
            value_33 = value_34 + 2;
        }
    }
    amount_16 = (float)value_32 + 25.0;
    amount_4 = 1.0;
    value_35 = 0;
    vector_9.m128_u64[0] = -1;
    value_108 = 0;
    value_102 = value_32;
    amount_17 = 1.0;
    while (2) {
        if (value_35 != 8) {
            *(uint64 *)&jj = (char *)&convoy_car_records + 64 * value_35;
            job_entity = (int128 *)(jj + 16);
            entity_11 = get_entity_from_handle((uint64 *)jj);
            value_36 = value_35;
            entity_12 = get_entity_from_handle(job_entity);
            vector_12.m128_u64[0] = value_36;
            if (is_convoy_slot_used(value_36)) {
                tracked_entity_slot_2 = (int128 *)jj;
                entity_13 = entity_11 != 0;
                if (vector_10.m128_i32[0] != 11)
                    goto LABEL_284;
                if (entity_11) {
                    if ((uint32)is_ped_table_value_below_five(entity_12) &&
                        (!(uint32)is_entity_vehicle(entity_11) || is_ped_vehicle_driver(entity_11, entity_12))) {
                        remove_vehicle_recipe_token(tracked_entity_slot_2);
                        pointer_4 = tracked_entity_slot_2;
                        entity_14 = get_entity_from_handle((uint64 *)tracked_entity_slot_2 + 4);
                        if (((uint8)vehicle_kind_4 & (entity_14 != 0)) == 1) {
                            get_entity_speed(pointer_4);
                            if (amount_4 >= 1.0 || get_flat_entity_distance(entity_11, entity_14) <= amount_16) {
                                tracked_entity_slot_2 = (int128 *)jj;
                                value_37 = 0;
                            } else {
                                tracked_entity_slot_2 = (int128 *)jj;
                                value_37 = (AT(uint8, jj, 58) < 9u) + AT(uint8, jj, 58);
                            }
                        } else {
                            value_37 = 0;
                            tracked_entity_slot_2 = pointer_4;
                        }
                        value_11 = (uint8)value_105 == 0;
                        amount_7 = 0.0;
                        *((uint8 *)tracked_entity_slot_2 + 58) = value_37;
                        if (value_11) {
                            get_entity_speed(buffer_1);
                            amount_7 = 0.0 + 10.0;
                        }
                        amount_4 = maxf(amount_7, 40.0);
                        call_native_with_arguments(NATIVE_SET_DRIVE_TASK_CRUISE_SPEED, 3u, *((uint64 *)tracked_entity_slot_2 + 2),
                                                   *((uint64 *)tracked_entity_slot_2 + 3), LOW32(amount_4), 0);
                        entity_13 = 1;
                    LABEL_284:
                        if (!(entity_13 & (uint8)vehicle_kind_4 ^ 1 | (entity_11 == entity_3)) &&
                            (vector_10.m128_i32[0] == 11 || *((uint8 *)tracked_entity_slot_2 + 57) || tracked_entity_slot_2[2] == 0)) {
                            LOW8(entity_27) = entity_13;
                            has_free_task_slots_2 = has_free_task_slots();
                            entity_13 = entity_27;
                            if (has_free_task_slots_2) {
                                for (kk = vector_9.m128_u64[0]; (int64)(kk + 1) > 0; --kk) {
                                    if (is_convoy_slot_used(kk)) {
                                        value_44 = (uint64)(uint32)kk << 6;
                                        if (*((uint8 *)&convoy_car_records + value_44 + 58) <= 3u) {
                                            pointer_5 = (int128 *)((char *)&convoy_car_records + value_44);
                                            entity_16 = get_entity_from_handle(pointer_5);
                                            value_11 = entity_16 == get_entity_from_handle(buffer_1);
                                            entity_3 = entity_28;
                                            if (!value_11)
                                                goto LABEL_296;
                                        }
                                    }
                                }
                                pointer_5 = &bodyguards_block_2eed50;
                                if (!convoy_trail_flag)
                                    pointer_5 = buffer_1;
                            LABEL_296:
                                get_vehicle_model_class_values(job_entity, &wide_16, &vector_11);
                                tracked_entity_slot_2 = (int128 *)jj;
                                if (!are_handles_equal(pointer_5, (uint64 *)(jj + 32)))
                                    goto LABEL_304;
                                if (*((uint8 *)tracked_entity_slot_2 + 57)) {
                                    get_entity_speed(pointer_5);
                                    if (amount_4 > 1.0)
                                        goto LABEL_304;
                                }
                                if ((uint32)wide_16 != 211 || LOW32(vector_11.m256_f32[0]) >= 3) {
                                    value_45 = 300;
                                    if (!is_frame_rate_high)
                                        value_45 = 150;
                                    if (menu_frame_counter - *((uint32 *)tracked_entity_slot_2 + 12) > value_45) {
                                    LABEL_304:
                                        task_convoy_follow_2 = task_convoy_follow(job_entity, tracked_entity_slot_2, pointer_5);
                                        *((uint8 *)tracked_entity_slot_2 + 57) = task_convoy_follow_2;
                                        text_10 = " that stands";
                                        if (!task_convoy_follow_2)
                                            text_10 = data_265828;
                                        write_log_line("convoy: car %d %x follows %x%s, %d m (last cmd %x status %d)",
                                                       vector_12.m128_u64[0], *((uint64 *)tracked_entity_slot_2 + 1),
                                                       *((uint64 *)pointer_5 + 1), text_10, value_102, (uint32)wide_16,
                                                       LOW32(vector_11.m256_f32[0]));
                                        *((uint64 *)tracked_entity_slot_2 + 4) = *(uint64 *)pointer_5;
                                        *((uint64 *)tracked_entity_slot_2 + 5) = *((uint64 *)pointer_5 + 1);
                                        *((uint32 *)tracked_entity_slot_2 + 12) = menu_frame_counter;
                                    }
                                }
                                entity_13 = entity_27;
                            }
                        }
                        ++value_108;
                        value_38 = vector_12.m128_u64[0];
                        if (entity_11 != entity_3 &&
                            (bodyguards_int_2cb0d0 != 0) & entity_13 & (uint8)vehicle_kind_4 & (vector_10.m128_i32[0] == 11)) {
                            value_46 = 240;
                            if (!is_frame_rate_high)
                                value_46 = 120;
                            if (menu_frame_counter - *((uint32 *)tracked_entity_slot_2 + 13) > value_46) {
                                entity_17 = get_entity_from_handle(tracked_entity_slot_2);
                                convoy_car_distance_3 = get_convoy_car_distance(value_38, entity_3);
                                convoy_car_distance_6 = convoy_car_distance_3;
                                get_entity_speed(buffer_1);
                                convoy_car_distance_4 = convoy_car_distance_3;
                                amount_8 = 100.0;
                                value_47 = (convoy_follow_speed + 13) * (value_38 + 1);
                                if (value_47 >= 60) {
                                    amount_8 = (float)value_47 + 40.0;
                                    if ((uint32)value_47 >= 0x69)
                                        amount_8 = 145.0;
                                }
                                if (amount_8 <= convoy_car_distance_6 ||
                                    (amount_4 = AT(float, entity_17, 120), amount_4 <= (float)(AT(float, entity_3, 120) + -25.0))) {
                                    setup_camera_aim_ray(&wide_16, &amount_18);
                                    amount_9 = 45.0;
                                    amount_20 = *((float *)&wide_16 + 2);
                                    amount_14 = *((float *)&wide_16 + 1);
                                    LOW32(entity_27) = wide_16;
                                    LOW32(value_103) = HIGH32(wide_16);
                                    value_100 = *(uint64 *)buffer_2;
                                    while (1) {
                                        amount_4 = 135.0;
                                        if (amount_9 >= 135.0)
                                            break;
                                        amount_4 = amount_9;
                                        *(float *)&jj = amount_9;
                                        point_2 = find_point_on_trail_behind(&vector_11, buffer_3, amount_9);
                                        amount_10 = *(float *)&jj;
                                        if (!point_2)
                                            break;
                                        value_101 = *(uint64 *)vector_11.m256_f32;
                                        if ((float)((float)((float)(vector_11.m256_f32[2] - amount_20) * *((float *)&value_100 + 1)) +
                                                    (float)((float)((float)(vector_11.m256_f32[0] - *(float *)&entity_27) *
                                                                    *(float *)&value_103) +
                                                            (float)((float)(vector_11.m256_f32[1] - amount_14) * *(float *)&value_100))) <=
                                                (float)(sqrtf((float)((float)(vector_11.m256_f32[2] - amount_20) *
                                                                      (float)(vector_11.m256_f32[2] - amount_20)) +
                                                              (float)((float)((float)(vector_11.m256_f32[0] - *(float *)&entity_27) *
                                                                              (float)(vector_11.m256_f32[0] - *(float *)&entity_27)) +
                                                                      (float)((float)(vector_11.m256_f32[1] - amount_14) *
                                                                              (float)(vector_11.m256_f32[1] - amount_14)))) *
                                                        0.5) ||
                                            convoy_car_distance_6 >= 140.0) {
                                            amount_15 = vector_11.m256_f32[2];
                                            is_spawn_spot_clear_3 = is_spawn_spot_clear(vector_11.m256_f32, buffer_3, entity_3);
                                            amount_10 = *(float *)&jj;
                                            if (is_spawn_spot_clear_3) {
                                                *(float *)&entity_27 = amount_15 + 0.5;
                                                atan2_approx_2 =
                                                    AS(float, atan2_approx(AS(vec_f4, AS_DOUBLE(buffer_3[0] ^ 0x8000000080000000LL)),
                                                                           AS(vec_f4, AS_DOUBLE((uint64)buffer_3[1]))));
                                                set_entity_position(tracked_entity_slot_2, *(float *)&value_101, *((float *)&value_101 + 1),
                                                                    *(float *)&entity_27, atan2_approx_2);
                                                if ((uint32)is_entity_vehicle(entity_17))
                                                    call_native_int(NATIVE_SET_VEHICLE_FORWARD_SPEED, tracked_entity_slot_2, 4,
                                                                    AS_UINT32(minf(convoy_car_distance_4, 25.0)), 0, 0);
                                                amount_4 = 0.0;
                                                tracked_entity_slot_2[2] = 0u;
                                                convoy_car_distance_5 = (int)convoy_car_distance_6;
                                                value_48 = (int)*(float *)&jj;
                                                *((uint32 *)tracked_entity_slot_2 + 13) = menu_frame_counter;
                                                *((uint8 *)tracked_entity_slot_2 + 58) = 0;
                                                write_log_line("convoy: car %d was %d m away, back on my track %d m behind", value_38,
                                                               convoy_car_distance_5, value_48);
                                                break;
                                            }
                                        }
                                        amount_9 = amount_10 + 10.0;
                                    }
                                }
                            }
                        }
                    LABEL_329:
                        ++vector_9.m128_u64[0];
                        value_35 = value_38 + 1;
                        continue;
                    }
                    get_entity_coords_2d(entity_11, (float *)buffer_3);
                    amount_5 = *(float *)buffer_3;
                    amount_6 = *(float *)&buffer_3[1];
                } else {
                    amount_5 = 1000000000.0;
                    amount_6 = 0.0;
                }
                value_11 = entity_11 == 0;
                text_9 = "thrown away";
                value_39 = !value_11;
                *(float *)&entity_27 = (float)((float)(amount_5 - amount_18) * (float)(amount_5 - amount_18)) +
                                       (float)((float)(amount_6 - amount_19) * (float)(amount_6 - amount_19));
                if (*(float *)&entity_27 < 144.0)
                    text_9 = "left to him";
                value_40 = entity_12 != 0;
                is_ped_table_value_below = is_ped_table_value_below_five(entity_12);
                value_38 = vector_12.m128_u64[0];
                write_log_line("convoy: car %d %s (car %d, driver %d, alive %d)", vector_12.m128_i32[0], text_9, value_39, value_40,
                               is_ped_table_value_below);
                amount_4 = 144.0;
                if (*(float *)&entity_27 >= 144.0) {
                    remove_convoy_car(value_38, &model_hash);
                    entity_3 = entity_28;
                } else {
                    current_menu_job_work_area = menu_job_work_area;
                    value_41 = 0;
                    *(uint64 *)vector_11.m256_f32 = job_entity;
                    while (value_41 != 768) {
                        if (*(uint8 *)(current_menu_job_work_area + value_41 + 16) == 9) {
                            value_42 = current_menu_job_work_area + value_41;
                            if (are_handles_equal((uint64 *)(current_menu_job_work_area + value_41), job_entity)) {
                                AT(uint64, value_42, 16) = 0;
                                *(uint128 *)value_42 = 0u;
                            }
                        }
                        value_41 += 24;
                    }
                    entity_15 = get_entity_from_handle(job_entity);
                    value_43 = jj;
                    if (entity_15) {
                        call_native_with_arguments(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS, 3u, AT(uint64, jj, 16), AT(uint64, jj, 24),
                                                   0, 0);
                        call_native_with_result(NATIVE_SET_PED_AS_NO_LONGER_NEEDED, &vector_11, 1, (char *)&wide_16);
                    }
                    entity_3 = entity_28;
                    if (!AT(uint8, value_43, 56))
                        call_entity_cleanup_native((int128 *)value_43);
                    amount_4 = 0.0;
                    AT(uint128, value_43, 32) = 0u;
                    AT(uint128, value_43, 48) = 0u;
                    *(uint128 *)value_43 = 0u;
                    AT(uint128, value_43, 16) = 0u;
                }
                goto LABEL_329;
            }
            value_38 = vector_12.m128_u64[0];
            goto LABEL_329;
        }
        break;
    }
    convoy_follower_count = value_108;
    if (!entity_26 && (bodyguards_byte_2eeac8 & 1) != 0 && !value_108 && !convoy_pending_car_slot && !(uint32)convoy_car_count) {
        bodyguards_byte_2eeac8 = 0;
        int_2eea74 = 0;
    }
    current_convoy_spawn_request_4 = current_convoy_spawn_request_5;
    if ((uint8)vehicle_kind_4) {
        current_convoy_leader_trail = convoy_leader_trail;
        value_49 = AT(uint32, convoy_leader_trail, 768);
        get_entity_coords_2d(entity_3, (float *)&wide_16);
        value_50 = wide_16;
        if (value_49) {
            value_51 = DWORD1(wide_16);
            value_52 = 12LL * (((uint8)value_49 - 1) & 0x3F);
            if ((float)((float)((float)(*(float *)&wide_16 - AT(float, current_convoy_leader_trail, value_52)) *
                                (float)(*(float *)&wide_16 - AT(float, current_convoy_leader_trail, value_52))) +
                        (float)((float)(*((float *)&wide_16 + 1) - *(float *)(current_convoy_leader_trail + value_52 + 4)) *
                                (float)(*((float *)&wide_16 + 1) - *(float *)(current_convoy_leader_trail + value_52 + 4)))) <= 64.0)
                goto LABEL_345;
        } else {
            value_51 = DWORD1(wide_16);
        }
        AT(uint32, current_convoy_leader_trail, 768) = value_49 + 1;
        value_54 = 12 * (value_49 & 0x3F);
        AT(uint32, current_convoy_leader_trail, value_54) = value_50;
        *(uint32 *)(current_convoy_leader_trail + value_54 + 4) = value_51;
        *(uint32 *)(current_convoy_leader_trail + value_54 + 8) = AT(uint32, entity_3, 120);
    }
LABEL_345:
    value_55 = value_110;
    if (((menu_frame_counter % 0x1Eu != 17) & (uint8) ~(uint8)value_110) == 0) {
        buffer_3[0] = 0;
        value_107 = 9;
        entity_18 = 0;
        wide_16 = 0u;
        *(uint128 *)buffer_2 = 0u;
        memset(&vector_11, 0, sizeof(vector_11));
        call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)&wide_16);
        entity_19 = get_entity_from_handle(&wide_16);
        if (entity_19) {
            get_ped_vehicle(&wide_16, &vector_11);
            if (*(uint128 *)vector_11.m256_f32 == 0)
                entity_18 = 0;
            else
                entity_18 = get_entity_from_handle(&vector_11);
            get_vehicle_model_class_values(&wide_16, buffer_3, &value_107);
        }
        value_56 = !value_55 && bodyguards_int_2eed68 && !((int_2eea74 == 0) | (uint8)vehicle_kind_4 ^ 1 | (entity_18 == entity_3)) &&
                   (uint32)is_entity_vehicle(entity_18) && is_ped_vehicle_driver(entity_18, entity_19);
        value_11 = entity_19 == 0;
        current_convoy_trail_flag = convoy_trail_flag;
        if (value_11 || convoy_trail_flag == 0) {
            value_57 = 0;
        } else {
            are_handles_equal_3 = are_handles_equal(&wide_16, &bodyguards_block_2eed40);
            value_57 = 0;
            if (are_handles_equal_3 && buffer_3[0] == 211)
                value_57 = value_107 < 3;
        }
        if (value_56) {
            if (!value_57 && (uint32)(menu_frame_counter - bodyguards_int_2eed60) > 0x96 ||
                bodyguards_byte_2eed65 && (get_entity_speed(buffer_1), 0.0 > 1.0)) {
                if (has_free_task_slots()) {
                    bodyguards_byte_2eed65 = task_convoy_follow(&wide_16, &vector_11, buffer_1);
                    bodyguards_block_2eed50 = *(uint128 *)vector_11.m256_f32;
                    bodyguards_block_2eed40 = wide_16;
                    convoy_trail_flag = 1;
                    bodyguards_int_2eed60 = menu_frame_counter;
                    write_log_line("convoy: companion %x follows my car (last cmd %x status %d)", (uint32)wide_16, buffer_3[0], value_107);
                }
            }
        } else if (current_convoy_trail_flag) {
            if (value_57) {
                call_native_with_arguments(NATIVE_CLEAR_PED_TASKS, 4u, wide_16, *((int64 *)&wide_16 + 1), 0, 0);
                write_log_line("convoy: companion escort cleared", 0.0);
            }
            convoy_trail_flag = 0;
        }
    }
    value_58 = is_menu_open && menu_page_number == 159 && menu_frame_counter % 0xFu == 4;
    if (value_58 || has_no_convoy_cars) {
        catalog_group_text = get_catalog_group_text(bodyguards_int_2cb0c4);
        append_number_2 = append_number(bodyguards_data_2cb0e0, value_108);
        text_11 = translate_text(" / 8 cars");
        append_string(append_number_2, text_11);
        if (has_no_convoy_cars)
            set_game_text_translated(bodyguards_data_2cb0e0);
        copy_utf8_string(&bodyguards_data_2cb120, &bodyguards_data_2cb14f, catalog_group_text);
        has_no_convoy_cars = 0;
    }
    memset(&vector_11, 0, sizeof(vector_11));
    if ((current_convoy_spawn_request_4 & 0xFFFFFFFE) == 2) {
        wide_16 = 0u;
        *(uint128 *)buffer_2 = 0u;
        call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &wide_16);
        entity_20 = get_entity_from_handle(&wide_16);
        *(uint64 *)buffer_3 = 0;
        if (!entity_20 ||
            ((entity_21 = entity_20, get_entity_coords_2d(entity_20, (float *)buffer_3), !(uint32)is_entity_vehicle(entity_21))
                 ? (is_vehicle_attached_to_trailer = 0)
                 : (is_vehicle_attached_to_trailer =
                        call_native_with_arguments(NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER, 2u, wide_16, *((int64 *)&wide_16 + 1), 0, 0) & 1),
             !(uint32)is_entity_vehicle(entity_21) ||
                 (vector_10.m128_i32[0] = buffer_3[1],
                  (float)((float)((float)(*(float *)buffer_3 - amount_18) * (float)(*(float *)buffer_3 - amount_18)) +
                          (float)((float)(*(float *)&buffer_3[1] - amount_19) * (float)(*(float *)&buffer_3[1] - amount_19))) > 900.0))) {
            text_12 = "Towing: get in the towing vehicle first";
            goto LABEL_398;
        }
        if ((uint32)current_convoy_spawn_request_4 == 3) {
            if (is_vehicle_attached_to_trailer) {
                call_native_with_arguments(NATIVE_DETACH_VEHICLE_FROM_TRAILER, 2u, wide_16, *((int64 *)&wide_16 + 1), 0, 0);
                text_15 = translate_text("Trailer detached");
                set_game_text_translated(text_15);
                goto LABEL_410;
            }
            text_19 = translate_text("No trailer on this vehicle");
            set_game_text_translated(text_19);
            text_18 = "No trailer on this vehicle";
        LABEL_412:
            text_20 = translate_text(text_18);
            show_refusal_message(text_20);
            goto LABEL_413;
        }
        if (((bodyguards_int_2eed70 != 0) | is_vehicle_attached_to_trailer) == 1) {
            text_12 = "A trailer is coupled already";
            goto LABEL_398;
        }
        game_global_pointer_4 = read_game_global_pointer(GAME_DC27180);
        value_82 = 0;
        if (game_global_pointer_4) {
            value_83 = AT(uint64, game_global_pointer_4, 32);
            value_11 = *(uint64 *)game_global_pointer_4 == 0;
            *(uint64 *)&jj = *(uint64 *)game_global_pointer_4;
            if (!value_11 && value_83 != 0)
                value_82 = AT(uint32, game_global_pointer_4, 12);
        } else {
            value_83 = 0;
            *(uint64 *)&jj = 0;
        }
        wide_15 = 0u;
        value_84 = 0;
        entity_28 = 0;
        vector_12.m128_u64[0] = game_global_pointer_4;
        vector_9.m128_i32[0] = 1147207680;
        while (value_82 <= 0x400 && value_84 < value_82) {
            value_85 = AT(uint32, game_global_pointer_4, 8);
            buffer_1[0] = wide_15;
            if ((~*(uint32 *)(value_83 + 4 * value_84) & 0x1FFFF) == 0) {
                entity_25 = jj + value_84 * value_85;
                if (entity_25 != entity_21) {
                    if (!(uint32)is_entity_vehicle(entity_25) || (uint32)get_vehicle_seat_count(entity_25) ||
                        (get_entity_coords_2d(entity_25, (float *)&value_107), amount_12 = *(float *)&value_107 - *(float *)buffer_3,
                         (float)((float)(amount_12 * amount_12) +
                                 (float)((float)(amount_21 - vector_10.m128_f32[0]) * (float)(amount_21 - vector_10.m128_f32[0]))) >=
                             vector_9.m128_f32[0]) ||
                        (*(float *)&vehicle_kind_4 = (float)(amount_12 * amount_12) + (float)((float)(amount_21 - vector_10.m128_f32[0]) *
                                                                                              (float)(amount_21 - vector_10.m128_f32[0])),
                         get_entity_script_handle(entity_25, buffer_1), buffer_1[0] == 0)) {
                        game_global_pointer_4 = vector_12.m128_u64[0];
                        wide_15 = 0u;
                    } else {
                        wide_15 = 0u;
                        value_11 = (call_native_with_arguments(NATIVE_IS_TRAILER_ATTACHED, 2u, *(int64 *)&buffer_1[0],
                                                               *((int64 *)&buffer_1[0] + 1), 0, 0) &
                                    1) == 0;
                        game_global_pointer_4 = vector_12.m128_u64[0];
                        if (value_11) {
                            entity_28 = entity_25;
                            *(uint128 *)&ymmword_2EED78.m256_f32[4] = buffer_1[0];
                            vector_9.m128_i32[0] = vehicle_kind_4;
                        }
                    }
                }
            }
            current_convoy_spawn_request_4 = current_convoy_spawn_request_5;
            ++value_84;
        }
        if (entity_28) {
            *(uint128 *)ymmword_2EED78.m256_f32 = wide_16;
            convoy_step_started_at = menu_frame_counter;
            bodyguards_int_2eed70 = 2;
            has_vehicle_attached_part_2 = has_vehicle_attached_part(entity_21);
            value_55 = value_110;
            if (has_vehicle_attached_part_2) {
            LABEL_522:
                play_ui_sound(3);
                goto LABEL_414;
            }
            value_86 = game_A9CB50(AT(uint32, entity_21, 156));
            game_global_pointer_5 = read_game_global_pointer(GAME_E0ECDD8);
            game_global_pointer_6 = read_game_global_pointer(GAME_EA7DAC0);
            value_87 = 0;
            if (game_global_pointer_5)
                value_88 = AT(uint64, game_global_pointer_5, 24);
            else
                value_88 = 0;
            if (value_86)
                value_87 = AT(uint32, value_86, 736);
            if (value_88 != 0 && game_global_pointer_6 != 0) {
                value_89 = AT(uint32, game_global_pointer_5, 20);
                if (value_89 < 0x2710 && value_87 != 0) {
                    value_90 = 0;
                LABEL_533:
                    for (mm = 0; value_89 != mm; ++mm) {
                        value_91 = *(uint32 *)(value_88 + 4 * mm);
                        if (!value_90 && value_91 != 0 && AT(uint64, game_global_pointer_6, value_91) == GAME_A5167A0 &&
                            *(uint32 *)(game_global_pointer_6 + value_91 + 28) == value_87) {
                            value_92 = *(uint64 *)(game_global_pointer_6 + value_91 + 16);
                            if (value_92) {
                                value_93 = AT(uint64, value_92, 48);
                                value_94 = AT(uint32, value_92, 40);
                                if (value_93 != 0 && value_94 < 0x1000) {
                                    value_95 = value_94;
                                    for (nn = 0; nn != value_95; ++nn) {
                                        vehicle_model_info = find_vehicle_model_info(*(uint32 *)(value_93 + 4 * nn));
                                        if (vehicle_model_info) {
                                            value_96 = AT(uint64, vehicle_model_info, 80);
                                            vehicle_model_info_2 = vehicle_model_info;
                                            if (value_96) {
                                                if (AT(uint8, vehicle_model_info, 25) == 1 &&
                                                    (uint32)get_model_info_type_hash(vehicle_model_info) == -1923051535) {
                                                    value_97 = AT(uint32, vehicle_model_info_2, 72);
                                                    if (value_97 <= 0xFF) {
                                                        value_98 = AT(uint8, vehicle_model_info_2, 113);
                                                        while (value_98 < value_97) {
                                                            value_11 = *(uint32 *)(value_96 + 4 * value_98++) == 115;
                                                            if (value_11) {
                                                                value_99 = *(uint32 *)(value_93 + 4 * nn);
                                                                current_convoy_spawn_request_4 = current_convoy_spawn_request_5;
                                                                if (!*(uint32 *)(value_93 + 4 * nn))
                                                                    goto LABEL_554;
                                                                call_native_with_arguments(NATIVE_ADD_MOD_ITEM_TO_VEHICLE, 3u, wide_16,
                                                                                           *((int64 *)&wide_16 + 1), value_99, 0);
                                                                bodyguards_int_2eed70 = 1;
                                                                write_log_line("r46b tow: tow bar %x fitted", value_99);
                                                                value_55 = value_110;
                                                                goto LABEL_522;
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                        current_convoy_spawn_request_4 = current_convoy_spawn_request_5;
                                    }
                                }
                                break;
                            }
                        }
                    }
                }
            } else {
                value_90 = game_global_pointer_6 == 0;
                value_89 = 0;
                if (value_87)
                    goto LABEL_533;
            }
        LABEL_554:
            text_27 = translate_text("No tow hitch here: fit a tow bar (Vehicle Customize > Towing) or use a truck");
            set_game_text_translated(text_27);
            text_28 = translate_text("No tow hitch here: fit a tow bar (Vehicle Customize > Towing) or use a truck");
            show_refusal_message(text_28);
            bodyguards_int_2eed70 = 0;
        } else {
            text_25 = translate_text("No free trailer within 30 m (Spawn a trailer)");
            set_game_text_translated(text_25);
            text_26 = translate_text("No free trailer within 30 m (Spawn a trailer)");
            show_refusal_message(text_26);
        }
        value_55 = value_110;
    } else if (bodyguards_int_2eed70) {
        entity_22 = get_entity_from_handle(&convoy_last_leader_pose);
        if (!entity_22)
            goto LABEL_413;
        entity_23 = entity_22;
        if (!(uint32)is_entity_vehicle(entity_22) || !get_entity_from_handle(&ymmword_2EED78.m256_f32[4]))
            goto LABEL_413;
        if (bodyguards_int_2eed70 == 2) {
            wide_16 = *(uint128 *)ymmword_2EED78.m256_f32;
            *(uint128 *)buffer_2 = *(uint128 *)&ymmword_2EED78.m256_f32[4];
            *(uint64 *)&buffer_2[16] = 0;
            call_native_guarded(NATIVE_ATTACH_VEHICLE_TO_TRAILER, &wide_16, 5u, &vector_11);
            convoy_step_started_at = menu_frame_counter;
            bodyguards_int_2eed70 = 3;
        } else if (bodyguards_int_2eed70 == 1) {
            if ((uint32)has_vehicle_attached_part(entity_23)) {
                bodyguards_int_2eed70 = 2;
            } else if ((uint32)(menu_frame_counter - convoy_step_started_at) >= 0x79) {
                bodyguards_int_2eed70 = 0;
                text_12 = "The tow bar gave this vehicle no hitch";
            LABEL_398:
                text_13 = translate_text(text_12);
                set_game_text_translated(text_13);
                text_14 = translate_text(text_12);
                show_refusal_message(text_14);
            }
        } else if ((uint32)(menu_frame_counter - convoy_step_started_at) >= 0xF) {
            is_vehicle_attached_to_trailer_2 = call_native_with_arguments(
                NATIVE_IS_VEHICLE_ATTACHED_TO_TRAILER, 2u, *(int64 *)ymmword_2EED78.m256_f32, *(int64 *)&ymmword_2EED78.m256_f32[2], 0, 0);
            text_16 = "Trailer coupled";
            if ((is_vehicle_attached_to_trailer_2 & 1) == 0)
                text_16 = "This trailer does not fit this vehicle's hitch";
            write_log_line("r46b tow: attach %x + %x -> %d", *(uint64 *)ymmword_2EED78.m256_f32, *(uint64 *)&ymmword_2EED78.m256_f32[4],
                           is_vehicle_attached_to_trailer_2 & 1, 0.0);
            text_17 = translate_text(text_16);
            set_game_text_translated(text_17);
            if ((is_vehicle_attached_to_trailer_2 & 1) == 0) {
                text_18 = "This trailer does not fit this vehicle's hitch";
                goto LABEL_412;
            }
        LABEL_410:
            play_ui_sound(3);
        LABEL_413:
            bodyguards_int_2eed70 = 0;
        }
    }
LABEL_414:
    if ((uint32)(current_convoy_spawn_request_4 - 16) <= 5) {
        game_global_pointer_3 = read_game_global_pointer(GAME_E0DBCB0);
        if (game_global_pointer_3)
            amount_11 = AT(float, game_global_pointer_3, 80);
        else
            amount_11 = 0.0;
        *(float *)&wide_16 = (float)(amount_11 * 2.5) + amount_18;
        if (game_global_pointer_3)
            amount_17 = AT(float, game_global_pointer_3, 84);
        value_59 = bodyguards_data_279df0[current_convoy_spawn_request_4 - 16];
        text_21 = (uint8 *)bodyguards_data_224ba0[6 * current_convoy_spawn_request_4 - 71];
        *((float *)&wide_16 + 1) = (float)(amount_17 * 2.5) + amount_19;
        DWORD2(wide_16) = value_106;
        text_22 = translate_text(text_21);
        if ((uint32)queue_object_spawn(value_59, &wide_16, 0, 0, text_22)) {
            play_ui_sound(3);
        } else {
            text_23 = translate_text("Spawn queue busy: try again");
            show_refusal_message(text_23);
        }
    }
    memset(&vector_11, 0, sizeof(vector_11));
    if ((((uint32)current_convoy_spawn_request_4 != 4) & value_109) != 0) {
        if ((int)current_convoy_spawn_request_4 >= 64) {
            value_60 = current_convoy_spawn_request_4 - 64;
            if (value_60 < guard_list_row_count) {
                current_animation_request_state = animation_request_state;
                wide_16 = *(uint128 *)(guard_list_rows + 88LL * (uint32)value_60);
                if ((int)animation_request_state >= 2 && DWORD1(animation_request_state) == 0) {
                    current_animation_run_stage = animation_run_stage;
                    current_animated_ped_handles = (uint64 *)animated_ped_handles;
                    value_61 = (animation_run_stage & (uint32) ~(animation_run_stage >> 31)) + 1LL;
                    while (--value_61) {
                        are_handles_equal_4 = are_handles_equal(&wide_16, current_animated_ped_handles);
                        current_animated_ped_handles += 2;
                        if (are_handles_equal_4) {
                            if (current_animation_request_state == 2 && !paired_animation_index && current_animation_run_stage != 1) {
                                park_running_animations();
                                stop_running_animations();
                                break;
                            }
                            stop_running_animations();
                            goto LABEL_440;
                        }
                    }
                }
                parked_animation_index = find_parked_animation_index(&wide_16);
                if (parked_animation_index >= 0)
                    remove_parked_animation(parked_animation_index, 1);
            LABEL_440:
                play_ui_sound(4);
            }
        }
    } else {
        if (!value_55) {
            stop_running_animations();
            play_ui_sound(3);
        }
        while (parked_animation_count)
            remove_parked_animation(parked_animation_count - 1, 1);
    }
    if (menu_frame_counter % 0x1Eu == 17) {
        current_parked_animation_count = parked_animation_count;
        while (current_parked_animation_count > 0) {
            value_62 = parked_animation_list + ((uint64)(uint32)--current_parked_animation_count << 6);
            wide_16 = *(uint128 *)value_62;
            vector_8 = v_pmovzxdq((Vec128)AT(uint64, value_62, 16));
            *(uint64 *)vector_11.m256_f32 = 0;
            *(Vec128 *)buffer_2 = vector_8;
            *(uint64 *)&buffer_2[16] = 1;
            if (get_entity_from_handle((uint64 *)value_62))
                call_native_guarded(NATIVE_IS_ENTITY_PLAYING_ANIM, &wide_16, 5u, &vector_11);
            if ((LOW8(vector_11.m256_f32[0]) & 1) != 0) {
                AT(uint8, value_62, 28) = 0;
            } else if (!get_entity_from_handle((uint64 *)value_62) ||
                       (value_63 = AT(uint8, value_62, 28) + 1, AT(uint8, value_62, 28) = value_63, value_63 >= 2u)) {
                remove_parked_animation(current_parked_animation_count, 0);
            }
        }
    }
    if (is_menu_open && menu_page_number == 161 && (has_parked_animations_changed || !(menu_frame_counter % 0xFu))) {
        value_64 = 0;
        value_65 = 0;
        value_66 = 0;
        has_parked_animations_changed = 0;
        while (1) {
            value_67 = (int)value_64;
            if ((int)animation_request_state < 2 || DWORD1(animation_request_state) || value_66 >= animation_run_stage ||
                (int)value_64 >= 40)
                break;
            current_guard_list_rows = guard_list_rows;
            if (get_entity_from_handle((uint64 *)(value_65 + animated_ped_handles)) &&
                (uint32)is_playing_menu_animation((uint64 *)(value_65 + animated_ped_handles))) {
                *(uint64 *)&jj = value_64;
                value_68 = 88LL * (int)value_64;
                current_guard_list_rows_2 = guard_list_rows;
                value_69 = animated_ped_handles + value_65;
                AT(uint64, guard_list_rows, value_68) = AT(uint64, animated_ped_handles, value_65);
                *(uint64 *)(current_guard_list_rows_2 + value_68 + 8) = AT(uint64, value_69, 8);
                write_occupant_name_2 = (uint8 *)write_occupant_name(current_guard_list_rows + 88 * value_67 + 16, value_69, &model_hash);
                append_string_2 = append_string(write_occupant_name_2, ": ");
                current_guard_list_rows_3 = guard_list_rows;
                if (paired_animation_index >= 11LL || paired_animation_index == 0)
                    text_24 = (char *)&animation_status_names + 30 * ((value_65 != 0) & (uint8)(animation_primary_id != 0));
                else
                    text_24 = translate_text(*((uint8 **)&data_224d80 + 2 * paired_animation_index - 1));
                copy_utf8_string(append_string_2, current_guard_list_rows_3 + value_68 + 87, text_24);
                value_64 = (uint32)(jj + 1);
            }
            ++value_66;
            value_65 += 16;
        }
        current_parked_animation_count_2 = parked_animation_count;
        value_70 = (int64)(int)value_64 << 32;
        value_71 = 88LL * (int)value_64 + 87;
        value_72 = ((uint64)(uint32)parked_animation_count << 6) - 64;
        while (current_parked_animation_count_2 > 0 && value_67 < 40) {
            value_73 = guard_list_rows + value_71 - 71;
            value_74 = parked_animation_list + value_72;
            *(uint64 *)(value_73 - 16) = AT(uint64, parked_animation_list, value_72);
            *(uint64 *)(value_73 - 8) = AT(uint64, value_74, 8);
            write_occupant_name_3 = (uint8 *)write_occupant_name(value_73, value_74, &model_hash);
            append_string_3 = append_string(write_occupant_name_3, ": ");
            copy_utf8_string(append_string_3, value_71 + guard_list_rows, parked_animation_list + value_72 + 29);
            ++value_67;
            value_72 -= 64LL;
            --current_parked_animation_count_2;
            value_71 += 88;
            value_70 += 0x100000000LL;
        }
        value_75 = value_70 >> 32;
        value_76 = 0;
        value_77 = value_67;
        while (value_76 < value_75) {
            for (i1 = (uint8 *)(guard_list_rows + 88 * value_76 + 16);; ++i1) {
                value_78 = (uint8)*i1;
                if (!*i1)
                    break;
                value_77 = value_78 + 31 * value_77;
            }
            ++value_76;
        }
        if (guard_list_row_count != (uint32)value_67 || value_77 != bodyguards_int_2eedb0) {
            guard_list_row_count = value_67;
            bodyguards_int_2eedb0 = value_77;
            ++game_native_call_count;
        }
    }
    value_79 = 0;
    if (!integrity_block_frame && (uint32)bodyguards_int_2eedb4 <= 0x10)
        value_79 = bodyguards_int_2eedb4;
    memset(&vector_11, 0, sizeof(vector_11));
    if (bodyguards_int_2eedb8) {
        if (value_79 != bodyguards_int_2eedb8 || !are_handles_equal(&model_hash, &convoy_tracked_vehicle)) {
            if (get_entity_from_handle(&convoy_tracked_vehicle))
                call_native_with_arguments(NATIVE_PED_CLEAR_LOCO_MOTION, 2u, convoy_tracked_vehicle,
                                           *((int64 *)&convoy_tracked_vehicle + 1), 0, 0);
            bodyguards_int_2eedb8 = 0;
            goto LABEL_487;
        }
    LABEL_488:
        entity_24 = get_entity_from_handle(&model_hash);
        if (entity_24) {
            value_80 = game_41F230(AT(uint32, entity_24, 156), 0.0);
            goto LABEL_491;
        }
    } else {
    LABEL_487:
        if (value_79)
            goto LABEL_488;
    }
    value_80 = 0;
LABEL_491:
    result = is_valid_pointer(value_80);
    if ((uint32)result) {
        if (!bodyguards_int_2eedb8 || (result = menu_frame_counter / 0x3Cu, !(menu_frame_counter % 0x3Cu)) &&
                                          (result = (uint32)(menu_frame_counter - bodyguards_int_2eedd0), (uint32)result >= 0x78) &&
                                          AT(uint32, value_80, 4276) == -1) {
            value_81 = bodyguards_data_279e20[value_79];
            wide_16 = model_hash;
            *(uint64 *)buffer_2 = value_81;
            *(Vec256 *)&buffer_2[8] = bodyguards_block_245080;
            call_native_guarded(NATIVE_PED_EMOTIONAL_PRESET_LOCO_MOTION, &wide_16, 7u, &vector_11);
            bodyguards_int_2eedb8 = value_79;
            convoy_tracked_vehicle = model_hash;
            bodyguards_int_2eedd0 = menu_frame_counter;
            return write_log_line("r46b walk style %d key %x, handle %d", value_79, value_81, AT(uint32, value_80, 4276));
        }
    }
    return result;
}

// Counts the convoy cars in use or being made.
int64 count_convoy_cars(void) {
    int64 result, i;
    int64 value_1;

    result = (uint32)convoy_car_count + (convoy_pending_car_slot == 1) + (uint32)(convoy_extra_car != 0);
    for (i = 0; i != 512; i += 64) {
        value_1 = *(uint128 *)((char *)&convoy_car_records + i) != 0;
        result = value_1 + (uint32)result;
    }
    return result;
}

// Checks a convoy slot holds a finished car.
int64 is_convoy_slot_used(uint32 arg_1) {
    return *((uint128 *)&convoy_car_records + 4 * (int64)(int)arg_1 + 1) != 0 && convoy_pending_car_slot != JOIN64(arg_1, 3);
}

// Deletes a convoy car unless occupied and clears its slot.
int64 remove_convoy_car(int arg_1, int64 model_hash) {
    int64 result, value_1, value_3, value_4;
    bool value_2;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_1 = (char *)&convoy_car_records + 64 * (int64)arg_1;
    result = get_entity_from_handle(text_1);
    if (result) {
        result = get_vehicle_seat_occupant(result, 0, value_1);
        value_2 = 1;
        if ((uint32)result != 0x1FFFF) {
            result = get_ped_by_pool_index(result);
            if (result) {
                result = get_story_character_kind(result);
                value_2 = (uint32)result != 0;
            }
        }
    } else {
        value_2 = 0;
    }
    value_3 = 0;
    value_4 = 0;
    while (value_3 != 32) {
        if (*(uint8 *)(menu_job_work_area + value_4 + 16) == 9) {
            result = are_handles_equal((uint64 *)(value_4 + menu_job_work_area), (uint64 *)text_1 + 2);
            if ((uint32)result)
                result = remove_job_entity(value_3);
        }
        ++value_3;
        value_4 += 24;
    }
    if (value_2 && !text_1[56])
        result = delete_entity_by_handle_15446a(text_1, model_hash);
    *((uint128 *)text_1 + 2) = 0u;
    *((uint128 *)text_1 + 3) = 0u;
    *(uint128 *)text_1 = 0u;
    *((uint128 *)text_1 + 1) = 0u;
    return result;
}

// Returns the first empty of seven convoy slots.
int64 find_free_convoy_slot(void) {
    int64 value_1, result;
    char *text_1;

    text_1 = (char *)&bodyguards_data_2eeb28;
    value_1 = 0;
    result = 7;
    while (value_1 != 7) {
        if (*(uint128 *)(text_1 - 8) == 0)
            return (uint32)value_1;
        ++value_1;
        text_1 += 64;
    }
    return result;
}

// Returns the flat distance to a convoy car, or a huge value.
float get_convoy_car_distance(int arg_1, int64 entity) {
    int64 entity_2;

    if (is_convoy_slot_used(arg_1) && (entity_2 = get_entity_from_handle((uint64 *)&convoy_car_records + 8 * (int64)arg_1)) != 0)
        return get_flat_entity_distance(entity_2, entity);
    else
        return 1000000000.0;
}

// Gives a convoy driver a task to follow the target at a speed and gap. Careful: this C does not know where the
// original gets xmm0_4 from; the ELF uses the exact code.
int64 task_convoy_follow(int128 *pointer_1, uint128 *pointer_2, uint128 *pointer_3) {
    float amount_1, current_convoy_follow_speed, current_convoy_follow_speed_2;
    int64 entity, entity_2, entity_3, value_2, value_3, value_4, value_5;
    uint32 value_1;
    int128 wide_1;
    uint128 buffer_1[3];
    uint8 buffer_2[40];
    int128 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    pointer_4 = pointer_1;
    entity = get_entity_from_handle(pointer_2);
    entity_2 = get_entity_from_handle(pointer_3);
    current_convoy_follow_speed = (float)convoy_follow_speed;
    entity_3 = entity_2;
    value_1 = 0;
    if (entity != 0 && entity_2 != 0) {
        current_convoy_follow_speed_2 = (float)convoy_follow_speed;
        get_entity_speed(pointer_3);
        if (amount_1 >= 1.0) {
            current_convoy_follow_speed = current_convoy_follow_speed_2;
        } else {
            value_1 = 1;
            current_convoy_follow_speed = current_convoy_follow_speed_2;
            if (get_flat_entity_distance(entity, entity_3) > current_convoy_follow_speed_2)
                current_convoy_follow_speed = get_flat_entity_distance(entity, entity_3);
        }
    }
    memset(buffer_2, 0, 32);
    wide_1 = *pointer_4;
    buffer_1[1] = *pointer_2;
    buffer_1[0] = wide_1;
    buffer_1[2] = *pointer_3;
    value_2 = 0;
    value_3 = 1109393408;
    value_4 = 1048631;
    value_5 = LOW32(current_convoy_follow_speed);
    call_native_guarded(NATIVE_TASK_VEHICLE_ESCORT, buffer_1, 0xAu, buffer_2);
    return value_1;
}

// Logs the failed step, cleans up and tells the player.
int64 fail_convoy_car_spawn(int64 model_hash) {
    uint8 *text;

    write_log_line("convoy: car %d failed at step %d", convoy_current_car_index, convoy_pending_car_slot);
    if (convoy_pending_car_slot >= 2)
        remove_convoy_car(convoy_current_car_index, model_hash);
    convoy_car_count = 0;
    convoy_pending_car_slot = 0;
    text = translate_text("The convoy car could not be made");
    return show_refusal_message(text);
}

// Walks back 30 metres along the recorded path and returns position and direction.
int64 find_point_on_trail_behind(uint32 *pointer_1, uint64 *pointer_2, float amount_1) {
    float amount_2;
    uint32 value_1, value_3;
    int value_2;
    int64 result, value_4, value_5, value_7;
    Vec128 vector_1, vector_2, vector_3;
    int32 value_6;

    amount_2 = 0.0;
    value_1 = 1;
    value_2 = 62;
    result = 0;
    while (value_2 != -1) {
        value_3 = AT(uint32, convoy_leader_trail, 768);
        if (value_1 >= value_3)
            break;
        value_4 = 12LL * (((uint8)value_2 + (uint8)value_3 - 63) & 0x3F);
        value_5 = 12LL * (((uint8)value_2 + (uint8)value_3) & 0x3F);
        vector_1 = (Vec128)AT(uint64, convoy_leader_trail, value_5);
        vector_2 = v_subps((Vec128)AT(uint64, convoy_leader_trail, value_4), vector_1);
        *(float *)&value_6 =
            sqrtf((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + AS_FLOAT(v_mulps(vector_2, vector_2).m128_i32[1]));
        if (*(float *)&value_6 > 30.0)
            break;
        amount_2 = amount_2 + *(float *)&value_6;
        ++value_1;
        --value_2;
        if (amount_2 >= amount_1) {
            value_7 = value_5 + convoy_leader_trail;
            *pointer_1 = vector_1.m128_i32[0];
            pointer_1[1] = AT(uint32, value_7, 4);
            pointer_1[2] = AT(uint32, value_7, 8);
            vector_3.m128_i32[0] = value_6;
            vector_3.m128_i32[1] = value_6;
            vector_3.m128_i32[2] = value_6;
            vector_3.m128_i32[3] = value_6;
            *pointer_2 = v_divps(vector_2, vector_3).m128_u64[0];
            return 1;
        }
    }
    return result;
}

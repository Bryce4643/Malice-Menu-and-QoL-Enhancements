// ============================================================================
//  Relationships
//  Relationship levels and intimacy routes.
//
//  In this file:
//    Relationships                                2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Relationships
// ============================================================================

// Checks conditions, picks the partner's home and sets a route there with a notice.
int64 start_intimacy_route(void) {
    int64 game_global_pointer, i, ped_drunk_level, value_4, value_5, relationship_state, ped_drunk_level_3, value_6, model_hash_3;
    uint64 value_1;
    float amount_1, amount_2, amount_3, amount_4;
    int value_2, value_3, ped_drunk_level_2;
    uint32 stat_mode_is_active, value_7, value_8;
    int128 tracked_entity_slot, tracked_entity_slot_2, model_hash_2;
    Vec256 vector_1;
    uint8 *text;
    int *pointer_1;
    char *text_2;
    uint8 *text_3;
    float model_hash[3];

    game_global_pointer = read_game_global_pointer(GAME_C71F340);
    value_8 = 0;
    model_hash_3 = 0;
    int_2ee668 = 0;
    model_hash_2 = 0u;
    memset(&vector_1, 0, sizeof(vector_1));
    if (game_global_pointer && !AT(uint8, game_global_pointer, 400)) {
        if (!(uint32)call_native_one_argument(NATIVE_CONDITION_IS_ACTIVE, 23145915) &&
            (uint32)get_player_position(&model_hash_2, &value_6) &&
            (*(uint64 *)&tracked_entity_slot_2 = value_6, *((uint64 *)&tracked_entity_slot_2 + 1) = value_7,
             (value_1 = (uint32)call_native_int(NATIVE_FIND_CLOSEST_LOCATION_OF_TYPE_WITH_FLAG, &tracked_entity_slot_2, 5, 2139095040,
                                                2794850724LL, 1)) != 0)) {
            tracked_entity_slot = value_1;
            call_native_vector_result(NATIVE_GET_LOCATION_BLIP_COORDS, &tracked_entity_slot, 0, &model_hash_3);
            amount_2 = *(float *)&model_hash_3;
            amount_1 = *((float *)&model_hash_3 + 1);
        } else {
            value_1 = 0;
            amount_1 = 0.0;
            amount_2 = 0.0;
        }
    } else {
        value_1 = 0;
        amount_1 = 0.0;
        amount_2 = 0.0;
    }
    if (amount_2 == 0.0 && amount_1 == 0.0) {
        write_log_line("intimacy: not now, home %x", value_1);
        text = translate_text("Intimacy is not possible at this point of the story");
        return set_game_text_translated(text);
    } else {
        amount_4 = amount_2;
        amount_3 = amount_1;
        value_5 = value_1;
        value_2 = 0;
        relationship_state = call_native_with_arguments(NATIVE_GET_RELATIONSHIP_STATE, 0, 0, 0, 0, 0);
        if ((int)relationship_state <= 1)
            set_relationship_level(100);
        pointer_1 = (int *)&relationships_data_2419f0;
        for (i = 0; i != 4; ++i) {
            value_3 = *pointer_1;
            if ((uint32)call_native_one_argument(NATIVE_CONDITION_IS_ACTIVE, *pointer_1)) {
                call_native_one_argument(NATIVE_CONDITION_DEACTIVATE, value_3);
                value_2 |= (16 * (uint32)call_native_one_argument(NATIVE_CONDITION_IS_ACTIVE, value_3) + 1) << i;
            }
            ++pointer_1;
        }
        stat_mode_is_active = call_native_one_argument(NATIVE_STAT_MODE_IS_ACTIVE, -1716078884);
        ped_drunk_level = call_native_int(NATIVE_GET_PED_DRUNK_LEVEL, &model_hash_2, 2, 0, 0, 0);
        call_native_with_result(NATIVE_GET_PARTNER_PED, 0, 0, (char *)&vector_1);
        if (get_entity_from_handle(&vector_1)) {
            ped_drunk_level_3 = ped_drunk_level;
            call_native_vector_result(NATIVE_GET_ENTITY_COORDS, (int128 *)&vector_1, 1, model_hash);
            if (is_within_flat_distance((float *)&value_6, model_hash, 50.0))
                stat_mode_is_active |= is_within_flat_distance((float *)&value_6, (float *)&model_hash_3, 100.0);
            ped_drunk_level_2 = call_native_int(NATIVE_GET_PED_DRUNK_LEVEL, (int128 *)&vector_1, 2, 0, 0, 0);
            LOW32(ped_drunk_level) = ped_drunk_level_3 | (16 * ped_drunk_level_2);
            call_native_int(NATIVE_RESET_PED_DRUNKNESS, (int128 *)&vector_1, 2, 0, 0, 0);
        }
        intimacy_route_choice = 0;
        call_native_int(NATIVE_RESET_PED_DRUNKNESS, &model_hash_2, 2, 0, 0, 0);
        HIGH32(value_4) = 0;
        call_native_with_arguments(NATIVE_SET_NEW_WAYPOINT_AT_COORD, 4u, LOW32(amount_4), LOW32(amount_3), value_8, 0);
        text_2 = "Route set: go home together, then use your partner's prompts until ~BLIP_EMOJI_INTIMACY_ACTION_01_STATIC~ shows";
        if (!stat_mode_is_active)
            text_2 = "Route home set. First meet your partner (character wheel or phone), then go home together";
        int_2ee668 = (stat_mode_is_active == 0) | 2;
        int_2ee670 = menu_frame_counter + 27000;
        int_2ee66c = menu_frame_counter + 15;
        LOW32(value_4) = (int)amount_4;
        write_log_line("intimacy: level %d, blocks %x, drunk %x, with %d, home %x at %d %d", relationship_state, value_2,
                       (int)ped_drunk_level, stat_mode_is_active, value_5, value_4, (int)amount_3);
        text_3 = translate_text(text_2);
        return set_game_text_translated(text_3);
    }
}

// Sets the relationship value, temporarily widening its limits.
int64 set_relationship_level(int arg_1) {
    int64 result, value_1, value_2, value_3, value_7, value_8;
    uint8 value_4, value_9;
    int value_5;
    bool value_6;
    int128 wide_1;
    uint8 buffer_1[32];

    result = read_game_global_pointer(GAME_C71F340);
    if (result) {
        value_1 = AT(uint32, result, 392);
        value_2 = AT(uint32, result, 396);
        value_3 = result;
        value_4 = AT(uint8, result, 401);
        value_5 = 0;
        wide_1 = 0u;
        value_9 = value_4;
        write_log_line("rel set, cap %d low %d lock %d", value_1, value_2, value_4);
        value_7 = value_1;
        value_6 = arg_1 > (int)value_1 || arg_1 < (int)value_2;
        if (value_6) {
            value_8 = value_2;
            *(uint64 *)&wide_1 = 100;
            call_native_guarded(NATIVE_SET_RELATIONSHIP_VALUE_UPPER_BOUND, &wide_1, 1u, buffer_1);
            *(uint64 *)&wide_1 = 0;
            value_2 = value_8;
            call_native_guarded(NATIVE_SET_RELATIONSHIP_VALUE_LOWER_BOUND, &wide_1, 1u, buffer_1);
        }
        AT(uint8, value_3, 401) = 0;
        wide_1 = (uint32)arg_1;
        call_native_guarded(NATIVE_SET_RELATIONSHIP_VALUE, &wide_1, 2u, buffer_1);
        if (arg_1 >= 21) {
            if ((uint32)arg_1 >= 0x3D)
                value_5 = (((uint32)arg_1 | 0x300000000uLL) - 86) >> 32;
            else
                value_5 = 1;
        }
        int_2caf98 = value_5;
        result = (uint32)(menu_frame_counter + 10);
        int_2ee664 = menu_frame_counter + 10;
        AT(uint8, value_3, 401) = value_9;
        if (value_6) {
            *(uint64 *)&wide_1 = value_7;
            call_native_guarded(NATIVE_SET_RELATIONSHIP_VALUE_UPPER_BOUND, &wide_1, 1u, buffer_1);
            *(uint64 *)&wide_1 = value_2;
            return call_native_guarded(NATIVE_SET_RELATIONSHIP_VALUE_LOWER_BOUND, &wide_1, 1u, buffer_1);
        }
    }
    return result;
}

// ============================================================================
//  Natives
//  Calling the game's native functions with their arguments and results.
//
//  In this file:
//    Generic Calls                                20
//    Entity Queries                               38
//    Models And Effects                           13
//    Tasks And Attachments                        11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Generic Calls
// ============================================================================

// Calls one fixed native with a single argument.
int64 call_single_argument_native(int64 arg_1) {
    int64 text;
    uint8 buffer_1[40];

    text = arg_1;
    memset(buffer_1, 0, 32);
    return invoke_native(NATIVE_REQUEST_STREAMED_TXD, (int128 *)&text, 1, buffer_1);
}

// Calls one native for each hash of a list except six exempt ones.
void call_native_for_hash_list(int64 arg_1, int arg_2) {
    int64 i, value_1;
    Vec256 vector_1;
    int128 wide_1;

    for (i = 0; arg_2 != i; ++i) {
        value_1 = *(uint32 *)(arg_1 + 4 * i);
        if (value_1 != 2273251367LL && (uint32)value_1 != -1929387871 && (uint32)value_1 != 146634124 && (uint32)value_1 != 936236303 &&
            (uint32)value_1 != 1233779779 && (uint32)value_1 != 2014399155) {
            *(uint64 *)&wide_1 = 0;
            *((uint64 *)&wide_1 + 1) = value_1;
            memset(&vector_1, 0, sizeof(vector_1));
            invoke_native(NATIVE_SET_INPUT_EXCLUSIVE, &wide_1, 2, &vector_1);
        }
    }
}

// Builds the native call context and calls the game's script function. Careful: this C does not know where the
// original gets r8, r9 from; the ELF uses the exact code.
int64 invoke_native(int64 arg_1, int128 *pointer_1, int64 arg_2, int64 text) {
    int64 value_1, value_2, result;
    int128 wide_1, wide_2, wide_3, wide_4;
    int value_3;
    uint64 buffer_1[2];
    uint32 buffer_2[13];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!pointer_1)
        pointer_1 = &wide_1;
    wide_3 = 0u;
    wide_4 = 0u;
    wide_1 = 0u;
    wide_2 = 0u;
    buffer_1[0] = pointer_1;
    buffer_1[1] = text;
    value_3 = arg_2;
    memset(buffer_2, 0, sizeof(buffer_2));
    if (arg_1) {
        native_being_invoked = arg_1;
        ++natives_long_2d39d8;
    } else {
        native_being_invoked = 0;
    }
    result = ((int64 (*)(uint64 *, int128 *, int64, int64, int64, int64, double, uint64, uint64, uint64, uint64, uint64, uint64, uint64,
                         uint64))((native_pointer_key ^ arg_1) + 0x400000))(
        buffer_1, pointer_1, arg_2, text, value_1, value_2, 0.0, wide_1, *((uint64 *)&wide_1 + 1), wide_2, *((uint64 *)&wide_2 + 1), wide_3,
        *((uint64 *)&wide_3 + 1), wide_4, *((uint64 *)&wide_4 + 1));
    native_being_invoked = 0;
    return result;
}

// Calls a native and returns its first result.
int64 call_native_no_result_buffer(int64 arg_1, int64 text, int64 arg_2) {
    return call_native_with_result(arg_1, text, arg_2, 0);
}

// Calls a native with a result buffer and returns the first value.
int64 call_native_with_result(int64 arg_1, int64 text, int64 arg_2, char *text_2) {
    int64 *pointer_1;
    uint8 buffer_1[48];

    pointer_1 = (int64 *)text_2;
    if (!text_2)
        pointer_1 = (int64 *)buffer_1;
    memset(buffer_1, 0, 32);
    call_native_guarded(arg_1, text, arg_2, pointer_1);
    return *pointer_1;
}

// Calls a native after screening vehicle preset calls that must be blocked.
int64 call_native_guarded(int64 arg_1, int64 text, uint32 arg_2, int64 text_2) {
    int64 result;

    if (arg_1 != NATIVE_ADD_MOD_ITEM_TO_VEHICLE && arg_1 != NATIVE_APPLY_VEHICLE_PRESET_BY_HASH &&
        arg_1 != NATIVE_REMOVE_MOD_ITEM_FROM_VEHICLE)
        return invoke_native(arg_1, (int128 *)text, arg_2, text_2);
    result = block_tow_bar_change(arg_1, text);
    if (!(uint32)result)
        return invoke_native(arg_1, (int128 *)text, arg_2, text_2);
    return result;
}

// Calls a native with copied arguments and returns its integer result.
int64 call_native_int(int64 arg_1, int128 *tracked_entity_slot, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int128 wide_1;
    int64 value_1, value_2, value_3;

    wide_1 = *tracked_entity_slot;
    value_1 = arg_3;
    value_2 = arg_4;
    value_3 = arg_5;
    return call_native_no_result_buffer(arg_1, &wide_1, arg_2);
}

// Calls a native and stores its three-part vector result.
int64 call_native_vector_result(int64 arg_1, int128 *tracked_entity_slot, int64 arg_2, int64 model_hash) {
    int64 result, value_1;
    int128 wide_1, wide_2;
    uint64 buffer_1[4];

    wide_2 = *tracked_entity_slot;
    value_1 = arg_2;
    memset(buffer_1, 0, sizeof(buffer_1));
    result = call_native_with_result(arg_1, &wide_2, 3, (char *)buffer_1);
    wide_1 = LOW32(buffer_1[1]);
    *(uint64 *)model_hash = buffer_1[0];
    AT(uint32, model_hash, 8) = wide_1;
    return result;
}

// Packs up to five arguments and calls a native.
int64 call_native_with_arguments(int64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 buffer_1[6];

    buffer_1[0] = arg_3;
    buffer_1[1] = arg_4;
    buffer_1[2] = arg_5;
    buffer_1[3] = arg_6;
    return call_native_no_result_buffer(arg_1, buffer_1, arg_2);
}

// Calls a native with a position and two extra flags.
int64 call_native_with_position(int64 arg_1, int128 *tracked_entity_slot, int64 arg_2, int64 *pointer_1, int64 arg_3, int64 arg_4) {
    int value_1, value_3, value_4;
    int128 wide_1, wide_2;
    int64 value_2, value_5, value_6;

    wide_1 = *tracked_entity_slot;
    value_5 = arg_3;
    value_6 = arg_4;
    wide_2 = 0u;
    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = *pointer_1;
    value_3 = value_1;
    value_4 = 0;
    return call_native_no_result_buffer(arg_1, &wide_1, arg_2);
}

// Releases a loaded resource now or queues it for its own script.
void release_script_resource(uint64 *pointer_1) {
    int64 value_1, value_2;

    if (*pointer_1) {
        value_1 = pointer_1[1];
        if (value_1 == game_2CD14D0(pointer_1)) {
            call_native_with_arguments(NATIVE_SET_MODEL_AS_NO_LONGER_NEEDED, 1u, *pointer_1, 0, 0, 0);
        } else if ((uint32)requested_resource_count <= 0xBuLL) {
            value_2 = 16LL * (uint32)requested_resource_count++;
            *(uint128 *)((char *)&requested_resource_list + value_2) = *(uint128 *)pointer_1;
        }
        *(uint128 *)pointer_1 = 0u;
    }
}

// Probably: calls one native with two numbers and a float and returns yes or no.
int64 call_three_argument_check_native(uint32 arg_1, uint32 arg_2, float amount_1) {
    uint64 buffer_1[4];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = LOW32(amount_1);
    return call_native_no_result_buffer(NATIVE_SET_CONTROL_VALUE_NEXT_FRAME, buffer_1, 3) & 1;
}

// Calls a native with one argument and returns its boolean result.
int64 call_native_one_argument(int arg_1, int arg_2) {
    return call_native_with_arguments(*(int64 *)&arg_1, 2u, *(int64 *)&arg_2, 0, 0, 0) & 1;
}

// Probably: calls a parameterless script function and returns its result.
int64 get_game_timer_value(void) {
    uint8 buffer_1[32];

    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_CLEAR_FOCUS, 0, 0, buffer_1);
}

// Calls a native with up to five arguments and returns its result.
int64 call_native_with_arguments_11a49b(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint32 value_1;
    uint64 buffer_1[6];
    uint64 buffer_2[6];

    buffer_1[0] = arg_2;
    buffer_1[1] = arg_3;
    buffer_1[2] = arg_4;
    buffer_1[3] = arg_5;
    buffer_1[4] = arg_6;
    memset(buffer_2, 0, 32);
    call_native_guarded(arg_1, buffer_1, value_1, buffer_2);
    return buffer_2[0];
}

// Calls a native with one float argument.
int64 call_native_float_argument(int arg_1, float amount_1) {
    return call_native_with_arguments(*(int64 *)&arg_1, 1u, LOW32(amount_1), 0, 0, 0);
}

// Fills an array argument and calls a native with it.
int64 call_native_with_list(int64 arg_1, int64 text, int64 arg_2, int arg_3) {
    int64 result;

    natives_int_2eb4a0 = arg_3;
    natives_int_2eb4a8 = 4;
    result = (int64)memcpy(natives_data_2eb4c0, (char *)arg_2, (uint32)(4 * arg_3));
    if (arg_3)
        return call_native_int(arg_1, (int128 *)text, 3, &natives_data_2eb498, 0, 0);
    return result;
}

// Builds native arguments from a format string and calls it.
int64 call_native_with_format(int64 arg_1, int128 *job_entity, uint8 *text, int arg_2, int128 *pointer_1) {
    int value_1, value_2;
    int64 value_3, value_4;
    int128 wide_1;
    Vec256 vector_1, vector_2, vector_3;
    char buffer_1[32];

    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    wide_1 = *job_entity;
    value_1 = 2;
    while (value_1 < arg_2) {
        value_2 = *text;
        value_3 = value_1;
        value_4 = -1;
        if (value_2 != 77) {
            if (value_2 == 87) {
                value_4 = 3296329728LL;
            } else {
                if (value_2 == 80) {
                    value_1 += 2;
                    *(int128 *)((char *)&wide_1 + 8 * value_3) = *pointer_1;
                    goto LABEL_10;
                }
                value_4 = *text;
            }
        }
        ++value_1;
        *((uint64 *)&wide_1 + value_3) = value_4;
    LABEL_10:
        ++text;
    }
    return call_native_with_result(arg_1, &wide_1, (uint32)arg_2, buffer_1);
}

// Probably: calls native f800dcff50a3ec2b with one value.
int64 call_one_argument_native(uint32 arg_1) {
    int64 text;
    uint8 buffer_1[40];

    text = arg_1;
    memset(buffer_1, 0, 32);
    return call_native_guarded(NATIVE_SET_VIEW_MODE_FIRST_PERSON, &text, 1u, buffer_1);
}

// Invokes a given native with two arguments.
int64 call_native_with_two_values(int64 arg_1, uint32 arg_2, int64 arg_3) {
    uint8 buffer_1[32];
    uint64 buffer_2[2];

    buffer_2[0] = arg_2;
    buffer_2[1] = arg_3;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(arg_1, buffer_2, 2u, buffer_1);
}

// ============================================================================
//  Entity Queries
// ============================================================================

// Calls a script function on an entity handle with one argument and returns its yes or no.
int64 is_entity_query_true(int128 *model_hash, uint32 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1;
    uint8 buffer_1[48];

    wide_1 = *model_hash;
    value_1 = arg_1;
    wide_2 = 0u;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_HAS_PED_GOT_WEAPON, &wide_1, 5u, buffer_1);
    return buffer_1[0] & 1;
}

// Probably: calls a script test on an entity handle.
int64 is_entity_visible_native(uint64 *pointer_1) {
    return call_native_with_arguments(NATIVE_IS_ENTITY_ON_SCREEN, 2u, *pointer_1, pointer_1[1], 0, 0) & 1;
}

// Probably: calls a script test on an entity handle.
int64 is_entity_on_native_check(int128 *job_entity) {
    int128 wide_1;
    int64 value_1, value_2;

    wide_1 = *job_entity;
    value_1 = 0;
    value_2 = 1;
    return call_native_no_result_buffer(NATIVE_GET_WANTED_INCIDENT_FOR_PED, &wide_1, 4);
}

// Calls a script function that takes a pointer to an entity handle.
int64 call_entity_cleanup_native(int128 *pointer_1) {
    int128 wide_1, wide_2;
    uint8 buffer_1[32];
    int128 *pointer_2;

    wide_1 = *pointer_1;
    pointer_2 = &wide_2;
    wide_2 = wide_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_SET_VEHICLE_AS_NO_LONGER_NEEDED, &pointer_2, 1u, buffer_1);
}

// Probably: calls a script test on an entity handle.
int64 does_entity_need_control(int128 *tracked_entity_slot) {
    int128 wide_1;
    int64 value_1, value_2;
    uint8 buffer_1[32];

    wide_1 = *tracked_entity_slot;
    value_1 = 1;
    value_2 = 1;
    return call_native_guarded(NATIVE_SET_ENTITY_AS_MISSION_ENTITY, &wide_1, 4u, buffer_1);
}

// Probably: calls a script function with an entity handle.
int64 call_vehicle_query_native(int64 *pointer_1) {
    int value_1, value_2, value_3;
    int64 text;

    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_2 = value_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_REQUEST_COLLISION_AT_COORD, &text, 2);
}

// Calls a script function on an entity and returns its yes or no.
int64 call_entity_boolean_native(int64 arg_1, int128 *pointer_1, int64 arg_2) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *pointer_1;
    value_1 = 0;
    return call_native_no_result_buffer(arg_1, &wide_1, arg_2) & 1;
}

// Thunk to the ped vehicle query.
int64 thunk_get_vehicle_ped_is_in(int64 remote_player_record) {
    return get_vehicle_ped_is_in((int128 *)remote_player_record);
}

// Probably: reads a vector of an entity through a script function.
int64 read_entity_rotation_native(int128 *pointer_1, uint128 *pointer_2) {
    int64 result;
    int128 wide_1;
    uint128 buffer_1[2];

    wide_1 = *pointer_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    result = call_native_with_result(NATIVE_GET_CURRENT_TARGET_FOR_PED, &wide_1, 2, (char *)buffer_1);
    *pointer_2 = buffer_1[0];
    return result;
}

// Calls a script function on an entity and returns its yes or no.
int64 call_ped_boolean_native(int64 arg_1, int128 *job_entity) {
    int128 wide_1;

    wide_1 = *job_entity;
    return call_native_no_result_buffer(arg_1, &wide_1, 2) & 1;
}

// Probably: queries an entity linked to a ped and a value of it.
int64 get_ped_target_entity(int128 *pointer_1, uint32 *pointer_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    char ped_weapon_guid;
    int64 result, text;
    Vec128 vector_1;
    uint128 *pointer_3;
    uint128 buffer_1[2];

    buffer_1[0] = 0u;
    *(uint64 *)&wide_1 = *((uint64 *)pointer_1 + 1);
    wide_2 = *pointer_1;
    *((uint64 *)&wide_1 + 1) = buffer_1;
    text = *(uint64 *)pointer_1;
    wide_5 = wide_2;
    pointer_3 = buffer_1;
    wide_3 = wide_1;
    wide_4 = 0u;
    ped_weapon_guid = call_native_no_result_buffer(NATIVE_GET_PED_WEAPON_GUID_AT_ATTACH_POINT, &text, 5);
    result = 0;
    if ((ped_weapon_guid & 1) != 0) {
        vector_1.m128i_i64[0] = *((uint64 *)&buffer_1[0] + 1) | *(uint64 *)&buffer_1[0];
        vector_1.m128i_i64[1] = *((uint64 *)&buffer_1[0] + 1);
        if (DWORD2(buffer_1[0]) | LOW32(buffer_1[0]) | v_pshufd(vector_1, 85).m128i_u32[0]) {
            *pointer_2 = call_native_no_result_buffer(NATIVE_GET_AMMO_COUNT_FOR_PED_WEAPON_GUID, &wide_5, 3);
            return 1;
        }
    }
    return result;
}

// Returns the handle written by a ped query native, as used for its vehicle.
int64 get_vehicle_ped_is_in(int128 *remote_player_record) {
    int128 wide_1, wide_2;
    uint32 value_1;
    uint32 *pointer_1;
    uint8 buffer_1[36];

    value_1 = 0;
    wide_1 = *remote_player_record;
    pointer_1 = &value_1;
    wide_2 = 0u;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_CURRENT_PED_WEAPON, &wide_1, 5u, buffer_1);
    return value_1;
}

// Probably: calls a script test on an entity handle.
int64 is_entity_still_present(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_no_result_buffer(NATIVE_IS_ENTITY_ON_SCREEN, &wide_1, 2) & 1;
}

// Probably: calls a script query on a ped.
int64 is_ped_shooting_native(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_no_result_buffer(NATIVE_GET_PED_MODE, &wide_1, 2);
}

// Probably: calls a native with a position and returns its single integer result.
int64 query_native_at_position(uint128 *pointer_1) {
    uint128 buffer_1[2];
    uint64 buffer_2[6];

    buffer_1[0] = *pointer_1;
    buffer_1[1] = 0u;
    memset(buffer_2, 0, 32);
    call_native_guarded(NATIVE_GET_PED_KNOCKED_OFF_HAT, buffer_1, 2u, buffer_2);
    return buffer_2[0];
}

// Calls a native that returns a 3D vector and stores it.
int64 call_vector_native(int64 arg_1, int128 *pointer_1, int64 arg_2) {
    int64 result, value_1;
    int128 wide_1;
    uint64 buffer_1[4];

    wide_1 = *pointer_1;
    value_1 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_with_result(arg_1, &wide_1, 3, (char *)buffer_1);
    *(uint64 *)arg_2 = buffer_1[0];
    result = LOW32(buffer_1[1]);
    AT(uint32, arg_2, 8) = buffer_1[1];
    return result;
}

// Calls a native with just an entity handle.
int64 call_entity_bool_native(int64 arg_1, int64 text) {
    return call_native_int(arg_1, (int128 *)text, 2, 0, 0, 0);
}

// Calls a native with an entity and one value.
int64 call_entity_value_native(int64 arg_1, int128 *pointer_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1;

    wide_1 = *pointer_1;
    value_1 = arg_2;
    return call_native_no_result_buffer(arg_1, &wide_1, 3);
}

// Calls a one-argument native that returns a float.
float read_float_native(int arg_1, int station) {
    float result;

    LOW32(result) = call_native_with_arguments(*(int64 *)&arg_1, 1u, (uint32)station, 0, 0, 0);
    return result;
}

// Calls a native with two vectors and a flag.
int64 call_two_point_native(int128 *pointer_1, uint128 *pointer_2, int arg_1) {
    int128 wide_1;
    int64 value_1;
    uint128 buffer_1[2];
    char buffer_2[32];

    wide_1 = *pointer_1;
    buffer_1[1] = *pointer_2;
    buffer_1[0] = wide_1;
    value_1 = arg_1;
    return call_native_with_result(NATIVE_SET_PED_INTO_VEHICLE, buffer_1, 5, buffer_2);
}

// Calls a float native and returns the absolute value.
float get_native_abs_float(int arg_1, int arg_2) {
    float result;

    LOW32(result) = call_native_with_arguments(*(int64 *)&arg_1, 1u, *(int64 *)&arg_2, 0, 0, 0) & 0x7FFFFFFF;
    return result;
}

// Returns a native's yes or no, or -1 when the first check fails.
int64 get_native_tristate(int arg_1) {
    if ((call_native_with_arguments(NATIVE_IS_PLAYER_CONTROL_ON, 1u, (uint32)arg_1, 0, 0, 0) & 1) != 0)
        return call_native_with_arguments(NATIVE_GET_HAS_INTERACTION_BEEN_COMPLETED, 1u, (uint32)arg_1, 0, 0, 0) & 1;
    else
        return -1;
}

// Probably: creates a handle by native, configures it, releases it and returns it.
int64 create_and_release_object(int arg_1, int arg_2, int arg_3, int64 arg_4) {
    uint32 value_1, native_result;

    value_1 = 0;
    native_result = call_native_with_arguments(113893760, 2u, (uint32)arg_1, (uint32)arg_2, 0, 0);
    if (native_result + 1 >= 2) {
        game_401050(GAME_EAB6F10);
        game_3C780C0(native_result, arg_4);
        game_401000(GAME_EAB6F10);
        if (arg_3)
            call_native_with_arguments(113894288, 2u, native_result, (uint32)arg_3, 0, 0);
        call_native_with_arguments(113918496, 1u, native_result, 0, 0, 0);
        return native_result;
    }
    return value_1;
}

// Returns a native float only when between 0 and 1500.
uint128 get_clamped_native_float(uint32 *pointer_1) {
    uint32 approx_floor;

    approx_floor = call_native_with_arguments(NATIVE_GET_APPROX_FLOOR_FOR_POINT, 2u, *pointer_1, pointer_1[1], 0, 0);
    return *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)0, (Vec128)approx_floor)) &
           *(uint128 *)&PUT_DOWN(v_cmpltss((Vec128)approx_floor, (Vec128)0x44BB8000u)) & approx_floor;
}

// Returns an entity's speed vector.
int64 get_entity_local_speed(int128 *pointer_1, int64 text) {
    int64 result, value_1;
    int128 wide_1;
    uint64 buffer_1[4];

    wide_1 = *pointer_1;
    value_1 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_1, 3u, buffer_1);
    AT(uint32, text, 8) = buffer_1[1];
    result = buffer_1[0];
    *(uint64 *)text = buffer_1[0];
    return result;
}

extern Vec256 ymmword_225380;

// Calls a native with a position and returns two result values.
int64 get_native_screen_point(uint32 *pointer_1, float amount_1, float amount_2, float amount_3) {
    int64 result;
    int128 wide_1;
    float buffer_1[4];

    native_screen_point = 0;
    wide_1 = *(uint128 *)&ymmword_225380.m256_f32[4];
    buffer_1[0] = amount_1;
    buffer_1[1] = amount_2;
    buffer_1[2] = amount_3;
    buffer_1[3] = 0.0;
    call_native_no_result_buffer(NATIVE_GET_STREET_NAME_AT_COORD, buffer_1, 4);
    *pointer_1 = native_screen_point;
    result = HIGH32(native_screen_point);
    pointer_1[1] = HIGH32(native_screen_point);
    return result;
}

// Calls a native with an entity and two values.
int64 call_ped_flag_native(int128 *pointer_1, uint32 arg_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1, value_2;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    value_2 = arg_2;
    return call_native_no_result_buffer(NATIVE_SET_PED_MODE_TYPE, &wide_1, 4);
}

// Calls a native with an entity and a hash.
int64 call_ped_hash_native(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1, value_2;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    wide_2 = 0u;
    value_2 = 0;
    return call_native_no_result_buffer(NATIVE_FORCE_PED_MOTION_STATE, &wide_1, 6);
}

// Probably: asks a native for the index of a bone id on the entity.
int64 get_entity_bone_index(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1;
    int64 value_1;
    uint32 buffer_1[8];

    wide_1 = *pointer_1;
    value_1 = arg_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    call_native_guarded(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, &wide_1, 3u, buffer_1);
    return buffer_1[0];
}

// Probably: calls one of two natives with a hash from a table and returns the float result.
float read_stat_value_native(uint32 arg_1, int arg_2, float amount_1) {
    int64 value_1, value_2;
    float buffer_1[8];
    uint64 buffer_2[4];

    value_1 = arg_1;
    value_2 = NATIVE_SET_PERSCHAR_DIRT_INTENSITY;
    buffer_2[0] = *((uint32 *)&natives_data_243368 + value_1);
    memset(buffer_1, 0, sizeof(buffer_1));
    buffer_2[1] = LOW32(amount_1);
    if (!arg_2)
        value_2 = NATIVE_GET_PLAYER_PERSCHAR_DIRT_INTENSITY;
    call_native_guarded(value_2, buffer_2, (arg_2 != 0) + 1, buffer_1);
    return buffer_1[0];
}

// Calls a route native and copies back the returned position.
int64 call_route_native(int64 arg_1, int arg_2, int arg_3, int64 arg_4) {
    int64 result;
    int128 wide_1;
    int value_1;
    uint64 buffer_1[4];

    value_1 = arg_3;
    wide_1 = 0u;
    buffer_1[0] = arg_2;
    buffer_1[1] = &value_1;
    buffer_1[2] = &wide_1;
    result = call_native_no_result_buffer(arg_1, buffer_1, 2 * (uint32)(arg_4 != 0) + 1);
    if (arg_4) {
        AT(uint32, arg_4, 8) = DWORD2(wide_1);
        *(uint64 *)arg_4 = wide_1;
    }
    return result;
}

// Calls a one argument native for an entity.
int64 call_entity_query_native(int64 arg_1, int64 tracked_entity_slot) {
    return call_native_int(arg_1, (int128 *)tracked_entity_slot, 2, 0, 0, 0);
}

// Probably: calls a native with a position and returns its bit.
int64 query_position_native_bool(int64 text, int128 *pointer_1, int64 entity_position) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_int(NATIVE_GET_AMMO_IN_CLIP_BY_INVENTORY_UID, (int128 *)text, 4, entity_position, &wide_1, 0) & 1;
}

// Probably: fetches the point at an index if it is below the count.
int64 get_indexed_native_point(int128 *pointer_1, uint128 *pointer_2, uint32 arg_1, int arg_2) {
    uint32 value_1;
    uint128 buffer_1[3];

    value_1 = 0;
    buffer_1[0] = *pointer_2;
    if (arg_2 >= 0 && (int)get_native_point_count(pointer_1, arg_1) >= arg_2)
        return call_native_int(NATIVE_SET_AMMO_IN_CLIP, pointer_1, 4, buffer_1, (uint32)arg_2, 0) & 1;
    return value_1;
}

// Probably: returns a count from a native for an object and id.
int64 get_native_point_count(int64 text, uint32 arg_1) {
    return call_native_int(NATIVE_GET_PED_AMMO_BY_TYPE, (int128 *)text, 3, arg_1, 0, 0);
}

// Calls a native with a position and one float.
int64 call_point_value_native(int64 arg_1, int64 *pointer_1, float amount_1) {
    int value_1, value_2, value_3;
    int64 text, value_4;

    value_4 = LOW32(amount_1);
    value_1 = *((uint32 *)pointer_1 + 2);
    text = *pointer_1;
    value_2 = value_1;
    value_3 = 0;
    return call_native_no_result_buffer(arg_1, &text, 3);
}

// Returns the smaller result of two natives.
int64 get_min_of_native_counts(int64 text) {
    uint8 health_as_byte;
    int64 result;

    health_as_byte = read_health_as_byte(NATIVE_GET_VEHICLE_BODY_HEALTH, text);
    LOW8(result) = read_health_as_byte(NATIVE_GET_VEHICLE_ENGINE_HEALTH, text);
    if (health_as_byte < (uint8)result)
        LOW8(result) = health_as_byte;
    return (uint8)result;
}

// Returns the frame time, falling back to one thirtieth when implausible.
vec_f4 get_frame_time_seconds() {
    uint32 buffer_1[12];

    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_FRAME_TIME, 0, 0, buffer_1);
    return AS(vec_f4, v_blendvps((Vec128)0x3D088889u,
                                 v_blendvps((Vec128)0x3D088889u, (Vec128)buffer_1[0], v_cmpless((Vec128)buffer_1[0], (Vec128)0x3DCCCCCDu)),
                                 v_cmpltss((Vec128)0, (Vec128)buffer_1[0])));
}

// ============================================================================
//  Models And Effects
// ============================================================================

// Asks the game whether a hash is available. Careful: this C does not know where the original gets rdi from; the
// ELF uses the exact code.
int64 is_model_loaded() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return game_2CD14D0(value_1) != 0;
}

// Probably: calls a script query on an entity handle.
int64 get_ped_model_native(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_no_result_buffer(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 2);
}

// Calls a script test on a model hash.
int64 has_model_loaded(int64 loaded_ped_model) {
    return call_native_one_argument(NATIVE_HAS_MODEL_LOADED, loaded_ped_model);
}

// Calls REQUEST_MODEL.
int64 request_model(int loaded_ped_model) {
    return call_native_with_arguments(NATIVE_REQUEST_MODEL, 2u, *(int64 *)&loaded_ped_model, 0, 0, 0);
}

// Releases a stored handle and zeroes it.
int64 release_effect_handle(uint32 *pointer_1) {
    int64 add_blip, result;

    add_blip = (uint32)*pointer_1;
    if ((uint32)add_blip) {
        if (does_blip_exist(add_blip)) {
            return remove_blip_if_possible(pointer_1);
        } else {
            result = refresh_blip_on_map((uint32)*pointer_1);
            *pointer_1 = 0;
        }
    }
    return result;
}

// Probably: returns the existing effect handle or starts a new one with its settings.
int64 ensure_looped_effect(uint32 *pointer_1, int arg_1, int arg_2, int64 arg_3, int *pointer_2) {
    uint32 add_blip, value_3, add_blip_2, add_blip_3;
    int64 value_1, blip_entry, blip_entry_2, blip_entry_3;
    int value_2, value_4;
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    add_blip = *pointer_1;
    value_4 = arg_1;
    if (add_blip) {
        value_1 = arg_3;
        blip_entry = get_blip_entry(add_blip);
        arg_3 = value_1;
        if (blip_entry) {
            blip_entry_2 = blip_entry;
            if (arg_2)
                set_blip_position(add_blip, arg_3);
            return blip_entry_2;
        }
    }
    *pointer_1 = 0;
    if (*pointer_2 <= 0 || looped_effect_retry_at && menu_frame_counter - looped_effect_retry_at < 0)
        return 0;
    value_2 = value_4;
    value_3 = -1563643454;
    --*pointer_2;
    if (!value_2)
        value_3 = -1405474261;
    add_blip_2 = add_blip_at_position(value_3, arg_3);
    if (!add_blip_2) {
    LABEL_15:
        looped_effect_retry_at = menu_frame_counter + 30;
        return 0;
    }
    add_blip_3 = add_blip_2;
    blip_entry_3 = get_blip_entry(add_blip_2);
    if (!blip_entry_3) {
        remove_blip(add_blip_3);
        goto LABEL_15;
    }
    looped_effect_retry_at = 0;
    blip_entry_2 = blip_entry_3;
    *pointer_1 = add_blip_3;
    if (value_2) {
        buffer_2[0] = add_blip_3;
        buffer_2[1] = 2031478856;
        buffer_2[2] = 0;
        memset(buffer_1, 0, sizeof(buffer_1));
        call_native_guarded(NATIVE_SET_BLIP_SPRITE, buffer_2, 3u, buffer_1);
    }
    return blip_entry_2;
}

// Probably: creates an object through a 12 argument native at an entity and returns its handle.
int64 create_effect_on_entity(int128 *tracked_entity_slot, uint32 arg_1, int *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4;
    uint32 value_1, register_interaction_group;
    int entity_bone_index;
    int64 text, value_2;
    Vec256 vector_1;

    wide_1 = *tracked_entity_slot;
    if (v_ptestz((Vec128)wide_1, (Vec128)wide_1)) {
        *pointer_1 = 0;
        return 0;
    } else {
        value_1 = 0;
        entity_bone_index = 0;
        if (arg_1) {
            entity_bone_index = call_native_int(NATIVE_GET_ENTITY_BONE_INDEX_BY_NAME, tracked_entity_slot, 3, arg_1, 0, 0);
            wide_1 = *tracked_entity_slot;
        }
        *pointer_1 = entity_bone_index;
        text = 2944161191LL;
        wide_2 = 0u;
        wide_3 = wide_1;
        vector_1 = natives_block_245060;
        value_2 = entity_bone_index & (uint32) ~(entity_bone_index >> 31);
        wide_4 = 0u;
        register_interaction_group = call_native_no_result_buffer(NATIVE_REGISTER_INTERACTION_GROUP, &text, 12);
        if (register_interaction_group + 1 >= 2)
            return register_interaction_group;
    }
    return value_1;
}

// Checks that a positive particle effect handle still exists.
int64 does_particle_exist(int arg_1) {
    if (arg_1 <= 0)
        return 0;
    else
        return call_native_one_argument(NATIVE_DOES_PARTICLE_FX_LOOPED_EXIST, arg_1);
}

// Sets one float on a particle effect handle.
int64 set_particle_value(int arg_1, float amount_1) {
    int64 result;
    Vec256 vector_1;
    uint64 buffer_1[2];

    result = arg_1;
    buffer_1[0] = arg_1;
    memset(&vector_1, 0, sizeof(vector_1));
    buffer_1[1] = LOW32(amount_1);
    if (arg_1 > 0)
        return call_native_guarded(NATIVE_SET_PARTICLE_FX_LOOPED_SCALE, buffer_1, 2u, &vector_1);
    return result;
}

// Calls a native with a handle and the value 1.
int64 set_particle_flag(uint32 arg_1) {
    uint8 buffer_1[32];
    uint64 buffer_2[2];

    buffer_2[0] = arg_1;
    buffer_2[1] = 1;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_REMOVE_PARTICLE_FX, buffer_2, 2u, buffer_1);
}

// Checks an effect asset is loaded and requests or keeps it.
int64 request_particle_asset(uint32 arg_1) {
    uint32 has_named_ptfx_asset_loaded;
    int value_1;

    has_named_ptfx_asset_loaded = call_native_one_argument(NATIVE_HAS_NAMED_PTFX_ASSET_LOADED, arg_1);
    value_1 = NATIVE_USE_PARTICLE_FX_ASSET;
    if (!has_named_ptfx_asset_loaded)
        value_1 = NATIVE_REQUEST_NAMED_PTFX_ASSET;
    call_native_one_argument(value_1, arg_1);
    return has_named_ptfx_asset_loaded;
}

// Starts a particle effect at a position.
int64 play_effect_at_position(double amount_1, double amount_2, double amount_3, int64 arg_1, int64 arg_2, int64 text) {
    return start_effect_when_loaded(arg_1, arg_2, text, *(float *)&amount_1, 0.0, *(float *)&amount_2, *(float *)&amount_3);
}

// Loads the effect asset and starts the effect at a position.
int64 start_effect_when_loaded(uint32 arg_1, uint32 arg_2, int64 arg_3, float amount_1, float amount_2, float amount_3, float amount_4) {
    int64 result, value_4, value_5;
    int128 wide_1;
    int value_1, value_2, value_3;
    float amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    Vec256 vector_1;
    uint64 buffer_1[2];

    value_5 = 0;
    amount_8 = amount_3;
    amount_9 = amount_2;
    amount_10 = amount_1;
    memset(&vector_1, 0, sizeof(vector_1));
    buffer_1[0] = arg_2;
    value_4 = LOW32(amount_4);
    result = call_native_one_argument(NATIVE_HAS_NAMED_PTFX_ASSET_LOADED, arg_1);
    if ((uint32)result) {
        call_native_one_argument(NATIVE_USE_PARTICLE_FX_ASSET, arg_1);
        wide_1 = AT(uint32, arg_3, 8);
        buffer_1[1] = *(uint64 *)arg_3;
        value_1 = wide_1;
        value_2 = 0;
        amount_5 = amount_10;
        amount_6 = amount_9;
        amount_7 = amount_8;
        value_3 = 0;
        return call_native_no_result_buffer(NATIVE_TRIGGER_PARTICLE_FX_NON_LOOPED_AT_COORD, buffer_1, 11);
    } else if ((menu_frame_counter & 0xF) == 0) {
        return call_native_one_argument(NATIVE_REQUEST_NAMED_PTFX_ASSET, arg_1);
    }
    return result;
}

// ============================================================================
//  Tasks And Attachments
// ============================================================================

// Probably: calls a seven argument script function on an entity.
int64 call_entity_task_native(int128 *pointer_1) {
    int128 wide_1;
    Vec256 vector_1;
    int64 value_1;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    vector_1 = block_244a20;
    value_1 = 0;
    return call_native_guarded(NATIVE_CLEAR_PED_TASKS_ADVANCED, &wide_1, 7u, buffer_1);
}

// Calls SET_PED_CONFIG_FLAG.
int64 set_ped_config_flag(int128 *pointer_1, uint32 arg_1, uint32 arg_2) {
    int128 wide_1;
    int64 value_1, value_2;

    wide_1 = *pointer_1;
    value_1 = arg_1;
    value_2 = arg_2;
    return call_native_no_result_buffer(NATIVE_SET_PED_CONFIG_FLAG, &wide_1, 4);
}

// Probably: calls a task script function on a ped.
int64 clear_ped_tasks(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *pointer_1;
    return call_native_no_result_buffer(NATIVE_GET_ENTITY_HEALTH, &wide_1, 2);
}

// Calls a sixteen argument movement task with two points.
int64 task_ped_go_to_point(int64 *pointer_1, int64 *pointer_2, uint32 arg_1, uint32 arg_2, int64 *pointer_3) {
    int value_1, value_2, value_3, value_4, value_6, value_7;
    int64 text, value_5, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_17;
    int128 wide_1;

    value_8 = arg_1;
    value_9 = 1;
    value_10 = arg_2;
    value_11 = *pointer_3;
    value_12 = pointer_3[1];
    value_13 = 1;
    value_14 = 3212836864LL;
    value_15 = 0;
    value_16 = value_11;
    value_17 = value_12;
    wide_1 = 0u;
    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = *((uint32 *)pointer_2 + 2);
    text = *pointer_1;
    value_3 = value_1;
    value_4 = 0;
    value_5 = *pointer_2;
    value_6 = value_2;
    value_7 = 0;
    return call_native_no_result_buffer(NATIVE_SHOOT_SINGLE_BULLET_BETWEEN_COORDS_IGNORE_ENTITY, &text, 16);
}

// Places an entity at coordinates.
int64 set_entity_coords_direct(int128 *pointer_1, int64 *pointer_2) {
    int128 wide_1, wide_2, wide_3, wide_4;
    int64 value_1;
    int value_2, value_3;

    wide_2 = *pointer_1;
    wide_3 = 1u;
    wide_4 = 0u;
    wide_1 = *((uint32 *)pointer_2 + 2);
    value_1 = *pointer_2;
    value_2 = wide_1;
    value_3 = 0;
    return call_native_no_result_buffer(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &wide_2, 8);
}

// Calls SET_ENTITY_HEADING.
int64 set_entity_heading(int64 tracked_entity_slot, float amount_1) {
    return call_native_int(NATIVE_SET_ENTITY_HEADING, (int128 *)tracked_entity_slot, 3, LOW32(amount_1), 0, 0);
}

// Calls SET_ENTITY_VELOCITY.
int64 set_entity_velocity_vector(int64 tracked_entity_slot, int64 text) {
    return call_native_with_position(NATIVE_SET_ENTITY_VELOCITY, (int128 *)tracked_entity_slot, 4, (int64 *)text, 0, 0);
}

// Calls the freeze native on an entity.
int64 set_entity_frozen_1642ec(int128 *pointer_1, uint32 arg_1) {
    int128 wide_1;
    int64 value_1, value_2;
    uint8 buffer_1[32];

    wide_1 = *pointer_1;
    value_1 = arg_1;
    value_2 = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    return call_native_guarded(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, &wide_1, 4u, buffer_1);
}

// Disables collision handling and attaches one entity to another at an offset.
int64 attach_entity_to_entity(int128 *tracked_entity_slot, uint128 *pointer_1, int arg_1, int64 *pointer_2) {
    int128 wide_1, wide_2;
    int64 i, value_2, value_3, value_6, value_9, value_10, value_11;
    int value_1, value_4, value_5, value_7, value_8;
    uint8 buffer_1[32];
    uint128 buffer_2[2];

    wide_1 = *tracked_entity_slot;
    buffer_2[1] = *pointer_1;
    buffer_2[0] = wide_1;
    value_2 = arg_1;
    for (i = 40; i != 112; i += 8)
        *(uint64 *)((char *)buffer_2 + i) = 0;
    memset(buffer_1, 0, sizeof(buffer_1));
    value_1 = *((uint32 *)pointer_2 + 2);
    value_3 = *pointer_2;
    value_4 = value_1;
    value_5 = 0;
    wide_2 = *((uint32 *)pointer_2 + 5);
    value_6 = *(int64 *)((char *)pointer_2 + 12);
    value_7 = wide_2;
    value_8 = 0;
    value_9 = 1;
    value_10 = 1;
    value_11 = 2;
    call_native_int(NATIVE_SET_ENTITY_COLLISION, tracked_entity_slot, 5, 0, 1, 0);
    return call_native_guarded(NATIVE_ATTACH_ENTITY_TO_ENTITY, buffer_2, 0xEu, buffer_1);
}

// Probably: calls two natives linking an entity with a fixed hash.
int64 apply_hashed_setting_to_entity(int128 *pointer_1, int128 *tracked_entity_slot, uint32 arg_1) {
    int128 wide_1, wide_2;
    int64 value_1, value_2, value_3, value_4;

    wide_1 = *tracked_entity_slot;
    value_1 = natives_int_2c90c0;
    value_2 = arg_1;
    wide_2 = *pointer_1;
    value_3 = 1;
    value_4 = 1285486694;
    call_native_no_result_buffer(NATIVE_APPLY_DAMAGE_TO_PED, &wide_1, 8);
    return call_native_int(NATIVE_GET_ENTITY_HEALTH, tracked_entity_slot, 2, 0, 0, 0);
}

// Probably: resolves a handle and calls one native for it.
int64 apply_native_to_entity(uint64 *pointer_1) {
    int64 result, value_1;
    Vec256 vector_1;
    int128 wide_1;

    wide_1 = *(uint128 *)pointer_1;
    value_1 = 1;
    memset(&vector_1, 0, sizeof(vector_1));
    result = get_entity_from_handle(pointer_1);
    if (result)
        return call_native_guarded(NATIVE_SET_VEHICLE_GRAVITY, &wide_1, 3u, &vector_1);
    return result;
}

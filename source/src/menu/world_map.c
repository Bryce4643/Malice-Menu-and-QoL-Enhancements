// ============================================================================
//  World Map
//  Blips and the waypoint, maps and interiors, the GPS route and the minimap.
//
//  In this file:
//    Blips                                        21
//    Maps And Interiors                           26
//    GPS Route                                    10
//    Minimap                                      8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Blips
// ============================================================================

// Removes a blip and clears it once it can be removed.
int64 remove_blip_if_possible(uint32 *pointer_1) {
    int64 value_1, value_3;
    uint32 value_2;
    uint8 buffer_1[32];
    uint64 buffer_2[4];

    value_1 = (uint32)*pointer_1;
    value_2 = 1;
    if ((uint32)value_1 && !(uint32)is_blip_gone(value_1)) {
        value_3 = (uint32)*pointer_1;
        memset(buffer_1, 0, sizeof(buffer_1));
        buffer_2[0] = value_3;
        buffer_2[1] = 0;
        call_native_guarded(NATIVE_SET_BLIP_SCALE, buffer_2, 2u, buffer_1);
        value_2 = 0;
    }
    *pointer_1 = 0;
    return value_2;
}

// Tells whether a blip no longer exists.
int64 is_blip_gone(int64 add_blip) {
    if (!does_blip_exist(add_blip))
        return 1;
    refresh_blip_on_map((uint32)add_blip);
    return (uint32)does_blip_exist((uint32)add_blip) ^ 1;
}

// Tells whether a blip pool entry is valid and in use.
int64 does_blip_exist(int64 add_blip) {
    int64 blip_entry;

    blip_entry = get_blip_entry(add_blip);
    return blip_entry && AT(uint32, blip_entry, 256) != 0;
}

// Notifies the map interfaces about a changed blip.
int64 refresh_blip_on_map(int64 add_blip) {
    int64 result, value_1, value_2, game_global_pointer;
    uint64 i, value_3;
    int64 *j;

    if ((uint32)add_blip) {
        result = get_blip_entry(add_blip);
        if (result) {
            game_401050(GAME_EAB6F10);
            game_global_pointer = read_game_global_pointer(GAME_DC3C898);
            if (game_global_pointer) {
                for (i = 0; (int64)i < (*(uint64 *)GAME_DC3C8A0) && i < 0x1000; i = value_3 + 1) {
                    value_3 = i;
                    for (j = (int64 *)(game_global_pointer + 8 * i);; j = (int64 *)(value_1 + 16)) {
                        value_1 = *j;
                        if (!(uint32)is_valid_pointer(value_1))
                            break;
                        value_2 = AT(uint64, value_1, 8);
                        if ((uint32)is_valid_pointer(value_2))
                            (*(void (**)(int64, int64, uint64, uint64, int64))(*(uint64 *)value_2 + 176LL))(value_2, 16, (uint32)add_blip,
                                                                                                            0, 1);
                    }
                }
            }
            return game_401000(GAME_EAB6F10);
        }
    }
    return result;
}

// Returns the pool entry of a blip handle after validating it.
int64 get_blip_entry(uint32 add_blip) {
    int64 game_global_pointer, value_2, value_3, result;
    uint32 value_1;

    game_global_pointer = read_game_global_pointer(GAME_EB69488);
    if (!game_global_pointer)
        return 0;
    value_1 = AT(uint32, game_global_pointer, 8);
    if (add_blip >> 8 >= AT(uint32, game_global_pointer, 12) || AT(uint32, game_global_pointer, 12) >= 0x2000u || value_1 < 0x14B)
        return 0;
    value_2 = *(uint64 *)game_global_pointer;
    if (!(uint32)is_valid_pointer(*(uint64 *)game_global_pointer))
        return 0;
    if (!value_2)
        return 0;
    value_3 = value_1 * (uint64)(add_blip >> 8) + value_2;
    if (AT(uint8, value_3, 330))
        return 0;
    result = 0;
    if (AT(uint32, value_3, 320) == add_blip)
        return value_3;
    return result;
}

// Removes a blip, or refreshes it first when it cannot be removed yet.
int64 remove_or_refresh_blip(int64 add_blip) {
    int64 result;
    uint32 buffer_1[3];

    buffer_1[0] = add_blip;
    if ((uint32)add_blip) {
        if (get_blip_entry(add_blip) && !does_blip_exist((uint32)add_blip))
            return refresh_blip_on_map((uint32)add_blip);
        else
            return remove_blip_if_possible(buffer_1);
    }
    return result;
}

// Checks that the game's blip pool exists.
int64 is_blip_pool_ready(void) {
    return read_game_global_pointer(GAME_EB69488) != 0;
}

// Probably: checks whether a helper finds the special map blip.
int64 has_waypoint(int64 add_blip) {
    return get_blip_entry(add_blip) != 0;
}

// Writes an RGB color into a blip's color entries.
uint64 set_blip_custom_color(uint32 add_blip, int arg_1) {
    int64 game_global_pointer, value_1;
    uint64 result;

    game_global_pointer = read_game_global_pointer(GAME_EB69488);
    result = does_blip_exist(add_blip);
    if ((uint32)result) {
        value_1 = 0;
        result = *(uint64 *)game_global_pointer + (add_blip >> 8) * (uint64)AT(uint32, game_global_pointer, 8) + 240;
        while ((uint32)value_1 != 4) {
            *(uint8 *)(result + 4 * value_1) = BYTE2(arg_1);
            *(uint8 *)(result + 4 * value_1 + 1) = BYTE1(arg_1);
            *(uint8 *)(result + 4 * value_1++ + 2) = arg_1;
        }
    }
    return result;
}

// Brightens a very dark color before use.
int64 adjust_blip_color(int arg_1, uint32 theme_accent_color) {
    int64 result;

    result = arg_1 & 0xFFFFFF;
    if ((uint32)(result - 1) >= 0xFFFFFE)
        result = theme_accent_color;
    if (BYTE1(result) < 0x50u && (uint32)result < 0x500000 && (uint8)result < 0x50u)
        return ((BYTE1(result) << 7) + 32640) & 0xFF00 | (((uint32)result >> 1) + 8355840) & 0xFF0000 |
               (((uint32)(uint8)result + 255) >> 1);
    return result;
}

// Calls a native with a blip and new coordinates.
int64 set_blip_position(uint32 add_blip, int64 arg_1) {
    int128 wide_1;
    int value_1, value_2;
    uint8 buffer_1[32];
    uint64 buffer_2[2];

    buffer_2[0] = add_blip;
    memset(buffer_1, 0, sizeof(buffer_1));
    wide_1 = AT(uint32, arg_1, 8);
    buffer_2[1] = *(uint64 *)arg_1;
    value_1 = wide_1;
    value_2 = 0;
    return call_native_guarded(NATIVE_SET_BLIP_COORDS, buffer_2, 3u, buffer_1);
}

// Sets the size of the special blip to 0.58.
int64 enlarge_waypoint_blip(int64 add_blip) {
    int64 result;

    result = get_blip_entry(add_blip);
    if (result)
        set_blip_scale_if_sprite(result, 1150085916, 0.57999998);
    return result;
}

// Probably: calls a two-value native on a blip.
int64 set_blip_attribute(int valid_new_blip, int arg_1) {
    return call_native_with_arguments(NATIVE_BLIP_ADD_STYLE, 2u, (uint32)valid_new_blip, (uint32)arg_1, 0, 0);
}

// Gives a blip a text label through a native.
int64 set_blip_name(int arg_1, int64 arg_2) {
    int128 wide_1;
    int64 value_1;
    uint64 *pointer_1;
    uint64 buffer_1[2];

    value_1 = 0;
    buffer_1[0] = &world_map_data_2225b0;
    wide_1 = 0u;
    buffer_1[1] = arg_2;
    pointer_1 = buffer_1;
    return call_native_with_arguments(NATIVE_BLIP_SET_TEXT, 2u, (uint32)arg_1, &wide_1, 0, 0);
}

// Creates a blip and returns it only if it exists.
int64 get_valid_new_blip(int64 arg_1, int64 arg_2) {
    uint32 add_blip, value_1, add_blip_2;
    int has_waypoint_2;

    add_blip = add_blip_at_position(arg_1, arg_2);
    value_1 = 0;
    if (add_blip) {
        add_blip_2 = add_blip;
        if ((uint32)arg_1 == -1405474261)
            has_waypoint_2 = has_waypoint(add_blip);
        else
            has_waypoint_2 = does_blip_exist(add_blip);
        if (has_waypoint_2)
            return add_blip_2;
        else
            remove_blip(add_blip_2);
    }
    return value_1;
}

// Probably: saves a two-word value in the slot that matches a player entry.
int64 store_blip_attachment(uint64 *pointer_1) {
    Vec128 vector_1;

    vector_1 = v_pmovzxdq((Vec128)*pointer_1);
    return store_remote_attachment((uint32)(((int64)pointer_1 - online_blip_records - 464) / 60) + 232, &vector_1);
}

// Creates a blip at coordinates and returns its handle.
int64 add_blip_at_position(uint32 arg_1, int64 arg_2) {
    int128 wide_1;
    int value_1, value_2;
    uint32 buffer_1[8];
    uint64 buffer_2[2];

    buffer_2[0] = arg_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    wide_1 = AT(uint32, arg_2, 8);
    buffer_2[1] = *(uint64 *)arg_2;
    value_1 = wide_1;
    value_2 = 0;
    call_native_guarded(NATIVE_BLIP_ADD_FOR_COORDS, buffer_2, 3u, buffer_1);
    return buffer_1[0];
}

// Removes a blip through a native.
int64 remove_blip(int add_blip) {
    int add_blip_2;

    add_blip_2 = add_blip;
    return call_native_with_arguments(NATIVE_REMOVE_BLIP, 1u, &add_blip_2, 0, 0, 0);
}

// Sets a blip's two size floats when its sprite matches.
void set_blip_scale_if_sprite(int64 arg_1, int arg_2, float amount_1) {
    if (AT(uint32, arg_1, 256) == arg_2) {
        AT(float, arg_1, 236) = amount_1;
        AT(float, arg_1, 232) = amount_1;
    }
}

// Writes a blip's angle from a direction vector.
int64 set_blip_rotation(int64 arg_1, double amount_1, float amount_2) {
    int64 value_1, result;
    int is_valid, value_2;

    value_1 = AT(uint64, arg_1, 176);
    is_valid = is_valid_pointer(value_1);
    result = 0;
    if (is_valid && *(uint64 *)value_1 == GAME_A6C7D38) {
        if (*(float *)&amount_1 != 0.0 || (LOW16(value_2) = 360, amount_2 != 0.0))
            value_2 = (int)(float)(AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(*(uint64 *)&amount_1 ^ 0x8000000080000000LL)),
                                                           AS(vec_f4, AS_DOUBLE((uint64)LOW32(amount_2))))) *
                                   57.29578);
        AT(uint16, value_1, 8) = value_2;
        return 1;
    }
    return result;
}

// Removes map icons no longer used and logs how many.
int64 sweep_leftover_blips(float *pointer_1) {
    int64 game_global_pointer, value_2, value_5, value_6, value_8;
    uint32 value_1, value_3;
    uint64 value_4, i, j;
    float amount_1;
    bool value_7, value_10;
    int value_9;
    int64 *game_global_pointer_2;
    uint32 *pointer_2;

    game_global_pointer = read_game_global_pointer(GAME_EB69488);
    game_global_pointer_2 = (int64 *)game_global_pointer;
    value_1 = 0;
    if (game_global_pointer) {
        value_2 = AT(uint32, game_global_pointer, 8);
        value_3 = AT(uint32, game_global_pointer, 12);
    } else {
        value_3 = 0;
        value_2 = 0;
    }
    value_4 = value_3;
    for (i = 0; (uint32)value_4 <= 0x1FFF && i < value_4; ++i) {
        value_5 = *game_global_pointer_2;
        value_6 = i * value_2;
        if (pointer_1) {
            amount_1 = *(float *)(value_5 + value_6 + 208) - *pointer_1;
            value_7 = (float)((float)(amount_1 * amount_1) + (float)((float)(*(float *)(value_5 + value_6 + 212) - pointer_1[1]) *
                                                                     (float)(*(float *)(value_5 + value_6 + 212) - pointer_1[1]))) < 2500.0;
        } else {
            value_7 = 1;
        }
        if (!*(uint8 *)(value_5 + value_6 + 330)) {
            if (*(uint32 *)(value_5 + value_6 + 256)) {
                value_8 = *(uint32 *)(value_5 + value_6 + 320);
                if (i == *(uint32 *)(value_5 + value_6 + 320) >> 8) {
                    value_9 = *(uint32 *)(value_5 + value_6 + 136);
                    if (value_9 == -1702907713 || value_9 == 1050715200 && value_7 && pointer_1 != 0) {
                        pointer_2 = (uint32 *)long_2ed508;
                        value_10 = 1;
                        for (j = 0; j <= 0x4F && value_10; ++j) {
                            value_10 = *pointer_2 != (uint32)value_8;
                            pointer_2 += 10;
                        }
                        if (value_10)
                            value_1 += is_blip_gone(value_8);
                    }
                }
            }
        }
    }
    write_log_line("sp blip sweep: %d leftover icons removed", value_1);
    return value_1;
}

// ============================================================================
//  Maps And Interiors
// ============================================================================

// Undoes interior changes and releases the loaded area.
int64 release_loaded_interior() {
    int64 result;

    result = release_deleted_entity_states();
    if (loaded_interior_id) {
        apply_interior_entity_sets(0);
        result = call_native_with_arguments(NATIVE_UNPIN_INTERIOR, 1u, (uint32)loaded_interior_id, 0, 0, 0);
    }
    int_2ca940 = -1;
    loaded_interior_id = 0;
    return result;
}

// Switches up to four named parts of an interior on or back.
int64 apply_interior_entity_sets(int arg_1) {
    uint64 i;
    int64 result, value_1;

    for (i = 0; i <= 3 && loaded_interior_id; ++i) {
        result = (int64)&data_277ea0 + 32 * int_2ca940;
        value_1 = *(uint32 *)(result + 4 * i + 16);
        if (arg_1 && (uint32)value_1) {
            result = call_native_with_arguments(NATIVE_IS_INTERIOR_ENTITY_SET_ACTIVE, 2u, (uint32)loaded_interior_id, value_1, 0, 0);
            if ((result & 1) == 0) {
                call_native_with_arguments(NATIVE_ACTIVATE_INTERIOR_ENTITY_SET, 4u, (uint32)loaded_interior_id, value_1, 0, 1);
                result = (uint32)(1 << i);
                interior_entity_set_mask |= result;
            }
        } else if (!arg_1) {
            result = (uint32)interior_entity_set_mask;
            if (_bittest((const int *)&result, i))
                result = call_native_with_arguments(NATIVE_DEACTIVATE_INTERIOR_ENTITY_SET, 3u, (uint32)loaded_interior_id, value_1, 1, 0);
        }
    }
    if (!arg_1)
        interior_entity_set_mask = 0;
    int_2ca944 = arg_1;
    return result;
}

// Probably: puts back a saved global value.
int64 restore_streaming_setting(void) {
    int64 result;

    result = (uint32)saved_streaming_setting;
    if (saved_streaming_setting >= 0) {
        is_map_switch_streaming = saved_streaming_setting;
        saved_streaming_setting = -1;
    }
    return result;
}

// Reverts up to two switched map files.
int64 revert_switched_map_parts(void) {
    int64 i, result;

    for (i = 0; i != 2; ++i) {
        result = (uint32)int_2ca1c4;
        if (_bittest((const int *)&result, i))
            result = set_map_file_state(data_277fa0[4 * switched_map_part_id + 2 + i], *((uint8 *)&switched_map_part_id + i + 36));
    }
    int_2ca1c4 = 0;
    switched_map_part_id = -1;
    return result;
}

// Reports the stored destination and clears the pending switch.
int64 finish_map_switch(int64 arg_1) {
    int64 result;

    is_map_teleport_pending = 0;
    int_2c9a7c = 0;
    result = 0;
    if (map_switch_state) {
        release_map_requests();
        restore_saved_streaming_value();
        if (pending_map_area_value)
            apply_map_area_value(0);
        if (arg_1) {
            *(uint64 *)arg_1 = long_2ca220;
            AT(uint32, arg_1, 8) = int_2ca228;
        }
        map_switch_state = 0;
        int_2ca214 = 0;
        return 1;
    }
    return result;
}

// Looks up a map file hash in the game's table and returns its state.
int64 get_map_file_state(int64 arg_1, uint32 *pointer_1) {
    int value_1, value_2, value_3, value_5, value_7, value_9;
    int64 game_global_pointer, result, value_8, value_10;
    uint32 value_4, value_6;
    uint8 *pointer_2;

    value_1 = (*(uint64 *)GAME_EB6ABB8);
    game_global_pointer = read_game_global_pointer(GAME_EB6ABC0);
    result = -1;
    if (game_global_pointer != 0 && value_1 != 0) {
        value_2 = value_1 - 1;
        if (((value_1 - 1) & value_1) == 0) {
            value_3 = 0;
            value_4 = (uint32)arg_1 >> 7;
            value_5 = arg_1 & 0x7F;
            while (value_3 != value_1) {
                value_6 = value_2 & value_4;
                value_7 = 0;
                value_8 = 0;
                pointer_2 = (uint8 *)(game_global_pointer + 528LL * value_6);
                while (value_8 != 512) {
                    value_9 = *pointer_2;
                    if (value_5 == value_9 && *(uint64 *)(game_global_pointer + 528LL * value_6 + value_8 + 16) == arg_1) {
                        value_10 = 528LL * value_6 + game_global_pointer;
                        *pointer_1 = *(uint32 *)(value_8 + value_10 + 28);
                        return *(uint8 *)(value_8 + value_10 + 40);
                    }
                    ++pointer_2;
                    value_8 += 32;
                    value_7 |= __OFSUB__(-(char)value_9, 1);
                }
                if (value_7)
                    return result;
                value_2 = value_1 - 1;
                ++value_3;
                value_4 = value_6 + 1;
            }
        }
    }
    return result;
}

// Requests, removes or restores a map file by mode.
int64 set_map_file_state(int arg_1, int arg_2) {
    int64 value_1, value_2, value_3;

    value_1 = NATIVE_REMOVE_IPL_HASH;
    value_2 = *(uint64 *)&arg_1;
    value_3 = NATIVE_REQUEST_IPL_HASH;
    if (arg_2 == 2)
        value_1 = NATIVE_RELEASE_IPL_HASH;
    if (arg_2)
        value_3 = value_1;
    return call_native_with_arguments(value_3, 1u, value_2, 0, 0, 0);
}

// Releases all loaded map resources and restores switched files.
int64 release_map_requests(void) {
    int64 result;

    while (int_2ca794)
        call_native_with_arguments(NATIVE_UNPIN_INTERIOR, 1u, (uint32)((int *)&map_switch_state)[--int_2ca794 + 364], 0, 0, 0);
    while (queued_map_request_count)
        call_native_with_arguments(NATIVE_REMOVE_MAP_STATE_REQUEST, 3u, 424303892,
                                   (uint32)((int *)&map_switch_state)[--queued_map_request_count + 356], 0, 0);
    while (1) {
        result = (uint32)requested_map_file_count;
        if (!requested_map_file_count)
            break;
        --requested_map_file_count;
        set_map_file_state(*(uint64 *)&((int *)&map_switch_state)[2 * (uint32)(result - 1) + 74],
                           *((uint8 *)&((int *)&map_switch_state)[330] + (uint32)(result - 1)));
    }
    LOW32(long_2ca774) = 0;
    int_2ca78c = 0;
    return result;
}

// Puts back a global value saved before a switch.
int64 restore_saved_streaming_value(void) {
    int64 result;

    result = (uint32)saved_streaming_value;
    if (saved_streaming_value >= 0) {
        is_map_switch_streaming = saved_streaming_value;
        saved_streaming_value = -1;
    }
    return result;
}

// Probably: calls a three-value native and remembers the value.
int64 apply_map_area_value(uint32 arg_1) {
    int64 result;
    int128 model_hash;
    uint8 buffer_1[12];

    result = get_player_position(&model_hash, buffer_1);
    if ((uint32)result)
        result = call_native_with_arguments(NATIVE_SET_ENTITY_SHOULD_FREEZE_WAITING_ON_COLLISION, 3u, model_hash,
                                            *((int64 *)&model_hash + 1), arg_1, 0);
    pending_map_area_value = arg_1;
    return result;
}

extern Vec256 ymmword_2CA2D0;
extern Vec256 ymmword_2CA2B0;

// Loads or unloads the map files of a chosen place step by step.
int64 switch_map_location(int64 arg_1, uint32 arg_2) {
    int value_1, value_2, value_5;
    uint32 value_3;
    uint64 value_4, value_7;
    int64 value_6, result, text;
    int128 wide_1, wide_2, model_hash, wide_3;
    char value_8;
    char *text_1;
    uint128 buffer_1[3];
    char buffer_2[12];
    char *text_2;

    value_1 = BYTE1(ymmword_2CA2D0.m256_f32[7]);
    value_2 = BYTE2(ymmword_2CA2D0.m256_f32[7]);
    value_3 = arg_2;
    value_8 = HIGH8(ymmword_2CA2B0.m256_f32[7]);
    if ((HIGH8(ymmword_2CA2B0.m256_f32[7]) & 0x40) == 0 || !((int *)&map_switch_state)[0]) {
        release_map_requests();
        block_2ca250 = block_2ca2d0;
        block_2ca230 = block_2ca2b0;
    }
    text_2 = (char *)arg_1;
    if ((((uint8)value_1 >> 1) & (arg_2 >= 2)) == 1) {
        value_3 = arg_2 - 1;
        value_4 = *(uint64 *)(arg_1 + 8LL * (arg_2 - 1));
    } else {
        value_4 = 0;
    }
    value_5 = value_3 - 1;
    if (value_2 < (int)(value_3 - 1))
        value_5 = value_2;
    if (value_4 && (uint32)queued_map_request_count <= 7) {
        text = 424303892;
        value_7 = HIGH32(value_4);
        *(uint64 *)&buffer_1[0] = (uint32)value_4;
        *(uint128 *)((char *)buffer_1 + 8) = 0x2710u;
        memset((char *)&buffer_1[1] + 8, 0, 24);
        wide_1 = 0u;
        wide_2 = 0u;
        call_native_guarded(NATIVE_ADD_MAP_STATE_REQUEST, &text, 8u, &wide_1);
        int_2ca784 = HIGH32(value_4);
        text_1 = text_2;
        value_6 = (uint32)queued_map_request_count++;
        ((int *)&map_switch_state)[value_6 + 356] = HIGH32(value_4);
        int_2ca788 = value_4;
        long_2ca774 = 1;
        block_2ca2f0 = block_2ca2b0;
        world_map_data_2ca310 = block_2ca2d0;
        int_2ca77c = value_3;
        int_2ca780 = value_5;
        memcpy(data_2ca530, text_1, 8 * value_3);
    } else if ((value_1 & 4) != 0) {
        write_log_line("ipl %x held by the story, not switched", LOW32(ymmword_2CA2B0.m256_f32[0]));
    } else {
        switch_map_file_family(&block_2ca2b0, text_2, value_3, value_5);
    }
    write_log_line("ipl load %x kind %d sel %x/%x flags %d", LOW32(ymmword_2CA2B0.m256_f32[0]), value_1, HIGH32(value_4), value_4,
                   HIGH8(ymmword_2CA2B0.m256_f32[7]));
    if ((value_8 & 0x40) != 0) {
        if (!((int *)&map_switch_state)[0])
            ((int *)&map_switch_state)[0] = 3;
        return play_ui_sound(3);
    }
    result = get_player_position(&model_hash, buffer_2);
    if ((uint32)result) {
        get_vehicle_or_self_entity(&model_hash, &wide_3);
        int_2ca214 = 1;
        if (pending_map_area_value)
            apply_map_area_value(0);
        if ((value_1 & 1) != 0) {
            buffer_1[0] = 0u;
            wide_1 = 0u;
            wide_2 = 0u;
            text = *(uint64 *)&ymmword_2CA2B0.m256_f32[2];
            value_7 = LOW32(ymmword_2CA2B0.m256_f32[4]);
            call_native_guarded(NATIVE_SET_FOCUS_POS_AND_VEL, &text, 4u, &wide_1);
            set_entity_position(&wide_3, ymmword_2CA2B0.m256_f32[2], ymmword_2CA2B0.m256_f32[3], ymmword_2CA2B0.m256_f32[4], 1000000000.0);
            ((int *)&map_switch_state)[0] = 2;
            int_2ca218 = 0;
            int_2ca78c = 0;
        } else {
            if (saved_streaming_value < 0)
                saved_streaming_value = is_map_switch_streaming;
            is_map_switch_streaming = 1;
            set_entity_position(&wide_3, ymmword_2CA2B0.m256_f32[2], ymmword_2CA2B0.m256_f32[3], ymmword_2CA2B0.m256_f32[4], 1000000000.0);
            ((int *)&map_switch_state)[0] = 4;
        }
        return play_ui_sound(3);
    }
    if (!((int *)&map_switch_state)[0])
        ((int *)&map_switch_state)[0] = 3;
    return result;
}

// Records and switches a map file and the files it depends on.
int64 switch_map_file_family(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 value_1, value_2, value_3, current_requested_map_file_count, value_7;
    int map_file_state, map_file_state_2, value_5, value_6;
    bool value_4;
    int buffer_1[11];

    value_1 = arg_3;
    value_2 = 0;
    value_7 = arg_3 - arg_4;
    while (value_2 < value_1 && (uint32)requested_map_file_count < 0x40) {
        buffer_1[0] = 0;
        map_file_state = get_map_file_state(*(uint64 *)(arg_2 + 8 * value_2), buffer_1);
        value_3 = *(uint64 *)(arg_2 + 8 * value_2);
        map_file_state_2 = map_file_state;
        if (value_3 == *(uint64 *)arg_1)
            value_4 = (AT(uint8, arg_1, 31) & 0x20) == 0;
        else
            value_4 = value_2 >= value_7;
        if (map_file_state_2 >= 0 && map_file_state_2 != 1 && buffer_1[0]) {
            if (value_4) {
                value_5 = 0;
                if (!map_file_state_2)
                    goto LABEL_13;
            LABEL_12:
                set_map_file_state(value_3, value_5);
                current_requested_map_file_count = (uint32)requested_map_file_count;
                value_6 = requested_map_file_count + 1;
                *(uint64 *)&((int *)&map_switch_state)[2 * requested_map_file_count + 74] = *(uint64 *)(arg_2 + 8 * value_2);
                requested_map_file_count = value_6;
                *((uint8 *)&((int *)&map_switch_state)[330] + current_requested_map_file_count) = map_file_state_2;
                goto LABEL_13;
            }
            value_5 = 3;
            if (!map_file_state_2)
                goto LABEL_12;
        }
    LABEL_13:
        ++value_2;
    }
    return write_log_line("ipl raw %x fam %d deps %d switched %d", *(uint64 *)arg_1, arg_3, arg_4, requested_map_file_count);
}

// Returns a status code from 1 to 6 for a world change entry.
int64 get_world_change_status(int arg_1, uint32 *pointer_1) {
    int64 value_1;
    int value_2, value_5, object_state_flags, value_6, value_8;
    uint64 value_3, value_4, value_7;
    uint32 *pointer_2;
    uint32 *pointer_3;

    value_1 = 24LL * arg_1;
    if (*((uint8 *)&data_278410 + value_1 + 19))
        return 6;
    if (world_change_step_count && world_change_active_id == arg_1)
        return 5;
    value_2 = 0;
    value_3 = *((uint8 *)&data_278410 + value_1 + 16);
    value_4 = value_3 + *((uint8 *)&data_278410 + value_1 + 17);
    pointer_2 = (uint32 *)((char *)&data_2781c0 + 4 * value_3);
    value_5 = 0;
    value_7 = value_4;
    while (value_3 < value_4) {
        object_state_flags = -1;
        if (!data_278120[value_3]) {
            value_8 = value_5;
            value_6 = value_2;
            pointer_3 = pointer_2;
            object_state_flags = get_object_state_flags(*pointer_2);
            value_2 = value_6;
            pointer_2 = pointer_3;
            value_5 = value_8;
            value_4 = value_7;
        }
        if ((object_state_flags & 0x80000080) == 0x80) {
            if (pointer_1 == 0 || value_2 != 0) {
                ++value_2;
            } else {
                *pointer_1 = *pointer_2;
                value_2 = 1;
            }
        }
        ++value_3;
        ++pointer_2;
        value_5 |= object_state_flags >= 0;
    }
    if (!value_5)
        return 1;
    if (value_2 > 1)
        return 4;
    return 3 - (uint32)(value_2 == 0);
}

// Probably: searches a game list for an entry and notes two flag kinds.
int64 find_world_change_target(int arg_1, uint128 *pointer_1, uint8 *pointer_2) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_7, value_8, value_9, value_10, value_14, value_15, value_16, value_17, value_18;
    uint16 value_6;
    uint64 i;
    int value_11;
    bool value_12;
    char value_13;
    char *text_1;
    char *text_2;
    char *text_3;

    value_1 = (*(uint64 *)GAME_C754770);
    text_1 = (char *)(*(uint64 *)GAME_C754778);
    *pointer_2 = 0;
    if (((uint8)is_valid_pointer(text_1) & (value_1 < 0x10001)) != 1)
        return 0;
    value_2 = value_1;
    text_2 = text_1 + 24;
    value_3 = 0;
    value_14 = value_1;
LABEL_3:
    if (value_3 == value_2)
        return 0;
    value_4 = 0;
    value_17 = value_3;
    text_3 = text_1;
    while (1) {
        if (value_4 == 256) {
            text_2 += 272;
            text_1 = text_3 + 272;
            value_2 = value_14;
            value_3 = value_17 + 1;
            goto LABEL_3;
        }
        value_5 = *text_1 < 0 ? 0LL : *(uint64 *)&text_2[value_4];
        if ((uint32)is_valid_pointer(value_5) && AT(uint32, value_5, 16) == arg_1)
            break;
        ++text_1;
        value_4 += 16;
    }
    *pointer_1 = *(uint128 *)value_5;
    value_18 = AT(uint64, value_5, 128);
    if ((uint32)is_valid_pointer(value_18)) {
        value_6 = 32;
        if (AT(uint16, value_5, 136) < 0x20u)
            value_6 = AT(uint16, value_5, 136);
        value_7 = value_6;
        value_8 = 0;
        value_16 = value_7;
        while (value_8 != value_16) {
            value_15 = value_8;
            value_9 = *(uint64 *)(value_18 + 8 * value_8);
            if ((uint32)is_valid_pointer(value_9) && *(uint64 *)value_9 == GAME_A50EE10)
                value_10 = AT(uint64, value_9, 24);
            else
                value_10 = 0;
            if ((uint32)is_valid_pointer(value_10)) {
                for (i = 0; i < AT(uint32, value_9, 16) && i < 8; ++i) {
                    value_11 = *(uint32 *)(value_10 + 8 * i);
                    value_12 = value_11 == 629037996;
                    value_13 = 2 * (value_11 == 803581780);
                    if (value_12)
                        value_13 = 1;
                    *pointer_2 |= value_13;
                }
            }
            value_8 = value_15 + 1;
        }
    }
    return value_5;
}

// Arms the replay of a world change and keeps its callback.
int64 start_world_change_replay(char *text_1) {
    int64 result;

    world_change_step_count = 4;
    long_2cab18 = 0;
    world_change_definition = text_1;
    result = (uint32)world_change_active_id;
    int_2cab28 = world_change_active_id;
    ++game_native_call_count;
    return result;
}

// Reads a value for the current key from a game hash map.
int64 get_world_state_value() {
    uint64 hash_change_key_2;
    uint64 *in_game_hash_map;
    uint32 *pointer_1;

    hash_change_key_2 = hash_change_key();
    in_game_hash_map = find_in_game_hash_map(GAME_C754BB8, hash_change_key_2, 0x10u, 1);
    if (in_game_hash_map)
        pointer_1 = (uint32 *)in_game_hash_map[1];
    else
        pointer_1 = 0;
    if ((uint32)is_valid_pointer(pointer_1))
        return *pointer_1;
    else
        return -1;
}

// Applies or undoes one step of a world change and logs it.
int64 replay_world_change_step(int arg_1, int arg_2) {
    uint32 value_1, value_4;
    int64 value_2, current_world_change_target_key_high, current_world_change_target_key_low, value_3, value_5;
    char value_6;
    uint64 *door_like_object;
    char *text;

    value_1 = LOW8(((int *)&world_change_step_count)[2 * arg_1 + 15]);
    value_2 = (uint32)((int *)&world_change_step_count)[2 * arg_1 + 16];
    if (value_1 != 3) {
        if (value_1 == 2) {
            current_world_change_target_key_high = (uint32)arg_2;
            value_4 = 2;
            value_5 = NATIVE_SET_DISCOVERED_CONTENT_LOCATION;
        } else {
            if (value_1 == 1) {
                current_world_change_target_key_high = world_change_target_key_high;
                current_world_change_target_key_low = world_change_target_key_low;
                value_3 = (uint32)arg_2;
                value_4 = 3;
                value_5 = NATIVE_SET_UNLOCKED_FOR_GUID;
            LABEL_13:
                call_native_with_arguments(value_5, value_4, current_world_change_target_key_low, current_world_change_target_key_high,
                                           value_3, 0);
                goto LABEL_14;
            }
            value_5 = NATIVE_CLEAR_STATE_FLAG_OF_CONTENT_LOCATION;
            if (!arg_2)
                value_5 = NATIVE_SET_STATE_FLAG_OF_CONTENT_LOCATION;
            current_world_change_target_key_high = 3LL * (value_1 == 5) + 7;
            value_4 = 2;
        }
        current_world_change_target_key_low = value_2;
        value_3 = 0;
        goto LABEL_13;
    }
    door_like_object = find_door_like_object(value_2);
    if (door_like_object) {
        value_6 = *((uint8 *)door_like_object + 18);
        if (value_6 == (uint8)arg_2)
            *((uint8 *)door_like_object + 18) = value_6 ^ 1;
    }
LABEL_14:
    text = "on";
    if (!arg_2)
        text = "undo";
    return write_log_line("mreplay %x row %d kind %d key %x %s", (uint32)int_2cab2c, (uint32)arg_1, value_1, value_2, text);
}

// Checks whether one step of a world change is already in effect.
int64 is_change_step_applied(int arg_1) {
    int object_state_flags, value_1;
    uint64 *door_like_object;

    object_state_flags = 0;
    value_1 = LOW8(((int *)&world_change_step_count)[2 * arg_1 + 15]);
    if ((value_1 | 2) != 3)
        object_state_flags = get_object_state_flags(((int *)&world_change_step_count)[2 * arg_1 + 16]);
    if (value_1 == 3) {
        door_like_object = find_door_like_object(((int *)&world_change_step_count)[2 * arg_1 + 16]);
        if (door_like_object)
            return *((uint8 *)door_like_object + 18) == 0;
        return 0;
    }
    if (value_1 == 1)
        return is_change_key_registered();
    if (object_state_flags < 0)
        return 0;
    if (value_1 == 5) {
        return (object_state_flags & 0x400) == 0;
    } else {
        if (value_1 == 2)
            return object_state_flags & 1;
        return (object_state_flags & 0x80u) == 0;
    }
}

// Returns the state flags stored for a key.
int64 get_object_state_flags(uint32 hash_change_key_2) {
    uint64 *in_game_hash_map;

    in_game_hash_map = find_in_game_hash_map(GAME_C759118, hash_change_key_2, 0xD0u, 0);
    if (in_game_hash_map)
        return in_game_hash_map[3] & 0x7FFFFFFF;
    else
        return -1;
}

// Checks whether the combined key is in a game map.
int64 is_change_key_registered(void) {
    uint64 hash_change_key_2;

    hash_change_key_2 = hash_change_key();
    return find_in_game_hash_map(GAME_B424D90, hash_change_key_2, 8u, 1) != 0;
}

// Appends a step kind and key to the list of up to twelve.
int64 add_world_change_step(char arg_1, int arg_2) {
    int64 result;

    result = (uint8)world_change_step_total;
    if ((uint8)world_change_step_total <= 0xBuLL) {
        LOW8(((int *)&world_change_step_count)[2 * (uint8)world_change_step_total + 15]) = arg_1;
        BYTE1(((int *)&world_change_step_count)[2 * result + 15]) = 0;
        world_change_step_total = result + 1;
        ((int *)&world_change_step_count)[2 * result + 16] = arg_2;
    }
    return result;
}

// Hashes two 64-bit values into one key.
uint64 hash_change_key(void) {
    uint64 value_1, value_2, value_3, value_4, value_5;
    int64 i;

    value_1 = 5 * ((0x193A2C9BF8000000LL *
                    ((0x88A129EA80000000LL * world_change_target_key_low) | ((0x87C37B91114253D5LL * world_change_target_key_low) >> 33))) |
                   ((0x4CF5AD432745937FLL * ((0x88A129EA80000000LL * world_change_target_key_low) |
                                             ((0x87C37B91114253D5LL * world_change_target_key_low) >> 33))) >>
                    37)) +
              1390208809;
    value_2 = (5 * (value_1 + ((0x88A129EA80000000LL * ((0x4E8B26FE00000000LL * world_change_target_key_high) |
                                                        ((uint64)(0x4CF5AD432745937FLL * world_change_target_key_high) >> 31))) |
                               ((0x87C37B91114253D5LL * ((0x4E8B26FE00000000LL * world_change_target_key_high) |
                                                         ((uint64)(0x4CF5AD432745937FLL * world_change_target_key_high) >> 31))) >>
                                33))) +
               944331445) ^
              0x10;
    value_4 = value_2 + (value_1 ^ 0x10);
    value_5 = value_4 + value_2;
    for (i = 0; i != 2; ++i) {
        value_3 = 0xFF51AFD7ED558CCDLL * (*(&value_4 + i) ^ (*(&value_4 + i) >> 33));
        *(&value_4 + i) =
            (0xC4CEB9FE1A85EC53LL * (value_3 ^ (value_3 >> 33))) ^ ((0xC4CEB9FE1A85EC53LL * (value_3 ^ (value_3 >> 33))) >> 33);
    }
    return value_4 + value_5;
}

// Probably: resolves a key to a checked game object.
uint64 *find_door_like_object(uint32 hash_change_key_2) {
    int64 value_1;
    uint64 *in_game_hash_map;
    uint64 *pointer_1;
    uint64 *result;

    value_1 = 0;
    in_game_hash_map = find_in_game_hash_map(GAME_B5424A0, hash_change_key_2, 0x10u, 0);
    if (in_game_hash_map)
        value_1 = in_game_hash_map[1];
    if ((uint32)is_valid_pointer(value_1))
        pointer_1 = *(uint64 **)(value_1 + 344);
    else
        pointer_1 = 0;
    if (!(uint32)is_valid_pointer(pointer_1) || *pointer_1 != GAME_A55C690)
        return 0;
    result = 0;
    if (pointer_1[4] == value_1)
        return pointer_1;
    return result;
}

// Probably: queries a height at a point by native and returns -1 on failure.
vec_f4 get_ground_height(int arg_1, int arg_2, int arg_3) {
    int64 value_1;
    uint32 buffer_1[6];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = arg_3;
    buffer_1[3] = 0;
    value_1 = 0;
    if ((call_native_with_arguments(NATIVE_STAT_ID_GET_FLOAT, 2u, buffer_1, &value_1, 0, 0) & 1) != 0)
        return AS(vec_f4, v_blendvps((Vec128)0xBF800000,
                                     v_blendvps((Vec128)0xBF800000, (Vec128)(uint32)value_1,
                                                v_cmpltss((Vec128)(uint32)value_1, (Vec128)0x4E6E6B28u)),
                                     v_cmpless((Vec128)0, (Vec128)(uint32)value_1)));
    else
        return AS(vec_f4, (Vec128)0xBF800000);
}

// Probably: asks a native about a position and tests the returned type against known values.
int64 is_special_surface_at_point(int128 *pointer_1) {
    int ped_relationship_group_hash;
    int128 wide_1;
    char buffer_1[32];

    wide_1 = *pointer_1;
    memset(buffer_1, 0, sizeof(buffer_1));
    ped_relationship_group_hash = call_native_with_result(NATIVE_GET_PED_RELATIONSHIP_GROUP_HASH, &wide_1, 2, buffer_1);
    return (ped_relationship_group_hash == 1862763509) | (uint8)((uint8)(get_player_info_byte(ped_relationship_group_hash) - 1) < 2u);
}

// Casts downward probes from rising heights to find the closest ground.
float probe_ground_height(float *pointer_1, uint64 *pointer_2) {
    float amount_1, amount_2, amount_3, absolute_float_2, amount_4, amount_5, amount_6, amount_7, amount_8, value_2, amount_9;
    int64 text;
    int value_1;
    int128 wide_1;
    uint64 *pointer_3;
    float *pointer_4;
    int128 *pointer_5;
    uint64 *pointer_6;

    amount_1 = pointer_1[2];
    pointer_6 = pointer_2;
    value_2 = amount_1;
    amount_2 = 0.5;
    amount_9 = 4.0;
    while (amount_2 < 7.0 && amount_9 > 0.60000002) {
        amount_8 = 0.0;
        amount_6 = amount_2;
        wide_1 = 0u;
        amount_3 = amount_2 + pointer_1[2];
        text = *(uint64 *)pointer_1;
        amount_5 = amount_3;
        value_1 = 0;
        pointer_4 = &amount_8;
        pointer_5 = &wide_1;
        if ((call_native_no_result_buffer(NATIVE_GET_GROUND_Z_AND_NORMAL_FOR_3D_COORD, &text, 4) & 1) != 0) {
            amount_7 = amount_8;
            absolute_float_2 = absolute_float_198274(amount_8 - pointer_1[2]);
            if (amount_9 > absolute_float_2) {
                pointer_3 = pointer_6;
                amount_4 = amount_7;
                amount_9 = absolute_float_2;
                *pointer_6 = wide_1;
                value_2 = amount_4;
                *((uint32 *)pointer_3 + 2) = DWORD2(wide_1);
            }
        }
        amount_2 = amount_6 * 2.5;
    }
    return value_2;
}

// ============================================================================
//  GPS Route
// ============================================================================

// Reads the current waypoint or objective route and stores its points.
void collect_gps_route_points(void) {
    int waypoint_position, waypoint_position_2, value_1, call_route_native_3, call_route_native_4, value_2, value_3, value_4;
    int64 current_current_vehicle_state, current_current_vehicle_state_2;
    uint32 call_route_native_2;
    uint64 buffer_1[7];

    waypoint_position = get_waypoint_position(&value_4);
    current_current_vehicle_state = current_vehicle_state;
    waypoint_position_2 = waypoint_position;
    value_1 = waypoint_position ^ 1;
    AT(uint32, current_vehicle_state, 824) = 0;
    AT(uint32, current_current_vehicle_state, 28) = 0;
    while (value_1 != 4) {
        call_route_native_2 = call_route_native(NATIVE_GET_POINTS_COUNT_OF_ROUTE_IN_GPS_SLOT, value_1, 0, 0);
        if (call_route_native_2 - 6001 >= 0xFFFFE891 &&
            (call_route_native(NATIVE_GET_POINT_OF_ROUTE_IN_GPS_SLOT, value_1, call_route_native_2 - 1, buffer_1) & 1) != 0) {
            if (waypoint_position_2) {
                if (get_flat_distance_squared((float *)buffer_1, (float *)&value_4) <= 22500.0) {
                    value_3 = 1;
                LABEL_12:
                    call_route_native_3 = call_route_native(NATIVE_GET_ROUTE_LENGTH_IN_GPS_SLOT, value_1, 0, 0);
                    current_current_vehicle_state_2 = current_vehicle_state;
                    AT(uint32, current_vehicle_state, 40) = call_route_native_3;
                    AT(uint64, current_current_vehicle_state_2, 44) = buffer_1[0];
                    AT(uint32, current_current_vehicle_state_2, 824) = value_3;
                    call_route_native_4 = 64;
                    value_2 = AT(uint32, current_current_vehicle_state_2, 28);
                    if (call_route_native_2 < 0x40)
                        call_route_native_4 = call_route_native_2;
                    while (value_2 < call_route_native_4 && (call_route_native(NATIVE_GET_POINT_OF_ROUTE_IN_GPS_SLOT, value_1, value_2,
                                                                               current_current_vehicle_state_2 + 12LL * value_2 + 52) &
                                                             1) != 0) {
                        current_current_vehicle_state_2 = current_vehicle_state;
                        value_2 = AT(uint32, current_vehicle_state, 28) + 1;
                        AT(uint32, current_vehicle_state, 28) = value_2;
                    }
                    return;
                }
            } else if ((call_route_native(NATIVE_HAS_ROUTE_IN_GPS_SLOT, value_1, 0, 0) & 1) != 0 &&
                       (call_route_native(NATIVE_GET_RENDER_ROUTE_IN_GPS_SLOT, value_1, 0, 0) & 1) != 0) {
                value_3 = 2;
                goto LABEL_12;
            }
        }
        ++value_1;
    }
}

// Draws animated arrow markers along the stored route.
int64 draw_route_markers(int64 arg_1) {
    Vec128 vector_1, vector_2;
    int64 current_current_vehicle_state, result, value_2, value_3, value_4;
    int sample_route_ahead_2, value_5;
    float amount_1, amount_2, amount_3;
    int128 wide_1, wide_2;
    uint64 value_1;
    uint64 buffer_1[36];

    vector_1 = (Vec128)0x41000000u;
    current_current_vehicle_state = current_vehicle_state;
    sample_route_ahead_2 = 0;
    vector_1.m128_f32[0] = (float)(data_2438b8[is_frame_rate_high == 0] * 8.0) + *(float *)&world_map_int_2f5488;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * 0.1;
    amount_1 = (float)(v_cvtdq2ps(v_cvttps2dq(vector_2)).m128_f32[0] * -10.0) + vector_1.m128_f32[0];
    world_map_int_2f5488 = LOW32(amount_1);
    if (AT(uint32, current_vehicle_state, 824) == 1)
        sample_route_ahead_2 =
            ((int64 (*)())sample_route_ahead)(current_vehicle_state + 52, AT(uint32, current_vehicle_state, 28), arg_1, buffer_1, 0xCu,
                                              AT(float, current_vehicle_state, 40), 10.0, 8.0, 130.0, amount_1);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    AT(uint32, current_current_vehicle_state, 820) = sample_route_ahead_2;
    value_1 = 0;
    result = sample_route_ahead_2 & (uint32) ~(sample_route_ahead_2 >> 31);
    value_2 = 24 * result;
    wide_2 = wide_1;
    while (value_2 != value_1) {
        amount_2 = minf(1.0, minf((float)(*((float *)&buffer_1[value_1 / 8 + 2] + 1) + -8.0) * 0.083333336,
                                  (float)(130.0 - *((float *)&buffer_1[value_1 / 8 + 2] + 1)) * 0.025));
        value_3 = buffer_1[value_1 / 8];
        amount_3 = *(float *)&buffer_1[value_1 / 8 + 1] + 0.30000001;
        value_4 = *(uint64 *)((char *)&buffer_1[value_1 / 8 + 1] + 4) ^ wide_2;
        value_5 = 0;
        result = AS(int64, ((int64 (*)())queue_route_arrow)(&value_3, &value_4, &world_map_data_27e420, -1.5707963, 0.0, 1.6,
                                                            AS(Vec128, amount_2 * 0.86299998)));
        value_1 += 24LL;
    }
    return result;
}

// Finds how far along the route polyline the point closest to a position is.
int64 get_distance_along_route(int64 arg_1, int arg_2, float *pointer_1, float *pointer_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int64 result, value_1;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    float *pointer_3;

    vector_1 = (Vec128)0x44C80000u;
    vector_2 = (Vec128)0xBF800000;
    result = arg_2;
    pointer_3 = (float *)(arg_1 + 16);
    value_1 = 1;
    amount_1 = 0.0;
    while (value_1 < result) {
        amount_2 = *(pointer_3 - 4);
        amount_3 = *(pointer_3 - 3);
        amount_4 = *pointer_1;
        amount_5 = pointer_1[1];
        vector_3 = AS(Vec128, 0u);
        amount_6 = *(pointer_3 - 1) - amount_2;
        vector_4 = (Vec128) * (uint32 *)pointer_3;
        vector_4.m128_f32[0] = vector_4.m128_f32[0] - amount_3;
        amount_7 = (float)(amount_6 * amount_6) + (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]);
        if (amount_7 > 0.000099999997) {
            vector_5 = vector_4;
            vector_5.m128_f32[0] =
                (float)(amount_6 * (float)(amount_4 - amount_2)) + (float)(vector_4.m128_f32[0] * (float)(amount_5 - amount_3));
            vector_3 = vector_5;
            vector_3.m128_f32[0] = vector_5.m128_f32[0] / amount_7;
        }
        vector_6 = (Vec128)0x3F800000u;
        vector_6.m128_i32[0] = minf(1.0, vector_3.m128_f32[0]);
        amount_8 = sqrtf(amount_7);
        pointer_3 += 3;
        ++value_1;
        vector_7 = v_andnps(v_cmpltss(vector_3, (Vec128)0LL), vector_6);
        vector_4.m128_f32[0] = (float)(vector_7.m128_f32[0] * vector_4.m128_f32[0]) + amount_3;
        vector_8 = vector_4;
        vector_8.m128_f32[0] = (float)((float)((float)((float)(vector_7.m128_f32[0] * amount_6) + amount_2) - amount_4) *
                                       (float)((float)((float)(vector_7.m128_f32[0] * amount_6) + amount_2) - amount_4)) +
                               (float)((float)(vector_4.m128_f32[0] - amount_5) * (float)(vector_4.m128_f32[0] - amount_5));
        vector_7.m128_f32[0] = (float)(amount_8 * vector_7.m128_f32[0]) + amount_1;
        amount_1 = amount_8 + amount_1;
        vector_9 = v_cmpltss(vector_8, vector_1);
        amount_9 = minf(vector_8.m128_f32[0], vector_1.m128_f32[0]);
        vector_1 = vector_8;
        vector_1.m128_f32[0] = amount_9;
        vector_2 = v_blendvps(vector_2, vector_7, vector_9);
    }
    *pointer_2 = amount_1;
    return result;
}

// Produces evenly spaced points along the route ahead of the position.
int64 sample_route_ahead(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 arg_5, float amount_1, float amount_2, float amount_3,
                         float amount_4, float amount_5) {
    int value_1;
    int64 result, value_2, value_3, value_4, value_5, value_9, value_10;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    float amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16, amount_17,
        amount_18, amount_19;
    int128 wide_1, wide_2;
    uint32 value_6;
    uint32 value_7;
    uint64 value_8;

    amount_18 = amount_5;
    amount_17 = amount_4;
    amount_15 = amount_3;
    amount_19 = amount_2;
    amount_16 = amount_1;
    value_1 = arg_2;
    get_distance_along_route(arg_1, arg_2, (float *)arg_3, &amount_14);
    result = 0;
    if (amount_1 >= 0.0) {
        amount_6 = maxf(amount_16, amount_14);
        vector_1 = (Vec128)LOW32(amount_16);
        vector_1.m128_f32[0] = amount_6;
        amount_7 = amount_1 + amount_15;
        if ((float)(amount_1 + amount_15) <= amount_6) {
            amount_8 = amount_19;
            if (amount_18 >= 0.0) {
                amount_10 = amount_18 + amount_7;
            } else {
                amount_9 = amount_6 - amount_7;
                vector_2 = vector_1;
                vector_2.m128_f32[0] = amount_9 / amount_19;
                amount_10 = amount_6 - (float)(amount_19 * v_cvtdq2ps(v_cvttps2dq(vector_2)).m128_f32[0]);
            }
            amount_11 = amount_1 + amount_17;
            value_2 = arg_1 + 12;
            value_3 = 0;
            wide_1 = 0u;
            result = 0;
            while (1) {
                value_4 = value_3++;
                if (value_3 >= value_1)
                    break;
                wide_2 = wide_1;
                result = (int)result;
                vector_3 = (Vec128) * (uint64 *)(arg_1 + 12 * value_4);
                value_5 = arg_4 + 24LL * (int)result;
                vector_4 = v_subps((Vec128) * (uint64 *)(arg_1 + 12 * value_3), vector_3);
                vector_5 = v_mulps(vector_4, vector_4);
                vector_7.m128_i32[0] = vector_5.m128_i32[1];
                *(uint64 *)((char *)vector_7.m128_u64 + 4) = JOIN64(vector_5.m128_u32[3], vector_5.m128_u32[1]);
                vector_7.m128_i32[3] = vector_5.m128_i32[3];
                vector_6 = vector_7;
                amount_12 = sqrtf((float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]) + vector_7.m128_f32[0]);
                vector_6.m128_f32[0] = amount_12;
                value_6 = v_cmpltss((Vec128)0x3C23D70Au, vector_6).m128_u32[0];
                wide_1 = wide_2;
                *(float *)&wide_1 = *(float *)&wide_2 + amount_12;
                value_7 = value_6 & AS_UINT32(1.0 / amount_12);
                vector_8.m128_i32[0] = value_7;
                vector_8.m128_i32[1] = value_7;
                vector_8.m128_i32[2] = value_7;
                vector_8.m128_i32[3] = value_7;
                value_8 = v_mulps(vector_4, vector_8).m128_u64[0];
                while (*(float *)&wide_1 >= amount_10 && amount_11 >= amount_10 && result < arg_5) {
                    value_9 = 0;
                    value_10 = arg_4 + 24 * result;
                    while (value_9 != 3) {
                        *(float *)(value_5 + 4 * value_9) =
                            (float)((float)((float)(amount_10 - *(float *)&wide_2) * *(float *)&value_7) *
                                    (float)(*(float *)(value_2 + 4 * value_9) - *(float *)(value_2 + 4 * value_9 - 12))) +
                            *(float *)(value_2 + 4 * value_9 - 12);
                        ++value_9;
                    }
                    amount_13 = amount_10 - amount_1;
                    AT(uint64, value_10, 12) = value_8;
                    amount_10 = amount_8 + amount_10;
                    ++result;
                    value_5 += 24;
                    AT(float, value_10, 20) = amount_13;
                }
                value_2 += 12;
            }
        }
    }
    return result;
}

// Adjusts route points at bends to make a smoother line.
int64 smooth_route_turns(int64 arg_1, int arg_2, int64 arg_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_16, vector_17;
    Vec128 vector_18;
    int64 i, value_1, value_2, value_4, value_7, value_11, value_17, j, value_21, value_22, value_27, value_30, value_32, value_33;
    float amount_1, amount_2, amount_3, amount_4, absolute_float_2, absolute_float_3, amount_5, amount_6, amount_7, amount_8, amount_9,
        absolute_float_4, amount_10, amount_11;
    float amount_12, amount_13, amount_14, absolute_float_5, absolute_float_6, amount_15, amount_16, amount_17, amount_18, amount_19;
    int value_3, value_5, value_9, value_10, value_12, value_13, value_14, value_16, value_18, value_19, value_20, value_23, value_26,
        value_29;
    int value_31;
    uint32 value_6, value_8, value_15;
    Vec256 vector_13, vector_14, vector_15, vector_19;
    char value_24;
    bool value_25;
    int128 wide_1;
    int value_28;
    uint64 value_34;
    float *pointer_1;
    float *pointer_2;
    float *pointer_3;
    float buffer_1[117];

    pointer_1 = (float *)(arg_1 + 28);
    vector_1 = AS(Vec128, 0u);
    LOW32(vector_19.m256_f32[0]) = arg_2;
    for (i = 1; i < arg_2; ++i) {
        vector_2 = (Vec128) * (uint32 *)pointer_1;
        vector_2.m128_f32[0] = vector_2.m128_f32[0] - *(pointer_1 - 6);
        amount_1 = *(pointer_1 - 1) - *(pointer_1 - 7);
        vector_3 = vector_1;
        if ((float)((float)(amount_1 * amount_1) + (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0])) > 0.0099999998) {
            vector_3 = vector_2;
            vector_3.m128_f32[0] = AS(
                float, atan2_approx(AS(vec_f4, *(double *)vector_2.m128_u64), AS(vec_f4, AS_DOUBLE((uint64) * ((uint32 *)pointer_1 - 1)))));
        }
        amount_2 = 0.0;
        if (i != 1) {
            vector_4 = vector_3;
            vector_4.m128_f32[0] = vector_3.m128_f32[0] - vector_1.m128_f32[0];
            if ((float)(vector_3.m128_f32[0] - vector_1.m128_f32[0]) <= 3.1415927) {
                vector_5 = vector_4;
                vector_5.m128_f32[0] = vector_4.m128_f32[0] + 6.2831855;
                LOW32(amount_3) = v_blendvps(vector_4, vector_5, v_cmpltss(vector_4, (Vec128)0xC0490FDB)).m128_u32[0];
            } else {
                amount_3 = vector_4.m128_f32[0] + -6.2831855;
            }
            amount_2 = amount_3 + vector_19.m256_f32[i + 6];
        }
        vector_19.m256_f32[i + 7] = amount_2;
        pointer_1 += 6;
        vector_1 = vector_3;
    }
    value_30 = arg_3;
    vector_16 = AS(Vec128, 0u);
    pointer_2 = (float *)(arg_1 + 164);
    value_1 = 6;
    value_2 = 0xFFFFFFFFLL;
    value_3 = -1;
    while (value_1 < arg_2 - 6LL) {
        amount_4 = *pointer_2;
        if (value_3 < 0 && amount_4 > 180.0)
            return 0;
        if (amount_4 >= -8.0 &&
            (vector_6 = (Vec128)LOW32(buffer_1[value_1]), value_4 = value_2,
             vector_6.m128_f32[0] = vector_6.m128_f32[0] - vector_19.m256_f32[value_1 + 2], vector_18 = vector_6,
             absolute_float_2 = absolute_float_198274(vector_6.m128_f32[0]), value_2 = value_4, absolute_float_2 >= 0.61000001)) {
            absolute_float_5 = absolute_float_2;
            vector_8 = vector_16;
            if (value_3 < 0)
                value_3 = value_1;
            vector_8.m128_f32[0] = absolute_float_198274(vector_16.m128_f32[0]);
            value_6 = value_1;
            value_5 = value_3;
            vector_7 = v_blendvps(vector_16, vector_18, v_cmpltss(vector_8, (Vec128)LOW32(absolute_float_5)));
        } else {
            vector_7 = AS(Vec128, 0u);
            if (value_3 >= 0) {
                value_7 = (int)value_2;
                value_5 = -1;
                value_6 = -1;
                if (*(float *)(arg_1 + 24LL * (int)value_2 + 20) >= 9.0)
                    goto LABEL_26;
            } else {
                value_5 = -1;
                value_6 = -1;
            }
        }
        ++value_1;
        pointer_2 += 6;
        value_2 = value_6;
        value_3 = value_5;
        vector_16 = vector_7;
    }
    value_8 = 0;
    if (value_3 < 0)
        return value_8;
    value_7 = (int)value_2;
    if (*(float *)(arg_1 + 24LL * (int)value_2 + 20) < 9.0)
        return value_8;
LABEL_26:
    value_32 = value_7;
    pointer_3 = &buffer_1[value_3];
    value_33 = (uint32)value_3;
    value_9 = -1;
    value_10 = value_3;
    value_29 = 0;
    while ((int)value_2 >= value_10) {
        value_11 = value_2;
        absolute_float_6 = absolute_float_198274(*pointer_3 - *(pointer_3 - 11));
        absolute_float_3 = absolute_float_198274(vector_16.m128_f32[0]) + -0.052000001;
        value_12 = value_9;
        value_13 = value_29;
        value_2 = value_11;
        if (value_9 < 0)
            value_12 = value_10;
        if (absolute_float_6 >= absolute_float_3) {
            value_13 = value_10;
            value_9 = value_12;
        }
        ++pointer_3;
        ++value_10;
        value_29 = value_13;
    }
    value_14 = value_2 - value_3;
    if ((int)value_2 - value_3 <= 21)
        value_15 = (value_29 + value_9) / 2;
    else
        value_15 = value_3 + 6;
    value_16 = value_2 + 1;
    value_17 = value_30;
    amount_5 = buffer_1[value_32];
    if ((int)value_2 + 1 >= LOW32(vector_19.m256_f32[0]) - 1)
        value_16 = LOW32(vector_19.m256_f32[0]) - 1;
    value_18 = value_2 + 6;
    amount_6 = vector_19.m256_f32[value_33 + 2];
    if (value_18 >= LOW32(vector_19.m256_f32[0]) - 1)
        value_18 = LOW32(vector_19.m256_f32[0]) - 1;
    for (j = 0; j != 2; ++j) {
        value_19 = value_16;
        value_20 = value_18;
        if (!j) {
            value_19 = value_15 - 6;
            value_20 = value_15 - 1;
        }
        value_21 = 24LL * value_19;
        vector_9 = v_subps((Vec128) * (uint64 *)(arg_1 + 24LL * value_20), (Vec128)AT(uint64, arg_1, value_21));
        vector_10.m128_i32[0] =
            sqrtf((float)(vector_9.m128_f32[0] * vector_9.m128_f32[0]) + AS_FLOAT(v_mulps(vector_9, vector_9).m128_i32[1]));
        vector_10.m128_i32[1] = vector_10.m128_i32[0];
        vector_10.m128_i32[2] = vector_10.m128_i32[0];
        vector_10.m128_i32[3] = vector_10.m128_i32[0];
        LOW8(value_21) = vector_10.m128_f32[0] > 0.0099999998;
        *(&value_34 + j) =
            v_psrad(v_pslld(v_pbroadcastb((Vec128)(uint32)value_21), 31), 31).m128i_u64[0] & v_divps(vector_9, vector_10).m128_u64[0];
    }
    amount_7 = amount_5 - amount_6;
    vector_11 = (Vec128)value_34;
    amount_8 = *((float *)&value_34 + 1);
    value_28 = value_15 - 6;
    value_22 = 24LL * value_15;
    value_23 = *(uint32 *)(arg_1 + value_22 + 8);
    vector_12 = (Vec128)AT(uint64, arg_1, value_22);
    *(Vec128 *)vector_13.m256_f32 = vector_12;
    *(uint64 *)&vector_13.m256_f32[4] = 0;
    *(uint64 *)&vector_13.m256_f32[6] = 0;
    amount_9 = *(float *)(arg_1 + value_22 + 20);
    value_24 = amount_7 <= 0.0 ? -1 : 1;
    vector_17 = (Vec128)value_34;
    amount_15 = *((float *)&value_34 + 1);
    if (value_14 <= 21) {
        value_26 = value_14;
        *(uint128 *)vector_19.m256_f32 = AT(uint64, arg_1, value_22);
        *(uint128 *)&vector_19.m256_f32[4] = *(uint128 *)&vector_13.m256_f32[4];
        value_31 = value_23;
        absolute_float_4 = absolute_float_198274(amount_7);
        value_23 = value_31;
        vector_13 = vector_19;
        vector_12 = *(Vec128 *)vector_19.m256_f32;
        amount_8 = amount_15;
        vector_11 = vector_17;
        value_14 = value_26;
        value_25 = absolute_float_4 >= 2.618;
    } else {
        value_25 = 0;
    }
    LOW32(wide_1) = vector_12.m128_i32[0];
    DWORD1(wide_1) = vector_12.m128_i32[0];
    HIGH32(wide_1) = vector_12.m128_i32[0];
    DWORD2(wide_1) = value_23;
    *(uint128 *)vector_14.m256_f32 = wide_1;
    *(Vec128 *)&vector_14.m256_f32[4] = v_shufps(v_shufps(vector_12, vector_11, 1), vector_11, 216);
    vector_15.m256_f32[0] = amount_9;
    vector_15.m256_f32[1] = amount_9;
    vector_15.m256_f32[2] = amount_9;
    vector_15.m256_f32[3] = amount_9;
    vector_15.m256_f32[4] = amount_9;
    vector_15.m256_f32[5] = amount_9;
    vector_15.m256_f32[6] = amount_9;
    vector_15.m256_f32[7] = amount_9;
    AT(uint8, value_17, 34) = *(float *)(arg_1 + 24 * value_33 + 20) <= -6.0;
    *(Vec256 *)value_17 = v256_blendps(v256_blendps(vector_14, vector_15, 128), vector_13, 3);
    AT(uint8, value_17, 32) = value_24;
    AT(uint8, value_17, 33) = value_25;
    AT(uint8, value_17, 35) = 0;
    value_8 = 1;
    if (value_14 <= 21) {
        amount_17 = amount_18;
        vector_19.m256_f32[0] = amount_19;
        amount_16 = (float)(vector_11.m128_f32[0] * amount_19) - (float)(amount_8 * amount_18);
        if (absolute_float_198274(amount_16) > 0.34200001) {
            value_27 = 24LL * value_28;
            amount_10 = *(float *)(arg_1 + value_27 + 4);
            amount_11 = AT(float, arg_1, value_27);
            amount_12 =
                (float)((float)((float)(*(float *)(arg_1 + 24LL * value_16) - amount_11) * vector_19.m256_f32[0]) +
                        (float)((float)(*(float *)(arg_1 + 24LL * value_16 + 4) - amount_10) * AS_FLOAT(LOW32(amount_17) ^ 0x80000000))) /
                amount_16;
            amount_13 = (float)(amount_12 * vector_17.m128_f32[0]) + amount_11;
            amount_14 = (float)(amount_12 * amount_15) + amount_10;
            if ((float)((float)((float)(amount_13 - AT(float, arg_1, value_22)) * (float)(amount_13 - AT(float, arg_1, value_22))) +
                        (float)((float)(amount_14 - *(float *)(arg_1 + value_22 + 4)) *
                                (float)(amount_14 - *(float *)(arg_1 + value_22 + 4)))) < 625.0) {
                AT(float, value_17, 12) = amount_13;
                AT(float, value_17, 16) = amount_14;
            }
        }
    }
    return value_8;
}

// Selects and orders the route markers to draw, at most a fixed count.
int64 build_route_marker_list(uint128 *pointer_1, int arg_1, int64 arg_2, int arg_3, float amount_1, float amount_2) {
    int64 value_1, value_2, value_4, value_5, value_6, i, value_8, value_9, value_10, value_11, value_13, value_14;
    int value_3, value_7, value_12, value_15;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int128 wide_1;
    float *pointer_2;
    Vec256 *pointer_3;
    float *pointer_4;
    int value_16; // rsi^4
    bool value_17;
    int64 value_18;
    Vec256 *pointer_5;
    int64 value_19;
    float amount_17;
    float amount_18;
    int64 value_20;
    int64 value_21;
    int128 wide_2;
    Vec256 buffer_1[24];
    int64 value_22;
    int64 value_23;
    int64 value_24;
    int64 value_25;
    float amount_19;
    float amount_20;
    int64 value_26;
    float *pointer_6;
    uint128 *pointer_7;
    float amount_21;

    amount_20 = amount_2;
    amount_21 = amount_1;
    value_1 = arg_3;
    value_2 = 0;
    value_3 = 0;
    value_4 = arg_1 & (uint32) ~(arg_1 >> 31);
    *(float *)&value_26 = amount_1 + -0.050000001;
    amount_3 = amount_2 + 2.0;
    while (1) {
        value_5 = value_3;
        if (value_2 == value_4)
            break;
        amount_4 = 1000000000.0;
        amount_5 = 4.0;
        value_6 = 0;
        pointer_2 = (float *)&pointer_1[2 * value_2];
    LABEL_4:
        for (i = arg_2 + 24 * value_6; ++value_6 < value_1; i += 24) {
            amount_6 = *(float *)i;
            amount_7 = AT(float, i, 4);
            amount_8 = pointer_2[1];
            vector_1 = AS(Vec128, 0u);
            amount_9 = AT(float, i, 24) - *(float *)i;
            vector_2 = (Vec128)AT(uint32, i, 28);
            vector_2.m128_f32[0] = AT(float, i, 28) - amount_7;
            amount_10 = *pointer_2;
            amount_11 = (float)(amount_9 * amount_9) + (float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]);
            if (amount_11 > 0.0099999998) {
                vector_3 = vector_2;
                vector_3.m128_f32[0] =
                    (float)(amount_9 * (float)(amount_10 - amount_6)) + (float)(vector_2.m128_f32[0] * (float)(amount_8 - amount_7));
                vector_1 = vector_3;
                vector_1.m128_f32[0] = vector_3.m128_f32[0] / amount_11;
            }
            vector_4 = (Vec128)0x3F800000u;
            vector_4.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
            amount_12 = v_andnps(v_cmpltss(vector_1, (Vec128)0LL), vector_4).m128_f32[0];
            amount_13 = (float)((float)((float)((float)(amount_12 * amount_9) + amount_6) - amount_10) *
                                (float)((float)((float)(amount_12 * amount_9) + amount_6) - amount_10)) +
                        (float)((float)((float)((float)(amount_12 * vector_2.m128_f32[0]) + amount_7) - amount_8) *
                                (float)((float)((float)(amount_12 * vector_2.m128_f32[0]) + amount_7) - amount_8));
            if (amount_5 > amount_13) {
                amount_14 = (float)(amount_12 * (float)(AT(float, i, 32) - AT(float, i, 8))) + AT(float, i, 8);
                if ((float)((float)(amount_14 - pointer_2[2]) * (float)(amount_14 - pointer_2[2])) < 16.0) {
                    amount_5 = amount_13;
                    amount_4 = (float)((float)(AT(float, i, 44) - AT(float, i, 20)) * amount_12) + AT(float, i, 20);
                    goto LABEL_4;
                }
            }
        }
        if (amount_3 >= amount_4 && (amount_4 >= *(float *)&value_26 || amount_4 > -40.0 && pointer_2[7] > 0.039999999)) {
            wide_1 = *((uint128 *)pointer_2 + 1);
            value_7 = value_3 + 1;
            value_8 = 2LL * value_3;
            pointer_1[value_8] = *(uint128 *)pointer_2;
            pointer_1[value_8 + 1] = wide_1;
            *((float *)&pointer_1[value_8 + 1] + 2) = amount_4;
            value_3 = value_7;
        }
        ++value_2;
    }
    amount_15 = amount_21;
    value_9 = value_1 - 2;
    value_10 = 0;
    LOW32(value_11) = 0;
    pointer_7 = pointer_1;
    value_24 = arg_2;
    value_23 = arg_2 + 44;
    value_12 = 0;
LABEL_19:
    value_11 = (int)value_11;
    value_22 = value_10;
    value_25 = value_11;
    pointer_6 = (float *)&pointer_1[2 * value_10];
    pointer_3 = &buffer_1[(int)value_11];
    while (value_11 <= 23) {
        if (amount_20 >= amount_15) {
            if (value_10 >= value_5)
                goto LABEL_27;
        } else if (value_10 >= value_5 || amount_21 <= pointer_6[6]) {
            goto LABEL_42;
        }
        amount_16 = pointer_6[6];
        if ((float)(amount_15 + 2.0) > amount_16) {
            if (amount_16 >= (float)(amount_15 + -2.0)) {
                amount_15 = amount_16 + 4.0;
            } else if (amount_21 <= amount_16) {
                goto LABEL_39;
            }
            value_21 = (int)value_11;
            LOW32(value_11) = value_11 + 1;
            value_21 *= 32;
            wide_2 = *((uint128 *)pointer_6 + 1);
            *(uint128 *)((char *)buffer_1[0].m256_f32 + value_21) = *(uint128 *)pointer_6;
            *(uint128 *)((char *)&buffer_1[0].m256_f32[4] + value_21) = wide_2;
        LABEL_39:
            pointer_1 = pointer_7;
            ++value_10;
            goto LABEL_19;
        }
    LABEL_27:
        pointer_4 = (float *)(value_23 + 24LL * value_12);
        value_13 = value_12 - 1LL;
        value_14 = (int64)value_12 << 32;
        do {
            value_15 = value_12;
            value_16 = HIGH32(value_14);
            if (++value_13 >= value_9)
                break;
            value_17 = amount_15 <= *pointer_4;
            ++value_12;
            value_14 += 0x100000000LL;
            pointer_4 += 6;
        } while (!value_17);
        value_18 = value_16;
        amount_19 = amount_15;
        pointer_5 = &buffer_1[value_11];
        value_19 = 0;
        amount_17 = amount_15 - *(float *)(arg_2 + 24 * value_18 + 20);
        *(uint64 *)pointer_5->m256_f32 = 0;
        pointer_5->m256_f32[2] = 0.0;
        amount_18 = amount_17 * 0.5;
        *(uint64 *)&pointer_5->m256_f32[3] = *(uint64 *)(arg_2 + 24 * value_18 + 12);
        pointer_5->m256_f32[5] = 0.0;
        pointer_5->m256_f32[6] = amount_15;
        pointer_5->m256_f32[7] = 0.0;
        while (value_19 != 3) {
            pointer_3->m256_f32[value_19] = (float)(amount_18 * (float)(*(float *)(arg_2 + 24LL * value_15 + 4 * value_19 + 24) -
                                                                        *(float *)(arg_2 + 24LL * value_15 + 4 * value_19))) +
                                            *(float *)(arg_2 + 24LL * value_15 + 4 * value_19);
            ++value_19;
        }
        value_26 = value_11 + 1;
        value_20 = value_5;
        fit_marker_to_ground(pointer_5->m256_f32);
        value_5 = value_20;
        value_11 = value_26;
        arg_2 = value_24;
        value_10 = value_22;
        ++pointer_3;
        value_12 = value_15;
        amount_15 = amount_19 + 4.0;
    }
    LOW32(value_11) = 24;
    if (value_25 >= 25)
        LOW32(value_11) = value_25;
LABEL_42:
    memcpy(pointer_7, (char *)buffer_1, 32LL * (uint32)value_11);
    return (uint32)value_11;
}

// Sets a marker's height and slope from the ground below it.
void fit_marker_to_ground(float *pointer_1) {
    float amount_1, amount_2;
    int64 value_1;

    value_1 = 0;
    amount_2 = 1.0;
    amount_1 = 0.0;
    pointer_1[2] = probe_ground_height(pointer_1, &value_1) + 0.12;
    if (amount_2 > 0.69999999)
        amount_1 =
            (float)-(float)((float)(*(float *)&value_1 * pointer_1[3]) + (float)(*((float *)&value_1 + 1) * pointer_1[4])) / amount_2;
    pointer_1[5] = amount_1;
}

// Appends a colored arrow shape with alpha to the draw list.
void queue_route_arrow(int64 arg_1, int64 arg_2, float *pointer_1, float amount_1, float amount_2, float amount_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 current_route_arrow_buffer, value_2, value_3;
    uint64 value_1;
    Vec128 vector_2, vector_3;

    if (vector_1.m128_f32[0] > 0.02) {
        current_route_arrow_buffer = route_arrow_buffer;
        value_1 = *(uint32 *)route_arrow_buffer;
        if (value_1 <= 0x50) {
            *(uint32 *)route_arrow_buffer = value_1 + 1;
            value_2 = current_route_arrow_buffer + 112 * value_1 + 16;
            value_3 = 0;
            AT(uint128, value_2, 80) = 0u;
            AT(uint128, value_2, 96) = 0u;
            AT(uint128, value_2, 64) = 0u;
            AT(uint128, value_2, 80) = 0u;
            AT(uint128, value_2, 32) = 0u;
            AT(uint128, value_2, 48) = 0u;
            *(uint128 *)value_2 = 0u;
            AT(uint128, value_2, 16) = 0u;
            while (value_3 != 3) {
                *(uint32 *)(value_2 + 4 * value_3) = *(uint32 *)(arg_1 + 4 * value_3);
                *(uint32 *)(value_2 + 4 * value_3 + 16) = *(uint32 *)(arg_2 + 4 * value_3);
                *(float *)(value_2 + 4 * value_3++ + 48) = amount_3;
            }
            AT(float, value_2, 32) = amount_1;
            vector_2 = vector_1;
            vector_2.m128_f32[0] = vector_1.m128_f32[0] * 255.0;
            AT(float, value_2, 36) = amount_2;
            AT(uint32, value_2, 80) = 207306805;
            vector_3.m128_i32[0] = 1132396544;
            vector_3.m128_i32[1] = 1132396544;
            vector_3.m128_i32[2] = 1132396544;
            vector_3.m128_i32[3] = 1132396544;
            AT(uint64, value_2, 96) = 0xFFFFFFFF003FFFFFLL;
            AT(uint32, value_2, 84) = ((int64)v_blendvps(vector_2, vector_3, v_cmpltss((Vec128)0x3F800000u, vector_1)).m128_f32[0] << 24) |
                                      ((int64)pointer_1[2] << 16) | (int64)*pointer_1 | ((int64)pointer_1[1] << 8);
        }
    }
}

// Makes the new marker values current and resets the blend counters.
int64 reset_route_marker_blend(int64 arg_1) {
    int64 result;
    int128 wide_1;

    AT(uint32, arg_1, 32) = AT(uint32, arg_1, 68);
    result = 0x100000000LL;
    wide_1 = AT(uint128, arg_1, 52);
    *(uint128 *)arg_1 = AT(uint128, arg_1, 36);
    AT(uint128, arg_1, 16) = wide_1;
    AT(uint64, arg_1, 108) = 0x100000000LL;
    AT(uint8, arg_1, 116) = 0;
    return result;
}

// Checks two markers are of the same kind and within 15 units.
int64 are_route_markers_close(int64 arg_1, int64 arg_2) {
    int64 result;
    float amount_1;

    result = 0;
    if (AT(uint8, arg_1, 32) == AT(uint8, arg_2, 32)) {
        amount_1 = AT(float, arg_1, 4) - AT(float, arg_2, 4);
        return (float)((float)((float)(*(float *)arg_1 - *(float *)arg_2) * (float)(*(float *)arg_1 - *(float *)arg_2)) +
                       (float)(amount_1 * amount_1)) < 225.0;
    }
    return result;
}

// ============================================================================
//  Minimap
// ============================================================================

// Saves a float in an undo list and writes a new value.
int64 override_float_with_backup(float *pointer_1, float amount_1) {
    int64 result, current_burnout_float_backup, value_1;
    int value_2;

    result = (uint32)is_burnout_tuning_applied;
    if ((uint32)is_burnout_tuning_applied <= 0x1FFuLL) {
        current_burnout_float_backup = burnout_float_backup;
        result = (uint32)(is_burnout_tuning_applied + 1);
        value_1 = 16LL * (uint32)is_burnout_tuning_applied;
        AT(uint64, burnout_float_backup, value_1) = pointer_1;
        value_2 = *(uint32 *)pointer_1;
        is_burnout_tuning_applied = result;
        *(uint32 *)(current_burnout_float_backup + value_1 + 8) = value_2;
        *pointer_1 = amount_1;
    }
    return result;
}

// Probably: applies the distance override to each marked entry of a list.
int64 scale_all_entry_distances(int64 arg_1) {
    int64 result;

    while (*(uint64 *)arg_1 == GAME_A6CCDF0) {
        scale_entry_distances(arg_1 + 8, AT(uint32, arg_1, 40));
        arg_1 += 64;
    }
    return result;
}

// Probably: enlarges distance values of one entry, with factors by type hash.
void scale_entry_distances(int64 arg_1, int arg_2) {
    int value_1, value_3, value_7;
    int64 value_2, i, j, value_5, value_6;
    bool value_4;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    float *pointer_1;
    uint32 buffer_1[2];

    pointer_1 = *(float **)arg_1;
    value_6 = 0;
    amount_5 = 6.5;
    if (arg_2 != -1614518997) {
        switch (arg_2) {
        case 1834445965:
            return;
        case -585583374:
            value_1 = 1077936128;
            break;
        case -789613627:
            value_1 = 1040522936;
            break;
        default:
            value_1 = 1065353216;
            break;
        }
        amount_5 = *(float *)&value_1;
    }
    value_2 = AT(uint16, arg_1, 8);
    value_3 = 0;
    amount_3 = 0.0;
    value_5 = value_2;
    value_7 = value_2 - 1;
    while (value_3 != (uint32)value_5 && (uint32)is_valid_pointer(pointer_1)) {
        if (arg_2 == -789613627 || arg_2 == -407954900 || arg_2 == 1690827813 || (amount_4 = *pointer_1, amount_4 < 0.60000002))
            amount_4 = *pointer_1 / 6.5;
        if (value_3) {
            override_float_with_backup(pointer_1, amount_4);
            override_float_with_backup(pointer_1 + 1, 1.0 / (float)(amount_4 - amount_3));
        }
        if (amount_5 != 1.0) {
            for (i = 4; i != 7; ++i)
                override_float_with_backup(&pointer_1[i], amount_5 * pointer_1[i]);
        }
        value_4 = value_3 != 0 && value_3 == value_7;
        for (j = 4; j != 6; ++j) {
            amount_1 = maxf(pointer_1[j], *(float *)&buffer_1[j]);
            *(float *)&buffer_1[j] = amount_1;
            if (value_4 && (arg_2 == -407954900 || arg_2 == 1036484760 || arg_2 == 526652232)) {
                amount_2 = 0.0;
                if (arg_2 != -407954900) {
                    amount_2 = 16.5;
                    if ((float)(amount_1 * 3.0) < 16.5)
                        amount_2 = amount_1 * 3.0;
                }
                override_float_with_backup(&pointer_1[j], amount_2);
            }
        }
        ++value_3;
        pointer_1 += 8;
        amount_3 = amount_4;
    }
}

// Puts back the minimap values that were overridden.
int64 restore_minimap_values() {
    int64 result;
    float *current_minimap_overridden_object;

    current_minimap_overridden_object = (float *)minimap_overridden_object;
    if (minimap_overridden_object) {
        result = find_minimap_data();
        if (current_minimap_overridden_object == (float *)result) {
            if (*current_minimap_overridden_object == 0.001)
                *(uint32 *)current_minimap_overridden_object = world_map_int_319c50;
            if (*(float *)&world_map_int_319c64 != 0.0 && current_minimap_overridden_object[162] == *(float *)&world_map_int_319c68)
                *((uint32 *)current_minimap_overridden_object + 162) = world_map_int_319c64;
        }
    }
    minimap_overridden_object = 0;
    world_map_int_319c64 = 0;
    return result;
}

// Searches the game's display list for the minimap by its size. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
void find_minimap_hud_object(int64 row_alpha, int64 arg_1) {
    double amount_1;
    int64 text, text_2, text_3;
    int i, value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    text = arg_1 + 1408;
    text_2 = arg_1 + 1360;
    text_3 = arg_1 + 1312;
    for (i = 0; i != 16; ++i) {
        release_flash_value(text);
        release_flash_value(text_2);
        release_flash_value(text_3);
        if ((uint32)get_flash_child_at(row_alpha, 0x9200001018LL, i, text_3)) {
            get_flash_number_member(row_alpha, text_3, "numChildren");
            if (amount_1 == 4.0) {
                if ((uint32)get_flash_child_at(row_alpha, text_3, 3, text_2)) {
                    get_flash_number_member(row_alpha, text_2, "numChildren");
                    if (amount_1 >= 8.0) {
                        if ((uint32)get_flash_child_at(row_alpha, text_2, 1, text)) {
                            get_flash_number_member(row_alpha, text, "width");
                            get_flash_number_member(row_alpha, text, "height");
                            if (amount_1 == 604.0 && amount_1 == 336.0) {
                                value_1 = 336;
                                value_2 = 604;
                            LABEL_17:
                                AT(uint32, arg_1, 1492) = 1;
                                write_log_line("minimap: HUD path %d, %d x %d", i, value_2, value_1);
                                return;
                            }
                            if (amount_1 == 834.0 && amount_1 == 464.0) {
                                value_1 = 464;
                                value_2 = 834;
                                goto LABEL_17;
                            }
                        }
                    }
                }
            }
        }
    }
}

// Returns the game's minimap structure if its marker matches.
uint64 find_minimap_data(void) {
    uint64 game_global_pointer;

    game_global_pointer = read_game_global_pointer(GAME_B3AEF78);
    if (game_global_pointer >= GAME_B300000 && AT(uint32, game_global_pointer, 280) == -2050713477)
        return game_global_pointer + 536;
    else
        return 0;
}

// Changes minimap zoom values while wanted and restores them afterwards.
float *override_minimap_scale(float **pointer_1, int arg_1, float amount_1) {
    int64 current_minimap_overridden_object, value_1;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    float *minimap_data;
    int *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    float *current_minimap_original_value;
    float *pointer_6;
    float *result;

    minimap_data = (float *)find_minimap_data();
    current_minimap_overridden_object = minimap_overridden_object;
    if (arg_1 != 0 && minimap_data != 0 && minimap_overridden_object == 0) {
        if (fabs(*minimap_data + -65.0) >= 0.0099999998)
            goto LABEL_35;
        pointer_3 = pointer_1[8];
        if (fabs(*pointer_3 + -65.0) >= 0.0099999998)
            goto LABEL_35;
        minimap_overridden_object = (int64)minimap_data;
        world_map_int_319c50 = *(uint32 *)minimap_data;
        world_map_int_319c54 = *(uint32 *)pointer_3;
        amount_2 = minimap_data[162];
        if (amount_2 >= 0.5 && amount_2 <= 2.0) {
            world_map_int_319c64 = *((uint32 *)minimap_data + 162);
            *(float *)&world_map_int_319c68 = amount_2 * 0.16;
            minimap_data[162] = amount_2 * 0.16;
        }
        *minimap_data = 0.001;
        *pointer_3 = 0.001;
        current_minimap_overridden_object = minimap_overridden_object;
    }
    if (arg_1 == 0 || current_minimap_overridden_object == 0) {
        if (!arg_1) {
            if (*(float *)&world_map_int_319c6c != 0.0) {
                pointer_4 = pointer_1[11];
                if (*pointer_4 == *(float *)&minimap_override_scale)
                    *(uint32 *)pointer_4 = world_map_int_319c6c;
            }
            world_map_int_319c6c = 0;
            if (current_minimap_overridden_object) {
                pointer_5 = pointer_1[8];
                if (fabs(*pointer_5 + -0.001) < 0.001)
                    *(uint32 *)pointer_5 = world_map_int_319c54;
            }
            restore_minimap_values();
            if (world_map_int_319c74) {
                current_minimap_original_value = pointer_1[9];
                if (*current_minimap_original_value == 0.5)
                    *(uint32 *)current_minimap_original_value = minimap_original_value;
            }
            world_map_int_319c74 = 0;
        }
        goto LABEL_35;
    }
    pointer_2 = (int *)pointer_1[9];
    if (world_map_int_319c74)
        goto LABEL_4;
    if (*(float *)pointer_2 > 0.0 && *(float *)pointer_2 <= 1.0) {
        minimap_original_value = *pointer_2;
        world_map_int_319c74 = 1;
    LABEL_4:
        if (*(float *)pointer_2 == *(float *)&minimap_original_value)
            *pointer_2 = 1056964608;
    }
    amount_3 = *pointer_1[12];
    pointer_6 = pointer_1[11];
    amount_4 = *pointer_6;
    amount_5 = *(float *)&world_map_int_319c6c;
    if (*(float *)&world_map_int_319c6c == 0.0 && amount_4 == 46.25) {
        amount_5 = 46.25;
        world_map_int_319c6c = 1111031808;
    } else if (*(float *)&world_map_int_319c6c == 0.0) {
        goto LABEL_35;
    }
    if ((amount_4 == amount_5 || amount_4 == *(float *)&minimap_override_scale) && amount_3 > 0.050000001 && amount_3 < 40.0) {
        *(float *)&minimap_override_scale = 0.47 / amount_3;
        if (amount_4 != (float)(0.47 / amount_3))
            *pointer_6 = 0.47 / amount_3;
    }
LABEL_35:
    result = pointer_1[7];
    amount_6 = *result;
    amount_7 = *(float *)&world_map_long_319c5c;
    if (arg_1 && *(float *)&world_map_long_319c5c == 0.0 && *pointer_1[6] == 1.0 &&
        fabs((float)(-0.99023438 * amount_1) + amount_6) < 0.000099999997) {
        LOW32(value_1) = 1065189376;
        *((float *)&value_1 + 1) = *result;
        world_map_long_319c5c = value_1;
        amount_7 = 0.99023438;
    }
    if (arg_1 && amount_7 == 0.0 && amount_6 >= 0.80000001 && amount_6 <= 1.2 && *pointer_1[6] == 1.0) {
        amount_7 = amount_6;
        *(float *)&world_map_long_319c5c = amount_6;
    }
    if (amount_7 != 0.0 && (amount_6 == amount_7 || fabs(amount_6 - *((float *)&world_map_long_319c5c + 1)) < 0.001)) {
        amount_8 = amount_7 * amount_1;
        *((float *)&world_map_long_319c5c + 1) = amount_8;
        if (amount_6 != amount_8) {
            *result = amount_8;
            result = pointer_1[10];
            *(uint8 *)result = 1;
        }
    }
    if (!arg_1)
        world_map_long_319c5c = 0;
    return result;
}

// Adds or removes a sprite around the minimap and positions it.
int64 layer_minimap_mask(int64 row_alpha, Vec128 *pointer_1, int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 flash_number_member, value_1;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    uint32 value_2;
    int32 value_3;
    Vec128 vector_10;
    int8 *pointer_2;
    Vec128 *pointer_3;
    Vec128 *pointer_4;
    Vec128 buffer_1[3];
    uint8 buffer_2[48];

    pointer_2 = &pointer_1[106].m128_i8[8];
    if (!arg_1) {
        vector_8 = pointer_1[85];
        vector_9 = pointer_1[87];
        buffer_1[1] = pointer_1[86];
        buffer_1[2] = vector_9;
        buffer_1[0] = vector_8;
        set_flash_number(buffer_2, 3.0);
        if ((uint32)invoke_flash_method(row_alpha, (int64)&pointer_1[82], "addChildAt", buffer_1, 2u)) {
            value_2 = 1;
            invoke_flash_method(row_alpha, (int64)&pointer_1[82], "removeChild", pointer_2, 1u);
            pointer_1[113].m128_i32[2] = 0;
            return value_2;
        }
        return 0;
    }
    if (pointer_1[112].m128_i32[3] == 1)
        goto LABEL_3;
    pointer_4 = pointer_1 + 82;
    if (!is_flash_object_valid((int64)&pointer_1[82]))
        return 0;
    get_flash_number_member(row_alpha, (int64)&pointer_1[82], "numChildren");
    if (vector_1.m128d_f64[0] != 4.0)
        return 0;
    get_flash_number_member(row_alpha, (int64)&pointer_1[85], "scaleX");
    if (vector_1.m128d_f64[0] != 1.0)
        return 0;
    get_flash_number_member(row_alpha, (int64)&pointer_1[85], "scaleY");
    value_3 = pointer_1[113].m128_i32[3];
    if (value_3 == -1)
        return 0;
    if (value_3 != 1) {
        pointer_1[113].m128_i32[3] = -1;
        release_flash_value(pointer_2);
        value_2 = 0;
        if (!(uint8)game_214F9B0(row_alpha, pointer_2, "flash.display.Sprite", 0, 0, 0))
            return value_2;
        pointer_4 = pointer_1 + 82;
        pointer_1[113].m128_i32[3] = 1;
    }
    if (!is_flash_object_valid(pointer_2) || !(uint32)invoke_flash_method(row_alpha, pointer_4, "addChild", pointer_2, 1u))
        return 0;
    if (!(uint32)invoke_flash_method(row_alpha, pointer_2, "addChild", (int64)&pointer_1[85], 1u)) {
        invoke_flash_method(row_alpha, pointer_4, "removeChild", pointer_2, 1u);
        return 0;
    }
LABEL_3:
    get_flash_number_member(row_alpha, (int64)&pointer_1[85], "x");
    vector_10 = vector_1;
    flash_number_member = get_flash_number_member(row_alpha, (int64)&pointer_1[85], "y");
    vector_2.m128_i32[0] = 1065353216;
    vector_2.m128_i32[1] = 1065353216;
    vector_2.m128_i32[2] = 1065353216;
    vector_2.m128_i32[3] = 1065353216;
    LOW8(flash_number_member) = AS_DOUBLE(*(uint64 *)&vector_1.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL) < 39.99999809265137;
    value_1 = 0;
    vector_3.m128_i32[0] = 1101004800;
    vector_3.m128_i32[1] = 1101004800;
    vector_3.m128_i32[2] = 1101004800;
    vector_3.m128_i32[3] = 1101004800;
    vector_4 = v_cvtpd2ps((Vec128)v_unpcklpd(vector_1, vector_1));
    vector_5 = v_blendvps(vector_4, v_mulps(vector_4, vector_3), (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)flash_number_member), 31));
    pointer_1[113].m128_u64[0] = vector_5.m128_u64[0];
    vector_6 = (Vec128)AT(uint64, arg_1, 28);
    pointer_1[113].m128_f32[2] = AS_FLOAT(HIGH32(AT(uint64, arg_1, 28))) * AT(float, arg_1, 4);
    vector_7 = (Vec128)AT(uint64, arg_1, 20);
    pointer_3 = buffer_1;
    buffer_1[0] = v_movlhps(v_fmadd213ps(v_subps(vector_2, vector_6), vector_5, vector_7), vector_6);
    while (value_1 != 32) {
        set_flash_property(row_alpha, pointer_2, *(int64 *)((char *)&pointer_23fb00 + value_1), 5u, COERCE__INT64(pointer_3->m128_f32[0]));
        value_1 += 8;
        pointer_3 = (Vec128 *)((char *)pointer_3 + 4);
    }
    return 1;
}

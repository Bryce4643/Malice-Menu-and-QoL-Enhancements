// ============================================================================
//  Inventory
//  The player's and peds' inventories and the item data behind them.
//
//  In this file:
//    Inventories                                  6
//    Item Data                                    9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Inventories
// ============================================================================

// Returns a ped's inventory object.
int64 get_ped_weapon_inventory(int64 remote_player_record) {
    int64 entity, value_1, value_2, value_3;
    int is_valid;

    entity = get_entity_from_handle((uint64 *)remote_player_record);
    if (entity)
        value_1 = game_1EDFF60(AT(uint32, entity, 156));
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 24);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Probably: runs a game inventory call for one item hash.
int64 remove_or_query_inventory_item(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int64 arg_5) {
    int value_1;
    int64 value_2;

    if (arg_1) {
        value_1 = arg_4;
        LOW32(value_2) = 0;
        memset(&inventory_data_2ea960, 0, 0x88u);
        memset(inventory_data_2ea9f0, 0, 0x70u);
        inventory_query_result = 0;
        inventory_long_2ea988 = arg_5;
        inventory_int_2ea9c4 = arg_2;
        inventory_int_2ea9d0 = value_1;
        inventory_int_2ea9d4 = arg_3;
        inventory_int_2ea9d8 = -1591664384;
        game_401050(GAME_EAB6F10);
        game_3D14BF0(&inventory_query_result, arg_1 + 400, &inventory_data_2ea960, inventory_data_2ea9f0);
        game_401000(GAME_EAB6F10);
        if (inventory_query_result)
            return inventory_query_result != (*(uint64 *)GAME_DB96260);
    } else {
        LOW32(value_2) = 0;
    }
    return (uint32)value_2;
}

// Returns the player's validated inventory object.
int64 get_player_inventory(void) {
    int64 game_global_pointer, value_1, value_2, value_3;
    int is_valid;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (game_global_pointer)
        value_1 = game_1EDFF60(AT(uint32, game_global_pointer, 156));
    else
        value_1 = 0;
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 24);
    else
        value_2 = 0;
    is_valid = is_valid_pointer(value_2);
    value_3 = 0;
    if (is_valid)
        return value_2;
    return value_3;
}

// Returns how many of the parachute item the inventory holds.
int64 count_parachutes(int64 player_inventory) {
    if (player_inventory)
        return game_834A90(player_inventory + 400, 42421479);
    else
        return 0;
}

// Gives every table item matching a flag filter that the player lacks and counts them.
int64 give_filtered_table_items(int64 model_hash, int arg_1) {
    int64 value_1, value_4;
    uint8 value_2;
    uint32 value_3;

    value_1 = 0;
    value_4 = 0;
    while (value_1 != 3108) {
        value_2 = data_26f930[value_1 + 25];
        if (arg_1) {
            if ((value_2 & 2) == 0)
                goto LABEL_9;
        } else if ((value_2 & 0xE) != 8) {
            goto LABEL_9;
        }
        value_3 = *(uint32 *)&data_26f930[value_1];
        if ((uint32)is_entity_query_true((int128 *)model_hash, value_3)) {
            fill_inventory_item_count((int128 *)model_hash, value_3);
            value_4 = (uint32)(value_4 + 1);
        }
    LABEL_9:
        value_1 += 28;
    }
    return value_4;
}

// Looks up an item in the inventory and sets its count.
int64 fill_inventory_item_count(int128 *pointer_1, uint32 arg_1) {
    int64 result;
    int128 wide_1, wide_2;
    uint32 value_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 buffer_1[9];

    value_1 = 0;
    wide_1 = *pointer_1;
    pointer_3 = (uint32 *)arg_1;
    wide_2 = 0u;
    memset(buffer_1, 0, 32);
    call_native_guarded(NATIVE_GET_PED_AMMO_TYPE_FROM_WEAPON, &wide_1, 3u, buffer_1);
    pointer_2 = (uint32 *)buffer_1[0];
    pointer_3 = &value_1;
    *(uint64 *)&wide_2 = arg_1;
    call_native_guarded(NATIVE_GET_MAX_AMMO, &wide_1, 4u, buffer_1);
    result = value_1;
    if (pointer_2 != 0 && (int)value_1 > 0) {
        pointer_3 = pointer_2;
        wide_2 = value_1;
        return call_native_guarded(NATIVE_SET_PED_AMMO_BY_TYPE, &wide_1, 5u, buffer_1);
    }
    return result;
}

// ============================================================================
//  Item Data
// ============================================================================

// Moves an inventory item to a location through a transaction.
int64 move_item_to_slot(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    char value_1;
    int64 inventory_validate_item_list, inventory_create_item_collection;
    uint64 inventory_create_item_collection_2;
    int inventory_apply_item_collection, value_2;

    memset((Vec256 *)&item_move_first_struct, 0, 0x30u);
    memset((Vec256 *)&item_move_second_struct, 0, 0x28u);
    split_item_guid(arg_1, inventory_data_2eb584);
    inventory_int_2eb5a8 = arg_4;
    value_2 = arg_4;
    inventory_int_2eb5ac = AT(uint32, arg_1, 84);
    inventory_int_2eb5b0 = arg_3;
    inventory_int_2eb5b4 = AT(uint32, arg_1, 92);
    *(float *)&inventory_int_2eb5bc = (float)((float)AT(uint8, arg_1, 100) + 0.5) / 255.0;
    value_1 = AT(uint8, arg_1, 101);
    inventory_byte_2eb5c4 = value_1 & 1;
    inventory_byte_2eb5c5 = (value_1 & 2) != 0;
    item_move_first_struct = (int64)&inventory_data_272ff0;
    inventory_int_2eb578 = 94815133;
    inventory_long_2eb598 = (int64)&item_move_second_struct;
    inventory_byte_2eb5c6 = (value_1 & 4) != 0;
    item_move_second_struct = (int64)&inventory_data_272fd0;
    memset((Vec256 *)&weapon_item_info, 0, 0x30u);
    long_2eb5d0 = 0x100000001LL;
    int_2eb5d8 = 8;
    long_2eb5f0 = (int64)&item_move_first_struct;
    inventory_validate_item_list =
        (uint32)call_native_with_arguments(NATIVE_INVENTORY_VALIDATE_ITEM_LIST, 3u, (uint32)arg_2, &weapon_item_info, 0, 0);
    if (inventory_validate_item_list) {
        LOW32(inventory_create_item_collection) = -1;
    } else {
        inventory_create_item_collection_2 =
            call_native_with_arguments(NATIVE_INVENTORY_CREATE_ITEM_COLLECTION_BY_SLOT, 3u, (uint32)arg_2, 94815133, -1, 0);
        inventory_create_item_collection = inventory_create_item_collection_2;
        if (inventory_create_item_collection_2 <= 0xE) {
            if (call_native_with_arguments(NATIVE_INVENTORY_COMPARE_GUIDS, 3u, inventory_create_item_collection_2, &item_move_first_struct,
                                           0, 0) < 0) {
                call_native_with_arguments(NATIVE_INVENTORY_DESTROY_ITEM_COLLECTION, 3u, inventory_create_item_collection, 0, 0, 0);
            } else {
                inventory_apply_item_collection =
                    call_native_with_arguments(NATIVE_INVENTORY_APPLY_ITEM_COLLECTION, 3u, inventory_create_item_collection, 0, 0, 0);
                if (inventory_apply_item_collection && (*(uint64 *)GAME_DB96260) != inventory_apply_item_collection)
                    return 1;
            }
        }
    }
    write_log_line("weap set loc %x -> %x at %d refused (check %x, slot %d)", arg_1, arg_3, value_2, inventory_validate_item_list,
                   inventory_create_item_collection);
    return 0;
}

// Returns the hash from an item's definition pointer.
int64 get_item_hash(int64 arg_1) {
    int64 value_1;

    value_1 = AT(uint64, arg_1, 56);
    if ((uint32)is_valid_pointer(value_1))
        return AT(uint32, value_1, 8);
    else
        return 0;
}

// Calls an inventory native for an item id.
int64 query_item_by_guid(int128 *pointer_1, int64 arg_1) {
    int128 wide_1;
    int64 value_1;
    uint32 *pointer_2;
    uint8 buffer_1[48];

    split_item_guid(arg_1, inventory_data_2eb560);
    wide_1 = *pointer_1;
    pointer_2 = inventory_data_2eb560;
    value_1 = 999229322;
    return call_native_guarded(NATIVE_REMOVE_WEAPON_FROM_PED_BY_GUID, &wide_1, 4u, buffer_1);
}

// Splits two 64-bit values into four 32-bit id parts.
uint64 split_item_guid(int64 arg_1, uint32 *pointer_1) {
    int64 value_1;
    uint64 value_2, result;

    value_1 = AT(uint64, arg_1, 32);
    value_2 = AT(uint64, arg_1, 40);
    *pointer_1 = HIGH32(value_1);
    pointer_1[1] = value_1;
    result = HIGH32(value_2);
    pointer_1[2] = HIGH32(value_2);
    pointer_1[3] = value_2;
    return result;
}

// Finds the game object for a table item and checks its hash.
int64 get_item_data_object(int arg_1) {
    int64 value_1, value_2, i, value_4, value_5, value_6, result;
    int value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    for (i = 8; i != 3116; i += 28) {
        if (*(uint32 *)((char *)&data_26f930 + i - 8) == arg_1)
            value_3 = *(uint32 *)((char *)&data_26f930 + i);
    }
    if (value_3)
        value_4 = game_1ED7BE0(arg_1, value_2, value_1);
    else
        value_4 = 0;
    if ((uint32)is_valid_pointer(value_4))
        value_5 = AT(uint64, value_4, 40);
    else
        value_5 = 0;
    if ((uint32)is_valid_pointer(value_5))
        value_6 = AT(uint64, value_5, 16);
    else
        value_6 = 0;
    if (!(uint32)is_valid_pointer(value_6))
        return 0;
    result = 0;
    if (AT(uint32, value_6, 8) == value_3)
        return value_5;
    return result;
}

// Probably: collects up to eight component values from an item's data.
int64 read_item_component_values(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, value_3, value_5, i, value_6, value_7, value_8, value_10, value_11, k, value_13, value_14, value_16;
    int64 value_17, value_18, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_28;
    uint16 value_4, value_9, value_12;
    int j, value_19, is_valid, is_valid_2, value_27, value_29;
    uint64 m;
    uint32 value_15;
    int64 *pointer_1;
    uint8 *pointer_2;
    char *text_1;

    value_1 = AT(uint64, arg_1, 112);
    if ((uint32)is_valid_pointer(value_1))
        value_2 = AT(uint64, value_1, 16);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2) && *(uint64 *)value_2 == GAME_A518270)
        value_3 = AT(uint64, value_2, 32);
    else
        value_3 = 0;
    value_26 = value_3;
    value_24 = 0;
    if ((uint32)is_valid_pointer(value_3)) {
        value_4 = AT(uint16, value_2, 40);
        if (value_4 >= 8u)
            value_4 = 8;
        value_23 = value_4;
    } else {
        value_23 = 0;
    }
    value_5 = value_3;
    for (i = 0; i != value_23; i = value_10 + 1) {
        value_6 = *(uint64 *)(value_5 + 8 * i);
        value_28 = i;
        is_valid_2 = is_valid_pointer(value_6);
        if (is_valid_2) {
            value_7 = AT(uint64, value_6, 48);
            value_8 = value_6;
        } else {
            value_8 = value_6;
            value_7 = 0;
        }
        value_21 = value_7;
        if ((uint32)is_valid_pointer(value_7)) {
            value_9 = AT(uint16, value_8, 56);
            if (value_9 >= 8u)
                value_9 = 8;
            value_27 = value_9;
        } else {
            value_27 = 0;
        }
        value_10 = value_28;
        for (j = -1; is_valid_2 && j < value_27; ++j) {
            value_22 = value_8 + 8;
            value_25 = 1;
            value_29 = j;
            if (j >= 0) {
                value_11 = 24LL * (uint32)j;
                value_22 = *(uint64 *)(value_21 + value_11 + 8);
                if ((uint32)is_valid_pointer(value_22)) {
                    value_12 = *(uint16 *)(value_21 + value_11 + 16);
                    if (value_12 >= 8u)
                        value_12 = 8;
                    value_25 = value_12;
                } else {
                    value_25 = 0;
                }
                value_5 = value_26;
                value_10 = value_28;
                j = value_29;
            }
            for (k = 0; k != value_25; k = value_20 + 1) {
                value_20 = k;
                pointer_1 = *(int64 **)(value_22 + 8 * k);
                is_valid = is_valid_pointer(pointer_1);
                for (m = 0; is_valid && m < 3; ++m) {
                    value_13 = *pointer_1;
                    pointer_2 = (char *)&inventory_data_279ad0 + 9 * m;
                    value_14 = inventory_data_222640[m];
                    value_15 = value_24;
                    while (value_13 == value_14) {
                        if (!*pointer_2) {
                            value_24 = value_15;
                            break;
                        }
                        value_16 = (uint8)pointer_2[1];
                        text_1 = (char *)pointer_1 + (uint8)*pointer_2;
                        value_17 = 0;
                        value_18 = arg_2 + 4LL * (int)value_15;
                        while (value_16 != value_17) {
                            if (arg_3 == 1 && (int)value_15 + value_17 <= 63) {
                                *(uint32 *)(value_18 + 4 * value_17) = *(uint32 *)&text_1[4 * value_17];
                            } else if (arg_3 >= 2) {
                                value_19 = 0;
                                if (arg_3 != 2)
                                    value_19 = *(uint32 *)(value_18 + 4 * value_17);
                                *(uint32 *)&text_1[4 * value_17] = value_19;
                            }
                            ++value_17;
                        }
                        value_15 += value_17;
                        pointer_2 += 2;
                    }
                }
                value_5 = value_26;
                value_10 = value_28;
                j = value_29;
            }
        }
    }
    return value_24;
}

// Looks up an item info record by hash in a game table.
int64 find_item_info_by_hash(uint32 arg_1) {
    int64 value_1, value_2, value_3, value_5, value_6, is_valid, value_8, value_9, result, value_10;
    int value_4;
    uint32 value_7;

    value_1 = (*(uint64 *)GAME_C986260);
    if ((uint32)is_valid_pointer((*(uint64 *)GAME_C986260)))
        value_2 = AT(uint64, value_1, 8);
    else
        value_2 = 0;
    if ((uint32)is_valid_pointer(value_2)) {
        value_3 = 256;
        value_4 = AT(uint32, value_1, 4) & ~(AT(int, value_1, 4) >> 31);
        if (value_4 < 256)
            value_3 = (uint32)value_4;
    } else {
        value_3 = 0;
    }
    if (!arg_1)
        return 0;
    value_5 = 0;
    value_10 = value_2;
LABEL_11:
    if (value_5 == value_3)
        return 0;
    value_6 = *(uint64 *)(value_2 + 8 * value_5);
    is_valid = (uint32)is_valid_pointer(value_6) ? AT(uint64, value_6, 24) : 0LL;
    if ((uint32)is_valid_pointer(is_valid) && (value_7 = AT(uint32, value_6, 32)) != 0)
        value_8 = *(uint64 *)(is_valid + 8 * (arg_1 % value_7));
    else
        value_8 = 0;
    while (1) {
        if (!(uint32)is_valid_pointer(value_8)) {
            value_2 = value_10;
            ++value_5;
            goto LABEL_11;
        }
        if (*(uint32 *)value_8 == arg_1)
            break;
        value_8 = AT(uint64, value_8, 16);
    }
    value_9 = AT(uint64, value_8, 8);
    if (!(uint32)is_valid_pointer(value_9))
        return 0;
    result = 0;
    if (AT(uint32, value_9, 8) == arg_1)
        return value_9;
    return result;
}

// Maps a list of hashes to a category number from 0 to 5.
int64 get_hash_category(int arg_1) {
    int64 result;

    if (arg_1 == -1731655571)
        return 5;
    result = 1;
    if (arg_1 == 1400368070)
        return result;
    if (arg_1 == -1489326316)
        return 5;
    if (arg_1 != -1451517912 && arg_1 != -1359699246) {
        switch (arg_1) {
        case -1076836924:
            return 3;
        case -405039985:
            return result;
        case 138299044:
            return 4;
        }
        if (arg_1 != 208559540 && arg_1 != 462552059) {
            if (arg_1 == -1529665124)
                return 2;
            return 0;
        }
    }
    return result;
}

// Probably: finds a definition by hash and returns 1 or -1 by its type.
int64 get_definition_direction(uint32 arg_1) {
    int64 game_global_pointer, game_global_pointer_2, value_1, result, value_5;
    int value_2, value_3, value_4;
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
    result = 0;
    value_3 = 0;
    while (value_3 <= value_2) {
        value_4 = (value_3 + value_2) >> 1;
        value_5 = 104LL * value_4;
        value_6 = *(uint32 *)(value_1 + value_5 + 16);
        if (value_6 == arg_1)
            return *(uint32 *)(value_1 + value_5 + 24) != 26423971 && *(uint32 *)(value_1 + value_5 + 24) != 2085633299 ? -1 : 1;
        if (value_6 > arg_1)
            value_2 = value_4 - 1;
        else
            value_3 = value_4 + 1;
    }
    return result;
}

// ============================================================================
//  Weapons
//  Weapons and their numbers.
//
//  In this file:
//    Weapons                                      50
// ============================================================================

#include "functions.h"

// ============================================================================
//  Weapons
// ============================================================================

// Probably: false if a name matches one of 14 entries.
bool is_name_not_listed(int64 arg_1) {
    int64 value_1;
    int strcmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strcmp_2 = strcmp();
        if (!strcmp_2)
            break;
        value_2 = value_1 == 104;
        value_1 += 8;
    } while (!value_2);
    return strcmp_2 == 0;
}

// Starts the thread that serves added wheel weapons.
int64 start_weapon_wheel_thread(void) {
    int64 result;

    result = forward_two_argument_call(run_weapon_wheel_thread, 0);
    weapons_byte_373000 = result;
    return result;
}

// Gives a weapon to a person.
int64 PC_CALL giveWeapon(int64 arg_1, int64 arg_2) {
    return give_weapon_to_person(*(uint64 *)arg_1, AT(uint64, arg_1, 8), arg_2);
}

// Gives an item to the player's inventory. Careful: this C does not know where the original gets rdx from; the
// ELF uses the exact code.
int64 PC_CALL giveItem(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_6, value_7, value_10, value_11, value_12, value_13, value_14, value_15;
    uint32 value_3, value_4, value_5, value_8;
    int128 player_person_handle, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    int128 wide_14;
    int64 value_9;
    int person_item_count;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_11 = 0;
    value_1 = *(uint64 *)arg_1;
    value_2 = AT(uint64, arg_1, 8);
    *(uint64 *)&wide_4 = *(uint64 *)arg_1;
    *((uint64 *)&wide_4 + 1) = value_2;
    value_3 = 0;
    if (!(uint32)arg_2)
        return value_3;
    value_4 = arg_3;
    if ((uint32)(arg_3 - 0x10000) < 0xFFFF0001)
        return value_3;
    value_5 = arg_2;
    if (!(uint8)is_on_script_thread())
        return value_3;
    *(uint64 *)&player_person_handle = value_1;
    *((uint64 *)&player_person_handle + 1) = value_2;
    if (!(uint8)check_entity_exists(player_person_handle))
        return value_3;
    value_12 = value_1;
    *(uint64 *)&wide_2 = value_2;
    value_14 = value_5;
    *((uint64 *)&wide_2 + 1) = value_5;
    wide_3 = 0;
    value_13 = 0;
    value_15 = *(uint8 *)call_game_native(0x770BD74372134FD0LL, &value_12, 5);
    *(uint64 *)&wide_1 = value_1;
    *((uint64 *)&wide_1 + 1) = value_2;
    person_item_count = get_person_item_count(wide_1, value_5);
    value_12 = value_14;
    *(uint64 *)&wide_2 = 0;
    if (!*(uint8 *)call_game_native(0xA30CCB4C6C838EE9LL, &value_12, 1)) {
        value_10 = value_15;
        value_12 = value_14;
        wide_2 = 0;
        if (*(uint8 *)call_game_native(0x77CCC02E92A2AE4ELL, &value_12, 2)) {
            if (get_player_person_handle() == value_1 && value_11 == value_2) {
                if (!(uint32)describe_inventory_item(value_5, value_4, &value_12) &&
                    !(uint32)give_item_and_report(value_5, 3163816904LL, &value_12)) {
                    value_9 = value_10 != 0;
                    value_8 = value_5;
                    return (uint8)wait_for_item_arrival(&wide_4, value_8, value_9, person_item_count);
                }
                value_3 = 0;
                if (weapons_int_372dd4 == value_5)
                    return value_3;
                weapons_int_372dd4 = value_5;
                text_1 = aTheGameTurnedI;
            } else {
                value_3 = 0;
                if (weapons_int_372dd4 == value_5)
                    return value_3;
                weapons_int_372dd4 = value_5;
                text_1 = aOnlyThePlayerS;
            }
        } else {
            value_3 = 0;
            if (weapons_int_372dd4 == value_5)
                return value_3;
            weapons_int_372dd4 = value_5;
            text_1 = aTheGameHasNoIt;
        }
    LABEL_23:
        value_3 = 0;
        write_log_line_cc1cc(aS0x08xS, aGiveitem, value_5, text_1);
        return value_3;
    }
    value_6 = value_15;
    if (!(uint8)add_item_through_natives(&wide_4, value_5, value_4, value_15 != 0)) {
        value_3 = 0;
        if (weapons_int_372dd4 == value_5)
            return value_3;
        weapons_int_372dd4 = value_5;
        text_1 = aTheGameTurnedI_0;
        goto LABEL_23;
    }
    value_7 = value_6;
    value_3 = 0;
    if (!value_7) {
        value_8 = value_5;
        LOW32(value_9) = 0;
        return (uint8)wait_for_item_arrival(&wide_4, value_8, value_9, person_item_count);
    }
    return value_3;
}

// Returns how many of an item a person has.
int64 PC_CALL itemCount(int64 arg_1, int64 arg_2) {
    return get_person_item_count(*(uint128 *)arg_1, arg_2);
}

// Changes a weapon statistic.
int64 PC_CALL weaponStatSet(int64 arg_1, int64 arg_2, double amount_1) {
    uint32 value_1, value_2, weapon_stat_index;

    value_1 = 0;
    if (*(float *)&amount_1 >= 0.0 && *(float *)&int_16c9f0 >= *(float *)&amount_1) {
        value_2 = arg_1;
        weapon_stat_index = find_weapon_stat_index(arg_2);
        if (weapon_stat_index)
            return (uint32)write_weapon_stat(0x5643484F4F4BLL, value_2, weapon_stat_index,
                                             mm_cvtsi128_si32(mm_cvtsi32_si128(LOW32(amount_1)))) == 0;
    }
    return value_1;
}

// Returns a person's ammunition.
int64 PC_CALL pedAmmo(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_5;
    uint32 value_3;
    int value_4, handle_pair, game_statistic_value;
    int128 player_person_handle, player_person_handle_2, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint128 *pointer_1;
    uint128 buffer_1[9];

    value_1 = *(uint64 *)arg_1;
    value_2 = AT(uint64, arg_1, 8);
    *(uint64 *)&player_person_handle_2 = *(uint64 *)arg_1;
    *((uint64 *)&player_person_handle_2 + 1) = value_2;
    value_3 = -1;
    if ((int)arg_3 >= 0) {
        value_4 = arg_3;
        pointer_1 = (uint128 *)arg_2;
        if (arg_2 || !(uint32)arg_3) {
            if ((uint8)is_on_script_thread()) {
                *(uint64 *)&player_person_handle = value_1;
                *((uint64 *)&player_person_handle + 1) = value_2;
                if ((uint8)check_entity_exists(player_person_handle)) {
                    handle_pair = resolve_handle_pair(&player_person_handle_2);
                    game_statistic_value = get_game_statistic_value(handle_pair, buffer_1);
                    value_3 = game_statistic_value;
                    if (game_statistic_value < value_4)
                        value_4 = game_statistic_value;
                    if (value_4 > 0) {
                        value_5 = 0;
                        do {
                            *pointer_1 = *(uint128 *)((char *)buffer_1 + value_5);
                            value_5 += 24;
                            ++pointer_1;
                        } while (24LL * (uint32)value_4 != value_5);
                    }
                }
            }
        }
    }
    return value_3;
}

// Sets a person's ammunition.
int64 PC_CALL pedAmmoSet(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_6, value_7, value_9, value_10, value_11, value_12;
    uint32 value_3, value_5;
    int32 value_4, value_8;
    int128 player_person_handle, wide_1, player_person_handle_2, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10,
        wide_11;
    int handle_pair;
    uint32 value_13;
    uint32 *pointer_1;
    uint8 buffer_1[144];

    value_1 = *(uint64 *)arg_1;
    value_2 = AT(uint64, arg_1, 8);
    *(uint64 *)&player_person_handle_2 = *(uint64 *)arg_1;
    *((uint64 *)&player_person_handle_2 + 1) = value_2;
    value_3 = 0;
    if ((uint32)arg_2) {
        value_4 = arg_3;
        if ((int)arg_3 >= 0 && (int)arg_4 >= (int)arg_3 && (int)arg_4 <= 100000) {
            value_5 = arg_2;
            value_13 = arg_4;
            if ((uint8)is_on_script_thread()) {
                *(uint64 *)&player_person_handle = value_1;
                *((uint64 *)&player_person_handle + 1) = value_2;
                if ((uint8)check_entity_exists(player_person_handle)) {
                    handle_pair = resolve_handle_pair(&player_person_handle_2);
                    pointer_1 = buffer_1;
                    LOW32(value_6) = get_game_statistic_value(handle_pair, buffer_1);
                    if ((int)value_6 > 0) {
                        value_6 = (uint32)value_6;
                        while (*pointer_1 != value_5) {
                            pointer_1 += 6;
                            if (!--value_6)
                                return value_3;
                        }
                        if (pointer_1[1] >= value_4 || pointer_1[2] >= value_4) {
                            wide_1 = player_person_handle_2;
                            value_9 = value_5;
                            value_10 = 0;
                            value_7 = *(uint32 *)call_game_native(0xCD94608B80152C74LL, &wide_1, 3);
                            value_8 = value_13;
                            if (value_7 && pointer_1[3] != value_13) {
                                wide_1 = player_person_handle_2;
                                value_9 = value_7;
                                value_10 = value_13;
                                value_11 = 999229322;
                                value_12 = 0;
                                call_game_native(0xEE189281A02E1E0FLL, &wide_1, 5);
                                value_8 = value_13;
                            }
                            return swap_shared_state_pair(pointer_1, value_4, value_8);
                        }
                    }
                }
            }
        }
    }
    return value_3;
}

// Asks the game to add a weapon and checks that it arrived. Careful: this C does not know where the original
// gets rsi from; the ELF uses the exact code.
int64 give_weapon_to_person(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_3, value_4, value_5, value_6, value_7;
    int64 value_2;
    int person_item_count;
    int128 wide_1, wide_2;
    const char *text_1;

    wide_2 = *(uint128 *)&arg_1;
    value_1 = 0;
    if (arg_3 && (uint8)is_on_script_thread() && (uint8)check_entity_exists(*(int128 *)&arg_1)) {
        value_3 = (uint32)arg_3;
        value_4 = 0;
        if (*(uint8 *)call_game_native(0xA30CCB4C6C838EE9LL, &value_3, 1)) {
            value_3 = arg_1;
            value_5 = (uint32)arg_3;
            wide_1 = 0;
            value_6 = 0;
            value_7 = *(uint8 *)call_game_native(0x770BD74372134FD0LL, &value_3, 5);
            value_2 = value_7 != 0;
            person_item_count = get_person_item_count(*(int128 *)&arg_1, arg_3);
            if ((uint8)add_item_through_natives(&wide_2, arg_3, -1, value_2)) {
                value_1 = 1;
                if (!value_7 && !(uint8)wait_for_item_arrival(&wide_2, arg_3, 0, person_item_count)) {
                    value_1 = 0;
                    if (weapons_int_372dd4 != arg_3) {
                        text_1 = aItNeverReached;
                    LABEL_14:
                        weapons_int_372dd4 = arg_3;
                        value_1 = 0;
                        write_log_line_cc1cc("%s: 0x%08X: %s", aGiveweapon, arg_3, text_1);
                    }
                }
            } else if (weapons_int_372dd4 != arg_3) {
                text_1 = aTheGameTurnedI_0;
                goto LABEL_14;
            }
        } else if (weapons_int_372dd4 != arg_3) {
            text_1 = aTheGameHasNoWe;
            goto LABEL_14;
        }
    }
    return value_1;
}

// Asks the game how many of an item a person holds.
int64 get_person_item_count(int128 wide_1, uint32 arg_1) {
    uint32 value_1;
    int128 wide_2;
    int64 value_2, value_3;

    value_1 = -1;
    if (arg_1 && wide_1 != 0 && (uint8)is_on_script_thread()) {
        wide_2 = wide_1;
        value_2 = 0;
        *(uint64 *)&wide_2 = *(uint32 *)call_game_native(0x5C09919CEC2DCB5DLL, &wide_2, 2);
        *((uint64 *)&wide_2 + 1) = arg_1;
        value_2 = 1;
        value_3 = 0;
        return *(uint32 *)call_game_native(0x368842118780FA2LL, &wide_2, 3);
    }
    return value_1;
}

// Adds a number of items through the game's inventory functions.
int64 add_item_through_natives(int128 *player_person_handle, uint32 arg_1, int arg_2, int64 arg_3) {
    int value_1, value_5, value_6, handle_pair, value_12;
    uint32 value_2, value_10;
    int64 value_3, value_7, value_8, value_9, value_11;
    uint64 value_4;
    int128 wide_1, wide_2, wide_3;
    uint32 *call_game_native_2;
    uint32 *call_game_native_3;
    uint32 *call_game_native_4;
    int128 *pointer_1;

    value_1 = arg_3;
    LOW32(value_11) = arg_2;
    value_2 = arg_1;
    if ((uint32)arg_3) {
        wide_2 = *player_person_handle;
        value_3 = arg_1;
        pointer_1 = (int128 *)arg_1;
        value_9 = 0;
        call_game_native_2 = (uint32 *)call_game_native(0xCD94608B80152C74LL, &wide_2, 3);
        value_4 = (uint32)*call_game_native_2;
        if (!*call_game_native_2) {
            LOW8(value_2) = 1;
            return value_2;
        }
    } else {
        value_3 = arg_1;
        wide_2 = arg_1;
        call_game_native_3 = (uint32 *)call_game_native(0x70CEED7D1368EFE5LL, &wide_2, 1);
        value_4 = (uint32)*call_game_native_3;
        if (!*call_game_native_3) {
            value_5 = 0;
        LABEL_19:
            handle_pair = resolve_handle_pair(player_person_handle);
            return (uint32)check_item_owned_state(handle_pair, value_2, value_5, -455129387);
        }
    }
    value_12 = value_1;
    value_10 = arg_1;
    wide_1 = 0;
    wide_2 = *player_person_handle;
    pointer_1 = &wide_1;
    value_9 = value_3;
    value_5 = 0;
    *(uint64 *)&wide_3 = 0;
    call_game_native(0x85DF36CC23E9EDD3LL, &wide_2, 4);
    wide_2 = *player_person_handle;
    pointer_1 = (int128 *)value_4;
    value_9 = 0;
    call_game_native_4 = (uint32 *)call_game_native(0xAA86B93EC62DDFCELL, &wide_2, 3);
    if ((int)wide_1 < 0) {
        if ((int)value_11 > 0)
            value_5 = value_11;
    } else {
        if ((int)wide_1 > *call_game_native_4)
            value_5 = wide_1 - *call_game_native_4;
        value_6 = value_11;
        if (value_5 < (int)value_11)
            value_6 = value_5;
        if ((int)value_11 < 0)
            value_6 = value_5;
        value_5 = value_6;
    }
    value_2 = value_10;
    if (!(uint8)value_12)
        goto LABEL_19;
    LOW8(value_2) = 1;
    if (value_5 > 0) {
        value_7 = *(uint64 *)player_person_handle;
        value_11 = *((uint64 *)player_person_handle + 1);
        *(uint64 *)&wide_2 = value_7;
        *((uint64 *)&wide_2 + 1) = value_11;
        pointer_1 = (int128 *)value_4;
        value_9 = 0;
        value_8 = (uint32)(*(uint32 *)call_game_native(0xAA86B93EC62DDFCELL, &wide_2, 3) + value_5);
        *(uint64 *)&wide_2 = value_7;
        *((uint64 *)&wide_2 + 1) = value_11;
        pointer_1 = (int128 *)value_4;
        value_9 = value_8;
        wide_3 = 0;
        call_game_native(0xEE189281A02E1E0FLL, &wide_2, 5);
    }
    return value_2;
}

// Waits up to 120 tries until the item count rises.
int64 wait_for_item_arrival(uint64 *pointer_1, uint32 arg_1, int arg_2, int person_item_count) {
    uint32 value_1, value_2;
    char value_3;
    int128 wide_1, wide_2;
    int64 value_4, value_5, value_6;
    int value_7, person_item_count_2;

    person_item_count_2 = person_item_count;
    value_7 = arg_2;
    value_6 = arg_1;
    value_2 = 0;
    LOW8(value_1) = 1;
    while (1) {
        if (!(uint8)value_7) {
            wide_1 = *(uint128 *)pointer_1;
            value_4 = value_6;
            wide_2 = 0;
            value_5 = 0;
            if (*(uint8 *)call_game_native(0x770BD74372134FD0LL, &wide_1, 5))
                break;
        }
        if ((int)get_person_item_count(*(uint128 *)pointer_1, arg_1) > person_item_count_2)
            break;
        value_3 = 0;
        if ((uint8)give_mods_frame_turn(0)) {
            LOW8(value_1) = value_2++ < 0x77;
            if (value_2 != 120)
                continue;
        }
        goto LABEL_9;
    }
    value_3 = 1;
LABEL_9:
    LOW8(value_1) = value_3 & value_1 & 1;
    return value_1;
}

// Adds or updates a weapon in the added wheel list. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 add_wheel_weapon(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_5, value_6, value_7;
    int value_4;
    int128 wide_1;
    char *text_1;
    uint8 *call_game_native_2;
    bool *pointer_1;
    uint64 buffer_1[3];

    value_1 = 0;
    if ((uint32)arg_1 && (uint8)is_on_script_thread()) {
        if (weapons_int_372dd8 > 0) {
            value_2 = 0;
            text_1 = (char *)&weapons_data_372de0;
            while (*(uint32 *)text_1 != (uint32)arg_1) {
                ++value_2;
                text_1 += 16;
                if (weapons_int_372dd8 == value_2) {
                    value_1 = 0;
                    if (weapons_int_372dd8 != 32)
                        goto LABEL_13;
                    return value_1;
                }
            }
            if (weapons_int_372dd8 == 32) {
                value_1 = 0;
                if ((int)value_2 < 0)
                    return value_1;
            }
            if ((int)value_2 >= 0)
                text_1[5] = 0;
        }
    LABEL_13:
        buffer_1[0] = get_player_person_handle();
        buffer_1[2] = (uint32)arg_1;
        wide_1 = 0;
        value_7 = 0;
        call_game_native_2 = (uint8 *)call_game_native(0x770BD74372134FD0LL, buffer_1, 5);
        value_3 = (uint8)*call_game_native_2;
        if (*call_game_native_2 || (value_1 = 0, (uint32)give_weapon_to_player((uint32)arg_1))) {
            value_4 = weapons_int_372dd8;
            if (weapons_int_372dd8 <= 0)
                goto LABEL_22;
            pointer_1 = (bool *)&weapons_data_372de4;
            value_5 = 0;
            while (*((uint32 *)pointer_1 - 1) != (uint32)arg_1) {
                ++value_5;
                pointer_1 += 16;
                if (weapons_int_372dd8 == value_5)
                    goto LABEL_22;
            }
            if ((int)value_5 < 0) {
            LABEL_22:
                value_6 = 16LL * weapons_int_372dd8;
                *(uint32 *)((char *)&weapons_data_372de0 + value_6) = arg_1;
                *((uint8 *)&weapons_data_372de0 + value_6 + 4) = value_3 == 0;
                weapons_int_372dd8 = value_4 + 1;
                *((uint8 *)&weapons_data_372de0 + value_6 + 5) = 0;
                *(uint64 *)((char *)&weapons_data_372de0 + value_6 + 8) = 0;
            } else {
                *pointer_1 |= value_3 == 0;
            }
            return 1;
        }
    }
    return value_1;
}

// Gives the player a weapon and notes the time.
int64 give_weapon_to_player(int64 arg_1) {
    int64 player_person_handle, value_1;
    uint32 give_weapon_to_person_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    player_person_handle = get_player_person_handle();
    give_weapon_to_person_2 = give_weapon_to_person(player_person_handle, value_1, arg_1);
    weapons_int_372fe0 = get_game_tick_time();
    return give_weapon_to_person_2;
}

// Selects a listed wheel weapon, giving it first if needed.
int64 choose_wheel_weapon(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    uint8 *pointer_1;

    value_1 = 0;
    if ((uint8)is_on_script_thread() && weapons_int_372dd8 > 0) {
        pointer_1 = &weapons_data_372de5;
        value_2 = 0;
        while (*(uint32 *)(pointer_1 - 5) != (uint32)arg_1) {
            ++value_2;
            pointer_1 += 16;
            if (weapons_int_372dd8 == value_2)
                return 0;
        }
        value_1 = 0;
        if ((int)value_2 >= 0) {
            if (!*(pointer_1 - 1) || (*pointer_1 = 1, (uint8)equip_player_weapon(arg_1))) {
                remove_wheel_weapon(arg_1);
                return 1;
            }
        }
    }
    return value_1;
}

// Removes a weapon from the wheel list.
void remove_wheel_weapon(int arg_1) {
    int value_1;
    int64 value_2;
    uint32 *pointer_1;

    value_1 = weapons_int_372dd8;
    if (weapons_int_372dd8 > 0) {
        pointer_1 = &weapons_data_372de0;
        value_2 = 0;
        while (*pointer_1 != arg_1) {
            ++value_2;
            pointer_1 += 4;
            if (weapons_int_372dd8 == value_2)
                return;
        }
        if ((int)value_2 >= 0) {
            --weapons_int_372dd8;
            *(uint128 *)pointer_1 = *((uint128 *)&weapons_data_372de0 + value_1 - 1);
        }
    }
}

// Makes the player hold a weapon and retries until held. Careful: this C does not know where the original gets
// rdx from; the ELF uses the exact code.
int64 equip_player_weapon(uint32 arg_1) {
    uint32 value_1;
    int128 player_person_handle, player_person_handle_2, player_person_handle_3, player_person_handle_4;
    int handle_pair, value_2, handle_pair_2;
    int64 value_3, value_4;
    uint32 *pointer_1;

    *(uint64 *)&player_person_handle = get_player_person_handle();
    player_person_handle_3 = player_person_handle;
    handle_pair = resolve_handle_pair(&player_person_handle_3);
    LOW8(value_1) = 1;
    if ((uint8)read_item_record_values(handle_pair, arg_1, weapons_data_372ff0)) {
        player_person_handle_2 = player_person_handle_3;
        pointer_1 = weapons_data_372ff0;
        value_3 = 999229322;
        value_4 = 0;
        call_game_native(0x6E7EEB7AAE3C48EALL, &player_person_handle_2, 4);
        value_2 = 30;
        do {
            if (!(uint8)give_mods_frame_turn(0))
                break;
            *(uint64 *)&player_person_handle_4 = get_player_person_handle();
            handle_pair_2 = resolve_handle_pair(&player_person_handle_4);
            if (!(uint8)read_item_record_values(handle_pair_2, arg_1, &player_person_handle_2))
                return value_1;
            --value_2;
        } while (value_2);
        return 0;
    }
    return value_1;
}

// Asks the game whether the player has a weapon. Careful: this C does not know where the original gets rdx from;
// the ELF uses the exact code.
int64 player_has_weapon(int64 arg_1) {
    int64 value_1, value_2;
    int128 wide_1;
    uint64 buffer_1[3];

    LOW32(value_1) = 0;
    if ((uint32)arg_1 && (uint8)is_on_script_thread()) {
        buffer_1[0] = get_player_person_handle();
        buffer_1[2] = (uint32)arg_1;
        wide_1 = 0;
        value_2 = 0;
        return *(uint8 *)call_game_native(0x770BD74372134FD0LL, buffer_1, 5) != 0;
    }
    return (uint32)value_1;
}

// Reads a named weapon statistic.
int64 get_weapon_stat(uint32 arg_1, int64 arg_2, float *pointer_1) {
    int64 value_1;
    uint32 weapon_stat_index, value_2;
    float amount_1;
    Vec128 vector_1;
    float buffer_1[7];

    buffer_1[0] = *((float *)&value_1 + 1);
    if (pointer_1 && (weapon_stat_index = find_weapon_stat_index(arg_2)) != 0) {
        value_2 = 0;
        if (!(uint32)read_weapon_stat_value(arg_1, weapon_stat_index, buffer_1, 0)) {
            amount_1 = buffer_1[0];
            *pointer_1 = buffer_1[0];
            vector_1.m128_f32[0] = amount_1 - amount_1;
            return mm_cvtsi128_si32((Vec128)mm_cmpeq_ss((Vec128)0LL, vector_1)) & 1;
        }
    } else {
        return 0;
    }
    return value_2;
}

// Maps a statistic name to its number.
int64 find_weapon_stat_index(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    if (arg_1) {
        value_1 = 1;
    LABEL_3:
        value_2 = 0;
        while (1) {
            if (!(uint32)strcmp()) {
                get_weapon_stat_definition(value_1);
                if (!(uint32)strcmp())
                    break;
            }
            value_2 += 8;
            if (value_2 == 32) {
                if (value_1++ < 0x21)
                    goto LABEL_3;
                return 0;
            }
        }
    } else {
        return 0;
    }
    return value_1;
}

// Removes a changed weapon statistic.
int64 reset_weapon_stat(uint32 arg_1, int64 arg_2) {
    int weapon_stat_index;
    int64 value_1;

    weapon_stat_index = find_weapon_stat_index(arg_2);
    if (!arg_2)
        return (int)restore_weapon_stats(0x5643484F4F4BLL, arg_1, weapon_stat_index) > 0;
    LOW32(value_1) = 0;
    if (weapon_stat_index)
        return (int)restore_weapon_stats(0x5643484F4F4BLL, arg_1, weapon_stat_index) > 0;
    return (uint32)value_1;
}

// Returns zero.
int64 return_zero_sixth(void) {
    return 0;
}

// Returns zero.
int64 return_zero_seventh(void) {
    return 0;
}

// Returns -1.
int64 return_minus_one_weapon(void) {
    return 0xFFFFFFFFLL;
}

// Returns zero.
int64 return_zero_eighth(void) {
    return 0;
}

// Returns zero.
int64 return_zero_ninth(void) {
    return 0;
}

// Thread that keeps wheel weapons and reports chosen items. Careful: this C does not know where the original
// gets rdx from; the ELF uses the exact code.
void __noreturn run_weapon_wheel_thread(double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 main_thread_block, value_1, value_2, value_3, i, value_5, value_6, value_7, value_8, value_9, value_12, value_15, value_16;
    uint64 value_4, value_11;
    int game_tick_time, value_10, value_13, value_14;
    int128 player_person_handle, player_person_handle_2, wide_1, wide_2, player_person_handle_3;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint8 *call_game_native_2;
    uint32 *pointer_3;
    int *pointer_4;
    uint32 *pointer_5;
    uint8 *pointer_6;
    uint32 *pointer_7;
    uint32 buffer_1[34];
    int128 *pointer_8;
    uint64 buffer_2[4];

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    while (1) {
        main_thread_block = get_main_thread_block();
        switch_thread_block_start(main_thread_block);
        value_1 = (uint32)weapons_int_372dd8;
        if (weapons_int_372dd8 > 0) {
            value_2 = 16LL * (uint32)weapons_int_372dd8;
            value_3 = 0;
            pointer_1 = buffer_1;
            do {
                *pointer_1++ = *(uint32 *)((char *)&weapons_data_372de0 + value_3);
                value_3 += 16;
            } while (value_2 != value_3);
            if ((int)value_1 <= 0) {
                LOW32(value_1) = 1;
            } else {
                for (i = 0; i != value_1; ++i) {
                    if (weapons_int_372dd8 > 0) {
                        value_4 = (uint32)buffer_1[i];
                        pointer_2 = &weapons_data_372de0;
                        value_5 = 0;
                        while (*pointer_2 != (uint32)value_4) {
                            ++value_5;
                            pointer_2 += 4;
                            if (weapons_int_372dd8 == value_5)
                                goto LABEL_40;
                        }
                        if ((int)value_5 >= 0) {
                            *(uint64 *)&player_person_handle_3 = get_player_person_handle();
                            *(uint64 *)&player_person_handle_2 = player_person_handle_3;
                            *((uint64 *)&player_person_handle_3 + 1) = value_6;
                            *((uint64 *)&player_person_handle_2 + 1) = value_6;
                            pointer_8 = (int128 *)value_4;
                            ((int64 (*)())memset)(buffer_2, 0, 24);
                            call_game_native_2 = (uint8 *)call_game_native(0x770BD74372134FD0LL, &player_person_handle_2, 5);
                            value_7 = -1;
                            if (weapons_int_372dd8 > 0) {
                                pointer_3 = &weapons_data_372de0;
                                value_8 = 0;
                                while (*pointer_3 != (uint32)value_4) {
                                    ++value_8;
                                    pointer_3 += 4;
                                    if (weapons_int_372dd8 == value_8)
                                        goto LABEL_18;
                                }
                                value_7 = value_8;
                            }
                        LABEL_18:
                            value_9 = 16 * value_7;
                            if (*((uint8 *)&weapons_data_372de0 + value_9 + 5)) {
                                if ((uint8)equip_player_weapon(value_4))
                                    remove_wheel_weapon(value_4);
                            } else {
                                value_16 = *call_game_native_2;
                                game_tick_time = get_game_tick_time();
                                pointer_4 = (int *)((char *)&weapons_data_372de0 + value_9 + 8);
                                if (value_16) {
                                    *pointer_4 = 0;
                                } else {
                                    value_10 = *pointer_4;
                                    if (!*pointer_4) {
                                        value_10 = (game_tick_time == 0) + game_tick_time;
                                        *pointer_4 = value_10;
                                    }
                                    if ((uint32)(game_tick_time - value_10) >= 0xBB8) {
                                        pointer_5 = (uint32 *)((char *)&weapons_data_372de0 + value_9 + 12);
                                        if (!*pointer_5 || (uint32)(game_tick_time - *pointer_5) >= 0x1388) {
                                            *pointer_5 = (game_tick_time == 0) + game_tick_time;
                                            if ((uint8)check_entity_exists(player_person_handle_3)) {
                                                wide_2 = 0;
                                                player_person_handle_2 = player_person_handle_3;
                                                pointer_8 = &wide_2;
                                                ((int64 (*)())memset)(buffer_2, 0, 24);
                                                call_game_native(0x465FE2ABC5781BB4LL, &player_person_handle_2, 5);
                                                value_11 = (uint32)wide_2;
                                                if ((uint32)give_weapon_to_player((uint32)value_4)) {
                                                    if (weapons_int_372dd8 > 0) {
                                                        pointer_6 = &weapons_data_372de4;
                                                        value_12 = 0;
                                                        while (*((uint32 *)pointer_6 - 1) != (uint32)value_4) {
                                                            ++value_12;
                                                            pointer_6 += 16;
                                                            if (weapons_int_372dd8 == value_12)
                                                                goto LABEL_37;
                                                        }
                                                        if ((int)value_12 >= 0)
                                                            *pointer_6 = 1;
                                                    }
                                                LABEL_37:
                                                    if (value_11 && (uint32)value_11 != (uint32)value_4) {
                                                        player_person_handle_2 = player_person_handle_3;
                                                        pointer_8 = (int128 *)value_11;
                                                        buffer_2[0] = 1;
                                                        *(uint128 *)&buffer_2[1] = 0;
                                                        buffer_2[3] = 1;
                                                        wide_1 = 0;
                                                        call_game_native(0xAB6883F352096D4DLL, &player_person_handle_2, 8);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                LABEL_40:;
                }
                LOW32(value_1) = weapons_int_372dd8;
            }
        }
        value_13 = weapons_int_373004;
        if ((uint32)value_1) {
            *(uint64 *)&player_person_handle = get_player_person_handle();
            wide_2 = 0;
            player_person_handle_2 = player_person_handle;
            pointer_8 = &wide_2;
            ((int64 (*)())memset)(buffer_2, 0, 24);
            call_game_native(0x465FE2ABC5781BB4LL, &player_person_handle_2, 5);
            value_14 = wide_2;
        } else {
            value_14 = 0;
        }
        weapons_int_373004 = value_14;
        if (value_13 && value_14 != value_13 && weapons_int_372dd8 > 0) {
            pointer_7 = &weapons_data_372de0;
            value_15 = 0;
            while (*pointer_7 != value_14) {
                ++value_15;
                pointer_7 += 4;
                if (weapons_int_372dd8 == value_15)
                    goto LABEL_57;
            }
            if ((int)value_15 >= 0 && (uint32)get_game_tick_time() - weapons_int_372fe0 >= 0x7D0) {
                measure_text_length_import();
                export_queue_event(aWheelItemChose, &player_person_handle_2);
            }
        }
    LABEL_57:
        sleep_or_keep_waiting(250);
    }
}

// Returns whether any weapon data entry can be listed.
int64 PC_CALL is_weapon_data_ready() {
    int64 value_1;

    LOW32(value_1) = 0;
    if ((uint8)is_on_script_thread())
        return (int)list_record_ids(0, 0) > 0;
    return (uint32)value_1;
}

// Fills descriptions of the 33 weapon stats.
int64 PC_CALL list_vise_weapon_stats(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result;
    uint32 value_2;
    uint64 value_3, value_4;

    value_1 = arg_2;
    if (arg_2 || !(uint32)arg_3) {
        value_2 = 33;
        if ((uint32)(arg_3 - 1) < 0x20)
            value_2 = arg_3;
        if ((uint32)arg_3) {
            value_3 = 0;
            while (*(uint32 *)arg_2 >= 0x68u) {
                ++value_3;
                arg_2 += 104;
                if (value_3 >= value_2) {
                    value_4 = 0;
                    do {
                        fill_weapon_stat_info(++value_4, value_1);
                        value_1 += 104;
                    } while (value_4 < value_2);
                    goto LABEL_11;
                }
            }
        } else {
        LABEL_11:
            *(uint32 *)arg_4 = value_2;
            return 0;
        }
    }
    return result;
}

// Finds a weapon stat by name or alias and describes it.
void PC_CALL find_vise_weapon_stat(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 value_2;

    if (arg_2 && *(uint32 *)arg_3 >= 0x68u && *(uint8 *)arg_2) {
        value_1 = 1;
        while (1) {
            get_weapon_stat_definition(value_1);
            if (!(uint32)strstr())
                break;
            if (++value_1 == 34) {
                value_2 = 1;
                while ((uint32)strstr()) {
                    value_2 += 2;
                    if (value_2 == 23)
                        return;
                }
                value_1 = (int)(&weapons_pointer_1ed700)[value_2];
                break;
            }
        }
        fill_weapon_stat_info(value_1, arg_3);
    }
}

// Copies the list of weapons up to a limit.
int64 PC_CALL list_vise_weapons(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, list_record_ids_2, list_record_ids_3;
    int value_3;

    value_1 = 1;
    if (arg_4) {
        value_2 = arg_3;
        if (arg_2 || !(uint32)arg_3) {
            value_1 = 7;
            if ((uint8)is_on_script_thread()) {
                value_3 = 4096;
                if (value_2 < 0x1000)
                    value_3 = value_2;
                list_record_ids_2 = list_record_ids(arg_2, value_3);
                if (list_record_ids_2) {
                    list_record_ids_3 = value_2;
                    if (list_record_ids_2 < value_2)
                        list_record_ids_3 = list_record_ids_2;
                    if (!value_2)
                        list_record_ids_3 = list_record_ids_2;
                    *(uint32 *)arg_4 = list_record_ids_3;
                    return 0;
                }
            }
        }
    }
    return value_1;
}

// Reads one stat of a weapon.
int64 PC_CALL get_vise_weapon_stat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return read_weapon_stat_if_set((uint32)arg_2, (uint32)arg_3, arg_4);
}

// Probably: second reader of one weapon stat.
int64 PC_CALL get_vise_weapon_base_stat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return read_weapon_stat_if_set((uint32)arg_2, (uint32)arg_3, arg_4);
}

// Changes a weapon stat for a plugin and counts failures.
int64 PC_CALL set_vise_weapon_stat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2;
    uint32 value_1, value_2, value_3, write_weapon_stat_2, value_11;
    int value_4, value_5, value_6, value_8, value_9;
    double amount_1, fmin_2, amount_2, amount_3;
    Vec128 vector_3;
    bool value_7;
    int64 value_10;
    char **weapon_stat_definition;
    char **weapon_stat_definition_2;
    int *pointer_1;

    value_1 = 1;
    if (!arg_2)
        return value_1;
    value_2 = arg_3;
    if (!(uint32)arg_3)
        return value_1;
    value_3 = arg_4;
    if ((uint32)(arg_4 - 1) > 0x20)
        return value_1;
    if (!value_10)
        return value_1;
    if (*(uint32 *)value_10 < 0x18u)
        return value_1;
    value_9 = AT(uint32, value_10, 4);
    weapon_stat_definition = get_weapon_stat_definition(arg_4);
    if (value_11 > 1 || value_9 != *((uint8 *)weapon_stat_definition + 9))
        return value_1;
    weapon_stat_definition_2 = get_weapon_stat_definition(value_3);
    value_4 = *((uint8 *)weapon_stat_definition_2 + 9);
    if (value_4 == 1) {
        pointer_1 = (int *)(value_10 + 12);
    LABEL_14:
        vector_1.m128d_f64[0] = (double)*pointer_1;
        goto LABEL_15;
    }
    if (*((uint8 *)weapon_stat_definition_2 + 9)) {
        pointer_1 = (int *)(value_10 + 16);
        goto LABEL_14;
    }
    vector_1.m128d_f64[0] = AT(float, value_10, 8);
LABEL_15:
    if (AS_DOUBLE(block_16b0e0 & *(uint64 *)&vector_1.m128d_f64[0]) == *(double *)&long_16d0d0)
        return value_1;
    *(uint64 *)&vector_2.m128d_f64[0] = weapon_stat_definition_2[2];
    if (value_11) {
        amount_1 = *((double *)weapon_stat_definition_2 + 3);
    } else {
        if (vector_2.m128d_f64[0] > vector_1.m128d_f64[0])
            return value_1;
        amount_1 = *((double *)weapon_stat_definition_2 + 3);
        if (vector_1.m128d_f64[0] > amount_1)
            return value_1;
    }
    fmin_2 = AS(double, fmin(AS(vec_f4, amount_1), AS(vec_f4, vector_1.m128d_f64[0])));
    amount_2 = mm_cmplt_sd(vector_1, vector_2).m128d_f64[0];
    *(uint64 *)&amount_3 = *(uint64 *)&amount_2 & *(uint64 *)&vector_2.m128d_f64[0] | ~*(uint64 *)&amount_2 & *(uint64 *)&fmin_2;
    vector_3 = AS(Vec128, 0);
    value_5 = (int)amount_3;
    if ((uint8)value_4 != 2)
        value_5 = 0;
    value_6 = (int)amount_3;
    if ((uint8)value_4 != 1)
        value_6 = value_5;
    value_7 = (uint8)value_4 == 0;
    *(float *)vector_3.m128i_i32 = amount_3;
    value_8 = mm_cvtsi128_si32(vector_3);
    if (!value_7)
        value_8 = value_6;
    write_weapon_stat_2 = write_weapon_stat(arg_2, value_2, value_3, value_8);
    weapons_long_3b93c0 += write_weapon_stat_2 == 0;
    value_1 = 7;
    if (write_weapon_stat_2 <= 5)
        return weapons_data_1bb3e4[write_weapon_stat_2];
    return value_1;
}

// Restores one changed weapon stat.
int64 PC_CALL restore_vise_weapon_stat(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int value_2, weapon_stat_index, restore_weapon_stats_2;

    value_1 = 1;
    if (arg_2) {
        value_2 = arg_3;
        if ((uint32)arg_3) {
            weapon_stat_index = arg_4;
            if ((uint32)(arg_4 - 1) <= 0x20) {
                value_1 = 7;
                if ((uint8)is_on_script_thread()) {
                    restore_weapon_stats_2 = restore_weapon_stats(arg_2, value_2, weapon_stat_index);
                    weapons_long_3b93c8 += restore_weapon_stats_2;
                    value_1 = 6;
                    if (restore_weapon_stats_2)
                        return 0;
                }
            }
        }
    }
    return value_1;
}

// Restores all changes of one weapon.
int64 PC_CALL restore_vise_weapon_stats(int64 arg_1, int64 arg_2) {
    int64 result;

    result = restore_weapon_stats(arg_2, 0, 0);
    weapons_long_3b93c8 += (int)result;
    return result;
}

// Restores every changed weapon stat.
int64 PC_CALL restore_all_weapon_stats() {
    int64 result;

    result = (int)restore_weapon_stats(0, 0, 0);
    weapons_long_3b93c8 += (int)result;
    return result;
}

// Fills counts of weapons, changes, writes and failures. Careful: this C does not know where the original gets
// edx from; the ELF uses the exact code.
int64 PC_CALL get_weapon_stat_statistics(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int list_record_ids_2;
    int64 weapon_stat_changes, value_2, value_3, value_4;

    value_1 = 1;
    if (arg_2 && *(uint32 *)arg_2 >= 0x38u) {
        value_1 = 0;
        list_record_ids_2 = 0;
        if ((uint8)is_on_script_thread())
            list_record_ids_2 = list_record_ids(0, 0);
        weapon_stat_changes = count_weapon_stat_changes();
        value_2 = weapons_long_3b93b8;
        value_3 = weapons_long_3b93c0;
        value_4 = weapons_long_3b93c8;
        *(uint32 *)arg_2 = 56;
        AT(uint32, arg_2, 4) = list_record_ids_2 > 0;
        AT(uint32, arg_2, 8) = list_record_ids_2;
        AT(uint64, arg_2, 12) = weapon_stat_changes;
        AT(uint64, arg_2, 24) = value_2;
        AT(uint64, arg_2, 32) = value_3;
        AT(uint64, arg_2, 40) = value_4;
        AT(uint64, arg_2, 48) = 0;
    }
    return value_1;
}

// Fills a structure with a stat's name and type.
int64 fill_weapon_stat_info(int arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2, value_3, value_4, value_5, value_6;
    int128 wide_1;
    char **weapon_stat_definition;

    weapon_stat_definition = get_weapon_stat_definition(arg_1);
    *(uint128 *)arg_2 = 0;
    AT(uint128, arg_2, 16) = 0;
    AT(uint128, arg_2, 32) = 0;
    AT(uint128, arg_2, 48) = 0;
    AT(uint128, arg_2, 64) = 0;
    AT(uint128, arg_2, 80) = 0;
    AT(uint64, arg_2, 96) = 0;
    value_1 = *((uint8 *)weapon_stat_definition + 8);
    if (value_1 > 6 || (value_2 = 0, value_3 = 67, !_bittest(&value_3, value_1)))
        value_2 = 2 * (value_1 != 7);
    value_4 = *((uint8 *)weapon_stat_definition + 9);
    value_5 = *((uint16 *)weapon_stat_definition + 5);
    value_6 = 1;
    if (arg_1 != 33)
        value_6 = value_2;
    wide_1 = *((uint128 *)weapon_stat_definition + 1);
    *(uint32 *)arg_2 = 104;
    AT(uint32, arg_2, 4) = arg_1;
    AT(uint32, arg_2, 8) = value_4;
    AT(uint32, arg_2, 12) = value_1;
    AT(uint32, arg_2, 16) = value_5;
    AT(uint32, arg_2, 20) = value_6;
    AT(uint128, arg_2, 24) = wide_1;
    AT(uint128, arg_2, 40) = 0;
    AT(uint128, arg_2, 56) = 0;
    AT(uint128, arg_2, 72) = 0;
    AT(uint128, arg_2, 88) = 0;
    return copy_string_bounded_import();
}

extern _UNKNOWN inside_9f239;

// Reads a stat only when the output is given. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 read_weapon_stat_if_set(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 value_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_3)
        continue_at(inside_9f239);
    read_weapon_stat(arg_1, arg_2, arg_3, value_1);
    return result;
}

// Reads a weapon stat into a typed value structure.
void read_weapon_stat(int64 arg_1, uint32 arg_2, int64 arg_3, uint8 arg_4) {
    int value_1;
    uint64 buffer_1[4];
    uint32 buffer_2[7];

    if (arg_2 - 1 <= 0x20 && (uint32)arg_1 && *(uint32 *)arg_3 >= 0x18u) {
        buffer_2[0] = 0;
        switch ((uint32)read_weapon_stat_value(arg_1, arg_2, buffer_2, arg_4)) {
        case 0u:
            value_1 = buffer_2[0];
            AT(uint128, arg_3, 4) = 0;
            AT(uint32, arg_3, 20) = 0;
            *(uint32 *)arg_3 = 24;
            AT(uint32, arg_3, 4) = *((uint8 *)get_weapon_stat_definition(arg_2) + 9);
            ++weapons_long_3b93b8;
            buffer_1[0] = arg_3 + 8;
            buffer_1[1] = arg_3 + 12;
            buffer_1[2] = arg_3 + 16;
            *(uint32 *)buffer_1[*((uint8 *)get_weapon_stat_definition(arg_2) + 9)] = value_1;
            break;
        default:
            return;
        }
    }
}

// Returns the table row of a weapon stat number.
char **get_weapon_stat_definition(int arg_1) {
    return &(&weapons_pointer_1ed7c0)[4 * arg_1 - 4];
}

// Returns a stat's current or remembered original value.
int64 read_weapon_stat_value(int64 arg_1, int64 arg_2, uint32 *pointer_1, char arg_3) {
    int64 result, value_2, value_3;
    int value_1;
    bool value_4;
    uint32 *pointer_2;
    int64 buffer_1[3];

    result = locate_weapon_stat(arg_1, arg_2, buffer_1);
    if (!(uint32)result) {
        result = 0;
        if (arg_3) {
            value_1 = weapons_int_3bf5d0 + 1;
            value_2 = weapons_long_3bf5d8 + 32LL * (uint32)weapons_int_3bf5d0;
            while (--value_1 > 0) {
                value_3 = value_2 - 32;
                value_4 = *(uint64 *)(value_2 - 8) == buffer_1[0];
                value_2 -= 32;
                if (value_4)
                    goto LABEL_8;
            }
        }
        value_3 = 0;
    LABEL_8:
        pointer_2 = (uint32 *)(value_3 + 20);
        if (!value_3)
            pointer_2 = (uint32 *)buffer_1[0];
        *pointer_1 = *pointer_2;
    }
    return result;
}

// Finds the memory address of a weapon's stat.
int64 locate_weapon_stat(int64 arg_1, int64 arg_2, int64 *pointer_1) {
    uint32 value_1;
    int value_2, value_11;
    uint64 record, record_2, value_6, value_8, translate_image_address_7;
    int64 value_3, value_4, value_5, weapon_info_pointer, weapon_info_pointer_2, weapon_info_pointer_3, value_9, validated_float_record,
        value_10, value_12;
    bool value_7;
    int64 *pointer_2;
    int64 *pointer_3;
    uint64 *pointer_4;
    uint64 *translate_image_address_2;
    int64 *translate_image_address_3;
    int64 *translate_image_address_4;
    int64 *translate_image_address_5;
    int64 *translate_image_address_6;
    uint64 *pointer_5;
    int64 *pointer_6;

    if ((uint32)(arg_2 - 34) < 0xFFFFFFDF)
        return 3;
    value_2 = arg_1;
    value_1 = 1;
    if ((uint8)is_on_script_thread() && (uint32)list_record_ids(0, 0)) {
        pointer_6 = pointer_1;
        record = find_record_by_id(arg_1);
        if (!record)
            return 2;
        record_2 = record;
        value_3 = 4LL * (uint32)(arg_2 - 1);
        value_11 = LOW8((&weapons_pointer_1ed7c0)[value_3 + 1]);
        pointer_2 = (int64 *)(record + 16);
        if (is_memory_readable(record + 16, 8)) {
            value_4 = 0;
            if ((*pointer_2 & 3) == 0)
                value_4 = *pointer_2;
            if ((uint64)*pointer_2 < 0x10000)
                value_4 = 0;
        } else {
            value_4 = 0;
        }
        pointer_3 = (int64 *)(record_2 + 264);
        if (is_memory_readable(record_2 + 264, 8)) {
            value_5 = 0;
            if ((*pointer_3 & 3) == 0)
                value_5 = *pointer_3;
            if ((uint64)*pointer_3 < 0x10000)
                value_5 = 0;
        } else {
            value_5 = 0;
        }
        value_12 = value_4;
        weapon_info_pointer = read_weapon_info_pointer(value_5);
        weapon_info_pointer_2 = weapon_info_pointer;
        if (weapon_info_pointer && (pointer_4 = (uint64 *)(weapon_info_pointer + 16), is_memory_readable(weapon_info_pointer + 16, 8))) {
            value_6 = *pointer_4;
            value_7 = (*pointer_4 & 3) == 0;
            weapon_info_pointer_3 = 0;
            if (value_7)
                weapon_info_pointer_3 = value_6;
            if (value_6 < 0x10000)
                weapon_info_pointer_3 = 0;
        } else {
            weapon_info_pointer_3 = 0;
        }
        switch (value_11) {
        case 1:
            weapon_info_pointer_3 = value_12;
            goto LABEL_58;
        case 2:
            validated_float_record = get_validated_float_record(value_2);
            if (!validated_float_record)
                return 3;
            weapon_info_pointer_3 = validated_float_record - 4;
            goto LABEL_58;
        case 3:
            translate_image_address_4 = (int64 *)(record_2 + 224);
            if (!is_memory_readable(translate_image_address_4, 8))
                return 3;
            value_10 = *translate_image_address_4;
            if ((uint64)*translate_image_address_4 < 0x10000 || (value_10 & 3) != 0)
                return 3;
            weapon_info_pointer_3 = read_weapon_info_pointer(value_10);
            goto LABEL_58;
        case 4:
            goto LABEL_58;
        case 5:
            if (!weapon_info_pointer_2)
                return 3;
            translate_image_address_2 = (uint64 *)(weapon_info_pointer_2 + 48);
            if (!is_memory_readable(translate_image_address_2, 8))
                return 3;
            value_8 = *translate_image_address_2;
            if (value_8 < 0x10000)
                return 3;
            if ((value_8 & 3) != 0)
                return 3;
            translate_image_address_3 = (int64 *)(value_8 + 16);
            if (!is_memory_readable(translate_image_address_3, 8))
                return 3;
            value_9 = *translate_image_address_3;
            if ((uint64)*translate_image_address_3 < 0x10000 || (value_9 & 3) != 0)
                return 3;
            goto LABEL_55;
        case 6:
            if (weapon_info_pointer_3) {
                translate_image_address_5 = (int64 *)(weapon_info_pointer_3 + 232);
                if (is_memory_readable(translate_image_address_5, 8)) {
                    value_9 = *translate_image_address_5;
                    if ((uint64)*translate_image_address_5 >= 0x10000 && (value_9 & 3) == 0)
                        goto LABEL_55;
                }
            }
            if (!value_12)
                return 3;
            weapon_info_pointer_3 = value_12 + 404;
            goto LABEL_58;
        case 7:
            if (weapon_info_pointer_3 &&
                (translate_image_address_6 = (int64 *)(weapon_info_pointer_3 + 256), is_memory_readable(translate_image_address_6, 8)) &&
                (value_9 = *translate_image_address_6, (uint64)*translate_image_address_6 >= 0x10000) && (value_9 & 3) == 0) {
            LABEL_55:
                translate_image_address_7 = value_9 + *((uint16 *)&weapons_pointer_1ed7c0 + 4 * value_3 + 5);
                pointer_5 = pointer_6;
            } else {
                if (!value_12)
                    return 3;
                weapon_info_pointer_3 = value_12 + 208;
            LABEL_58:
                pointer_5 = pointer_6;
                if (!weapon_info_pointer_3)
                    return 3;
                translate_image_address_7 = *((uint16 *)&weapons_pointer_1ed7c0 + 4 * value_3 + 5) + weapon_info_pointer_3;
            }
            value_1 = 3;
            if (is_memory_readable(translate_image_address_7, 4)) {
                *pointer_5 = translate_image_address_7;
                return 0;
            }
            return value_1;
        default:
            return 3;
        }
    }
    return value_1;
}

// Writes a stat and remembers the original for restoring.
int64 write_weapon_stat(int64 arg_1, uint32 arg_2, uint32 arg_3, int arg_4) {
    int64 result, value_1, malloc_3, value_4, value_5, value_8, value_10, value_11, value_13, value_14, malloc_4, value_16, value_19,
        malloc_5;
    char is_memory_writable_2;
    int value_2, value_3, value_6, value_12, value_15, value_17, value_18;
    uint64 malloc_2;
    uint32 value_7, value_20, value_21;
    bool value_9;
    int *pointer_1;
    int *pointer_2;
    int *pointer_3;

    value_19 = arg_1;
    value_20 = arg_2;
    result = locate_weapon_stat(arg_2, arg_3, &value_16);
    if (!(uint32)result) {
        value_1 = value_16;
        is_memory_writable_2 = is_memory_writable();
        result = 3;
        if (is_memory_writable_2) {
            value_2 = weapons_int_3bf5d0;
            pointer_3 = (int *)value_1;
            if (weapons_int_3bf5d0 == weapons_int_3bf5d4) {
                value_3 = 64;
                if (weapons_int_3bf5d0)
                    value_3 = 2 * weapons_int_3bf5d0;
                malloc_2 = malloc(32LL * value_3);
                if (!malloc_2)
                    return 5;
                value_2 = weapons_int_3bf5d0;
                malloc_5 = malloc_2;
                if (weapons_int_3bf5d0)
                    memcpy_import();
                free();
                malloc_3 = malloc_5;
                weapons_long_3bf5d8 = malloc_5;
                weapons_int_3bf5d4 = value_3;
                value_1 = (int64)pointer_3;
            } else {
                malloc_3 = weapons_long_3bf5d8;
            }
            value_4 = 32LL * (uint32)value_2;
            malloc_5 = malloc_3;
            value_5 = malloc_3 + value_4;
            value_6 = value_2 + 1;
            value_7 = value_20;
            while (--value_6 > 0) {
                value_8 = value_5 - 32;
                value_9 = *(uint64 *)(value_5 - 8) == value_1;
                value_5 -= 32;
                if (value_9)
                    goto LABEL_16;
            }
            value_8 = 0;
        LABEL_16:
            value_21 = arg_3;
            value_17 = arg_4;
            pointer_1 = (int *)(value_8 + 20);
            if (!value_8)
                pointer_1 = (int *)value_1;
            value_18 = *pointer_1;
            if (value_2 <= 0) {
                value_13 = value_19;
            } else {
                value_10 = value_4 + malloc_5 - 32;
                value_11 = (uint32)value_2 + 1LL;
                value_12 = -value_2;
                value_13 = value_19;
                do {
                    if (*(uint64 *)value_10 == value_13 && AT(uint32, value_10, 8) == value_7 && AT(uint32, value_10, 12) == value_21) {
                        memmove();
                        value_13 = value_19;
                        value_7 = value_20;
                        --value_2;
                    }
                    value_10 -= 32;
                    --value_11;
                    ++value_12;
                } while (value_11 > 1);
            }
            weapons_int_3bf5d0 = value_2 + 1;
            value_14 = 32LL * value_2;
            malloc_4 = malloc_5;
            AT(uint64, malloc_5, value_14) = value_13;
            *(uint32 *)(malloc_4 + value_14 + 8) = value_7;
            *(uint32 *)(malloc_4 + value_14 + 12) = value_21;
            value_15 = value_17;
            *(uint32 *)(malloc_4 + value_14 + 16) = value_17;
            *(uint32 *)(malloc_4 + value_14 + 20) = value_18;
            pointer_2 = pointer_3;
            *(uint64 *)(malloc_4 + value_14 + 24) = pointer_3;
            *pointer_2 = value_15;
            return 0;
        }
    }
    return result;
}

// Writes originals back for matching changes and returns how many.
int64 restore_weapon_stats(int64 arg_1, int arg_2, int weapon_stat_index) {
    int64 value_1, value_2, value_3, value_6, value_8, value_11, value_12, value_14;
    uint32 value_4, value_13;
    int value_5, value_7, value_10, weapon_stat_index_2, value_15, value_16;
    bool value_9;
    uint32 *pointer_1;
    int *pointer_2;
    uint32 *pointer_3;

    value_16 = arg_2;
    value_12 = arg_1;
    value_1 = (uint32)weapons_int_3bf5d0;
    value_14 = 0;
    if ((uint8)is_on_script_thread()) {
        value_14 = 0;
        weapon_stat_index_2 = weapon_stat_index;
        do {
            value_2 = value_1;
            if ((int)value_1 <= 0)
                return value_14;
            --value_1;
            value_3 = weapons_long_3bf5d8 + 32 * (value_2 - 1);
            value_4 = AT(uint32, value_3, 8);
            value_5 = AT(uint32, value_3, 20);
            pointer_1 = *(uint32 **)(value_3 + 24);
            if (value_12) {
                if (*(uint64 *)value_3 == value_12 && (value_4 == value_16 || value_16 == 0))
                    goto LABEL_10;
            } else if (!value_16 || value_4 == value_16) {
            LABEL_10:
                if (!weapon_stat_index || AT(uint32, value_3, 12) == weapon_stat_index) {
                    value_13 = AT(uint32, value_3, 12);
                    value_15 = value_5;
                    value_6 = weapons_long_3bf5d8 + 32LL * (uint32)weapons_int_3bf5d0;
                    value_7 = weapons_int_3bf5d0 + 1;
                    while (--value_7 > 0) {
                        value_8 = value_6 - 32;
                        value_9 = *(uint64 *)(value_6 - 8) == (uint64)pointer_1;
                        value_6 -= 32;
                        if (value_9)
                            goto LABEL_17;
                    }
                    value_8 = 0;
                LABEL_17:
                    --weapons_int_3bf5d0;
                    memmove();
                    if (value_8 == value_3 && !(uint32)locate_weapon_stat(value_4, value_13, (int64 *)&pointer_3) &&
                        pointer_3 == pointer_1) {
                        value_10 = weapons_int_3bf5d0 + 1;
                        value_11 = weapons_long_3bf5d8 + 32LL * (uint32)weapons_int_3bf5d0 + 16;
                        while (--value_10 > 0) {
                            pointer_2 = (int *)(value_11 - 32);
                            value_9 = *(uint64 *)(value_11 - 24) == (uint64)pointer_1;
                            value_11 -= 32;
                            if (value_9) {
                                value_15 = *pointer_2;
                                break;
                            }
                        }
                        if ((uint8)is_memory_writable())
                            *pointer_1 = value_15;
                    }
                    value_14 = (uint32)(value_14 + 1);
                    weapon_stat_index = weapon_stat_index_2;
                }
            }
        } while ((uint8)is_on_script_thread());
    }
    return value_14;
}

extern _UNKNOWN inside_a232f;

// Counts changes only when there are some. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 count_weapon_stat_changes(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (weapons_int_3bf5d0 <= 0)
        continue_at(inside_a232f);
    return tally_weapon_stat_changes(value_2, value_3, value_1, (uint32)weapons_int_3bf5d0);
}

// Counts changed records and distinct weapons.
int64 tally_weapon_stat_changes(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_4, value_6;
    int value_3;
    bool value_5, value_7;

    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    LOW32(value_4) = 0;
    do {
        if (value_2) {
            value_5 = 1;
            value_6 = 0;
            value_7 = 1;
            do {
                value_7 = value_7 && AT(uint64, weapons_long_3bf5d8, value_6) != *(uint64 *)(weapons_long_3bf5d8 + 32 * value_2);
                value_5 =
                    value_5 && *(uint64 *)(weapons_long_3bf5d8 + value_6 + 24) != *(uint64 *)(weapons_long_3bf5d8 + 32 * value_2 + 24);
                value_6 += 32;
            } while (value_1 != value_6);
        } else {
            value_7 = 1;
            value_5 = 1;
        }
        value_3 += value_7;
        value_4 = value_5 + (uint32)value_4;
        ++value_2;
        value_1 += 32;
    } while (value_2 != arg_4);
    return arg_4 | (value_4 << 32);
}

// Forwards to the pointer check when the address is set.
int64 read_weapon_info_pointer(int64 arg_1) {
    uint16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    if (arg_1)
        return get_checked_array_pointer((uint64 *)arg_1, pointer_1);
    else
        return 0;
}

// Returns a readable pointer of a non empty array.
uint64 get_checked_array_pointer(uint64 *translate_image_address_2, uint16 *translate_image_address_3) {
    uint64 result;

    if (!is_memory_readable(translate_image_address_3, 2) || !*translate_image_address_3 ||
        !is_memory_readable(translate_image_address_2, 8))
        return 0;
    result = 0;
    if ((*translate_image_address_2 & 3) == 0)
        result = *translate_image_address_2;
    if (*translate_image_address_2 < 0x10000)
        return 0;
    return result;
}

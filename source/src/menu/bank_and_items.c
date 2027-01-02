// ============================================================================
//  Bank And Items
//  Bank box limits, moving money between boxes and submitting the
//  transactions.
//
//  In this file:
//    Bank Boxes                                   7
//    Transactions                                 2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Bank Boxes
// ============================================================================

// Probably: calls a game function on an object with the bank box hash.
int64 call_bank_box_query(int64 arg_1, int arg_2) {
    if (arg_1)
        return game_1EDDB30(arg_1, 2084597891, arg_2);
    else
        return 0;
}

// Swaps a limit value in the bank box definition between 2000000000 and -1.
int64 toggle_bank_box_limit(int arg_1) {
    int64 box_definition, box_definition_2, value_1, result, value_2, value_3, value_4, value_5, value_6;

    box_definition = find_box_definition_by_hash(0x7C407083u);
    box_definition_2 = box_definition;
    if (box_definition)
        value_1 = AT(uint64, box_definition, 72);
    else
        value_1 = 0;
    result = is_valid_pointer(value_1);
    value_2 = 0;
    value_3 = 0;
    if ((uint32)result) {
        LOW8(value_2) = arg_1 == 0;
        LOW8(value_3) = arg_1 != 0;
        value_4 = 0;
        value_5 = -value_3 | 0x77359400;
        value_6 = -value_2 | 0x77359400;
        result = 16 * (uint32)AT(uint16, box_definition_2, 80);
        while ((uint32)result != value_4) {
            if (*(uint32 *)(value_1 + value_4 + 8) == -1934561729 && AT(uint64, value_1, value_4) == value_5)
                AT(uint64, value_1, value_4) = value_6;
            value_4 += 16;
        }
    }
    return result;
}

// Returns the entry of a box list whose id matches.
int64 find_box_by_id(int64 arg_1, int arg_2) {
    int64 value_1, value_2, value_3, value_4;

    if ((uint32)is_valid_pointer(arg_1)) {
        value_1 = AT(uint64, arg_1, 8);
        if ((uint32)is_valid_pointer(value_1)) {
            value_2 = AT(uint16, arg_1, 16);
            value_3 = 0;
            while (value_2 != value_3) {
                value_4 = *(uint64 *)(value_1 + 8 * value_3++);
                if ((uint32)get_box_id(value_4) == arg_2)
                    return value_4;
            }
        }
    }
    return 0;
}

// Runs a bank transaction between two boxes and logs it.
int64 move_money_between_boxes(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int arg_6) {
    int value_1, value_5, submit, submit_2, box_id, box_id_2, value_10;
    int64 value_2, value_3, value_4, value_7, value_8, value_9, scratch_record_3, value_11;
    int128 wide_1;
    uint32 value_6, value_12;
    void *current_money_transfer_result;
    uint64 *scratch_record;
    void *pointer_1;
    uint64 *scratch_record_2;
    uint64 buffer_1[7];

    value_10 = arg_6;
    value_11 = arg_5;
    scratch_record_3 = get_scratch_record(arg_1);
    current_money_transfer_result = 0;
    value_8 = arg_1;
    value_1 = 0;
    value_2 = game_24D84B0(arg_1, 0, 2650930603LL, 0);
    value_12 = arg_4;
    value_9 = arg_3;
    value_7 = arg_2;
    LOW8(value_3) = value_2 == 0 || arg_2 == 0;
    if ((uint8)value_3) {
        scratch_record_2 = (uint64 *)scratch_record_3;
        LOW8(value_1) = value_2 != 0;
    } else {
        buffer_1[0] = GAME_A65D680;
        buffer_1[1] = 0;
        buffer_1[2] = 2650930603LL;
        wide_1 = AT(uint128, arg_2, 32);
        scratch_record = (uint64 *)scratch_record_3;
        pointer_1 = (void *)(scratch_record_3 + 320);
        *(uint128 *)&buffer_1[3] = wide_1;
        buffer_1[5] = arg_3;
        buffer_1[6] = arg_4;
        memcpy((uint128 *)(scratch_record_3 + 320), (char *)buffer_1, 0x38u);
        current_money_transfer_result = pointer_1;
        value_1 = (uint8)game_5AC4680(value_2, pointer_1, 0);
        scratch_record_2 = scratch_record;
    }
    if (value_11 && value_1) {
        value_4 = value_11;
        *scratch_record_2 = AT(uint64, value_11, 32);
        scratch_record_2[1] = AT(uint64, value_4, 40);
        game_5AC4C30(&money_transfer_result, value_12, value_9, scratch_record_2, value_10, 0, -1644036693, (*(uint64 *)GAME_E0ECE20),
                     (*(uint64 *)GAME_E0ECE28), 0, 1);
        current_money_transfer_result = &money_transfer_result;
        value_1 = (uint8)game_5AC4F00(value_2, &money_transfer_result, 0);
        game_24D4BE0(&money_transfer_result);
    }
    value_5 = value_9;
    if (value_1) {
        submit = submit_or_discard_transaction(value_8, value_2, value_3);
        value_6 = value_12;
        submit_2 = submit;
    } else {
        value_6 = value_12;
        submit_2 = 0;
        if (value_2) {
            game_3E19EA0(value_2, current_money_transfer_result, value_3, scratch_record_2);
            game_24D4FF0(value_2);
        }
    }
    if (value_7)
        box_id = get_box_id(AT(uint64, value_7, 48));
    else
        box_id = 0;
    box_id_2 = get_box_id(value_11);
    return write_log_line("bank: %d of %x from box %x to %x, txn %u", value_5, value_6, box_id, box_id_2, submit_2);
}

// Returns the id from a box's definition pointer, or zero.
int64 get_box_id(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    if ((uint32)is_valid_pointer(arg_1)) {
        value_2 = AT(uint64, arg_1, 56);
        if ((uint32)is_valid_pointer(value_2))
            return AT(uint32, value_2, 8);
    }
    return value_1;
}

// Times repeated bank transfers, backing off when the balance key stays unchanged.
int64 repeat_bank_top_up(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 arg_5) {
    int value_1, value_5;
    int64 value_2, value_3, value_4, result;
    bool value_6, value_7;
    uint32 value_8;

    value_1 = 0;
    value_2 = AT(uint64, arg_2, 24);
    value_3 = bank_and_items_long_2edd68 ^ value_2;
    value_4 = AT(uint64, arg_2, 40) ^ bank_and_items_long_2edd60;
    bank_and_items_long_2edd60 = AT(uint64, arg_2, 40);
    value_5 = 30;
    bank_and_items_long_2edd68 = value_2;
    value_6 = (value_4 | value_3) == 0;
    result = 1800;
    if (value_6)
        value_1 = bank_and_items_int_2edd70 + 1;
    bank_and_items_int_2edd70 = value_1;
    value_7 = value_1 < 3;
    value_8 = value_1 - 3;
    if (!value_7)
        value_5 = 1800;
    int_2edb8c = menu_frame_counter + value_5;
    if (value_8 <= 0xFFFFFFFD)
        return move_money_between_boxes(arg_1, arg_2, arg_3, 0x7C407083u, arg_4, arg_5);
    return result;
}

// Binary searches the 104 byte definition table for a hash.
int64 find_box_definition_by_hash(uint32 arg_1) {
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
        value_6 = AT(uint32, value_1, value_5);
        if (value_6 == arg_1)
            return value_5 + value_1;
        if (value_6 > arg_1)
            value_2 = value_4 - 1;
        else
            value_3 = value_4 + 1;
    }
    return result;
}

// ============================================================================
//  Transactions
// ============================================================================

// Returns a transaction's id if the game accepts it, otherwise releases it.
int64 submit_or_discard_transaction(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    uint32 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_2) {
        if (AT(int, arg_2, 364) > 0 && (uint8)game_22C3C60(arg_1, arg_2)) {
            return AT(uint32, arg_2, 8);
        } else {
            game_3E19EA0(arg_2, arg_2, arg_3, value_1);
            game_24D4FF0(arg_2);
        }
    }
    return value_2;
}

// Logs and shows why an item could not be placed in the world.
int64 report_item_drop_failure(int arg_1, int arg_2) {
    const char *text;
    char *text_2;
    uint8 *text_3;
    uint8 *text_4;

    text = "spawner gave up (spo lines)";
    text_2 = "Could not place it here: choose Spawn to: Inventory";
    if (!arg_2) {
        text_2 = "The game has no world object for this one: choose Spawn to: Inventory";
        text = "no world form";
    }
    write_log_line("cons drop %x: %s", (uint32)arg_1, text, "no world form");
    text_3 = translate_text(text_2);
    set_game_text_translated(text_3);
    text_4 = translate_text(text_2);
    return show_refusal_message(text_4);
}

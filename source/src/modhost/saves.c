// ============================================================================
//  Saves
//  Saves of the game, kept safe while mods are on.
//
//  In this file:
//    Saves                                        13
// ============================================================================

#include "functions.h"

// ============================================================================
//  Saves
// ============================================================================

extern _UNKNOWN inside_6bb94;

// Refuses quietly if already reported, else reports. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 hold_game_saves_start(int arg_1) {
    int value_1, value_2, value_3, value_4, value_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    if (!arg_1 || saves_byte_366470)
        continue_at(inside_6bb94);
    return refuse_hold_game_saves(*(int64 *)&arg_1, value_3, value_1, value_2, value_4, value_5);
}

// Logs that the game's saves cannot be held back.
int64 refuse_hold_game_saves(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    saves_byte_366470 = 1;
    write_log_line_cc1cc(aHoldgamesavesR, arg_2, arg_3, arg_4, arg_5, arg_6);
    return 0xFFFFFFFFLL;
}

// Returns the message that saves cannot be copied on PS5.
int64 report_saves_not_supported(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(aTheSavesCanTBe, arg_1, arg_2);
}

// Copies an empty string into the caller's buffer.
int64 get_empty_save_text(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(&data_15b0c2, arg_1, arg_2);
}

// Probably: returns zero, placed among the save functions.
int64 return_no_save_stub(void) {
    return 0;
}

// Probably: returns zero, placed among the save functions.
int64 return_no_save_copy_stub(void) {
    return 0;
}

// Probably: returns zero, placed among the save functions.
int64 return_no_save_restore_stub(void) {
    return 0;
}

// Empties the output text and returns zero.
int64 clear_save_text_and_fail(int64 arg_1, int64 arg_2, int64 arg_3) {
    copy_text_to_buffer(&data_15b0c2, arg_2, arg_3);
    return 0;
}

// Refuses to keep script data in story saves and logs once.
int64 PC_CALL refuse_vise_save_data(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    uint32 *pointer_1;
    uint32 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_3)
        *(uint64 *)arg_3 = 0;
    if (pointer_1)
        *pointer_1 = 0;
    if (pointer_2)
        *pointer_2 = 0;
    if (!saves_byte_3b5f10) {
        saves_byte_3b5f10 = 1;
        write_log_line_cc1cc(aRefusedDataOfA, value_1, arg_2);
    }
    return 7;
}

extern _UNKNOWN inside_9ba04;

// Returns the refusal only if it was already logged. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 refuse_vise_save_again(void) {
    if (saves_byte_3b5f10)
        continue_at(inside_9ba04);
    return refuse_vise_save_write();
}

// Marks the refusal and returns error 7.
int64 PC_CALL refuse_vise_save_write() {
    saves_byte_3b5f10 = 1;
    write_log_line_cc1cc(aRefusedDataOfA);
    return 7;
}

extern _UNKNOWN inside_9bac1;

// Clears the output and refuses if already refused. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 refuse_vise_save_read(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    if (saves_byte_3b5f10)
        continue_at(inside_9bac1);
    return return_save_refused_error();
}

// Marks the refusal and returns error 7.
int64 PC_CALL return_save_refused_error() {
    saves_byte_3b5f10 = 1;
    write_log_line_cc1cc(aRefusedDataOfA);
    return 7;
}

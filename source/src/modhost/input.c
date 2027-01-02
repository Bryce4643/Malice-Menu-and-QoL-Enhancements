// ============================================================================
//  Input
//  Controller and keyboard for the mods.
//
//  In this file:
//    Input                                        159
// ============================================================================

#include "functions.h"

// ============================================================================
//  Input
// ============================================================================

// Repeating task that reschedules itself each time.
int64 run_hotkey_tick(void) {
    int64 result;

    update_phone_events();
    dispatch_queued_events();
    LOW8(result) = schedule_tick_callback(run_hotkey_tick, 0);
    return result;
}

// Marks a virtual key as down, skipping controller and modifier ranges.
void mark_key_down_state(uint32 arg_1) {
    if (arg_1 <= 0xFF && arg_1 - 255 >= 0xFFFFFF09 && arg_1 - 195 >= 0x18 && (uint32)(uint8)arg_1 - 16 >= 3 &&
        (uint32)(uint8)arg_1 - 91 >= 3 && arg_1 - 166 <= 0xFFFFFFF9) {
        input_data_21aa00[arg_1] = 1;
    }
}

// Records a key as used by mods when key tracking is on.
void mark_key_read_by_mods(uint32 arg_1) {
    if (arg_1 <= 0xFF && input_byte_21ab00 && arg_1 - 255 >= 0xFFFFFF09 && arg_1 - 195 >= 0x18 && (uint32)(uint8)arg_1 - 16 >= 3 &&
        (uint32)(uint8)arg_1 - 91 >= 3 && arg_1 - 166 <= 0xFFFFFFF9) {
        input_data_21aa00[arg_1] = 1;
    }
}

// Turns the recording of used keys on or off.
void set_key_tracking_enabled(char arg_1) {
    input_byte_21ab00 = arg_1;
}

// Marks a key as down and keeps it for 15 frames.
void latch_key_press(uint32 arg_1) {
    if (arg_1 <= 0xFF && arg_1 - 255 >= 0xFFFFFF09 && arg_1 - 195 >= 0x18 && (uint32)(uint8)arg_1 - 16 >= 3 &&
        (uint32)(uint8)arg_1 - 91 >= 3 && arg_1 - 166 <= 0xFFFFFFF9) {
        input_data_21aa00[arg_1] = 1;
        input_data_21ab10[arg_1] = 15;
    }
}

// Counts the keys mods use and assigns them to 15 controller slots.
int64 assign_mod_keys_to_buttons(void) {
    int64 value_1, value_2, value_3, value_11, value_12, key_name_entry, value_13, value_15;
    Vec128 vector_1, vector_2, vector_3, vector_4, si128, vector_5, vector_6;
    int value_4, default_slot, default_slot_2, default_slot_3, value_14, default_slot_4;
    int16 epi16, value_5, value_6, value_7, value_8, value_9;
    uint64 value_10;
    uint32 value_16;
    char *button_map_entry;

    value_1 = 0;
    vector_1 = AS(Vec128, 0);
    vector_2 = AS(Vec128, 0);
    do {
        vector_1 = mm_add_epi32(
            mm_unpacklo_epi16(mm_unpacklo_epi8(mm_loadl_epi64((const Vec128 *)&input_data_21aa00[value_1 + 8]), (Vec128)0LL), (Vec128)0LL),
            mm_add_epi32(
                mm_unpacklo_epi16(mm_unpacklo_epi8(mm_load_si128((const Vec128 *)&input_data_21aa00[value_1]), (Vec128)0LL), (Vec128)0LL),
                vector_1));
        vector_2 = mm_add_epi32(
            mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(*(uint32 *)&input_data_21aa00[value_1 + 12]), (Vec128)0LL), (Vec128)0LL),
            mm_add_epi32(
                mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(*(uint32 *)&input_data_21aa00[value_1 + 4]), (Vec128)0LL), (Vec128)0LL),
                vector_2));
        value_1 += 16;
    } while (value_1 != 256);
    vector_3 = mm_add_epi32(vector_2, vector_1);
    vector_4 = mm_add_epi32(mm_shuffle_epi32(vector_3, 238), vector_3);
    value_2 = (uint32)mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_4, 85), vector_4));
    if ((uint32)(value_2 - 1) <= 0xB) {
        value_3 = 0;
        si128 = mm_load_si128((const Vec128 *)&input_block_16c410);
        do {
            vector_5 = mm_load_si128((const Vec128 *)&input_data_21ab10[value_3]);
            vector_6 = mm_andnot_si128(mm_cmpeq_epi8(mm_load_si128((const Vec128 *)&input_data_21aa00[value_3]), (Vec128)0LL),
                                       mm_cmpeq_epi8(mm_min_epu8(vector_5, si128), vector_5));
            if ((vector_6.m128i_i8[0] & 1) != 0)
                input_data_21ab10[value_3] = mm_cvtsi128_si32(vector_5) + 1;
            value_4 = mm_cvtsi128_si32(vector_6);
            if ((value_4 & 0x100) != 0)
                input_data_21ab10[value_3 + 1] = ((uint16)mm_cvtsi128_si32(vector_5) >> 8) + 1;
            if ((value_4 & 0x10000) != 0)
                input_data_21ab10[value_3 + 2] = ((uint32)mm_cvtsi128_si32(vector_5) >> 16) + 1;
            if ((value_4 & 0x1000000) != 0)
                input_data_21ab10[value_3 + 3] = ((uint32)mm_cvtsi128_si32(vector_5) >> 24) + 1;
            epi16 = mm_extract_epi16(vector_6, 2);
            if ((epi16 & 1) != 0)
                input_data_21ab10[value_3 + 4] = mm_extract_epi16(vector_5, 2) + 1;
            if ((epi16 & 0x100) != 0)
                input_data_21ab10[value_3 + 5] = ((uint16)mm_extract_epi16(vector_5, 2) >> 8) + 1;
            value_5 = mm_extract_epi16(vector_6, 3);
            if ((value_5 & 1) != 0)
                input_data_21ab10[value_3 + 6] = mm_extract_epi16(vector_5, 3) + 1;
            if ((value_5 & 0x100) != 0)
                input_data_21ab10[value_3 + 7] = ((uint16)mm_extract_epi16(vector_5, 3) >> 8) + 1;
            value_6 = mm_extract_epi16(vector_6, 4);
            if ((value_6 & 1) != 0)
                input_data_21ab10[value_3 + 8] = mm_extract_epi16(vector_5, 4) + 1;
            if ((value_6 & 0x100) != 0)
                input_data_21ab10[value_3 + 9] = ((uint16)mm_extract_epi16(vector_5, 4) >> 8) + 1;
            value_7 = mm_extract_epi16(vector_6, 5);
            if ((value_7 & 1) != 0)
                input_data_21ab10[value_3 + 10] = mm_extract_epi16(vector_5, 5) + 1;
            if ((value_7 & 0x100) != 0)
                input_data_21ab10[value_3 + 11] = ((uint16)mm_extract_epi16(vector_5, 5) >> 8) + 1;
            value_8 = mm_extract_epi16(vector_6, 6);
            if ((value_8 & 1) != 0)
                input_data_21ab10[value_3 + 12] = mm_extract_epi16(vector_5, 6) + 1;
            if ((value_8 & 0x100) != 0)
                input_data_21ab10[value_3 + 13] = ((uint16)mm_extract_epi16(vector_5, 6) >> 8) + 1;
            value_9 = mm_extract_epi16(vector_6, 7);
            if ((value_9 & 1) != 0)
                input_data_21ab10[value_3 + 14] = mm_extract_epi16(vector_5, 7) + 1;
            if ((value_9 & 0x100) != 0)
                input_data_21ab10[value_3 + 15] = ((uint16)mm_extract_epi16(vector_5, 7) >> 8) + 1;
            value_3 += 16;
        } while (value_3 != 256);
    }
    if ((uint32)value_2) {
        value_10 = 0;
        value_16 = 0;
        while (1) {
            if (!input_data_21aa00[value_10] || input_data_21ab10[value_10] < 0xFu ||
                value_10 == *((uint32 *)get_button_map_entry(0) + 1) || value_10 == (uint8)input_byte_21ac10[0])
                goto LABEL_41;
            value_11 = 1;
            do {
                value_12 = value_11;
                if (value_11 == 15)
                    break;
                if (value_10 == *((uint32 *)get_button_map_entry(value_11) + 1))
                    break;
                value_11 = value_12 + 1;
            } while (value_10 != (uint8)input_byte_21ac10[value_12]);
            if ((uint64)(value_12 - 1) < 0xE)
                goto LABEL_41;
            key_name_entry = lookup_key_name_entry(value_10);
            if (key_name_entry) {
                default_slot = find_default_slot_of_key(AT(uint32, key_name_entry, 4));
                if (input_byte_21ac10[default_slot])
                    goto LABEL_41;
                default_slot_2 = default_slot;
                button_map_entry = get_button_map_entry(default_slot);
                default_slot_3 = default_slot_2;
                if (input_data_21ab10[*((uint32 *)button_map_entry + 1)] > 0xEu || default_slot_2 < 0)
                    goto LABEL_41;
            } else {
                value_15 = value_2;
                value_13 = 0;
                while (1) {
                    value_14 = *(uint32 *)((char *)&input_data_1847c0 + value_13);
                    default_slot_4 = find_default_slot_of_key(value_14);
                    if (!input_byte_21ac10[default_slot_4] &&
                        input_data_21ab10[*((uint32 *)get_button_map_entry(default_slot_4) + 1)] <= 0xEu)
                        break;
                    value_13 += 4;
                    if (value_13 == 60) {
                        value_2 = value_15;
                        goto LABEL_41;
                    }
                }
                default_slot_3 = find_default_slot_of_key(value_14);
                value_2 = value_15;
                if (default_slot_3 < 0)
                    goto LABEL_41;
            }
            input_byte_21ac10[default_slot_3] = value_10;
            value_16 |= 1 << default_slot_3;
        LABEL_41:
            if (value_10++ >= 0xFF) {
                memset();
                return value_16;
            }
        }
    }
    return 0;
}

// Returns the key assigned to a controller slot.
int64 get_slot_assigned_key(int arg_1) {
    return (uint8)input_byte_21ac10[arg_1];
}

// Returns the controller slot holding a key, or -1.
int64 find_slot_of_key(int arg_1) {
    int64 result;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    result = 0;
    if ((uint8)input_byte_21ac10 != arg_1) {
        result = 1;
        if ((uint8)input_byte_21ac11 != arg_1) {
            result = 2;
            if ((uint8)input_byte_21ac12 != arg_1) {
                result = 3;
                if ((uint8)input_byte_21ac13 != arg_1) {
                    result = 4;
                    if ((uint8)input_byte_21ac14 != arg_1) {
                        result = 5;
                        if ((uint8)input_byte_21ac15 != arg_1) {
                            result = 6;
                            if ((uint8)input_byte_21ac16 != arg_1) {
                                result = 7;
                                if ((uint8)input_byte_21ac17 != arg_1) {
                                    result = 8;
                                    if ((uint8)input_byte_21ac18 != arg_1) {
                                        result = 9;
                                        if ((uint8)input_byte_21ac19 != arg_1) {
                                            result = 10;
                                            if ((uint8)input_byte_21ac1a != arg_1) {
                                                result = 11;
                                                if ((uint8)input_byte_21ac1b != arg_1) {
                                                    result = 12;
                                                    if ((uint8)input_byte_21ac1c != arg_1) {
                                                        result = 13;
                                                        if ((uint8)input_byte_21ac1d != arg_1)
                                                            return (uint8)input_byte_21ac1e != arg_1 ? -1 : 0xE;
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
            }
        }
    }
    return result;
}

// Tells whether a virtual key has a fixed name entry.
bool has_key_name_entry(int64 arg_1) {
    return lookup_key_name_entry(arg_1) != 0;
}

// Returns the table entry for a special virtual key code.
int64 lookup_key_name_entry(int arg_1) {
    int64 result;

    result = 0;
    switch (arg_1) {
    case 8:
        result = 64;
        goto LABEL_16;
    case 9:
        result = 56;
        goto LABEL_16;
    case 13:
        result = 32;
        goto LABEL_16;
    case 27:
        result = 40;
        goto LABEL_16;
    case 32:
        result = 48;
        goto LABEL_16;
    case 37:
        result = 24;
        goto LABEL_16;
    case 38:
        goto LABEL_16;
    case 39:
        result = 8;
        goto LABEL_16;
    case 40:
        result = 16;
        goto LABEL_16;
    case 96:
        result = 112;
        goto LABEL_16;
    case 98:
        result = 88;
        goto LABEL_16;
    case 100:
        result = 96;
        goto LABEL_16;
    case 101:
        result = 104;
        goto LABEL_16;
    case 102:
        result = 80;
        goto LABEL_16;
    case 104:
        result = 72;
    LABEL_16:
        result += (int64)&input_data_184800;
        break;
    default:
        return result;
    }
    return result;
}

// Writes a readable name of a key, such as Num or Key with its number. Careful: this C does not know where the
// original gets xmm0_8 from; the ELF uses the exact code.
double format_key_name(uint32 arg_1, int64 arg_2, uint32 arg_3) {
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    measure_text_length_import();
    return result;
}

// Stops key tracking after a stack check.
int64 reset_key_tracking(void) {
    int64 result;

    memset();
    memset();
    result = memset();
    input_byte_21ab00 = 0;
    return result;
}

// Compares a key with the 15 default assignments and returns the slot.
int64 find_default_slot_of_key(int arg_1) {
    uint32 value_1;

    value_1 = 0;
    if (*(uint32 *)get_button_map_entry(0) != arg_1) {
        value_1 = 1;
        if (*(uint32 *)get_button_map_entry(1) != arg_1) {
            value_1 = 2;
            if (*(uint32 *)get_button_map_entry(2) != arg_1) {
                value_1 = 3;
                if (*(uint32 *)get_button_map_entry(3) != arg_1) {
                    value_1 = 4;
                    if (*(uint32 *)get_button_map_entry(4) != arg_1) {
                        value_1 = 5;
                        if (*(uint32 *)get_button_map_entry(5) != arg_1) {
                            value_1 = 6;
                            if (*(uint32 *)get_button_map_entry(6) != arg_1) {
                                value_1 = 7;
                                if (*(uint32 *)get_button_map_entry(7) != arg_1) {
                                    value_1 = 8;
                                    if (*(uint32 *)get_button_map_entry(8) != arg_1) {
                                        value_1 = 9;
                                        if (*(uint32 *)get_button_map_entry(9) != arg_1) {
                                            value_1 = 10;
                                            if (*(uint32 *)get_button_map_entry(10) != arg_1) {
                                                value_1 = 11;
                                                if (*(uint32 *)get_button_map_entry(11) != arg_1) {
                                                    value_1 = 12;
                                                    if (*(uint32 *)get_button_map_entry(12) != arg_1) {
                                                        value_1 = 13;
                                                        if (*(uint32 *)get_button_map_entry(13) != arg_1)
                                                            return *(uint32 *)get_button_map_entry(14) != arg_1 ? -1 : 0xE;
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
            }
        }
    }
    return value_1;
}

// Stores two function pointers for the controller.
void set_pad_functions(int64 arg_1, int64 arg_2) {
    input_long_21ac20 = arg_1;
    input_long_21ac28 = arg_2;
}

// Stores a function and data pointer for the controller.
void set_pad_data_source(int64 arg_1, void *pointer_1) {
    input_long_21ac30 = arg_1;
    input_pointer_21ac38 = pointer_1;
}

// Flags an event and stores the current time in milliseconds.
int64 note_menu_open_time(void) {
    int64 result;

    input_byte_21ac40 = 1;
    result = get_elapsed_milliseconds();
    input_int_21ac44 = result;
    return result;
}

// Returns whether the first flag was set within the last half second.
int64 is_menu_recently_open(void) {
    int64 result;

    if (input_byte_21ac40 != 1)
        return 0;
    LOW8(result) = is_menu_open_time_recent();
    return result;
}

// Tells whether less than 500 ms passed since the stored time.
bool is_menu_open_time_recent(void) {
    return (uint32)get_elapsed_milliseconds() - input_int_21ac44 < 0x1F4;
}

// Stores a callback given at host start.
void set_pad_report_callback(int64 arg_1) {
    input_long_21ac48 = arg_1;
}

// Stores the function that sends key events.
void set_key_event_sender(int64 arg_1) {
    input_long_21ac50 = arg_1;
}

// Stores one input callback pointer.
void set_input_block_callback(int64 arg_1) {
    input_long_21ac58 = arg_1;
}

// Flags a block and stores the current time.
int64 note_keyboard_block_time(void) {
    int64 result;

    input_byte_21ac60 = 1;
    result = get_elapsed_milliseconds();
    input_int_21ac64 = result;
    return result;
}

// Flags a second block and stores the current time.
int64 note_mouse_block_time(void) {
    int64 result;

    input_byte_21ac68 = 1;
    result = get_elapsed_milliseconds();
    input_int_21ac6c = result;
    return result;
}

// Tells whether the second time stamp is younger than 500 ms.
bool is_second_block_recent(void) {
    return (uint32)get_elapsed_milliseconds() - input_int_21ac6c < 0x1F4;
}

// True when either block was set within the last half second.
bool is_input_blocked_recently(void) {
    uint32 elapsed_milliseconds;
    bool result;

    if (input_byte_21ac60 != 1)
        return input_byte_21ac68 == 1 && (uint32)get_elapsed_milliseconds() - input_int_21ac6c < 0x1F4;
    elapsed_milliseconds = get_elapsed_milliseconds() - input_int_21ac64;
    result = 1;
    if (elapsed_milliseconds >= 0x1F4)
        return input_byte_21ac68 == 1 && (uint32)get_elapsed_milliseconds() - input_int_21ac6c < 0x1F4;
    return result;
}

// Returns the freshness of the first block when it was set.
int64 is_first_block_active(void) {
    int64 result;

    if (input_byte_21ac60 != 1)
        return 0;
    LOW8(result) = is_first_block_recent();
    return result;
}

// Tells whether the first time stamp is younger than 500 ms.
bool is_first_block_recent(void) {
    return (uint32)get_elapsed_milliseconds() - input_int_21ac64 < 0x1F4;
}

// Marks that mods read the pad and records the key.
int64 latch_pressed_key(int64 arg_1) {
    int64 result;

    input_byte_21ac70 = 1;
    latch_key_press(arg_1);
    return result;
}

// Returns whether a key is down, from the keyboard or its controller slot.
uint8 is_mod_key_held(int64 arg_1) {
    bool is_typed_key_down_2;
    uint8 result;
    int to_button_index;
    int value_1;

    is_typed_key_down_2 = is_typed_key_down(arg_1);
    result = 1;
    if (!is_typed_key_down_2) {
        mark_key_down_state(arg_1);
        to_button_index = map_key_to_button_index(arg_1);
        if (to_button_index < 0) {
            return 0;
        } else {
            input_byte_21ac70 = 1;
            value_1 = (uint16)input_short_21ac72;
            return _bittest(&value_1, to_button_index);
        }
    }
    return result;
}

// Returns the Windows-style down and pressed bits of a key.
int64 read_mod_key_state(uint32 arg_1) {
    bool is_typed_key_down_2;
    int64 result;
    int to_button_index, value_2, value_3;
    uint32 to_button_index_2;
    int64 value_1;

    is_typed_key_down_2 = is_typed_key_down(arg_1);
    result = 32769;
    if (!is_typed_key_down_2) {
        mark_key_down_state(arg_1);
        to_button_index = map_key_to_button_index(arg_1);
        if (to_button_index < 0) {
            return 0;
        } else {
            input_byte_21ac70 = 1;
            to_button_index_2 = to_button_index;
            value_1 = *((uint32 *)get_button_map_entry(to_button_index) + 1) != arg_1;
            value_2 = (uint16)input_short_21ac72;
            value_3 = *((uint16 *)&input_int_21ac74 + value_1);
            result = (_bittest(&value_2, to_button_index_2) << 15) | (uint32)_bittest(&value_3, to_button_index_2);
            *((uint16 *)&input_int_21ac74 + value_1) = value_3 & ~(1 << to_button_index_2);
        }
    }
    return result;
}

// Returns the down and toggle bits of a key.
int64 read_mod_key_toggle_state(int64 arg_1) {
    int to_button_index, to_button_index_2;
    bool is_typed_key_down_2;
    int value_1, value_2, value_3, value_4;

    to_button_index = map_key_to_button_index(arg_1);
    is_typed_key_down_2 = is_typed_key_down(arg_1);
    value_1 = 0x8000;
    if (!is_typed_key_down_2) {
        mark_key_down_state(arg_1);
        to_button_index_2 = map_key_to_button_index(arg_1);
        if (to_button_index_2 < 0) {
            value_1 = 0;
        } else {
            input_byte_21ac70 = 1;
            value_2 = (uint16)input_short_21ac72;
            value_1 = _bittest(&value_2, to_button_index_2) << 15;
        }
    }
    value_3 = 1;
    if ((uint32)arg_1 != 144) {
        if (to_button_index < 0) {
            value_3 = 0;
        } else {
            value_4 = (uint16)input_short_21ac78;
            value_3 = _bittest(&value_4, to_button_index);
        }
    }
    return value_1 | (uint32)value_3;
}

// Each tick turns controller buttons into the keys the mods use and logs assignments. Careful: this C does not
// know where the original gets rdx from; the ELF uses the exact code.
int64 update_controller_key_mapping(vec_f4 vector_1_in, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                                    double amount_6, double amount_7) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int keys_to_buttons, pad_button_bits, value_6, held_buttons_3, value_9, value_10, value_11, elapsed_milliseconds, new_button_presses,
        new_button_presses_2, value_15, new_button_presses_3, elapsed_milliseconds_2, elapsed_milliseconds_3;
    uint32 i, slot_assigned_key, held_buttons, held_buttons_2, value_3, value_5, j;
    int64 mapping_capture_flag, value_7, result;
    char value_2, keys_to_buttons_2, value_13, value_16, value_17;
    uint64 value_4, evaluate_controller_combination_2, menu_modifier_combo;
    uint8 mapping_capture_flag_2;
    bool value_14, value_18;
    int64 (**value_1)(void);
    void (*value_8)(int128 *);
    int64 (*value_12)(void);
    uint32 value_19; // r12^4
    uint64 value_20;
    char mapping_capture_flag_3;
    char value_21;
    int64 k;
    int128 wide_1;
    int16 value_22;
    int64 mapping_capture_flag_4;
    uint64 value_23;
    int64 (**value_24)(void);
    int64 value_25;
    int evaluate_controller_combination_3;
    char value_26;
    char value_27;
    char value_28;
    bool value_29;
    char value_30;
    char value_31;
    int keys_to_buttons_3;

    // Never set in the original either: leftovers of the registers.
    value_20 = 0;
    process_recorded_key_hints(*(double *)vector_1.m128_u64, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7);
    set_key_tracking_enabled(input_long_21ac50 != 0);
    keys_to_buttons = (uint16)assign_mod_keys_to_buttons();
    for (i = 0; i != 15; ++i) {
        if (_bittest(&keys_to_buttons, i)) {
            slot_assigned_key = get_slot_assigned_key(i);
            format_key_name(slot_assigned_key, &value_25, 0x18u);
            get_button_map_entry(i);
            measure_text_length_import();
            write_log_line(&wide_1);
            if (!has_key_name_entry(slot_assigned_key)) {
                get_button_map_entry(i);
                measure_text_length_import();
                queue_screen_message(&wide_1);
            }
        }
    }
    if (input_long_21ac58) {
        LOW8(keys_to_buttons) = 1;
        value_1 = 0;
        mapping_capture_flag = 0;
        if ((uint8)input_long_21ac58()) {
            value_2 = 1;
            goto LABEL_23;
        }
        value_2 = 1;
        if (input_byte_21ac7a)
            goto LABEL_23;
    } else if (input_byte_21ac7a) {
        LOW8(keys_to_buttons) = 1;
        value_1 = 0;
        value_2 = 1;
    LABEL_22:
        mapping_capture_flag = 0;
        goto LABEL_23;
    }
    if (input_long_21ac20) {
        value_1 = 0;
        if ((uint8)input_long_21ac20())
            value_1 = &input_long_21ac20;
        if (value_1)
            goto LABEL_19;
    }
    LOW8(keys_to_buttons) = 1;
    if (!input_long_21ac30 || !(uint8)input_long_21ac30()) {
        value_1 = 0;
        value_2 = 0;
        goto LABEL_22;
    }
    value_1 = &input_long_21ac30;
LABEL_19:
    keys_to_buttons = 0;
    mapping_capture_flag = (uint32)get_mapping_capture_flag();
    value_2 = 0;
LABEL_23:
    keys_to_buttons_3 = keys_to_buttons;
    value_24 = value_1;
    if (input_long_21ac50 || input_byte_21ac70 == 1) {
        held_buttons = read_held_buttons();
        held_buttons_2 = held_buttons & 0xFFFFFEFC;
        if (!(uint8)mapping_capture_flag)
            held_buttons_2 = held_buttons;
        pad_button_bits = get_pad_button_bits() & 0x100;
        value_3 = pad_button_bits | held_buttons_2 & 0xFFFFFEFF;
        if (value_2 || (uint8)get_new_frame_flag()) {
            LOW16(value_4) = take_combo_button_bits(value_3);
            value_5 = 0;
        } else {
            elapsed_milliseconds_3 = get_elapsed_milliseconds();
            menu_modifier_combo = update_menu_modifier_combo(value_3, elapsed_milliseconds_3);
            mapping_capture_flag_4 = mapping_capture_flag;
            value_19 = HIGH32(menu_modifier_combo);
            value_23 = value_20;
            value_5 = WORD1(value_20);
            value_4 = HIGH32(value_20);
            block_keys_for_frames(menu_modifier_combo);
            mapping_capture_flag_3 = mapping_capture_flag_4;
            consume_button_presses(value_19);
            value_21 = ((value_23 & 1) == 0) | mapping_capture_flag_3;
            if (pad_button_bits && !value_21 && input_byte_21ac68 == 1 && (uint32)get_elapsed_milliseconds() - input_int_21ac6c <= 0x1F3) {
                input_byte_21ac84 = 1;
            } else if (!value_21) {
                clear_consumed_buttons(256);
                release_keys_for_frames(256);
            }
        }
        value_6 = (uint16)value_4;
        for (j = 0; j != 15; ++j) {
            if (_bittest(&value_6, j))
                set_controller_key_down(j, 1);
            if ((value_5 & (1 << j)) != 0)
                set_controller_key_down(j, 0);
        }
    }
    value_7 = (int64)value_24;
    keys_to_buttons_2 = keys_to_buttons_3;
    if (input_long_21ac88 && (int64(**)(void))input_long_21ac88 != value_24) {
        if ((uint8)get_mapping_capture_flag()) {
            value_8 = *(void (**)(int128 *))(input_long_21ac88 + 8);
            vector_1 = AS(Vec128, 0);
            wide_1 = 0;
            value_22 = 1;
            value_8(&wide_1);
        }
        reset_controller_mapping();
    }
    input_long_21ac88 = value_7;
    if (!keys_to_buttons_2) {
        held_buttons_3 = read_held_buttons();
        value_9 = held_buttons_3 | get_pad_button_bits();
        value_10 = input_int_21ac90;
        mapping_capture_flag_2 = get_mapping_capture_flag();
        parse_key_mapping_entry(&wide_1, (uint8 *)input_long_21ac48);
        input_int_21ac90 = value_9;
        if (latch_controller_combination(&wide_1, BYTE1(value_9) & 1)) {
            value_11 = (3 * (mapping_capture_flag_2 ^ 1) - 260) & ~value_10;
            *(double *)vector_1.m128_u64 = block_keys_for_frames(259);
            consume_button_presses(0x103u);
            elapsed_milliseconds = get_elapsed_milliseconds();
            evaluate_controller_combination_2 =
                evaluate_controller_combination(&wide_1, BYTE1(value_9) & 1, (value_9 & value_11) != 0, elapsed_milliseconds);
            value_12 = value_24[1];
            value_29 = (value_9 & value_11) != 0;
            value_13 = 0;
            value_14 = (evaluate_controller_combination_2 & 0x1000000000000LL) == 0 && value_29;
            mm_storel_ps((double *)&value_25, vector_1);
            evaluate_controller_combination_3 = evaluate_controller_combination_2;
            if (!value_14)
                value_13 = value_9;
            value_26 = BYTE4(evaluate_controller_combination_2) & 1;
            value_27 = BYTE5(evaluate_controller_combination_2) & 1 | ((uint8)(value_13 & 2) >> 1);
            value_28 = BYTE6(evaluate_controller_combination_2) & 1;
            value_30 = 0;
            value_31 = value_13 & 1;
            ((void (*)(int64 *))value_12)(&value_25);
            if (value_14)
                reset_controller_mapping();
        }
    }
    new_button_presses = read_new_button_presses();
    new_button_presses_2 = new_button_presses;
    value_15 = new_button_presses & ~input_int_21ac7c;
    input_int_21ac7c = new_button_presses;
    new_button_presses_3 = 0;
    if (!value_2)
        new_button_presses_3 = new_button_presses;
    record_latest_tick_number(new_button_presses_3);
    value_16 = input_byte_21ac84;
    result = (uint8)input_byte_21ac94;
    input_byte_21ac94 = input_byte_21ac84;
    input_byte_21ac84 = 0;
    if (((input_byte_21ac7a == 0) & (uint8)value_2) == 0) {
        value_17 = ((uint8)result == 0) & value_16;
        LOW32(wide_1) = value_15;
        if (input_byte_21ac60 != 1 || (elapsed_milliseconds_2 = get_elapsed_milliseconds(), value_18 = 1,
                                       (uint32)(elapsed_milliseconds_2 - input_int_21ac64) >= 0x1F4))
            value_18 = input_byte_21ac68 == 1 && (uint32)get_elapsed_milliseconds() - input_int_21ac6c < 0x1F4;
        BYTE4(wide_1) = value_18;
        BYTE5(wide_1) = value_17;
        result = feed_keyboard_to_mods(&wide_1, send_mod_key_event);
        input_byte_21ac7a = result;
        if ((uint8)result) {
            block_keys_for_frames(-1);
            result = consume_button_presses(0xFFFFFFFF);
        }
    }
    if (input_long_21ac50) {
        for (k = 0; k != 128; k += 8) {
            result = *(uint32 *)((char *)&input_data_184880 + k);
            if ((uint8)value_2 | ((value_15 & (uint32)result) == 0)) {
                if ((new_button_presses_2 & (uint32)result) == 0 && ((uint32)result & input_int_21ac80) != 0) {
                    input_int_21ac80 &= ~(uint32)result;
                    result = input_long_21ac50(*(uint32 *)((char *)&input_data_184880 + k + 4), 1, 0, 0, 0, 1, 1);
                }
            } else {
                input_int_21ac80 |= result;
                result = input_long_21ac50(*(uint32 *)((char *)&input_data_184880 + k + 4), 1, 0, 0, 0, 0, 0);
            }
        }
    }
    return result;
}

// Updates the bit of a slot and sends the matching key event.
int64 set_controller_key_down(uint32 arg_1, int arg_2) {
    uint32 value_1, slot_assigned_key;
    int64 result;
    char *button_map_entry;

    value_1 = 1 << arg_1;
    if (arg_2) {
        result = ~value_1 & (uint16)input_short_21ac72;
    } else {
        result = value_1 | (uint16)input_short_21ac72;
        input_int_21ac74 =
            mm_cvtsi128_si32(mm_or_si128(mm_shufflelo_epi16(mm_cvtsi32_si128(value_1), 0), mm_cvtsi32_si128(input_int_21ac74)));
        input_short_21ac78 ^= value_1;
    }
    input_short_21ac72 = result;
    if (input_long_21ac50) {
        button_map_entry = get_button_map_entry((uint8)arg_1);
        result = input_long_21ac50(*((uint32 *)button_map_entry + 1), 1, 0, 0, 0, (uint8)arg_2, (uint8)arg_2);
        if (!(uint8)arg_2) {
            input_long_21ac50(218, 1, 0, 0, 0, 0, 0);
            result = input_long_21ac50(218, 1, 0, 0, 0, 1, 1);
        }
        if (input_long_21ac50) {
            result = get_slot_assigned_key((uint8)arg_1);
            if ((uint32)result) {
                slot_assigned_key = get_slot_assigned_key((uint8)arg_1);
                result = input_long_21ac50(slot_assigned_key, 1, 0, 0, 0, (uint8)arg_2, (uint8)arg_2);
                if (!(uint8)arg_2) {
                    input_long_21ac50(218, 1, 0, 0, 0, 0, 0);
                    return input_long_21ac50(218, 1, 0, 0, 0, 1, 1);
                }
            }
        }
    }
    return result;
}

// Sends a key down or up event through the stored sender, adding a sync on release. Careful: this C does not
// know where the original gets rax from; the ELF uses the exact code.
void *send_mod_key_event(int64 arg_1, uint8 arg_2) {
    int64 value_1, value_2, value_3, value_4;
    int64 (*result)(uint64, uint64, uint64, uint64, uint64, uint64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    HIGH32(value_2) = HIGH32(value_1);
    result = input_long_21ac50;
    if (input_long_21ac50) {
        LOW32(value_2) = arg_2;
        result = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64, uint64))input_long_21ac50(arg_1, 1, 0, 0, 0, arg_2, value_2);
        if (!arg_2) {
            LOW32(value_3) = 0;
            input_long_21ac50(218, 1, 0, 0, 0, 0, value_3);
            LOW32(value_4) = 1;
            return (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64, uint64))input_long_21ac50(218, 1, 0, 0, 0, 1, value_4);
        }
    }
    return result;
}

// Fills a record with default controller values.
int64 get_default_pad_settings(int64 arg_1) {
    int64 result;

    result = arg_1;
    *(uint64 *)arg_1 = 0;
    AT(uint8, arg_1, 4) = 1;
    AT(uint128, arg_1, 8) = input_block_16b5a0;
    AT(uint32, arg_1, 24) = 2107936042;
    return result;
}

// Stores a controller settings record, keeping the type at least one.
int64 set_pad_settings(int128 *pointer_1) {
    int128 wide_1;

    wide_1 = *(int128 *)((char *)pointer_1 + 12);
    input_block_229110 = *pointer_1;
    *(int128 *)((char *)&input_block_229110 + 12) = wide_1;
    if (!BYTE4(input_block_229110))
        BYTE4(input_block_229110) = 1;
    input_byte_22912c = 1;
    return memset();
}

// Sets the defaults and copies them to the caller's record.
uint128 *get_pad_settings_or_default() {
    uint128 *result;

    *(uint64 *)&input_block_229110 = 0x100000000LL;
    *(int128 *)((char *)&input_block_229110 + 8) = input_block_16b5a0;
    input_int_229128 = 2107936042;
    input_byte_22912c = 1;
    *(uint128 *)((char *)result + 12) = *(int128 *)((char *)&input_block_229110 + 12);
    *result = input_block_229110;
    return result;
}

// Writes one button setting over fresh defaults.
int64 set_pad_button_setting(uint8 arg_1, int arg_2) {
    int64 result;

    *(uint64 *)&input_block_229110 = 0x100000000LL;
    *(int128 *)((char *)&input_block_229110 + 8) = input_block_16b5a0;
    input_int_229128 = 2107936042;
    input_byte_22912c = 1;
    result = arg_1;
    *((uint32 *)&input_block_229110 + arg_1 + 2) = arg_2;
    *(uint32 *)&input_byte_229130[4 * arg_1] = 0;
    return result;
}

// Writes the first settings value over fresh defaults.
int64 set_pad_setting_first_value(int arg_1) {
    *(uint64 *)&input_block_229110 = 0x100000000LL;
    *(int128 *)((char *)&input_block_229110 + 8) = input_block_16b5a0;
    input_int_229128 = 2107936042;
    input_byte_22912c = 1;
    LOW32(input_block_229110) = arg_1;
    return memset();
}

// Stores a reader function and its data.
void set_pad_state_reader(int64 arg_1, int64 arg_2) {
    input_long_229148 = arg_1;
    input_long_229150 = arg_2;
}

// Stores the pointers to the button word and ready flag.
void set_pad_button_source(int64 arg_1, int64 arg_2) {
    input_long_229158 = arg_1;
    input_long_229160 = arg_2;
}

// Returns buttons that are down and were not consumed before.
int64 read_new_button_presses() {
    int64 result;
    int value_1, pad_button_bits;

    result = 0;
    if (input_long_229158) {
        if (*(uint8 *)input_long_229160) {
            value_1 = *(uint32 *)input_long_229158;
            pad_button_bits = get_pad_button_bits();
            input_int_229168 &= value_1 | pad_button_bits;
            return (value_1 | pad_button_bits) ^ (uint32)input_int_229168;
        }
    }
    return result;
}

// Returns the current buttons when the source is ready.
int64 read_held_buttons() {
    int64 result;
    int value_1;

    result = 0;
    if (input_long_229158) {
        if (*(uint8 *)input_long_229160) {
            value_1 = *(uint32 *)input_long_229158;
            return value_1 | (uint32)get_pad_button_bits();
        }
    }
    return result;
}

// Marks the given held buttons as consumed and returns them.
int64 consume_button_presses(uint32 arg_1) {
    int value_1, value_2;
    int64 result;

    value_1 = 0;
    if (input_long_229158 && *(uint8 *)input_long_229160) {
        value_2 = *(uint32 *)input_long_229158;
        value_1 = value_2 | get_pad_button_bits();
    }
    result = arg_1 & value_1;
    input_int_229168 |= result;
    return result;
}

// Clears bits of the consumed button mask.
void clear_consumed_buttons(int arg_1) {
    input_int_229168 &= ~arg_1;
}

// Marks all currently held buttons as consumed.
int64 ignore_currently_held_buttons() {
    int64 result;
    int value_1;

    input_byte_22916c = 1;
    result = input_long_229158;
    if (input_long_229158) {
        value_1 = *(uint32 *)input_long_229158;
        result = value_1 | (uint32)get_pad_button_bits();
        input_int_229168 = result;
    }
    return result;
}

// Reads the controller each frame and derives the menu actions with repeat.
int64 update_controller_actions(void) {
    int64 value_1, result, value_4, i;
    int value_2, value_3;
    char value_5, value_6;
    uint8 value_7;
    bool value_8, value_9, value_10, value_11, value_12;
    bool (*current_read_pad_through_library)(int, uint32, bool *);

    if (!input_byte_22912c) {
        *(uint64 *)&input_block_229110 = 0x100000000LL;
        *(int128 *)((char *)&input_block_229110 + 8) = input_block_16b5a0;
        input_int_229128 = 2107936042;
        input_byte_22912c = 1;
    }
    *(uint64 *)&input_block_229170 = input_block_229170 + 1;
    value_1 = input_long_229148;
    if (!input_long_229148 && input_long_229158) {
        if (*(uint8 *)input_long_229160) {
            value_2 = *(uint32 *)input_long_229158;
            value_3 = value_2 | get_pad_button_bits();
            input_int_229168 &= value_3;
            value_8 = ((value_3 ^ input_int_229168) & 0x1000) != 0;
            value_9 = ((value_3 ^ input_int_229168) & 0x4000) != 0;
            value_10 = (((uint8)value_3 ^ (uint8)input_int_229168) & 0x40) != 0;
            value_11 = (((uint8)value_3 ^ (uint8)input_int_229168) & 0x20) != 0;
            value_12 = ((value_3 ^ input_int_229168) & 0x400) != 0;
            input_byte_229188 = 1;
            goto LABEL_19;
        }
        goto LABEL_16;
    }
    if (input_long_229148) {
        current_read_pad_through_library = (bool (*)(int, uint32, bool *))input_long_229148;
        value_1 = input_long_229150;
    } else {
        current_read_pad_through_library = read_pad_through_library;
    }
    value_8 = 0;
    if (!((uint8 (*)(uint64, uint64, bool *, int64))current_read_pad_through_library)((uint32)input_block_229110,
                                                                                      DWORD2(input_block_229110), &value_8, value_1) ||
        (value_9 = 0, !((uint8 (*)(uint64, uint64, bool *, int64))current_read_pad_through_library)(
                          (uint32)input_block_229110, HIGH32(input_block_229110), &value_9, value_1)) ||
        (value_10 = 0, !((uint8 (*)(uint64, uint64, bool *, int64))current_read_pad_through_library)(
                           (uint32)input_block_229110, (uint32)input_int_229120, &value_10, value_1)) ||
        (value_11 = 0, !((uint8 (*)(uint64, uint64, bool *, int64))current_read_pad_through_library)(
                           (uint32)input_block_229110, (uint32)input_int_229124, &value_11, value_1))) {
    LABEL_16:
        input_byte_229188 = 0;
        goto LABEL_17;
    }
    value_12 = 0;
    input_byte_229188 = ((int64 (*)(uint64, uint64, bool *, int64))current_read_pad_through_library)(
        (uint32)input_block_229110, (uint32)input_int_229128, &value_12, value_1);
    if (!input_byte_229188) {
    LABEL_17:
        ++*((uint64 *)&input_block_229170 + 1);
        return memset();
    }
LABEL_19:
    if (input_byte_22916c) {
        input_byte_22916c = 0;
        input_byte_229130[0] = value_8;
        input_byte_229131 = value_8;
        input_short_229132 = 0;
        input_byte_229134 = value_9;
        input_byte_229135 = value_9;
        input_short_229136 = 0;
        input_byte_229138 = value_10;
        input_byte_229139 = value_10;
        input_short_22913a = 0;
        input_byte_22913c = value_11;
        input_byte_22913d = value_11;
        input_short_22913e = 0;
        result = value_12;
        input_byte_229140 = value_12;
        input_byte_229141 = value_12;
        input_short_229142 = 0;
    } else {
        result = BYTE4(input_block_229110);
        value_4 = input_long_229180;
        for (i = 0; i != 5; ++i) {
            value_5 = *(&value_8 + i);
            input_byte_229130[4 * i + 3] = 0;
            if (input_byte_229130[4 * i] == value_5) {
                input_byte_229130[4 * i + 2] = 0;
            } else {
                value_6 = input_byte_229130[4 * i + 2];
                if (!value_6 || input_byte_229130[4 * i + 1] != value_5) {
                    input_byte_229130[4 * i + 1] = value_5;
                    value_6 = 0;
                }
                value_7 = value_6 + 1;
                input_byte_229130[4 * i + 2] = value_7;
                if (value_7 >= (uint8)result) {
                    input_byte_229130[4 * i] = value_5;
                    input_byte_229130[4 * i + 2] = 0;
                    input_byte_229130[4 * i + 3] = value_5;
                    if (value_5)
                        input_long_229180 = ++value_4;
                }
            }
        }
    }
    return result;
}

// Returns the controller ready flag.
int64 is_controller_active(void) {
    return (uint8)input_byte_229188;
}

// Tells whether an action is down.
bool is_button_action_down(uint8 arg_1) {
    return input_byte_229188 && input_byte_229130[4 * arg_1] != 0;
}

// Tells whether an action fired with repeat.
bool is_button_action_repeating(uint8 arg_1) {
    return input_byte_229188 && input_byte_229130[4 * arg_1 + 3] != 0;
}

// Tells whether the first menu navigation action fired.
bool is_menu_first_action_pressed(void) {
    return input_byte_229188 != 0 && HIGH8(input_short_229132) != 0;
}

// Tells whether the second menu navigation action fired.
bool is_menu_second_action_pressed(void) {
    return input_byte_229188 != 0 && HIGH8(input_short_229136) != 0;
}

// Tells whether the third menu navigation action fired.
bool is_menu_third_action_pressed(void) {
    return input_byte_229188 != 0 && HIGH8(input_short_22913a) != 0;
}

// Tells whether the fourth menu navigation action fired.
bool is_menu_fourth_action_pressed(void) {
    return input_byte_229188 != 0 && HIGH8(input_short_22913e) != 0;
}

// Tells whether the fifth menu action fired.
bool is_menu_fifth_action_pressed(void) {
    return input_byte_229188 != 0 && HIGH8(input_short_229142) != 0;
}

// Copies the controller counters into the caller's record.
int64 get_controller_statistics(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 16) = input_long_229180;
    *(uint128 *)arg_1 = input_block_229170;
    return result;
}

// Clears the controller sources and flags.
int64 reset_controller_state(void) {
    input_byte_22912c = 0;
    input_long_229148 = 0;
    input_long_229150 = 0;
    input_long_229158 = 0;
    input_long_229160 = 0;
    input_byte_229188 = 0;
    input_byte_22916c = 0;
    input_int_229168 = 0;
    memset();
    return memset();
}

// Reads a controller state through a library after checking it is available.
bool read_pad_through_library(int arg_1, uint32 arg_2, bool *pointer_1) {
    bool result;
    int128 buffer_1[8];
    uint64 buffer_2[6];

    if (!is_drawing_native_usable(2u))
        return 0;
    buffer_2[0] = arg_1;
    buffer_2[1] = arg_2;
    result = call_drawing_native(2, buffer_2, 2u, buffer_1) == 0;
    if (result)
        *pointer_1 = LOW8(buffer_1[0]) != 0;
    return result;
}

// Stores the game's controller read function.
void set_pad_read_routine(int64 arg_1) {
    input_long_229190 = arg_1;
}

// Calls the game's controller read and clears the buttons the menu consumes. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 hook_pad_read(int64 arg_1, uint8 *pointer_1) {
    int64 value_1, result, value_4, value_9;
    int value_2, value_5, value_8, value_10, value_13, value_14;
    bool value_3;
    char value_6, value_7, value_11, value_12;
    uint32 value_15;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_15 = HIGH32(value_1);
    value_2 = arg_1;
    result = ((long (*)())input_long_229190)(arg_1);
    if (pointer_1 && !(uint32)result) {
        if (input_byte_2291d8 && input_int_2291d0 == (uint32)arg_1) {
            pointer_2 = &input_int_2291d0;
        } else if (input_byte_2291e4 && input_int_2291dc == (uint32)arg_1) {
            pointer_2 = &input_int_2291dc;
        } else if (input_byte_2291f0 && input_int_2291e8 == (uint32)arg_1) {
            pointer_2 = &input_int_2291e8;
        } else if (input_byte_2291fc && input_int_2291f4 == (uint32)arg_1) {
            pointer_2 = &input_int_2291f4;
        } else {
            value_3 = input_byte_2291f0 == 0 || input_byte_2291e4 == 0 || input_byte_2291d8 == 0;
            if (!value_3 && input_byte_2291fc)
                return result;
            pointer_3 = &input_int_2291e8;
            if (!input_byte_2291e4)
                pointer_3 = &input_int_2291dc;
            pointer_4 = &input_int_2291d0;
            if (input_byte_2291d8)
                pointer_4 = pointer_3;
            pointer_2 = &input_int_2291f4;
            if (value_3)
                pointer_2 = pointer_4;
            *pointer_2 = value_2;
            pointer_2[1] = 0;
            *((uint8 *)pointer_2 + 8) = 1;
        }
        value_4 = 0;
        value_5 = 0;
        do {
            value_6 = input_byte_2291a0[value_4];
            if (value_6) {
                value_5 |= 1 << value_4;
                input_byte_2291a0[value_4] = value_6 - 1;
            }
            value_7 = input_byte_2291a0[value_4 + 1];
            if (value_7) {
                value_5 |= 1 << (value_4 + 1);
                input_byte_2291a0[value_4 + 1] = value_7 - 1;
            }
            value_4 += 2;
        } while (value_4 != 16);
        value_8 = pointer_2[1];
        value_9 = 0;
        value_10 = 0;
        do {
            value_11 = input_byte_2291b0[value_9];
            if (value_11) {
                value_10 |= 1 << value_9;
                input_byte_2291b0[value_9] = value_11 - 1;
            }
            value_12 = input_byte_2291b0[value_9 + 1];
            if (value_12) {
                value_10 |= 1 << (value_9 + 1);
                input_byte_2291b0[value_9 + 1] = value_12 - 1;
            }
            value_9 += 2;
        } while (value_9 != 16);
        value_13 = value_5 | value_8;
        if (value_13 | value_10) {
            memcpy_import();
            if (pointer_1[76])
                value_14 = value_13 & ((uint16)__ROL2__(value_15 & 0xFFFE, 8) | (value_15 >> 12) & 0x100);
            else
                value_14 = 0;
            pointer_2[1] = value_14;
            input_int_2291c0 = input_int_2291f8 | input_int_2291ec | input_int_2291d4 | input_int_2291e0;
            memcpy_import();
            if ((value_13 & 1) != 0)
                pointer_1[8] = 0;
            result = 0;
            if ((value_13 & 2) != 0)
                pointer_1[9] = 0;
        }
    }
    return result;
}

// Sets an eight-frame hold on each button selected by the bits. Careful: this C does not know where the original
// gets xmm0_8 from; the ELF uses the exact code.
double block_keys_for_frames(int16 arg_1) {
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if ((arg_1 & 1) != 0) {
        input_byte_2291a0[0] = 8;
        if ((arg_1 & 2) == 0) {
        LABEL_3:
            if ((arg_1 & 4) == 0)
                goto LABEL_4;
            goto LABEL_20;
        }
    } else if ((arg_1 & 2) == 0) {
        goto LABEL_3;
    }
    input_byte_2291a1 = 8;
    if ((arg_1 & 4) == 0) {
    LABEL_4:
        if ((arg_1 & 8) == 0)
            goto LABEL_5;
        goto LABEL_21;
    }
LABEL_20:
    input_byte_2291a2 = 8;
    if ((arg_1 & 8) == 0) {
    LABEL_5:
        if ((arg_1 & 0x10) == 0)
            goto LABEL_6;
        goto LABEL_22;
    }
LABEL_21:
    input_byte_2291a3 = 8;
    if ((arg_1 & 0x10) == 0) {
    LABEL_6:
        if ((arg_1 & 0x20) == 0)
            goto LABEL_7;
        goto LABEL_23;
    }
LABEL_22:
    input_byte_2291a4 = 8;
    if ((arg_1 & 0x20) == 0) {
    LABEL_7:
        if ((arg_1 & 0x40) == 0)
            goto LABEL_8;
        goto LABEL_24;
    }
LABEL_23:
    input_byte_2291a5 = 8;
    if ((arg_1 & 0x40) == 0) {
    LABEL_8:
        if ((arg_1 & 0x80u) == 0)
            goto LABEL_9;
        goto LABEL_25;
    }
LABEL_24:
    input_byte_2291a6 = 8;
    if ((arg_1 & 0x80u) == 0) {
    LABEL_9:
        if ((arg_1 & 0x100) == 0)
            goto LABEL_10;
        goto LABEL_26;
    }
LABEL_25:
    input_byte_2291a7 = 8;
    if ((arg_1 & 0x100) == 0) {
    LABEL_10:
        if ((arg_1 & 0x200) == 0)
            goto LABEL_11;
        goto LABEL_27;
    }
LABEL_26:
    input_byte_2291a8 = 8;
    if ((arg_1 & 0x200) == 0) {
    LABEL_11:
        if ((arg_1 & 0x400) == 0)
            goto LABEL_12;
        goto LABEL_28;
    }
LABEL_27:
    input_byte_2291a9 = 8;
    if ((arg_1 & 0x400) == 0) {
    LABEL_12:
        if ((arg_1 & 0x800) == 0)
            goto LABEL_13;
        goto LABEL_29;
    }
LABEL_28:
    input_byte_2291aa = 8;
    if ((arg_1 & 0x800) == 0) {
    LABEL_13:
        if ((arg_1 & 0x1000) == 0)
            goto LABEL_14;
        goto LABEL_30;
    }
LABEL_29:
    input_byte_2291ab = 8;
    if ((arg_1 & 0x1000) == 0) {
    LABEL_14:
        if ((arg_1 & 0x2000) == 0)
            goto LABEL_15;
        goto LABEL_31;
    }
LABEL_30:
    input_byte_2291ac = 8;
    if ((arg_1 & 0x2000) == 0) {
    LABEL_15:
        if ((arg_1 & 0x4000) == 0)
            goto LABEL_16;
        goto LABEL_32;
    }
LABEL_31:
    input_byte_2291ad = 8;
    if ((arg_1 & 0x4000) == 0) {
    LABEL_16:
        if (arg_1 >= 0)
            return result;
    LABEL_33:
        input_byte_2291af = 8;
        return result;
    }
LABEL_32:
    input_byte_2291ae = 8;
    if (arg_1 < 0)
        goto LABEL_33;
    return result;
}

// Sets an eight-frame counter for each button of a second set by bits.
void release_keys_for_frames(int16 arg_1) {
    if ((arg_1 & 1) != 0) {
        input_byte_2291b0[0] = 8;
        if ((arg_1 & 2) == 0) {
        LABEL_3:
            if ((arg_1 & 4) == 0)
                goto LABEL_4;
            goto LABEL_20;
        }
    } else if ((arg_1 & 2) == 0) {
        goto LABEL_3;
    }
    input_byte_2291b1 = 8;
    if ((arg_1 & 4) == 0) {
    LABEL_4:
        if ((arg_1 & 8) == 0)
            goto LABEL_5;
        goto LABEL_21;
    }
LABEL_20:
    input_byte_2291b2 = 8;
    if ((arg_1 & 8) == 0) {
    LABEL_5:
        if ((arg_1 & 0x10) == 0)
            goto LABEL_6;
        goto LABEL_22;
    }
LABEL_21:
    input_byte_2291b3 = 8;
    if ((arg_1 & 0x10) == 0) {
    LABEL_6:
        if ((arg_1 & 0x20) == 0)
            goto LABEL_7;
        goto LABEL_23;
    }
LABEL_22:
    input_byte_2291b4 = 8;
    if ((arg_1 & 0x20) == 0) {
    LABEL_7:
        if ((arg_1 & 0x40) == 0)
            goto LABEL_8;
        goto LABEL_24;
    }
LABEL_23:
    input_byte_2291b5 = 8;
    if ((arg_1 & 0x40) == 0) {
    LABEL_8:
        if ((arg_1 & 0x80u) == 0)
            goto LABEL_9;
        goto LABEL_25;
    }
LABEL_24:
    input_byte_2291b6 = 8;
    if ((arg_1 & 0x80u) == 0) {
    LABEL_9:
        if ((arg_1 & 0x100) == 0)
            goto LABEL_10;
        goto LABEL_26;
    }
LABEL_25:
    input_byte_2291b7 = 8;
    if ((arg_1 & 0x100) == 0) {
    LABEL_10:
        if ((arg_1 & 0x200) == 0)
            goto LABEL_11;
        goto LABEL_27;
    }
LABEL_26:
    input_byte_2291b8 = 8;
    if ((arg_1 & 0x200) == 0) {
    LABEL_11:
        if ((arg_1 & 0x400) == 0)
            goto LABEL_12;
        goto LABEL_28;
    }
LABEL_27:
    input_byte_2291b9 = 8;
    if ((arg_1 & 0x400) == 0) {
    LABEL_12:
        if ((arg_1 & 0x800) == 0)
            goto LABEL_13;
        goto LABEL_29;
    }
LABEL_28:
    input_byte_2291ba = 8;
    if ((arg_1 & 0x800) == 0) {
    LABEL_13:
        if ((arg_1 & 0x1000) == 0)
            goto LABEL_14;
        goto LABEL_30;
    }
LABEL_29:
    input_byte_2291bb = 8;
    if ((arg_1 & 0x1000) == 0) {
    LABEL_14:
        if ((arg_1 & 0x2000) == 0)
            goto LABEL_15;
        goto LABEL_31;
    }
LABEL_30:
    input_byte_2291bc = 8;
    if ((arg_1 & 0x2000) == 0) {
    LABEL_15:
        if ((arg_1 & 0x4000) == 0)
            goto LABEL_16;
        goto LABEL_32;
    }
LABEL_31:
    input_byte_2291bd = 8;
    if ((arg_1 & 0x4000) == 0) {
    LABEL_16:
        if (arg_1 >= 0)
            return;
    LABEL_33:
        input_byte_2291bf = 8;
        return;
    }
LABEL_32:
    input_byte_2291be = 8;
    if (arg_1 < 0)
        goto LABEL_33;
}

// Returns the stored controller button bits.
int64 get_pad_button_bits(void) {
    return (uint32)input_int_2291c0;
}

// Clears the read function and button bits.
int64 reset_pad_read_hook(void) {
    int64 result;

    input_long_229190 = 0;
    memset();
    memset();
    result = memset();
    input_int_2291c0 = 0;
    return result;
}

// Returns the 24-byte table entry of a controller button.
char *get_button_map_entry(int arg_1) {
    return (char *)&data_1be3c0 + 24 * arg_1;
}

// Maps a virtual key to a controller button number.
int64 map_key_to_button_index(int arg_1) {
    int64 result;

    switch (arg_1) {
    case '$':
        result = 13;
        break;
    case '-':
        result = 12;
        break;
    case 'H':
        result = 14;
        break;
    case 'p':
        result = 0;
        break;
    case 'q':
        result = 1;
        break;
    case 'r':
        result = 2;
        break;
    case 's':
        result = 3;
        break;
    case 't':
        result = 4;
        break;
    case 'u':
        result = 5;
        break;
    case 'v':
        result = 6;
        break;
    case 'w':
        result = 7;
        break;
    case 'x':
        result = 8;
        break;
    case 'y':
        result = 9;
        break;
    case 'z':
        result = 10;
        break;
    case '{':
        result = 11;
        break;
    default:
        result = find_slot_of_key(arg_1);
        break;
    }
    return result;
}

// Tracks a modifier button with others and returns the combined bits.
uint64 update_menu_modifier_combo(int arg_1, int arg_2) {
    int value_1, value_2, value_4, value_5, value_6, value_7, value_8, value_9;
    char value_3;

    if (!input_byte_22b330) {
        input_int_22b32c = 65279;
        input_byte_22b330 = 1;
    }
    value_1 = arg_1 & ~input_int_22b334;
    input_int_22b334 = arg_1;
    if ((value_1 & 0x100) == 0) {
        value_2 = arg_1 & 0x100;
        if ((arg_1 & 0x100) != 0 || (input_byte_22b33c & 1) == 0) {
            if ((input_byte_22b33c & 1) == 0) {
                value_3 = 0;
                value_4 = input_int_22b338;
                goto LABEL_13;
            }
            goto LABEL_10;
        }
    LABEL_9:
        input_byte_22b33c = 0;
        value_2 = 0;
        value_4 = input_int_22b338;
        value_3 = 0;
        goto LABEL_13;
    }
    input_byte_22b33c = 1;
    input_byte_22b33d = 0;
    input_int_22b340 = arg_2;
    value_2 = arg_1 & 0x100;
    if ((arg_1 & 0x100) == 0)
        goto LABEL_9;
LABEL_10:
    value_5 = input_int_22b32c & value_1;
    if (value_5)
        input_byte_22b33d = 1;
    value_4 = input_int_22b338 | value_5;
    value_3 = 1;
LABEL_13:
    value_6 = ~arg_1;
    value_7 = value_4 ^ value_6 & input_int_22b338;
    value_8 = input_int_22b32c & value_6;
    value_9 = 0;
    if (value_3)
        value_9 = value_8;
    input_int_22b338 = value_7;
    return ((uint64)(value_2 | (uint32)value_7) << 32) | value_7 | value_9 | 0x100u;
}

// Returns the collected combination bits rearranged and resets them.
int64 take_combo_button_bits(int arg_1) {
    int64 result;

    result =
        (((uint16)input_int_22b338 >> 12) | input_int_22b338 & 0xF0 | ((input_int_22b338 & 0xC) << 6) | ((input_int_22b338 & 3) << 10)) +
        8 * (input_int_22b338 & 0xE00u);
    input_int_22b334 = arg_1;
    input_int_22b338 = 0;
    input_byte_22b33d = 0;
    input_byte_22b33c = 0;
    return result;
}

// Probably: forwards two arguments and returns a flag.
int64 forward_pair_flag_2c1d0(int64 arg_1, int64 arg_2) {
    int64 result;

    LOW8(result) = begin_game_map_overlay(arg_1, arg_2);
    return result;
}

// Probably: forwards to a routine with no arguments.
int64 forward_to_query_2c3e0(void) {
    return restore_game_overlay_textures();
}

// Probably: forwards four arguments to a routine.
int64 forward_four_to_2c6f0(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return mark_overlay_dirty_rectangle(arg_1, arg_2, arg_3, arg_4);
}

// Probably: forwards to a routine and returns a flag.
int64 forward_flag_query_2c800(void) {
    int64 result;

    LOW8(result) = is_overlay_texture_clean();
    return result;
}

// Prepares the game's pad action fields and records the changed ranges.
int64 init_pad_action_patches(int64 arg_1) {
    int value_1;

    input_long_2aa218 = arg_1;
    input_byte_2aa220[0] = 0;
    read_game_name_flag(input_byte_2aa220);
    AT(uint8, input_long_2aa218, 165940792) = input_byte_2aa220[0];
    if (get_game_name_count(&value_1) && value_1 == 858) {
        memcpy_import();
        add_patched_game_range(0x6191240u, 0xD68u);
    } else {
        write_log_line_cc1cc(aNoListOfThePad);
    }
    update_pad_actions_if_ready();
    add_patched_game_range(0x9E40E38u, 1u);
    add_patched_game_range(0x7BD5A40u, 0xCu);
    return (int64)add_patched_game_range(0x3E93F00u, 0x48u);
}

extern _UNKNOWN inside_58ecd;

// Runs the pad action update only when set up. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 update_pad_actions_if_ready(void) {
    if (!input_long_2aa218)
        continue_at(inside_58ecd);
    return update_pad_actions();
}

// Each turn copies the pad's state into the game's action fields for mods.
int64 update_pad_actions(void) {
    char value_1, value_2;
    int64 result, value_3, value_4;
    int128 wide_1;

    if (read_game_name_flag(&wide_1)) {
        value_1 = AT(uint8, input_long_2aa218, 165940792);
        if (value_1 != input_byte_2aa220) {
            begin_native_call(0x37A6A63FE57FA549LL);
            push_native_argument(value_1 != 0);
            finish_native_call();
            read_game_name_flag(&wide_1);
        }
        value_2 = wide_1;
        AT(uint8, input_long_2aa218, 165940792) = wide_1;
        input_byte_2aa220[0] = value_2;
    }
    wide_1 = 0;
    read_game_array_header(&wide_1);
    AT(uint64, input_long_2aa218, 129849920) = wide_1;
    AT(uint32, input_long_2aa218, 129849928) = DWORD2(wide_1);
    LOW8(result) = read_game_pool_header(&wide_1);
    if ((uint8)result) {
        value_3 = input_long_2aa218;
        AT(uint128, input_long_2aa218, 65617680) = wide_1;
        AT(uint128, value_3, 65617696) = 0;
        AT(uint64, value_3, 65617712) = 0;
    }
    value_4 = 0;
    if ((uint8)result)
        value_4 = input_long_2aa218 + 65617680;
    AT(uint64, input_long_2aa218, 65617664) = value_4;
    return result;
}

// Gives a repeated press while a direction is held.
int64 repeat_held_direction_keys(int *pointer_1, int16 arg_1, int16 arg_2) {
    int value_1, game_tick_time;
    uint32 value_2;

    value_1 = arg_1 & 0xF000;
    game_tick_time = get_game_tick_time();
    if (value_1 == *pointer_1) {
        value_2 = 0;
        if ((arg_1 & 0xF000) != 0 && game_tick_time - pointer_1[1] >= 0) {
            pointer_1[1] = game_tick_time + 70;
            return arg_1 & 0xF000;
        }
    } else {
        *pointer_1 = value_1;
        pointer_1[1] = game_tick_time + 350;
        return arg_2 & 0xF000;
    }
    return value_2;
}

// True if any mod holds the input.
bool is_input_captured(void) {
    return input_int_3700a4 > 0;
}

// Returns false when nothing holds input, else checks the owner.
int64 check_input_held_elsewhere(void) {
    int64 result;

    if (!input_int_3700a4)
        return 0;
    LOW8(result) = is_input_held_by_other();
    return result;
}

// Tells whether another module holds the input.
bool is_input_held_by_other(void) {
    int64 module, value_1;
    bool result, value_3;
    uint64 value_2;

    module = find_module_by_address();
    if (!module)
        return 0;
    value_1 = AT(uint64, module, 16);
    if (!value_1)
        return 0;
    result = 0;
    if (*(uint64 *)&input_int_3700b0[32 * (int64)input_int_3700a4 - 30] != value_1 && input_int_3700a4 > 0) {
        value_2 = 0;
        do {
            result = *(uint64 *)&input_int_3700b0[value_2 / 4 + 2] == value_1;
            if (*(uint64 *)&input_int_3700b0[value_2 / 4 + 2] == value_1)
                break;
            value_3 = ((uint64)(uint32)input_int_3700a4 << 7) - 128 == value_2;
            value_2 += 128LL;
        } while (!value_3);
    }
    return result;
}

// Passes a value of the top input layer to the pad code.
int64 apply_top_layer_cursor(void) {
    int64 result, value_1;

    result = input_int_3700a4;
    if (input_int_3700a4) {
        result = (int64)input_int_3700a4 << 7;
        value_1 = *(uint32 *)((char *)&input_int_3700b0[-28] + result);
        if ((uint32)value_1)
            return export_block_game_input(value_1);
    }
    return result;
}

// Fills a record with mouse position, buttons and wheel.
void PC_CALL get_mouse_state(int64 arg_1) {
    char check_input_held_elsewhere_2;
    bool is_active_window_shown_2;
    int value_1, value_2, value_3, value_4, value_5;

    if (*(uint32 *)arg_1 >= 0x18u) {
        if (!input_int_3721b0)
            forward_pair_to_13c30(check_mouse_timeout_start, move_mouse_from_touchpad);
        input_int_3721b0 = get_game_tick_time() | 1;
        check_input_held_elsewhere_2 = check_input_held_elsewhere();
        is_active_window_shown_2 = is_active_window_shown();
        value_1 = 0;
        value_2 = 0;
        if (!is_active_window_shown_2) {
            value_2 = input_int_1ebcb8;
            value_1 = input_int_1ebcbc;
        }
        value_3 = !is_active_window_shown_2 && input_byte_3721b4 != 0;
        value_4 = 0;
        value_5 = 0;
        if (!check_input_held_elsewhere_2) {
            value_4 = input_int_3721b8;
            value_5 = input_int_3721bc;
        }
        AT(uint32, arg_1, 4) = value_2;
        AT(uint32, arg_1, 8) = value_1;
        AT(uint32, arg_1, 12) = value_3;
        AT(uint32, arg_1, 16) = value_4;
        AT(uint32, arg_1, 20) = value_5;
    }
}

// Returns the pad state, or nothing while input is held elsewhere.
int64 PC_CALL getPadState(int64 arg_1) {
    if (!arg_1 || !(uint8)is_on_script_thread() || !(uint8)check_input_held_elsewhere())
        return export_fill_info_record(arg_1);
    AT(uint32, arg_1, 8) = 0;
    *(uint64 *)arg_1 = 0;
    return 1;
}

// Stores a key handler in a free slot.
void add_key_handler(int64 arg_1, int arg_2, int arg_3, int64 arg_4, int arg_5, int arg_6) {
    int64 value_1;

    if (arg_1) {
        value_1 = 0;
        while (*(uint64 *)((char *)&input_data_3720b0 + value_1)) {
            value_1 += 8;
            if (value_1 == 256) {
                write_log_line_cc1cc(aNoRoomForMoreK, arg_2, arg_3, &input_data_3720b0, arg_5, arg_6);
                return;
            }
        }
        *(uint64 *)((char *)&input_data_3720b0 + value_1) = arg_1;
        export_empty_setter(dispatch_key_to_mods);
    }
}

// Calls a mod's key handler on its thread block.
int64 dispatch_key_to_mods(int64 arg_1, uint32 arg_2, uint32 arg_3, uint32 arg_4, int arg_5, int arg_6) {
    int64 result, i, current_caller_mod_2, main_thread_block;
    uint32 current_caller_mod, value_2, value_3, value_4, value_5;
    int a5a;
    void (*value_1)(int64, int64, uint64, uint64, uint64, uint64);
    int buffer_1[3];

    buffer_1[2] = arg_5;
    value_2 = arg_4;
    value_3 = arg_3;
    value_4 = arg_2;
    buffer_1[1] = arg_6;
    value_5 = arg_1;
    result = request_plugin_reload(arg_1, arg_6 != 0, a5a != 0);
    if (!(uint8)result) {
        for (i = 0; i != 256; i += 8) {
            value_1 = *(void (**)(int64, int64, uint64, uint64, uint64, uint64))((char *)&input_data_3720b0 + i);
            if (value_1) {
                if (a5a || (result = check_input_held_elsewhere(), !(uint8)result)) {
                    current_caller_mod = find_current_caller_mod();
                    current_caller_mod_2 = current_caller_mod;
                    enter_mod_context(buffer_1, current_caller_mod, 4);
                    main_thread_block = get_main_thread_block();
                    if ((uint8)switch_thread_block_start(main_thread_block))
                        value_1(main_thread_block, current_caller_mod_2, value_4, value_5, value_3, value_2);
                    result = leave_mod_context(buffer_1);
                }
            }
        }
    }
    return result;
}

// Removes a handler from the list.
int64 remove_key_handler(uint64 arg_1) {
    Vec128 vector_1, vector_2;
    int64 result;

    vector_1 = mm_shuffle_epi32((Vec128)arg_1, 68);
    for (result = 0; result != 32; result += 2) {
        vector_2 = mm_cmpeq_epi64(mm_load_si128((const Vec128 *)&input_data_3720b0[result]), vector_1);
        if ((mm_cvtsi128_si32(vector_2) & 1) != 0)
            input_data_3720b0[result] = 0;
        if ((mm_extract_epi8(vector_2, 8) & 1) != 0)
            input_data_3720b0[result + 1] = 0;
    }
    return result;
}

// Does nothing.
void ignore_input_call(void) {
    ;
}

// Returns the name of a virtual key.
int64 get_key_name_text(int arg_1, int64 arg_2, uint32 arg_3) {
    uint8 value_1, value_3;
    int64 value_2;
    uint16 buffer_1[9];

    if (arg_1 == 231)
        return forward_three_argument_query(231, arg_2, arg_3);
    if ((uint32)(arg_1 - 65) > 0x19) {
        if (arg_1 == 32 || (uint32)(arg_1 - 48) <= 9) {
            value_1 = arg_1;
        } else {
            if ((uint32)(arg_1 - 96) >= 0xA) {
                value_2 = 0;
                while (input_data_1867e0[value_2] != arg_1) {
                    value_2 += 2;
                    if (value_2 == 32) {
                        buffer_1[0] = 0;
                        return copy_text_to_buffer(buffer_1, arg_2, arg_3);
                    }
                }
                value_3 = input_data_1867e0[value_2 + 1];
                buffer_1[0] = value_3;
                if (!value_3)
                    return copy_text_to_buffer(buffer_1, arg_2, arg_3);
                goto LABEL_11;
            }
            value_1 = arg_1 - 48;
        }
    } else {
        value_1 = arg_1 | 0x20;
    }
    buffer_1[0] = value_1;
LABEL_11:
    if ((forward_to_query_13e30(*(int64 *)&arg_1) & 0x8000u) != 0LL)
        LOW8(buffer_1[0]) = 0;
    return copy_text_to_buffer(buffer_1, arg_2, arg_3);
}

extern _UNKNOWN inside_7ac1e;

// Returns when the mouse is unused, else checks the timeout. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 check_mouse_timeout_start(void) {
    if (!input_int_3721b0)
        continue_at(inside_7ac1e);
    return release_idle_mouse();
}

// Stops mouse handling after half a second without use.
int64 release_idle_mouse(void) {
    int64 result;

    if ((uint32)get_game_tick_time() - input_int_3721b0 > 0x1F3)
        return 0;
    LOW8(result) = check_either_of_two_states();
    return result;
}

// Turns a touch position into cursor movement.
int64 move_mouse_from_touchpad(uint64 *pointer_1, double amount_1, double amount_2, double amount_3, double amount_4) {
    Vec128 vector_1, vector_2;
    char value_1;
    float fminf_2;
    double amount_5;
    int64 result;

    vector_1 = mm_add_ps(mm_insert_ps((Vec128)(uint32)input_int_1ebcb8, (Vec128)(uint32)input_int_1ebcbc, 16),
                         mm_div_ps((Vec128)*pointer_1, (Vec128)input_block_16ba30));
    vector_2 = mm_cmplt_ps(vector_1, (Vec128)0LL);
    value_1 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_2, vector_2));
    fminf_2 = 0.0;
    if ((value_1 & 1) == 0)
        fminf_2 = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_1.m128_f32[0])));
    input_int_1ebcb8 = LOW32(fminf_2);
    if ((value_1 & 2) != 0) {
        LOW8(result) = update_mouse_buttons(pointer_1, *(double *)vector_1.m128_u64, 0.0);
    } else {
        *(uint64 *)&amount_5 = mm_movehdup_ps(vector_1).m128_u64[0];
        LOW8(result) =
            update_mouse_buttons(pointer_1, amount_5, AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, *(float *)&amount_5))));
    }
    return result;
}

// Updates buttons and wheel from the device and reports the cursor.
char update_mouse_buttons(int64 arg_1, double amount_1, float amount_2) {
    int blur, value_2;
    char draw_blurred_window_2;
    double amount_3, amount_4, amount_5, amount_6, amount_7;
    uint32 value_1;
    float amount_8, amount_9;
    int64 value_3;

    input_int_1ebcbc = LOW32(amount_2);
    input_int_3721b8 = AT(uint8, arg_1, 12) + 2 * AT(uint8, arg_1, 13);
    input_int_3721bc += AT(uint32, arg_1, 8);
    if (AT(uint8, arg_1, 16))
        goto LABEL_2;
    if (!AT(uint8, arg_1, 14)) {
        if (input_byte_3721b4) {
            LOW8(blur) = AT(uint8, arg_1, 15) ^ 1;
        LABEL_3:
            input_byte_3721b4 = blur;
            if (input_int_1ebcc0 < 0) {
                if (!(uint8)blur)
                    return blur;
                goto LABEL_8;
            }
            goto LABEL_9;
        }
    LABEL_2:
        LOW8(blur) = 0;
        goto LABEL_3;
    }
    input_byte_3721b4 = 1;
    if (input_int_1ebcc0 < 0) {
    LABEL_8:
        blur = init_blur_with_allocator();
        input_int_1ebcc0 = blur;
        if (blur < 0)
            return blur;
    }
LABEL_9:
    get_cursor_image(&value_1, 0, 4);
    draw_blurred_window_2 = 1;
    if (!input_byte_3721c0) {
        draw_blurred_window_2 = draw_blurred_window((uint32)input_int_1ebcc0, value_3, value_1, value_2, value_1, ignore_cursor_call);
        input_byte_3721c0 = draw_blurred_window_2;
    }
    *(uint64 *)&amount_3 = (uint32)input_int_1ebcb8;
    HIGH32(amount_4) = 0;
    *(uint64 *)&amount_5 = (uint32)input_int_1ebcbc;
    HIGH32(amount_6) = 0;
    *(uint64 *)&amount_7 = (uint32)int_16c594;
    if (!input_byte_3721b4)
        amount_7 = 0.0;
    if (!draw_blurred_window_2)
        amount_7 = 0.0;
    *(float *)&amount_4 = (float)(int)value_1 / *(float *)&int_16c8f8;
    *(float *)&amount_6 = (float)value_2 / *(float *)&int_16c76c;
    *(float *)&amount_3 = *(float *)&input_int_1ebcb8 - (float)(amount_8 / *(float *)&int_16c8f8);
    *(float *)&amount_5 = *(float *)&input_int_1ebcbc - (float)(amount_9 / *(float *)&int_16c76c);
    forward_to_blur_draw((uint32)input_int_1ebcc0, amount_3, amount_5, amount_4, amount_6, amount_7);
    LOW8(blur) = ignore_blur_argument((uint32)input_int_1ebcc0);
    return blur;
}

// Does nothing.
void ignore_cursor_call(void) {
    ;
}

// Returns 2.
int64 return_two_constant(void) {
    return 2;
}

// Records a mod's key combination with its label.
int64 register_mod_hotkey(int64 arg_1, char *text_1, int64 arg_2, uint32 arg_3, uint64 arg_4, int64 arg_5) {
    uint32 value_1;
    int64 value_2, value_5, value_6, duplicate_text_2, value_7, value_8;
    int value_3, value_4;
    int128 wide_1;
    char **module;
    char *text_2;

    value_1 = 0;
    if (!arg_2 || arg_3 - 4 < 0xFFFFFFFD)
        return value_1;
    wide_1 = 0;
    value_8 = 0;
    value_2 = 0;
    value_3 = 0;
    do {
        value_4 = *(uint32 *)(arg_2 + 4 * value_2);
        if (!value_4)
            goto LABEL_17;
        if ((uint32)(value_4 - 255) < 0xFFFFFF02)
            return 0;
        if (value_3 <= 0) {
            LOW32(value_5) = 0;
        LABEL_13:
            if (value_3 > (int)value_5) {
                value_6 = value_3;
                do {
                    *((uint8 *)&wide_1 + value_6 + 4) = *((uint8 *)&wide_1 + value_6 + 3);
                    --value_6;
                } while (value_6 > (int)value_5);
            }
            ++value_3;
            *((uint8 *)&wide_1 + (uint32)value_5 + 4) = value_4;
            goto LABEL_17;
        }
        value_5 = 0;
        while (*((uint8 *)&wide_1 + value_5 + 4) < (uint8)value_4) {
            if (value_3 == ++value_5) {
                LOW32(value_5) = value_3;
                goto LABEL_13;
            }
        }
        if (*((uint8 *)&wide_1 + value_5 + 4) != (uint8)value_4)
            goto LABEL_13;
    LABEL_17:
        ++value_2;
    } while (value_2 != arg_3);
    value_1 = 0;
    if (value_3 && input_int_3721c4 != 128) {
        if (value_3 == 1)
            forward_to_query_13dc0(BYTE4(wide_1));
        module = (char **)find_module_by_address();
        value_1 = input_int_3721c8 + 1;
        input_int_3721c8 = value_1;
        LOW32(wide_1) = value_1;
        if (!text_1 || !*text_1) {
            if (module)
                text_1 = *module;
            else
                text_1 = aAPlugin;
        }
        *((uint64 *)&wide_1 + 1) = duplicate_text(text_1);
        if (arg_4) {
            text_2 = aNoLabel;
            if (*(uint8 *)arg_4)
                text_2 = (char *)arg_4;
        } else {
            text_2 = aNoLabel;
        }
        duplicate_text_2 = duplicate_text(text_2);
        value_8 = duplicate_text_2;
        value_7 = input_int_3721c4++;
        value_7 *= 3;
        *(uint128 *)((char *)&input_data_3721d0 + 8 * value_7) = wide_1;
        *((uint64 *)&input_data_3721d0 + value_7 + 2) = duplicate_text_2;
    }
    return value_1;
}

// Removes a hotkey by id.
void unregister_mod_hotkey(int arg_1) {
    int value_1;
    int64 value_2;

    value_1 = input_int_3721c4;
    if (input_int_3721c4 > 0) {
        value_2 = 0;
        while (*(uint32 *)((char *)&input_data_3721d0 + value_2) != arg_1) {
            value_2 += 24;
            if (24LL * (uint32)input_int_3721c4 == value_2)
                return;
        }
        free();
        free();
        input_int_3721c4 = value_1 - 1;
        memmove();
    }
}

// Copies the label of a hotkey and reports conflicts.
int64 get_hotkey_label(int arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, hotkey_conflicts;
    int64 value_2, value_3;
    int128 wide_1;
    uint32 *pointer_1;
    void *pointer_2;

    value_1 = arg_3;
    value_2 = (uint32)input_int_3721c4;
    if (input_int_3721c4 <= 0) {
    LABEL_5:
        copy_text_to_buffer(&data_15b0c2, arg_2, arg_3);
        return (uint32)-1;
    } else {
        pointer_1 = &input_data_3721d0;
        while (*pointer_1 != arg_1) {
            pointer_1 += 6;
            if (!--value_2)
                goto LABEL_5;
        }
        wide_1 = 0;
        value_3 = 0;
        hotkey_conflicts = count_hotkey_conflicts(pointer_1, &wide_1);
        pointer_2 = &data_15b0c2;
        if ((uint64)wide_1)
            pointer_2 = (void *)wide_1;
        copy_text_to_buffer(pointer_2, arg_2, value_1);
        free();
    }
    return hotkey_conflicts;
}

// Counts other hotkeys using the same keys.
int64 count_hotkey_conflicts(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 value_2, result;
    uint32 value_3;
    void **pointer_1;
    char *story_error_text;
    int64 *append_text_to_builder_2;
    void *story_error_text_2;
    int64 *append_text_to_builder_3;
    int64 *append_text_to_builder_4;
    void *story_error_text_3;

    value_1 = input_int_3721c4;
    if (input_int_3721c4 <= 0)
        return 0;
    value_2 = 0;
    pointer_1 = (void **)&input_data_3721e0;
    result = 0;
    do {
        if (*((uint32 *)pointer_1 - 4) != *(uint32 *)arg_1 &&
            !((uint16)(AT(uint16, arg_1, 4) ^ *((uint16 *)pointer_1 - 6)) | (uint8)(AT(uint8, arg_1, 6) ^ *((uint8 *)pointer_1 - 10)))) {
            value_3 = result + 1;
            story_error_text = input_text_1606ec;
            if (!(uint32)result)
                story_error_text = (char *)&data_15b0c2;
            append_text_to_builder_2 = append_text_to_builder((int64 *)arg_2, story_error_text);
            story_error_text_2 = *(pointer_1 - 1);
            if (!story_error_text_2)
                story_error_text_2 = &data_15b0c2;
            append_text_to_builder_3 = append_text_to_builder(append_text_to_builder_2, story_error_text_2);
            append_text_to_builder_4 = append_text_to_builder(append_text_to_builder_3, text_168893);
            story_error_text_3 = *pointer_1;
            if (!*pointer_1)
                story_error_text_3 = &data_15b0c2;
            append_text_to_builder(append_text_to_builder_4, story_error_text_3);
            value_1 = input_int_3721c4;
            result = value_3;
        }
        ++value_2;
        pointer_1 += 3;
    } while (value_2 < value_1);
    return result;
}

// Writes all hotkeys with key names into a text.
int64 list_hotkeys_text(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_3, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    char value_2, value_4;
    int value_6;
    uint32 text_to_buffer, value_15;
    int128 wide_1, wide_2;
    uint8 *pointer_1;
    char *story_error_text;
    int64 *append_text_to_builder_2;
    char *story_error_text_2;
    int64 *append_text_to_builder_3;
    void *story_error_text_3;
    int64 *append_text_to_builder_4;
    int64 *append_text_to_builder_5;
    void *story_error_text_4;
    int64 *append_text_to_builder_6;
    int64 *append_text_to_builder_7;
    void *story_error_text_5;
    void *pointer_2;
    uint8 buffer_1[32];
    uint16 buffer_2[21];

    value_15 = arg_2;
    value_14 = arg_1;
    wide_1 = 0;
    value_8 = 0;
    if (input_int_3721c4 > 0) {
        pointer_1 = (uint8 *)&input_data_3721d4;
        value_1 = 0;
        do {
            value_11 = value_1;
            value_13 = 3 * value_1;
            value_12 = (int64)&input_data_3721d0 + 24 * value_1;
            wide_2 = 0;
            value_9 = 0;
            buffer_2[0] = 1;
            value_2 = 1;
            value_3 = 0;
            do {
                value_10 = value_3;
                value_4 = *((uint8 *)buffer_2 + value_3);
                value_5 = -3;
                do {
                    value_6 = pointer_1[value_5 + 3];
                    if (pointer_1[value_5 + 3] && value_4 == (uint8)(value_6 - 16) < 3u) {
                        format_key_name(pointer_1[value_5 + 3], buffer_1, 0x18u);
                        story_error_text = (char *)&data_15b0c2;
                        if ((value_2 & 1) == 0)
                            story_error_text = text_158c61;
                        append_text_to_builder_2 = append_text_to_builder((int64 *)&wide_1, story_error_text);
                        if (value_6 == 16) {
                            story_error_text_2 = aShift;
                        } else {
                            story_error_text_2 = aAlt;
                            if (value_6 != 18) {
                                story_error_text_2 = buffer_1;
                                if (value_6 == 17)
                                    story_error_text_2 = aCtrl;
                            }
                        }
                        append_text_to_builder(append_text_to_builder_2, story_error_text_2);
                        value_2 = 0;
                    }
                    ++value_5;
                } while (value_5);
                value_3 = value_10 + 1;
            } while (value_10 != 1);
            append_text_to_builder_3 = append_text_to_builder((int64 *)&wide_1, text_168893);
            value_7 = value_13;
            story_error_text_3 = (void *)*((uint64 *)&input_data_3721d0 + value_13 + 2);
            if (!story_error_text_3)
                story_error_text_3 = &data_15b0c2;
            append_text_to_builder_4 = append_text_to_builder(append_text_to_builder_3, story_error_text_3);
            append_text_to_builder_5 = append_text_to_builder(append_text_to_builder_4, input_text_15f037);
            story_error_text_4 = (void *)*((uint64 *)&input_data_3721d0 + value_7 + 1);
            if (!story_error_text_4)
                story_error_text_4 = &data_15b0c2;
            append_text_to_builder_6 = append_text_to_builder(append_text_to_builder_5, story_error_text_4);
            append_text_to_builder(append_text_to_builder_6, text_15dc7c);
            if ((uint32)count_hotkey_conflicts(value_12, &wide_2)) {
                append_text_to_builder_7 = append_text_to_builder((int64 *)&wide_1, aAlso);
                story_error_text_5 = (void *)wide_2;
                if (!(uint64)wide_2)
                    story_error_text_5 = &data_15b0c2;
                append_text_to_builder(append_text_to_builder_7, story_error_text_5);
            }
            append_text_to_builder((int64 *)&wide_1, &data_1632a9);
            free();
            value_1 = value_11 + 1;
            pointer_1 += 24;
        } while (value_11 + 1 < input_int_3721c4);
    }
    append_text_to_builder((int64 *)&wide_1, input_text_1693f1);
    pointer_2 = &data_15b0c2;
    if ((uint64)wide_1)
        pointer_2 = (void *)wide_1;
    text_to_buffer = copy_text_to_buffer(pointer_2, value_14, value_15);
    free();
    return text_to_buffer;
}

// Adds a mod's layer that takes over input.
int64 push_input_layer(int64 arg_1, int64 arg_2, char arg_3) {
    uint32 value_1;
    int value_2;
    int64 module, value_3;
    int *pointer_1;

    value_1 = 0;
    if (measure_text_length_limited(arg_2, 0x64u) - 1 <= 0x63) {
        value_2 = input_int_3700a4;
        if (input_int_3700a4 != 64) {
            ++input_int_3700a4;
            pointer_1 = &input_int_3700b0[32 * (int64)value_2];
            value_1 = ++input_int_372dd0;
            module = find_module_by_address();
            if (module)
                value_3 = AT(uint64, module, 16);
            else
                value_3 = 0;
            *pointer_1 = value_1;
            pointer_1[1] = 0;
            *((uint64 *)pointer_1 + 1) = value_3;
            pointer_1[4] = arg_3 & 0xF;
            AT(uint128, pointer_1, 5) = 0;
            AT(uint128, pointer_1, 9) = 0;
            AT(uint128, pointer_1, 13) = 0;
            AT(uint128, pointer_1, 17) = 0;
            AT(uint128, pointer_1, 21) = 0;
            AT(uint128, pointer_1, 25) = 0;
            *((uint128 *)pointer_1 + 7) = 0;
            copy_string_bounded_import();
        }
    }
    return value_1;
}

// Removes an input layer by id.
int64 remove_input_layer(int arg_1) {
    bool value_1, value_3;
    uint64 value_2;
    int *pointer_1;

    if (input_int_3700a4 <= 0) {
        return 0;
    } else if (input_int_3700b0 == arg_1) {
        value_1 = 1;
    LABEL_9:
        --input_int_3700a4;
        memmove();
    } else {
        value_2 = 1;
        pointer_1 = &input_int_3700b0;
        while (input_int_3700a4 != value_2) {
            ++value_2;
            value_3 = pointer_1[32] == arg_1;
            pointer_1 += 32;
            if (value_3) {
                value_1 = value_2 - 1 < (uint32)input_int_3700a4;
                goto LABEL_9;
            }
        }
        return (uint32)input_int_3700a4 > value_2;
    }
    return value_1;
}

// Tells whether this layer is on top.
int64 is_top_input_layer(int arg_1) {
    return input_int_3700a4 && input_int_3700b0[32 * (int64)input_int_3700a4 - 32] == arg_1;
}

// Copies the name of the top layer and returns its id.
int64 get_top_input_layer(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_3;
    int value_2;
    int *pointer_1;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;

    value_1 = arg_2;
    value_2 = input_int_3700a4;
    pointer_1 = &input_int_3700b0[32 * (int64)(input_int_3700a4 - 1)];
    value_3 = 0;
    pointer_2 = 0;
    if (input_int_3700a4)
        pointer_2 = &input_int_3700b0[32 * (int64)(input_int_3700a4 - 1)];
    pointer_3 = pointer_2 + 5;
    pointer_4 = (int *)&data_15b0c2;
    if (input_int_3700a4)
        pointer_4 = pointer_3;
    copy_text_to_buffer(pointer_4, arg_1, value_1);
    if (value_2)
        return (uint32)*pointer_1;
    return value_3;
}

// Looks up inputBlocked and calls it.
int64 PC_CALL is_input_blocked() {
    int64 value_1, value_3;
    uint32 (*value_2)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    value_2 = (uint32 (*)(char *, int64, int64, int64))find_script_api_function(aInputblocked);
    return value_2(aInputblocked, value_1, value_3, 1) != 0;
}

// Script function that tells whether a key or pad button is down.
int64 PC_CALL keyIsDown(int64 arg_1) {
    uint32 value_1, value_2;

    value_1 = arg_1;
    value_2 = 0;
    if ((uint32)(arg_1 - 255) >= 0xFFFFFF02 && (uint32)get_game_tick_time() - int_38eba4 <= 0x1F4 && (uint32)return_one() &&
        !(uint8)check_input_held_elsewhere()) {
        if (value_1 - 195 > 0xF)
            return (uint8)forward_to_query_13de0(value_1);
        else
            return ((uint32)forward_to_query_2a930() & *(uint32 *)&input_text_1a0730[4 * value_1 - 780]) != 0;
    }
    return value_2;
}

// Keeps chosen pad buttons from reaching the game. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 holdGamePad(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5, int arg_6) {
    int64 i, value_2, value_3;
    uint32 value_1;
    int64 result;

    value_1 = 0;
    for (i = 4; i != 124; i += 8) {
        value_2 = 0;
        if (((uint32)arg_3 & *(uint32 *)((uint8 *)&input_data_1a0770 + i - 4)) != 0)
            value_2 = *(uint32 *)((char *)&input_data_1a0770 + i);
        value_1 |= value_2;
    }
    result = 0;
    if ((arg_3 & 0xFFF00C00) == 0) {
        if ((uint32)arg_3 >= 0x40000 && !input_byte_38eba8) {
            input_byte_38eba8 = 1;
            write_log_line_cc1cc(aHoldgamepadThe, value_2, arg_3, &input_data_1a0770, arg_5, arg_6, value_3);
        }
        if (value_1)
            ignore_value_hook(value_1);
        return value_1 != 0;
    }
    return result;
}

// Returns the recently read values of the pad sticks.
int64 get_pad_stick_values(uint32 *pointer_1) {
    uint32 game_tick_time, value_1, value_2;

    if (!byte_38eba9 && (uint8)is_on_script_thread())
        read_pad_sticks();
    byte_38eba9 = 1;
    game_tick_time = get_game_tick_time() - input_int_38ebac;
    if (pointer_1) {
        value_1 = 0x80000000;
        if (game_tick_time < 0xFB)
            value_1 = input_int_1eca08;
        *pointer_1 = value_1;
    }
    value_2 = 0x80000000;
    if (game_tick_time < 0xFB)
        return (uint32)input_int_1eca0c;
    return value_2;
}

// Reads the controller and stores its stick values. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
int64 read_pad_sticks(void) {
    int128 player_person_handle;
    int64 value_1, value_4, value_5, value_10, result, player_person_handle_2, value_17;
    int value_2, value_3, value_7, value_8, value_9, value_11, value_12, phone_open_again, value_13, value_14, value_15;
    char value_6, check_entity_exists_2;
    bool is_input_captured_2;
    uint32 value_16;
    uint8 value_18;
    uint8 *call_game_native_2;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    player_person_handle_2 = get_player_person_handle();
    *(uint64 *)&player_person_handle = player_person_handle_2;
    value_17 = value_1;
    *((uint64 *)&player_person_handle + 1) = value_1;
    value_2 = -2147480576;
    value_3 = 0;
    value_4 = 12;
    check_entity_exists_2 = check_entity_exists(player_person_handle);
    value_18 = ~check_entity_exists_2;
    do {
        value_5 = *(uint64 *)&input_data_1a07f0[value_4 - 12];
        if (is_native_hash_known(value_5)) {
            value_6 = input_data_1a07f0[value_4];
            if (((value_6 != 0) & value_18) == 0) {
                value_7 = value_3;
                value_8 = value_2;
                value_9 = *(uint32 *)&input_data_1a07f0[value_4 - 4];
                if (value_6) {
                    buffer_1[0] = player_person_handle_2;
                    buffer_1[1] = value_17;
                    buffer_1[2] = 1;
                    buffer_1[3] = 0;
                    value_10 = value_5;
                    value_11 = 3;
                } else {
                    buffer_1[0] = 0;
                    value_10 = value_5;
                    value_11 = 0;
                }
                call_game_native_2 = (uint8 *)call_game_native(value_10, buffer_1, value_11);
                value_12 = 0;
                if (*call_game_native_2)
                    value_12 = value_9;
                value_2 = value_9 | value_8;
                value_3 = value_12 | value_7;
            }
        }
        value_4 += 16;
    } while (value_4 != 124);
    phone_open_again = export_is_phone_open_again();
    value_13 = value_3;
    value_14 = value_3 | 0x400;
    if (!phone_open_again)
        value_14 = value_13;
    is_input_captured_2 = is_input_captured();
    value_15 = value_14 | 0x800;
    if (!is_input_captured_2)
        value_15 = value_14;
    value_16 = value_15 | 0x80000000;
    if (check_entity_exists_2)
        value_16 = value_15;
    input_int_1eca0c = value_16;
    input_int_1eca08 = value_2;
    result = get_game_tick_time();
    input_int_38ebac = result;
    return result;
}

// Returns the table of exported key and controller functions.
char ***get_keyboard_export_table(void) {
    return &input_pointer_1f32e0;
}

// Records the current tick and sets a flag.
int64 note_input_event_time(void) {
    int64 result;

    result = get_mod_tick_count();
    input_int_3d82dc = result;
    input_byte_3d82e0 = 1;
    return result;
}

// Tells whether the recorded event is set and recent.
int64 is_input_event_recent(void) {
    int64 result;

    if (input_byte_3d82e0 != 1)
        return 0;
    LOW8(result) = check_event_within_second();
    return result;
}

// Tells whether less than 1000 ticks have passed since the event.
bool check_event_within_second(void) {
    return (uint32)get_mod_tick_count() - input_int_3d82dc < 0x3E8;
}

// Returns the age of the recorded event and clears its flag.
int64 take_input_event_age(uint32 *pointer_1) {
    uint32 value_1;

    LOW8(value_1) = input_byte_3d82e0;
    *pointer_1 = get_mod_tick_count() - input_int_3d82dc;
    input_byte_3d82e0 = 0;
    return value_1;
}

// Returns the state of a key or mouse button, Shift from the pad.
int64 PC_CALL GetAsyncKeyState(int64 arg_1) {
    uint32 value_1;

    value_1 = arg_1;
    throttle_busy_polling_thread();
    if (value_1 == 160 || value_1 == 16)
        return (uint8)is_pointer_button_held() << 15;
    if (value_1 - 1 > 1)
        return forward_to_query_13e30(value_1);
    return take_mouse_button_state(value_1);
}

// Returns the held state of a key or mouse button, Shift from the pad.
int64 PC_CALL GetKeyState(int64 arg_1) {
    uint32 value_1;

    value_1 = arg_1;
    throttle_busy_polling_thread();
    if (value_1 == 160 || value_1 == 16)
        return (uint8)is_pointer_button_held() << 15;
    if (value_1 - 1 > 1)
        return forward_to_query_13eb0(value_1);
    return take_mouse_button_state(value_1);
}

// Sets access denied and returns false.
int64 deny_access_input_stub(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// XInputGetState: fills the controller state from the pad and counts changes.
int64 get_xinput_state(int arg_1, uint128 *pointer_1) {
    int64 result, value_1;
    uint32 value_2;

    throttle_busy_polling_thread();
    result = 1167;
    if (!arg_1 && pointer_1) {
        value_2 = 0;
        value_1 = 0;
        export_fill_info_record(&value_1);
        if (*(uint64 *)((char *)&input_block_3d82e4 + 4) ^ value_1 | HIGH32(input_block_3d82e4) ^ value_2) {
            if (((uint16)value_1 & (uint16)~WORD2(input_block_3d82e4)) != 0) {
                input_int_3d82dc = get_mod_tick_count();
                input_byte_3d82e0 = 1;
            }
            HIGH32(input_block_3d82e4) = value_2;
            *(uint64 *)((char *)&input_block_3d82e4 + 4) = value_1;
            LOW32(input_block_3d82e4) = input_block_3d82e4 + 1;
        }
        *pointer_1 = input_block_3d82e4;
        if (is_active_window_shown())
            ignore_value_hook(0xFFFFFFFFLL);
        return 0;
    }
    return result;
}

// XInputSetState: succeeds for the first controller only.
int64 set_xinput_vibration(int arg_1) {
    int64 result;

    result = 1167;
    if (!arg_1)
        return 0;
    return result;
}

// Fills gamepad capabilities for the first controller.
int64 get_xinput_capabilities(int arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = 1167;
    if (!arg_1) {
        AT(uint128, arg_3, 2) = 0;
        AT(uint16, arg_3, 18) = 0;
        *(uint16 *)arg_3 = 257;
        return 0;
    }
    return result;
}

// Returns the virtual key and shift state for a narrow character.
int64 PC_CALL VkKeyScanA(int64 arg_1) {
    int64 result;

    LOW16(result) = scan_character_to_key((uint8)arg_1);
    return result;
}

// Returns the virtual key and shift state for a wide character.
int64 PC_CALL VkKeyScanW(int64 arg_1) {
    int64 result;

    LOW16(result) = scan_character_to_key((uint16)arg_1);
    return result;
}

// Layout variant of VkKeyScanA.
int64 PC_CALL VkKeyScanExA(int64 arg_1) {
    int64 result;

    LOW16(result) = scan_character_to_key((uint8)arg_1);
    return result;
}

// Layout variant of VkKeyScanW.
int64 PC_CALL VkKeyScanExW(int64 arg_1) {
    int64 result;

    LOW16(result) = scan_character_to_key((uint16)arg_1);
    return result;
}

// Table entry that forwards ToUnicodeEx to the common trampoline.
int64 PC_CALL ToUnicodeEx(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())to_unicode)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

extern _UNKNOWN inside_d382a;

// Returns false for null, else fills the last input time. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_last_input_info(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_d382a);
    return fill_last_input_time((uint32 *)arg_1);
}

// Writes the current tick into a last-input structure.
int64 fill_last_input_time(uint32 *pointer_1) {
    int64 result;

    if (*pointer_1 == 8) {
        pointer_1[1] = get_mod_tick_count();
        return 1;
    }
    return result;
}

extern _UNKNOWN arg_2;

// Maps a character to a virtual key code with shift state.
int16 scan_character_to_key(uint32 arg_1) {
    int64 value_1, value_2;
    int16 result, value_3;

    if (arg_1 - 97 <= 0x19) {
        LOW16(arg_1) = arg_1 - 32;
        return arg_1;
    }
    if (arg_1 - 65 <= 0x19) {
        LOW16(arg_1) = arg_1 | 0x100;
        return arg_1;
    }
    if (arg_1 <= 0x20) {
        value_1 = 0x108002300LL;
        if (_bittest64(&value_1, arg_1))
            return arg_1;
    }
    value_2 = 0;
    while (1) {
        if ((uint8)(&arg_2)[value_2] == arg_1) {
            value_3 = 0;
            return input_data_1bc460[value_2] | value_3;
        }
        if ((uint8)input_text_1a06e0[value_2] == arg_1)
            break;
        ++value_2;
        result = -1;
        if (value_2 == 21)
            return result;
    }
    value_3 = 256;
    return input_data_1bc460[value_2] | value_3;
}

// MapVirtualKey: converts between virtual keys, scan codes and characters.
int64 map_virtual_key(int16 arg_1, int arg_2) {
    int value_1, value_4, value_5, value_6, value_7, value_9;
    char key_to_character;
    int64 result, value_2, value_3, value_8, value_10;
    uint8 *pointer_1;

    if (arg_2 == 4)
        goto LABEL_4;
    if (arg_2 == 2) {
        key_to_character = convert_key_to_character((uint8)arg_1, 0);
        LOW8(result) = key_to_character - 32;
        if ((uint8)(key_to_character - 97) >= 0x1Au)
            LOW8(result) = key_to_character;
        return (uint8)result;
    }
    if (arg_2) {
        if ((arg_1 & 0xFF00) == 0xE000) {
            value_2 = 0;
            while (((uint8)arg_1 | 0x100) != *(uint16 *)&input_data_1f4a30[value_2 + 2]) {
                value_2 += 16;
                if (value_2 == 1600)
                    return 0;
            }
        } else {
            value_8 = 2;
            while ((uint8)arg_1 != *(uint16 *)&input_data_1f4a30[value_8]) {
                value_8 += 16;
                if (value_8 == 1602) {
                    value_9 = (uint8)arg_1 | 0x100;
                    value_10 = 0;
                    while (value_9 != *(uint16 *)&input_data_1f4a30[value_10 + 2]) {
                        value_10 += 16;
                        result = 0;
                        if (value_10 == 1600)
                            return result;
                    }
                    pointer_1 = &input_data_1f4a30[value_10];
                    goto LABEL_39;
                }
            }
            value_2 = 0;
            while ((uint8)arg_1 != *(uint16 *)&input_data_1f4a30[value_2 + 2]) {
                value_2 += 16;
                if (value_2 == 1600)
                    return 0;
            }
        }
        pointer_1 = &input_data_1f4a30[value_2];
    LABEL_39:
        result = 0;
        if ((arg_2 & 0xFFFFFFFD) == 1) {
            result = *pointer_1;
            if (arg_2 == 1 && (uint8)(result + 96) <= 5u)
                return ((uint32)(result - 160) >> 1) | 0x10;
        }
    } else {
    LABEL_4:
        if ((uint8)arg_1 == 16) {
            value_1 = 160;
        } else if ((uint8)arg_1 == 17) {
            value_1 = 162;
        } else {
            value_1 = 164;
            if ((uint8)arg_1 != 18)
                value_1 = (uint8)arg_1;
        }
        value_3 = 2;
        while (value_1 != input_data_1f4a30[value_3 - 2]) {
            value_3 += 16;
            if (value_3 == 1602)
                return 0;
        }
        value_4 = *(uint16 *)&input_data_1f4a30[value_3];
        value_5 = (uint8)value_4;
        value_6 = (value_4 << 23 >> 31) & 0xE000;
        value_7 = 0;
        if (arg_2 == 4)
            value_7 = value_6;
        return value_5 | (uint32)value_7;
    }
    return result;
}

// Returns the character of a virtual key, shifted or not.
int64 convert_key_to_character(int64 arg_1, int64 arg_2) {
    int64 result, value_1, value_2;

    if ((uint32)(arg_1 - 65) <= 0x19) {
        result = (uint8)arg_1 | 0x20u;
        if ((uint8)arg_2)
            return (uint32)arg_1;
        return result;
    }
    if ((uint32)(arg_1 - 96) <= 9) {
        LOW8(arg_1) = arg_1 - 48;
        return (uint32)arg_1;
    }
    if ((uint32)arg_1 <= 0x20) {
        value_1 = 0x108002300LL;
        if (_bittest64(&value_1, (uint32)arg_1))
            return (uint32)arg_1;
    }
    value_2 = 0;
    while (input_data_1bc460[value_2] != (uint32)arg_1) {
        ++value_2;
        result = 0;
        if (value_2 == 21)
            return result;
    }
    LOW8(result) = pick_key_character(arg_1, arg_2, input_data_1bc460, value_2);
    return result;
}

extern _UNKNOWN arg_5;

// Takes a character from the shifted or plain punctuation table.
char pick_key_character(int64 arg_1, char arg_2, int64 arg_3, int64 arg_4) {
    char *text_1;

    text_1 = arg_5;
    if (arg_2)
        text_1 = input_text_1a06e0;
    return text_1[arg_4];
}

// Passes its arguments on to MapVirtualKey.
int64 map_virtual_key_thunk(int64 arg_1, int64 arg_2) {
    return map_virtual_key(arg_1, arg_2);
}

// Writes the narrow name of a key from a table.
int64 get_key_name_text_ansi(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, result;

    value_1 = HIGH16(arg_1) & 0x1FF;
    value_2 = 8;
    while ((uint32)value_1 != *(uint16 *)((char *)&input_data_1f4a30 + value_2 - 6)) {
        value_2 += 16;
        if (value_2 == 1608)
            return 0;
    }
    result = 0;
    if (arg_2) {
        if ((int)arg_3 > 0)
            return copy_key_name_narrow(value_1, arg_2, arg_3, value_2, &input_data_1f4a30);
    }
    return result;
}

// Copies a key name into a narrow buffer.
int64 copy_key_name_narrow(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, int64 arg_5) {
    char value_1;
    int64 result;
    uint64 value_2, value_3;
    char *text_1;

    text_1 = *(char **)(arg_4 + arg_5);
    value_1 = *text_1;
    result = 0;
    if (*text_1) {
        value_2 = 0;
        if (arg_3 >= 2) {
            value_3 = arg_3 - 1;
            value_2 = 0;
            do {
                AT(uint8, arg_2, value_2) = value_1;
                value_1 = text_1[++value_2];
            } while (value_1 && value_2 < value_3);
            result = (uint32)value_2;
        }
    } else {
        value_2 = 0;
    }
    AT(uint8, arg_2, value_2) = 0;
    return result;
}

// Writes the wide name of a key from a table.
int64 get_key_name_text_wide(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, result;

    value_1 = HIGH16(arg_1) & 0x1FF;
    value_2 = 8;
    while ((uint32)value_1 != *(uint16 *)((char *)&input_data_1f4a30 + value_2 - 6)) {
        value_2 += 16;
        if (value_2 == 1608)
            return 0;
    }
    result = 0;
    if (arg_2) {
        if ((int)arg_3 > 0)
            return copy_key_name_wide(value_1, arg_2, arg_3, value_2, &input_data_1f4a30);
    }
    return result;
}

// Copies a key name into a wide buffer.
int64 copy_key_name_wide(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, int64 arg_5) {
    char value_1;
    int64 result;
    uint64 value_2, value_3;
    char *text_1;

    text_1 = *(char **)(arg_4 + arg_5);
    value_1 = *text_1;
    result = 0;
    if (*text_1) {
        value_2 = 0;
        if (arg_3 >= 2) {
            value_3 = arg_3 - 1;
            value_2 = 0;
            do {
                *(uint16 *)(arg_2 + 2 * value_2) = value_1;
                value_1 = text_1[++value_2];
            } while (value_1 && value_2 < value_3);
            result = (uint32)value_2;
        }
    } else {
        value_2 = 0;
    }
    *(uint16 *)(arg_2 + 2 * value_2) = 0;
    return result;
}

// Fills the 256 key states.
int64 get_keyboard_state(int64 arg_1) {
    int64 i;
    int16 forward_to_query;

    throttle_busy_polling_thread();
    for (i = 0; i != 256; ++i) {
        forward_to_query = forward_to_query_13eb0((uint32)i);
        AT(uint8, arg_1, i) = HIGH8(forward_to_query) & 0x80 | forward_to_query & 1;
    }
    return 1;
}

// Turns a virtual key and key state into a character, honoring shift and caps.
int64 translate_key_to_unicode(int64 arg_1, int64 arg_2, uint8 *pointer_1, uint16 *pointer_2, uint32 arg_3) {
    uint32 value_1;
    int value_2, value_3;
    char key_to_character;

    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (pointer_1) {
        if ((char)pointer_1[17] < 0)
            return 0;
        value_3 = (uint8)pointer_1[16] >> 7;
        value_2 = pointer_1[20] & ((uint32)(arg_1 - 65) < 0x1A);
    }
    key_to_character = convert_key_to_character(arg_1, value_3 != value_2);
    if ((int)arg_3 > 0) {
        if (pointer_2) {
            if (key_to_character) {
                *pointer_2 = key_to_character;
                value_1 = 1;
                if (arg_3 >= 2)
                    pointer_2[1] = 0;
            }
        }
    }
    return value_1;
}

// Passes its arguments on to the key translation.
int64 to_unicode(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return translate_key_to_unicode(arg_1, arg_2, (uint8 *)arg_3, (uint16 *)arg_4, arg_5);
}

// Returns the US English keyboard layout handle.
int64 get_keyboard_layout(void) {
    return 67699721;
}

// Sets access denied and returns false.
int64 deny_keyboard_call(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Writes the fixed layout name.
void get_keyboard_layout_name(uint128 *pointer_1) {
    *pointer_1 = input_block_16bd10;
}

// Sets error 1168 and returns false.
int64 fail_with_not_found(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 1168;
    return 0;
}

// Returns the HID invalid preparsed data status.
int64 fail_hid_preparsed_data(void) {
    return 3222339585LL;
}

// Sets error 259 and returns false.
int64 report_no_more_devices(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 259;
    return 0;
}

// Sets invalid handle and returns -1.
int64 fail_with_invalid_device_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0xFFFFFFFFLL;
}

// Probably: stores a drawn character's screen rectangle and returns whether it is highlighted.
bool record_key_hint_area(char *text_1, float amount_1, float amount_2, float amount_3) {
    uint64 screen_size, value_1;
    int screen_size_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    float amount_4, amount_5, amount_6, amount_7;
    int64 value_2, value_3, value_4, value_6;
    int64 value_5;
    bool result;
    char *text_2;
    uint32 *pointer_1;
    uint32 *pointer_2;

    screen_size = get_screen_size();
    screen_size_2 = screen_size;
    value_1 = HIGH32(screen_size);
    memcpy_import();
    vector_1.m128_f32[0] = (float)screen_size_2 * amount_1;
    vector_2.m128_f32[0] = amount_2 * (float)(int)value_1;
    amount_4 = amount_3 * (float)(int)value_1;
    value_2 = (uint32)input_int_477d88;
    value_3 = *((int *)&input_data_477d80 + (uint32)input_int_477d88);
    if (value_3 <= 191) {
        *((uint32 *)&input_data_477d80 + (uint32)input_int_477d88) = value_3 + 1;
        text_2 = (char *)&input_data_477d90 + 4608 * value_2;
        value_4 = 3 * value_3;
        *(uint32 *)&text_2[8 * value_4] = 0;
        *(uint32 *)&text_2[8 * value_4 + 4] = vector_1.m128_i32[0];
        *(uint32 *)&text_2[8 * value_4 + 8] = vector_2.m128_i32[0];
        *(float *)&text_2[8 * value_4 + 12] = amount_4;
        *(uint32 *)&text_2[8 * value_4 + 16] = -1;
        text_2[8 * value_4 + 20] = 0;
    }
    value_5 = value_2 == 0;
    value_6 = *((uint32 *)&input_data_477d80 + value_5);
    result = 1;
    if ((int)value_6 > 0) {
        amount_5 = amount_4 * *(float *)&int_16c910;
        pointer_1 = (uint32 *)((char *)&input_data_477d90 + 4608 * value_5);
        pointer_2 = 0;
        do {
            vector_3 = (Vec128)(uint32)pointer_1[1];
            amount_6 = vector_1.m128_f32[0] - vector_3.m128_f32[0];
            vector_4 = vector_3;
            vector_4.m128_f32[0] = vector_3.m128_f32[0] - vector_1.m128_f32[0];
            vector_5 = mm_cmplt_ss(vector_3, vector_1);
            vector_5.m128_i32[0] = mm_andnot_ps(vector_5, vector_4).m128_u32[0] | LOW32(amount_6) & vector_5.m128_i32[0];
            vector_6 = (Vec128)(uint32)pointer_1[2];
            vector_4.m128_f32[0] = vector_2.m128_f32[0] - vector_6.m128_f32[0];
            vector_7 = vector_6;
            vector_7.m128_f32[0] = vector_6.m128_f32[0] - vector_2.m128_f32[0];
            vector_8 = mm_cmplt_ss(vector_6, vector_2);
            amount_7 =
                AS_FLOAT(mm_andnot_ps(vector_8, vector_7).m128_u32[0] | vector_4.m128_i32[0] & vector_8.m128_i32[0]) + vector_5.m128_f32[0];
            if (*pointer_1 == 0 && amount_5 >= amount_7) {
                amount_5 = amount_7;
                pointer_2 = pointer_1;
            }
            pointer_1 += 6;
            --value_6;
        } while (value_6);
        if (pointer_2)
            result = *((uint8 *)pointer_2 + 20) != 0;
    }
    input_byte_47a190 = result;
    return result;
}

// Probably: checks the previous frame's recorded characters to decide on the highlight.
bool is_key_hint_row_selected(char *text_1) {
    int64 value_1;
    int value_2, value_6;
    int64 value_3, value_7;
    char value_4, value_5;
    bool result;
    char *text_2;

    memcpy_import();
    value_1 = input_int_477d88 == 0;
    value_2 = input_data_477d80[value_1];
    if (value_2 <= 0)
        return 1;
    if (value_2 == 1) {
        value_3 = 0;
        value_4 = 0;
        value_5 = 0;
    } else {
        text_2 = (char *)&input_data_477d90 + 4608 * value_1;
        value_3 = 0;
        value_4 = 0;
        value_5 = 0;
        do {
            if (!*(uint32 *)text_2) {
                if (text_2[20])
                    value_4 = 1;
                else
                    value_5 = 1;
            }
            if (!*((uint32 *)text_2 + 6)) {
                if (text_2[44])
                    value_4 = 1;
                else
                    value_5 = 1;
            }
            value_3 += 2;
            text_2 += 48;
        } while ((value_2 & 0x7FFFFFFE) != value_3);
    }
    if ((value_2 & 1) != 0) {
        value_6 = 9 * value_1;
        value_7 = 3 * value_3;
        if (!*(uint32 *)((char *)&input_data_477d90 + 8 * value_7 + (uint32)(value_6 << 9))) {
            if (*((uint8 *)&input_data_477d90 + 8 * value_7 + (uint32)(value_6 << 9) + 20))
                value_4 = 1;
            else
                value_5 = 1;
        }
    }
    result = (value_5 & 1) == 0;
    if ((value_5 & 1) != 0 && (value_4 & 1) != 0)
        return input_byte_47a190 != 0;
    return result;
}

// Probably: each tick reads the recorded character areas and swaps the two buffers.
void *process_recorded_key_hints(double amount_1, double amount_2, double amount_3, double amount_4, double amount_5, double amount_6,
                                 double amount_7, double amount_8) {
    int64 value_1, value_2, value_3, value_4, i, value_11;
    float amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15, amount_16;
    int value_5, value_7, value_9, value_10;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    bool value_6;
    uint32 value_8;
    void *result;
    char *text_1;
    int32 *pointer_1;

    value_1 = (uint32)input_int_477d88;
    result = &input_data_477d80;
    value_2 = *((uint32 *)&input_data_477d80 + (uint32)input_int_477d88);
    if ((int)value_2 > 0) {
        text_1 = (char *)&input_data_477d90 + 4608 * (uint32)input_int_477d88;
        value_3 = 0;
        amount_9 = *(float *)&int_16c900;
        amount_10 = *(float *)&int_16c648;
        amount_11 = *(float *)&int_16c78c;
        do {
            value_4 = 3 * value_3;
            *(uint32 *)&text_1[8 * value_4 + 16] = -1;
            text_1[8 * value_4 + 20] = 0;
            amount_12 = *(float *)&text_1[24 * value_3 + 4];
            value_5 = -1;
            pointer_1 = (int32 *)((char *)&input_data_477d90 + 4608 * value_1 + 12);
            for (i = 0; i != value_2; ++i) {
                amount_13 = *((float *)pointer_1 - 2);
                if (amount_13 < amount_12) {
                    vector_1 = (Vec128) * (uint32 *)&text_1[24 * value_3 + 8];
                    vector_2.m128_i32[0] = *(pointer_1 - 1);
                    amount_14 = vector_2.m128_f32[0] - vector_1.m128_f32[0];
                    vector_3 = vector_1;
                    vector_3.m128_f32[0] = vector_1.m128_f32[0] - vector_2.m128_f32[0];
                    vector_4 = mm_cmplt_ss(vector_1, vector_2);
                    vector_4.m128_i32[0] = mm_andnot_ps(vector_4, vector_3).m128_u32[0] | LOW32(amount_14) & vector_4.m128_i32[0];
                    vector_5 = (Vec128) * (uint32 *)&text_1[24 * value_3 + 12];
                    amount_15 = *(float *)&text_1[24 * value_3 + 12] * amount_9;
                    if (vector_4.m128_f32[0] <= amount_15) {
                        vector_6.m128_i32[0] = *pointer_1;
                        vector_7 = (Vec128) * (uint32 *)&text_1[24 * value_3 + 12];
                        vector_7.m128_f32[0] = vector_5.m128_f32[0] - *(float *)pointer_1;
                        vector_8 = mm_cmplt_ss(vector_5, vector_6);
                        if (AS_FLOAT(mm_andnot_ps(vector_8, vector_7).m128_u32[0] |
                                     AS_UINT32(*(float *)pointer_1 - vector_5.m128_f32[0]) & vector_8.m128_i32[0]) <= amount_15) {
                            value_6 = (float)(amount_12 - amount_13) <= (float)(vector_5.m128_f32[0] * amount_10);
                            amount_16 = vector_5.m128_f32[0] * amount_11;
                            if (value_6 && amount_16 <= (float)(amount_12 - amount_13) &&
                                (value_5 < 0 || amount_13 > *(float *)&text_1[24 * value_5 + 4])) {
                                *(uint32 *)&text_1[24 * value_3 + 16] = i;
                                value_5 = i;
                            }
                        }
                    }
                }
                pointer_1 += 6;
            }
            ++value_3;
        } while (value_3 != value_2);
        value_7 = 0;
        do {
            value_8 = 0;
            value_9 = value_7;
            do {
                value_9 = *(uint32 *)&text_1[24 * value_9 + 16];
                ++value_8;
            } while (value_9 >= 0);
            if (value_8 >= 3) {
                value_10 = value_7;
                do {
                    value_11 = 3LL * (uint32)value_10;
                    text_1[8 * value_11 + 20] = 1;
                    value_10 = *(uint32 *)&text_1[8 * value_11 + 16];
                } while (value_10 >= 0);
            }
            ++value_7;
        } while (value_7 != (uint32)value_2);
    }
    input_int_477d88 = value_1 == 0;
    *((uint32 *)&input_data_477d80 + (value_1 == 0)) = 0;
    input_byte_47a190 = 0;
    return result;
}

// Unpacks a packed controller mapping into a structure with defaults.
uint128 *parse_key_mapping_entry(uint128 *pointer_1, uint8 *pointer_2) {
    uint8 value_1, value_5;
    int value_2, value_3, value_6, value_7;
    int64 value_4;
    uint128 *result;

    result = pointer_1;
    *(uint128 *)((char *)pointer_1 + 12) = *(int128 *)((char *)&input_block_1bcb9c + 12);
    *pointer_1 = input_block_1bcb9c;
    if (pointer_2 && *pointer_2) {
        value_1 = pointer_2[10];
        value_2 = *((uint16 *)pointer_2 + 1);
        value_3 = *((uint16 *)pointer_2 + 2);
        *((uint8 *)result + 4) = value_1;
        *((uint32 *)result + 2) = value_2;
        *((uint32 *)result + 3) = value_3;
        if (value_1 == 0xFF)
            LOW32(value_4) = 0;
        else
            value_4 = *pointer_2 != 0;
        value_5 = pointer_2[20];
        value_6 = *((uint16 *)pointer_2 + 6);
        value_7 = *((uint16 *)pointer_2 + 7);
        *((uint8 *)result + 16) = value_5;
        *((uint32 *)result + 5) = value_6;
        *((uint32 *)result + 6) = value_7;
        if (value_5 != 0xFF)
            LOW32(value_4) = ((uint32)value_4 < *pointer_2) + (uint32)value_4;
        *(uint32 *)result = value_4;
    }
    return result;
}

// Returns the flag saying a button combination is latched.
int64 get_mapping_capture_flag(void) {
    return (uint8)input_byte_48460c;
}

// Compares the held buttons with the mapping and stores a new combination.
char latch_controller_combination(int64 arg_1, char arg_2) {
    char result, value_1, value_3;
    int value_2, value_4, value_5, value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    char *text_1;
    char *text_2;

    result = 1;
    if (input_byte_48460c)
        return result;
    value_1 = AT(uint8, arg_1, 4);
    value_2 = 0;
    if (value_1 != -1) {
        if (input_byte_1fa2a0 == value_1) {
            text_1 = &input_byte_1fa2a0;
        } else {
            if (input_byte_1fa2ac != value_1)
                goto LABEL_8;
            text_1 = &input_byte_1fa2ac;
        }
        vector_1 = mm_sub_epi32(mm_loadl_epi64((const Vec128 *)(arg_1 + 8)), mm_loadl_epi64((const Vec128 *)(text_1 + 4)));
        vector_2 = mm_srai_epi32(vector_1, 0x1Fu);
        vector_3 = mm_sub_epi32(mm_xor_si128(vector_1, vector_2), vector_2);
        value_2 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_3, 85), vector_3));
    }
LABEL_8:
    value_3 = AT(uint8, arg_1, 16);
    if (value_3 != -1) {
        if (input_byte_1fa2a0 == value_3) {
            text_2 = &input_byte_1fa2a0;
            goto LABEL_13;
        }
        if (input_byte_1fa2ac == value_3) {
            text_2 = &input_byte_1fa2ac;
        LABEL_13:
            vector_4 = mm_sub_epi32(mm_loadl_epi64((const Vec128 *)(arg_1 + 20)), mm_loadl_epi64((const Vec128 *)(text_2 + 4)));
            vector_5 = mm_srai_epi32(vector_4, 0x1Fu);
            vector_6 = mm_sub_epi32(mm_xor_si128(vector_4, vector_5), vector_5);
            value_4 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_6, 85), vector_6));
            if (value_4 > value_2)
                value_2 = value_4;
        }
    }
    value_5 = input_int_484610 + value_2;
    value_6 = 0;
    if (!arg_2)
        value_6 = value_5;
    if (!*(uint32 *)arg_1)
        value_6 = 0;
    input_int_484610 = value_6;
    if (value_6 < 120) {
        vector_7 = mm_loadu_si128((const Vec128 *)arg_1);
        input_data_1fa2a8 = AS(uint128, mm_loadu_si128((const Vec128 *)(arg_1 + 12)));
        input_data_1fa29c = AS(uint128, vector_7);
        return 0;
    } else {
        input_byte_48460c = 1;
        input_int_484610 = 0;
    }
    return result;
}

// Turns controller state into menu key results, with hold and repeat handling.
uint64 evaluate_controller_combination(int64 arg_1, uint8 arg_2, uint8 arg_3, int arg_4) {
    char value_1, value_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    int value_2, value_3, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_13, value_14, value_15, value_16, value_17;
    int value_18, value_19, value_20, value_21, value_22, value_24, value_26, value_27, value_28, value_30;
    int64 value_12, value_32;
    uint64 value_23;
    uint32 value_25, value_31;
    bool value_29, value_33;
    Vec128 vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, fmaxf_2, amount_10, amount_11,
        amount_12, amount_13;
    float amount_14, amount_15, amount_16, amount_17, fmaxf_3, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24,
        amount_25, amount_26;
    float fminf_2, amount_27, amount_28, amount_29, amount_30, amount_31, amount_32, amount_33;
    char *text_1;
    char *text_2;

    value_1 = AT(uint8, arg_1, 4);
    vector_1 = AS(Vec128, 0);
    value_2 = 0;
    if (value_1 == -1) {
        value_3 = 0;
        goto LABEL_12;
    }
    if (input_byte_1fa2a0 == value_1) {
        text_1 = &input_byte_1fa2a0;
    } else {
        value_3 = 0;
        if (input_byte_1fa2ac != value_1)
            goto LABEL_12;
        text_1 = &input_byte_1fa2ac;
    }
    vector_2 = mm_sub_epi32(mm_loadl_epi64((const Vec128 *)(arg_1 + 8)), mm_loadl_epi64((const Vec128 *)(text_1 + 4)));
    value_4 = mm_cvtsi128_si32(vector_2);
    value_5 = -value_4;
    if (value_4 > 0)
        value_5 = value_4;
    value_3 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_2, 85));
    value_6 = -value_3;
    if (value_3 > 0)
        value_6 = value_3;
    vector_1 = mm_andnot_si128(mm_srai_epi32(mm_slli_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_5 + value_6 == 0), 80), 0x1Fu), 0x1Fu),
                               vector_2);
    value_2 = 1;
LABEL_12:
    value_7 = AT(uint8, arg_1, 16);
    if (value_7 == -1)
        goto LABEL_22;
    if (input_byte_1fa2a0 == value_7) {
        text_2 = &input_byte_1fa2a0;
    } else {
        if (input_byte_1fa2ac != value_7)
            goto LABEL_22;
        text_2 = &input_byte_1fa2ac;
    }
    vector_3 = mm_sub_epi32(mm_loadl_epi64((const Vec128 *)(arg_1 + 20)), mm_loadl_epi64((const Vec128 *)(text_2 + 4)));
    ++value_2;
    value_8 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_3, 85));
    value_3 += value_8;
    value_9 = mm_cvtsi128_si32(vector_3);
    value_10 = -value_9;
    if (value_9 > 0)
        value_10 = value_9;
    value_11 = -value_8;
    if (value_8 > 0)
        value_11 = value_8;
    vector_4 = mm_srai_epi32(vector_1, 0x1Fu);
    vector_5 = mm_sub_epi32(mm_xor_si128(vector_1, vector_4), vector_4);
    vector_6 = mm_srai_epi32(
        mm_slli_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_10 + value_11 >
                                                        (uint32)mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_5, 85), vector_5))),
                                       80),
                      0x1Fu),
        0x1Fu);
    vector_1 = mm_or_si128(mm_andnot_si128(vector_6, vector_1), mm_and_si128(vector_3, vector_6));
LABEL_22:
    value_12 = (uint8)(arg_2 | (*(uint32 *)arg_1 > 0));
    vector_7 = mm_loadu_si128((const Vec128 *)arg_1);
    input_data_1fa2a8 = AS(uint128, mm_loadu_si128((const Vec128 *)(arg_1 + 12)));
    input_data_1fa29c = AS(uint128, vector_7);
    value_13 = arg_4 - input_int_484614;
    if (!input_int_484614)
        value_13 = 33;
    value_14 = 100;
    if (value_13 < 100)
        value_14 = value_13;
    if (value_13 <= 0)
        value_14 = 33;
    input_int_484614 = arg_4;
    value_15 = *(uint32 *)arg_1;
    if ((arg_3 | arg_2) == 1 && !value_15) {
        input_byte_1fa270 = 1;
        input_block_1fa271 = 0;
        input_block_1fa281 = 0;
        *(int128 *)((char *)&input_block_1fa281 + 11) = 0;
    }
    value_16 = input_int_484618;
    if (input_int_484618 || !arg_2) {
        if (input_int_484618 == 3) {
            value_17 = input_int_484628--;
            if (value_17 < 2 || (value_16 = 3, arg_2)) {
            LABEL_55:
                input_int_484618 = 0;
                value_16 = 0;
                goto LABEL_56;
            }
            goto LABEL_56;
        }
    } else {
        value_16 = 3 * arg_3 + 1;
        input_int_484618 = value_16;
        input_int_48461c = arg_4;
        input_int_484620 = 0;
        input_byte_484624 = 0;
    }
    if ((uint32)(value_16 - 1) <= 1) {
        if (value_15 >= 2)
            input_byte_484624 = value_16 == 1 || input_byte_484624 != 0;
        if (arg_3) {
            input_int_484618 = 4;
            value_16 = 4;
            goto LABEL_54;
        }
    }
    if (value_16 == 4 || value_16 == 2) {
    LABEL_54:
        if (arg_2)
            goto LABEL_56;
        goto LABEL_55;
    }
    if (value_16 == 1) {
        value_18 = mm_cvtsi128_si32(vector_1);
        value_19 = -value_18;
        if (value_18 > 0)
            value_19 = value_18;
        value_20 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_1, 85));
        value_21 = -value_20;
        if (value_20 > 0)
            value_21 = value_20;
        value_22 = input_int_484620 + value_19 + value_21;
        input_int_484620 = value_22;
        if (arg_2) {
            if (value_22 <= 40 && (uint32)(arg_4 - input_int_48461c) < 0x12C) {
                vector_1 = AS(Vec128, 0);
                value_16 = 1;
            } else {
                input_int_484618 = 2;
                vector_1 = AS(Vec128, 0);
                value_16 = 2;
            }
        } else {
            input_int_484618 = 3;
            input_int_484628 = 3;
            vector_1 = AS(Vec128, 0);
            value_16 = 3;
        }
    }
LABEL_56:
    value_23 = value_12 << 48;
    if (value_15 < 2) {
        input_int_48462c = 0;
        goto LABEL_76;
    }
    if (!value_16 && !arg_2) {
        value_24 = input_int_48462c;
        if (value_2) {
            value_24 = input_int_48462c - value_3 / value_2;
            input_int_48462c = value_24;
        }
        if (value_24 < 60) {
            if (value_24 > -60) {
            LABEL_75:
                input_byte_1fa270 = 1;
                vector_1 = AS(Vec128, 0);
                input_block_1fa271 = 0;
                input_block_1fa281 = 0;
                *(int128 *)((char *)&input_block_1fa281 + 11) = 0;
                goto LABEL_76;
            }
            do {
                value_23 = (uint32)(value_23 - 120) | value_23 & 0xFFFFFFFF00000000LL;
                value_26 = value_24 + 60;
                value_29 = (uint32)value_24 < 0xFFFFFF89;
                value_24 += 60;
            } while (value_29);
        } else {
            value_25 = value_24 - 60;
            value_26 = ((uint8)((value_24 - 60) / 0x3Cu) + 1) & 3;
            if ((((uint8)((value_24 - 60) / 0x3Cu) + 1) & 3) != 0) {
                value_27 = 60 * value_26;
                value_28 = 0;
                do {
                    value_23 = (uint32)(value_23 + 120) | value_23 & 0xFFFFFFFF00000000LL;
                    value_28 += 60;
                } while (value_27 != value_28);
                value_24 -= value_28;
                value_26 = value_24;
                if (value_25 < 0xB4)
                    goto LABEL_74;
                goto LABEL_73;
            }
            if (value_25 >= 0xB4) {
                do {
                LABEL_73:
                    value_23 = value_23 & 0xFFFFFFFF00000000LL | (uint32)(value_23 + 480);
                    value_26 = value_24 - 240;
                    value_29 = (uint32)(value_24 - 300) < 0xFFFFFF88;
                    value_24 -= 240;
                } while (value_29);
            }
        }
    LABEL_74:
        input_int_48462c = value_26;
        value_23 &= 0xFFFF0000FFFFFFFFLL;
        goto LABEL_75;
    }
LABEL_76:
    if (value_16 == 1)
        goto LABEL_81;
    if (value_16 == 2) {
        value_30 = mm_movemask_pd((Vec128)mm_cmpeq_epi32((Vec128)0LL, mm_shuffle_epi32(vector_1, 80))) ^ 3;
        if ((value_30 & 1) == 0 && !((uint8)value_30 >> 1) && input_byte_1fa270)
            goto LABEL_81;
    }
    vector_8 = AS(Vec128, 0);
    vector_8.m128_f32[0] = (float)value_14;
    if (value_2) {
        if (value_15 >= 2 && !value_16 && !arg_2)
            goto LABEL_82;
        vector_9 = mm_cvtepi32_ps(vector_1);
        vector_10 = mm_shuffle_ps(vector_8, vector_8, 0);
        vector_11 = mm_div_ps(mm_mul_ps((Vec128)input_block_16c130, vector_9), vector_10);
        vector_12 = mm_mul_ps(vector_11, vector_11);
        vector_13.m128_f32[0] =
            (float)(vector_11.m128_f32[0] * vector_11.m128_f32[0]) + mm_shuffle_ps(vector_12, vector_12, 85).m128_f32[0];
        vector_12.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_13.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
        amount_1 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / vector_12.m128_f32[0]) + vector_12.m128_f32[0]) *
                                           *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / vector_12.m128_f32[0]) + vector_12.m128_f32[0]) *
                                   *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_2 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_1) + amount_1) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_1) + amount_1) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_3 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_2) + amount_2) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_2) + amount_2) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_4 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_3) + amount_3) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_3) + amount_3) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_5 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_4) + amount_4) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_4) + amount_4) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_6 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_5) + amount_5) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_5) + amount_5) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        amount_7 = (float)((float)(vector_13.m128_f32[0] /
                                   (float)((float)((float)(vector_13.m128_f32[0] / amount_6) + amount_6) * *(float *)&int_16c700)) +
                           (float)((float)((float)(vector_13.m128_f32[0] / amount_6) + amount_6) * *(float *)&int_16c700)) *
                   *(float *)&int_16c700;
        LOW32(amount_8) =
            mm_cmplt_ss((Vec128)0LL, vector_13).m128_u32[0] &
            AS_UINT32((float)((float)(vector_13.m128_f32[0] /
                                      (float)((float)((float)(vector_13.m128_f32[0] / amount_7) + amount_7) * *(float *)&int_16c700)) +
                              (float)((float)((float)(vector_13.m128_f32[0] / amount_7) + amount_7) * *(float *)&int_16c700)) *
                      *(float *)&int_16c700);
        LOW32(amount_9) = mm_shuffle_ps(vector_9, vector_9, 85).m128_u32[0];
        if (input_byte_1fa270 || *(float *)((char *)&input_block_1fa281 + 11) <= *(float *)&input_int_16c908) {
            *(float *)((char *)&input_block_1fa281 + 11) = amount_8;
            if (input_byte_1fa270) {
                vector_10 = mm_add_ps((Vec128) * (uint64 *)((char *)&input_block_1fa271 + 3), vector_9);
                mm_storel_ps((double *)((char *)&input_block_1fa271 + 3), vector_10);
                amount_17 = mm_shuffle_ps(vector_10, vector_10, 85).m128_f32[0];
                if (*(float *)&int_16c660 <= amount_17 && vector_10.m128_f32[0] <= *(float *)&int_16c888 &&
                    *(float *)&int_16c660 <= vector_10.m128_f32[0] && amount_17 <= *(float *)&int_16c888) {
                    goto LABEL_82;
                }
                input_byte_1fa270 = 0;
                mm_storel_ps((double *)((char *)&input_block_1fa281 + 3), vector_11);
                *(uint64 *)((char *)&input_block_1fa281 + 15) = 0;
                input_int_1fa298 = arg_4;
                value_33 = 0;
                goto LABEL_107;
            }
            value_33 = 0;
        } else {
            value_33 = (float)(*(float *)((char *)&input_block_1fa281 + 11) * *(float *)&int_16c6b0) > amount_8;
            *(float *)((char *)&input_block_1fa281 + 11) = amount_8;
        }
        vector_17 = (Vec128)(uint32)input_int_16c934;
        vector_17.m128_f32[0] = *(float *)&input_int_16c934 + vector_8.m128_f32[0];
        vector_18 = mm_add_ps(mm_div_ps(mm_mul_ps(mm_sub_ps(vector_11, (Vec128) * (uint64 *)((char *)&input_block_1fa281 + 3)), vector_10),
                                        mm_shuffle_ps(vector_17, vector_17, 0)),
                              (Vec128) * (uint64 *)((char *)&input_block_1fa281 + 3));
        mm_storel_ps((double *)((char *)&input_block_1fa281 + 3), vector_18);
        vector_19 = mm_mul_ps(vector_18, vector_18);
        vector_13.m128_f32[0] =
            (float)(vector_18.m128_f32[0] * vector_18.m128_f32[0]) + mm_shuffle_ps(vector_19, vector_19, 85).m128_f32[0];
        amount_17 = amount_9;
        vector_10.m128_i32[0] = vector_9.m128_i32[0];
    LABEL_107:
        fmaxf_3 = AS(float, fmaxf(AS(vec_f4, vector_13.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
        amount_18 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / fmaxf_3) + fmaxf_3) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / fmaxf_3) + fmaxf_3) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_19 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_18) + amount_18) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_18) + amount_18) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_20 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_19) + amount_19) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_19) + amount_19) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_21 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_20) + amount_20) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_20) + amount_20) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_22 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_21) + amount_21) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_21) + amount_21) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_23 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_22) + amount_22) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_22) + amount_22) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_24 = (float)((float)(vector_13.m128_f32[0] /
                                    (float)((float)((float)(vector_13.m128_f32[0] / amount_23) + amount_23) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_13.m128_f32[0] / amount_23) + amount_23) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        LOW32(amount_25) =
            mm_cmplt_ss((Vec128)0LL, vector_13).m128_u32[0] &
            AS_UINT32((float)((float)(vector_13.m128_f32[0] /
                                      (float)((float)((float)(vector_13.m128_f32[0] / amount_24) + amount_24) * *(float *)&int_16c700)) +
                              (float)((float)((float)(vector_13.m128_f32[0] / amount_24) + amount_24) * *(float *)&int_16c700)) *
                      *(float *)&int_16c700);
        amount_26 = 0.0;
        fminf_2 = AS(float, fminf(AS(vec_f4, amount_25 / *(float *)&input_int_16c644), AS(vec_f4, *(float *)&int_16c594)));
        amount_27 =
            (float)((float)(*(float *)&int_16c910 - (float)(fminf_2 + fminf_2)) * (float)(fminf_2 * fminf_2)) + *(float *)&int_16c700;
        amount_28 = (float)(vector_10.m128_f32[0] * amount_27) + *(float *)((char *)&input_block_1fa271 + 11);
        amount_29 = (float)(amount_27 * amount_17) + *(float *)((char *)&input_block_1fa271 + 15);
        if (value_33) {
            amount_30 = 0.0;
        } else {
            amount_31 = vector_8.m128_f32[0] /
                        (float)((float)(*(float *)&int_16c578 /
                                        (float)((float)((float)(amount_25 * *(float *)&input_int_16c634) + *(float *)&int_16c738) *
                                                *(float *)&input_int_16c5c4)) +
                                vector_8.m128_f32[0]);
            amount_30 = amount_28 - (float)(amount_31 * amount_28);
            amount_26 = amount_29 - (float)(amount_31 * amount_29);
        }
        *(float *)((char *)&input_block_1fa271 + 15) = amount_26;
        *(float *)((char *)&input_block_1fa271 + 11) = amount_30;
        amount_32 = vector_9.m128_f32[0] + *(float *)((char *)&input_block_1fa281 + 15);
        *(float *)((char *)&input_block_1fa281 + 15) = amount_32;
        amount_33 = amount_9 + *(float *)&input_int_1fa294;
        input_int_1fa294 = LOW32(amount_33);
        if (*(float *)&int_16c660 <= amount_33 && amount_32 <= *(float *)&int_16c888 && *(float *)&int_16c660 <= amount_32 &&
            amount_33 <= *(float *)&int_16c888) {
            if ((uint32)(arg_4 - input_int_1fa298) < 0x96)
                goto LABEL_82;
            goto LABEL_115;
        }
        *(uint64 *)((char *)&input_block_1fa281 + 15) = 0;
        input_int_1fa298 = arg_4;
        goto LABEL_82;
    }
    if (value_15) {
    LABEL_81:
        input_byte_1fa270 = 1;
        input_block_1fa271 = 0;
        input_block_1fa281 = 0;
        *(int128 *)((char *)&input_block_1fa281 + 11) = 0;
        goto LABEL_82;
    }
    if (!input_byte_1fa270) {
        vector_14.m128_f32[0] = (float)(*(float *)((char *)&input_block_1fa281 + 3) * *(float *)((char *)&input_block_1fa281 + 3)) +
                                (float)(*(float *)((char *)&input_block_1fa281 + 7) * *(float *)((char *)&input_block_1fa281 + 7));
        fmaxf_2 = AS(float, fmaxf(AS(vec_f4, vector_14.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
        amount_10 =
            (float)(vector_14.m128_f32[0] / (float)((float)((float)(vector_14.m128_f32[0] / fmaxf_2) + fmaxf_2) * *(float *)&int_16c700)) +
            (float)((float)((float)(vector_14.m128_f32[0] / fmaxf_2) + fmaxf_2) * *(float *)&int_16c700);
        amount_11 =
            (float)(vector_14.m128_f32[0] / (float)((float)((float)(vector_14.m128_f32[0] / (float)(amount_10 * *(float *)&int_16c700)) +
                                                            (float)(amount_10 * *(float *)&int_16c700)) *
                                                    *(float *)&int_16c700)) +
            (float)((float)((float)(vector_14.m128_f32[0] / (float)(amount_10 * *(float *)&int_16c700)) +
                            (float)(amount_10 * *(float *)&int_16c700)) *
                    *(float *)&int_16c700);
        amount_12 = (float)((float)(vector_14.m128_f32[0] /
                                    (float)((float)((float)(vector_14.m128_f32[0] / (float)(amount_11 * *(float *)&int_16c700)) +
                                                    (float)(amount_11 * *(float *)&int_16c700)) *
                                            *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_14.m128_f32[0] / (float)(amount_11 * *(float *)&int_16c700)) +
                                            (float)(amount_11 * *(float *)&int_16c700)) *
                                    *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_13 = (float)((float)(vector_14.m128_f32[0] /
                                    (float)((float)((float)(vector_14.m128_f32[0] / amount_12) + amount_12) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_14.m128_f32[0] / amount_12) + amount_12) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_14 = (float)((float)(vector_14.m128_f32[0] /
                                    (float)((float)((float)(vector_14.m128_f32[0] / amount_13) + amount_13) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_14.m128_f32[0] / amount_13) + amount_13) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_15 = (float)((float)(vector_14.m128_f32[0] /
                                    (float)((float)((float)(vector_14.m128_f32[0] / amount_14) + amount_14) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_14.m128_f32[0] / amount_14) + amount_14) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        amount_16 = (float)((float)(vector_14.m128_f32[0] /
                                    (float)((float)((float)(vector_14.m128_f32[0] / amount_15) + amount_15) * *(float *)&int_16c700)) +
                            (float)((float)((float)(vector_14.m128_f32[0] / amount_15) + amount_15) * *(float *)&int_16c700)) *
                    *(float *)&int_16c700;
        vector_8.m128_f32[0] =
            vector_8.m128_f32[0] /
            (float)((float)(*(float *)&int_16c578 /
                            (float)((float)((float)(AS_FLOAT(mm_cmplt_ss((Vec128)0LL, vector_14).m128_u32[0] &
                                                             AS_UINT32((float)((float)(vector_14.m128_f32[0] /
                                                                                       (float)((float)((float)(vector_14.m128_f32[0] /
                                                                                                               amount_16) +
                                                                                                       amount_16) *
                                                                                               *(float *)&int_16c700)) +
                                                                               (float)((float)((float)(vector_14.m128_f32[0] / amount_16) +
                                                                                               amount_16) *
                                                                                       *(float *)&int_16c700)) *
                                                                       *(float *)&int_16c700)) *
                                                    *(float *)&input_int_16c634) +
                                            *(float *)&int_16c738) *
                                    *(float *)&input_int_16c5c4)) +
                    vector_8.m128_f32[0]);
        vector_15 = mm_sub_ps((Vec128) * (uint64 *)((char *)&input_block_1fa271 + 11),
                              mm_mul_ps(mm_shuffle_ps(vector_8, vector_8, 0), (Vec128) * (uint64 *)((char *)&input_block_1fa271 + 11)));
        mm_storel_ps((double *)((char *)&input_block_1fa271 + 11), vector_15);
        vector_16 = mm_mul_ps(vector_15, vector_15);
        vector_15.m128_f32[0] =
            (float)(vector_15.m128_f32[0] * vector_15.m128_f32[0]) + mm_shuffle_ps(vector_16, vector_16, 85).m128_f32[0];
        vector_16.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_15.m128_f32[0]), AS(vec_f4, *(float *)&int_16c594)));
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        vector_16.m128_f32[0] =
            (float)((float)(vector_15.m128_f32[0] /
                            (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                    *(float *)&int_16c700)) +
                    (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                            *(float *)&int_16c700)) *
            *(float *)&int_16c700;
        if (*(float *)&int_16c700 >
            AS_FLOAT(
                AS_UINT32((float)((float)(vector_15.m128_f32[0] /
                                          (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                                  *(float *)&int_16c700)) +
                                  (float)((float)((float)(vector_15.m128_f32[0] / vector_16.m128_f32[0]) + vector_16.m128_f32[0]) *
                                          *(float *)&int_16c700)) *
                          *(float *)&int_16c700) &
                mm_cmplt_ss((Vec128)0LL, vector_15).m128_u32[0])) {
        LABEL_115:
            input_byte_1fa270 = 1;
            input_block_1fa271 = 0;
            input_block_1fa281 = 0;
            *(int128 *)((char *)&input_block_1fa281 + 11) = 0;
        }
    }
LABEL_82:
    value_31 = value_16 & 0xFFFFFFFE;
    value_32 = 0x100000000LL;
    if (input_byte_484624)
        value_32 = 0;
    if (value_31 != 2)
        value_32 = 0;
    return ((uint64)((input_byte_484624 != 0) & (uint8)(value_31 == 2)) << 40) | value_23 | value_32;
}

// Restores the default mapping and clears the button state.
void reset_controller_mapping(void) {
    input_data_1fa2a8 = *(int128 *)((char *)&input_block_1bcb9c + 12);
    input_data_1fa29c = input_block_1bcb9c;
    input_int_484618 = 0;
    input_int_48462c = 0;
    input_int_484628 = 0;
    input_int_484620 = 0;
    input_byte_484624 = 0;
    input_byte_1fa270 = 1;
    input_block_1fa271 = 0;
    input_block_1fa281 = 0;
    *(int128 *)((char *)&input_block_1fa281 + 11) = 0;
    input_int_484614 = 0;
    input_byte_48460c = 0;
    input_int_484610 = 0;
}

// Stores the console keyboard read functions.
int64 set_keyboard_functions(int64 arg_1) {
    int64 result;

    result = AT(uint64, arg_1, 16);
    input_long_484688 = result;
    input_block_484678 = *(uint128 *)arg_1;
    return result;
}

// Reads the console keyboard and turns typed input into key events. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 feed_keyboard_to_mods(uint8 *pointer_1, void (*pointer_2)(int64, int64)) {
    int64 value_1, value_2, value_5, value_8, value_10, value_11, value_12, value_13, value_15, value_20, value_21, value_22, value_23,
        value_27;
    char value_3, value_6;
    int value_4, value_7, value_9, value_17, value_19, value_26;
    uint16 value_14, value_24;
    uint32 value_16;
    uint64 value_18, value_25;
    uint8 *pointer_3;
    uint32 buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    LOW32(value_2) = 0;
    if (!pointer_2 || !input_block_484678)
        return (uint32)value_2;
    switch (input_byte_484690) {
    case 0:
        value_3 = pointer_1[4];
        value_4 = 0;
        input_byte_484691 = pointer_1[5] != 0 && value_3 != 0;
        if (input_byte_484691 || value_3 && (value_4 = 3, (*pointer_1 & 0xD0) != 0)) {
            input_byte_484690 = 1;
            input_int_484694 = value_4;
        }
        goto LABEL_83;
    case 1:
        value_7 = input_int_484694--;
        if (value_7 > 0)
            goto LABEL_83;
        input_byte_484698 = 0;
        input_byte_484699[0] = 0;
        input_byte_484690 = 2;
        input_int_484694 = 3;
        input_int_4846b0 = 231;
        input_int_4846b4 = 0;
        LOW32(value_2) = 0;
        pointer_2(231, 0);
        return (uint32)value_2;
    case 2:
        if (input_int_4846b0)
            pointer_2((uint32)input_int_4846b0, 1);
        value_5 = (uint32)input_int_4846b4;
        if (input_int_4846b4)
            pointer_2((uint32)input_int_4846b4, 1);
        input_int_4846b4 = 0;
        input_int_4846b0 = 0;
        if (input_byte_484698) {
            input_byte_484690 = 0;
            if (!input_byte_484691 && input_byte_4846a6) {
            LABEL_83:
                LOW32(value_2) = 0;
                return (uint32)value_2;
            }
        } else {
            value_9 = input_int_484694--;
            if (value_9 > 0)
                goto LABEL_83;
            input_byte_484690 = 0;
            input_byte_4846a6 = 0;
            if (!input_byte_484691)
                goto LABEL_83;
        }
        input_byte_4846a6 = 1;
        LOW32(value_2) = ((long (*)())input_block_484678)(value_5);
        input_byte_4846a7 = value_2;
        input_byte_484690 = 3 * ((uint8)value_2 != 0);
        return (uint32)value_2;
    case 3:
        value_6 = ((long (*)())(*(&input_block_484678 + 1)))(pointer_1);
        LOW8(value_2) = 1;
        if (value_6) {
            input_byte_4846a7 = 0;
            input_long_4846a8 = 0;
            if (value_6 == 1 && *(uint16 *)((long (*)())input_long_484688)(pointer_1))
                input_byte_484690 = input_byte_484698 ^ 5;
            else
                input_byte_484690 = 0;
        }
        return (uint32)value_2;
    case 4:
        if (!input_int_4846b0) {
            input_int_4846b0 = 65;
            input_int_4846b4 = 17;
            pointer_2(17, 0);
            value_10 = 65;
            goto LABEL_35;
        }
        pointer_2((uint32)input_int_4846b0, 1);
        if (input_int_4846b4)
            pointer_2((uint32)input_int_4846b4, 1);
        input_int_4846b4 = 0;
        input_int_4846b0 = 0;
        input_byte_484690 = 5;
        LOW8(value_2) = 1;
        return (uint32)value_2;
    case 5:
        value_8 = (uint32)input_int_4846b0;
        if (input_int_4846b0) {
            pointer_2((uint32)input_int_4846b0, 1);
            if (input_int_4846b4)
                pointer_2((uint32)input_int_4846b4, 1);
            input_int_4846b4 = 0;
            input_int_4846b0 = 0;
            LOW8(value_2) = 1;
            return (uint32)value_2;
        }
        value_11 = ((long (*)())input_long_484688)(0);
        if (input_byte_484698) {
            value_12 = ((long (*)())input_long_484688)(value_8);
            value_13 = input_long_4846a8;
            value_14 = *(uint16 *)(value_12 + 2 * input_long_4846a8);
            if (value_14) {
                value_2 = value_12;
                value_15 = 0;
                while (1) {
                    value_16 = value_14;
                    if ((value_14 & 0xFC00) == 0xD800 && (value_17 = *(uint16 *)(value_2 + 2 * value_13 + 2),
                                                          (*(uint16 *)(value_2 + 2 * value_13 + 2) & 0xFC00) == 0xDC00)) {
                        value_13 += 2;
                        value_16 = value_17 + (value_16 << 10) - 56613888;
                        if (value_16 <= 0x7F)
                            goto LABEL_48;
                    } else {
                        ++value_13;
                        if (value_16 <= 0x7F) {
                        LABEL_48:
                            value_21 = 1;
                            goto LABEL_49;
                        }
                    }
                    value_18 = ((value_16 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                    if (value_16 < 0x800)
                        value_18 = 1;
                    value_19 = 6 * value_18 - 6;
                    value_20 = 0;
                    do {
                        *((uint8 *)buffer_1 + ++value_20) = (value_16 >> value_19) & 0x3F | 0x80;
                        value_19 -= 6;
                    } while (value_18 != value_20);
                    value_21 = value_18 + 1;
                LABEL_49:
                    value_22 = value_21 + value_15;
                    if ((uint64)(value_21 + value_15) >= 0xD) {
                        value_22 = value_15;
                        goto LABEL_74;
                    }
                    memcpy_import();
                    input_long_4846a8 = value_13;
                    value_14 = *(uint16 *)(value_2 + 2 * value_13);
                    value_15 = value_22;
                    if (!value_14)
                        goto LABEL_74;
                }
            }
            value_22 = 0;
        LABEL_74:
            input_byte_484699[value_22] = 0;
            if (input_byte_484699[0]) {
                input_int_4846b0 = 231;
                input_int_4846b4 = 0;
                pointer_2(231, 0);
                LOW8(value_2) = 1;
                if (input_byte_484699[0])
                    return (uint32)value_2;
            }
        LABEL_82:
            input_byte_484690 = 0;
            input_byte_4846a6 = 0;
            goto LABEL_83;
        }
        value_23 = input_long_4846a8;
        value_24 = *(uint16 *)(value_11 + 2 * input_long_4846a8);
        if (!value_24)
            goto LABEL_82;
        value_25 = (uint64)&input_data_1bcbd0;
        break;
    }
    while (1) {
        LOW32(value_2) = value_24;
        if ((uint16)(value_24 - 65) <= 0x19u) {
            value_27 = value_23 + 1;
            input_long_4846a8 = value_27;
            input_int_4846b0 = value_24;
            input_int_4846b4 = 16;
        LABEL_79:
            ((void (*)(int64, uint64, uint64, int64, void *))pointer_2)(16, 0, value_25, value_27, &input_data_1bcbd3);
            goto LABEL_80;
        }
        if (value_24 == 32 || (uint16)(value_24 - 48) <= 9u)
            break;
        if ((uint16)(value_24 - 97) < 0x1Au) {
            LOW32(value_2) = value_24 - 32;
            if (value_24 != 32)
                break;
            goto LABEL_55;
        }
        if (value_24 > 0x2Du) {
            if (value_24 == 46) {
                pointer_3 = &input_data_1bcbd6;
            } else {
                if (value_24 != 95)
                    goto LABEL_55;
                pointer_3 = &input_data_1bcbd3;
            }
        } else if (value_24 == 44) {
            pointer_3 = &input_data_1bcbd9;
        } else {
            pointer_3 = &input_data_1bcbd0;
            if ((uint32)value_2 != 45)
                goto LABEL_55;
        }
        LOW32(value_2) = (uint8)pointer_3[1];
        if (pointer_3[1]) {
            value_26 = (uint8)pointer_3[2];
            value_27 = value_23 + 1;
            value_25 = (uint32)(16 * value_26);
            input_long_4846a8 = value_27;
            input_int_4846b0 = value_2;
            input_int_4846b4 = 16 * value_26;
            if (!value_26)
                goto LABEL_80;
            goto LABEL_79;
        }
    LABEL_55:
        value_24 = *(uint16 *)(value_11 + 2 * value_23++ + 2);
        if (!value_24) {
            input_long_4846a8 = value_23;
            goto LABEL_82;
        }
    }
    input_long_4846a8 = value_23 + 1;
    input_int_4846b0 = value_2;
    input_int_4846b4 = 0;
LABEL_80:
    value_10 = (uint32)value_2;
LABEL_35:
    pointer_2(value_10, 0);
    LOW8(value_2) = 1;
    return (uint32)value_2;
}

extern _UNKNOWN inside_11b478;

// For the packet key copies the typed character to the caller's buffer. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 get_typed_character(int arg_1, uint8 *pointer_1, int arg_2) {
    if (!pointer_1 || arg_2 <= 0 || (*pointer_1 = 0, arg_1 != 231))
        continue_at(inside_11b478);
    return copy_typed_character(*(int64 *)&arg_1, pointer_1, arg_2);
}

// Copies the stored typed character if it fits the buffer.
int64 copy_typed_character(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint64 strlen_2;
    int64 result;

    input_byte_484698 = 1;
    strlen_2 = strlen();
    result = 0;
    if (strlen_2 < arg_3) {
        memcpy_import();
        return (uint32)strlen_2;
    }
    return result;
}

// Returns one keyboard state bit.
char is_keyboard_active(void) {
    return input_byte_4846a7 & 1;
}

// Tells whether a key is one of the two currently pressed typed keys.
bool is_typed_key_down(int arg_1) {
    return arg_1 && (input_int_4846b0 == arg_1 || input_int_4846b4 == arg_1) && (arg_1 != 231 || input_byte_484699 != 0);
}

// Clears all keyboard globals.
void reset_keyboard_state(void) {
    input_block_484678 = 0;
    input_long_484688 = 0;
    input_byte_484690 = 0;
    input_byte_4846a7 = 0;
    input_int_484694 = 0;
    input_long_4846a8 = 0;
    input_int_4846b4 = 0;
    input_int_4846b0 = 0;
    input_byte_4846a6 = 0;
    input_byte_484691 = 0;
    input_byte_484698 = 0;
    input_byte_484699[0] = 0;
}

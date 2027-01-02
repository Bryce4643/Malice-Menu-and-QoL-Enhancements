// ============================================================================
//  Notifications
//  Messages shown to the player and interface sounds.
//
//  In this file:
//    Messages                                     7
//    Sounds                                       4
// ============================================================================

#include "functions.h"

// ============================================================================
//  Messages
// ============================================================================

// Shows and logs why an action was refused and plays the error sound.
int64 show_refusal_message(void *pointer_1) {
    const char *text;

    while (atomic_exchange(&notifications_int_2d4420, 1))
        ;
    atomic_increment(&refusal_message_count);
    text = (const char *)&data_265828;
    if (pointer_1)
        text = (const char *)pointer_1;
    copy_utf8_string(&data_2d42ec, &byte_2d43dc, text);
    int_2d4424 = menu_page_number;
    int_2d4428 = selected_menu_row;
    int_2d442c = is_menu_open;
    atomic_increment(&refusal_message_count);
    notifications_int_2d4420 = 0;
    write_log_line("refused: %s", text);
    return play_ui_sound(6);
}

// Shows one or two converted lines of text through a game display call.
int64 show_two_line_text(int64 text, int64 arg_1) {
    void *pointer_1;

    if (is_game_input_blocked && phone_browser_state != 2 || (*(uint64 *)GAME_E465FC8))
        return 0;
    notifications_long_2e33e0 = 0xFFFFFFFF00000000LL;
    convert_utf8_to_wide(&notifications_data_2e3340, (char *)text);
    notifications_long_2e33e8 = (int64)&notifications_data_2e3340;
    notifications_long_2e33f0 = 0;
    if (arg_1) {
        pointer_1 = &notifications_data_2e3390;
        convert_utf8_to_wide(&notifications_data_2e3390, (char *)arg_1);
    } else {
        pointer_1 = 0;
    }
    notifications_long_2e33f8 = (int64)pointer_1;
    notifications_block_2e3400 = notifications_block_2416e0;
    game_7355D20(&notifications_long_2e33e0);
    return (*(uint64 *)GAME_C7757FC) == 0;
}

// Adds or finds a message in the 16 entry feed with the player's name.
int128 *add_online_feed_message(char arg_1, uint8 arg_2, char arg_3, int64 arg_4) {
    uint8 current_online_feed_status;
    int64 value_1, i;
    int128 wide_1;
    char value_2;
    int128 *result;
    char *text_1;

    current_online_feed_status = online_feed_status;
    value_1 = 0;
    result = &online_feed_state;
    while (28LL * (uint8)online_feed_status != value_1) {
        if (*((uint8 *)&online_feed_state + value_1) == arg_1 && *((uint8 *)&online_feed_state + value_1 + 1) == arg_2 &&
            *((uint8 *)&online_feed_state + value_1 + 2) == arg_3)
            return result;
        value_1 += 28;
    }
    if ((uint8)online_feed_status == 16) {
        for (i = 0; i != 420; i += 28) {
            wide_1 = *(int128 *)((char *)&online_feed_state + i + 28);
            *(int128 *)((char *)&online_feed_state + i + 12) = *(int128 *)((char *)&online_feed_state + i + 40);
            *(int128 *)((char *)&online_feed_state + i) = wide_1;
        }
        ++notifications_int_2ea868;
        current_online_feed_status = online_feed_status - 1;
    }
    LOW8(online_feed_status) = current_online_feed_status + 1;
    text_1 = (char *)&online_feed_state + 28 * current_online_feed_status + 4;
    *(uint128 *)(text_1 - 4) = 0u;
    AT(uint128, text_1, 8) = 0u;
    *(text_1 - 4) = arg_1;
    *(text_1 - 3) = arg_2;
    *(text_1 - 2) = arg_3;
    if (!arg_4)
        arg_4 = (int64)find_player_name_by_id(arg_2);
    for (result = 0; arg_4; result = (int128 *)((char *)result + 1)) {
        value_2 = *((uint8 *)result + arg_4);
        if (!value_2 || (uint64)result > 0x16)
            break;
        if (value_2 == 126)
            value_2 = 45;
        *((uint8 *)result + (uint64)text_1) = value_2;
    }
    *((uint8 *)result + (uint64)text_1) = 0;
    return result;
}

// Removes one feed message and shifts the rest.
int64 remove_feed_message(int arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    int128 wide_1;
    uint128 *i;

    result = arg_1;
    for (i = (int128 *)((char *)&online_feed_state + 28 * arg_1); ++result < (uint8)online_feed_status; i = (uint128 *)((char *)i + 28)) {
        wide_1 = *(uint128 *)((char *)i + 28);
        *(uint128 *)((char *)i + 12) = *(uint128 *)((char *)i + 40);
        *i = wide_1;
    }
    LOW8(online_feed_status) = online_feed_status - 1;
    return result;
}

// Builds a feed line with a color code around the player name.
int64 format_feed_message_text(int64 text, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_7;
    uint64 i;
    int value_3, value_4, value_5;
    uint32 value_6, value_8;
    uint8 *text_2;
    uint32 *pointer_1;
    uint8 *pointer_2;
    uint8 *append_text_bounded_2;
    uint8 *append_text_bounded_3;
    uint8 *append_text_bounded_4;
    char *text_3;
    uint8 *append_text_bounded_5;
    char *text_4;

    value_1 = arg_2;
    value_2 = arg_3 + 16;
    text_2 = 0;
    pointer_1 = notifications_data_2245b0;
    for (i = 0; arg_3 && i < 0x40; ++i) {
        if (*(uint8 *)(value_2 + 48 * i) == AT(uint8, value_1, 1)) {
            pointer_2 = (uint8 *)(value_2 + 48 * i);
            value_3 = pointer_2[5];
            value_4 = pointer_2[6];
            value_5 = pointer_2[7];
            if (value_5 + ((value_3 << 16) | (uint32)(value_4 << 8)) - 1 > 0xFFFFFD) {
                text_2 = 0;
            } else {
                value_6 = 0;
                value_7 = 0;
                value_8 = -1;
                while (value_7 != 7) {
                    if (3 * (value_5 - (uint8)*pointer_1) * (value_5 - (uint8)*pointer_1) +
                            2 * (value_3 - HIGH16(*pointer_1)) * (value_3 - HIGH16(*pointer_1)) +
                            4 * (value_4 - (uint8)BYTE1(*pointer_1)) * (value_4 - (uint32)(uint8)BYTE1(*pointer_1)) <
                        value_8) {
                        value_8 = 3 * (value_5 - (uint8)*pointer_1) * (value_5 - (uint8)*pointer_1) +
                                  2 * (value_3 - HIGH16(*pointer_1)) * (value_3 - HIGH16(*pointer_1)) +
                                  4 * (value_4 - (uint8)BYTE1(*pointer_1)) * (value_4 - (uint8)BYTE1(*pointer_1));
                        value_6 = value_7;
                    }
                    ++value_7;
                    pointer_1 += 4;
                }
                pointer_1 = notifications_data_2245b0;
                value_1 = arg_2;
                value_2 = arg_3 + 16;
                text_2 = (uint8 *)notifications_data_2245b0[2 * value_6 + 1];
            }
        }
    }
    if (text_2) {
        append_text_bounded_2 = append_text_bounded((uint8 *)text, arg_1, "~COLOR_");
        append_text_bounded_3 = append_text_bounded(append_text_bounded_2, arg_1, text_2);
        append_text_bounded_4 = append_text_bounded(append_text_bounded_3, arg_1, "~");
        text_3 = "?";
        if (AT(uint8, value_1, 4))
            text_3 = (char *)(value_1 + 4);
        append_text_bounded_5 = append_text_bounded(append_text_bounded_4, arg_1, text_3);
        return (int64)append_text_bounded(append_text_bounded_5, arg_1, "~s~");
    } else {
        text_4 = "?";
        if (AT(uint8, value_1, 4))
            text_4 = (char *)(value_1 + 4);
        return (int64)append_text_bounded((uint8 *)text, arg_1, text_4);
    }
}

// Formats a message and shows it.
int64 notify_formatted(int64 text, ...) {
    char value_1;
    gcc_va_list va;
    uint8 buffer_1[239];

    va_start(va, text);
    *format_string_args(buffer_1, &value_1, (char *)text, &va[0].gp_offset) = 0;
    return show_refusal_message(buffer_1);
}

// Builds a message starting with Leonida and shows it.
int64 show_leonida_message(int64 text, int64 text_2, int free_shortcut_key) {
    uint64 names_to_icons;
    uint8 *text_3;
    uint8 *utf8_string;
    char *text_4;
    uint8 *text_5;
    uint8 *utf8_string_2;
    uint8 *utf8_string_3;
    char *text_6;

    text_3 = translate_text("Leonida: ");
    utf8_string = copy_utf8_string(&notifications_data_303450, &notifications_data_303548, text_3);
    text_4 = translate_text((uint8 *)text);
    names_to_icons = expand_button_names_to_icons(utf8_string, &notifications_data_303520, text_4);
    text_5 = translate_text((uint8 *)text_2);
    utf8_string_2 = copy_utf8_string(names_to_icons, &notifications_data_303520, text_5);
    if (free_shortcut_key >= 0) {
        utf8_string_3 = utf8_string_2;
        text_6 = translate_text(pointer_23a100[free_shortcut_key]);
        expand_button_names_to_icons(utf8_string_3, &menu_message_text, text_6);
    }
    return set_game_text_translated(&notifications_data_303450);
}

// ============================================================================
//  Sounds
// ============================================================================

// Plays one of the game's interface sounds.
int64 play_frontend_sound(int arg_1) {
    return game_2312970(GAME_D12AD40, arg_1, 3281748840LL, 0, 0, -100.0);
}

// Plays a menu sound now or queues it for the next frame.
int64 play_ui_sound(int64 arg_1) {
    char value_1, current_selected_menu_row;
    int64 result, value_2, value_4;
    bool value_3;

    if (((uint32)arg_1 == 1 || is_menu_open) && (uint32)get_active_theme_id() == 16) {
        value_1 = atomic_increment(&notifications_int_2d4434);
        current_selected_menu_row = value_1;
        if ((uint32)arg_1 == 2)
            current_selected_menu_row = selected_menu_row;
        result = (menu_frame_counter << 8) | (uint8)(32 * value_1) | (16 * current_selected_menu_row) & 0x10u;
        int_2d4438 = result | notifications_data_266558[(uint32)arg_1];
    } else {
        value_2 = 0;
        while (value_2 != 4) {
            value_3 = data_2d39e0[value_2] == 0;
            value_4 = ++value_2;
            if (value_3) {
                data_2d39e0[value_4 - 1] = notifications_data_266560[(uint32)arg_1];
                result = (uint32)(notifications_int_2d443c + menu_frame_counter);
                data_2d39f0[value_4 - 1] = result;
                return result;
            }
        }
        return play_frontend_sound(notifications_data_266560[(uint32)arg_1]);
    }
    return result;
}

// Sets up a short synthesized tone with six partials.
char *start_tone_voice(int arg_1, int arg_2, int arg_3, int arg_4) {
    int value_1;
    int64 value_2, value_3, value_4, value_5;
    float amount_1, amount_2, amount_3;
    uint64 i;
    char *result;

    value_1 = 48 * arg_2;
    value_2 = notifications_int_3024a4++ & 3;
    value_3 = 104 * value_2;
    amount_1 = (float)arg_4;
    value_4 = 0;
    *(uint32 *)((char *)&tone_voice_slots + value_3) = -48 * arg_3;
    *(uint32 *)((char *)&tone_voice_slots + value_3 + 4) = value_1;
    result = (char *)&tone_voice_slots + 104 * value_2;
    for (i = 0; i != 6; ++i) {
        amount_2 = (float)arg_1 * *(float *)((char *)&notifications_data_2c1320 + value_4);
        *(uint32 *)&result[value_4 + 8] = 0;
        value_5 = 0;
        *(float *)&result[value_4 + 32] = amount_2 / 48000.0;
        *(float *)&result[value_4 + 56] = amount_1 * *(float *)((char *)&notifications_data_2c1340 + value_4);
        amount_3 = 4.1999998;
        if (i >= 2) {
            LOW8(value_5) = i < 4;
            amount_3 = notifications_data_244578[value_5];
        }
        *(float *)&result[value_4 + 80] = 1.0 - (float)(amount_3 / (float)value_1);
        value_4 += 4;
    }
    return result;
}

// Probably: calls an event helper if a pending flag is set. Careful: this C does not know where the original
// gets rdi from; the ELF uses the exact code.
int64 play_pending_sound_event(void) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (notifications_int_2cb894)
        return play_ui_sound(value_1);
    return result;
}

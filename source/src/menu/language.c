// ============================================================================
//  Language
//  Loading the language, translating texts and looking up names.
//
//  In this file:
//    Loading And Translating                      4
//    Names And Labels                             2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading And Translating
// ============================================================================

// Loads language.json through the helper and reports its state.
int64 update_language_loading(void) {
    int current_menu_language_choice, value_1, model_hash;
    int64 result, loader_file_channel, loader_file_channel_2;
    uint8 *text;
    int *current_language_file_data;
    char *text_2;
    char *text_3;
    uint8 *text_4;
    uint8 *text_5;
    uint8 *text_6;
    uint32 buffer_1[5];

    current_menu_language_choice = menu_language_choice;
    result = (uint32)language_load_result;
    if (menu_language_choice != loaded_language_choice) {
        current_menu_language_choice = menu_language_choice;
        loaded_language_choice = menu_language_choice;
        if (menu_language_choice != 0 && language_load_result == 2) {
            language_load_result = 0;
            current_menu_language_choice = 1;
            result = 0;
        } else if (!menu_language_choice) {
            text = translate_text("off: English");
            set_spawn_status_text(&language_status_text, text, -1);
            current_menu_language_choice = loaded_language_choice;
            result = (uint32)language_load_result;
        }
    }
    if (!current_menu_language_choice || (uint32)result == 2)
        return result;
    loader_file_channel = get_loader_file_channel();
    if (!loader_file_channel) {
        language_load_result = 2;
        text_3 = "loader update needed: English";
        if (!get_old_loader_block())
            text_3 = "no loader helper: English";
        goto LABEL_30;
    }
    loader_file_channel_2 = loader_file_channel;
    if (!language_load_result) {
        if (get_shared_file_buffer()) {
            result = (uint32)language_load_started_frame;
            if (language_load_started_frame && (uint32)(menu_frame_counter - language_load_started_frame) < 0x5A)
                return result;
            result = send_loader_file_request(
                &language_data_2e3a00, loader_file_channel_2, 5,
                (uint32 *)(language_file_buffer + ((uint8)(language_file_buffer == active_translation_table) << 20)), 0x100000, 0);
            if (!(uint32)result)
                return result;
            language_load_result = 1;
            text_3 = "reading...";
        } else {
            language_load_result = 2;
            text_3 = "out of memory: English";
        }
    LABEL_30:
        text_4 = translate_text(text_3);
        return set_spawn_status_text(&language_status_text, text_4, -1);
    }
    result = poll_loader_file_reply(&language_data_2e3a00, loader_file_channel, &model_hash, buffer_1);
    switch ((uint32)result) {
    case 0xFFFFFFFE:
        text_3 = "helper not answering: English";
        language_load_result = 2;
        goto LABEL_30;
    case 0xFFFFFFFF:
        language_load_result = 0;
        return result;
    case 1:
        current_language_file_data = (int *)language_file_data;
        value_1 = model_hash;
        language_load_result = 2;
        if (model_hash) {
            language_load_started_frame = menu_frame_counter | 1;
            active_translation_table = 0;
            switch (model_hash) {
            case -86:
                text_2 = "language.json is not valid JSON (loader.log)";
                goto LABEL_40;
            case -27:
                text_2 = "language.json too big: English";
                goto LABEL_40;
            case -2:
                text_2 = "no language.json: English";
                goto LABEL_40;
            case -22:
                text_2 = "loader update needed: English";
            LABEL_40:
                text_5 = translate_text(text_2);
                set_spawn_status_text(&language_status_text, text_5, -1);
                return write_log_line("lang: language.json res %d", value_1);
            }
        LABEL_36:
            text_2 = "read error: English";
            goto LABEL_40;
        }
        if (buffer_1[0] > 0x100000uLL || AT(uint32, language_file_data, 4) != buffer_1[0] ||
            8 * (uint64) * (uint32 *)language_file_data + 8 > buffer_1[0]) {
            model_hash = -5;
            language_load_started_frame = menu_frame_counter | 1;
            active_translation_table = 0;
            value_1 = -5;
            goto LABEL_36;
        }
        language_load_started_frame = menu_frame_counter | 1;
        active_translation_table = language_file_data;
        text_6 = translate_text("texts loaded:");
        set_spawn_status_text(&language_status_text, text_6, *current_language_file_data);
        return write_log_line("lang: %d texts (%d bytes)", *current_language_file_data, buffer_1[0]);
    }
    return result;
}

// Puts a translated string into one of the game's text slots.
int64 set_game_text_translated(int64 text) {
    int64 result, value_1;
    uint8 *tags_to_html;

    result = hash_string_fnv((uint8 *)text);
    if ((uint32)result != language_int_30ba54 || (uint32)(menu_frame_counter - language_int_30ba58) >= 0xB4) {
        language_int_30ba54 = result;
        language_int_30ba58 = menu_frame_counter;
        result = read_game_global_pointer(GAME_B3B1B18);
        if (result) {
            if ((*(uint64 *)GAME_B3A9500)) {
                value_1 = result;
                tags_to_html = expand_color_tags_to_html((uint8 *)text, language_data_30ba60, 0x100u, 0, -1);
                return game_5712040(value_1, tags_to_html);
            }
        }
    }
    return result;
}

// Looks up the translation of a text and returns the original if none.
uint8 *translate_text(uint8 *text) {
    int64 current_active_translation_table, value_2, value_6, value_8, value_10, value_14;
    uint64 value_3;
    uint32 hash_string_fnv_2, value_4, value_5, value_7, value_12, value_13;
    int value_9;
    bool value_11;
    uint8 *value_1;
    uint8 *pointer_1;

    current_active_translation_table = active_translation_table;
    value_1 = text;
    if (active_translation_table) {
        if (text) {
            if (menu_language_choice) {
                if (*text) {
                    value_2 = *(uint32 *)active_translation_table;
                    value_3 = AT(uint32, active_translation_table, 4);
                    hash_string_fnv_2 = hash_string_fnv(text);
                    if (value_3 <= 0x100000 && 8 * value_2 + 8 <= value_3) {
                        value_4 = 0;
                        value_5 = value_2;
                        while (value_4 < value_5) {
                            value_6 = (value_4 + value_5) >> 1;
                            value_7 = value_6 + 1;
                            if (*(uint32 *)(current_active_translation_table + 8 * value_6 + 8) >= hash_string_fnv_2)
                                value_7 = value_4;
                            else
                                LOW32(value_6) = value_5;
                            value_5 = value_6;
                            value_4 = value_7;
                        }
                        if (value_4 < (uint32)value_2 &&
                            *(uint32 *)(current_active_translation_table + 8LL * value_4 + 8) == hash_string_fnv_2) {
                            value_8 = *(uint32 *)(current_active_translation_table + 8LL * value_4 + 12);
                            value_9 = -3;
                            LOW32(value_10) = -1;
                            do {
                                value_10 = (uint32)(value_10 + 1);
                                value_9 += 3;
                            } while (value_1[value_10]);
                            pointer_1 = (uint8 *)(value_8 + current_active_translation_table);
                            value_11 = (uint32)value_10 < 0x38;
                            value_12 = 120;
                            if (!value_11)
                                value_12 = value_9;
                            value_13 = 0;
                            while (value_13 <= value_12 && (uint32)value_8 + value_13 < (uint32)value_3) {
                                value_14 = value_13++;
                                if (!pointer_1[value_14])
                                    return pointer_1;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Thunk to the text translation lookup.
int64 translate_text_1b6fda(int64 text) {
    return (int64)translate_text((uint8 *)text);
}

// ============================================================================
//  Names And Labels
// ============================================================================

// Returns the translated label at a table index.
int64 get_table_label(int arg_1, int64 arg_2, int64 arg_3) {
    char **pointer_1;

    pointer_1 = &language_pointer_23eba0[arg_1];
    if (open_menu_page_id != 84)
        pointer_1 = (char **)((char *)&language_data_2250a0 + 24 * arg_1 + 8);
    if (arg_1 >= 2)
        pointer_1 = (char **)((char *)&language_data_2250a0 + 24 * arg_1 + 8);
    return (int64)translate_text(*pointer_1);
}

// Returns the stored value for a text hash among 64 entries.
int64 lookup_name_override(int arg_1) {
    int64 result, i, value_1;

    result = 0;
    for (i = 0; i != 3584; i += 56) {
        value_1 = AT(uint64, cached_entry_queue, i);
        if (arg_1 == (uint32)value_1)
            return HIGH32(value_1);
    }
    return result;
}

// ============================================================================
//  Settings
//  The settings of the mods and of the host.
//
//  In this file:
//    Settings                                     34
// ============================================================================

#include "functions.h"

// ============================================================================
//  Settings
// ============================================================================

// Reads mods/goodloader.ini once and remembers whether sound is set to note or off. Careful: this C does not
// know where the original gets xmm0_8 from; the ELF uses the exact code.
uint8 is_sound_note_enabled(void) {
    double amount_1;
    uint8 result;
    int64 strlen_2, value_1, strlen_3, strlen_4, value_3, strlen_5;
    uint32 value_2, value_5;
    int value_4;
    char *written_file;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (settings_int_1e989c >= 0)
        return settings_int_1e989c != 0;
    written_file = find_written_file(aModsGoodloader);
    strlen_2 = strlen();
    if (written_file) {
        value_1 = *((uint64 *)written_file + 12);
        if (value_1) {
            strlen_3 = strlen_2;
            value_2 = 0;
            while (strlen_3 + (uint64)value_2 <= *((uint32 *)written_file + 26)) {
                if (!value_2 || *(uint8 *)(value_1 + value_2 - 1) == 10) {
                    if (!(uint32)memcmp()) {
                        value_4 = 1;
                        goto LABEL_22;
                    }
                    value_1 = *((uint64 *)written_file + 12);
                }
                ++value_2;
                if (!value_1)
                    break;
            }
        }
        strlen_4 = strlen();
        value_3 = *((uint64 *)written_file + 12);
        if (value_3) {
            strlen_5 = strlen_4;
            value_4 = 0;
            value_5 = 0;
            while (strlen_5 + (uint64)value_5 <= *((uint32 *)written_file + 26)) {
                if (!value_5 || *(uint8 *)(value_3 + value_5 - 1) == 10) {
                    if (!(uint32)memcmp()) {
                        value_4 = 2;
                        goto LABEL_22;
                    }
                    value_3 = *((uint64 *)written_file + 12);
                }
                ++value_5;
                if (!value_3)
                    goto LABEL_22;
            }
            goto LABEL_22;
        }
    } else {
        strlen();
    }
    value_4 = 0;
LABEL_22:
    result = open_sound_output(value_4, amount_1);
    settings_int_1e989c = result;
    return result;
}

// Saves settings files changed at least half a second ago.
void flush_changed_settings_files(char *text_1) {
    int64 i;

    ++settings_int_1eb0d8;
    for (i = 0; i != 5120; i += 160) {
        if (settings_data_3666a0[i + 138]) {
            if ((uint32)get_game_tick_time() - *(uint32 *)&settings_data_3666a0[i + 148] >= 0x1F4)
                save_settings_file((int64)&settings_data_3666a0[i]);
        }
    }
}

// Reads a whole number from the mod's ini file.
int64 PC_CALL configGetInt(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_2;
    int64 caller_ini_file, retaddr;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[76];

    value_1 = arg_3;
    caller_ini_file = get_caller_ini_file(retaddr);
    if (read_short_ini_value(caller_ini_file, arg_1, arg_2, buffer_1) && (uint8)parse_integer_prefix(buffer_1))
        return value_2;
    return value_1;
}

// Reads a decimal number from the mod's ini file.
float PC_CALL configGetFloat(int64 arg_1, int64 arg_2, double amount_1) {
    int64 caller_ini_file, strlen_2, retaddr;
    char value_1, value_2;
    uint8 value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    float amount_2, result, amount_4;
    double amount_3;
    int value_4, value_6;
    uint32 value_5;
    char *text_1;
    uint8 buffer_1[64];

    amount_4 = *(float *)&amount_1;
    caller_ini_file = get_caller_ini_file(retaddr);
    if (!read_short_ini_value(caller_ini_file, arg_1, arg_2, buffer_1))
        return amount_4;
    value_1 = buffer_1[0];
    text_1 = &buffer_1[((buffer_1[0] - 43) & 0xFD) == 0];
    value_2 = *text_1;
    value_3 = *text_1 - 58;
    wide_1 = 0;
    if (value_3 >= 0xF6u) {
        amount_2 = amount_4;
        do {
            *(double *)&wide_1 = *(double *)&wide_1 * *(double *)&long_16d188 + (double)(char)(value_2 - 48);
            value_2 = *++text_1;
        } while ((uint8)(value_2 - 48) < 0xAu);
    } else {
        amount_2 = amount_4;
    }
    if (value_2 == 46 && (value_2 = text_1[1], ++text_1, (uint8)(value_2 - 48) <= 9u)) {
        amount_3 = *(double *)&long_16d138;
        do {
            amount_3 = amount_3 / *(double *)&long_16d188;
            *(double *)&wide_1 = *(double *)&wide_1 + (double)(char)(value_2 - 48) * amount_3;
            value_2 = *++text_1;
        } while ((uint8)(value_2 - 48) < 0xAu);
    } else if (value_3 < 0xF6u) {
        return amount_2;
    }
    if ((value_2 & 0xDF) != 0x45)
        goto LABEL_25;
    wide_3 = wide_1;
    if (!(uint8)parse_integer_prefix(text_1 + 1))
        return amount_4;
    value_4 = value_6;
    if (value_6 > 60 || value_6 < -60)
        return amount_4;
    wide_2 = wide_3;
    if (value_6 <= 0) {
        if (value_6 < 0) {
            do {
                *(double *)&wide_2 = *(double *)&wide_2 / *(double *)&long_16d188;
                ++value_4;
            } while (value_4);
        }
    } else {
        value_5 = value_6 + 1;
        do {
            *(double *)&wide_2 = *(double *)&wide_2 * *(double *)&long_16d188;
            --value_5;
        } while (value_5 > 1);
    }
    wide_3 = wide_2;
    strlen_2 = strlen();
    *(uint64 *)&wide_1 = wide_3;
    value_2 = text_1[strlen_2];
    amount_2 = amount_4;
LABEL_25:
    if (value_2)
        return amount_2;
    if (value_1 == 45)
        *(double *)&wide_1 = -*(double *)&wide_1;
    result = *(double *)&wide_1;
    if ((float)(result - result) != 0.0)
        return amount_2;
    return result;
}

// Reads a true or false value from the ini file.
int64 PC_CALL configGetBool(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 caller_ini_file, i, value_2, retaddr;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[64];

    value_1 = arg_3;
    caller_ini_file = get_caller_ini_file(retaddr);
    if (read_short_ini_value(caller_ini_file, arg_1, arg_2, buffer_1)) {
        for (i = 0; i != 24; i += 8) {
            if (!(uint32)strstr())
                return 1;
        }
        value_2 = 0;
        while ((uint32)strstr()) {
            value_2 += 8;
            if (value_2 == 24)
                return value_1;
        }
        return 0;
    }
    return value_1;
}

// Reads a text from the mod's ini file.
int64 PC_CALL configGetString(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 caller_ini_file, retaddr;
    uint32 value_1;

    caller_ini_file = get_caller_ini_file(retaddr);
    return get_ini_text_value(caller_ini_file, arg_1, arg_2, arg_3, arg_4, value_1);
}

// Writes a value into the mod's ini file.
int64 PC_CALL configSet(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 caller_ini_file, retaddr;

    caller_ini_file = get_caller_ini_file(retaddr);
    return set_ini_value(caller_ini_file, (void *)arg_1, (uint8 *)arg_2, arg_3);
}

// Returns the version counter of the mod's ini file.
int64 PC_CALL configVersion() {
    int64 caller_ini_file, retaddr;

    caller_ini_file = get_caller_ini_file(retaddr);
    if (caller_ini_file)
        return AT(uint32, caller_ini_file, 140);
    else
        return 0;
}

// Copies a short ini value into a small buffer.
char read_short_ini_value(int64 caller_ini_file, int64 arg_1, int64 arg_2, int64 arg_3) {
    char result;
    uint64 value_1;
    int64 value_2, value_3;

    if (!(uint8)find_ini_value_start(caller_ini_file))
        return 0;
    result = 0;
    value_1 = value_3 - value_2;
    if (value_3 != value_2 && value_1 <= 0x3F) {
        memcpy_import();
        AT(uint8, arg_3, value_1) = 0;
        return 1;
    }
    return result;
}

// Loads the ini file that belongs to the calling module.
int64 get_caller_ini_file(int64 arg_1) {
    char buffer_1[96];

    if ((uint8)build_module_file_path(arg_1, aIni, buffer_1))
        return (int64)load_cached_ini_file(buffer_1);
    else
        return 0;
}

extern _UNKNOWN inside_6faac;

// Returns on a missing file, else looks up the value. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 find_ini_value_start(int64 arg_1) {
    int64 value_1, result;
    uint8 *pointer_1;
    uint128 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    pointer_2 = 0;
    value_1 = 0;
    if (!arg_1)
        continue_at(inside_6faac);
    LOW8(result) = find_ini_value(arg_1, value_1, pointer_1, pointer_2);
    return result;
}

// Looks up a section and key and returns the value range.
bool find_ini_value(int64 arg_1, int64 arg_2, uint8 *pointer_1, uint128 *pointer_2) {
    bool result;
    int64 value_1;

    if (AT(uint8, arg_1, 137))
        return 0;
    result = 0;
    if (pointer_1 && AT(uint64, arg_1, 96)) {
        if (*pointer_1) {
            locate_ini_key_line(&value_1, arg_1, (uint8 *)arg_2, pointer_1);
            return value_1 != 0;
        }
        return 0;
    }
    return result;
}

// Scans ini text for the section and key. Careful: this C does not know where the original gets rdx from; the
// ELF uses the exact code.
int64 locate_ini_key_line(int64 arg_1, int64 arg_2, uint8 *pointer_1, int64 arg_3) {
    int64 value_1, value_2, value_3, value_5;
    uint64 value_4;
    bool value_6;
    char value_7;
    char *text_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *strchr_2;
    uint8 *trim_white_space_2;
    uint8 *pointer_5;
    uint8 *trim_white_space_3;
    uint8 *pointer_6;
    uint8 *snprintf_2;
    uint8 *trim_white_space_4;
    uint8 *snprintf_3;
    uint8 *trim_white_space_5;
    uint8 *snprintf_4;
    uint8 *trim_white_space_6;
    uint8 *pointer_7;
    uint8 *snprintf_5;
    uint8 *trim_white_space_7;
    uint8 *pointer_8;

    // Never set in the original either: leftovers of the registers.
    pointer_5 = 0;
    value_1 = 0;
    value_2 = 0;
    pointer_8 = 0;
    AT(uint128, arg_1, 32) = 0;
    AT(uint128, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0;
    text_1 = (char *)&data_15b0c2;
    if (pointer_1)
        text_1 = pointer_1;
    value_5 = (int64)text_1;
    value_7 = *text_1;
    AT(uint8, arg_1, 40) = *text_1 == 0;
    value_6 = value_7 == 0;
    pointer_2 = *(uint8 **)(arg_2 + 96);
    AT(uint64, arg_1, 32) = pointer_2;
    if (!pointer_2 || !*pointer_2)
        return arg_1;
    pointer_3 = &pointer_2[AT(uint64, arg_2, 104)];
    while (1) {
        pointer_4 = pointer_2;
        strchr_2 = (uint8 *)strchr();
        pointer_2 = strchr_2 + 1;
        if (!strchr_2) {
            strchr_2 = pointer_3;
            pointer_2 = pointer_3;
        }
        trim_white_space_2 = trim_white_space(pointer_4, strchr_2);
        if (trim_white_space_2 == pointer_5)
            goto LABEL_21;
        trim_white_space_3 = trim_white_space_2;
        pointer_6 = pointer_5;
        if (*trim_white_space_2 != 91)
            break;
        snprintf_2 = (uint8 *)snprintf();
        if (value_6 || !value_7)
            return arg_1;
        if (snprintf_2 && (trim_white_space_4 = trim_white_space(trim_white_space_3 + 1, snprintf_2),
                           equals_text_ignoring_case(trim_white_space_4, value_1, value_5))) {
            AT(uint8, arg_1, 40) = 1;
            AT(uint64, arg_1, 32) = pointer_2;
            value_6 = 1;
        } else {
            value_6 = 0;
        }
    LABEL_21:
        if (!*pointer_2)
            return arg_1;
    }
    if (!value_6)
        goto LABEL_21;
    AT(uint64, arg_1, 32) = pointer_2;
    if (*trim_white_space_2 == 59)
        goto LABEL_21;
    snprintf_3 = (uint8 *)snprintf();
    if (!snprintf_3)
        goto LABEL_21;
    trim_white_space_5 = trim_white_space_3;
    snprintf_4 = snprintf_3;
    trim_white_space_6 = trim_white_space(trim_white_space_5, snprintf_3);
    if (!equals_text_ignoring_case(trim_white_space_6, value_2, arg_3))
        goto LABEL_21;
    pointer_7 = snprintf_4 + 1;
    if (pointer_7 >= pointer_6) {
    LABEL_29:
        snprintf_5 = pointer_6;
    } else {
        value_3 = 0x100002200LL;
        snprintf_5 = pointer_7;
        while (1) {
            if (*snprintf_5 == 59) {
                value_4 = *(snprintf_5 - 1);
                if (value_4 <= 0x20) {
                    if (_bittest64(&value_3, value_4))
                        break;
                }
            }
            if (++snprintf_5 >= pointer_6)
                goto LABEL_29;
        }
    }
    *(uint64 *)arg_1 = pointer_4;
    AT(uint64, arg_1, 8) = pointer_2;
    trim_white_space_7 = trim_white_space(pointer_7, snprintf_5);
    AT(uint64, arg_1, 16) = trim_white_space_7;
    AT(uint64, arg_1, 24) = pointer_8;
    if (trim_white_space_7 == pointer_8) {
        AT(uint64, arg_1, 16) = pointer_7;
        AT(uint64, arg_1, 24) = pointer_7;
    }
    return arg_1;
}

// Returns an ini file from 32 cache slots, loading it if needed.
char *load_cached_ini_file(const char *text_1) {
    int64 i, value_1, whole_file, value_4, value_6;
    int value_2;
    char file_info, check_utf8_text_2;
    bool value_3;
    uint64 malloc_2, malloc_3, value_5;
    int128 wide_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint64 buffer_1[6];

    pointer_3 = 0;
    pointer_1 = 0;
    for (i = 0; i != 5120; i += 160) {
        if ((uint32)strcmp() || !*text_1) {
            if (!pointer_1 || !settings_data_3666a0[i] ||
                *pointer_1 && *(uint32 *)&settings_data_3666a0[i + 152] < *((uint32 *)pointer_1 + 38))
                pointer_1 = &settings_data_3666a0[i];
        } else {
            pointer_3 = &settings_data_3666a0[i];
        }
    }
    pointer_2 = pointer_3;
    value_1 = (int64)pointer_3;
    if (!pointer_3) {
        if (pointer_1[138])
            save_settings_file(pointer_1);
        free();
        memset();
        measure_text_length_import();
        value_1 = (int64)pointer_1;
    }
    value_2 = settings_int_1eb0d8;
    AT(uint32, value_1, 152) = settings_int_1eb0d8;
    if (AT(uint32, value_1, 144) != value_2 && !AT(uint8, value_1, 138)) {
        AT(uint32, value_1, 144) = value_2;
        wide_1 = 0;
        value_6 = 0;
        file_info = find_file_info(value_1, &wide_1);
        if (!pointer_2 || AT(uint8, value_1, 136) != file_info || wide_1 != AT(uint128, value_1, 112)) {
            AT(uint8, value_1, 136) = file_info;
            AT(uint128, value_1, 112) = wide_1;
            AT(uint64, value_1, 128) = value_6;
            ++AT(uint32, value_1, 140);
            buffer_1[0] = 0;
            whole_file = 0;
            value_3 = 0;
            if (file_info) {
                value_4 = 0;
                if (AT(uint64, value_1, 112) <= 0x100000u) {
                    whole_file = load_whole_file(value_1, buffer_1);
                    value_4 = 0;
                    value_3 = whole_file != 0;
                    if (whole_file) {
                        if (buffer_1[0] >= 3) {
                            value_4 = 3LL * ((*(uint16 *)whole_file ^ 0xBBEF | AT(uint8, whole_file, 2) ^ 0xBF) == 0);
                            value_3 = 1;
                        }
                    }
                }
            } else {
                value_4 = 0;
            }
            free();
            malloc_2 = malloc(buffer_1[0] - value_4 + 1);
            AT(uint64, value_1, 96) = malloc_2;
            AT(uint64, value_1, 104) = 0;
            if (!malloc_2) {
                AT(uint8, value_1, 137) = 1;
            LABEL_34:
                free();
                return (char *)value_1;
            }
            malloc_3 = malloc_2;
            if (value_3) {
                value_5 = buffer_1[0] - value_4;
                check_utf8_text_2 = check_utf8_text(whole_file + value_4, buffer_1[0] - value_4) ^ 1;
                AT(uint8, value_1, 137) = check_utf8_text_2;
                if (!check_utf8_text_2) {
                    AT(uint64, value_1, 104) = value_5;
                    memcpy_import();
                LABEL_33:
                    AT(uint8, malloc_3, value_5) = 0;
                    goto LABEL_34;
                }
            } else {
                AT(uint8, value_1, 137) = AT(uint8, value_1, 136);
            }
            value_5 = 0;
            goto LABEL_33;
        }
    }
    return (char *)value_1;
}

// Writes a changed ini file and logs a failure.
int64 save_settings_file(int64 arg_1) {
    int64 result;

    AT(uint8, arg_1, 138) = 0;
    if (!write_virtual_file(arg_1, AT(uint64, arg_1, 96), AT(uint64, arg_1, 104)))
        write_log_line_cc1cc("%s: could not be saved", (const char *)arg_1);
    LOW8(result) = find_file_info(arg_1, arg_1 + 112);
    AT(uint8, arg_1, 136) = result;
    return result;
}

// Copies an ini value or the default into the caller's buffer.
int64 get_ini_text_value(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 arg_6) {
    uint64 malloc_2;
    int64 malloc_3, value_1, value_2;
    uint32 text_to_buffer;

    if ((uint8)find_ini_value_start(arg_1)) {
        malloc_2 = malloc(value_2 - value_1 + 1);
        if (malloc_2) {
            malloc_3 = malloc_2;
            memcpy_import();
            *(uint8 *)(malloc_3 + value_2 - value_1) = 0;
            text_to_buffer = copy_text_to_buffer(malloc_3, arg_5, arg_6);
            free();
            return text_to_buffer;
        }
    } else {
        if (arg_4)
            return copy_text_to_buffer(arg_4, arg_5, arg_6);
        copy_text_to_buffer(&data_15b0c2, arg_5, arg_6);
    }
    return 0xFFFFFFFFLL;
}

// Changes, adds or removes a key in the ini text.
int64 set_ini_value(int64 arg_1, void *pointer_1, uint8 *story_error_text, int64 arg_2) {
    uint32 splice_ini_text_2;
    int64 value_1, value_2, value_3, value_4, value_5, value_10, value_11, value_13;
    char value_6, value_12;
    uint64 value_7, value_8, value_14;
    bool value_9;
    int128 wide_1;
    uint8 *story_error_text_2;
    void *pointer_2;
    uint8 *pointer_3;
    char *story_error_text_3;
    int64 *append_text_to_builder_2;
    int64 *append_text_to_builder_3;
    int64 *append_text_to_builder_4;
    int64 *append_text_to_builder_5;
    int64 *append_text_to_builder_6;
    uint64 buffer_1[6];
    uint64 buffer_2[2];
    uint8 *story_error_text_4;

    story_error_text_2 = (uint8 *)pointer_1;
    pointer_2 = &data_15b0c2;
    if (!pointer_1)
        story_error_text_2 = (uint8 *)&data_15b0c2;
    splice_ini_text_2 = 0;
    if (arg_1) {
        if (!AT(uint8, arg_1, 137)) {
            if (story_error_text) {
                if (AT(uint64, arg_1, 96)) {
                    if (*story_error_text) {
                        value_14 = AT(uint64, arg_1, 96);
                        story_error_text_4 = (uint8 *)arg_2;
                        if (check_ini_text_allowed(story_error_text, 1, 61)) {
                            splice_ini_text_2 = 0;
                            if (check_ini_text_allowed(story_error_text_2, 0, 93)) {
                                if (!story_error_text_4 || (splice_ini_text_2 = 0, check_ini_text_allowed(story_error_text_4, 0, 0))) {
                                    locate_ini_key_line(buffer_2, arg_1, story_error_text_2, story_error_text);
                                    value_1 = buffer_2[0];
                                    if (!story_error_text_4 && buffer_2[0]) {
                                        value_2 = buffer_2[1];
                                        ((int64 (*)())memset)(buffer_1, 0, 40);
                                        return (uint8)splice_ini_text(arg_1, value_1, value_2, buffer_1);
                                    }
                                    if (buffer_2[0]) {
                                        value_3 = value_10;
                                        value_4 = value_11;
                                        value_5 = value_11 - value_10;
                                        pointer_3 = story_error_text_4;
                                        if (value_5 != strlen() || (uint32)strncasecmp()) {
                                            ((int64 (*)())memset)(&buffer_1[1], 0, 32);
                                            buffer_1[0] = pointer_3;
                                            value_1 = value_3;
                                            value_2 = value_4;
                                            return (uint8)splice_ini_text(arg_1, value_1, value_2, buffer_1);
                                        }
                                        return 1;
                                    }
                                    if (!story_error_text_4)
                                        return 1;
                                    value_6 = value_12;
                                    if (value_12) {
                                        value_8 = value_14;
                                    } else {
                                        value_8 = value_14;
                                        value_7 = value_14 + AT(uint64, arg_1, 104);
                                    }
                                    value_14 = value_7;
                                    if (value_7 <= value_8) {
                                        wide_1 = 0;
                                        value_13 = 0;
                                    } else {
                                        value_9 = *(uint8 *)(value_7 - 1) == 10;
                                        wide_1 = 0;
                                        value_13 = 0;
                                        if (!value_9)
                                            append_text_to_builder((int64 *)&wide_1, settings_text_15fa0f);
                                    }
                                    if (!value_6) {
                                        story_error_text_3 = settings_text_161959;
                                        if (!AT(uint64, arg_1, 104))
                                            story_error_text_3 = text_15d2fa;
                                        append_text_to_builder_2 = append_text_to_builder((int64 *)&wide_1, story_error_text_3);
                                        append_text_to_builder_3 = append_text_to_builder(append_text_to_builder_2, story_error_text_2);
                                        append_text_to_builder(append_text_to_builder_3, settings_text_159ede);
                                    }
                                    append_text_to_builder_4 = append_text_to_builder((int64 *)&wide_1, story_error_text);
                                    append_text_to_builder_5 = append_text_to_builder(append_text_to_builder_4, settings_text_1633d6);
                                    append_text_to_builder_6 = append_text_to_builder(append_text_to_builder_5, story_error_text_4);
                                    append_text_to_builder(append_text_to_builder_6, settings_text_15fa0f);
                                    ((int64 (*)())memset)(&buffer_1[1], 0, 32);
                                    if ((uint64)wide_1)
                                        pointer_2 = (void *)wide_1;
                                    buffer_1[0] = pointer_2;
                                    splice_ini_text_2 = (uint8)splice_ini_text(arg_1, value_14, value_14, buffer_1);
                                    free();
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return splice_ini_text_2;
}

// Rejects names and values that would break the ini file.
char check_ini_text_allowed(uint8 *story_error_text, char arg_1, char arg_2) {
    uint64 strlen_2, value_4;
    int value_1, value_3;
    char result;
    int64 value_2;
    uint8 *i;

    strlen_2 = strlen();
    if (!check_utf8_text(story_error_text, strlen_2))
        return 0;
    if (!arg_1 || (value_1 = *story_error_text, result = 0, value_1 != 59) && value_1 != 91) {
        value_2 = 0x100002200LL;
        for (i = story_error_text;; ++i) {
            value_3 = *i;
            if (!*i)
                break;
            result = 0;
            if (value_3 == 10 || value_3 == 13)
                return result;
            if (arg_2 && (uint8)value_3 == arg_2)
                return 0;
            if (i > story_error_text && (uint8)value_3 == 59) {
                value_4 = *(i - 1);
                if (value_4 <= 0x20) {
                    if (_bittest64(&value_2, value_4))
                        return 0;
                }
            }
        }
        return 1;
    }
    return result;
}

// Replaces a part of the ini text with new pieces and marks it changed.
char splice_ini_text(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, i, strlen_2, value_2, value_4, value_5, value_6, value_7;
    uint64 value_3, malloc_2, malloc_3;

    value_1 = 0;
    for (i = 0; i != 40; i += 8) {
        if (AT(uint64, arg_4, i))
            strlen_2 = strlen();
        else
            strlen_2 = 0;
        value_1 += strlen_2;
    }
    value_2 = arg_2 - AT(uint64, arg_1, 96);
    value_7 = AT(uint64, arg_1, 104) - (arg_3 - AT(uint64, arg_1, 96));
    value_3 = value_7 + value_2 + value_1;
    if (value_3 > 0x100000)
        return 0;
    malloc_2 = malloc(value_3 + 1);
    if (!malloc_2)
        return 0;
    malloc_3 = malloc_2;
    memcpy_import();
    value_4 = 0;
    value_6 = arg_4;
    do {
        if (AT(uint64, arg_4, value_4)) {
            strlen();
            arg_4 = value_6;
            memcpy_import();
            value_2 += strlen();
        }
        value_4 += 8;
    } while (value_4 != 40);
    memcpy_import();
    value_5 = value_7 + value_2;
    AT(uint8, malloc_3, value_5) = 0;
    free();
    AT(uint64, arg_1, 96) = malloc_3;
    AT(uint64, arg_1, 104) = value_5;
    AT(uint8, arg_1, 138) = 1;
    AT(uint32, arg_1, 148) = get_game_tick_time();
    return 1;
}

// Reads a text from an ini file chosen by name.
int64 get_named_ini_value(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 arg_6) {
    int64 ini_file;

    ini_file = get_ini_file_by_name(arg_1);
    return get_ini_text_value(ini_file, arg_2, arg_3, arg_4, arg_5, arg_6);
}

// Loads the ini file with a given name.
int64 get_ini_file_by_name(int64 arg_1) {
    char buffer_1[96];

    if (build_named_file_path(arg_1, aIni, buffer_1))
        return (int64)load_cached_ini_file(buffer_1);
    else
        return 0;
}

// Writes a value into an ini file chosen by name.
int64 set_named_ini_value(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 ini_file;

    ini_file = get_ini_file_by_name(arg_1);
    return set_ini_value(ini_file, (void *)arg_2, (uint8 *)arg_3, arg_4);
}

// Returns the version counter of a named ini file.
int64 get_named_ini_version(int64 arg_1) {
    int64 ini_file;

    ini_file = get_ini_file_by_name(arg_1);
    if (ini_file)
        return AT(uint32, ini_file, 140);
    else
        return 0;
}

// Reads one INI value through GetPrivateProfileStringW into UTF-8.
bool read_ini_string(int64 arg_1, int64 arg_2, int64 arg_3, uint8 *pointer_1, uint32 arg_4) {
    int utf16;
    int64 value_1;
    uint32 value_2;
    uint8 malloc_2[528];
    uint8 malloc_3[520];

    value_2 = arg_4;
    value_1 = arg_3;
    if (!settings_byte_3865f0) {
        settings_long_3865e8 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetprivateprof);
        settings_byte_3865f0 = 1;
    }
    memset();
    memset();
    convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 260);
    settings_long_3865e8(65001, 0, value_1, arg_2, &data_1a055e, malloc_3);
    utf16 = convert_utf16_if_no_length(65001, 0, malloc_3, -1);
    if (utf16 <= 1)
        *pointer_1 = 0;
    return utf16 >= 2;
}

// Writes one value to ViceHook.ini.
bool write_vicehook_ini_value(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint8 malloc_2[528];
    uint8 malloc_3[80];

    if (!settings_byte_386600) {
        settings_long_3865f8 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aWriteprivatepr);
        settings_byte_386600 = 1;
    }
    memset();
    ((int64 (*)())memset)(malloc_3, 0, 32);
    convert_utf8_to_utf16(65001, 0, aCGoodloaderVic_0, -1, malloc_2, 260);
    convert_utf8_to_utf16(65001, 0, arg_3, -1, malloc_3, 16);
    return (uint32)settings_long_3865f8(65001, 0, arg_2, arg_1, malloc_3, malloc_2) != 0;
}

// Returns the table of exported INI file functions.
char ***get_profile_export_table(void) {
    return &settings_pointer_1f3280;
}

// Copies all entries of an INI section into a double-terminated wide buffer.
int64 get_profile_section(const char *text_1, int64 arg_1, int64 arg_2, int64 malloc_2) {
    int64 value_1, value_2, utf8_to_utf16_5, value_5, value_7, value_8, value_9, value_10, value_11, value_13, value_14;
    bool ini_name_matches_2;
    int utf8_to_utf16, utf8_to_utf16_2, value_4;
    char value_3, value_6, value_12;
    uint32 utf8_to_utf16_3, utf8_to_utf16_4;
    uint64 malloc_3;
    int128 wide_1, wide_2;
    uint8 windows_path;
    char *text_2;
    char *text_3;
    uint8 buffer_1[1025];
    char buffer_2[96];
    uint32 buffer_3[6];
    char *text_4;
    char *text_5;

    if (!text_1 || (value_1 = arg_1) == 0 || (uint32)arg_2 <= 1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_13 = arg_2;
    wide_1 = 0;
    text_2 = 0;
    value_5 = 0;
    value_6 = 1;
    value_11 = 0;
    wide_2 = 0;
    value_12 = 1;
    windows_path = resolve_windows_path(malloc_2, buffer_2);
    if (windows_path) {
        read_ini_file_text(buffer_2, &wide_1);
        text_2 = (char *)wide_1;
    }
    convert_ini_name(buffer_1, text_1);
    text_3 = (char *)&data_15b0c2;
    if (text_2)
        text_3 = text_2;
    text_4 = text_3;
    if (parse_next_ini_line(&text_4, buffer_3)) {
        text_5 = text_2;
        value_14 = arg_1;
        ini_name_matches_2 = 0;
        do {
            if (buffer_3[0] == 2) {
                if (ini_name_matches_2) {
                    append_to_text_buffer(&wide_2, value_7, value_8 - value_7);
                    append_to_text_buffer(&wide_2, settings_text_1633d6, 1);
                    append_to_text_buffer(&wide_2, value_9, value_10 - value_9);
                    append_to_text_buffer(&wide_2, &data_15b0c2, 1);
                }
            } else if (buffer_3[0] == 1) {
                ini_name_matches_2 = ini_name_matches(value_7, value_8, buffer_1);
            }
        } while (parse_next_ini_line(&text_4, buffer_3));
        utf8_to_utf16 = DWORD2(wide_2);
        if (*((uint64 *)&wide_2 + 1)) {
            value_2 = wide_2;
            utf8_to_utf16_2 = convert_utf8_to_utf16(65001, 0, wide_2, SDWORD2(wide_2), 0, 0);
            value_3 = 1;
            if (utf8_to_utf16_2 > 0) {
                utf8_to_utf16_3 = utf8_to_utf16_2;
                malloc_3 = malloc((uint32)(2 * utf8_to_utf16_2));
                if (malloc_3) {
                    convert_utf8_to_utf16(65001, 0, value_2, utf8_to_utf16, malloc_3, utf8_to_utf16_3);
                    utf8_to_utf16_4 = value_13 - 2;
                    utf8_to_utf16_5 = (uint32)(value_13 - 2);
                    if (utf8_to_utf16_3 < (uint32)value_13)
                        utf8_to_utf16_5 = utf8_to_utf16_3;
                    memcpy_import();
                    if (utf8_to_utf16_3 >= (uint32)value_13) {
                        value_1 = value_14;
                        *(uint16 *)(value_14 + 2 * utf8_to_utf16_5) = 0;
                        goto LABEL_28;
                    }
                    utf8_to_utf16_4 = utf8_to_utf16_3;
                    goto LABEL_27;
                }
            }
        } else {
            value_3 = 0;
        }
        utf8_to_utf16_4 = 0;
    LABEL_27:
        value_1 = value_14;
        goto LABEL_28;
    }
    value_3 = 0;
    utf8_to_utf16_4 = 0;
LABEL_28:
    free();
    *(uint16 *)(value_1 + 2LL * (utf8_to_utf16_4 + ((uint8)value_3 & (utf8_to_utf16_4 == (uint32)value_13 - 2)))) = 0;
    if (!utf8_to_utf16_4)
        AT(uint16, value_1, 2) = 0;
    value_4 = 2 * (windows_path ^ 1);
    *(uint32 *)(get_current_thread_block() + 7820) = value_4;
    free();
    free();
    return utf8_to_utf16_4;
}

// Reads an INI file and converts it to UTF-8 text.
int64 read_ini_file_text(int64 arg_1, int64 arg_2) {
    char value_1;
    int64 value_2, utf16_2, value_5;
    uint64 value_3, value_4, value_6;
    int utf16, value_7;
    uint8 *whole_file;
    uint8 *whole_file_2;
    void *pointer_1;
    void *pointer_2;

    value_6 = 0;
    whole_file = (uint8 *)load_whole_file(arg_1, &value_6);
    if (!whole_file)
        return append_to_text_buffer(arg_2, &data_15b0c2, 0);
    whole_file_2 = whole_file;
    if (value_6 < 2) {
    LABEL_14:
        value_2 = 0;
        goto LABEL_15;
    }
    value_1 = *whole_file;
    if (*whole_file == 0xFF) {
        if (whole_file[1] == 0xFE) {
            value_3 = (value_6 + 0x1FFFFFFFELL) >> 1;
            if ((uint32)value_3 && (utf16 = convert_utf16_if_no_length(65001, 0, (int64)(whole_file + 2), value_3), utf16 > 0) &&
                (value_7 = utf16, (value_4 = malloc((uint32)utf16)) != 0)) {
                pointer_1 = (void *)value_4;
                utf16_2 = (int)convert_utf16_if_no_length(65001, 0, (int64)(whole_file_2 + 2), value_3);
                value_5 = arg_2;
                pointer_2 = pointer_1;
            } else {
                pointer_2 = &data_15b0c2;
                value_5 = arg_2;
                utf16_2 = 0;
            }
            append_to_text_buffer(value_5, pointer_2, utf16_2);
            free();
            return free();
        }
        goto LABEL_14;
    }
    value_2 = 0;
    if (value_6 == 2 || value_1 != -17)
        goto LABEL_15;
    if (whole_file_2[1] != 0xBB)
        goto LABEL_14;
    value_2 = 3LL * (whole_file_2[2] == 0xBF);
LABEL_15:
    append_to_text_buffer(arg_2, (int64)&whole_file_2[value_2], value_6 - value_2);
    return free();
}

// Converts a wide section or key name to UTF-8 and notes whether it was given.
int64 convert_ini_name(int64 arg_1, int64 malloc_2) {
    int64 result;

    result = memset();
    AT(uint8, arg_1, 1024) = malloc_2 != 0;
    if (malloc_2)
        return convert_utf16_if_no_length(65001, 0, malloc_2, -1);
    return result;
}

// Parses the next INI line into section, key and unquoted value. Careful: this C does not know where the
// original gets rdx from; the ELF uses the exact code.
bool parse_next_ini_line(char **pointer_1, int64 arg_1) {
    char value_1, value_5;
    int value_2, value_4;
    int64 snprintf_2, value_3;
    uint8 *pointer_2;
    uint8 *strchr_2;
    char *strchr_3;
    uint8 *trim_white_space_2;
    uint8 *pointer_3;
    uint8 *trim_white_space_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *snprintf_3;
    uint8 *pointer_6;
    uint8 *snprintf_4;
    uint8 *trim_white_space_4;
    uint8 *pointer_7;
    uint8 *trim_white_space_5;

    // Never set in the original either: leftovers of the registers.
    pointer_3 = 0;
    value_3 = 0;
    pointer_2 = (uint8 *)*pointer_1;
    value_1 = **pointer_1;
    if (value_1) {
        value_5 = **pointer_1;
        strchr_2 = (uint8 *)strchr();
        if (strchr_2) {
            strchr_3 = (char *)(strchr_2 + 1);
        } else {
            strchr_2 = &pointer_2[strlen()];
            strchr_3 = (char *)strchr_2;
        }
        trim_white_space_2 = trim_white_space_cb45a(pointer_2, strchr_2);
        *(uint32 *)arg_1 = 0;
        AT(uint64, arg_1, 8) = pointer_2;
        AT(uint64, arg_1, 16) = strchr_3;
        AT(uint128, arg_1, 24) = 0;
        AT(uint128, arg_1, 40) = 0;
        *pointer_1 = strchr_3;
        value_1 = value_5;
        if (trim_white_space_2 != pointer_3) {
            trim_white_space_3 = trim_white_space_2;
            value_2 = *trim_white_space_2;
            if (value_2 != 59) {
                pointer_4 = pointer_3;
                if (value_2 == 91) {
                    snprintf_2 = snprintf();
                    *(uint32 *)arg_1 = 1;
                    pointer_5 = trim_white_space_3 + 1;
                    if (snprintf_2)
                        pointer_4 = (uint8 *)snprintf_2;
                    AT(uint64, arg_1, 24) = trim_white_space_cb45a(pointer_5, pointer_4);
                } else {
                    snprintf_3 = (uint8 *)snprintf();
                    if (snprintf_3) {
                        pointer_6 = pointer_4;
                        snprintf_4 = snprintf_3;
                        *(uint32 *)arg_1 = 2;
                        trim_white_space_4 = trim_white_space_3;
                        pointer_7 = pointer_6;
                        AT(uint64, arg_1, 24) = trim_white_space_cb45a(trim_white_space_4, snprintf_3);
                        trim_white_space_5 = trim_white_space_cb45a(snprintf_4 + 1, pointer_7);
                        AT(uint64, arg_1, 40) = trim_white_space_5;
                        AT(uint64, arg_1, 48) = value_3;
                        if ((uint64)(value_3 - (uint64)trim_white_space_5) >= 2) {
                            value_4 = *trim_white_space_5;
                            if ((value_4 == 39 || value_4 == 34) && *(uint8 *)(value_3 - 1) == (uint8)value_4) {
                                AT(uint64, arg_1, 40) = trim_white_space_5 + 1;
                                AT(uint64, arg_1, 48) = value_3 - 1;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1 != 0;
}

// Compares a parsed name with a wanted name, ignoring case.
bool ini_name_matches(int64 arg_1, int64 arg_2, int64 arg_3) {
    return arg_2 - arg_1 == strlen() && (uint32)strcasecmp() == 0;
}

// Reads a string from an INI file or lists keys, with a default.
int64 get_profile_string(int64 arg_1, int64 arg_2, int64 arg_3, uint16 *pointer_1, int64 arg_4) {
    int64 value_1, strlen_2, utf8_to_utf16, value_7, value_10, value_15, value_16, value_17, value_18, value_19, value_21, utf8_to_utf16_4,
        value_22, value_24;
    int64 value_25, savedregs;
    int value_2, value_4, utf8_to_utf16_2, utf8_to_utf16_3, value_26;
    bool ini_line, ini_name_matches_2, value_6, value_11;
    uint32 value_3, value_5, value_9;
    uint64 malloc_2, malloc_3;
    char value_8, value_12, value_13, value_20, value_23;
    uint8 windows_path, value_14, windows_path_2;
    int128 wide_1, wide_2;
    char *text_1;
    uint16 *pointer_2;
    uint8 *pointer_3;
    uint8 buffer_1[1025];
    uint8 buffer_2[1024];
    uint8 buffer_3[1024];
    char buffer_4[104];
    uint32 buffer_5[6];
    char *text_2;
    uint16 *pointer_4;

    savedregs = (int64)&savedregs;
    LOW32(value_1) = 0;
    if (pointer_1 && (uint32)arg_4) {
        value_25 = arg_4;
        wide_1 = 0;
        value_19 = 0;
        value_20 = 1;
        value_22 = 0;
        wide_2 = 0;
        value_23 = 1;
        windows_path_2 = resolve_windows_path(aW_1, buffer_4);
        pointer_4 = pointer_1;
        if (windows_path_2)
            read_ini_file_text(buffer_4, &wide_1);
        else
            append_to_text_buffer(&wide_1, &data_15b0c2, 0);
        text_1 = (char *)&data_15b0c2;
        value_24 = wide_1;
        if ((uint64)wide_1)
            text_1 = (char *)wide_1;
        convert_ini_name(buffer_2, arg_1);
        convert_ini_name(buffer_3, arg_2);
        convert_ini_name(buffer_1, arg_3);
        value_2 = 1;
        if (value_13)
            value_2 = value_14 ^ 1;
        value_26 = value_2;
        text_2 = text_1;
        ini_line = parse_next_ini_line(&text_2, buffer_5);
        pointer_2 = pointer_4;
        if (ini_line) {
            ini_name_matches_2 = 0;
            do {
                if (buffer_5[0] == 2) {
                    if (ini_name_matches_2) {
                        if (value_14) {
                            if (ini_name_matches(value_15, value_16, buffer_3)) {
                                append_to_text_buffer(&wide_2, value_17, value_18 - value_17);
                                value_12 = value_26;
                                goto LABEL_27;
                            }
                        } else {
                            append_to_text_buffer(&wide_2, value_15, value_16 - value_15);
                            append_to_text_buffer(&wide_2, &data_15b0c2, 1);
                        }
                    }
                } else if (buffer_5[0] == 1) {
                    if (value_13) {
                        ini_name_matches_2 = ini_name_matches(value_15, value_16, buffer_2);
                    } else {
                        append_to_text_buffer(&wide_2, value_15, value_16 - value_15);
                        append_to_text_buffer(&wide_2, &data_15b0c2, 1);
                        ini_name_matches_2 = 0;
                    }
                }
            } while (parse_next_ini_line(&text_2, buffer_5));
        }
        value_12 = value_26;
        if ((uint8)value_26) {
            pointer_3 = &data_15b0c2;
            strlen_2 = 0;
        } else {
            pointer_3 = buffer_1;
            strlen_2 = strlen();
        }
        append_to_text_buffer(&wide_2, pointer_3, strlen_2);
    LABEL_27:
        value_3 = 2 - (value_12 == 0);
        if (value_3 > (uint32)value_25) {
            *pointer_2 = 0;
            LOW32(value_1) = 0;
        LABEL_49:
            free();
            free();
            return (uint32)value_1;
        }
        value_4 = DWORD2(wide_2);
        if (*((uint64 *)&wide_2 + 1)) {
            value_21 = wide_2;
            utf8_to_utf16 = convert_utf8_to_utf16(65001, 0, wide_2, SDWORD2(wide_2), 0, 0);
            LOW32(value_1) = 0;
            if ((int)utf8_to_utf16 <= 0)
                goto LABEL_38;
            utf8_to_utf16_4 = utf8_to_utf16;
            malloc_2 = malloc((uint32)(2 * utf8_to_utf16));
            if (malloc_2) {
                malloc_3 = malloc_2;
                value_1 = 0;
                utf8_to_utf16_2 = value_4;
                utf8_to_utf16_3 = utf8_to_utf16_4;
                convert_utf8_to_utf16(65001, 0, value_21, utf8_to_utf16_2, malloc_2, utf8_to_utf16_4);
                value_5 = value_25 + (uint8)value_26;
                value_6 = value_5 < value_3;
                value_7 = value_5 - value_3;
                if (value_6)
                    value_7 = 0;
                do {
                    if (value_7 == value_1)
                        break;
                    pointer_2[value_1] = *(uint16 *)(malloc_3 + 2 * value_1);
                    ++value_1;
                } while (utf8_to_utf16_3 != value_1);
            LABEL_38:
                free();
                value_8 = value_26;
                if ((uint8)value_26 && (uint32)value_1) {
                    value_9 = value_25;
                    if ((int)value_1 + 1 <= (uint32)(value_25 - 1)) {
                        value_10 = (uint32)value_1;
                    } else {
                        value_10 = (uint32)(value_25 - 2);
                        pointer_2[value_10] = 0;
                        LOW32(value_1) = value_9 - 2;
                    }
                    windows_path = windows_path_2;
                    pointer_2[value_10] = 0;
                } else {
                    pointer_2[(uint32)value_1] = 0;
                    value_11 = value_8 == 0;
                    value_9 = value_25;
                    windows_path = windows_path_2;
                    if (value_11) {
                    LABEL_48:
                        *(uint32 *)(get_current_thread_block() + 7820) = 2 * (windows_path ^ 1);
                        goto LABEL_49;
                    }
                }
                if ((int)value_1 + 1 < value_9)
                    pointer_2[(uint32)(value_1 + 1)] = 0;
                goto LABEL_48;
            }
        }
        LOW32(value_1) = 0;
        goto LABEL_38;
    }
    return (uint32)value_1;
}

// Reads an integer value from an INI file.
int64 get_profile_integer(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    uint32 value_1;
    int64 value_2;
    uint16 value_3, value_4;
    int64 savedregs;
    uint16 *pointer_1;
    uint16 buffer_1[40];

    value_1 = 0;
    if ((uint32)((int64 (*)(int64, int64, uint64, uint16 *, int64, int64))settings_data_cb4c0)(arg_1, arg_2, 0, buffer_1, 32, arg_4)) {
        value_2 = buffer_1[0] == 45;
        value_3 = buffer_1[value_2];
        if ((uint16)(value_3 - 48) <= 9u) {
            pointer_1 = (uint16 *)&savedregs + value_2 - 39;
            value_1 = 0;
            do {
                value_1 = value_3 + 10 * value_1 - 48;
                value_3 = *pointer_1;
                value_4 = *pointer_1++ - 48;
            } while (value_4 < 0xAu);
        }
        arg_3 = -value_1;
        if (buffer_1[0] != 45)
            return value_1;
    }
    return (uint32)arg_3;
}

// Writes or removes a key or section in an INI file.
int64 write_profile_string(int64 malloc_2, int64 arg_1, int64 arg_2, int64 malloc_3) {
    uint32 value_1;
    bool value_2, ini_name_matches_2, ini_name_matches_3;
    char value_3, value_9, value_18, value_20;
    int value_4, value_7, value_10;
    int64 value_5, strlen_2, strlen_3, strlen_4, strlen_5, strlen_6, value_6, strlen_7, strlen_8, value_8, value_11, value_12, value_13,
        value_14;
    int64 value_15, value_16, value_17, value_19, value_21;
    uint8 write_virtual_file_2;
    int128 wide_1, wide_2, wide_3;
    char *text_1;
    void *malloc_4;
    uint8 buffer_1[1025];
    uint8 buffer_2[1025];
    uint8 buffer_3[1025];
    char buffer_4[96];
    char *buffer_5[2];

    if (!malloc_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 0;
        return 1;
    }
    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_3, buffer_4)) {
        memset();
        buffer_1[1024] = 1;
        convert_utf16_if_no_length(65001, 0, malloc_2, -1);
        convert_ini_name(buffer_3, arg_1);
        convert_ini_name(buffer_2, arg_2);
        value_8 = 0;
        wide_1 = 0;
        value_9 = 1;
        value_19 = 0;
        wide_3 = 0;
        value_20 = 1;
        read_ini_file_text(buffer_4, &wide_1);
        value_16 = arg_2;
        value_2 = arg_1 == 0 || arg_2 == 0;
        value_21 = 0;
        value_17 = 0;
        wide_2 = 0;
        text_1 = (char *)wide_1;
        buffer_5[1] = (char *)wide_1;
        if (!(uint64)wide_1)
            text_1 = (char *)&data_15b0c2;
        value_18 = 1;
        buffer_5[0] = text_1;
        value_3 = 0;
        ini_name_matches_2 = 0;
        while (1) {
            do {
                if (!parse_next_ini_line(buffer_5, &value_10)) {
                    if (!value_2) {
                        if ((value_3 & 1) != 0) {
                            *((uint64 *)&wide_2 + 1) = 0;
                            value_6 = value_21;
                            append_to_text_buffer(&wide_2, value_21 + wide_3, *((uint64 *)&wide_3 + 1) - value_21);
                            *((uint64 *)&wide_3 + 1) = value_6;
                        } else {
                            append_to_text_buffer(&wide_3, text_15d2fa, 1);
                            strlen_6 = strlen();
                            append_to_text_buffer(&wide_3, buffer_1, strlen_6);
                            append_to_text_buffer(&wide_3, settings_text_159ede, 3);
                        }
                        strlen_7 = strlen();
                        append_to_text_buffer(&wide_3, buffer_3, strlen_7);
                        append_to_text_buffer(&wide_3, settings_text_1633d6, 1);
                        strlen_8 = strlen();
                        append_to_text_buffer(&wide_3, buffer_2, strlen_8);
                        append_to_text_buffer(&wide_3, settings_text_15fa0f, 2);
                        if ((value_3 & 1) != 0)
                            append_to_text_buffer(&wide_3, wide_2, *((int64 *)&wide_2 + 1));
                    }
                    value_1 = 0;
                    value_7 = 5;
                    if (value_9 && value_20 && value_18) {
                        malloc_4 = &data_15b0c2;
                        if ((uint64)wide_3)
                            malloc_4 = (void *)wide_3;
                        write_virtual_file_2 = write_virtual_file(buffer_4, malloc_4, *((uint64 *)&wide_3 + 1));
                        value_1 = write_virtual_file_2;
                        value_7 = 5 * (write_virtual_file_2 ^ 1);
                    }
                    *(uint32 *)(get_current_thread_block() + 7820) = value_7;
                    free();
                    free();
                    free();
                    return value_1;
                }
                value_4 = value_10;
                if (value_10 == 1) {
                    if (ini_name_matches_2 && !value_2) {
                        *((uint64 *)&wide_2 + 1) = 0;
                        value_5 = value_21;
                        append_to_text_buffer(&wide_2, value_21 + wide_3, *((uint64 *)&wide_3 + 1) - value_21);
                        *((uint64 *)&wide_3 + 1) = value_5;
                        strlen_2 = strlen();
                        append_to_text_buffer(&wide_3, buffer_3, strlen_2);
                        append_to_text_buffer(&wide_3, settings_text_1633d6, 1);
                        strlen_3 = strlen();
                        append_to_text_buffer(&wide_3, buffer_2, strlen_3);
                        append_to_text_buffer(&wide_3, settings_text_15fa0f, 2);
                        append_to_text_buffer(&wide_3, wide_2, *((int64 *)&wide_2 + 1));
                        value_2 = 1;
                    }
                    ini_name_matches_2 = ini_name_matches(value_13, value_14, buffer_1);
                    value_3 = (ini_name_matches_2 | value_3) & 1;
                }
                ini_name_matches_3 = ini_name_matches_2;
            } while (!arg_1 && ini_name_matches_3);
            if (value_4 == 2 && ini_name_matches_3 && ini_name_matches(value_13, value_14, buffer_3))
                break;
            value_15 = value_12;
            append_to_text_buffer(&wide_3, value_11, value_12 - value_11);
            if (*(uint8 *)(value_15 - 1) != 10)
                append_to_text_buffer(&wide_3, settings_text_15fa0f, 2);
            if (value_4)
            LABEL_23:
                value_21 = *((uint64 *)&wide_3 + 1);
        }
        if (value_16) {
            if (!value_2) {
                strlen_4 = strlen();
                append_to_text_buffer(&wide_3, buffer_3, strlen_4);
                append_to_text_buffer(&wide_3, settings_text_1633d6, 1);
                strlen_5 = strlen();
                append_to_text_buffer(&wide_3, buffer_2, strlen_5);
                append_to_text_buffer(&wide_3, settings_text_15fa0f, 2);
                value_2 = 1;
            }
        }
        goto LABEL_23;
    }
    return value_1;
}

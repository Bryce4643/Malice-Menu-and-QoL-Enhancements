// ============================================================================
//  Windows Files
//  Windows files and folders, on the storage of the PS5.
//
//  In this file:
//    Windows Files                                170
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Files
// ============================================================================

// Probably: calls a two-argument helper and handles a zero result.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/windows_files.s.
int64 open_file_or_report(int64 arg_1, int64 arg_2) {
    int64 result;

    result = get_own_texture_resource(arg_1, arg_2);
    if (!result)
        JUMPOUT(0x6FA2B50);
    return result;
}
#endif

// Walks mod files and fills the next entry of a folder listing with its name and data.
char find_next_directory_entry(uint8 *pointer_1, int *pointer_2, int64 arg_1) {
    int value_1, value_12, package_file_index, value_31, value_36, value_39, value_41, value_42, value_43;
    uint32 value_2;
    int64 strlen_2, value_3, value_4, value_6, value_7, strlen_3, strchr_2, value_13, value_15, value_16, strlen_4, value_32, value_34,
        value_35;
    int64 value_37, value_38, strchr_3, strlen_5, value_40;
    bool value_5, value_14, value_20;
    uint64 value_8, value_9, value_10, value_11, i, value_24, value_33, value_44;
    char does_folder_have_files_2, result, value_17, value_19, value_21, value_22, value_23, value_25, value_27, value_28, value_30;
    uint8 value_18, value_26, value_29;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    char *package_file_name;
    char *text_1;
    uint8 *file_slot_table;
    char *text_2;
    int *pointer_6;
    uint8 buffer_1[100];
    char *text_3;
    uint8 *pointer_7;
    int *pointer_8;

    value_40 = arg_1;
    pointer_3 = pointer_1;
    value_1 = *pointer_2;
    pointer_7 = pointer_1;
    if (value_1 < 0x1000000) {
        if (value_1 <= 255) {
            value_3 = value_40;
            if (get_mod_file_entry(pointer_1, pointer_2, value_40, &value_37)) {
                value_4 = value_37;
                value_5 = value_37 == 0;
                AT(uint8, value_3, 112) = value_37 == 0;
                if (value_5) {
                    value_6 = 0;
                    value_7 = 0;
                } else {
                    value_6 = AT(uint32, value_4, 104);
                    value_7 = AT(uint64, value_4, 128);
                }
                AT(uint64, value_3, 96) = value_6;
                AT(uint64, value_3, 104) = value_7;
                return 1;
            }
            value_1 = *pointer_2;
            pointer_3 = pointer_7;
        }
        pointer_8 = pointer_2;
        value_12 = value_1 - 256;
        if (*pointer_3)
            strlen_3 = strlen() + 1;
        else
            strlen_3 = 0;
        strlen_5 = strlen_3;
        find_package_folder_range(pointer_3, &value_42, &value_39);
        package_file_index = value_42 + value_12;
        if (package_file_index >= value_39) {
        LABEL_65:
            pointer_6 = pointer_8;
            *pointer_8 = 0x1000000;
            return find_next_directory_entry(pointer_7, pointer_6, value_40);
        }
        while (1) {
            package_file_name = (char *)get_package_file_name(package_file_index);
            text_1 = &package_file_name[strlen_5];
            strchr_2 = strchr();
            if (strchr_2) {
                text_3 = text_1;
                strchr_3 = strchr_2;
                value_13 = strchr_2 - (uint64)package_file_name;
                value_43 = package_file_index + 1;
                memcpy_import();
                buffer_1[value_13] = 0;
                find_package_folder_range(buffer_1, &value_36, &value_43);
                value_41 = value_43 - value_42;
                value_44 = value_13;
                value_38 = value_13 - 1;
                value_14 = 1;
                value_15 = 1;
                for (i = 0; i != 256; ++i) {
                    file_slot_table = get_file_slot_table();
                    value_16 = 136 * i;
                    value_17 = file_slot_table[136 * i];
                    if (value_17 && !*(uint32 *)&file_slot_table[value_16 + 116] && file_slot_table[value_16 + value_44] == 47) {
                        if (!value_44)
                            break;
                        value_18 = value_17 - 65;
                        value_19 = value_17 | 0x20;
                        if (value_17 == 92)
                            value_17 = 47;
                        value_20 = value_18 < 0x1Au;
                        value_21 = value_19;
                        if (!value_20)
                            value_21 = value_17;
                        value_22 = *package_file_name;
                        if (*package_file_name == 92)
                            value_22 = 47;
                        value_23 = *package_file_name | 0x20;
                        if ((uint8)(*package_file_name - 65) >= 0x1Au)
                            value_23 = value_22;
                        if (value_21 == value_23) {
                            text_2 = &file_slot_table[value_15];
                            value_24 = 0;
                            do {
                                if (value_38 == value_24)
                                    goto LABEL_61;
                                value_25 = text_2[value_24];
                                value_26 = value_25 - 65;
                                if (value_25 == 92)
                                    value_25 = 47;
                                value_20 = value_26 < 0x1Au;
                                value_27 = text_2[value_24] | 0x20;
                                if (!value_20)
                                    value_27 = value_25;
                                value_28 = package_file_name[value_24 + 1];
                                value_29 = value_28 - 65;
                                if (value_28 == 92)
                                    value_28 = 47;
                                value_20 = value_29 < 0x1Au;
                                value_30 = package_file_name[value_24 + 1] | 0x20;
                                if (!value_20)
                                    value_30 = value_28;
                                ++value_24;
                            } while (value_27 == value_30);
                            if (value_24 >= value_44)
                                break;
                        }
                    }
                    value_14 = i < 0xFF;
                    value_15 += 136;
                }
            LABEL_61:
                value_31 = value_41;
                if (!value_14)
                    goto LABEL_70;
            } else {
                strlen_4 = strlen();
                value_43 = package_file_index + 1;
                value_31 = package_file_index + 1 - value_42;
                if ((*(uint8 *)(get_package_record(package_file_index) + 32) & 2) == 0) {
                    value_44 = strlen_4;
                    strchr_3 = 0;
                    text_3 = text_1;
                LABEL_70:
                    value_33 = value_44 - strlen_5;
                    value_34 = value_40;
                    memcpy_import();
                    AT(uint8, value_34, value_33) = 0;
                    value_5 = strchr_3 == 0;
                    AT(uint8, value_34, 112) = strchr_3 != 0;
                    if (value_5) {
                        AT(uint64, value_34, 96) = *(uint64 *)get_package_record(package_file_index);
                        value_35 = *(uint64 *)(get_package_record(package_file_index) + 8);
                    } else {
                        AT(uint64, value_34, 96) = 0;
                        value_35 = 0;
                    }
                    AT(uint64, value_34, 104) = value_35;
                    *pointer_8 = value_31 + 256;
                    return 1;
                }
            }
            package_file_index = value_42 + value_31;
            if (value_42 + value_31 >= value_39)
                goto LABEL_65;
        }
    }
    pointer_8 = pointer_2;
    value_2 = value_1 - 0x1000000;
    if (*pointer_1)
        strlen_2 = strlen() + 1;
    else
        strlen_2 = 0;
    value_44 = strlen_2;
    if (value_2 > 0x3F) {
    LABEL_26:
        result = 0;
        goto LABEL_27;
    }
    value_8 = value_2;
    while (1) {
        if (!windows_files_data_22ed50[96 * value_8])
            goto LABEL_24;
        pointer_4 = &windows_files_data_22ed50[96 * value_8];
        if (!(uint8)is_path_inside_folder(pointer_4, pointer_3) || !pointer_4[value_44])
            goto LABEL_24;
        value_9 = value_44;
        value_10 = value_9 + count_leading_delimiter_chars(&pointer_4[value_44], text_15a785);
        memcpy_import();
        buffer_1[value_10] = 0;
        does_folder_have_files_2 = does_folder_have_files(buffer_1);
        if (value_8 && !does_folder_have_files_2) {
            value_11 = 1;
            pointer_5 = windows_files_data_22ed50;
            do {
                if (*pointer_5)
                    does_folder_have_files_2 = is_path_inside_folder(pointer_5, buffer_1);
                else
                    does_folder_have_files_2 = 0;
                if (value_11 >= value_8)
                    break;
                ++value_11;
                pointer_5 += 96;
            } while (!does_folder_have_files_2);
        }
        if (!does_folder_have_files_2)
            break;
        pointer_3 = pointer_7;
    LABEL_24:
        if ((uint32)++value_8 == 64) {
            value_1 = 16777280;
            goto LABEL_26;
        }
    }
    value_32 = value_40;
    copy_string_bounded_import();
    AT(uint8, value_32, 112) = 1;
    AT(uint128, value_32, 96) = 0;
    value_1 = value_8 + 16777217;
    result = 1;
LABEL_27:
    *pointer_8 = value_1;
    return result;
}

// Tells whether a folder is among the created ones or contains any mod file.
char does_folder_exist(uint8 *pointer_1) {
    int64 value_1;

    if (*pointer_1) {
        value_1 = 0;
        while (!windows_files_data_22ed50[value_1] ||
               !(uint8)is_path_inside_folder((int64)&windows_files_data_22ed50[value_1], pointer_1)) {
            value_1 += 96;
            if (value_1 == 6144)
                return does_folder_have_files(pointer_1);
        }
    }
    return 1;
}

// Tells whether a path starts with a folder name followed by end or slash.
int is_path_inside_folder(int64 arg_1, int64 arg_2) {
    int64 strlen_2;
    int result;

    strlen_2 = strlen();
    if ((uint32)strncmp())
        return 0;
    result = AT(uint8, arg_1, strlen_2);
    LOW8(result) = (uint8)result == 0 || (uint8)result == 47;
    return result;
}

// Tells whether at least one mod file lies under the given folder.
bool does_folder_have_files(int64 arg_1) {
    char mod_file_entry;
    bool result;
    int64 value_1;
    int value_2, value_3;
    uint8 buffer_1[96];
    int buffer_2[7];

    value_2 = 0;
    mod_file_entry = get_mod_file_entry(arg_1, &value_2, buffer_1, &value_1);
    result = 1;
    if (!mod_file_entry) {
        find_package_folder_range(arg_1, &value_3, buffer_2);
        return value_3 < buffer_2[0];
    }
    return result;
}

// Records a folder name in a table of 64 entries unless it is already there.
int64 create_virtual_folder(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3;

    value_2 = 0;
    while (1) {
        LOW8(value_1) = 1;
        if (!(uint32)strcmp())
            break;
        value_2 += 96;
        if (value_2 == 6144) {
            value_3 = 0;
            while (windows_files_data_22ed50[value_3]) {
                value_3 += 96;
                if (value_3 == 6144)
                    return 0;
            }
            copy_string_bounded_import();
            return value_1;
        }
    }
    return value_1;
}

// Clears the matching folder name from the table of created folders.
int remove_virtual_folder(int64 arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!windows_files_data_22ed50[value_1] || (uint32)strcmp()) {
        value_1 += 96;
        if (value_1 == 6144)
            return 0;
    }
    windows_files_data_22ed50[value_1] = 0;
    return 1;
}

// Matches a file name against a pattern with * and ? characters.
bool match_wildcard_pattern(char *text_1, char *text_2) {
    char value_1, value_4, value_6, value_8, value_9, value_10;
    int value_2;
    uint8 value_3, value_7;
    bool value_5;
    char *text_3;
    char *text_4;

    value_1 = *text_2;
    if (*text_2) {
        text_3 = 0;
        text_4 = 0;
        while (1) {
            value_2 = (uint8)*text_1;
            if (*text_1) {
                if (value_2 == 63)
                    goto LABEL_16;
                if (value_2 == 42) {
                    text_4 = ++text_1;
                    text_3 = text_2;
                    goto LABEL_19;
                }
                value_3 = value_2 - 65;
                value_4 = value_2 | 0x20;
                if ((uint8)value_2 == 92)
                    LOW8(value_2) = 47;
                value_5 = value_3 < 0x1Au;
                value_6 = value_4;
                if (!value_5)
                    value_6 = value_2;
                value_7 = value_1 - 65;
                value_8 = value_1 | 0x20;
                if (value_1 == 92)
                    value_1 = 47;
                value_5 = value_7 < 0x1Au;
                value_9 = value_8;
                if (!value_5)
                    value_9 = value_1;
                if (value_6 == value_9) {
                LABEL_16:
                    ++text_1;
                    ++text_2;
                    goto LABEL_19;
                }
            }
            if (!text_4)
                return 0;
            ++text_3;
            text_1 = text_4;
            text_2 = text_3;
        LABEL_19:
            value_1 = *text_2;
            if (!*text_2)
                goto LABEL_20;
        }
    }
    do
    LABEL_20:
        value_10 = *text_1++;
    while (value_10 == 42);
    return value_10 == 0;
}

extern _UNKNOWN inside_a24f9;

// Copies the temp path only if the buffer is large enough. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 check_temp_path_buffer(uint32 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 < 0x14)
        continue_at(inside_a24f9);
    return copy_temp_directory_path(*(int64 *)&arg_1, value_1);
}

// Writes C:\GoodLoader\temp\ as wide text.
int64 copy_temp_directory_path(int64 arg_1, int64 arg_2) {
    int64 i;

    create_virtual_folder(aTemp);
    for (i = 0; i != 20; ++i)
        *(uint16 *)(arg_2 + 2 * i) = aCGoodloaderTem[i];
    return 19;
}

// Forwards GetFileAttributesA to the wide version.
int64 get_file_attributes_ansi(char *text_1) {
    int64 value_1;
    uint8 malloc_2[528];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!windows_files_byte_3bf5f8) {
        windows_files_long_3bf5f0 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu);
        windows_files_byte_3bf5f8 = 1;
    }
    if (text_1 && (int)convert_utf8_to_utf16(65001, 0, text_1, -1, malloc_2, 260) > 0)
        return windows_files_long_3bf5f0(65001, 0, value_1, malloc_2);
    *(uint32 *)(get_current_thread_block() + 7820) = 3;
    return 0xFFFFFFFFLL;
}

// Returns whether a path exists and sets the last error.
int64 path_file_exists_ansi(int64 malloc_2) {
    int64 value_1;
    int host_path_attributes;
    char buffer_1[112];

    LOW32(value_1) = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        host_path_attributes = get_host_path_attributes(buffer_1);
        value_1 = host_path_attributes != -1;
        *(uint32 *)(get_current_thread_block() + 7820) = 2 * (host_path_attributes == -1);
    }
    return value_1;
}

// Deletes a directory and sets the last error.
int64 remove_directory_ansi(int64 malloc_2) {
    uint32 value_1;
    int value_2;
    uint8 buffer_1[120];
    char buffer_2[108];
    int buffer_3[5];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_2)) {
        if ((uint32)get_host_path_attributes(buffer_2) == -1) {
            *(uint32 *)(get_current_thread_block() + 7820) = 2;
        } else {
            buffer_3[0] = 0;
            if (find_next_directory_entry(buffer_2, buffer_3, buffer_1)) {
                value_1 = 0;
                value_2 = 145;
            } else {
                remove_virtual_folder(buffer_2);
                value_1 = 1;
                value_2 = 0;
            }
            *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        }
    }
    return value_1;
}

// Moves a new file over an old one with an optional backup.
int64 replace_file_ansi(int64 malloc_2, int64 malloc_3, int64 malloc_4) {
    uint32 value_1;
    char buffer_1[96];
    char buffer_2[96];
    char buffer_3[128];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_3) && (uint8)resolve_windows_path(malloc_3, buffer_2) &&
        (!malloc_4 || (uint8)resolve_windows_path(malloc_4, buffer_1))) {
        if ((uint32)get_host_path_attributes(buffer_3) == -1 || (uint32)get_host_path_attributes(buffer_2) == -1) {
            *(uint32 *)(get_current_thread_block() + 7820) = 2;
        } else if (malloc_4 && !(uint8)rename_virtual_file(buffer_3, buffer_1)) {
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
        } else {
            LOW8(value_1) = rename_virtual_file(buffer_2, buffer_3);
            *(uint32 *)(get_current_thread_block() + 7820) = 5 * ((uint8)value_1 ^ 1);
            return (uint8)value_1;
        }
    }
    return value_1;
}

// ANSI CreateFile entry.
int64 PC_CALL CreateFileA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_file_ansi_to_wide)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Converts the name and calls CreateFileW.
int64 create_file_ansi_to_wide(uint64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4, int arg_5, int64 arg_6) {
    int64 value_2, value_3;
    uint32 value_4;
    int value_5;
    int64 (*value_1)(uint8 *, uint64, uint64, uint8 *, uint64, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_5 = arg_5;
    value_3 = arg_4;
    value_4 = arg_3;
    if (windows_files_byte_3bf608 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint8 *, uint64, int64))windows_files_long_3bf600;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint8 *, uint64, int64))find_builtin_windows_function(aCreatefilew);
        windows_files_long_3bf600 = (int64)value_1;
        windows_files_byte_3bf608 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1, value_4, value_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls DeleteFileW.
int64 delete_file_ansi(int64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (windows_files_byte_3bf618 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_files_long_3bf610;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aDeletefilew);
        windows_files_long_3bf610 = (int64)value_1;
        windows_files_byte_3bf618 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_3 = value_1(buffer_1, arg_1, value_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_3;
}

// Converts both paths and calls CopyFileW.
int64 copy_file_ansi(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *, uint64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf628 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, uint64))windows_files_long_3bf620;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, uint64))find_builtin_windows_function(aCopyfilew);
        windows_files_long_3bf620 = (int64)value_1;
        windows_files_byte_3bf628 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls MoveFileW.
int64 move_file_ansi(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf638 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))windows_files_long_3bf630;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))find_builtin_windows_function(aMovefilew);
        windows_files_long_3bf630 = (int64)value_1;
        windows_files_byte_3bf638 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls MoveFileExW.
int64 move_file_ex_ansi(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *, uint64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf648 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, uint64))windows_files_long_3bf640;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, uint64))find_builtin_windows_function(aMovefileexw);
        windows_files_long_3bf640 = (int64)value_1;
        windows_files_byte_3bf648 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts the paths and calls ReplaceFileW.
int64 replace_file_ansi_to_wide(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int64 arg_6) {
    uint64 value_2, value_6;
    uint32 value_3, value_7;
    int64 value_4, value_5;
    int64 (*value_1)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint64);
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 buffer_1[520];
    uint8 *pointer_3;
    uint8 buffer_2[520];
    uint8 *pointer_4;
    uint8 buffer_3[520];
    uint8 *pointer_5;

    value_5 = arg_6;
    value_4 = arg_5;
    value_7 = arg_4;
    value_6 = arg_3;
    if (windows_files_byte_3bf658 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint64))windows_files_long_3bf650;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint64))find_builtin_windows_function(aReplacefilew);
        windows_files_long_3bf650 = (int64)value_1;
        windows_files_byte_3bf658 = 1;
    }
    convert_ansi_argument(buffer_3, arg_1);
    pointer_1 = pointer_5;
    convert_ansi_argument(buffer_2, arg_2);
    pointer_2 = pointer_4;
    value_2 = value_6;
    convert_ansi_argument(buffer_1, value_6);
    value_3 = value_1(buffer_1, value_2, pointer_2, pointer_1, pointer_3, value_7);
    if (pointer_3 != buffer_1 && (uint64)pointer_3 >= 0x10000)
        free();
    if (pointer_4 != buffer_2 && (uint64)pointer_4 >= 0x10000)
        free();
    if (pointer_5 != buffer_3 && (uint64)pointer_5 >= 0x10000)
        free();
    return value_3;
}

// Converts the path and calls CreateDirectoryW.
int64 create_directory_ansi(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_files_byte_3bf668 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_files_long_3bf660;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aCreatedirector);
        windows_files_long_3bf660 = (int64)value_1;
        windows_files_byte_3bf668 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls RemoveDirectoryW.
int64 remove_directory_ansi_to_wide(int64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (windows_files_byte_3bf678 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_files_long_3bf670;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aRemovedirector);
        windows_files_long_3bf670 = (int64)value_1;
        windows_files_byte_3bf678 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_3 = value_1(buffer_1, arg_1, value_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_3;
}

// Converts the path and calls GetFileAttributesExW.
int64 get_file_attributes_ex_ansi(int64 arg_1, uint32 arg_2, int64 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint64, uint8 *, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_files_byte_3bf688 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *, int64))windows_files_long_3bf680;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *, int64))find_builtin_windows_function(aGetfileattribu_0);
        windows_files_long_3bf680 = (int64)value_1;
        windows_files_byte_3bf688 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1, arg_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls SetFileAttributesW.
int64 set_file_attributes_ansi(int64 arg_1, uint32 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_files_byte_3bf698 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *))windows_files_long_3bf690;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *))find_builtin_windows_function(aSetfileattribu);
        windows_files_long_3bf690 = (int64)value_1;
        windows_files_byte_3bf698 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls CreateHardLinkW.
int64 create_hard_link_ansi(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *, int64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf6a8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64))windows_files_long_3bf6a0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64))find_builtin_windows_function(aCreatehardlink);
        windows_files_long_3bf6a0 = (int64)value_1;
        windows_files_byte_3bf6a8 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls CreateSymbolicLinkW.
int64 create_symbolic_link_ansi(uint64 arg_1, uint64 arg_2, uint32 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, uint64, uint8 *, uint8 *, uint64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf6b8 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64))windows_files_long_3bf6b0;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64))find_builtin_windows_function(aCreatesymbolic);
        windows_files_long_3bf6b0 = (int64)value_1;
        windows_files_byte_3bf6b8 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls FindFirstChangeNotificationW.
int64 watch_directory_changes_ansi(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint64, uint8 *, uint64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_files_byte_3bf6c8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *, uint64))windows_files_long_3bf6c0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint8 *, uint64))find_builtin_windows_function(aFindfirstchang);
        windows_files_long_3bf6c0 = (int64)value_1;
        windows_files_byte_3bf6c8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1, arg_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the strings and calls GetPrivateProfileIntW.
int64 get_profile_int_ansi(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    uint64 value_2, value_4;
    uint32 value_3, value_5;
    int64 (*value_1)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint8 *);
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 buffer_1[520];
    uint8 *pointer_3;
    uint8 buffer_2[520];
    uint8 *pointer_4;
    uint8 buffer_3[520];
    uint8 *pointer_5;

    value_4 = arg_4;
    value_5 = arg_3;
    if (windows_files_byte_3bf718 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint8 *))windows_files_long_3bf710;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint8 *))find_builtin_windows_function(aGetprivateprof_0);
        windows_files_long_3bf710 = (int64)value_1;
        windows_files_byte_3bf718 = 1;
    }
    convert_ansi_argument(buffer_3, arg_1);
    pointer_1 = pointer_5;
    convert_ansi_argument(buffer_2, arg_2);
    pointer_2 = pointer_4;
    value_2 = value_4;
    convert_ansi_argument(buffer_1, value_4);
    value_3 = value_1(buffer_1, value_2, pointer_2, pointer_1, value_5, pointer_3);
    if (pointer_3 != buffer_1 && (uint64)pointer_3 >= 0x10000)
        free();
    if (pointer_4 != buffer_2 && (uint64)pointer_4 >= 0x10000)
        free();
    if (pointer_5 != buffer_3 && (uint64)pointer_5 >= 0x10000)
        free();
    return value_3;
}

// Converts the strings and calls WritePrivateProfileStringW.
int64 write_profile_string_ansi(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1, value_3;
    uint32 value_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 buffer_1[520];
    uint8 *pointer_4;
    uint8 buffer_2[520];
    uint8 *pointer_5;
    uint8 buffer_3[520];
    uint8 *pointer_6;
    uint8 buffer_4[520];
    uint8 *pointer_7;
    int64 (*value_4)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint8 *);

    value_3 = arg_4;
    if (windows_files_byte_3bf728 == 1) {
        value_4 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint8 *))windows_files_long_3bf720;
    } else {
        value_4 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint8 *, uint8 *))find_builtin_windows_function(aWriteprivatepr_0);
        windows_files_long_3bf720 = (int64)value_4;
        windows_files_byte_3bf728 = 1;
    }
    convert_ansi_argument(buffer_3, arg_1);
    pointer_1 = pointer_6;
    convert_ansi_argument(buffer_4, arg_2);
    pointer_2 = pointer_7;
    convert_ansi_argument(buffer_2, arg_3);
    pointer_3 = pointer_5;
    value_1 = value_3;
    convert_ansi_argument(buffer_1, value_3);
    value_2 = value_4(buffer_1, value_1, pointer_2, pointer_1, pointer_3, pointer_4);
    if (pointer_4 != buffer_1 && (uint64)pointer_4 >= 0x10000)
        free();
    if (pointer_5 != buffer_2 && (uint64)pointer_5 >= 0x10000)
        free();
    if (pointer_7 != buffer_4 && (uint64)pointer_7 >= 0x10000)
        free();
    if (pointer_6 != buffer_3 && (uint64)pointer_6 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls CreateDirectoryExW.
int64 create_directory_ex_ansi(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *, int64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_files_byte_3bf7d8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64))windows_files_long_3bf7d0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64))find_builtin_windows_function(aCreatedirector_0);
        windows_files_long_3bf7d0 = (int64)value_1;
        windows_files_byte_3bf7d8 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts both paths and calls CopyFileExW.
int64 copy_file_ex_ansi(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int arg_6) {
    uint32 value_2;
    int64 value_3, value_4, value_5;
    int value_6;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *, int64, int64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    value_6 = arg_6;
    value_5 = arg_5;
    value_3 = arg_4;
    value_4 = arg_3;
    if (windows_files_byte_3bf7e8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64, int64))windows_files_long_3bf7e0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *, int64, int64))find_builtin_windows_function(aCopyfileexw);
        windows_files_long_3bf7e0 = (int64)value_1;
        windows_files_byte_3bf7e8 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, value_4, value_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls GetDiskFreeSpaceExW.
int64 get_disk_space_ex_ansi(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_2;
    int64 value_3;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *, int64, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_3 = arg_4;
    if (windows_files_byte_3bf7f8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *, int64, int64))windows_files_long_3bf7f0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *, int64, int64))find_builtin_windows_function(aGetdiskfreespa);
        windows_files_long_3bf7f0 = (int64)value_1;
        windows_files_byte_3bf7f8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1, arg_3, value_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls GetDiskFreeSpaceW.
int64 get_disk_space_ansi(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    uint32 value_2;
    int64 value_3, value_4;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *, int64, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_3 = arg_4;
    value_4 = arg_3;
    if (windows_files_byte_3bf808 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *, int64, int64))windows_files_long_3bf800;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *, int64, int64))find_builtin_windows_function(aGetdiskfreespa_0);
        windows_files_long_3bf800 = (int64)value_1;
        windows_files_byte_3bf808 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1, value_4, value_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the path and calls GetDriveTypeW.
int64 get_drive_type_ansi(uint64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int64 (*value_1)(uint8 *, uint64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (windows_files_byte_3bf818 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, int64, uint8 *))windows_files_long_3bf810;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, int64, uint8 *))find_builtin_windows_function(aGetdrivetypew);
        windows_files_long_3bf810 = (int64)value_1;
        windows_files_byte_3bf818 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_3 = value_1(buffer_1, arg_1, value_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_3;
}

// Converts the path and calls GetCompressedFileSizeW.
int64 get_compressed_size_ansi(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_files_byte_3bf828 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_files_long_3bf820;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aGetcompressedf);
        windows_files_long_3bf820 = (int64)value_1;
        windows_files_byte_3bf828 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Returns GetCurrentDirectoryW's result as UTF-8.
int64 get_current_directory_ansi(char *text_1, int64 arg_1) {
    uint32 value_1, value_3, value_4;
    int64 (*value_2)(char *, int64, uint8 *, int64);
    uint8 buffer_1[544];

    value_1 = (uint32)text_1;
    if (windows_files_byte_3bf858 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, int64))windows_files_long_3bf850;
    } else {
        text_1 = aGetcurrentdire;
        value_2 = (int64 (*)(char *, int64, uint8 *, int64))find_builtin_windows_function(aGetcurrentdire);
        windows_files_long_3bf850 = (int64)value_2;
        windows_files_byte_3bf858 = 1;
    }
    value_3 = value_2(text_1, arg_1, buffer_1, 260);
    value_4 = 0;
    if (value_3 - 260 >= 0xFFFFFEFD)
        return (uint32)copy_wide_result_ansi(buffer_1, value_3, arg_1, value_1);
    return value_4;
}

// Returns GetTempPathW's result as UTF-8.
int64 get_temp_path_ansi(char *text_1, int64 arg_1) {
    uint32 value_1, value_3, value_4;
    int64 (*value_2)(char *, int64, uint8 *, int64);
    uint8 buffer_1[544];

    value_1 = (uint32)text_1;
    if (windows_files_byte_3bf868 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, int64))windows_files_long_3bf860;
    } else {
        text_1 = aGettemppathw;
        value_2 = (int64 (*)(char *, int64, uint8 *, int64))find_builtin_windows_function(aGettemppathw);
        windows_files_long_3bf860 = (int64)value_2;
        windows_files_byte_3bf868 = 1;
    }
    value_3 = value_2(text_1, arg_1, buffer_1, 260);
    value_4 = 0;
    if (value_3 - 260 >= 0xFFFFFEFD)
        return (uint32)copy_wide_result_ansi(buffer_1, value_3, arg_1, value_1);
    return value_4;
}

// Calls GetTempFileNameW with converted strings.
int64 get_temp_file_name_ansi(uint64 arg_1, uint64 arg_2, uint32 arg_3, int64 arg_4) {
    uint32 value_2;
    int64 value_3, value_4;
    int64 (*value_1)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint16 *);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;
    uint16 buffer_3[264];

    value_4 = arg_4;
    if (windows_files_byte_3bf878 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint16 *))windows_files_long_3bf870;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint8 *, uint8 *, uint64, uint16 *))find_builtin_windows_function(aGettempfilenam);
        windows_files_long_3bf870 = (int64)value_1;
        windows_files_byte_3bf878 = 1;
    }
    convert_ansi_argument(buffer_2, arg_1);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_2, pointer_1, arg_3, buffer_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    if (value_2) {
        value_3 = 0;
        while (buffer_3[value_3++] != 0)
            ;
        copy_wide_result_ansi(buffer_3, value_3 - 1, value_4, 0x104u);
    }
    return value_2;
}

// Returns GetFinalPathNameByHandleW's result as UTF-8.
int64 get_final_path_name_ansi(char *text_1, int64 arg_1, uint32 arg_2, uint32 arg_3) {
    uint32 value_2, value_3;
    char *text_2;
    int64 (*value_1)(char *, int64, uint8 *, char *, int64, uint64);
    uint8 buffer_1[560];

    text_2 = text_1;
    if (windows_files_byte_3bf898 == 1) {
        value_1 = (int64 (*)(char *, int64, uint8 *, char *, int64, uint64))windows_files_long_3bf890;
    } else {
        text_1 = aGetfinalpathna;
        value_1 = (int64 (*)(char *, int64, uint8 *, char *, int64, uint64))find_builtin_windows_function(aGetfinalpathna);
        windows_files_long_3bf890 = (int64)value_1;
        windows_files_byte_3bf898 = 1;
    }
    value_2 = value_1(text_1, arg_1, buffer_1, text_2, 260, arg_3);
    value_3 = 0;
    if (value_2 - 260 >= 0xFFFFFEFD)
        return (uint32)copy_wide_result_ansi(buffer_1, value_2, arg_1, arg_2);
    return value_3;
}

// Calls GetFullPathNameW and returns the path and name part.
int64 get_full_path_name_ansi(uint64 arg_1, uint32 arg_2, int64 arg_3, int64 *pointer_1) {
    uint32 wide_result_ansi, value_2;
    int64 value_3, strrchr_2, value_4;
    int64 (*value_1)(uint8 *, uint64, int64, uint8 *, uint8 *, uint64);
    int64 *pointer_2;
    uint8 buffer_1[520];
    uint8 *pointer_3;
    uint8 buffer_2[528];
    int64 *pointer_4;

    pointer_4 = pointer_1;
    if (windows_files_byte_3bf8a8 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, int64, uint8 *, uint8 *, uint64))windows_files_long_3bf8a0;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, int64, uint8 *, uint8 *, uint64))find_builtin_windows_function(aGetfullpathnam);
        windows_files_long_3bf8a0 = (int64)value_1;
        windows_files_byte_3bf8a8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    wide_result_ansi = 0;
    value_2 = value_1(buffer_1, arg_1, 260, pointer_3, buffer_2, 0);
    value_3 = arg_3;
    if (value_2 - 260 >= 0xFFFFFEFD)
        wide_result_ansi = copy_wide_result_ansi(buffer_2, value_2, arg_3, arg_2);
    pointer_2 = pointer_4;
    if (pointer_3 != buffer_1 && (uint64)pointer_3 >= 0x10000)
        free();
    if (wide_result_ansi < arg_2 && pointer_2 && wide_result_ansi) {
        strrchr_2 = strrchr();
        value_4 = strrchr_2 + 1;
        if (!strrchr_2)
            value_4 = value_3;
        *pointer_2 = value_4;
    }
    return wide_result_ansi;
}

// Reads an INI setting through GetPrivateProfileStringW and converts the result to narrow text.
int64 GetPrivateProfileStringA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 arg_5, int64 arg_6) {
    uint32 narrow;
    uint64 malloc_2, value_1, value_9, value_10;
    int64 malloc_3, value_7, value_8, builtin_windows_function, value_12;
    int value_2, value_5, value_6;
    bool value_3, value_4, value_13, value_14;
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;
    uint8 buffer_3[520];
    uint8 *pointer_4;
    bool buffer_4[520];
    bool *pointer_5;
    int64 (*value_11)(uint8 *, uint64, uint8 *, bool *, uint8 *, int64);
    bool *pointer_6;
    uint8 *pointer_7;

    if (!windows_files_byte_3bf8b8) {
        value_12 = arg_4;
        value_8 = arg_3;
        builtin_windows_function = find_builtin_windows_function(aGetprivateprof);
        arg_3 = value_8;
        arg_4 = value_12;
        windows_files_long_3bf8b0 = builtin_windows_function;
        windows_files_byte_3bf8b8 = 1;
    }
    narrow = 0;
    if (arg_4) {
        if (arg_5) {
            value_10 = arg_3;
            value_9 = arg_6;
            value_12 = arg_4;
            malloc_2 = malloc(2LL * arg_5);
            if (malloc_2) {
                malloc_3 = malloc_2;
                value_14 = arg_1 == 0;
                value_13 = arg_2 == 0;
                value_11 = (int64 (*)(uint8 *, uint64, uint8 *, bool *, uint8 *, int64))windows_files_long_3bf8b0;
                convert_ansi_argument(buffer_4, arg_1);
                pointer_6 = pointer_5;
                convert_ansi_argument(buffer_2, arg_2);
                pointer_7 = pointer_3;
                convert_ansi_argument(buffer_3, value_10);
                pointer_1 = pointer_4;
                value_1 = value_9;
                convert_ansi_argument(buffer_1, value_9);
                value_2 = value_11(buffer_1, value_1, pointer_7, pointer_6, pointer_1, malloc_3);
                if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
                    free();
                if (pointer_4 != buffer_3 && (uint64)pointer_4 >= 0x10000)
                    free();
                value_3 = value_14;
                if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
                    free();
                value_4 = value_13 || value_3;
                if (pointer_5 != buffer_4 && (uint64)pointer_5 >= 0x10000)
                    free();
                value_5 = arg_5 >= 2 && value_4;
                value_6 = value_2;
                value_7 = value_12;
                narrow = narrow_into_limited_buffer(malloc_3, value_6, value_12, arg_5 - value_5, buffer_4);
                if ((uint8)value_5 == 1)
                    *(uint8 *)(value_7 + narrow + 1) = 0;
                free();
            }
        }
    }
    return narrow;
}

// Starts a file search through FindFirstFileW with a converted pattern and result. Careful: this C does not know
// where the original gets r12, r14, r15, rbx from; the ELF uses the exact code.
int64 FindFirstFileA(int64 arg_1, int64 arg_2) {
    int64 value_2, savedregs;
    int64 (*value_1)(uint8 *, int64, uint128 *, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;
    uint128 buffer_2[39];

    savedregs = (int64)&savedregs;
    if (windows_files_byte_3bf8d8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint128 *, uint8 *))windows_files_long_3bf8d0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint128 *, uint8 *))find_builtin_windows_function(aFindfirstfilew);
        windows_files_long_3bf8d0 = (int64)value_1;
        windows_files_byte_3bf8d8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, buffer_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    if (value_2 != -1)
        convert_find_data_to_narrow(buffer_2, arg_2);
    return value_2;
}

// Copies a wide file search record into the narrow one, converting the file name. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
int64 convert_find_data_to_narrow(uint128 *pointer_1, uint64 arg_1) {
    int64 value_1, result;
    int128 wide_1, wide_2;
    int value_2;
    bool value_3;
    char *text_1;
    uint16 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = HIGH8(value_1);
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    AT(uint128, arg_1, 28) = *(uint128 *)((char *)pointer_1 + 28);
    AT(uint128, arg_1, 16) = wide_2;
    *(uint128 *)arg_1 = wide_1;
    text_1 = (char *)pointer_1 + 44;
    value_2 = -1;
    pointer_2 = text_1;
    do
        ++value_2;
    while (*pointer_2++ != 0);
    result = narrow_into_limited_buffer(text_1, value_2, arg_1 + 44, 0x104u, &value_3);
    AT(uint8, arg_1, 304) = 0;
    return result;
}

// Gets the next search result through FindNextFileW and converts it to narrow form.
int64 FindNextFileA(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint128 *, char *);
    uint128 buffer_1[38];

    text_2 = text_1;
    if (windows_files_byte_3bf8e8 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint128 *, char *))windows_files_long_3bf8e0;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint128 *, char *))find_builtin_windows_function(aFindnextfilew);
        windows_files_long_3bf8e0 = (int64)value_1;
        windows_files_byte_3bf8e8 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return 0;
    convert_find_data_to_narrow(buffer_1, arg_1);
    return 1;
}

// Writes status and byte count into an OVERLAPPED, signals its event and queues a completion.
int64 complete_overlapped_operation(char *text_1, uint64 *pointer_1, int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, result, value_4, value_5, value_6;
    char *text_2;
    void (*value_3)(char *, uint64 *, int64, uint64);
    int64 *pointer_2;

    text_2 = text_1;
    value_1 = (uint32)arg_1;
    *pointer_1 = (uint32)arg_1;
    pointer_1[1] = arg_2;
    value_2 = pointer_1[3];
    if ((value_2 & 0xFFFFFFFFFFFFFFFELL) != 0) {
        if (windows_files_byte_3bf988 == 1) {
            value_3 = (void (*)(char *, uint64 *, int64, uint64))windows_files_long_3bf980;
        } else {
            text_1 = aSetevent;
            value_3 = (void (*)(char *, uint64 *, int64, uint64))find_builtin_windows_function(aSetevent);
            windows_files_long_3bf980 = (int64)value_3;
            windows_files_byte_3bf988 = 1;
        }
        value_3(text_1, pointer_1, arg_1, value_2 & 0xFFFFFFFFFFFFFFFELL);
    }
    result = (int64)get_file_handle_binding(text_2);
    if (result) {
        if ((value_2 & 1) == 0) {
            value_4 = result;
            if (*(uint64 *)result) {
                result = look_up_handle_object(*(uint64 *)result);
                if (result) {
                    value_5 = result;
                    if (*(uint32 *)result == 1448083465) {
                        value_6 = AT(uint64, value_4, 8);
                        result = malloc(40);
                        if (result) {
                            *(uint64 *)result = 0;
                            AT(uint64, result, 8) = value_6;
                            AT(uint64, result, 16) = pointer_1;
                            AT(uint64, result, 24) = value_1;
                            AT(uint32, result, 32) = arg_2;
                            pointer_2 = (int64 *)(value_5 + 24);
                            if (AT(uint64, value_5, 32))
                                pointer_2 = *(int64 **)(value_5 + 32);
                            *pointer_2 = result;
                            AT(uint64, value_5, 32) = result;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Returns a table of names used by the function lookup.
char ***get_file_export_table(void) {
    return &windows_files_pointer_1ee3e0;
}

// Forwards a directory change request to a shared routine.
int64 PC_CALL ReadDirectoryChangesW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                    int64 arg_8) {
    return ((int64 (*)())watch_directory_without_changes)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Forwards an extended directory change request to a shared routine.
int64 PC_CALL ReadDirectoryChangesExW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                      int64 arg_8) {
    return ((int64 (*)())forward_directory_watch_request)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Creates a completion port or ties a file handle to one.
int64 CreateIoCompletionPort(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 handle, malloc_3;
    int value_1;
    uint64 malloc_2;
    int64 *file_handle_binding;
    int64 *file_handle_binding_2;
    uint32 *up_handle_object;

    handle = arg_2;
    if (arg_1 != -1) {
        file_handle_binding = (int64 *)get_file_handle_binding(arg_1);
        value_1 = 87;
        if (!file_handle_binding)
            goto LABEL_15;
        file_handle_binding_2 = file_handle_binding;
        if (*file_handle_binding)
            goto LABEL_15;
        if (arg_2) {
            up_handle_object = (uint32 *)look_up_handle_object(arg_2);
            if (!up_handle_object || *up_handle_object != 1448083465)
                goto LABEL_15;
            goto LABEL_12;
        }
    LABEL_9:
        malloc_2 = malloc(48);
        value_1 = 8;
        if (malloc_2) {
            malloc_3 = malloc_2;
            AT(uint128, malloc_2, 24) = 0;
            AT(uint128, malloc_2, 8) = 0;
            AT(uint64, malloc_2, 40) = 0;
            *(uint64 *)malloc_2 = 0x156500009LL;
            if (store_object_in_free_slot(malloc_2)) {
                AT(uint64, malloc_3, 8) = free_completion_packets;
                handle = find_handle_of_object(malloc_3);
                if (!file_handle_binding_2) {
                LABEL_13:
                    value_1 = 0;
                    goto LABEL_16;
                }
            LABEL_12:
                *file_handle_binding_2 = handle;
                file_handle_binding_2[1] = arg_3;
                goto LABEL_13;
            }
            free();
        }
    LABEL_15:
        handle = 0;
        goto LABEL_16;
    }
    value_1 = 87;
    file_handle_binding_2 = 0;
    handle = 0;
    if (!arg_2)
        goto LABEL_9;
LABEL_16:
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return handle;
}

// Frees every packet queued on a completion port.
int64 free_completion_packets(int64 arg_1) {
    int64 result;
    uint64 *i;

    for (i = *(uint64 **)(arg_1 + 24); i; i = *(uint64 **)(arg_1 + 24)) {
        AT(uint64, arg_1, 24) = *i;
        result = free();
    }
    AT(uint64, arg_1, 32) = 0;
    return result;
}

// Appends a completion packet to a completion port.
int64 PostQueuedCompletionStatus(const char *text_1, int arg_1, int64 arg_2, int64 arg_3) {
    uint64 malloc_2;
    int value_1;
    int64 value_2;
    uint32 *up_handle_object;
    uint32 *pointer_1;
    uint64 *malloc_3;

    up_handle_object = (uint32 *)look_up_handle_object(text_1);
    if (up_handle_object && (pointer_1 = up_handle_object, *up_handle_object == 1448083465)) {
        malloc_2 = malloc(40);
        if (malloc_2) {
            value_1 = 0;
            *(uint64 *)malloc_2 = 0;
            AT(uint64, malloc_2, 8) = arg_2;
            AT(uint64, malloc_2, 16) = arg_3;
            AT(uint64, malloc_2, 24) = 0;
            AT(uint32, malloc_2, 32) = arg_1;
            malloc_3 = (uint64 *)(pointer_1 + 6);
            if (*((uint64 *)pointer_1 + 4))
                malloc_3 = (uint64 *)*((uint64 *)pointer_1 + 4);
            *malloc_3 = malloc_2;
            *((uint64 *)pointer_1 + 4) = malloc_2;
        } else {
            value_1 = 8;
        }
        value_2 = malloc_2 != 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        LOW32(value_2) = 0;
    }
    return value_2;
}

// Waits for one completion packet and returns its bytes, key and overlapped.
int64 GetQueuedCompletionStatus(int64 arg_1, uint32 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, uint32 arg_2) {
    int64 value_1, value_2, value_6, value_7;
    int value_3, value_4;
    BOOL value_5;
    uint32 *wait;
    int64 *pointer_4;

    if (!pointer_1 || !pointer_2 || !pointer_3) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    *pointer_3 = 0;
    wait = wait_for_completion_packet((uint32 *)arg_1, arg_2);
    if (!wait)
        return 0;
    pointer_4 = (int64 *)*((uint64 *)wait + 3);
    value_1 = *pointer_4;
    value_6 = pointer_4[1];
    value_7 = pointer_4[2];
    value_2 = pointer_4[3];
    value_3 = *((uint32 *)pointer_4 + 8);
    *((uint64 *)wait + 3) = *pointer_4;
    if (!value_1)
        *((uint64 *)wait + 4) = 0;
    free();
    *pointer_1 = value_3;
    *pointer_2 = value_6;
    *pointer_3 = value_7;
    value_4 = 0;
    if (value_2) {
        if (value_2 == 3221225489LL) {
            value_4 = 38;
        } else {
            value_4 = 5;
            if (value_2 == 3221225760LL)
                value_4 = 995;
        }
    }
    value_5 = value_2 == 0;
    if (!value_2)
        value_4 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_4;
    return value_5;
}

// Checks the port handle and waits until a packet is there or the time runs out.
uint32 *wait_for_completion_packet(uint32 *pointer_1, int64 arg_1) {
    uint8 wait;
    int64 up_handle_object_2;
    int value_2;
    uint32 *up_handle_object;
    uint32 *value_1;
    uint64 *pointer_2;
    uint64 buffer_1[5];

    up_handle_object = (uint32 *)look_up_handle_object(pointer_1);
    if (!up_handle_object || (value_1 = up_handle_object, *up_handle_object != 1448083465)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    buffer_1[0] = pointer_1;
    buffer_1[1] = up_handle_object;
    ++up_handle_object[1];
    wait = wait_until_condition_true(is_completion_wait_over, buffer_1, (uint32)arg_1);
    up_handle_object_2 = look_up_handle_object(pointer_1);
    if (value_1[1]-- == 1) {
        while (1) {
            pointer_2 = (uint64 *)*((uint64 *)value_1 + 3);
            if (!pointer_2)
                break;
            *((uint64 *)value_1 + 3) = *pointer_2;
            free();
        }
        free();
        value_2 = 735;
    LABEL_12:
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        return 0;
    }
    value_2 = 735;
    if ((uint32 *)up_handle_object_2 == value_1)
        value_2 = 258;
    if ((wait & (up_handle_object_2 == (uint64)value_1)) != 1)
        goto LABEL_12;
    value_2 = 258;
    if (!*((uint64 *)value_1 + 3))
        goto LABEL_12;
    return value_1;
}

// Wait condition: a packet is queued or the port handle has changed.
char is_completion_wait_over(int64 arg_1) {
    char result;

    result = 1;
    if (!*(uint64 *)(AT(uint64, arg_1, 8) + 24LL))
        return has_completion_port_closed((uint64 *)arg_1);
    return result;
}

// Tests whether a handle no longer refers to the same completion port.
bool has_completion_port_closed(uint64 *pointer_1) {
    return look_up_handle_object(*pointer_1) != pointer_1[1];
}

// Waits and returns several completion packets at once.
int64 GetQueuedCompletionStatusEx(int64 *pointer_1, int64 arg_1, int64 arg_2, uint32 *pointer_2, uint32 arg_3) {
    uint32 value_1, value_7, value_8, value_10;
    int64 value_2, value_3, value_4, value_5, value_6;
    int value_9;
    uint32 *wait;
    int64 *pointer_3;
    uint32 *wait_2;

    value_9 = 87;
    if (arg_1) {
        value_1 = arg_2;
        value_10 = 0;
        if ((uint32)arg_2 && pointer_2) {
            *pointer_2 = 0;
            wait = wait_for_completion_packet(pointer_1, arg_3);
            if (!wait)
                return 0;
            value_10 = 1;
            value_9 = 0;
            if (*pointer_2 < value_1) {
                value_8 = value_1;
                do {
                    pointer_3 = (int64 *)*((uint64 *)wait + 3);
                    if (!pointer_3)
                        break;
                    value_2 = *pointer_3;
                    value_6 = pointer_3[1];
                    value_3 = pointer_3[2];
                    value_4 = pointer_3[3];
                    value_7 = *((uint32 *)pointer_3 + 8);
                    *((uint64 *)wait + 3) = *pointer_3;
                    if (!value_2)
                        *((uint64 *)wait + 4) = 0;
                    wait_2 = wait;
                    free();
                    wait = wait_2;
                    value_5 = 32LL * *pointer_2;
                    AT(uint64, arg_1, value_5) = value_6;
                    *(uint64 *)(arg_1 + value_5 + 8) = value_3;
                    *(uint64 *)(arg_1 + value_5 + 16) = value_4;
                    *(uint64 *)(arg_1 + value_5 + 24) = value_7;
                    LOW32(value_5) = *pointer_2 + 1;
                    *pointer_2 = value_5;
                } while ((uint32)value_5 < value_8);
            }
        }
    } else {
        value_10 = 0;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_9;
    return value_10;
}

// Returns byte count and error of an overlapped operation, optionally waiting.
int64 GetOverlappedResult(uint64 arg_1, int64 *pointer_1, uint32 *pointer_2, int arg_2) {
    uint32 value_1;
    int64 value_2, value_3, savedregs;
    int value_4, value_5;
    BOOL value_6;

    savedregs = (int64)&savedregs;
    value_1 = -(arg_2 != 0);
    if (!look_up_handle_object(arg_1)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    if (!pointer_1 || !pointer_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_2 = *pointer_1;
    if (*pointer_1 == 259) {
        if (value_1) {
            value_3 = 100;
            if (value_1 != -1)
                value_3 = value_1;
            if ((uint8)wait_until_condition_true(HasOverlappedIoCompleted, pointer_1, value_3)) {
                value_2 = *pointer_1;
                goto LABEL_10;
            }
        }
        value_5 = 996;
        if (value_1 - 1 < 0xFFFFFFFE)
            value_5 = 258;
        *(uint32 *)(get_current_thread_block() + 7820) = value_5;
        return 0;
    }
LABEL_10:
    *pointer_2 = *((uint32 *)pointer_1 + 2);
    value_4 = 0;
    if (value_2) {
        if (value_2 == 3221225489LL) {
            value_4 = 38;
        } else {
            value_4 = 5;
            if (value_2 == 3221225760LL)
                value_4 = 995;
        }
    }
    value_6 = value_2 == 0;
    if (!value_2)
        value_4 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_4;
    return value_6;
}

// Tests that the overlapped status is no longer pending.
bool HasOverlappedIoCompleted(uint64 *pointer_1) {
    return *pointer_1 != 259;
}

extern _UNKNOWN inside_a6a53;

// Probably: empty routine among the overlapped file functions. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
void do_nothing_for_file_call(void) {
    continue_at(inside_a6a53);
}

// Cancels watched operations of a handle and completes them as cancelled.
int64 CancelIoEx(int64 arg_1, int64 arg_2) {
    uint8 value_1;
    int64 i;
    bool value_2;
    int value_3;
    uint64 *pointer_1;

    if (look_up_handle_object(arg_1)) {
        value_1 = 0;
        for (i = 0; i != 256; i += 16) {
            if (*(uint64 *)((char *)&windows_files_data_3bf990 + i) == arg_1) {
                pointer_1 = *(uint64 **)((char *)&windows_files_data_3bf990 + i + 8);
                if (!arg_2 || (value_2 = pointer_1 == (uint64 *)arg_2, pointer_1 = (uint64 *)arg_2, value_2)) {
                    *(uint128 *)((char *)&windows_files_data_3bf990 + i) = 0;
                    complete_overlapped_operation((char *)arg_1, pointer_1, 3221225760LL, 0);
                    value_1 = 1;
                }
            }
        }
        value_3 = 1168;
        if (value_1)
            value_3 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
        return value_1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Checks a thread handle and reports that there is nothing to cancel.
int64 CancelSynchronousIo(int64 arg_1) {
    int value_1;

    value_1 = 1168;
    if (!get_thread_from_handle(arg_1))
        value_1 = 6;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

// Probably: validates a directory watch request and waits or records it without reporting changes.
int64 watch_directory_without_changes(const char *text_1, int64 arg_1, int arg_2, int64 arg_3, int128 wide_1) {
    uint32 value_1;
    int value_2;
    int64 value_3;
    int128 a5a;

    if (*((uint64 *)&wide_1 + 1))
        **((uint32 **)&wide_1 + 1) = 0;
    value_1 = 0;
    if (get_file_handle_binding(text_1)) {
        value_2 = 87;
        if (arg_1 && arg_2) {
            if (a5a == 0) {
                value_2 = 0;
                wait_until_condition_true(report_wait_never_done, 0, 1000);
                value_1 = 1;
            } else {
                value_1 = 1;
                if ((uint64)a5a) {
                    *(uint64 *)a5a = 259;
                    AT(uint64, a5a, 8) = 0;
                    value_3 = 0;
                    while (*(uint64 *)((char *)&windows_files_data_3bf990 + value_3) &&
                           *(uint64 *)((char *)&windows_files_data_3bf990 + value_3 + 8) != (uint64)a5a) {
                        value_3 += 16;
                        if (value_3 == 256)
                            goto LABEL_16;
                    }
                    *(uint64 *)((char *)&windows_files_data_3bf990 + value_3) = text_1;
                    *(uint64 *)((char *)&windows_files_data_3bf990 + value_3 + 8) = a5a;
                }
            LABEL_16:
                value_2 = 0;
            }
        }
    } else {
        value_2 = 6;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Wait condition that always returns false.
int64 report_wait_never_done(void) {
    return 0;
}

// Probably: passes its arguments on to the directory watch routine.
int64 forward_directory_watch_request(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    return watch_directory_without_changes(*(const char **)&arg_1, *(int64 *)&arg_2, arg_3, *(int64 *)&arg_4, *(int128 *)&arg_5);
}

// Sets error not supported and returns failure.
int64 refuse_file_call_unsupported(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Clears three output values and fails with invalid handle.
int64 refuse_query_with_three_outputs(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 i;
    uint32 *pointer_1;
    uint64 buffer_1[3];

    buffer_1[0] = arg_4;
    buffer_1[1] = arg_5;
    buffer_1[2] = arg_6;
    for (i = 0; i != 3; ++i) {
        pointer_1 = (uint32 *)buffer_1[i];
        if (pointer_1)
            *pointer_1 = 0;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Sets error invalid handle and returns failure.
int64 refuse_file_call_bad_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Sets error not supported and returns failure.
int64 refuse_second_unsupported_call(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Returns a table of names used by the function lookup.
char ***get_overlapped_export_table(void) {
    return &windows_files_pointer_1ee4d0;
}

// Returns the table of exported file functions, used by the import lookup.
char ***get_file_export_table_bdaba(void) {
    return &windows_files_pointer_1f27d0;
}

// Probably: returns a pointer to extra data inside a file handle object, or null for other handles.
uint32 *get_file_handle_binding(int64 arg_1) {
    uint32 *up_handle_object;
    uint32 *up_handle_object_2;
    uint32 *result;

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    up_handle_object_2 = 0;
    if (up_handle_object && *up_handle_object == 1448083461)
        up_handle_object_2 = up_handle_object;
    result = up_handle_object_2 + 48;
    if (!up_handle_object_2)
        return 0;
    return result;
}

// Returns true for a file handle that is not a directory, else sets invalid handle.
char check_handle_is_plain_file(int64 arg_1, int64 arg_2) {
    int64 up_handle_object;

    up_handle_object = look_up_handle_object(arg_1);
    if (up_handle_object && *(uint32 *)up_handle_object == 1448083461 && !AT(uint8, up_handle_object, 128)) {
        copy_string_bounded_import();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Allocates a file handle object with its type mark and registers it.
uint64 *allocate_file_object(void) {
    uint64 malloc_2;
    uint64 *malloc_3;

    malloc_2 = malloc(208);
    if (!malloc_2)
        return 0;
    malloc_3 = (uint64 *)malloc_2;
    memset();
    *malloc_3 = 0x156500005LL;
    if (!store_object_in_free_slot(malloc_3)) {
        free();
        return 0;
    }
    return malloc_3;
}

// Unlinks a file object, frees it and deletes the file if marked delete-on-close.
int64 destroy_file_object(int64 arg_1) {
    int64 value_1, value_2, result;
    int64 *pointer_1;

    value_1 = long_3d82b8;
    if (long_3d82b8) {
        if (long_3d82b8 == arg_1) {
            pointer_1 = &long_3d82b8;
        LABEL_7:
            *pointer_1 = AT(uint64, arg_1, 184);
        } else {
            while (1) {
                value_2 = value_1;
                value_1 = AT(uint64, value_1, 184);
                if (!value_1)
                    break;
                if (value_1 == arg_1) {
                    pointer_1 = (int64 *)(value_2 + 184);
                    goto LABEL_7;
                }
            }
        }
    }
    commit_written_file(arg_1);
    result = free();
    if (AT(uint8, arg_1, 162))
        LOW8(result) = delete_virtual_file(arg_1 + 24);
    return result;
}

// Table entry that forwards CreateFileW to the common trampoline.
int64 PC_CALL CreateFileW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_file_or_console_handle)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards NtReadFile to the common trampoline.
int64 PC_CALL NtReadFile(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())read_file_native_call)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards NtWriteFile to the common trampoline.
int64 PC_CALL NtWriteFile(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())write_file_native_call)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Opens a file, console or device by wide path and returns a handle.
int64 create_file_or_console_handle(int64 malloc_2, uint32 arg_1, int64 arg_2, int64 arg_3, int arg_4, int arg_5) {
    uint8 is_device_name_2;
    char is_device_name_3, value_2;
    int64 standard_stream_handle, value_1, file_object_2, value_7;
    int host_path_attributes, value_6, value_8;
    bool file_info, value_3, value_4, value_5;
    uint64 handle;
    int128 wide_1;
    uint64 *file_object;
    uint64 *file_object_3;
    uint8 *file_object_4;
    char buffer_1[96];
    uint8 *file_object_5;

    value_8 = arg_5;
    is_device_name_2 = is_device_name((uint16 *)malloc_2);
    is_device_name_3 = is_device_name((uint16 *)malloc_2);
    if (!is_device_name_2 && !is_device_name_3 && !(uint8)is_device_name((uint16 *)malloc_2) ||
        (standard_stream_handle = create_standard_stream_handle(is_device_name_3 & (arg_1 >> 30) | is_device_name_2),
         standard_stream_handle == -1)) {
        if ((uint8)is_device_name((uint16 *)malloc_2)) {
            file_object = allocate_file_object();
            if (file_object) {
                file_object_2 = (int64)file_object;
                *((uint8 *)file_object + 132) = 1;
                *(uint32 *)(get_current_thread_block() + 7820) = 0;
                return find_handle_of_object(file_object_2);
            }
            goto LABEL_32;
        }
        value_1 = -1;
        if (!(uint8)resolve_windows_path(malloc_2, buffer_1))
            return value_1;
        host_path_attributes = get_host_path_attributes(buffer_1);
        value_2 = (host_path_attributes != -1) & ((uint8)(host_path_attributes & 0x10) >> 4);
        if (host_path_attributes == -1) {
            if (arg_4 == 5 || arg_4 == 3) {
                *(uint32 *)(get_current_thread_block() + 7820) = 2;
                return value_1;
            }
        } else {
            if (arg_4 == 1) {
                *(uint32 *)(get_current_thread_block() + 7820) = 80;
                return value_1;
            }
            if (arg_4 != 3 && value_2)
                goto LABEL_30;
        }
        file_object_3 = allocate_file_object();
        if (file_object_3) {
            file_object_3[1] = destroy_file_object;
            file_object_3[23] = long_3d82b8;
            long_3d82b8 = (int64)file_object_3;
            file_object_5 = file_object_3;
            strncpy();
            wide_1 = 0;
            value_7 = 0;
            file_info = find_file_info(buffer_1, &wide_1);
            if (host_path_attributes != -1) {
                if (arg_4 != 5 && arg_4 != 2)
                    goto LABEL_25;
                mark_file_as_written(file_object_5, (uint64)wide_1 != 0);
            }
            if (!write_virtual_file(buffer_1, &data_15b0c2, 0)) {
                handle = find_handle_of_object(file_object_5);
                release_handle_object(handle);
            LABEL_32:
                *(uint32 *)(get_current_thread_block() + 7820) = 5;
                return -1;
            }
            mark_file_as_written(file_object_5, host_path_attributes != -1 && (uint64)wide_1 != 0);
        LABEL_25:
            file_object_4 = file_object_5;
            file_object_5[128] = value_2;
            if ((host_path_attributes & 0x10) != 0) {
                value_3 = 0;
            } else {
                value_3 = 0;
                if (host_path_attributes != -1) {
                    value_3 = 0;
                    if (arg_4 != 2 && arg_4 != 5)
                        value_3 = !file_info;
                }
            }
            file_object_4[129] = (arg_1 & 0x40000006) == 4;
            value_4 = (value_8 & 0x4000000) != 0;
            value_5 = host_path_attributes == -1;
            file_object_4[130] = value_3;
            file_object_4[162] = value_4;
            value_6 = 183;
            if (value_5)
                value_6 = 0;
            if (((arg_4 - 2) & 0xFFFFFFFD) != 0)
                value_6 = 0;
            *(uint32 *)(get_current_thread_block() + 7820) = value_6;
            return find_handle_of_object(file_object_4);
        }
    LABEL_30:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return value_1;
    }
    return standard_stream_handle | -(int64)(standard_stream_handle == 0);
}

extern _UNKNOWN inside_be10c;

// Checks a path against a device name, ignoring a leading \\.\ or \\?\ prefix. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 is_device_name(uint16 *malloc_2) {
    int value_1;
    int64 result;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    if (!malloc_2)
        continue_at(inside_be10c);
    if (*malloc_2 == 92 && malloc_2[1] == 92 && ((value_1 = (uint16)malloc_2[2], value_1 == 63) || value_1 == 46))
        LOW8(result) = equals_upper_ascii_name(&malloc_2[4 * (malloc_2[3] == 92)], text_1);
    else
        LOW8(result) = equals_upper_ascii_name(malloc_2, text_1);
    return result;
}

// Flags a file object as written and updates the record for its path.
int64 mark_file_as_written(int64 file_object, uint8 arg_1) {
    int64 result;

    AT(uint8, file_object, 131) = 1;
    result = (int64)find_written_file(file_object + 24);
    if (result) {
        if (AT(uint32, result, 120) != 2)
            return set_file_attribute_value(file_object + 24, (uint32)arg_1 + 1);
    }
    return result;
}

// NtReadFile shape: calls the core read and stores the byte count.
int64 read_file_native_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint64 *pointer_1, int64 arg_5) {
    int64 result;
    uint32 a5a;
    uint64 *a6a;

    result = read_from_file_handle(arg_1, arg_5, a5a, a6a, pointer_1 + 1);
    *pointer_1 = (uint32)result;
    return result;
}

// Core read from a file or console handle, returning an NT status.
int64 read_from_file_handle(int64 arg_1, int64 arg_2, uint32 arg_3, uint64 *pointer_1, uint64 *pointer_2) {
    int value_1, value_10;
    int64 value_2, result, package_entry_size, value_11, value_13;
    char info;
    uint64 value_3, value_4, value_7, value_8, malloc_2, value_9, value_12, malloc_3;
    uint32 value_5, value_6;
    bool wait;
    uint32 *up_handle_object;
    uint32 *up_handle_object_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_13 = arg_2;
    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && (value_2 = (int64)up_handle_object, *up_handle_object == 1448083461)) {
        *pointer_2 = 0;
        result = 3221225489LL;
        if (!AT(uint8, value_2, 132)) {
            info = get_info_of_mod_read_file(value_2, &value_9, value_1);
            result = 3221225473LL;
            if (info) {
                if (!pointer_1)
                    pointer_1 = (uint64 *)(value_2 + 120);
                value_3 = *pointer_1;
                value_4 = 0;
                if (value_9 >= value_3)
                    value_4 = value_9 - value_3;
                if (value_4 >= arg_3)
                    value_4 = arg_3;
                if (!arg_3 || (result = 3221225489LL, value_9 > value_3)) {
                    value_5 = value_10;
                    if (value_10 < 0) {
                        find_written_file(value_2 + 24);
                        memcpy_import();
                        AT(uint64, value_2, 120) = value_4 + value_3;
                    LABEL_34:
                        *pointer_2 = value_4;
                        return 0;
                    }
                    value_11 = value_2;
                    ++AT(uint32, value_2, 4);
                    if (value_4 > 0xFFFF) {
                        value_6 = value_5;
                        value_7 = value_3;
                        if (get_package_entry_size(value_6, value_3, value_13, value_4) == value_4)
                            goto LABEL_33;
                    LABEL_30:
                        release_file_object(&value_11);
                        return 3221225861LL;
                    }
                    value_8 = AT(uint64, value_2, 144);
                    if (value_8 > value_3 || value_4 + value_3 > value_8 + AT(uint64, value_2, 152)) {
                        value_12 = value_3;
                        malloc_2 = malloc((int64)0x10000LL);
                        malloc_3 = malloc_2;
                        if (malloc_2)
                            package_entry_size = get_package_entry_size(value_5, value_12, malloc_2, (int64)0x10000LL);
                        else
                            package_entry_size = -1;
                        if (package_entry_size < (int64)value_4) {
                            free();
                            goto LABEL_30;
                        }
                        free();
                        AT(uint64, value_2, 136) = malloc_3;
                        value_3 = value_12;
                        AT(uint64, value_2, 144) = value_12;
                        AT(uint64, value_2, 152) = package_entry_size;
                    }
                    value_7 = value_3;
                    memcpy_import();
                LABEL_33:
                    AT(uint64, value_2, 120) = value_4 + value_7;
                    release_file_object(&value_11);
                    goto LABEL_34;
                }
            }
        }
    } else {
        *pointer_2 = 0;
        up_handle_object_2 = (uint32 *)look_up_handle_object(arg_1);
        result = 3221225480LL;
        if (up_handle_object_2) {
            if (*up_handle_object_2 == 1448083467) {
                wait = (uint8)wait_without_console_input(0xFFFFFFFF) == 0;
                result = 3221225480LL;
                if (!wait)
                    return 0;
            }
        }
    }
    return result;
}

// Gets file information for a handle, logging when a mod reads a package picture itself.
int64 get_info_of_mod_read_file(int64 arg_1, int64 arg_2, int arg_3) {
    if (AT(uint8, arg_1, 130))
        write_log_line_cc1cc("the mod reads a picture of the package by itself: %s", (const char *)(arg_1 + 24));
    if (AT(uint8, arg_1, 128) || AT(uint8, arg_1, 130))
        return 0;
    else
        return get_file_information_by_path(arg_1 + 24, arg_2);
}

// Drops one reference of a file object and frees it at zero.
int64 release_file_object(int64 *pointer_1) {
    int64 value_1, result;

    value_1 = *pointer_1;
    if ((AT(uint32, value_1, 4))-- == 1) {
        destroy_file_object(value_1);
        return free();
    }
    return result;
}

// Gets size and attributes of a path, using package sizes for flagged entries.
int64 get_file_information_by_path(int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2;
    int package_file_index;

    LOW8(value_1) = find_file_info(arg_1, arg_2);
    value_2 = value_1;
    if ((uint8)value_1) {
        package_file_index = AT(uint32, arg_2, 16);
        if (package_file_index >= 0 && (*(uint8 *)(get_package_record(package_file_index) + 32) & 4) != 0)
            *(uint64 *)arg_2 = open_pc_picture_store(AT(uint32, arg_2, 16), *(uint64 *)arg_2, read_mod_package_file);
    }
    return value_2;
}

// NtWriteFile shape: calls the core write and stores the byte count.
int64 write_file_native_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint64 *pointer_1, int64 arg_5) {
    int64 result;
    uint32 a5a;
    uint64 *a6a;

    result = write_to_file_handle(arg_1, arg_5, a5a, a6a, pointer_1 + 1);
    *pointer_1 = (uint32)result;
    return result;
}

// Core write to a file or console handle, returning an NT status.
int64 write_to_file_handle(int64 arg_1, int64 arg_2, uint32 arg_3, uint64 *pointer_1, uint64 *pointer_2) {
    int value_1;
    int64 up_handle_object_2, up_handle_object_4, value_4, value_5;
    uint32 value_2;
    uint64 value_3;
    uint32 *up_handle_object;
    uint32 *up_handle_object_3;
    uint64 buffer_1[3];
    uint64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_3 = pointer_1;
    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    up_handle_object_2 = 0;
    if (up_handle_object && *up_handle_object == 1448083461)
        up_handle_object_2 = (int64)up_handle_object;
    *pointer_2 = 0;
    if (!windows_files_byte_3d82c8) {
        windows_files_long_3d82c0 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aWriteconsolea);
        windows_files_byte_3d82c8 = 1;
    }
    if (up_handle_object_2) {
        if (AT(uint8, up_handle_object_2, 132)) {
        LABEL_8:
            *pointer_2 = arg_3;
            return 0;
        }
        value_4 = arg_2;
        up_handle_object_4 = up_handle_object_2;
        ++AT(uint32, up_handle_object_2, 4);
        value_2 = -1073741823;
        if ((uint8)get_info_of_mod_read_file(up_handle_object_2, buffer_1, value_1) && open_file_for_writing(up_handle_object_2 + 24)) {
            value_5 = up_handle_object_2 + 24;
            if (AT(uint8, up_handle_object_2, 129)) {
                value_3 = buffer_1[0];
            } else if (!pointer_3 || (value_3 = *pointer_3, HIGH32(*pointer_3))) {
                value_3 = AT(uint64, up_handle_object_2, 120);
            }
            if (arg_3 && value_3 < buffer_1[0])
                mark_file_as_written(up_handle_object_2, 1u);
            if (write_virtual_file_range(value_5, value_3, value_4, arg_3)) {
                AT(uint64, up_handle_object_2, 120) = arg_3 + value_3;
                *pointer_2 = arg_3;
                value_2 = 0;
            }
        }
        release_file_object(&up_handle_object_4);
    } else {
        up_handle_object_3 = (uint32 *)look_up_handle_object(arg_1);
        value_2 = -1073741816;
        if (up_handle_object_3 && *up_handle_object_3 == 1448083467 &&
            (uint32)windows_files_long_3d82c0(arg_1, arg_2, arg_2, arg_1, arg_3, 0))
            goto LABEL_8;
    }
    return value_2;
}

// ReadFile: reads with optional overlapped structure and sets the last error. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
int64 read_file(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1, int64 arg_4) {
    int from_file_handle, value_2;
    bool value_1;
    uint32 value_3;
    uint64 *pointer_2;
    uint64 buffer_1[4];

    pointer_2 = (uint64 *)(arg_4 + 16);
    if (!arg_4)
        pointer_2 = 0;
    from_file_handle = read_from_file_handle(arg_1, arg_2, arg_3, pointer_2, buffer_1);
    if (pointer_1)
        *pointer_1 = buffer_1[0];
    if (arg_4 && !from_file_handle) {
        complete_overlapped_operation((char *)arg_1, (uint64 *)arg_4, 0, buffer_1[0]);
    LABEL_19:
        value_2 = 0;
        value_3 = 1;
        goto LABEL_20;
    }
    if (!from_file_handle)
        goto LABEL_19;
    value_1 = arg_4 != 0 || from_file_handle != -1073741807;
    if (from_file_handle == -1073741816) {
        if (!value_1)
            goto LABEL_19;
        value_2 = 6;
    LABEL_15:
        value_3 = 0;
        goto LABEL_20;
    }
    if (from_file_handle == -1073741807) {
        if (!value_1)
            goto LABEL_19;
        value_2 = 38;
        goto LABEL_15;
    }
    value_2 = 5;
    if (from_file_handle == -1073741435)
        value_2 = 1117;
    value_3 = 0;
    if (!value_1)
        goto LABEL_19;
LABEL_20:
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_3;
}

// Maps the NT status of a file operation to a Windows error code.
int64 convert_status_to_win32_error(uint32 arg_1) {
    int64 result;

    if (arg_1 == -1073741816)
        return 6;
    result = arg_1;
    if (arg_1 == -1073741807)
        return 38;
    if (arg_1) {
        result = 5;
        if (arg_1 == -1073741435)
            return 1117;
    }
    return result;
}

// WriteFile: writes with optional overlapped structure and sets the last error.
int64 write_file(const char *text_1, int64 arg_1, int64 arg_2, uint32 *pointer_1, int64 arg_3) {
    int write_to_file_handle_2, value_1;
    uint64 *pointer_2;
    uint64 buffer_1[5];

    pointer_2 = (uint64 *)(arg_3 + 16);
    if (!arg_3)
        pointer_2 = 0;
    write_to_file_handle_2 = write_to_file_handle(text_1, arg_1, arg_2, pointer_2, buffer_1);
    if (pointer_1)
        *pointer_1 = buffer_1[0];
    if (arg_3 && !write_to_file_handle_2)
        complete_overlapped_operation((char *)text_1, (uint64 *)arg_3, 0, buffer_1[0]);
    value_1 = (write_to_file_handle_2 == -1073741816) + 5;
    if (!write_to_file_handle_2)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return write_to_file_handle_2 == 0;
}

// Moves the file position from start, current or end.
int64 set_file_pointer_ex(int64 arg_1, int64 arg_2, int64 *pointer_1, int arg_3) {
    int64 up_handle_object, value_1, value_2, result, value_3;
    uint64 buffer_1[7];

    up_handle_object = look_up_handle_object(arg_1);
    if (!up_handle_object || (value_1 = up_handle_object, *(uint32 *)up_handle_object != 1448083461)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    if (arg_3) {
        if (arg_3 == 1) {
            value_2 = AT(uint64, up_handle_object, 120);
        } else if (AT(uint8, up_handle_object, 128) || !(uint8)get_file_information_by_path(up_handle_object + 24, buffer_1)) {
            value_2 = AT(uint8, value_1, 130);
        } else {
            value_2 = buffer_1[0];
        }
    } else {
        value_2 = 0;
    }
    value_3 = arg_2 + value_2;
    if (value_3 < 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    AT(uint64, value_1, 120) = value_3;
    result = 1;
    if (pointer_1)
        *pointer_1 = value_3;
    return result;
}

// SetFilePointer with the position split into low and high halves. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 set_file_pointer(int64 arg_1, int arg_2, uint32 *pointer_1, int64 arg_3) {
    int64 buffer_1[2];

    if (pointer_1) {
        if ((uint32)set_file_pointer_ex(arg_1, ((uint64)(uint32)*pointer_1 << 32) | (uint32)arg_2, buffer_1, arg_3)) {
            *pointer_1 = HIGH32(buffer_1[0]);
        LABEL_5:
            *(uint32 *)(get_current_thread_block() + 7820) = 0;
            return LOW32(buffer_1[0]);
        }
    } else if ((uint32)set_file_pointer_ex(arg_1, arg_2, buffer_1, arg_3)) {
        goto LABEL_5;
    }
    return 0xFFFFFFFFLL;
}

// Returns the 64-bit size of an open file.
int64 get_file_size_ex(int64 arg_1, uint64 *pointer_1) {
    int64 up_handle_object, up_handle_object_2, value_3;
    int value_1;
    uint32 value_2;
    uint64 buffer_1[7];

    up_handle_object = look_up_handle_object(arg_1);
    value_1 = 6;
    value_2 = 0;
    if (up_handle_object) {
        up_handle_object_2 = up_handle_object;
        if (*(uint32 *)up_handle_object == 1448083461) {
            if (AT(uint8, up_handle_object, 128) || !(uint8)get_file_information_by_path(up_handle_object + 24, buffer_1))
                value_3 = AT(uint8, up_handle_object_2, 130);
            else
                value_3 = buffer_1[0];
            *pointer_1 = value_3;
            value_1 = 0;
            value_2 = 1;
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Returns a file's size as low and high 32-bit halves. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 get_file_size(int64 arg_1, uint32 *pointer_1) {
    int64 result, value_1;

    if (!(uint32)get_file_size_ex(arg_1, &value_1))
        return 0xFFFFFFFFLL;
    result = value_1;
    if (pointer_1)
        *pointer_1 = HIGH32(value_1);
    return result;
}

// Fills creation, access and write times of an open file.
int64 get_file_time(const char *text_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 i, value_1, value_2;
    uint32 *up_handle_object;
    uint32 *pointer_1;
    int64 *pointer_2;
    uint8 buffer_1[8];
    uint64 buffer_2[8];

    up_handle_object = (uint32 *)look_up_handle_object(text_1);
    if (up_handle_object && (pointer_1 = up_handle_object, *up_handle_object == 1448083461)) {
        buffer_2[0] = arg_1;
        buffer_2[1] = arg_2;
        buffer_2[2] = arg_3;
        for (i = 0; i != 3; ++i) {
            pointer_2 = (int64 *)buffer_2[i];
            if (pointer_2) {
                if (*((uint8 *)pointer_1 + 128) || !find_file_info((int64)(pointer_1 + 6), buffer_1) || (value_1 = value_2) == 0)
                    value_1 = 134100000000000000LL;
                *pointer_2 = value_1;
            }
        }
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Checks a file handle and flushes its pending writes.
int64 flush_file_buffers(int64 arg_1) {
    uint32 *up_handle_object;

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && *up_handle_object == 1448083461)
        commit_written_file(up_handle_object);
    return 1;
}

// Clears the written flag and syncs the path when no other handle still writes it.
int64 commit_written_file(int64 arg_1) {
    int64 value_1, result;

    if (AT(uint8, arg_1, 131)) {
        AT(uint8, arg_1, 131) = 0;
        value_1 = long_3d82b8;
        if (long_3d82b8) {
            while (1) {
                if (AT(uint8, value_1, 131)) {
                    result = strcmp();
                    if (!(uint32)result)
                        break;
                }
                value_1 = AT(uint64, value_1, 184);
                if (!value_1)
                    return set_file_attribute_value(arg_1 + 24, 0);
            }
        } else {
            return set_file_attribute_value(arg_1 + 24, 0);
        }
    }
    return result;
}

// Locks part of a file, waiting or failing on conflict.
int64 lock_file_region(int64 arg_1, char arg_2, int64 arg_3, uint32 arg_4, uint32 arg_5, int64 arg_6) {
    int64 value_1, up_handle_object_2, value_3, value_4, value_7, value_8, up_handle_object_3, value_13, value_14;
    int value_2, value_10, value_11;
    bool value_5, value_6, value_12;
    uint32 value_9;
    int *up_handle_object;
    int64 buffer_1[6];

    value_1 = arg_5;
    up_handle_object = (int *)look_up_handle_object(arg_1);
    if (up_handle_object) {
        up_handle_object_2 = (int64)up_handle_object;
        value_2 = *up_handle_object;
        if (arg_6 && value_2 == 1448083461) {
            value_3 = AT(uint64, arg_6, 16);
            value_4 = (value_1 << 32) | arg_4;
            up_handle_object_3 = up_handle_object_2;
            value_5 = (arg_2 & 2) != 0;
            value_12 = value_5;
            value_13 = value_3;
            value_6 = __CFADD__(value_3, value_4);
            value_7 = value_3 + value_4;
            value_8 = -1;
            if (!value_6)
                value_8 = value_7;
            value_14 = value_8;
            buffer_1[0] = up_handle_object_2;
            ++AT(uint32, up_handle_object_2, 4);
            if (!check_no_conflicting_lock(&up_handle_object_3)) {
                value_9 = 0;
                value_10 = 33;
                if ((arg_2 & 1) != 0 || !(uint8)wait_until_condition_true(check_no_conflicting_lock, &up_handle_object_3, 0xFFFFFFFFLL))
                    goto LABEL_15;
                value_5 = value_12;
                value_3 = value_13;
                value_8 = value_14;
            }
            AT(uint8, up_handle_object_2, 160) = 1;
            AT(uint8, up_handle_object_2, 161) = value_5;
            AT(uint64, up_handle_object_2, 168) = value_3;
            AT(uint64, up_handle_object_2, 176) = value_8;
            value_9 = 1;
            value_10 = 0;
        LABEL_15:
            *(uint32 *)(get_current_thread_block() + 7820) = value_10;
            release_file_object(buffer_1);
            return value_9;
        }
        value_11 = 6;
        if (value_2 == 1448083461)
            value_11 = 87;
    } else {
        value_11 = 6;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_11;
    return 0;
}

// Looks through open files for a lock that collides with the requested one.
char check_no_conflicting_lock(int64 *pointer_1) {
    int64 value_1, value_2;
    char result, value_3;
    uint64 value_4, value_5;

    value_1 = long_3d82b8;
    result = 1;
    if (long_3d82b8) {
        value_2 = *pointer_1;
        value_3 = *((uint8 *)pointer_1 + 8);
        value_4 = pointer_1[2];
        value_5 = pointer_1[3];
        while (value_1 == value_2 || !AT(uint8, value_1, 160) || !value_3 && !AT(uint8, value_1, 161) ||
               AT(uint64, value_1, 176) <= value_4 || AT(uint64, value_1, 168) >= value_5 || (uint32)strcmp()) {
            value_1 = AT(uint64, value_1, 184);
            if (!value_1)
                return 1;
        }
        return 0;
    }
    return result;
}

// Releases a handle's file lock, failing if it had none.
int64 unlock_file_region(int64 arg_1) {
    int64 up_handle_object;
    uint32 value_1;
    int value_2;

    up_handle_object = look_up_handle_object(arg_1);
    if (up_handle_object && *(uint32 *)up_handle_object == 1448083461) {
        value_1 = AT(uint8, up_handle_object, 160);
        AT(uint8, up_handle_object, 160) = 0;
        value_2 = 158;
        if (value_1)
            value_2 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return value_1;
}

// Sets the write time of an open file.
int64 set_file_time(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    int64 up_handle_object;
    uint32 value_1;
    int value_2;
    bool set_virtual_file_time_2;

    up_handle_object = look_up_handle_object(arg_1);
    value_1 = 0;
    value_2 = 6;
    if (up_handle_object) {
        if (*(uint32 *)up_handle_object == 1448083461) {
            value_1 = 1;
            value_2 = 0;
            if (pointer_1) {
                if (!AT(uint8, up_handle_object, 132)) {
                    set_virtual_file_time_2 = set_virtual_file_time(up_handle_object + 24, *pointer_1);
                    value_1 = set_virtual_file_time_2;
                    value_2 = 5 * !set_virtual_file_time_2;
                }
            }
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Returns disk or character type for a handle.
int64 get_file_type(int64 arg_1, int64 arg_2) {
    uint32 *up_handle_object;
    uint32 *pointer_1;
    uint32 *up_handle_object_2;

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && (pointer_1 = up_handle_object, *up_handle_object == 1448083461)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 0;
        return 2 - (uint32)(*((uint8 *)pointer_1 + 132) == 0);
    } else {
        up_handle_object_2 = (uint32 *)look_up_handle_object(arg_1);
        if (up_handle_object_2 && *up_handle_object_2 == 1448083467) {
            *(uint32 *)(get_current_thread_block() + 7820) = 0;
            return 2;
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 6;
            return 0;
        }
    }
}

// Fills attributes, times, size and link count of an open file.
int64 get_file_information_by_handle(int64 arg_1, int64 arg_2) {
    int64 up_handle_object, value_1, value_2, result, value_3, value_5, value_6;
    int value_4;

    up_handle_object = look_up_handle_object(arg_1);
    if (up_handle_object && (value_1 = up_handle_object, *(uint32 *)up_handle_object == 1448083461)) {
        if (AT(uint8, up_handle_object, 128) || !(uint8)get_file_information_by_path(up_handle_object + 24, &value_5))
            value_2 = AT(uint8, value_1, 130);
        else
            value_2 = value_5;
        if (AT(uint8, value_1, 128) || !find_file_info(value_1 + 24, &value_5) || (value_3 = value_6) == 0)
            value_3 = 134100000000000000LL;
        value_4 = 16;
        if (!AT(uint8, value_1, 128))
            value_4 = 128;
        *(uint32 *)arg_2 = value_4;
        AT(uint64, arg_2, 4) = value_3;
        AT(uint64, arg_2, 12) = value_3;
        AT(uint64, arg_2, 20) = value_3;
        result = 1;
        AT(uint32, arg_2, 28) = 1;
        AT(uint32, arg_2, 32) = HIGH32(value_2);
        AT(uint32, arg_2, 36) = value_2;
        AT(uint64, arg_2, 40) = 1;
        AT(uint32, arg_2, 48) = 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return result;
}

// Returns one of several file information classes for a handle.
int64 get_file_information_by_handle_ex(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 up_handle_object, value_1, value_4, value_5, value_6, value_8, value_9;
    char value_2;
    uint32 value_3;
    uint64 value_7;

    up_handle_object = look_up_handle_object(arg_1);
    if (!up_handle_object || (value_1 = up_handle_object, *(uint32 *)up_handle_object != 1448083461)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    value_2 = AT(uint8, up_handle_object, 128);
    value_3 = 16;
    if (!value_2)
        value_3 = 128;
    if (!(uint32)arg_2 && arg_4 >= 0x28) {
        if (value_2 || !find_file_info(value_1 + 24, &value_8) || (value_4 = value_9) == 0)
            value_4 = 134100000000000000LL;
        *(uint64 *)arg_3 = value_4;
        AT(uint64, arg_3, 8) = value_4;
        AT(uint64, arg_3, 16) = value_4;
        AT(uint64, arg_3, 24) = value_4;
        AT(uint64, arg_3, 32) = value_3;
        return 1;
    }
    if ((uint32)arg_2 == 1 && arg_4 >= 0x18) {
        if (value_2 || !(uint8)get_file_information_by_path(value_1 + 24, &value_8))
            value_5 = AT(uint8, value_1, 130);
        else
            value_5 = value_8;
        if (AT(uint8, value_1, 128) || !(uint8)get_file_information_by_path(value_1 + 24, &value_8))
            value_6 = AT(uint8, value_1, 130);
        else
            value_6 = value_8;
        value_7 = ((uint64)AT(uint8, value_1, 128) << 40) | 1;
        *(uint64 *)arg_3 = value_5;
        AT(uint64, arg_3, 8) = value_6;
        AT(uint64, arg_3, 16) = value_7;
        return 1;
    }
    if ((uint32)arg_2 != 9 || arg_4 < 8) {
        *(uint32 *)(get_current_thread_block() + 7820) = 50;
        return 0;
    }
    *(uint32 *)arg_3 = value_3;
    AT(uint32, arg_3, 4) = 0;
    return 1;
}

// Applies basic info, rename, delete-on-close or end-of-file to a handle.
int64 set_file_information_by_handle(int64 arg_1, int64 arg_2, int128 *pointer_1) {
    int64 up_handle_object, value_1, value_2, value_4;
    uint64 value_3, value_5, value_6;
    uint8 delete_virtual_file_2, delete_virtual_file_3;
    int128 wide_1, malloc_2;
    int128 buffer_1[32];
    char buffer_2[144];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    up_handle_object = look_up_handle_object(arg_1);
    if (!up_handle_object || (value_2 = up_handle_object, *(uint32 *)up_handle_object != 1448083461)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        goto LABEL_10;
    }
    if ((int)arg_2 <= 3) {
        if (!(uint32)arg_2) {
            wide_1 = *pointer_1;
            buffer_1[0] = pointer_1[1];
            malloc_2 = wide_1;
            if (*(int64 *)&buffer_1[0] <= 0)
                LOW32(value_4) = 1;
            else
                return (uint32)set_file_time(arg_1, arg_2, value_1, buffer_1) != 0;
            return (uint32)value_4;
        }
        if ((uint32)arg_2 == 3)
            goto LABEL_7;
    } else {
        if ((uint32)arg_2 == 4 || (uint32)arg_2 == 21) {
            delete_virtual_file_2 = delete_virtual_file(up_handle_object + 24);
            goto LABEL_17;
        }
        if ((uint32)arg_2 == 22) {
        LABEL_7:
            value_3 = *((uint32 *)pointer_1 + 4);
            LOW32(value_4) = 0;
            memset();
            if (value_3 >= 0x208) {
                *(uint32 *)(get_current_thread_block() + 7820) = 87;
            LABEL_10:
                LOW32(value_4) = 0;
                return (uint32)value_4;
            }
            memcpy_import();
            if (!(uint8)resolve_windows_path(&malloc_2, buffer_2))
                return (uint32)value_4;
            delete_virtual_file_2 = rename_virtual_file(value_2 + 24, buffer_2);
        LABEL_17:
            delete_virtual_file_3 = delete_virtual_file_2;
            *(uint32 *)(get_current_thread_block() + 7820) = 2 * (delete_virtual_file_2 ^ 1);
            LOW32(value_4) = delete_virtual_file_3;
            return (uint32)value_4;
        }
    }
    if ((uint32)(arg_2 - 7) <= 0xFFFFFFFD) {
        *(uint32 *)(get_current_thread_block() + 7820) = 50;
        goto LABEL_10;
    }
    value_5 = *(uint64 *)pointer_1;
    if ((uint32)arg_2 != 5 || (AT(uint8, up_handle_object, 128) || !(uint8)get_file_information_by_path(up_handle_object + 24, &malloc_2)
                                   ? (value_6 = AT(uint8, value_2, 130))
                                   : (value_6 = malloc_2),
                               LOW32(value_4) = 1, value_5 < value_6)) {
        LOW32(value_4) = set_file_length(value_2, value_5);
    }
    return (uint32)value_4;
}

// Truncates or extends an open file to a given size.
int64 set_file_length(int64 file_object, uint64 arg_1) {
    uint64 value_1;
    bool resize_virtual_file_2;
    uint64 buffer_1[3];
    int64 buffer_2[3];

    buffer_2[0] = file_object;
    ++AT(uint32, file_object, 4);
    if (AT(uint8, file_object, 128) || !(uint8)get_file_information_by_path(file_object + 24, buffer_1))
        value_1 = AT(uint8, file_object, 130);
    else
        value_1 = buffer_1[0];
    if (value_1 > arg_1)
        mark_file_as_written(file_object, 1u);
    resize_virtual_file_2 = resize_virtual_file(file_object + 24, arg_1);
    *(uint32 *)(get_current_thread_block() + 7820) = 5 * !resize_virtual_file_2;
    release_file_object(buffer_2);
    return resize_virtual_file_2;
}

// Cuts the file at the current position.
int64 set_end_of_file(int64 arg_1) {
    int64 up_handle_object;

    up_handle_object = look_up_handle_object(arg_1);
    if (up_handle_object && *(uint32 *)up_handle_object == 1448083461)
        return set_file_length(up_handle_object, AT(uint64, up_handle_object, 120));
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Builds the Windows-style full path of an open file under C:\GoodLoader.
int64 get_final_path_by_handle(int64 arg_1, int64 arg_2, uint32 arg_3, char arg_4) {
    uint32 value_1;
    int64 i, value_3, value_5;
    int value_2;
    int16 value_4;
    uint32 *up_handle_object;
    uint8 *j;
    uint64 buffer_1[8];

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && *up_handle_object == 1448083461) {
        if ((arg_4 & 7) == 0) {
            buffer_1[0] = windows_files_text_1bc004;
            buffer_1[1] = aCGoodloader_4;
            buffer_1[2] = up_handle_object + 6;
            value_1 = 1;
            for (i = 0; i != 24; i += 8)
                value_1 += strlen();
            value_2 = 122;
            if (!arg_2 || value_1 > arg_3) {
            LABEL_20:
                *(uint32 *)(get_current_thread_block() + 7820) = value_2;
                return value_1;
            }
            value_3 = 0;
            value_1 = 0;
        LABEL_13:
            for (j = (uint8 *)buffer_1[value_3];; ++j) {
                value_4 = 92;
                if (*j != 47) {
                    if (!*j) {
                        if (++value_3 == 3) {
                            *(uint16 *)(arg_2 + 2LL * value_1) = 0;
                            value_2 = 0;
                            goto LABEL_20;
                        }
                        goto LABEL_13;
                    }
                    value_4 = (uint8)*j;
                }
                value_5 = value_1++;
                *(uint16 *)(arg_2 + 2 * value_5) = value_4;
            }
        }
        *(uint32 *)(get_current_thread_block() + 7820) = 3;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
    }
    return 0;
}

// Returns an event handle for watching an existing directory.
int64 find_first_change_notification(uint8 *malloc_2) {
    char buffer_1[112];

    if (!windows_files_byte_3d9d28) {
        windows_files_long_3d9d20 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aCreateeventw);
        windows_files_byte_3d9d28 = 1;
    }
    if ((uint8)resolve_windows_path(malloc_2, buffer_1) && (get_host_path_attributes(buffer_1) & 0x10) != 0 &&
        (uint32)get_host_path_attributes(buffer_1) != -1)
        return windows_files_long_3d9d20(buffer_1, buffer_1, 1, 0, 0, 0);
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return -1;
}

// Succeeds if the watch handle is valid.
int64 find_next_change_notification(int64 arg_1) {
    int64 up_handle_object;
    int64 value_1;
    int value_2;

    up_handle_object = look_up_handle_object(arg_1);
    value_1 = up_handle_object != 0;
    value_2 = 6;
    if (up_handle_object)
        value_2 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// Closes a watch handle.
int64 find_close_change_notification(int64 handle) {
    uint8 release_handle_object_2;
    int value_1;

    release_handle_object_2 = release_handle_object(handle);
    value_1 = 6;
    if (release_handle_object_2)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return release_handle_object_2;
}

// Probably: returns 4, the bit mask of drive C.
int64 get_logical_drives(void) {
    return 4;
}

// Returns C: with backslash as the only drive string.
int64 get_logical_drive_strings(uint32 arg_1, int64 arg_2) {
    int64 result;

    result = 5;
    if (arg_1 >= 5) {
        if (arg_2) {
            *(uint64 *)arg_2 = 0x5C003A0043LL;
            AT(uint16, arg_2, 8) = 0;
            return 4;
        }
    }
    return result;
}

// Reports drive C as fixed and others as having no root.
int64 get_drive_type(uint16 *pointer_1) {
    int64 result;

    if (!pointer_1)
        return 3;
    result = 1;
    if ((*pointer_1 & 0xFFDF) == 0x43)
        return 2 * (uint32)(pointer_1[1] == 58) + 1;
    return result;
}

// Reports fixed free and total disk sizes.
int64 get_disk_free_space_ex(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    if (pointer_1)
        *pointer_1 = 0x1000000000LL;
    if (pointer_2)
        *pointer_2 = 0x8000000000LL;
    if (pointer_3)
        *pointer_3 = 0x1000000000LL;
    return 1;
}

// Reports fixed cluster and sector counts.
int64 get_disk_free_space(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, uint32 *pointer_4) {
    if (pointer_1)
        *pointer_1 = 8;
    if (pointer_2)
        *pointer_2 = 512;
    if (pointer_3)
        *pointer_3 = 0x1000000;
    if (pointer_4)
        *pointer_4 = 0x8000000;
    return 1;
}

// Returns the device path of drive C.
int64 query_dos_device(uint64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_4, value_5, value_6, value_7, value_8, value_9;
    uint16 value_2;
    uint32 value_3;
    uint16 *pointer_1;
    int16 *pointer_2;

    value_1 = 2;
    if (arg_1) {
        value_2 = *(uint16 *)arg_1;
        value_3 = 0;
        if (*(uint16 *)arg_1) {
            pointer_1 = (uint16 *)(arg_1 + 2);
            pointer_2 = aC_0;
            while (1) {
                value_4 = value_2 + 32;
                if ((uint16)(value_2 - 65) >= 0x1Au)
                    value_4 = value_2;
                value_5 = (uint16)*pointer_2;
                value_6 = value_5 + 32;
                if ((uint16)(value_5 - 65) >= 0x1Au)
                    value_6 = (uint16)*pointer_2;
                if (value_4 != value_6)
                    break;
                ++pointer_2;
                value_2 = *pointer_1++;
                if (!value_2)
                    goto LABEL_13;
            }
        } else {
            pointer_2 = aC_0;
        LABEL_13:
            value_2 = 0;
        }
        value_7 = value_2 + 32;
        if ((uint16)(value_2 - 65) >= 0x1Au)
            value_7 = value_2;
        value_8 = (uint16)*pointer_2;
        value_9 = value_8 + 32;
        if ((uint16)(value_8 - 65) >= 0x1Au)
            value_9 = value_8;
        if (value_7 == value_9) {
            value_1 = 122;
            if ((uint32)arg_3 >= 0x19) {
                AT(uint128, arg_2, 32) = windows_files_block_1bc450;
                AT(uint128, arg_2, 16) = windows_files_block_1bc440;
                *(uint128 *)arg_2 = windows_files_block_1bc430;
                AT(uint16, arg_2, 48) = 0;
                value_3 = 25;
                value_1 = 0;
            }
        }
    } else {
        value_3 = 0;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_3;
}

// Turns a wide Windows path under C:\GoodLoader into the real console path.
int64 translate_windows_path(int64 malloc_2, int64 arg_1, uint64 arg_2) {
    int64 strlen_2, strchr_2, strchr_3, value_2, savedregs;
    char value_1;
    int128 wide_1;
    uint64 value_3;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint32 buffer_1[132];
    uint8 *pointer_7;

    if (!malloc_2)
        goto LABEL_43;
    wide_1 = 0;
    LOW32(strlen_2) = 0;
    pointer_1 = buffer_1;
    if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) > 0) {
        while (1) {
            if (*pointer_1 == 47) {
                *pointer_1 = 92;
            } else if (!*pointer_1) {
                strlen_2 = (buffer_1[0] == 1547656284 || buffer_1[0] == 1547648860) | (uint8)(buffer_1[0] == 1546542172);
                pointer_2 = (char *)&savedregs + 4 * strlen_2 - 592;
                if (!(uint32)strcasecmp()) {
                    value_3 = arg_2;
                    pointer_2 = (char *)&savedregs + 4 * strlen_2 - 578;
                    value_1 = *pointer_2;
                    goto LABEL_15;
                }
                if ((uint32)strcasecmp() || BYTE1(buffer_1[strlen_2 + 3])) {
                    if (strchr())
                        goto LABEL_43;
                    value_3 = arg_2;
                    value_1 = *pointer_2;
                    if (*pointer_2 == 92)
                        goto LABEL_43;
                LABEL_15:
                    if (value_1) {
                        value_2 = arg_1;
                        pointer_3 = pointer_2;
                        pointer_7 = pointer_2;
                        pointer_4 = pointer_2;
                        while (1) {
                            strchr_2 = strchr();
                            strchr_3 = strchr_2;
                            if (strchr_2)
                                strlen_2 = strchr_2 - (uint64)pointer_4;
                            else
                                strlen_2 = strlen();
                            if (!strlen_2)
                                goto LABEL_32;
                            if (strlen_2 == 1) {
                                if (value_1 == 46)
                                    goto LABEL_32;
                            } else if (strlen_2 == 2 && value_1 == 46 && pointer_4[1] == 46) {
                                if (pointer_3 == pointer_7)
                                    goto LABEL_43;
                                pointer_5 = pointer_3 - 1;
                                do {
                                    pointer_3 = pointer_5;
                                    if (pointer_5 <= pointer_7)
                                        break;
                                    --pointer_5;
                                } while (*(pointer_3 - 1) != 92);
                                goto LABEL_32;
                            }
                            memmove();
                            pointer_3 += strlen_2 + 1;
                            *(pointer_3 - 1) = 92;
                        LABEL_32:
                            if (strchr_3) {
                                pointer_4 = (uint8 *)(strchr_3 + 1);
                                value_1 = AT(uint8, strchr_3, 1);
                                if (value_1)
                                    continue;
                            }
                            *pointer_3 = 0;
                            if (pointer_3 > pointer_7) {
                                pointer_6 = pointer_3 - 1;
                                goto LABEL_37;
                            }
                            arg_2 = value_3;
                        LABEL_41:
                            if (strlen() < arg_2) {
                                copy_string_bounded_import();
                                LOW8(strlen_2) = 1;
                                return (uint32)strlen_2;
                            }
                        LABEL_43:
                            LOW32(strlen_2) = 0;
                            return (uint32)strlen_2;
                        }
                    }
                    pointer_6 = pointer_2;
                LABEL_37:
                    arg_2 = value_3;
                } else {
                    pointer_6 = (char *)&savedregs + 4 * strlen_2 - 579;
                }
                *pointer_6 = 0;
                goto LABEL_41;
            }
            ++pointer_1;
        }
    }
    return (uint32)strlen_2;
}

// Returns Windows file attributes for a translated path.
int64 get_host_path_attributes(int64 arg_1) {
    uint32 value_1;
    uint8 buffer_1[40];

    value_1 = 128;
    if (!find_file_info(arg_1, buffer_1) && !has_named_picture(arg_1))
        return ((uint8)does_folder_exist((uint8 *)arg_1) - 1) | 0x10u;
    return value_1;
}

// Translates a Windows path and normalizes its case and separators.
int64 resolve_windows_path(int64 malloc_2, char *text_1) {
    uint32 translate_windows_path_2;
    char value_1, value_3, value_5;
    uint8 value_2;
    bool value_4;
    char *text_2;

    translate_windows_path_2 = translate_windows_path(malloc_2, text_1, 0x60u);
    if ((uint8)translate_windows_path_2) {
        value_1 = *text_1;
        if (*text_1) {
            text_2 = text_1 + 1;
            do {
                value_2 = value_1 - 65;
                value_3 = value_1 | 0x20;
                if (value_1 == 92)
                    value_1 = 47;
                value_4 = value_2 < 0x1Au;
                value_5 = value_3;
                if (!value_4)
                    value_5 = value_1;
                *(text_2 - 1) = value_5;
                value_1 = *text_2++;
            } while (value_1);
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 3;
    }
    return translate_windows_path_2;
}

// Returns the table of exported file and folder functions.
char ***get_directory_export_table(void) {
    return &windows_files_pointer_1f5e78;
}

// Returns the attributes of a file or -1.
int64 get_file_attributes(int64 malloc_2) {
    uint32 host_path_attributes;
    char buffer_1[112];

    host_path_attributes = -1;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        host_path_attributes = get_host_path_attributes(buffer_1);
        *(uint32 *)(get_current_thread_block() + 7820) = 2 * (host_path_attributes == -1);
    }
    return host_path_attributes;
}

// Fills attributes, times and size of a path.
int64 get_file_attributes_ex(int64 malloc_2, int64 arg_1, int64 arg_2) {
    int file_attributes, file_attributes_2;
    int128 wide_1, wide_2;
    int64 value_1, value_2, value_3;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    char buffer_1[96];

    file_attributes = get_file_attributes(malloc_2);
    if (file_attributes == -1)
        return 0;
    file_attributes_2 = file_attributes;
    wide_2 = 0;
    value_3 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        find_file_info(buffer_1, &wide_2);
        wide_1 = wide_2;
    } else {
        wide_1 = 0u;
    }
    *(uint32 *)arg_2 = file_attributes_2;
    AT(uint128, arg_2, 4) = 0;
    AT(uint64, arg_2, 20) = 0;
    AT(uint64, arg_2, 28) = __ROR8__(wide_1, 32);
    value_1 = 134100000000000000LL;
    if (*((uint64 *)&wide_1 + 1))
        value_1 = *((uint64 *)&wide_1 + 1);
    si128 = mm_load_si128((const Vec128 *)&block_16b670);
    value_2 = 2;
    vector_1 = mm_load_si128((const Vec128 *)&block_16c1e0);
    vector_2 = mm_load_si128((const Vec128 *)&windows_files_block_16c100);
    vector_3 = mm_shuffle_epi32(vector_2, 245);
    vector_4 = mm_load_si128((const Vec128 *)&block_16b5c0);
    do {
        vector_5 = mm_xor_si128(si128, vector_1);
        vector_6 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_5, 245), vector_3), mm_cmpgt_epi32(vector_2, vector_5));
        if ((mm_cvtsi128_si32(vector_6) & 1) != 0)
            *(uint32 *)(arg_2 + 4 * value_2 - 4) = value_1;
        if ((mm_extract_epi8(vector_6, 8) & 1) != 0)
            *(uint32 *)(arg_2 + 4 * value_2) = HIGH32(value_1);
        si128 = mm_add_epi64(si128, vector_4);
        value_2 += 2;
    } while (value_2 != 8);
    return 1;
}

// Creates a folder, failing if it already exists.
int64 create_directory(int64 malloc_2) {
    uint32 value_1;
    char buffer_1[112];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        if ((uint32)get_host_path_attributes(buffer_1) == -1) {
            LOW8(value_1) = create_virtual_folder(buffer_1);
            *(uint32 *)(get_current_thread_block() + 7820) = 5 * ((uint8)value_1 ^ 1);
            return (uint8)value_1;
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 183;
        }
    }
    return value_1;
}

// Deletes a file, refusing folders.
int64 delete_file(int64 malloc_2) {
    uint32 value_1;
    int host_path_attributes;
    char buffer_1[112];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        host_path_attributes = get_host_path_attributes(buffer_1);
        if (host_path_attributes == -1 || (host_path_attributes & 0x10) == 0) {
            LOW8(value_1) = delete_virtual_file(buffer_1);
            *(uint32 *)(get_current_thread_block() + 7820) = 2 * ((uint8)value_1 ^ 1);
            return (uint8)value_1;
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
        }
    }
    return value_1;
}

// Renames a file or folder.
int64 move_file(int64 malloc_2, int64 malloc_3) {
    uint32 value_1;
    char buffer_1[96];
    char buffer_2[112];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1) && (uint8)resolve_windows_path(malloc_3, buffer_2)) {
        LOW8(value_1) = rename_virtual_file(buffer_1, buffer_2);
        *(uint32 *)(get_current_thread_block() + 7820) = 2 * ((uint8)value_1 ^ 1);
        return (uint8)value_1;
    }
    return value_1;
}

// Passes its arguments on to the rename routine.
int64 move_file_thunk(int64 arg_1, int64 arg_2) {
    return move_file(arg_1, arg_2);
}

// Copies a file, optionally refusing to overwrite.
int64 copy_file(int64 malloc_2, int64 malloc_3, int arg_1) {
    uint32 value_1;
    int64 whole_file;
    uint8 write_virtual_file_2;
    int value_2;
    char buffer_1[96];
    char buffer_2[104];
    uint8 buffer_3[24];
    uint64 buffer_4[4];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1) && (uint8)resolve_windows_path(malloc_3, buffer_2)) {
        if (find_file_info(buffer_1, buffer_3)) {
            if (arg_1 && find_file_info(buffer_2, buffer_3)) {
                *(uint32 *)(get_current_thread_block() + 7820) = 80;
            } else {
                buffer_4[0] = 0;
                whole_file = load_whole_file(buffer_1, buffer_4);
                if (whole_file) {
                    write_virtual_file_2 = write_virtual_file(buffer_2, whole_file, buffer_4[0]);
                    free();
                    value_1 = write_virtual_file_2;
                    value_2 = 5 * (write_virtual_file_2 ^ 1);
                } else {
                    value_2 = 5;
                    value_1 = 0;
                }
                *(uint32 *)(get_current_thread_block() + 7820) = value_2;
            }
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 2;
        }
    }
    return value_1;
}

// CopyFileEx: honors the cancel flag and fail-if-exists flag.
int64 copy_file_ex(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 *pointer_1, int64 arg_5) {
    if (pointer_1 && *pointer_1)
        return fail_copy_aborted();
    else
        return copy_file(arg_1, arg_2, arg_5 & 1);
}

// Sets request aborted and returns false.
int64 fail_copy_aborted(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 1235;
    return 0;
}

// CopyFile2 shape: copies and returns a result code.
int64 copy_file_with_parameters(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    if (arg_3)
        value_2 = AT(uint32, arg_3, 4) & 1;
    if (!(uint32)copy_file(arg_1, arg_2, value_2))
        return *(uint32 *)(get_current_thread_block() + 7820) | 0x80070000;
    return value_1;
}

// Creates a folder, ignoring the template argument.
int64 create_directory_ex(int64 arg_1, int64 arg_2) {
    return create_directory(arg_2);
}

// Builds a temporary file name and creates the file if it is new.
int64 get_temp_file_name(int16 *pointer_1, uint8 *pointer_2, int16 *pointer_3, int16 *malloc_2) {
    int value_1, value_8, text_length_import;
    int16 value_2, value_6;
    uint64 value_3, value_4, value_5, value_7;
    uint32 value_9, value_12;
    uint16 mod_tick_count;
    int64 value_10, value_11;
    int16 *pointer_4;
    char buffer_1[116];

    value_1 = (int)pointer_3;
    value_2 = *pointer_1;
    if (*pointer_1) {
        value_3 = 0;
        do {
            malloc_2[value_3] = value_2;
            value_4 = value_3 + 1;
            if (value_3 > 0xF4)
                break;
            value_2 = pointer_1[++value_3];
        } while (value_2);
        if (malloc_2[value_4 - 1] != 92)
            malloc_2[value_4++] = 92;
    } else {
        value_4 = 0;
    }
    if (pointer_2) {
        value_5 = 0;
        while (1) {
            value_6 = *(uint16 *)&pointer_2[2 * value_5];
            if (!value_6)
                break;
            malloc_2[value_4 + value_5] = value_6;
            value_7 = value_5 + 1;
            if (value_5++ >= 2) {
                value_4 += value_7;
                goto LABEL_14;
            }
        }
        value_4 += value_5;
    }
LABEL_14:
    value_12 = (uint16)value_1;
    pointer_4 = &malloc_2[value_4];
    value_8 = 0;
    while (1) {
        value_9 = value_12;
        if (!value_1) {
            if (windows_files_int_3e1b34)
                mod_tick_count = windows_files_int_3e1b34 + 1;
            else
                mod_tick_count = get_mod_tick_count() | 1;
            value_9 = mod_tick_count;
            windows_files_int_3e1b34 = mod_tick_count;
        }
        text_length_import = measure_text_length_import();
        if (text_length_import >= 0) {
            value_10 = (uint32)(text_length_import + 1);
            value_11 = 0;
            do {
                pointer_4[value_11] = buffer_1[value_11 + 96];
                ++value_11;
            } while (value_10 != value_11);
        }
        if (value_1)
            break;
        if (!(uint8)resolve_windows_path(malloc_2, buffer_1))
            return 0;
        if (value_9 && (uint32)get_host_path_attributes(buffer_1) == -1) {
            if (write_virtual_file(buffer_1, &data_15b0c2, 0))
                return value_9;
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
            return 0;
        }
        if (++value_8 == 0xFFFF) {
            *(uint32 *)(get_current_thread_block() + 7820) = 80;
            return 0;
        }
    }
    return value_9;
}

// Lists a folder by pattern and returns a search handle with the first entry.
int64 find_first_file(int64 malloc_2, int64 arg_1, int64 arg_2, int arg_3) {
    int64 handle, malloc_4, i, value_1, value_2, value_3;
    uint64 malloc_3;
    int value_4;
    uint8 *strrchr_2;
    char buffer_1[112];
    char buffer_2[96];
    char buffer_3[96];
    uint64 buffer_4[2];

    handle = -1;
    if (!(uint8)resolve_windows_path(malloc_2, buffer_2))
        return handle;
    strrchr_2 = (uint8 *)strrchr();
    copy_string_bounded_import();
    if (strrchr_2)
        *strrchr_2 = 0;
    else
        buffer_2[0] = 0;
    if (*(uint32 *)buffer_3 == (uint32)0x2A2E2ALL)
        strcpy(buffer_3, "*");
    if (!does_folder_exist(buffer_2)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 3;
        return handle;
    }
    value_4 = arg_3;
    malloc_3 = malloc(40);
    if (!malloc_3) {
    LABEL_26:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return handle;
    }
    malloc_4 = malloc_3;
    AT(uint128, malloc_3, 24) = 0;
    AT(uint128, malloc_3, 8) = 0;
    *(uint64 *)malloc_3 = 0x156500006LL;
    if (!store_object_in_free_slot(malloc_3)) {
        free();
        goto LABEL_26;
    }
    value_2 = arg_2;
    AT(uint64, malloc_4, 8) = free_find_entries;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    value_1 = 1;
    buffer_4[0] = text_15b13b;
    buffer_4[1] = text_15fc06;
    for (i = 0; i != 2; ++i) {
        if (match_wildcard_pattern(buffer_3, (char *)buffer_4[i])) {
            copy_string_bounded_import();
            append_find_entry(malloc_4, buffer_1);
        }
    }
    value_3 = AT(int, malloc_4, 32);
    LOW32(buffer_4[0]) = 0;
    if (find_next_directory_entry(buffer_2, (int *)buffer_4, buffer_1)) {
        while ((!match_wildcard_pattern(buffer_3, buffer_1) || value_4 == 1 && !(uint8)value_1 || append_find_entry(malloc_4, buffer_1)) &&
               find_next_directory_entry(buffer_2, (int *)buffer_4, buffer_1))
            ;
    }
    if (AT(uint32, malloc_4, 32) > (int)value_3)
        import_thunk_libc_0a0();
    handle = find_handle_of_object(malloc_4);
    if (!(uint32)find_next_file(handle, value_2)) {
        release_handle_object(handle);
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return -1;
    }
    return handle;
}

// Frees the memory of a search.
int64 free_find_entries(int64 arg_1) {
    return free();
}

// Appends a directory entry to a growing search result list.
char append_find_entry(int64 malloc_2, const void *pointer_1) {
    int value_1;
    uint64 value_2, malloc_3;

    value_1 = AT(uint32, malloc_2, 32);
    if ((value_1 & 0x1F) != 0) {
        value_2 = AT(uint64, malloc_2, 24);
    LABEL_7:
        AT(uint32, malloc_2, 32) = value_1 + 1;
        copy_memory((void *)(value_2 + 120LL * value_1), pointer_1, 0x78u);
        return 1;
    }
    malloc_3 = malloc(120LL * value_1 + 3840);
    if (malloc_3) {
        value_2 = malloc_3;
        if (AT(uint32, malloc_2, 32))
            memcpy_import();
        free();
        AT(uint64, malloc_2, 24) = value_2;
        value_1 = AT(uint32, malloc_2, 32);
        goto LABEL_7;
    }
    return 0;
}

// Returns the next entry of a search.
int64 find_next_file(int64 arg_1, int64 arg_2) {
    int64 up_handle_object, value_2, value_3, value_4, value_6, value_7;
    int value_1, value_5;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;

    up_handle_object = look_up_handle_object(arg_1);
    value_1 = 6;
    if (up_handle_object && *(uint32 *)up_handle_object == 1448083462 &&
        (value_2 = AT(int, up_handle_object, 36), value_1 = 18, (uint32)value_2 != AT(uint32, up_handle_object, 32))) {
        value_3 = AT(uint64, up_handle_object, 24);
        AT(uint32, up_handle_object, 36) = value_2 + 1;
        memset();
        value_4 = 120 * value_2;
        value_5 = 16;
        if (!*(uint8 *)(value_3 + 120 * value_2 + 112))
            value_5 = 128;
        *(uint32 *)arg_2 = value_5;
        AT(uint64, arg_2, 28) = __ROR8__(*(uint64 *)(value_3 + value_4 + 96), 32);
        value_6 = 134100000000000000LL;
        if (*(uint64 *)(value_3 + value_4 + 104))
            value_6 = *(uint64 *)(value_3 + value_4 + 104);
        si128 = mm_load_si128((const Vec128 *)&block_16b670);
        value_7 = 2;
        vector_1 = mm_load_si128((const Vec128 *)&block_16c1e0);
        vector_2 = mm_load_si128((const Vec128 *)&windows_files_block_16c100);
        vector_3 = mm_shuffle_epi32(vector_2, 245);
        vector_4 = mm_load_si128((const Vec128 *)&block_16b5c0);
        do {
            vector_5 = mm_xor_si128(si128, vector_1);
            vector_6 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_5, 245), vector_3), mm_cmpgt_epi32(vector_2, vector_5));
            if ((mm_cvtsi128_si32(vector_6) & 1) != 0)
                *(uint32 *)(arg_2 + 4 * value_7 - 4) = value_6;
            if ((mm_extract_epi8(vector_6, 8) & 1) != 0)
                *(uint32 *)(arg_2 + 4 * value_7) = HIGH32(value_6);
            si128 = mm_add_epi64(si128, vector_4);
            value_7 += 2;
        } while (value_7 != 8);
        convert_utf8_to_utf16(65001, 0, value_4 + value_3, -1, arg_2 + 44, 260);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
}

// Probably: passes its arguments to a comparison routine.
int64 compare_find_entries(void) {
    return strstr();
}

// Passes its arguments on to the folder search.
int64 find_first_file_thunk(int64 arg_1, int64 arg_2) {
    return find_first_file(arg_1, arg_2, arg_2, 0);
}

// Closes a search handle.
int64 find_close(int64 handle) {
    uint8 release_handle_object_2;
    int value_1;

    release_handle_object_2 = release_handle_object(handle);
    value_1 = 6;
    if (release_handle_object_2)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return release_handle_object_2;
}

// Returns C:\GoodLoader as the current folder.
int64 get_current_directory(uint32 arg_1, int64 arg_2) {
    uint32 strlen_2;
    int64 result, value_1, value_2;
    char buffer_1[32];

    buffer_1[14] = 0;
    strcpy(buffer_1, "C:\\GoodLoader");
    strlen_2 = strlen();
    result = strlen_2 + 1;
    if ((uint32)result <= arg_1) {
        value_1 = ((uint32)result == 0) + (uint32)result;
        value_2 = 0;
        do {
            *(uint16 *)(arg_2 + 2 * value_2) = (uint8)buffer_1[value_2];
            ++value_2;
        } while (value_1 != value_2);
        return strlen_2;
    }
    return result;
}

// Succeeds only for the root folder.
int64 set_current_directory(int64 malloc_2) {
    BOOL value_1;
    int value_2;
    char buffer_1[112];

    value_1 = 0;
    if ((uint8)resolve_windows_path(malloc_2, buffer_1)) {
        value_1 = buffer_1[0] == 0;
        value_2 = 3 * (buffer_1[0] != 0);
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    }
    return value_1;
}

// Makes a full C:\GoodLoader path from a path.
int64 get_full_path_name(int64 malloc_2, uint32 arg_1, int64 arg_2, uint64 *pointer_1) {
    uint32 strlen_2;
    int64 result, value_1, value_2;
    char buffer_1[288];
    uint8 buffer_2[304];

    if ((uint8)translate_windows_path(malloc_2, buffer_2, 0x104u)) {
        strcpy(buffer_1, "C:\\GoodLoader\\");
        import_thunk_libc_2e8();
        strlen_2 = strlen();
        result = strlen_2 + 1;
        if ((uint32)result <= arg_1) {
            value_1 = ((uint32)result == 0) + (uint32)result;
            value_2 = 0;
            do {
                *(uint16 *)(arg_2 + 2 * value_2) = (uint8)buffer_1[value_2];
                ++value_2;
            } while (value_1 != value_2);
            result = strlen_2;
        }
        if (pointer_1 && (uint32)result < arg_1) {
            while (1) {
                *pointer_1 = arg_2;
                while (1) {
                    arg_2 += 2;
                    if (*(uint16 *)(arg_2 - 2) == 92)
                        break;
                    if (!*(uint16 *)(arg_2 - 2))
                        return result;
                }
            }
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 3;
        return 0;
    }
    return result;
}

// Returns C:\Windows\System32.
int64 get_system_directory(int64 arg_1, uint32 arg_2) {
    int64 result, i;

    result = 20;
    if (arg_2 >= 0x14) {
        for (i = 0; i != 20; ++i)
            *(uint16 *)(arg_1 + 2 * i) = (uint8)aCWindowsSystem_0[i];
        return 19;
    }
    return result;
}

// Returns C:\Windows.
int64 get_windows_directory(int64 arg_1, uint32 arg_2) {
    int64 result, i;

    result = 11;
    if (arg_2 >= 0xB) {
        for (i = 0; i != 11; ++i)
            *(uint16 *)(arg_1 + 2 * i) = (uint8)aCWindows[i];
        return 10;
    }
    return result;
}

// Maps a folder number to a known folder and returns its wide path.
int64 SHGetFolderPathW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint16 *pointer_1) {
    uint32 value_1;
    int64 value_2, malloc_2, value_6;
    int16 value_3;
    uint64 value_4, value_5;
    int buffer_1[2];
    int64 buffer_2[3];

    value_1 = -2147024809;
    if (pointer_1) {
        *pointer_1 = 0;
        value_2 = 0;
        while (*(uint32 *)((char *)&windows_files_data_1bc490 + value_2) != (uint8)arg_2) {
            value_2 += 8;
            if (value_2 == 64)
                return value_1;
        }
        buffer_1[0] = *(uint32 *)((char *)&windows_files_data_1bc490 + value_2 + 4);
        buffer_1[1] = 0;
        value_6 = 0;
        buffer_2[0] = 0;
        value_1 = SHGetKnownFolderPath(buffer_1, arg_2, &windows_files_data_1bc490, buffer_2, (int)pointer_1);
        if (!value_1) {
            malloc_2 = buffer_2[0];
            value_3 = *(uint16 *)buffer_2[0];
            value_1 = 0;
            if (*(uint16 *)buffer_2[0]) {
                value_4 = 0;
                do {
                    pointer_1[value_4] = value_3;
                    value_5 = value_4 + 1;
                    if (value_4 > 0x101)
                        break;
                    value_3 = *(uint16 *)(malloc_2 + 2 * value_4++ + 2);
                } while (value_3);
            } else {
                value_5 = 0;
            }
            pointer_1[value_5] = 0;
            free_a8957(malloc_2);
        }
    }
    return value_1;
}

// Builds the user folder path for a known folder id, or logs an unknown one.
int64 SHGetKnownFolderPath(int *pointer_1, int64 arg_1, int64 arg_2, int64 *pointer_2, int arg_3) {
    int value_1;
    int64 value_2, strlen_2, value_3, malloc_2, i;
    int64 value_4;
    uint8 *pointer_3;
    char buffer_1[272];
    char buffer_2[272];
    uint8 buffer_3[128];

    *pointer_2 = 0;
    value_1 = *pointer_1;
    value_2 = 8;
    while (value_1 != *(uint32 *)((char *)&windows_files_data_1f7470 + value_2 - 8)) {
        value_2 += 16;
        if (value_2 == 152) {
            write_log_line_cc1cc("the mod asks for an unknown user folder: %08x-%04x-%04x", value_1, *((uint16 *)pointer_1 + 2),
                                 *((uint16 *)pointer_1 + 3));
            return 2147942402LL;
        }
    }
    memset();
    copy_memory(buffer_1, "user\\", 5);
    pointer_3 = *(uint8 **)((char *)&windows_files_data_1f7470 + value_2);
    import_thunk_libc_2e8();
    if (normalize_file_path(buffer_1, buffer_3))
        create_virtual_folder(buffer_3);
    strcpy(buffer_2, "C:\\GoodLoader\\");
    import_thunk_libc_2e8();
    strlen_2 = strlen();
    value_4 = *pointer_3 == 0;
    value_3 = strlen_2 - value_4;
    malloc_2 = malloc_a8935(2 * (strlen_2 - value_4) + 2);
    if (!malloc_2)
        return 2147942414LL;
    if (value_3) {
        for (i = 0; i != value_3; ++i)
            *(uint16 *)(malloc_2 + 2 * i) = buffer_2[i];
    }
    *(uint16 *)(malloc_2 + 2 * value_3) = 0;
    *pointer_2 = malloc_2;
    return 0;
}

// Maps a folder number to a known folder and returns its narrow path.
int64 SHGetFolderPathA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint8 *pointer_1) {
    uint32 value_1;
    int64 value_2, malloc_2, value_6;
    int16 value_3;
    uint64 value_4, value_5;
    int buffer_1[2];
    int64 buffer_2[3];

    value_1 = -2147024809;
    if (pointer_1) {
        *pointer_1 = 0;
        value_2 = 0;
        while (*(uint32 *)((char *)&windows_files_data_1bc4d0 + value_2) != (uint8)arg_2) {
            value_2 += 8;
            if (value_2 == 64)
                return value_1;
        }
        buffer_1[0] = *(uint32 *)((char *)&windows_files_data_1bc4d0 + value_2 + 4);
        buffer_1[1] = 0;
        value_6 = 0;
        buffer_2[0] = 0;
        value_1 = SHGetKnownFolderPath(buffer_1, arg_2, &windows_files_data_1bc4d0, buffer_2, (int)pointer_1);
        if (!value_1) {
            malloc_2 = buffer_2[0];
            value_3 = *(uint16 *)buffer_2[0];
            value_1 = 0;
            if (*(uint16 *)buffer_2[0]) {
                value_4 = 0;
                do {
                    pointer_1[value_4] = value_3;
                    value_5 = value_4 + 1;
                    if (value_4 > 0x101)
                        break;
                    value_3 = *(uint16 *)(malloc_2 + 2 * value_4++ + 2);
                } while (value_3);
            } else {
                value_5 = 0;
            }
            pointer_1[value_5] = 0;
            free_a8957(malloc_2);
        }
    }
    return value_1;
}

// Returns the fixed table of functions this part offers.
char ***get_volume_export_table(void) {
    return &windows_files_pointer_1f7500;
}

// Forwards to the volume information routine.
int64 PC_CALL GetVolumeInformationW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                    int64 arg_8) {
    return ((int64 (*)())fill_volume_information_wide)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Forwards to the volume information routine.
int64 PC_CALL GetVolumeInformationA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                    int64 arg_8) {
    return ((int64 (*)())fill_volume_information_narrow)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

extern _UNKNOWN loc_FDE8;

// Converts the path and calls the wide drive type routine.
int64 GetDriveTypeA(char *text_1, int64 arg_1, int64 arg_2) {
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint8 *);
    uint8 *pointer_1;
    uint8 malloc_2[1040];
    uint8 *pointer_2;

    text_2 = text_1;
    if (windows_files_byte_3e1cf0 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint8 *))windows_files_long_3e1ce8;
    } else {
        text_1 = aGetdrivetypew_0;
        value_1 = (int64 (*)(char *, int64, int64, uint8 *))find_builtin_windows_function(aGetdrivetypew_0);
        windows_files_long_3e1ce8 = (int64)value_1;
        windows_files_byte_3e1cf0 = 1;
    }
    if (text_2) {
        pointer_1 = malloc_2;
        pointer_2 = 0;
        text_1 = (uint8 *)(&loc_FDE8 + 1);
        arg_1 = 0;
        if ((int)convert_utf8_to_utf16(65001, 0, text_2, -1, malloc_2, 520) <= 0)
            pointer_1 = pointer_2;
        else
            pointer_2 = malloc_2;
    } else {
        pointer_1 = 0;
    }
    return value_1(text_1, arg_1, arg_2, pointer_1);
}

// Writes the single drive C into the buffer.
int64 GetLogicalDriveStringsA(uint32 arg_1, int64 arg_2) {
    int64 result;

    result = 5;
    if (arg_1 >= 5) {
        if (arg_2) {
            AT(uint8, arg_2, 4) = 0;
            *(uint32 *)arg_2 = 6044227;
            return 4;
        }
    }
    return result;
}

// Answers volume name, serial number and NTFS for the known drives, wide.
int64 fill_volume_information_wide(uint16 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_2, uint32 *pointer_3) {
    uint64 value_1;
    int64 value_2;
    uint32 value_3, a6a;
    uint32 *a5a;

    if (pointer_1) {
        value_1 = (uint32)*pointer_1 - 67;
        if ((uint32)value_1 > 0x20 || (value_2 = 0x102000001LL, !_bittest64(&value_2, value_1))) {
            *(uint32 *)(get_current_thread_block() + 7820) = 3;
            return 0;
        }
    }
    if (arg_1 && (uint32)arg_2)
        copy_text_to_wide_output(&data_15b0c2, arg_1, arg_2);
    if (arg_3)
        *(uint32 *)arg_3 = 305441741;
    if (pointer_2)
        *pointer_2 = 255;
    if (pointer_3)
        *pointer_3 = 6;
    value_3 = 1;
    if (a5a && a6a) {
        if (a6a <= 4) {
            *(uint32 *)(get_current_thread_block() + 7820) = 87;
            return 0;
        }
        copy_text_to_wide_output(aNtfs, a5a, a6a);
    }
    return value_3;
}

// Answers volume name, serial number and NTFS for the known drives, narrow.
int64 fill_volume_information_narrow(uint8 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_2, uint32 *pointer_3) {
    uint64 value_1;
    int64 value_2;
    uint32 value_3, a6a;
    uint32 *a5a;

    if (pointer_1) {
        value_1 = (uint32)*pointer_1 - 67;
        if ((uint32)value_1 > 0x20 || (value_2 = 0x102000001LL, !_bittest64(&value_2, value_1))) {
            *(uint32 *)(get_current_thread_block() + 7820) = 3;
            return 0;
        }
    }
    if (arg_1 && (uint32)arg_2)
        copy_text_to_narrow_output(&data_15b0c2, arg_1, arg_2);
    if (arg_3)
        *(uint32 *)arg_3 = 305441741;
    if (pointer_2)
        *pointer_2 = 255;
    if (pointer_3)
        *pointer_3 = 6;
    value_3 = 1;
    if (a5a && a6a) {
        if (a6a <= 4) {
            *(uint32 *)(get_current_thread_block() + 7820) = 87;
            return 0;
        }
        copy_text_to_narrow_output(aNtfs, a5a, a6a);
    }
    return value_3;
}

// Returns the drive root as wide text.
int64 GetVolumePathNameW(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_1 || !arg_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if ((uint32)arg_3 <= 3) {
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    copy_text_to_wide_output(aC_7, arg_2, arg_3);
    return 1;
}

// Returns the drive root as narrow text.
int64 GetVolumePathNameA(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_1 || !arg_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if ((uint32)arg_3 <= 3) {
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    copy_text_to_narrow_output(aC_7, arg_2, arg_3);
    return 1;
}

// Checks that a wide path exists and copies it unchanged.
int64 GetLongPathNameW(char *text_1, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_4;
    int64 result, value_2;
    bool value_3;
    char *text_2;

    value_1 = arg_2;
    text_2 = text_1;
    if (!windows_files_byte_3e1d00) {
        text_1 = aGetfileattribu;
        windows_files_long_3e1cf8 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu);
        windows_files_byte_3e1d00 = 1;
    }
    if (!text_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if ((uint32)windows_files_long_3e1cf8(text_1, arg_1, arg_2, text_2) == -1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return 0;
    }
    LOW32(result) = 0;
    value_2 = 0;
    do {
        result = (uint32)(result + 1);
        value_3 = *(uint16 *)&text_2[value_2] == 0;
        value_2 += 2;
    } while (!value_3);
    if (arg_1) {
        value_4 = result - 1;
        if ((int)result - 1 < value_1) {
            memmove();
            return value_4;
        }
    }
    return result;
}

// Checks that a narrow path exists and copies it unchanged.
int64 GetLongPathNameA(char *text_1, int64 arg_1, uint32 arg_2) {
    int64 value_2, result;
    uint32 value_3;
    uint32 (*value_1)(int64, uint64, int64, uint8 *);
    uint8 *pointer_1;
    uint8 malloc_2[1040];
    uint8 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (!windows_files_byte_3e1d10) {
        windows_files_long_3e1d08 = find_builtin_windows_function(aGetfileattribu);
        windows_files_byte_3e1d10 = 1;
    }
    if (!text_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_1 = (uint32 (*)(int64, uint64, int64, uint8 *))windows_files_long_3e1d08;
    pointer_1 = malloc_2;
    pointer_2 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, text_1, -1, malloc_2, 520) <= 0)
        pointer_1 = pointer_2;
    else
        pointer_2 = malloc_2;
    if (value_1(65001, 0, value_2, pointer_1) == -1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return 0;
    }
    result = 0;
    while (text_1[result++] != 0)
        ;
    if (arg_1) {
        value_3 = result - 1;
        if ((int)result - 1 < arg_2) {
            memmove();
            return value_3;
        }
    }
    return result;
}

// Searches for a file and returns its full path and file part, wide.
int64 SearchPathW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint64 *pointer_1) {
    uint32 value_1, text_to_wide_output;
    uint8 malloc_2[528];
    uint8 buffer_1[560];

    if (!arg_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_1 = arg_4;
    if ((uint32)find_file_in_search_path((uint16 *)arg_1, (uint16 *)arg_2, (uint16 *)arg_3, malloc_2) - 260 <= 0xFFFFFEFC) {
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return 0;
    }
    text_to_wide_output = 0;
    if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) > 0) {
        text_to_wide_output = copy_text_to_wide_output(buffer_1, arg_5, value_1);
        if (arg_5) {
            if (pointer_1 && text_to_wide_output < value_1) {
                while (1) {
                    *pointer_1 = arg_5;
                    while (1) {
                        arg_5 += 2;
                        if (*(uint16 *)(arg_5 - 2) == 92)
                            break;
                        if (!*(uint16 *)(arg_5 - 2))
                            return text_to_wide_output;
                    }
                }
            }
        }
    }
    return text_to_wide_output;
}

// Tries each search folder for a file and returns its full path.
int64 find_file_in_search_path(uint16 *pointer_1, uint16 *pointer_2, uint16 *pointer_3, int64 malloc_2) {
    int value_1, value_4, value_9;
    int64 value_2, j, value_6, malloc_3;
    char value_3;
    uint32 value_5;
    uint64 value_7, value_8;
    uint16 *pointer_4;
    uint16 *i;
    uint16 *pointer_5;
    uint16 *pointer_6;
    uint16 *pointer_7;
    uint16 buffer_1[524];
    uint16 *pointer_8;

    malloc_3 = malloc_2;
    pointer_4 = pointer_2;
    if (!windows_files_byte_3e1d20) {
        windows_files_long_3e1d18 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu);
        windows_files_byte_3e1d20 = 1;
    }
    if (!windows_files_byte_3e1d30) {
        windows_files_long_3e1d28 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfullpathnam);
        windows_files_byte_3e1d30 = 1;
    }
    value_1 = 0;
    for (i = pointer_2;; ++i) {
        value_2 = *i;
        LOW8(pointer_2) = 1;
        if ((uint32)value_2 == 46)
            goto LABEL_9;
        if (!*i)
            break;
        LOW8(value_1) = ((uint16)value_2 != 92 && (uint16)value_2 != 47) & value_1;
        LOW32(pointer_2) = value_1;
    LABEL_9:
        value_1 = (int)pointer_2;
    }
    pointer_5 = (uint16 *)&data_1a055e;
    if (pointer_1)
        pointer_5 = pointer_1;
    value_3 = value_1 | (pointer_3 == 0);
    pointer_8 = pointer_3 + 1;
    while (1) {
        for (j = 0;; ++j) {
            value_4 = pointer_5[j];
            if (!pointer_5[j] || value_4 == 59)
                break;
            if (j == 519) {
                LOW32(j) = 519;
                goto LABEL_21;
            }
            buffer_1[j] = value_4;
        }
        if (!(uint32)j) {
            value_5 = 0;
            goto LABEL_22;
        }
    LABEL_21:
        value_6 = (uint32)j;
        value_5 = j + 1;
        buffer_1[value_6] = 92;
    LABEL_22:
        if (pointer_4) {
            value_2 = *pointer_4;
            if ((uint16)value_2) {
                value_7 = value_5;
                if (value_5 < 0x208)
                    value_5 = 519;
                pointer_6 = pointer_4 + 1;
                while (value_7 <= 0x206) {
                    buffer_1[value_7++] = value_2;
                    value_2 = *pointer_6++;
                    if (!(uint16)value_2) {
                        value_5 = value_7;
                        break;
                    }
                }
            }
        }
        if ((value_3 & 1) == 0) {
            value_2 = *pointer_3;
            if ((uint16)value_2) {
                value_8 = value_5;
                if (value_5 < 0x208)
                    value_5 = 519;
                pointer_7 = pointer_8;
                while (value_8 <= 0x206) {
                    buffer_1[value_8++] = value_2;
                    value_2 = *pointer_7++;
                    if (!(uint16)value_2) {
                        value_5 = value_8;
                        break;
                    }
                }
            }
        }
        buffer_1[value_5] = 0;
        if ((uint32)windows_files_long_3e1d18(pointer_5, buffer_1, value_2, buffer_1) != -1 &&
            (windows_files_long_3e1d18(pointer_5, buffer_1, value_2, buffer_1) & 0x10) == 0)
            return windows_files_long_3e1d28(pointer_5, buffer_1, 260, buffer_1, malloc_3, 0);
        do
            value_9 = *pointer_5++;
        while (*(pointer_5 - 1) && value_9 != 59);
        if (!(uint16)value_9)
            return 0;
    }
}

// Searches for a file and returns its full path and file part, narrow.
int64 SearchPathA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint8 *pointer_1, uint64 *pointer_2) {
    uint32 text_to_narrow_output, value_1, value_2;
    uint16 *pointer_3;
    uint16 *pointer_4;
    uint64 *pointer_5;
    uint8 buffer_1[1040];
    uint16 *pointer_6;
    uint8 malloc_2[1040];
    uint16 *pointer_7;
    uint8 buffer_2[1040];
    uint8 malloc_3[520];
    uint64 *pointer_8;

    if (!arg_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_2 = arg_4;
    pointer_8 = pointer_2;
    convert_argument_to_wide(buffer_2, arg_1);
    pointer_4 = (uint16 *)malloc_2;
    pointer_7 = 0;
    if ((int)convert_utf8_to_utf16(65001, 0, arg_2, -1, malloc_2, 520) <= 0)
        pointer_4 = pointer_7;
    else
        pointer_7 = (uint16 *)malloc_2;
    convert_argument_to_wide(buffer_1, arg_3);
    if ((uint32)find_file_in_search_path(pointer_3, pointer_4, pointer_6, malloc_3) - 260 <= 0xFFFFFEFC) {
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return 0;
    }
    text_to_narrow_output = 0;
    if ((int)convert_utf16_if_no_length(65001, 0, malloc_3, -1) > 0) {
        value_1 = value_2;
        text_to_narrow_output = copy_text_to_narrow_output(buffer_2, pointer_1, value_2);
        if (pointer_1) {
            pointer_5 = pointer_8;
            if (pointer_8) {
                if (text_to_narrow_output < value_1) {
                    while (1) {
                        *pointer_5 = pointer_1;
                        while (*pointer_1++ != 92) {
                            if (!*(pointer_1 - 1))
                                return text_to_narrow_output;
                        }
                    }
                }
            }
        }
    }
    return text_to_narrow_output;
}

extern _UNKNOWN inside_e181a;

// Returns false for no path, else tests it for backslashes. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 PathIsFileSpecW(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_e181a);
    return check_path_for_backslash((uint16 *)arg_1);
}

// Probably: scans a wide path for a backslash and returns a flag.
int64 check_path_for_backslash(uint16 *pointer_1) {
    char value_1;
    uint16 *i;

    for (i = pointer_1; *i; ++i) {
        if (*i == 92) {
            value_1 = 1;
            return (uint8)(value_1 | (pointer_1 != 0));
        }
    }
    value_1 = 0;
    return (uint8)(value_1 | (pointer_1 != 0));
}

// Converts three paths and calls the wide file replace.
int64 ReplaceFileA(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_2, value_3, value_4, value_5, value_6;
    uint32 value_7;
    int64 (*value_1)(uint8 *, int64, int64, int64, int64, uint64);
    uint8 buffer_1[1040];
    uint8 buffer_2[1040];
    uint8 buffer_3[1040];

    value_6 = arg_6;
    value_5 = arg_5;
    value_7 = arg_4;
    if (windows_files_byte_3e1d40 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, int64, uint64))windows_files_long_3e1d38;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, int64, uint64))find_builtin_windows_function(aReplacefilew_0);
        windows_files_long_3e1d38 = (int64)value_1;
        windows_files_byte_3e1d40 = 1;
    }
    convert_argument_to_wide(buffer_1, arg_1);
    convert_argument_to_wide(buffer_2, arg_2);
    convert_argument_to_wide(buffer_3, arg_3);
    return value_1(buffer_3, arg_3, value_3, value_2, value_4, value_7);
}

// Converts the path and calls the wide attribute query.
int64 GetFileAttributesExA(const char *text_1, uint32 arg_1, int64 arg_2) {
    int64 (*value_1)(int64, uint64, uint64, uint8 *, int64);
    uint8 *pointer_1;
    uint8 malloc_2[1040];
    uint8 *pointer_2;

    if (!windows_files_byte_3e1d50) {
        windows_files_long_3e1d48 = find_builtin_windows_function(aGetfileattribu_1);
        windows_files_byte_3e1d50 = 1;
    }
    if (text_1 && arg_2) {
        value_1 = (int64 (*)(int64, uint64, uint64, uint8 *, int64))windows_files_long_3e1d48;
        pointer_1 = malloc_2;
        pointer_2 = 0;
        if ((int)convert_utf8_to_utf16(65001, 0, text_1, -1, malloc_2, 520) <= 0)
            pointer_1 = pointer_2;
        else
            pointer_2 = malloc_2;
        return value_1(65001, 0, arg_1, pointer_1, arg_2);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Returns a file size from its attributes, low and high part.
int64 GetCompressedFileSizeW(char *text_1, uint32 *pointer_1) {
    uint32 value_1, value_2;
    char *text_2;
    uint8 buffer_1[28];

    text_2 = text_1;
    if (!windows_files_byte_3e1d60) {
        text_1 = aGetfileattribu_1;
        windows_files_long_3e1d58 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu_1);
        windows_files_byte_3e1d60 = 1;
    }
    value_1 = -1;
    if (text_2 && (uint32)windows_files_long_3e1d58(text_1, 0xFFFFFFFFLL, 0, text_2, buffer_1)) {
        if (pointer_1)
            *(uint32 *)(get_current_thread_block() + 7820) = 0;
        return value_2;
    }
    return value_1;
}

// Locks a file range through the extended lock call.
int64 LockFile(char *text_1, int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    char *text_2;
    int64 (*value_1)(char *, int64, int64, char *, uint64, uint64);

    text_2 = text_1;
    if (windows_files_byte_3e1d70 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, char *, uint64, uint64))windows_files_long_3e1d68;
    } else {
        text_1 = aLockfileex;
        value_1 = (int64 (*)(char *, int64, int64, char *, uint64, uint64))find_builtin_windows_function(aLockfileex);
        windows_files_long_3e1d68 = (int64)value_1;
        windows_files_byte_3e1d70 = 1;
    }
    return value_1(text_1, arg_1, 3, text_2, 0, arg_3);
}

// Unlocks a file range through the extended unlock call.
int64 UnlockFile(char *text_1, int64 arg_1) {
    char *text_2;
    int64 (*value_1)(char *, int64, uint64, char *, uint64, uint64);

    text_2 = text_1;
    if (windows_files_byte_3e1d80 == 1) {
        value_1 = (int64 (*)(char *, int64, uint64, char *, uint64, uint64))windows_files_long_3e1d78;
    } else {
        text_1 = aUnlockfileex;
        value_1 = (int64 (*)(char *, int64, uint64, char *, uint64, uint64))find_builtin_windows_function(aUnlockfileex);
        windows_files_long_3e1d78 = (int64)value_1;
        windows_files_byte_3e1d80 = 1;
    }
    return value_1(text_1, arg_1, 0, text_2, 0, 0);
}

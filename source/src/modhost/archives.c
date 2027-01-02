// ============================================================================
//  Archives
//  Archives with files of mods.
//
//  In this file:
//    Archives                                     24
// ============================================================================

#include "functions.h"

// ============================================================================
//  Archives
// ============================================================================

// Computes a 64-bit FNV hash of a path, turning backslashes into slashes and merging repeats.
int64 hash_file_path(char *text_1) {
    char value_1, value_3, value_5, value_6;
    int64 result;
    uint8 value_2, value_4;

    value_1 = 47;
    result = 0xCBF29CE484222325LL;
    while (1) {
        value_6 = 47;
        if (*text_1 == 92)
            goto LABEL_2;
        if (!*text_1)
            return result;
        value_6 = *text_1;
    LABEL_2:
        value_2 = value_6 - 65;
        value_3 = value_6;
        value_4 = value_6 | 0x20;
        if (value_2 >= 0x1Au)
            value_4 = value_3;
        value_5 = value_1;
        if ((uint8)value_1 ^ 0x2F | value_4 ^ 0x2F) {
            result = 0x100000001B3LL * (result ^ value_4);
            value_5 = value_4;
        }
        ++text_1;
        value_1 = value_5;
    }
}

// Checks the VHST header of a data block and keeps its table of 24-byte entries.
char open_packed_file_index(uint32 *pointer_1, uint64 arg_1) {
    char result;
    uint64 value_1;

    archives_long_1fbca0 = 0;
    archives_int_1fbca8 = 0;
    result = 0;
    if (pointer_1 && arg_1 >= 0x10) {
        if (*pointer_1 == 1262571606 && pointer_1[1] == 1 && (value_1 = (uint32)pointer_1[2], (arg_1 - 16) / 0x18 >= value_1)) {
            archives_long_1fbca0 = (int64)(pointer_1 + 4);
            archives_int_1fbca8 = value_1;
            return 1;
        } else {
            return 0;
        }
    }
    return result;
}

// Hashes a path and searches the packed table for it, returning the index or -1.
int64 find_packed_file_index(char *text_1) {
    int value_1, value_9, value_10;
    char value_2, value_5, value_7, value_8;
    uint64 value_3;
    uint8 value_4, value_6;
    int64 result;

    value_1 = 0;
    if (text_1) {
        value_2 = 47;
        value_3 = 0xCBF29CE484222325LL;
        while (1) {
            value_8 = 47;
            if (*text_1 != 92) {
                if (!*text_1)
                    goto LABEL_12;
                value_8 = *text_1;
            }
            value_4 = value_8 - 65;
            value_5 = value_8;
            value_6 = value_8 | 0x20;
            if (value_4 >= 0x1Au)
                value_6 = value_5;
            value_7 = value_2;
            if ((uint8)value_2 ^ 0x2F | value_6 ^ 0x2F) {
                value_3 = 0x100000001B3LL * (value_3 ^ value_6);
                value_7 = value_6;
            }
            ++text_1;
            value_2 = value_7;
        }
    }
    value_3 = 0;
LABEL_12:
    if (archives_int_1fbca8 > 0) {
        value_1 = 0;
        value_9 = archives_int_1fbca8;
        do {
            while (1) {
                value_10 = (value_1 + value_9) / 2;
                if (*(uint64 *)(archives_long_1fbca0 + 24LL * value_10) < value_3)
                    break;
                value_9 = (value_1 + value_9) / 2;
                if (value_1 >= value_10)
                    goto LABEL_17;
            }
            value_1 = value_10 + 1;
        } while (value_10 + 1 < value_9);
    }
LABEL_17:
    result = 0xFFFFFFFFLL;
    if (value_1 < archives_int_1fbca8) {
        result = 0xFFFFFFFFLL;
        if (*(uint64 *)(archives_long_1fbca0 + 24LL * value_1) == value_3)
            return (uint32)value_1;
    }
    return result;
}

// Returns the 24-byte table entry at an index, or null when out of range.
int64 get_packed_file_entry(int packed_file_index) {
    int64 result;

    result = archives_long_1fbca0 + 24LL * (uint32)packed_file_index;
    if (archives_int_1fbca8 <= packed_file_index)
        result = 0;
    if (packed_file_index < 0)
        return 0;
    return result;
}

// Returns the address of the table of unpacked file slots.
int128 *get_unpack_cache_slots(void) {
    return &archives_block_1fbcb0;
}

// Unpacks a packed file entry into a free cache slot and returns the slot number.
int64 unpack_packed_file(int packed_file_index, int64 arg_1) {
    int64 result, value_2, value_3;
    uint32 value_1, i;
    int128 *pointer_1;

    result = 0xFFFFFFFFLL;
    if (packed_file_index >= 0 && archives_int_1fbca8 > packed_file_index && archives_long_1fbca0) {
        if ((uint32)archives_block_1fbcb0) {
            if ((uint32)archives_block_1fbcc0) {
                if ((uint32)archives_block_1fbcd0) {
                    if ((uint32)archives_block_1fbce0) {
                        if ((uint32)archives_block_1fbcf0) {
                            if ((uint32)archives_block_1fbd00) {
                                if ((uint32)archives_block_1fbd10) {
                                    if ((uint32)archives_block_1fbd20)
                                        return result;
                                    pointer_1 = &archives_block_1fbd20;
                                    result = 7;
                                } else {
                                    pointer_1 = &archives_block_1fbd10;
                                    result = 6;
                                }
                            } else {
                                pointer_1 = &archives_block_1fbd00;
                                result = 5;
                            }
                        } else {
                            pointer_1 = &archives_block_1fbcf0;
                            result = 4;
                        }
                    } else {
                        pointer_1 = &archives_block_1fbce0;
                        result = 3;
                    }
                } else {
                    pointer_1 = &archives_block_1fbcd0;
                    result = 2;
                }
            } else {
                pointer_1 = &archives_block_1fbcc0;
                result = 1;
            }
        } else {
            pointer_1 = &archives_block_1fbcb0;
            result = 0;
        }
        if (arg_1) {
            value_1 = *(uint32 *)(archives_long_1fbca0 + 24LL * (uint32)packed_file_index + 12);
            if (value_1) {
                value_2 = value_1 - 1;
                for (i = 0; i < value_1; i += 4096) {
                    AT(uint8, arg_1, value_2) = 0;
                    AT(uint8, arg_1, i) = AT(uint8, arg_1, value_2);
                }
            }
        }
        value_3 = (uint32)(16 * result);
        *(uint32 *)((char *)&archives_block_1fbcb0 + value_3 + 4) = packed_file_index;
        *(uint64 *)((char *)&archives_block_1fbcb0 + value_3 + 8) = arg_1;
        *(uint32 *)pointer_1 = 1;
    }
    return result;
}

// Frees an unpack slot when its state is finished or failed and returns the old state.
int64 release_unpack_slot(int arg_1) {
    int64 value_1, result;

    value_1 = arg_1;
    result = LOW32(((int128 *)&archives_block_1fbcb0)[value_1]);
    if ((((int128 *)&archives_block_1fbcb0)[value_1] & 0xFFFFFFFE) == 2)
        LOW32(((int128 *)&archives_block_1fbcb0)[value_1]) = 0;
    return result;
}

// Clears the packed file table and all unpack slots.
void reset_packed_file_index(void) {
    archives_long_1fbca0 = 0;
    archives_int_1fbca8 = 0;
    archives_block_1fbcb0 = 0;
    archives_block_1fbcc0 = 0;
    archives_block_1fbcd0 = 0;
    archives_block_1fbce0 = 0;
    archives_block_1fbcf0 = 0;
    archives_block_1fbd00 = 0;
    archives_block_1fbd10 = 0;
    archives_block_1fbd20 = 0;
}

// Checks the header of the mod package and takes its file records and names.
int64 load_mod_package_index(uint32 *pointer_1, uint64 arg_1) {
    uint32 value_1, value_8;
    uint64 value_2, value_3, value_4;
    int64 value_5, value_6;
    char value_7, value_10, value_12, value_13, value_14;
    uint8 value_9, value_11, value_15;
    int value_16;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char *text_1;
    char *text_2;
    char *text_3;

    value_1 = 0;
    archives_long_2a3008 = 0;
    archives_long_2a3010 = 0;
    archives_int_2a3018 = 0;
    if (pointer_1 && arg_1 >= 0x10) {
        if (*pointer_1 == 1263748182 && pointer_1[1] == 1) {
            value_2 = arg_1 - 16;
            value_3 = (uint32)pointer_1[2];
            if (value_2 / 0x28 >= value_3) {
                value_4 = (uint32)pointer_1[3];
                if (value_2 - 40 * value_3 >= value_4) {
                    pointer_2 = pointer_1 + 4;
                    pointer_3 = &pointer_1[10 * value_3 + 4];
                    if (!(uint32)value_3) {
                    LABEL_36:
                        archives_long_2a3008 = (int64)pointer_2;
                        archives_long_2a3010 = (int64)pointer_3;
                        archives_int_2a3018 = value_3;
                        LOW8(value_1) = 1;
                        return value_1;
                    }
                    if ((uint32)value_4) {
                        value_1 = 0;
                        if (*((uint8 *)pointer_3 + (uint32)(value_4 - 1)))
                            return value_1;
                        text_3 = (char *)&pointer_1[10 * value_3 + 4] + 1;
                        value_16 = pointer_1[3];
                        while (1) {
                            value_5 = (uint32)pointer_2[10 * value_1 + 7];
                            if ((uint32)value_5 >= (uint32)value_4)
                                break;
                            pointer_4 = pointer_3;
                            text_1 = (char *)pointer_3 + value_5;
                            if ((uint64)strlen() > 0x5F)
                                break;
                            pointer_3 = pointer_4;
                            if (value_1) {
                                value_6 = (uint32)pointer_2[10 * value_1 - 3];
                                value_7 = *((uint8 *)pointer_4 + value_6);
                                value_8 = 0;
                                if (value_7) {
                                    text_2 = &text_3[value_6];
                                    while (1) {
                                        value_9 = value_7 - 65;
                                        value_10 = value_7;
                                        if (value_7 == 92)
                                            value_10 = 47;
                                        value_11 = value_7 | 0x20;
                                        if (value_9 >= 0x1Au)
                                            value_11 = value_10;
                                        value_12 = *text_1;
                                        if (*text_1 == 92)
                                            value_12 = 47;
                                        value_13 = *text_1 | 0x20;
                                        if ((uint8)(*text_1 - 65) >= 0x1Au)
                                            value_13 = value_12;
                                        if (value_11 != value_13)
                                            break;
                                        ++text_1;
                                        value_7 = *text_2++;
                                        if (!value_7)
                                            goto LABEL_30;
                                    }
                                    value_8 = value_11;
                                }
                            LABEL_30:
                                value_14 = *text_1;
                                if (*text_1 == 92)
                                    value_14 = 47;
                                value_15 = *text_1 | 0x20;
                                if ((uint8)(*text_1 - 65) >= 0x1Au)
                                    value_15 = value_14;
                                if (value_8 >= value_15)
                                    break;
                            }
                            ++value_1;
                            LOW32(value_4) = value_16;
                            if (value_1 == (uint32)value_3)
                                goto LABEL_36;
                        }
                    }
                }
            }
        }
        return 0;
    }
    return value_1;
}

// Binary searches the package records by name and returns the index or -1.
int64 find_package_file_index(char *text_1) {
    int value_1, value_2;
    int64 result, value_3;
    char value_4, value_7, value_9, value_10, value_11;
    uint32 value_5;
    uint8 value_6, value_8, value_12, value_13, value_15;
    bool value_14;
    char *text_2;
    char *text_3;

    value_1 = archives_int_2a3018;
    value_2 = 0;
    while (value_2 < value_1) {
        result = (uint32)((value_2 + value_1) / 2);
        value_3 = *(uint32 *)(archives_long_2a3008 + 40LL * (int)result + 28);
        value_4 = AT(uint8, archives_long_2a3010, value_3);
        value_5 = 0;
        if (value_4) {
            text_2 = (char *)(archives_long_2a3010 + 1 + value_3);
            text_3 = text_1;
            while (1) {
                value_6 = value_4 - 65;
                value_7 = value_4;
                if (value_4 == 92)
                    value_7 = 47;
                value_8 = value_4 | 0x20;
                if (value_6 >= 0x1Au)
                    value_8 = value_7;
                value_9 = *text_3;
                if (*text_3 == 92)
                    value_9 = 47;
                value_10 = *text_3 | 0x20;
                if ((uint8)(*text_3 - 65) >= 0x1Au)
                    value_10 = value_9;
                if (value_8 != value_10)
                    break;
                ++text_3;
                value_4 = *text_2++;
                if (!value_4)
                    goto LABEL_18;
            }
            value_5 = value_8;
        } else {
            text_3 = text_1;
        }
    LABEL_18:
        value_11 = *text_3;
        value_12 = *text_3 - 65;
        value_13 = value_11 | 0x20;
        if (value_11 == 92)
            value_11 = 47;
        value_14 = value_12 < 0x1Au;
        value_15 = value_13;
        if (!value_14)
            value_15 = value_11;
        if (value_5 < value_15)
            value_2 = result + 1;
        else
            value_1 = (value_2 + value_1) / 2;
        if (value_5 == value_15)
            return result;
    }
    return 0xFFFFFFFFLL;
}

// Returns the package record at an index or null if out of range.
int64 get_package_record(int package_file_index) {
    int64 result;

    result = archives_long_2a3008 + 40LL * (uint32)package_file_index;
    if (archives_int_2a3018 <= package_file_index)
        result = 0;
    if (package_file_index < 0)
        return 0;
    return result;
}

// Returns the name text of a package record.
int64 get_package_file_name(int package_file_index) {
    return archives_long_2a3010 + *(uint32 *)(archives_long_2a3008 + 40LL * package_file_index + 28);
}

// Returns how many files the package has.
int64 get_package_file_count(void) {
    return (uint32)archives_int_2a3018;
}

// Binary searches the package records for the first and last file under a folder.
int *find_package_folder_range(int64 arg_1, int *pointer_1, int *pointer_2) {
    int64 strlen_2, value_2, value_4, value_8, value_9, value_10, value_11, value_22, value_23;
    int value_1, value_3, value_5, value_6, value_7, value_19, value_20, value_21;
    char value_12, value_16, value_24, value_27;
    uint8 value_13, value_15, value_17, value_18, value_25, value_26, value_28, value_29;
    bool value_14;
    int *result;

    strlen_2 = strlen();
    value_1 = archives_int_2a3018;
    if (archives_int_2a3018 <= 0) {
        *pointer_1 = 0;
        value_19 = 0;
    } else {
        value_2 = archives_long_2a3010;
        value_3 = 0;
        value_4 = archives_long_2a3008;
        value_5 = archives_int_2a3018;
        do {
            value_6 = (value_5 + value_3) / 2;
            value_7 = 0;
            if (strlen_2) {
                value_8 = *(uint32 *)(value_4 + 40LL * value_6 + 28);
                value_9 = value_2;
                value_10 = value_2 + value_8;
                value_11 = 0;
                while (1) {
                    value_12 = AT(uint8, value_10, value_11);
                    value_13 = value_12 - 65;
                    if (value_12 == 92)
                        value_12 = 47;
                    value_14 = value_13 < 0x1Au;
                    value_15 = AT(uint8, value_10, value_11) | 0x20;
                    if (!value_14)
                        value_15 = value_12;
                    value_16 = AT(uint8, arg_1, value_11);
                    value_17 = value_16 - 65;
                    if (value_16 == 92)
                        value_16 = 47;
                    value_14 = value_17 < 0x1Au;
                    value_18 = AT(uint8, arg_1, value_11) | 0x20;
                    if (!value_14)
                        value_18 = value_16;
                    if (value_15 != value_18)
                        break;
                    if (strlen_2 == ++value_11) {
                        value_7 = AT(uint8, value_10, strlen_2) - 47;
                        goto LABEL_17;
                    }
                }
                value_7 = value_15 - value_18;
            LABEL_17:
                value_2 = value_9;
                value_4 = archives_long_2a3008;
            }
            if (value_7 < 0)
                value_3 = value_6 + 1;
            else
                value_5 = (value_5 + value_3) / 2;
        } while (value_3 < value_5);
        *pointer_1 = value_3;
        value_19 = 0;
        do {
            value_20 = (value_1 + value_19) / 2;
            value_21 = 0;
            if (strlen_2) {
                value_22 = value_2 + *(uint32 *)(value_4 + 40LL * value_20 + 28);
                value_23 = 0;
                while (1) {
                    value_24 = AT(uint8, value_22, value_23);
                    value_25 = value_24 - 65;
                    value_26 = value_24 | 0x20;
                    if (value_24 == 92)
                        value_24 = 47;
                    if (value_25 >= 0x1Au)
                        value_26 = value_24;
                    value_27 = AT(uint8, arg_1, value_23);
                    value_28 = value_27 - 65;
                    if (value_27 == 92)
                        value_27 = 47;
                    value_14 = value_28 < 0x1Au;
                    value_29 = AT(uint8, arg_1, value_23) | 0x20;
                    if (!value_14)
                        value_29 = value_27;
                    if (value_26 != value_29)
                        break;
                    if (strlen_2 == ++value_23) {
                        value_21 = AT(uint8, value_22, strlen_2) - 47;
                        goto LABEL_37;
                    }
                }
                value_21 = value_26 - value_29;
            }
        LABEL_37:
            if (value_21 <= 0)
                value_19 = value_20 + 1;
            else
                value_1 = (value_1 + value_19) / 2;
        } while (value_19 < value_1);
    }
    result = pointer_2;
    *pointer_2 = value_19;
    return result;
}

// Returns the address of a static buffer used by the package.
void *get_package_load_buffer(void) {
    return &archives_data_2a3020;
}

// Stores the function used to read package data.
void set_package_read_callback(int64 (*pointer_1)()) {
    archives_pointer_1e98b0 = pointer_1;
}

// Reads a range of a packaged mod file from disk, checking it and logging disk failures.
uint64 read_mod_package_file(int arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    uint64 value_1, value_3, value_4, value_5, value_7, malloc_2, value_11, value_12, value_13, value_14, value_15, value_24, value_26,
        value_29;
    uint64 value_30, value_33, value_34, value_35;
    bool value_2, value_6;
    char value_8, value_22, value_27;
    int64 value_9, value_10, value_16, value_17, value_18, value_19, value_20, value_23, value_28;
    int value_21, value_25, value_31, value_32;
    uint32 *pointer_1;
    uint32 *pointer_2;
    int *pointer_3;
    uint32 buffer_1[18];

    value_23 = arg_3;
    value_30 = arg_2;
    value_34 = -1;
    if (arg_1 < 0 || archives_int_2a3018 <= arg_1 || !archives_long_2a3008)
        return value_34;
    value_32 = arg_1;
    value_1 = *(uint64 *)(archives_long_2a3008 + 40LL * (uint32)arg_1);
    value_2 = value_1 <= value_30;
    value_3 = value_1 - value_30;
    if (value_2)
        return 0;
    if (value_3 < arg_4)
        arg_4 = value_3;
    value_33 = arg_4;
    value_4 = 0;
    while (1) {
        if (value_4 >= value_33)
            return value_33;
        value_5 = 0;
        value_29 = value_4;
        while (2) {
            if (!value_5)
                goto LABEL_16;
            value_6 = 1;
            pointer_1 = archives_data_2a3020;
            value_7 = 0;
            do {
                if (!archives_data_2a30a0[value_7]) {
                    LOW32(arg_2) = *pointer_1;
                    if (*pointer_1 != 1)
                        break;
                }
                arg_2 = value_7 + 1;
                value_6 = value_7 < 3;
                pointer_1 += 8;
                value_7 = arg_2;
            } while (arg_2 != 4);
            if (!value_6) {
            LABEL_38:
                value_15 = value_5;
            } else {
            LABEL_16:
                value_25 = 0;
                value_26 = __rdtsc();
                value_27 = 0;
            LABEL_17:
                if (archives_byte_2a30d0 == 1) {
                    pointer_2 = archives_data_2a3020;
                    arg_4 = 0;
                    do {
                        value_8 = 1;
                        arg_2 = (uint64)archives_data_2a30a0;
                        if (!archives_data_2a30a0[arg_4]) {
                            if (*pointer_2 == 1)
                                goto LABEL_38;
                            value_8 = archives_byte_2a30d0;
                        }
                        if (arg_4 > 2)
                            break;
                        ++arg_4;
                        pointer_2 += 8;
                    } while ((value_8 & 1) != 0);
                }
                value_9 = 0;
                value_10 = 0;
                while (archives_data_2a30a0[value_10] || archives_data_2a3020[value_9] == 1) {
                    ++value_10;
                    value_9 += 8;
                    if (value_10 == 4) {
                        if (wait_for_loader_answer(&value_25))
                            goto LABEL_17;
                        goto LABEL_38;
                    }
                }
                value_35 = value_5;
                if (!*(uint64 *)((char *)&archives_data_2a30b0 + value_9)) {
                    malloc_2 = malloc(147456);
                    if (!malloc_2) {
                        if (!archives_byte_2a30d1)
                            write_log_line_39870(aDiskNoMemoryTo);
                        archives_byte_2a30d1 = 1;
                        value_15 = value_35;
                        break;
                    }
                    *(uint64 *)((char *)&archives_data_2a30b0 + value_9) = (malloc_2 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
                    memset();
                }
                archives_data_2a30a0[value_10] = 1;
                value_11 = value_33;
                value_12 = value_33 - value_4;
                if (value_33 - value_4 >= (uint64)0x20000LL)
                    value_12 = (uint64)0x20000LL;
                value_13 = value_4 + value_30;
                archives_data_2a3020[value_9 + 1] = value_32;
                *(uint64 *)&archives_data_2a3020[value_9 + 2] = value_13;
                archives_data_2a3020[value_9 + 6] = value_12;
                archives_data_2a3020[value_9 + 7] = 0;
                *(uint64 *)&archives_data_2a3020[value_9 + 4] = *(uint64 *)((char *)&archives_data_2a30b0 + value_9);
                archives_data_2a3020[value_9] = 1;
                arg_2 = value_35;
                value_14 = value_35 + 1;
                arg_4 = 16 * value_35;
                *(uint32 *)((char *)buffer_1 + arg_4) = value_10;
                *(uint32 *)((char *)&buffer_1[1] + arg_4) = value_12;
                *(uint64 *)((char *)&buffer_1[2] + arg_4) = value_4;
                value_4 += value_12;
                if (value_4 >= value_11) {
                    value_15 = value_14;
                } else {
                    value_5 = value_14;
                    value_15 = value_14;
                    if (arg_2 < 3)
                        continue;
                }
            }
            break;
        }
        if (!(uint32)value_15)
            return value_34;
        LOW8(arg_4) = 1;
        value_24 = value_15;
        value_16 = (uint32)value_15;
        LOW8(arg_2) = 1;
        value_17 = 0;
        value_28 = (uint32)value_15;
        do {
            value_18 = (int)buffer_1[4 * value_17];
            if ((arg_2 & 1) == 0) {
                archives_data_2a30a0[value_18] = 0;
                goto LABEL_56;
            }
            LOW32(value_35) = arg_2;
            value_31 = arg_4;
            pointer_3 = &buffer_1[4 * value_17];
            value_25 = 0;
            value_26 = __rdtsc();
            value_27 = 0;
            do {
                if (archives_data_2a3020[8 * value_18] != 1) {
                    archives_byte_2a30d0 = 0;
                    value_19 = 8LL * *pointer_3;
                    if (archives_data_2a3020[value_19] == 2) {
                        value_20 = (uint32)archives_data_2a3020[value_19 + 7];
                        value_21 = *pointer_3;
                        if ((uint32)value_20 == buffer_1[4 * value_17 + 1]) {
                            memcpy_import();
                            value_29 += value_20;
                            value_22 = 1;
                        LABEL_54:
                            LOW32(arg_2) = value_35;
                            archives_data_2a3020[value_19] = 0;
                            archives_data_2a30a0[value_21] = 0;
                            LOW32(arg_4) = value_31;
                            LOW8(arg_4) = value_22 & value_31;
                            goto LABEL_55;
                        }
                    } else {
                        value_21 = *pointer_3;
                    }
                    value_22 = 0;
                    goto LABEL_54;
                }
            } while (wait_for_loader_answer(&value_25));
            archives_byte_2a30d0 = 1;
            archives_data_2a30a0[value_18] = 0;
            if (!archives_byte_2a30d2)
                write_log_line_39870(aDiskTheLoaderD);
            archives_byte_2a30d2 = 1;
            LOW32(arg_4) = 0;
            LOW32(arg_2) = 0;
        LABEL_55:
            value_16 = value_28;
        LABEL_56:
            ++value_17;
        } while (value_17 != value_16);
        if ((uint32)value_24 && (arg_2 & 1) != 0 && (arg_4 & 1) == 0)
            break;
        value_4 = value_29;
        if ((arg_4 & 1) == 0)
            return value_34;
    }
    if (!archives_byte_2a30d3)
        write_log_line_39870(aDiskAFileOfThe);
    archives_byte_2a30d3 = 1;
    return value_34;
}

// Waits for a disk read answer and tells whether to keep waiting within a time limit.
bool wait_for_loader_answer(int64 arg_1) {
    int value_1, value_3;
    uint64 value_2;

    if (AT(uint8, arg_1, 16))
        goto LABEL_5;
    if (!(uint8)archives_pointer_1e98b0()) {
        AT(uint8, arg_1, 16) = 1;
        AT(uint64, arg_1, 8) = __rdtsc();
    }
    if (AT(uint8, arg_1, 16)) {
    LABEL_5:
        value_1 = 1000;
        do {
            mm_pause();
            --value_1;
        } while (value_1);
        value_2 = __rdtsc();
        return (((uint32)value_2 | ((uint64)HIGH32(value_2) << 32)) - AT(uint64, arg_1, 8)) >> 9 < 0x9502F9;
    } else {
        value_3 = (*(uint32 *)arg_1)++;
        return value_3 < 299;
    }
}

// Returns a new running handle number.
int64 open_refused_rpf_handle(void) {
    return (uint32)++archives_int_366474;
}

// Returns a fixed failure code depending on the handle.
int64 get_rpf_handle_state(int arg_1) {
    int64 result;

    result = 4294967294LL;
    if (arg_1 > 0 && archives_int_366474 >= arg_1)
        return (archives_int_366474 - 256 < arg_1) | 0xFFFFFFFE;
    return result;
}

// Copies the reason why archive mods cannot be installed.
int64 get_rpf_handle_error(int arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 <= 0 || archives_int_366474 < arg_1 || archives_int_366474 - 256 >= arg_1)
        return 0xFFFFFFFFLL;
    else
        return copy_text_to_buffer(aRpfModsCanTBeI, arg_2, arg_3);
}

// Copies the refusal text for archive mods.
int64 get_rpf_refusal_text(int64 arg_1, uint32 arg_2) {
    return copy_text_to_buffer(aRpfModsCanTBeI, arg_1, arg_2);
}

// Builds the path of a UI archive and opens it.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/archives.s.
int64 open_ui_archive_file(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4) {
    int64 string_append_cstring_2, string_append_cstring_3, value_6, value_7, value_8, value_9, value_10, value_11, value_14, value_15,
        value_16;
    int value_1, value_2, value_3, value_4, value_5;
    char value_12, value_13, value_17;
    int128 wide_1, wide_2, wide_3;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_15 = arg_4;
    string_assign_from_cstring((int64 *)&wide_2, aPlatformDataUi);
    string_append_cstring_2 = string_append_cstring(&wide_2, arg_2);
    wide_1 = *(uint128 *)string_append_cstring_2;
    value_16 = AT(uint64, string_append_cstring_2, 16);
    AT(uint64, string_append_cstring_2, 16) = 0;
    *(uint128 *)string_append_cstring_2 = 0;
    string_append_cstring_3 = string_append_cstring(&wide_1, aRpf);
    wide_3 = *(uint128 *)string_append_cstring_3;
    text_5 = *(char **)(string_append_cstring_3 + 16);
    AT(uint64, string_append_cstring_3, 16) = 0;
    *(uint128 *)string_append_cstring_3 = 0;
    if ((wide_1 & 1) != 0)
        operator_delete();
    if ((wide_2 & 1) != 0)
        operator_delete();
    wide_1 = 0;
    value_16 = 0;
    text_1 = (char *)&wide_3 + 1;
    if ((wide_3 & 1) != 0)
        text_1 = text_5;
    if (create_game_object_instance(text_1, &wide_1, &value_14)) {
        read_game_movie((uint32)&wide_2, (uint32)read_from_opened_archive, (uint32)&wide_1, value_14, arg_3, value_15,
                        pause_loader_periodically);
        destroy_object_instance((int64 *)&wide_1);
        value_6 = (uint8)wide_2 >> 1;
        if ((wide_2 & 1) != 0)
            value_6 = *((uint64 *)&wide_2 + 1);
        if (value_6) {
            if ((wide_3 & 1) != 0)
                value_7 = *((uint64 *)&wide_3 + 1);
            else
                value_7 = (uint8)wide_3 >> 1;
            string_resize_or_reserve((uint32)&value_12, value_7 + 2, (uint32)&value_17, value_6, value_4, value_5);
            if ((value_12 & 1) != 0)
                else text_2 = &value_13;
            if (value_7)
                memmove();
            strcpy(&text_2[value_7], ": ");
            value_10 = (uint8)wide_2 >> 1;
            text_3 = text_4;
            if ((wide_2 & 1) != 0)
                value_10 = *((uint64 *)&wide_2 + 1);
            else
                text_3 = (char *)&wide_2 + 1;
            value_11 = ((int64 (*)(char *, char *, int64))inside_370bc)(&value_12, text_3, value_10);
            AT(uint64, arg_1, 16) = AT(uint64, value_11, 16);
            *(uint128 *)arg_1 = *(uint128 *)value_11;
            *(uint128 *)value_11 = 0;
            AT(uint64, value_11, 16) = 0;
            if ((value_12 & 1) != 0)
                operator_delete();
        } else if ((wide_2 & 1) != 0) {
            basic_string_init((uint64 *)arg_1, text_4, *((uint64 *)&wide_2 + 1));
        } else {
            AT(uint64, arg_1, 16) = text_4;
            *(uint128 *)arg_1 = wide_2;
        }
        if ((wide_2 & 1) != 0)
            operator_delete();
    } else {
        if ((wide_3 & 1) != 0)
            value_8 = *((uint64 *)&wide_3 + 1);
        else
            value_8 = (uint8)wide_3 >> 1;
        string_resize_or_reserve(arg_1, value_8 + 17, (uint32)&wide_2, value_1, value_2, value_3);
        if ((*(uint8 *)arg_1 & 1) != 0)
            value_9 = AT(uint64, arg_1, 16);
        else
            value_9 = arg_1 + 1;
        if (value_8)
            memmove();
        strcpy((char *)(value_9 + value_8), " cannot be opened");
    }
    if ((wide_3 & 1) != 0)
        operator_delete();
    return arg_1;
}
#endif

// Forwards a read request to the file reader.
int64 read_from_opened_archive(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return call_object_method_entry((int64 *)arg_1, arg_2, arg_3, arg_4);
}

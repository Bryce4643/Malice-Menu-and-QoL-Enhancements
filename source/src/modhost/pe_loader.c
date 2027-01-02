// ============================================================================
//  Pe Loader
//  Loads Windows files (.asi, .dll): sections, relocations, imports.
//
//  In this file:
//    Pe Loader                                    111
// ============================================================================

#include "functions.h"

// ============================================================================
//  Pe Loader
// ============================================================================

// Probably: thunk that jumps to a large routine.
int64 thunk_to_load_step(void) {
    return load_vise_packages();
}

// Writes a made-up Windows program header for the game so that mods can read it.
void *build_fake_game_header(void) {
    int value_1;
    uint16 *pointer_1;
    void *result;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint16 *pointer_4;
    uint32 *pointer_5;
    uint16 *pointer_6;
    uint16 *pointer_7;
    void *pointer_8;
    uint64 *pointer_9;
    int *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;

    pointer_1 = (uint16 *)pe_loader_long_299960;
    result = &pe_loader_data_48c000;
    if (!pe_loader_long_299960)
        pointer_1 = &pe_loader_data_48c000;
    *pointer_1 = 23117;
    pointer_2 = (uint32 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_2 = &pe_loader_data_48c000;
    pointer_2[15] = 128;
    pointer_3 = (uint32 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_3 = &pe_loader_data_48c000;
    pointer_3[32] = 17744;
    pointer_4 = (uint16 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_4 = &pe_loader_data_48c000;
    pointer_4[66] = -31132;
    pointer_5 = (uint32 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_5 = &pe_loader_data_48c000;
    pointer_5[34] = 1794606036;
    pointer_6 = (uint16 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_6 = &pe_loader_data_48c000;
    pointer_6[74] = 240;
    pointer_7 = (uint16 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_7 = &pe_loader_data_48c000;
    pointer_7[76] = 523;
    pointer_8 = (void *)pe_loader_long_299960;
    pointer_9 = &data_48c0b0;
    if (pe_loader_long_299960)
        pointer_9 = (uint64 *)(pe_loader_long_299960 + 176);
    else
        pointer_8 = &pe_loader_data_48c000;
    *pointer_9 = pointer_8;
    pointer_10 = (int *)&data_48c0d0;
    value_1 = 184995840;
    if (pe_loader_long_299960)
        pointer_10 = (int *)(pe_loader_long_299960 + 208);
    else
        value_1 = 0x20000000;
    *pointer_10 = value_1;
    pointer_11 = (uint32 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_11 = &pe_loader_data_48c000;
    pointer_11[53] = 4096;
    pointer_12 = (uint32 *)pe_loader_long_299960;
    if (!pe_loader_long_299960)
        pointer_12 = &pe_loader_data_48c000;
    pointer_12[65] = 16;
    pe_loader_byte_299958 = 1;
    return result;
}

// Returns the size of the game image as shown to mods.
int64 get_game_image_size(void) {
    int64 result;

    result = 184995840;
    if (!pe_loader_long_299960)
        return 0x20000000;
    return result;
}

// Returns the base address of the game image as shown to mods.
int64 get_game_image_base(void) {
    int64 result;
    void *pointer_1;

    pointer_1 = &pe_loader_data_48c000;
    if (pe_loader_long_299960)
        pointer_1 = (void *)pe_loader_long_299960;
    result = 0x500000000000LL;
    if (pe_loader_byte_299958)
        return (int64)pointer_1;
    return result;
}

// Stores the pointer of the prepared game image.
void set_game_image_copy(int64 arg_1) {
    pe_loader_long_299960 = arg_1;
}

// Records or merges a range of the game image in a list of up to 320.
void *add_patched_game_range(uint32 arg_1, uint32 arg_2) {
    int value_1, value_2;
    int64 value_3, value_6;
    uint32 value_4, value_5;
    void *result;

    value_1 = pe_loader_int_299968;
    result = &pe_loader_data_299970;
    if (pe_loader_int_299968 <= 0)
        goto LABEL_13;
    value_2 = 0;
    do {
        value_3 = value_2;
        value_4 = *((uint32 *)&pe_loader_data_299970 + 2 * value_2);
        value_5 = value_4 + *((uint32 *)&pe_loader_data_299970 + 2 * value_2 + 1);
        if (arg_1 <= value_5 && value_4 <= arg_1 + arg_2) {
            if (arg_1 < value_4)
                value_4 = arg_1;
            if (arg_1 + arg_2 > value_5)
                value_5 = arg_1 + arg_2;
            value_6 = value_1--;
            pe_loader_int_299968 = value_1;
            *((uint64 *)&pe_loader_data_299970 + value_3) = *((uint64 *)&pe_loader_data_299970 + value_6 - 1);
            value_2 = 0;
            arg_2 = value_5 - value_4;
            arg_1 = value_4;
        } else {
            ++value_2;
        }
    } while (value_2 < value_1);
    if (value_1 < 320) {
    LABEL_13:
        pe_loader_int_299968 = value_1 + 1;
        *((uint32 *)&pe_loader_data_299970 + 2 * value_1) = arg_1;
        *((uint32 *)&pe_loader_data_299970 + 2 * value_1 + 1) = arg_2;
    }
    return result;
}

// Appends a page offset to a list of up to 256.
int64 add_game_code_page(int arg_1) {
    int64 result;

    result = pe_loader_int_29a370;
    if (pe_loader_int_29a370 <= 255LL) {
        ++pe_loader_int_29a370;
        pe_loader_data_29a380[result] = arg_1;
    }
    return result;
}

// Tells whether an address lies on a listed page of the game image.
bool is_listed_image_page(int64 arg_1) {
    int64 value_1, value_4;
    uint64 value_2, value_3;
    bool result, value_5;

    if (!pe_loader_long_299960)
        return 0;
    value_1 = 0x500000000000LL;
    if (pe_loader_byte_299958)
        value_1 = pe_loader_long_299960;
    value_2 = arg_1 - value_1;
    if (value_2 > 0xB06CFFF || pe_loader_int_29a370 <= 0)
        return 0;
    value_3 = value_2 & 0xFFFF000;
    value_4 = 0;
    do {
        result = value_3 == *(uint32 *)((char *)&pe_loader_data_29a380 + value_4);
        if (value_3 == *(uint32 *)((char *)&pe_loader_data_29a380 + value_4))
            break;
        value_5 = 4LL * (uint32)pe_loader_int_29a370 - 4 == value_4;
        value_4 += 4;
    } while (!value_5);
    return result;
}

// Maps an address range in the shown game image to where it really is.
int64 translate_image_address(int64 arg_1, uint64 arg_2) {
    uint64 value_1, value_3, value_5, value_6, value_7, value_9;
    int64 value_2, result, value_4;
    bool value_8;
    void *pointer_1;

    pointer_1 = &pe_loader_data_48c000;
    if (pe_loader_long_299960)
        pointer_1 = (void *)pe_loader_long_299960;
    value_1 = 184995840;
    if (!pe_loader_long_299960)
        value_1 = 0x20000000;
    value_2 = 0x500000000000LL;
    if (pe_loader_byte_299958)
        value_2 = (int64)pointer_1;
    value_3 = arg_1 - value_2;
    if (arg_1 - value_2 >= value_1)
        return arg_1;
    if (pe_loader_byte_299958) {
        if (arg_2 > 0x1000)
            goto LABEL_14;
        if (value_3 <= 4096 - arg_2)
            return arg_1;
    }
    if (arg_2 <= 0x10 && value_3 >= 0x7C22880 && value_3 - 130164864 <= 16 - arg_2)
        return value_3 + 58922440;
LABEL_14:
    result = 0;
    if (pe_loader_long_299960 && pe_loader_int_299968 > 0) {
        result = 0;
        value_4 = 0;
        while (1) {
            value_5 = pe_loader_data_299970[2 * value_4];
            value_6 = value_3 - value_5;
            if (value_3 >= value_5) {
                value_7 = pe_loader_data_299970[2 * value_4 + 1];
                value_8 = value_7 < arg_2;
                value_9 = value_7 - arg_2;
                if (!value_8 && value_6 <= value_9)
                    break;
            }
            if (++value_4 >= (uint64)(uint32)pe_loader_int_299968)
                return result;
        }
        return arg_1;
    }
    return result;
}

// Tells whether an address's page touches one of the recorded ranges.
char is_address_in_patched_range(int64 arg_1) {
    char value_1, result;
    int64 value_2, value_4, value_5, value_7;
    uint64 value_3, value_6, value_8;
    void *pointer_1;

    value_1 = pe_loader_byte_299958;
    value_2 = pe_loader_long_299960;
    pointer_1 = &pe_loader_data_48c000;
    if (pe_loader_long_299960)
        pointer_1 = (void *)pe_loader_long_299960;
    value_3 = 0x20000000;
    if (pe_loader_long_299960)
        value_3 = 184995840;
    value_4 = 0x500000000000LL;
    if (pe_loader_byte_299958)
        value_4 = (int64)pointer_1;
    value_5 = arg_1 - value_4;
    if (arg_1 - value_4 >= value_3)
        return 0;
    if (is_listed_image_page(arg_1))
        return 1;
    value_6 = value_5 & 0xFFFFFFFFFFFFF000LL;
    if (((value_6 == 0) & (uint8)value_1) != 0)
        return 1;
    result = 0;
    if (value_2 && pe_loader_int_299968 > 0) {
        value_7 = 0;
        while (1) {
            value_8 = pe_loader_data_299970[2 * value_7];
            if (value_6 + 4096 > value_8 && value_6 < pe_loader_data_299970[2 * value_7 + 1] + (uint32)value_8)
                break;
            if (++value_7 >= (uint64)(uint32)pe_loader_int_299968)
                return 0;
        }
        return 1;
    }
    return result;
}

extern _UNKNOWN inside_3ea58;

// Finds where the plain part of the game image ends after an address. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 find_image_range_end(int64 arg_1) {
    int64 value_1, value_5;
    uint64 value_2, value_3, value_4, value_6;
    void *pointer_1;

    pointer_1 = &pe_loader_data_48c000;
    if (pe_loader_long_299960)
        pointer_1 = (void *)pe_loader_long_299960;
    value_1 = 0x500000000000LL;
    if (pe_loader_byte_299958)
        value_1 = (int64)pointer_1;
    value_2 = ((arg_1 - value_1) & 0xFFFFFFFFFFFFF000LL) + 4096;
    value_3 = 184995840;
    if (pe_loader_long_299960) {
        if (pe_loader_int_299968 > 0) {
            value_4 = 0;
            do {
                value_5 = pe_loader_data_299970[2 * value_4];
                if (value_5 + (uint64)pe_loader_data_299970[2 * value_4 + 1] > value_2) {
                    value_6 = (uint32)value_5 & 0xFFFFF000;
                    if (value_6 <= value_2)
                        value_6 = value_2;
                    if (value_6 < value_3)
                        value_3 = value_6;
                }
                ++value_4;
            } while (value_4 < (uint32)pe_loader_int_299968);
        }
    } else {
        value_3 = 0x20000000;
    }
    if (!pe_loader_long_299960 || pe_loader_int_29a370 <= 0)
        continue_at(inside_3ea58);
    return find_next_listed_page(value_2, (uint32)pe_loader_int_29a370, value_3, value_1);
}

// Returns the nearest listed page above an offset, or the image end.
int64 find_next_listed_page(uint64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4) {
    uint64 value_1, value_2, value_3;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)&pe_loader_data_29a380;
    value_1 = 0;
    do {
        value_2 = *pointer_1;
        value_3 = value_2;
        if (arg_3 < value_2)
            value_3 = arg_3;
        if (arg_1 > value_2)
            value_3 = arg_3;
        ++value_1;
        ++pointer_1;
        arg_3 = value_3;
    } while (value_1 < arg_2);
    return arg_4 + value_3;
}

// Returns the shown game image base through a forwarder.
int64 forward_get_image_base(void) {
    return get_game_image_base();
}

// Sets up the built-in msvcp140.dll image that mods link against.
int64 install_cpp_library_module(void) {
    pe_loader_long_2a30d8 = (int64)&pe_loader_data_1bead0;
    pe_loader_int_2a30e0 = (char *)&int_1e9840 - (char *)&pe_loader_data_1bead0;
    return add_loaded_module();
}

// Looks up a C++ library function by name hash and logs when the library is made ready.
char *find_cpp_library_export(uint8 *pointer_1) {
    uint32 value_1, value_3, value_5, value_6, value_7, value_8;
    uint8 value_2;
    int64 value_9, value_10, value_11;
    int value_12;
    uint8 *pointer_2;
    char *value_4;
    char *message;

    value_1 = pe_loader_int_1d7790[0];
    value_2 = *pointer_1;
    if (*pointer_1) {
        pointer_2 = pointer_1 + 1;
        value_3 = -2128831035;
        do {
            value_3 = 16777619 * (value_3 ^ value_2);
            value_2 = *pointer_2++;
        } while (value_2);
    } else {
        value_3 = -2128831035;
    }
    value_4 = 0;
    if (pe_loader_int_1d7790[0]) {
        value_5 = 0;
        while (1) {
            value_6 = value_5 + value_1;
            value_7 = pe_loader_int_1d7790[(value_5 + value_1) | 1];
            if (value_7 == value_3)
                break;
            value_8 = value_6 >> 1;
            if (value_7 < value_3)
                value_5 = value_8 + 1;
            else
                value_1 = value_8;
            if (value_5 >= value_1)
                return value_4;
        }
        value_9 = (value_6 & 0xFFFFFFFE) + 2;
        value_10 = (uint32)pe_loader_int_1d7790[value_9];
        if (!pe_loader_int_1d7790[value_9])
            return 0;
        if (pe_loader_int_2a3130 == 2)
            return (char *)&pe_loader_data_1bead0 + value_10;
        if (pe_loader_int_2a3130) {
            return 0;
        } else {
            pe_loader_int_2a3130 = 1;
            value_11 = (uint32)pe_loader_int_2a30e0;
            value_12 = load_pe_into_buffer(&pe_loader_data_1bead0, (uint32)pe_loader_int_2a30e0, (int)resolve_import_or_stub,
                                           (int)&pe_loader_long_2a30d8);
            if (!value_12 && (uint32)pe_loader_long_2a30e8(0, value_11, 1, pe_loader_long_2a30d8, 0)) {
                write_log_line_cc1cc("the C++ library for mods: %s", aReady);
                pe_loader_int_2a3130 = 2;
                return (char *)&pe_loader_data_1bead0 + value_10;
            }
            message = get_message_by_index(value_12);
            value_4 = 0;
            write_log_line_cc1cc("the C++ library for mods: %s", message);
            pe_loader_int_2a3130 = 3;
        }
    }
    return value_4;
}

// Returns the address of the built-in C++ library table.
char ***get_cpp_library_table(void) {
    return &pe_loader_pointer_1e98b8;
}

// Checks a Windows file's headers and returns its image size and header offset.
int64 parse_pe_headers(int64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_6, value_7;
    int64 result, value_3;
    int value_4;
    uint32 value_5;

    if (arg_2 < 2)
        return 1;
    if (*(uint16 *)arg_1 != 23117)
        return 1;
    if (arg_2 < 0x3C)
        return 1;
    if ((arg_2 & 0xFFFFFFFFFFFFFFFCLL) == 0x3C)
        return 1;
    value_1 = AT(uint32, arg_1, 60);
    value_2 = arg_2 - value_1;
    if (arg_2 < value_1 || value_2 < 4 || AT(uint32, arg_1, value_1) != 17744)
        return 1;
    result = 2;
    if (arg_2 >= value_1 + 4 && arg_2 - (value_1 + 4) >= 2 && *(uint16 *)(arg_1 + value_1 + 4) == 34404) {
        value_3 = value_1 + 24;
        if (arg_2 >= value_1 + 24 && arg_2 - (value_1 + 24) >= 2 && AT(uint16, arg_1, value_3) == 523) {
            if (value_2 - 6 >= 2) {
                AT(uint16, arg_3, 20) = *(uint16 *)(arg_1 + value_1 + 6);
                if (value_2 - 20 >= 2 && arg_2 >= value_1 + 40 && arg_2 - (value_1 + 40) >= 4) {
                    value_4 = *(uint16 *)(arg_1 + value_1 + 20);
                    AT(uint32, arg_3, 8) = *(uint32 *)(arg_1 + value_1 + 40);
                    if (arg_2 >= value_1 + 48 && arg_2 - (value_1 + 48) >= 8) {
                        AT(uint64, arg_3, 24) = *(uint64 *)(arg_1 + value_1 + 48);
                        if (arg_2 >= value_1 + 80 && arg_2 - (value_1 + 80) >= 4) {
                            value_5 = *(uint32 *)(arg_1 + value_1 + 80);
                            *(uint32 *)arg_3 = value_5;
                            if (arg_2 >= value_1 + 84 && arg_2 - (value_1 + 84) >= 4) {
                                value_6 = *(uint32 *)(arg_1 + value_1 + 84);
                                AT(uint32, arg_3, 4) = value_6;
                                value_7 = value_1 + 132;
                                if (arg_2 >= value_7 && arg_2 - value_7 >= 4) {
                                    AT(uint32, arg_3, 32) = AT(uint32, arg_1, value_7);
                                    AT(uint32, arg_3, 12) = value_3;
                                    AT(uint32, arg_3, 16) = value_3 + value_4;
                                    result = 1;
                                    if (value_6 <= arg_2)
                                        return (uint32)value_6 > value_5;
                                    return result;
                                }
                            }
                        }
                    }
                }
            }
            return 1;
        }
    }
    return result;
}

// Checks a Windows file, prepares the image memory and maps it.
int64 load_pe_image(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result, value_2, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_1;
    uint64 value_3, value_4, value_7;
    uint32 value_5, value_6;
    int128 wide_1, wide_2;
    char buffer_1[88];
    uint64 buffer_2[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_10 = arg_6;
    value_11 = arg_5;
    value_13 = arg_3;
    wide_2 = 0;
    wide_1 = 0;
    value_9 = 0;
    result = parse_pe_headers(arg_1, arg_2, &wide_1);
    if (!(uint32)result) {
        result = 3;
        if ((uint32)wide_1 <= arg_4) {
            value_12 = (uint32)wide_1;
            memset();
            memcpy_import();
            value_2 = WORD2(wide_2);
            if (WORD2(wide_2)) {
                value_3 = (uint32)wide_2;
                value_4 = arg_2 - (uint32)wide_2;
                while (1) {
                    result = 4;
                    if (value_3 > arg_2 || value_4 < 0x28)
                        break;
                    value_5 = *(uint32 *)(arg_1 + value_3 + 8);
                    value_6 = *(uint32 *)(arg_1 + value_3 + 16);
                    if (value_5 < value_6)
                        value_6 = *(uint32 *)(arg_1 + value_3 + 8);
                    if (!value_5)
                        value_6 = *(uint32 *)(arg_1 + value_3 + 16);
                    if (value_6) {
                        value_7 = *(uint32 *)(arg_1 + value_3 + 20);
                        if (arg_2 < value_7)
                            return result;
                        if (arg_2 - value_7 < value_6)
                            return result;
                        if (!value_13)
                            return result;
                        value_8 = *(uint32 *)(arg_1 + value_3 + 12);
                        if ((uint32)value_12 <= (uint32)value_8 || value_12 - value_8 < (uint64)value_6)
                            return result;
                        memcpy_import();
                    }
                    value_3 += 40LL;
                    value_4 -= 40LL;
                    if (!--value_2)
                        goto LABEL_19;
                }
            } else {
            LABEL_19:
                buffer_2[0] = value_13;
                LOW32(buffer_2[1]) = value_12;
                *(uint128 *)((char *)&buffer_2[1] + 4) = 0;
                *(uint128 *)((char *)&buffer_2[3] + 4) = 0;
                *(uint128 *)((char *)&buffer_2[5] + 4) = 0;
                *(uint128 *)((char *)&buffer_2[7] + 4) = 0;
                *(uint128 *)&buffer_2[9] = 0;
                copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
                return ((int64 (*)())map_and_relocate_pe)(arg_1, arg_2, (uint32)&wide_1, value_11, value_10, value_1, buffer_1[0]);
            }
        }
    }
    return result;
}

// Copies sections, applies relocations and resolves imports of a Windows file.
int64 map_and_relocate_pe(int64 arg_1, uint64 arg_2, int64 arg_3, int64 (*pointer_1)(uint64, uint64, uint64), int64 *pointer_2, int64 arg_4,
                          int64 arg_5, uint32 arg_6, int64 arg_7, int64 arg_8, int arg_9, uint64 arg_10, uint64 arg_11, int64 arg_12,
                          int64 arg_13, int64 arg_14, uint64 arg_15) {
    int64 value_1, value_7, result, value_18, value_19, value_20, value_27, value_28, value_32, value_33, value_34, value_35, value_36,
        value_38;
    int64 value_40, value_42, value_45, value_46, value_48, value_52, value_57, value_58, value_60, value_62, value_63, value_65, value_66,
        value_71;
    uint64 value_2, value_4, value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16,
        value_17;
    uint64 value_21, value_22, value_23, value_25, value_26, value_29, value_31, value_37, value_39, value_41, value_43, value_54, value_55,
        value_59;
    uint64 value_64, value_69, value_70;
    int value_3;
    bool value_24, value_56;
    uint32 value_30, value_44, value_47, value_49, value_50, value_51, value_53, value_61;
    int64 *pointer_3;
    int64 *pointer_4;
    uint64 *pointer_5;
    int64 *pointer_6;
    int64 (*value_67)(uint64, uint64, uint64);
    int64 (*value_68)(int64, uint64, uint64);

    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = AT(uint32, arg_3, 32);
    if (value_3 < 6 || (value_4 = AT(uint32, arg_3, 12) + 152LL, arg_2 < value_4) || arg_2 - value_4 <= 7) {
        value_7 = arg_5;
    LABEL_11:
        if (value_3 < 2)
            goto LABEL_32;
    } else {
        value_5 = AT(uint64, arg_1, value_4);
        value_6 = HIGH32(value_5);
        value_7 = arg_5;
        if (HIGH32(value_5)) {
            value_67 = pointer_1;
            value_8 = arg_6;
            result = 5;
            value_69 = (uint32)value_5;
            value_9 = arg_6 - (uint64)(uint32)value_5;
            if (arg_6 <= value_69 || value_9 < value_6 || !arg_5)
                return result;
            if ((uint32)value_6 >= 8) {
                value_66 = value_1;
                value_46 = arg_5 - AT(uint64, value_1, 24);
                value_47 = value_6;
                value_48 = arg_5;
                value_71 = arg_5 + value_69;
                value_61 = value_47;
                value_49 = value_47;
                value_50 = 0;
                value_63 = arg_1;
                while (1) {
                    value_51 = *(uint32 *)(value_71 + value_50 + 4);
                    if (value_51 < 8 || value_51 > value_49)
                        return 5;
                    pointer_4 = pointer_2;
                    if (value_51 >= 0xA) {
                        value_52 = AT(uint32, value_71, value_50);
                        value_53 = 8;
                        do {
                            value_54 = *(uint16 *)(value_71 + value_50 + value_53);
                            if (value_54 >= 0x1000) {
                                value_55 = value_52 + (value_54 & 0xFFF);
                                pointer_5 = (uint64 *)(value_48 + value_55);
                                if (value_8 - value_55 < 8)
                                    pointer_5 = 0;
                                if (value_8 <= value_55)
                                    pointer_5 = 0;
                                if ((value_54 & 0xF000) != 0xA000 || !pointer_5)
                                    return 5;
                                *pointer_5 += value_46;
                            }
                            value_56 = value_53 + 4 <= value_51;
                            value_53 += 2;
                        } while (value_56);
                    }
                    value_50 += value_51;
                    value_49 = value_61 - value_50;
                    pointer_2 = pointer_4;
                    arg_1 = value_63;
                    value_2 = arg_2;
                    if (value_61 - value_50 <= 7) {
                        value_1 = value_66;
                        value_3 = AT(uint32, value_66, 32);
                        value_7 = value_48;
                        pointer_1 = value_67;
                        goto LABEL_11;
                    }
                }
            }
            pointer_1 = value_67;
        }
    }
    value_10 = AT(uint32, value_1, 12) + 120LL;
    if (value_2 < value_10)
        goto LABEL_15;
    if (value_2 - value_10 < 8)
        goto LABEL_15;
    value_11 = AT(uint64, arg_1, value_10);
    if (!HIGH32(value_11))
        goto LABEL_15;
    value_68 = pointer_1;
    value_29 = (uint32)value_11;
    value_30 = arg_6;
    result = 6;
    if (arg_6 > value_29 && arg_6 - value_29 >= 0x14) {
        value_31 = arg_6;
        pointer_6 = pointer_2;
        value_65 = value_1;
        value_62 = arg_1;
        value_64 = value_2;
    LABEL_52:
        if (value_7) {
            value_32 = *(uint32 *)(value_7 + value_29 + 12);
            if (!*(uint32 *)(value_7 + value_29 + 12)) {
                value_3 = AT(uint32, value_1, 32);
            LABEL_15:
                if (value_3 >= 10) {
                    value_12 = AT(uint32, value_1, 12) + 184LL;
                    if (value_2 >= value_12 && value_2 - value_12 >= 8) {
                        value_13 = AT(uint64, arg_1, value_12);
                        if (HIGH32(value_13)) {
                            value_14 = (uint32)value_13;
                            result = 7;
                            if (arg_6 <= value_14)
                                return result;
                            if (arg_6 - value_14 < 0x28)
                                return result;
                            if (!value_7)
                                return result;
                            value_15 = value_2;
                            value_16 = AT(uint64, value_7, value_14);
                            value_17 = *(uint64 *)(value_7 + value_14 + 8);
                            if (value_17 < value_16)
                                return result;
                            value_18 = *(uint64 *)(value_7 + value_14 + 16);
                            if (value_18 - value_7 < (uint64)arg_6) {
                                arg_11 = value_17 - value_16;
                                if (value_17 == value_16) {
                                LABEL_25:
                                    arg_10 = value_16;
                                    arg_13 = value_18;
                                    value_19 = 0;
                                    if (*(uint64 *)(value_7 + value_14 + 24) - value_7 < (uint64)arg_6)
                                        value_19 = *(uint64 *)(value_7 + value_14 + 24);
                                    arg_14 = value_19;
                                    arg_12 = *(uint32 *)(value_7 + value_14 + 32);
                                    value_2 = value_15;
                                    goto LABEL_29;
                                }
                                if (value_16 - value_7 < arg_6) {
                                    result = 7;
                                    if (~value_7 + value_17 >= arg_6)
                                        return result;
                                    goto LABEL_25;
                                }
                            }
                            return 7;
                        }
                    }
                LABEL_29:
                    value_20 = AT(uint32, value_1, 12);
                    value_21 = 0;
                    if (value_2 >= value_20 + 136 && value_2 - (value_20 + 136) >= 8)
                        value_21 = *(uint64 *)(arg_1 + value_20 + 136);
                    goto LABEL_34;
                }
                if (value_3 >= 4)
                    goto LABEL_29;
            LABEL_32:
                if (value_3 <= 0) {
                    LOW32(value_26) = 0;
                    LOW32(value_23) = 0;
                LABEL_43:
                    arg_15 = JOIN64(value_26, value_23);
                    value_27 = AT(uint32, value_1, 8);
                    value_28 = value_27 + value_7;
                    result = 0;
                    if (arg_6 <= (uint32)value_27)
                        value_28 = 0;
                    if (!(uint32)value_27)
                        value_28 = 0;
                    arg_7 = value_28;
                    copy_memory(pointer_2, &arg_5, 0x58u);
                    return result;
                }
                value_20 = AT(uint32, value_1, 12);
                value_21 = 0;
            LABEL_34:
                value_22 = value_20 + 112;
                value_23 = 0;
                value_24 = value_2 < value_22;
                value_25 = value_2 - value_22;
                if (!value_24 && value_25 >= 8)
                    value_23 = AT(uint64, arg_1, value_22);
                value_26 = HIGH32(value_23);
                if (HIGH32(value_21) && arg_6 > (uint64)(uint32)value_21 && arg_6 - (uint64)(uint32)value_21 >= HIGH32(value_21) &&
                    value_7) {
                    arg_8 = value_7 + (uint32)value_21;
                    arg_9 = value_21 / 0xC00000000LL;
                }
                goto LABEL_43;
            }
            if (value_30 > (uint32)value_32) {
                value_33 = AT(uint32, value_7, value_29);
                value_59 = value_29;
                value_34 = *(uint32 *)(value_7 + value_29 + 16);
                value_35 = value_7;
                value_58 = value_7 + value_32;
                if (snprintf()) {
                    if (!(uint32)value_33)
                        value_33 = (uint32)value_34;
                    result = 6;
                    if (value_30 > (uint32)value_34 && value_31 - value_34 >= 8) {
                        value_7 = value_35;
                        pointer_3 = (int64 *)(value_35 + value_33);
                        if (value_31 - value_33 < 8)
                            pointer_3 = 0;
                        if (value_30 <= (uint32)value_33)
                            pointer_3 = 0;
                        value_36 = -8 - value_34;
                        value_37 = value_34 + 8;
                        value_38 = -8 - value_33;
                        value_39 = value_33 + 8;
                        while (value_7 && pointer_3) {
                            value_40 = *pointer_3;
                            if (!*pointer_3) {
                                value_29 = value_59 + 20;
                                value_31 = value_30;
                                value_1 = value_65;
                                if (value_30 > value_59 + 20) {
                                    pointer_2 = pointer_6;
                                    arg_1 = value_62;
                                    value_2 = value_64;
                                    if (value_30 - (value_59 + 20) >= 0x14)
                                        goto LABEL_52;
                                }
                                return result;
                            }
                            value_70 = value_37;
                            value_60 = value_36;
                            value_57 = value_38;
                            if (*pointer_3 < 0) {
                                value_42 = value_7;
                                value_44 = (uint16)value_40;
                                value_43 = 0;
                            } else {
                                value_41 = value_40 + 2;
                                if (value_31 <= value_41)
                                    return 6;
                                value_42 = value_7;
                                value_43 = value_7 + value_41;
                                value_44 = 0;
                                if (!snprintf())
                                    return 6;
                            }
                            value_45 = value_68(value_58, value_43, value_44);
                            if (!value_45)
                                return 6;
                            *(uint64 *)(value_42 + value_70 - 8) = value_45;
                            value_30 = arg_6;
                            value_7 = arg_5;
                            pointer_3 = (int64 *)(arg_5 + value_39);
                            if (value_57 + (uint64)arg_6 < 8)
                                pointer_3 = 0;
                            if (value_39 >= arg_6)
                                pointer_3 = 0;
                            result = 6;
                            if (value_70 < arg_6) {
                                value_37 = value_70 + 8;
                                value_39 += 8LL;
                                value_38 = value_57 - 8;
                                value_31 = arg_6;
                                value_36 = value_60 - 8;
                                if (value_60 + (uint64)arg_6 >= 8)
                                    continue;
                            }
                            return result;
                        }
                    }
                } else {
                    return 6;
                }
            }
        }
    }
    return result;
}

// Maps a Windows file into a given place after checking its size.
int64 load_pe_into_buffer(int64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 result, value_2;
    int value_1;
    char buffer_1[88];
    uint64 buffer_2[11];
    uint32 buffer_3[8];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    ((int64 (*)())memset)(buffer_3, 0, sizeof(buffer_3));
    value_2 = 0;
    result = parse_pe_headers(arg_1, arg_2, buffer_3);
    if (!(uint32)result) {
        result = 3;
        if (buffer_3[0] == arg_2) {
            *(uint128 *)&buffer_2[9] = 0;
            *(uint128 *)((char *)&buffer_2[7] + 4) = 0;
            *(uint128 *)((char *)&buffer_2[5] + 4) = 0;
            *(uint128 *)((char *)&buffer_2[3] + 4) = 0;
            *(uint128 *)((char *)&buffer_2[1] + 4) = 0;
            buffer_2[0] = arg_1;
            LOW32(buffer_2[1]) = buffer_3[0];
            copy_memory(buffer_1, buffer_2, sizeof(buffer_1));
            return ((int64 (*)())map_and_relocate_pe)(arg_1, arg_2, (uint32)buffer_3, arg_3, arg_4, value_1, buffer_1[0]);
        }
    }
    return result;
}

// Binary searches a module's exception table for the function of an address.
uint32 *find_function_table_entry(int64 arg_1, int arg_2) {
    uint32 value_1, value_2, value_3, value_4;
    int64 value_5;
    uint32 *pointer_1;
    uint32 *result;

    value_1 = arg_2 - *(uint32 *)arg_1;
    value_2 = AT(uint32, arg_1, 32);
    if (value_2) {
        value_3 = 0;
        value_4 = AT(uint32, arg_1, 32);
        do {
            value_5 = (value_3 + value_4) >> 1;
            if (*(uint32 *)(AT(uint64, arg_1, 24) + 12 * value_5 + 4) > value_1)
                value_4 = (value_3 + value_4) >> 1;
            else
                value_3 = value_5 + 1;
        } while (value_3 < value_4);
    } else {
        value_3 = 0;
    }
    if (value_3 >= value_2)
        return 0;
    pointer_1 = (uint32 *)(AT(uint64, arg_1, 24) + 12LL * value_3);
    result = 0;
    if (*pointer_1 <= value_1)
        return pointer_1;
    return result;
}

// Tells whether an address is the start of a function or lies in an executable section.
bool is_function_start_address(int64 *pointer_1, int64 arg_1) {
    int64 value_1, value_4, value_7, value_8;
    uint64 value_2, value_3, value_5, i;
    bool result;
    uint32 value_6, value_10;
    char value_9;
    uint16 value_11;
    uint32 *function_table_entry;
    uint8 buffer_1[16];

    value_1 = *pointer_1;
    value_2 = arg_1 - *pointer_1;
    function_table_entry = find_function_table_entry(pointer_1, arg_1);
    if (function_table_entry)
        return *function_table_entry == (uint32)value_2;
    value_3 = *((uint32 *)pointer_1 + 2);
    if (value_2 >= value_3)
        return 0;
    if ((uint32)parse_pe_headers(value_1, value_3, buffer_1))
        return 0;
    value_4 = value_11;
    if (!value_11)
        return 0;
    value_5 = value_10;
    for (i = value_3 - value_10;; i -= 40LL) {
        result = 0;
        if (value_5 > value_3 || i < 0x28)
            break;
        if ((uint32)value_2 >= *(uint32 *)(value_1 + value_5 + 12) &&
            (uint32)(value_2 - *(uint32 *)(value_1 + value_5 + 12)) < *(uint32 *)(value_1 + value_5 + 8)) {
            if ((*(uint8 *)(value_1 + value_5 + 39) & 0x20) != 0) {
                value_6 = value_2 + 8;
                if ((uint32)value_3 < (int)value_2 + 8)
                    value_6 = value_3;
                if (value_6 > (uint32)value_2) {
                    value_7 = (uint32)value_2;
                    value_8 = value_6;
                    while (1) {
                        value_9 = AT(uint8, value_1, value_7);
                        if (!value_9)
                            break;
                        if ((uint8)(value_9 - 127) <= 0xA0u)
                            return 1;
                        ++value_7;
                        result = 0;
                        if (value_8 == value_7)
                            return result;
                    }
                }
            }
            return 0;
        }
        value_5 += 40LL;
        if (!--value_4)
            return 0;
    }
    return result;
}

extern _UNKNOWN inside_45d74;

// Starts the export lookup when the module has not been marked without one. Careful: it goes on inside of
// another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 find_export_table_if_present(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!AT(uint32, arg_1, 84))
        continue_at(inside_45d74);
    return find_export_by_name((int64 *)arg_1, value_2, value_1);
}

// Searches a module's export table for a name or ordinal and returns the address.
int64 find_export_by_name(int64 *pointer_1, int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, result, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_15, value_16;
    int64 value_17, value_18, value_19;
    uint64 value_4, value_20;
    uint32 value_13, value_14;

    value_1 = *((uint32 *)pointer_1 + 2);
    value_2 = *((uint32 *)pointer_1 + 20);
    result = 0;
    if ((uint32)value_1 <= (uint32)value_2 || (uint64)(value_1 - value_2) < 0x28)
        return result;
    value_3 = *pointer_1;
    if (!*pointer_1)
        return 0;
    value_4 = *(uint32 *)(value_3 + value_2 + 24);
    value_5 = *(uint32 *)(value_3 + value_2 + 32);
    value_6 = value_3 + value_5;
    if ((uint64)(value_1 - value_5) >> 2 < value_4)
        value_6 = 0;
    if ((uint32)value_1 <= (uint32)value_5)
        value_6 = 0;
    value_7 = *(uint32 *)(value_3 + value_2 + 36);
    value_8 = value_3 + value_7;
    if ((uint64)(value_1 - value_7) >> 1 < value_4)
        value_8 = 0;
    if ((uint32)value_1 <= (uint32)value_7)
        value_8 = 0;
    value_9 = *(uint32 *)(value_3 + value_2 + 28);
    value_10 = value_3 + value_9;
    value_20 = *(uint32 *)(value_3 + value_2 + 20);
    if ((uint64)(value_1 - value_9) >> 2 < value_20)
        value_10 = 0;
    if ((uint32)value_1 <= (uint32)value_9)
        value_10 = 0;
    result = 0;
    if (!arg_1) {
        if (!value_10)
            return result;
        value_13 = *(uint32 *)(value_3 + value_2 + 16);
        if (arg_2 < value_13)
            return result;
        value_14 = arg_2 - value_13;
        if (value_14 >= (uint32)value_20)
            return result;
        value_15 = *(uint32 *)(value_10 + 4LL * value_14);
        if (*(uint32 *)(value_10 + 4LL * value_14)) {
            value_16 = value_15 + value_3;
            result = 0;
            if ((uint32)value_1 > (uint32)value_15)
                return value_16;
            return result;
        }
        return 0;
    }
    if (value_6 && value_8 && value_10 && (uint32)value_4) {
        value_18 = value_10;
        value_19 = *pointer_1;
        value_11 = 0;
        while (1) {
            if ((uint32)value_1 > *(uint32 *)(value_6 + 4 * value_11)) {
                if (snprintf()) {
                    if (!(uint32)strcmp()) {
                        value_12 = *(uint16 *)(value_8 + 2 * value_11);
                        if ((uint32)value_20 > (uint32)value_12)
                            break;
                    }
                }
            }
            if (value_4 == ++value_11)
                return 0;
        }
        value_17 = *(uint32 *)(value_18 + 4 * value_12);
        result = 0;
        if ((uint32)value_1 > (uint32)value_17)
            return value_17 + value_19;
    }
    return result;
}

// Walks the import table and asks a resolver for each function.
uint64 resolve_pe_imports(int64 arg_1, uint64 arg_2, int arg_3, int64 (*pointer_1)(uint64, int64), int64 arg_4) {
    uint64 result, value_2, value_3, value_4, value_6, value_9;
    int64 value_1, value_5, value_7;
    int value_10;
    uint32 buffer_1[8];
    int64 (*value_8)(uint64, int64);

    value_7 = arg_4;
    value_8 = pointer_1;
    value_10 = arg_3;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    value_5 = 0;
    result = parse_pe_headers(arg_1, arg_2, buffer_1);
    if (!(uint32)result && (int)value_5 >= 2) {
        result = buffer_1[3] + 120LL;
        if (arg_2 >= result && arg_2 - result >= 8) {
            value_9 = AT(uint64, arg_1, result);
            result = HIGH32(value_9);
            if (HIGH32(value_9)) {
                value_6 = (uint32)value_9;
                value_1 = 0;
                value_2 = arg_2;
                do {
                    result = value_6;
                    if (!(uint8)value_10)
                        result = convert_rva_to_file_offset(arg_1, arg_2, buffer_1, value_9);
                    if (result + value_1 > arg_2)
                        break;
                    if (value_2 - result < 0x14)
                        break;
                    result += arg_1;
                    value_3 = *(uint32 *)(value_1 + result + 12);
                    if (!*(uint32 *)(value_1 + result + 12))
                        break;
                    if (!(uint8)value_10) {
                        result = convert_rva_to_file_offset(arg_1, arg_2, buffer_1, value_3);
                        value_3 = result;
                    }
                    if (arg_2 > value_3) {
                        value_4 = arg_1 + value_3;
                        result = snprintf();
                        if (result)
                            result = value_8(value_4, value_7);
                    }
                    value_1 += 20;
                    value_2 -= 20LL;
                } while (value_1 != 5120);
            }
        }
    }
    return result;
}

// Probably: reads a PE data directory and checks its entries for a set value.
int has_pe_thread_local_data(int64 arg_1, uint64 arg_2, int64 arg_3) {
    int pe_headers, result;
    uint64 value_1, value_2, rva_to_file_offset, rva_to_file_offset_2, value_4, rva_to_file_offset_3, value_7;
    int64 value_3, strlen_2, value_5, value_6;
    uint32 buffer_1[8];

    value_6 = arg_3;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    value_5 = 0;
    pe_headers = parse_pe_headers(arg_1, arg_2, buffer_1);
    result = 0;
    if (!pe_headers && (int)value_5 > 0) {
        value_1 = buffer_1[3] + 112LL;
        result = 0;
        if (arg_2 >= value_1 && arg_2 - value_1 >= 8) {
            value_2 = AT(uint64, arg_1, value_1);
            if (!HIGH32(value_2))
                return 0;
            rva_to_file_offset = convert_rva_to_file_offset(arg_1, arg_2, buffer_1, value_2);
            result = 0;
            if (arg_2 >= rva_to_file_offset && arg_2 - rva_to_file_offset >= 0x28) {
                value_3 = *(uint32 *)(arg_1 + rva_to_file_offset + 24);
                rva_to_file_offset_2 = convert_rva_to_file_offset(arg_1, arg_2, buffer_1, *(uint32 *)(arg_1 + rva_to_file_offset + 32));
                strlen_2 = strlen();
                if (!value_3)
                    return 0;
                value_7 = strlen_2 + 1;
                value_4 = arg_2 - rva_to_file_offset_2;
                do {
                    result = 0;
                    if (rva_to_file_offset_2 > arg_2 || value_4 < 4)
                        break;
                    rva_to_file_offset_3 = convert_rva_to_file_offset(arg_1, arg_2, buffer_1, AT(uint32, arg_1, rva_to_file_offset_2));
                    if (arg_2 > rva_to_file_offset_3 && arg_2 - rva_to_file_offset_3 >= value_7 && !(uint32)strncasecmp())
                        return 1;
                    rva_to_file_offset_2 += 4LL;
                    value_4 -= 4LL;
                    result = 0;
                    --value_3;
                } while (value_3);
            }
        }
    }
    return result;
}

// Converts a relative address to a file offset using the section table.
uint64 convert_rva_to_file_offset(int64 arg_1, uint64 arg_2, int64 arg_3, uint32 arg_4) {
    uint64 result, value_2, value_3;
    int64 value_1;
    bool value_4;
    uint32 value_5;

    result = arg_2;
    value_1 = AT(uint16, arg_3, 20);
    if (AT(uint16, arg_3, 20)) {
        value_2 = AT(uint32, arg_3, 16);
        value_3 = result - value_2;
        do {
            value_4 = value_3 < 0x28;
            value_3 -= 40LL;
            if (value_2 > result || value_4)
                break;
            value_5 = arg_4 - *(uint32 *)(arg_1 + value_2 + 12);
            if (arg_4 >= *(uint32 *)(arg_1 + value_2 + 12) && value_5 < *(uint32 *)(arg_1 + value_2 + 16))
                return *(uint32 *)(arg_1 + value_2 + 20) + (uint64)value_5;
            value_2 += 40LL;
            --value_1;
        } while (value_1);
    }
    return result;
}

// Finds a mod file by name under mods and loads it.
int64 load_mod_by_name(uint8 *pointer_1) {
    int64 current_thread_block;
    uint32 mod_library;
    const char *buffer_1[5];

    if (pointer_1 && *pointer_1 && (find_mod_file_by_name((int64 *)buffer_1, pointer_1), buffer_1[0])) {
        current_thread_block = get_current_thread_block();
        mod_library = load_mod_library(buffer_1);
        switch_thread_block_start(current_thread_block);
    } else {
        return 0;
    }
    return mod_library;
}

// Loads a mod DLL once, records it and calls its vise_plugin_init if present.
int64 load_mod_library(const char **pointer_1) {
    int value_1, strstr_2, value_13;
    uint64 value_2, value_4;
    int64 value_3, value_7, value_8, value_9, value_10, value_11, value_12, strrchr_2;
    bool value_5;
    uint32 value_6;
    const char **pointer_2;
    char *text_1;
    const char *text_2;
    uint32 *pointer_3;
    const char *text_3;
    uint32 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    value_13 = 0;
    pointer_2 = pointer_1;
    value_1 = pe_loader_int_2a337c;
    value_2 = (uint32)pe_loader_int_2a337c;
    if (pe_loader_int_2a337c <= 0) {
        value_5 = 0;
    } else {
        if (!(uint32)strstr())
            return 0;
        value_3 = 1;
        text_1 = (char *)&pe_loader_data_2a33e0;
        do {
            value_4 = value_3;
            if (value_2 == value_3)
                break;
            strstr_2 = strstr();
            value_3 = value_4 + 1;
            text_1 += 96;
        } while (strstr_2);
        value_5 = value_4 < value_2;
        pointer_2 = pointer_1;
    }
    value_6 = 0;
    if ((uint32)value_2 == 32 || value_5)
        return value_6;
    pe_loader_int_2a337c = value_1 + 1;
    measure_text_length_import();
    text_2 = pointer_2[2];
    if (text_2)
        value_7 = *((uint64 *)text_2 + 2);
    else
        value_7 = *((uint64 *)pointer_2[1] + 12);
    if (value_7) {
        pointer_3 = (uint32 *)(text_2 + 24);
        value_8 = 0;
        if (!text_2)
            pointer_3 = (uint32 *)(pointer_2[1] + 104);
        LOW8(value_8) = text_2 != 0;
        resolve_pe_imports(value_7, *pointer_3, value_8, load_library_by_name, 0);
        text_2 = pointer_2[2];
    }
    if (text_2) {
        value_9 = *((uint64 *)text_2 + 2);
        text_3 = pointer_2[1];
    } else {
        text_3 = pointer_2[1];
        value_9 = *((uint64 *)text_3 + 12);
    }
    pointer_4 = (uint32 *)(text_3 + 104);
    if (text_2)
        pointer_4 = (uint32 *)(text_2 + 24);
    if (value_9) {
        value_10 = *pointer_4;
        if ((uint32)value_10 >= 0x11) {
            value_11 = value_10 - 16;
            while (*(uint8 *)value_9 != 118 ||
                   AT(uint64, value_9, 8) ^ 0x74696E695F6E6967LL | *(uint64 *)value_9 ^ 0x756C705F65736976LL | AT(uint8, value_9, 16)) {
                ++value_9;
                if (!--value_11)
                    goto LABEL_30;
            }
            ensure_vise_core_ready();
        }
    }
LABEL_30:
    value_12 = pe_loader_int_2a3f80;
    if (!(uint8)load_windows_dll(pointer_2))
        return 0;
    ++int_2a3374;
    LOW8(value_6) = 1;
    if (find_export_table_if_present((int64)&pe_loader_data_2a3f90 + 88 * value_12)) {
        strrchr_2 = strrchr();
        add_vise_plugin((int64)&pe_loader_data_2a3f90 + 88 * value_12, strrchr_2 + 1, value_13);
    }
    return value_6;
}

// Probably: tells whether an address falls in the game image or low host range.
const char *is_address_in_game_or_host(uint64 arg_1) {
    uint64 value_1;
    bool value_2;
    const char *result;

    value_1 = arg_1 - get_game_image_base();
    value_2 = value_1 < get_game_image_size();
    result = "VHST\x1B";
    LOW8(result) = value_2 || arg_1 < 0x48D000;
    return result;
}

// Tells whether an address is in the game image above the code area.
bool is_address_in_game_data_part(int64 arg_1) {
    uint64 value_1;

    value_1 = arg_1 - get_game_image_base();
    return value_1 < get_game_image_size() && (uint64)(arg_1 - get_game_image_base()) >= 0x5F41000;
}

// Stores optional callbacks and starts loading the mods.
int64 set_loader_hooks_and_start(void *pointer_1, int64 arg_1) {
    if (pointer_1) {
        pe_loader_pointer_1e9ab0 = pointer_1;
        pe_loader_long_1e9ab8 = arg_1;
    }
    return load_all_mods();
}

// Loads one plugin file and calls its start entry if successful.
int64 load_plugin_dll(int64 arg_1) {
    int64 value_1, result, strrchr_2;
    int value_2;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = pe_loader_int_2a3f80;
    result = load_windows_dll((uint64 *)arg_1);
    if ((uint8)result) {
        strrchr_2 = strrchr();
        return add_vise_plugin((int64)&pe_loader_data_2a3f90 + 88 * value_1, strrchr_2 + 1, value_2);
    }
    return result;
}

// Loads one DLL into memory, sets up its tables and calls DllMain.
int64 load_windows_dll(uint64 *pointer_1) {
    uint32 register_mod_slot_2;
    int64 value_1, value_7, strrchr_2, value_8, value_9, main_thread_block, strrchr_3;
    int value_2, pe_image, value_14, value_15;
    char value_3, value_5;
    uint8 value_4;
    bool value_6;
    char *text_1;
    char *i;
    uint64 *pointer_2;
    char *message;
    char *text;
    const char *text_2;
    void (**value_10)(int64, uint64, int64, uint64, uint64);
    void (*value_11)(int64, uint64, int64, uint64, uint64);
    void (**value_12)(int64, uint64, int64, uint64, uint64);
    uint32 *pointer_3;
    int64 (*value_13)(int64, uint32 *, int64, uint64, uint64);
    int buffer_1[11];

    register_mod_slot_2 = register_mod_slot(*pointer_1);
    enter_mod_context(buffer_1, register_mod_slot_2, 0);
    if (!register_mod_slot_2 || pe_loader_int_2a3f80 == 16) {
        LOW32(pointer_2) = 0;
        write_log_line_cc1cc("no room for %s", (const char *)*pointer_1);
        report_mod_not_running(register_mod_slot_2, "%d DLLs are in, no more fit", pe_loader_int_2a3f80);
        goto LABEL_32;
    }
    value_1 = pe_loader_int_2a3f80;
    text_1 = (char *)&pe_loader_data_2a4510 + 104 * pe_loader_int_2a3f80;
    copy_string_bounded_import();
    for (i = text_1;; ++i) {
        value_2 = (uint8)*i;
        value_3 = 92;
        if (value_2 == 47)
            goto LABEL_10;
        if (!*i)
            break;
        value_4 = value_2 - 65;
        value_5 = value_2 | 0x20;
        if ((uint8)value_2 == 92)
            LOW8(value_2) = 47;
        value_6 = value_4 < 0x1Au;
        value_3 = value_5;
        if (!value_6)
            value_3 = value_2;
    LABEL_10:
        *i = value_3;
    }
    value_7 = 88 * value_1;
    pointer_2 = (uint64 *)((char *)&pe_loader_data_2a3f90 + value_7);
    strrchr_2 = strrchr();
    value_8 = pointer_1[2];
    if (!value_8) {
        strrchr_3 = strrchr_2;
        pe_image = load_pe_image(*(uint64 *)(pointer_1[1] + 96LL), *(uint32 *)(pointer_1[1] + 104LL),
                                 (int64)pe_loader_pointer_1e9ab0 + pe_loader_long_2a4b90, pe_loader_long_1e9ab8 - pe_loader_long_2a4b90,
                                 (int64)resolve_import_or_stub, (int64)&pe_loader_data_2a3f90 + value_7);
        if (pe_image)
            goto LABEL_17;
        pe_loader_long_2a4b90 += (*(uint32 *)((char *)&pe_loader_data_2a3f90 + value_7 + 8) + 4095) & 0xFFFFF000;
    LABEL_20:
        if ((uint8)register_module_thread_storage((int64)&pe_loader_data_2a3f90 + value_7) &&
            (text_2 = (const char *)(strrchr_3 + 1), (uint8)add_loaded_module())) {
            set_mod_module(register_mod_slot_2, (int64)&pe_loader_data_2a3f90 + value_7);
            ++pe_loader_int_2a3f80;
            main_thread_block = get_main_thread_block();
            if ((uint8)switch_thread_block_start(main_thread_block)) {
                value_10 = *(void (***)(int64, uint64, int64, uint64, uint64))((char *)&pe_loader_data_2a3f90 + value_7 + 72);
                if (value_10) {
                    value_11 = *value_10;
                    if (*value_10) {
                        value_12 = value_10 + 1;
                        do {
                            value_11(main_thread_block, value_12, 1, *pointer_2, 0);
                            value_11 = *value_12++;
                        } while (value_11);
                    }
                }
                pointer_3 = (uint32 *)((char *)&pe_loader_data_2a3f90 + value_7 + 8);
                value_13 = *(int64(**)(int64, uint32 *, int64, uint64, uint64))((char *)&pe_loader_data_2a3f90 + value_7 + 16);
                if (value_13) {
                    value_14 = value_13(main_thread_block, pointer_3, 1, *pointer_2, 0);
                    value_15 = *pointer_3 >> 10;
                    if (!value_14) {
                        LOW32(pointer_2) = 0;
                        write_log_line_cc1cc("%s: %u KB, DllMain %s", text_2, value_15, aSaysNo);
                        report_mod_not_running(register_mod_slot_2, aItsDllmainSays);
                        goto LABEL_32;
                    }
                } else {
                    value_15 = *pointer_3 >> 10;
                }
                write_log_line_cc1cc("%s: %u KB, DllMain %s", text_2, value_15, aOk);
                mark_mod_slot_finished(register_mod_slot_2);
                LOW8(pointer_2) = 1;
                goto LABEL_32;
            }
            text = aGsCannotBeSet;
        } else {
            text = aNoRoomForMoreM;
        }
    LABEL_31:
        LOW32(pointer_2) = 0;
        report_mod_not_running(register_mod_slot_2, text);
        goto LABEL_32;
    }
    value_9 = AT(uint64, value_8, 16);
    if (!value_9) {
        text = aTheLoaderFound;
        goto LABEL_31;
    }
    strrchr_3 = strrchr_2;
    pe_image = load_pe_into_buffer(value_9, AT(uint32, value_8, 24), (int)resolve_import_or_stub, (int)&pe_loader_data_2a3f90 + value_7);
    if (!pe_image)
        goto LABEL_20;
LABEL_17:
    message = get_message_by_index(pe_image);
    LOW32(pointer_2) = 0;
    report_mod_not_running(register_mod_slot_2, "%s", message);
LABEL_32:
    leave_mod_context(buffer_1);
    return (uint32)pointer_2;
}

// Adds a module's thread-local data and copies it for all threads.
int64 register_module_thread_storage(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_5, i, value_6;
    int value_4;

    LOW8(value_1) = 1;
    if (AT(uint64, arg_1, 64)) {
        if (int_35d4d8 != 16) {
            pe_loader_data_35d4e0[int_35d4d8] = arg_1;
            value_2 = 0;
            while (1) {
                value_3 = ((int64 *)&long_35d3d0)[value_2];
                if (value_3) {
                    if (AT(uint8, value_3, 7836) && !copy_thread_storage_for_block(value_3, int_35d4d8))
                        break;
                }
                if (++value_2 == 32) {
                    value_4 = int_35d4d8++;
                    **(uint32 **)(arg_1 + 64) = value_4;
                    return value_1;
                }
            }
            value_5 = int_35d4d8;
            for (i = 0; i != 32; ++i) {
                value_6 = ((int64 *)&long_35d3d0)[i];
                if (value_6 && AT(uint8, value_6, 7836)) {
                    free();
                    *(uint64 *)(value_6 + 8 * value_5 + 6656) = 0;
                }
            }
        }
        return 0;
    }
    return value_1;
}

// Allocates one thread block's copy of a module's thread-local data.
char copy_thread_storage_for_block(int64 arg_1, int arg_2) {
    int64 value_1;
    uint64 value_2, value_3, malloc_2, malloc_3;

    value_1 = pe_loader_data_35d4e0[arg_2];
    value_2 = AT(uint64, value_1, 48);
    if (value_2 > 0x4000000)
        return 0;
    value_3 = AT(uint64, value_1, 56);
    if (value_3 > 0x4000000)
        return 0;
    malloc_2 = malloc(value_2 + value_3 + 16);
    if (!malloc_2)
        return 0;
    malloc_3 = malloc_2;
    memcpy_import();
    memset();
    *(uint64 *)(arg_1 + 8LL * arg_2 + 6656) = malloc_3;
    return 1;
}

extern _UNKNOWN inside_6a622;

// Returns when no module has thread data, else calls the callbacks. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 call_tls_callbacks_start(void) {
    uint32 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (int_35d4d8 <= 0)
        continue_at(inside_6a622);
    return call_module_tls_callbacks(value_1);
}

// Calls every module's thread callbacks with a reason code.
int64 call_module_tls_callbacks(uint32 arg_1) {
    int64 value_1, result;
    int current_caller_mod;
    void (**value_2)(int *, uint64, uint64, uint64, uint64);
    void (*value_3)(int *, uint64, uint64, uint64, uint64);
    void (**value_4)(int *, uint64, uint64, uint64, uint64);
    int buffer_1[9];

    value_1 = 0;
    do {
        current_caller_mod = find_current_caller_mod();
        enter_mod_context(buffer_1, current_caller_mod, 2);
        value_2 = *(void (***)(int *, uint64, uint64, uint64, uint64))(*((uint64 *)&pe_loader_data_35d4e0 + value_1) + 72LL);
        if (value_2) {
            value_3 = *value_2;
            if (*value_2) {
                value_4 = value_2 + 1;
                do {
                    value_3(buffer_1, value_4, arg_1, **((uint64 **)&pe_loader_data_35d4e0 + value_1), 0);
                    value_3 = *value_4++;
                } while (value_3);
            }
        }
        leave_mod_context(buffer_1);
        ++value_1;
        result = int_35d4d8;
    } while (value_1 < int_35d4d8);
    return result;
}

// Finds a built-in module by name and runs its load hook.
int64 load_builtin_module_by_name(int64 arg_1) {
    uint32 value_1;
    int64 value_2;
    char ***pointer_1;
    char **pointer_2;

    value_1 = -1;
    if (arg_1) {
        value_2 = 0;
        while (1) {
            pointer_1 = pe_loader_pointer_1ea7f0[value_2];
            if (find_name_in_export_table(pointer_1, arg_1))
                break;
            if (++value_2 == 32)
                return value_1;
        }
        pointer_2 = pointer_1[2];
        if (pointer_2)
            return ((uint8 (*)(int64))pointer_2)(arg_1);
        else
            return 1;
    }
    return value_1;
}

// Calls the periodic and change hooks of the built-in modules.
char **update_builtin_modules(void) {
    int value_1, value_2;
    int64 i, j;
    char **result;
    char **pointer_1;

    value_1 = pe_loader_int_35e980;
    value_2 = int_203d58;
    if (pe_loader_int_35e980 != int_203d58) {
        pe_loader_int_35e980 = int_203d58;
        report_memory_table_stats();
    }
    result = (char **)forward_to_game_query_118d70();
    if ((uint8)result) {
        for (i = 0; i != 32; ++i) {
            if (value_1 != value_2) {
                result = pe_loader_pointer_1ea7f0[i][4];
                if (result)
                    result = (char **)((int64 (*)(void))result)();
            }
        }
    } else {
        pointer_1 = (char **)pe_loader_long_1ea7e0;
        result = (char **)get_frame_count();
        if (pointer_1 != result) {
            pe_loader_long_1ea7e0 = get_frame_count();
            for (j = 0; j != 32; ++j) {
                result = pe_loader_pointer_1ea7f0[j][3];
                if (result)
                    result = (char **)((int64 (*)(void))result)();
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_6ac13;

// Builds the export list once and returns it. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 get_builtin_export_list_cached(void) {
    if (pe_loader_long_35e990)
        continue_at(inside_6ac13);
    return (int64)build_builtin_export_list();
}

// Collects the functions of all built-in modules into one list.
int64 *build_builtin_export_list(void) {
    uint64 value_1, value_2, value_4;
    int64 i, value_3;
    char ***pointer_1;
    char *text_1;

    value_1 = 0;
    for (i = 0; i != 32; ++i) {
        pointer_1 = pe_loader_pointer_1ea7f0[i];
        if (pointer_1[1] && value_1 <= 0x18F) {
            text_1 = (char *)&pe_loader_data_35e9a0 + 16 * value_1;
            value_2 = 1;
            value_3 = 0;
            value_4 = value_1;
            do {
                value_1 = value_4 + 1;
                *(uint128 *)&text_1[value_3 * 8] = *(uint128 *)&(*pointer_1)[value_3];
                if (value_2 >= (uint64)pointer_1[1])
                    break;
                value_3 += 2;
                ++value_2;
            } while (value_4++ < 0x18F);
        }
    }
    pe_loader_long_35e988 = (int64)&pe_loader_data_35e9a0;
    pe_loader_long_35e990 = value_1;
    return &pe_loader_long_35e988;
}

// Picks a failure result for a missing function by its library and name.
int64 answer_missing_import_call(int64 arg_1, uint8 *pointer_1) {
    int64 value_1, value_2, value_4;
    int strcasecmp_2, strcasecmp_3;
    bool value_3;

    if (!match_name_in_prefix_table(pointer_1, pe_loader_pointer_1f3f50) ||
        (value_1 = 3221225474LL, *pointer_1 == 78) && pointer_1[1] == 67) {
        if ((uint32)strcasecmp()) {
            value_1 = 120;
            if ((uint32)strcasecmp() && (uint32)strcasecmp()) {
                value_2 = 0;
                do {
                    strlen();
                    strcasecmp_2 = strcasecmp();
                    if (!strcasecmp_2)
                        break;
                    value_3 = value_2 == 160;
                    value_2 += 8;
                } while (!value_3);
                if (!strcasecmp_2)
                    return 2147500033LL;
                value_4 = 0;
                do {
                    strlen();
                    strcasecmp_3 = strcasecmp();
                    if (!strcasecmp_3)
                        break;
                    value_3 = value_4 == 72;
                    value_4 += 8;
                } while (!value_3);
                if (!strcasecmp_3)
                    return 2147500033LL;
                value_1 = 120;
                if (starts_with_prefix(arg_1, aOleaut32) &&
                    (starts_with_prefix(pointer_1, aVar) || starts_with_prefix(pointer_1, aLoadtypelib) ||
                     starts_with_prefix(pointer_1, aDispatch))) {
                    return 2147500033LL;
                } else if (match_name_in_prefix_table(arg_1, pe_loader_pointer_1f4070)) {
                    if (starts_with_prefix(pointer_1, aGet)) {
                        return 0;
                    } else {
                        value_1 = 0;
                        if (!starts_with_prefix(pointer_1, aInet))
                            return 0xFFFFFFFFLL;
                    }
                } else if (!match_name_in_short_list(arg_1)) {
                    if (!starts_with_prefix(arg_1, aWinmm) ||
                        (value_1 = 8, !starts_with_prefix(pointer_1, aWave_0)) && !starts_with_prefix(pointer_1, aMidi) &&
                            !starts_with_prefix(pointer_1, aJoy) && !starts_with_prefix(pointer_1, aTime) &&
                            !starts_with_prefix(pointer_1, aMci) && !starts_with_prefix(pointer_1, aAux) &&
                            !starts_with_prefix(pointer_1, aMixer)) {
                        if (match_name_in_six_list(arg_1)) {
                            if ((uint64)strlen() < 3) {
                                return 0;
                            } else {
                                value_1 = 40;
                                if ((uint32)strcmp())
                                    return 0;
                            }
                        } else {
                            return -(int64)match_name_in_pair_list(pointer_1);
                        }
                    }
                }
            }
        } else {
            return 2148073513LL;
        }
    }
    return value_1;
}

// Tells whether a name starts with one of the listed words.
bool match_name_in_prefix_table(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int strcasecmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strlen();
        strcasecmp_2 = strcasecmp();
        if (!strcasecmp_2)
            break;
        value_2 = value_1 == 16;
        value_1 += 8;
    } while (!value_2);
    return strcasecmp_2 == 0;
}

// Probably: compares a name with a prefix and reports a match.
bool starts_with_prefix(int64 arg_1, int64 arg_2) {
    strlen();
    return (uint32)strcasecmp() == 0;
}

// Checks a name against a short list of four prefixes.
bool match_name_in_short_list(int64 arg_1) {
    int64 value_1;
    int strcasecmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strlen();
        strcasecmp_2 = strcasecmp();
        if (!strcasecmp_2)
            break;
        value_2 = value_1 == 24;
        value_1 += 8;
    } while (!value_2);
    return strcasecmp_2 == 0;
}

// Checks a name against a list of six prefixes.
bool match_name_in_six_list(int64 arg_1) {
    int64 value_1;
    int strcasecmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strlen();
        strcasecmp_2 = strcasecmp();
        if (!strcasecmp_2)
            break;
        value_2 = value_1 == 40;
        value_1 += 8;
    } while (!value_2);
    return strcasecmp_2 == 0;
}

// Checks a name against a list of two prefixes.
bool match_name_in_pair_list(int64 arg_1) {
    int64 value_1;
    int strcasecmp_2;
    bool value_2;

    value_1 = 0;
    do {
        strlen();
        strcasecmp_2 = strcasecmp();
        if (!strcasecmp_2)
            break;
        value_2 = value_1 == 8;
        value_1 += 8;
    } while (!value_2);
    return strcasecmp_2 == 0;
}

// Returns a stub for a missing import and records its library and name.
char *create_missing_import_stub(int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, value_4;
    char value_2;
    char *result;
    char value_5; // di^1
    int64 value_6;
    int64 value_7;
    int value_8;

    value_1 = pe_loader_int_3d9d38;
    value_2 = BYTE1(pe_loader_int_3d9d38);
    if (pe_loader_int_3d9d38 <= 0) {
    LABEL_8:
        value_5 = value_2;
        pe_loader_int_3d9d38 = value_1 + 1;
        value_6 = 24 * value_1;
        *(uint64 *)((char *)&pe_loader_data_3d9d40 + value_6) = arg_1;
        *(uint64 *)((char *)&pe_loader_data_3d9d40 + value_6 + 8) = arg_2;
        *(uint64 *)((char *)&pe_loader_data_3d9d40 + value_6 + 16) = 0;
        result = (char *)&pe_loader_data_3dcd40 + 24 * value_1;
        *result = -71;
        result[1] = value_1;
        result[2] = value_5;
        AT(uint64, result, 3) = 637468672;
        AT(uint64, result, 11) = report_missing_import_call;
    } else {
        value_7 = pe_loader_int_3d9d38;
        value_8 = pe_loader_int_3d9d38;
        value_3 = 24LL * (uint32)pe_loader_int_3d9d38;
        value_4 = 0;
        do {
            if (!(uint32)strcmp() && !(uint32)strstr())
                return (char *)&pe_loader_data_3dcd40 + value_4;
            value_4 += 24;
        } while (value_3 != value_4);
        value_2 = BYTE1(value_8);
        value_1 = value_7;
        if (value_8 != 512)
            goto LABEL_8;
        return 0;
    }
    return result;
}

// Logs the first call of a missing function and returns a failure result. Careful: this C does not know where
// the original gets edx from; the ELF uses the exact code.
int64 PC_CALL report_missing_import_call(int64 arg_1) {
    int64 value_1, value_2, thread_block_pointer, value_4, answer_missing_import_call_2;
    uint64 value_3;
    int value_5;
    int64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_1 = 3LL * (uint32)arg_1;
    if (LOW32(long_203d40[0])) {
        value_2 = long_203d68;
        thread_block_pointer = get_thread_block_pointer();
        value_3 = 0;
        if (value_2 == thread_block_pointer)
            value_3 = long_203d40[0] & 0x3F;
    } else {
        value_3 = 0;
    }
    pointer_1 = (int64 *)((char *)&pe_loader_data_3d9d40 + 8 * value_1);
    value_4 = pointer_1[2];
    if (!_bittest64(&value_4, value_3)) {
        *((uint64 *)&pe_loader_data_3d9d40 + value_1 + 2) = (1LL << value_3) | value_4;
        write_log_line_cc1cc("MISSING %s!%s: the mod called it", (const char *)*pointer_1,
                             *((const char **)&pe_loader_data_3d9d40 + value_1 + 1));
    }
    answer_missing_import_call_2 = answer_missing_import_call(*pointer_1, *((uint8 **)&pe_loader_data_3d9d40 + value_1 + 1));
    if (value_5)
        *(uint32 *)(get_current_thread_block() + 7820) = value_5;
    return answer_missing_import_call_2;
}

extern _UNKNOWN inside_d042d;

// Adds a module record to the list of at most 48. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 add_loaded_module(void) {
    int64 result;
    const void *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    if (int_3e0ac0 == 48)
        continue_at(inside_d042d);
    LOW8(result) = copy_module_record(pointer_1);
    return result;
}

// Copies a 72-byte record into the next slot of the module list. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
bool copy_module_record(const void *pointer_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    int_3e0ac0 = value_1 + 1;
    copy_memory((char *)&data_3dfd40 + 72 * value_1, pointer_1, 0x48u);
    return (uint32)value_1 != 48;
}

// Finds a loaded module by name, mapping API set and game executable names.
uint64 *find_loaded_module_by_name(char *text_1) {
    int64 value_1, module_base_name, value_3, value_4, value_5, value_6, value_7;
    int strcasecmp_2;
    uint64 *value_2;

    if (!(uint32)strcasecmp() || !(uint32)strcasecmp()) {
        value_1 = 1;
        while (1) {
            strlen();
            if (!(uint32)strcasecmp())
                break;
            value_1 += 2;
            if (value_1 == 21)
                goto LABEL_8;
        }
        text_1 = pe_loader_pointer_1f4220[value_1];
    }
LABEL_8:
    module_base_name = get_module_base_name(text_1, &value_5);
    value_7 = (uint32)int_3e0ac0;
    if (int_3e0ac0 <= 0) {
    LABEL_13:
        if ((uint64)strlen() < 5 || (uint32)strstr())
            return 0;
        if ((uint32)strcasecmp()) {
            strcasecmp_2 = strcasecmp();
            value_2 = 0;
            value_4 = value_7;
            if (strcasecmp_2 || (int)value_7 <= 0)
                return value_2;
        } else {
            value_4 = value_7;
            if ((int)value_7 <= 0)
                return 0;
        }
        value_2 = &data_3dfd40;
        while ((uint32)strcmp()) {
            value_2 += 9;
            if (!--value_4)
                return 0;
        }
        return value_2;
    }
    value_2 = &data_3dfd40;
    value_3 = value_7;
    while (get_module_base_name(*value_2, &value_6) != module_base_name || (uint32)strcasecmp()) {
        value_2 += 9;
        if (!--value_3)
            goto LABEL_13;
    }
    return value_2;
}

// Returns the file name part of a path and its length without extension.
int64 get_module_base_name(int64 arg_1, int64 *pointer_1) {
    int64 value_1, i, strrchr_2;
    int value_2;

    value_1 = arg_1;
    for (i = arg_1 + 1;; ++i) {
        value_2 = *(uint8 *)(i - 1);
        if (value_2 != 47 && value_2 != 92)
            break;
        value_1 = i;
    LABEL_7:;
    }
    if (*(uint8 *)(i - 1))
        goto LABEL_7;
    *pointer_1 = value_1;
    strrchr_2 = strrchr();
    if (strrchr_2)
        return strrchr_2 - value_1;
    else
        return strlen();
}

// Returns the loaded module record that contains an address. Careful: this C does not know where the original
// gets rdi from; the ELF uses the exact code.
int64 find_module_by_address(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (int_3e0ac0 <= 0)
        return 0;
    else
        return (int64)search_module_ranges(value_2, value_3, value_1, (uint32)int_3e0ac0);
}

// Walks the module records looking for one whose range holds an address.
uint64 *search_module_ranges(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 *result;

    for (result = &data_3dfd40; (uint64)(arg_1 - result[2]) >= result[3]; result += 9) {
        if (!--arg_4)
            return 0;
    }
    return result;
}

extern _UNKNOWN inside_d0686;

// Marks the module containing an address. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 flag_module_at_address(void) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (int_3e0ac0 <= 0)
        continue_at(inside_d0686);
    return (int64)set_module_flag_by_range(value_1);
}

// Sets the flag byte of the module whose range holds an address.
char *set_module_flag_by_range(int64 arg_1) {
    char *result;
    uint64 *pointer_1;
    char *text_1;

    pointer_1 = &pe_loader_data_3dfd58;
    text_1 = 0;
    while ((uint64)(arg_1 - *(pointer_1 - 1)) >= *pointer_1) {
        ++text_1;
        pointer_1 += 9;
        if (result == text_1)
            return result;
    }
    result = pe_loader_data_3e0ad0;
    pe_loader_data_3e0ad0[(uint64)text_1] = 1;
    return result;
}

extern _UNKNOWN inside_d06d6;

// Tells whether the module at an address has its flag set. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 is_module_at_address_flagged(void) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (int_3e0ac0 <= 0)
        continue_at(inside_d06d6);
    LOW8(result) = check_module_flag_by_range(value_1, value_2, (uint32)int_3e0ac0);
    return result;
}

// Finds the module by address and reads its flag byte.
bool check_module_flag_by_range(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    bool result;
    uint8 *pointer_1;

    pointer_1 = &pe_loader_data_3dfd70;
    value_1 = 0;
    while ((uint64)(arg_1 - *((uint64 *)pointer_1 - 4)) >= *((uint64 *)pointer_1 - 3)) {
        ++value_1;
        pointer_1 += 72;
        if (arg_3 == value_1)
            return result;
    }
    if (*((uint64 *)pointer_1 - 2)) {
        if (!*pointer_1)
            return pe_loader_data_3e0ad0[value_1] != 0;
    }
    return result;
}

extern _UNKNOWN inside_d0715;

// Returns the n-th counted module record. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 get_loaded_mod_by_index(int arg_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1 < 0 || int_3e0ac0 <= 0)
        continue_at(inside_d0715);
    return (int64)walk_to_nth_module(arg_1, value_2, value_1, (uint32)int_3e0ac0);
}

// Skips unused and built-in records to reach the n-th module.
char *walk_to_nth_module(int arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    uint64 value_1;
    char *result;

    result = (char *)&data_3dfd40;
    value_1 = 0;
    while (1) {
        if (*((uint64 *)result + 4)) {
            if (!result[48] && arg_1-- == 0)
                break;
        }
        ++value_1;
        result += 72;
        if (value_1 >= arg_4)
            return 0;
    }
    return result;
}

// Probably: counts module records by asking for one index after another.
int64 count_loaded_mods(void) {
    uint32 value_1;

    value_1 = -1;
    do
        ++value_1;
    while (get_loaded_mod_by_index(value_1));
    return value_1;
}

// Looks up a function by name in one table of name and address pairs.
int64 find_name_in_export_table(uint64 *pointer_1, int64 arg_1) {
    int64 value_1, value_2;
    int64 *pointer_2;

    value_1 = pointer_1[1];
    if (!value_1)
        return 0;
    pointer_2 = (int64 *)(*pointer_1 + 8LL);
    value_2 = 0;
    while ((uint32)strcmp()) {
        pointer_2 += 2;
        if (!--value_1)
            return value_2;
    }
    return *pointer_2;
}

// Looks up a function name in all built-in export tables, building them once.
int64 find_builtin_windows_function(int64 arg_1) {
    int64 value_1, result, value_3, i, strlen_2;
    bool value_2;
    uint8 buffer_1[112];

    if (!pe_loader_byte_3e17b8) {
        pe_loader_long_3e1640[0] = (int64)get_fiber_export_table();
        pe_loader_long_3e1648 = (int64)get_direct3d_export_table();
        pe_loader_long_3e1650 = (int64)get_volume_export_table();
        pe_loader_long_3e1658 = (int64)get_locale_export_table();
        pe_loader_long_3e1660 = (int64)get_file_export_table();
        pe_loader_long_3e1668 = (int64)get_system_info_export_table();
        pe_loader_long_3e1670 = (int64)get_resource_export_table();
        pe_loader_long_3e1678 = (int64)get_synchronization_export_table();
        pe_loader_long_3e1680 = (int64)get_thread_pool_export_table();
        pe_loader_long_3e1688 = (int64)get_environment_export_table();
        pe_loader_long_3e1690 = (int64)get_format_message_export_table();
        pe_loader_long_3e1698 = (int64)get_console_export_table();
        pe_loader_long_3e16a0 = (int64)get_file_export_table_bdaba();
        pe_loader_long_3e16a8 = (int64)&pe_loader_pointer_1f4208;
        pe_loader_long_3e16b0 = (int64)get_kernel_misc_export_table();
        pe_loader_long_3e16b8 = (int64)get_cpp_library_table();
        pe_loader_long_3e16c0 = (int64)get_thread_export_table();
        pe_loader_long_3e16c8 = (int64)get_crt_print_export_table();
        pe_loader_long_3e16d0 = (int64)get_math_export_table();
        pe_loader_long_3e16d8 = (int64)get_complex_export_table();
        pe_loader_long_3e16e0 = (int64)get_multibyte_export_table();
        pe_loader_long_3e16e8 = (int64)get_string_export_table();
        pe_loader_long_3e16f0 = (int64)get_overlapped_export_table();
        pe_loader_long_3e16f8 = (int64)get_stream_export_table();
        pe_loader_long_3e1700 = (int64)get_cpp_runtime_export_table();
        pe_loader_long_3e1708 = (int64)get_c_runtime_export_table();
        pe_loader_long_3e1710 = (int64)get_random_export_table();
        pe_loader_long_3e1718 = (int64)get_locale_export_table_f1d49();
        pe_loader_long_3e1720 = (int64)get_window_export_table();
        pe_loader_long_3e1728 = (int64)get_keyboard_export_table();
        pe_loader_long_3e1730 = (int64)get_gdi_export_table();
        pe_loader_long_3e1738 = (int64)get_gdiplus_export_table();
        pe_loader_long_3e1740 = (int64)get_gdiplus_text_export_table();
        pe_loader_long_3e1748 = (int64)get_directory_export_table();
        pe_loader_long_3e1750 = (int64)get_resource_export_table_df5f9();
        pe_loader_long_3e1758 = (int64)get_format_export_table();
        pe_loader_long_3e1760 = (int64)get_time_locale_export_table();
        pe_loader_long_3e1768 = (int64)get_profile_export_table();
        pe_loader_long_3e1770 = (int64)get_file_mapping_export_table();
        pe_loader_long_3e1778 = (int64)get_bcrypt_export_table();
        pe_loader_long_3e1780 = (int64)get_sound_export_table();
        pe_loader_long_3e1788 = (int64)get_dll_export_table();
        pe_loader_long_3e1790 = (int64)get_gdi_text_export_table();
        pe_loader_long_3e1798 = (int64)get_refused_functions_export_table();
        pe_loader_long_3e17a0 = (int64)get_ansi_export_table();
        pe_loader_long_3e17a8 = (int64)get_module_export_table();
        pe_loader_long_3e17b0 = (int64)get_time_export_table();
        pe_loader_byte_3e17b8 = 1;
    }
    value_1 = 0;
    do {
        result = find_name_in_export_table((uint64 *)pe_loader_long_3e1640[value_1], arg_1);
        if (result)
            break;
        value_2 = value_1++ == 46;
    } while (!value_2);
    if (!result) {
        if (make_wide_function_name(arg_1, buffer_1)) {
            if (!pe_loader_byte_3e1938) {
                pe_loader_long_3e17c0[0] = (int64)get_fiber_export_table();
                pe_loader_long_3e17c8 = (int64)get_direct3d_export_table();
                pe_loader_long_3e17d0 = (int64)get_volume_export_table();
                pe_loader_long_3e17d8 = (int64)get_locale_export_table();
                pe_loader_long_3e17e0 = (int64)get_file_export_table();
                pe_loader_long_3e17e8 = (int64)get_system_info_export_table();
                pe_loader_long_3e17f0 = (int64)get_resource_export_table();
                pe_loader_long_3e17f8 = (int64)get_synchronization_export_table();
                pe_loader_long_3e1800 = (int64)get_thread_pool_export_table();
                pe_loader_long_3e1808 = (int64)get_environment_export_table();
                pe_loader_long_3e1810 = (int64)get_format_message_export_table();
                pe_loader_long_3e1818 = (int64)get_console_export_table();
                pe_loader_long_3e1820 = (int64)get_file_export_table_bdaba();
                pe_loader_long_3e1828 = (int64)&pe_loader_pointer_1f4208;
                pe_loader_long_3e1830 = (int64)get_kernel_misc_export_table();
                pe_loader_long_3e1838 = (int64)get_cpp_library_table();
                pe_loader_long_3e1840 = (int64)get_thread_export_table();
                pe_loader_long_3e1848 = (int64)get_crt_print_export_table();
                pe_loader_long_3e1850 = (int64)get_math_export_table();
                pe_loader_long_3e1858 = (int64)get_complex_export_table();
                pe_loader_long_3e1860 = (int64)get_multibyte_export_table();
                pe_loader_long_3e1868 = (int64)get_string_export_table();
                pe_loader_long_3e1870 = (int64)get_overlapped_export_table();
                pe_loader_long_3e1878 = (int64)get_stream_export_table();
                pe_loader_long_3e1880 = (int64)get_cpp_runtime_export_table();
                pe_loader_long_3e1888 = (int64)get_c_runtime_export_table();
                pe_loader_long_3e1890 = (int64)get_random_export_table();
                pe_loader_long_3e1898 = (int64)get_locale_export_table_f1d49();
                pe_loader_long_3e18a0 = (int64)get_window_export_table();
                pe_loader_long_3e18a8 = (int64)get_keyboard_export_table();
                pe_loader_long_3e18b0 = (int64)get_gdi_export_table();
                pe_loader_long_3e18b8 = (int64)get_gdiplus_export_table();
                pe_loader_long_3e18c0 = (int64)get_gdiplus_text_export_table();
                pe_loader_long_3e18c8 = (int64)get_directory_export_table();
                pe_loader_long_3e18d0 = (int64)get_resource_export_table_df5f9();
                pe_loader_long_3e18d8 = (int64)get_format_export_table();
                pe_loader_long_3e18e0 = (int64)get_time_locale_export_table();
                pe_loader_long_3e18e8 = (int64)get_profile_export_table();
                pe_loader_long_3e18f0 = (int64)get_file_mapping_export_table();
                pe_loader_long_3e18f8 = (int64)get_bcrypt_export_table();
                pe_loader_long_3e1900 = (int64)get_sound_export_table();
                pe_loader_long_3e1908 = (int64)get_dll_export_table();
                pe_loader_long_3e1910 = (int64)get_gdi_text_export_table();
                pe_loader_long_3e1918 = (int64)get_refused_functions_export_table();
                pe_loader_long_3e1920 = (int64)get_ansi_export_table();
                pe_loader_long_3e1928 = (int64)get_module_export_table();
                pe_loader_long_3e1930 = (int64)get_time_export_table();
                pe_loader_byte_3e1938 = 1;
            }
            value_3 = 0;
            do {
                result = find_name_in_export_table((uint64 *)pe_loader_long_3e17c0[value_3], buffer_1);
                if (result)
                    break;
                value_2 = value_3++ == 46;
            } while (!value_2);
        } else {
            for (i = 0; i != 24; i += 8) {
                strlen_2 = strlen();
                if (!(uint32)strncmp())
                    return find_builtin_windows_function(strlen_2 + arg_1);
            }
            result = resolve_runtime_name_variant(arg_1);
            if (!result)
                return (int64)find_cpp_library_export((uint8 *)arg_1);
        }
    }
    return result;
}

// Tells whether a library name is one the host provides itself.
char is_builtin_library_name(int64 arg_1) {
    int64 value_1, value_2;
    uint64 *pointer_1;
    uint64 *pointer_2;

    if (!pe_loader_byte_3e1ab8) {
        pe_loader_long_3e1940[0] = (int64)get_fiber_export_table();
        pe_loader_long_3e1948 = (int64)get_direct3d_export_table();
        pe_loader_long_3e1950 = (int64)get_volume_export_table();
        pe_loader_long_3e1958 = (int64)get_locale_export_table();
        pe_loader_long_3e1960 = (int64)get_file_export_table();
        pe_loader_long_3e1968 = (int64)get_system_info_export_table();
        pe_loader_long_3e1970 = (int64)get_resource_export_table();
        pe_loader_long_3e1978 = (int64)get_synchronization_export_table();
        pe_loader_long_3e1980 = (int64)get_thread_pool_export_table();
        pe_loader_long_3e1988 = (int64)get_environment_export_table();
        pe_loader_long_3e1990 = (int64)get_format_message_export_table();
        pe_loader_long_3e1998 = (int64)get_console_export_table();
        pe_loader_long_3e19a0 = (int64)get_file_export_table_bdaba();
        pe_loader_long_3e19a8 = (int64)&pe_loader_pointer_1f4208;
        pe_loader_long_3e19b0 = (int64)get_kernel_misc_export_table();
        pe_loader_long_3e19b8 = (int64)get_cpp_library_table();
        pe_loader_long_3e19c0 = (int64)get_thread_export_table();
        pe_loader_long_3e19c8 = (int64)get_crt_print_export_table();
        pe_loader_long_3e19d0 = (int64)get_math_export_table();
        pe_loader_long_3e19d8 = (int64)get_complex_export_table();
        pe_loader_long_3e19e0 = (int64)get_multibyte_export_table();
        pe_loader_long_3e19e8 = (int64)get_string_export_table();
        pe_loader_long_3e19f0 = (int64)get_overlapped_export_table();
        pe_loader_long_3e19f8 = (int64)get_stream_export_table();
        pe_loader_long_3e1a00 = (int64)get_cpp_runtime_export_table();
        pe_loader_long_3e1a08 = (int64)get_c_runtime_export_table();
        pe_loader_long_3e1a10 = (int64)get_random_export_table();
        pe_loader_long_3e1a18 = (int64)get_locale_export_table_f1d49();
        pe_loader_long_3e1a20 = (int64)get_window_export_table();
        pe_loader_long_3e1a28 = (int64)get_keyboard_export_table();
        pe_loader_long_3e1a30 = (int64)get_gdi_export_table();
        pe_loader_long_3e1a38 = (int64)get_gdiplus_export_table();
        pe_loader_long_3e1a40 = (int64)get_gdiplus_text_export_table();
        pe_loader_long_3e1a48 = (int64)get_directory_export_table();
        pe_loader_long_3e1a50 = (int64)get_resource_export_table_df5f9();
        pe_loader_long_3e1a58 = (int64)get_format_export_table();
        pe_loader_long_3e1a60 = (int64)get_time_locale_export_table();
        pe_loader_long_3e1a68 = (int64)get_profile_export_table();
        pe_loader_long_3e1a70 = (int64)get_file_mapping_export_table();
        pe_loader_long_3e1a78 = (int64)get_bcrypt_export_table();
        pe_loader_long_3e1a80 = (int64)get_sound_export_table();
        pe_loader_long_3e1a88 = (int64)get_dll_export_table();
        pe_loader_long_3e1a90 = (int64)get_gdi_text_export_table();
        pe_loader_long_3e1a98 = (int64)get_refused_functions_export_table();
        pe_loader_long_3e1aa0 = (int64)get_ansi_export_table();
        pe_loader_long_3e1aa8 = (int64)get_module_export_table();
        pe_loader_long_3e1ab0 = (int64)get_time_export_table();
        pe_loader_byte_3e1ab8 = 1;
    }
    value_1 = 0;
    while (1) {
        pointer_1 = (uint64 *)pe_loader_long_3e1940[value_1];
        value_2 = pointer_1[1];
        if (value_2) {
            pointer_2 = (uint64 *)(*pointer_1 + 8LL);
            while (*pointer_2 != arg_1) {
                pointer_2 += 2;
                if (!--value_2)
                    goto LABEL_10;
            }
            if (arg_1)
                return 1;
        }
    LABEL_10:
        if (++value_1 == 47)
            return 0;
    }
}

// Logs once that a module lacks a requested function, remembered by hash.
int64 log_missing_export_once(int arg_1, uint8 *pointer_1) {
    uint8 value_1;
    int64 result, value_2, value_3;
    const char *text_1;
    uint8 *pointer_2;

    text_1 = *(const char **)&arg_1;
    value_1 = *pointer_1;
    if (*pointer_1) {
        pointer_2 = pointer_1 + 1;
        LOW32(result) = -2128831035;
        do {
            result = 16777619 * ((uint32)result ^ value_1);
            value_1 = *pointer_2++;
        } while (value_1);
    } else {
        result = 2166136261LL;
    }
    value_2 = pe_loader_int_3e0d00;
    if (pe_loader_int_3e0d00 <= 0) {
    LABEL_11:
        ++pe_loader_int_3e0d00;
        pe_loader_data_3e0b00[value_2] = result;
        return write_log_line_cc1cc("%s does not have %s", text_1, (const char *)pointer_1);
    } else {
        value_3 = 0;
        while (pe_loader_data_3e0b00[value_3] != (uint32)result) {
            if (pe_loader_int_3e0d00 == ++value_3) {
                if (pe_loader_int_3e0d00 > 127)
                    return write_log_line_cc1cc("%s does not have %s", text_1, (const char *)pointer_1);
                goto LABEL_11;
            }
        }
    }
    return result;
}

// Resolves an import by name or number and makes a stub when it is missing.
int64 resolve_import_or_stub(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 module_base_name, i, value_3, result, value_4;
    int value_1, value_2;
    uint32 value_5;
    uint8 *pointer_1;
    char *export;
    uint64 *builtin_export_list_cached;
    const char *text_1;
    int64 buffer_1[2];
    const char *text_2;
    char *text_3;

    value_5 = arg_3;
    text_3 = (char *)arg_2;
    text_2 = (const char *)arg_1;
    module_base_name = get_module_base_name(arg_1, &value_4);
    buffer_1[1] = value_4;
    value_1 = 1;
    value_2 = int_3e0ac0;
    do {
        if (value_2 > 0) {
            pointer_1 = &pe_loader_data_3dfd70;
            for (i = 0; i < value_2; ++i) {
                if (!*pointer_1) {
                    if (value_1) {
                        if (!*((uint64 *)pointer_1 - 2))
                            goto LABEL_5;
                    } else if (!*((uint64 *)pointer_1 - 1)) {
                        goto LABEL_5;
                    }
                    if (get_module_base_name(*((uint64 *)pointer_1 - 6), buffer_1) != module_base_name || (uint32)strcasecmp())
                        goto LABEL_5;
                    value_3 = *((uint64 *)pointer_1 - 2);
                    if (value_3) {
                        result = find_export_table_if_present(value_3);
                    } else {
                        if (!text_3)
                            goto LABEL_5;
                        result = find_name_in_export_table(*((uint64 **)pointer_1 - 1), text_3);
                    }
                    if (result)
                        return result;
                    value_2 = int_3e0ac0;
                }
            LABEL_5:
                pointer_1 += 72;
            }
        }
    } while (value_1-- != 0);
    export = text_3;
    if (text_3 || (export = find_export_by_ordinal(text_2, value_5)) != 0) {
        result = find_builtin_windows_function(export);
        if (!result) {
            builtin_export_list_cached = (uint64 *)get_builtin_export_list_cached();
            result = find_name_in_export_table(builtin_export_list_cached, export);
            if (!result)
                return (int64)create_missing_import_stub(text_2, export);
        }
    } else {
        text_1 = text_2;
        write_log_line_cc1cc("import by number: %s #%u", text_2, value_5);
        return (int64)create_missing_import_stub(text_1, aByNumber);
    }
    return result;
}

// Returns the handle of a module by narrow name.
int64 PC_CALL GetModuleHandleA(int64 arg_1) {
    return load_or_find_module((const char *)arg_1);
}

// Returns the handle of a module by wide name.
int64 PC_CALL GetModuleHandleW(int64 malloc_2) {
    char value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    const char *text_1;

    if (malloc_2) {
        text_1 = &value_1;
        if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) <= 0)
            value_1 = 0;
    } else {
        text_1 = 0;
    }
    return load_or_find_module(text_1);
}

// Returns a module handle by narrow name or address.
int64 PC_CALL GetModuleHandleExA(int64 arg_1, int64 arg_2, int64 arg_3) {
    return get_module_handle_ex((uint32)arg_1, (char *)arg_2, (uint64 *)arg_3);
}

// Returns a module handle by wide name or address.
int64 PC_CALL GetModuleHandleExW(int64 arg_1, int64 malloc_2, int64 arg_2) {
    uint32 value_1;
    uint64 value_2;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;

    value_1 = arg_1;
    if ((arg_1 & 4) != 0 || !malloc_2) {
        value_2 = (uint32)arg_1;
        text_1 = (char *)malloc_2;
    } else {
        if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) <= 0)
            value_3 = 0;
        text_1 = &value_3;
        value_2 = value_1;
    }
    return get_module_handle_ex(value_2, text_1, (uint64 *)arg_2);
}

// Loads or finds a module by narrow name.
int64 PC_CALL LoadLibraryA(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)&data_15b0c2;
    if (arg_1)
        text_1 = (const char *)arg_1;
    return load_or_find_module(text_1);
}

// Loads or finds a module by wide name.
int64 PC_CALL LoadLibraryW(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char buffer_1[520];

    convert_module_name_to_utf8(buffer_1, arg_1);
    return load_or_find_module(buffer_1);
}

// Loads or finds a module by wide name, ignoring the flags.
int64 PC_CALL LoadLibraryExW(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char buffer_1[520];

    convert_module_name_to_utf8(buffer_1, arg_1);
    return load_or_find_module(buffer_1);
}

// Loads or finds a module by narrow name, ignoring the flags.
int64 PC_CALL LoadLibraryExA(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)&data_15b0c2;
    if (arg_1)
        text_1 = (const char *)arg_1;
    return load_or_find_module(text_1);
}

// Restarts a module snapshot and returns its first entry.
int64 PC_CALL Module32FirstW(int64 arg_1, int64 arg_2) {
    uint32 *up_handle_object;

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && *up_handle_object == 1448083463)
        up_handle_object[6] = 0;
    return fill_next_module_entry(arg_1, arg_2);
}

// Returns the next entry of a module snapshot.
int64 PC_CALL Module32NextW(int64 arg_1, int64 arg_2) {
    return fill_next_module_entry(arg_1, arg_2);
}

// Returns the base of the module that holds an address.
int64 find_module_base_of_address(int64 arg_1, uint64 *pointer_1) {
    int64 value_1, result;

    if (int_3e0ac0 <= 0) {
    LABEL_5:
        result = 0;
    } else {
        value_1 = 0;
        while (1) {
            result = *(uint64 *)((char *)&data_3dfd40 + value_1 + 16);
            if ((uint64)(arg_1 - result) < *(uint64 *)((char *)&data_3dfd40 + value_1 + 24))
                break;
            value_1 += 72;
            if (72LL * (uint32)int_3e0ac0 == value_1)
                goto LABEL_5;
        }
    }
    *pointer_1 = result;
    return result;
}

// Finds a module by name, loading it if needed, or creates a stand-in handle.
int64 load_or_find_module(const char *text_1) {
    int64 current_thread_block, value_2, value_5, value_6;
    int value_1, value_4;
    char value_3;
    uint64 *loaded_module;
    const char *text_2;

    if (text_1) {
        loaded_module = find_loaded_module_by_name((char *)text_1);
        if (!loaded_module) {
            if ((uint8)load_mod_by_name(text_1))
                loaded_module = find_loaded_module_by_name((char *)text_1);
            else
                loaded_module = 0;
        }
    } else {
        loaded_module = &data_3dfd40;
    }
    current_thread_block = get_current_thread_block();
    value_1 = 126;
    if (loaded_module)
        value_1 = 0;
    AT(uint32, current_thread_block, 7820) = value_1;
    if (loaded_module)
        return loaded_module[2];
    value_3 = *text_1;
    if (*text_1) {
        text_2 = text_1 + 1;
        value_4 = -2128831035;
        do {
            value_4 = 16777619 * (value_4 ^ ((uint8)value_3 | 0x20));
            value_3 = *text_2++;
        } while (value_3);
    } else {
        value_4 = -2128831035;
    }
    value_5 = pe_loader_int_3e1630;
    if (pe_loader_int_3e1630 <= 0) {
    LABEL_22:
        ++pe_loader_int_3e1630;
        pe_loader_data_3e1530[value_5] = value_4;
        value_2 = 0;
        write_log_line_cc1cc("the mod looks for the module %s, which is not there", text_1);
    } else {
        value_2 = 0;
        value_6 = 0;
        while (pe_loader_data_3e1530[value_6] != value_4) {
            if (pe_loader_int_3e1630 == ++value_6) {
                if (pe_loader_int_3e1630 != 64)
                    goto LABEL_22;
                return 0;
            }
        }
    }
    return value_2;
}

// Converts a wide module name to UTF-8, empty on failure.
void convert_module_name_to_utf8(uint8 *pointer_1, int64 malloc_2) {
    if (!malloc_2 || (int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) <= 0)
        *pointer_1 = 0;
}

// Finds a module by name or contained address and returns its handle.
int64 get_module_handle_ex(uint64 arg_1, char *text_1, uint64 *pointer_1) {
    int64 value_1, value_2, value_4, value_7;
    uint64 value_3, value_5;
    bool value_6;
    int value_8;
    uint32 value_9;
    uint64 *loaded_module;
    int64 *pointer_2;
    char **pointer_3;

    if ((arg_1 & 4) == 0) {
        if (!text_1) {
            loaded_module = &data_3dfd40;
            goto LABEL_20;
        }
        goto LABEL_19;
    }
    if (int_3e0ac0 <= 0) {
    LABEL_17:
        if (!is_builtin_library_name(text_1)) {
        LABEL_21:
            value_8 = 126;
            value_7 = 0;
            value_9 = 0;
            goto LABEL_22;
        }
        text_1 = aKernel32Dll;
    LABEL_19:
        loaded_module = find_loaded_module_by_name(text_1);
        if (loaded_module)
            goto LABEL_20;
        goto LABEL_21;
    }
    loaded_module = &data_3dfd40;
    value_1 = (uint32)int_3e0ac0;
    do {
        if ((uint64)&text_1[-loaded_module[2]] < loaded_module[3])
            goto LABEL_20;
        loaded_module += 9;
        --value_1;
    } while (value_1);
    value_2 = 0;
    while (1) {
        pointer_2 = (int64 *)*((uint64 *)&data_3dfd40 + 9 * value_2 + 5);
        if (pointer_2) {
            value_3 = pointer_2[1];
            if (value_3)
                break;
        }
    LABEL_16:
        if (++value_2 == int_3e0ac0)
            goto LABEL_17;
    }
    value_4 = *pointer_2;
    if (*(char **)(value_4 + 8) != text_1) {
        pointer_3 = (char **)(value_4 + 24);
        value_5 = 0;
        while (value_3 - 1 != value_5) {
            ++value_5;
            value_6 = *pointer_3 == text_1;
            pointer_3 += 2;
            if (value_6) {
                if (value_5 < value_3)
                    goto LABEL_23;
                goto LABEL_16;
            }
        }
        goto LABEL_16;
    }
LABEL_23:
    loaded_module = (uint64 *)((char *)&data_3dfd40 + 72 * value_2);
LABEL_20:
    value_7 = loaded_module[2];
    value_8 = 0;
    value_9 = 1;
LABEL_22:
    *pointer_1 = value_7;
    *(uint32 *)(get_current_thread_block() + 7820) = value_8;
    return value_9;
}

// Stub that returns true.
int64 free_library(void) {
    return 1;
}

// Second stub that returns true.
int64 disable_thread_library_calls(void) {
    return 1;
}

// GetProcAddress: finds an export of a loaded or built-in module by name or number.
int64 get_proc_address(uint8 *pointer_1, uint8 *pointer_2, int64 arg_1, uint8 *pointer_3, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 value_2, value_3, builtin_windows_function, value_4, value_5;
    uint64 *pointer_4;

    value_1 = 127;
    if (int_3e0ac0 > 0) {
        value_2 = 0;
        value_3 = 0;
        while ((uint64)&pointer_1[-*(uint64 *)((char *)&data_3dfd40 + value_3 + 16)] >= *(uint64 *)((char *)&data_3dfd40 + value_3 + 24)) {
            value_3 += 72;
            if (72LL * (uint32)int_3e0ac0 == value_3)
                goto LABEL_8;
        }
        if ((uint64)pointer_2 >= 0x10000) {
            if (*((uint8 *)&data_3dfd40 + value_3 + 48)) {
                builtin_windows_function = find_builtin_windows_function(pointer_2);
            } else {
                value_4 = *(uint64 *)((char *)&data_3dfd40 + value_3 + 32);
                if (value_4) {
                    builtin_windows_function = find_export_table_if_present(value_4);
                } else {
                    pointer_4 = *(uint64 **)((char *)&data_3dfd40 + value_3 + 40);
                    if (pointer_4) {
                        builtin_windows_function = find_name_in_export_table(pointer_4, pointer_2);
                    } else {
                        value_5 = *(uint64 *)((char *)&data_3dfd40 + value_3 + 56);
                        if (!value_5 ||
                            !(uint8)has_pe_thread_local_data(value_5, *(uint64 *)((char *)&data_3dfd40 + value_3 + 64), pointer_2))
                            goto LABEL_16;
                        builtin_windows_function =
                            (int64)create_missing_import_stub(*(uint64 *)((char *)&data_3dfd40 + value_3), pointer_2);
                    }
                }
            }
            value_2 = builtin_windows_function;
            value_1 = 0;
            if (builtin_windows_function)
                goto LABEL_8;
        LABEL_16:
            log_missing_export_once(*(uint64 *)((char *)&data_3dfd40 + value_3), pointer_2);
            value_2 = 0;
            value_1 = 127;
            goto LABEL_8;
        }
    }
    value_2 = 0;
LABEL_8:
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Builds the Windows-style path of a module.
int64 get_module_file_name(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    uint32 value_1, value_7;
    int64 value_2, value_4, value_5;
    char value_3;
    bool value_6;
    int value_8;
    uint64 *pointer_1;
    uint8 buffer_1[304];

    value_1 = arg_3;
    if (arg_1) {
        value_2 = (uint32)int_3e0ac0;
        if (int_3e0ac0 <= 0) {
        LABEL_14:
            *(uint32 *)(get_current_thread_block() + 7820) = 6;
            return 0;
        }
        pointer_1 = &data_3dfd40;
        while ((uint64)(arg_1 - pointer_1[2]) >= pointer_1[3]) {
            pointer_1 += 9;
            if (!--value_2)
                goto LABEL_14;
        }
    }
    if (!(uint32)arg_3)
        goto LABEL_14;
    copy_string_bounded_import();
    import_thunk_libc_2e8();
    value_3 = buffer_1[0];
    if (!buffer_1[0] || value_1 == 1) {
        value_5 = 0;
        value_7 = 0;
    } else {
        value_4 = 0;
        do {
            *(uint16 *)(arg_2 + 2 * value_4) = value_3;
            value_3 = buffer_1[value_4 + 1];
            value_5 = value_4 + 1;
            if (!value_3)
                break;
            value_6 = value_4 + 2 < (uint64)value_1;
            ++value_4;
        } while (value_6);
        value_7 = value_5;
    }
    *(uint16 *)(arg_2 + 2 * value_5) = 0;
    value_8 = 122;
    if (!value_3)
        value_8 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_8;
    if (!buffer_1[value_5])
        return value_7;
    return value_1;
}

// Fills a module entry structure from the next module record.
int64 fill_next_module_entry(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_5, value_7;
    char value_4, value_6, value_8;
    uint32 *up_handle_object;
    char *text_1;
    uint8 buffer_1[303];

    up_handle_object = (uint32 *)look_up_handle_object(arg_1);
    if (up_handle_object && *up_handle_object == 1448083463 && (value_1 = (int)up_handle_object[6], (int)value_1 < int_3e0ac0)) {
        up_handle_object[6] = value_1 + 1;
        value_2 = 9 * value_1;
        copy_string_bounded_import();
        import_thunk_libc_2e8();
        memset();
        *(uint32 *)arg_2 = 1080;
        AT(uint32, arg_2, 8) = 1;
        value_3 = *((uint64 *)&data_3dfd40 + value_2 + 2);
        AT(uint64, arg_2, 24) = value_3;
        AT(uint64, arg_2, 40) = value_3;
        AT(uint32, arg_2, 32) = *((uint32 *)&data_3dfd40 + 2 * value_2 + 6);
        text_1 = (char *)*((uint64 *)&data_3dfd40 + value_2);
        value_4 = *text_1;
        if (*text_1) {
            value_5 = 0;
            do {
                *(uint16 *)(arg_2 + 2 * value_5 + 48) = value_4;
                value_4 = text_1[++value_5];
            } while (value_4);
        }
        value_6 = value_8;
        if (value_8) {
            value_7 = 0;
            do {
                *(uint16 *)(arg_2 + 2 * value_7 + 560) = value_6;
                value_6 = buffer_1[value_7++];
            } while (value_6);
        }
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 18;
        return 0;
    }
}

// Probably: zeroes a 16-byte field in each of the 48 module records.
int64 clear_module_extra_fields(void) {
    int64 result;

    for (result = 56; result != 3512; result += 72)
        *(uint128 *)((char *)&data_3dfd40 + result) = 0;
    return result;
}

// Builds the device-style path of the module at an address.
int64 build_device_path_of_module(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 module, value_1, i, value_7, value_8, savedregs;
    uint32 value_2, value_4;
    int value_3;
    uint8 value_5;
    uint64 value_6;
    char *text_1;
    char *text_2;
    uint8 *pointer_1;
    char *text_3;

    module = find_module_by_address();
    if (arg_3 && module) {
        text_1 = aDeviceHarddisk_0;
        if (!AT(uint8, module, 48))
            text_1 = aDeviceHarddisk;
        value_1 = AT(uint64, module, 8);
        value_2 = arg_4;
        savedregs = (int64)&savedregs;
        value_8 = value_7;
        text_3 = text_1;
        value_7 = value_1;
        value_4 = 0;
        for (i = 0; i != 2; ++i) {
            text_2 = (&text_3)[i];
            value_5 = *text_2;
            if (*text_2 && value_4 + 1 < value_2) {
                value_6 = value_4 + 1 + 1LL;
                pointer_1 = (uint8 *)(text_2 + 1);
                do {
                    *(uint16 *)(arg_3 + 2LL * value_4) = value_5;
                    value_5 = *pointer_1;
                    ++value_4;
                    if (!*pointer_1)
                        break;
                    ++pointer_1;
                } while (value_6++ < value_2);
            }
        }
        if (value_2)
            *(uint16 *)(arg_3 + 2LL * value_4) = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = 0;
        return value_4;
    } else {
        value_3 = 998;
        if (module)
            value_3 = 87;
        *(uint32 *)(get_current_thread_block() + 7820) = value_3;
        return 0;
    }
}

extern _UNKNOWN inside_d30e5;

// Returns the file name of the module mapped at an address. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_mapped_file_name(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 module;

    if (pe_loader_byte_3e1ad8 != 1) {
        pe_loader_long_3e1ad0 = get_game_image_base();
        pe_loader_byte_3e1ad8 = 1;
    }
    module = find_module_by_address();
    if (arg_3 && module)
        continue_at(inside_d30e5);
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Process variant that forwards to GetModuleFileNameW.
int64 get_module_file_name_ex(char *text_1, int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 (*value_1)(char *, int64, int64, int64, uint64);

    if (pe_loader_byte_3e1ae8 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, int64, uint64))pe_loader_long_3e1ae0;
    } else {
        text_1 = aGetmodulefilen;
        value_1 = (int64 (*)(char *, int64, int64, int64, uint64))find_builtin_windows_function(aGetmodulefilen);
        pe_loader_long_3e1ae0 = (int64)value_1;
        pe_loader_byte_3e1ae8 = 1;
    }
    return value_1(text_1, arg_1, arg_2, arg_1, arg_3);
}

// Returns base, size and entry point of a module.
int64 get_module_information(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 module, value_1, value_3, value_4;
    int value_2, value_6;
    uint32 value_5;

    module = find_module_by_address();
    if (arg_3 && arg_4 >= 0x18 && module) {
        value_1 = AT(uint64, module, 16);
        value_2 = AT(uint32, module, 24);
        value_3 = AT(uint64, module, 32);
        value_4 = value_1;
        if (value_3)
            value_4 = AT(uint64, value_3, 16);
        *(uint64 *)arg_3 = value_1;
        AT(uint32, arg_3, 8) = value_2;
        AT(uint32, arg_3, 12) = 0;
        AT(uint64, arg_3, 16) = value_4;
        value_5 = 1;
        value_6 = 0;
    } else {
        value_6 = 122;
        if (!module)
            value_6 = 6;
        value_5 = 0;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_6;
    return value_5;
}

// Looks up a function for a library and import number in a table.
char *find_export_by_ordinal(int64 arg_1, int arg_2) {
    int64 value_1;

    value_1 = 2;
    while (1) {
        if (LOW16((&pe_loader_pointer_1f62a0)[value_1 - 1]) == arg_2) {
            strlen();
            if (!(uint32)strcasecmp())
                break;
        }
        value_1 += 3;
        if (value_1 == 116)
            return 0;
    }
    return (&pe_loader_pointer_1f62a0)[value_1];
}

// Looks up a resource by type, name and language in a loaded file.
int64 find_resource_in_image(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int16 arg_5, uint32 *pointer_1) {
    uint64 value_1, value_4;
    int64 value_2, value_5, value_6, value_7;
    char resource_directory_entry;
    int value_3, value_9;
    int16 value_8;
    uint32 buffer_1[11];

    buffer_1[0] = 0;
    if (!locate_resource_directory(arg_1, arg_2, &value_5))
        goto LABEL_23;
    if (!find_resource_directory_entry(&value_5, 0, (uint16 *)arg_3, buffer_1) || buffer_1[0] >= 0) {
        *pointer_1 = 1813;
        return 0;
    }
    if (!find_resource_directory_entry(&value_5, buffer_1[0] & 0x7FFFFFFF, (uint16 *)arg_4, buffer_1) || buffer_1[0] >= 0) {
        *pointer_1 = 1814;
        return 0;
    }
    value_1 = buffer_1[0] & 0x7FFFFFFF;
    value_8 = arg_5;
    value_9 = 67698688;
    value_2 = 0;
    while (1) {
        resource_directory_entry =
            find_resource_directory_entry(&value_5, value_1, (uint16 *)*(uint16 *)((char *)&value_8 + value_2), buffer_1);
        if (arg_5 || resource_directory_entry)
            break;
        value_2 += 2;
        if (value_2 == 6)
            goto LABEL_15;
    }
    if (resource_directory_entry) {
        value_3 = buffer_1[0];
        goto LABEL_21;
    }
LABEL_15:
    if (value_7 - 16 < value_1 ||
        (value_4 = *(uint16 *)(value_6 + value_1 + 12) + (uint32) * (uint16 *)(value_6 + value_1 + 14),
         (value_7 - value_1 - 16) >> 3 < value_4) ||
        arg_5 || !(uint32)value_4) {
        *pointer_1 = 1815;
        return 0;
    }
    value_3 = *(uint32 *)(value_6 + value_1 + 20);
LABEL_21:
    if (value_3 < 0 || value_7 - 16 < (uint64)(uint32)value_3) {
    LABEL_23:
        *pointer_1 = 1812;
        return 0;
    }
    return value_6 + (uint32)value_3;
}

// Checks a PE image and finds its resource directory.
char locate_resource_directory(int64 arg_1, uint64 arg_2, uint64 *pointer_1) {
    char result;
    uint64 value_1, value_2, value_3;

    result = 0;
    if (arg_1 && arg_2 >= 0x40) {
        if (*(uint16 *)arg_1 != 23117)
            return 0;
        value_1 = AT(uint32, arg_1, 60);
        result = 0;
        if (arg_2 < value_1 || arg_2 - value_1 < 0xA0)
            return result;
        if (*(uint32 *)(arg_1 + value_1 + 132) < 3u)
            return 0;
        value_2 = *(uint32 *)(arg_1 + value_1 + 152);
        if (!*(uint32 *)(arg_1 + value_1 + 152) || arg_2 <= value_2)
            return 0;
        value_3 = *(uint32 *)(arg_1 + value_1 + 156);
        result = 0;
        if ((uint32)value_3 >= 0x10 && arg_2 - value_2 >= value_3) {
            *pointer_1 = arg_1;
            pointer_1[1] = arg_1 + value_2;
            pointer_1[2] = arg_2;
            pointer_1[3] = value_3;
            return 1;
        }
    }
    return result;
}

// Finds an entry by name or number in a resource directory.
char find_resource_directory_entry(int64 arg_1, uint32 arg_2, uint16 *pointer_1, uint32 *pointer_2) {
    uint64 value_1, value_3, value_5, value_7, value_8, value_11;
    int64 value_2, value_4, value_9, value_10, value_12, value_13, value_14, value_19;
    uint16 value_6;
    char result;
    int16 value_15, value_16, value_17, value_18;
    uint16 *pointer_3;

    value_1 = arg_2;
    value_2 = AT(uint64, arg_1, 24);
    if (value_2 - 16 >= value_1) {
        value_3 = *(uint16 *)(AT(uint64, arg_1, 8) + value_1 + 12) + (uint32) * (uint16 *)(AT(uint64, arg_1, 8) + value_1 + 14);
        value_4 = 0;
        if ((value_2 - value_1 - 16) >> 3 >= value_3)
            value_4 = AT(uint64, arg_1, 8) + value_1 + 16;
        else
            LOW32(value_3) = 0;
    } else {
        LOW32(value_3) = 0;
        value_4 = 0;
    }
    value_5 = (uint64)pointer_1;
    if ((uint64)pointer_1 >= 0x10000) {
        value_5 = (uint64)pointer_1;
        if (*pointer_1 == 35) {
            value_6 = pointer_1[1];
            if (value_6 < 0x30u) {
                value_5 = 0;
            } else {
                pointer_3 = pointer_1 + 2;
                value_5 = 0;
                do {
                    if (value_6 > 0x39u)
                        break;
                    if (value_5 > 0xFFFF)
                        break;
                    value_5 = (uint32)value_6 - 48 + 10 * value_5;
                    value_6 = *pointer_3++;
                } while (value_6 > 0x2Fu);
            }
        }
    }
    result = 0;
    if (value_4 && (uint32)value_3) {
        value_7 = value_2 - 2;
        value_19 = AT(uint64, arg_1, 8);
        value_8 = (uint32)value_3;
        value_9 = 0;
        while (1) {
            value_10 = *(uint64 *)(value_4 + 8 * value_9);
            if (value_5 > 0xFFFF) {
                if ((int)value_10 < 0) {
                    value_11 = *(uint64 *)(value_4 + 8 * value_9) & 0x7FFFFFFFLL;
                    if (value_7 >= value_11) {
                        value_12 = AT(uint16, value_19, value_11);
                        if (value_7 - value_11 >= (uint32)(2 * value_12)) {
                            if (AT(uint16, value_19, value_11)) {
                                value_13 = value_19 + value_11;
                                value_14 = 0;
                                while (1) {
                                    value_15 = pointer_1[value_14];
                                    if (!value_15)
                                        break;
                                    value_16 = *(uint16 *)(value_13 + 2 * value_14 + 2);
                                    value_17 = value_16 - 32;
                                    if ((uint16)(value_16 - 97) >= 0x1Au)
                                        value_17 = *(uint16 *)(value_13 + 2 * value_14 + 2);
                                    value_18 = value_15 - 32;
                                    if ((uint16)(value_15 - 97) >= 0x1Au)
                                        value_18 = pointer_1[value_14];
                                    if (value_17 != value_18)
                                        break;
                                    if (value_12 == ++value_14)
                                        goto LABEL_33;
                                }
                            } else {
                            LABEL_33:
                                if (!pointer_1[value_12]) {
                                LABEL_36:
                                    *pointer_2 = HIGH32(value_10);
                                    return 1;
                                }
                            }
                        }
                    }
                }
            } else if ((uint32)value_10 == value_5) {
                goto LABEL_36;
            }
            if (++value_9 >= value_8)
                return 0;
        }
    }
    return result;
}

// Returns the table of exported resource functions.
char **get_resource_export_table(void) {
    return &pe_loader_pointer_1f71d0;
}

// Finds a resource by wide type, name and language.
int64 PC_CALL FindResourceExW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return find_module_resource(arg_1, arg_2, arg_3, arg_4);
}

// Finds a resource by narrow type, name and language.
int64 PC_CALL FindResourceExA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint16 value_1;
    int64 value_2, value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[512];
    uint8 buffer_2[512];

    value_1 = arg_4;
    convert_resource_name(buffer_1, arg_2);
    convert_resource_name(buffer_2, arg_3);
    return find_module_resource(arg_1, value_2, value_3, value_1);
}

// FindResourceW: looks up a resource with neutral language.
int64 find_resource_wide(int64 arg_1, int64 arg_2, int64 arg_3) {
    return find_module_resource(arg_1, arg_3, arg_2, 0);
}

// Finds a resource in the module with the given handle and sets the error. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 find_module_resource(int64 arg_1, int64 arg_2, int64 arg_3, uint16 arg_4) {
    int64 value_1, resource;
    int value_2, value_3;
    uint64 *module;
    int buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    module = (uint64 *)find_module_by_address();
    if (module && module[2] == arg_1 && module[4]) {
        buffer_1[0] = 1812;
        resource = find_resource_in_image(arg_1, module[3], arg_2, arg_3, arg_4, buffer_1);
        value_2 = buffer_1[0];
    } else {
        value_2 = 1812;
        resource = 0;
    }
    value_3 = 0;
    if (!resource)
        value_3 = value_2;
    *(uint32 *)(get_current_thread_block() + 7820) = value_3;
    return resource;
}

// FindResourceA: converts the names and looks up the resource.
int64 find_resource_ansi(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2;
    uint8 buffer_1[512];
    uint8 buffer_2[512];

    convert_resource_name(buffer_1, arg_3);
    convert_resource_name(buffer_2, arg_2);
    return find_module_resource(arg_1, value_1, value_2, 0);
}

// Converts a narrow resource name to wide, keeping numeric ids.
int64 convert_resource_name(int64 malloc_2, uint64 arg_1) {
    int64 result;

    AT(uint64, malloc_2, 512) = malloc_2;
    if (arg_1 > 0xFFFF) {
        result = convert_utf8_to_utf16(65001, 0, arg_1, -1, malloc_2, 256);
        if ((int)result <= 0)
            *(uint16 *)malloc_2 = 0;
    } else {
        AT(uint64, malloc_2, 512) = arg_1;
    }
    return result;
}

// Returns the data address of a resource entry.
uint64 load_resource(int64 arg_1, uint32 *pointer_1) {
    int64 module, module_2, current_thread_block;
    uint64 value_1, value_2, value_3, value_4, value_6;
    bool value_5;

    module = find_module_by_address();
    if (!module)
        goto LABEL_3;
    module_2 = module;
    if (AT(uint64, module, 16) != arg_1)
        goto LABEL_3;
    if (!AT(uint64, module, 32))
        module_2 = 0;
    if (pointer_1 && module_2 && (value_1 = AT(uint64, module_2, 16), value_1 <= (uint64)pointer_1) &&
        (value_2 = AT(uint64, module_2, 24), value_2 + value_1 - 16 >= (uint64)pointer_1)) {
        value_3 = *pointer_1;
        value_4 = pointer_1[1];
        current_thread_block = get_current_thread_block();
        value_5 = value_2 < value_3;
        value_6 = value_2 - value_3;
        if (!value_5 && value_6 >= value_4) {
            AT(uint32, current_thread_block, 7820) = 0;
            return AT(uint64, module_2, 16) + value_3;
        }
        AT(uint32, current_thread_block, 7820) = 1812;
    } else {
    LABEL_3:
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
    }
    return 0;
}

// Returns the resource pointer unchanged.
int64 lock_resource(int64 arg_1) {
    return arg_1;
}

// Returns the byte size of a resource.
int64 get_resource_size(int64 arg_1, uint64 arg_2) {
    uint64 value_1;
    uint64 *module;

    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1)
        goto LABEL_3;
    if (!module[4])
        module = 0;
    if (arg_2 && module && (value_1 = module[2], value_1 <= arg_2) && value_1 + module[3] - 16 >= arg_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 0;
        return AT(uint32, arg_2, 4);
    } else {
    LABEL_3:
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Returns zero without doing anything.
int64 free_resource(void) {
    return 0;
}

// LoadStringW: copies a string resource or returns its pointer.
int64 load_string_wide(int64 arg_1, int64 arg_2, uint16 *pointer_1, int arg_3) {
    int64 value_1;
    uint16 *string_resource;
    uint32 buffer_1[5];

    buffer_1[0] = 0;
    string_resource = find_string_resource(arg_1, arg_2, buffer_1);
    if (!pointer_1)
        goto LABEL_8;
    if (arg_3) {
        if (arg_3 >= 0) {
            if (string_resource) {
                value_1 = (uint32)(arg_3 - 1);
                if (buffer_1[0] < (uint32)value_1)
                    value_1 = buffer_1[0];
                memcpy_import();
                pointer_1[value_1] = 0;
                return (uint32)value_1;
            }
            *pointer_1 = 0;
        LABEL_9:
            LOW32(value_1) = 0;
            return (uint32)value_1;
        }
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        goto LABEL_9;
    }
    if (string_resource)
        *(uint64 *)pointer_1 = string_resource;
    LOW32(value_1) = 0;
    if (string_resource)
        LOW32(value_1) = buffer_1[0];
    return (uint32)value_1;
}

// Finds a string by id in the string table resources.
uint16 *find_string_resource(int64 arg_1, uint32 arg_2, uint32 *pointer_1) {
    uint64 resource, value_2, value_3;
    uint32 value_4;
    int value_5;
    int64 value_6;
    uint16 *value_1;
    uint32 *module_resource;
    uint32 *module_resource_2;
    uint16 *resource_2;

    value_1 = 0;
    module_resource = (uint32 *)find_module_resource(arg_1, 6, (arg_2 >> 4) + 1, 0);
    if (module_resource) {
        module_resource_2 = module_resource;
        resource = load_resource(arg_1, module_resource);
        if (resource) {
            value_2 = module_resource_2[1];
            if (value_2 >= 2) {
                resource_2 = (uint16 *)resource;
                value_3 = value_2 + resource;
                value_4 = (arg_2 & 0xF) + 1;
                do {
                    value_5 = *resource_2;
                    value_6 = (uint32)(2 * value_5);
                    if ((uint32)value_6 > (int)value_2 - 2)
                        break;
                    if (!--value_4) {
                        if (!*resource_2)
                            break;
                        *pointer_1 = value_5;
                        return resource_2 + 1;
                    }
                    resource_2 = (uint16 *)((char *)resource_2 + value_6 + 2);
                    LOW32(value_2) = value_3 - (uint32)resource_2;
                } while ((int64)(value_3 - (uint64)resource_2) > 1);
            }
            *(uint32 *)(get_current_thread_block() + 7820) = 1814;
        }
        return 0;
    }
    return value_1;
}

// LoadStringA: converts a string resource to narrow text.
int64 load_string_ansi(const char *text_1, int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, value_3;
    uint64 malloc_2;
    uint32 utf16;
    uint16 *string_resource;
    uint32 buffer_1[11];

    buffer_1[0] = 0;
    string_resource = find_string_resource(text_1, arg_1, buffer_1);
    value_3 = arg_2;
    if (arg_2 && arg_3 > 0) {
        if (string_resource) {
            value_1 = buffer_1[0];
            malloc_2 = malloc((uint32)(2 * buffer_1[0]));
            utf16 = 0;
            if (malloc_2 && (uint32)value_1) {
                value_2 = 2 * value_1;
                do {
                    memcpy_import();
                    utf16 = convert_utf16_if_no_length(65001, 0, malloc_2, value_1);
                    LOW32(value_1) = value_1 - 1;
                    if (!(uint32)value_1)
                        break;
                    value_2 -= 2;
                } while (!utf16);
            }
            free();
        } else {
            utf16 = 0;
        }
        *(uint8 *)(value_3 + (int)utf16) = 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return utf16;
}

// Returns a fixed export table used by the function lookup.
char ***get_dll_export_table(void) {
    return &pe_loader_pointer_1f9eb8;
}

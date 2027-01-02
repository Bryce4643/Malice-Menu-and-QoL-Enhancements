// ============================================================================
//  Mod Menu
//  The menu with the settings of the mods.
//
//  In this file:
//    Mod Menu                                     123
// ============================================================================

#include "functions.h"

// ============================================================================
//  Mod Menu
// ============================================================================

// Writes default values and colors into a style record.
int64 fill_default_menu_style(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint128, arg_1, 20) = 0;
    AT(uint128, arg_1, 36) = 0;
    AT(uint64, arg_1, 52) = 0;
    *(uint128 *)arg_1 = mod_menu_block_16b570;
    AT(uint32, arg_1, 16) = 1024416809;
    AT(uint8, arg_1, 20) = 8;
    AT(uint64, arg_1, 24) = mod_menu_long_16b400;
    AT(uint128, arg_1, 32) = mod_menu_block_16b350;
    AT(uint64, arg_1, 48) = 0x7828C8FF140A0AFFLL;
    AT(uint8, arg_1, 56) = -1;
    return result;
}

// Stores a menu style record and clamps its values to their limits.
int64 set_menu_style(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;
    uint8 value_1;
    int64 result;
    int value_2, value_3, value_4;
    int *pointer_2;

    wide_1 = *pointer_1;
    wide_2 = pointer_1[2];
    wide_3 = *(int128 *)((char *)pointer_1 + 44);
    mod_menu_block_1be0b0 = pointer_1[1];
    *(int128 *)((char *)&mod_menu_block_1be0c0 + 12) = wide_3;
    mod_menu_block_1be0c0 = wide_2;
    mod_menu_block_1be0a0 = wide_1;
    value_1 = BYTE4(mod_menu_block_1be0b0);
    if (!BYTE4(mod_menu_block_1be0b0)) {
        BYTE4(mod_menu_block_1be0b0) = 1;
        value_1 = 1;
    }
    result = mod_menu_long_21f630;
    if (mod_menu_long_21f630) {
        pointer_2 = (int *)&mod_menu_long_21f644 + 1;
        do {
            value_3 = *(pointer_2 - 1);
            value_4 = *pointer_2;
            if (value_3 < *pointer_2) {
                *pointer_2 = value_3;
                value_4 = value_3;
            }
            value_2 = value_3 - value_1 + 1;
            if (value_3 >= value_4 + value_1 || (value_2 = value_4, value_4 < 0)) {
                if (value_2 <= 0)
                    value_2 = 0;
                *pointer_2 = value_2;
            }
            pointer_2 += 3;
            --result;
        } while (result);
    }
    return result;
}

// Copies the stored menu style into the caller's record.
uint128 *get_menu_style(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    *(uint128 *)((char *)pointer_1 + 44) = *(int128 *)((char *)&mod_menu_block_1be0c0 + 12);
    pointer_1[2] = mod_menu_block_1be0c0;
    pointer_1[1] = mod_menu_block_1be0b0;
    *pointer_1 = mod_menu_block_1be0a0;
    return result;
}

// Stores two callbacks for the mods' menu settings.
void set_settings_menu_callbacks(int64 arg_1, int64 arg_2) {
    mod_menu_long_21f670 = arg_1;
    mod_menu_long_21f678 = arg_2;
}

// Adds a new empty mod entry to the menu and returns its number. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 add_mod_menu_record(char *text_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    mod_menu_long_21f680 = value_1 + 1;
    value_2 = 52 * value_1;
    strncpy();
    aIiiffb[value_2 + 47] = 0;
    *(uint32 *)&aIiiffb[value_2 + 48] = 0;
    return (uint32)mod_menu_long_21f680;
}

// Appends an item to a mod's list, up to 128 in all, and counts it.
int64 add_mod_menu_item(uint32 arg_1, int64 arg_2) {
    int64 value_1, value_2, result;

    if ((int)arg_1 > 0 && arg_2 && mod_menu_long_21f680 >= (uint64)arg_1 && (uint64)mod_menu_long_21f9f0 < 0x80) {
        memcpy_import();
        memcpy_import();
        memcpy_import();
        value_1 = mod_menu_long_21f9f0++;
        value_1 <<= 6;
        *(uint32 *)&((char *)&aIiiibiibiii)[value_1] = arg_1;
        *(uint32 *)&((char *)&aIiiibiibiii)[value_1 + 4] = 0;
        strncpy();
        ((char *)&aIiiibiibiii)[value_1 + 55] = 0;
        *(uint64 *)&((char *)&aIiiibiibiii)[value_1 + 56] = 0;
        value_2 = arg_1 - 1;
        result = *(uint32 *)&aIiiffb[52 * value_2 + 48];
        *(uint32 *)&aIiiffb[52 * value_2 + 48] = result + 1;
    } else {
        ++*((uint64 *)&mod_menu_block_21f698 + 1);
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Opens the mods' menu when at least one mod has registered.
int64 open_mod_menu(void) {
    int64 result;

    result = mod_menu_long_21f680;
    if (mod_menu_long_21f680) {
        mod_menu_long_21f630 = 1;
        mod_menu_int_21f640[0] = mod_menu_long_21f680 == 1;
        mod_menu_long_21f644 = 0;
        mod_menu_byte_221a00 = 1;
    }
    return result;
}

// Clears the open flag and depth of the mods' menu.
void close_mod_menu(void) {
    mod_menu_byte_221a00 = 0;
    mod_menu_long_21f630 = 0;
}

// Returns the menu's open flag.
int64 is_mod_menu_open(void) {
    return (uint8)mod_menu_byte_221a00;
}

// Handles the keys of the mods' menu and draws its current page.
char update_and_draw_mod_menu(void) {
    int64 value_1, value_2, value_9, value_16, value_17, value_20, value_21, value_25, value_27;
    int value_3, value_4, value_5, value_6, value_7, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_18,
        value_19;
    int value_22, value_23, value_24, i, value_26, value_28;
    float amount_1, amount_2;
    int *pointer_1;
    int *pointer_2;
    char *text_1;
    int64 (*current_call_given_callback)(int64 (*)(void));
    int *pointer_3;
    char *text_2;
    int *pointer_4;
    char *text_3;
    char *text_4;
    char buffer_1[24];
    int *pointer_5;

    if (is_menu_fifth_action_pressed()) {
        LOW8(value_1) = mod_menu_long_21f680;
        if (mod_menu_byte_221a00 & 1 | (mod_menu_long_21f680 != 0)) {
            if ((mod_menu_byte_221a00 & 1) != 0) {
                mod_menu_byte_221a00 = 0;
                mod_menu_long_21f630 = 0;
                return value_1;
            }
            if (!mod_menu_long_21f680)
                goto LABEL_55;
            mod_menu_long_21f630 = 1;
            mod_menu_int_21f640[0] = mod_menu_long_21f680 == 1;
            mod_menu_long_21f644 = 0;
            mod_menu_byte_221a00 = 1;
            goto LABEL_56;
        }
        goto LABEL_9;
    }
    LOW8(value_1) = mod_menu_byte_221a00 & (mod_menu_long_21f630 != 0);
    if ((uint8)value_1 != 1) {
    LABEL_9:
        if ((mod_menu_byte_221a00 & 1) == 0)
            return value_1;
        goto LABEL_56;
    }
    if (is_menu_fourth_action_pressed()) {
        if ((uint64)mod_menu_long_21f630 < 2) {
            mod_menu_byte_221a00 = 0;
            LOW8(value_1) = 0;
            mod_menu_long_21f630 = 0;
        } else {
            LOW8(value_1) = --mod_menu_long_21f630;
        }
        goto LABEL_55;
    }
    if (is_menu_first_action_pressed()) {
        value_2 = 3 * (mod_menu_long_21f630 - 1);
        if (mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3]) {
            value_3 = *(uint32 *)&aIiiffb[52 * mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3] - 4];
            if (value_3 <= 0)
                goto LABEL_26;
        } else {
            value_3 = mod_menu_long_21f680;
            if ((int)mod_menu_long_21f680 <= 0)
                goto LABEL_26;
        }
        value_4 = mod_menu_int_21f640[3 * mod_menu_long_21f630 - 1];
        value_5 = (value_3 + mod_menu_int_21f640[3 * mod_menu_long_21f630 - 2] - 1) % value_3;
        mod_menu_int_21f640[3 * mod_menu_long_21f630 - 2] = value_5;
        value_6 = BYTE4(mod_menu_block_1be0b0);
        pointer_1 = &mod_menu_int_21f640[value_2 + 2];
        if (value_5 < value_4) {
            *pointer_1 = value_5;
            value_4 = value_5;
        }
        value_7 = value_5 - value_6 + 1;
        if (value_5 >= value_4 + value_6 || (value_7 = value_4, value_4 < 0)) {
            value_8 = 0;
            if (value_7 > 0)
                value_8 = value_7;
            *pointer_1 = value_8;
        }
    }
LABEL_26:
    if (!is_menu_second_action_pressed())
        goto LABEL_38;
    value_9 = 3 * (mod_menu_long_21f630 - 1);
    if (mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3]) {
        value_10 = *(uint32 *)&aIiiffb[52 * mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3] - 4];
        if (value_10 <= 0)
            goto LABEL_38;
    } else {
        value_10 = mod_menu_long_21f680;
        if ((int)mod_menu_long_21f680 <= 0)
            goto LABEL_38;
    }
    value_11 = mod_menu_int_21f640[3 * mod_menu_long_21f630 - 1];
    value_12 = (value_10 + mod_menu_int_21f640[3 * mod_menu_long_21f630 - 2] + 1) % value_10;
    mod_menu_int_21f640[3 * mod_menu_long_21f630 - 2] = value_12;
    value_13 = BYTE4(mod_menu_block_1be0b0);
    pointer_2 = &mod_menu_int_21f640[value_9 + 2];
    if (value_12 < value_11) {
        *pointer_2 = value_12;
        value_11 = value_12;
    }
    value_14 = value_12 - value_13 + 1;
    if (value_12 >= value_11 + value_13 || (value_14 = value_11, value_11 < 0)) {
        value_15 = 0;
        if (value_14 > 0)
            value_15 = value_14;
        *pointer_2 = value_15;
    }
LABEL_38:
    LOW8(value_1) = is_menu_third_action_pressed();
    if (!(uint8)value_1)
        goto LABEL_55;
    value_1 = mod_menu_long_21f630;
    value_16 = mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3];
    if (mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3]) {
        LOW8(value_1) = 52 * value_16;
        if (*(int *)&aIiiffb[52 * value_16 - 4] <= 0)
            goto LABEL_55;
        value_1 = mod_menu_long_21f9f0;
        if (!mod_menu_long_21f9f0)
            goto LABEL_54;
        value_17 = (uint32)mod_menu_int_21f640[3 * mod_menu_long_21f630 - 2];
        value_18 = 0;
        text_1 = aIiiibiibiii;
        while (1) {
            if (*(uint32 *)text_1 == (uint32)value_16) {
                if (value_18 == (uint32)value_17) {
                    value_20 = *((uint64 *)text_1 + 7);
                    if (value_20) {
                        *(uint64 *)&mod_menu_block_21f688 = mod_menu_block_21f688 + 1;
                        current_call_given_callback = call_given_callback;
                        if (mod_menu_long_21f670)
                            current_call_given_callback = (int64 (*)(int64 (*)(void)))mod_menu_long_21f670;
                        LOW8(value_1) = ((int64 (*)(int64, int64, int64, int64))current_call_given_callback)(value_20, value_16, value_17,
                                                                                                             mod_menu_long_21f678);
                        goto LABEL_55;
                    }
                LABEL_54:
                    ++*((uint64 *)&mod_menu_block_21f688 + 1);
                    goto LABEL_55;
                }
                ++value_18;
            }
            text_1 += 64;
            if (!--value_1)
                goto LABEL_54;
        }
    }
    if ((uint64)mod_menu_long_21f630 <= 3 && (int)mod_menu_long_21f680 > 0) {
        value_19 = mod_menu_int_21f640[3 * mod_menu_long_21f630++ - 2] + 1;
        value_1 *= 3;
        mod_menu_int_21f640[value_1] = value_19;
        *(uint64 *)&mod_menu_int_21f640[value_1 + 1] = 0;
    }
LABEL_55:
    if (mod_menu_byte_221a00) {
    LABEL_56:
        block_keys_for_frames(62560);
        if (mod_menu_byte_221a00 == 1) {
            LOW8(value_1) = mod_menu_long_21f630;
            if (mod_menu_long_21f630) {
                value_21 = 3 * (mod_menu_long_21f630 - 1);
                if (mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3])
                    value_22 = *(uint32 *)&aIiiffb[52 * mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3] - 4];
                else
                    value_22 = mod_menu_long_21f680;
                value_23 = value_22 - mod_menu_int_21f640[3 * mod_menu_long_21f630 - 1];
                if (value_23 >= BYTE4(mod_menu_block_1be0b0))
                    value_23 = BYTE4(mod_menu_block_1be0b0);
                value_24 = 1;
                if (value_23 >= 2)
                    value_24 = value_23;
                *(float *)&pointer_5 = (float)value_24 * *(float *)&mod_menu_block_1be0b0;
                pointer_3 = &mod_menu_int_21f640[3 * mod_menu_long_21f630 - 3];
                amount_2 = *((float *)&mod_menu_block_1be0a0 + 3) + *(float *)&pointer_5;
                queue_rectangle(*(int *)((char *)&mod_menu_block_1be0c0 + 5), 0, *(float *)&mod_menu_block_1be0a0,
                                *((float *)&mod_menu_block_1be0a0 + 1), *((float *)&mod_menu_block_1be0a0 + 2),
                                *((float *)&mod_menu_block_1be0a0 + 3), 0.0);
                queue_rectangle(*(int *)((char *)&mod_menu_block_1be0c0 + 1), 0, *(float *)&mod_menu_block_1be0a0,
                                *((float *)&mod_menu_block_1be0a0 + 1) + *((float *)&mod_menu_block_1be0a0 + 3),
                                *((float *)&mod_menu_block_1be0a0 + 2), *(float *)&pointer_5, 0.0);
                LOW8(value_1) =
                    queue_outlined_shape((uint32)mod_menu_int_1be0d5, 3, *(float *)&mod_menu_block_1be0a0,
                                         *((float *)&mod_menu_block_1be0a0 + 1), AS(vec_f4, *((float *)&mod_menu_block_1be0a0 + 2)),
                                         AS(vec_f4, amount_2), AS(vec_f4, *((float *)&mod_menu_block_1be0b0 + 3)));
                if ((uint8)mod_menu_block_1be0c0) {
                    measure_text_length_import();
                    text_2 = aMenu;
                    if (*pointer_3)
                        text_2 = &aIiiffb[52 * *pointer_3 - 52];
                    queue_text((int64)text_2, *(int *)((char *)&mod_menu_block_1be0c0 + 13), 2, 0, 0,
                               *(float *)&mod_menu_block_1be0a0 + *(float *)&int_16c7c0,
                               *((float *)&mod_menu_block_1be0a0 + 1) + *(float *)&mod_menu_int_16ca4c,
                               *((float *)&mod_menu_block_1be0b0 + 2));
                    LOW8(value_1) = queue_text(
                        (int64)buffer_1, *(int *)((char *)&mod_menu_block_1be0c0 + 13), 2, 0, 0,
                        (float)(*(float *)&mod_menu_block_1be0a0 + *((float *)&mod_menu_block_1be0a0 + 2)) + *(float *)&mod_menu_int_16c828,
                        *(float *)&mod_menu_int_16ca4c + *((float *)&mod_menu_block_1be0a0 + 1), *((float *)&mod_menu_block_1be0b0 + 2));
                }
                pointer_5 = &mod_menu_int_21f640[value_21];
                if (value_23 > 0) {
                    pointer_4 = &mod_menu_int_21f640[value_21 + 2];
                    for (i = 0; i != value_23; ++i) {
                        LOW8(value_1) = i;
                        value_25 = i + (int64)*pointer_4;
                        amount_1 = (float)((float)i * *(float *)&mod_menu_block_1be0b0) +
                                   (float)(*((float *)&mod_menu_block_1be0a0 + 1) + *((float *)&mod_menu_block_1be0a0 + 3));
                        value_26 = *(pointer_4 - 1);
                        if ((uint32)value_25 == value_26) {
                            amount_2 = (float)((float)i * *(float *)&mod_menu_block_1be0b0) +
                                       (float)(*((float *)&mod_menu_block_1be0a0 + 1) + *((float *)&mod_menu_block_1be0a0 + 3));
                            LOW8(value_1) =
                                queue_rectangle(*(int *)((char *)&mod_menu_block_1be0c0 + 9), 1, *(float *)&mod_menu_block_1be0a0, amount_1,
                                                *((float *)&mod_menu_block_1be0a0 + 2), *(float *)&mod_menu_block_1be0b0, 0.0);
                            amount_1 = amount_2;
                        }
                        if ((uint8)mod_menu_block_1be0c0) {
                            if (*pointer_5) {
                                value_27 = mod_menu_long_21f9f0;
                                if (mod_menu_long_21f9f0) {
                                    value_28 = 0;
                                    text_4 = aIiiibiibiii;
                                    do {
                                        if (*(uint32 *)text_4 == *pointer_5) {
                                            if (value_28 == (uint32)value_25)
                                                goto LABEL_85;
                                            ++value_28;
                                        }
                                        text_4 += 64;
                                        --value_27;
                                    } while (value_27);
                                }
                                text_4 = 0;
                            LABEL_85:
                                text_3 = text_4 + 8;
                                if (!text_4)
                                    text_3 = text_158a67;
                            } else {
                                text_3 = &aIiiffb[52 * value_25];
                            }
                            LOW8(value_1) = queue_text(
                                (int64)text_3, *(uint32 *)((char *)&mod_menu_block_1be0a0 + 4 * ((uint32)value_25 == value_26) + 45), 2, 0,
                                0, *(float *)&mod_menu_block_1be0a0 + *(float *)&int_16c7c0, amount_1 + *(float *)&mod_menu_int_16c74c,
                                *((float *)&mod_menu_block_1be0b0 + 2));
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Fills a record with open flag, depth, selection and item count.
int64 get_mod_menu_state(int64 arg_1) {
    int64 result, value_1, value_2, value_3;
    int value_4;

    result = arg_1;
    *(uint128 *)arg_1 = 0;
    AT(uint64, arg_1, 16) = 0;
    *(uint8 *)arg_1 = mod_menu_byte_221a00;
    value_1 = mod_menu_long_21f630;
    AT(uint64, arg_1, 24) = mod_menu_long_21f630;
    if (value_1) {
        value_2 = 3 * value_1;
        value_3 = *(uint64 *)&mod_menu_int_21f640[3 * value_1 - 3];
        AT(uint64, arg_1, 4) = value_3;
        AT(uint32, arg_1, 12) = mod_menu_int_21f640[value_2 - 1];
        if ((uint32)value_3)
            value_4 = *(uint32 *)&aIiiffb[52 * (int)value_3 - 4];
        else
            value_4 = mod_menu_long_21f680;
        AT(uint32, arg_1, 16) = value_4;
    }
    return result;
}

// Finds the n-th item of a mod and returns its fields.
char get_mod_menu_item(int arg_1, int arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int value_1;
    int64 value_2;
    char *i;

    for (i = aIiiibiibiii; *(uint32 *)i != arg_1; i += 64) {
    LABEL_2:
        if (!--arg_5)
            return 0;
    }
    if (value_1 != arg_2) {
        ++value_1;
        goto LABEL_2;
    }
    if (arg_3) {
        value_2 = *((uint64 *)i + 7);
        *(uint32 *)arg_3 = *((uint32 *)i + 1);
        AT(uint64, arg_3, 8) = i + 8;
        AT(uint64, arg_3, 16) = value_2;
        return 1;
    }
    return 0;
}

// Returns the number of registered mod menus.
int64 get_mod_menu_count(void) {
    return mod_menu_long_21f680;
}

// Copies the menu counters into the caller's record.
uint128 *get_mod_menu_statistics(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[1] = mod_menu_block_21f698;
    *pointer_1 = mod_menu_block_21f688;
    return result;
}

// Clears all mod menu data and restores the default style.
int64 reset_mod_menu(void) {
    mod_menu_long_21f680 = 0;
    mod_menu_long_21f9f0 = 0;
    mod_menu_long_21f630 = 0;
    mod_menu_byte_221a00 = 0;
    mod_menu_block_1be0a0 = mod_menu_block_16b570;
    LOW32(mod_menu_block_1be0b0) = 1024416809;
    BYTE4(mod_menu_block_1be0b0) = 8;
    *(uint16 *)((char *)&mod_menu_block_1be0b0 + 5) = 0;
    BYTE7(mod_menu_block_1be0b0) = 0;
    *((uint64 *)&mod_menu_block_1be0b0 + 1) = mod_menu_long_16b400;
    mod_menu_block_1be0c0 = mod_menu_block_16b350;
    mod_menu_data_1be0d0 = 0x7828C8FF140A0AFFLL;
    HIGH8(mod_menu_int_1be0d5) = -1;
    mod_menu_short_1be0d9 = 0;
    mod_menu_byte_1be0db = 0;
    mod_menu_long_21f670 = 0;
    mod_menu_long_21f678 = 0;
    return memset();
}

// Adds a mod menu when fewer than 16 exist, else counts a refusal. Careful: this C does not know where the
// original gets rdi from; the ELF uses the exact code.
int64 register_mod_menu(void) {
    int64 value_1;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_1 = 0;
    if ((uint64)mod_menu_long_21f680 < 0x10)
        return append_mod_menu_record(value_1, text_1);
    *(uint64 *)&mod_menu_block_21f698 = mod_menu_block_21f698 + 1;
    return 0;
}

// Appends the new record and returns its number. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 append_mod_menu_record(int64 arg_1, char *text_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    mod_menu_long_21f680 = value_1 + 1;
    value_2 = 52 * value_1;
    strncpy();
    aIiiffb[value_2 + 47] = 0;
    *(uint32 *)&aIiiffb[value_2 + 48] = 0;
    return (uint32)mod_menu_long_21f680;
}

// Adds a menu item and returns whether it worked.
int64 try_add_mod_menu_item(int64 arg_1, int64 arg_2) {
    return (int)add_mod_menu_item(arg_1, arg_2) >= 0;
}

// Exported wrapper that registers a mod menu.
int64 export_register_mod_menu(void) {
    return register_mod_menu();
}

// Exported wrapper that adds an item to a mod menu.
int64 export_add_mod_menu_item(int arg_1, int64 arg_2) {
    return try_add_mod_menu_item(arg_1, arg_2);
}

// Edits the game's pause menu layout file to add the host's Settings row.
int64 add_menu_rows_to_layout(uint32 *pointer_1, uint32 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4, char **pointer_2) {
    uint32 value_1, value_6, value_10, value_13, value_18, value_23, value_24, value_29, value_44, value_45, value_46, value_47, value_48,
        value_53;
    uint32 value_59, value_60, value_73;
    uint64 value_2, value_65;
    int64 value_3, value_12, value_14, value_16, value_19, value_20, value_27, value_28, value_30, value_31, value_35, value_39,
        memcpy_import_2, value_50;
    int64 value_51, value_52, value_54, value_55, value_57, value_58, value_62, value_63, value_64, value_66, value_69, value_70, value_71,
        value_72;
    int value_4, value_5, value_7, value_9, value_11, value_15, value_17, value_21, value_22, value_25, value_26, value_32, strlen_2,
        value_33;
    int value_34, value_36, strlen_3, value_37, value_38, value_40, value_41, value_42, value_43, value_49, value_56, value_67, value_68;
    bool value_8;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    char value_61;
    uint32 *pointer_3;
    char *text_1;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char **pointer_6;
    uint32 *pointer_7;
    char **pointer_8;
    uint32 *pointer_9;

    value_51 = arg_2;
    if (arg_1 < 5 || (pointer_3 = pointer_1, *pointer_1 != 809910866) ||
        (value_1 = arg_1, value_66 = arg_4, (value_2 = malloc(8200)) == 0)) {
        *pointer_2 = aItIsNoLayoutFi;
        return 0;
    }
    value_3 = value_2;
    pointer_8 = pointer_2;
    pointer_7 = pointer_1;
    value_53 = arg_1;
    value_54 = 4;
    LOW32(value_64) = arg_3;
    pointer_6 = (char **)arg_3;
    value_62 = 24LL * arg_3;
    value_4 = -1;
    value_5 = 1024;
    value_52 = 0;
    value_73 = 0;
    value_56 = 0;
    value_67 = 1024;
    LOW32(value_57) = 0;
    LOW32(value_70) = 0;
    value_6 = 0;
    value_69 = 0;
    value_55 = arg_1;
    pointer_9 = pointer_1;
    value_65 = value_2;
    do {
        LOW32(value_72) = value_4;
        if (!(uint8)read_layout_node_if_room(&pointer_7) || (LOW32(value_71) = HIGH32(value_54), HIGH32(value_54) > 0x400)) {
            text_1 = aItDoesNotReadA;
            goto LABEL_91;
        }
        if (value_61) {
            value_7 = *((uint8 *)pointer_7 + (uint32)(value_58 + 2)) | (*((uint8 *)pointer_7 + (uint32)(value_58 + 3)) << 8);
            *(uint32 *)(value_3 + 8LL * value_6) = value_58 + 4;
            *(uint32 *)(value_3 + 8LL * value_6 + 4) = value_7;
            if (is_layout_name_equal(pointer_3, value_3, value_6, aHashparameter))
                value_5 = value_6;
            value_8 = !is_layout_name_equal(pointer_3, value_3, value_6, aEventchannel);
            value_9 = value_67;
            if (!value_8)
                value_9 = value_6;
            value_67 = value_9;
        }
        value_10 = value_60;
        if (value_60 != 65533) {
            if (value_60 == 0xFFFF) {
                value_11 = value_72;
                if ((int)value_69 > 0) {
                    if ((uint32)value_69 - 1 == (uint32)value_72) {
                        LOW32(value_12) = -1;
                        value_73 = value_59;
                        value_69 = (uint32)value_72;
                        goto LABEL_38;
                    }
                    value_69 = (uint32)(value_69 - 1);
                LABEL_36:
                    LOW32(value_12) = value_11;
                    goto LABEL_38;
                }
                text_1 = aItClosesMoreTh;
            LABEL_91:
                *pointer_8 = text_1;
                value_18 = 0;
                goto LABEL_92;
            }
            if (value_60 <= 0xFFF) {
                if ((uint32)value_69 == 64) {
                    text_1 = aItIsDeeperThan;
                    goto LABEL_91;
                }
                value_16 = (int)value_69;
                value_69 = (uint32)(value_69 + 1);
                value_16 *= 3;
                *((uint32 *)&pointer_5 + value_16) = value_58;
                *((uint32 *)&pointer_5 + value_16 + 1) = value_10;
                *(&value_47 + value_16) = value_6;
            }
        LABEL_31:
            LOW32(value_12) = value_72;
            goto LABEL_38;
        }
        value_68 = value_5;
        value_63 = HIGH32(value_58);
        value_13 = value_59 - HIGH32(value_58);
        if ((int)value_64 > 0) {
            value_14 = 0;
            while (value_13 != (uint32)strlen() + 1 || (uint32)strncasecmp()) {
                value_14 += 24;
                if (value_62 == value_14)
                    goto LABEL_23;
            }
            text_1 = aItHasOurRowsAl;
            goto LABEL_91;
        }
    LABEL_23:
        value_11 = value_72;
        if ((int)value_72 >= 0 && value_13 == 12) {
            pointer_3 = pointer_9;
            value_15 = (uint8)value_70;
            if (!(*(uint64 *)((char *)pointer_9 + value_63) ^ 0x5F58444E495F4D50LL |
                  *(uint32 *)((char *)pointer_9 + value_63 + 8) ^ 0x544553LL))
                value_15 = 1;
            LOW32(value_70) = value_15;
            LOW32(value_12) = value_72;
            value_3 = value_65;
            value_1 = value_55;
            value_5 = value_68;
        } else {
            value_17 = value_69;
            value_1 = value_55;
            pointer_3 = pointer_9;
            value_5 = value_68;
            if ((int)value_69 >= 3 && value_13 == 26) {
                vector_1 = mm_or_si128(
                    mm_xor_si128(mm_loadu_si128((const Vec128 *)((char *)pointer_9 + value_63 + 10)), (Vec128)mod_menu_block_16bae0),
                    mm_xor_si128(mm_loadu_si128((const Vec128 *)((char *)pointer_9 + value_63)), (Vec128)mod_menu_block_16b270));
                value_3 = value_65;
                if (!mm_testz_si128(vector_1, vector_1))
                    goto LABEL_36;
                if (!is_layout_name_equal(pointer_9, value_65, *((uint32 *)&pointer_5 + 3 * (uint32)(value_69 - 1) + 1), aName) ||
                    !is_layout_name_equal(pointer_3, value_3, *((uint32 *)&pointer_5 + 3 * (uint32)(value_17 - 3) + 1), aChildren)) {
                    goto LABEL_31;
                }
                LOW32(value_57) = value_57 + 1;
                value_12 = (uint32)(value_17 - 2);
                value_52 = *((uint32 *)&pointer_5 + 3 * value_12);
                value_56 = *(&value_47 + 3 * value_12);
            } else {
                LOW32(value_12) = value_72;
                value_3 = value_65;
            }
        }
    LABEL_38:
        value_6 = value_71;
        value_4 = value_12;
    } while ((uint32)value_54 < value_1);
    if ((uint32)value_69) {
        text_1 = aItDoesNotEndWh;
        goto LABEL_91;
    }
    text_1 = aTheSettingsRow;
    if ((uint32)value_57 != 1)
        goto LABEL_91;
    value_19 = value_66;
    if (!value_73)
        goto LABEL_91;
    if (!(uint8)value_70) {
        text_1 = aTheSettingsRow_0;
        goto LABEL_91;
    }
    text_1 = aNoEventWithANa;
    if (value_5 == 1024 || value_67 == 1024)
        goto LABEL_91;
    *pointer_8 = 0;
    value_58 = value_19;
    value_20 = value_73;
    memcpy_import();
    if ((int)value_64 > 0) {
        value_50 = value_20;
        pointer_8 = 0;
        vector_3 = mm_unpacklo_epi64((Vec128)0x4C5F424146455250uLL, (Vec128)0x6D6574495F747369uLL);
        vector_4 = mm_unpacklo_epi64((Vec128)0x535F6D6574495F74uLL, (Vec128)0x73676E69747465uLL);
        value_72 = value_73;
        value_68 = value_5;
        while (1) {
            pointer_5 = pointer_3;
            value_47 = value_1;
            value_48 = value_52;
            value_49 = value_56;
            if ((uint32)value_52 < value_73)
                break;
        LABEL_86:
            pointer_8 = (char **)((char *)pointer_8 + 1);
            value_1 = value_55;
            if (pointer_8 == pointer_6) {
                value_44 = value_72;
                value_45 = value_73;
                goto LABEL_94;
            }
        }
        value_70 = value_51 + 24LL * (uint64)pointer_8;
        value_21 = -1;
        value_22 = 0;
        value_64 = 0;
        value_63 = 0;
        value_57 = 0;
        while (2) {
            LOW32(value_62) = value_21;
            if (!(uint8)read_layout_node_if_room(&pointer_5))
                goto LABEL_86;
            value_23 = value_54;
            value_22 -= value_54 == 0xFFFF;
            value_21 = value_62;
            if ((int)value_62 >= 0) {
                if (!((uint32)value_54 ^ 0xFFFF | (uint32)value_62 ^ value_22))
                    value_21 = -1;
                value_22 += (uint32)value_54 < 0x1000;
            LABEL_85:
                if (value_48 >= value_73)
                    goto LABEL_86;
                continue;
            }
            break;
        }
        value_24 = value_53 - HIGH32(pointer_7);
        if ((value_63 & 1) != 0) {
            if ((value_64 & 1) == 0 && !AT(uint8, value_70, 16) && (uint32)value_54 <= 0xFFF)
                goto LABEL_70;
        } else if ((uint32)value_54 <= 0xFFF) {
            if (is_layout_name_equal(pointer_9, value_65, value_54, aScripteventop)) {
                value_25 = value_72;
                value_26 = value_72;
                value_27 = value_66;
                *(uint16 *)(value_66 + (uint32)value_72) = value_23;
                value_28 = (uint32)(value_26 + 2);
                *(uint16 *)(value_27 + value_28 + 4) = 0;
                AT(uint32, value_27, value_28) = 0;
                value_59 = value_25 + 8;
                write_layout_text_property(&value_58, value_67, aPauseMenu);
                write_layout_text_property(&value_58, value_68, *(uint64 *)value_70);
                value_29 = value_59;
                value_66 = value_58;
                AT(uint16, value_58, value_59) = -1;
                value_30 = value_29 + 2;
                value_72 = value_30;
                value_59 = value_30;
                LOW8(value_30) = 1;
                value_63 = value_30;
                value_21 = value_22++;
            LABEL_72:
                pointer_3 = pointer_9;
                goto LABEL_85;
            }
            value_32 = 2;
            if (AT(uint8, value_70, 16) | value_64 & 1) {
            LABEL_83:
                value_71 = (uint32)(value_23 < 0x1000) + value_22;
                pointer_4 = pointer_9;
                value_41 = value_72;
                LOW32(value_69) = value_24;
                memcpy_import();
                value_42 = value_32 + value_41;
                value_43 = value_69;
                memcpy_import();
                value_22 = value_71;
                pointer_3 = pointer_4;
                value_72 = (uint32)(value_43 + value_42);
                value_59 = value_43 + value_42;
                goto LABEL_84;
            }
        LABEL_70:
            value_32 = 2;
            if (is_layout_name_equal(pointer_9, value_65, value_23, aFlowop)) {
                value_21 = value_22;
                LOW8(value_31) = 1;
                value_64 = value_31;
                ++value_22;
                goto LABEL_72;
            }
            goto LABEL_83;
        }
        value_32 = 2;
        if ((uint32)value_54 != 65533)
            goto LABEL_83;
        if (value_24 == 12) {
            value_32 = 6;
            if (*(uint64 *)((char *)pointer_9 + HIGH32(pointer_7)) ^ 0x5F58444E495F4D50LL |
                *(uint32 *)((char *)pointer_9 + HIGH32(pointer_7) + 8) ^ 0x544553LL)
                goto LABEL_83;
            strlen_2 = strlen();
            value_33 = value_72;
            value_34 = value_72;
            value_35 = value_66;
            *(uint16 *)(value_66 + (uint32)value_72) = -3;
            *(uint16 *)(value_35 + (uint32)(value_34 + 2)) = strlen_2 + 1;
            *(uint16 *)(value_35 + (uint32)(value_33 + 4)) = 0;
            memcpy_import();
            value_36 = strlen_2 + value_33;
            value_72 = (uint32)(value_36 + 7);
            value_59 = value_36 + 7;
        } else {
            value_32 = 6;
            if ((value_57 & 1) != 0)
                goto LABEL_83;
            if (value_24 != 26)
                goto LABEL_83;
            vector_2 = mm_or_si128(mm_xor_si128(mm_loadu_si128((const Vec128 *)((char *)pointer_9 + HIGH32(pointer_7) + 10)), vector_4),
                                   mm_xor_si128(mm_loadu_si128((const Vec128 *)((char *)pointer_9 + HIGH32(pointer_7))), vector_3));
            if (!mm_testz_si128(vector_2, vector_2))
                goto LABEL_83;
            strlen_3 = strlen();
            value_37 = value_72;
            value_38 = value_72;
            value_39 = value_66;
            *(uint16 *)(value_66 + (uint32)value_72) = -3;
            *(uint16 *)(value_39 + (uint32)(value_38 + 2)) = strlen_3 + 1;
            *(uint16 *)(value_39 + (uint32)(value_37 + 4)) = 0;
            memcpy_import_2 = memcpy_import();
            value_40 = strlen_3 + value_37;
            value_72 = (uint32)(value_40 + 7);
            value_59 = value_40 + 7;
            LOW8(memcpy_import_2) = 1;
            value_57 = memcpy_import_2;
        }
        pointer_3 = pointer_9;
    LABEL_84:
        value_21 = value_62;
        goto LABEL_85;
    }
    value_45 = value_73;
    value_44 = value_73;
LABEL_94:
    value_46 = value_1 - value_45;
    memcpy_import();
    value_18 = value_44 + value_46;
LABEL_92:
    free();
    return value_18;
}

// Reads the next node header if at least two bytes remain.
int64 read_layout_node_if_room(int64 arg_1) {
    int64 value_1, value_2, value_3, result;
    uint32 value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = AT(uint32, arg_1, 8) - AT(uint32, arg_1, 12);
    if (value_4 < 2)
        return 0;
    LOW8(result) = read_layout_node((int64 *)arg_1, value_3, value_1, value_2, value_4);
    return result;
}

// Decodes one node header of the binary layout file. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
char read_layout_node(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_10, value_11, value_12;
    uint32 value_2, value_3, value_4, value_5, value_7, value_8, value_9;
    int value_6;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = value_1 + 2;
    value_3 = *(uint8 *)(*pointer_1 + (uint32)(value_1 + 1));
    value_4 = *(uint8 *)(*pointer_1 + value_1) | (value_3 << 8);
    *(uint32 *)arg_1 = value_1;
    AT(uint32, arg_1, 4) = value_1 + 2;
    AT(uint32, arg_1, 8) = value_1 + 2;
    AT(uint32, arg_1, 12) = value_4;
    AT(uint8, arg_1, 16) = 0;
    switch (value_4) {
    case 0xFFFBu:
        value_7 = 2;
        goto LABEL_8;
    case 0xFFFDu:
        if (arg_4 < 6)
            return 0;
        value_5 = value_1 + 6;
        AT(uint32, arg_1, 4) = value_5;
        value_6 = *((uint32 *)pointer_1 + 3);
        value_7 = (*(uint8 *)(*pointer_1 + (uint32)(value_6 + 5)) << 24) | *(uint8 *)(*pointer_1 + (uint32)(value_6 + 2)) |
                  (*(uint8 *)(*pointer_1 + (uint32)(value_6 + 3)) << 8) | (*(uint8 *)(*pointer_1 + (uint32)(value_6 + 4)) << 16);
        value_2 = value_5;
        goto LABEL_8;
    case 0xFFFFu:
        *((uint32 *)pointer_1 + 3) = value_2;
        return 1;
    }
    if (value_4 <= 0x6FFF) {
        value_9 = value_4 & 0xFFF;
        if (value_9 <= *((uint32 *)pointer_1 + 4)) {
            if (value_9 == *((uint32 *)pointer_1 + 4)) {
                if (arg_4 < 4)
                    return 0;
                value_10 = *pointer_1;
                value_11 = (uint32)(value_1 + 3);
                if (arg_4 - 4 < (*(uint8 *)(*pointer_1 + value_2) | (*(uint8 *)(*pointer_1 + value_11) << 8)))
                    return 0;
                AT(uint8, arg_1, 16) = 1;
                *((uint32 *)pointer_1 + 4) = value_9 + 1;
                value_2 = value_1 + (AT(uint8, value_10, value_2) | (AT(uint8, value_10, value_11) << 8)) + 4;
                AT(uint32, arg_1, 4) = value_2;
            }
            if ((value_3 & 0xFFFFFFF0) != 0x60 || *((uint32 *)pointer_1 + 2) - value_2 >= 2) {
                value_12 = value_3 >> 4;
                if ((uint32)value_12 == 6)
                    value_7 = (*(uint8 *)(*pointer_1 + value_2 + 1) << 8) + *(uint8 *)(*pointer_1 + value_2) + 2;
                else
                    value_7 = mod_menu_data_186d5c[value_12];
            LABEL_8:
                if (value_7 <= *((uint32 *)pointer_1 + 2) - value_2) {
                    value_8 = value_7 + value_2;
                    *((uint32 *)pointer_1 + 3) = value_8;
                    AT(uint32, arg_1, 8) = value_8;
                    return 1;
                }
            }
        }
    }
    return 0;
}

// Compares a layout string table entry with a name ignoring case.
bool is_layout_name_equal(int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    int value_1;

    value_1 = *(uint32 *)(arg_2 + 8LL * arg_3 + 4);
    return value_1 == (uint32)strlen() && (uint32)strncasecmp() == 0;
}

// Writes a named property node with its terminator into the new layout.
int64 write_layout_text_property(int64 *pointer_1, int16 arg_1, int64 arg_2) {
    int64 value_1, value_2, result;

    *(uint16 *)(*pointer_1 + *((uint32 *)pointer_1 + 2)) = arg_1;
    value_1 = (uint32)(*((uint32 *)pointer_1 + 2) + 2);
    *((uint32 *)pointer_1 + 2) = value_1;
    value_2 = *pointer_1;
    *(uint16 *)(value_2 + value_1 + 4) = 0;
    AT(uint32, value_2, value_1) = 0;
    *((uint32 *)pointer_1 + 2) += 6;
    write_layout_string(pointer_1, arg_2);
    result = *pointer_1;
    *(uint16 *)(*pointer_1 + *((uint32 *)pointer_1 + 2)) = -1;
    *((uint32 *)pointer_1 + 2) += 2;
    return result;
}

// Writes a length-prefixed string node into the layout.
int64 write_layout_string(int64 arg_1, int64 arg_2) {
    int strlen_2;
    int64 value_1, value_2, result;

    strlen_2 = strlen() + 1;
    *(uint16 *)(*(uint64 *)arg_1 + AT(uint32, arg_1, 8)) = -3;
    value_1 = (uint32)(AT(uint32, arg_1, 8) + 2);
    AT(uint32, arg_1, 8) = value_1;
    *(uint16 *)(*(uint64 *)arg_1 + value_1) = strlen_2;
    value_2 = (uint32)(AT(uint32, arg_1, 8) + 2);
    AT(uint32, arg_1, 8) = value_2;
    *(uint16 *)(*(uint64 *)arg_1 + value_2) = 0;
    AT(uint32, arg_1, 8) += 2;
    result = memcpy_import();
    AT(uint32, arg_1, 8) += strlen_2;
    return result;
}

// Stores the game base used by the pause menu hooks and clears their flags.
int64 set_menu_hook_base(int64 arg_1) {
    int64 result;

    long_2a89b0 = arg_1;
    result = 0;
    mod_menu_byte_2a89b8 = 0;
    mod_menu_byte_2a89b9 = 0;
    return result;
}

// Returns whether the pause menu hook is in.
char is_pause_menu_hooked(void) {
    return mod_menu_byte_2a89b8;
}

// Installs hooks on the pause menu when a mod wants its own row.
void hook_pause_menu() {
    if (!mod_menu_byte_2a89b8 && are_web_page_hooks_available() &&
        (has_pause_menu_rows() ||
         long_2a89b0 && (is_function_redirected(10352928) || AT(uint8, long_2a89b0, 10352928) == 0xE9 ||
                         long_2a89b0 && (is_function_redirected(28927840) || AT(uint8, long_2a89b0, 28927840) == 0xE9)))) {
        if (!mod_menu_byte_2a89b9) {
            mod_menu_byte_2a89b9 = 1;
            return_without_effect();
            write_log_line_cc1cc(aAModWantsItsRo);
        }
        mod_menu_byte_2a89b8 = install_web_page_hooks(hook_screen_layout_load, hook_menu_choice);
        if (mod_menu_byte_2a89b8)
            write_log_line_cc1cc(aPauseMenuHooke);
    }
}

// Watches each screen layout the game loads and offers it to a mod or the host.
int64 hook_screen_layout_load(int64 arg_1, uint32 *pointer_1, uint32 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    int64 value_1, value_3, value_4, value_5;
    uint32 value_2;
    uint32 *pointer_2;
    uint64 buffer_1[2];

    pointer_2 = pointer_1;
    if (pointer_1 && arg_2 >= 5) {
        pointer_1 = (uint32 *)*pointer_1;
        value_1 = (uint32)atomic_fetch_add(&mod_menu_int_2a89bc, 1u);
        if (((uint32)pointer_1 == 809910866 || (int)value_1 <= 11) && atomic_fetch_add(&mod_menu_int_2a89c0, 1u) <= 79)
            write_log_line_cc1cc(aScreenLayout08, pointer_1, arg_2, value_1, arg_4, arg_5);
        if (long_2a89b0 && (is_function_redirected(10352928) || AT(uint8, long_2a89b0, 10352928) == 0xE9) && *pointer_2 == 809910866) {
            buffer_1[0] = arg_1;
            buffer_1[1] = pointer_2;
            value_2 = arg_2;
            value_3 = arg_3;
            value_4 = arg_4;
            value_5 = 0;
            if (run_call_on_script_thread(0x64u, call_mod_screen_layout_handler, buffer_1))
                return value_5;
            pointer_1 = (uint32 *)arg_2;
            write_log_line_cc1cc("a screen layout of %u bytes went by without the mod seeing it", arg_2);
        }
    }
    return load_screen_layout_with_changes(arg_1, pointer_1, pointer_2, arg_2, arg_3, arg_4);
}

// Watches a chosen menu row, handling host rows and offering it to mods.
int64 hook_menu_choice(int64 arg_1, uint32 arg_2, uint32 *pointer_1) {
    uint32 value_1, value_4;
    int64 value_3, value_5;
    int64 (*value_2)(int64, uint64, uint32 *);
    uint32 *pointer_2;

    if (pointer_1) {
        if ((uint8)filter_pause_menu_event(arg_2, *pointer_1))
            return 0;
        if (long_2a89b0 && (is_function_redirected(28927840) || AT(uint8, long_2a89b0, 28927840) == 0xE9)) {
            value_3 = arg_1;
            value_4 = arg_2;
            pointer_2 = pointer_1;
            value_5 = 0;
            value_1 = 2;
            if (*pointer_1 == -1203660660)
                value_1 = 100;
            if (run_call_on_script_thread(value_1, call_mod_menu_choice_handler, &value_3))
                return value_5;
            mark_web_message_received();
            if (*pointer_1 == -1203660660 && mod_menu_int_2a89d4 <= 9) {
                ++mod_menu_int_2a89d4;
                write_log_line_cc1cc("chosen in a menu: channel %08x, row %08x, and it went by without the mod seeing it", arg_2,
                                     pointer_1[2]);
            }
        }
    }
    value_2 = (int64 (*)(int64, uint64, uint32 *))get_web_permission_routine();
    mod_menu_byte_2a89d8 = 1;
    if (value_2)
        return value_2(arg_1, arg_2, pointer_1);
    return 0;
}

// Calls the mod's screen layout function with the mod marked current.
uint64 call_mod_screen_layout_handler(int64 arg_1) {
    uint32 current_caller_mod;
    int64 current_caller_mod_2;
    int buffer_1[7];

    find_redirect_target(10352928);
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 7);
    mod_menu_long_2a89c8 = AT(uint64, arg_1, 8);
    AT(uint64, arg_1, 40) = ((int64 (*)(int *, int64, uint64, uint64, int64, uint64))(long_2a89b0 + 10352928))(
        buffer_1, current_caller_mod_2, 0, *(uint64 *)arg_1, mod_menu_long_2a89c8, AT(uint32, arg_1, 16));
    return leave_mod_context(buffer_1);
}

// Logs mod changes to a layout, adds the host's rows and passes it to the game.
int64 load_screen_layout_with_changes(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5, int64 arg_6) {
    int64 rows_to_layout, value_2, value_3;
    int64 (*value_1)(int64, int64, int64, int64, int64);
    uint32 buffer_1[11];

    value_1 = (int64 (*)(int64, int64, int64, int64, int64))((void *(*)())get_web_check_routine)(arg_1, arg_2);
    if (mod_menu_long_2a89c8 != arg_3 && mod_menu_int_2a89d0 <= 3) {
        ++mod_menu_int_2a89d0;
        write_log_line_cc1cc("a mod changed a screen layout: now %u bytes", arg_4);
    }
    buffer_1[0] = 0;
    if (arg_3 && arg_4 >= 5 && value_1) {
        rows_to_layout = add_mod_rows_to_layout((uint32 *)arg_3, arg_4, (int *)buffer_1);
        value_2 = buffer_1[0];
    } else {
        value_2 = 0;
        rows_to_layout = 0;
        value_3 = 0;
        if (!value_1)
            goto LABEL_13;
    }
    if (rows_to_layout)
        arg_3 = rows_to_layout;
    else
        value_2 = arg_4;
    value_3 = value_1(arg_1, arg_3, value_2, arg_5, arg_6);
LABEL_13:
    free();
    return value_3;
}

// Calls the mod's menu choice function and logs whether it kept the row.
int64 call_mod_menu_choice_handler(int64 arg_1) {
    uint32 current_caller_mod, value_1, value_2;
    int64 current_caller_mod_2;
    uint32 *pointer_1;
    const char *text_1;
    int buffer_1[5];

    find_redirect_target(28927840);
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 7);
    mod_menu_byte_2a89d8 = 0;
    AT(uint64, arg_1, 24) = ((int64 (*)(int *, int64, uint64, uint64, uint64))(long_2a89b0 + 28927840))(
        buffer_1, current_caller_mod_2, AT(uint32, arg_1, 8), *(uint64 *)arg_1, AT(uint64, arg_1, 16));
    pointer_1 = *(uint32 **)(arg_1 + 16);
    if (*pointer_1 == -1203660660 && mod_menu_int_2a89dc <= 29) {
        value_1 = AT(uint32, arg_1, 8);
        value_2 = pointer_1[2];
        if (JOIN64(value_2, value_1) != mod_menu_int_2a89e0) {
            ++mod_menu_int_2a89dc;
            LOW32(mod_menu_int_2a89e0) = value_1;
            HIGH32(mod_menu_int_2a89e0) = value_2;
            text_1 = aAModKeepsIt;
            if ((mod_menu_byte_2a89d8 & 1) != 0)
                text_1 = (const char *)&data_15b0c2;
            write_log_line_cc1cc("chosen in a menu: channel %08x, row %08x%s", value_1, value_2, text_1);
        }
    }
    return leave_mod_context(buffer_1);
}

// Passes a menu choice on to the game's original function.
int64 call_original_menu_choice(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 (*value_1)(int64, uint64, int64);

    value_1 = (int64 (*)(int64, uint64, int64))((void *(*)())get_web_permission_routine)(arg_1);
    mod_menu_byte_2a89d8 = 1;
    if (value_1)
        return value_1(arg_1, arg_2, arg_3);
    else
        return 0;
}

// Adds a settings entry of the first kind by name and returns its id.
int64 add_mod_settings_page(int64 arg_1) {
    uint32 value_1;
    uint32 *add_mod_settings_entry_2;

    value_1 = 0;
    add_mod_settings_entry_2 = (uint32 *)add_mod_settings_entry(0, 0, (const char *)arg_1);
    if (add_mod_settings_entry_2)
        return *add_mod_settings_entry_2;
    return value_1;
}

// Finds or creates a settings entry of a kind under a parent, up to 512.
int64 add_mod_settings_entry(char arg_1, int arg_2, const char *text_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_9;
    uint64 malloc_2;
    int value_8;

    if (mod_menu_int_319c38 != 512) {
        if (arg_1 == 3) {
            if (mod_menu_int_319c38 <= 0)
                return 0;
            value_1 = 0;
            value_4 = 0;
            while (1) {
                if (arg_2) {
                    value_5 = mod_menu_long_319c40[value_4];
                    if (*(uint32 *)value_5 == arg_2)
                        break;
                }
                if (mod_menu_int_319c38 == ++value_4)
                    return value_1;
            }
            if (AT(uint8, value_5, 8) != 2)
                return 0;
        } else if (arg_1 == 2) {
            if (mod_menu_int_319c38 <= 0)
                return 0;
            value_1 = 0;
            value_2 = 0;
            while (1) {
                if (arg_2) {
                    value_3 = mod_menu_long_319c40[value_2];
                    if (*(uint32 *)value_3 == arg_2)
                        break;
                }
                if (mod_menu_int_319c38 == ++value_2)
                    return value_1;
            }
            if (AT(uint8, value_3, 8) != 1)
                return 0;
        }
        if (arg_1 != 1 || !arg_2)
            goto LABEL_33;
        if (mod_menu_int_319c38 > 0) {
            value_1 = 0;
            value_6 = 0;
            while (1) {
                value_7 = mod_menu_long_319c40[value_6];
                if (*(uint32 *)value_7 == arg_2)
                    break;
                if (mod_menu_int_319c38 == ++value_6)
                    return value_1;
            }
            if (!AT(uint8, value_7, 8)) {
            LABEL_33:
                malloc_2 = malloc(600);
                if (malloc_2) {
                    value_1 = malloc_2;
                    memset();
                    value_8 = mod_menu_int_1ea6ac++;
                    *(uint32 *)value_1 = value_8;
                    AT(uint32, value_1, 4) = arg_2;
                    AT(uint8, value_1, 8) = arg_1;
                    measure_text_length_import();
                    value_9 = mod_menu_int_319c38++;
                    mod_menu_long_319c40[value_9] = value_1;
                    return value_1;
                }
            }
        }
    }
    return 0;
}

// Adds an entry of kind 1 under a parent and returns its id.
int64 add_mod_settings_item_kind1(uint32 arg_1, int64 arg_2) {
    uint32 *add_mod_settings_entry_2;

    add_mod_settings_entry_2 = (uint32 *)add_mod_settings_entry(1, arg_1, (const char *)arg_2);
    if (add_mod_settings_entry_2)
        return *add_mod_settings_entry_2;
    else
        return 0;
}

// Adds an entry of kind 2 under a parent and returns its id.
int64 add_mod_settings_item_kind2(uint32 settings_item_kind1, int64 arg_1) {
    uint32 *add_mod_settings_entry_2;

    add_mod_settings_entry_2 = (uint32 *)add_mod_settings_entry(2, settings_item_kind1, (const char *)arg_1);
    if (add_mod_settings_entry_2)
        return *add_mod_settings_entry_2;
    else
        return 0;
}

// Adds a value entry with limits and a starting value.
int64 add_mod_settings_value_item(uint32 arg_1, int64 arg_2, const char *text_1, int64 arg_3) {
    int64 add_mod_settings_entry_2, value_2;
    int value_1;
    float fminf_2, fminf_3;
    uint32 *add_mod_settings_entry_3;

    add_mod_settings_entry_2 = add_mod_settings_entry(3, arg_1, (const char *)arg_2);
    if (!add_mod_settings_entry_2)
        return 0;
    add_mod_settings_entry_3 = (uint32 *)add_mod_settings_entry_2;
    copy_memory((void *)(add_mod_settings_entry_2 + 528), (const void *)arg_3, 0x48u);
    measure_text_length_import();
    value_1 = AT(uint32, arg_3, 4);
    fminf_2 = AT(float, arg_3, 24);
    if (*((uint8 *)add_mod_settings_entry_3 + 528)) {
        LOW32(value_2) = add_mod_settings_entry_3[134];
        if ((int)value_2 <= value_1) {
            if ((int)add_mod_settings_entry_3[135] < value_1)
                value_1 = add_mod_settings_entry_3[135];
            LOW32(value_2) = value_1;
        }
    } else {
        value_2 = value_1 != 0;
    }
    add_mod_settings_entry_3[133] = value_2;
    fminf_3 = *((float *)add_mod_settings_entry_3 + 139);
    if (fminf_3 <= fminf_2)
        fminf_3 = AS(float, fminf(AS(vec_f4, *((float *)add_mod_settings_entry_3 + 140)), AS(vec_f4, fminf_2)));
    *((float *)add_mod_settings_entry_3 + 138) = fminf_3;
    return *add_mod_settings_entry_3;
}

// Limits a new value to the entry's range and stores it.
int64 set_clamped_setting_value(int64 setting_value_data, int arg_1, float fminf_2) {
    int64 result;
    float fminf_3;

    if (*(uint8 *)setting_value_data) {
        result = AT(uint32, setting_value_data, 8);
        if ((int)result <= arg_1) {
            if (AT(uint32, setting_value_data, 12) < arg_1)
                arg_1 = AT(uint32, setting_value_data, 12);
            result = (uint32)arg_1;
        }
    } else {
        result = arg_1 != 0;
    }
    AT(uint32, setting_value_data, 4) = result;
    fminf_3 = AT(float, setting_value_data, 28);
    if (fminf_3 <= fminf_2)
        fminf_3 = AS(float, fminf(AS(vec_f4, AT(float, setting_value_data, 32)), AS(vec_f4, fminf_2)));
    AT(float, setting_value_data, 24) = fminf_3;
    return result;
}

// Removes an entry by id, along with related entries.
int64 remove_mod_settings_entry(int settings_item_kind1) {
    uint32 value_1;
    int value_2, value_4, value_5;
    int64 value_3, value_6;
    int64 *pointer_1;
    int *pointer_2;

    value_2 = mod_menu_int_319c38;
    if (mod_menu_int_319c38 <= 0) {
        LOW32(value_3) = 0;
    } else {
        pointer_1 = mod_menu_long_319c40;
        value_3 = 0;
        while (*(uint32 *)*pointer_1 != settings_item_kind1) {
            ++value_3;
            ++pointer_1;
            if (mod_menu_int_319c38 == value_3)
                return 0;
        }
    }
    LOW8(value_1) = settings_item_kind1 != 0 && (uint32)value_3 != mod_menu_int_319c38;
    if ((uint8)value_1 == 1) {
        value_6 = mod_menu_long_319c40[(uint32)value_3];
        value_4 = --mod_menu_int_319c38;
        memmove();
        if (value_2 >= 2) {
            value_5 = 0;
            do {
                pointer_2 = (int *)mod_menu_long_319c40[value_5];
                if (pointer_2[1] == settings_item_kind1) {
                    remove_mod_settings_entry(*pointer_2);
                    value_5 = 0;
                    value_4 = mod_menu_int_319c38;
                } else {
                    ++value_5;
                }
            } while (value_5 < value_4);
        }
        if (AT(uint8, value_6, 8) == 3) {
            free();
            free();
        }
        if (mod_menu_int_1ea6a8 == settings_item_kind1)
            mod_menu_int_1ea6a8 = -1;
        free();
    } else {
        return 0;
    }
    return value_1;
}

// Returns the value record of the entry with the given id.
int64 find_setting_value_data(int arg_1) {
    int64 value_1, value_2, value_3, result;

    if (mod_menu_int_319c38 <= 0) {
        value_1 = 0;
    } else {
        value_1 = 0;
        value_2 = 0;
        while (1) {
            if (arg_1) {
                value_3 = mod_menu_long_319c40[value_2];
                if (*(uint32 *)value_3 == arg_1)
                    break;
            }
            if (mod_menu_int_319c38 == ++value_2)
                goto LABEL_10;
        }
        value_1 = 0;
        if (AT(uint8, value_3, 8) == 3)
            value_1 = mod_menu_long_319c40[value_2];
    }
LABEL_10:
    result = value_1 + 528;
    if (!value_1)
        return 0;
    return result;
}

extern _UNKNOWN inside_63b36;

// Returns early when there are no entries, else checks the entry kind. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_value_item_start(void) {
    int64 value_1, result;
    int value_2;
    const char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text_1 = 0;
    if (mod_menu_int_319c38 <= 0)
        continue_at(inside_63b36);
    LOW8(result) = is_setting_value_item(value_2, text_1, value_1, (uint32)mod_menu_int_319c38);
    return result;
}

// Tells whether the entry with this id is a value entry.
char is_setting_value_item(int arg_1, const char *text_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_3;
    uint64 value_2;

    value_1 = 8 * arg_3;
    value_2 = 0;
    while (1) {
        if (arg_1) {
            value_3 = mod_menu_long_319c40[value_2 / 8];
            if (*(uint32 *)value_3 == arg_1)
                break;
        }
        value_2 += 8LL;
        if (value_1 == value_2)
            return 0;
    }
    if (AT(uint8, value_3, 8) == 3) {
        measure_text_length_import();
        return 1;
    }
    return 0;
}

extern _UNKNOWN inside_63ba3;

// Returns early when there are no entries, else reads the changed flag. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 check_changed_flag_start(void) {
    int value_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (mod_menu_int_319c38 <= 0)
        continue_at(inside_63ba3);
    LOW8(result) = take_setting_changed_flag(value_1);
    return result;
}

// Returns and clears the changed flag of a value entry. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
bool take_setting_changed_flag(int arg_1) {
    int64 value_1, value_2, value_4;
    uint64 value_3;
    bool result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 8 * value_1;
    value_3 = 0;
    while (1) {
        if (arg_1) {
            value_4 = mod_menu_long_319c40[value_3 / 8];
            if (*(uint32 *)value_4 == arg_1)
                break;
        }
        value_3 += 8LL;
        if (value_2 == value_3)
            return 0;
    }
    if (AT(uint8, value_4, 8) == 3) {
        result = AT(uint8, value_4, 9) != 0;
        AT(uint8, value_4, 9) = 0;
        return result;
    }
    return 0;
}

// Chooses which settings page is open and resets the cursor.
char select_mod_settings_page(int arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5;
    bool value_6;
    int value_7;
    int64 *pointer_1;

    value_1 = (uint32)mod_menu_int_319c38;
    if (mod_menu_int_319c38 <= 0) {
        LOW32(value_5) = 0;
        value_6 = arg_1 == 0;
        arg_1 = 0;
        if (value_6) {
        LABEL_20:
            mod_menu_int_1ea6a8 = arg_1;
            mod_menu_int_31ac40 = value_5;
            mod_menu_int_31ac44 = 0;
            mod_menu_int_31ac48 = 0;
            mod_menu_int_31ac4c = -1;
            return_without_effect();
            LOW8(value_5) = 1;
        }
    } else {
        value_2 = 0;
        pointer_1 = mod_menu_long_319c40;
        value_3 = 0;
        while (1) {
            if (arg_1) {
                value_4 = mod_menu_long_319c40[value_3];
                if (*(uint32 *)value_4 == arg_1)
                    break;
            }
            if (mod_menu_int_319c38 == ++value_3)
                goto LABEL_11;
        }
        value_2 = 0;
        if (AT(uint8, value_4, 8) == 1)
            value_2 = mod_menu_long_319c40[value_3];
    LABEL_11:
        value_5 = value_2;
        if (!arg_1)
            goto LABEL_17;
        value_5 = value_2;
        if (value_2)
            goto LABEL_17;
        while (*(uint32 *)*pointer_1 != arg_1) {
            ++pointer_1;
            if (!--value_1) {
                LOW8(value_5) = 0;
                return value_5;
            }
        }
        value_5 = 0;
        if (!*(uint8 *)(*pointer_1 + 8)) {
        LABEL_17:
            if (value_2) {
                value_7 = AT(uint32, value_5, 4);
                LOW32(value_5) = arg_1;
                arg_1 = value_7;
            } else {
                LOW32(value_5) = 0;
            }
            goto LABEL_20;
        }
    }
    return value_5;
}

// Marks no settings page as open.
void close_mod_settings_page(void) {
    mod_menu_int_1ea6a8 = -1;
}

// Returns the id of the open settings page.
int64 get_open_settings_page(void) {
    return (uint32)mod_menu_int_1ea6a8;
}

// Returns a stored value only while a page is open.
int64 get_settings_cursor_if_open(void) {
    int64 result;

    result = 0;
    if (mod_menu_int_1ea6a8 != -1)
        return (uint32)mod_menu_int_31ac48;
    return result;
}

// Returns false when there are no entries, else looks for showable ones. Careful: this C does not know where the
// original gets rdi from; the ELF uses the exact code.
int64 check_any_settings_entries(void) {
    int64 value_1, value_2, value_3, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (mod_menu_int_319c38 <= 0)
        return 0;
    LOW8(result) = has_showable_settings_entry(value_2, value_3, value_1, (uint32)mod_menu_int_319c38);
    return result;
}

// True if any entry is not of kind 3.
bool has_showable_settings_entry(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    bool result;
    int64 value_1, value_3;
    uint64 value_2;

    result = 1;
    if (*(uint8 *)(mod_menu_long_319c40[0] + 8) != 3) {
        value_1 = 1;
        do {
            value_2 = value_1;
            if (arg_4 == value_1)
                break;
            value_3 = mod_menu_long_319c40[value_1++];
        } while (AT(uint8, value_3, 8) != 3);
        return value_2 < arg_4;
    }
    return result;
}

extern _UNKNOWN inside_648f1;

// Calls the settings menu only while a page is open. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 draw_settings_menu_if_open(void) {
    if (mod_menu_int_1ea6a8 == -1)
        continue_at(inside_648f1);
    return run_mod_settings_menu();
}

// Handles input and draws the Mod settings menu.
int64 run_mod_settings_menu(void) {
    int forward_to_query, value_1, value_2, value_4, collect_page_items_start_2, value_5, value_7, value_8, value_9, value_10, value_11,
        value_12, value_13, value_14;
    int value_15, value_18, value_19, value_20, value_21, value_22, value_23, value_27, value_28, value_30, value_37, value_38, value_40,
        value_42;
    int value_43, value_45, value_47, value_49, value_52, value_53, value_55, value_57, value_59, value_60;
    int16 repeat_held_direction_keys_2;
    int64 value_3, result, collect_page_items_start_3, value_6, value_16, value_17, value_24, value_25, value_26, value_29, value_34,
        value_36, value_41, collect_page_items_start_4;
    int64 value_48, value_50, value_51, value_54, value_56, value_58, collect_page_items_start_5;
    float amount_1, amount_2, fminf_2, amount_3, fminf_3, amount_5, amount_6, amount_8, amount_10;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint64 value_32, value_35;
    uint32 value_33, value_44;
    int64 value_39;
    double amount_4, amount_7, amount_9;
    char value_46;
    int128 wide_1, wide_2, wide_3;
    uint8 *pointer_1;
    int64 (*value_31)(uint64, uint64);
    uint32 *pointer_2;
    char *text_1;
    int *pointer_3;
    char *text_2;
    int *pointer_4;
    char *text_3;
    uint8 buffer_1[12];
    int *pointer_5;

    forward_to_query = forward_to_query_2a930();
    value_1 = forward_to_query & ~mod_menu_int_31ac4c;
    repeat_held_direction_keys_2 = repeat_held_direction_keys(mod_menu_data_31ac50, forward_to_query,
                                                              (uint16)forward_to_query & (uint16) ~(uint16)mod_menu_int_31ac4c);
    mod_menu_int_31ac4c = forward_to_query;
    ignore_value_hook(0xFFFFFFFFLL);
    value_2 = mod_menu_int_31ac40;
    value_3 = 1;
    if ((value_1 & 8) == 0)
        value_3 = (uint32)(value_1 << 29 >> 31);
    result = find_sibling_page_start((uint32)mod_menu_int_31ac40, value_3);
    if ((value_1 & 0x20) != 0 || !result) {
        mod_menu_int_1ea6a8 = -1;
        return result;
    }
    value_4 = *(uint32 *)result;
    if (value_4 != value_2) {
        mod_menu_int_31ac40 = value_4;
        mod_menu_int_31ac44 = 0;
        mod_menu_int_31ac48 = 0;
    }
    collect_page_items_start_2 = collect_page_items_start();
    collect_page_items_start_3 = (uint32)collect_page_items_start_2;
    if (collect_page_items_start_2 <= 0)
        goto LABEL_47;
    value_5 = -1;
    pointer_1 = &mod_menu_data_31ac68;
    value_6 = 0;
    value_7 = -1;
    value_8 = -1;
    value_9 = -1;
    value_10 = -1;
    do {
        if (!*pointer_1) {
            if (value_7 < 0)
                value_7 = value_6;
            if (**((uint32 **)pointer_1 - 1) == mod_menu_int_31ac48) {
                value_8 = value_6;
                value_5 = value_6;
            } else {
                if (value_5 < 0) {
                    value_9 = value_6;
                } else if (value_10 < 0) {
                    value_10 = value_6;
                }
                value_8 = value_6;
            }
        }
        ++value_6;
        pointer_1 += 16;
    } while (collect_page_items_start_3 != value_6);
    value_11 = value_7;
    if (value_5 >= 0) {
        if ((repeat_held_direction_keys_2 & 0x4000) != 0) {
            if (value_10 < 0)
                value_10 = value_7;
            value_11 = value_10;
        } else {
            if ((repeat_held_direction_keys_2 & 0x1000) == 0)
                goto LABEL_32;
            if (value_9 >= 0)
                value_8 = value_9;
            value_11 = value_8;
        }
    }
    value_5 = value_11;
    if (value_11 < 0) {
    LABEL_47:
        mod_menu_int_31ac48 = 0;
        goto LABEL_102;
    }
LABEL_32:
    value_12 = 0;
    if (value_5 != value_7)
        value_12 = value_5;
    value_13 = mod_menu_int_31ac44;
    if (value_12 < mod_menu_int_31ac44)
        value_13 = value_12;
    value_14 = value_13 + 11;
    value_15 = **((uint32 **)&mod_menu_data_31ac60 + 2 * (uint32)value_5);
    mod_menu_int_31ac48 = value_15;
    if (value_12 < mod_menu_int_31ac44 || value_5 >= value_14) {
        if (value_5 >= value_14)
            value_13 = value_5 - 10;
        mod_menu_int_31ac44 = value_13;
    }
    if (mod_menu_int_319c38 <= 0) {
        result = 0;
    } else {
        result = 0;
        value_16 = 0;
        while (1) {
            if (value_15) {
                value_17 = mod_menu_long_319c40[value_16];
                if (*(uint32 *)value_17 == value_15)
                    break;
            }
            if (mod_menu_int_319c38 == ++value_16)
                goto LABEL_51;
        }
        result = 0;
        if (AT(uint8, value_17, 8) == 3)
            result = mod_menu_long_319c40[value_16];
    }
LABEL_51:
    value_18 = 1;
    if ((repeat_held_direction_keys_2 & 0x2000) == 0)
        value_18 = repeat_held_direction_keys_2 >> 15;
    if (value_18) {
        LOW8(value_19) = AT(uint8, result, 528);
    } else {
        if ((value_1 & 0x40) == 0)
            goto LABEL_86;
        value_19 = AT(uint8, result, 528);
        if (value_19 != 3) {
            if (AT(uint8, result, 528))
                goto LABEL_86;
        }
    }
    value_20 = (value_18 == 0) + value_18;
    value_21 = AT(uint32, result, 532);
    amount_1 = AT(float, result, 552);
    amount_2 = amount_1;
    switch ((char)value_19) {
    case 0:
        value_22 = value_21 == 0;
        goto LABEL_83;
    case 1:
        value_24 = value_21 + value_20 * (int64)AT(int, result, 544);
        value_25 = AT(int, result, 536);
        value_26 = AT(int, result, 540);
        value_27 = value_24;
        if (value_24 > value_26)
            value_27 = AT(uint32, result, 540);
        if (value_24 < value_25)
            value_27 = AT(uint32, result, 536);
        value_22 = value_27;
        if ((int)value_26 < value_27)
            value_22 = AT(uint32, result, 540);
        if ((int)value_25 > value_27)
            value_22 = AT(uint32, result, 536);
        goto LABEL_83;
    case 2:
        vector_1 = AS(Vec128, 0);
        vector_1.m128_f32[0] = (float)((float)value_20 * AT(float, result, 564)) + amount_1;
        value_22 = AT(uint32, result, 540) & (AT(int, result, 540) >> 31);
        if (AT(int, result, 536) > 0)
            value_22 = AT(uint32, result, 536);
        AT(uint32, result, 532) = value_22;
        vector_2.m128_i32[0] = AT(uint32, result, 556);
        vector_3 = (Vec128)AT(uint32, result, 560);
        goto LABEL_84;
    case 3:
        value_22 = AT(uint32, result, 540);
        if (value_20 <= 0 || (value_23 = 0, value_21 != value_22)) {
            value_23 = value_21 + value_20;
            if (!value_21)
                value_23 = AT(uint32, result, 540);
            if (value_20 >= 0)
                value_23 = value_21 + value_20;
        }
        if (value_22 >= value_23)
            value_22 = value_23;
        if (AT(uint32, result, 536) > value_23)
            value_22 = AT(uint32, result, 536);
    LABEL_83:
        AT(uint32, result, 532) = value_22;
        vector_2.m128_i32[0] = AT(uint32, result, 556);
        vector_3 = (Vec128)AT(uint32, result, 560);
        vector_1 = AS(Vec128, 0);
    LABEL_84:
        vector_3.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_3.m128_f32[0]), AS(vec_f4, vector_1.m128_f32[0])));
        vector_4 = mm_cmplt_ss(vector_1, vector_2);
        LOW32(amount_2) = vector_4.m128_i32[0] & vector_2.m128_i32[0] | mm_andnot_ps(vector_4, vector_3).m128_u32[0];
        AT(float, result, 552) = amount_2;
        break;
    default:
        value_22 = AT(uint32, result, 532);
        break;
    }
    AT(uint8, result, 9) = AT(uint8, result, 9) != 0 || value_22 != value_21 || amount_2 != amount_1;
LABEL_86:
    if ((value_1 & 0x80u) != 0) {
        value_28 = AT(uint32, result, 548);
        fminf_2 = AT(float, result, 568);
        if (AT(uint8, result, 528)) {
            LOW32(value_29) = AT(uint32, result, 536);
            if ((int)value_29 <= value_28) {
                if (AT(uint32, result, 540) < value_28)
                    value_28 = AT(uint32, result, 540);
                LOW32(value_29) = value_28;
            }
        } else {
            value_29 = value_28 != 0;
        }
        value_30 = AT(uint32, result, 532);
        amount_3 = AT(float, result, 552);
        AT(uint32, result, 532) = value_29;
        fminf_3 = AT(float, result, 556);
        if (fminf_3 <= fminf_2)
            fminf_3 = AS(float, fminf(AS(vec_f4, AT(float, result, 560)), AS(vec_f4, fminf_2)));
        AT(float, result, 552) = fminf_3;
        AT(uint8, result, 9) = AT(uint8, result, 9) != 0 || (uint32)value_29 != value_30 || fminf_3 != amount_3;
    }
    if ((value_1 & 0x40) != 0 && AT(uint8, result, 528) == 4) {
        AT(uint8, result, 9) = 1;
        value_31 = *(int64(**)(uint64, uint64))(result + 584);
        if (value_31)
            result = value_31(*(uint32 *)result, AT(uint64, result, 592));
        if (mod_menu_int_1ea6a8 == -1)
            return result;
        LOW32(collect_page_items_start_3) = collect_page_items_start();
    }
LABEL_102:
    result = (uint32)mod_menu_int_319c38;
    if (mod_menu_int_319c38 > 0) {
        result = 8LL * (uint32)mod_menu_int_319c38;
        value_32 = 0;
        while (1) {
            if (mod_menu_int_31ac40) {
                pointer_2 = (uint32 *)mod_menu_long_319c40[value_32 / 8];
                if (*pointer_2 == mod_menu_int_31ac40)
                    break;
            }
            value_32 += 8LL;
            if (result == value_32)
                return result;
        }
        if (*((uint8 *)pointer_2 + 8) == 1) {
            value_33 = pointer_2[1];
            value_34 = 0;
            value_35 = 0;
            while (1) {
                if (value_33) {
                    value_36 = mod_menu_long_319c40[value_35 / 8];
                    if (*(uint32 *)value_36 == value_33)
                        break;
                }
                value_35 += 8LL;
                if (result == value_35)
                    goto LABEL_116;
            }
            value_34 = 0;
            if (!AT(uint8, value_36, 8))
                value_34 = mod_menu_long_319c40[value_35 / 8];
        LABEL_116:
            draw_filled_rectangle(0.0, 0.0, AS_DOUBLE(int_16c594), AS_DOUBLE(int_16c594), 153);
            draw_overlay_line(0xA0C12FCu, 0xA0C12FCu, 0, *(float *)&int_16c6b0, *(float *)&int_16c6e4, *(float *)&int_16c700,
                              *(float *)&mod_menu_int_16c574, *(float *)&int_16c7c4, 0.0);
            text_1 = aModSettings;
            if (value_34)
                text_1 = (char *)(value_34 + 10);
            wide_1 = mod_menu_block_16b5d0;
            value_48 = 0;
            value_49 = 0;
            value_50 = mod_menu_long_16bc20;
            wide_2 = 0;
            *(uint32 *)buffer_1 = 0;
            *(uint64 *)&buffer_1[4] = 2;
            draw_overlay_text(text_1, (int64)&wide_1, AS_DOUBLE(mod_menu_int_16c600), AS_DOUBLE(mod_menu_int_16c728),
                              *(float *)&mod_menu_int_16c5e0, AS_DOUBLE(int_16c7cc));
            value_37 = *pointer_2;
            value_38 = *(uint32 *)find_sibling_page_start(*pointer_2, 1);
            value_39 = value_38 == value_37;
            *(uint64 *)&amount_4 = *((uint32 *)&mod_menu_data_16d0c0 + value_39);
            amount_5 = mod_menu_data_16d250[value_39];
            wide_1 = mod_menu_block_16ba00;
            value_48 = 0;
            value_49 = 0;
            value_50 = mod_menu_long_16bc20;
            wide_2 = 0;
            *(uint64 *)buffer_1 = 0x200000001LL;
            *(uint32 *)&buffer_1[8] = 0;
            draw_overlay_text((uint8 *)pointer_2 + 10, &wide_1, amount_4, AS_DOUBLE(mod_menu_int_16c72c), amount_5,
                              AS_DOUBLE(mod_menu_int_16c5a8));
            if (value_38 != value_37) {
                draw_text_in_box((int64)aL1, 4291984127LL, 0, AS_DOUBLE(mod_menu_int_16c600), AS_DOUBLE(mod_menu_int_16c988),
                                 AS_DOUBLE(mod_menu_int_16c98c));
                amount_6 = *(float *)&mod_menu_int_16c98c;
                draw_named_picture_scaled(aR1, *(float *)&mod_menu_int_16c98c);
                *(uint64 *)&amount_7 = (uint32)mod_menu_int_16c7b0;
                *(float *)&amount_7 = *(float *)&mod_menu_int_16c7b0 - amount_6;
                draw_text_in_box(aR1, 4291984127LL, 0, amount_7, AS_DOUBLE(mod_menu_int_16c988), AS_DOUBLE(mod_menu_int_16c98c));
            }
            value_40 = mod_menu_int_31ac44;
            if (mod_menu_int_31ac44 >= (int)collect_page_items_start_3) {
                pointer_5 = 0;
            } else {
                value_41 = mod_menu_int_31ac44;
                collect_page_items_start_4 = (int)collect_page_items_start_3;
                pointer_5 = 0;
                collect_page_items_start_5 = (int)collect_page_items_start_3;
                do {
                    pointer_3 = (int *)*((uint64 *)&mod_menu_data_31ac60 + 2 * value_41);
                    amount_8 = (float)((float)(value_41 - value_40) * *(float *)&mod_menu_int_16c7d0) + *(float *)&mod_menu_int_16c7ec;
                    HIGH32(amount_9) = 0;
                    *(float *)&amount_9 = amount_8 + *(float *)&mod_menu_int_16c61c;
                    if (*((uint8 *)&mod_menu_data_31ac60 + 16 * value_41 + 8)) {
                        wide_1 = mod_menu_block_16ba10;
                        value_49 = 0;
                        value_48 = 0;
                        value_50 = mod_menu_long_16bc20;
                        *(uint32 *)buffer_1 = 0;
                        wide_2 = 0;
                        *(uint64 *)&buffer_1[4] = 2;
                        draw_overlay_text((uint8 *)pointer_3 + 10, (int64)&wide_1, AS_DOUBLE(mod_menu_int_16c600), amount_9,
                                          *(float *)&mod_menu_int_16c5e0, AS_DOUBLE(mod_menu_int_16c788));
                    } else {
                        value_42 = *pointer_3;
                        value_43 = -926099713;
                        value_59 = mod_menu_int_31ac48;
                        if (value_42 == mod_menu_int_31ac48)
                            value_43 = 269620991;
                        amount_10 = amount_8 + *(float *)&mod_menu_int_16c61c;
                        if (value_42 == mod_menu_int_31ac48) {
                            draw_overlay_line(0xFFFFFFE6, 0xFFFFFFE6, 0, *(float *)&mod_menu_int_16c6ec, amount_8,
                                              *(float *)&mod_menu_int_16c7f0, *(float *)&mod_menu_int_16c928,
                                              *(float *)&mod_menu_int_16c708, 0.0);
                            *(uint64 *)&amount_9 = LOW32(amount_10);
                            pointer_5 = pointer_3;
                        }
                        value_51 = 64;
                        value_52 = 1018444120;
                        value_53 = value_43;
                        value_55 = 0;
                        value_54 = 0;
                        value_56 = mod_menu_long_16bc20;
                        value_57 = 0;
                        wide_3 = 0;
                        value_58 = 2;
                        draw_overlay_text((uint8 *)pointer_3 + 10, (int64)&value_51, AS_DOUBLE(mod_menu_int_16c600), amount_9,
                                          mod_menu_data_16d118[*((uint8 *)pointer_3 + 528) == 4], AS_DOUBLE(mod_menu_int_16c788));
                        value_44 = *((uint8 *)pointer_3 + 528);
                        if (value_44 != 4) {
                            value_60 = value_42;
                            if (value_44 < 4) {
                                switch (value_44) {
                                case 0u:
                                case 1u:
                                case 2u:
                                    measure_text_length_import();
                                    break;
                                case 3u:
                                    value_45 = pointer_3[133];
                                    text_2 = (char *)*((uint64 *)pointer_3 + 72);
                                    if (!text_2)
                                        text_2 = (char *)&data_15b0c2;
                                    if (value_45 > 0) {
                                        do {
                                            value_46 = *text_2;
                                            if (!*text_2)
                                                break;
                                            ++text_2;
                                            value_45 -= value_46 == 10;
                                        } while (value_45);
                                    }
                                    count_leading_delimiter_chars(text_2, &data_1632a9);
                                    measure_text_length_import();
                                    break;
                                }
                            }
                            measure_text_length_import();
                            value_57 = 2;
                            draw_overlay_text(&wide_1, (int64)&value_51, AS_DOUBLE(mod_menu_int_16c990),
                                              AS_DOUBLE((uint64)LOW32(amount_10)), *(float *)&mod_menu_int_16c70c,
                                              AS_DOUBLE(mod_menu_int_16c788));
                        }
                        collect_page_items_start_4 = collect_page_items_start_5;
                    }
                    value_40 = mod_menu_int_31ac44;
                    if (value_41 + 1 >= collect_page_items_start_4)
                        break;
                } while (value_41++ < mod_menu_int_31ac44 + 10LL);
            }
            if (!(uint32)collect_page_items_start_3) {
                wide_1 = mod_menu_block_16b710;
                value_49 = 0;
                value_48 = 0;
                value_50 = mod_menu_long_16bc20;
                wide_2 = 0;
                *(uint32 *)buffer_1 = 0;
                *(uint64 *)&buffer_1[4] = 2;
                draw_overlay_text(aNothingToSetHe, (int64)&wide_1, AS_DOUBLE(mod_menu_int_16c600), AS_DOUBLE(mod_menu_int_16c7ec),
                                  *(float *)&mod_menu_int_16c5e0, AS_DOUBLE(mod_menu_int_16c7d0));
                value_40 = mod_menu_int_31ac44;
            }
            if (value_40) {
                draw_text_in_box((int64)text_15d2b1, 3368867583LL, 1, AS_DOUBLE(int_16c700), AS_DOUBLE(mod_menu_int_16c604),
                                 AS_DOUBLE(int_16c950));
                value_47 = mod_menu_int_31ac44 + 11;
            } else {
                value_47 = 11;
            }
            if (value_47 < (int)collect_page_items_start_3)
                draw_text_in_box((int64)text_15d2b1, 3368867583LL, 1, AS_DOUBLE(int_16c700), AS_DOUBLE(mod_menu_int_16c608),
                                 AS_DOUBLE(int_16c950));
            pointer_4 = pointer_5;
            if (pointer_5) {
                if (*((uint8 *)pointer_5 + 266)) {
                    wide_1 = mod_menu_block_16b720;
                    value_49 = 0;
                    value_48 = 0;
                    value_50 = mod_menu_long_16bc20;
                    wide_2 = 0;
                    *(uint32 *)buffer_1 = 0;
                    *(uint64 *)&buffer_1[4] = 2;
                    draw_overlay_text((uint8 *)pointer_5 + 266, (int64)&wide_1, AS_DOUBLE(mod_menu_int_16c600),
                                      AS_DOUBLE(mod_menu_int_16c84c), *(float *)&mod_menu_int_16c5e0, AS_DOUBLE(int_16c7d4));
                }
                text_3 = aXChangeSquareS;
                if (*((uint8 *)pointer_4 + 528) == 4)
                    text_3 = aXChooseCircleB;
            } else {
                text_3 = aXChooseCircleB;
            }
            return draw_text_in_box((int64)text_3, 3368867583LL, 0, AS_DOUBLE(mod_menu_int_16c600), AS_DOUBLE(mod_menu_int_16ca54),
                                    AS_DOUBLE(mod_menu_int_16c7f4));
        }
    }
    return result;
}

extern _UNKNOWN inside_649e2;

// Returns early when there are no entries, else finds a neighbouring page. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 find_sibling_page_start(int64 arg_1, int64 arg_2) {
    if (mod_menu_int_319c38 <= 0)
        continue_at(inside_649e2);
    return find_neighbour_settings_page(arg_1, arg_2, (uint32)mod_menu_int_319c38, 0);
}

// Returns the page before or after the given one under the same parent.
int64 find_neighbour_settings_page(int arg_1, int arg_2, int64 arg_3, int arg_4) {
    int value_1, value_3;
    int64 value_2, value_5, value_6, value_7;
    uint64 value_4;
    uint64 buffer_1[514];

    value_1 = mod_menu_int_1ea6a8;
    value_2 = 8 * arg_3;
    value_3 = -1;
    value_4 = 0;
    do {
        value_5 = mod_menu_long_319c40[value_4 / 8];
        if (AT(uint8, value_5, 8) == 1 && (!value_1 || AT(uint32, value_5, 4) == value_1)) {
            if (*(uint32 *)value_5 == arg_1)
                value_3 = arg_4;
            value_6 = arg_4++;
            buffer_1[value_6] = value_5;
        }
        value_4 += 8LL;
    } while (value_2 != value_4);
    if (!arg_4)
        return 0;
    if (value_3 < 0)
        value_7 = 0;
    else
        value_7 = (value_3 + arg_4 + arg_2) % arg_4;
    return buffer_1[value_7];
}

// Returns zero when there are no entries, else collects the page items. Careful: this C does not know where the
// original gets edi from; the ELF uses the exact code.
int64 collect_page_items_start(void) {
    int64 value_1, value_3;
    int value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (mod_menu_int_319c38 <= 0)
        return 0;
    else
        return collect_settings_page_items(value_2, value_3, value_1, (uint32)mod_menu_int_319c38);
}

// Fills the list of rows belonging to a settings page.
int64 collect_settings_page_items(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_2, value_3, value_4, value_5, value_6;

    value_1 = 0;
    result = 0;
    do {
        value_2 = mod_menu_long_319c40[value_1];
        if (AT(uint8, value_2, 8) == 2 && AT(uint32, value_2, 4) == arg_1) {
            value_3 = 16LL * (int)result;
            *(uint64 *)((char *)&mod_menu_data_31ac60 + value_3) = value_2;
            *((uint8 *)&mod_menu_data_31ac60 + value_3 + 8) = 1;
            result = (uint32)(result + 1);
            value_4 = 0;
            do {
                value_5 = mod_menu_long_319c40[value_4];
                if (AT(uint8, value_5, 8) == 3 && AT(uint32, value_5, 4) == *(uint32 *)value_2) {
                    value_6 = (int)result;
                    result = (uint32)(result + 1);
                    value_6 *= 16;
                    *(uint64 *)((char *)&mod_menu_data_31ac60 + value_6) = value_5;
                    *((uint8 *)&mod_menu_data_31ac60 + value_6 + 8) = 0;
                }
                ++value_4;
            } while (arg_4 != value_4);
        }
        ++value_1;
    } while (value_1 != arg_4);
    return result;
}

// Creates a list dialog with title, lines and a back label.
int64 open_mod_choice_list(int64 arg_1, int64 arg_2, char *text_1) {
    uint32 value_1;
    int64 i, value_2, duplicate_text_2, duplicate_text_3, duplicate_text_4, duplicate_text_5, savedregs;
    int value_3;
    char value_4;
    char *text_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 buffer_1[4];
    uint8 *pointer_4;

    savedregs = (int64)&savedregs;
    pointer_4 = (uint8 *)arg_2;
    value_1 = 0;
    memset();
    if ((uint8)is_on_script_thread()) {
        value_1 = 0;
        if (check_display_text((uint8 *)arg_1, 0xFFu, 0)) {
            if (check_display_text(pointer_4, 0xFFFu, 1)) {
                if (text_1) {
                    text_2 = aBack;
                    if (*text_1)
                        text_2 = text_1;
                } else {
                    text_2 = aBack;
                }
                if (split_text_into_lines(text_2, buffer_1, 5)) {
                    pointer_1 = 0;
                    for (i = 0; i != 2880; i += 360) {
                        pointer_2 = pointer_1;
                        pointer_1 = &mod_menu_data_36f440[i];
                        if (pointer_2)
                            pointer_1 = pointer_2;
                        if (*(uint32 *)&mod_menu_data_36f440[i])
                            pointer_1 = pointer_2;
                    }
                    value_2 = 0;
                    while (1) {
                        pointer_3 = pointer_1;
                        pointer_1 = &mod_menu_data_36f440[value_2];
                        if (pointer_3) {
                            if (!*(uint32 *)pointer_3 || mod_menu_data_36f440[value_2 + 16] ||
                                *(uint32 *)&mod_menu_data_36f440[value_2 + 12] || *(uint32 *)pointer_1 >= *(uint32 *)pointer_3) {
                            LABEL_25:
                                pointer_1 = pointer_3;
                                goto LABEL_26;
                            }
                        } else if (mod_menu_data_36f440[value_2 + 16]) {
                            goto LABEL_25;
                        }
                        if (*(uint32 *)&mod_menu_data_36f440[value_2 + 12])
                            goto LABEL_25;
                    LABEL_26:
                        value_2 += 360;
                        if (value_2 == 2880) {
                            duplicate_text_2 = duplicate_text(arg_1);
                            duplicate_text_4 = duplicate_text_2;
                            duplicate_text_3 = duplicate_text(pointer_4);
                            duplicate_text_5 = duplicate_text_3;
                            if (pointer_1 && duplicate_text_2 && duplicate_text_3) {
                                free();
                                free();
                                memset();
                                value_3 = mod_menu_int_1ebb48++;
                                buffer_1[0] = value_3;
                                value_4 = 1;
                                return_without_effect();
                                memcpy_import();
                                return buffer_1[0];
                            } else {
                                free();
                                free();
                                return 0;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Updates a list dialog with default settings.
bool update_choice_list_default(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return (uint32)update_choice_list(arg_1, arg_2, 255, arg_3, arg_4, 5u) != 0;
}

// Replaces the content of an open list dialog.
int64 update_choice_list(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 arg_6) {
    int64 value_1, duplicate_text_2, duplicate_text_3, value_3;
    uint32 value_2, value_4;
    uint8 buffer_1[4];
    uint8 *pointer_1;

    value_4 = arg_6;
    value_3 = arg_5;
    pointer_1 = (uint8 *)arg_4;
    if (!(uint8)is_on_script_thread())
        return 0;
    value_1 = 40;
    while (!(uint32)arg_1 || *(uint32 *)&mod_menu_data_36f440[value_1 - 40] != (uint32)arg_1) {
        value_1 += 360;
        if (value_1 == 2920)
            return 0;
    }
    value_2 = 0;
    memset();
    if ((!arg_2 || check_display_text((uint8 *)arg_2, arg_3, 0)) && check_display_text(pointer_1, 0xFFFu, 1) &&
        (!value_3 || split_text_into_lines(value_3, buffer_1, value_4))) {
        if (arg_2)
            duplicate_text_2 = duplicate_text(arg_2);
        else
            duplicate_text_2 = 0;
        duplicate_text_3 = duplicate_text(pointer_1);
        if (!duplicate_text_3 || arg_2 && !duplicate_text_2) {
            free();
            free();
            return 0;
        }
        if (duplicate_text_2) {
            free();
            *(uint64 *)&mod_menu_data_36f440[value_1 - 16] = duplicate_text_2;
        }
        free();
        *(uint64 *)&mod_menu_data_36f440[value_1 - 8] = duplicate_text_3;
        if (value_3) {
            memcpy_import();
        }
        mod_menu_data_36f440[value_1 - 24] = 1;
        return 1;
    }
    return value_2;
}

// Returns and clears the chosen line of a dialog.
int64 take_choice_list_result(int arg_1) {
    int64 value_1, result;

    value_1 = 12;
    while (!arg_1 || *(uint32 *)((char *)&mod_menu_data_36f440 + value_1 - 12) != arg_1) {
        value_1 += 360;
        if (value_1 == 2892)
            return 0xFFFFFFFFLL;
    }
    result = *(uint32 *)((char *)&mod_menu_data_36f440 + value_1);
    *(uint32 *)((char *)&mod_menu_data_36f440 + value_1) = 0;
    return result;
}

// Returns and clears the chosen line of a dialog.
int64 take_choice_list_result_again(int arg_1) {
    int64 value_1, result;

    value_1 = 12;
    while (!arg_1 || *(uint32 *)((char *)&mod_menu_data_36f440 + value_1 - 12) != arg_1) {
        value_1 += 360;
        if (value_1 == 2892)
            return 0xFFFFFFFFLL;
    }
    result = *(uint32 *)((char *)&mod_menu_data_36f440 + value_1);
    *(uint32 *)((char *)&mod_menu_data_36f440 + value_1) = 0;
    return result;
}

// Tells whether a dialog has a positive state.
char is_choice_list_active(int arg_1) {
    int64 value_1;
    int value_2;

    value_1 = 16;
    while (!arg_1 || *(uint32 *)&mod_menu_data_36f440[value_1 - 16] != arg_1) {
        value_1 += 360;
        if (value_1 == 2896) {
            value_2 = -1;
            return (value_2 > 0) & value_2;
        }
    }
    value_2 = mod_menu_data_36f440[value_1] + 2 * (*(uint32 *)&mod_menu_data_36f440[value_1 - 4] != 0);
    return (value_2 > 0) & value_2;
}

// Returns the state number of a dialog.
int64 get_choice_list_state(int arg_1) {
    int64 value_1;

    value_1 = 16;
    while (!arg_1 || *(uint32 *)&mod_menu_data_36f440[value_1 - 16] != arg_1) {
        value_1 += 360;
        if (value_1 == 2896)
            return 0xFFFFFFFFLL;
    }
    return mod_menu_data_36f440[value_1] + 2 * (uint32)(*(uint32 *)&mod_menu_data_36f440[value_1 - 4] != 0);
}

// Tells whether a dialog with this id exists.
bool has_choice_list(int64 arg_1) {
    return (uint32)find_choice_list(arg_1) != 0;
}

// Looks for a dialog id in the eight slots.
int64 find_choice_list(int arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!arg_1 || *(uint32 *)&mod_menu_data_36f440[value_1] != arg_1) {
        value_1 += 360;
        if (value_1 == 2880)
            return 0;
    }
    free();
    free();
    memset();
    return 1;
}

// Draws the list dialogs and messages and handles their input.
int64 draw_mod_choice_lists(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2) {
    int game_tick_time, forward_to_query, value_5, value_6, value_14, value_15, value_19, value_20, value_21, game_tick_time_2,
        forward_to_query_2, value_22, return_one_2;
    float amount_3, amount_5, amount_8, amount_12, amount_14, amount_15, amount_16, amount_17, amount_18;
    int64 value_1, value_2, value_7, value_8, value_9, value_11, value_12, value_13, value_18;
    int128 wide_1, wide_2;
    uint32 value_3, value_4;
    double amount_4, draw_overlay_line_2, amount_6, amount_7, amount_9, amount_10, amount_11, amount_13;
    char value_16;
    uint64 value_17;
    char *text_1;
    uint8 *pointer_1;
    uint128 *pointer_2;
    uint128 *pointer_3;
    uint8 *pointer_4;
    int64 (*value_10)(uint64, uint64, uint64, uint64, double, float, float, double);
    char *text_2;
    float buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    game_tick_time = get_game_tick_time();
    forward_to_query = forward_to_query_2a930();
    value_22 = mod_menu_int_370090;
    forward_to_query_2 = forward_to_query;
    mod_menu_int_370090 = forward_to_query;
    return_one_2 = return_one();
    text_1 = &value_16;
    amount_3 = *(float *)&int_16ca5c;
    amount_17 = *(float *)&mod_menu_int_16c880;
    value_1 = 32;
    wide_1 = 0;
    value_2 = mod_menu_long_16bc20;
    game_tick_time_2 = game_tick_time;
    do {
        value_3 = *(uint32 *)((char *)&data_36f080 + value_1 - 32);
        if (value_3) {
            value_4 = *(uint32 *)((char *)&data_36f080 + value_1 - 20);
            if (value_4 && game_tick_time - *(uint32 *)((char *)&data_36f080 + value_1 - 24) >= value_4) {
                pointer_2 = (uint128 *)((char *)&data_36f080 + value_1 - 32);
                amount_18 = amount_3;
                free();
                free();
                value_2 = mod_menu_long_16bc20;
                wide_1 = 0;
                amount_3 = amount_18;
                pointer_2[1] = 0;
                *pointer_2 = 0;
                *(uint64 *)((char *)&data_36f080 + value_1) = 0;
            } else if (return_one_2) {
                amount_18 = amount_3;
                if (value_3 > 2) {
                    pointer_3 = text_1;
                    pointer_4 = *(uint8 **)((char *)&data_36f080 + value_1 - 16);
                    *(uint64 *)buffer_1 = *(uint64 *)((char *)&data_36f080 + value_1 - 8);
                    value_6 = *(uint32 *)((char *)&data_36f080 + value_1);
                    if (!mod_menu_byte_3700a0) {
                        value_10 =
                            (int64 (*)(uint64, uint64, uint64, uint64, double, float, float, double))find_script_api_function(aDrawimage);
                        amount_3 = amount_18;
                        mod_menu_long_370098 = value_10;
                        mod_menu_byte_3700a0 = 1;
                    }
                    amount_5 = mod_menu_data_16d2a0[pointer_4 == 0];
                    amount_16 = amount_5 + *(float *)&mod_menu_int_16c694;
                    amount_15 = amount_5;
                    draw_overlay_line_2 = draw_overlay_line(0xA0C12D8u, 0xA0C12D8u, 0, *(float *)&mod_menu_int_16c7f4, amount_3,
                                                            *(float *)&mod_menu_int_16c930, amount_5, *(float *)&mod_menu_int_16ca2c, 0.0);
                    *(uint64 *)&amount_6 = LOW32(amount_16);
                    *(float *)&amount_6 = (float)(amount_16 * *(float *)&int_16c7d8) * *(float *)&int_16c8a8;
                    *(uint64 *)&amount_7 = (uint32)mod_menu_int_16c66c;
                    if (value_6 >= 0) {
                        HIGH32(amount_7) = 0;
                        *(float *)&amount_7 =
                            (float)(*(float *)&amount_6 + *(float *)&mod_menu_int_16ca2c) + *(float *)&mod_menu_int_16c66c;
                    }
                    value_8 = LOW32(amount_18);
                    if (value_6 >= 0)
                        mod_menu_long_370098(168563416, 168563416, value_7, (uint32)value_6, draw_overlay_line_2,
                                             *(float *)&mod_menu_int_16c66c, amount_18 + *(float *)&int_16c7c0, amount_6);
                    amount_8 = *(float *)&mod_menu_int_16c670 - *(float *)&amount_7;
                    *(uint64 *)&amount_9 = (uint32)mod_menu_int_16c760;
                    *(uint64 *)&amount_10 = (uint32)int_16c7c4;
                    text_1 = (char *)pointer_3;
                    wide_2 = 0;
                    value_9 = mod_menu_long_16bc20;
                    if (pointer_4) {
                        HIGH32(amount_11) = HIGH32(value_8);
                        *(float *)&amount_11 = *(float *)&value_8 + *(float *)&int_16c7c0;
                        *(uint128 *)((char *)pointer_3 + 44) = 0;
                        pointer_3[2] = 0;
                        pointer_3[1] = 0;
                        *pointer_3 = 0;
                        value_15 = 64;
                        value_17 = 0xFFD27AFF3CB43958LL;
                        value_21 = 2;
                        value_18 = value_9;
                        value_19 = 192;
                        amount_16 = *(float *)&amount_7;
                        amount_14 = amount_8;
                        draw_overlay_text(pointer_4, &value_15, amount_7, amount_11, amount_8, AS_DOUBLE(int_16c94c));
                        wide_2 = 0;
                        amount_8 = amount_14;
                        value_9 = mod_menu_long_16bc20;
                        *(uint64 *)&amount_7 = LOW32(amount_16);
                        *(float *)&value_8 = amount_18;
                        *(uint64 *)&amount_9 = (uint32)mod_menu_int_16c698;
                        *(uint64 *)&amount_10 = (uint32)mod_menu_int_16ca30;
                    }
                    *(float *)&amount_10 = *(float *)&amount_10 + *(float *)&value_8;
                    *(uint128 *)((char *)pointer_3 + 44) = wide_2;
                    pointer_3[2] = wide_2;
                    pointer_3[1] = wide_2;
                    *pointer_3 = wide_2;
                    value_15 = 64;
                    value_17 = -3277596918LL;
                    value_21 = 2;
                    value_18 = value_9;
                    value_19 = 192;
                    draw_overlay_text(*(uint8 **)buffer_1, &value_15, amount_7, amount_10, amount_8, amount_9);
                    amount_3 = amount_18 + (float)(amount_15 + *(float *)&int_16c7c0);
                    game_tick_time = game_tick_time_2;
                    wide_1 = 0;
                    value_2 = mod_menu_long_16bc20;
                } else {
                    pointer_1 = *(uint8 **)((char *)&data_36f080 + value_1 - 8);
                    *(uint64 *)&amount_4 = LOW32(amount_17);
                    *(float *)&amount_4 = amount_17 + *(float *)&mod_menu_int_16c764;
                    value_5 = mod_menu_data_16d230[value_3 == 1];
                    AT(uint128, text_1, 44) = wide_1;
                    *((uint128 *)text_1 + 2) = wide_1;
                    *((uint128 *)text_1 + 1) = wide_1;
                    *(uint128 *)text_1 = wide_1;
                    value_15 = 64;
                    LOW32(value_17) = value_5;
                    HIGH32(value_17) = value_3 != 1 ? -1 : 0xFFD27AFF;
                    value_20 = 1;
                    value_18 = value_2;
                    value_19 = 192;
                    draw_overlay_text(pointer_1, &value_15, AS_DOUBLE(int_16c78c), amount_4, *(float *)&int_16c65c, 0.0);
                    value_2 = mod_menu_long_16bc20;
                    wide_1 = 0;
                    amount_3 = amount_18;
                    amount_17 = amount_17 + *(float *)&mod_menu_int_16c610;
                }
            }
        }
        value_1 += 40;
    } while (value_1 != 992);
    amount_18 = *(float *)&mod_menu_int_16c5b4;
    value_11 = 0;
    text_2 = (char *)&data_36ff90;
    do {
        if (*(uint32 *)((char *)&data_36ff90 + value_11) && return_one_2) {
            value_12 = 0;
            while (*(uint32 *)((char *)&data_1ebb50 + value_12) != *((uint32 *)text_2 + 1)) {
                value_12 += 16;
                if (value_12 == 64) {
                    value_13 = 0;
                    goto LABEL_27;
                }
            }
            value_13 = *(uint64 *)((char *)&data_1ebb50 + value_12 + 8);
        LABEL_27:
            value_14 = mod_menu_int_16c69c;
            draw_named_picture_scaled(*((uint64 *)text_2 + 1), *(float *)&mod_menu_int_16c69c);
            amount_15 = *(float *)&value_14;
            amount_12 = *(float *)&mod_menu_int_16c69c;
            draw_named_picture_scaled(value_13, *(float *)&mod_menu_int_16c69c);
            amount_17 = *(float *)&mod_menu_int_16c804 - amount_15;
            buffer_1[0] = (float)(*(float *)&mod_menu_int_16c804 - amount_15) - amount_12;
            draw_overlay_line(0xA0C12D8u, 0xA0C12D8u, 0, buffer_1[0] + *(float *)&mod_menu_int_16c694,
                              amount_18 + *(float *)&mod_menu_int_16c57c, (float)(amount_15 + amount_12) + *(float *)&int_16c94c,
                              *(float *)&mod_menu_int_16c580, *(float *)&mod_menu_int_16ca2c, 0.0);
            *(uint64 *)&amount_13 = LOW32(buffer_1[0]);
            *(float *)&amount_13 = buffer_1[0] + *(float *)&mod_menu_int_16c57c;
            draw_text_in_box(value_13, 4291984127LL, 0, amount_13, AS_DOUBLE((uint64)LOW32(amount_18)), AS_DOUBLE(mod_menu_int_16c69c));
            draw_text_in_box(*((uint64 *)text_2 + 1), 0xFFFFFFFFLL, 0, AS_DOUBLE((uint64)LOW32(amount_17)),
                             AS_DOUBLE((uint64)LOW32(amount_18)), AS_DOUBLE(mod_menu_int_16c69c));
            amount_18 = amount_18 + *(float *)&mod_menu_int_16c8ac;
        }
        text_2 = (char *)&data_36ff90 + value_11 + 16;
        value_11 += 16;
    } while (value_11 != 256);
    return handle_choice_list_input(~value_22 & (uint32)forward_to_query_2);
}

// Reads new button presses and passes them to the dialogs.
int64 poll_choice_list_input(void) {
    int forward_to_query, value_1;

    forward_to_query = forward_to_query_2a930();
    value_1 = forward_to_query & ~mod_menu_int_370090;
    mod_menu_int_370090 = forward_to_query;
    return handle_choice_list_input(value_1);
}

extern _UNKNOWN inside_78ee2;

// Thin wrapper that opens a list dialog. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
void open_choice_list_wrapper(int64 arg_1, int64 arg_2, int64 arg_3) {
    continue_at(inside_78ee2);
}

// Updates a list dialog with a shorter line limit.
int64 update_choice_list_short(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return update_choice_list(arg_1, arg_2, 127, arg_3, arg_4, 4u);
}

// Applies button presses to the topmost list dialog.
int64 handle_choice_list_input(int arg_1) {
    int64 result, value_4, value_5, value_6, value_7, value_10, value_11;
    bool value_1, value_3;
    int value_2, value_8, value_9, value_12;
    float amount_1, amount_3;
    double amount_2;
    int128 wide_1;
    char *text_1;
    char *text_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint32 buffer_1[7];

    text_1 = (char *)&mod_menu_data_36ffa8;
    result = -9;
    while (++result) {
        text_2 = text_1 - 360;
        value_1 = *(text_1 - 384) == 0;
        text_1 -= 360;
        if (!value_1) {
            value_2 = *((uint32 *)text_2 - 9);
            amount_1 = (float)value_2 * *(float *)&int_16c7cc;
            if ((arg_1 & 0x1000) != 0)
                *((uint32 *)text_2 - 8) = (value_2 + *((uint32 *)text_2 - 8) - 1) % value_2;
            amount_3 = amount_1 + *(float *)&mod_menu_int_16c860;
            value_12 = arg_1;
            if ((arg_1 & 0x4000) != 0)
                *((uint32 *)text_2 - 8) = (*((uint32 *)text_2 - 8) + 1) % value_2;
            draw_filled_rectangle(0.0, 0.0, AS_DOUBLE(int_16c594), AS_DOUBLE(int_16c594), 153);
            value_3 = 0;
            draw_overlay_line(0xA0C12FCu, 0xA0C12FCu, 0, *(float *)&int_16c984, *(float *)&mod_menu_int_16c7ec,
                              *(float *)&mod_menu_int_16c860, amount_3, *(float *)&int_16c7c4, 0.0);
            pointer_1 = (uint8 *)*((uint64 *)text_2 - 2);
            wide_1 = 0;
            value_10 = 0;
            ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
            value_9 = 64;
            *(uint64 *)((char *)&wide_1 + 4) = 0xFFD27AFF3D0B4396LL;
            buffer_1[5] = 2;
            value_11 = mod_menu_long_16bc20;
            buffer_1[1] = 192;
            draw_overlay_text(pointer_1, (int64)&value_9, AS_DOUBLE(int_16c920), AS_DOUBLE(mod_menu_int_16c5b8), *(float *)&int_16c9c8,
                              AS_DOUBLE(int_16c7cc));
            pointer_2 = (uint8 *)*((uint64 *)text_2 - 1);
            wide_1 = 0;
            value_10 = 0;
            ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
            value_9 = 64;
            *(uint64 *)((char *)&wide_1 + 4) = -3275986305LL;
            buffer_1[5] = 2;
            value_11 = mod_menu_long_16bc20;
            buffer_1[1] = 192;
            draw_overlay_text(pointer_2, (int64)&value_9, AS_DOUBLE(int_16c920), AS_DOUBLE(mod_menu_int_16c6c8), *(float *)&int_16c9c8,
                              AS_DOUBLE(mod_menu_int_16c8dc));
            if (*((int *)text_2 - 9) > 0) {
                value_4 = 0;
                value_5 = (int64)text_2;
                do {
                    HIGH32(amount_2) = 0;
                    *(float *)&amount_2 = (float)((float)(int)value_4 * *(float *)&int_16c7cc) + *(float *)&mod_menu_int_16c9b0;
                    value_6 = 3368867583LL;
                    if (value_4 == *((uint32 *)text_2 - 8)) {
                        amount_3 = (float)((float)(int)value_4 * *(float *)&int_16c7cc) + *(float *)&mod_menu_int_16c9b0;
                        draw_overlay_line(0xFFFFFFE6, 0xFFFFFFE6, 0, *(float *)&mod_menu_int_16c884, *(float *)&amount_2,
                                          *(float *)&mod_menu_int_16c6cc, *(float *)&mod_menu_int_16c580, *(float *)&mod_menu_int_16c708,
                                          0.0);
                        *(uint64 *)&amount_2 = LOW32(amount_3);
                        value_6 = 269620991;
                    }
                    *(float *)&amount_2 = *(float *)&amount_2 + *(float *)&mod_menu_int_16c8e0;
                    draw_text_in_box(value_5, value_6, 0, AS_DOUBLE(mod_menu_int_16c9cc), amount_2, AS_DOUBLE(mod_menu_int_16c834));
                    ++value_4;
                    value_7 = *((int *)text_2 - 9);
                    value_5 += 64;
                } while (value_4 < value_7);
                value_3 = (uint32)value_7 == 1;
            }
            if ((value_12 & 0x40) != 0) {
                value_8 = *((uint32 *)text_2 - 8) + 1;
            } else {
                value_8 = 1;
                if ((value_12 & 0x20) == 0 || !value_3)
                    return ignore_value_hook(0xFFFFFFFFLL);
            }
            *((uint32 *)text_2 - 7) = value_8;
            *(text_2 - 24) = 0;
            return ignore_value_hook(0xFFFFFFFFLL);
        }
    }
    return result;
}

// Returns information on a menu item.
int64 PC_CALL menuItemInfo(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())get_menu_item_info)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Returns the address of the menu interface table.
void *get_menu_api_table(void) {
    return &mod_menu_data_1ec0e8;
}

// Finds or creates a mod's menu and returns its handle.
int64 PC_CALL create_mod_menu(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 module, or_create_menu_page;

    module = find_module_by_address();
    or_create_menu_page = find_or_create_menu_page(module, (uint8 *)arg_1, (uint8 *)arg_2);
    if (arg_4 && (uint32)or_create_menu_page)
        *(uint64 *)arg_4 = or_create_menu_page << 32;
    return (uint32)or_create_menu_page == 0;
}

// Returns 3.
int64 get_menu_api_version(void) {
    return 3;
}

// Adds an item to a menu and returns its handle.
int64 PC_CALL add_menu_item_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 module, or_create_menu_page_2;
    uint32 value_1, or_create_menu_page;
    int to_menu_page;
    int128 wide_1, wide_2;
    uint64 *malloc_2;
    uint64 buffer_1[2];
    uint64 (*current_run_menu_click_callback)(int64, int64, int64, int64);
    uint64 *malloc_3;
    int128 wide_3;
    int128 wide_4;
    int128 wide_5;
    int128 wide_6;
    int128 wide_7;
    int128 wide_8;
    int128 wide_9;
    int128 wide_10;
    int128 wide_11;
    int128 wide_12;
    uint64 *pointer_1;

    module = find_module_by_address();
    value_1 = 1;
    if (arg_4) {
        or_create_menu_page = find_or_create_menu_page(module, (uint8 *)arg_1, 0);
        if (or_create_menu_page) {
            or_create_menu_page_2 = or_create_menu_page;
            malloc_2 = (uint64 *)malloc(16);
            if (malloc_2) {
                *malloc_2 = arg_4;
                wide_2 = 0;
                wide_1 = 0;
                buffer_1[0] = 64;
                buffer_1[1] = arg_2;
                current_run_menu_click_callback = run_menu_click_callback;
                malloc_3 = malloc_2;
                to_menu_page = add_item_to_menu_page(or_create_menu_page_2, buffer_1);
                if (to_menu_page < 0) {
                    free();
                } else {
                    value_1 = 0;
                    if (pointer_1)
                        *pointer_1 = (or_create_menu_page_2 << 32) + (uint32)to_menu_page + 1;
                }
            }
        }
    }
    return value_1;
}

// Adds an item with a callback and returns its handle.
int64 PC_CALL add_menu_item_with_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1, to_menu_page;
    int64 module, or_create_menu_page_2;
    uint32 value_2, or_create_menu_page;
    int128 wide_1, wide_2;
    uint64 *malloc_2;
    uint64 buffer_1[2];
    int64 (*current_run_menu_change_callback)(int64, int64, int64, int64);
    uint64 *malloc_3;
    int value_3;
    int128 wide_3;
    int128 wide_4;
    int128 wide_5;
    int128 wide_6;
    int128 wide_7;
    int128 wide_8;
    int128 wide_9;
    int128 wide_10;
    int128 wide_11;
    int128 wide_12;
    int64 value_4;
    uint64 *pointer_1;

    value_1 = arg_4;
    module = find_module_by_address();
    value_2 = 1;
    if (value_4) {
        or_create_menu_page = find_or_create_menu_page(module, (uint8 *)arg_1, 0);
        if (or_create_menu_page) {
            or_create_menu_page_2 = or_create_menu_page;
            value_3 = value_1;
            malloc_2 = (uint64 *)malloc(16);
            if (malloc_2) {
                *malloc_2 = value_4;
                wide_1 = 0;
                wide_2 = 0;
                buffer_1[0] = 0x100000040LL;
                buffer_1[1] = arg_2;
                DWORD2(wide_1) = value_3;
                current_run_menu_change_callback = run_menu_change_callback;
                malloc_3 = malloc_2;
                to_menu_page = add_item_to_menu_page(or_create_menu_page_2, buffer_1);
                if (to_menu_page < 0) {
                    free();
                } else {
                    value_2 = 0;
                    if (pointer_1)
                        *pointer_1 = (or_create_menu_page_2 << 32) + (uint32)to_menu_page + 1;
                }
            }
        }
    }
    return value_2;
}

// Sets the value of an item given by a packed handle.
int64 PC_CALL set_menu_item_value_by_handle(int64 arg_1, int64 arg_2) {
    bool value_1;
    int64 result;

    value_1 = !set_menu_item_value(HIGH32(arg_1), (uint32)(arg_1 - 1), arg_2 != 0);
    result = 6;
    if (!value_1)
        return 0;
    return result;
}

// Finds a page by owner and name or creates it.
int64 find_or_create_menu_page(int64 module, uint8 *pointer_1, uint8 *pointer_2) {
    uint32 value_1, menu_page;
    int64 value_2, value_3, duplicate_text_2, duplicate_text_3, value_4;
    int value_5;
    uint8 *pointer_3;

    value_1 = 0;
    if (measure_text_length_limited(pointer_1, 0x80u) - 1 <= 0x7F) {
        if (mod_menu_int_376010 > 0) {
            pointer_3 = pointer_2;
            value_5 = mod_menu_int_376010;
            value_2 = 24LL * (uint32)mod_menu_int_376010;
            value_3 = 0;
            do {
                if (*(uint64 *)((char *)&mod_menu_data_376020 + value_3) == module && !(uint32)strcmp())
                    return *(uint32 *)((char *)&mod_menu_data_376020 + value_3 + 16);
                value_3 += 24;
            } while (value_2 != value_3);
            value_1 = 0;
            pointer_2 = pointer_3;
            if (value_5 > 255)
                goto LABEL_14;
        }
        duplicate_text_2 = duplicate_text(pointer_1);
        if (!duplicate_text_2)
            goto LABEL_14;
        duplicate_text_3 = duplicate_text_2;
        if (!pointer_2 || !*pointer_2)
            pointer_2 = pointer_1;
        menu_page = create_menu_page(pointer_1, pointer_2);
        if (menu_page) {
            value_4 = mod_menu_int_376010++;
            value_4 *= 3;
            *((uint64 *)&mod_menu_data_376020 + value_4) = module;
            *((uint64 *)&mod_menu_data_376020 + value_4 + 1) = duplicate_text_3;
            *((uint32 *)&mod_menu_data_376020 + 2 * value_4 + 4) = menu_page;
            return menu_page;
        } else {
        LABEL_14:
            free();
        }
    }
    return value_1;
}

// Allocates a new menu page with an id.
int64 create_menu_page(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    uint64 malloc_2, malloc_3;
    int64 duplicate_text_2, value_2;

    value_1 = 0;
    if (measure_text_length_limited(arg_2, 0x80u) - 1 <= 0x7F && mod_menu_int_377820 != 1024) {
        malloc_2 = malloc(32);
        if (malloc_2) {
            malloc_3 = malloc_2;
            value_1 = mod_menu_int_1ec128++;
            duplicate_text_2 = duplicate_text(arg_2);
            *(uint32 *)malloc_3 = value_1;
            AT(uint64, malloc_3, 4) = 0;
            AT(uint64, malloc_3, 16) = duplicate_text_2;
            AT(uint64, malloc_3, 24) = 0;
            value_2 = mod_menu_int_377820++;
            mod_menu_data_377830[value_2] = malloc_3;
            ++mod_menu_int_1ec12c;
        }
    }
    return value_1;
}

// Calls a mod's menu callback on its thread block.
uint64 PC_CALL run_menu_click_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_2, current_caller_mod_2, value_3;
    uint32 current_caller_mod;
    int value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    void (*value_1)(int *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_1 = *(void (**)(int *, int64, int64, int64))arg_4;
    value_2 = AT(uint64, arg_4, 8);
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(&value_4, current_caller_mod, 5);
    value_1(&value_4, current_caller_mod_2, value_3, value_2);
    return leave_mod_context(&value_4);
}

// Validates an item description and appends it to a page.
int64 add_item_to_menu_page(int arg_1, int64 arg_2) {
    uint32 value_1, value_2;
    int64 value_3, value_5, value_6, value_7;
    uint64 value_4;
    int128 wide_1, wide_2, wide_3;
    void *pointer_1;

    value_1 = -1;
    if (arg_2) {
        if (*(uint32 *)arg_2 >= 0x40u && measure_text_length_limited(AT(uint64, arg_2, 8), 0x100u) - 1 <= 0xFF) {
            value_2 = AT(uint32, arg_2, 4);
            if (value_2 <= 5) {
                if (value_2 == 2) {
                    if (measure_text_length_limited(AT(uint64, arg_2, 16), 0x1000u) - 1 > 0xFFF)
                        return value_1;
                    value_2 = AT(uint32, arg_2, 4);
                }
                if ((value_2 != 3 || AT(uint32, arg_2, 28) <= AT(uint32, arg_2, 32) && AT(int, arg_2, 36) > 0) && mod_menu_int_377820 > 0) {
                    value_3 = 8LL * (uint32)mod_menu_int_377820;
                    value_4 = 0;
                    while (1) {
                        value_5 = mod_menu_data_377830[value_4 / 8];
                        if (*(uint32 *)value_5 == arg_1)
                            break;
                        value_4 += 8LL;
                        if (value_3 == value_4)
                            return value_1;
                    }
                    if (AT(int, value_5, 4) <= 1999) {
                        if (value_2 == 4) {
                            value_4 = 0;
                            while (*(uint32 *)mod_menu_data_377830[value_4 / 8] != AT(uint32, arg_2, 40)) {
                                value_4 += 8LL;
                                if (value_3 == value_4)
                                    return value_1;
                            }
                        }
                        if ((uint8)grow_menu_item_array(value_5, value_4)) {
                            value_6 = AT(uint64, value_5, 24);
                            value_7 = (int64)AT(int, value_5, 4) << 6;
                            wide_1 = AT(uint128, arg_2, 16);
                            wide_2 = AT(uint128, arg_2, 32);
                            wide_3 = AT(uint128, arg_2, 48);
                            AT(uint128, value_6, value_7) = *(uint128 *)arg_2;
                            *(uint128 *)(value_6 + value_7 + 48) = wide_3;
                            *(uint128 *)(value_6 + value_7 + 32) = wide_2;
                            *(uint128 *)(value_6 + value_7 + 16) = wide_1;
                            AT(uint32, value_6, value_7) = 64;
                            *(uint64 *)(value_6 + value_7 + 8) = duplicate_text(AT(uint64, arg_2, 8));
                            pointer_1 = &data_15b0c2;
                            if (AT(uint64, arg_2, 16))
                                pointer_1 = *(void **)(arg_2 + 16);
                            *(uint64 *)(value_6 + value_7 + 16) = duplicate_text(pointer_1);
                            *(uint32 *)(value_6 + value_7 + 24) = clamp_menu_item_value(value_6 + value_7, AT(uint32, arg_2, 24));
                            ++mod_menu_int_1ec12c;
                            value_1 = AT(uint32, value_5, 4);
                            AT(uint32, value_5, 4) = value_1 + 1;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Doubles the room for items.
int64 grow_menu_item_array(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2, value_3;
    uint64 malloc_2, malloc_3;

    value_2 = AT(uint32, arg_1, 8);
    LOW8(value_1) = 1;
    if (AT(uint32, arg_1, 4) >= value_2) {
        value_3 = 16;
        if (value_2)
            value_3 = 2 * value_2;
        malloc_2 = malloc((int64)value_3 << 6);
        if (malloc_2) {
            malloc_3 = malloc_2;
            if (AT(uint32, arg_1, 4))
                memcpy_import();
            free();
            AT(uint64, arg_1, 24) = malloc_3;
            AT(uint32, arg_1, 8) = value_3;
        } else {
            return 0;
        }
    }
    return value_1;
}

extern _UNKNOWN inside_7e2c9;

// Limits a value according to the item's kind. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 clamp_menu_item_value(int64 menu_item_start, int64 arg_1) {
    int value_1, value_2;
    int64 result;
    char *text_1;

    value_1 = AT(uint32, menu_item_start, 4);
    if (value_1 == 3) {
        result = AT(uint32, menu_item_start, 32);
        if ((int)result >= (int)arg_1)
            result = (uint32)arg_1;
        value_2 = AT(uint32, menu_item_start, 28);
        if (value_2 > (int)arg_1)
            return (uint32)value_2;
    } else if (value_1 == 2) {
        text_1 = *(char **)(menu_item_start + 16);
        if (!text_1)
            continue_at(inside_7e2c9);
        return clamp_choice_to_lines(menu_item_start, arg_1, text_1, 0);
    } else {
        result = 0;
        if (value_1 == 1)
            return (uint32)arg_1 != 0;
    }
    return result;
}

// Limits a choice number to the number of text lines.
int64 clamp_choice_to_lines(int64 arg_1, int arg_2, char *text_1, uint32 arg_3) {
    char value_1;
    int64 result;
    char *text_2;

    value_1 = *text_1;
    result = 0;
    if (*text_1) {
        text_2 = text_1 + 1;
        LOW32(result) = 0;
        do {
            result = (value_1 == 10) + (uint32)result;
            value_1 = *text_2++;
        } while (value_1);
    }
    if ((int)result >= arg_2)
        result = (uint32)arg_2;
    if (arg_2 < 0)
        return arg_3;
    return result;
}

// Calls a mod's menu callback with a value.
int64 PC_CALL run_menu_change_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, current_caller_mod;
    int64 value_3, current_caller_mod_2;
    int value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    void (*value_2)(int *, int64, uint64, int64);

    value_1 = arg_3;
    value_2 = *(void (**)(int *, int64, uint64, int64))arg_4;
    value_3 = AT(uint64, arg_4, 8);
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(&value_4, current_caller_mod, 5);
    value_2(&value_4, current_caller_mod_2, value_1, value_3);
    return leave_mod_context(&value_4);
}

// Stores a new item value and marks the menu changed.
int64 set_menu_item_value(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 menu_item_start, menu_item_start_2;
    int clamp_menu_item_value_2;

    menu_item_start = find_menu_item_start();
    menu_item_start_2 = menu_item_start;
    if (menu_item_start) {
        clamp_menu_item_value_2 = clamp_menu_item_value(menu_item_start, arg_3);
        if (AT(uint32, menu_item_start_2, 24) != clamp_menu_item_value_2) {
            AT(uint32, menu_item_start_2, 24) = clamp_menu_item_value_2;
            ++mod_menu_int_1ec12c;
        }
    }
    return menu_item_start_2 != 0;
}

extern _UNKNOWN inside_7e42f;

// Returns when there are no pages, else finds the item. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 find_menu_item_start(void) {
    int64 value_1;
    int value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (mod_menu_int_377820 <= 0)
        continue_at(inside_7e42f);
    return find_menu_item(value_2, value_3, value_1, (uint32)mod_menu_int_377820);
}

// Returns the item with a page id and number.
uint64 find_menu_item(int arg_1, int arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    uint64 result;

    value_1 = 8 * arg_4;
    result = 0;
    value_2 = 0;
    while (1) {
        value_3 = *(uint64 *)((char *)&mod_menu_data_377830 + value_2);
        if (*(uint32 *)value_3 == arg_1)
            break;
        value_2 += 8;
        if (value_1 == value_2)
            return result;
    }
    if (arg_2 < 0 || AT(uint32, value_3, 4) <= arg_2)
        return 0;
    else
        return AT(uint64, value_3, 24) + ((uint64)(uint32)arg_2 << 6);
}

extern _UNKNOWN inside_7e47b;

// Returns when there are no pages, else selects one. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 select_menu_page_start(void) {
    int value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (mod_menu_int_377820 <= 0)
        continue_at(inside_7e47b);
    return request_menu_page(value_1);
}

// Remembers an existing page as the requested one. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 request_menu_page(int arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 8 * value_1;
    value_3 = 0;
    while (**(uint32 **)((char *)&mod_menu_data_377830 + value_3) != arg_1) {
        value_3 += 8;
        if (value_2 == value_3)
            return 0;
    }
    mod_menu_int_379830 = arg_1;
    return 1;
}

// Returns the change counter of the menus.
int64 get_menu_change_counter(void) {
    return (uint32)mod_menu_int_1ec12c;
}

extern _UNKNOWN inside_7e4d9;

// Checks the arguments before listing page ids. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 list_menu_pages_start(int64 arg_1, int arg_2) {
    if (!arg_1 || arg_2 <= 0 || mod_menu_int_377820 <= 0)
        continue_at(inside_7e4d9);
    return list_menu_page_ids(arg_1, arg_2);
}

// Copies the ids of the menu pages. Careful: this C does not know where the original gets rax from; the ELF uses
// the exact code.
int64 list_menu_page_ids(int64 arg_1, uint32 arg_2) {
    int64 result;
    uint64 value_1, value_2;
    uint32 **pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = (uint32)result;
    if (arg_2 < (int64)(uint32)result)
        value_1 = arg_2;
    pointer_1 = (uint32 **)&mod_menu_data_377830;
    value_2 = 0;
    do
        *(uint32 *)(arg_1 + 4 * value_2++) = **pointer_1++;
    while (value_2 < value_1);
    return result;
}

extern _UNKNOWN inside_7e522;

// Returns when there are no pages, else gets the title. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 get_page_title_start(void) {
    int64 value_1, value_3;
    int value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (mod_menu_int_377820 <= 0)
        continue_at(inside_7e522);
    return get_menu_page_title(value_2, value_3, value_1, (uint32)mod_menu_int_377820);
}

// Copies a page's title and returns its item count.
int64 get_menu_page_title(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, result;

    value_1 = 8 * arg_4;
    value_2 = 0;
    while (1) {
        value_3 = *(uint64 *)((char *)&mod_menu_data_377830 + value_2);
        if (*(uint32 *)value_3 == arg_1)
            break;
        value_2 += 8;
        if (value_1 == value_2)
            return result;
    }
    copy_text_to_buffer(AT(uint64, value_3, 16), arg_2, arg_3);
    return AT(uint32, value_3, 4);
}

// Copies an item's record and texts.
int64 get_menu_item_info(int64 arg_1, int64 arg_2, uint128 *pointer_1, int64 arg_3, uint32 arg_4, int64 arg_5) {
    int64 menu_item_start, result;
    int128 wide_1, wide_2;
    uint32 a5a;

    menu_item_start = find_menu_item_start();
    result = 0xFFFFFFFFLL;
    if (pointer_1 && menu_item_start && *(uint32 *)pointer_1 >= 0x40u) {
        wide_1 = *(uint128 *)menu_item_start;
        wide_2 = AT(uint128, menu_item_start, 32);
        pointer_1[1] = AT(uint128, menu_item_start, 16);
        *pointer_1 = wide_1;
        pointer_1[2] = wide_2;
        *(uint128 *)((char *)pointer_1 + 8) = 0;
        pointer_1[3] = 0;
        copy_text_to_buffer(AT(uint64, menu_item_start, 8), arg_3, arg_4);
        copy_text_to_buffer(AT(uint64, menu_item_start, 16), arg_5, a5a);
        return AT(uint32, menu_item_start, 4);
    }
    return result;
}

// Sets a value chosen by the user and calls the callback.
int64 change_menu_item_value(uint32 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 menu_item_start, result, current_caller_mod_2;
    int value_1;
    uint32 current_caller_mod;
    void (*value_2)(int *, int64, uint64, uint64, uint64, uint64);
    int buffer_1[11];

    menu_item_start = find_menu_item_start();
    result = 0;
    if (menu_item_start) {
        value_1 = AT(uint32, menu_item_start, 4);
        if ((uint32)(value_1 - 4) >= 2) {
            if (value_1) {
                arg_3 = clamp_menu_item_value(menu_item_start, arg_3);
                if (AT(uint32, menu_item_start, 24) != arg_3) {
                    AT(uint32, menu_item_start, 24) = arg_3;
                    ++mod_menu_int_1ec12c;
                }
            }
            value_2 = *(void (**)(int *, int64, uint64, uint64, uint64, uint64))(menu_item_start + 48);
            current_caller_mod = find_current_caller_mod();
            current_caller_mod_2 = current_caller_mod;
            enter_mod_context(buffer_1, current_caller_mod, 5);
            if (value_2)
                value_2(buffer_1, current_caller_mod_2, arg_2, arg_1, arg_3, AT(uint64, menu_item_start, 56));
            leave_mod_context(buffer_1);
            return 1;
        }
    }
    return result;
}

// Clears the request and returns the page if it still exists. Careful: this C does not know where the original
// gets rdi from; the ELF uses the exact code.
int64 take_requested_menu_page(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    mod_menu_int_379830 = 0;
    if (mod_menu_int_377820 <= 0)
        return 0;
    else
        return check_requested_page_exists(value_2, value_3, value_1, (uint32)mod_menu_int_377820);
}

// Returns the page id if a page has it. Careful: this C does not know where the original gets rax from; the ELF
// uses the exact code.
int64 check_requested_page_exists(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = 8 * arg_4;
    value_2 = 0;
    while (**(uint32 **)((char *)&mod_menu_data_377830 + value_2) != (uint32)result) {
        value_2 += 8;
        if (value_1 == value_2)
            return 0;
    }
    return result;
}

// Takes a free slot among four and adds a mod row to the pause menu.
int64 add_pause_menu_row(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int64 value_2, value_3;
    uint32 *pointer_1;

    value_1 = 0;
    if (are_web_page_hooks_available()) {
        value_2 = arg_4;
        pointer_1 = (uint32 *)&mod_menu_data_384fd0;
        value_3 = 0;
        while (*pointer_1) {
            ++value_3;
            pointer_1 += 204;
            if (value_3 == 4) {
                value_1 = 0;
                write_log_line_cc1cc("pause menu: no room for \"%s\", mods have %d rows", (const char *)arg_1, 4);
                return value_1;
            }
        }
        value_1 = 0;
        if ((uint8)fill_pause_menu_row(value_3, arg_1, (void *)arg_2, arg_3, value_2))
            return *pointer_1;
    }
    return value_1;
}

// Writes a new pause menu row's text and callback and starts the update script.
int64 fill_pause_menu_row(int arg_1, int64 arg_2, void *pointer_1, int64 arg_3, int64 arg_4) {
    uint32 hash_name_lowercase_2, request_game_texture_2;
    int value_1;
    char *text_1;
    char *text;

    hash_name_lowercase_2 = hash_name_lowercase((uint8 *)mod_menu_pointer_1ec4c0[arg_1]);
    request_game_texture_2 = request_game_texture(hash_name_lowercase_2, arg_2, 1u);
    if ((uint8)request_game_texture_2) {
        value_1 = mod_menu_int_1ec5e8++;
        text_1 = (char *)&mod_menu_data_384fd0 + 816 * arg_1 + 32;
        *((uint32 *)text_1 - 8) = value_1;
        *(uint64 *)(text_1 - 28) = 0;
        *((uint32 *)text_1 - 5) = 0;
        *((uint64 *)text_1 - 2) = arg_3;
        *((uint64 *)text_1 - 1) = arg_4;
        memset();
        strncpy();
        strncpy();
        *((uint32 *)&mod_menu_data_384fd0 + 204 * arg_1 + 200) = 1;
        text = aPauseMenuANewR;
        if (!mod_menu_byte_385fc4)
            mod_menu_byte_385fc4 = forward_two_argument_call(run_pause_menu_script, 1);
    } else {
        text = aPauseMenuNoRoo_0;
    }
    write_log_line_cc1cc(text, arg_2);
    return request_game_texture_2;
}

// Removes a pause menu row by id and frees its text.
char remove_pause_menu_row(int arg_1) {
    int64 value_1;
    int hash_name_lowercase_2;
    uint8 **pointer_1;

    pointer_1 = (uint8 **)mod_menu_pointer_1ec4c0;
    value_1 = 0;
    while (!arg_1 || *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1) != arg_1) {
        value_1 += 816;
        ++pointer_1;
        if (value_1 == 4080)
            return 0;
    }
    *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 800) = 0;
    has_choice_list(*(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 8));
    hash_name_lowercase_2 = hash_name_lowercase(*pointer_1);
    release_game_texture(hash_name_lowercase_2);
    *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1) = 0;
    return 1;
}

// Returns whether any pause menu row slot is used.
bool has_pause_menu_rows(void) {
    int64 value_1;
    int value_2;
    bool value_3;

    value_1 = 800;
    do {
        value_2 = *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1);
        if (value_2)
            break;
        value_3 = value_1 == 4064;
        value_1 += 816;
    } while (!value_3);
    return value_2 != 0;
}

// Patches the pause menu layout data so that mod rows appear.
int64 add_mod_rows_to_layout(uint32 *pointer_1, uint32 arg_1, int *pointer_2) {
    int64 value_1, snprintf_2, value_4, value_6, i;
    int value_2, rows_to_layout, value_7;
    bool value_3;
    uint64 malloc_2;
    Vec128 vector_1;
    int value_5;
    uint32 *pointer_3;
    char *text_1;
    int *pointer_4;
    uint64 buffer_1[15];
    int *pointer_5;
    char *text_2;

    value_1 = 800;
    do {
        value_2 = *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1);
        if (value_2)
            break;
        value_3 = value_1 == 4064;
        value_1 += 816;
    } while (!value_3);
    malloc_2 = 0;
    if (arg_1 >= 0x1A && value_2) {
        if (*pointer_1 == 809910866) {
            pointer_5 = pointer_2;
            snprintf_2 = snprintf();
            if (snprintf_2) {
                malloc_2 = 0;
                while (1) {
                    if ((uint64)pointer_1 + arg_1 - snprintf_2 >= 0x1A) {
                        vector_1 =
                            mm_or_si128(mm_xor_si128(mm_loadu_si128((const Vec128 *)(snprintf_2 + 10)), (Vec128)mod_menu_block_16bae0),
                                        mm_xor_si128(mm_loadu_si128((const Vec128 *)snprintf_2), (Vec128)mod_menu_block_16b270));
                        if (mm_testz_si128(vector_1, vector_1))
                            break;
                    }
                    snprintf_2 = snprintf();
                    if (!snprintf_2)
                        return malloc_2;
                }
                value_4 = 0;
                pointer_3 = &mod_menu_data_3852f4;
                value_5 = 0;
                do {
                    if (*(pointer_3 - 1)) {
                        text_1 = mod_menu_pointer_1ec4c0[value_4];
                        value_3 = *pointer_3 == 0;
                        value_6 = 3LL * value_5;
                        buffer_1[value_6] = mod_menu_pointer_1ec4f0[value_4];
                        buffer_1[value_6 + 1] = text_1;
                        LOW8(buffer_1[value_6 + 2]) = !value_3;
                        LOW32(text_1) = *(uint32 *)((char *)&text_2 + 3);
                        *(uint32 *)((char *)&buffer_1[value_6 + 2] + 1) = (uint32)text_2;
                        HIGH32(buffer_1[value_6 + 2]) = (uint32)text_1;
                        ++value_5;
                    }
                    ++value_4;
                    pointer_3 += 204;
                } while (value_4 != 5);
                malloc_2 = malloc(arg_1 + (value_5 << 14));
                text_2 = aNoMemory;
                if (malloc_2)
                    rows_to_layout = add_menu_rows_to_layout(pointer_1, arg_1, buffer_1, value_5, malloc_2, &text_2);
                else
                    rows_to_layout = 0;
                pointer_4 = pointer_5;
                *pointer_5 = rows_to_layout;
                if ((uint32)atomic_fetch_add(&mod_menu_int_385fc0, 1u) <= 5) {
                    value_7 = *pointer_4;
                    if (value_7)
                        write_log_line_cc1cc("pause menu: %d rows of mods go into its layout, %u bytes make %u", value_5, arg_1, value_7);
                    else
                        write_log_line_cc1cc("pause menu: its layout is left as it is, %s", text_2);
                    pointer_4 = pointer_5;
                }
                if (*pointer_4) {
                    for (i = 0; i != 4080; i += 816)
                        *(uint32 *)((char *)&mod_menu_data_384fd0 + i + 808) = *(uint32 *)((char *)&mod_menu_data_384fd0 + i + 800);
                    return malloc_2;
                }
                free();
            }
        }
        return 0;
    }
    return malloc_2;
}

extern _UNKNOWN inside_85619;

// Passes on a menu event unless it is one particular pair of values. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 filter_pause_menu_event(int arg_1, int arg_2) {
    int value_1;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 != 29649618 || arg_2 != -1203660660)
        continue_at(inside_85619);
    LOW8(result) = mark_pause_row_pressed(*(int64 *)&arg_1, *(int64 *)&arg_2, value_1);
    return result;
}

// Flags the mod row whose game item matches the pressed one.
char mark_pause_row_pressed(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1;
    uint32 *pointer_1;

    pointer_1 = &mod_menu_data_3852f0;
    value_1 = 0;
    while (!*pointer_1 || (uint32)hash_name_lowercase((uint8 *)mod_menu_pointer_1ec4f0[value_1]) != arg_3) {
        pointer_1 += 204;
        if (++value_1 == 5)
            return 0;
    }
    pointer_1[3] = 1;
    return 1;
}

// Returns whether the pauseRow feature can be used.
char is_pause_row_available(int64 arg_1) {
    return (uint32)strncmp() || are_web_page_hooks_available();
}

// Adds the Mod settings row, refreshes row texts and handles presses.
int64 update_pause_menu_rows(void) {
    int64 i;
    uint32 value_1;
    uint8 (*value_2)(uint64, uint64);
    char *text_1;

    update_game_textures();
    if ((uint8)check_any_settings_entries() == (mod_menu_int_385c90 == 0)) {
        if ((uint8)check_any_settings_entries())
            fill_pause_menu_row(4, aModSettings, 0, open_mod_menu_85b91, 0);
        else
            remove_pause_menu_row(mod_menu_int_385c90);
    }
    for (i = 0; i != 4080; i += 816) {
        if (atomic_exchange((volatile int32 *)((char *)&mod_menu_data_384fd0 + i + 812), 0)) {
            value_1 = *(uint32 *)((char *)&mod_menu_data_384fd0 + i);
            if (value_1) {
                ++*(uint32 *)((char *)&mod_menu_data_384fd0 + i + 4);
                value_2 = *(uint8(**)(uint64, uint64))((char *)&mod_menu_data_384fd0 + i + 16);
                if ((!value_2 || !value_2(value_1, *(uint64 *)((char *)&mod_menu_data_384fd0 + i + 24)) &&
                                     *(uint32 *)((char *)&mod_menu_data_384fd0 + i) == value_1) &&
                    !*(uint32 *)((char *)&mod_menu_data_384fd0 + i + 804)) {
                    has_choice_list(*(uint32 *)((char *)&mod_menu_data_384fd0 + i + 8));
                    text_1 = (char *)&mod_menu_data_384fd0 + i + 288;
                    if (!*text_1)
                        text_1 = text_1583d9;
                    *(uint32 *)((char *)&mod_menu_data_384fd0 + i + 8) =
                        open_mod_choice_list((int64)&mod_menu_data_384fd0 + i + 32, text_1, 0);
                }
            }
        }
    }
    return draw_settings_menu_if_open();
}

// Checks title and text, stores a callback and adds the pause row.
int64 add_pause_row_with_callback(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result;
    uint64 *malloc_2;

    if (!is_valid_row_text((uint8 *)arg_1, 0x7Fu, 0) || !is_valid_row_text((uint8 *)arg_2, 0x1FFu, 1) ||
        (malloc_2 = (uint64 *)malloc(16)) == 0 ||
        (*malloc_2 = arg_3, malloc_2[1] = arg_4, result = add_pause_menu_row(arg_1, arg_2, handle_pause_row_callback, malloc_2),
         !(uint32)result)) {
        free();
        return 0;
    }
    return result;
}

// Calls the stored row callback and returns zero.
int64 handle_pause_row_callback(int64 arg_1, int64 arg_2) {
    call_pause_row_callback(arg_1, (uint64 *)arg_2);
    return 0;
}

// Runs a plugin's row callback on the current script thread.
int64 call_pause_row_callback(uint32 arg_1, uint64 *pointer_1) {
    int64 value_2, current_caller_mod_2, main_thread_block;
    uint32 current_caller_mod;
    void (*value_1)(int64, int64, int64, uint64);
    int buffer_1[7];

    value_1 = (void (*)(int64, int64, int64, uint64))*pointer_1;
    value_2 = pointer_1[1];
    current_caller_mod = find_current_caller_mod();
    current_caller_mod_2 = current_caller_mod;
    enter_mod_context(buffer_1, current_caller_mod, 4);
    if (value_1) {
        main_thread_block = get_main_thread_block();
        if ((uint8)switch_thread_block_start(main_thread_block))
            value_1(main_thread_block, current_caller_mod_2, value_2, arg_1);
    }
    return leave_mod_context(buffer_1);
}

// Removes an existing pause row by id and returns success.
int64 remove_pause_row_export(int64 arg_1) {
    int64 i, result;
    char remove_pause_menu_row_2;

    for (i = 0; i != 4080; i += 816) {
        if ((uint32)arg_1 && *(uint32 *)((char *)&mod_menu_data_384fd0 + i) == (uint32)arg_1)
            break;
    }
    remove_pause_menu_row_2 = remove_pause_menu_row(arg_1);
    result = 0;
    if (remove_pause_menu_row_2) {
        free();
        return 1;
    }
    return result;
}

// Returns a pause row's position and state values.
int64 get_pause_row_info(int arg_1, uint32 *pointer_1) {
    int64 value_1;
    int is_choice_list_active_2, value_3;
    uint8 is_pause_menu_hooked_2;
    int64 value_2;

    value_1 = 0;
    while (!arg_1 || *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1) != arg_1) {
        value_1 += 816;
        if (value_1 == 4080)
            return 0;
    }
    if (!pointer_1)
        return 0;
    is_choice_list_active_2 = (uint8)is_choice_list_active(*(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 8));
    is_pause_menu_hooked_2 = is_pause_menu_hooked();
    value_2 = *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 808) != 0;
    value_3 = *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 4);
    *pointer_1 = is_pause_menu_hooked_2;
    pointer_1[1] = value_2;
    pointer_1[2] = is_choice_list_active_2;
    pointer_1[3] = value_3;
    pointer_1[4] = is_choice_list_active_2;
    return 1;
}

// Sets an on or off flag on a pause menu row.
int64 set_pause_row_flag(int arg_1, int arg_2) {
    int64 value_1;

    value_1 = 0;
    while (!arg_1 || *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1) != arg_1) {
        value_1 += 816;
        if (value_1 == 4080)
            return 0;
    }
    *(uint32 *)((char *)&mod_menu_data_384fd0 + value_1 + 804) = arg_2 != 0;
    return 1;
}

// Creates a menu with a checked title and returns its id.
int64 create_titled_menu(int64 arg_1) {
    uint32 value_1, settings_item_kind1, settings_item_kind1_2;

    value_1 = 0;
    if (is_valid_row_text((uint8 *)arg_1, 0x3Fu, 0)) {
        value_1 = 0;
        settings_item_kind1 = add_mod_settings_item_kind1(0, arg_1);
        if (settings_item_kind1) {
            settings_item_kind1_2 = settings_item_kind1;
            if ((uint32)add_mod_settings_item_kind2(settings_item_kind1, arg_1))
                return settings_item_kind1_2;
            else
                remove_mod_settings_entry(settings_item_kind1_2);
        }
    }
    return value_1;
}

// Probably: removes a menu entry when the id is above zero.
int64 remove_menu_if_valid(int arg_1) {
    if (arg_1 <= 0)
        return 0;
    else
        return remove_menu_by_id(*(int64 *)&arg_1);
}

// Probably: removes a menu entry and returns success as a byte.
int64 remove_menu_by_id(int64 settings_item_kind1) {
    return (uint8)remove_mod_settings_entry(settings_item_kind1);
}

// Adds a menu row that calls a plugin callback.
int64 add_menu_row_with_callback(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1;
    uint64 *malloc_2;
    uint8 buffer_1[48];
    int64 (*current_call_pause_row_callback)(uint32, uint64 *);
    uint64 *malloc_3;

    if (arg_1 <= 0)
        goto LABEL_5;
    if (!is_valid_row_text((uint8 *)arg_2, 0x3Fu, 0))
        goto LABEL_5;
    malloc_2 = (uint64 *)malloc(16);
    if (!malloc_2)
        goto LABEL_5;
    *malloc_2 = arg_3;
    malloc_2[1] = arg_4;
    ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
    value_1 = 0;
    buffer_1[0] = 4;
    current_call_pause_row_callback = call_pause_row_callback;
    malloc_3 = malloc_2;
    result = add_mod_settings_value_item(arg_1 + 1, arg_2, 0, buffer_1);
    if (!(uint32)result) {
    LABEL_5:
        free();
        return 0;
    }
    return result;
}

// Removes a menu entry only if it exists.
int64 remove_existing_menu_entry(int64 settings_item_kind1) {
    if (find_setting_value_data(settings_item_kind1))
        return (uint8)remove_mod_settings_entry(settings_item_kind1);
    else
        return 0;
}

// Opens the mod menu from its pause menu row.
int64 open_mod_menu_85b91(void) {
    int64 result;

    LOW8(result) = select_mod_settings_page(0);
    return result;
}

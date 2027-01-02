// ============================================================================
//  Windows User
//  Windows, messages, keyboard, mouse and clipboard.
//
//  In this file:
//    Windows User                                 126
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows User
// ============================================================================

// Checks the console keyboard functions and rights and registers them.
int64 initialize_console_keyboard(void) {
    int value_1, value_2, value_3, value_4, value_5;
    int128 wide_1, wide_2, wide_3, wide_4;
    int64 value_6;
    uint64 buffer_1[16];

    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_6 = 0;
    if (!(*(uint64 *)0xA7EA7E8))
        goto LABEL_32;
    value_1 = ((int64 (*)())0xA7EA9C0)((*(uint64 *)0xA7EA7E8), 0, &wide_1, 72);
    if (value_1 != -2147352563 && (value_1 || (BYTE8(wide_2) & 4) == 0))
        goto LABEL_32;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_6 = 0;
    if (!(*(uint64 *)0xA7EA7C8))
        goto LABEL_32;
    value_2 = ((int64 (*)())0xA7EA9C0)((*(uint64 *)0xA7EA7C8), 0, &wide_1, 72);
    if (value_2 != -2147352563 && (value_2 || (BYTE8(wide_2) & 4) == 0))
        goto LABEL_32;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_6 = 0;
    if (!(*(uint64 *)0xA7EA7D0))
        goto LABEL_32;
    value_3 = ((int64 (*)())0xA7EA9C0)((*(uint64 *)0xA7EA7D0), 0, &wide_1, 72);
    if (value_3 != -2147352563 && (value_3 || (BYTE8(wide_2) & 4) == 0))
        goto LABEL_32;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_6 = 0;
    if (!(*(uint64 *)0xA7EA7D8))
        goto LABEL_32;
    value_4 = ((int64 (*)())0xA7EA9C0)((*(uint64 *)0xA7EA7D8), 0, &wide_1, 72);
    if (value_4 != -2147352563 && (value_4 || (BYTE8(wide_2) & 4) == 0))
        goto LABEL_32;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_6 = 0;
    if ((*(uint64 *)0xA7EA2D8) && ((value_5 = ((int64 (*)())0xA7EA9C0)((*(uint64 *)0xA7EA2D8), 0, &wide_1, 72), value_5 == -2147352563) ||
                                   !value_5 && (BYTE8(wide_2) & 4) != 0)) {
        write_log_line(aKeyboardTheCon_0);
        buffer_1[0] = open_console_keyboard;
        buffer_1[1] = poll_console_keyboard_state;
        buffer_1[2] = get_keyboard_text_buffer;
        return set_keyboard_functions(buffer_1);
    } else {
    LABEL_32:
        measure_text_length_import();
        write_log_line(buffer_1);
        return write_log_line(aKeyboardTheCon);
    }
}

// Opens the keyboard of the current user and logs the result.
int64 open_console_keyboard() {
    uint32 value_1;
    int value_2;
    char value_3;
    int64 value_4, value_5, value_6;
    int128 wide_1, wide_2;
    char *text_1;
    uint128 buffer_1[2];
    int16 *pointer_1;
    int buffer_2[5];

    buffer_2[0] = -1;
    if ((uint32)((int64 (*)())0xA7EA2D8)(buffer_2)) {
        write_log_line(aKeyboardNoUser);
        return 0;
    } else {
        windows_user_short_21a450 = 0;
        ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
        value_4 = 0xC800000000LL;
        wide_2 = 0;
        wide_1 = 0;
        LOW32(buffer_1[0]) = buffer_2[0];
        pointer_1 = &windows_user_short_21a450;
        value_5 = windows_user_long_16b4d0;
        value_6 = 0x100000001LL;
        value_2 = ((int64 (*)())0xA7EA7E8)(buffer_1, 0);
        LOW8(value_1) = value_2 == 0;
        if (value_2) {
            measure_text_length_import();
            text_1 = &value_3;
        } else {
            text_1 = aKeyboardOpen;
        }
        write_log_line(text_1);
    }
    return value_1;
}

// Asks the keyboard dialog's state and returns closed, running or cancelled.
char poll_console_keyboard_state(void) {
    int value_1, value_2;
    bool value_3;
    int128 wide_1;

    value_1 = ((int64 (*)())0xA7EA7C8)();
    if (value_1 == 1)
        return 0;
    if (value_1 != 2)
        return 2;
    wide_1 = block_16bbe0;
    value_2 = ((int64 (*)())0xA7EA7D0)(&wide_1);
    value_3 = ((uint32)wide_1 | value_2) == 0;
    ((int64 (*)())0xA7EA7D8)();
    windows_user_short_21a5e0 = 0;
    return 2 - value_3;
}

// Returns the buffer that receives the typed text.
int16 *get_keyboard_text_buffer(void) {
    return &windows_user_short_21a450;
}

// ANSI CreateWindowEx entry.
int64 PC_CALL CreateWindowExA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_window_ex_ansi)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Registers a window class from ANSI names.
int64 PC_CALL RegisterClassA(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15;
    uint32 value_1;
    int64 value_2, value_3;
    uint8 buffer_1[520];
    uint8 *pointer_1;
    uint8 *pointer_2;

    if (!windows_user_byte_3bf918) {
        windows_user_long_3bf910 = (int64 (*)(void))find_builtin_windows_function(aRegisterclassw);
        windows_user_byte_3bf918 = 1;
    }
    convert_ansi_argument(buffer_1, AT(uint64, arg_1, 64));
    value_2 = AT(uint64, arg_1, 48);
    wide_1 = *(uint128 *)arg_1;
    wide_2 = AT(uint128, arg_1, 16);
    wide_5 = AT(uint128, arg_1, 32);
    wide_4 = wide_2;
    wide_3 = wide_1;
    value_3 = 0;
    pointer_2 = pointer_1;
    value_1 = windows_user_long_3bf910();
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_1;
}

// Registers an extended window class from ANSI names.
int64 PC_CALL RegisterClassExA(int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[520];
    uint8 *pointer_1;
    uint64 buffer_2[10];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!windows_user_byte_3bf928) {
        windows_user_long_3bf920 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aRegisterclasse);
        windows_user_byte_3bf928 = 1;
    }
    convert_ansi_argument(buffer_1, AT(uint64, arg_1, 64));
    copy_memory(buffer_2, (const void *)arg_1, sizeof(buffer_2));
    buffer_2[7] = 0;
    buffer_2[8] = pointer_1;
    value_2 = windows_user_long_3bf920(&wide_1, arg_1 + 80, value_1, buffer_2);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts class and title and calls CreateWindowExW.
int64 create_window_ex_ansi(uint32 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int arg_5, int arg_6) {
    int64 value_2;
    uint32 value_3, value_6;
    int value_4, value_5;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint64, uint8 *, uint64);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    value_5 = arg_6;
    value_4 = arg_5;
    value_3 = arg_4;
    value_6 = arg_1;
    if (windows_user_byte_3bf748 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint64, uint8 *, uint64))windows_user_long_3bf740;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint64, uint8 *, uint64))find_builtin_windows_function(aCreatewindowex);
        windows_user_long_3bf740 = (int64)value_1;
        windows_user_byte_3bf748 = 1;
    }
    convert_ansi_argument(buffer_2, arg_2);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_3);
    value_2 = value_1(buffer_1, arg_3, pointer_1, value_6, pointer_2, value_3);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls UnregisterClassW.
int64 unregister_class_ansi(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_user_byte_3bf758 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_user_long_3bf750;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aUnregisterclas);
        windows_user_long_3bf750 = (int64)value_1;
        windows_user_byte_3bf758 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_2 = value_1(buffer_1, arg_1, arg_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts class and title and calls FindWindowW.
int64 find_window_ansi(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, uint8 *);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    if (windows_user_byte_3bf768 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))windows_user_long_3bf760;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, uint8 *))find_builtin_windows_function(aFindwindoww);
        windows_user_long_3bf760 = (int64)value_1;
        windows_user_byte_3bf768 = 1;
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

// Converts class and title and calls FindWindowExW.
int64 find_window_ex_ansi(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_2, value_3;
    int64 (*value_1)(uint8 *, int64, int64, int64, uint8 *, uint8 *);
    uint8 *pointer_1;
    uint8 buffer_1[520];
    uint8 *pointer_2;
    uint8 buffer_2[520];
    uint8 *pointer_3;

    value_3 = arg_2;
    if (windows_user_byte_3bf778 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint8 *, uint8 *))windows_user_long_3bf770;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint8 *, uint8 *))find_builtin_windows_function(aFindwindowexw);
        windows_user_long_3bf770 = (int64)value_1;
        windows_user_byte_3bf778 = 1;
    }
    convert_ansi_argument(buffer_2, arg_3);
    pointer_1 = pointer_3;
    convert_ansi_argument(buffer_1, arg_4);
    value_2 = value_1(buffer_1, arg_4, value_3, arg_1, pointer_1, pointer_2);
    if (pointer_2 != buffer_1 && (uint64)pointer_2 >= 0x10000)
        free();
    if (pointer_3 != buffer_2 && (uint64)pointer_3 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls GetPropW.
int64 get_window_prop_ansi(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_user_byte_3bf788 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))windows_user_long_3bf780;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))find_builtin_windows_function(aGetpropw);
        windows_user_long_3bf780 = (int64)value_1;
        windows_user_byte_3bf788 = 1;
    }
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_1, arg_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls SetPropW.
int64 set_window_prop_ansi(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, int64, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_user_byte_3bf798 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64, int64))windows_user_long_3bf790;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64, int64))find_builtin_windows_function(aSetpropw);
        windows_user_long_3bf790 = (int64)value_1;
        windows_user_byte_3bf798 = 1;
    }
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_1, arg_1, arg_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls RemovePropW.
int64 remove_window_prop_ansi(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_user_byte_3bf7a8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))windows_user_long_3bf7a0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))find_builtin_windows_function(aRemovepropw);
        windows_user_long_3bf7a0 = (int64)value_1;
        windows_user_byte_3bf7a8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_1, arg_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls LoadCursorW.
int64 load_cursor_ansi(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint8 *, int64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_user_byte_3bf7b8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))windows_user_long_3bf7b0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint8 *, int64))find_builtin_windows_function(aLoadcursorw);
        windows_user_long_3bf7b0 = (int64)value_1;
        windows_user_byte_3bf7b8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_2);
    value_2 = value_1(buffer_1, arg_2, pointer_1, arg_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls RegisterWindowMessageW.
int64 register_window_message_ansi(int64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int64 (*value_1)(uint8 *, int64, int64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    if (windows_user_byte_3bf7c8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))windows_user_long_3bf7c0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, uint8 *))find_builtin_windows_function(aRegisterwindow);
        windows_user_long_3bf7c0 = (int64)value_1;
        windows_user_byte_3bf7c8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_1);
    value_3 = value_1(buffer_1, arg_1, value_2, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_3;
}

// Gets a window class name through GetClassNameW and converts it to narrow text.
int64 GetClassNameA(char *text_1, int64 arg_1, uint32 arg_2) {
    int value_1;
    bool value_2;
    char *text_2;
    uint8 buffer_1[535];

    text_2 = text_1;
    if (!windows_user_byte_3bf8c8) {
        text_1 = aGetclassnamew;
        windows_user_long_3bf8c0 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetclassnamew);
        windows_user_byte_3bf8c8 = 1;
    }
    if ((int)arg_2 > 0 && (value_1 = windows_user_long_3bf8c0(text_1, arg_1, buffer_1, text_2, 260)) != 0)
        return narrow_into_limited_buffer(buffer_1, value_1, arg_1, arg_2, &value_2);
    else
        return 0;
}

// Returns a cached picture of one of the standard mouse cursors.
int64 get_cursor_image(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 value_1, value_2, i, value_3;
    Vec128 vector_1, vector_2, vector_3;
    int128 wide_1, wide_2, wide_3;
    int value_4, value_5;
    char value_6;
    char *text_1;
    uint32 *pointer_1;
    double *pointer_2;
    uint64 buffer_1[4];
    uint64 *pointer_3;
    void *pointer_4;

    value_1 = 0;
    if (arg_2 < 8)
        value_1 = arg_2;
    text_1 = (char *)&windows_user_data_3d78a0 + 24 * value_1;
    if (!*((uint64 *)text_1 + 2) || windows_user_data_3d7960[value_1] != arg_3) {
        if (value_1 == 2) {
            pointer_3 = &windows_user_pointer_1f1d00;
            value_4 = 6;
            wide_2 = windows_user_block_16c2e0;
            pointer_4 = &windows_user_data_1bbd10;
            value_5 = 3;
        LABEL_19:
            value_6 = 0;
        LABEL_20:
            rasterize_cursor_outline(&wide_3, (int64 *)&pointer_3, (int64)&windows_user_data_3c58a0 + 9216 * value_1);
            *(uint128 *)text_1 = wide_3;
            windows_user_data_3d7960[value_1] = arg_3;
            goto LABEL_21;
        }
        if ((uint32)value_1 == 1) {
            pointer_3 = &windows_user_pointer_1f1cd0;
            value_4 = 3;
        } else {
            if ((uint32)(value_1 - 3) > 4) {
                switch (arg_3) {
                case 2:
                    pointer_3 = &windows_user_pointer_1f1d70;
                    value_4 = 1;
                    wide_1 = windows_user_block_16c270;
                    break;
                case 3:
                    pointer_3 = &windows_user_pointer_1f1d80;
                    value_4 = 2;
                    wide_1 = windows_user_block_16c1b0;
                    break;
                case 4:
                    pointer_3 = &windows_user_pointer_1f1d60;
                    value_4 = 1;
                    wide_2 = windows_user_block_16b450;
                    pointer_4 = 0;
                    value_5 = 0;
                    value_6 = 1;
                    goto LABEL_20;
                default:
                    pointer_3 = &windows_user_pointer_1f1da0;
                    value_4 = 1;
                    wide_1 = windows_user_block_16b320;
                    break;
                }
                goto LABEL_18;
            }
            pointer_1 = (uint32 *)&windows_user_data_1bbde0;
            if ((uint32)value_1 == 7)
                pointer_1 = (uint32 *)&windows_user_data_1bbd90;
            value_2 = 0;
            vector_1 = (Vec128)block_16c1e0;
            pointer_2 = (double *)&windows_user_data_3d7980;
            do {
                vector_2 = (Vec128)windows_user_data_1bbd40[2 * (uint32)(value_1 - 3) + value_2];
                vector_3 = mm_shuffle_ps(vector_2, vector_2, 225);
                for (i = 0; i != 10; ++i)
                    mm_storel_ps(&pointer_2[i], mm_add_ps(mm_mul_ps(mm_moveldup_ps((Vec128)pointer_1[2 * i]), vector_2),
                                                          mm_mul_ps(mm_insert_ps(mm_xor_ps((Vec128)pointer_1[2 * i + 1], vector_1),
                                                                                 (Vec128)pointer_1[2 * i + 1], 28),
                                                                    vector_3)));
                value_3 = 2 * value_2;
                buffer_1[value_3] = (char *)&windows_user_data_3d7980 + 80 * value_2;
                buffer_1[value_3 + 1] = 0x3FA666660000000ALL;
                ++value_2;
                pointer_2 += 10;
            } while (value_2 != (value_1 == 7) + 1);
            pointer_3 = buffer_1;
            value_4 = (value_1 == 7) + 1;
        }
        wide_1 = windows_user_block_16bfb0;
    LABEL_18:
        wide_2 = wide_1;
        pointer_4 = 0;
        value_5 = 0;
        goto LABEL_19;
    }
LABEL_21:
    AT(uint64, arg_1, 16) = *((uint64 *)text_1 + 2);
    *(uint128 *)arg_1 = *(uint128 *)text_1;
    return arg_1;
}

// Turns a standard cursor id into a shape number.
int64 map_cursor_id_to_shape(int64 arg_1) {
    int64 result;

    switch (arg_1) {
    case 32642LL:
        result = 3;
        break;
    case 32643LL:
        result = 4;
        break;
    case 32644LL:
        result = 5;
        break;
    case 32645LL:
        result = 6;
        break;
    case 32646LL:
        result = 7;
        break;
    case 32647LL:
    case 32648LL:
        goto LABEL_4;
    case 32649LL:
        result = 2;
        break;
    default:
        result = 1;
        if (arg_1 != 32513)
        LABEL_4:
            result = 0;
        break;
    }
    return result;
}

// Draws a cursor picture from outline points.
int64 rasterize_cursor_outline(int64 arg_1, int64 *pointer_1, int64 arg_2) {
    int64 value_1, value_2, i, value_3, value_4, value_5, value_10, j, value_18, value_19, value_20, value_21, value_22, value_23;
    int64 value_26;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_28, vector_29;
    Vec128 vector_30, vector_31;
    int value_6, value_7, value_8, value_13, value_14, value_17, value_24, value_25;
    uint32 value_9, value_27;
    uint64 value_11, value_16;
    char value_12;
    float amount_1, distance_to_outline, distance_to_outline_2, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    bool value_15;
    Vec128 vector_27;
    uint32 *pointer_2;
    char *text_1;
    char *text_2;

    value_1 = *((uint32 *)pointer_1 + 2);
    if ((int)value_1 <= 0) {
        vector_9 = (Vec128)windows_user_block_16b520;
        vector_8 = (Vec128)windows_user_block_16ba70;
    } else {
        value_2 = *pointer_1;
        vector_1 = (Vec128)windows_user_block_16b520;
        vector_2 = (Vec128)windows_user_block_16ba70;
        for (i = 0; i != value_1; ++i) {
            value_3 = *(uint32 *)(value_2 + 16 * i + 8);
            if ((int)value_3 > 0) {
                vector_3 = AS(Vec128, 0);
                if (!i) {
                    vector_4 = (Vec128) * ((uint32 *)pointer_1 + 6);
                    vector_4.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, *((float *)pointer_1 + 6)), AS(vec_f4, 0.0)));
                    vector_3 = vector_4;
                }
                vector_3.m128_f32[0] = vector_3.m128_f32[0] + *(float *)(value_2 + 16 * i + 12);
                value_4 = *(uint64 *)(value_2 + 16 * i);
                vector_5 = mm_moveldup_ps(vector_3);
                value_5 = 0;
                vector_6 = vector_2;
                vector_7 = vector_1;
                do {
                    vector_2 = mm_min_ps(mm_sub_ps((Vec128) * (uint64 *)(value_4 + 8 * value_5), vector_5), vector_6);
                    vector_1 = mm_max_ps(mm_add_ps((Vec128) * (uint64 *)(value_4 + 8 * value_5++), vector_5), vector_7);
                    vector_6 = vector_2;
                    vector_7 = vector_1;
                } while (value_3 != value_5);
            }
        }
        vector_8 = mm_add_ps(vector_2, (Vec128)windows_user_block_16be40);
        vector_9 = mm_add_ps(vector_1, (Vec128)windows_user_block_16b460);
    }
    vector_10 = mm_sub_ps(vector_9, vector_8);
    value_6 = (int)mm_movehdup_ps(vector_10).m128_f32[0];
    value_7 = 47;
    value_8 = 47;
    value_25 = (int)vector_10.m128_f32[0];
    if ((int)vector_10.m128_f32[0] < 47)
        value_8 = (int)vector_10.m128_f32[0];
    value_9 = value_8 + 1;
    if (value_6 < 47)
        value_7 = value_6;
    vector_29 = vector_8;
    if (value_6 < 0) {
        value_17 = value_7 + 1;
    } else {
        value_23 = arg_1;
        LOW32(amount_4) = mm_movehdup_ps(vector_8).m128_u32[0];
        value_27 = value_9;
        value_21 = value_9;
        value_26 = 0;
        value_22 = (uint32)(value_7 + 1);
        do {
            if (value_25 >= 0) {
                amount_7 = (float)(int)value_26 + amount_4;
                value_20 = arg_2 + 4LL * (uint32)value_26 * value_27;
                value_10 = 0;
                do {
                    vector_31 = AS(Vec128, 0);
                    value_19 = value_10;
                    amount_5 = (float)(int)value_10 + vector_8.m128_f32[0];
                    LOW32(amount_3) = *((uint32 *)pointer_1 + 5) ^ block_16c1e0;
                    value_11 = *((uint32 *)pointer_1 + 10);
                    value_12 = *((uint8 *)pointer_1 + 44);
                    value_18 = pointer_1[4] + 12;
                    value_13 = 0;
                    amount_1 = 0.0;
                    do {
                        value_24 = value_13;
                        vector_11 = AS(Vec128, 0);
                        vector_11.m128_f32[0] =
                            (float)((float)((float)value_13 + *(float *)&int_16c700) * *(float *)&int_16c6b0) + amount_7;
                        amount_6 = vector_11.m128_f32[0] + *(float *)&int_16c5e8;
                        value_14 = 0;
                        vector_30 = vector_11;
                        do {
                            vector_12 = AS(Vec128, 0);
                            vector_12.m128_f32[0] =
                                (float)((float)((float)value_14 + *(float *)&int_16c700) * *(float *)&int_16c6b0) + amount_5;
                            vector_28 = vector_12;
                            distance_to_outline =
                                AS(Vec128, measure_distance_to_outline((float *)pointer_1, AS(vec_f4, vector_12), AS(vec_f4, vector_11)))
                                    .m128_f32[0];
                            vector_13.m128_i32[0] = 0;
                            if (distance_to_outline <= 0.0) {
                                value_15 = distance_to_outline > amount_3;
                                if (distance_to_outline > amount_3) {
                                    vector_11 = vector_30;
                                } else {
                                    vector_11 = vector_30;
                                    if ((int)value_11 > 0) {
                                        value_16 = 1;
                                        pointer_2 = (uint32 *)value_18;
                                        do {
                                            vector_18 = mm_sub_ps(mm_insert_ps(vector_28, (Vec128) * (pointer_2 - 1), 16),
                                                                  mm_moveldup_ps((Vec128) * (pointer_2 - 3)));
                                            vector_19 = mm_sub_ps(mm_insert_ps(vector_30, (Vec128)*pointer_2, 16),
                                                                  mm_moveldup_ps((Vec128) * (pointer_2 - 2)));
                                            vector_20 = mm_movehdup_ps(vector_19);
                                            vector_21 = mm_movehdup_ps(vector_18);
                                            vector_22 = mm_add_ps(mm_mul_ps(vector_18, vector_21), mm_mul_ps(vector_20, vector_19));
                                            vector_23.m128_f32[0] = mm_movehdup_ps(vector_22).m128_f32[0];
                                            vector_22.m128_f32[0] = vector_22.m128_f32[0] / vector_23.m128_f32[0];
                                            vector_24 = mm_and_ps(mm_cmplt_ss((Vec128)0LL, vector_23), vector_22);
                                            vector_25 = (Vec128)(uint32)int_16c594;
                                            vector_25.m128_f32[0] =
                                                AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_24.m128_f32[0])));
                                            vector_24.m128_f32[0] = mm_andnot_ps(mm_cmplt_ss(vector_24, vector_13), vector_25).m128_f32[0];
                                            vector_18.m128_f32[0] =
                                                (float)((float)(vector_18.m128_f32[0] -
                                                                (float)(vector_21.m128_f32[0] * vector_24.m128_f32[0])) *
                                                        (float)(vector_18.m128_f32[0] -
                                                                (float)(vector_21.m128_f32[0] * vector_24.m128_f32[0]))) +
                                                (float)((float)(vector_19.m128_f32[0] -
                                                                (float)(vector_24.m128_f32[0] * vector_20.m128_f32[0])) *
                                                        (float)(vector_19.m128_f32[0] -
                                                                (float)(vector_24.m128_f32[0] * vector_20.m128_f32[0])));
                                            value_15 = *(float *)&int_16c9c8 > vector_18.m128_f32[0];
                                            if (*(float *)&int_16c9c8 > vector_18.m128_f32[0])
                                                break;
                                            pointer_2 += 4;
                                        } while (value_16++ < value_11);
                                    }
                                }
                                text_1 = (char *)&windows_user_data_1bbe3c;
                                if (value_12) {
                                    amount_2 = (float)(vector_28.m128_f32[0] * *(float *)&windows_user_int_16c8b8) + vector_11.m128_f32[0];
                                    text_1 = (char *)&windows_user_data_1bbe48;
                                    if (*(float *)&windows_user_int_16c968 <= amount_2) {
                                        text_1 = (char *)&windows_user_data_1bbe48;
                                        if (amount_2 < *(float *)&windows_user_int_16c8bc) {
                                            text_1 = (char *)&windows_user_data_1bbe3c;
                                            if (*(float *)&windows_user_int_16c554 > amount_2)
                                                text_1 = (char *)&windows_user_data_1bbe54;
                                            if (amount_2 < *(float *)&windows_user_int_16c868)
                                                text_1 = (char *)&windows_user_data_1bbe3c;
                                        }
                                    }
                                }
                                for (j = 0; j != 3; ++j) {
                                    text_2 = text_1;
                                    if (value_15)
                                        text_2 = (char *)&windows_user_data_1bbe30;
                                    vector_31.m128_f32[j] = *(float *)&text_2[j * 4] + vector_31.m128_f32[j];
                                }
                                amount_1 = vector_31.m128_f32[3] + *(float *)&int_16c898;
                            } else {
                                vector_14 = vector_28;
                                vector_14.m128_f32[0] = vector_28.m128_f32[0] + *(float *)&int_16c684;
                                distance_to_outline_2 = AS(Vec128, measure_distance_to_outline((float *)pointer_1, AS(vec_f4, vector_14),
                                                                                               AS(vec_f4, (Vec128)LOW32(amount_6))))
                                                            .m128_f32[0];
                                vector_15 = (Vec128)(uint32)int_16c5ec;
                                vector_15.m128_f32[0] = (float)(*(float *)&int_16c5ec - distance_to_outline_2) / *(float *)&int_16c888;
                                vector_16 = (Vec128)(uint32)int_16c594;
                                vector_16.m128_f32[0] =
                                    AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_15.m128_f32[0])));
                                vector_17.m128_i32[0] = int_16c598;
                                amount_1 = amount_1 + (float)(mm_andnot_ps(mm_cmplt_ss(vector_15, vector_17), vector_16).m128_f32[0] *
                                                              *(float *)&windows_user_int_16c558);
                                vector_11 = vector_30;
                            }
                            vector_31.m128_f32[3] = amount_1;
                            ++value_14;
                        } while (value_14 != 4);
                        value_13 = value_24 + 1;
                    } while (value_24 != 3);
                    vector_26 = mm_add_ps(mm_mul_ps(vector_31, (Vec128)block_16bf50), (Vec128)block_16c150);
                    vector_8 = (Vec128)mm_cvttps_epi32(vector_26);
                    vector_27 = mm_or_si128(
                        mm_and_si128(mm_cvttps_epi32(mm_sub_ps(vector_26, (Vec128)block_16ba40)), mm_srai_epi32((Vec128)vector_8, 0x1Fu)),
                        (Vec128)vector_8);
                    *(uint32 *)(value_20 + 4 * value_19) = (mm_extract_epi32(vector_27, 3) << 24) | (mm_cvtsi128_si32(vector_27) << 16) |
                                                           (mm_extract_epi32(vector_27, 1) << 8) | mm_extract_epi32(vector_27, 2);
                    value_10 = value_19 + 1;
                    vector_8.m128_i32[0] = vector_29.m128_i32[0];
                } while (value_19 + 1 != value_21);
            }
            value_17 = value_22;
            ++value_26;
        } while (value_26 != value_22);
        arg_1 = value_23;
        value_9 = value_27;
    }
    *(uint32 *)arg_1 = value_9;
    AT(uint32, arg_1, 4) = value_17;
    mm_storel_ps((double *)(arg_1 + 8), mm_sub_ps((Vec128) * (uint64 *)((char *)pointer_1 + 12), vector_29));
    AT(uint64, arg_1, 16) = arg_2;
    return arg_1;
}

// Sets access denied and returns false.
int64 deny_access_window_stub(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Stub that reports success.
int64 return_true_user_stub(void) {
    return 1;
}

// Second stub that reports success.
int64 return_true_window_stub(void) {
    return 1;
}

// Stub that returns zero.
int64 return_zero_user_stub(void) {
    return 0;
}

// Second stub that returns zero.
int64 return_zero_window_stub(void) {
    return 0;
}

// Third stub that returns zero.
int64 return_zero_input_stub(void) {
    return 0;
}

// Probably: returns a table of exported functions.
char ***get_module_export_table(void) {
    return &windows_user_pointer_1f4460;
}

// Tells whether a point lies inside a rectangle.
int64 PtInRect(int64 arg_1, int64 arg_2, uint64 arg_3, uint32 *pointer_1) {
    int64 result;
    uint64 value_1;

    result = 0;
    if (*pointer_1 <= (int)arg_3 && pointer_1[2] > (int)arg_3) {
        value_1 = HIGH32(arg_3);
        if (pointer_1[1] <= (int)value_1)
            return pointer_1[3] > (int)value_1;
    }
    return result;
}

// Returns the single fixed monitor handle.
int64 MonitorFromPoint(void) {
    return 65537;
}

// Tells whether a rectangle has no area.
int64 is_rect_empty(uint32 *pointer_1) {
    return (pointer_1[2] <= *pointer_1) | (uint8)(pointer_1[3] <= pointer_1[1]);
}

// Sets the four sides of a rectangle.
int64 set_rect(uint32 *pointer_1, int arg_1, int arg_2, int arg_3, int arg_4) {
    *pointer_1 = arg_1;
    pointer_1[1] = arg_2;
    pointer_1[2] = arg_3;
    pointer_1[3] = arg_4;
    return 1;
}

// Copies a rectangle.
int64 copy_rect(uint128 *pointer_1, uint128 *pointer_2) {
    *pointer_1 = *pointer_2;
    return 1;
}

// Moves a rectangle.
int64 offset_rect(Vec128 *pointer_1, uint32 arg_1, int arg_2) {
    *pointer_1 = mm_add_epi32(mm_shuffle_epi32(mm_insert_epi32(mm_cvtsi32_si128(arg_1), arg_2, 1), 68), mm_loadu_si128(pointer_1));
    return 1;
}

// Grows a rectangle on all sides.
int64 inflate_rect(Vec128 *pointer_1, uint32 arg_1, int arg_2) {
    Vec128 inserted, vector_1;

    inserted = mm_insert_epi32(mm_cvtsi32_si128(arg_1), arg_2, 1);
    vector_1 = mm_loadu_si128(pointer_1);
    *pointer_1 = mm_blend_epi16(mm_add_epi32(mm_shuffle_epi32(inserted, 68), vector_1), mm_sub_epi32(vector_1, inserted), 15);
    return 1;
}

// Computes the overlap of two rectangles.
bool intersect_rect(Vec128 *pointer_1, int64 arg_1, int64 arg_2) {
    Vec128 vector_1, vector_2;
    bool value_1;

    vector_1 = mm_max_epi32(mm_loadl_epi64((const Vec128 *)arg_2), mm_loadl_epi64((const Vec128 *)arg_1));
    vector_2 = mm_min_epi32(mm_loadl_epi64((const Vec128 *)(arg_2 + 8)), mm_loadl_epi64((const Vec128 *)(arg_1 + 8)));
    value_1 = mm_movemask_pd((Vec128)mm_cvtepi32_epi64(mm_cmpgt_epi32(vector_2, vector_1))) == 3;
    if (!value_1) {
        vector_1 = AS(Vec128, 0);
        vector_2 = AS(Vec128, 0);
    }
    *pointer_1 = mm_unpacklo_epi64(vector_1, vector_2);
    return value_1;
}

// Computes the rectangle that covers two rectangles.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/windows_user.s.
int64 union_rect(__m64 *pointer_1, int32 *pointer_2, int32 *pointer_3) {
    int32 value_1, value_2, value_3, value_4, value_5, value_6, value_7;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4;

    value_1 = pointer_2[2];
    if (value_1 <= *pointer_2 || (value_2 = pointer_2[1], value_3 = pointer_2[3], value_3 <= value_2)) {
        pointer_2 = pointer_3;
    LABEL_15:
        *(uint128 *)&pointer_1->m64_u64 = *(uint128 *)pointer_2;
        si128 = mm_load_si128((const Vec128 *)&windows_user_block_16c3a0);
        vector_1 = mm_xor_si128(mm_cvtepi32_epi64((__m64)pointer_1->m64_u64), si128);
        vector_2 = mm_xor_si128(mm_cvtepi32_epi64(pointer_1[1]), si128);
        vector_3 = mm_cmpeq_epi32(vector_2, vector_1);
        vector_4 = mm_cmpgt_epi32(vector_2, vector_1);
        return mm_movemask_pd((Vec128)mm_or_si128(mm_and_si128(mm_shuffle_epi32(vector_4, 160), vector_3), vector_4)) == 3;
    }
    value_4 = pointer_3[2];
    value_5 = *pointer_3;
    if (value_4 <= *pointer_3)
        goto LABEL_15;
    value_6 = pointer_3[1];
    value_7 = pointer_3[3];
    if (value_7 <= value_6)
        goto LABEL_15;
    if (*pointer_2 < value_5)
        value_5 = *pointer_2;
    if (value_2 < value_6)
        value_6 = pointer_2[1];
    if (value_1 > value_4)
        value_4 = pointer_2[2];
    if (value_3 > value_7)
        value_7 = pointer_2[3];
    pointer_1->m64_i32[0] = value_5;
    pointer_1->m64_i32[1] = value_6;
    LOW32(pointer_1[1].m64_u64) = value_4;
    *((uint32 *)&pointer_1[1] + 1) = value_7;
    return 1;
}
#endif

// Returns the single fixed monitor handle.
int64 get_monitor_from_window(void) {
    return 65537;
}

// Fills the size and name of the single display. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 get_monitor_info(int64 arg_1, int *pointer_1) {
    int64 i;
    uint64 value_1;
    int value_2;
    uint64 buffer_1[4];

    if (arg_1 == 65537 && pointer_1 && (uint32)*pointer_1 > 0x27) {
        get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
        value_1 = ((uint64)(uint32)(int)*((float *)buffer_1 + 1) << 32) | (uint32)(int)*(float *)buffer_1;
        AT(uint64, pointer_1, 5) = 0;
        AT(uint64, pointer_1, 7) = value_1;
        AT(uint64, pointer_1, 1) = AT(uint64, pointer_1, 5);
        AT(uint64, pointer_1, 3) = AT(uint64, pointer_1, 7);
        pointer_1[9] = 1;
        value_2 = *pointer_1;
        for (i = 0; i != 13; ++i) {
            if (value_2 == 72) {
                *((uint8 *)pointer_1 + i + 40) = aDisplay1[i];
            } else if (value_2 == 104) {
                *((uint16 *)pointer_1 + i + 20) = aDisplay1[i];
            }
        }
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1461;
        return 0;
    }
}

// Calls the callback once for the single display.
int64 enum_display_monitors(int64 arg_1, int64 arg_2, int64 (*pointer_1)(uint64 *, float *, uint64, int64, uint64 *, int64), int64 arg_3) {
    uint64 value_1;
    uint64 buffer_1[2];
    float buffer_2[9];

    get_screen_size_floats((float *)buffer_1, buffer_2);
    value_1 = ((uint64)(uint32)(int)buffer_2[0] << 32) | (uint32)(int)*(float *)buffer_1;
    buffer_1[0] = 0;
    buffer_1[1] = value_1;
    if (pointer_1)
        return pointer_1(buffer_1, buffer_2, 0, 65537, buffer_1, arg_3);
    else
        return 0;
}

// Returns a fixed DPI awareness context.
int64 get_dpi_awareness_context(void) {
    return -4;
}

// Stores the given DPI awareness value.
int64 set_dpi_awareness(int64 arg_1, int arg_2) {
    windows_user_int_3e1aec = arg_2;
    return 1;
}

// Returns the stored DPI awareness value.
int64 get_dpi_awareness(int64 arg_1, uint32 *pointer_1) {
    if (!pointer_1)
        return 0;
    *pointer_1 = windows_user_int_3e1aec;
    return 1;
}

// Returns the table of window functions.
char ***get_window_export_table(void) {
    return &windows_user_pointer_1f9a30;
}

// Returns held and newly pressed bits of a button and clears the latter.
int64 take_mouse_button_state(int arg_1) {
    int value_1;
    int64 result;

    value_1 = (arg_1 != 1) + 1;
    result = (((value_1 & int_3e4370) != 0) << 15) | (uint32)((value_1 & int_3e4374) != 0);
    int_3e4374 &= ~value_1;
    return result;
}

// Probably: returns a button flag set while windows are drawn.
char is_pointer_button_held(void) {
    return byte_3e4378;
}

// Tells whether the active mod window is visible.
bool is_active_window_shown(void) {
    if ((int16 *)pointer_1f9a40 == &short_3e4380)
        return 0;
    if (*(_QWORD *)(pointer_1f9a40))
        return AT(uint8, pointer_1f9a40, 1LL) != 0;
    return 0;
}

// Checks for a mod window and whether it covers much of the screen.
int64 is_large_window_active(void) {
    int64 result;

    if ((int16 *)pointer_1f9a40 == &short_3e4380)
        return 0;
    LOW8(result) = covers_most_of_screen();
    return result;
}

// True when the window area is at least three quarters of the screen. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
bool covers_most_of_screen() {
    bool result;
    uint8 *pointer_1;
    uint64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    buffer_1[0] = pointer_1;
    if (!*pointer_1 || !pointer_1[1])
        return 0;
    get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
    result = 0;
    if ((int)*(float *)buffer_1 > 0 && (int)*((float *)buffer_1 + 1) > 0)
        return 4 * AT(int, pointer_1f9a40, 28LL) * (int64)AT(int, pointer_1f9a40, 32LL) >=
               (int64)(3 * (uint32)(int)*(float *)buffer_1 * (uint64)(uint32)(int)*((float *)buffer_1 + 1));
    return result;
}

// Registers a window class.
int64 PC_CALL RegisterClassW(int64 arg_1) {
    return register_window_class(*(char **)(arg_1 + 64), AT(uint64, arg_1, 8), AT(uint64, arg_1, 40));
}

// Registers an extended window class.
int64 PC_CALL RegisterClassExW(int64 arg_1) {
    return register_window_class(*(char **)(arg_1 + 64), AT(uint64, arg_1, 8), AT(uint64, arg_1, 40));
}

// Forwards to window creation.
int64 PC_CALL CreateWindowExW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_mod_window)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Forwards to window positioning.
int64 PC_CALL SetWindowPos(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())set_window_position)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Sets window opacity and updates it on screen.
int64 PC_CALL SetLayeredWindowAttributes(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;
    char value_1;
    uint8 value_2;
    int16 *window;

    value_1 = arg_4;
    value_2 = arg_3;
    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        if ((value_1 & 2) != 0) {
            *(float *)&amount_1 = (float)value_2 / *(float *)&int_16c898;
            *((uint32 *)window + 10) = LOW32(amount_1);
            update_window_on_screen(window, amount_1);
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    }
    return window != 0;
}

// Forwards to layered window painting.
int64 PC_CALL UpdateLayeredWindow(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())paint_layered_window)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Stores a class name and procedure and returns its atom.
int64 register_window_class(char *text_1, int64 arg_1, int64 arg_2) {
    int64 value_1, i, value_4;
    bool value_2;
    int16 value_3;
    char *text_2;
    char *text_3;
    char *text_4;

    if ((uint64)text_1 < 0x10000)
        goto LABEL_5;
    value_1 = 0;
    do
        value_2 = *(uint16 *)&text_1[2 * value_1++] == 0;
    while (!value_2);
    if ((int)value_1 - 1 > 63) {
    LABEL_5:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    text_2 = 0;
    for (i = 0; i != 3456; i += 144) {
        text_3 = (char *)&windows_user_data_3e4450 + i;
        value_3 = *(uint16 *)((char *)&windows_user_data_3e4450 + i);
        if (value_3 && equals_wide_ignoring_case((int16 *)((char *)&windows_user_data_3e4450 + i), (int16 *)text_1)) {
            *(uint32 *)(get_current_thread_block() + 7820) = 1410;
            return 0;
        }
        if (text_2)
            text_3 = text_2;
        if (!value_3)
            text_2 = text_3;
    }
    if (!text_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
    value_4 = 0;
    text_4 = text_1;
    do {
        value_4 += 0x100000000LL;
        value_2 = *(uint16 *)text_4 == 0;
        text_4 += 2;
    } while (!value_2);
    memcpy_import();
    *((uint64 *)text_2 + 16) = arg_1;
    *((uint64 *)text_2 + 17) = arg_2;
    return -29127 * (((uint32)text_2 - (uint32)&windows_user_data_3e4450) >> 4) - 0x4000;
}

// Probably: tells whether a window class is registered.
int64 GetClassInfoW(char *text_1, char *text_2, int64 arg_1) {
    int64 value_1;

    value_1 = 0;
    while ((uint64)text_1 < 0x10000 || !*(uint16 *)((char *)&windows_user_data_3e4450 + value_1) ||
           !equals_wide_ignoring_case((int16 *)((char *)&windows_user_data_3e4450 + value_1), (int16 *)text_1)) {
        value_1 += 144;
        if (value_1 == 3456) {
            *(uint32 *)(get_current_thread_block() + 7820) = 1407;
            return 0;
        }
    }
    memset();
    return 1;
}

// Answers default messages and applies the class cursor shape.
int64 handle_default_window_message(int64 arg_1, int arg_2) {
    int64 value_1, value_3;
    uint64 value_2;
    Vec128 vector_1, si128, vector_2, vector_3, vector_4;
    uint8 value_4;
    int value_5;
    char value_6, value_7;
    int16 *window;

    if (arg_2 != 32)
        return arg_2 == 129;
    window = find_window_by_handle((int16 *)arg_1);
    if (!window)
        return arg_2 == 129;
    value_1 = *((uint64 *)window + 1);
    if (!value_1)
        return arg_2 == 129;
    value_2 = AT(uint64, value_1, 136);
    if (!value_2)
        return arg_2 == 129;
    byte_3e6490 = 0;
    int_3e649c = 0;
    vector_1 = mm_shuffle_epi32((Vec128)value_2, 68);
    si128 = mm_load_si128((const Vec128 *)&block_16bd40);
    vector_2 = mm_load_si128((const Vec128 *)&block_16b670);
    value_3 = 0;
    vector_3 = mm_shuffle_epi32((Vec128)(uint64)&windows_user_data_3e6491, 68);
    vector_4 = mm_load_si128((const Vec128 *)&block_16c190);
    do {
        value_4 = mm_movemask_ps((Vec128)mm_packs_epi32(mm_cmpeq_epi64(mm_add_epi64(vector_3, vector_2), vector_1),
                                                        mm_cmpeq_epi64(mm_add_epi64(vector_3, si128), vector_1)));
        LOW8(value_5) = (uint8)(value_4 & 2) >> 1;
        value_6 = (uint8)(value_4 & 4) >> 2;
        value_7 = value_4 >> 3;
        if ((value_4 & 1) != 0 || (uint8)value_5 || value_6 || value_7) {
            value_5 = (uint8)value_5;
            if (value_6)
                value_5 = 2;
            if (value_7)
                value_5 = 3;
            int_3e649c = value_3 + value_5;
        }
        value_3 += 4;
        vector_2 = mm_add_epi64(vector_2, vector_4);
        si128 = mm_add_epi64(si128, vector_4);
    } while (value_3 != 8);
    return 1;
}

// Returns the window record of a handle, including the game window. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int16 *find_window_by_handle(int16 *pointer_1) {
    int64 value_2;
    int16 *value_1;
    uint64 buffer_1[4];

    value_1 = &short_3e4380;
    if (pointer_1 == &short_3e4380) {
        short_3e4380 = 257;
        get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
        mm_storel_ps(windows_user_long_3e439c,
                     (Vec128)mm_cvttps_epi32(mm_insert_ps((Vec128)LOW32(buffer_1[0]), (Vec128)HIGH32(buffer_1[0]), 16)));
    } else {
        value_1 = 0;
        value_2 = 0;
        while ((int16 *)((char *)&data_3e51d0 + value_2) != pointer_1 || !*(uint8 *)pointer_1) {
            value_2 += 200;
            if (value_2 == 4800)
                return value_1;
        }
        return pointer_1;
    }
    return value_1;
}

// Records the chosen cursor shape and returns the previous one.
char *SetCursor(uint64 arg_1) {
    char value_1, value_6, value_7;
    int64 value_2, value_3;
    Vec128 vector_1, si128, vector_2, vector_3, vector_4;
    uint8 value_4;
    int value_5;
    char *text_1;
    char *result;

    value_1 = byte_3e6490;
    value_2 = int_3e649c;
    byte_3e6490 = arg_1 == 0;
    int_3e649c = 0;
    vector_1 = mm_shuffle_epi32((Vec128)arg_1, 68);
    si128 = mm_load_si128((const Vec128 *)&block_16bd40);
    vector_2 = mm_load_si128((const Vec128 *)&block_16b670);
    value_3 = 0;
    vector_3 = mm_shuffle_epi32((Vec128)(uint64)&windows_user_data_3e6491, 68);
    vector_4 = mm_load_si128((const Vec128 *)&block_16c190);
    do {
        value_4 = mm_movemask_ps((Vec128)mm_packs_epi32(mm_cmpeq_epi64(mm_add_epi64(vector_3, vector_2), vector_1),
                                                        mm_cmpeq_epi64(mm_add_epi64(vector_3, si128), vector_1)));
        LOW8(value_5) = (uint8)(value_4 & 2) >> 1;
        value_6 = (uint8)(value_4 & 4) >> 2;
        value_7 = value_4 >> 3;
        if ((value_4 & 1) != 0 || (uint8)value_5 || value_6 || value_7) {
            value_5 = (uint8)value_5;
            if (value_6)
                value_5 = 2;
            if (value_7)
                value_5 = 3;
            int_3e649c = value_3 + value_5;
        }
        value_3 += 4;
        vector_2 = mm_add_epi64(vector_2, vector_4);
        si128 = mm_add_epi64(si128, vector_4);
    } while (value_3 != 8);
    text_1 = (char *)&windows_user_data_3e6491 + value_2;
    result = 0;
    if (!value_1)
        return text_1;
    return result;
}

// Creates a window record, logs its size and sends creation messages.
char *create_mod_window(int pointer_1, char (*pointer_2)(uint8 *), uint16 *pointer_3, uint32 arg_1, int arg_2, int arg_3, int arg_4,
                        uint32 arg_5, int64 arg_6, int64 arg_7, int64 arg_8, int64 arg_9) {
    int64 value_2, value_5, value_7, value_8;
    Vec128 inserted, vector_1;
    bool value_3;
    int value_6, value_14, value_15, value_16, value_17, value_19, value_21, value_22, value_23;
    int16 value_9;
    uint64 value_10, value_11;
    uint32 value_13, value_20;
    char (*value_1)(uint8 *);
    bool (*current_is_active_window_shown)(void);
    char *window_class;
    char *value_4;
    int64 (*value_12)(bool (*)(void), int64, int64, char *, uint64, uint64 *);
    uint64 buffer_1[4];
    uint16 *pointer_4;
    char (*value_18)(uint8 *);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_23 = arg_3;
    value_22 = arg_2;
    value_1 = pointer_2;
    current_is_active_window_shown = (bool (*)(void))pointer_2;
    window_class = find_window_class(pointer_2);
    if (!windows_user_byte_3e64a4) {
        windows_user_byte_3e64a4 = 1;
        pointer_2 = draw_mod_windows;
        forward_pair_to_13c10(is_any_window_visible, draw_mod_windows);
        current_is_active_window_shown = is_active_window_shown;
        ignore_one_argument(is_active_window_shown);
    }
    if (!window_class) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1407;
        return 0;
    }
    value_21 = pointer_1;
    value_20 = arg_1;
    inserted = mm_insert_epi32(mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(arg_5), arg_4, 1), value_23, 2), value_22, 3);
    value_3 = (arg_1 & 0x10000000) != 0;
    vector_1 = mm_and_si128(mm_cmpgt_epi32(inserted, (Vec128)block_16c1e0), inserted);
    value_4 = (char *)&data_3e51d0;
    value_5 = 0;
    while (*value_4) {
        value_5 += 200;
        value_4 += 200;
        if (value_5 == 4800) {
            value_4 = 0;
            write_log_line_cc1cc(aNoRoomForMoreW, pointer_2, value_2, 200, *(double *)inserted.m128i_i64, *(double *)vector_1.m128i_i64);
            *(uint32 *)(get_current_thread_block() + 7820) = 8;
            return value_4;
        }
    }
    value_6 = *(uint32 *)(get_current_thread_block() + 7816);
    value_7 = *((uint64 *)window_class + 16);
    *value_4 = 1;
    value_4[1] = value_3;
    *((uint64 *)value_4 + 1) = window_class;
    *((uint32 *)value_4 + 4) = value_6;
    AT(Vec128, value_4, 20) = mm_shuffle_epi32(vector_1, 27);
    AT(uint64, value_4, 36) = 0x3F800000FFFFFFFFLL;
    *((uint64 *)value_4 + 6) = 0;
    *((uint64 *)value_4 + 7) = value_7;
    value_8 = value_20;
    *((uint32 *)value_4 + 16) = value_20;
    *((uint32 *)value_4 + 17) = value_21;
    AT(uint128, value_4, 72) = 0;
    AT(uint128, value_4, 88) = 0;
    AT(uint128, value_4, 104) = 0;
    AT(uint128, value_4, 120) = 0;
    AT(uint128, value_4, 136) = 0;
    AT(uint128, value_4, 152) = 0;
    AT(uint128, value_4, 168) = 0;
    AT(uint128, value_4, 184) = 0;
    if ((uint64)pointer_3 >= 0x10000 && (value_9 = *pointer_3) != 0) {
        value_10 = 0;
        do {
            *(uint16 *)&value_4[2 * value_10 + 72] = value_9;
            value_11 = value_10 + 1;
            if (value_10 > 0x3D)
                break;
            value_9 = pointer_3[++value_10];
        } while (value_9);
    } else {
        value_11 = 0;
    }
    *(uint16 *)&value_4[2 * value_11 + 72] = 0;
    buffer_1[0] = arg_9;
    buffer_1[1] = arg_8;
    buffer_1[2] = arg_7;
    buffer_1[3] = arg_6;
    value_13 = arg_5;
    value_14 = arg_4;
    value_15 = value_23;
    value_16 = value_22;
    value_17 = value_8;
    pointer_4 = pointer_3;
    value_18 = value_1;
    value_19 = 0;
    value_12 = (int64 (*)(bool (*)(void), int64, int64, char *, uint64, uint64 *)) * ((uint64 *)window_class + 16);
    if (value_12 && (!value_12(current_is_active_window_shown, value_8, 129, value_4, 0, buffer_1) ||
                     (*((int64(**)(bool (*)(void), int64, int64, char *, uint64, uint64 *))window_class + 16))(
                         current_is_active_window_shown, value_8, 1, value_4, 0, buffer_1) == -1)) {
        DestroyWindow((int16 *)value_4);
        return 0;
    }
    if (windows_user_int_3e64a0 <= 11) {
        ++windows_user_int_3e64a0;
        write_log_line_cc1cc("window of %dx%d at %d,%d", *((uint32 *)value_4 + 7), *((uint32 *)value_4 + 8), *((uint32 *)value_4 + 5),
                             *((uint32 *)value_4 + 6));
    }
    return value_4;
}

// Finds a class by name or atom.
char *find_window_class(uint64 arg_1) {
    uint64 value_1;
    int64 value_2;
    char *text_1;

    value_1 = arg_1 - 49152;
    value_2 = 0;
    text_1 = (char *)&windows_user_data_3e4450;
    do {
        if (*(uint16 *)((char *)&windows_user_data_3e4450 + value_2)) {
            if (arg_1 > 0xFFFF) {
                if (equals_wide_ignoring_case((int16 *)((char *)&windows_user_data_3e4450 + value_2), (int16 *)arg_1))
                    return text_1;
            } else if (!value_1) {
                return (char *)&windows_user_data_3e4450 + value_2;
            }
        }
        text_1 = (char *)&windows_user_data_3e4450 + value_2 + 144;
        value_2 += 144;
        --value_1;
    } while (value_2 != 3456);
    return 0;
}

// Destroys a window and frees its texture and data.
int64 DestroyWindow(int16 *pointer_1) {
    int64 value_1, value_3, i, j;
    uint32 value_2;
    int16 *window;
    int16 *window_2;
    void (*value_4)(int64, int64, int64, int16 *, uint64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (pointer_1 != &short_3e4380) {
        window = find_window_by_handle(pointer_1);
        if (window) {
            window_2 = window;
            value_3 = *((uint32 *)window + 9);
            if ((int)value_3 >= 0)
                forward_to_blur_1126c0(value_3);
            *((uint32 *)window_2 + 9) = -1;
            *((uint8 *)window_2 + 1) = 0;
            if ((int16 *)pointer_1f9a40 == window_2)
                pointer_1f9a40 = &short_3e4380;
            if ((int16 *)long_3e64d8 == window_2)
                long_3e64d8 = 0;
            value_4 = (void (*)(int64, int64, int64, int16 *, uint64, uint64)) * ((uint64 *)window_2 + 7);
            if (value_4)
                value_4(value_3, value_1, 2, window_2, 0, 0);
            for (i = 0; i != 4608; i += 144) {
                if (*(int16 **)((char *)&windows_user_data_3e80f0 + i) == window_2)
                    memset();
            }
            for (j = 0; j != 7168; j += 56) {
                if (windows_user_data_3e64e0[j] && *(int16 **)&windows_user_data_3e64e0[j + 8] == window_2)
                    windows_user_data_3e64e0[j] = 0;
            }
            *(uint8 *)window_2 = 0;
            return 1;
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        }
    }
    return value_2;
}

// Adds a message to the queue, merging repeated mouse moves.
int64 queue_window_message(int64 arg_1, int64 window, int arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1;
    int value_2;
    uint32 value_3;

    for (result = 48; result != 7216; result += 56) {
        if (arg_2 == 512 && windows_user_data_3e64e0[result - 48] && *(uint32 *)&windows_user_data_3e64e0[result - 32] == 512 &&
            *(uint64 *)&windows_user_data_3e64e0[result - 40] == window) {
            *(uint64 *)&windows_user_data_3e64e0[result - 24] = arg_3;
            *(uint64 *)&windows_user_data_3e64e0[result - 16] = arg_4;
            *(uint32 *)&windows_user_data_3e64e0[result - 4] = int_3e64d0;
            *(uint32 *)&windows_user_data_3e64e0[result] = int_3e64d4;
            return result;
        }
    }
    value_1 = 0;
    while (windows_user_data_3e64e0[value_1]) {
        value_1 += 56;
        if (value_1 == 7168)
            return result;
    }
    result = get_mod_tick_count();
    value_2 = int_3e64d0;
    value_3 = int_3e64d4;
    windows_user_data_3e64e0[value_1] = 1;
    *(uint32 *)&windows_user_data_3e64e0[value_1 + 4] = arg_1;
    *(uint64 *)&windows_user_data_3e64e0[value_1 + 8] = window;
    *(uint32 *)&windows_user_data_3e64e0[value_1 + 16] = arg_2;
    *(uint32 *)&windows_user_data_3e64e0[value_1 + 20] = 0;
    *(uint64 *)&windows_user_data_3e64e0[value_1 + 24] = arg_3;
    *(uint64 *)&windows_user_data_3e64e0[value_1 + 32] = arg_4;
    *(uint32 *)&windows_user_data_3e64e0[value_1 + 40] = result;
    *(uint32 *)&windows_user_data_3e64e0[value_1 + 44] = value_2;
    *(uint64 *)&windows_user_data_3e64e0[value_1 + 48] = value_3;
    return result;
}

// Sets access denied and returns failure.
int64 refuse_window_action_access_denied(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Sets invalid handle and returns failure.
int64 refuse_window_action_bad_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Probably: returns zero.
int64 return_zero_window_stub_f707e(void) {
    return 0;
}

// Tells whether a handle is a window.
int64 IsWindow(int64 arg_1) {
    return find_window_by_handle((int16 *)arg_1) != 0;
}

// Returns the visible flag of a window.
int64 IsWindowVisible(int64 arg_1) {
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (window)
        return *((uint8 *)window + 1);
    else
        return 0;
}

// Probably: returns false.
int64 IsIconic(void) {
    return 0;
}

// Shows or hides a window and returns its old state. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 ShowWindow(int64 arg_1, int arg_2) {
    double amount_1;
    int64 value_1;
    int16 *window;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    window = find_window_by_handle((int16 *)arg_1);
    if (!window) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return window != 0;
    }
    if (window == &short_3e4380)
        return window != 0;
    LOW32(value_1) = *((uint8 *)window + 1);
    *((uint8 *)window + 1) = arg_2 != 0;
    if (!arg_2 && (int16 *)pointer_1f9a40 == window)
        pointer_1f9a40 = &short_3e4380;
    update_window_on_screen(window, amount_1);
    return (uint32)value_1;
}

// Changes position, size and visibility of a window.
int64 set_window_position(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6, double amount_1, double amount_2,
                          double amount_3) {
    char value_1, a5a;
    int64 value_2;
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (!window) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return window != 0;
    }
    if (window == short_3e4380)
        return window != 0;
    value_1 = a5a;
    if ((a5a & 2) == 0) {
        *((uint32 *)window + 5) = arg_3;
        *((uint32 *)window + 6) = arg_4;
    }
    if ((a5a & 1) == 0) {
        *((uint32 *)window + 7) = arg_5;
        *((uint32 *)window + 8) = arg_6;
    }
    if ((a5a & 0x40) != 0)
        *((uint8 *)window + 1) = 1;
    if (a5a < 0)
        *((uint8 *)window + 1) = 0;
    if ((a5a & 4) == 0 && (arg_2 == -1 || arg_2 == 0)) {
        value_2 = *((uint32 *)window + 9);
        if ((int)value_2 >= 0) {
            ignore_blur_argument(value_2);
            value_1 = a5a;
        }
    }
    if ((value_1 & 0x90) == 0) {
        if (*((uint8 *)window + 1))
            pointer_1f9a40 = window;
    }
    update_window_on_screen(window, amount_1);
    return 1;
}

// Returns the window size.
int64 GetClientRect(int64 arg_1, int64 arg_2) {
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        *(uint64 *)arg_2 = 0;
        AT(uint32, arg_2, 8) = *((uint32 *)window + 7);
        AT(uint32, arg_2, 12) = *((uint32 *)window + 8);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
}

// Returns the screen rectangle of a window.
int64 GetWindowRect(int64 arg_1, uint32 *pointer_1) {
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        *pointer_1 = *((uint32 *)window + 5);
        pointer_1[1] = *((uint32 *)window + 6);
        pointer_1[2] = *((uint32 *)window + 5) + *((uint32 *)window + 7);
        pointer_1[3] = *((uint32 *)window + 6) + *((uint32 *)window + 8);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
}

// Adds the window position to a point.
int64 ClientToScreen(int64 arg_1, uint32 *pointer_1) {
    int16 *window;
    int16 *window_2;

    window = find_window_by_handle((int16 *)arg_1);
    window_2 = window;
    if (window) {
        *pointer_1 += *((uint32 *)window + 5);
        pointer_1[1] += *((uint32 *)window + 6);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    }
    return window_2 != 0;
}

// Subtracts the window position from a point.
int64 ScreenToClient(int64 arg_1, uint32 *pointer_1) {
    int16 *window;
    int16 *window_2;

    window = find_window_by_handle((int16 *)arg_1);
    window_2 = window;
    if (window) {
        *pointer_1 -= *((uint32 *)window + 5);
        pointer_1[1] -= *((uint32 *)window + 6);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    }
    return window_2 != 0;
}

// Calls a callback for the game window and each mod window.
int64 EnumWindows(uint32 (*pointer_1)(uint32 *, int64, int64, int16 *), int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    uint32 buffer_1[11];

    (&short_3e4380)[0] = 257;
    get_screen_size_floats((float *)&value_2, (float *)buffer_1);
    mm_storel_ps(windows_user_long_3e439c, (Vec128)mm_cvttps_epi32(mm_insert_ps((Vec128)value_2, (Vec128)buffer_1[0], 16)));
    if (pointer_1(&value_2, buffer_1, arg_1, short_3e4380)) {
        value_1 = 0;
        while (!data_3e51d0[value_1] || pointer_1((uint32 *)data_3e51d0, value_1, arg_1, (int16 *)&data_3e51d0[value_1])) {
            value_1 += 200;
            if (value_1 == 4800)
                return 1;
        }
    }
    return 0;
}

// Copies the class name of a window.
int64 GetClassNameW(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result;
    uint32 value_1;
    int16 value_2;
    int16 *window;
    int16 *pointer_1;
    int16 *pointer_2;

    window = find_window_by_handle((int16 *)arg_1);
    if (!window) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    pointer_1 = (int16 *)*((uint64 *)window + 1);
    pointer_2 = aSgawindow;
    if (pointer_1)
        pointer_2 = pointer_1;
    if (arg_3 <= 0)
        return 0;
    result = 0;
    if (arg_3 != 1) {
        value_1 = arg_3 - 1;
        result = 0;
        while (1) {
            value_2 = pointer_2[result];
            if (!value_2)
                break;
            *(uint16 *)(arg_2 + 2 * result++) = value_2;
            if (value_1 == result) {
                result = value_1;
                break;
            }
        }
    }
    *(uint16 *)(arg_2 + 2LL * (uint32)result) = 0;
    return result;
}

// Returns the thread and process of a window.
int64 GetWindowThreadProcessId(int64 arg_1, uint32 *pointer_1) {
    int16 *window;
    uint32 *pointer_2;

    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        if (pointer_1)
            *pointer_1 = 1;
        if (window == &short_3e4380)
            pointer_2 = (uint32 *)(get_main_thread_block() + 7816);
        else
            pointer_2 = (uint32 *)(window + 8);
        return *pointer_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
}

// Returns the active mod window or the game window.
int16 *GetForegroundWindow(void) {
    if (find_window_by_handle(pointer_1f9a40))
        return (int16 *)pointer_1f9a40;
    else
        return &short_3e4380;
}

// Makes a visible window the active one.
int64 SetForegroundWindow(int64 arg_1) {
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        if (*((uint8 *)window + 1)) {
            pointer_1f9a40 = window;
            return 1;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    }
    return 0;
}

// Reads style and data values of a window.
int64 GetWindowLongW(const char *text_1, int64 arg_1) {
    int64 result;
    int16 *window;
    int16 *window_2;

    window = find_window_by_handle((int16 *)text_1);
    if (window) {
        window_2 = window;
        result = 0;
        if ((int)arg_1 > -17) {
            if ((uint32)arg_1 == -16) {
                if (window_2 == &short_3e4380)
                    return 2415919104LL;
                else
                    return *((uint32 *)window_2 + 16) & 0xEFFFFFFF | (*((uint8 *)window_2 + 1) << 28);
            } else if ((uint32)arg_1 == -4) {
                result = *((uint64 *)window_2 + 7);
                if (!result)
                    return find_builtin_windows_function(aDefwindowprocw);
            }
        } else if ((uint32)arg_1 == -21) {
            return *((uint64 *)window_2 + 6);
        } else if ((uint32)arg_1 == -20) {
            return *((uint32 *)window_2 + 17);
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    return result;
}

// Writes a window value and returns the old one.
int64 SetWindowLongPtrW(int64 arg_1, int arg_2, int64 arg_3) {
    int64 value_1;
    int16 *window;

    value_1 = GetWindowLongW((const char *)arg_1, *(int64 *)&arg_2);
    window = find_window_by_handle((int16 *)arg_1);
    if (arg_2 == -21 && window) {
        *((uint64 *)window + 6) = arg_3;
    } else if (arg_2 == -4 && window) {
        *((uint64 *)window + 7) = arg_3;
    } else if (arg_2 == -16 && window) {
        *((uint32 *)window + 16) = arg_3;
    } else if (arg_2 == -20 && window) {
        *((uint32 *)window + 17) = arg_3;
    }
    return value_1;
}

// Forwards to the window value reader.
int64 GetWindowLongPtrW(int64 arg_1, int64 arg_2) {
    return GetWindowLongW((const char *)arg_1, arg_2);
}

// Sets a window value but refuses the procedure slot.
int64 SetWindowLongW(int64 arg_1, int64 arg_2, int64 arg_3) {
    if ((uint32)arg_2 != -4)
        return SetWindowLongPtrW(arg_1, arg_2, (int)arg_3);
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns a class value such as procedure or cursor.
int64 GetClassLongPtrW(int64 arg_1, int arg_2) {
    int64 value_1, result, value_2;
    int16 *window;

    window = find_window_by_handle((int16 *)arg_1);
    if (!window) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    if (arg_2 != -24) {
        if (arg_2 == -12) {
            value_1 = *((uint64 *)window + 1);
            if (value_1)
                return AT(uint64, value_1, 136);
        }
        return 0;
    }
    value_2 = *((uint64 *)window + 1);
    if (!value_2)
        return find_builtin_windows_function(aDefwindowprocw);
    result = AT(uint64, value_2, 128);
    if (!result)
        return find_builtin_windows_function(aDefwindowprocw);
    return result;
}

// Copies the window title, the game title for the game window.
int64 GetWindowTextW(const char *text_1, int64 arg_1, uint32 arg_2) {
    int64 result;
    bool value_1;
    uint32 value_2;
    int16 value_3;
    int16 *window;
    int16 *window_2;
    int16 *pointer_1;
    int16 *pointer_2;

    window = find_window_by_handle((int16 *)text_1);
    if (window) {
        window_2 = window;
        result = 0;
        if (arg_1 && (int)arg_2 > 0) {
            pointer_1 = window_2 + 36;
            value_1 = window_2 == &short_3e4380;
            pointer_2 = aGrandTheftAuto;
            if (!value_1)
                pointer_2 = pointer_1;
            result = 0;
            if (arg_2 >= 2) {
                value_2 = arg_2 - 1;
                result = 0;
                while (1) {
                    value_3 = pointer_2[result];
                    if (!value_3)
                        break;
                    *(uint16 *)(arg_1 + 2 * result++) = value_3;
                    if (value_2 == result) {
                        result = value_2;
                        break;
                    }
                }
            }
            *(uint16 *)(arg_1 + 2LL * (uint32)result) = 0;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    return result;
}

// Returns the title length.
int64 GetWindowTextLengthW(int64 arg_1, int64 arg_2) {
    int64 result;
    int16 *window;
    int16 *pointer_1;

    window = find_window_by_handle((int16 *)arg_1);
    if (window) {
        pointer_1 = aGrandTheftAuto;
        if (window != &short_3e4380)
            pointer_1 = window + 36;
        LOW32(result) = -1;
        do
            result = (uint32)(result + 1);
        while (*pointer_1++ != 0);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    return result;
}

// Stores a new title for a mod window.
int64 SetWindowTextW(const char *text_1, int16 *pointer_1) {
    int16 value_1;
    uint64 value_2, value_3;
    int16 *window;

    window = find_window_by_handle((int16 *)text_1);
    if (window) {
        if (window != &short_3e4380) {
            if ((uint64)pointer_1 >= 0x10000 && (value_1 = *pointer_1) != 0) {
                value_2 = 0;
                do {
                    window[value_2 + 36] = value_1;
                    value_3 = value_2 + 1;
                    if (value_2 > 0x3D)
                        break;
                    value_1 = pointer_1[++value_2];
                } while (value_1);
            } else {
                value_3 = 0;
            }
            window[value_3 + 36] = 0;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    }
    return window != 0;
}

// Finds a window by class and title, including the game window.
int16 *FindWindowW(uint64 arg_1, int64 arg_2) {
    char value_1;
    bool value_2, equals_wide_ignoring_case_2, equals_wide_ignoring_case_3, equals_wide_ignoring_case_4, equals_wide_ignoring_case_5;
    int64 value_4, savedregs;
    uint32 value_5, value_6;
    int16 *value_3;
    char *window_class;
    int16 *pointer_1;
    int16 *pointer_2;
    int16 *pointer_3;
    char *window_class_2;
    int16 *pointer_4;
    int16 *pointer_5;
    int16 *pointer_6;

    savedregs = (int64)&savedregs;
    pointer_5 = (int16 *)arg_2;
    pointer_6 = (int16 *)arg_1;
    short_3e4380 = 257;
    get_screen_size_floats((float *)&value_5, (float *)&value_6);
    pointer_1 = pointer_6;
    mm_storel_ps(windows_user_long_3e439c, (Vec128)mm_cvttps_epi32(mm_insert_ps((Vec128)value_5, (Vec128)value_6, 16)));
    if (!pointer_6 || (uint64)pointer_6 >= 0x10000) {
        if (!pointer_6)
            goto LABEL_31;
        goto LABEL_27;
    }
    window_class_2 = find_window_class(pointer_6);
    pointer_1 = pointer_6;
    if (!window_class_2) {
    LABEL_27:
        if ((uint64)pointer_1 < 0x10000)
            goto LABEL_2;
        pointer_4 = aSgawindow;
        if (windows_user_long_3e4388)
            pointer_4 = (int16 *)windows_user_long_3e4388;
        equals_wide_ignoring_case_4 = equals_wide_ignoring_case(pointer_4, pointer_1);
        pointer_1 = pointer_6;
        if (!equals_wide_ignoring_case_4)
            goto LABEL_2;
        goto LABEL_31;
    }
    if ((char *)windows_user_long_3e4388 != window_class_2) {
    LABEL_2:
        value_1 = 1;
        value_2 = pointer_1 != 0 && (uint64)pointer_1 < 0x10000;
        value_3 = (int16 *)&data_3e51d0;
        value_4 = 4800;
        while (1) {
            if ((value_1 & 1) == 0 || !*(uint8 *)value_3)
                goto LABEL_18;
            if (value_2) {
                window_class = find_window_class(pointer_1);
                pointer_1 = pointer_6;
                if (window_class) {
                    if (*((char **)value_3 + 1) == window_class)
                        goto LABEL_14;
                    goto LABEL_18;
                }
            } else if (!pointer_1) {
                goto LABEL_14;
            }
            if ((uint64)pointer_1 >= 0x10000) {
                pointer_2 = (int16 *)*((uint64 *)value_3 + 1);
                if (!pointer_2)
                    pointer_2 = aSgawindow;
                equals_wide_ignoring_case_2 = equals_wide_ignoring_case(pointer_2, pointer_1);
                pointer_1 = pointer_6;
                if (equals_wide_ignoring_case_2) {
                LABEL_14:
                    if (!pointer_5)
                        return value_3;
                    pointer_3 = value_3 + 36;
                    if (value_3 == &short_3e4380)
                        pointer_3 = aGrandTheftAuto;
                    equals_wide_ignoring_case_3 = equals_wide_ignoring_case(pointer_3, pointer_5);
                    pointer_1 = pointer_6;
                    if (equals_wide_ignoring_case_3)
                        return value_3;
                }
            }
        LABEL_18:
            value_1 |= value_3 == 0;
            value_3 += 100;
            value_4 -= 200;
            if (!value_4) {
                *(uint32 *)(get_current_thread_block() + 7820) = 0;
                return 0;
            }
        }
    }
LABEL_31:
    value_3 = &short_3e4380;
    if (pointer_5) {
        equals_wide_ignoring_case_5 = equals_wide_ignoring_case(aGrandTheftAuto, pointer_5);
        pointer_1 = pointer_6;
        if (!equals_wide_ignoring_case_5)
            goto LABEL_2;
    }
    return value_3;
}

// Fills the active and focus window.
int64 GetGUIThreadInfo(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int16 *pointer_1;

    if (arg_2 && *(uint32 *)arg_2 == 72) {
        if (find_window_by_handle(pointer_1f9a40))
            pointer_1 = (int16 *)pointer_1f9a40;
        else
            pointer_1 = &short_3e4380;
        value_1 = long_3e64d8;
        *(uint64 *)arg_2 = 72;
        AT(uint64, arg_2, 8) = pointer_1;
        AT(uint64, arg_2, 16) = pointer_1;
        AT(uint64, arg_2, 24) = value_1;
        AT(uint128, arg_2, 32) = 0;
        AT(uint128, arg_2, 48) = 0;
        AT(uint64, arg_2, 64) = 0;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Converts points between two windows.
int64 MapWindowPoints(int16 *pointer_1, int16 *pointer_2, int64 arg_1, uint32 arg_2) {
    int value_1, value_2, value_3, value_4, value_5;
    uint32 value_6;
    Vec128 inserted;
    int64 value_7;
    int16 *window;
    int16 *window_2;

    if (pointer_1)
        window = find_window_by_handle(pointer_1);
    else
        window = 0;
    value_1 = 0;
    if (pointer_2)
        window_2 = find_window_by_handle(pointer_2);
    else
        window_2 = 0;
    if (window)
        value_1 = *((uint32 *)window + 5);
    value_2 = 0;
    value_3 = 0;
    if (window_2)
        value_3 = *((uint32 *)window_2 + 5);
    if (window)
        value_2 = *((uint32 *)window + 6);
    if (window_2)
        value_4 = *((uint32 *)window_2 + 6);
    else
        value_4 = 0;
    value_5 = value_2 - value_4;
    value_6 = value_1 - value_3;
    if (arg_2) {
        inserted = mm_insert_epi32(mm_cvtsi32_si128(value_6), value_5, 1);
        value_7 = 0;
        do {
            *(uint64 *)(arg_1 + 4LL * ((uint32)value_7 & 0xFFFFFFFE)) =
                mm_add_epi32(mm_loadl_epi64((const Vec128 *)(arg_1 + 4LL * ((uint32)value_7 & 0xFFFFFFFE))), inserted).m128i_u64[0];
            value_7 += 2;
        } while (2LL * arg_2 != value_7);
    }
    return (uint16)value_6 | (uint32)(value_5 << 16);
}

extern _UNKNOWN inside_f7bf5;

// Returns a message number for a name. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 RegisterWindowMessageW(uint16 *pointer_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!pointer_1 || !*pointer_1)
        continue_at(inside_f7bf5);
    return hash_message_name(pointer_1, value_2, value_1, *pointer_1);
}

// Hashes a name without case into the registered message range.
int64 hash_message_name(int64 arg_1, int64 arg_2, int64 arg_3, int16 arg_4) {
    int16 value_1, value_2;
    int16 *pointer_1;

    pointer_1 = (int16 *)(arg_1 + 2);
    value_1 = -25147;
    do {
        value_2 = arg_4 + 32;
        if ((uint16)(arg_4 - 65) >= 0x1Au)
            value_2 = arg_4;
        value_1 = 403 * (value_1 ^ value_2);
        arg_4 = *pointer_1++;
    } while (arg_4);
    return (uint16)value_1 | 0xC000u;
}

// Probably: true for any existing window.
int64 IsWindowEnabled(int64 arg_1) {
    return find_window_by_handle((int16 *)arg_1) != 0;
}

// Returns the window itself if it exists.
int64 GetAncestor(int64 arg_1) {
    int64 result;

    result = (int64)find_window_by_handle((int16 *)arg_1);
    if (result)
        return arg_1;
    return result;
}

// Returns the stored time of the last message.
int64 GetMessageTime(void) {
    return (uint32)windows_user_int_3e92f0;
}

// Calls a window procedure if one is given.
int64 CallWindowProcW(int64 arg_1) {
    if (arg_1)
        return ((int64 (*)())invoke_window_procedure)();
    else
        return 0;
}

// Calls the given procedure with the message arguments.
int64 invoke_window_procedure(int64 (*pointer_1)(uint64, int64, int64, int64, int64, int64), int64 arg_1, int64 arg_2, int64 arg_3,
                              int64 arg_4) {
    return pointer_1(pointer_1, arg_1, arg_2, arg_1, arg_3, arg_4);
}

// Returns a named property of a window.
int64 GetPropW(int64 arg_1, int64 arg_2) {
    int16 *window;
    uint64 *window_property;

    window = find_window_by_handle((int16 *)arg_1);
    if (!window)
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    window_property = find_window_property(window, arg_2);
    if (window_property)
        return window_property[17];
    else
        return 0;
}

// Searches the property list by window and name.
uint64 *find_window_property(int64 window, uint64 arg_1) {
    int64 value_2;
    int16 *value_1;

    value_1 = 0;
    if (window && arg_1 >= 0x10000) {
        value_1 = (int16 *)&windows_user_data_3e80f0;
        value_2 = 4608;
        while (*(uint64 *)value_1 != window || !equals_wide_ignoring_case(value_1 + 4, (int16 *)arg_1)) {
            value_1 += 72;
            value_2 -= 144;
            if (!value_2)
                return 0;
        }
    }
    return value_1;
}

// Stores a named property for a window.
int64 SetPropW(int16 *pointer_1, int16 *pointer_2, int64 arg_1) {
    int64 i, value_1, value_3, value_4;
    bool value_2;
    int16 *window;
    int16 *window_2;
    char *text_1;

    window = find_window_by_handle(pointer_1);
    if (!window) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    if ((uint64)pointer_2 < 0x10000)
        goto LABEL_10;
    window_2 = window;
    for (i = 0; i != 4608; i += 144) {
        if (*(int16 **)((char *)&windows_user_data_3e80f0 + i) == window_2 &&
            equals_wide_ignoring_case((int16 *)((char *)&windows_user_data_3e80f0 + i + 8), pointer_2)) {
            *(uint64 *)((char *)&windows_user_data_3e80f0 + i + 136) = arg_1;
            return 1;
        }
    }
    value_1 = 0;
    do
        value_2 = pointer_2[value_1++] == 0;
    while (!value_2);
    if ((int)value_1 - 1 <= 63) {
        value_3 = 0;
        while (*(uint64 *)((char *)&windows_user_data_3e80f0 + value_3)) {
            value_3 += 144;
            if (value_3 == 4608) {
                *(uint32 *)(get_current_thread_block() + 7820) = 8;
                return 0;
            }
        }
        value_4 = 0;
        do {
            value_4 += 0x100000000LL;
            value_2 = *pointer_2++ == 0;
        } while (!value_2);
        text_1 = (char *)&windows_user_data_3e80f0 + value_3 + 8;
        memcpy_import();
        *((uint64 *)text_1 - 1) = window_2;
        *((uint64 *)text_1 + 16) = arg_1;
        return 1;
    }
LABEL_10:
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns and removes a named window property.
int64 RemovePropW(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int16 *window;
    uint64 *window_property;

    window = find_window_by_handle((int16 *)arg_1);
    if (!window)
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
    window_property = find_window_property(window, arg_2);
    if (!window_property)
        return 0;
    value_1 = window_property[17];
    memset();
    return value_1;
}

// Queues a message for a window or this thread.
int64 PostMessageW(int16 *window, uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, current_thread_block;
    int16 *window_2;
    int16 *window_3;

    LOW32(value_1) = 1;
    if (window != &short_3e4380) {
        if (window) {
            window_2 = find_window_by_handle(window);
            window_3 = window_2;
            if (window_2)
                queue_window_message(*((uint32 *)window_2 + 4), window, arg_1, arg_2, arg_3);
            else
                *(uint32 *)(get_current_thread_block() + 7820) = 1400;
            return window_3 != 0;
        } else {
            current_thread_block = get_current_thread_block();
            queue_window_message(AT(uint32, current_thread_block, 7816), 0, arg_1, arg_2, arg_3);
        }
    }
    return (uint32)value_1;
}

// Queues a message for a thread.
int64 PostThreadMessageW(int64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    queue_window_message(arg_1, 0, arg_2, arg_3, arg_4);
    return 1;
}

// Queues a quit message for this thread.
int64 PostQuitMessage(int64 arg_1) {
    int64 current_thread_block;

    current_thread_block = get_current_thread_block();
    return queue_window_message(AT(uint32, current_thread_block, 7816), 0, 18, (int)arg_1, 0);
}

// Calls the window procedure directly.
int64 SendMessageW(int16 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int16 *window;
    int64 (*value_1)(int16 *, int64, uint64, int16 *, int64, int64);

    if (pointer_1 != &short_3e4380) {
        window = find_window_by_handle(pointer_1);
        if (window) {
            value_1 = (int64 (*)(int16 *, int64, uint64, int16 *, int64, int64)) * ((uint64 *)window + 7);
            if (value_1)
                return value_1(pointer_1, arg_1, (uint32)arg_1, pointer_1, arg_2, arg_3);
        } else {
            *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        }
    }
    return 0;
}

// Finds the next matching queued message and may remove it.
int64 take_queued_window_message(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4, char arg_5) {
    int value_1;
    int64 value_2, result;
    uint32 value_3;
    int128 wide_1, wide_2;

    throttle_busy_polling_thread();
    value_1 = *(uint32 *)(get_current_thread_block() + 7816);
    value_2 = 0;
    while (1) {
        if (windows_user_data_3e64e0[value_2] && *(uint32 *)&windows_user_data_3e64e0[value_2 + 4] == value_1 &&
            (!arg_2 || *(uint64 *)&windows_user_data_3e64e0[value_2 + 8] == arg_2)) {
            if (!(arg_3 | arg_4))
                break;
            value_3 = *(uint32 *)&windows_user_data_3e64e0[value_2 + 16];
            if (value_3 >= arg_3 && value_3 <= arg_4)
                break;
        }
        value_2 += 56;
        if (value_2 == 7168)
            return 0;
    }
    wide_1 = *(uint128 *)&windows_user_data_3e64e0[value_2 + 8];
    wide_2 = *(uint128 *)&windows_user_data_3e64e0[value_2 + 24];
    AT(uint128, arg_1, 32) = *(uint128 *)&windows_user_data_3e64e0[value_2 + 40];
    AT(uint128, arg_1, 16) = wide_2;
    *(uint128 *)arg_1 = wide_1;
    result = 1;
    if ((arg_5 & 1) != 0) {
        windows_user_data_3e64e0[value_2] = 0;
        windows_user_int_3e92f0 = *(uint32 *)&windows_user_data_3e64e0[value_2 + 40];
    }
    return result;
}

// Waits for a message and reports whether it is not quit.
int64 GetMessageW(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    while (!(uint32)take_queued_window_message(arg_1, arg_2, arg_3, arg_4, 1)) {
        if (!(uint8)give_mods_frame_turn(0))
            return 0xFFFFFFFFLL;
    }
    return AT(uint32, arg_1, 8) != 18;
}

// Stub that does nothing and returns zero, placed before the message dispatch function.
int64 translate_window_message(void) {
    return 0;
}

// Delivers a message structure to its window procedure, adding a set-cursor message after mouse moves.
int64 dispatch_window_message(int64 *pointer_1) {
    int64 value_1;
    int16 *pointer_2;

    pointer_2 = (int16 *)*pointer_1;
    if (!pointer_2)
        return 0;
    value_1 = *((uint32 *)pointer_1 + 2);
    if ((uint32)value_1 == 512) {
        SendMessageW(pointer_2, 32, pointer_2, 33554433);
        pointer_2 = (int16 *)*pointer_1;
        value_1 = *((uint32 *)pointer_1 + 2);
    }
    return SendMessageW(pointer_2, value_1, pointer_1[2], pointer_1[3]);
}

// Waits without time limit until a message is queued for the calling thread.
int64 wait_for_window_message(void) {
    return (uint8)wait_until_condition_true(has_queued_thread_message, 0, 0xFFFFFFFFLL);
}

// Tells whether the table of queued messages holds one for the current thread.
char has_queued_thread_message(int64 arg_1) {
    int64 value_1;
    int value_2;

    value_1 = 4;
    while (1) {
        if (windows_user_data_3e64e0[value_1 - 4]) {
            value_2 = *(uint32 *)&windows_user_data_3e64e0[value_1];
            if (value_2 == *(uint32 *)(get_current_thread_block() + 7816))
                break;
        }
        value_1 += 56;
        if (value_1 == 7172)
            return 0;
    }
    return 1;
}

// Waits for handles or a queued message, returning 258 on timeout.
int64 MsgWaitForMultipleObjects(char *text_1, int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1, value_5;
    uint32 value_2, value_3, value_4;
    int value_6, mod_tick_count;

    value_1 = arg_1;
    value_2 = (uint32)text_1;
    if (!windows_user_byte_3e9300) {
        text_1 = aWaitformultipl;
        windows_user_long_3e92f8 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aWaitformultipl);
        windows_user_byte_3e9300 = 1;
    }
    if (value_2) {
        mod_tick_count = get_mod_tick_count();
    LABEL_5:
        value_3 = windows_user_long_3e92f8(text_1, arg_1, value_1, value_2, arg_2, 0);
        if (value_3 == 258) {
            value_4 = arg_2;
            value_5 = 4;
            while (1) {
                if (windows_user_data_3e64e0[value_5 - 4]) {
                    value_6 = *(uint32 *)&windows_user_data_3e64e0[value_5];
                    if (value_6 == *(uint32 *)(get_current_thread_block() + 7816))
                        break;
                }
                value_5 += 56;
                if (value_5 == 7172) {
                    if (arg_3 != -1 && (uint32)get_mod_tick_count() - mod_tick_count >= arg_3)
                        return 258;
                    text_1 = 0;
                    arg_2 = value_4;
                    value_1 = arg_1;
                    if (!(uint8)give_mods_frame_turn(0))
                        return 258;
                    goto LABEL_5;
                }
            }
        } else {
            return value_3;
        }
    } else {
        value_2 = 258;
        if ((uint8)block_thread_until_ready(has_queued_thread_message, 0, arg_3))
            return 0;
    }
    return value_2;
}

// Returns screen width, height or other metrics by index from the current screen size. Careful: this C does not
// know where the original gets rax from; the ELF uses the exact code.
int64 GetSystemMetrics(int arg_1) {
    int64 value_1, value_2;
    uint64 buffer_1[4];

    get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
    if (arg_1 > 77) {
        switch (arg_1) {
        case 'P':
            return 1;
        case 'O':
            return (uint32)(int)*((float *)buffer_1 + 1);
        case 'N':
            return (uint32)(int)*(float *)buffer_1;
        }
        return 0;
    }
    if ((uint32)arg_1 > 0x3E)
        return 0;
    value_1 = 0x2000000000010001LL;
    if (_bittest64(&value_1, (uint32)arg_1))
        return (uint32)(int)*(float *)buffer_1;
    value_2 = 0x4000000000020002LL;
    if (!_bittest64(&value_2, (uint32)arg_1))
        return 0;
    return (uint32)(int)*((float *)buffer_1 + 1);
}

// Copies the stored mouse cursor position to the caller.
int64 GetCursorPos(uint32 *pointer_1) {
    throttle_busy_polling_thread();
    *pointer_1 = int_3e64d0;
    pointer_1[1] = int_3e64d4;
    return 1;
}

// Stores a new cursor position and marks that it was set.
int64 SetCursorPos(int arg_1, int arg_2) {
    int_3e64d0 = arg_1;
    *(float *)&long_3e64a8 = (float)arg_1;
    int_3e64d4 = arg_2;
    *((float *)&long_3e64a8 + 1) = (float)arg_2;
    byte_3e64a6 = 1;
    return 1;
}

// Stores or clears the rectangle the cursor is confined to.
int64 ClipCursor(int128 *pointer_1) {
    byte_3e64b0 = pointer_1 != 0;
    if (pointer_1)
        block_3e64c0 = *pointer_1;
    return 1;
}

// Returns the clip rectangle, or the whole screen when none is set. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 GetClipCursor(uint128 *pointer_1) {
    uint64 buffer_1[4];

    if (!byte_3e64b0) {
        *(uint64 *)&block_3e64c0 = 0;
        get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
        mm_storel_ps((double *)&block_3e64c0 + 1,
                     (Vec128)mm_cvttps_epi32(mm_insert_ps((Vec128)LOW32(buffer_1[0]), (Vec128)HIGH32(buffer_1[0]), 16)));
    }
    *pointer_1 = block_3e64c0;
    return 1;
}

extern _UNKNOWN inside_f8695;

// Accepts only a built-in cursor id and returns its handle. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 LoadCursorW(int64 arg_1, uint64 arg_2, int64 arg_3) {
    if (arg_1 || arg_2 > 0xFFFF)
        continue_at(inside_f8695);
    return (int64)get_stock_cursor_handle(0, arg_2);
}

// Returns a fake cursor handle computed from the cursor id.
char *get_stock_cursor_handle(int64 arg_1, int64 arg_2) {
    return (char *)&windows_user_data_3e6491 + (int)map_cursor_id_to_shape(arg_2);
}

// Raises or lowers the cursor display counter and returns it.
int64 ShowCursor(int arg_1) {
    int64 result;

    result = int_3e80e0 + (arg_1 == 0 ? -1 : 1);
    int_3e80e0 += arg_1 == 0 ? -1 : 1;
    return result;
}

// Stores the window that captures the mouse and returns the previous one.
int64 SetCapture(int64 arg_1) {
    int64 result;

    result = long_3e64d8;
    long_3e64d8 = arg_1;
    return result;
}

// Returns the window that captures the mouse.
int64 GetCapture(void) {
    return long_3e64d8;
}

// Clears the mouse capture window.
int64 ReleaseCapture(void) {
    long_3e64d8 = 0;
    return 1;
}

// Returns a fixed screen resolution of 96 dots per inch.
int64 GetDpiForSystem(void) {
    return 96;
}

// Returns a fixed window resolution of 96 dots per inch.
int64 GetDpiForWindow(void) {
    return 96;
}

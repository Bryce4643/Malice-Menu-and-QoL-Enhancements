// ============================================================================
//  Windows Kernel
//  What mods expect of kernel32: the system, modules, time, errors.
//
//  In this file:
//    Windows Kernel                               260
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Kernel
// ============================================================================

// Resolves a requested library to the built-in core or a mod file and loads it.
int64 load_library_by_name(int64 arg_1) {
    int64 result;
    const char *buffer_1[5];

    if (is_same_dll_name(aViseCoreDll, (char *)arg_1))
        return ensure_vise_core_ready();
    result = (int64)find_mod_file_by_name((int64 *)buffer_1, arg_1);
    if (buffer_1[0])
        return load_mod_library(buffer_1);
    return result;
}

// Probably: forwards zero to a routine.
int64 forward_reset_call(void) {
    return give_mods_frame_turn(0);
}

// Returns a table of Windows functions.
char ***get_time_export_table(void) {
    return &windows_kernel_pointer_1edbe0;
}

// Returns the start time and the time run so far.
int64 get_process_times(int64 arg_1, int64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, uint64 *pointer_4) {
    int64 default_file_time;

    if (windows_kernel_byte_3bf5e8 == 1) {
        default_file_time = windows_kernel_long_3bf5e0;
    } else {
        default_file_time = get_default_file_time();
        windows_kernel_long_3bf5e0 = default_file_time;
        windows_kernel_byte_3bf5e8 = 1;
    }
    *pointer_1 = default_file_time;
    *pointer_2 = 0;
    *pointer_3 = 0;
    *pointer_4 = get_default_file_time() - windows_kernel_long_3bf5e0;
    return 1;
}

// Returns C:\Windows\System32.
int64 get_system_directory_ansi(int64 arg_1, uint32 arg_2) {
    int64 result;

    result = 20;
    if (arg_2 >= 0x14) {
        *(uint128 *)arg_1 = windows_kernel_block_1a0680;
        AT(uint32, arg_1, 16) = (uint32)0x32336DLL;
        return 19;
    }
    return result;
}

// Returns one.
int64 return_true_winapi(void) {
    return 1;
}

// Clears the last error and returns true.
int64 succeed_and_clear_error(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return 1;
}

// Sets error 5 and returns false.
int64 fail_access_denied(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Sets error 6 and returns false.
int64 fail_invalid_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Sets error 18 and returns false.
int64 fail_no_more_files(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 18;
    return 0;
}

// Sets error 50 and returns false.
int64 fail_not_supported(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Returns zero.
int64 return_false_winapi(void) {
    return 0;
}

// Returns the table of ANSI Windows functions.
char ***get_ansi_export_table(void) {
    return &windows_kernel_pointer_1ede10;
}

// Turns a listed ANSI function name into its W name.
bool make_wide_function_name(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int strcmp_2;

    value_1 = 0;
    while (1) {
        strcmp_2 = strcmp();
        if (!strcmp_2)
            break;
        value_1 += 8;
        if (value_1 == 208)
            return strcmp_2 == 0;
    }
    copy_string_bounded_import();
    *(uint8 *)(arg_2 + strlen() - 1) = 87;
    return strcmp_2 == 0;
}

// Calls GetModuleFileNameW and returns the path as UTF-8.
int64 get_module_file_name_ansi(char *text_1, int64 arg_1, uint32 arg_2) {
    uint32 narrow;
    int value_1, value_2;
    bool value_3;
    char *text_2;
    uint8 buffer_1[527];

    text_2 = text_1;
    if (!windows_kernel_byte_3bf848) {
        text_1 = aGetmodulefilen;
        windows_kernel_long_3bf840 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetmodulefilen);
        windows_kernel_byte_3bf848 = 1;
    }
    narrow = 0;
    if (arg_2) {
        value_1 = windows_kernel_long_3bf840(text_1, arg_1, buffer_1, text_2, 260);
        if (value_1) {
            narrow = narrow_into_limited_buffer(buffer_1, value_1, arg_1, arg_2, &value_3);
            value_2 = 122;
            if (value_3)
                value_2 = 0;
            else
                narrow = arg_2;
            *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        }
    }
    return narrow;
}

// Returns GetWindowsDirectoryW's result as UTF-8.
int64 get_windows_directory_ansi(char *text_1, int64 arg_1) {
    uint32 value_2, value_3;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint8 *);
    uint8 buffer_1[544];

    text_2 = text_1;
    if (windows_kernel_byte_3bf888 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint8 *))windows_kernel_long_3bf880;
    } else {
        text_1 = aGetwindowsdire;
        value_1 = (int64 (*)(char *, int64, int64, uint8 *))find_builtin_windows_function(aGetwindowsdire);
        windows_kernel_long_3bf880 = (int64)value_1;
        windows_kernel_byte_3bf888 = 1;
    }
    value_2 = value_1(text_1, arg_1, 260, buffer_1);
    value_3 = 0;
    if (value_2 - 260 >= 0xFFFFFEFD)
        return (uint32)copy_wide_result_ansi(buffer_1, value_2, text_2, arg_1);
    return value_3;
}

// Gets the first module entry through Module32FirstW and converts its names to narrow text.
int64 Module32First(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 value_3, value_4;
    int value_5, value_7, value_8;
    bool value_6;
    uint32 (*value_1)(int *, uint64, int *, int64);
    uint16 *pointer_1;
    uint16 *pointer_2;
    uint8 buffer_1[512];
    uint8 buffer_2[527];
    bool buffer_3[41];

    if (windows_kernel_byte_3bf8f8 == 1) {
        value_1 = (uint32 (*)(int *, uint64, int *, int64))windows_kernel_long_3bf8f0;
    } else {
        value_1 = (uint32 (*)(int *, uint64, int *, int64))find_builtin_windows_function(aModule32firstw);
        windows_kernel_long_3bf8f0 = (int64)value_1;
        windows_kernel_byte_3bf8f8 = 1;
    }
    value_2 = 0;
    memset();
    value_8 = 1080;
    if (value_1(&value_8, 0, &value_8, arg_1)) {
        *(uint32 *)arg_2 = 568;
        AT(uint32, arg_2, 20) = 0;
        AT(uint64, arg_2, 24) = value_3;
        AT(uint64, arg_2, 40) = value_4;
        memset();
        value_5 = -1;
        pointer_1 = buffer_1;
        do {
            ++value_5;
            value_6 = *pointer_1++ == 0;
        } while (!value_6);
        narrow_into_limited_buffer(buffer_1, value_5, arg_2 + 48, 0x100u, buffer_3);
        value_7 = -1;
        pointer_2 = buffer_2;
        do {
            ++value_7;
            value_6 = *pointer_2++ == 0;
        } while (!value_6);
        narrow_into_limited_buffer(buffer_2, value_7, arg_2 + 304, 0x104u, buffer_3);
        return 1;
    }
    return value_2;
}

// Gets the next module entry through Module32NextW and converts its names to narrow text.
int64 Module32Next(int64 arg_1, int64 arg_2) {
    uint32 value_2;
    int64 value_3, value_4;
    int value_5, value_7, value_8;
    bool value_6;
    uint32 (*value_1)(int *, uint64, int *, int64);
    uint16 *pointer_1;
    uint16 *pointer_2;
    uint8 buffer_1[512];
    uint8 buffer_2[527];
    bool buffer_3[41];

    if (windows_kernel_byte_3bf908 == 1) {
        value_1 = (uint32 (*)(int *, uint64, int *, int64))windows_kernel_long_3bf900;
    } else {
        value_1 = (uint32 (*)(int *, uint64, int *, int64))find_builtin_windows_function(aModule32nextw);
        windows_kernel_long_3bf900 = (int64)value_1;
        windows_kernel_byte_3bf908 = 1;
    }
    value_2 = 0;
    memset();
    value_8 = 1080;
    if (value_1(&value_8, 0, &value_8, arg_1)) {
        *(uint32 *)arg_2 = 568;
        AT(uint32, arg_2, 20) = 0;
        AT(uint64, arg_2, 24) = value_3;
        AT(uint64, arg_2, 40) = value_4;
        memset();
        value_5 = -1;
        pointer_1 = buffer_1;
        do {
            ++value_5;
            value_6 = *pointer_1++ == 0;
        } while (!value_6);
        narrow_into_limited_buffer(buffer_1, value_5, arg_2 + 48, 0x100u, buffer_3);
        value_7 = -1;
        pointer_2 = buffer_2;
        do {
            ++value_7;
            value_6 = *pointer_2++ == 0;
        } while (!value_6);
        narrow_into_limited_buffer(buffer_2, value_7, arg_2 + 304, 0x104u, buffer_3);
        return 1;
    }
    return value_2;
}

// Creates the console handle object for one standard stream.
int64 create_standard_stream_handle(int64 arg_1) {
    uint64 malloc_2;
    int64 malloc_3;

    if (windows_kernel_byte_3bff70) {
        malloc_2 = malloc(32);
        if (malloc_2) {
            malloc_3 = malloc_2;
            AT(uint128, malloc_2, 8) = 0;
            AT(uint64, malloc_2, 24) = 0;
            *(uint64 *)malloc_2 = 0x15650000BLL;
            if (store_object_in_free_slot(malloc_2)) {
                AT(uint32, malloc_3, 24) = arg_1;
                return find_handle_of_object(malloc_3);
            }
            free();
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return 0;
}

// Waits for the given time on a condition that never becomes true.
int64 wait_without_console_input(uint32 arg_1) {
    return wait_until_condition_true(report_no_console_input, 0, arg_1);
}

// Returns a table of names used by the function lookup.
char ***get_console_export_table(void) {
    return &windows_kernel_pointer_1ee658;
}

// Wait condition that always returns false.
int64 report_no_console_input(void) {
    return 0;
}

// Stores the console text color.
int64 PC_CALL SetConsoleTextAttribute(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int16 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_2;
    if (!find_console_handle(arg_1, value_1))
        return 0;
    windows_kernel_short_3bffa4 = value_2;
    return 1;
}

// Sets up the pretend console state, failing if one already exists.
int64 AllocConsole(void) {
    int64 result;

    if (windows_kernel_byte_3bff70)
        return refuse_second_console();
    windows_kernel_byte_3bff70[0] = 1;
    windows_kernel_data_3bff94 = windows_kernel_block_16ba60;
    windows_kernel_short_3bffa4 = 7;
    result = 1;
    windows_kernel_byte_3bff92 = 0;
    windows_kernel_short_3bff90 = 0;
    return result;
}

// Sets error access denied and returns failure.
int64 refuse_second_console(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Marks the pretend console as gone.
int64 FreeConsole(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 current_thread_block;
    int value_2;

    value_1 = (uint8)windows_kernel_byte_3bff70;
    current_thread_block = get_current_thread_block();
    value_2 = 87;
    if (value_1)
        value_2 = 0;
    AT(uint32, current_thread_block, 7820) = value_2;
    if (value_1)
        windows_kernel_byte_3bff70[0] = 0;
    return value_1;
}

// Always fails with access denied or invalid handle depending on the console state.
int64 AttachConsole(int64 arg_1) {
    int value_1;

    value_1 = (windows_kernel_byte_3bff70 == 0) + 5;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

extern _UNKNOWN inside_a7b6b;

// Creates a console and reports the result, checking the output pointer. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 AllocConsoleWithOptions(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_a7b6b);
    return report_console_allocation_result(arg_1, (uint32 *)arg_2);
}

// Allocates the console and stores whether it was new.
int64 report_console_allocation_result(int64 arg_1, uint32 *pointer_1) {
    *pointer_1 = ((uint32)AllocConsole() == 0) + 1;
    return 0;
}

// Probably: console related routine that only returns zero.
int64 report_console_call_success(void) {
    return 0;
}

// Returns the handle of standard input, output or error, creating it when needed.
int64 GetStdHandle(int arg_1) {
    int value_1;

    value_1 = -1;
    if ((uint32)(arg_1 + 12) < 3)
        value_1 = -10 - arg_1;
    if (value_1 < 0) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return -1;
    } else {
        if (!windows_kernel_byte_3bff70[value_1 + 32] && windows_kernel_byte_3bff70[0] &&
            !look_up_handle_object(*(uint64 *)&windows_kernel_byte_3bff70[8 * value_1 + 8]))
            *(uint64 *)&windows_kernel_byte_3bff70[8 * value_1 + 8] = create_standard_stream_handle((uint32)value_1);
        return *(uint64 *)&windows_kernel_byte_3bff70[8 * value_1 + 8];
    }
}

// Replaces one of the standard handles.
int64 SetStdHandle(int arg_1, int64 arg_2) {
    int value_1;

    value_1 = -1;
    if ((uint32)(arg_1 + 12) < 3)
        value_1 = -10 - arg_1;
    if (value_1 < 0)
        return refuse_bad_standard_handle();
    *(uint64 *)&windows_kernel_byte_3bff70[8 * value_1 + 8] = arg_2;
    windows_kernel_byte_3bff70[value_1 + 32] = 1;
    return 1;
}

// Sets error invalid handle for an unknown standard stream.
int64 refuse_bad_standard_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Returns the stored input or output console mode.
int64 GetConsoleMode(int64 arg_1, uint32 *pointer_1) {
    uint32 *console_handle;

    console_handle = find_console_handle(arg_1, pointer_1);
    if (!console_handle)
        return 0;
    *pointer_1 = *(uint32 *)&windows_kernel_byte_3bff70[4 * (console_handle[6] != 0) + 36];
    return 1;
}

// Looks up a handle and checks that it is a console handle.
uint32 *find_console_handle(int64 arg_1, int64 arg_2) {
    uint32 *result;

    result = (uint32 *)look_up_handle_object(arg_1);
    if (!result || *result != 1448083467) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return result;
}

// Stores the input or output console mode.
int64 SetConsoleMode(int64 arg_1, int arg_2) {
    uint32 *console_handle;

    console_handle = find_console_handle(arg_1, *(int64 *)&arg_2);
    if (!console_handle)
        return 0;
    *(uint32 *)&windows_kernel_byte_3bff70[4 * (console_handle[6] != 0) + 36] = arg_2;
    return 1;
}

// Returns the console input code page.
int64 GetConsoleCP(void) {
    int64 result;

    result = 65001;
    if (windows_kernel_byte_3bff70)
        return (uint32)windows_kernel_int_3bff9c;
    return result;
}

// Returns the console output code page.
int64 GetConsoleOutputCP(void) {
    int64 result;

    result = 65001;
    if (windows_kernel_byte_3bff70)
        return (uint32)windows_kernel_int_3bffa0;
    return result;
}

// Stores the console input code page.
int64 SetConsoleCP(int arg_1) {
    uint32 value_1;
    int64 current_thread_block;
    int value_2;

    value_1 = (uint8)windows_kernel_byte_3bff70[0];
    current_thread_block = get_current_thread_block();
    value_2 = 6;
    if (value_1)
        value_2 = 0;
    AT(uint32, current_thread_block, 7820) = value_2;
    if (value_1)
        windows_kernel_int_3bff9c = arg_1;
    return value_1;
}

// Stores the console output code page.
int64 SetConsoleOutputCP(int64 arg_1) {
    uint32 value_1;
    int64 current_thread_block;
    int value_2;

    value_1 = (uint8)windows_kernel_byte_3bff70[0];
    current_thread_block = get_current_thread_block();
    value_2 = 6;
    if (value_1)
        value_2 = 0;
    AT(uint32, current_thread_block, 7820) = value_2;
    if (value_1)
        windows_kernel_int_3bffa0 = arg_1;
    return value_1;
}

// Writes narrow text to a console output handle.
int64 WriteConsoleA(const char *text_1, int64 arg_1, uint32 arg_2, uint32 *pointer_1) {
    uint32 value_1;
    int64 value_2, result;
    uint32 *console_handle;
    uint32 *pointer_2;
    uint32 *pointer_3;

    console_handle = find_console_handle(text_1, arg_1);
    if (console_handle && (pointer_2 = console_handle, console_handle[6])) {
        pointer_3 = pointer_1;
        if (arg_2) {
            value_1 = 0;
            do {
                value_2 = arg_2 - value_1;
                if ((uint32)value_2 >= 0x40)
                    value_2 = 64;
                write_console_bytes((char *)(uint32)pointer_2[6], arg_1 + value_1, value_2);
                value_1 += value_2;
            } while (value_1 < arg_2);
        }
        result = 1;
        if (pointer_3)
            *pointer_3 = arg_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return result;
}

// Converts wide text in pieces and writes it to a console output handle.
int64 WriteConsoleW(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 *pointer_1) {
    uint32 value_1, value_2, value_3, value_5;
    uint64 utf16_to_utf8;
    int64 value_4;
    uint32 *console_handle;
    uint32 *pointer_2;
    uint8 malloc_2[256];
    uint32 *pointer_3;

    value_4 = arg_2;
    console_handle = find_console_handle(arg_1, arg_2);
    if (console_handle && (pointer_2 = console_handle, console_handle[6])) {
        pointer_3 = pointer_1;
        if (arg_3) {
            value_1 = 0;
            value_5 = arg_3;
            do {
                value_2 = arg_3 - value_1;
                if (value_2 >= 0x40)
                    value_2 = ((*(uint16 *)(value_4 + 2LL * (value_1 + 63)) & 0xFC00) != 55296) + 63;
                value_3 = pointer_2[6];
                utf16_to_utf8 = convert_utf16_to_utf8_a7116(value_4 + 2LL * value_1, value_2, malloc_2, 0x100u);
                write_console_bytes((char *)value_3, malloc_2, utf16_to_utf8);
                value_1 += value_2;
                arg_3 = value_5;
            } while (value_1 < value_5);
        }
        if (pointer_3)
            *pointer_3 = arg_3;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Waits forever on console input, which never arrives.
int64 ReadConsoleA(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    int64 result;
    uint32 *console_handle;

    console_handle = find_console_handle(arg_1, arg_2);
    if (console_handle && !console_handle[6]) {
        wait_until_condition_true(report_no_console_input, 0, 0xFFFFFFFFLL);
        result = 1;
        if (pointer_1)
            *pointer_1 = 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return result;
}

// Waits forever on wide console input, which never arrives.
int64 ReadConsoleW(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    int64 result;
    uint32 *console_handle;

    console_handle = find_console_handle(arg_1, arg_2);
    if (console_handle && !console_handle[6]) {
        wait_until_condition_true(report_no_console_input, 0, 0xFFFFFFFFLL);
        result = 1;
        if (pointer_1)
            *pointer_1 = 0;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    return result;
}

// Reports that no console input is waiting.
int64 GetNumberOfConsoleInputEvents(int64 arg_1, uint32 *pointer_1) {
    if (!find_console_handle(arg_1, pointer_1))
        return 0;
    *pointer_1 = 0;
    return 1;
}

// Reports zero console input records.
int64 PeekConsoleInputW(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    if (!find_console_handle(arg_1, arg_2))
        return 0;
    *pointer_1 = 0;
    return 1;
}

// Waits forever for console input records.
int64 ReadConsoleInputW(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    if (!find_console_handle(arg_1, arg_2))
        return 0;
    wait_until_condition_true(report_no_console_input, 0, 0xFFFFFFFFLL);
    *pointer_1 = 0;
    return 1;
}

// Succeeds when the handle is a console handle.
int64 FlushConsoleInputBuffer(int64 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return find_console_handle(arg_1, value_1) != 0;
}

// Returns the stored console title as narrow text.
int64 GetConsoleTitleA(int64 malloc_2, uint32 arg_1) {
    uint64 value_1;

    value_1 = -1;
    while (*(uint16 *)&windows_kernel_byte_3bff70[2 * value_1++ + 60] != 0)
        ;
    return convert_utf16_to_utf8_a7116(&windows_kernel_data_3bffaa, value_1, malloc_2, arg_1);
}

// Copies the stored console title as UTF-16 into a limited buffer.
uint64 GetConsoleTitleW(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_4, savedregs;
    uint64 value_2, value_3;
    uint32 decode_utf16_character_2;
    uint64 buffer_1[6];

    value_1 = -1;
    while (*(uint16 *)&windows_kernel_byte_3bff70[2 * value_1++ + 60] != 0)
        ;
    savedregs = (int64)&savedregs;
    buffer_1[0] = 0;
    if (value_1) {
        value_2 = value_1;
        value_3 = 0;
        do {
            decode_utf16_character_2 = decode_utf16_character(&windows_kernel_data_3bffaa, value_2, (int64 *)buffer_1);
            if (decode_utf16_character_2 >= (uint32)0x10000LL) {
                if (value_3 < arg_2)
                    *(uint16 *)(arg_1 + 2 * value_3) = ((decode_utf16_character_2 + 67043328) >> 10) - 10240;
                ++value_3;
                LOW16(decode_utf16_character_2) = decode_utf16_character_2 & 0x3FF | 0xDC00;
            }
            if (value_3 < arg_2)
                *(uint16 *)(arg_1 + 2 * value_3) = decode_utf16_character_2;
            ++value_3;
        } while (buffer_1[0] < value_2);
    } else {
        value_3 = 0;
    }
    if (arg_2) {
        value_4 = arg_2 - 1LL;
        if (value_3 < arg_2)
            value_4 = value_3;
        *(uint16 *)(arg_1 + 2 * value_4) = 0;
    }
    return value_3;
}

// Stores a narrow console title.
int64 SetConsoleTitleA(int64 arg_1) {
    uint64 strlen_2;
    int value_1;

    if (!arg_1) {
        value_1 = 87;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    if (!windows_kernel_byte_3bff70) {
        value_1 = 6;
        goto LABEL_8;
    }
    strlen_2 = -1;
    while (*(uint8 *)(arg_1 + strlen_2++ + 1) != 0)
        ;
    convert_utf8_to_utf16_a81b7(arg_1, strlen_2, &windows_kernel_data_3bffaa, 0x80u);
    return 1;
}

// Stores a wide console title.
int64 SetConsoleTitleW(int64 arg_1) {
    int64 value_1;
    int value_2;

    if (!arg_1) {
        value_2 = 87;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        return 0;
    }
    if (!windows_kernel_byte_3bff70[0]) {
        value_2 = 6;
        goto LABEL_8;
    }
    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    ((void (*)(int64, int64, void *, int64))inside_a80b3)(arg_1, value_1, &windows_kernel_data_3bffaa, 128);
    return 1;
}

// Fills fixed screen size with the stored cursor and color.
int64 GetConsoleScreenBufferInfo(int64 arg_1, int64 arg_2) {
    int16 value_1;
    int value_2;

    if (!find_console_handle(arg_1, arg_2))
        return 0;
    value_1 = windows_kernel_short_3bffa4;
    value_2 = windows_kernel_int_3bffa6;
    *(uint32 *)arg_2 = (uint32)&data_1e0078;
    AT(uint32, arg_2, 4) = value_2;
    AT(uint16, arg_2, 8) = value_1;
    AT(uint64, arg_2, 10) = 0x1D007700000000LL;
    AT(uint32, arg_2, 18) = (uint32)&data_1e0078;
    return 1;
}

// Stores the console cursor position.
int64 SetConsoleCursorPosition(int64 arg_1, int arg_2) {
    if (!find_console_handle(arg_1, *(int64 *)&arg_2))
        return 0;
    windows_kernel_int_3bffa6 = arg_2;
    return 1;
}

// Returns a fixed visible cursor of size 25.
int64 GetConsoleCursorInfo(int64 arg_1, uint64 *pointer_1) {
    if (!find_console_handle(arg_1, pointer_1))
        return 0;
    *pointer_1 = 0x100000019LL;
    return 1;
}

// Fills a fixed console font description.
int64 GetCurrentConsoleFontEx(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!find_console_handle(arg_1, arg_2))
        return 0;
    *(uint64 *)arg_3 = 84;
    AT(uint32, arg_3, 8) = (uint32)0x100008LL;
    AT(uint64, arg_3, 12) = 0x19000000036LL;
    AT(uint128, arg_3, 20) = windows_kernel_block_1bb860;
    AT(uint128, arg_3, 36) = windows_kernel_block_1bb870;
    AT(uint128, arg_3, 52) = windows_kernel_block_1bb880;
    AT(uint128, arg_3, 68) = windows_kernel_block_1bb890;
    return 1;
}

// Pretends to fill console cells and reports the requested count.
int64 FillConsoleOutputCharacterW(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, uint32 *pointer_1) {
    int64 result;

    if (!find_console_handle(arg_1, arg_2))
        return 0;
    result = 1;
    if (pointer_1)
        *pointer_1 = arg_3;
    return result;
}

// Probably: console routine that only returns success.
int64 accept_console_setting(void) {
    return 1;
}

// Probably: calls Sleep with its argument and returns success.
int64 sleep_then_succeed(int64 arg_1, int64 arg_2) {
    int64 value_2;
    void (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (void (*)(char *, int64, int64, uint64))find_builtin_windows_function(aSleep);
    value_1(aSleep, arg_2, value_2, (uint32)arg_2);
    return 1;
}

// Returns a table of names used by the function lookup.
char ***get_environment_export_table(void) {
    get_environment_array();
    return &windows_kernel_pointer_1f1db0;
}

// Returns the environment array, creating it on first use.
int64 get_environment_array(void) {
    int64 result;

    result = long_3d7a20;
    if (!long_3d7a20)
        return fill_default_environment();
    return result;
}

// Sets the 25 built in environment variables.
int64 fill_default_environment(void) {
    int64 i, strchr_2;
    char *text_1;

    for (i = 0; i != 25; ++i) {
        text_1 = windows_kernel_pointer_1f1dc0[i];
        strchr_2 = strchr();
        store_environment_entry(-1, text_1, strchr_2 - (uint64)text_1, strchr_2 + 1);
    }
    return long_3d7a20;
}

// Adds, replaces or removes one variable in both narrow and wide arrays.
char store_environment_entry(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, strlen_2, malloc_2, malloc_3, malloc_4, malloc_5, malloc_6, malloc_7, value_2, malloc_8, malloc_9, malloc_10, malloc_11,
        utf16_to_utf8;
    int64 malloc_12;
    uint64 value_3;

    LOW32(value_1) = arg_1;
    strlen_2 = strlen() + arg_3;
    value_3 = strlen_2 + 2;
    malloc_2 = malloc_a8935(strlen_2 + 2);
    malloc_3 = malloc_a8935(2 * strlen_2 + 4);
    if (malloc_2 && malloc_3) {
        malloc_10 = malloc_3;
        if (arg_1 >= 0) {
            memcpy_import();
            AT(uint8, malloc_2, arg_3) = 61;
            memcpy_import();
            malloc_4 = malloc_10;
            convert_utf8_to_utf16_a81b7(malloc_2, strlen_2 + 1, malloc_10, value_3);
        LABEL_12:
            *(uint64 *)(long_3d7a20 + 8LL * (int)value_1) = malloc_2;
            *(uint64 *)(long_3d7a30 + 8LL * (int)value_1) = malloc_4;
            return 1;
        }
        if (windows_kernel_int_3d7a28 + 1 < windows_kernel_int_3d7a38) {
        LABEL_11:
            memcpy_import();
            AT(uint8, malloc_2, arg_3) = 61;
            memcpy_import();
            malloc_4 = malloc_10;
            convert_utf8_to_utf16_a81b7(malloc_2, strlen_2 + 1, malloc_10, value_3);
            value_1 = windows_kernel_int_3d7a28++;
            *(uint64 *)(long_3d7a20 + 8 * value_1 + 8) = 0;
            *(uint64 *)(long_3d7a30 + 8 * value_1 + 8) = 0;
            goto LABEL_12;
        }
        utf16_to_utf8 = 8LL * windows_kernel_int_3d7a38 + 256;
        malloc_11 = malloc_a8935(utf16_to_utf8);
        malloc_5 = malloc_a8935(utf16_to_utf8);
        malloc_6 = malloc_11;
        malloc_7 = malloc_5;
        malloc_3 = malloc_10;
        if (malloc_11 && malloc_7) {
            if (long_3d7a20) {
                malloc_12 = malloc_7;
                memcpy_import();
                memcpy_import();
                malloc_7 = malloc_12;
                malloc_6 = malloc_11;
            }
            long_3d7a20 = malloc_6;
            long_3d7a30 = malloc_7;
            windows_kernel_int_3d7a38 += 32;
            value_2 = windows_kernel_int_3d7a28;
            *(uint64 *)(malloc_6 + 8LL * windows_kernel_int_3d7a28) = 0;
            *(uint64 *)(long_3d7a30 + 8 * value_2) = 0;
            goto LABEL_11;
        }
    }
    malloc_8 = malloc_2;
    malloc_9 = malloc_3;
    free_a8957(malloc_8);
    free_a8957(malloc_9);
    return 0;
}

// Copies a variable's value into a narrow buffer.
int64 GetEnvironmentVariableA(int64 arg_1, int64 malloc_2, uint32 arg_2) {
    int64 environment_value, current_thread_block;
    uint64 strlen_2, utf8_text_bounded, strlen_3;
    uint32 utf8_text_bounded_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    copy_narrow_argument_to_utf8(buffer_1, arg_1);
    environment_value = find_environment_value(malloc_3);
    current_thread_block = get_current_thread_block();
    if (environment_value) {
        AT(uint32, current_thread_block, 7820) = 0;
        strlen_2 = strlen();
        utf8_text_bounded = copy_utf8_text_bounded(environment_value, strlen_2, 0, 0);
        if (malloc_2 && utf8_text_bounded < arg_2) {
            strlen_3 = strlen();
            utf8_text_bounded_2 = copy_utf8_text_bounded(environment_value, strlen_3, malloc_2, arg_2);
        } else {
            utf8_text_bounded_2 = utf8_text_bounded + 1;
        }
    } else {
        AT(uint32, current_thread_block, 7820) = 203;
        utf8_text_bounded_2 = 0;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return utf8_text_bounded_2;
}

// Returns the value of a variable, handling special names.
int64 find_environment_value(int64 malloc_2) {
    int64 strlen_2, strlen_3, value_1, value_2;
    int environment_index;
    uint8 buffer_1[128];

    if (!malloc_2)
        return 0;
    strlen_2 = strlen();
    if (!strlen_2)
        return 0;
    strlen_3 = strlen_2;
    environment_index = find_environment_index(malloc_2, strlen_2);
    if (environment_index < 0)
        return 0;
    value_1 = *(uint64 *)(long_3d7a20 + 8LL * (uint32)environment_index);
    value_2 = value_1 + strlen_3 + 1;
    if (!(uint32)strcasecmp() && normalize_file_path((char *)(strlen_3 + value_1 + 15), buffer_1))
        create_virtual_folder(buffer_1);
    return value_2;
}

// Finds the array position of a variable name.
int64 find_environment_index(int64 malloc_2, int64 strlen_2) {
    int64 environment_array, value_1, result, value_2, value_3;

    environment_array = get_environment_array();
    value_1 = (uint32)windows_kernel_int_3d7a28;
    result = 0xFFFFFFFFLL;
    if (windows_kernel_int_3d7a28 > 0) {
        value_2 = 0;
        while (1) {
            value_3 = *(uint64 *)(environment_array + 8 * value_2);
            if (!(uint32)strcasecmp() && AT(uint8, value_3, strlen_2) == 61)
                break;
            if (value_1 == ++value_2)
                return 0xFFFFFFFFLL;
        }
        return (uint32)value_2;
    }
    return result;
}

// Copies a variable's value into a wide buffer.
int64 GetEnvironmentVariableW(int64 arg_1, int64 malloc_2, uint32 arg_2) {
    int64 environment_value, current_thread_block;
    uint64 strlen_2, utf8_to_utf16, strlen_3;
    uint32 utf8_to_utf16_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    copy_wide_argument_to_utf8(buffer_1, arg_1);
    environment_value = find_environment_value(malloc_3);
    current_thread_block = get_current_thread_block();
    if (environment_value) {
        AT(uint32, current_thread_block, 7820) = 0;
        strlen_2 = strlen();
        utf8_to_utf16 = convert_utf8_to_utf16_a81b7(environment_value, strlen_2, 0, 0);
        if (malloc_2 && utf8_to_utf16 < arg_2) {
            strlen_3 = strlen();
            utf8_to_utf16_2 = convert_utf8_to_utf16_a81b7(environment_value, strlen_3, malloc_2, arg_2);
        } else {
            utf8_to_utf16_2 = utf8_to_utf16 + 1;
        }
    } else {
        AT(uint32, current_thread_block, 7820) = 203;
        utf8_to_utf16_2 = 0;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return utf8_to_utf16_2;
}

// Sets or removes a variable from narrow text.
int64 SetEnvironmentVariableA(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2;
    uint8 buffer_1[600];
    uint8 *malloc_2;
    uint8 buffer_2[600];
    uint8 *malloc_3;

    copy_narrow_argument_to_utf8(buffer_2, arg_1);
    copy_narrow_argument_to_utf8(buffer_1, arg_2);
    if (!arg_2 || malloc_2) {
        LOW8(value_1) = set_environment_value(malloc_3, malloc_2);
        value_2 = 87;
        if ((uint8)value_1)
            value_2 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        value_1 = (uint8)value_1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        value_1 = 0;
    }
    if (malloc_2 != buffer_1)
        free_a8957(malloc_2);
    if (malloc_3 != buffer_2)
        free_a8957(malloc_3);
    return value_1;
}

// Validates a name and sets or removes the variable.
int64 set_environment_value(int64 malloc_2, int64 malloc_3) {
    int64 strlen_2, strlen_3, result;
    uint32 value_1;
    int environment_index;

    if (!malloc_2)
        return 0;
    strlen_2 = strlen();
    if (!strlen_2)
        return 0;
    strlen_3 = strlen_2;
    if (strchr())
        return 0;
    environment_index = find_environment_index(malloc_2, strlen_3);
    if (!malloc_3) {
        value_1 = 1;
        if (environment_index >= 0) {
            --windows_kernel_int_3d7a28;
            memmove();
            memmove();
        }
        return value_1;
    }
    LOW8(result) = store_environment_entry(environment_index, malloc_2, strlen_3, malloc_3);
    return result;
}

// Sets or removes a variable from wide text.
int64 SetEnvironmentVariableW(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2;
    uint8 buffer_1[600];
    uint8 *malloc_2;
    uint8 buffer_2[600];
    uint8 *malloc_3;

    copy_wide_argument_to_utf8(buffer_2, arg_1);
    copy_wide_argument_to_utf8(buffer_1, arg_2);
    if (!arg_2 || malloc_2) {
        LOW8(value_1) = set_environment_value(malloc_3, malloc_2);
        value_2 = 87;
        if ((uint8)value_1)
            value_2 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
        value_1 = (uint8)value_1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        value_1 = 0;
    }
    if (malloc_2 != buffer_1)
        free_a8957(malloc_2);
    if (malloc_3 != buffer_2)
        free_a8957(malloc_3);
    return value_1;
}

// Replaces variable names between percent signs in narrow text.
int64 ExpandEnvironmentStringsA(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_3, strchr_2, value_6, environment_value, environment_value_2, strlen_2, value_10, strchr_3, strchr_4, value_15,
        environment_value_3;
    uint64 value_2, value_4, strlen_3, strlen_4, value_14, value_16;
    int value_5, value_7, value_11;
    uint32 decode_utf8_character_2, value_8, decode_utf8_character_3, value_12;
    char value_9, value_13;
    uint8 buffer_1[600];
    uint8 *malloc_2;
    uint8 malloc_3[128];
    int64 buffer_2[6];

    value_1 = arg_3;
    copy_narrow_argument_to_utf8(buffer_1, arg_1);
    value_15 = value_1;
    value_2 = (uint32)value_1;
    value_16 = (uint32)value_1;
    if (!arg_2)
        value_2 = 0;
    value_3 = (int64)malloc_2;
    value_4 = 0;
    if (malloc_2) {
        while (1) {
            value_5 = *(uint8 *)value_3;
            environment_value_3 = value_3;
            if (value_5 == 37) {
                strchr_2 = strchr();
                value_6 = strchr_2 + ~value_3;
                if (!strchr_2)
                    value_6 = 0;
                if ((uint64)(value_6 - 1) > 0x7E)
                    goto LABEL_27;
                strchr_4 = strchr_2;
                memcpy_import();
                malloc_3[value_6] = 0;
                environment_value = find_environment_value(malloc_3);
                if (!environment_value)
                    goto LABEL_27;
                environment_value_2 = environment_value;
                strlen_2 = strlen();
                buffer_2[0] = 0;
                if (strlen_2) {
                    strlen_3 = strlen_2;
                    do {
                        decode_utf8_character_2 = decode_utf8_character(environment_value_2, strlen_3, buffer_2);
                        if (decode_utf8_character_2 > 0x7F) {
                            value_7 = ((decode_utf8_character_2 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                            if (decode_utf8_character_2 < 0x800)
                                value_7 = 1;
                            if (value_4 < value_2)
                                AT(uint8, arg_2, value_4) = (0x7F80u >> value_7) | (decode_utf8_character_2 >> (6 * value_7));
                            ++value_4;
                            value_8 = value_7 + 1;
                            value_9 = 6 * value_7 - 6;
                            do {
                                if (value_4 < value_2)
                                    AT(uint8, arg_2, value_4) = (decode_utf8_character_2 >> value_9) & 0x3F | 0x80;
                                ++value_4;
                                --value_8;
                                value_9 -= 6;
                            } while (value_8 > 1);
                        } else {
                            if (value_4 < value_2)
                                AT(uint8, arg_2, value_4) = decode_utf8_character_2;
                            ++value_4;
                        }
                    } while (buffer_2[0] < strlen_3);
                }
                value_3 = strchr_4 + 1;
            } else {
                if (!value_5)
                    break;
            LABEL_27:
                value_10 = environment_value_3;
                strchr_3 = strchr();
                if (strchr_3)
                    strlen_4 = strchr_3 - value_10;
                else
                    strlen_4 = strlen();
                buffer_2[0] = 0;
                while (buffer_2[0] < strlen_4) {
                    decode_utf8_character_3 = decode_utf8_character(environment_value_3, strlen_4, buffer_2);
                    if (decode_utf8_character_3 > 0x7F) {
                        value_11 = ((decode_utf8_character_3 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                        if (decode_utf8_character_3 < 0x800)
                            value_11 = 1;
                        if (value_4 < value_2)
                            AT(uint8, arg_2, value_4) = (0x7F80u >> value_11) | (decode_utf8_character_3 >> (6 * value_11));
                        ++value_4;
                        value_12 = value_11 + 1;
                        value_13 = 6 * value_11 - 6;
                        do {
                            if (value_4 < value_2)
                                AT(uint8, arg_2, value_4) = (decode_utf8_character_3 >> value_13) & 0x3F | 0x80;
                            ++value_4;
                            --value_12;
                            value_13 -= 6;
                        } while (value_12 > 1);
                    } else {
                        if (value_4 < value_2)
                            AT(uint8, arg_2, value_4) = decode_utf8_character_3;
                        ++value_4;
                    }
                }
                value_3 = strlen_4 + environment_value_3;
            }
        }
    }
    if (value_4 < value_2)
        AT(uint8, arg_2, value_4) = 0;
    value_14 = value_4 + 1;
    if ((uint32)value_15 && value_14 > value_16 && arg_2)
        *(uint8 *)(arg_2 + (uint32)(value_15 - 1)) = 0;
    if (malloc_2 != buffer_1)
        free_a8957(malloc_2);
    return (uint32)value_14;
}

// Replaces variable names between percent signs in wide text.
int64 ExpandEnvironmentStringsW(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, environment_value, strchr_2, value_5, environment_value_2, environment_value_3, strlen_2, strchr_3, value_8, strchr_4,
        value_9;
    uint64 value_2, value_3, value_4, strlen_3, strlen_4, value_7, value_10;
    uint32 decode_utf8_character_2, decode_utf8_character_3;
    int value_6;
    uint8 buffer_1[600];
    uint8 *malloc_2;
    uint8 malloc_3[128];
    int64 buffer_2[6];

    value_1 = arg_3;
    copy_wide_argument_to_utf8(buffer_1, arg_1);
    value_9 = value_1;
    value_2 = (uint32)value_1;
    value_3 = (uint32)value_1;
    if (!arg_2)
        value_3 = 0;
    environment_value = (int64)malloc_2;
    value_10 = value_2;
    if (malloc_2) {
        value_4 = 0;
        while (1) {
            if (*(uint8 *)environment_value == 37) {
                value_8 = environment_value + 1;
                strchr_2 = strchr();
                value_5 = strchr_2 + ~environment_value;
                strchr_4 = strchr_2;
                if (!strchr_2)
                    value_5 = 0;
                if ((uint64)(value_5 - 1) > 0x7E)
                    goto LABEL_22;
                memcpy_import();
                malloc_3[value_5] = 0;
                environment_value_2 = find_environment_value(malloc_3);
                if (!environment_value_2)
                    goto LABEL_22;
                environment_value_3 = environment_value_2;
                strlen_2 = strlen();
                buffer_2[0] = 0;
                if (strlen_2) {
                    strlen_3 = strlen_2;
                    do {
                        decode_utf8_character_2 = decode_utf8_character(environment_value_3, strlen_3, buffer_2);
                        if (decode_utf8_character_2 >= (uint32)0x10000LL) {
                            if (value_4 < value_3)
                                *(uint16 *)(arg_2 + 2 * value_4) = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                            ++value_4;
                            LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
                        }
                        if (value_4 < value_3)
                            *(uint16 *)(arg_2 + 2 * value_4) = decode_utf8_character_2;
                        ++value_4;
                    } while (buffer_2[0] < strlen_3);
                }
                environment_value = strchr_4 + 1;
            } else {
                if (!*(uint8 *)environment_value)
                    goto LABEL_35;
            LABEL_22:
                strchr_3 = strchr();
                if (strchr_3)
                    strlen_4 = strchr_3 - environment_value;
                else
                    strlen_4 = strlen();
                for (buffer_2[0] = 0; buffer_2[0] < strlen_4; ++value_4) {
                    decode_utf8_character_3 = decode_utf8_character(environment_value, strlen_4, buffer_2);
                    if (decode_utf8_character_3 >= (uint32)0x10000LL) {
                        if (value_4 < value_3)
                            *(uint16 *)(arg_2 + 2 * value_4) = ((decode_utf8_character_3 + 67043328) >> 10) - 10240;
                        ++value_4;
                        LOW16(decode_utf8_character_3) = decode_utf8_character_3 & 0x3FF | 0xDC00;
                    }
                    if (value_4 < value_3)
                        *(uint16 *)(arg_2 + 2 * value_4) = decode_utf8_character_3;
                }
                environment_value += strlen_4;
            }
        }
    }
    value_4 = 0;
LABEL_35:
    value_6 = value_9;
    if (value_4 < value_3)
        *(uint16 *)(arg_2 + 2 * value_4) = 0;
    value_7 = value_4 + 1;
    if (value_6 && value_7 > value_10 && arg_2)
        *(uint16 *)(arg_2 + 2LL * (uint32)(value_6 - 1)) = 0;
    if (malloc_2 != buffer_1)
        free_a8957(malloc_2);
    return (uint32)value_7;
}

// Returns all variables as one wide block.
int64 GetEnvironmentStringsW(int64 arg_1) {
    int64 value_1, malloc_2, value_3;
    uint64 value_2, strlen_2, strlen_3;
    int64 *environment_array;
    int64 *pointer_1;
    int64 *environment_array_2;
    uint32 *malloc_3;
    int64 *pointer_2;

    environment_array = (int64 *)get_environment_array();
    value_1 = *environment_array;
    if (*environment_array) {
        pointer_1 = environment_array + 1;
        value_2 = 1;
        do {
            strlen_2 = strlen();
            value_2 += convert_utf8_to_utf16_a81b7(value_1, strlen_2, 0, 0) + 1;
            value_1 = *pointer_1++;
        } while (value_1);
    } else {
        value_2 = 1;
    }
    malloc_2 = malloc_a8935(2 * value_2 + 2);
    environment_array_2 = (int64 *)get_environment_array();
    if (malloc_2) {
        value_3 = *environment_array_2;
        malloc_3 = (uint32 *)malloc_2;
        if (*environment_array_2) {
            pointer_2 = environment_array_2 + 1;
            malloc_3 = (uint32 *)malloc_2;
            do {
                strlen_3 = strlen();
                malloc_3 = (uint32 *)((char *)malloc_3 + 2 * convert_utf8_to_utf16_a81b7(value_3, strlen_3, malloc_3, value_2) + 2);
                value_3 = *pointer_2++;
            } while (value_3);
        }
        *malloc_3 = 0;
    }
    return malloc_2;
}

// Returns all variables as one narrow block.
int64 GetEnvironmentStringsA(int64 arg_1) {
    int64 environment_value, malloc_2, environment_value_2;
    uint64 value_1, strlen_2, strlen_3;
    int64 *environment_array;
    int64 *pointer_1;
    int64 *environment_array_2;
    uint16 *malloc_3;
    int64 *pointer_2;

    environment_array = (int64 *)get_environment_array();
    environment_value = *environment_array;
    if (*environment_array) {
        pointer_1 = environment_array + 1;
        value_1 = 1;
        do {
            strlen_2 = strlen();
            value_1 += copy_utf8_text_bounded(environment_value, strlen_2, 0, 0) + 1;
            environment_value = *pointer_1++;
        } while (environment_value);
    } else {
        value_1 = 1;
    }
    malloc_2 = malloc_a8935(value_1 + 1);
    environment_array_2 = (int64 *)get_environment_array();
    if (malloc_2) {
        environment_value_2 = *environment_array_2;
        malloc_3 = (uint16 *)malloc_2;
        if (*environment_array_2) {
            pointer_2 = environment_array_2 + 1;
            malloc_3 = (uint16 *)malloc_2;
            do {
                strlen_3 = strlen();
                malloc_3 = (uint16 *)((char *)malloc_3 + copy_utf8_text_bounded(environment_value_2, strlen_3, malloc_3, value_1) + 1);
                environment_value_2 = *pointer_2++;
            } while (environment_value_2);
        }
        *malloc_3 = 0;
    }
    return malloc_2;
}

// Returns success.
int64 FreeEnvironmentStringsW(int64 malloc_2) {
    free_a8957(malloc_2);
    return 1;
}

// Returns a table of names used by the function lookup.
char ***get_system_info_export_table(void) {
    return &windows_kernel_pointer_1f20a0;
}

// Adds a comparison to a version condition mask.
int64 VerSetConditionMask(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, char arg_5) {
    int64 result, value_1, i, value_3;
    char value_2;

    result = arg_4;
    value_1 = arg_5 & 7;
    value_2 = 0;
    for (i = 0; i != 8; ++i) {
        value_3 = 0;
        if (_bittest(&arg_3, i))
            value_3 = value_1 << value_2;
        result |= value_3;
        value_2 += 3;
    }
    return result;
}

// Probably: fails with invalid parameter.
int64 PC_CALL refuse_system_query_first() {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns one processor group.
int16 GetActiveProcessorGroupCount(void) {
    return 1;
}

// Probably: fails with invalid parameter.
int64 PC_CALL refuse_system_query_second() {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: fails with invalid parameter.
int64 PC_CALL refuse_system_query_third() {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns Windows 10.0 build 22631.
int64 GetVersion(void) {
    return 1483145226;
}

// Fills the wide version record.
int64 GetVersionExW(uint32 *pointer_1) {
    uint32 value_1;
    int64 result;

    if (pointer_1 && (value_1 = *pointer_1, (*pointer_1 | 8) == 0x11C)) {
        memset();
        *pointer_1 = value_1;
        AT(uint128, pointer_1, 1) = windows_kernel_block_16b130;
        result = 1;
        if (value_1 == 284) {
            *((uint16 *)pointer_1 + 140) = 256;
            *((uint8 *)pointer_1 + 282) = 1;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Fills the narrow version record.
int64 GetVersionExA(uint32 *pointer_1) {
    uint32 value_1;
    int64 result;

    if (pointer_1 && (value_1 = *pointer_1, (*pointer_1 | 8) == 0x9C)) {
        memset();
        *pointer_1 = value_1;
        AT(uint128, pointer_1, 1) = windows_kernel_block_16b130;
        result = 1;
        if (value_1 == 156) {
            *((uint16 *)pointer_1 + 76) = 256;
            *((uint8 *)pointer_1 + 154) = 1;
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Fills the version record and returns a status code.
int64 RtlGetVersion(int64 arg_1) {
    bool value_1;
    int64 result;

    value_1 = (uint32)GetVersionExW((uint32 *)arg_1) == 0;
    result = 3221225485LL;
    if (!value_1)
        return 0;
    return result;
}

// Compares the pretended Windows version with a wanted one.
int64 VerifyVersionInfoW(int64 arg_1, int arg_2, uint64 arg_3) {
    int64 i, j, result, value_11, value_13, value_15, value_17, value_19, value_21, value_23;
    uint32 value_1, value_3, value_4, value_5, value_6, value_7, value_8;
    int value_2, value_9, value_12, value_14, value_16, value_18, value_20, value_22, value_24;
    int16 value_10;
    uint32 buffer_1[2];

    if (!arg_1 || !arg_2 || !arg_3) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_19 = 0x586700000004LL;
    value_20 = AT(uint32, arg_1, 12);
    value_21 = 0x200000008LL;
    value_22 = AT(uint32, arg_1, 16);
    value_23 = 0x100000080LL;
    value_24 = AT(uint8, arg_1, 282);
    for (i = 8; i != 44; i += 12) {
        value_1 = *(uint32 *)((char *)&value_17 + i + 4);
        if ((arg_2 & value_1) != 0) {
            _BitScanForward(&value_1, value_1);
            value_2 = ((arg_3 >> (3 * (uint8)value_1)) & 7) - 1;
            value_3 = *(int *)((char *)&value_18 + i);
            value_4 = *(uint32 *)((char *)&value_19 + i);
            switch (value_2) {
            case 0:
                if (value_3 != value_4)
                    goto LABEL_35;
                continue;
            case 1:
                if (value_3 > value_4)
                    continue;
                goto LABEL_35;
            case 2:
                if (value_3 < value_4)
                    goto LABEL_35;
                continue;
            case 3:
                if (value_3 >= value_4)
                    goto LABEL_35;
                continue;
            case 4:
                if (value_3 > value_4)
                    goto LABEL_35;
                continue;
            default:
                goto LABEL_35;
            }
        }
    }
    if ((arg_2 & 0x40) != 0) {
        value_10 = AT(uint16, arg_1, 280) & 0x100;
        if (((uint32)0x1C0000LL & (uint32)arg_3) == (uint32)&data_180000) {
            if (value_10 == AT(uint16, arg_1, 280))
                goto LABEL_18;
        } else if (value_10) {
            goto LABEL_18;
        }
    LABEL_35:
        *(uint32 *)(get_current_thread_block() + 7820) = 1150;
        return 0;
    }
LABEL_18:
    value_11 = 0xA00000002LL;
    value_12 = AT(uint32, arg_1, 4);
    value_13 = 1;
    value_14 = AT(uint32, arg_1, 8);
    value_15 = 32;
    value_16 = AT(uint16, arg_1, 276);
    value_17 = 16;
    value_18 = AT(uint16, arg_1, 278);
    value_5 = 0;
    for (j = 2; j != 14; j += 3) {
        value_6 = buffer_1[j];
        if ((arg_2 & value_6) != 0) {
            _BitScanForward(&value_6, value_6);
            if (!value_5)
                value_5 = (arg_3 >> (3 * (uint8)value_6)) & 7;
            value_7 = buffer_1[j + 1];
            value_8 = *(uint32 *)((char *)&value_11 + j * 4);
            if (value_7 != value_8) {
                switch (value_5) {
                case 2u:
                    result = 1;
                    if (value_7 <= value_8)
                        goto LABEL_35;
                    break;
                case 3u:
                    result = 1;
                    if (value_7 < value_8)
                        goto LABEL_35;
                    break;
                case 4u:
                    result = 1;
                    if (value_7 >= value_8)
                        goto LABEL_35;
                    break;
                case 5u:
                    result = 1;
                    if (value_7 > value_8)
                        goto LABEL_35;
                    break;
                default:
                    goto LABEL_35;
                }
                return result;
            }
        }
    }
    if (value_5 >= 6)
        goto LABEL_35;
    result = 1;
    value_9 = 43;
    if (!_bittest(&value_9, value_5))
        goto LABEL_35;
    return result;
}

// Narrow form of the version comparison.
int64 VerifyVersionInfoA(uint64 arg_1, int arg_2, uint64 arg_3) {
    int64 i, j, result, value_11, value_13, value_15, value_17, value_19, value_21, value_23;
    uint32 value_1, value_3, value_4, value_5, value_6, value_7, value_8;
    int value_2, value_9, value_12, value_14, value_16, value_18, value_20, value_22, value_24;
    int16 value_10;
    uint32 buffer_1[2];

    if (!arg_1 || !arg_2 || !arg_3) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_19 = 0x586700000004LL;
    value_20 = AT(uint32, arg_1, 12);
    value_21 = 0x200000008LL;
    value_22 = AT(uint32, arg_1, 16);
    value_23 = 0x100000080LL;
    value_24 = AT(uint8, arg_1, 154);
    for (i = 8; i != 44; i += 12) {
        value_1 = *(uint32 *)((char *)&value_17 + i + 4);
        if ((arg_2 & value_1) != 0) {
            _BitScanForward(&value_1, value_1);
            value_2 = ((arg_3 >> (3 * (uint8)value_1)) & 7) - 1;
            value_3 = *(int *)((char *)&value_18 + i);
            value_4 = *(uint32 *)((char *)&value_19 + i);
            switch (value_2) {
            case 0:
                if (value_3 != value_4)
                    goto LABEL_35;
                continue;
            case 1:
                if (value_3 > value_4)
                    continue;
                goto LABEL_35;
            case 2:
                if (value_3 < value_4)
                    goto LABEL_35;
                continue;
            case 3:
                if (value_3 >= value_4)
                    goto LABEL_35;
                continue;
            case 4:
                if (value_3 > value_4)
                    goto LABEL_35;
                continue;
            default:
                goto LABEL_35;
            }
        }
    }
    if ((arg_2 & 0x40) != 0) {
        value_10 = AT(uint16, arg_1, 152) & 0x100;
        if (((uint32)0x1C0000LL & (uint32)arg_3) == (uint32)&data_180000) {
            if (value_10 == AT(uint16, arg_1, 152))
                goto LABEL_18;
        } else if (value_10) {
            goto LABEL_18;
        }
    LABEL_35:
        *(uint32 *)(get_current_thread_block() + 7820) = 1150;
        return 0;
    }
LABEL_18:
    value_11 = 0xA00000002LL;
    value_12 = AT(uint32, arg_1, 4);
    value_13 = 1;
    value_14 = AT(uint32, arg_1, 8);
    value_15 = 32;
    value_16 = AT(uint16, arg_1, 148);
    value_17 = 16;
    value_18 = AT(uint16, arg_1, 150);
    value_5 = 0;
    for (j = 2; j != 14; j += 3) {
        value_6 = buffer_1[j];
        if ((arg_2 & value_6) != 0) {
            _BitScanForward(&value_6, value_6);
            if (!value_5)
                value_5 = (arg_3 >> (3 * (uint8)value_6)) & 7;
            value_7 = buffer_1[j + 1];
            value_8 = *(uint32 *)((char *)&value_11 + j * 4);
            if (value_7 != value_8) {
                switch (value_5) {
                case 2u:
                    result = 1;
                    if (value_7 <= value_8)
                        goto LABEL_35;
                    break;
                case 3u:
                    result = 1;
                    if (value_7 < value_8)
                        goto LABEL_35;
                    break;
                case 4u:
                    result = 1;
                    if (value_7 >= value_8)
                        goto LABEL_35;
                    break;
                case 5u:
                    result = 1;
                    if (value_7 > value_8)
                        goto LABEL_35;
                    break;
                default:
                    goto LABEL_35;
                }
                return result;
            }
        }
    }
    if (value_5 >= 6)
        goto LABEL_35;
    result = 1;
    value_9 = 43;
    if (!_bittest(&value_9, value_5))
        goto LABEL_35;
    return result;
}

// Probably: writes 48 as a length and succeeds.
int64 report_record_length_48(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint32 *pointer_1) {
    if (!pointer_1)
        return 0;
    *pointer_1 = 48;
    return 1;
}

// Reports that the process is not under WOW64.
int64 IsWow64Process(int64 arg_1, uint32 *pointer_1) {
    if (!pointer_1)
        return refuse_missing_wow64_output();
    *pointer_1 = 0;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_wow64_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Reports a native x64 machine.
int64 IsWow64Process2(int64 arg_1, uint16 *pointer_1, uint16 *pointer_2) {
    int64 result;

    if (!pointer_1)
        return refuse_missing_machine_output();
    *pointer_1 = 0;
    result = 1;
    if (pointer_2)
        *pointer_2 = -31132;
    return result;
}

// Fails with invalid parameter.
int64 refuse_missing_machine_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns the wide computer name GAMEPC.
int64 GetComputerNameW(int64 arg_1, uint32 *pointer_1, int64 arg_2) {
    int64 i;

    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if (!arg_1 || *pointer_1 < 7u) {
        *pointer_1 = 7;
        *(uint32 *)(get_current_thread_block() + 7820) = 111;
        return 0;
    }
    for (i = 0; i != 7; ++i)
        *(uint16 *)(arg_1 + 2 * i) = aGamepc[i];
    *pointer_1 = 6;
    return 1;
}

// Returns the narrow computer name GAMEPC.
int64 GetComputerNameA(uint32 *pointer_1, uint32 *pointer_2) {
    if (!pointer_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if (!pointer_1 || *pointer_2 < 7u) {
        *pointer_2 = 7;
        *(uint32 *)(get_current_thread_block() + 7820) = 111;
        return 0;
    }
    *(uint32 *)((char *)pointer_1 + 3) = (uint32)0x435045LL;
    *pointer_1 = 1162690887;
    *pointer_2 = 6;
    return 1;
}

// Returns a wide computer or domain name by kind.
int64 GetComputerNameExW(int64 arg_1, uint16 *pointer_1, uint32 *pointer_2) {
    int64 result;
    int value_1;

    if ((uint32)arg_1 <= 7 && pointer_2) {
        if ((arg_1 & 0x80000003) == 2) {
            if (pointer_1 && *pointer_2) {
                *pointer_1 = 0;
                *pointer_2 = 0;
                return 1;
            }
            *pointer_2 = 1;
        } else {
            value_1 = GetComputerNameW(pointer_1, pointer_2, pointer_2);
            result = 1;
            if (value_1)
                return result;
        }
        *(uint32 *)(get_current_thread_block() + 7820) = 234;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
    }
    return 0;
}

// Returns a narrow computer or domain name by kind.
int64 GetComputerNameExA(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    if ((uint32)arg_1 > 7 || !pointer_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if ((arg_1 & 0x80000003) != 2) {
        if (pointer_1 && *pointer_2 >= 7u) {
            *(uint32 *)((char *)pointer_1 + 3) = (uint32)0x435045LL;
            *pointer_1 = 1162690887;
            *pointer_2 = 6;
            return 1;
        }
        *pointer_2 = 7;
        *(uint32 *)(get_current_thread_block() + 7820) = 111;
        goto LABEL_12;
    }
    if (!pointer_1 || !*pointer_2) {
        *pointer_2 = 1;
    LABEL_12:
        *(uint32 *)(get_current_thread_block() + 7820) = 234;
        return 0;
    }
    *(uint8 *)pointer_1 = 0;
    *pointer_2 = 0;
    return 1;
}

// Fills fixed processor information records.
int64 GetLogicalProcessorInformation(int64 arg_1, uint32 *pointer_1, int64 arg_2) {
    int64 value_1, i;

    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if (!arg_1 || *pointer_1 <= 0xDFu) {
        *pointer_1 = 224;
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    *pointer_1 = 224;
    *(uint64 *)arg_1 = 1;
    AT(uint128, arg_1, 8) = 0;
    AT(uint64, arg_1, 24) = 0;
    value_1 = arg_1 + 32;
    for (i = 0; i != 36; i += 12) {
        *(uint64 *)value_1 = 1;
        AT(uint32, value_1, 8) = 2;
        AT(uint128, value_1, 12) = 0;
        AT(uint32, value_1, 28) = 0;
        AT(uint32, value_1, 24) = *(uint32 *)((char *)&windows_kernel_data_1bbfe0 + i + 8);
        AT(uint64, value_1, 16) = *(uint64 *)((char *)&windows_kernel_data_1bbfe0 + i);
        value_1 += 32;
    }
    *(uint64 *)value_1 = 1;
    AT(uint32, value_1, 8) = 2;
    AT(uint128, value_1, 12) = 0;
    AT(uint32, value_1, 28) = 0;
    AT(uint32, value_1, 24) = 0;
    AT(uint64, value_1, 16) = 0x80000000401003LL;
    AT(uint64, value_1, 32) = 1;
    AT(uint32, value_1, 40) = 1;
    AT(uint128, value_1, 44) = 0;
    AT(uint32, value_1, 60) = 0;
    AT(uint64, value_1, 64) = 1;
    AT(uint32, value_1, 72) = 3;
    AT(uint128, value_1, 76) = 0;
    AT(uint32, value_1, 92) = 0;
    return 1;
}

// Fills extended processor topology records.
int64 GetLogicalProcessorInformationEx(uint64 arg_1, int64 arg_2, uint32 *pointer_1) {
    int value_1;
    uint32 value_2, value_3, value_4, value_5, value_6, value_7;
    int64 i, result;

    value_1 = 87;
    if (!pointer_1 || (uint32)arg_1 >= 5 && (uint32)arg_1 != 0xFFFF)
        goto LABEL_39;
    value_2 = 0;
    value_3 = 0;
    if (arg_2)
        value_3 = *pointer_1;
    if (!(uint32)arg_1 || (uint32)arg_1 == 0xFFFF) {
        value_2 = 48;
        if (value_3 >= 0x30) {
            *(uint128 *)arg_2 = 0;
            AT(uint128, arg_2, 16) = 0;
            AT(uint128, arg_2, 32) = 0;
            AT(uint32, arg_2, 4) = 48;
            AT(uint16, arg_2, 30) = 1;
            AT(uint64, arg_2, 32) = 1;
        }
    }
    for (i = 0; i != 36; i += 12) {
        if ((uint32)arg_1 == 0xFFFF || (uint32)arg_1 == 2) {
            if (value_2 + 56 <= value_3) {
                *(uint128 *)(arg_2 + value_2 + 36) = 0;
                *(uint128 *)(arg_2 + value_2 + 20) = 0;
                *(uint32 *)(arg_2 + value_2 + 52) = 0;
                AT(uint64, arg_2, value_2) = 0x3800000002LL;
                *(uint64 *)(arg_2 + value_2 + 8) = *(uint64 *)((char *)&windows_kernel_data_1bbfe0 + i);
                *(uint32 *)(arg_2 + value_2 + 16) = *(uint32 *)((char *)&windows_kernel_data_1bbfe0 + i + 8);
                *(uint16 *)(arg_2 + value_2 + 38) = 1;
                *(uint64 *)(arg_2 + value_2 + 40) = 1;
            }
            value_2 += 56;
        }
    }
    if ((uint32)arg_1 == 0xFFFF || (uint32)arg_1 == 2) {
        value_4 = value_2 + 56;
        if (value_2 + 56 <= value_3) {
            *(uint128 *)(arg_2 + value_2 + 36) = 0;
            *(uint32 *)(arg_2 + value_2 + 52) = 0;
            *(uint128 *)(arg_2 + value_2 + 20) = 0;
            AT(uint64, arg_2, value_2) = 0x3800000002LL;
            *(uint64 *)(arg_2 + value_2 + 8) = 0x80000000401003LL;
            *(uint32 *)(arg_2 + value_2 + 16) = 0;
            *(uint16 *)(arg_2 + value_2 + 38) = 1;
            *(uint64 *)(arg_2 + value_2 + 40) = 1;
        }
    } else {
        value_4 = value_2;
    }
    if ((uint32)arg_1 == 0xFFFF || (uint32)arg_1 == 1) {
        value_5 = value_4 + 48;
        if (value_4 + 48 <= value_3) {
            *(uint128 *)(arg_2 + value_4 + 24) = 0;
            *(uint128 *)(arg_2 + value_4 + 8) = 0;
            *(uint64 *)(arg_2 + value_4 + 40) = 0;
            AT(uint64, arg_2, value_4) = 0x3000000001LL;
            *(uint16 *)(arg_2 + value_4 + 30) = 1;
            *(uint64 *)(arg_2 + value_4 + 32) = 1;
        }
    } else {
        value_5 = value_4;
    }
    if ((uint32)arg_1 == 0xFFFF || (uint32)arg_1 == 3) {
        value_6 = value_5 + 48;
        if (value_5 + 48 <= value_3) {
            *(uint128 *)(arg_2 + value_5 + 24) = 0;
            *(uint128 *)(arg_2 + value_5 + 8) = 0;
            *(uint64 *)(arg_2 + value_5 + 40) = 0;
            AT(uint64, arg_2, value_5) = 0x3000000003LL;
            *(uint16 *)(arg_2 + value_5 + 30) = 1;
            *(uint64 *)(arg_2 + value_5 + 32) = 1;
        }
    } else {
        value_6 = value_5;
    }
    if ((uint32)arg_1 == 0xFFFF || (uint32)arg_1 == 4) {
        value_7 = value_6 + 80;
        if (value_6 + 80 <= value_3) {
            *(uint128 *)(arg_2 + value_6 + 9) = 0;
            *(uint128 *)(arg_2 + value_6 + 25) = 0;
            *(uint128 *)(arg_2 + value_6 + 56) = 0;
            *(uint128 *)(arg_2 + value_6 + 41) = 0;
            AT(uint64, arg_2, value_6) = 0x5000000004LL;
            *(uint8 *)(arg_2 + value_6 + 10) = 1;
            *(uint8 *)(arg_2 + value_6 + 8) = 1;
            *(uint16 *)(arg_2 + value_6 + 32) = 257;
            *(uint64 *)(arg_2 + value_6 + 72) = 1;
        }
    } else {
        value_7 = value_6;
    }
    *pointer_1 = value_7;
    result = 1;
    value_1 = 122;
    if (value_7 > value_3) {
    LABEL_39:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    return result;
}

// Probably: system query that returns zero.
int64 report_zero_node_value(void) {
    return 0;
}

// Probably: writes zero through a pointer if given.
void clear_optional_output(uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
}

// Reports node zero as highest.
int64 GetNumaHighestNodeNumber(uint32 *pointer_1) {
    if (!pointer_1)
        return refuse_missing_node_output();
    *pointer_1 = 0;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_node_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Reports process and system masks of 1.
int64 GetProcessAffinityMask(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2) {
    if (!pointer_1 || !pointer_2)
        return refuse_missing_affinity_output();
    *pointer_2 = 1;
    *pointer_1 = 1;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_affinity_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: clears the last error and succeeds.
int64 SetProcessAffinityMask(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return 1;
}

// Succeeds only for the current process handle.
int64 check_current_process_handle(int64 arg_1) {
    if (arg_1 == -1)
        return 1;
    else
        return refuse_foreign_process_handle();
}

// Fails with invalid handle.
int64 refuse_foreign_process_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Returns the processor cycle counter.
int64 QueryProcessCycleTime(int64 arg_1, uint64 *pointer_1) {
    if (!pointer_1)
        return refuse_missing_cycle_output();
    *pointer_1 = __rdtsc();
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_cycle_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

extern _UNKNOWN inside_bcbf7;

// Stores the system time count if a pointer is given. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 QueryInterruptTime(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_bcbf7);
    return store_interrupt_time((int64 *)arg_1);
}

// Writes the clock in 100 ns units.
int64 store_interrupt_time(int64 *pointer_1) {
    int64 result;

    result = 10 * get_mod_microsecond_counter();
    *pointer_1 = result;
    return result;
}

// Checks the pointer and returns the clock.
int64 QueryUnbiasedInterruptTime(int64 arg_1) {
    if (arg_1)
        return store_unbiased_interrupt_time((uint64 *)arg_1);
    else
        return 0;
}

// Writes the clock in 100 ns units and succeeds.
int64 store_unbiased_interrupt_time(uint64 *pointer_1) {
    *pointer_1 = 10 * get_mod_microsecond_counter();
    return 1;
}

// Reports idle, kernel and user time as half the clock.
int64 GetSystemTimes(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    uint64 value_1;

    value_1 = 10 * get_mod_microsecond_counter();
    if (pointer_1)
        *pointer_1 = value_1 >> 1;
    if (pointer_2)
        *pointer_2 = value_1 >> 1;
    if (pointer_3)
        *pointer_3 = value_1 >> 1;
    return 1;
}

// Probably: fills a fixed 56 byte system description.
int64 fill_system_information_record(uint64 *pointer_1) {
    int64 result;

    if (pointer_1) {
        *pointer_1 = 0x4B00000038LL;
        pointer_1[1] = 0x400000000LL;
        pointer_1[2] = 0x100000000LL;
        pointer_1[3] = 0x400000000LL;
        pointer_1[4] = 0x100000000LL;
        pointer_1[5] = 0x800000000000LL;
        result = 0x7F0000000000LL;
        pointer_1[6] = 0x7F0000000000LL;
    }
    return result;
}

// Fills a narrow process entry for game.exe.
int64 Process32First(int64 arg_1, uint32 *pointer_1) {
    int value_1;
    uint64 value_2;
    int64 value_3, result;
    char value_4;

    if (!look_up_handle_object(arg_1)) {
        value_1 = 6;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    value_1 = 87;
    if (!pointer_1)
        goto LABEL_8;
    value_2 = *pointer_1;
    if (value_2 < 0x130)
        goto LABEL_8;
    value_3 = 0;
    memset();
    *pointer_1 = value_2;
    result = 1;
    pointer_1[2] = 1;
    pointer_1[7] = 1;
    pointer_1[9] = 8;
    value_4 = 103;
    do {
        *((uint8 *)pointer_1 + value_3 + 44) = value_4;
        value_4 = ((char *)&aGameExe)[++value_3];
    } while (value_3 != 8);
    return result;
}

// Fills a wide process entry for game.exe.
int64 Process32FirstW(int64 arg_1, uint32 *pointer_1) {
    int value_1;
    uint64 value_2;
    int64 value_3, result;
    char value_4;

    if (!look_up_handle_object(arg_1)) {
        value_1 = 6;
    LABEL_8:
        *(uint32 *)(get_current_thread_block() + 7820) = value_1;
        return 0;
    }
    value_1 = 87;
    if (!pointer_1)
        goto LABEL_8;
    value_2 = *pointer_1;
    if (value_2 < 0x234)
        goto LABEL_8;
    value_3 = 0;
    memset();
    *pointer_1 = value_2;
    result = 1;
    pointer_1[2] = 1;
    pointer_1[7] = 1;
    pointer_1[9] = 8;
    value_4 = 103;
    do {
        *((uint16 *)pointer_1 + value_3 + 22) = value_4;
        value_4 = ((char *)&aGameExe)[++value_3];
    } while (value_3 != 8);
    return result;
}

// Reports that there are no more processes.
int64 Process32Next(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 18;
    return 0;
}

// Returns a list with the single process id 1.
int64 EnumProcesses(uint32 *pointer_1, int64 arg_1, uint32 *pointer_2) {
    int64 result;

    if (!pointer_1 || !pointer_2)
        return refuse_missing_process_list();
    *pointer_2 = 0;
    result = 1;
    if ((uint32)arg_1 >= 4) {
        *pointer_1 = 1;
        *pointer_2 = 4;
    }
    return result;
}

// Fails with invalid parameter.
int64 refuse_missing_process_list(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: returns success only.
int64 report_query_success(void) {
    return 1;
}

// Reports session 1 for process 1.
int64 ProcessIdToSessionId(int64 arg_1, uint32 *pointer_1) {
    if ((uint32)arg_1 != 1 || !pointer_1)
        return refuse_unknown_process_id();
    *pointer_1 = 1;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_unknown_process_id(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Reports mains power and no battery data.
int64 GetSystemPowerStatus(int64 arg_1) {
    if (!arg_1)
        return refuse_missing_power_output();
    *(uint64 *)arg_1 = -4278222847LL;
    AT(uint32, arg_1, 8) = -1;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_power_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: creates a manual reset event that starts unsignalled.
int64 create_unsignalled_notification_event(char *text_1, int64 arg_1) {
    int64 (*value_1)(char *, int64, int64, uint64, uint64, uint64);

    if (windows_kernel_byte_3d7a98 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint64, uint64, uint64))windows_kernel_long_3d7a90;
    } else {
        text_1 = aCreateeventw;
        value_1 = (int64 (*)(char *, int64, int64, uint64, uint64, uint64))find_builtin_windows_function(aCreateeventw);
        windows_kernel_long_3d7a90 = (int64)value_1;
        windows_kernel_byte_3d7a98 = 1;
    }
    return value_1(text_1, arg_1, 1, 0, 0, 0);
}

// Stores the execution state flags and returns them.
int64 SetThreadExecutionState(int arg_1) {
    int64 result;

    result = (uint32)windows_kernel_int_1f26b0;
    if (arg_1 < 0)
        windows_kernel_int_1f26b0 = arg_1;
    return result;
}

// Reports that the process has no package.
int64 GetCurrentPackageFullName(uint32 *pointer_1) {
    if (!pointer_1)
        return 87;
    *pointer_1 = 0;
    return 15700;
}

// Reports that a process has no package.
int64 GetPackageFullName(int64 arg_1, uint32 *pointer_1) {
    if (!pointer_1)
        return 87;
    *pointer_1 = 0;
    return 15700;
}

// Reports that the process is in no job.
int64 IsProcessInJob(int64 arg_1, uint32 *pointer_1) {
    if (!pointer_1)
        return refuse_missing_job_output();
    *pointer_1 = 0;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_job_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: fails with access denied.
int64 refuse_call_access_denied(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Probably: succeeds when the third argument is not null.
int64 accept_nonnull_setting(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    if (arg_3) {
        memset();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Fails with not supported.
int64 refuse_call_not_supported(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Probably: empty routine.
void do_nothing_system_call(void) {
    ;
}

// Looks up ExitProcess once and calls it with a fail-fast status code.
int64 fail_fast_exit_process(char *text_1, int64 arg_1, int64 arg_2) {
    int64 (*value_1)(char *, int64, int64, int64);

    if (windows_kernel_byte_3d7aa8 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, int64))windows_kernel_long_3d7aa0;
    } else {
        text_1 = aExitprocess;
        value_1 = (int64 (*)(char *, int64, int64, int64))find_builtin_windows_function(aExitprocess);
        windows_kernel_long_3d7aa0 = (int64)value_1;
        windows_kernel_byte_3d7aa8 = 1;
    }
    return value_1(text_1, arg_1, arg_2, 3221227010LL);
}

// Sets last error 1314 (privilege not held) and returns false.
int64 fail_with_privilege_not_held(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 1314;
    return 0;
}

// Returns a table of exported kernel32 functions.
char ***get_kernel_misc_export_table(void) {
    return &windows_kernel_pointer_1f33b0;
}

// Compares two file times.
int64 compare_file_time(uint64 *pointer_1, uint64 *pointer_2) {
    int64 result;

    result = 0xFFFFFFFFLL;
    if (*pointer_1 >= *pointer_2)
        return *pointer_1 > *pointer_2;
    return result;
}

// Fills processor type, page size, address range and processor count.
int64 get_system_info(int64 arg_1) {
    int64 result;

    *(uint64 *)arg_1 = 0x100000000009LL;
    AT(uint64, arg_1, 8) = 0x10000;
    result = 0x7FFFFFFEFFFFLL;
    AT(uint64, arg_1, 16) = 0x7FFFFFFEFFFFLL;
    AT(uint64, arg_1, 24) = 1;
    AT(uint128, arg_1, 32) = windows_kernel_block_16b990;
    return result;
}

// Returns the current time as a Windows file time.
int64 get_system_time_as_file_time(int64 *pointer_1) {
    int64 result;

    throttle_busy_polling_thread();
    snprintf_import();
    result = 116444736000000000LL;
    *pointer_1 = 116444736000000000LL;
    return result;
}

// Reports ten million ticks per second.
int64 query_performance_frequency(uint64 *pointer_1) {
    *pointer_1 = 10000000;
    return 1;
}

// Returns a counter in 100 ns units since first use.
int64 query_performance_counter(uint64 *pointer_1) {
    throttle_busy_polling_thread();
    if (!windows_kernel_byte_3d8300) {
        windows_kernel_long_3d82f8 = get_mod_microsecond_counter();
        windows_kernel_byte_3d8300 = 1;
    }
    *pointer_1 = 10 * (get_mod_microsecond_counter() - windows_kernel_long_3d82f8) + 36000000000LL;
    return 1;
}

// Returns the millisecond tick count.
int64 get_tick_count(void) {
    throttle_busy_polling_thread();
    return (uint32)get_mod_tick_count();
}

// Returns the millisecond tick count for the 64-bit call.
int64 get_tick_count_64(void) {
    throttle_busy_polling_thread();
    return get_mod_tick_count();
}

// Stub that returns zero.
int64 return_zero_kernel_stub(void) {
    return 0;
}

// Returns the thread's last error.
int64 get_last_error(void) {
    return *(uint32 *)(get_current_thread_block() + 7820);
}

// Stores the thread's last error.
int64 set_last_error(int arg_1) {
    int64 result;

    result = get_current_thread_block();
    AT(uint32, result, 7820) = arg_1;
    return result;
}

// Returns the pseudo handle of the process.
int64 get_current_process(void) {
    return -1;
}

// Stub that reports success.
int64 return_true_kernel_stub(void) {
    return 1;
}

// Reports the process as still running.
int64 get_exit_code_process(int64 arg_1, uint32 *pointer_1) {
    *pointer_1 = 259;
    return 1;
}

// Logs that the mod closes the game and ends it.
void __noreturn terminate_process(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    write_log_line_cc1cc("the mod closes the game (code %#x)", arg_2);
    if (!arg_2)
        note_game_ended_itself();
    BUG();
}

// Logs the exit code a mod passed and ends the game.
void __noreturn exit_process(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    write_log_line_cc1cc("the mod closes the game (code %#x)", arg_1);
    if (!arg_1)
        note_game_ended_itself();
    BUG();
}

// Returns the pointer unchanged.
int64 encode_pointer(int64 arg_1) {
    return arg_1;
}

// Fills an empty startup information structure.
void get_startup_info(int64 arg_1) {
    AT(uint128, arg_1, 84) = 0;
    AT(uint128, arg_1, 68) = 0;
    AT(uint128, arg_1, 52) = 0;
    AT(uint128, arg_1, 36) = 0;
    AT(uint128, arg_1, 20) = 0;
    AT(uint128, arg_1, 4) = 0;
    AT(uint32, arg_1, 100) = 0;
    *(uint32 *)arg_1 = 104;
}

// Returns game.exe as the command line.
char *get_command_line_ansi(void) {
    return aGameExe;
}

// Returns game.exe as the wide command line.
int16 *get_command_line_wide(void) {
    return aGameExe_2;
}

// Answers processor feature queries from a fixed bit mask.
int64 is_processor_feature_present(uint64 arg_1) {
    int64 value_1;

    value_1 = 0x1F110027748LL;
    return ((uint32)arg_1 < 0x40) & _bittest64(&value_1, arg_1);
}

// Stub that returns zero.
int64 return_false_debugger_stub(void) {
    return 0;
}

// Second stub that returns zero.
int64 return_zero_process_stub(void) {
    return 0;
}

// Converts DOS date and time words to a file time.
int64 PC_CALL DosDateTimeToFileTime(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint16 buffer_1[6];

    buffer_1[0] = ((uint16)arg_1 >> 9) + 1980;
    buffer_1[1] = ((uint16)arg_1 >> 5) & 0xF;
    buffer_1[2] = 0;
    buffer_1[3] = arg_1 & 0x1F;
    buffer_1[4] = (uint16)arg_2 >> 11;
    buffer_1[5] = ((uint16)arg_2 >> 5) & 0x3F;
    value_1 = (2 * (uint8)arg_2) & 0x3E;
    return system_time_to_file_time((const char *)buffer_1, (uint64 *)arg_3);
}

// Validates a calendar time and converts it to a file time.
int64 system_time_to_file_time(const char *text_1, uint64 *pointer_1) {
    uint32 value_1, value_2;
    uint64 value_3, value_4, value_5, value_6;

    if (text_1 && pointer_1 && *(uint16 *)text_1 >= 0x641uLL && (value_1 = *((uint16 *)text_1 + 1), *((uint16 *)text_1 + 1)) &&
        (uint16)value_1 <= 0xCu && (value_2 = *((uint16 *)text_1 + 3), *((uint16 *)text_1 + 3)) && (uint16)value_2 <= 0x1Fu &&
        (value_3 = *((uint16 *)text_1 + 4), value_3 <= 0x17) && (value_4 = *((uint16 *)text_1 + 5), value_4 <= 0x3B) &&
        (value_5 = *((uint16 *)text_1 + 6), value_5 <= 0x3B) && (value_6 = *((uint16 *)text_1 + 7), value_6 < 0x3E8)) {
        *pointer_1 = 10000 * (value_6 + 1000 * (86400 * count_days_from_date(*(uint16 *)text_1, value_1, value_2) + value_5 +
                                                3600 * value_3 + 60 * value_4));
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Computes the day number of a year, month and day.
uint64 count_days_from_date(int64 arg_1, uint32 arg_2, uint32 arg_3) {
    int64 value_1;
    uint32 value_2;

    value_1 = arg_1 - (arg_2 < 3);
    value_2 = arg_2 - 3;
    if (arg_2 < 3)
        value_2 = arg_2 + 9;
    return 365 * (uint32)(value_1 % 400) + ((uint32)(value_1 % 400) >> 2) + (153 * value_2 + 2) / 5uLL + 146097 * (value_1 / 400) + arg_3 -
           (uint32)(value_1 % 400) / 0x64uLL - 584695;
}

// Stores the current time into a SYSTEMTIME. Careful: this C does not know where the original gets rdx from; the
// ELF uses the exact code.
int64 get_system_time(int64 *pointer_1) {
    int64 value_1, value_2, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = get_local_time_value((char *)pointer_1, value_2, value_1);
    *pointer_1 = result;
    return result;
}

// Gets the current time through GetLocalTime.
int64 get_local_time_value(char *text_1, int64 arg_1, int64 arg_2) {
    int128 value_2;
    void (*value_1)(char *, int128 *, int64, int128 *);

    if (windows_kernel_byte_3d8310 == 1) {
        value_1 = (void (*)(char *, int128 *, int64, int128 *))windows_kernel_long_3d8308;
    } else {
        text_1 = aGetlocaltime;
        value_1 = (void (*)(char *, int128 *, int64, int128 *))find_builtin_windows_function(aGetlocaltime);
        windows_kernel_long_3d8308 = (int64)value_1;
        windows_kernel_byte_3d8310 = 1;
    }
    value_2 = 0;
    value_1(text_1, &value_2, arg_2, &value_2);
    return value_2;
}

// Splits a file time into calendar fields.
int64 file_time_to_system_time(int64 arg_1, uint16 *pointer_1) {
    int64 value_1, value_6;
    uint64 value_2, value_3, value_4, value_5, value_12;
    uint32 value_7, value_8, value_10, value_11;
    int value_9;

    if (arg_1 && pointer_1 && (value_1 = *(uint64 *)arg_1, value_1 >= 0)) {
        value_2 = value_1 / 0x2710uLL;
        value_3 = value_1 / 0xC92A69C000uLL;
        value_4 = value_2 - 86400000 * ((uint64)((0x31B5D43AFE99FLL * (uint128)value_2) >> 64) >> 12);
        value_5 = (15051803 * (uint64)(uint32)((uint32)0x8EBF6LL + value_3)) >> 41;
        value_6 = (uint32)((uint32)0x8EBF6LL + value_3 - 146097 * value_5);
        value_7 = ((uint32)value_6 < (uint32)0x23AB0LL) + value_6 + ((uint32)((uint64)(470373 * value_6) >> 32) >> 2) -
                  ((uint64)(2941759 * value_6) >> 32) - 1;
        value_8 = value_7 / 0x16D;
        value_9 = -365 * (value_7 / 0x16D) + value_7 / 0x8E94 + value_6 - value_7 / 0x5B4;
        value_10 = (5 * value_9 + 2) / 0x99u;
        value_11 = value_10 + 3;
        if ((uint32)(5 * value_9 + 2) >= 0x5FA)
            value_11 = value_10 - 9;
        value_12 = (68719477 * value_4) >> 36;
        *pointer_1 = (value_11 < 3) + value_8 + 400 * value_5;
        pointer_1[1] = value_11;
        pointer_1[2] = -7 * ((613566757 * (uint64)(uint32)(value_3 + 1)) >> 32) + value_3 + 1;
        pointer_1[3] = value_9 - (153 * value_10 + 2) / 5 + 1;
        pointer_1[4] = (39093747 * value_4) >> 47;
        pointer_1[5] = ((uint32)((146601551 * value_4) >> 32) >> 11) -
                       60 * ((uint16)((2185 * ((uint32)((146601551 * value_4) >> 32) >> 11)) >> 16) >> 1);
        pointer_1[6] = value_12 - 60 * ((71582789 * value_12) >> 32);
        pointer_1[7] = value_4 - 1000 * value_12;
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Converts a UTC time to local time of a time zone. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 convert_utc_to_zone_time(void *pointer_1, uint16 *pointer_2, int64 arg_1) {
    int time_zone_bias;
    int *pointer_3;
    uint64 buffer_1[4];

    if (!(uint32)system_time_to_file_time((const char *)pointer_2, buffer_1))
        return 0;
    pointer_3 = (int *)&windows_kernel_data_1bc220;
    if (pointer_1)
        pointer_3 = (int *)pointer_1;
    time_zone_bias = get_time_zone_bias(pointer_3, buffer_1[0], *pointer_2, 1);
    buffer_1[0] += 600000000LL * -time_zone_bias;
    return file_time_to_system_time(buffer_1, (uint16 *)arg_1);
}

// Returns the standard or daylight bias valid at a given time.
int64 get_time_zone_bias(int *pointer_1, uint64 arg_1, uint16 arg_2, char arg_3) {
    int64 value_1, value_3;
    uint64 transition_time, value_4, value_5, transition_time_2;
    int value_2;
    bool value_6;

    if (*((uint16 *)pointer_1 + 35) && *((uint16 *)pointer_1 + 77)) {
        transition_time_2 = compute_transition_time((int128 *)(pointer_1 + 38), arg_2);
        value_1 = 600000000 * (*pointer_1 + (int64)pointer_1[21]);
        transition_time = compute_transition_time((int128 *)(pointer_1 + 17), arg_2);
        value_2 = pointer_1[42];
        value_3 = 600000000LL * (value_2 + *pointer_1);
        if (!arg_3) {
            value_1 = 0;
            value_3 = 0;
        }
        value_4 = transition_time_2 + value_1;
        value_5 = transition_time + value_3;
        if (value_4 >= value_5)
            value_6 = value_5 > arg_1 || value_4 <= arg_1;
        else
            value_6 = value_5 > arg_1 && value_4 <= arg_1;
        if (!value_6)
            value_2 = pointer_1[21];
        return (uint32)(*pointer_1 + value_2);
    } else {
        return (uint32)*pointer_1;
    }
}

// Turns a time zone transition rule into a file time for a year.
uint64 compute_transition_time(int128 *pointer_1, uint16 arg_1) {
    uint32 value_1, value_2, value_4;
    uint64 value_3, value_7, value_9, value_10, value_11;
    int64 value_5, value_6, value_8, value_12, value_13;
    int128 wide_1;
    uint64 buffer_1[4];

    wide_1 = *pointer_1;
    buffer_1[0] = 0;
    if (*(uint16 *)pointer_1) {
        system_time_to_file_time((const char *)&wide_1, buffer_1);
        return buffer_1[0];
    } else {
        value_1 = *((uint16 *)pointer_1 + 1);
        value_2 = value_1 + 9;
        value_3 = JOIN64(arg_1, value_1) - 3;
        value_4 = value_1 + 9;
        if (value_1 >= 3)
            value_4 = value_1 - 3;
        value_5 = (uint32)(HIGH_INT32(value_3) % 400);
        value_6 = (uint32)(365 * value_5);
        value_7 = 1374389535 * value_5;
        value_8 = (uint32)value_5 >> 2;
        value_9 = value_7 >> 37;
        value_10 = 146097LL * (uint32)(HIGH_INT32(value_3) / 400) + (153 * value_4 + 2) / 5uLL;
        if (value_1 == 12) {
            value_11 = 365 * (arg_1 - 400 * ((uint32)(2622 * (arg_1 >> 4)) >> 16)) + 146097LL * ((uint32)(2622 * (arg_1 >> 4)) >> 16) +
                       ((arg_1 - 400 * ((uint32)(2622 * (arg_1 >> 4)) >> 16)) >> 2) -
                       (arg_1 - 400 * ((uint32)(2622 * (arg_1 >> 4)) >> 16)) / 0x64uLL - 584388;
        } else {
            if ((uint16)value_1 >= 2u)
                value_2 = value_1 - 3;
            value_11 = (uint32)(365 * ((arg_1 - ((uint16)value_1 < 2u)) % 400)) + ((uint32)((arg_1 - ((uint16)value_1 < 2u)) % 400) >> 2) +
                       146097LL * (uint32)((arg_1 - ((uint16)value_1 < 2u)) / 400) + (153 * value_2 + 155) / 5uLL -
                       (uint32)((arg_1 - ((uint16)value_1 < 2u)) % 400) / 0x64uLL - 584694;
        }
        value_12 =
            ((uint32) * ((uint16 *)pointer_1 + 2) + 7 * (((int)value_6 + (int)value_10 + (int)value_8 - (int)value_9 - 584694 + 1) / 7) -
             ((uint32)value_6 + (uint32)value_10 + (uint32)value_8 - (uint32)value_9 - 584694 + 1) + 7) %
                7 +
            value_8 + value_6 + 7LL * *((uint16 *)pointer_1 + 3) + value_10;
        value_13 = value_11 - 1;
        if ((int64)(value_12 - value_9 - 584701) < value_13)
            value_13 = value_12 - value_9 - 584701;
        return 600000000 * (1440 * (value_12 - value_9 - 7 * ((value_12 - (value_9 + value_13) - 584695) / 7) - 584701) +
                            60LL * *((uint16 *)pointer_1 + 4) + *((uint16 *)pointer_1 + 5));
    }
}

// Converts a time zone local time back to UTC. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 convert_zone_time_to_utc(void *pointer_1, uint16 *pointer_2, int64 arg_1) {
    int time_zone_bias;
    int *pointer_3;
    uint64 buffer_1[4];

    if (!(uint32)system_time_to_file_time((const char *)pointer_2, buffer_1))
        return 0;
    pointer_3 = (int *)&windows_kernel_data_1bc220;
    if (pointer_1)
        pointer_3 = (int *)pointer_1;
    time_zone_bias = get_time_zone_bias(pointer_3, buffer_1[0], *pointer_2, 0);
    buffer_1[0] += 600000000LL * time_zone_bias;
    return file_time_to_system_time(buffer_1, (uint16 *)arg_1);
}

// Copies a file time unchanged.
int64 copy_file_time_to_local(uint64 *pointer_1, uint64 *pointer_2) {
    *pointer_2 = *pointer_1;
    return 1;
}

// Fills an empty time zone and returns zero.
int64 get_time_zone_information(int64 arg_1) {
    memcpy_import();
    return 0;
}

// Probably: stub that returns 259.
int64 return_status_259(void) {
    return 259;
}

// Sets privilege not held and returns false.
int64 refuse_set_time(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 1314;
    return 0;
}

// Converts a file time to DOS date and time words.
int64 file_time_to_dos_date_time(int64 arg_1, uint16 *pointer_1, uint16 *pointer_2) {
    uint16 buffer_1[16];

    if ((uint32)file_time_to_system_time(arg_1, buffer_1) && buffer_1[0] >= 0x7BCu && buffer_1[0] < 0x83Cu) {
        *pointer_1 = buffer_1[3] | ((buffer_1[0] << 9) - 30720) | (32 * buffer_1[1]);
        *pointer_2 = (buffer_1[4] << 11) | (32 * buffer_1[5]) | (buffer_1[6] >> 1);
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Creates a module snapshot; process and thread lists are not supported.
int64 create_toolhelp_snapshot(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    uint64 malloc_2;
    int64 malloc_3;

    if ((arg_1 & 0x18) != 0) {
        malloc_2 = malloc(32);
        if (malloc_2) {
            AT(uint128, malloc_2, 8) = 0;
            AT(uint64, malloc_2, 24) = 0;
            *(uint64 *)malloc_2 = 0x156500007LL;
            malloc_3 = malloc_2;
            if (store_object_in_free_slot(malloc_2))
                return find_handle_of_object(malloc_3);
            free();
        }
    }
    write_log_line_cc1cc("list of processes or threads: not supported (%#x)", arg_1);
    return -1;
}

// Stub that returns zero.
int64 return_zero_com_stub(void) {
    return 0;
}

// Clears the output and returns class not registered.
int64 fail_create_com_object(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147746132LL;
}

// Sets invalid handle and returns false.
int64 fail_with_invalid_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Succeeds if the handle is known, else sets invalid handle.
int64 check_process_handle_valid(int64 arg_1) {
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

// Sets not supported and returns false.
int64 fail_not_supported_d33f8(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Clears the output and returns access denied status.
int64 deny_native_open_call(uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 3221225506LL;
}

// Compares two 16-byte identifiers.
int64 is_equal_guid(const Vec128 *pointer_1, const Vec128 *pointer_2) {
    Vec128 vector_1;

    vector_1 = mm_xor_si128(mm_loadu_si128(pointer_2), mm_loadu_si128(pointer_1));
    return mm_testz_si128(vector_1, vector_1);
}

// Returns the table of exported process, registry and network functions.
char ***get_refused_functions_export_table(void) {
    return &windows_kernel_pointer_1f6288;
}

// Refuses to start a program and logs it.
int64 PC_CALL CreateProcessA(int64 arg_1, int64 arg_2) {
    int64 retaddr, value_1;

    if (value_1) {
        *(uint128 *)value_1 = 0;
        AT(uint64, value_1, 16) = 0;
    }
    log_refused_program_start((const char *)arg_1, (const char *)arg_2, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Refuses to start a program and logs it.
int64 PC_CALL CreateProcessW(int64 arg_1, int64 arg_2) {
    int64 retaddr, value_1;

    if (value_1) {
        *(uint128 *)value_1 = 0;
        AT(uint64, value_1, 16) = 0;
    }
    log_refused_program_start_wide(arg_1, arg_2, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Refuses to create a named pipe and logs it.
int64 PC_CALL CreateNamedPipeA(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_1 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return -1;
}

// Refuses to create a named pipe and logs it.
int64 PC_CALL CreateNamedPipeW(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_1);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return -1;
}

// Refuses to create an anonymous pipe and logs it.
int64 PC_CALL refuse_create_pipe() {
    int64 retaddr;

    log_refused_action_once(aAPipe, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Reports that the named pipe does not exist.
int64 PC_CALL WaitNamedPipeA() {
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return 0;
}

// Reports that the named pipe does not exist.
int64 PC_CALL WaitNamedPipeW() {
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return 0;
}

// Fails a named pipe call and logs it.
int64 PC_CALL CallNamedPipeA(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];
    uint32 *pointer_1;

    if (pointer_1)
        *pointer_1 = 0;
    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_1 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return 0;
}

// Fails a named pipe call and logs it.
int64 PC_CALL CallNamedPipeW(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];
    uint32 *pointer_1;

    if (pointer_1)
        *pointer_1 = 0;
    convert_wide_name_for_log(buffer_2, arg_1);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 2;
    return 0;
}

// Refuses to start a program and logs it.
int64 PC_CALL CreateProcessAsUserA(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_2, (const char *)arg_3, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Refuses to start a program and logs it.
int64 PC_CALL CreateProcessAsUserW(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 retaddr;

    log_refused_program_start_wide(arg_2, arg_3, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Refuses to start a program and logs it.
int64 PC_CALL WinExec(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_1, (const char *)arg_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 5;
}

// Refuses to open a file or address and logs it.
int64 PC_CALL ShellExecuteA(int64 arg_1, int64 arg_2, int64 arg_3) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_3 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 5;
}

// Refuses to open a file or address and logs it.
int64 PC_CALL ShellExecuteW(int64 arg_1, int64 arg_2, int64 arg_3) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_3);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 5;
}

// Refuses to open and reports access denied.
int64 PC_CALL ShellExecuteExA(int64 arg_1) {
    uint64 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_2, retaddr;
    uint8 buffer_1[200];

    if (arg_1) {
        value_1 = AT(uint64, arg_1, 24);
        wide_7 = 0;
        wide_6 = 0;
        wide_5 = 0;
        wide_4 = 0;
        wide_3 = 0;
        wide_2 = 0;
        wide_1 = 0;
        value_2 = 0;
        if (value_1 >= 0x10000)
            measure_text_length_import();
        measure_text_length_import();
        log_refused_action_once(buffer_1, retaddr);
        AT(uint64, arg_1, 56) = 5;
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
    }
    return 0;
}

// Refuses to open and reports access denied.
int64 PC_CALL ShellExecuteExW(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    if (arg_1) {
        convert_wide_name_for_log(buffer_2, AT(uint64, arg_1, 24));
        measure_text_length_import();
        log_refused_action_once(buffer_1, retaddr);
        AT(uint64, arg_1, 56) = 5;
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
    }
    return 0;
}

// Calls the callback for every resource type in a module, giving wide names.
int64 EnumResourceTypesW(int64 arg_1, uint32 (*pointer_1)(uint8 *, int64 *, int64, int64, int64), int64 arg_2) {
    BOOL value_1;
    uint64 value_2, value_3, value_14;
    bool value_4;
    int64 value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_7;
    uint64 *module;
    uint8 buffer_1[512];

    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_9)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    value_2 = AT(uint16, value_10, 12) + (uint32)AT(uint16, value_10, 14);
    value_3 = (uint64)(value_11 - 16) >> 3;
    value_4 = value_3 < value_2;
    if (value_3 < value_2)
        value_2 = 0;
    value_14 = value_2;
    value_5 = 0;
    if (!value_4)
        value_5 = value_10 + 16;
    value_12 = value_5;
    if (value_4 || !(uint32)value_14) {
    LABEL_19:
        value_1 = value_14 != 0;
        value_7 = 1813;
        if ((uint32)value_14)
            value_7 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_7;
    } else {
        value_13 = (uint32)value_14;
        value_1 = 0;
        value_6 = 0;
        while (1) {
            format_resource_name_wide(buffer_1, &value_9, *(uint32 *)(value_12 + 8 * value_6));
            if (!pointer_1(buffer_1, &value_9, value_8, arg_1, arg_2))
                break;
            if (value_13 == ++value_6)
                goto LABEL_19;
        }
    }
    return value_1;
}

// Turns a resource entry into a wide name or keeps its number.
int64 format_resource_name_wide(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result, value_2, value_3;
    uint64 value_1;
    uint16 buffer_1[264];

    if ((arg_3 & 0x80000000) != 0) {
        value_1 = arg_3 & 0x7FFFFFFF;
        value_2 = AT(uint64, arg_2, 24);
        if (value_2 - 2 >= value_1 && (value_3 = *(uint16 *)(AT(uint64, arg_2, 8) + value_1), (uint16)(value_3 - 256) >= 0xFF01u) &&
            value_2 - value_1 - 2 >= (uint32)(2 * value_3)) {
            memcpy_import();
        } else {
            value_3 = 0;
        }
        buffer_1[value_3] = 0;
        result = memcpy_import();
        AT(uint64, arg_1, 512) = arg_1;
    } else {
        result = arg_3;
        AT(uint64, arg_1, 512) = arg_3;
    }
    return result;
}

// Calls the callback for every resource type in a module, giving narrow names.
int64 EnumResourceTypesA(int64 arg_1, uint32 (*pointer_1)(uint8 *, int64 *, int64, int64, int64), int64 arg_2) {
    BOOL value_1;
    uint64 value_2, value_3, value_14;
    bool value_4;
    int64 value_5, value_6, value_8, value_9, value_10, value_11, value_12, value_13;
    int value_7;
    uint64 *module;
    uint8 buffer_1[256];

    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_9)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    value_2 = AT(uint16, value_10, 12) + (uint32)AT(uint16, value_10, 14);
    value_3 = (uint64)(value_11 - 16) >> 3;
    value_4 = value_3 < value_2;
    if (value_3 < value_2)
        value_2 = 0;
    value_14 = value_2;
    value_5 = 0;
    if (!value_4)
        value_5 = value_10 + 16;
    value_12 = value_5;
    if (value_4 || !(uint32)value_14) {
    LABEL_19:
        value_1 = value_14 != 0;
        value_7 = 1813;
        if ((uint32)value_14)
            value_7 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_7;
    } else {
        value_13 = (uint32)value_14;
        value_1 = 0;
        value_6 = 0;
        while (1) {
            format_resource_name_narrow(buffer_1, &value_9, *(uint32 *)(value_12 + 8 * value_6));
            if (!pointer_1(buffer_1, &value_9, value_8, arg_1, arg_2))
                break;
            if (value_13 == ++value_6)
                goto LABEL_19;
        }
    }
    return value_1;
}

// Turns a resource entry into a narrow name or keeps its number.
int64 format_resource_name_narrow(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 result, value_2, value_3;
    uint64 value_1;
    uint16 malloc_2[264];

    if ((arg_3 & 0x80000000) != 0) {
        value_1 = arg_3 & 0x7FFFFFFF;
        value_2 = AT(uint64, arg_2, 24);
        if (value_2 - 2 >= value_1 && (value_3 = *(uint16 *)(AT(uint64, arg_2, 8) + value_1), (uint16)(value_3 - 256) >= 0xFF01u) &&
            value_2 - value_1 - 2 >= (uint32)(2 * value_3)) {
            memcpy_import();
        } else {
            value_3 = 0;
        }
        malloc_2[value_3] = 0;
        result = convert_utf16_if_no_length(65001, 0, malloc_2, -1);
        if ((int)result <= 0)
            *(uint8 *)arg_1 = 0;
        AT(uint64, arg_1, 256) = arg_1;
    } else {
        result = arg_3;
        AT(uint64, arg_1, 256) = arg_3;
    }
    return result;
}

// Calls the callback for every resource of one type, wide names.
int64 EnumResourceNamesW(int64 arg_1, uint16 *pointer_1, uint32 (*pointer_2)(uint8 *, int64 *, uint16 *, int64, int64, int64),
                         int64 arg_2) {
    BOOL value_1;
    uint64 value_2, value_3, value_6, value_17;
    int value_4;
    int64 value_5, value_7, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16;
    bool value_8;
    uint64 *module;
    uint8 buffer_1[512];
    int buffer_2[11];

    if (!pointer_2) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_11)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    buffer_2[0] = 0;
    value_1 = 0;
    if (find_resource_directory_entry(&value_11, 0, pointer_1, buffer_2) && buffer_2[0] < 0) {
        value_2 = buffer_2[0] & 0x7FFFFFFF;
        LOW32(value_3) = 0;
        if (value_13 - 16 < value_2 ||
            ((value_5 = value_2 + value_12 + 16,
              value_3 = *(uint16 *)(value_2 + value_12 + 12) + (uint32) * (uint16 *)(value_2 + value_12 + 14),
              value_6 = (value_13 - value_2 - 16) >> 3, value_7 = 0, value_8 = value_6 < value_3, value_6 >= value_3)
                 ? (value_7 = value_5)
                 : (value_3 = 0),
             (value_15 = value_7, value_8) || !(uint32)value_3)) {
        LABEL_14:
            value_1 = value_3 != 0;
            value_4 = 1813;
            if ((uint32)value_3)
                value_4 = 0;
            *(uint32 *)(get_current_thread_block() + 7820) = value_4;
        } else {
            value_17 = value_3;
            value_16 = (uint32)value_3;
            value_1 = 0;
            value_9 = 0;
            while (1) {
                value_14 = value_9;
                format_resource_name_wide(buffer_1, &value_11, *(uint32 *)(value_15 + 8 * value_9));
                if (!pointer_2(buffer_1, &value_11, pointer_1, arg_1, value_10, arg_2))
                    break;
                value_9 = value_14 + 1;
                if (value_16 == value_14 + 1) {
                    LOW32(value_3) = value_17;
                    goto LABEL_14;
                }
            }
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1813;
    }
    return value_1;
}

// Calls the callback for every resource of one type, narrow names.
int64 EnumResourceNamesA(int64 arg_1, uint64 arg_2, uint32 (*pointer_1)(uint8 *, int64 *, uint64, int64, int64, int64), int64 arg_3) {
    BOOL value_1;
    uint64 value_2, value_3, value_6, value_17;
    int value_4;
    int64 value_5, value_7, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16;
    bool value_8;
    uint16 *pointer_2;
    uint64 *module;
    char buffer_1[512];
    uint8 buffer_2[256];
    int buffer_3[11];

    convert_resource_name(buffer_1, arg_2);
    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_11)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    value_14 = arg_3;
    buffer_3[0] = 0;
    value_1 = 0;
    if (find_resource_directory_entry(&value_11, 0, pointer_2, buffer_3) && buffer_3[0] < 0) {
        value_2 = buffer_3[0] & 0x7FFFFFFF;
        LOW32(value_3) = 0;
        if (value_13 - 16 < value_2 ||
            ((value_5 = value_2 + value_12 + 16,
              value_3 = *(uint16 *)(value_2 + value_12 + 12) + (uint32) * (uint16 *)(value_2 + value_12 + 14),
              value_6 = (value_13 - value_2 - 16) >> 3, value_7 = 0, value_8 = value_6 < value_3, value_6 >= value_3)
                 ? (value_7 = value_5)
                 : (value_3 = 0),
             (value_15 = value_7, value_8) || !(uint32)value_3)) {
        LABEL_14:
            value_1 = value_3 != 0;
            value_4 = 1813;
            if ((uint32)value_3)
                value_4 = 0;
            *(uint32 *)(get_current_thread_block() + 7820) = value_4;
        } else {
            value_17 = value_3;
            value_16 = (uint32)value_3;
            value_1 = 0;
            value_9 = 0;
            while (1) {
                format_resource_name_narrow(buffer_2, &value_11, *(uint32 *)(value_15 + 8 * value_9));
                if (!pointer_1(buffer_2, &value_11, arg_2, arg_1, value_10, value_14))
                    break;
                if (value_16 == ++value_9) {
                    LOW32(value_3) = value_17;
                    goto LABEL_14;
                }
            }
        }
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 1813;
    }
    return value_1;
}

// Calls the callback for every language of one resource, wide names.
int64 EnumResourceLanguagesW(int64 arg_1, int64 arg_2, int64 arg_3, uint32 (*pointer_1)(uint64, int64, int64, int64, int64, uint64),
                             int64 arg_4) {
    BOOL value_1;
    int64 value_2, value_9, value_11, value_12, value_13, value_14, value_15, value_16;
    char value_3;
    uint64 value_4, value_5, value_8;
    bool value_6, value_10;
    int value_7;
    uint64 *module;
    uint64 buffer_1[4];
    int buffer_2[11];

    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    buffer_1[0] = arg_2;
    buffer_1[1] = arg_3;
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_12)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    buffer_1[3] = arg_4;
    buffer_2[0] = 0;
    value_2 = 0;
    value_3 = 1;
    LOW32(value_4) = 0;
    do {
        if (!find_resource_directory_entry(&value_12, value_4, (uint16 *)buffer_1[value_2], buffer_2) || buffer_2[0] >= 0) {
            *(uint32 *)(get_current_thread_block() + 7820) = 1814 - (value_3 & 1);
            return 0;
        }
        value_4 = buffer_2[0] & 0x7FFFFFFF;
        value_2 = 1;
        LOW32(value_5) = 0;
        value_6 = (value_3 & 1) == 0;
        value_3 = 0;
    } while (!value_6);
    if (value_14 - 16 < value_4 ||
        ((value_5 = *(uint16 *)(value_4 + value_13 + 12) + (uint32) * (uint16 *)(value_4 + value_13 + 14),
          value_8 = (value_14 - value_4 - 16) >> 3, value_9 = 0, value_10 = value_8 < value_5, value_8 >= value_5)
             ? (value_9 = value_4 + value_13 + 16)
             : (value_5 = 0),
         (value_15 = value_9, value_10) || !(uint32)value_5)) {
    LABEL_15:
        value_1 = value_5 != 0;
        value_7 = 1813;
        if ((uint32)value_5)
            value_7 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_7;
    } else {
        value_16 = (uint32)value_5;
        value_1 = 0;
        value_11 = 0;
        while (pointer_1(value_5, value_11, arg_2, arg_1, arg_3, *(uint16 *)(value_15 + 8 * value_11))) {
            if (value_16 == ++value_11)
                goto LABEL_15;
        }
    }
    return value_1;
}

// Calls the callback for every language of one resource, narrow names.
int64 EnumResourceLanguagesA(int64 arg_1, uint64 arg_2, uint64 arg_3, uint32 (*pointer_1)(uint64, int64, uint64, int64, uint64, uint64),
                             int64 arg_4) {
    int64 value_1, value_3, value_10, value_12, value_13, value_14, value_15, value_16, value_17;
    BOOL value_2;
    char value_4;
    uint64 value_5, value_6, value_9;
    bool value_7, value_11;
    int value_8;
    uint64 *module;
    uint8 buffer_1[512];
    uint8 buffer_2[512];
    uint64 buffer_3[4];
    int buffer_4[11];

    buffer_3[3] = arg_4;
    convert_resource_name(buffer_1, arg_2);
    convert_resource_name(buffer_2, arg_3);
    if (!pointer_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    buffer_3[0] = value_1;
    module = (uint64 *)find_module_by_address();
    if (!module || module[2] != arg_1 || !module[4] || !locate_resource_directory(arg_1, module[3], &value_13)) {
        *(uint32 *)(get_current_thread_block() + 7820) = 1812;
        return 0;
    }
    buffer_4[0] = 0;
    value_3 = 0;
    value_4 = 1;
    LOW32(value_5) = 0;
    do {
        if (!find_resource_directory_entry(&value_13, value_5, (uint16 *)buffer_3[value_3], buffer_4) || buffer_4[0] >= 0) {
            *(uint32 *)(get_current_thread_block() + 7820) = 1814 - (value_4 & 1);
            return 0;
        }
        value_5 = buffer_4[0] & 0x7FFFFFFF;
        value_3 = 1;
        LOW32(value_6) = 0;
        value_7 = (value_4 & 1) == 0;
        value_4 = 0;
    } while (!value_7);
    if (value_15 - 16 < value_5 ||
        ((value_6 = *(uint16 *)(value_5 + value_14 + 12) + (uint32) * (uint16 *)(value_5 + value_14 + 14),
          value_9 = (value_15 - value_5 - 16) >> 3, value_10 = 0, value_11 = value_9 < value_6, value_9 >= value_6)
             ? (value_10 = value_5 + value_14 + 16)
             : (value_6 = 0),
         (value_16 = value_10, value_11) || !(uint32)value_6)) {
    LABEL_15:
        value_2 = value_6 != 0;
        value_8 = 1813;
        if ((uint32)value_6)
            value_8 = 0;
        *(uint32 *)(get_current_thread_block() + 7820) = value_8;
    } else {
        value_17 = (uint32)value_6;
        value_2 = 0;
        value_12 = 0;
        while (pointer_1(value_6, value_12, arg_2, arg_1, arg_3, *(uint16 *)(value_16 + 8 * value_12))) {
            if (value_17 == ++value_12)
                goto LABEL_15;
        }
    }
    return value_2;
}

// Returns the fixed table of functions this part offers.
char ***get_resource_export_table_df5f9(void) {
    return &windows_kernel_pointer_1f72f0;
}

// Splits the current time into year, month, day and time fields.
uint64 get_current_system_time(uint64 *pointer_1) {
    uint64 default_file_time, value_1, value_2, value_3, value_4, result;
    uint32 value_5, value_6, value_8, value_9;
    int value_7;

    default_file_time = get_default_file_time();
    value_1 = default_file_time / 0xC92A69C000LL;
    value_2 = default_file_time / 0x2710 - 86400000 * ((uint64)((0x31B5D43AFE99FLL * (uint128)(default_file_time / 0x2710)) >> 64) >> 12);
    value_3 = (15051803 * (uint64)(uint32)((uint32)0x8EBF6LL + default_file_time / 0xC92A69C000LL)) >> 41;
    value_4 = (uint32)0x8EBF6LL + default_file_time / 0xC92A69C000LL - 146097 * (int)value_3;
    value_5 = ((uint32)value_4 < (uint32)0x23AB0LL) + value_4 + ((uint32)((470373 * value_4) >> 32) >> 2) - ((2941759 * value_4) >> 32) - 1;
    value_6 = value_5 / 0x16D;
    value_7 = -365 * (value_5 / 0x16D) + value_5 / 0x8E94 + value_4 - value_5 / 0x5B4;
    value_8 = (5 * value_7 + 2) / 0x99u;
    value_9 = value_8 + 3;
    if ((uint32)(5 * value_7 + 2) >= 0x5FA)
        value_9 = value_8 - 9;
    result = ((uint64)(value_7 - (153 * value_8 + 2) / 5 + 1) << 48) |
             ((uint64)(uint32)(value_1 - 7 * ((613566757 * (uint64)(uint32)(value_1 + 1)) >> 32) + 1) << 32) | (value_9 << 16) |
             (uint16)(value_6 + (value_9 < 3) + 400 * value_3);
    *pointer_1 = result;
    pointer_1[1] =
        ((39093747 * value_2) >> 47) | ((uint64)((uint32)value_2 - 1000 * ((uint32)((68719477 * value_2) >> 32) >> 4)) << 48) |
        ((uint64)(uint32)(((uint32)((68719477 * value_2) >> 32) >> 4) - 60 * ((71582789 * ((68719477 * value_2) >> 36)) >> 32)) << 32) |
        ((((uint32)((146601551 * value_2) >> 32) >> 11) - 60 * ((2185 * ((uint32)((146601551 * value_2) >> 32) >> 11)) >> 17)) << 16);
    return result;
}

// Adds a wide name to the local atom table.
int64 PC_CALL AddAtomW(int64 arg_1) {
    int64 result;
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_wide(buffer_1, arg_1);
    if (buffer_1[256])
        return add_atom_to_table(0, buffer_1);
    result = value_1;
    if (!value_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Adds a narrow name to the local atom table.
int64 PC_CALL AddAtomA(int64 arg_1) {
    int64 result;
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_narrow(buffer_1, arg_1);
    if (buffer_1[256])
        return add_atom_to_table(0, buffer_1);
    result = value_1;
    if (!value_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Adds a wide name to the global atom table.
int64 PC_CALL GlobalAddAtomW(int64 arg_1) {
    int64 result;
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_wide(buffer_1, arg_1);
    if (buffer_1[256])
        return add_atom_to_table(1, buffer_1);
    result = value_1;
    if (!value_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Adds a narrow name to the global atom table.
int64 PC_CALL GlobalAddAtomA(int64 arg_1) {
    int64 result;
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_narrow(buffer_1, arg_1);
    if (buffer_1[256])
        return add_atom_to_table(1, buffer_1);
    result = value_1;
    if (!value_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    return result;
}

// Looks up a wide name in the local atom table.
int64 PC_CALL FindAtomW(int64 arg_1) {
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_wide(buffer_1, arg_1);
    if (buffer_1[256])
        return find_atom_in_table(0, buffer_1);
    else
        return value_1;
}

// Looks up a narrow name in the local atom table.
int64 PC_CALL FindAtomA(int64 arg_1) {
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_narrow(buffer_1, arg_1);
    if (buffer_1[256])
        return find_atom_in_table(0, buffer_1);
    else
        return value_1;
}

// Looks up a wide name in the global atom table.
int64 PC_CALL GlobalFindAtomW(int64 arg_1) {
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_wide(buffer_1, arg_1);
    if (buffer_1[256])
        return find_atom_in_table(1u, buffer_1);
    else
        return value_1;
}

// Looks up a narrow name in the global atom table.
int64 PC_CALL GlobalFindAtomA(int64 arg_1) {
    uint16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[258];

    make_atom_key_narrow(buffer_1, arg_1);
    if (buffer_1[256])
        return find_atom_in_table(1u, buffer_1);
    else
        return value_1;
}

// Lowers the use count of a local atom.
int64 PC_CALL DeleteAtom(int64 arg_1) {
    uint32 value_1;
    int value_2;
    int64 value_3;
    bool value_4;
    uint64 *pointer_1;

    if ((uint16)arg_1 >= 0xC000u) {
        value_1 = arg_1;
        value_2 = 6;
        if ((uint16)arg_1 <= 0xC03Fu) {
            pointer_1 = (uint64 *)((char *)&windows_kernel_data_3e1db0 + 16 * (uint32)(arg_1 & 0x3FFF));
            if (*pointer_1) {
                value_3 = 16 * (uint32)(arg_1 & 0x3FFF);
                value_2 = 0;
                value_4 = (*(uint32 *)((char *)&windows_kernel_data_3e1db0 + value_3 + 8))-- == 1;
                value_1 = 0;
                if (value_4) {
                    free();
                    *pointer_1 = 0;
                    value_2 = 0;
                    value_1 = 0;
                }
            }
        }
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    } else {
        return 0;
    }
    return value_1;
}

// Lowers the use count of a global atom.
int64 PC_CALL GlobalDeleteAtom(int64 arg_1) {
    uint32 value_1;
    int value_2;
    int64 value_3;
    bool value_4;
    uint64 *pointer_1;

    if ((uint16)arg_1 >= 0xC000u) {
        value_1 = arg_1;
        value_2 = 6;
        if ((uint16)arg_1 <= 0xC03Fu) {
            pointer_1 = &windows_kernel_data_3e1db0[4 * (arg_1 & 0x3FFF) + 256];
            if (*pointer_1) {
                value_3 = 4 * (uint32)(arg_1 & 0x3FFF);
                value_2 = 0;
                value_4 = windows_kernel_data_3e1db0[value_3 + 258]-- == 1;
                value_1 = 0;
                if (value_4) {
                    free();
                    *pointer_1 = 0;
                    value_2 = 0;
                    value_1 = 0;
                }
            }
        }
        *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    } else {
        return 0;
    }
    return value_1;
}

// Copies the name of a local atom as wide text.
int64 PC_CALL GetAtomNameW(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 result;
    int value_2;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;

    if (arg_2) {
        value_1 = arg_3;
        if ((int)arg_3 > 0) {
            if ((uint16)(arg_1 - 1) > 0xBFFEu) {
                if ((arg_1 & 0xFFC0) != 0xC000 || (text_1 = (char *)windows_kernel_data_3e1db0[2 * (uint32)(uint16)arg_1 - 98304]) == 0) {
                    value_2 = 6;
                LABEL_11:
                    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
                    return 0;
                }
            } else {
                text_1 = &value_3;
                measure_text_length_import();
            }
            result = copy_text_to_wide_output(text_1, arg_2, value_1);
            if ((uint32)result < value_1)
                return result;
            value_2 = 122;
            goto LABEL_11;
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Copies the name of a local atom as narrow text.
int64 PC_CALL GetAtomNameA(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 result;
    int value_2;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;

    if (arg_2) {
        value_1 = arg_3;
        if ((int)arg_3 > 0) {
            if ((uint16)(arg_1 - 1) > 0xBFFEu) {
                if ((arg_1 & 0xFFC0) != 0xC000 || (text_1 = (char *)windows_kernel_data_3e1db0[2 * (uint32)(uint16)arg_1 - 98304]) == 0) {
                    value_2 = 6;
                LABEL_11:
                    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
                    return 0;
                }
            } else {
                text_1 = &value_3;
                measure_text_length_import();
            }
            result = copy_text_to_narrow_output(text_1, arg_2, value_1);
            if ((uint32)result < value_1)
                return result;
            value_2 = 122;
            goto LABEL_11;
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Copies the name of a global atom as wide text.
int64 PC_CALL GlobalGetAtomNameW(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 result;
    int value_2;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;

    if (arg_2) {
        value_1 = arg_3;
        if ((int)arg_3 > 0) {
            if ((uint16)(arg_1 - 1) > 0xBFFEu) {
                if ((arg_1 & 0xFFC0) != 0xC000 || (text_1 = (char *)windows_kernel_data_3e1db0[2 * (uint32)(uint16)arg_1 - 98176]) == 0) {
                    value_2 = 6;
                LABEL_11:
                    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
                    return 0;
                }
            } else {
                text_1 = &value_3;
                measure_text_length_import();
            }
            result = copy_text_to_wide_output(text_1, arg_2, value_1);
            if ((uint32)result < value_1)
                return result;
            value_2 = 122;
            goto LABEL_11;
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Copies the name of a global atom as narrow text.
int64 PC_CALL GlobalGetAtomNameA(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 result;
    int value_2;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;

    if (arg_2) {
        value_1 = arg_3;
        if ((int)arg_3 > 0) {
            if ((uint16)(arg_1 - 1) > 0xBFFEu) {
                if ((arg_1 & 0xFFC0) != 0xC000 || (text_1 = (char *)windows_kernel_data_3e1db0[2 * (uint32)(uint16)arg_1 - 98176]) == 0) {
                    value_2 = 6;
                LABEL_11:
                    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
                    return 0;
                }
            } else {
                text_1 = &value_3;
                measure_text_length_import();
            }
            result = copy_text_to_narrow_output(text_1, arg_2, value_1);
            if ((uint32)result < value_1)
                return result;
            value_2 = 122;
            goto LABEL_11;
        }
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Returns no stack frames and clears the hash.
int64 CaptureStackBackTrace(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 0;
}

// Succeeds when an output is given, else reports a bad parameter.
int64 PC_CALL GetTimeZoneInformationForYear(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_3) {
        memset();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Probably: clears the last error and returns success.
int64 succeed_and_clear_error_e1794(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return 1;
}

// Probably: returns a fixed static address, or reports a bad parameter.
void *get_fixed_static_object(int64 arg_1) {
    if (arg_1)
        return &windows_kernel_data_3e1d34;
    else
        return (void *)report_bad_parameter_null();
}

// Sets the bad parameter error and returns zero.
int64 report_bad_parameter_null(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Sets the access denied error and returns failure.
int64 refuse_with_access_denied(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Sets the not supported error and returns failure.
int64 refuse_as_not_supported(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 50;
    return 0;
}

// Turns a wide name or small number into an atom lookup key.
int64 make_atom_key_wide(int64 arg_1, uint64 malloc_2) {
    int16 value_1;
    int64 result;

    value_1 = malloc_2;
    memset();
    AT(uint16, arg_1, 258) = 0;
    if (malloc_2 < 0x10000) {
        AT(uint8, arg_1, 256) = 0;
    } else {
        result = convert_utf16_if_no_length(65001, 0, malloc_2, -1);
        AT(uint8, arg_1, 256) = (int)result > 0;
        if ((int)result > 0)
            return result;
    }
    result = 0;
    if (malloc_2 >= 0xC000)
        value_1 = 0;
    AT(uint16, arg_1, 258) = value_1;
    return result;
}

// Raises the count of an existing atom or stores it in a free slot.
int64 add_atom_to_table(int64 arg_1, int64 arg_2) {
    uint32 atom, atom_2;
    uint64 value_1, malloc_2;
    int64 value_2, strlen_2;

    atom_2 = find_atom_in_table(arg_1, arg_2);
    if ((uint16)atom_2) {
        atom = atom_2;
        ++windows_kernel_data_3e1db0[256 * (uint64)(uint32)arg_1 - 196606 + 4 * (uint32)(uint16)atom_2];
    } else {
        value_1 = (uint64)(uint32)arg_1 << 10;
        LOW16(atom) = -16384;
        value_2 = 0;
        while (*(uint64 *)((char *)windows_kernel_data_3e1db0 + value_1 + value_2)) {
            ++atom;
            value_2 += 16;
            if (value_2 == 1024)
                goto LABEL_9;
        }
        strlen_2 = strlen() + 1;
        malloc_2 = malloc(strlen_2);
        *(uint64 *)((char *)windows_kernel_data_3e1db0 + value_1 + value_2) = malloc_2;
        if (malloc_2) {
            memcpy_import();
            *(uint32 *)((char *)&windows_kernel_data_3e1db0[2] + value_1 + value_2) = 1;
            *(uint32 *)(get_current_thread_block() + 7820) = 0;
            return atom;
        }
    LABEL_9:
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
    return atom;
}

// Searches an atom table for a name and returns its number.
int64 find_atom_in_table(uint32 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2;

    LOW16(value_1) = -16384;
    value_2 = 0;
    while (!windows_kernel_data_3e1db0[128 * (uint64)arg_1 + value_2] || (uint32)strstr()) {
        ++value_1;
        value_2 += 2;
        if (value_2 == 128) {
            *(uint32 *)(get_current_thread_block() + 7820) = 2;
            return 0;
        }
    }
    return value_1;
}

// Turns a narrow name or small number into an atom lookup key.
int64 make_atom_key_narrow(int64 arg_1, uint64 arg_2) {
    int16 value_1;
    uint64 strlen_2;
    int64 result;

    value_1 = arg_2;
    memset();
    AT(uint16, arg_1, 258) = 0;
    if (arg_2 < 0x10000) {
        AT(uint8, arg_1, 256) = 0;
    } else {
        strlen_2 = strlen();
        AT(uint8, arg_1, 256) = strlen_2 < 0x100;
        if (strlen_2 < 0x100)
            return copy_string_bounded_import();
    }
    result = 0;
    if (arg_2 >= 0xC000)
        value_1 = 0;
    AT(uint16, arg_1, 258) = value_1;
    return result;
}

// Probably: fills a 12 or 32 byte block with fixed version numbers.
int64 fill_fixed_version_block_first(int64 arg_1, int64 arg_2, int *pointer_1) {
    int value_1;
    int64 result;

    if ((uint32)arg_1 != 1)
        return report_bad_version_request_first();
    if (!pointer_1)
        return report_bad_version_request_first();
    value_1 = *pointer_1;
    if (*pointer_1 != 12 && value_1 != 32)
        return report_bad_version_request_first();
    AT(uint64, pointer_1, 1) = 0x6030500060305LL;
    result = 1;
    if (value_1 == 32) {
        pointer_1[3] = 1033;
        *((uint128 *)pointer_1 + 1) = 0;
    }
    return result;
}

// Sets the bad parameter error and returns zero.
int64 report_bad_version_request_first(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: twin that fills a block with fixed version numbers.
int64 fill_fixed_version_block_second(int64 arg_1, int64 arg_2, int *pointer_1) {
    int value_1;
    int64 result;

    if ((uint32)arg_1 != 1)
        return report_bad_version_request_second();
    if (!pointer_1)
        return report_bad_version_request_second();
    value_1 = *pointer_1;
    if (*pointer_1 != 12 && value_1 != 32)
        return report_bad_version_request_second();
    AT(uint64, pointer_1, 1) = 0x6030500060305LL;
    result = 1;
    if (value_1 == 32) {
        pointer_1[3] = 1033;
        *((uint128 *)pointer_1 + 1) = 0;
    }
    return result;
}

// Sets the bad parameter error and returns zero.
int64 report_bad_version_request_second(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Probably: returns zero.
int64 answer_zero_stub(void) {
    return 0;
}

// Probably: returns its argument unchanged.
int64 return_given_value(int64 arg_1) {
    return arg_1;
}

// Raises a breakpoint exception.
int64 DebugBreak(char *text_1, int64 arg_1) {
    int64 (*value_1)(char *, int64, uint64, int64, uint64, uint64);

    if (windows_kernel_byte_3e25c8 == 1) {
        value_1 = (int64 (*)(char *, int64, uint64, int64, uint64, uint64))windows_kernel_long_3e25c0;
    } else {
        text_1 = aRaiseexception;
        value_1 = (int64 (*)(char *, int64, uint64, int64, uint64, uint64))find_builtin_windows_function(aRaiseexception);
        windows_kernel_long_3e25c0 = (int64)value_1;
        windows_kernel_byte_3e25c8 = 1;
    }
    return value_1(text_1, arg_1, 0, 2147483651LL, 0, 0);
}

// Probably: returns the number seven.
int64 return_fixed_seven(void) {
    return 7;
}

// Returns a fixed clock increment with adjustment off.
int64 GetSystemTimeAdjustment(uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3) {
    if (!pointer_1 || !pointer_2 || !pointer_3)
        return report_bad_time_adjustment_request();
    *pointer_2 = 156250;
    *pointer_1 = 156250;
    *pointer_3 = 1;
    return 1;
}

// Sets the bad parameter error and returns zero.
int64 report_bad_time_adjustment_request(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Fills a time zone block named UTC.
int64 GetDynamicTimeZoneInformation(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;

    if (arg_1) {
        value_1 = 0;
        memset();
        AT(uint64, arg_1, 172) = 0x4300540055LL;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return (uint32)-1;
    }
    return value_1;
}

// Puts an object into the first free handle slot.
bool store_object_in_free_slot(int64 malloc_2) {
    int64 value_1, value_2;

    value_1 = 0;
    while (1) {
        value_2 = *(uint64 *)((char *)&data_3e3860 + value_1);
        if (!value_2)
            break;
        value_1 += 8;
        if (value_1 == 2048)
            return value_2 == 0;
    }
    *(uint64 *)((char *)&data_3e3860 + value_1) = malloc_2;
    return value_2 == 0;
}

// Returns the object behind a handle value.
int64 look_up_handle_object(uint64 arg_1) {
    int64 result;
    int value_1;

    result = 0;
    value_1 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_1 = -1;
    if (arg_1 - 256 >= 0x400)
        value_1 = -1;
    if (value_1 >= 0)
        return data_3e3860[value_1];
    return result;
}

// Returns the handle value that refers to an object.
int64 find_handle_of_object(int64 arg_1) {
    int64 value_1, result;
    uint64 *pointer_1;

    value_1 = 256;
    pointer_1 = &data_3e3860;
    result = 0;
    while (*pointer_1 != arg_1) {
        value_1 += 4;
        ++pointer_1;
        if (value_1 == 1280)
            return result;
    }
    return value_1;
}

// Frees a handle slot and destroys the object when unused.
int64 release_handle_object(uint64 handle) {
    uint32 value_1;
    int value_2;
    int64 value_3;
    bool value_4;
    void (*value_5)(int64);

    value_1 = 0;
    value_2 = (handle & 3) != 0 ? -1 : (handle - 256) >> 2;
    if (handle < 0x100)
        value_2 = -1;
    if (handle - 256 >= 0x400)
        value_2 = -1;
    if (value_2 >= 0) {
        value_3 = data_3e3860[value_2];
        if (value_3) {
            data_3e3860[value_2] = 0;
            value_4 = (AT(uint32, value_3, 4))-- == 1;
            LOW8(value_1) = 1;
            if (value_4) {
                value_5 = *(void (**)(int64))(value_3 + 8);
                if (value_5)
                    value_5(value_3);
                free();
                free();
            }
        } else {
            return 0;
        }
    }
    return value_1;
}

// Forwards to the handle duplication routine.
int64 PC_CALL DuplicateHandle(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())duplicate_object_handle)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Releases a handle and sets the last error.
int64 CloseHandle(int64 handle) {
    uint8 release_handle_object_2;
    int value_1;

    release_handle_object_2 = release_handle_object(handle);
    value_1 = 6;
    if (release_handle_object_2)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return release_handle_object_2;
}

// Returns zero flags for a valid handle.
int64 GetHandleInformation(uint64 arg_1, uint32 *pointer_1) {
    int value_1;
    bool value_2;

    if (!pointer_1)
        return report_invalid_information_handle();
    value_1 = (arg_1 & 3) != 0 ? -1 : (arg_1 - 256) >> 2;
    if (arg_1 < 0x100)
        value_1 = -1;
    if (arg_1 - 256 >= 0x400)
        value_1 = -1;
    value_2 = value_1 < 0 || data_3e3860[value_1] == 0;
    if (arg_1 != -2 && value_2)
        return report_invalid_information_handle();
    *pointer_1 = 0;
    return 1;
}

// Sets the invalid handle error.
int64 report_invalid_information_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0;
}

// Creates a second handle for an object, also for the current thread.
int64 duplicate_object_handle(int64 arg_1, uint64 arg_2, int64 arg_3, int64 *pointer_1, int64 arg_4, int64 arg_5) {
    uint64 value_1;
    int value_2;
    int64 object, add_handle, thread_object, current_thread_block, value_3, value_4;
    char a5a;
    uint64 *pointer_2;

    value_1 = (arg_2 - 256) >> 2;
    value_2 = (arg_2 & 3) != 0 ? -1 : value_1;
    if (arg_2 < 0x100)
        value_2 = -1;
    if (arg_2 - 256 >= 0x400)
        value_2 = -1;
    if (value_2 < 0) {
        if (arg_2 != -2) {
        LABEL_11:
            *(uint32 *)(get_current_thread_block() + 7820) = 6;
            return 0;
        }
    } else if (arg_2 != -2) {
        object = data_3e3860[value_2];
        if (object) {
            if ((a5a & 1) == 0) {
                add_handle = add_handle_for_object(object);
                *pointer_1 = add_handle;
                return add_handle != 0;
            }
            *pointer_1 = arg_2;
            return 1;
        }
        goto LABEL_11;
    }
    thread_object = create_thread_object(value_1, arg_2);
    current_thread_block = get_current_thread_block();
    if (!thread_object) {
        AT(uint32, current_thread_block, 7820) = 5;
        return 0;
    }
    AT(uint64, thread_object, 24) = current_thread_block;
    value_3 = 256;
    pointer_2 = data_3e3860;
    value_4 = 0;
    while (*pointer_2 != thread_object) {
        value_3 += 4;
        ++pointer_2;
        if (value_3 == 1280)
            goto LABEL_21;
    }
    value_4 = value_3;
LABEL_21:
    *pointer_1 = value_4;
    return 1;
}

// Puts an object in a free handle slot and raises its count.
int64 add_handle_for_object(int64 object) {
    int64 result;
    int64 *i;

    result = 256;
    for (i = (int64 *)&data_3e3860; *i; ++i) {
        result += 4;
        if (result == 1280) {
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
            return 0;
        }
    }
    *i = object;
    ++AT(uint32, object, 4);
    return result;
}

// Probably: returns the number one.
int64 return_fixed_one(void) {
    return 1;
}

// Probably: returns zero.
int64 return_fixed_zero(void) {
    return 0;
}

// Searches handle slots for an object with the same name.
int64 find_object_by_name(int64 arg_1) {
    int64 value_1, value_2;
    int16 value_3;
    int16 *pointer_1;
    uint16 *skip_object_name_prefix_2;
    int16 *pointer_2;

    value_1 = 0;
    while (1) {
        value_2 = data_3e3860[value_1];
        if (value_2) {
            pointer_1 = *(int16 **)(value_2 + 16);
            if (pointer_1) {
                skip_object_name_prefix_2 = (uint16 *)skip_object_name_prefix(arg_1);
                value_3 = *pointer_1;
                if (*pointer_1) {
                    pointer_2 = pointer_1 + 1;
                    while (value_3 == *skip_object_name_prefix_2) {
                        ++skip_object_name_prefix_2;
                        value_3 = *pointer_2++;
                        if (!value_3)
                            goto LABEL_8;
                    }
                } else {
                LABEL_8:
                    value_3 = 0;
                }
                if (value_3 == *skip_object_name_prefix_2)
                    return value_2;
            }
        }
        if (++value_1 == 256)
            return 0;
    }
}

// Skips a leading namespace prefix of an object name.
int64 skip_object_name_prefix(int64 arg_1) {
    int64 result, value_1, i;
    int16 value_2;
    int16 *pointer_1;
    uint64 buffer_1[2];

    result = arg_1;
    buffer_1[0] = aG_0;
    buffer_1[1] = windows_kernel_text_1a058e;
    value_1 = 0;
    while (2) {
        pointer_1 = (int16 *)buffer_1[value_1];
        value_2 = *pointer_1;
        for (i = 0;; ++i) {
            if (!value_2) {
                result += 2 * i;
                return result;
            }
            if (*(uint16 *)(result + 2 * i) != value_2)
                break;
            value_2 = pointer_1[i + 1];
        }
        if (++value_1 != 2)
            continue;
        break;
    }
    return result;
}

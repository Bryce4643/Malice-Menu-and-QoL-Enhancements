// ============================================================================
//  Zip
//  Unpacking of zip files.
//
//  In this file:
//    Zip                                          5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Zip
// ============================================================================

// Adds a file with its CRC32 to a zip being built.
uint32 *add_zip_entry(uint32 *pointer_1, int64 arg_1, uint8 *pointer_2, uint8 *pointer_3) {
    uint32 value_1;
    int value_2, text_length_import_2, text_length_import_3;
    int64 strlen_2, strlen_3;
    uint8 *text_length_import;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint32 *result;
    uint16 buffer_1[21];

    if (pointer_3) {
        value_1 = -1;
        text_length_import = pointer_3;
        pointer_4 = pointer_3;
        pointer_5 = pointer_2;
        do {
            value_1 ^= *pointer_5;
            value_2 = 8;
            do {
                value_1 = (value_1 >> 1) ^ -(value_1 & 1) & 0xEDB88320;
                --value_2;
            } while (value_2);
            ++pointer_5;
            --pointer_4;
        } while (pointer_4);
        text_length_import_2 = ~value_1;
    } else {
        text_length_import = 0;
        text_length_import_2 = 0;
    }
    text_length_import_3 = pointer_1[4];
    append_zip_u32((int64)(pointer_1 + 2), 67324752);
    buffer_1[0] = 20;
    append_to_zip_buffer((int64 *)pointer_1 + 1, buffer_1, 2);
    buffer_1[0] = 2048;
    append_to_zip_buffer((int64 *)pointer_1 + 1, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 1, buffer_1, 2);
    append_zip_u32((int64)(pointer_1 + 2), *pointer_1);
    append_zip_u32((int64)(pointer_1 + 2), text_length_import_2);
    append_zip_u32((int64)(pointer_1 + 2), (int)text_length_import);
    append_zip_u32((int64)(pointer_1 + 2), (int)text_length_import);
    buffer_1[0] = strlen();
    append_to_zip_buffer((int64 *)pointer_1 + 1, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 1, buffer_1, 2);
    strlen_2 = strlen();
    append_to_zip_buffer((int64 *)pointer_1 + 1, arg_1, strlen_2);
    append_to_zip_buffer((int64 *)pointer_1 + 1, pointer_2, text_length_import);
    append_zip_u32((int64)(pointer_1 + 10), 33639248);
    buffer_1[0] = 20;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 20;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 2048;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    append_zip_u32((int64)(pointer_1 + 10), *pointer_1);
    append_zip_u32((int64)(pointer_1 + 10), text_length_import_2);
    append_zip_u32((int64)(pointer_1 + 10), (int)text_length_import);
    append_zip_u32((int64)(pointer_1 + 10), (int)text_length_import);
    buffer_1[0] = strlen();
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)pointer_1 + 5, buffer_1, 2);
    append_zip_u32((int64)(pointer_1 + 10), 0);
    append_zip_u32((int64)(pointer_1 + 10), text_length_import_3);
    strlen_3 = strlen();
    append_to_zip_buffer((int64 *)pointer_1 + 5, arg_1, strlen_3);
    result = pointer_1;
    ++pointer_1[1];
    return result;
}

// Writes the end of central directory and returns the archive buffer.
int64 finish_zip_archive(int64 arg_1) {
    int64 value_1, text_length_import_2;
    int text_length_import;
    int16 value_2, value_3, value_4, value_5;
    uint16 buffer_1[21];

    value_1 = arg_1 + 8;
    text_length_import = AT(uint32, arg_1, 16);
    text_length_import_2 = AT(uint64, arg_1, 48);
    append_to_zip_buffer((int64 *)(arg_1 + 8), AT(uint64, arg_1, 40), text_length_import_2);
    append_zip_u32(arg_1 + 8, 101010256);
    buffer_1[0] = 0;
    append_to_zip_buffer((int64 *)(arg_1 + 8), buffer_1, 2);
    value_5 = 0;
    append_to_zip_buffer((int64 *)(arg_1 + 8), &value_5, 2);
    value_4 = AT(uint16, arg_1, 4);
    append_to_zip_buffer((int64 *)(arg_1 + 8), &value_4, 2);
    value_3 = AT(uint16, arg_1, 4);
    append_to_zip_buffer((int64 *)(arg_1 + 8), &value_3, 2);
    append_zip_u32(arg_1 + 8, text_length_import_2);
    append_zip_u32(arg_1 + 8, text_length_import);
    value_2 = 0;
    append_to_zip_buffer((int64 *)(arg_1 + 8), &value_2, 2);
    if (!AT(uint8, arg_1, 64))
        value_1 = 0;
    if (!AT(uint8, arg_1, 32))
        return 0;
    return value_1;
}

// Appends bytes to a growing buffer.
int64 append_to_zip_buffer(int64 *pointer_1, int64 arg_1, int64 text_length_import) {
    int64 result, value_1, value_2;

    result = pointer_1[1] + text_length_import;
    if (result <= (uint64)pointer_1[2]) {
        if (!text_length_import)
            return result;
        goto LABEL_8;
    }
    value_1 = 2 * result + 256;
    result = malloc(value_1);
    if (result) {
        value_2 = result;
        if (pointer_1[1])
            memcpy_import();
        result = free();
        *pointer_1 = value_2;
        pointer_1[2] = value_1;
        if (text_length_import) {
        LABEL_8:
            result = memcpy_import();
            pointer_1[1] += text_length_import;
        }
    } else {
        *((uint8 *)pointer_1 + 24) = 0;
    }
    return result;
}

// Appends a 32 bit number to the buffer.
int64 append_zip_u32(int64 arg_1, int text_length_import) {
    int16 value_1;
    uint16 buffer_1[9];

    buffer_1[0] = text_length_import;
    append_to_zip_buffer((int64 *)arg_1, buffer_1, 2);
    value_1 = HIGH16(text_length_import);
    return append_to_zip_buffer((int64 *)arg_1, &value_1, 2);
}

// Lists a file and adds logs, INI, text and crash files to the zip.
int64 add_file_to_support_bundle(uint64 *pointer_1, const char *text_1, uint64 arg_1) {
    int text_length_import;
    int64 text_length_import_2, whole_file;
    bool import_thunk_libc_1b8_2;
    int64 *pointer_2;
    uint64 *pointer_3;
    uint8 *pointer_4;
    uint64 buffer_1[64];
    uint64 *pointer_5;

    pointer_5 = pointer_1;
    pointer_2 = (int64 *)*pointer_1;
    text_length_import = measure_text_length_import();
    text_length_import_2 = 511;
    if ((uint32)text_length_import < 0x1FF)
        text_length_import_2 = (uint32)text_length_import;
    if (text_length_import < 0)
        text_length_import_2 = 0;
    append_to_zip_buffer(pointer_2, buffer_1, text_length_import_2);
    import_thunk_libc_1b8_2 = 1;
    if (!has_file_suffix(text_1, aLog) && !has_file_suffix(text_1, aIni)) {
        if (!has_file_suffix(text_1, aTxt)) {
            buffer_1[0] = 0;
            return free();
        }
        strrchr();
        import_thunk_libc_1b8_2 = import_thunk_libc_1b8() != 0;
    }
    buffer_1[0] = 0;
    if (arg_1 <= 0x400000 && import_thunk_libc_1b8_2) {
        pointer_3 = pointer_5;
        if (*(uint64 *)pointer_5[1] <= 0x1FFFFFu) {
            whole_file = load_whole_file(text_1, buffer_1);
            if (whole_file) {
                pointer_4 = (uint8 *)0x100000LL;
                if (buffer_1[0] < (uint64)0x100000LL)
                    pointer_4 = (uint8 *)buffer_1[0];
                add_zip_entry((uint32 *)pointer_3[2], text_1, (uint8 *)(buffer_1[0] + whole_file - (uint64)pointer_4), pointer_4);
                *(uint64 *)pointer_3[1] += pointer_4;
            }
        }
    }
    return free();
}

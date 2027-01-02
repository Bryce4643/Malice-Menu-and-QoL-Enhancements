// ============================================================================
//  Windows Memory
//  VirtualAlloc, heaps and protection of memory.
//
//  In this file:
//    Windows Memory                               76
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Memory
// ============================================================================

// Returns its second argument unchanged.
int64 return_second_argument(int64 arg_1, int64 arg_2) {
    return arg_2;
}

// True if the argument is not null.
int64 is_argument_not_null(int64 arg_1) {
    return arg_1 != 0;
}

// Converts the name and calls CreateFileMappingW.
int64 create_file_mapping_ansi(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4, int arg_5, int64 arg_6) {
    int64 value_2;
    uint32 value_3, value_4;
    int value_5;
    int64 (*value_1)(uint8 *, int64, int64, int64, uint64, uint64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_5 = arg_5;
    value_3 = arg_4;
    value_4 = arg_3;
    if (windows_memory_byte_3bf6d8 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint64, uint64))windows_memory_long_3bf6d0;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint64, uint64))find_builtin_windows_function(aCreatefilemapp);
        windows_memory_long_3bf6d0 = (int64)value_1;
        windows_memory_byte_3bf6d8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_6);
    value_2 = value_1(buffer_1, arg_6, arg_2, arg_1, value_4, value_3);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Converts the name and calls OpenFileMappingW.
int64 open_file_mapping_ansi(uint32 arg_1, uint32 arg_2, uint64 arg_3) {
    int64 value_2;
    int64 (*value_1)(uint8 *, uint64, uint64, uint64, uint8 *);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    if (windows_memory_byte_3bf6e8 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint64, uint8 *))windows_memory_long_3bf6e0;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint64, uint8 *))find_builtin_windows_function(aOpenfilemappin);
        windows_memory_long_3bf6e0 = (int64)value_1;
        windows_memory_byte_3bf6e8 = 1;
    }
    convert_ansi_argument(buffer_1, arg_3);
    value_2 = value_1(buffer_1, arg_3, arg_2, arg_1, pointer_1);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Reports 16 GB of memory.
int64 GetPhysicallyInstalledSystemMemory(uint64 *pointer_1) {
    if (!pointer_1)
        return refuse_missing_memory_output();
    *pointer_1 = 0x1000000;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_memory_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Fills process memory counters with fixed sizes.
int64 GetProcessMemoryInfo(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int value_1;
    int64 value_2, result;
    uint128 buffer_1[4];

    if (arg_2 && arg_3 > 0x47) {
        value_1 = 8 * (arg_3 >= 0x50) + 72;
        value_2 = 0;
        memset();
        *(uint32 *)arg_2 = value_1;
        buffer_1[0] = windows_memory_block_16b820;
        do {
            *(uint64 *)(arg_2 + *(uint32 *)((char *)buffer_1 + value_2)) = 0x80000000LL;
            value_2 += 4;
        } while (value_2 != 16);
        result = 1;
        if (arg_3 > 0x4F)
            AT(uint64, arg_2, 72) = 0x80000000LL;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 122;
        return 0;
    }
    return result;
}

// Reports fixed working set limits.
int64 GetProcessWorkingSetSize(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2) {
    if (!pointer_1 || !pointer_2)
        return refuse_missing_working_set_output();
    *pointer_1 = 204800;
    *pointer_2 = 1413120;
    return 1;
}

// Fails with invalid parameter.
int64 refuse_missing_working_set_output(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// Calls VirtualAlloc for the own process only.
int64 VirtualAllocEx(char *text_1, int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    char *text_2;

    text_2 = text_1;
    if (!windows_memory_byte_3d7a68) {
        text_1 = aVirtualalloc;
        windows_memory_long_3d7a60 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aVirtualalloc);
        windows_memory_byte_3d7a68 = 1;
    }
    if (text_2 == (char *)-1LL)
        return windows_memory_long_3d7a60(text_1, arg_1, arg_2, arg_1, arg_3, arg_4);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Calls VirtualQuery for the own process only.
int64 VirtualQueryEx(char *text_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    char *text_2;

    text_2 = text_1;
    if (!windows_memory_byte_3d7a78) {
        text_1 = aVirtualquery;
        windows_memory_long_3d7a70 = (int64 (*)(uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aVirtualquery);
        windows_memory_byte_3d7a78 = 1;
    }
    if (text_2 == (char *)-1LL)
        return windows_memory_long_3d7a70(text_1, arg_1, arg_2, arg_1, arg_3);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// Calls VirtualProtect for the own process only.
int64 VirtualProtectEx(char *text_1, int64 arg_1, int64 arg_2, uint32 arg_3, int64 arg_4) {
    char *text_2;

    text_2 = text_1;
    if (!windows_memory_byte_3d7a88) {
        text_1 = aVirtualprotect;
        windows_memory_long_3d7a80 =
            (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aVirtualprotect);
        windows_memory_byte_3d7a88 = 1;
    }
    if (text_2 == (char *)-1LL)
        return windows_memory_long_3d7a80(text_1, arg_1, arg_2, arg_1, arg_3, arg_4);
    *(uint32 *)(get_current_thread_block() + 7820) = 5;
    return 0;
}

// HeapAlloc: allocates a sized block and links it into its heap's list.
int64 *heap_alloc(int64 *pointer_1, char arg_1, uint64 arg_2) {
    int64 value_1, value_2;
    uint64 *malloc_2;
    uint64 *pointer_2;

    value_1 = 2 * (uint32)(((uint64)pointer_1 & 0xFFFFFFFFFFFEFFFFLL) != 0);
    if (-17 - value_1 * 8 < arg_2)
        return 0;
    malloc_2 = (uint64 *)malloc(arg_2 + value_1 * 8 + 16);
    if (!malloc_2)
        return 0;
    if (((uint64)pointer_1 & 0xFFFFFFFFFFFEFFFFLL) != 0) {
        value_2 = *pointer_1;
        *malloc_2 = *pointer_1;
        malloc_2[1] = pointer_1;
        AT(uint64, value_2, 8) = malloc_2;
        *pointer_1 = (int64)malloc_2;
    }
    pointer_2 = &malloc_2[value_1];
    malloc_2[value_1] = arg_2;
    malloc_2[value_1 + 1] = malloc_2;
    if ((arg_1 & 8) != 0)
        memset();
    return pointer_2 + 2;
}

extern _UNKNOWN inside_cc51a;

// HeapFree: unlinks a block from its heap list and frees it. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 heap_free(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int64 *pointer_1;
    uint64 *pointer_2;

    if (!arg_3)
        continue_at(inside_cc51a);
    if ((arg_1 & 0xFFFFFFFFFFFEFFFFLL) != 0) {
        pointer_1 = *(int64 **)(arg_3 - 8);
        value_1 = *pointer_1;
        pointer_2 = (uint64 *)pointer_1[1];
        AT(uint64, value_1, 8) = pointer_2;
        *pointer_2 = value_1;
    }
    return release_heap_block(arg_1, arg_2, arg_3);
}

// Frees the block and reports success.
int64 release_heap_block(int64 arg_1, int64 arg_2, int64 arg_3) {
    free();
    return 1;
}

// HeapReAlloc: resizes a block in place or moves it.
int64 heap_realloc(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    int64 value_1, heap_alloc_3, value_3;
    uint64 value_2;
    int64 *heap_alloc_2;
    int64 *pointer_1;
    uint64 *pointer_2;

    if (!arg_3)
        return 0;
    value_1 = arg_3;
    value_2 = *(uint64 *)(arg_3 - 16);
    if (value_2 >= arg_4) {
        if ((arg_2 & 0x10) != 0 || value_2 >> 1 < arg_4) {
            *(uint64 *)(arg_3 - 16) = arg_4;
            return value_1;
        }
    } else if ((arg_2 & 0x10) != 0) {
        return 0;
    }
    heap_alloc_2 = heap_alloc((int64 *)arg_1, arg_2, arg_4);
    if (!heap_alloc_2)
        return 0;
    heap_alloc_3 = (int64)heap_alloc_2;
    memcpy_import();
    if ((arg_1 & 0xFFFFFFFFFFFEFFFFLL) != 0) {
        pointer_1 = *(int64 **)(value_1 - 8);
        value_3 = *pointer_1;
        pointer_2 = (uint64 *)pointer_1[1];
        AT(uint64, value_3, 8) = pointer_2;
        *pointer_2 = value_3;
    }
    free();
    return heap_alloc_3;
}

// Returns the stored size of a heap block.
int64 heap_size(int64 arg_1, int64 arg_2, int64 arg_3) {
    return *(uint64 *)(arg_3 - 16);
}

// Returns the fixed handle of the process heap.
void *get_process_heap(void) {
    return 0x10000LL;
}

// Returns the single process heap in a list.
int64 get_process_heaps(int arg_1, uint64 *pointer_1) {
    if (arg_1)
        *pointer_1 = 0x10000;
    return 1;
}

// Creates a private heap as an empty block list.
uint64 *heap_create(int64 arg_1, int64 arg_2) {
    uint64 *malloc_2;
    uint64 *malloc_3;

    malloc_2 = (uint64 *)malloc(16);
    malloc_3 = malloc_2;
    if (malloc_2) {
        *malloc_2 = malloc_2;
        malloc_2[1] = malloc_2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
    }
    return malloc_3;
}

// Frees all blocks of a private heap and the heap itself.
int64 heap_destroy(uint64 arg_1) {
    uint64 *pointer_1;
    uint64 *pointer_2;

    if ((arg_1 & 0xFFFFFFFFFFFEFFFFLL) != 0) {
        pointer_1 = *(uint64 **)arg_1;
        if (pointer_1 != (uint64 *)arg_1) {
            do {
                pointer_2 = (uint64 *)*pointer_1;
                free();
                pointer_1 = pointer_2;
            } while (pointer_2 != (uint64 *)arg_1);
        }
        free();
        return 1;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
}

// Sets error 259 and returns false.
int64 heap_walk_no_more_items(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 259;
    return 0;
}

// Returns a fixed large free block size.
int64 heap_compact(void) {
    return 0x1000000;
}

// Reports the low fragmentation heap type.
int64 heap_query_information(int64 arg_1, int64 arg_2, uint32 *pointer_1, uint64 arg_3, uint64 *pointer_2) {
    if (pointer_2)
        *pointer_2 = 4;
    if ((uint32)arg_2 || !pointer_1 || arg_3 <= 3)
        return fail_heap_query(arg_1, arg_2);
    *pointer_1 = 2;
    return 1;
}

// Sets invalid parameter or small buffer error and returns false.
int64 fail_heap_query(int64 arg_1, int arg_2) {
    int value_1;

    value_1 = 87;
    if (!arg_2)
        value_1 = 122;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return 0;
}

// Stub that returns true.
int64 report_heap_success(void) {
    return 1;
}

// Returns the table of exported file mapping functions.
char ***get_file_mapping_export_table(void) {
    return &windows_memory_pointer_1f3910;
}

// Creates a file or memory backed mapping object, optionally named.
int64 create_file_mapping(int64 arg_1, uint64 *pointer_1, char arg_2, uint32 arg_3, uint32 arg_4, int64 malloc_2) {
    int64 value_1, mapping_object_2, value_6, value_9;
    int128 wide_1;
    uint64 value_2, malloc_3;
    bool value_3, value_4, value_7, value_10;
    int value_5, value_8;
    uint64 *mapping_object;
    char *named_mapping;
    char *named_mapping_2;
    uint64 *mapping_object_3;
    uint64 buffer_1[3];
    uint128 buffer_2[6];
    uint128 buffer_3[6];

    value_1 = arg_3;
    wide_1 = 0;
    ((int64 (*)())memset)(buffer_2, 0, sizeof(buffer_2));
    if (malloc_2) {
        wide_1 = 0;
        if ((int)convert_utf16_if_no_length(65001, 0, malloc_2, -1) <= 0) {
            *(uint32 *)(get_current_thread_block() + 7820) = 87;
            return 0;
        }
    }
    value_2 = (value_1 << 32) | arg_4;
    buffer_3[5] = wide_1;
    buffer_3[4] = wide_1;
    buffer_3[3] = wide_1;
    buffer_3[2] = wide_1;
    buffer_3[1] = wide_1;
    buffer_3[0] = wide_1;
    value_3 = arg_2 == 4;
    value_4 = arg_2 == 64;
    if (arg_1 == -1) {
        named_mapping_2 = find_named_mapping(buffer_2);
        if (!named_mapping_2) {
            value_10 = arg_2 == 64;
            value_6 = 0;
            while (*(uint32 *)((char *)&windows_memory_data_3d8320 + value_6 + 120)) {
                value_6 += 128;
                if (value_6 == 2048)
                    goto LABEL_33;
            }
            if (value_2 - 268435457 >= 0xFFFFFFFFF0000000LL) {
                malloc_3 = malloc(value_2 + 4096);
                *(uint64 *)((char *)&windows_memory_data_3d8320 + value_6 + 96) = malloc_3;
                if (malloc_3) {
                    named_mapping = (char *)&windows_memory_data_3d8320 + value_6;
                    *(uint64 *)((char *)&windows_memory_data_3d8320 + value_6 + 104) = (malloc_3 + 4095) & 0xFFFFFFFFFFFFF000LL;
                    value_9 = 0;
                    memset();
                    copy_string_bounded_import();
                    *(uint64 *)((char *)&windows_memory_data_3d8320 + value_6 + 112) = value_2;
                    *(uint32 *)((char *)&windows_memory_data_3d8320 + value_6 + 120) = 0;
                    value_4 = value_10;
                    goto LABEL_17;
                }
            }
        LABEL_33:
            value_7 = value_2 == 0;
            value_8 = 8;
            if (value_7)
                value_8 = 87;
            *(uint32 *)(get_current_thread_block() + 7820) = value_8;
            return 0;
        }
        named_mapping = named_mapping_2;
        value_2 = *((uint64 *)named_mapping_2 + 14);
        value_9 = 183;
    LABEL_17:
        mapping_object_3 = allocate_mapping_object();
        if (mapping_object_3) {
            mapping_object_2 = (int64)mapping_object_3;
            goto LABEL_19;
        }
        if (!*((uint32 *)named_mapping + 30)) {
            free();
            *((uint128 *)named_mapping + 7) = 0;
            *((uint128 *)named_mapping + 6) = 0;
            *((uint128 *)named_mapping + 5) = 0;
            *((uint128 *)named_mapping + 4) = 0;
            *((uint128 *)named_mapping + 3) = 0;
            *((uint128 *)named_mapping + 2) = 0;
            *((uint128 *)named_mapping + 1) = 0;
            *(uint128 *)named_mapping = 0;
        }
        goto LABEL_29;
    }
    if (!check_handle_is_plain_file(arg_1, buffer_3))
        return 0;
    value_5 = 5;
    if (!find_file_info(buffer_3, buffer_1)) {
    LABEL_37:
        *(uint32 *)(get_current_thread_block() + 7820) = value_5;
        return 0;
    }
    if (!value_2)
        value_2 = buffer_1[0];
    if (!value_2) {
        value_5 = 1006;
        goto LABEL_37;
    }
    if (value_2 > buffer_1[0]) {
        if (arg_2 != 64) {
            value_5 = 8;
            if (arg_2 != 4)
                goto LABEL_37;
        }
        value_5 = 5;
        if (!resize_virtual_file(buffer_3, value_2))
            goto LABEL_37;
    }
    mapping_object = allocate_mapping_object();
    if (!mapping_object) {
    LABEL_29:
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
    mapping_object_2 = (int64)mapping_object;
    value_9 = 0;
    named_mapping = 0;
LABEL_19:
    copy_string_bounded_import();
    AT(uint64, mapping_object_2, 120) = value_2;
    AT(uint8, mapping_object_2, 128) = value_4 || value_3;
    AT(uint64, mapping_object_2, 136) = named_mapping;
    AT(uint64, mapping_object_2, 8) = release_mapping_object;
    if (named_mapping)
        ++*((uint32 *)named_mapping + 30);
    *(uint32 *)(get_current_thread_block() + 7820) = value_9;
    return find_handle_of_object(mapping_object_2);
}

// Finds a mapping object by name in a table of 16.
char *find_named_mapping(uint8 *pointer_1) {
    int64 value_1;
    char *value_2;

    value_1 = 0;
    while (1) {
        if (*(uint32 *)((char *)&windows_memory_data_3d8320 + value_1 + 120)) {
            if (*pointer_1) {
                value_2 = (char *)&windows_memory_data_3d8320 + value_1;
                if (!(uint32)strcmp())
                    break;
            }
        }
        value_1 += 128;
        if (value_1 == 2048)
            return 0;
    }
    return value_2;
}

// Allocates a mapping handle object.
uint64 *allocate_mapping_object(void) {
    uint64 malloc_2;
    uint64 *malloc_3;

    malloc_2 = malloc(144);
    if (!malloc_2)
        return 0;
    malloc_3 = (uint64 *)malloc_2;
    memset();
    *malloc_3 = 0x156500008LL;
    if (!store_object_in_free_slot(malloc_3)) {
        free();
        return 0;
    }
    return malloc_3;
}

// Drops the mapping reference and frees the shared entry at zero.
int64 release_mapping_object(int64 arg_1) {
    int64 value_1, result;

    value_1 = AT(uint64, arg_1, 136);
    if (value_1) {
        if ((AT(uint32, value_1, 120))-- == 1) {
            result = free();
            AT(uint128, value_1, 112) = 0;
            AT(uint128, value_1, 96) = 0;
            AT(uint128, value_1, 80) = 0;
            AT(uint128, value_1, 64) = 0;
            AT(uint128, value_1, 48) = 0;
            AT(uint128, value_1, 32) = 0;
            AT(uint128, value_1, 16) = 0;
            *(uint128 *)value_1 = 0;
        }
    }
    return result;
}

// Opens an existing named mapping.
int64 open_file_mapping(int64 arg_1, int64 arg_2, int64 malloc_2) {
    char *named_mapping;
    char *text_1;
    uint64 *pointer_1;
    uint128 buffer_1[7];

    ((int64 (*)())memset)(buffer_1, 0, 96);
    if (malloc_2)
        convert_utf16_if_no_length(65001, 0, malloc_2, -1);
    named_mapping = find_named_mapping(buffer_1);
    if (named_mapping && (text_1 = named_mapping, (pointer_1 = allocate_mapping_object()) != 0)) {
        pointer_1[15] = *((uint64 *)text_1 + 14);
        *((uint8 *)pointer_1 + 128) = 1;
        pointer_1[17] = text_1;
        pointer_1[1] = release_mapping_object;
        ++*((uint32 *)text_1 + 30);
        return find_handle_of_object(pointer_1);
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 2;
        return 0;
    }
}

// Maps a view of a mapping object, loading the file bytes.
uint64 map_view_of_file(uint8 *pointer_1, int64 arg_1, uint32 arg_2, uint32 arg_3, uint64 arg_4) {
    int64 value_1, up_handle_object, value_7, value_8, value_10;
    uint64 value_2, value_3, value_5, value_6, malloc_2, value_9;
    bool value_4;
    uint8 buffer_1[104];
    uint64 buffer_2[7];

    value_1 = arg_2;
    up_handle_object = look_up_handle_object(pointer_1);
    if (!up_handle_object || *(uint32 *)up_handle_object != 1448083464) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    value_2 = (value_1 << 32) | arg_3;
    value_3 = AT(uint64, up_handle_object, 120);
    value_4 = value_3 <= value_2;
    value_5 = value_3 - value_2;
    if (value_4 || value_5 < arg_4) {
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    if (arg_4)
        value_5 = arg_4;
    value_7 = 0;
    while (*(uint64 *)&windows_memory_data_3d8b20[value_7 + 8]) {
        value_7 += 144;
        if (value_7 == 4608)
            goto LABEL_14;
    }
    value_8 = AT(uint64, up_handle_object, 136);
    if (value_8) {
        value_6 = value_2 + AT(uint64, value_8, 104);
        *(uint64 *)&windows_memory_data_3d8b20[value_7] = 0;
        *(uint64 *)&windows_memory_data_3d8b20[value_7 + 8] = value_6;
        *(uint64 *)&windows_memory_data_3d8b20[value_7 + 16] = value_5;
        *(uint64 *)&windows_memory_data_3d8b20[value_7 + 24] = value_2;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 32] = 0;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 48] = 0;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 64] = 0;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 80] = 0;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 96] = 0;
        *(uint128 *)&windows_memory_data_3d8b20[value_7 + 112] = 0;
        windows_memory_data_3d8b20[value_7 + 128] = 0;
        *(uint64 *)&windows_memory_data_3d8b20[value_7 + 136] = value_8;
        ++*(uint32 *)(AT(uint64, up_handle_object, 136) + 120LL);
    } else {
        ((int64 (*)())memset)(buffer_1, 0, 96);
        buffer_1[96] = (AT(uint8, up_handle_object, 128) != 0) & ((uint8)arg_1 >> 1);
        value_10 = 0;
        copy_string_bounded_import();
        if (value_5 - 268435457 < 0xFFFFFFFFF0000000LL || (malloc_2 = malloc(value_5 + 4096)) == 0) {
        LABEL_14:
            *(uint32 *)(get_current_thread_block() + 7820) = 8;
            return 0;
        }
        buffer_2[1] = &windows_memory_data_3d8b20[value_7];
        value_9 = (malloc_2 + 4095) & 0xFFFFFFFFFFFFF000LL;
        memset();
        buffer_2[0] = 0;
        *(uint64 *)&windows_memory_data_3d8b20[value_7 + 8] = value_9;
        if (load_whole_file(buffer_1, buffer_2)) {
            if (buffer_2[0] > value_2)
                memcpy_import();
            free();
            memcpy_import();
            return *(uint64 *)&windows_memory_data_3d8b20[value_7 + 8];
        } else {
            free();
            value_6 = 0;
            memset();
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
        }
    }
    return value_6;
}

// Passes its arguments on to the view mapping routine.
int64 map_view_of_file_thunk(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return map_view_of_file((uint8 *)arg_1, arg_2, arg_3, arg_4, arg_5);
}

// Finds the view of an address and writes it back.
int64 flush_view_of_file(int64 arg_1) {
    int64 value_1, value_2;
    uint8 write_back_view_2;

    value_1 = 0;
    while (1) {
        value_2 = *(uint64 *)((char *)&windows_memory_data_3d8b20 + value_1 + 8);
        if (value_2) {
            if (arg_1 - value_2 >= 0 && (uint64)(arg_1 - value_2) < *(uint64 *)((char *)&windows_memory_data_3d8b20 + value_1 + 16))
                break;
        }
        value_1 += 144;
        if (value_1 == 4608) {
            *(uint32 *)(get_current_thread_block() + 7820) = 87;
            return 0;
        }
    }
    write_back_view_2 = write_back_view((int64)&windows_memory_data_3d8b20 + value_1);
    *(uint32 *)(get_current_thread_block() + 7820) = 5 * (write_back_view_2 ^ 1);
    return write_back_view_2;
}

// Writes a writable view's bytes back to its file.
char write_back_view(int64 arg_1) {
    if (!AT(uint8, arg_1, 128))
        return 1;
    if (open_file_for_writing(arg_1 + 32))
        return write_virtual_file_range(arg_1 + 32, AT(uint64, arg_1, 24), AT(uint64, arg_1, 8), AT(uint64, arg_1, 16));
    return 0;
}

// Writes back and releases the view at an address.
int64 unmap_view_of_file(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    int64 value_1, value_2, value_3;
    uint8 write_back_view_2;

    value_1 = 0;
    while (1) {
        value_2 = *(uint64 *)((char *)&windows_memory_data_3d8b20 + value_1 + 8);
        if (value_2) {
            if (arg_1 - value_2 >= 0 && (uint64)(arg_1 - value_2) < *(uint64 *)((char *)&windows_memory_data_3d8b20 + value_1 + 16))
                break;
        }
        value_1 += 144;
        if (value_1 == 4608) {
            *(uint32 *)(get_current_thread_block() + 7820) = 87;
            return 0;
        }
    }
    write_back_view_2 = write_back_view((int64)&windows_memory_data_3d8b20 + value_1);
    free();
    value_3 = *(uint64 *)((char *)&windows_memory_data_3d8b20 + value_1 + 136);
    if (value_3) {
        if ((AT(uint32, value_3, 120))-- == 1) {
            free();
            AT(uint128, value_3, 112) = 0;
            AT(uint128, value_3, 96) = 0;
            AT(uint128, value_3, 80) = 0;
            AT(uint128, value_3, 64) = 0;
            AT(uint128, value_3, 48) = 0;
            AT(uint128, value_3, 32) = 0;
            AT(uint128, value_3, 16) = 0;
            *(uint128 *)value_3 = 0;
        }
    }
    memset();
    *(uint32 *)(get_current_thread_block() + 7820) = 5 * (write_back_view_2 ^ 1);
    return write_back_view_2;
}

// VirtualAlloc: reserves or commits pages, without executable memory.
char *virtual_alloc(char *text_1, int64 arg_1, int64 arg_2, char arg_3) {
    int64 value_1, value_2, near_game, value_3, value_4;
    uint64 malloc_2;
    char *text_2;
    char *near_game_2;

    text_2 = text_1;
    if (!text_1) {
        if ((arg_3 & 0xF0) == 0) {
            if ((uint64)(arg_1 - 33554433) <= 0xFFFFFFFFFDFFFFFFLL) {
            LABEL_17:
                *(uint32 *)(get_current_thread_block() + 7820) = 87;
                return 0;
            }
            value_3 = ((uint32)arg_1 + 4095) & 0x7FFF000;
            value_4 = 0;
            while (*(uint64 *)((char *)&windows_memory_data_3e0d10 + value_4)) {
                value_4 += 24;
                if (value_4 == 1536)
                    goto LABEL_24;
            }
            malloc_2 = malloc(value_3 + 4096);
            if (malloc_2) {
                text_2 = (char *)((malloc_2 + 4095) & 0xFFFFFFFFFFFFF000LL);
                *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_4) = text_2;
                *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_4 + 8) = malloc_2;
                *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_4 + 16) = value_3;
                memset();
                return text_2;
            }
        LABEL_24:
            *(uint32 *)(get_current_thread_block() + 7820) = 5;
            return 0;
        }
    LABEL_10:
        near_game = allocate_near_game_if_small(text_1, arg_1);
        if (near_game) {
            near_game_2 = (char *)near_game;
            memset();
            return near_game_2;
        }
        if (!windows_memory_byte_3e0d04) {
            windows_memory_byte_3e0d04 = 1;
            write_log_line_cc1cc("no executable pages for %llu bytes at %p", arg_1, text_1);
        }
        if (!windows_memory_byte_3e1310) {
            windows_memory_byte_3e1310 = 1;
            write_log_line_cc1cc(aTheModWantsExe);
        }
        goto LABEL_24;
    }
    if (is_range_in_reserved_pages(text_1, arg_1))
        return text_2;
    if ((arg_3 & 0xF0) != 0)
        goto LABEL_10;
    value_1 = 16;
    while (1) {
        value_2 = *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_1 - 16);
        if (value_2) {
            if ((uint64)&text_1[-value_2] < *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_1))
                return text_2;
        }
        value_1 += 24;
        if (value_1 == 1552)
            goto LABEL_17;
    }
}

// VirtualFree: decommits or releases an allocated region.
int64 virtual_free(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_2, value_3;
    char *text_1;

    if (is_range_in_reserved_pages(arg_1, 1u)) {
        value_1 = 1;
        if (arg_3 != 0x8000 || free_reserved_pages(arg_1))
            return value_1;
    LABEL_9:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_2 = 16;
    while (1) {
        value_3 = *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_2 - 16);
        if (value_3) {
            if ((uint64)(arg_1 - value_3) < *(uint64 *)((char *)&windows_memory_data_3e0d10 + value_2))
                break;
        }
        value_2 += 24;
        if (value_2 == 1552)
            goto LABEL_9;
    }
    value_1 = 1;
    if (arg_3 == 0x8000) {
        if (value_3 == arg_1) {
            text_1 = (char *)&windows_memory_data_3e0d10 + value_2 - 16;
            free();
            remove_region_from_table(*((uint64 *)text_1 + 1), *((uint64 *)text_1 + 2) + 4096LL);
            *(uint128 *)text_1 = 0;
            *((uint64 *)text_1 + 2) = 0;
            return value_1;
        }
        goto LABEL_9;
    }
    return value_1;
}

// VirtualProtect: changes page rights, logging game addresses that are untranslated.
int64 virtual_protect(char *text_1, int64 arg_1, char arg_2, uint32 *pointer_1) {
    int64 result, value_1;
    char *text_2;

    if ((uint8)is_range_in_watched_fields(text_1, arg_1) || is_range_in_reserved_pages(text_1, arg_1)) {
        if (!is_range_in_reserved_pages(text_1, arg_1))
            start_mod_turn_if_needed();
        goto LABEL_8;
    }
    if (match_special_game_address(text_1, arg_1) || (uint8)is_range_in_menu_fields_if_set() || is_range_in_pose_field(text_1, arg_1)) {
    LABEL_8:
        result = 1;
        if (pointer_1)
            *pointer_1 = 32;
        return result;
    }
    text_2 = &text_1[-get_game_image_base()];
    if ((uint64)text_2 < get_game_image_size()) {
        log_untranslated_memory_access(aRights, text_1, arg_1);
    LABEL_21:
        *(uint32 *)(get_current_thread_block() + 7820) = 5;
        return 0;
    }
    if (!(uint8)is_memory_writable())
        goto LABEL_21;
    if ((arg_2 & 0xF0) != 0) {
        if (!windows_memory_byte_3e1310) {
            windows_memory_byte_3e1310 = 1;
            write_log_line_cc1cc(aTheModWantsExe, arg_1);
        }
        if (int_3e0ac0 <= 0)
            goto LABEL_21;
        value_1 = 0;
        while ((uint64)&text_1[-*(uint64 *)((char *)&data_3dfd40 + value_1 + 16)] >= *(uint64 *)((char *)&data_3dfd40 + value_1 + 24)) {
            value_1 += 72;
            if (72LL * (uint32)int_3e0ac0 == value_1)
                goto LABEL_21;
        }
    }
    result = 1;
    if (pointer_1)
        *pointer_1 = 4;
    return result;
}

// Logs once per page that a mod touches PC game memory with no translation.
uint64 log_untranslated_memory_access(int64 arg_1, uint64 arg_2, int arg_3) {
    int64 value_1, value_2, value_3, game_image_base;
    uint64 result;

    value_1 = *(uint64 *)&arg_3;
    result = arg_2 >> 12;
    value_2 = windows_memory_int_3e1520;
    if (windows_memory_int_3e1520 <= 0) {
    LABEL_7:
        ++windows_memory_int_3e1520;
        windows_memory_data_3e1320[value_2] = result;
        game_image_base = get_game_image_base();
        return write_log_line_cc1cc("%s of untranslated memory of the PC game: +%#llx (%llu bytes)", (const char *)arg_1,
                                    arg_2 - game_image_base, value_1);
    } else {
        value_3 = 0;
        while (windows_memory_data_3e1320[value_3] != result) {
            if (windows_memory_int_3e1520 == ++value_3) {
                if (windows_memory_int_3e1520 != 64)
                    goto LABEL_7;
                return result;
            }
        }
    }
    return result;
}

// Stub that returns true.
int64 flush_instruction_cache(void) {
    return 1;
}

// ReadProcessMemory with checks for untranslated game addresses.
int64 read_process_memory(int64 arg_1, char *text_1, char *text_2, char *text_3, char **pointer_1) {
    uint64 translate_image_address_2;
    uint8 value_1;
    int value_2;
    const void *pointer_2;
    char *text_4;
    char *text_5;

    translate_image_address_2 = translate_image_address(text_1, text_3);
    if (translate_image_address_2 &&
        (pointer_2 = (const void *)translate_image_address_2, is_memory_readable(translate_image_address_2, text_3)) &&
        (uint32)copy_bytes_and_succeed(text_2, pointer_2, text_3)) {
        replace_person_pointers_in_copy(pointer_2, text_2, text_3);
        value_1 = 1;
    } else {
        text_4 = &text_1[-get_game_image_base()];
        if ((uint64)text_4 < get_game_image_size())
            log_untranslated_memory_access(aRead, text_1, (int)text_3);
        value_1 = 0;
    }
    if (pointer_1) {
        text_5 = 0;
        if (value_1)
            text_5 = text_3;
        *pointer_1 = text_5;
    }
    value_2 = 299;
    if (value_1)
        value_2 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_2;
    return value_1;
}

// WriteProcessMemory with checks for untranslated game addresses.
int64 write_process_memory(int64 arg_1, char *text_1, char *text_2, char *text_3, char **pointer_1) {
    int bytes;
    uint8 value_1;
    char *text_4;
    char *text_5;
    char *text_6;

    if ((uint8)is_range_in_watched_fields(text_1, text_3)) {
        start_mod_turn_if_needed();
        goto LABEL_3;
    }
    text_4 = &text_1[-get_game_image_base()];
    if ((uint64)text_4 >= get_game_image_size() && (uint8)is_memory_writable()) {
    LABEL_3:
        bytes = copy_bytes_and_succeed(text_1, text_2, text_3);
        value_1 = 1;
        if (bytes)
            goto LABEL_10;
    }
    text_5 = &text_1[-get_game_image_base()];
    if ((uint64)text_5 < get_game_image_size())
        log_untranslated_memory_access(aWrite, text_1, (int)text_3);
    value_1 = 0;
LABEL_10:
    if (pointer_1) {
        text_6 = 0;
        if (value_1)
            text_6 = text_3;
        *pointer_1 = text_6;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 5 * (value_1 ^ 1);
    return value_1;
}

// Describes the memory region around an address.
int64 virtual_query(uint64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 value_1, value_5, value_8, image_range_end_3, value_14, value_15, value_16, value_21;
    uint64 value_2, value_3, image_range_end, value_6, value_7, game_image_base, value_9, image_range_end_2, value_10, value_12, value_19,
        value_22;
    int value_4, value_11, value_18, value_23, is_memory_writable_2;
    bool value_13, value_17;
    char value_20;
    uint64 *pointer_1;
    void *pointer_2;
    uint64 buffer_1[2];

    value_1 = arg_2;
    yield_if_running_too_long();
    if (arg_1 >> 16 > 0x7FFFFFFE || arg_3 <= 0x2F) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    value_2 = arg_1 & 0xFFFFFFFFFFFFF000LL;
    value_3 = (arg_1 & 0xFFFFFFFFFFFFF000LL) - get_game_image_base();
    if (value_3 < get_game_image_size()) {
        if (is_address_in_patched_range(arg_1 & 0xFFFFFFFFFFFFF000LL)) {
            if (value_2 - get_game_image_base() <= 0xFFF) {
                image_range_end = value_2 + 4096;
                LOW8(value_11) = is_memory_readable(arg_1 & 0xFFFFFFFFFFFFF000LL, 1);
                value_23 = value_11;
            } else {
                LOW8(is_memory_writable_2) = is_listed_image_page(arg_1 & 0xFFFFFFFFFFFFF000LL);
                image_range_end = value_2 + 4096;
                LOW8(value_4) = is_memory_readable(arg_1 & 0xFFFFFFFFFFFFF000LL, 1);
                value_23 = value_4;
                if (!(uint8)is_memory_writable_2) {
                    is_memory_writable_2 = is_memory_writable();
                LABEL_31:
                    value_22 = arg_1 & 0xFFFFFFFFFFFFF000LL;
                    goto LABEL_32;
                }
            }
            is_memory_writable_2 = 0;
            goto LABEL_31;
        }
        image_range_end = find_image_range_end(arg_1 & 0xFFFFFFFFFFFFF000LL);
        is_memory_writable_2 = 0;
        value_23 = 0;
        goto LABEL_31;
    }
    value_21 = arg_2;
    find_memory_region(buffer_1, arg_1 & 0xFFFFFFFFFFFFF000LL);
    value_6 = arg_1 & 0xFFFFFFFFFFFFF000LL;
    if (value_20)
        value_6 = buffer_1[0];
    value_22 = value_6;
    value_7 = buffer_1[1];
    value_23 = value_6;
    is_memory_writable_2 = value_6;
    game_image_base = get_game_image_base();
    image_range_end = game_image_base;
    if (value_7 < game_image_base)
        image_range_end = value_7;
    if (game_image_base <= value_2)
        image_range_end = value_7;
    if (int_3e0ac0 <= 0) {
        value_1 = value_21;
    } else {
        value_8 = 0;
        value_1 = value_21;
        do {
            value_9 = *(uint64 *)((char *)&data_3dfd40 + value_8 + 16);
            image_range_end_2 = value_9;
            if (image_range_end < value_9)
                image_range_end_2 = image_range_end;
            if (value_2 >= value_9)
                image_range_end_2 = image_range_end;
            value_10 = (*(uint64 *)((char *)&data_3dfd40 + value_8 + 24) + value_9 + 4095) & 0xFFFFFFFFFFFFF000LL;
            image_range_end = value_10;
            if (image_range_end_2 < value_10)
                image_range_end = image_range_end_2;
            if (value_10 <= value_2)
                image_range_end = image_range_end_2;
            value_8 += 72;
        } while (72LL * (uint32)int_3e0ac0 != value_8);
    }
LABEL_32:
    image_range_end_3 = 0x7FFFFFFF0000LL;
    if (image_range_end < 0x7FFFFFFF0000LL)
        image_range_end_3 = image_range_end;
    value_12 = image_range_end_3 & 0x7FFFFFFFF000LL;
    apply_police_sheets_if_outside(arg_1 & 0xFFFFFFFFFFFFF000LL, image_range_end_3 & 0x7FFFFFFFF000LL);
    AT(uint128, value_1, 24) = 0;
    AT(uint128, value_1, 8) = 0;
    AT(uint64, value_1, 40) = 0;
    *(uint64 *)value_1 = value_2;
    value_13 = value_12 <= value_2;
    value_14 = value_12 - value_2;
    value_15 = 4096;
    if (!value_13)
        value_15 = value_14;
    AT(uint64, value_1, 24) = value_15;
    AT(uint64, value_1, 32) = 0x100010000LL;
    value_5 = 48;
    if ((uint8)value_23) {
        value_16 = (uint32)int_3e0ac0;
        if (int_3e0ac0 <= 0) {
        LABEL_41:
            pointer_1 = 0;
        } else {
            pointer_1 = &data_3dfd40;
            while (arg_1 - pointer_1[2] >= pointer_1[3]) {
                pointer_1 += 9;
                if (!--value_16)
                    goto LABEL_41;
            }
        }
        AT(uint32, value_1, 32) = 4096;
        value_17 = !is_listed_image_page(arg_1 & 0xFFFFFFFFFFFFF000LL);
        value_18 = 32;
        if (value_17)
            value_18 = 2 * (uint8)is_memory_writable_2 + 2;
        AT(uint32, value_1, 36) = value_18;
        if (pointer_1) {
            value_19 = pointer_1[2];
            LOW32(pointer_2) = 0x1000000;
        } else {
            pointer_2 = 0x20000LL;
            value_19 = value_22;
        }
        AT(uint64, value_1, 8) = value_19;
        AT(uint32, value_1, 16) = value_18;
        AT(uint32, value_1, 40) = (uint32)pointer_2;
    }
    return value_5;
}

// NtQueryVirtualMemory for the basic information class only.
int64 query_virtual_memory_native(int64 arg_1, int64 arg_2, int arg_3) {
    int64 value_1, value_2, result;
    int64 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    pointer_1 = 0;
    result = 3221225475LL;
    if (!arg_3)
        return query_memory_with_length(arg_1, arg_2, *(int64 *)&arg_3, value_1, value_2, pointer_1);
    return result;
}

// Runs the region query and reports the returned length and status.
int64 query_memory_with_length(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 *pointer_1) {
    int64 virtual_query_2, result;
    bool value_1;

    virtual_query_2 = virtual_query(arg_2, arg_4, arg_5);
    if (pointer_1)
        *pointer_1 = virtual_query_2;
    value_1 = virtual_query_2 == 0;
    result = 3221225485LL;
    if (!value_1)
        return 0;
    return result;
}

// Marks for each listed address whether its page is readable.
int64 query_working_set(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, value_3;
    uint64 value_4;
    bool value_5;

    yield_if_running_too_long();
    if (arg_3 >= 0x10) {
        value_1 = arg_3 & 0xFFFFFFF0;
        value_2 = 0;
        do {
            value_3 = AT(uint64, arg_2, value_2);
            value_4 = value_3 - get_game_image_base();
            value_5 = value_4 >= get_game_image_size() && is_memory_readable(AT(uint64, arg_2, value_2), 1);
            *(uint64 *)(arg_2 + value_2 + 8) = value_5;
            value_2 += 16;
        } while (value_1 != value_2);
    }
    return 1;
}

// Fills the memory status structure with fixed values.
int64 global_memory_status_ex(int64 arg_1) {
    if (!arg_1 || *(uint32 *)arg_1 != 64)
        return fail_memory_status_parameter();
    *(uint64 *)arg_1 = 0x4B00000040LL;
    AT(uint64, arg_1, 8) = 0x400000000LL;
    AT(uint64, arg_1, 16) = 0x100000000LL;
    AT(uint64, arg_1, 24) = 0x400000000LL;
    AT(uint64, arg_1, 32) = 0x100000000LL;
    AT(uint64, arg_1, 40) = 0x800000000000LL;
    AT(uint64, arg_1, 48) = 0x7F0000000000LL;
    AT(uint64, arg_1, 56) = 0;
    return 1;
}

// Sets invalid parameter and returns false.
int64 fail_memory_status_parameter(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 87;
    return 0;
}

// IsBadReadPtr: false for zero length, else checks readability.
int64 is_bad_read_pointer(int64 arg_1, int64 arg_2) {
    if (arg_2)
        return check_range_unreadable(arg_1, arg_2);
    else
        return 0;
}

// Returns true when a range cannot be read.
int64 check_range_unreadable(int64 translate_image_address_2, int64 arg_1) {
    return !is_memory_readable(translate_image_address_2, arg_1);
}

// IsBadWritePtr: false for zero length, else checks writability.
int64 is_bad_write_pointer(int64 arg_1, int64 arg_2) {
    if (arg_2)
        return check_range_unwritable();
    else
        return 0;
}

// Returns true when a range cannot be written.
int64 check_range_unwritable(void) {
    return (uint8)is_memory_writable() ^ 1u;
}

// Probably: stub that returns zero.
int64 is_bad_code_pointer(void) {
    return 0;
}

// Stub that returns true.
int64 return_true_memory_stub(void) {
    return 1;
}

// Frees a block given to the mod.
int64 CoTaskMemFree(int64 malloc_2) {
    return free_a8957(malloc_2);
}

// Allocates a block for the mod.
int64 CoTaskMemAlloc(int64 utf16_to_utf8) {
    return malloc_a8935(utf16_to_utf8);
}

// Allocates a block with a size header, optionally cleared.
uint64 *allocate_global_block(uint64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 *malloc_2;
    uint64 *malloc_3;

    if (arg_2 <= 0xFFFFFFFFFFFFFFEELL && (malloc_2 = (uint64 *)malloc(arg_2 + 16)) != 0) {
        malloc_3 = malloc_2;
        *malloc_2 = arg_2;
        malloc_2[1] = malloc_2;
        if ((arg_1 & 0x40) != 0)
            memset();
        return malloc_3 + 2;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
}

extern _UNKNOWN inside_df9ea;

// Frees a global block if the pointer is set. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 GlobalFree(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_df9ea);
    return free_global_block(arg_1);
}

// Releases a global block and returns zero.
int64 free_global_block(int64 arg_1) {
    free();
    return 0;
}

// Returns the block pointer and sets the error when it is null.
int64 GlobalLock(int64 arg_1) {
    int value_1;

    value_1 = 6;
    if (arg_1)
        value_1 = 0;
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return arg_1;
}

// Clears the last error and returns zero.
int64 GlobalUnlock(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return 0;
}

// Reads the size from the header before a block.
int64 GlobalSize(int64 arg_1) {
    if (arg_1)
        return *(uint64 *)(arg_1 - 16);
    else
        return 0;
}

// Resizes a global block, or returns it when only flags change.
int64 GlobalReAlloc(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, global_block_2;
    uint64 *global_block;

    if (!arg_1) {
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
        return 0;
    }
    value_1 = arg_1;
    if ((arg_3 & 0x80u) == 0LL) {
        global_block = allocate_global_block((uint32)arg_3, arg_2, arg_3);
        if (global_block) {
            global_block_2 = (int64)global_block;
            memcpy_import();
            free();
            return global_block_2;
        }
        return 0;
    }
    return value_1;
}

// Returns zero for a valid block, else reports an invalid handle.
int64 GlobalFlags(int64 arg_1) {
    int64 result;

    result = 0;
    if (!arg_1)
        return report_invalid_global_handle();
    return result;
}

// Sets invalid handle error and returns the invalid flag value.
int64 report_invalid_global_handle(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return 0x8000;
}

// Returns the pointer itself as its handle.
int64 GlobalHandle(int64 arg_1) {
    if (!arg_1)
        *(uint32 *)(get_current_thread_block() + 7820) = 6;
    return arg_1;
}

// Probably: forwards a pointer and size to the runtime reallocation.
int64 reallocate_shared_block(int64 arg_1, int64 arg_2) {
    return realloc(arg_1, arg_2);
}

// Converts the name and creates a file mapping.
int64 CreateFileMappingA(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4, int arg_5, int64 arg_6) {
    uint32 value_2, value_3;
    int value_4;
    int64 (*value_1)(uint8 *, int64, int64, int64, uint64, uint64);
    uint8 buffer_1[1052];

    value_4 = arg_5;
    value_2 = arg_4;
    value_3 = arg_3;
    if (windows_memory_byte_3e1d90 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint64, uint64))windows_memory_long_3e1d88;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, int64, int64, uint64, uint64))find_builtin_windows_function(aCreatefilemapp_0);
        windows_memory_long_3e1d88 = (int64)value_1;
        windows_memory_byte_3e1d90 = 1;
    }
    convert_argument_to_wide(buffer_1, arg_6);
    return value_1(buffer_1, arg_6, arg_2, arg_1, value_3, value_2);
}

// Converts the name and opens a file mapping.
int64 OpenFileMappingA(uint32 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_2;
    int64 (*value_1)(uint8 *, int64, uint64, uint64, int64);
    uint8 buffer_1[1040];

    if (windows_memory_byte_3e1da0 == 1) {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64))windows_memory_long_3e1d98;
    } else {
        value_1 = (int64 (*)(uint8 *, int64, uint64, uint64, int64))find_builtin_windows_function(aOpenfilemappin_0);
        windows_memory_long_3e1d98 = (int64)value_1;
        windows_memory_byte_3e1da0 = 1;
    }
    convert_argument_to_wide(buffer_1, arg_3);
    return value_1(buffer_1, arg_3, arg_2, arg_1, value_2);
}

// Reports whether one byte at an address cannot be read.
int64 IsBadCodePtr(int64 translate_image_address_2) {
    return !is_memory_readable(translate_image_address_2, 1);
}

extern _UNKNOWN inside_e1fa3;

// Checks a narrow string pointer up to a length. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 IsBadStringPtrA(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_e1fa3);
    return probe_narrow_string_memory(arg_1, arg_2);
}

// Walks a narrow string and reports unreadable memory.
int64 probe_narrow_string_memory(int64 arg_1, int64 arg_2) {
    int64 value_1, result;

    value_1 = 0;
    while (is_memory_readable(arg_1 + value_1, 1)) {
        result = 0;
        if (AT(uint8, arg_1, value_1)) {
            if (arg_2 - 1 != value_1++)
                continue;
        }
        return result;
    }
    return 1;
}

extern _UNKNOWN inside_e2003;

// Checks a wide string pointer up to a length. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 IsBadStringPtrW(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_e2003);
    return probe_wide_string_memory(arg_1, arg_2);
}

// Walks a wide string and reports unreadable memory.
int64 probe_wide_string_memory(int64 arg_1, int64 arg_2) {
    int64 value_1, result;
    uint64 translate_image_address_2;

    value_1 = 0;
    translate_image_address_2 = arg_1;
    while (is_memory_readable(translate_image_address_2, 2)) {
        result = 0;
        if (*(uint16 *)(arg_1 + 2 * value_1)) {
            translate_image_address_2 += 2LL;
            if (arg_2 - 1 != value_1++)
                continue;
        }
        return result;
    }
    return 1;
}

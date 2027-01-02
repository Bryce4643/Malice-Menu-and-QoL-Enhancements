// ============================================================================
//  Windows Registry
//  The registry, as far as mods ask for it.
//
//  In this file:
//    Windows Registry                             12
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Registry
// ============================================================================

// Denies a narrow registry write and logs the name.
int64 PC_CALL refuse_registry_write_ansi(int64 arg_1) {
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
    return 5;
}

// Denies a wide registry write and logs the name.
int64 PC_CALL refuse_registry_write_wide(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Denies creating a registry key.
int64 PC_CALL RegCreateKeyExA(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];
    uint64 *pointer_1;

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
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Denies creating a registry key.
int64 PC_CALL RegCreateKeyExW(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];
    uint64 *pointer_1;

    if (pointer_1)
        *pointer_1 = 0;
    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Opens no key: not found for reading, denied for writing.
int64 PC_CALL RegOpenKeyExA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];
    uint64 *pointer_1;

    if (pointer_1)
        *pointer_1 = 0;
    if ((arg_4 & 0x50000026) == 0)
        return 2;
    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Opens no key: not found for reading, denied for writing.
int64 PC_CALL RegOpenKeyExW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];
    uint64 *pointer_1;

    if (pointer_1)
        *pointer_1 = 0;
    if ((arg_4 & 0x50000026) == 0)
        return 2;
    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Denies writing a registry value.
int64 PC_CALL RegSetValueA(int64 arg_1, int64 arg_2) {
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
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Denies writing a registry value.
int64 PC_CALL RegSetValueW(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 5;
}

// Clears the key handle and returns not found.
int64 fail_registry_open(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2;
}

// Returns the not found error.
int64 report_registry_not_found(void) {
    return 2;
}

// Returns the no more items error.
int64 report_registry_no_more_items(void) {
    return 259;
}

// Returns success without doing anything.
int64 close_registry_key(void) {
    return 0;
}

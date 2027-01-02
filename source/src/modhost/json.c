// ============================================================================
//  Json
//  Reading of JSON.
//
//  In this file:
//    Json                                         2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Json
// ============================================================================

// Writes one catalogue item as a JSON object.
int64 append_catalog_item_json(uint8 *pointer_1, uint32 *pointer_2, int arg_1) {
    int64 value_1, value_6;
    uint32 value_2;
    uint64 value_3;
    char value_4, value_5;
    int value_7, value_8;
    char *label;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 buffer_1[8];

    value_8 = arg_1;
    if (arg_1) {
        label = (char *)*((uint64 *)pointer_2 + 2);
    } else {
        value_1 = pointer_2[6];
        if ((uint32)value_1)
            label = (char *)get_label_for_hash(value_1);
        else
            label = 0;
    }
    value_7 = 0;
    value_6 = 0;
    if (pointer_2[6] && (*((uint8 *)pointer_2 + 28) || label && *label))
        measure_text_length_import();
    value_2 = *pointer_1;
    if ((value_2 & 1) != 0)
        value_3 = *((uint64 *)pointer_1 + 1);
    else
        value_3 = value_2 >> 1;
    text_1 = aKind_0;
    if (value_3 >= 2)
        text_1 = aKind;
    string_append_cstring(pointer_1, text_1);
    string_append_cstring(pointer_1, (int64)pointer_1eafc0[*pointer_2]);
    string_append_cstring(pointer_1, aKey);
    string_append_cstring(pointer_1, *((uint64 *)pointer_2 + 1));
    string_append_cstring(pointer_1, aId);
    string_append_cstring(pointer_1, *((uint64 *)pointer_2 + 2));
    string_append_cstring(pointer_1, aLabel);
    string_append_cstring(pointer_1, &value_6);
    string_append_cstring(pointer_1, aName_0);
    if (label) {
        value_4 = *label;
        if (*label) {
            text_2 = label + 1;
            do {
                if ((uint8)value_4 > 0x1Fu) {
                    if (value_4 == 92 || value_4 == 34) {
                        string_push_back(pointer_1, 92);
                        value_5 = *(text_2 - 1);
                    } else {
                        value_5 = value_4;
                    }
                    string_push_back(pointer_1, value_5);
                } else {
                    measure_text_length_import();
                    string_append_cstring(pointer_1, buffer_1);
                }
                value_4 = *text_2++;
            } while (value_4);
        }
    }
    string_push_back(pointer_1, 34);
    if (*((uint64 *)pointer_2 + 4)) {
        string_append_cstring(pointer_1, aSlot);
        string_append_cstring(pointer_1, *((uint64 *)pointer_2 + 4));
        string_push_back(pointer_1, 34);
    }
    text_3 = text_157929;
    if ((uint8)value_8)
        text_3 = aAddonTrue;
    return string_append_cstring(pointer_1, text_3);
}

// Probably: reads focused and home fields from a JSON message.
int64 parse_app_state_json(int64 arg_1, int64 arg_2) {
    int64 result;

    result = import_thunk_libc_1b8();
    if (result) {
        result = import_thunk_libc_1b8();
        if (result) {
            result = import_thunk_libc_178();
            if ((uint32)result == 1) {
                for (result = 8; result != 176; result += 12)
                    ;
            }
        }
    }
    return result;
}

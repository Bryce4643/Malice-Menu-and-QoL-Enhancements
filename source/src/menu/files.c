// ============================================================================
//  Files
//  Reading and writing files, the game's data tables, and favorites and
//  garage file requests.
//
//  In this file:
//    Reading And Writing                          4
//    Data Tables                                  10
//    Favorites And Garage                         5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Reading And Writing
// ============================================================================

// Opens a file and reads it into a buffer through kernel calls.
int64 read_file_into_buffer(int64 text, int64 arg_1, uint32 arg_2) {
    uint32 value_1, value_2;

    value_1 = -1;
    if (file_open_function) {
        if (file_write_function) {
            if (data_2cec40) {
                value_1 = file_open_function(text, 0, 0);
                if ((value_1 & 0x80000000) == 0) {
                    value_2 = data_2cec40(value_1, arg_1, arg_2);
                    ((long (*)())file_write_function)(value_1);
                    return value_2;
                }
            }
        }
    }
    return value_1;
}

// Writes data to a temporary file and renames it over the target.
int64 write_file_atomically(int64 text, int64 arg_1, int arg_2) {
    uint32 value_1;
    int64 value_2;
    uint8 *append_string_2;
    uint8 buffer_1[112];

    value_1 = -1;
    if (file_open_function) {
        if (file_read_function) {
            if (file_write_function) {
                if (data_2cec28) {
                    if (file_rename_function) {
                        append_string_2 = append_string(buffer_1, (uint8 *)text);
                        append_string(append_string_2, ".tmp");
                        ((long (*)())data_2cec28)("/data/leonida", 511);
                        ((long (*)())data_2cec28)("/data/leonida/config", 511);
                        value_1 = file_open_function(buffer_1, 1537, 438);
                        if ((value_1 & 0x80000000) == 0) {
                            value_2 = file_read_function(value_1, arg_1, arg_2);
                            ((long (*)())file_write_function)(value_1);
                            if (value_2 == arg_2) {
                                return (uint32)((long (*)())file_rename_function)(buffer_1, text);
                            } else {
                                value_1 = -2;
                                if (value_2 < 0)
                                    return (uint32)value_2;
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Writes a file, or hands the data to a shared buffer for another side to write.
int64 save_file_or_queue(uint32 arg_1, int64 text, int64 arg_2, uint32 arg_3) {
    int64 old_loader_block, value_1;

    old_loader_block = get_old_loader_block();
    if (!old_loader_block)
        return write_file_atomically(text, arg_2, arg_3);
    value_1 = 0;
    *(uint32 *)(old_loader_block + 4LL * arg_1 + 48) = (*(uint32 *)(old_loader_block + 4LL * arg_1 + 48) | 1) + 2;
    while (arg_3 != value_1) {
        *(uint8 *)(old_loader_block + ((uint64)arg_1 << 9) + 80 + value_1) = AT(uint8, arg_2, value_1);
        ++value_1;
    }
    *(uint32 *)(old_loader_block + 4LL * arg_1 + 64) = arg_3;
    ++*(uint32 *)(old_loader_block + 4LL * arg_1 + 48);
    return 1;
}

// Reads a file, or copies the data delivered through the shared buffer.
int64 read_file_or_shared_copy(uint32 arg_1, int64 text, int64 arg_2, uint32 arg_3) {
    int64 value_1, old_loader_block, i;
    int value_2;
    uint64 value_3;

    value_1 = arg_3;
    old_loader_block = get_old_loader_block();
    if (!old_loader_block)
        return read_file_into_buffer(text, arg_2, value_1);
    value_2 = *(uint32 *)(old_loader_block + 4LL * arg_1 + 40);
    if (value_2 <= 0) {
        LOW32(value_1) = value_2 == 0 ? -1 : value_2;
    } else {
        if (value_2 < (uint32)value_1)
            value_1 = (uint32)value_2;
        value_3 = old_loader_block + ((uint64)arg_1 << 9) + 80;
        for (i = 0; value_1 != i; ++i)
            AT(uint8, arg_2, i) = AT(uint8, value_3, i);
    }
    return (uint32)value_1;
}

// ============================================================================
//  Data Tables
// ============================================================================

// Reads one row of a data list and builds its label. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 read_list_entry_row(uint32 arg_1, int *pointer_1, int64 text) {
    int64 value_1, data_table_record, data_table_record_2;
    uint32 value_2;
    int value_3;
    char *data_status_text;
    uint8 *label_text;
    uint8 *append_string_2;
    uint8 *append_number_2;
    int buffer_1[11];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    data_table_record = get_data_table_record(0xFu, arg_1, buffer_1);
    data_table_record_2 = data_table_record;
    value_2 = 0;
    if (text) {
        if (data_table_record)
            data_status_text = (char *)(data_table_record + 12);
        else
            data_status_text = get_data_status_text(buffer_1[0]);
        label_text = (uint8 *)copy_label_text(text, data_status_text);
    } else {
        label_text = 0;
    }
    if (data_table_record_2) {
        pointer_1[2] = AT(uint32, data_table_record_2, 8);
        *(uint64 *)pointer_1 = *(uint64 *)data_table_record_2;
        value_3 = *pointer_1;
        if (HIGH16(*pointer_1) == arg_1 && value_3 == *(uint32 *)data_table_record_2) {
            value_2 = 1;
            if (label_text != 0 && (uint16)value_3 == 327) {
                append_string_2 = append_string(label_text, " (");
                append_number_2 = append_number(append_string_2, pointer_1[2]);
                append_string(append_number_2, ")");
            }
        }
    }
    return value_2;
}

// Returns a record of a data file table, loading it through a cache.
int64 get_data_table_record(uint32 arg_1, uint32 arg_2, uint32 *pointer_1) {
    int64 value_1, value_2, value_4, value_7, value_11, value_12, value_15, value_16, value_20, value_21, value_23, value_30, value_31;
    uint64 value_3, value_5, value_26, value_29;
    int value_6, value_8, value_10, value_13, value_19, value_25, current_data_cache_next_slot, current_data_cache_next_slot_2, value_27,
        value_28, value_32, value_33;
    char value_9, value_35;
    uint32 value_14, i, value_17, value_18, value_34;
    int32 value_22, value_24;
    uint32 *pointer_2;
    uint16 *pointer_3;
    uint32 *pointer_4;
    uint16 *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint32 *j;
    uint8 *pointer_8;
    uint16 *pointer_9;
    uint32 *pointer_10;

    value_1 = 10LL * arg_1;
    value_2 = game_data_table_base + 4 * (uint32) * (uint16 *)((char *)&data_268180 + value_1 + 4);
    if ((uint32)is_data_unavailable()) {
        *pointer_1 = 3;
        return 0;
    }
    value_31 = arg_1;
    value_3 = ((uint64)(arg_1 + 1) << 32) | arg_2;
    value_4 = (uint8)((37 * arg_1) ^ arg_2 ^ BYTE1(arg_2));
    value_5 = files_data_2deba0[value_4];
    if (value_5 >> 22 == value_3) {
        *pointer_1 = 0;
        return data_table_memory + (value_5 & 0x3FFFFF);
    }
    pointer_3 = (uint16 *)((char *)&data_268180 + value_1);
    value_34 = arg_1;
    value_6 = 0;
    value_7 = value_2;
    value_8 = *(uint16 *)((char *)&data_268180 + value_1 + 2);
    pointer_4 = pointer_1;
    value_9 = value_31;
    value_10 = value_8;
    value_11 = value_7;
    while (value_6 < value_10) {
        value_12 = (value_6 + value_10) / 2;
        value_13 = value_12 + 1;
        if (*(uint32 *)(value_7 + 4 * value_12) > arg_2)
            value_13 = value_6;
        else
            LOW32(value_12) = value_10;
        value_10 = value_12;
        value_6 = value_13;
    }
    *pointer_4 = 2;
    if (!value_6)
        return 0;
    value_14 = value_6 - 1;
    pointer_9 = pointer_3;
    value_33 = value_8;
    value_29 = value_3;
    value_30 = value_4;
    if (!data_table_memory || value_14 >= cached_record_sizes[value_31]) {
        pointer_10 = pointer_4;
        if (!*(uint32 *)get_thread_text_buffer())
            data_table_last_status = value_34;
        if (data_load_status) {
            value_19 = (uint16)*pointer_3;
            pointer_8 = &files_data_2df42f;
            value_20 = 512;
            value_21 = 0;
            do {
                if (value_21 == 24) {
                    value_25 = (value_6 + value_19) | 0x1000000;
                    if (!*(uint32 *)get_thread_text_buffer()) {
                        last_data_request_frame = menu_frame_counter;
                        current_data_cache_next_slot = data_cache_next_slot;
                        current_data_cache_next_slot_2 = 16;
                        if ((uint32)data_cache_next_slot < 0x10)
                            current_data_cache_next_slot_2 = data_cache_next_slot;
                        value_26 = 0;
                        value_27 = 4 * current_data_cache_next_slot_2;
                        while (value_27 != value_26) {
                            value_28 = data_request_slot_queue[value_26 / 4];
                            value_26 += 4LL;
                            if (value_28 == value_25)
                                goto LABEL_65;
                        }
                        if ((uint32)data_cache_next_slot <= 0xF) {
                            data_request_slot_queue[data_cache_next_slot] = value_25;
                            data_cache_next_slot = current_data_cache_next_slot + 1;
                        }
                    }
                    goto LABEL_65;
                }
                value_22 = cached_record_keys[value_21];
                ++pointer_8;
                ++value_21;
                value_20 -= 512;
            } while (value_22 != ((value_6 + value_19) | 0x1000000));
            if (*pointer_8 == 2) {
                LOW16(value_32) = *pointer_3;
                if (!*(uint32 *)get_thread_text_buffer())
                    *(uint32 *)((char *)&cached_record_last_used + value_21 * 4 - 4) = menu_frame_counter;
                if (data_request_buffer) {
                    pointer_5 = (uint16 *)(data_request_buffer - value_20);
                    pointer_4 = pointer_10;
                    value_9 = value_31;
                    value_14 = value_6 - 1;
                    value_35 = 1;
                    goto LABEL_17;
                }
            }
        }
    LABEL_65:
        *pointer_10 = 1;
    LABEL_66:
        ++data_request_count;
        return 0;
    }
    value_35 = 0;
    value_32 = (uint16)*pointer_3;
    pointer_5 = (uint16 *)(((uint64)(uint32)(value_6 + value_32 - 2) << 9) + data_table_memory);
LABEL_17:
    pointer_2 = (uint32 *)(pointer_5 + 1);
    pointer_6 = (uint32 *)((char *)pointer_5 + 511);
    value_15 = 1LL << value_9;
    value_16 = (int)value_14;
    for (i = 0; i < *pointer_5 && pointer_2 && pointer_2 < pointer_6; ++i) {
        if ((value_15 & 0x7987C) != 0)
            value_17 = i + *(uint32 *)(value_11 + 4 * value_16);
        else
            value_17 = *pointer_2;
        if (value_17 == arg_2) {
            *pointer_4 = 0;
            if (!value_35)
                files_data_2deba0[value_30] = (value_29 << 22) | ((uint64)pointer_2 - data_table_memory);
            return (int64)pointer_2;
        }
        if (value_17 > arg_2)
            break;
        pointer_7 = pointer_4;
        value_18 = 0;
        for (j = (uint32 *)((char *)pointer_2 + *((uint8 *)pointer_9 + 6)); value_18 < *((uint8 *)pointer_9 + 7) && j < pointer_6;
             j = (uint32 *)((char *)j + 1)) {
            while (j < pointer_6 && *(uint8 *)j)
                j = (uint32 *)((char *)j + 1);
            ++value_18;
        }
        pointer_2 = 0;
        pointer_4 = pointer_7;
        if (j <= pointer_6)
            pointer_2 = j;
    }
    if (!value_35)
        return 0;
    value_23 = (int)(((int64)pointer_5 - data_request_buffer) / 512);
    value_24 = (value_6 + (uint16)value_32) | 0x1000000;
    if (cached_record_keys[value_23] != value_24 || cached_record_states[value_23] != 2) {
        *pointer_4 = 1;
        last_data_request_frame = menu_frame_counter;
        goto LABEL_66;
    }
    pointer_2 = 0;
    if ((value_15 & 0x7987C) != 0 && value_6 < value_33) {
        pointer_2 = 0;
        atomic_compare_exchange(&cached_record_keys[value_23], 0, value_24);
        *pointer_4 = 1;
        last_data_request_frame = menu_frame_counter;
        ++data_request_count;
    }
    return (int64)pointer_2;
}

// Returns why list data cannot be shown.
char *get_data_status_text(int arg_1) {
    char *result;

    if (arg_1 == 3) {
        if (get_data_shared_block()) {
            if (data_load_status < 0) {
                return translate_text("Data file differs (send the matching loader)");
            } else if (has_data_argument_error) {
                return translate_text("Needs loader update");
            } else {
                return translate_text("Data read error (see menu.log)");
            }
        } else {
            return translate_text("Data not available (needs LeonidaLoader)");
        }
    } else {
        result = "?";
        if (arg_1 == 1)
            return "...";
    }
    return result;
}

// Tells whether the data file cannot be used.
int64 is_data_unavailable(void) {
    return (get_data_shared_block() == 0 || data_load_status < 0) | (uint8)(data_load_failure_count >= 3);
}

// Returns the loader's data block if its mark is right.
int64 get_data_shared_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -64672) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 64672LL) == 827606088)
            return (*(uint64 *)0x9200000800) + 64672LL;
    }
    return result;
}

// Returns a named block of the data file, requesting it if not loaded.
int64 get_data_file_entry(int64 text, uint32 arg_1, int *pointer_1) {
    int data_entry_index, value_3;
    int64 current_outfit_pack_data, value_1, value_2;
    uint32 value_4, value_5;

    data_entry_index = find_data_entry_index(text);
    *pointer_1 = 0;
    if (data_entry_index == -1)
        return 0;
    if (data_entry_index < 0)
        goto LABEL_9;
    if (outfit_pack_block_states[data_entry_index] != 2) {
        atomic_compare_exchange(&outfit_pack_block_states[data_entry_index], 1, 0);
    LABEL_9:
        has_data_file_been_requested = 1;
        return 0;
    }
    current_outfit_pack_data = outfit_pack_data;
    value_1 = 16LL * (uint32)data_entry_index;
    value_2 = outfit_pack_data + value_1 + 16;
    if (!arg_1) {
        value_5 = *(uint32 *)(outfit_pack_data + value_1 + 24);
    LABEL_15:
        *pointer_1 = value_5;
        return AT(uint32, value_2, 4) + current_outfit_pack_data;
    }
    value_3 = *(uint32 *)(outfit_pack_data + value_1 + 28);
    if (value_3) {
        if (value_3 == arg_1) {
            value_4 = *(uint32 *)(outfit_pack_data + value_1 + 24);
        LABEL_14:
            value_5 = value_4 / arg_1;
            goto LABEL_15;
        }
    } else {
        value_4 = *(uint32 *)(outfit_pack_data + value_1 + 24);
        if (!(value_4 % arg_1))
            goto LABEL_14;
    }
    return 0;
}

// Finds a name's hash in the data file directory.
int64 find_data_entry_index(int64 text) {
    int64 current_outfit_pack_data, value_1, value_2;
    int hash_string_fnv_2;
    uint32 value_3;
    uint32 *pointer_1;

    current_outfit_pack_data = outfit_pack_data;
    hash_string_fnv_2 = hash_string_fnv((uint8 *)text);
    if (current_outfit_pack_data) {
        value_1 = AT(uint32, current_outfit_pack_data, 4);
        pointer_1 = (uint32 *)(current_outfit_pack_data + 16);
        value_2 = 0;
        value_3 = -1;
        while (value_1 != value_2) {
            if (*pointer_1 == hash_string_fnv_2)
                return (uint32)value_2;
            ++value_2;
            pointer_1 += 4;
        }
    } else {
        return (uint32)-2;
    }
    return value_3;
}

// Returns the message explaining why the data file is not ready.
int64 get_data_file_status_text(int64 text) {
    int data_entry_index, current_data_file_error_code, data_entry_index_2;

    data_entry_index = find_data_entry_index(text);
    current_data_file_error_code = data_file_error_code;
    data_entry_index_2 = data_entry_index;
    if (((data_entry_index < 0) & (get_outfit_packs_block() == 0)) != 0)
        return (int64)translate_text("Data not available (needs LeonidaLoader)");
    switch (current_data_file_error_code) {
    case 0:
        if (data_entry_index_2 < 0) {
            if (data_entry_index_2 != -2)
                return (int64)translate_text("Data file differs (send the matching loader)");
        } else if (outfit_pack_block_states[data_entry_index_2] == 2) {
            return (int64)translate_text("Data file differs (send the matching loader)");
        }
        return (int64)translate_text("Loading...");
    case -22:
        return (int64)translate_text("Needs loader update");
    case -12:
        return (int64)translate_text("Out of memory");
    case -8:
        return (int64)translate_text("Data file differs (send the matching loader)");
    case -60:
        return (int64)translate_text("helper not answering");
    default:
        return (int64)translate_text("Data read error (see menu.log)");
    }
}

// Returns the address of record N in a table of the data file.
int64 get_data_table_record_1517d9(int64 data_file_entry, uint32 arg_1, uint32 job_rank) {
    if (job_rank >= *(uint16 *)(data_file_entry + 8LL * arg_1 + 20))
        return 0;
    else
        return data_file_entry + *(uint32 *)(data_file_entry + 8LL * arg_1 + 16) +
               *(uint16 *)(data_file_entry + 8LL * arg_1 + 22) * job_rank;
}

// Returns a string of the data file by group and index.
void *get_data_string(int64 data_file_entry, int64 arg_1, int64 random_below) {
    uint32 *data_table_record;

    data_table_record = (uint32 *)get_data_table_record_1517d9(data_file_entry, arg_1, random_below);
    if (data_table_record)
        return (void *)(*data_table_record + data_file_entry);
    else
        return &data_265828;
}

// ============================================================================
//  Favorites And Garage
// ============================================================================

// Queues a change to the favorites for saving, or says they are busy.
int64 queue_favorite_change(int arg_1, int64 arg_2, uint64 arg_3, uint32 arg_4, int64 arg_5) {
    uint32 value_1;
    Vec256 vector_1;
    char *text;
    uint8 *text_2;

    value_1 = 0;
    if (!arg_3) {
        text_2 = 0;
    LABEL_9:
        show_refusal_message(text_2);
        return value_1;
    }
    if (!are_favorites_loaded || atomic_compare_exchange(&int_2ed75c, -1, 0)) {
        text = "Favorites are busy: try again";
        if (!are_favorites_loaded)
            text = "Favorites are not loaded yet";
        text_2 = translate_text(text);
        goto LABEL_9;
    }
    pack_favorite_entry(&vector_1, arg_2, arg_3, HIGH_INT32(arg_3), arg_4, arg_5);
    block_2ed760 = vector_1;
    int_2ed75c = arg_1;
    return 1;
}

// Packs a favorite's hash, kind and name into a record.
int64 pack_favorite_entry(int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int64 arg_6) {
    int64 result, value_1;
    int value_2, value_4;
    bool value_3, value_8;
    uint64 value_5, value_7;
    char value_6;

    *(uint32 *)arg_1 = arg_3;
    AT(uint32, arg_1, 4) = arg_4;
    result = arg_1;
    value_1 = arg_1 + 12;
    value_2 = (arg_2 << 28) | arg_5 & 0xFFFFFF;
    value_3 = arg_2 == 6;
    value_4 = 1350565888;
    if (!value_3)
        value_4 = value_2;
    value_5 = 0;
    AT(uint32, arg_1, 8) = value_4;
    AT(uint32, arg_1, 28) = 0;
    AT(uint128, arg_1, 12) = 0u;
    while (arg_6) {
        if (value_5 > 0x12)
            break;
        value_6 = AT(uint8, arg_6, value_5);
        if (!value_6)
            break;
        *(uint8 *)(value_1 + value_5++) = value_6;
    }
    do {
        value_7 = value_5;
        value_8 = value_5-- == 0;
    } while (!value_8 && AT(char, arg_6, value_7) <= -65);
    AT(uint8, value_1, value_7) = 0;
    return result;
}

// Queues a read or write of the garage file for the helper.
int64 request_garage_file_io(int64 arg_1) {
    int64 loader_file_channel;
    int value_1, value_3, value_4;
    uint32 value_2;

    loader_file_channel = get_loader_file_channel();
    value_1 = 3;
    if (garage_last_io_kind)
        value_1 = 2 * garage_last_io_kind + 33;
    value_2 = 0;
    if (loader_file_channel && !outfit_file_request && AT(uint32, loader_file_channel, 8) == AT(uint32, loader_file_channel, 12)) {
        value_3 = arg_1 + value_1;
        AT(uint32, loader_file_channel, 4) = value_3;
        AT(uint64, loader_file_channel, 16) = garage_file_buffer;
        value_4 = 10176;
        AT(uint32, loader_file_channel, 24) = 10176;
        if (!(uint32)arg_1)
            value_4 = 0;
        AT(uint32, loader_file_channel, 28) = value_4;
        garage_io_sequence = (AT(uint32, loader_file_channel, 8) | 1) + 1;
        AT(uint32, loader_file_channel, 8) = garage_io_sequence;
        garage_io_operation = value_3;
        int_2edb30 = menu_frame_counter;
        return 1;
    }
    return value_2;
}

// Validates the loaded garage file and clears it if damaged.
int64 check_loaded_garage_file(int arg_1) {
    int64 current_garage_file_buffer, model_hash, value_1;
    bool vehicle_table_index;
    uint64 i;
    uint8 *pointer_1;
    char *text;
    uint32 *current_garage_file_buffer_2;
    uint8 *text_2;

    current_garage_file_buffer = garage_file_buffer;
    vehicle_table_index = arg_1 == 10176 && *(uint32 *)garage_file_buffer == 827475788 && AT(uint16, garage_file_buffer, 4) == 1 &&
                          AT(uint16, garage_file_buffer, 6) == 10 && AT(uint32, garage_file_buffer, 12) == 250 &&
                          (uint32)compute_fnv1a_checksum(garage_file_buffer + 16, 10160) == AT(uint32, current_garage_file_buffer, 8);
    pointer_1 = (uint8 *)(current_garage_file_buffer + 26);
    for (i = 0; vehicle_table_index && i < 0xA; ++i) {
        if (*((uint16 *)pointer_1 - 1) > 0xFAu || *pointer_1 > 0xAu) {
            vehicle_table_index = 0;
        } else {
            model_hash = *(uint64 *)(pointer_1 - 10);
            if (model_hash)
                vehicle_table_index = (int)find_vehicle_table_index(model_hash) >= 0;
            else
                vehicle_table_index = 1;
        }
        pointer_1 += 1016;
    }
    if (vehicle_table_index) {
        text = "loaded";
    } else {
        value_1 = 2544;
        current_garage_file_buffer_2 = (uint32 *)current_garage_file_buffer;
        while (value_1) {
            *current_garage_file_buffer_2++ = 0;
            --value_1;
        }
        text = "no cars saved yet";
        if (arg_1 > 0)
            text = "damaged file, not used";
    }
    text_2 = translate_text(text);
    return set_garage_status_text(text_2);
}

// Builds the file name of a garage slot.
const char *get_garage_file_path(int64 model_hash, int arg_1) {
    int64 i, value_3;
    char value_1;
    uint32 value_2;
    uint8 *pointer_1;

    if ((uint32)(arg_1 - 10) < 0xFFFFFFF7)
        return "/data/leonida/config/garage.cfg";
    pointer_1 = (uint8 *)(model_hash + 1);
    for (i = 0; i != 27; ++i) {
        value_1 = aDataLeonidaCon_1[i];
        *(pointer_1++ - 1) = value_1;
    }
    value_2 = arg_1 + 1;
    *(pointer_1 - 1) = 95;
    if (arg_1 > 8)
        *pointer_1++ = 49;
    value_3 = 0;
    *pointer_1 = (value_2 % 0xA) | 0x30;
    do {
        pointer_1[value_3 + 1] = aDataLeonidaCon_1[value_3 + 27];
        ++value_3;
    } while (value_3 != 5);
    return (const char *)model_hash;
}

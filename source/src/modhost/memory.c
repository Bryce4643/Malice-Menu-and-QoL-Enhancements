// ============================================================================
//  Memory
//  Memory for the host and the mods.
//
//  In this file:
//    Memory                                       48
// ============================================================================

#include "functions.h"

// ============================================================================
//  Memory
// ============================================================================

// Passes a size request to the host allocator.
int64 allocate_host_memory(int64 arg_1) {
    return malloc(arg_1);
}

// Stores the description of a double-buffered shared block and a callback.
int64 set_frame_data_source(int64 arg_1, int64 arg_2) {
    memory_long_20d1d0 = AT(uint64, arg_1, 16);
    memory_block_20d1c0 = *(uint128 *)arg_1;
    memory_long_20d1d8 = arg_2;
    return memset();
}

// Reads the value of the current buffer half of the shared block.
int64 get_current_frame_value(void) {
    if ((uint64)memory_block_20d1c0)
        return *(uint32 *)(((uint32)memory_long_20d1d0 & -(**((uint32 **)&memory_block_20d1c0 + 1) & 1)) + HIGH32(memory_long_20d1d0) +
                           (uint64)memory_block_20d1c0);
    else
        return 0;
}

// Checks whether the current buffer still has room compared with saved marks.
bool is_frame_budget_left(void) {
    int64 value_1, value_2;

    if ((uint64)memory_block_20d1c0)
        value_1 = **((uint32 **)&memory_block_20d1c0 + 1) & 1;
    else
        value_1 = 0;
    value_2 = 44 * value_1;
    return memory_data_20d1e0[44 * value_1] &&
           *(uint32 *)(HIGH32(memory_long_20d1d0) + memory_block_20d1c0 + value_1 * (uint32)memory_long_20d1d0) >
               *(uint32 *)&memory_data_20d1e0[value_2 + 24] &&
           !(uint32)memcmp() &&
           *(uint32 *)(HIGH32(memory_long_20d1d0) + memory_block_20d1c0 + (uint32)memory_long_20d1d0 * value_1) >
               *(uint32 *)&memory_data_20d1e0[value_2 + 4] &&
           (uint32)memcmp() == 0;
}

// Saves the current usage mark of the frame buffer if it is within limits.
char save_frame_usage_mark(uint32 arg_1) {
    int64 value_1, value_3;
    uint32 value_2;
    char result;

    if ((uint64)memory_block_20d1c0) {
        value_1 = **((uint32 **)&memory_block_20d1c0 + 1) & 1;
        value_2 = *(uint32 *)(HIGH32(memory_long_20d1d0) + memory_block_20d1c0 + (uint32)(value_1 * memory_long_20d1d0));
        result = value_2 > arg_1;
        value_3 = 44 * value_1;
        memory_data_20d1e0[44 * value_1] = value_2 > arg_1 && value_2 < 0x191;
        if (value_2 > arg_1 && value_2 < 0x191) {
            *(uint32 *)&memory_data_20d1e0[value_3 + 4] = arg_1;
            memcpy_import();
            *(uint32 *)&memory_data_20d1e0[value_3 + 24] = value_2 - 1;
            return memcpy_import();
        }
    }
    return result;
}

// Returns the frame buffer to an earlier mark, clearing the entries added since.
int64 restore_frame_usage_mark(int64 arg_1) {
    int64 result, value_1, value_2, value_3;
    char value_4;

    result = memory_block_20d1c0;
    if ((uint64)memory_block_20d1c0) {
        value_4 = BYTE4(memory_block_20d1c0);
        result = HIGH32(memory_long_20d1d0) + (uint64)memory_block_20d1c0;
        value_1 = *(uint32 *)(((uint32)memory_long_20d1d0 & -(**((uint32 **)&memory_block_20d1c0 + 1) & 1)) + result);
        if ((uint32)value_1 > (uint32)arg_1 && (uint32)value_1 <= 0x190) {
            result = memory_long_20d1d8(arg_1);
            if ((uint8)result) {
                value_2 = value_1 - (uint32)arg_1;
                value_3 = 80LL * (uint32)arg_1;
                do {
                    memcpy_import();
                    value_4 = value_4 & 0x20 | 2;
                    result = memcpy_import();
                    value_3 += 80;
                    --value_2;
                } while (value_2);
            }
        }
    }
    return result;
}

// Probably: import thunk used to ask about a memory region.
int64 query_memory_region_import(void) {
    return ((int64 (*)())0xA7EA9C0)();
}

// Tells whether an address range is mapped, using a cached table of regions.
bool is_memory_readable(uint64 translate_image_address_2, int64 arg_1) {
    uint64 translate_image_address_3, value_1, translate_image_address_4;
    int value_2, value_9, value_13, value_15, value_20, value_21;
    int32 value_3, value_5, value_6, value_7, value_8;
    bool value_4, result, value_14;
    int64 value_10, i, value_11, value_12, value_17, value_18, value_19, savedregs;
    char value_16;
    int128 wide_1, wide_2;

    if (!arg_1)
        return 0;
    savedregs = (int64)&savedregs;
    translate_image_address_3 = translate_image_address_2;
    value_1 = translate_image_address_2 + arg_1;
    if (__CFADD__(translate_image_address_2, arg_1))
        return 0;
    value_20 = 1;
    value_2 = 40000;
    do {
        value_3 = atomic_exchange(&memory_int_298914, 1);
        value_4 = value_3 == 0;
        if (!value_3)
            goto LABEL_13;
        mm_pause();
        value_5 = atomic_exchange(&memory_int_298914, 1);
        value_4 = value_5 == 0;
        if (!value_5)
            goto LABEL_13;
        mm_pause();
        value_6 = atomic_exchange(&memory_int_298914, 1);
        value_4 = value_6 == 0;
        if (!value_6 || (mm_pause(), value_7 = atomic_exchange(&memory_int_298914, 1), value_4 = value_7 == 0, !value_7) ||
            (mm_pause(), value_8 = atomic_exchange(&memory_int_298914, 1), value_4 = value_8 == 0, !value_8)) {
        LABEL_13:
            refresh_memory_table();
            ++memory_int_2985f8;
            if (memory_int_2585d4) {
                if (memory_long_2985e8) {
                LABEL_15:
                    value_9 = memory_long_298918 - memory_long_2986d0;
                    LOW8(value_9) = memory_long_2986d0 - memory_long_298918 >= 1501 || memory_long_298918 - memory_long_2986d0 >= 1501;
                    goto LABEL_18;
                }
            } else {
                memory_int_2585d4 = 1;
                if (memory_long_2985e8)
                    goto LABEL_15;
            }
            value_9 = 0;
        LABEL_18:
            value_21 = value_9;
            memory_int_2985f0 += (uint8)value_9;
            if (value_1 <= translate_image_address_2)
                goto LABEL_50;
            goto LABEL_19;
        }
        mm_pause();
        value_2 -= 5;
    } while (value_2);
    value_21 = 0;
    if (value_1 > translate_image_address_2) {
    LABEL_19:
        translate_image_address_4 = translate_image_address_2;
        while (!value_4) {
            query_region_from_system(&wide_2, translate_image_address_4, 2);
            if ((uint64)wide_2 <= translate_image_address_4) {
            LABEL_33:
                if ((~(uint32)value_19 & value_20) == 0)
                    goto LABEL_49;
            }
        LABEL_34:
            if (!value_4)
                return 0;
            for (i = 40; i != 424; i += 48) {
                if (*(uint64 *)((char *)&memory_data_2986e0 + i - 40) <= translate_image_address_4 &&
                        *(uint64 *)((char *)&memory_data_2986e0 + i - 32) > translate_image_address_4 &&
                        (uint32)(memory_int_2986dc - *(uint32 *)((char *)&memory_data_2986e0 + i - 24)) < 0x10 ||
                    *(uint64 *)((char *)&memory_data_2986e0 + i - 16) <= translate_image_address_4 &&
                        *(uint64 *)((char *)&memory_data_2986e0 + i - 8) > translate_image_address_4 &&
                        (uint32)(memory_int_2986dc - *(uint32 *)((char *)&memory_data_2986e0 + i)) < 0x10) {
                    goto LABEL_59;
                }
            }
            if (memory_int_298864 > 1)
                goto LABEL_59;
            value_11 = memory_data_298870[memory_int_298910 % 0x14u];
            if (memory_long_2986d0 - value_11 <= 999 && value_11 - memory_long_2986d0 < 1000)
                goto LABEL_59;
            query_and_cache_region(&wide_2, translate_image_address_4, 0);
            value_12 = wide_2;
            if ((uint64)wide_2 > translate_image_address_4 || (~(uint32)value_19 & value_20) != 0) {
                if ((uint64)wide_2 <= translate_image_address_4)
                    value_12 = *((uint64 *)&wide_2 + 1);
                value_15 = memory_int_2986dc;
                value_16 = memory_int_298860++;
                value_17 = 3LL * (value_16 & 0xF);
                *((uint64 *)&memory_data_2986e0 + value_17) = translate_image_address_4;
                *((uint64 *)&memory_data_2986e0 + value_17 + 1) = value_12;
                *((uint32 *)&memory_data_2986e0 + 2 * value_17 + 4) = value_15;
            LABEL_59:
                memory_int_298914 = 0;
                return 0;
            }
        LABEL_49:
            translate_image_address_4 = *((uint64 *)&wide_2 + 1);
            if (*((uint64 *)&wide_2 + 1) >= value_1)
                goto LABEL_50;
        }
        lookup_region_in_table(&wide_1, &memory_data_2585d8, translate_image_address_4);
        if ((memory_long_298918 - memory_long_2986d0 >= 1501 || memory_long_2986d0 - memory_long_298918 >= 1501) && !memory_long_2985e8) {
            if (memory_int_298864 <= 1) {
                value_10 = memory_data_298870[memory_int_298910 % 0x14u];
                if (memory_long_2986d0 - value_10 > 999 || value_10 - memory_long_2986d0 >= 1000) {
                    query_and_cache_region(&wide_2, translate_image_address_4, 1);
                    if ((uint64)wide_2 != -1) {
                    LABEL_30:
                        if ((uint64)wide_2 <= translate_image_address_4)
                            goto LABEL_33;
                        goto LABEL_34;
                    }
                }
            }
            if ((uint64)wide_1 <= translate_image_address_4)
                LOW32(value_18) = 0;
        }
        value_19 = value_18;
        wide_2 = wide_1;
        goto LABEL_30;
    }
LABEL_50:
    if (value_4)
        memory_int_298914 = 0;
    result = 1;
    if (!((value_1 <= translate_image_address_2) | (uint8)value_21 ^ 1)) {
        do {
            value_13 = memory_long_2985e8(&wide_1, translate_image_address_3, 1);
            value_14 = value_13 == 0;
            result = value_13 != 0;
            if (value_14)
                break;
            translate_image_address_3 = (translate_image_address_3 | 0x3FFF) + 1;
        } while (translate_image_address_3 < value_1);
    }
    return result;
}

extern _UNKNOWN inside_3c0b0;

// Probably: short forwarder used by many callers to check a memory range. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 is_memory_writable(void) {
    continue_at(inside_3c0b0);
}

// Returns the start, end and protection of the region around an address, with a cache.
int64 find_memory_region(int64 arg_1, uint64 translate_image_address_2) {
    int value_1;
    uint64 value_2, value_3, value_6;
    char value_4, value_5;
    bool value_7;
    int64 value_8, value_9, value_10;
    int128 wide_1, wide_2;

    value_1 = 40000;
    do {
        if (!atomic_exchange(&memory_int_298914, 1) || (mm_pause(), !atomic_exchange(&memory_int_298914, 1)) ||
            (mm_pause(), !atomic_exchange(&memory_int_298914, 1)) || (mm_pause(), !atomic_exchange(&memory_int_298914, 1)) ||
            (mm_pause(), !atomic_exchange(&memory_int_298914, 1))) {
            refresh_memory_table();
            ++memory_int_2985f8;
            if (memory_int_2585d4) {
                if (memory_long_2985e8) {
                LABEL_15:
                    value_7 = memory_long_2986d0 - memory_long_298918 >= 1501 || memory_long_298918 - memory_long_2986d0 >= 1501;
                LABEL_18:
                    memory_int_2985f0 += value_7;
                    lookup_region_in_table(&wide_1, &memory_data_2585d8, translate_image_address_2);
                    if ((memory_long_298918 - memory_long_2986d0 >= 1501 || memory_long_2986d0 - memory_long_298918 >= 1501) &&
                        !memory_long_2985e8) {
                        if (memory_int_298864 <= 1) {
                            value_8 = memory_data_298870[memory_int_298910 % 0x14u];
                            if (memory_long_2986d0 - value_8 > 999 || value_8 - memory_long_2986d0 >= 1000) {
                                query_and_cache_region(&wide_2, translate_image_address_2, 1);
                                value_3 = wide_2;
                                if ((uint64)wide_2 != -1) {
                                LABEL_27:
                                    value_2 = *((uint64 *)&wide_2 + 1);
                                    value_4 = value_10;
                                    memory_int_298914 = 0;
                                    value_5 = !value_7;
                                    if (value_3 <= translate_image_address_2)
                                        goto LABEL_9;
                                LABEL_28:
                                    *(uint64 *)arg_1 = translate_image_address_2;
                                    AT(uint64, arg_1, 8) = value_3;
                                    AT(uint16, arg_1, 16) = 0;
                                    AT(uint8, arg_1, 18) = 0;
                                    return arg_1;
                                }
                            }
                        }
                        if ((uint64)wide_1 <= translate_image_address_2)
                            LOW32(value_9) = 0;
                    }
                    wide_2 = wide_1;
                    value_10 = value_9;
                    value_3 = wide_1;
                    goto LABEL_27;
                }
            } else {
                memory_int_2585d4 = 1;
                if (memory_long_2985e8)
                    goto LABEL_15;
            }
            value_7 = 0;
            goto LABEL_18;
        }
        mm_pause();
        value_1 -= 5;
    } while (value_1);
    query_region_from_system(&wide_2, translate_image_address_2, 2);
    value_2 = *((uint64 *)&wide_2 + 1);
    value_3 = wide_2;
    value_4 = value_10;
    value_5 = 1;
    if ((uint64)wide_2 > translate_image_address_2)
        goto LABEL_28;
LABEL_9:
    if (!(((value_4 & 1) == 0) | (uint8)value_5)) {
        value_6 = value_2;
        if ((uint32)memory_long_2985e8(&wide_1, translate_image_address_2, 1)) {
            if ((uint32)memory_long_2985e8(&wide_1, value_6 - 1, 1)) {
                value_2 = value_6;
            } else {
                value_2 = (translate_image_address_2 & 0xFFFFFFFFFFFFC000LL) + 0x4000;
                value_3 = translate_image_address_2 & 0xFFFFFFFFFFFFC000LL;
            }
        } else {
            value_4 = 0;
            value_2 = value_6;
        }
    }
    *(uint64 *)arg_1 = value_3;
    AT(uint64, arg_1, 8) = value_2;
    AT(uint8, arg_1, 16) = 1;
    AT(uint8, arg_1, 17) = value_4 & 1;
    AT(uint8, arg_1, 18) = (value_4 & 2) != 0;
    return arg_1;
}

// Asks the system for the region containing an address and counts the time spent.
int64 query_region_from_system(int64 arg_1, uint64 translate_image_address_2, int arg_2) {
    uint64 value_1, value_3, value_5, value_6, value_7;
    int64 value_2, value_8;
    char value_4;
    bool virtual_region;
    int128 wide_1;

    value_1 = __rdtsc();
    value_2 = (uint32)value_1;
    value_3 = (uint64)HIGH32(value_1) << 32;
    wide_1 = memory_block_186c68;
    value_8 = 0;
    if (memory_byte_298921) {
        value_4 = memory_byte_298920;
    } else {
        value_7 = (uint64)HIGH32(value_1) << 32;
        virtual_region = query_virtual_region(&memory_data_2685dc, 1, &wide_1);
        value_3 = value_7;
        value_4 = virtual_region && (uint64)wide_1 <= (uint64)&memory_data_2685dc && *((uint64 *)&wide_1 + 1) > (uint64)&memory_data_2685dc;
        memory_byte_298920 = value_4;
        memory_byte_298921 = 1;
    }
    value_5 = value_3 | value_2;
    atomic_increment(&memory_int_2985fc[arg_2]);
    if (!value_4 && !(uint32)query_memory_region_import()) {
        wide_1 = 0;
        LOW32(value_8) = 0;
    }
    if (!(uint32)query_memory_region_import()) {
        wide_1 = 0;
        LOW32(value_8) = 0;
    }
    *(uint64 *)arg_1 = -1;
    AT(uint64, arg_1, 8) = -1;
    AT(uint32, arg_1, 16) = 0;
    value_6 = __rdtsc() - value_5;
    *(uint64 *)&block_226870 = value_6 + block_226870;
    ++DWORD2(block_226870);
    memory_long_299948 += value_6;
    return arg_1;
}

// Stores a value used by the memory table.
void set_memory_loader_context(int64 arg_1) {
    memory_long_2985e8 = arg_1;
}

// Logs counts of the memory table and resets them.
int64 report_memory_table_stats(void) {
    int64 result;
    bool value_1;
    uint8 buffer_1[448];

    LOW32(result) = 40000;
    while (atomic_exchange(&memory_int_298914, 1)) {
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        value_1 = (uint32)result == 5;
        result = (uint32)(result - 5);
        if (value_1)
            return result;
    }
    refresh_memory_table();
    ++memory_int_2985f4;
    result = (uint32)__ROR4__(-1775253149 * memory_int_2985f4, 2);
    if ((uint32)result <= 0xDA740D) {
        if (memory_int_2985f8) {
            measure_text_length_import();
            write_log_line_39870(buffer_1);
            result = memset();
            memory_int_2985f0 = 0;
            memory_int_29860c = 0;
            memory_int_298608 = 0;
            memory_int_2985f8 = 0;
        }
    }
    memory_int_298914 = 0;
    return result;
}

// Periodically rechecks the cached memory mappings and updates changed ones.
int64 refresh_memory_table(void) {
    uint64 value_1, translate_image_address_2, value_9;
    int64 result, value_6, value_7, value_8;
    int value_2, value_3, value_5, value_10, value_11;
    uint32 value_4;
    int128 wide_1;
    uint64 *pointer_1;

    value_1 = __rdtsc() >> 24;
    result = get_frame_count();
    if (result + (uint32)int_203d58 != memory_long_299930) {
        memory_long_299930 = result + (uint32)int_203d58;
        ++memory_int_2986dc;
        memory_int_298864 = 0;
    }
    if (value_1 != memory_long_299938) {
        memory_long_299938 = value_1;
        wide_1 = 0;
        snprintf_import();
        result = 0;
        memory_long_2986d0 = 0;
    }
    value_2 = memory_int_2545cc;
    if (memory_int_2545cc != memory_int_2585d0) {
        memcpy_import();
        value_3 = 0x2000;
        if ((uint32)memory_int_2545c8 < 0x2000)
            value_3 = memory_int_2545c8;
        memory_int_2785d8 = value_3;
        memcpy_import();
        memory_long_298918 = memory_long_2545c0;
        ++memory_int_298608;
        memory_int_2585d0 = value_2;
        result = (uint32)memory_int_298924;
        value_4 = memory_int_298924 - 128;
        if ((uint32)memory_int_298924 < 0x80)
            value_4 = 0;
        for (; value_4 < memory_int_298924; ++value_4) {
            value_5 = value_4 & 0x7F;
            value_6 = (uint32)(32 * value_5);
            result = memory_long_298918 - 50;
            if (*(uint64 *)&memory_data_298930[value_6 + 24] >= memory_long_298918 - 50) {
                pointer_1 = (uint64 *)&memory_data_298930[value_6];
                value_7 = (uint32)(32 * value_5);
                if (!memory_data_298930[value_7 + 20] ||
                    (translate_image_address_2 = *pointer_1, value_8 = (uint32)(32 * value_5),
                     value_9 = *(uint64 *)&memory_data_298930[value_8 + 8], value_11 = *(uint32 *)&memory_data_298930[value_8 + 16],
                     lookup_region_in_table(&wide_1, &memory_data_2585d8, translate_image_address_2),
                     (uint64)wide_1 > translate_image_address_2) ||
                    *((uint64 *)&wide_1 + 1) < value_9 || (result = (uint32)~value_10, ((uint32)result & value_11) != 0)) {
                    result = insert_region_into_table(&memory_data_2585d8, *pointer_1, *(uint64 *)&memory_data_298930[32 * value_5 + 8],
                                                      *(uint32 *)&memory_data_298930[32 * value_5 + 16], memory_data_298930[value_7 + 20]);
                }
            }
        }
    }
    return result;
}

// Makes sure a given range is recorded as readable and writable in the table.
int64 note_memory_range_mapped(uint64 translate_image_address_2, int64 arg_1) {
    int64 result;
    bool value_1;
    uint64 value_2;
    int value_3;
    uint64 buffer_1[2];

    LOW32(result) = 40000;
    while (atomic_exchange(&memory_int_298914, 1)) {
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        value_1 = (uint32)result == 5;
        result = (uint32)(result - 5);
        if (value_1)
            return result;
    }
    refresh_memory_table();
    value_2 = translate_image_address_2 + arg_1;
    lookup_region_in_table(buffer_1, &memory_data_2585d8, translate_image_address_2);
    if (buffer_1[0] > translate_image_address_2 || buffer_1[1] < value_2 || (result = (uint32)~value_3, (~(uint8)value_3 & 3) != 0)) {
        ++memory_int_29860c;
        set_region_in_table(translate_image_address_2 & 0xFFFFFFFFFFFFC000LL, (value_2 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL, 3u, 1u);
    }
    memory_int_298914 = 0;
    return result;
}

// Records a memory range with its protection in the table and recent list. Careful: this C does not know where
// the original gets xmm0_8 from; the ELF uses the exact code.
double set_region_in_table(uint64 translate_image_address_2, uint64 arg_1, uint32 arg_2, uint8 arg_3) {
    uint64 value_1, value_2, value_8;
    char value_3;
    int value_4, value_10, value_12;
    int64 value_5, value_6, value_7, value_9, value_11;
    double result;
    uint64 *pointer_1;
    uint8 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (translate_image_address_2 < arg_1) {
        value_1 = arg_1;
        value_2 = translate_image_address_2;
        lookup_region_in_table(buffer_1, &memory_data_2585d8, translate_image_address_2);
        if (arg_3) {
            if (buffer_1[0] == translate_image_address_2 && buffer_1[1] == arg_1 && value_12 == arg_2)
                return result;
        } else if (buffer_1[0] >= arg_1) {
            return result;
        }
        insert_region_into_table(&memory_data_2585d8, translate_image_address_2, arg_1, arg_2, arg_3);
        value_3 = memory_int_298924;
        if (memory_int_298924 && arg_3 &&
            (value_4 = ((uint8)memory_int_298924 - 1) & 0x7F, value_5 = (uint32)(32 * value_4), memory_data_298930[value_5 + 20]) &&
            (value_6 = (uint32)(32 * value_4), *(uint32 *)&memory_data_298930[value_6 + 16] == arg_2) &&
            (value_7 = (uint32)(32 * value_4), value_8 = *(uint64 *)&memory_data_298930[value_7 + 8], value_8 >= value_2) &&
            (pointer_1 = (uint64 *)&memory_data_298930[32 * value_4], *pointer_1 <= value_1)) {
            pointer_2 = &memory_data_298930[value_5 + 20];
            pointer_3 = (uint32 *)&memory_data_298930[value_6 + 16];
            pointer_4 = (uint64 *)&memory_data_298930[value_7 + 8];
            if (*pointer_1 < value_2)
                value_2 = *pointer_1;
            if (value_8 > value_1)
                value_1 = value_8;
            value_9 = memory_long_2986d0;
            *pointer_1 = value_2;
            *pointer_4 = value_1;
            *pointer_3 = arg_2;
            *pointer_2 = 1;
        } else {
            value_9 = memory_long_2986d0;
            ++memory_int_298924;
            value_10 = value_3 & 0x7F;
            value_11 = (uint32)(32 * value_10);
            *(uint64 *)&memory_data_298930[value_11] = value_2;
            *(uint64 *)&memory_data_298930[value_11 + 8] = value_1;
            *(uint32 *)&memory_data_298930[value_11 + 16] = arg_2;
            memory_data_298930[value_11 + 20] = arg_3;
            value_4 = value_10;
        }
        *(uint64 *)&memory_data_298930[32 * value_4 + 24] = value_9;
    }
    return result;
}

// Marks a memory range as no longer mapped in the table.
int64 remove_region_from_table(int64 arg_1, int64 arg_2) {
    int64 result, value_5;
    bool value_1;
    uint64 value_2, value_3;
    char value_4;
    uint64 buffer_1[6];

    LOW32(result) = 40000;
    while (atomic_exchange(&memory_int_298914, 1)) {
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        value_1 = (uint32)result == 5;
        result = (uint32)(result - 5);
        if (value_1)
            return result;
    }
    result = refresh_memory_table();
    ++memory_int_29860c;
    value_2 = (arg_1 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
    value_3 = (arg_1 + arg_2) & 0xFFFFFFFFFFFFC000LL;
    if (value_2 < value_3) {
        result = lookup_region_in_table(buffer_1, &memory_data_2585d8, (arg_1 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL);
        if (buffer_1[0] < value_3) {
            insert_region_into_table(&memory_data_2585d8, (arg_1 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL, value_3, 0, 0);
            value_4 = memory_int_298924;
            value_5 = memory_long_2986d0;
            ++memory_int_298924;
            result = 32 * (value_4 & 0x7Fu);
            *(uint64 *)&memory_data_298930[(uint32)result] = value_2;
            *(uint64 *)&memory_data_298930[(uint32)result + 8] = value_3;
            *(uint32 *)&memory_data_298930[(uint32)result + 16] = 0;
            memory_data_298930[(uint32)result + 20] = 0;
            *(uint64 *)&memory_data_298930[(uint32)result + 24] = value_5;
        }
    }
    memory_int_298914 = 0;
    return result;
}

// Probably: under a lock, checks whether an address lies in a known or executable region.
char is_address_in_heap_region(uint64 translate_image_address_2, uint8 arg_1) {
    char result, value_2, value_6;
    uint64 value_1;
    int64 value_3, value_4, value_5, value_7, value_8;
    int128 wide_1, wide_2;
    char *text_1;

    text_1 = (char *)0x61A7DLL + 3;
    while (atomic_exchange(&memory_int_298914, 1)) {
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        if (!atomic_exchange(&memory_int_298914, 1))
            break;
        mm_pause();
        LOW32(text_1) = (uint32)text_1 - 5;
        if (!(uint32)text_1)
            return 0;
    }
    refresh_memory_table();
    lookup_region_in_table(&wide_2, &memory_data_2585d8, translate_image_address_2);
    if ((uint64)wide_2 <= translate_image_address_2 && ((arg_1 + 1) & (uint32)value_8) != 0) {
        value_1 = translate_image_address_2 & 0xFFFFFFFFFFFFC000LL;
        ++memory_int_29860c;
        if ((translate_image_address_2 & 0xFFFFFFFFFFFFC000LL) <= (uint64)wide_2)
            value_1 = wide_2;
        if (arg_1)
            value_1 = wide_2;
        set_region_in_table(value_1, *((uint64 *)&wide_2 + 1), value_8 & 0xFFFFFFFD, arg_1);
        value_2 = 1;
        if (arg_1)
            goto LABEL_18;
    } else {
        value_2 = 0;
        if (arg_1)
            goto LABEL_18;
    }
    value_3 = memory_long_2986d0;
    if (memory_long_298610[0] <= translate_image_address_2 && memory_long_298618 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298620 <= 1500 && memory_long_298620 - memory_long_2986d0 <= 1500) {
        memory_long_298620 = memory_long_2986d0;
    LABEL_62:
        result = 1;
        goto LABEL_63;
    }
    if (memory_long_298628 <= translate_image_address_2 && memory_long_298630 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298638 <= 1500 && memory_long_298638 - memory_long_2986d0 < 1501) {
        memory_long_298638 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_298640 <= translate_image_address_2 && memory_long_298648 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298650 <= 1500 && memory_long_298650 - memory_long_2986d0 < 1501) {
        memory_long_298650 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_298658 <= translate_image_address_2 && memory_long_298660 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298668 <= 1500 && memory_long_298668 - memory_long_2986d0 < 1501) {
        memory_long_298668 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_298670 <= translate_image_address_2 && memory_long_298678 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298680 <= 1500 && memory_long_298680 - memory_long_2986d0 < 1501) {
        memory_long_298680 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_298688 <= translate_image_address_2 && memory_long_298690 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_298698 <= 1500 && memory_long_298698 - memory_long_2986d0 < 1501) {
        memory_long_298698 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_2986a0 <= translate_image_address_2 && memory_long_2986a8 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_2986b0 <= 1500 && memory_long_2986b0 - memory_long_2986d0 < 1501) {
        memory_long_2986b0 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (memory_long_2986b8 <= translate_image_address_2 && memory_long_2986c0 > translate_image_address_2 &&
        memory_long_2986d0 - memory_long_2986c8 <= 1500 && memory_long_2986c8 - memory_long_2986d0 < 1501) {
        memory_long_2986c8 = memory_long_2986d0;
        goto LABEL_62;
    }
    if (value_2) {
        value_4 = wide_2;
    LABEL_61:
        value_5 = *((uint64 *)&wide_2 + 1);
        value_6 = memory_int_2986d8++;
        value_7 = 3LL * (value_6 & 7);
        memory_long_298610[value_7] = value_4;
        memory_long_298610[value_7 + 1] = value_5;
        memory_long_298610[value_7 + 2] = value_3;
        goto LABEL_62;
    }
    lookup_region_in_table(&wide_1, &memory_data_2785e0, translate_image_address_2);
    wide_2 = wide_1;
    value_4 = wide_1;
    if ((uint64)wide_1 <= translate_image_address_2 && (value_8 & 1) != 0) {
        value_3 = memory_long_2986d0;
        goto LABEL_61;
    }
LABEL_18:
    result = 0;
LABEL_63:
    memory_int_298914 = 0;
    return result;
}

// Allocates memory and records the returned block in the memory table.
uint64 malloc(int64 arg_1) {
    uint64 call_libc_memalign_slot_2, value_2;
    int value_1, value_3;
    uint64 buffer_1[2];

    call_libc_memalign_slot_2 = call_libc_memalign_slot();
    if (call_libc_memalign_slot_2) {
        value_1 = 40000;
        while (atomic_exchange(&memory_int_298914, 1)) {
            mm_pause();
            if (!atomic_exchange(&memory_int_298914, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&memory_int_298914, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&memory_int_298914, 1))
                break;
            mm_pause();
            if (!atomic_exchange(&memory_int_298914, 1))
                break;
            mm_pause();
            value_1 -= 5;
            if (!value_1)
                return call_libc_memalign_slot_2;
        }
        refresh_memory_table();
        value_2 = call_libc_memalign_slot_2 + (arg_1 == 0) + arg_1;
        lookup_region_in_table(buffer_1, &memory_data_2585d8, call_libc_memalign_slot_2);
        if (buffer_1[0] > call_libc_memalign_slot_2 || buffer_1[1] < value_2 || (~(uint8)value_3 & 3) != 0) {
            ++memory_int_29860c;
            set_region_in_table(call_libc_memalign_slot_2 & 0xFFFFFFFFFFFFC000LL, (value_2 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL, 3u, 1u);
        }
        memory_int_298914 = 0;
    }
    return call_libc_memalign_slot_2;
}

// Queries a region from the system and merges it into the table and history.
int64 query_and_cache_region(int64 arg_1, int64 translate_image_address_2, int64 arg_2) {
    uint32 value_1;
    uint64 value_2, translate_image_address_3;
    char value_3;
    int64 value_4, value_6;
    int value_5;
    int128 wide_1;
    uint64 buffer_1[3];

    query_region_from_system(&wide_1, translate_image_address_2, arg_2);
    ++memory_int_298864;
    value_1 = memory_int_298910++;
    memory_data_298870[value_1 % 0x14] = memory_long_2986d0;
    value_2 = wide_1;
    if ((uint64)wide_1 != -1) {
        translate_image_address_3 = translate_image_address_2 & 0xFFFFFFFFFFFFF000LL;
        if ((translate_image_address_2 & 0xFFFFFFFFFFFFF000LL) < (uint64)wide_1) {
            lookup_region_in_table(buffer_1, &memory_data_2585d8, translate_image_address_3);
            if (buffer_1[0] < value_2) {
                insert_region_into_table(&memory_data_2585d8, translate_image_address_3, value_2, 0, 0);
                value_3 = memory_int_298924;
                value_4 = memory_long_2986d0;
                ++memory_int_298924;
                value_5 = 32 * (value_3 & 0x7F);
                *(uint64 *)&memory_data_298930[value_5] = translate_image_address_3;
                *(uint64 *)&memory_data_298930[value_5 + 8] = value_2;
                *(uint32 *)&memory_data_298930[value_5 + 16] = 0;
                memory_data_298930[value_5 + 20] = 0;
                *(uint64 *)&memory_data_298930[value_5 + 24] = value_4;
            }
        }
        set_region_in_table(value_2, *((uint64 *)&wide_1 + 1), value_6, 1u);
    }
    AT(uint64, arg_1, 16) = value_6;
    *(uint128 *)arg_1 = wide_1;
    return arg_1;
}

// Calls the system region query and clears the output when it fails.
bool query_virtual_region(uint64 arg_1, int64 arg_2, int64 arg_3) {
    if (!(uint32)query_memory_region_import()) {
        *(uint128 *)arg_3 = 0;
        AT(uint32, arg_3, 16) = 0;
    }
    return 0;
}

// Binary searches the region table for an address and returns its bounds and flags.
int64 lookup_region_in_table(int64 arg_1, int64 arg_2, uint64 translate_image_address_2) {
    int64 result, value_2, value_6, value_7, value_8;
    int value_1, value_3, value_4, value_5, value_10;
    uint64 value_9;

    result = arg_1;
    value_1 = *(uint32 *)((char *)0x20000LL + arg_2);
    value_2 = AT(uint32, arg_2, 131076);
    if ((int)value_2 < -1)
        goto LABEL_15;
    if (value_1 > (int)value_2) {
        value_3 = value_2 + 1;
        if ((uint32)value_2 != -1 && *(uint64 *)(arg_2 + 16 * value_2 + 8) > translate_image_address_2)
            goto LABEL_8;
        if (value_1 == value_3) {
        LABEL_13:
            AT(uint32, arg_2, 131076) = value_3;
        LABEL_22:
            value_10 = 0;
            value_9 = -1;
            value_8 = -1;
            goto LABEL_23;
        }
        if (*(uint64 *)(arg_2 + 16LL * (uint32)value_3 + 8) > translate_image_address_2)
            goto LABEL_20;
    }
    if ((uint32)value_2 == -1) {
    LABEL_15:
        value_3 = 0;
        if (value_1 > 0) {
            value_4 = *(uint32 *)((char *)0x20000LL + arg_2);
            do {
                while (1) {
                    value_5 = (value_3 + value_4) / 2;
                    if (*(uint64 *)(arg_2 + 16LL * value_5 + 8) > translate_image_address_2)
                        break;
                    value_3 = value_5 + 1;
                    if (value_5 + 1 >= value_4)
                        goto LABEL_20;
                }
                value_4 = (value_3 + value_4) / 2;
            } while (value_3 < value_5);
        }
        goto LABEL_20;
    }
LABEL_8:
    if (value_1 < (int)value_2 || (uint32)value_2 && *(uint64 *)(arg_2 + 16LL * (uint32)(value_2 - 1) + 8) > translate_image_address_2)
        goto LABEL_15;
    if (value_1 == (uint32)value_2) {
        value_3 = AT(uint32, arg_2, 131076);
        goto LABEL_13;
    }
    value_3 = AT(uint32, arg_2, 131076);
    if (*(uint64 *)(arg_2 + 16 * value_2 + 8) <= translate_image_address_2)
        goto LABEL_15;
LABEL_20:
    AT(uint32, arg_2, 131076) = value_3;
    if (value_3 >= value_1)
        goto LABEL_22;
    value_6 = 16LL * value_3;
    value_7 = AT(uint64, arg_2, value_6);
    value_8 = *(uint64 *)(arg_2 + value_6 + 8);
    value_9 = value_7 & 0xFFFFFFFFFFFFF000LL;
    value_10 = value_7 & 0xFFF;
LABEL_23:
    *(uint64 *)result = value_9;
    AT(uint64, result, 8) = value_8;
    AT(uint32, result, 16) = value_10;
    return result;
}

// Inserts a range into the sorted region table, splitting and merging neighbours.
int64 insert_region_into_table(int64 arg_1, uint64 arg_2, uint64 arg_3, int16 arg_4, char arg_5) {
    int value_1, value_3, value_4, value_5, value_7, value_9, value_11, value_16, value_18;
    int64 value_2, value_6, value_13, result, value_19;
    char value_8;
    uint64 value_10, value_14, value_15;
    uint32 value_12, value_17;
    uint64 *pointer_1;
    uint64 buffer_1[11];

    value_1 = *(uint32 *)((char *)0x20000LL + arg_1);
    value_2 = AT(uint32, arg_1, 131076);
    if ((int)value_2 < -1)
        goto LABEL_15;
    if (value_1 > (int)value_2) {
        value_3 = value_2 + 1;
        if ((uint32)value_2 != -1 && *(uint64 *)(arg_1 + 16 * value_2 + 8) > arg_2)
            goto LABEL_8;
        if (value_1 == value_3) {
        LABEL_13:
            value_1 = value_3;
        LABEL_25:
            value_8 = 0;
            value_7 = value_3;
            value_9 = 0;
            goto LABEL_31;
        }
        if (*(uint64 *)(arg_1 + 16LL * (uint32)value_3 + 8) > arg_2)
            goto LABEL_20;
    }
    if ((uint32)value_2 == -1) {
    LABEL_15:
        value_3 = 0;
        if (value_1 > 0) {
            value_4 = *(uint32 *)((char *)0x20000LL + arg_1);
            do {
                while (1) {
                    value_5 = (value_3 + value_4) / 2;
                    if (*(uint64 *)(arg_1 + 16LL * value_5 + 8) > arg_2)
                        break;
                    value_3 = value_5 + 1;
                    if (value_5 + 1 >= value_4)
                        goto LABEL_20;
                }
                value_4 = (value_3 + value_4) / 2;
            } while (value_3 < value_5);
        }
        goto LABEL_20;
    }
LABEL_8:
    if (value_1 < (int)value_2 || (uint32)value_2 && *(uint64 *)(arg_1 + 16LL * (uint32)(value_2 - 1) + 8) > arg_2)
        goto LABEL_15;
    if (value_1 == (uint32)value_2) {
        value_3 = AT(uint32, arg_1, 131076);
        goto LABEL_13;
    }
    value_3 = AT(uint32, arg_1, 131076);
    if (*(uint64 *)(arg_1 + 16 * value_2 + 8) <= arg_2)
        goto LABEL_15;
LABEL_20:
    if (value_3 >= value_1)
        goto LABEL_25;
    pointer_1 = (uint64 *)(arg_1 + 16LL * value_3);
    value_6 = 0;
    while ((*pointer_1 & 0xFFFFFFFFFFFFF000LL) < arg_3) {
        --value_6;
        pointer_1 += 2;
        if (value_3 - (int64)value_1 == value_6) {
            value_7 = *(uint32 *)((char *)0x20000LL + arg_1);
            goto LABEL_27;
        }
    }
    value_7 = value_3 - value_6;
LABEL_27:
    value_9 = 0;
    if (value_3 >= value_7) {
        value_8 = 0;
    } else {
        value_8 = 1;
        if ((*(uint64 *)(arg_1 + 16LL * value_3) & 0xFFFFFFFFFFFFF000LL) < arg_2) {
            value_19 = *(uint64 *)(arg_1 + 16LL * value_3);
            buffer_1[0] = arg_2;
            value_9 = 1;
        }
    }
LABEL_31:
    if (arg_5) {
        value_10 = arg_2 | arg_4 & 0xFFF;
        value_11 = value_9 + 1;
        value_12 = 2 * value_9;
        buffer_1[value_12 - 1] = value_10;
        buffer_1[value_12] = arg_3;
        value_9 = value_11;
    }
    if (value_8) {
        value_13 = 16 * (value_7 - 1LL);
        value_14 = *(uint64 *)(arg_1 + value_13 + 8);
        if (value_14 > arg_3) {
            value_15 = arg_3 | AT(uint64, arg_1, value_13) & 0xFFFLL;
            value_16 = value_9 + 1;
            value_17 = 2 * value_9;
            buffer_1[value_17 - 1] = value_15;
            buffer_1[value_17] = value_14;
            value_9 = value_16;
        }
    }
    value_18 = value_3 - value_7;
    result = (uint32)(value_3 - value_7 + value_1 + value_9);
    if ((int)result <= 0x2000) {
        memmove();
        result = memcpy_import();
        *(uint32 *)((char *)0x20000LL + arg_1) += value_9 + value_18;
    }
    return result;
}

// Copies a block and returns success.
int64 copy_bytes_and_succeed(void *pointer_1, const void *pointer_2, uint64 arg_1) {
    copy_memory(pointer_1, pointer_2, arg_1);
    return 1;
}

extern _UNKNOWN inside_5b72f;

// Rejects odd sizes before allocating from the reserved page area. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 allocate_near_game_if_small(int64 arg_1, int64 arg_2) {
    if ((uint64)(arg_2 - 65537) < 0xFFFFFFFFFFFF0000LL || !long_2d4a40)
        continue_at(inside_5b72f);
    return allocate_reserved_pages(arg_1, arg_2, long_2d4a40);
}

// Takes a run of free 4 KB pages out of a 16-page area.
uint64 allocate_reserved_pages(uint64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, result, value_5, value_7;
    int64 value_2, value_8;
    uint32 value_3, value_4;
    bool value_6;
    uint32 *pointer_1;

    value_1 = (uint64)(arg_2 + 4095) >> 12;
    result = 0;
    pointer_1 = memory_data_2d5250;
    value_2 = 0;
    value_3 = 0;
    while (1) {
        ++value_3;
        if (*pointer_1)
            value_3 = 0;
        if (value_3 >= (uint32)value_1)
            break;
        --value_2;
        ++pointer_1;
        if (value_2 == -16)
            return result;
    }
    value_4 = 1 - value_1 - value_2;
    result = arg_3 + ((uint64)value_4 << 12) + 185024512;
    if (!arg_1)
        goto LABEL_12;
    value_5 = result - arg_1;
    value_6 = arg_1 < result;
    value_7 = arg_1 - result;
    if (value_6)
        value_7 = value_5;
    if (value_7 > 0x7FFF0000)
        return 0;
LABEL_12:
    if (value_4 <= -(int)value_2) {
        value_8 = 0;
        do
            memory_data_2d5250[value_4 + value_8++] = 2 - value_1 - value_2;
        while ((uint32)value_1 != (uint32)value_8);
    }
    return result;
}

// Frees a run of pages given its start address.
char free_reserved_pages(int64 arg_1) {
    char result;
    uint64 value_1, value_2, value_3, value_5;
    int value_4;
    uint32 *pointer_1;

    result = 0;
    if (long_2d4a40) {
        value_1 = arg_1 - long_2d4a40 - 185024512;
        if ((value_1 & 0xFFFFFFFFFFFF0FFFLL) == 0) {
            value_2 = value_1 >> 12;
            value_3 = value_1 >> 10;
            value_4 = *(uint32 *)((char *)&memory_data_2d5250 + value_3);
            if (value_4 == (uint32)value_2 + 1) {
                pointer_1 = (uint32 *)((char *)&memory_data_2d5250 + value_3);
                value_5 = value_2 + 1;
                do {
                    result = 1;
                    if (*pointer_1 != value_4)
                        break;
                    *pointer_1++ = 0;
                } while ((uint32)value_5++ != 16);
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Tells whether an address range lies in allocated pages of the area.
bool is_range_in_reserved_pages(int64 arg_1, uint64 arg_2) {
    bool result, value_5;
    int64 value_1, value_10;
    uint64 value_2, value_3, value_4, value_6, value_7, value_8, value_9;
    int value_11;

    result = 0;
    if (long_2d4a40) {
        value_1 = arg_1 - long_2d4a40;
        value_2 = value_1 - 185024512;
        if ((uint64)(value_1 - 185024512) <= 0xFFFF && 185090048 - value_1 >= arg_2) {
            value_3 = value_2 >> 12;
            value_4 = 0;
            value_5 = arg_2 == 0;
            value_6 = arg_2 - 1;
            if (!value_5)
                value_4 = value_6;
            value_7 = (value_2 + value_4) >> 12;
            result = 1;
            value_5 = value_7 < value_3;
            value_8 = value_7 - value_3;
            if (!value_5) {
                value_9 = value_3;
                value_10 = 0;
                do {
                    value_11 = memory_data_2d5250[value_10 + value_9];
                    result = value_11 != 0;
                    if (value_8 == value_10)
                        break;
                    ++value_10;
                } while (value_11);
            }
        }
    }
    return result;
}

// Swaps one pointer for another in copied memory that came from the game's data.
uint64 replace_person_pointers_in_copy(uint64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 game_heap_start, value_1, value_2, value_3, game_class_marker;
    uint64 result;
    int64 *pointer_1;

    game_heap_start = get_game_heap_start();
    game_class_marker = get_game_class_marker();
    result = game_heap_start - 1;
    if (game_heap_start - 1 < arg_1) {
        value_1 = long_2d96b8;
        if (long_2d96b8) {
            result = game_heap_start + get_game_heap_length();
            if (result > arg_1) {
                value_2 = -(int)arg_1 & 7;
                result = value_2 + 8;
                if (value_2 + 8 <= arg_3) {
                    value_3 = value_1 + 180111184;
                    pointer_1 = (int64 *)(value_2 + arg_2);
                    do {
                        if (*pointer_1 == game_class_marker)
                            *pointer_1 = value_3;
                        result += 8LL;
                        ++pointer_1;
                    } while (result <= arg_3);
                }
            }
        }
    }
    return result;
}

// Copies the fault context off the spare signal stack and fixes its pointers.
int64 move_fault_context_off_stack(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_4, skip_stack_guard_start_2, result, value_8, value_9, value_11, value_12;
    uint64 value_3, mod_stack_top, mod_stack_top_2, value_6, value_7, value_10, mod_stack_top_3;
    bool value_5;

    value_1 = 16;
    while (1) {
        value_2 = *(uint64 *)((char *)&memory_block_31ccf0 + value_1 - 8);
        value_3 = *(uint64 *)((char *)&memory_block_31ccf0 + value_1);
        if (arg_1 - value_2 < value_3)
            break;
        value_1 += 24;
        if (value_1 == 112) {
            AT(uint64, arg_1, 24) = 0;
            AT(uint8, arg_1, 32) = 0;
            return arg_1;
        }
    }
    AT(uint64, arg_1, 24) = 0;
    AT(uint8, arg_1, 32) = 0;
    if (!int_31cca0)
        return arg_1;
    memory_byte_31cce8 = 1;
    if (*(uint64 *)(AT(uint64, arg_1, 16) + (uint32)memory_int_31cc70) - value_2 < value_3)
        return arg_1;
    value_12 = *(uint64 *)(AT(uint64, arg_1, 8) + 24LL);
    value_11 = *(uint64 *)(AT(uint64, arg_1, 16) + (uint32)memory_int_31cc70);
    mod_stack_top = find_mod_stack_top(value_11);
    if (mod_stack_top) {
        mod_stack_top_3 = mod_stack_top;
        mod_stack_top_2 = find_mod_stack_top(value_12);
        value_4 = value_11;
        if (mod_stack_top_2 != mod_stack_top_3)
            goto LABEL_16;
        skip_stack_guard_start_2 = skip_stack_guard_start(value_12);
        value_4 = value_11;
        value_5 = skip_stack_guard_start_2 != value_12;
    } else {
        value_4 = value_11;
        value_5 = (uint64)(value_12 - value_11 + 49152) < 0x10000;
    }
    if (memory_byte_31cce4 && value_5) {
        AT(uint8, arg_1, 32) = 1;
        return arg_1;
    }
LABEL_16:
    value_6 = value_3 + value_2 - arg_1;
    AT(uint64, arg_1, 24) = value_6;
    value_7 = (value_4 - value_6 - 128) & 0xFFFFFFFFFFFFFFC0LL;
    memcpy_import();
    result = value_7;
    value_8 = AT(uint64, arg_1, 8);
    value_9 = *(uint64 *)((char *)&memory_block_31ccf0 + value_1 - 8);
    value_10 = *(uint64 *)((char *)&memory_block_31ccf0 + value_1);
    if (AT(uint64, arg_1, 8) - value_9 < value_10)
        AT(uint64, value_7, 8) = value_8 + value_7 - arg_1;
    if (AT(uint64, arg_1, 16) - value_9 < value_10)
        AT(uint64, value_7, 16) = AT(uint64, arg_1, 16) + value_7 - arg_1;
    return result;
}

// Finds the register layout once and redirects a faulting thread to its handler.
int64 handle_memory_fault_signal(int *pointer_1) {
    int64 value_1, value_2, result, j, value_5, value_6, value_8, value_10, value_12, value_14, i, value_18, k, value_22;
    int64 value_23, savedregs;
    uint32 value_3;
    uint8 value_4;
    uint64 value_7, value_9, value_11, value_15, value_17, value_19, value_20;
    int value_13, value_21;
    bool value_16;
    char handle_mod_crash_2;
    uint32 *pointer_2;
    uint128 buffer_1[4];
    uint32 buffer_2[15];
    uint32 buffer_3[64];
    char *text_1;

    value_1 = *((uint64 *)pointer_1 + 1);
    value_2 = *((uint64 *)pointer_1 + 2);
    if (int_35ce10 == 1) {
        value_11 = 0;
        memset();
        while (*(uint8 **)(value_2 + value_11 + 8) != &memory_data_44bc8) {
            value_11 += 8LL;
            if (value_11 > 0x7F7)
                return memory_long_35ce28();
        }
        value_21 = value_11 + 8;
        value_12 = *(uint64 *)(value_11 + value_2 + 32);
        if (value_12 == memory_long_35ce48) {
            value_13 = value_11 + 32;
            value_14 = 0;
            while (1) {
                if (value_14 == 4) {
                    LOW32(value_15) = value_13;
                } else {
                    value_15 = 8;
                    while (AT(uint64, value_2, value_15) != memory_data_35cfe0[value_14]) {
                        value_16 = value_15 <= 0x7F7;
                        value_15 += 8LL;
                        if (!value_16) {
                            LOW32(value_15) = 0;
                            break;
                        }
                    }
                }
                *((uint32 *)buffer_1 + value_14) = value_15;
                value_17 = 0;
                while (*(uint64 *)(value_2 + value_17 + 8) != memory_data_35cfe0[2 * value_14 + 18]) {
                    value_17 += 8LL;
                    if (value_17 > 0x7F7)
                        return memory_long_35ce28();
                }
                buffer_2[value_14] = value_17 + 8;
                if (!(uint32)value_15 || *(uint64 *)(value_2 + value_17 + 16) != memory_data_35cfe0[2 * value_14 + 19])
                    break;
                if (++value_14 == 16) {
                    BYTE4(value_22) = AT(uint64, value_1, 24) == 16;
                    pointer_2 = (uint32 *)&data_31cc60;
                    memcpy_import();
                    int_35ce10 = 2;
                    memory_long_35ce70 = value_12;
                    memory_long_35ced0 = (int64)&memory_data_44bd1;
                    for (i = 0; i != 128; i += 8) {
                        *(uint64 *)(value_2 + *pointer_2) = *(uint64 *)((char *)&memory_data_35ce50 + i);
                        *(uint128 *)(value_2 + pointer_2[17]) = *(uint128 *)((char *)&memory_data_35ce50 + 2 * i + 144);
                        ++pointer_2;
                    }
                    result = (uint32)int_31cca0;
                    value_18 = memory_long_35ced0;
                    goto LABEL_42;
                }
            }
        }
        return memory_long_35ce28();
    }
    value_3 = *pointer_1;
    value_4 = *((uint8 *)pointer_1 + 32);
    if (int_35ce10 != 3) {
        if (int_35ce10 != 2)
            return call_previous_signal_handler(value_3, (char *)value_1, value_2, value_4);
        return memory_long_35ce28();
    }
    for (j = 0; j != 64; j += 4) {
        value_5 = *(uint32 *)((char *)&data_31cc60 + j + 68);
        *(uint64 *)((char *)buffer_1 + 2 * j) = *(uint64 *)(value_2 + *(uint32 *)((char *)&data_31cc60 + j));
        *(uint128 *)&buffer_3[j] = AT(uint128, value_2, value_5);
    }
    text_1 = (char *)value_1;
    value_6 = *(uint64 *)(value_2 + (uint32)int_31cca0);
    value_22 = value_6;
    value_23 = *(uint64 *)(value_2 + (uint32)int_31cca0 + 16);
    if (value_3 == 5)
        value_22 = value_6 - 1;
    value_7 = __rdtsc();
    value_8 = 3221225725LL;
    if (!value_4) {
        if (value_3 == 4) {
            value_8 = 3221225501LL;
        } else if (value_3 == 8) {
            value_8 = 3221225620LL;
        } else {
            value_8 = 3221225477LL;
            if (value_3 == 5)
                value_8 = 2147483651LL;
        }
    }
    value_9 = value_7;
    if (memory_byte_31cce4)
        value_10 = *((uint64 *)text_1 + 3);
    else
        value_10 = 0;
    handle_mod_crash_2 = handle_mod_crash(value_8, value_10, ((uint32) * (uint64 *)(value_2 + (uint32)int_31cca0 - 8) & 2) >> 1, buffer_1);
    value_19 = __rdtsc();
    value_20 = ((uint32)value_19 | ((uint64)HIGH32(value_19) << 32)) - value_9;
    *(uint64 *)&block_226880 = value_20 + block_226880;
    ++DWORD2(block_226880);
    memory_long_299950 += value_20;
    if (!handle_mod_crash_2)
        return call_previous_signal_handler(value_3, text_1, value_2, value_4);
    for (k = 9; k != 25; ++k) {
        *(uint64 *)(value_2 + *(uint32 *)((char *)&data_31cc60 + 1 * k - 36)) = *(int64 *)((char *)&savedregs + 2 * k - 520);
        *(uint128 *)(value_2 + *(uint32 *)((char *)&data_31cc60 + 1 * k + 32)) = buffer_1[k];
    }
    result = (uint32)int_31cca0;
    value_18 = value_22;
LABEL_42:
    AT(uint64, value_2, result) = value_18;
    return result;
}

// Continues the saved context if one was prepared.
int64 resume_faulted_thread(int64 arg_1, int64 arg_2) {
    int64 result;

    if (AT(uint64, arg_1, 24))
        return memcpy_import();
    return result;
}

// Gives the current thread one of four spare stacks for fault signals.
int64 give_thread_signal_stack(void) {
    int64 value_1, result, value_3, value_4, value_5, value_6;
    int value_2;
    int128 wide_1, wide_2;

    value_1 = 0;
    result = get_thread_block_pointer();
    while (*(uint64 *)((char *)&memory_block_31ccf0 + value_1) != result) {
        value_1 += 24;
        if (value_1 == 96) {
            if (memory_long_31cd50 && memory_int_31cd58 != 4) {
                value_2 = atomic_fetch_add(&memory_int_31cd58, 1u);
                if (value_2 >= 4) {
                    memory_int_31cd58 = 4;
                    return result;
                }
                value_3 = value_2;
                value_4 = 3LL * value_2;
                *((uint64 *)&memory_block_31ccf0 + 3 * value_2) = result;
                wide_1 = 0;
                value_5 = 0;
                result = ((long (*)())memory_long_31cd50)(0, &wide_1);
                if (!(uint32)result) {
                    *(uint64 *)&wide_2 = (char *)&memory_data_31cd60 + 0x10000 * value_3;
                    *((uint64 *)&wide_2 + 1) = 0x10000;
                    LOW32(value_6) = 0;
                    if ((value_5 & 4) != 0 || *((uint64 *)&wide_1 + 1) < 0xC000u) {
                        result = ((long (*)())memory_long_31cd50)(&wide_2, 0);
                        if ((uint32)result)
                            return result;
                    } else {
                        value_6 = value_5;
                        wide_2 = wide_1;
                    }
                    *((uint64 *)&memory_block_31ccf0 + value_4 + 1) = wide_2;
                    result = *((uint64 *)&wide_2 + 1);
                    *((uint64 *)&memory_block_31ccf0 + value_4 + 2) = *((uint64 *)&wide_2 + 1);
                }
            }
            return result;
        }
    }
    return result;
}

// True if the current stack lies inside a spare signal stack.
bool is_running_on_signal_stack(void) {
    int64 value_1;
    uint64 value_2;
    bool value_3;
    char value_4;
    char *text_1;

    value_1 = 16;
    do {
        text_1 = &value_4 - *(uint64 *)((char *)&memory_block_31ccf0 + value_1 - 8);
        value_2 = *(uint64 *)((char *)&memory_block_31ccf0 + value_1);
        if ((uint64)text_1 < value_2)
            break;
        value_3 = value_1 == 88;
        value_1 += 24;
    } while (!value_3);
    return (uint64)text_1 < value_2;
}

// Installs handlers for memory faults and tests that they work.
int64 install_memory_fault_handlers(uint32 (*pointer_1)(int64, char *, void *), int64 arg_1) {
    bool value_1;
    int64 value_2, value_4, value_6, value_7;
    uint32 value_3;
    uint64 value_5;
    const char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    const char *text_5;
    char *text_6;
    const char *text_7;
    uint128 buffer_1[2];
    uint128 buffer_2[2];

    if (!pointer_1) {
        LOW32(text_1) = 0;
        write_log_line_cc1cc(aNoSigactionAMe, arg_1);
        return (uint32)text_1;
    }
    memory_long_35cd60 = (int64)pointer_1;
    buffer_1[1] = memory_block_1ea6c0;
    buffer_1[0] = memory_block_1ea6b0;
    buffer_2[1] = memory_block_1ea6e0;
    buffer_2[0] = memory_block_1ea6d0;
    if (pointer_1(4, (char *)buffer_1, &memory_data_35cd70)) {
        value_1 = 1;
        LOW32(value_2) = 0;
    LABEL_16:
        text_4 = aTheWayBackDoes;
        if (int_35ce10 == 1)
            text_4 = aTheRegistersAr;
        text_5 = aTheHandlersAre;
        if (!value_1)
            text_5 = text_4;
        LOW32(text_1) = 0;
        write_log_line_cc1cc("memory faults: %s; left as they were", text_5);
        int_35ce10 = 0;
        if ((int)value_2 > 0) {
            value_5 = (uint32)value_2 + 1LL;
            text_6 = (char *)&memory_data_35cd70 + 32 * (uint32)value_2 - 32;
            do {
                LOW32(text_1) = 0;
                pointer_1(memory_data_19e480[value_5-- - 2], text_6, 0);
                text_6 -= 32;
            } while (value_5 > 1);
        }
        return (uint32)text_1;
    }
    value_7 = arg_1;
    text_2 = (char *)&memory_data_35cd90;
    value_2 = 0;
    while (value_2 != 3) {
        value_3 = pointer_1(memory_data_19e480[value_2 + 1], (char *)buffer_1, text_2);
        text_2 += 32;
        ++value_2;
        if (value_3) {
            value_1 = (uint64)(value_2 - 1) < 3;
            goto LABEL_16;
        }
    }
    value_1 = 0;
    LOW32(value_2) = 4;
    if (!test_fault_register_access())
        goto LABEL_16;
    memcpy_import();
    memory_long_31cd50 = value_7;
    give_thread_signal_stack();
    if (!(uint64)memory_block_31cd00)
        goto LABEL_24;
    value_4 = 0;
    text_3 = (char *)buffer_2;
    do
        pointer_1(memory_data_19e480[value_4++], (char *)buffer_2, 0);
    while (value_4 != 4);
    if (test_fault_register_access() && (memory_byte_31cce8 & 1) != 0) {
        text_1 = aAlsoWhenTheSta;
    } else {
    LABEL_24:
        value_6 = 0;
        text_3 = (char *)buffer_1;
        do
            pointer_1(memory_data_19e480[value_6++], (char *)buffer_1, 0);
        while (value_6 != 4);
        memory_long_31cd50 = 0;
        memory_int_31cd58 = 0;
        memory_block_31ccf0 = 0;
        memory_block_31cd00 = 0;
        memory_block_31cd10 = 0;
        memory_block_31cd20 = 0;
        memory_block_31cd30 = 0;
        memory_block_31cd40 = 0;
        text_1 = aAUsedUpStackCl;
    }
    memcpy_import();
    int_35ce10 = 3;
    set_memory_loader_context(copy_bytes_and_succeed);
    pointer_1(5, text_3, &memory_data_35cdf0);
    text_7 = (const char *)&data_15b0c2;
    if (!memory_byte_31cce4)
        text_7 = aNoAddress;
    write_log_line_cc1cc("memory faults: handled (rip at +%#x, xmm at +%#x%s)%s", int_31cca0, memory_int_31cca4, text_7, text_1);
    LOW8(text_1) = 1;
    return (uint32)text_1;
}

// Fills registers with patterns and checks what the handler reads and writes.
bool test_fault_register_access(void) {
    int64 value_1, value_2, value_3, value_4, value_5, savedregs;
    uint64 value_6;
    bool value_7, value_8;
    Vec128 vector_1;
    char value_9;
    uint64 *pointer_1;
    char *text_1;
    uint64 buffer_1[19];
    uint8 buffer_2[400];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_1 = 0;
    memset();
    pointer_1 = buffer_2;
    do {
        buffer_1[value_1] = value_1 + 0x5650A1A1C3C30000LL;
        *(pointer_1 - 1) = value_1 + 0x5650A1A1C3C30100LL;
        *pointer_1 = value_1 + 0x5650A1A1C3C30200LL;
        ++value_1;
        pointer_1 += 2;
    } while (value_1 != 16);
    memcpy_import();
    value_2 = 0;
    memset();
    text_1 = &value_9;
    do {
        *(uint64 *)&buffer_2[8 * value_2 + 248] = value_2 + 0x5650B2B2D4D40000LL;
        *((uint64 *)text_1 - 1) = value_2 + 0x5650B2B2D4D40100LL;
        *(uint64 *)text_1 = value_2 + 0x5650B2B2D4D40200LL;
        ++value_2;
        text_1 += 16;
    } while (value_2 != 16);
    memcpy_import();
    int_35ce10 = 1;
    memory_long_35ce20 = (int64)&savedregs;
    memory_long_35ce30 = (int64)buffer_1;
    memory_long_35ce28 = (int64)&memory_data_654d1;
    save_full_cpu_context(value_3, &memory_long_35ce48);
    if (int_35ce10 == 2) {
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        do {
            if (value_5 != 64 && *(uint64 *)((char *)&memory_data_35d180 + value_4) != *(uint64 *)((char *)&memory_data_35ce50 + value_4))
                break;
            vector_1 = mm_xor_si128(mm_loadu_si128((const Vec128 *)((char *)&memory_data_35ce50 + value_5 + 144)),
                                    mm_loadu_si128((const Vec128 *)((char *)&memory_data_35d180 + value_5 + 144)));
            if (!mm_testz_si128(vector_1, vector_1))
                break;
            value_8 = value_6++ < 0xF;
            value_7 = !value_8;
            value_5 += 16;
            value_4 += 8;
        } while (value_5 != 256);
    } else {
        return 0;
    }
    return value_7;
}

// Passes a signal on to the handler that was there before.
int64 call_previous_signal_handler(int64 arg_1, char *text_1, int64 arg_2, uint8 arg_3) {
    char value_1;
    int64 value_3;
    char *text_2;
    uint32 *pointer_1;
    int64 (*value_2)(int64, char *, int64);

    text_2 = (char *)&memory_data_35cd50;
    pointer_1 = &memory_data_19e480;
    do
        text_2 += 32;
    while (*pointer_1++ != (uint32)arg_1);
    if (*(uint64 *)text_2 < 2u) {
        start_crash_report_check();
        goto LABEL_7;
    }
    value_1 = text_2[8];
    start_crash_report_check();
    if ((value_1 & 0x40) == 0) {
    LABEL_7:
        value_2 = (int64 (*)(int64, char *, int64))memory_long_35cd60;
        arg_1 = (uint32)arg_1;
        text_1 = text_2;
        value_3 = 0;
        return value_2(arg_1, text_1, value_3);
    }
    value_2 = *(int64(**)(int64, char *, int64))text_2;
    arg_1 = (uint32)arg_1;
    value_3 = arg_2;
    return value_2(arg_1, text_1, value_3);
}

// Signal entry that relocates the context and then resumes it.
int64 receive_fault_signal(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int *context_off_stack;
    uint64 buffer_1[8];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    buffer_1[2] = arg_3;
    context_off_stack = (int *)move_fault_context_off_stack(buffer_1, arg_2);
    handle_memory_fault_signal(context_off_stack);
    return resume_faulted_thread(buffer_1, buffer_1);
}

// Stores a function pointer for later use.
void set_fault_stack_callback(int64 arg_1) {
    memory_long_35d310 = arg_1;
}

// Gets a mod stack with a closed page below it, reusing free ones.
uint64 allocate_guarded_mod_stack(uint64 arg_1) {
    int64 i, calloc_2;
    uint64 value_1, malloc_2, value_2;
    int value_3;
    char value_4;

    for (i = memory_long_35d318; i; i = AT(uint64, i, 24)) {
        if (!AT(uint8, i, 16)) {
            value_1 = AT(uint64, i, 8);
            if (value_1 >= arg_1 && value_1 >> 1 <= arg_1) {
                AT(uint8, i, 16) = 1;
                return *(uint64 *)i;
            }
        }
    }
    calloc_2 = calloc(1u, 0x20u);
    if (!calloc_2 || (malloc_2 = malloc(arg_1 + 0x4000)) == 0) {
        free();
        return 0;
    }
    value_2 = (malloc_2 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
    *(uint64 *)calloc_2 = value_2;
    AT(uint64, calloc_2, 8) = arg_1;
    AT(uint8, calloc_2, 16) = 1;
    if (memory_long_35d310) {
        value_3 = memory_long_35d310(value_2, 0x4000, 0);
        if (!value_3) {
            remove_region_from_table(value_2, 0x4000);
            value_4 = 1;
            if (!memory_byte_35d320) {
                memory_byte_35d320 = 1;
                write_log_line_cc1cc(aAClosedPageLie);
            }
            goto LABEL_19;
        }
    } else {
        value_3 = -1;
    }
    if (memory_byte_35d320) {
        value_4 = 0;
    } else {
        memory_byte_35d320 = 1;
        value_4 = 0;
        write_log_line_cc1cc("no page can be closed below the stacks of the mods (%#x): endless recursion runs into the game's data",
                             value_3);
    }
LABEL_19:
    AT(uint8, calloc_2, 17) = value_4;
    AT(uint64, calloc_2, 24) = memory_long_35d318;
    memory_long_35d318 = calloc_2;
    return value_2;
}

extern _UNKNOWN inside_65f6f;

// Returns when no stacks exist, else frees the matching one. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 release_mod_stack_start(void) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!memory_long_35d318)
        continue_at(inside_65f6f);
    return mark_mod_stack_free(value_1);
}

// Marks the stack with this address as unused.
int64 mark_mod_stack_free(int64 arg_1) {
    int64 result;

    do {
        if (*(uint64 *)result == arg_1)
            AT(uint8, result, 16) = 0;
        result = AT(uint64, result, 24);
    } while (result);
    return result;
}

// Returns the top of the mod stack that holds an address.
uint64 find_mod_stack_top(int64 arg_1) {
    uint64 result, value_1;
    uint64 *pointer_1;

    pointer_1 = (uint64 *)memory_long_35d318;
    if (!memory_long_35d318)
        return 0;
    result = 0;
    while (1) {
        value_1 = pointer_1[1];
        if (arg_1 - *pointer_1 < value_1)
            break;
        pointer_1 = (uint64 *)pointer_1[3];
        if (!pointer_1)
            return result;
    }
    return *pointer_1 + value_1;
}

extern _UNKNOWN inside_65fd9;

// Returns when no stacks exist, else skips the guard page. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 skip_stack_guard_start(int64 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!memory_long_35d318)
        continue_at(inside_65fd9);
    return raise_address_above_guard(arg_1, value_1, memory_long_35d318);
}

// Moves an address above the guard page of its mod stack. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
uint64 raise_address_above_guard(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 result, value_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = 0;
    while (result - *(uint64 *)arg_3 >= AT(uint64, arg_3, 8)) {
        arg_3 = AT(uint64, arg_3, 24);
        if (!arg_3)
            goto LABEL_7;
    }
    value_1 = 0;
    if (AT(uint8, arg_3, 17))
        value_1 = *(uint64 *)arg_3 + 0x4000LL;
LABEL_7:
    if (value_1 > result)
        return value_1;
    return result;
}

// Probably: returns a value behind a stored address used as a memory range start.
int64 get_game_heap_start(void) {
    int64 value_1;

    if (!memory_long_489260)
        return 0;
    memcpy_import();
    return value_1;
}

// Probably: returns a stored value used as the length of that range.
int64 get_game_heap_length(void) {
    return memory_long_489270;
}

// Probably: returns a stored value compared against objects in that range.
int64 get_game_class_marker(void) {
    return memory_long_489268;
}

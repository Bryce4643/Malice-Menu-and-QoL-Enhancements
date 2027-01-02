// ============================================================================
//  Memory
//  Copying memory, checking pointers before reading, bit operations and
//  shared blocks.
//
//  In this file:
//    Block Operations                             4
//    Safe Reading                                 9
//    Bit Operations                               5
//    Patches And Shared                           13
// ============================================================================

#include "functions.h"

// ============================================================================
//  Block Operations
// ============================================================================

// Fills a block of memory with one byte value.
Vec256 *memset(Vec256 *pointer_1, uint32 arg_1, uint64 arg_2) {
    Vec256 vector_1;
    int64 i;
    Vec256 *result;
    Vec256 *pointer_2;

    result = pointer_1;
    pointer_2 = pointer_1;
    vector_1 = v256_pbroadcastb((Vec128)arg_1);
    while (arg_2 > 0x1F) {
        *pointer_2 = vector_1;
        arg_2 -= 32LL;
        ++pointer_2;
    }
    for (i = 0; arg_2 != i; ++i)
        pointer_2->m256i_i8[i] = arg_1;
    return result;
}

// Copies a block of memory in 32-byte steps.
uint128 *memcpy(uint128 *pointer_1, char *text_1, uint64 arg_1) {
    int128 wide_1, wide_2;
    int64 i;
    uint128 *result;
    uint128 *pointer_2;

    result = pointer_1;
    if ((uint64)((char *)pointer_1 - text_1) < 0x20 || arg_1 < 0x20) {
        pointer_2 = pointer_1;
    } else {
        pointer_2 = pointer_1;
        do {
            wide_2 = *((uint128 *)text_1 + 1);
            wide_1 = *(uint128 *)text_1;
            arg_1 -= 32LL;
            text_1 += 32;
            *pointer_2 = wide_1;
            pointer_2[1] = wide_2;
            pointer_2 += 2;
        } while (arg_1 > 0x1F);
    }
    for (i = 0; arg_1 != i; ++i)
        *((uint8 *)pointer_2 + i) = text_1[i];
    return result;
}

// Copies memory safely when source and target overlap.
int64 memmove(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 i;

    if (arg_1 - arg_2 >= arg_3) {
        memcpy((uint128 *)arg_1, (char *)arg_2, arg_3);
    } else {
        for (i = arg_3; i-- != 0; arg_3 = i)
            *(uint8 *)(arg_1 + arg_3 - 1) = *(uint8 *)(arg_2 + arg_3 - 1);
    }
    return arg_1;
}

// Compares two memory blocks and returns the first byte difference.
int64 memcmp(uint64 *pointer_1, uint64 *pointer_2, uint64 arg_1) {
    int64 result, i;
    int value_1, value_2;

    while (arg_1 >= 8 && *pointer_1 == *pointer_2) {
        arg_1 -= 8LL;
        ++pointer_1;
        ++pointer_2;
    }
    result = 0;
    for (i = 0; arg_1 != i; ++i) {
        value_1 = *((uint8 *)pointer_1 + i);
        value_2 = *((uint8 *)pointer_2 + i);
        if ((uint8)value_1 != (uint8)value_2)
            return (uint32)(value_1 - value_2);
    }
    return result;
}

// ============================================================================
//  Safe Reading
// ============================================================================

// Checks that a value looks like an aligned user-space pointer.
int64 is_valid_pointer(int64 arg_1) {
    return ((uint64)(arg_1 - 0x10000) >> 16 < 0x7FFFFFFF) & (uint8)((arg_1 & 7) == 0);
}

// Returns the stored pointer only if it looks valid.
int64 read_pointer_checked(int64 pointer_checked) {
    int64 result;

    result = 0;
    if ((uint64)(*(uint64 *)pointer_checked - 0x10000LL) >> 16 < 0x7FFFFFFF)
        return *(uint64 *)pointer_checked;
    return result;
}

// Follows a pointer at an offset if both are valid.
int64 read_pointer_at_offset(int64 pointer, uint32 arg_1) {
    int64 value_1, result;
    int is_valid;

    if (!(uint32)is_valid_pointer(pointer))
        return 0;
    value_1 = AT(uint64, pointer, arg_1);
    is_valid = is_valid_pointer(value_1);
    result = 0;
    if (is_valid)
        return value_1;
    return result;
}

// Returns the pointer stored at an address when it looks valid.
int64 read_pointer_safely(int64 pointer_safely) {
    int64 result;

    result = 0;
    if ((uint64)(*(uint64 *)pointer_safely - 0x10000LL) >> 16 < 0x7FFFFFFF)
        return *(uint64 *)pointer_safely;
    return result;
}

// Reads a 32-bit value through a validated pointer.
int64 read_uint_safely(int64 pointer_safely) {
    uint32 *pointer_safely_2;

    pointer_safely_2 = (uint32 *)read_pointer_safely(pointer_safely);
    if (pointer_safely_2)
        return *pointer_safely_2;
    else
        return 0;
}

// Checks that a pointer is aligned and in the user address range.
int64 is_valid_heap_pointer(uint64 arg_1) {
    return (arg_1 >= GAME_936C000) & (uint8)(((arg_1 >> 47) | arg_1 & 3) == 0);
}

// Puts back pointers and fields the menu had redirected.
uint8 *restore_patched_pointers(void) {
    int64 current_patched_pointer_index, value_1, value_3;
    int i, value_2;
    uint8 *result;

    current_patched_pointer_index = patched_pointer_index;
    for (i = patched_pointer_index - 1; current_patched_pointer_index-- != 0; --i) {
        value_1 = data_2ef290[current_patched_pointer_index];
        if (*(uint8 **)(value_1 + 104) == &data_2cb1a0)
            AT(uint64, value_1, 104) = 0;
        patched_pointer_index = i;
    }
    value_2 = patched_pointer_remaining - 1;
    result = (char *)&data_2ef6a0 + 24 * patched_pointer_remaining - 4;
    while (value_2 != -1) {
        value_3 = *(uint64 *)(result - 20);
        if (*(char **)(value_3 + 32) == "(knN") {
            AT(uint8, value_3, 12) = *result;
            AT(uint32, value_3, 28) = *((uint32 *)result - 1);
            AT(uint64, value_3, 32) = *(uint64 *)(result - 12);
        }
        patched_pointer_remaining = value_2;
        result -= 24;
        --value_2;
    }
    return result;
}

// Returns a pointer only if it lies in the allowed heap range and is 8 byte aligned.
int64 read_valid_heap_pointer(int64 *pointer_1) {
    int64 result;

    result = *pointer_1;
    if (*pointer_1 - heap_range_start >= (uint64)(heap_range_size - 256))
        result = 0;
    if ((*pointer_1 & 7) != 0)
        return 0;
    return result;
}

// Checks that an address is readable and in the game's heap range.
int64 is_valid_game_pointer(uint64 arg_1) {
    return (uint8)is_valid_pointer(arg_1) & (arg_1 >> 36 == 1);
}

// ============================================================================
//  Bit Operations
// ============================================================================

// Sets or clears one bit in a byte array.
int64 set_bit_in_bitmap(int64 arg_1, int arg_2, int arg_3) {
    int value_1;
    int64 value_2, result;
    char value_3, value_4, value_6;
    bool value_5;

    value_1 = 1 << (arg_2 & 7);
    value_2 = arg_2 >> 3;
    value_3 = AT(uint8, arg_1, value_2);
    value_4 = value_3 & ~(uint8)value_1;
    value_5 = arg_3 == 0;
    result = (uint8)(value_1 | value_3);
    value_6 = value_4;
    if (!value_5)
        value_6 = result;
    AT(uint8, arg_1, value_2) = value_6;
    return result;
}

// Returns one bit of a byte array.
int64 test_bit_in_bitmap(int64 arg_1, int arg_2) {
    return (*(uint8 *)(arg_1 + (arg_2 >> 3)) >> (arg_2 & 7)) & 1;
}

// Returns one bit of a 64 bit word array.
int64 test_bit_in_words(int64 arg_1, uint32 arg_2) {
    return (*(uint64 *)(arg_1 + 8LL * (arg_2 >> 6)) >> arg_2) & 1LL;
}

// Sets or clears one bit in a byte array.
int64 set_bit_in_array(int64 arg_1, uint32 arg_2, char arg_3) {
    int64 result;

    result = arg_2 >> 3;
    AT(uint8, arg_1, result) = AT(uint8, arg_1, result) & ~(1 << (arg_2 & 7)) | (arg_3 << (arg_2 & 7));
    return result;
}

// Returns one bit of a byte array.
int64 get_bit_in_array(int64 arg_1, uint32 arg_2) {
    return (*(uint8 *)(arg_1 + (arg_2 >> 3)) >> (arg_2 & 7)) & 1;
}

// ============================================================================
//  Patches And Shared
// ============================================================================

// Tries to take a spin lock and counts a failure after 65536 tries.
int64 try_lock_spinlock(volatile int32 *pointer_1) {
    int value_1;
    int64 result;

    value_1 = 0x10000;
    result = 1;
    while (value_1-- != 0) {
        if (!atomic_exchange(pointer_1, 1))
            return result;
        mm_pause();
    }
    atomic_increment(&int_2ce8b0);
    return 0;
}

// Stub that returns zero.
int64 return_zero_stub_one(void) {
    return 0;
}

// Stub that returns zero.
int64 return_zero_stub_two(void) {
    return 0;
}

// Probably: returns a value that is always zero in this code.
int64 get_zero_value(void) {
    uint32 buffer_1[3];

    buffer_1[0] = 0;
    game_561A70(buffer_1);
    return buffer_1[0];
}

// Returns the free size of a game memory area in megabytes.
int64 get_free_game_memory_mb(void) {
    int64 result;

    result = ((*(uint64 *)GAME_E4F0E50) - (*(uint64 *)GAME_E4F0E48)) >> 20;
    if ((*(uint64 *)GAME_E4F0E50) >> 33)
        result = 0;
    if ((*(uint64 *)GAME_E4F0E50) <= (*(uint64 *)GAME_E4F0E48))
        return 0;
    return result;
}

// Returns a shared memory block when its magic value is present.
int64 find_shared_marker_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -64800) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 64800LL) == 827084367)
            return (*(uint64 *)0x9200000800) + 64800LL;
    }
    return result;
}

// Probably: zeroes a game global when it is out of range.
int64 clear_invalid_global(void) {
    int64 result;

    result = (*(uint64 *)GAME_D064B00);
    if ((*(uint64 *)GAME_D064B00) >= 0x80000001)
        (*(uint64 *)GAME_D064B00) = 0;
    return result;
}

// Returns the next cleared 384-byte buffer of sixteen.
int64 get_scratch_record(int64 arg_1) {
    Vec256 *pointer_1;

    pointer_1 = (Vec256 *)(long_2ed8a8 + 384LL * (memory_int_2ed8b0++ & 0xF));
    return (int64)memset(pointer_1, 0, 0x180u);
}

// Returns zero.
int64 return_zero(void) {
    uint32 buffer_1[3];

    buffer_1[0] = 0;
    game_561A70(buffer_1);
    return buffer_1[0];
}

// Returns the pointer to the loader's shared memory block if valid.
int64 get_helper_shared_block(void) {
    int64 result;

    result = 0;
    if (((*(uint64 *)0x9200000800) & 7) == 0)
        result = (*(uint64 *)0x9200000800) + 19968LL;
    if (!(*(uint64 *)0x9200000800))
        return 0;
    return result;
}

// Stores two request values and bumps the sequence number.
void post_block_request(uint32 *pointer_1, int arg_1, int arg_2) {
    pointer_1[5] = arg_1;
    pointer_1[7] = arg_2;
    ++pointer_1[6];
}

// Fills empty slots from saved values or defaults and counts defaults.
int64 restore_saved_settings(int64 arg_1) {
    int64 result, i;
    int value_1, value_2;

    result = 0;
    for (i = 0; i != 16; i += 4) {
        if (!AT(uint32, arg_1, i)) {
            value_1 = *(uint32 *)((char *)&saved_settings_values + i);
            value_2 = (i == 12) | 2;
            if (value_1)
                value_2 = *(uint32 *)((char *)&saved_settings_values + i);
            result = (value_1 == 0) + (uint32)result;
            AT(uint32, arg_1, i) = value_2;
        }
        *(uint32 *)((char *)&saved_settings_values + i) = 0;
    }
    return result;
}

// Probably: shows no visible work in the listing.
double do_nothing_stub(double amount_1, double amount_2, double amount_3) {
    int32 value_1, value_2;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    double result;
    float amount_4, amount_5;

    vector_1.m128_i32[0] = HIGH32(amount_1);
    *(uint64 *)((char *)vector_1.m128_u64 + 4) = JOIN64(value_1, HIGH32(amount_1));
    vector_1.m128_i32[3] = value_1;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = *((float *)&amount_1 + 1) + 160.0;
    if (*(float *)&amount_1 <= *(float *)&amount_2) {
        amount_4 = (float)(*(float *)&amount_3 / (float)(*(float *)&amount_1 + 160.0)) * 994.0;
        vector_3.m128_i32[0] = HIGH32(amount_3);
        *(uint64 *)((char *)vector_3.m128_u64 + 4) = JOIN64(value_2, HIGH32(amount_3));
        vector_3.m128_i32[3] = value_2;
        amount_5 = *((float *)&amount_3 + 1) / vector_2.m128_f32[0];
        vector_4 = vector_3;
        vector_4.m128_f32[0] = amount_5 * 624.0;
        *(float *)&result = amount_4;
        *((float *)&result + 1) = (float)(624.0 * (float)(*((float *)&amount_2 + 1) / vector_2.m128_f32[0])) +
                                  v_blendvps(vector_4, (Vec128)0x441C0000u, v_cmpless(vector_2, vector_3)).m128_f32[0];
    } else {
        *(float *)&result = 497.0 - (float)((float)(*((float *)&amount_2 + 1) / vector_2.m128_f32[0]) * 312.0);
        *((float *)&result + 1) = (float)((float)(*((float *)&amount_2 + 1) / vector_2.m128_f32[0]) * 312.0) + 312.0;
    }
    return result;
}

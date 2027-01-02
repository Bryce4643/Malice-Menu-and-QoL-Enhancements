// ============================================================================
//  Integrity
//  Checking the menu's own integrity: seals, SHA-256, protected strings and
//  game state checks.
//
//  In this file:
//    Seal Checks                                  6
//    Hashing And Decoding                         8
//    Game State Checks                            5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Seal Checks
// ============================================================================

// Hashes the protected image a piece per call and reports when done.
int64 hash_image_in_steps(int64 arg_1, uint32 arg_2) {
    // LEOSTRIP: the menu no longer hashes its own code. It hands back the hash the original image has (stored in the
    // seal), so the values made from it (the native call key) stay exactly what they were.
    int64 i;

    for (i = 0; i != 32; ++i)
        AT(uint8, arg_1, 120 + i) = *((uint8 *)&integrity_seal_magic + 8 + i);
    AT(uint32, arg_1, 116) = 0;
    return 1;
}

// Checks the seal record against the loader's values and flags a mismatch.
char verify_seal_header(int64 arg_1) {
    // LEOSTRIP: removed (anti-tamper: checked the loader's seal flags).
    return 0;
}

// Logs a seal check state once and marks the menu as failed.
int64 flag_integrity_failure(uint32 arg_1, int64 arg_2) {
    // LEOSTRIP: removed (anti-tamper: "This copy of Leonida was modified", turned functions off).
    return 0;
}

// Checks a field holds the menu's own address.
int64 is_object_hooked_by_menu(int64 arg_1) {
    return AT(uint64, arg_1, 13200) == 0x9200000DE0LL;
}

// Checks code, data and the option table lie in expected segments.
int64 verify_menu_integrity(void) {
    // LEOSTRIP: removed (anti-tamper: checked code, data and the option table against the seal).
    return 256;
}

// Checks an address range lies in a segment with the right protection.
// LEOSTRIP: removed (anti-tamper: segment checks for verify_menu_integrity).
int64 is_range_in_segment(uint64 arg_1, int64 arg_2, int arg_3, int arg_4) {
    return 1;
}

// ============================================================================
//  Hashing And Decoding
// ============================================================================

// Sets up a new SHA-256 state.
void sha256_init(int64 arg_1) {
    *(uint64 *)arg_1 = 0;
    AT(uint32, arg_1, 104) = 0;
    AT(Vec256, arg_1, 8) = integrity_block_244da0;
}

// Adds bytes to a SHA-256 hash, block by block.
void sha256_update(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_3;
    int64 value_2, i, j, value_5;
    int value_4;
    Vec128 vector_1;
    Vec256 vector_2, vector_3, vector_4;
    int128 wide_1;
    int32 value_6;
    uint32 buffer_1[92];

    *(uint64 *)arg_1 += arg_3;
    value_1 = arg_3;
    while (value_1) {
        value_2 = AT(uint32, arg_1, 104);
        value_3 = (uint32)(64 - value_2);
        if (value_1 < value_3)
            value_3 = value_1;
        memcpy((uint128 *)(arg_1 + 40 + value_2), (char *)arg_2, value_3);
        arg_2 += value_3;
        value_1 -= value_3;
        value_4 = value_3 + AT(uint32, arg_1, 104);
        AT(uint32, arg_1, 104) = value_4;
        if (value_4 == 64) {
            for (i = 0; i != 16; ++i)
                buffer_1[i + 16] = swap_bytes32(*(uint32 *)(arg_1 + 4 * i + 40));
            for (j = 16; j != 64; ++j)
                buffer_1[j + 16] = (__ROR4__(buffer_1[j + 14], 17) ^ __ROR4__(buffer_1[j + 14], 19) ^ (buffer_1[j + 14] >> 10)) +
                                   buffer_1[j + 9] + buffer_1[j] +
                                   (__ROR4__(buffer_1[j + 1], 7) ^ __ROR4__(buffer_1[j + 1], 18) ^ (buffer_1[j + 1] >> 3));
            value_5 = 0;
            vector_2 = AT(Vec256, arg_1, 8);
            vector_1 = *(Vec128 *)vector_2.m256i_i8;
            while (value_5 != 64) {
                wide_1 = *(uint128 *)&vector_2.m256i_u64[2];
                value_6 = buffer_1[value_5 + 16] + *(uint32 *)((char *)&integrity_data_266440 + value_5 * 4) +
                          (__ROR4__(wide_1, 6) ^ __ROR4__(wide_1, 11) ^ __ROR4__(wide_1, 25)) +
                          (wide_1 & DWORD1(wide_1) | DWORD2(wide_1) & ~(uint32)wide_1) + HIGH32(wide_1);
                ++value_5;
                *(uint128 *)vector_3.m256i_i8 =
                    (__ROR4__(vector_1.m128i_i32[0], 2) ^ __ROR4__(vector_1.m128i_i32[0], 13) ^ __ROR4__(vector_1.m128i_i32[0], 22)) +
                    (vector_1.m128i_i32[0] & (vector_1.m128i_i32[2] ^ vector_1.m128i_i32[1]) ^
                     (uint32)(vector_1.m128i_i32[2] & vector_1.m128i_i32[1]));
                vector_4.m256i_i32[0] = value_6;
                vector_4.m256i_i32[1] = value_6;
                vector_4.m256i_i32[2] = value_6;
                vector_4.m256i_i32[3] = value_6;
                vector_4.m256i_i32[4] = value_6;
                vector_4.m256i_i32[5] = value_6;
                vector_4.m256i_i32[6] = value_6;
                vector_4.m256i_i32[7] = value_6;
                *(Vec128 *)&vector_3.m256i_u64[2] = v_pshufd(vector_1, 255);
                vector_2 = v256_pblendd(v256_pshufd(vector_2, 144), v256_paddd(vector_4, vector_3), 17);
                vector_1 = *(Vec128 *)vector_2.m256i_i8;
            }
            AT(Vec256, arg_1, 8) = v256_paddd(vector_2, AT(Vec256, arg_1, 8));
            AT(uint32, arg_1, 104) = 0;
        }
    }
}

// Pads the SHA-256 hash and writes the digest.
int64 sha256_final(int64 *pointer_1, int64 arg_1) {
    int64 value_1, value_3, result;
    uint64 value_2, value_4;
    uint8 *pointer_2;
    uint8 buffer_1[8];
    uint8 buffer_2[41];

    value_1 = *pointer_1;
    buffer_2[0] = 0x80;
    sha256_update(pointer_1, buffer_2, 1u);
    buffer_2[0] = 0;
    while (*((uint32 *)pointer_1 + 26) != 56)
        sha256_update(pointer_1, buffer_2, 1u);
    value_2 = 8 * value_1;
    value_3 = 56;
    pointer_2 = buffer_1;
    while (value_3 != -8) {
        value_4 = value_2 >> value_3;
        value_3 -= 8;
        *pointer_2++ = value_4;
    }
    sha256_update(pointer_1, buffer_1, 8u);
    for (result = 0; result != 8; ++result) {
        *(uint8 *)(arg_1 + 4 * result) = *((uint8 *)pointer_1 + 4 * result + 11);
        *(uint8 *)(arg_1 + 4 * result + 1) = *((uint8 *)pointer_1 + 4 * result + 10);
        *(uint8 *)(arg_1 + 4 * result + 2) = *((uint8 *)pointer_1 + 4 * result + 9);
        *(uint8 *)(arg_1 + 4 * result + 3) = *((uint8 *)pointer_1 + 4 * result + 8);
    }
    return result;
}

// Returns a part of the decrypted text block, or empty when it is wrong.
char *get_protected_string(uint32 arg_1) {
    char *value_1;

    if (protected_block_state != 1)
        return (char *)&data_265828;
    if ((uint32)hash_protected_block(&protected_string_block) == -2024366731) // LEOSTRIP: built from exact/menu/integrity.s, which checks the new hash 2360889738 ("Made By Gamers")
        return (char *)&protected_string_block + arg_1;
    decrypt_protected_block();
    value_1 = (char *)&protected_string_block + arg_1;
    if (protected_block_state != 1)
        return (char *)&data_265828;
    return value_1;
}

// Computes the FNV hash of the 112-byte text block.
int64 hash_protected_block(int64 arg_1) {
    int64 result, i;
    int value_1;

    result = 2166136261LL;
    for (i = 0; i != 112; ++i) {
        value_1 = AT(uint8, arg_1, i);
        result = 16777619 * (value_1 ^ (uint32)result);
    }
    return result;
}

// Decrypts the built-in text block and verifies its hash.
int64 decrypt_protected_block(void) {
    // LEOSTRIP: the text block is stored plain now (it was encrypted with a key made from the menu's own hash).
    int64 i;
    int state;

    for (i = 0; i != 112; ++i)
        protected_string_block[i] = ((uint8 *)&sealed_image_range)[i + 8];
    state = (uint32)hash_protected_block((int64)protected_string_block) != -1934077558 ? 2 : 1;
    protected_block_state = state;
    ++game_native_call_count;
    return state;
}

// Computes a digest of a short input with a fixed initial state.
int64 compute_keyed_digest(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    Vec256 vector_1;
    int value_2;

    value_1 = 0;
    value_2 = 0;
    vector_1 = integrity_block_244da0;
    sha256_update(&value_1, arg_1, arg_2);
    return sha256_final(&value_1, arg_3);
}

// Decodes a float from two rotated and XORed words.
float decode_obfuscated_float(int64 arg_1, uint32 arg_2, uint32 arg_3, char arg_4, char arg_5) {
    int value_1;
    float result;

    value_1 = __ROR4__(AT(uint32, arg_1, arg_3), arg_4);
    LOW32(result) = ~__ROR4__(__ROL4__(value_1 ^ AT(uint32, arg_1, arg_2), arg_5 + (value_1 & 0xF)), 16);
    return result;
}

// ============================================================================
//  Game State Checks
// ============================================================================

// Probably: checks a game object's state field equals 4.
int64 is_game_state_four(void) {
    uint32 value_1;
    int64 game_global_pointer;

    value_1 = 0;
    if ((*(uint64 *)GAME_B3A9500)) {
        game_global_pointer = read_game_global_pointer(GAME_B3AB5C0);
        if (game_global_pointer)
            return AT(uint32, game_global_pointer, 16) == 4;
    }
    return value_1;
}

// Probably: returns true when flags show the game is paused or unavailable.
int64 is_game_busy_or_paused(uint64 *pointer_1) {
    int64 result;

    result = 1;
    if (*pointer_1 && !integrity_block_frame && !game_blocking_state_flags && !AT(uint8, game_world_state, 10402) && !int_2f1784)
        return int_2f1788 != 0;
    return result;
}

// Checks two game pointers point to the menu's functions.
int64 are_display_hooks_installed(void) {
    int64 result;

    result = 0;
    if ((int64 (*)(int64))(*(uint64 *)GAME_A7D8398) == hook_forced_values_reset)
        return (*(uint64 *)GAME_A7D8428) == (uint64)hook_forced_values_update;
    return result;
}

// Probably: checks two stored settings against the wanted value.
int64 is_display_setting_stale(int64 arg_1, int64 arg_2) {
    int byte;
    int64 result;

    byte = read_byte_or_int_field(arg_1 + 2056, (uint16 *)arg_2);
    result = 0;
    if (byte == AT(uint32, arg_2, 4))
        return (uint32)read_byte_or_int_field(arg_1 + 7144, (uint16 *)arg_2) != byte;
    return result;
}

// Returns a loader capability bit when the option is on and offline.
int64 is_display_feature_allowed(int arg_1) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (!integrity_block_frame)
            return ((*(uint64 *)0x9200000834) >> 7) & 1;
    }
    return result;
}

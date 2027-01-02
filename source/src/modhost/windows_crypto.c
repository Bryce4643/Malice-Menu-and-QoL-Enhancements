// ============================================================================
//  Windows Crypto
//  Hashes and random numbers of Windows.
//
//  In this file:
//    Windows Crypto                               22
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Crypto
// ============================================================================

// Returns the table of exported cryptography functions.
char ***get_bcrypt_export_table(void) {
    return &windows_crypto_pointer_1f31d0;
}

// Table entry that forwards BCryptCreateHash to the common trampoline.
int64 PC_CALL BCryptCreateHash(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_hash_object)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards BCryptHash to the common trampoline.
int64 PC_CALL BCryptHash(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())compute_hash_one_shot)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Fills a buffer with random bytes through ProcessPrng.
bool PC_CALL SystemFunction036(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint32 value_2;
    char *text_1;
    uint32 (*value_3)(char *, int64, uint64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = arg_2;
    if (windows_crypto_byte_3d82d8 == 1) {
        value_3 = (uint32 (*)(char *, int64, uint64, int64))windows_crypto_long_3d82d0;
    } else {
        text_1 = aProcessprng;
        value_3 = (uint32 (*)(char *, int64, uint64, int64))find_builtin_windows_function(aProcessprng);
        windows_crypto_long_3d82d0 = (int64)value_3;
        windows_crypto_byte_3d82d8 = 1;
    }
    return value_3(text_1, value_1, value_2, arg_1) != 0;
}

// Returns a fixed handle for SHA256 or RNG algorithm names.
int64 open_algorithm_provider(uint64 *pointer_1, int64 arg_1, int64 arg_2, char arg_3) {
    int64 result, value_2, value_4;
    char value_1, value_3;
    void *pointer_2;

    result = 3221225485LL;
    if (pointer_1 && arg_1) {
        *pointer_1 = 0;
        value_1 = 83;
        value_2 = 0;
        while (*(uint16 *)(arg_1 + 2 * value_2) == value_1) {
            value_1 = aSha256[value_2 + 1];
            if (++value_2 == 6) {
                if ((arg_3 & 8) == 0 && !AT(uint16, arg_1, 12)) {
                    pointer_2 = &windows_crypto_data_3d82cc;
                LABEL_14:
                    *pointer_1 = pointer_2;
                    return 0;
                }
                break;
            }
        }
        value_3 = 82;
        value_4 = 0;
        result = 3221226021LL;
        while (*(uint16 *)(arg_1 + 2 * value_4) == value_3) {
            value_3 = aRng[value_4 + 1];
            if (++value_4 == 3) {
                if (AT(uint16, arg_1, 6))
                    return result;
                pointer_2 = &windows_crypto_data_3d82cd;
                goto LABEL_14;
            }
        }
    }
    return result;
}

// Does nothing and returns success.
int64 close_algorithm_provider(void) {
    return 0;
}

extern _UNKNOWN inside_ca8d5;

// Checks the algorithm handle and starts a new hash. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 create_hash_object(char *text_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int arg_5) {
    if (!arg_1 || text_1 != (uint8 *)((int64 *)0x40LL) + 1 && text_1 != (char *)&windows_crypto_data_3d82cc || arg_5)
        continue_at(inside_ca8d5);
    return allocate_sha256_state(text_1, (uint64 *)arg_1);
}

// Allocates a hash state with the SHA-256 start values.
int64 allocate_sha256_state(int64 arg_1, uint64 *pointer_1) {
    uint64 *malloc_2;
    uint128 buffer_1[7];

    malloc_2 = (uint64 *)malloc(104);
    if (!malloc_2)
        return 3221225495LL;
    buffer_1[1] = windows_crypto_block_1867d0;
    buffer_1[0] = windows_crypto_block_1867c0;
    ((int64 (*)())memset)(&buffer_1[2], 0, 64);
    copy_memory(malloc_2, buffer_1, 0x60u);
    malloc_2[12] = 0;
    *pointer_1 = malloc_2;
    return 0;
}

// BCryptHashData: rejects a null hash handle, else feeds the data.
int64 hash_data(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1)
        return hash_data_checked(arg_1, value_2, value_1);
    else
        return 3221225480LL;
}

// Feeds data into the hash and returns success.
int64 hash_data_checked(int64 arg_1, int64 arg_2, uint32 arg_3) {
    sha256_update(arg_1, arg_2, arg_3);
    return 0;
}

// Processes input bytes in 64-byte SHA-256 blocks.
void sha256_update(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_2, value_3, value_13;
    Vec128 si128, vector_1, vector_2;
    int64 i, value_4, j, k, value_11, value_12;
    uint32 value_5, value_6;
    int value_7, value_9, value_10;
    int32 value_8;
    uint32 buffer_1[66];
    uint64 buffer_2[11];

    if (arg_3) {
        value_1 = arg_3;
        value_11 = arg_1 + 32;
        value_2 = AT(uint64, arg_1, 96);
        do {
            value_3 = 64 - (value_2 & 0x3F);
            if (value_3 >= value_1)
                value_3 = value_1;
            memcpy_import();
            si128 = mm_load_si128((const Vec128 *)&windows_crypto_block_16bf00);
            value_2 = value_3 + AT(uint64, arg_1, 96);
            AT(uint64, arg_1, 96) = value_2;
            if ((value_2 & 0x3F) == 0) {
                for (i = 0; i != 16; i += 4)
                    *(Vec128 *)&buffer_1[i] = mm_shuffle_epi8(mm_loadu_si128((const Vec128 *)(arg_1 + 4 * i + 32)), si128);
                value_13 = value_1;
                value_12 = arg_2;
                value_4 = 16;
                value_5 = buffer_1[0];
                do {
                    value_6 = *((uint32 *)&buffer_2[-43] + value_4 - 1);
                    buffer_1[value_4] =
                        *((uint32 *)&buffer_2[-39] + value_4 - 1) + value_5 +
                        (__ROL4__(value_6, 25) ^ __ROL4__(value_6, 14) ^ (value_6 >> 3)) +
                        (__ROL4__(*((uint32 *)&buffer_2[-37] + value_4), 15) ^ __ROL4__(*((uint32 *)&buffer_2[-37] + value_4), 13) ^
                         (*((uint32 *)&buffer_2[-37] + value_4) >> 10));
                    ++value_4;
                    value_5 = value_6;
                } while (value_4 != 64);
                vector_1 = mm_loadu_si128((const Vec128 *)(arg_1 + 16));
                *(uint128 *)buffer_2 = *(uint128 *)arg_1;
                *(Vec128 *)&buffer_2[2] = vector_1;
                value_7 = buffer_2[0];
                value_8 = vector_1.m128i_i32[0];
                for (j = 0; j != 64; ++j) {
                    value_9 = buffer_1[j] + *(uint32 *)((char *)&windows_crypto_data_1bc060 + j * 4) + (value_8 & HIGH32(buffer_2[2])) +
                              (buffer_2[3] & ~value_8) + HIGH32(buffer_2[3]) +
                              (__ROL4__(value_8, 26) ^ __ROL4__(value_8, 21) ^ __ROL4__(value_8, 7));
                    value_10 = (__ROL4__(value_7, 30) ^ __ROL4__(value_7, 19) ^ __ROL4__(value_7, 10)) +
                               (value_7 & (HIGH32(buffer_2[0]) ^ LOW32(buffer_2[1])) ^ HIGH32(buffer_2[0]) & buffer_2[1]);
                    vector_2 = mm_load_si128((const Vec128 *)buffer_2);
                    HIGH32(buffer_2[3]) = buffer_2[3];
                    *(uint64 *)((char *)&buffer_2[2] + 4) = buffer_2[2];
                    *(Vec128 *)((char *)buffer_2 + 4) = vector_2;
                    value_8 = value_9 + vector_2.m128i_i32[3];
                    LOW32(buffer_2[2]) = value_9 + vector_2.m128i_i32[3];
                    LOW32(buffer_2[0]) = value_9 + value_10;
                    value_7 = value_9 + value_10;
                }
                for (k = 0; k != 4; k += 2)
                    *(Vec128 *)(arg_1 + 2 * k) = mm_add_epi32(mm_loadu_si128((const Vec128 *)(arg_1 + 2 * k)), *(Vec128 *)&buffer_2[k]);
                arg_2 = value_12;
                value_1 = value_13;
            }
            arg_2 += value_3;
            value_1 -= value_3;
        } while (value_1);
    }
}

extern _UNKNOWN inside_cab16;

// BCryptFinishHash: checks the handle and the 32-byte output size. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 finish_hash(int64 arg_1, int64 arg_2, int arg_3) {
    if (!arg_1)
        return 3221225480LL;
    if (arg_3 != 32)
        continue_at(inside_cab16);
    return finish_hash_checked(arg_1, arg_2);
}

// Writes the digest and returns success.
int64 finish_hash_checked(int64 arg_1, int64 arg_2) {
    sha256_final(arg_1, arg_2);
    return 0;
}

// Pads the message and writes the SHA-256 digest.
int64 sha256_final(int64 arg_1, int64 arg_2) {
    int64 result;
    uint64 value_1;
    char value_2;
    uint8 buffer_1[25];

    value_1 = swap_bytes64(8LL * AT(uint64, arg_1, 96));
    value_2 = 0x80;
    buffer_1[0] = 0;
    sha256_update(arg_1, &value_2, 1u);
    while ((AT(uint32, arg_1, 96) & 0x3F) != 0x38)
        sha256_update(arg_1, buffer_1, 1u);
    sha256_update(arg_1, &value_1, 8u);
    for (result = 0; result != 8; ++result)
        *(uint32 *)(arg_2 + 4 * result) = swap_bytes32(*(uint32 *)(arg_1 + 4 * result));
    return result;
}

// Returns success for destroying a hash.
int64 destroy_hash_object(void) {
    free();
    return 0;
}

extern _UNKNOWN inside_cac3c;

// BCryptHash: checks the algorithm and forwards to the one-step hash. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 compute_hash_one_shot(char *text_1, int64 arg_1, int arg_2, int arg_3, int arg_4, int arg_5) {
    LOW8(arg_1) = text_1 != (char *)&windows_crypto_data_3d82cc;
    LOW8(text_1) = text_1 != (uint8 *)((int64 *)0x40LL) + 1;
    if (((uint8)text_1 & (uint8)arg_1) != 0 || arg_2)
        continue_at(inside_cac3c);
    return sha256_hash_buffer(text_1, arg_1, *(int64 *)&arg_2, *(int64 *)&arg_3, *(int64 *)&arg_4, *(int64 *)&arg_5);
}

// Hashes a whole buffer with SHA-256 in one step.
int64 sha256_hash_buffer(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result, value_1;
    int a5a;
    uint128 buffer_1[6];

    if (a5a == 32) {
        buffer_1[1] = windows_crypto_block_1867d0;
        buffer_1[0] = windows_crypto_block_1867c0;
        value_1 = 0;
        sha256_update(buffer_1, arg_4, (uint32)arg_5);
        sha256_final(buffer_1, arg_6);
        return 0;
    }
    return result;
}

// Returns digest length, object length or block length.
int64 get_algorithm_property(int64 arg_1, uint16 *pointer_1, int *pointer_2, uint32 arg_2, uint32 *pointer_3) {
    char value_1, value_3, value_5;
    int64 value_2, value_4, value_6, result;
    int value_7;

    value_1 = 72;
    value_2 = 0;
    while (pointer_1[value_2] == value_1) {
        value_1 = aHashdigestleng[value_2 + 1];
        if (++value_2 == 16) {
            if (!pointer_1[16]) {
                value_7 = 32;
            LABEL_16:
                if (!arg_1)
                    return 3221225659LL;
                if (pointer_3)
                    *pointer_3 = 4;
                result = 0;
                if (pointer_2) {
                    result = 3221225507LL;
                    if (arg_2 >= 4) {
                        *pointer_2 = value_7;
                        return 0;
                    }
                }
                return result;
            }
            break;
        }
    }
    value_3 = 79;
    value_4 = 0;
    while (pointer_1[value_4] == value_3) {
        value_3 = aObjectlength[value_4 + 1];
        if (++value_4 == 12) {
            if (!pointer_1[12]) {
                value_7 = 104;
                goto LABEL_16;
            }
            break;
        }
    }
    value_5 = 72;
    value_6 = 0;
    result = 3221225659LL;
    while (pointer_1[value_6] == value_5) {
        value_5 = aHashblocklengt[value_6 + 1];
        if (++value_6 == 15) {
            if (pointer_1[15])
                return result;
            value_7 = 64;
            goto LABEL_16;
        }
    }
    return result;
}

// BCryptGenRandom through ProcessPrng.
int64 generate_random_bytes(char *text_1, int64 arg_1, uint32 arg_2) {
    bool value_2;
    int64 result;
    uint32 (*value_1)(char *, int64, uint64, int64);

    if (windows_crypto_byte_3d82d8 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint64, int64))windows_crypto_long_3d82d0;
    } else {
        text_1 = aProcessprng;
        value_1 = (uint32 (*)(char *, int64, uint64, int64))find_builtin_windows_function(aProcessprng);
        windows_crypto_long_3d82d0 = (int64)value_1;
        windows_crypto_byte_3d82d8 = 1;
    }
    value_2 = value_1(text_1, arg_1, arg_2, arg_1) == 0;
    result = 3221225659LL;
    if (!value_2)
        return 0;
    return result;
}

// Probably: returns the table of exported functions that includes the random generator.
char ***get_random_export_table(void) {
    return &windows_crypto_pointer_1f3f20;
}

// Fills a buffer from a splitmix generator seeded by time counter and address.
int64 fill_pseudo_random_bytes(int64 arg_1, int64 arg_2) {
    uint64 value_1, game_tick_time, value_2;
    int64 i;

    value_1 = windows_crypto_long_3d9d30;
    if (!windows_crypto_long_3d9d30) {
        game_tick_time = (uint64)(uint32)get_game_tick_time() << 32;
        value_2 = __rdtsc();
        value_1 = ((uint32)value_2 | ((uint64)HIGH32(value_2) << 32)) ^ arg_1 ^ game_tick_time;
        windows_crypto_long_3d9d30 = value_1;
    }
    if (arg_2) {
        for (i = 0; i != arg_2; ++i) {
            value_1 -= 0x61C8864680B583EBLL;
            AT(uint8, arg_1, i) = (0x94D049BB133111EBLL * ((0xBF58476D1CE4E5B9LL * (value_1 ^ (value_1 >> 30))) ^
                                                           ((0xBF58476D1CE4E5B9LL * (value_1 ^ (value_1 >> 30))) >> 27))) >>
                                  56;
        }
        windows_crypto_long_3d9d30 = value_1;
    }
    return 1;
}

// Probably: stub that returns -1.
int64 return_minus_one_stub_cfb87(void) {
    return -1;
}

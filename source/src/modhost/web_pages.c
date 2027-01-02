// ============================================================================
//  Web Pages
//  Pages in HTML that mods show.
//
//  In this file:
//    Web Pages                                    30
// ============================================================================

#include "functions.h"

// ============================================================================
//  Web Pages
// ============================================================================

// Stores the 112-byte table of functions for web pages and resets their state.
int64 set_web_page_interfaces(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3;

    web_pages_block_221a70 = pointer_1[6];
    web_pages_block_221a60 = pointer_1[5];
    web_pages_block_221a50 = pointer_1[4];
    wide_1 = *pointer_1;
    wide_2 = pointer_1[1];
    wide_3 = pointer_1[2];
    web_pages_block_221a40 = pointer_1[3];
    web_pages_block_221a30 = wide_3;
    web_pages_block_221a20 = wide_2;
    web_pages_block_221a10 = wide_1;
    web_pages_long_221a80 = 0;
    web_pages_long_221a88 = 0;
    web_pages_long_221a90 = 0;
    web_pages_long_221a98 = 0;
    web_pages_int_221aa0 = 0;
    web_pages_int_221aa4 = 0;
    web_pages_byte_221aa8 = 0;
    return memset();
}

// Checks that the needed function pair exists for the current mode.
bool are_web_page_hooks_available(void) {
    bool value_1, value_2;

    if ((uint8)web_pages_block_221a30) {
        value_1 = (uint64)web_pages_block_221a20 != 0;
        value_2 = *((uint64 *)&web_pages_block_221a20 + 1) == 0;
    } else {
        value_1 = (uint64)web_pages_block_221a10 != 0;
        value_2 = *((uint64 *)&web_pages_block_221a10 + 1) == 0;
    }
    return value_1 && !value_2;
}

// Stores the handlers and either allocates shared memory or replaces two functions.
char install_web_page_hooks(int64 arg_1, int64 (*pointer_1)(uint64, uint64, uint64, uint64, uint64, uint64)) {
    char result;
    int64 value_2;
    volatile int64 *value_1;

    if ((uint8)web_pages_block_221a30) {
        result = 0;
        if (web_pages_block_221a20 && *(&web_pages_block_221a20 + 1)) {
            web_pages_long_221a80 = arg_1;
            web_pages_long_221a88 = pointer_1;
            if (!web_pages_long_221a90) {
                value_1 = (volatile int64 *)((long (*)())web_pages_block_221a20)(aMemory, 1);
                if ((uint64)(value_1 - 0x2000) >> 16 > 0x7FFFFFFE)
                    return 0;
                memcpy_import();
                if ((uint64)(value_2 - 0x10000) >= 0x7FFFFFFF0000LL)
                    return 0;
                memcpy_import();
                memcpy_import();
                memcpy_import();
                web_pages_long_221a90 = value_2;
                atomic_exchange(value_1, aIibfffb);
            }
            if ((uint8)add_hook_listener(0xD8086C86FDC8EFCLL, check_web_frame_object))
                return add_hook_listener(0xB7137C67175DC96LL, inside_1cee0);
            return 0;
        }
    } else {
        result = 0;
        if ((uint64)web_pages_block_221a10 && *((uint64 *)&web_pages_block_221a10 + 1)) {
            if ((uint32)install_hook(web_pages_block_221a10, arg_1) == 2)
                return (uint32)install_hook(*((int64 *)&web_pages_block_221a10 + 1), pointer_1) == 2;
            return 0;
        }
    }
    return result;
}

// Returns the replacement routine or the original function by mode.
void *get_web_check_routine() {
    if ((uint8)web_pages_block_221a30)
        return inside_1c220;
    else
        return (int64 (*)())get_hook_original(web_pages_block_221a10);
}

// Encodes data as hex in a memory: message and passes it to the page.
void send_web_memory_message(int64 arg_1, int64 arg_2, uint32 arg_3) {
    uint32 value_1;
    int64 value_2, value_3, value_9, value_14, savedregs;
    uint64 value_4, value_5, value_7, value_8, value_10, value_11, value_13, strlen_2;
    bool value_6, value_12;
    Vec128 vector_1, vector_2;
    char *text_1;
    uint8 *pointer_1;
    const Vec128 *pointer_2;
    uint8 buffer_1[12];

    if (!AT(uint8, arg_1, 272)) {
        AT(uint8, arg_1, 272) = 1;
        if (*(uint64 *)arg_1 != arg_2) {
            value_1 = arg_3;
            value_2 = 16 * (atomic_fetch_add(&web_pages_int_221f20, 1u) & 3u);
            text_1 = &aIiibib[value_2];
            if (*(uint32 *)&aIiibib[value_2 + 8] < arg_3) {
                value_14 = arg_2;
                value_3 = (*((int64(**)(uint64)) & web_pages_block_221a20 + 1))(arg_3);
                if (!value_3)
                    return;
                *(uint64 *)text_1 = value_3;
                *(uint32 *)&aIiibib[value_2 + 8] = value_1;
            }
            memcpy_import();
            value_4 = *(uint64 *)text_1;
            memcpy_import();
            AT(uint8, arg_1, 24) = a0123456789abcd[(value_4 >> 44) & 0xF];
            AT(uint8, arg_1, 25) = a0123456789abcd[(value_4 >> 40) & 0xF];
            AT(uint8, arg_1, 26) = a0123456789abcd[(value_4 >> 36) & 0xF];
            AT(uint8, arg_1, 27) = a0123456789abcd[BYTE4(value_4) & 0xF];
            AT(uint8, arg_1, 28) = a0123456789abcd[(uint32)value_4 >> 28];
            AT(uint8, arg_1, 29) = a0123456789abcd[BYTE3(value_4) & 0xF];
            AT(uint8, arg_1, 30) = a0123456789abcd[((uint32)value_4 >> 20) & 0xF];
            AT(uint8, arg_1, 31) = a0123456789abcd[WORD1(value_4) & 0xF];
            AT(uint8, arg_1, 32) = a0123456789abcd[(uint16)value_4 >> 12];
            AT(uint8, arg_1, 33) = a0123456789abcd[((uint32)value_4 >> 8) & 0xF];
            AT(uint8, arg_1, 34) = a0123456789abcd[(uint8)value_4 >> 4];
            AT(uint8, arg_1, 35) = a0123456789abcd[value_4 & 0xF];
            AT(uint8, arg_1, 36) = 44;
            value_5 = 0;
            do {
                buffer_1[value_5++] = (value_1 % 0xA) | 0x30;
                value_6 = value_1 <= 9;
                value_1 /= 0xAu;
            } while (!value_6);
            pointer_1 = (uint8 *)(arg_1 + 37);
            value_7 = (int)value_5;
            if (value_5 < 0x20)
                goto LABEL_12;
            value_8 = value_5 & 0xFFFFFFFFFFFFFFE0LL;
            value_7 = (int)value_5 - (value_5 & 0xFFFFFFFFFFFFFFE0LL);
            pointer_1 += value_5 & 0xFFFFFFFFFFFFFFE0LL;
            pointer_2 = (const Vec128 *)((char *)&savedregs + (int)value_5 - 76);
            value_9 = 0;
            do {
                vector_1 = mm_loadu_si128(pointer_2 - 1);
                vector_2 = mm_loadu_si128(pointer_2);
                *(Vec128 *)(arg_1 + value_9 + 37) = mm_packus_epi16(
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_2, (Vec128)0LL), 78), 27), 27),
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_2, (Vec128)0LL), 78), 27), 27));
                *(Vec128 *)(arg_1 + value_9 + 53) = mm_packus_epi16(
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpackhi_epi8(vector_1, (Vec128)0LL), 78), 27), 27),
                    mm_shufflehi_epi16(mm_shufflelo_epi16(mm_shuffle_epi32(mm_unpacklo_epi8(vector_1, (Vec128)0LL), 78), 27), 27));
                value_9 += 32;
                pointer_2 -= 2;
            } while (value_8 != value_9);
            if (value_5 != value_8) {
            LABEL_12:
                value_10 = value_7 - 1;
                value_11 = value_10;
                do {
                    *pointer_1++ = buffer_1[value_10];
                    --value_11;
                    value_12 = (uint32)value_10 == 0;
                    value_10 = value_11;
                } while (!value_12);
            }
            value_13 = arg_1 + 16 - (uint64)pointer_1 + 255;
            strlen_2 = strlen();
            if (strlen_2 < value_13)
                value_13 = strlen_2;
            memcpy_import();
            pointer_1[value_13] = 0;
            AT(uint8, arg_1, 273) = 1;
        }
    }
}

// Returns the always-yes routine or the original function by mode.
void *get_web_permission_routine() {
    if ((uint8)web_pages_block_221a30)
        return allow_web_request;
    else
        return (int64 (*)(uint8 *))get_hook_original(*((int64 *)&web_pages_block_221a10 + 1));
}

// Sets the answer to true and returns success.
int64 allow_web_request(uint8 *pointer_1) {
    *pointer_1 = 1;
    return 1;
}

// Sets a flag that a message arrived.
void mark_web_message_received(void) {
    web_pages_byte_221cb0 = 1;
}

// Walks the game's list of web views and visits each frame with scripts.
void walk_web_view_frames(void) {
    int64 value_1, value_2, value_3, i, value_11, j, value_16, value_19, value_21, value_22, value_23, value_25, value_27, k;
    int64 value_28, value_29, value_31, value_36, value_38;
    uint64 value_4, value_17, value_24, value_26, value_30, value_37;
    uint32 value_5, value_6, value_12, value_13, value_15, value_20, value_33, value_34, value_35;
    int value_7, value_8, value_9, value_10, value_32;
    bool value_14, value_18;
    int128 wide_1, wide_2, wide_3;
    uint64 *pointer_1;
    char *text_1;
    uint8 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;
    uint64 buffer_1[159];
    uint64 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;
    uint64 *pointer_8;
    uint8 buffer_2[8];

    if ((uint8)web_pages_block_221a30) {
        if (*((uint64 *)&web_pages_block_221a60 + 1)) {
            if (web_pages_long_221a88) {
                value_1 = *((uint64 *)&web_pages_block_221a60 + 1);
                memcpy_import();
                if ((uint64)(pointer_4 - 0x2000) >> 16 <= 0x7FFFFFFE) {
                    pointer_6 = pointer_4 + 2;
                    ((long (*)())web_pages_block_221a70)(pointer_4 + 2, value_1);
                    pointer_5 = pointer_4 + 6;
                    memcpy_import();
                    value_30 = (uint64)(pointer_4 + 7);
                    value_2 = (int64)(pointer_4 + 7);
                    memcpy_import();
                    value_38 = (uint32)pointer_4;
                    LOW32(value_3) = 0;
                    if ((uint32)((uint32)pointer_4 - 1) <= 0xFFFF) {
                        pointer_8 = pointer_4;
                        if ((uint64)(pointer_4 - 0x2000) < 0x7FFFFFFF0000LL) {
                            LOW32(value_3) = 0;
                            value_4 = 0;
                            do {
                                value_37 = value_4;
                                pointer_7 = &pointer_8[66 * value_4 + 2];
                                pointer_1 = &pointer_8[66 * value_4];
                                for (i = 0; i != 16; ++i) {
                                    value_2 = (int64)pointer_1 + i;
                                    memcpy_import();
                                    if ((wide_2 & 0x80u) == 0LL) {
                                        memcpy_import();
                                        value_2 = value_33;
                                        if (value_33 - 65537 >= 0xFFFF0000) {
                                            value_5 = value_34;
                                            if (value_34 <= value_33) {
                                                value_6 = value_35;
                                                if (value_35 < value_33 && (!value_34 || (uint64)(value_36 - 0x10000) < 0x7FFFFFFF0000LL)) {
                                                    value_7 = value_32;
                                                    value_8 = web_pages_int_221aa4;
                                                    if (web_pages_int_221aa4 > 0) {
                                                        value_9 = web_pages_int_221aa0 + 1;
                                                        value_10 = 0;
                                                        do {
                                                            value_11 = 16LL * ((value_9 + value_10) % web_pages_int_221aa4);
                                                            if (*(uint32 *)&aIiivffi[value_11] == value_32) {
                                                                text_1 = &aIiivffi[value_11];
                                                                web_pages_int_221aa0 = (value_9 + value_10) % web_pages_int_221aa4;
                                                                goto LABEL_24;
                                                            }
                                                            ++value_10;
                                                        } while (web_pages_int_221aa4 != value_10);
                                                        if (web_pages_int_221aa4 == 1024)
                                                            continue;
                                                    }
                                                    text_1 = &aIiivffi[16 * web_pages_int_221aa4];
                                                    *(uint32 *)text_1 = value_32;
                                                    AT(uint64, text_1, 4) = 0;
                                                    *((uint32 *)text_1 + 3) = 0;
                                                    web_pages_int_221aa4 = value_8 + 1;
                                                LABEL_24:
                                                    value_12 = (value_5 + value_6) % (uint32)value_2;
                                                    if (*((uint32 *)text_1 + 1) == (uint32)value_2) {
                                                        value_13 = (value_12 + (uint32)value_2 - *((uint32 *)text_1 + 2)) % (uint32)value_2;
                                                    } else {
                                                        value_13 = value_5 - *((uint32 *)text_1 + 3);
                                                        if (value_5 < *((uint32 *)text_1 + 3))
                                                            value_13 = 0;
                                                    }
                                                    *(uint32 *)text_1 = value_7;
                                                    *((uint32 *)text_1 + 1) = value_2;
                                                    *((uint32 *)text_1 + 2) = value_12;
                                                    *((uint32 *)text_1 + 3) = value_5;
                                                    if (web_pages_byte_221aa8 == 1) {
                                                        value_14 = value_5 < value_13;
                                                        value_15 = value_5 - value_13;
                                                        if (value_14)
                                                            value_15 = 0;
                                                        value_3 = (int)value_3;
                                                        pointer_2 = &buffer_2[40 * (int)value_3 - 1488];
                                                        do {
                                                            if (value_15 >= value_34)
                                                                break;
                                                            if (value_3 > 31)
                                                                break;
                                                            value_2 = value_36 + 24LL * ((value_15 + value_35) % value_33);
                                                            LOW32(wide_2) = value_32;
                                                            *((uint64 *)&wide_2 + 1) = value_2;
                                                            memcpy_import();
                                                            ++value_3;
                                                            wide_1 = wide_2;
                                                            *((uint128 *)pointer_2 + 1) = wide_3;
                                                            *(uint128 *)pointer_2 = wide_1;
                                                            ++value_15;
                                                            pointer_2 += 40;
                                                        } while (web_pages_byte_221aa8);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                value_4 = value_37 + 1;
                            } while (value_37 + 1 != value_38);
                        }
                    }
                    ((long (*)())(*(&web_pages_block_221a70 + 1)))(pointer_6, value_2);
                    atomic_increment(&web_pages_int_221cb4);
                    web_pages_byte_221aa8 = 1;
                    if ((int)value_3 > 0) {
                        value_29 = (uint32)value_3;
                        for (j = 0; j != value_29; ++j) {
                            value_16 = 5 * j;
                            if (LOW32(buffer_1[5 * j])) {
                                pointer_3 = &buffer_2[40 * j - 1488];
                                pointer_8 = &buffer_1[5 * j];
                                value_17 = (uint32)*pointer_3;
                                value_18 = 0;
                                if ((uint32)value_17 && web_pages_long_221a88) {
                                    LOW8(wide_2) = 0;
                                    web_pages_byte_221cb0 = 0;
                                    ((long (*)())web_pages_long_221a88)(&wide_2, value_17, pointer_8);
                                    value_18 = (uint8)wide_2 == 0;
                                }
                                value_31 = j;
                                if ((web_pages_byte_221cb0 & 1) == 0) {
                                    value_19 = (uint32)*pointer_3;
                                    memcpy_import();
                                    value_20 = 16777619 *
                                               ((16777619 *
                                                 ((16777619 * ((16777619 * ((16777619 * (wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                            ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) ^
                                                               DWORD2(wide_2) ^
                                                               ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                             ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) >>
                                                                15))) ^
                                                  HIGH32(wide_2) ^
                                                  ((16777619 * ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                             ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) ^
                                                                DWORD2(wide_2) ^
                                                                ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                              ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) >>
                                                                 15))) >>
                                                   15))) ^
                                                wide_3 ^
                                                ((16777619 *
                                                  ((16777619 * ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                             ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) ^
                                                                DWORD2(wide_2) ^
                                                                ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                              ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) >>
                                                                 15))) ^
                                                   HIGH32(wide_2) ^
                                                   ((16777619 * ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                              ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) ^
                                                                 DWORD2(wide_2) ^
                                                                 ((16777619 * ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) ^ DWORD1(wide_2) ^
                                                                               ((16777619 * ((uint32)wide_2 ^ 0x811C9DC5)) >> 15))) >>
                                                                  15))) >>
                                                    15))) >>
                                                 15));
                                    value_21 = (value_19 << 32) | value_20 ^ (value_20 >> 15);
                                    j = value_31;
                                    LOW8(value_20) = web_pages_int_221f24++;
                                    value_22 = 16 * (value_20 & 0x1F);
                                    value_17 = (uint64)aVviiiii;
                                    *(uint32 *)&aVviiiii[value_22 + 8] = web_pages_int_221cb4 + 3;
                                    aVviiiii[value_22 + 12] = value_18;
                                    *(uint64 *)&aVviiiii[value_22] = value_21 | 1;
                                }
                                if (value_18) {
                                    ((long (*)())web_pages_block_221a70)(pointer_6, value_17);
                                    memcpy_import();
                                    value_23 = (uint32)wide_2;
                                    value_24 = value_30;
                                    memcpy_import();
                                    value_28 = value_23;
                                    if ((uint32)(value_23 - 1) <= 0xFFFF) {
                                        value_25 = wide_2;
                                        if ((uint64)(wide_2 - 0x10000) < 0x7FFFFFFF0000LL) {
                                            pointer_7 = (uint64 *)&buffer_2[8 * value_16 - 1480];
                                            value_26 = wide_2 + 16;
                                            value_27 = 0;
                                            do {
                                                value_38 = value_27;
                                                value_37 = value_26;
                                                for (k = 0; k != 16; ++k) {
                                                    value_24 = k + value_25;
                                                    memcpy_import();
                                                    if ((wide_2 & 0x80u) == 0LL) {
                                                        value_24 = value_26;
                                                        memcpy_import();
                                                        if ((uint32)wide_2 == *pointer_3 &&
                                                            (uint64)(*((uint64 *)&wide_3 + 1) - 0x10000LL) < 0x7FFFFFFF0000LL) {
                                                            value_24 = *pointer_7;
                                                            if (*pointer_7 >= *((uint64 *)&wide_3 + 1) &&
                                                                value_24 < *((uint64 *)&wide_3 + 1) + 24 * (uint64)DWORD2(wide_2)) {
                                                                memcpy_import();
                                                                value_24 = (uint64)pointer_8;
                                                                if (!(uint32)memcmp()) {
                                                                    value_24 = 0;
                                                                    memset();
                                                                }
                                                            }
                                                        }
                                                    }
                                                    value_26 += 32LL;
                                                }
                                                value_27 = value_38 + 1;
                                                value_26 = value_37 + 528;
                                                value_25 += 528;
                                            } while (value_38 + 1 != value_28);
                                        }
                                    }
                                    ((long (*)())(*(&web_pages_block_221a70 + 1)))(pointer_6, value_24);
                                    j = value_31;
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

// Hooked call that answers memory requests of the game's pages before the original.
int64 hook_web_memory_call(int64 arg_1, uint32 arg_2) {
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char buffer_1[41];
    void *retaddr;

    if ((void *)web_pages_block_221a40 == retaddr) {
        memcpy_import();
        memcpy_import();
        pointer_1 = (uint32 *)*((uint64 *)&web_pages_block_221a50 + 1);
        if (pointer_4 == *((uint32 **)&web_pages_block_221a40 + 1) || pointer_4 == *((uint32 **)&web_pages_block_221a50 + 1)) {
            memcpy_import();
            if ((uint64)(pointer_4 - 0x4000) >> 16 <= 0x7FFFFFFE) {
                memcpy_import();
                if ((uint64)(pointer_4 - 0x4000) < 0x7FFFFFFF0000LL) {
                    if (pointer_4 == pointer_1) {
                        pointer_2 = (uint32 *)((char *)pointer_4 - (uint32)web_pages_block_221a60);
                    } else {
                        memcpy_import();
                        pointer_2 = pointer_4;
                    }
                    if ((uint64)(pointer_2 - 0x4000) < 0x7FFFFFFF0000LL) {
                        memcpy_import();
                        if (pointer_4 == pointer_1) {
                            pointer_3 = pointer_2;
                            memcpy_import();
                            if (!inject_web_bridge_script((uint32)pointer_4, &pointer_4))
                                return (*((int64(**)(int64, uint64)) & web_pages_block_221a30 + 1))(arg_1, arg_2);
                            goto LABEL_16;
                        }
                        if ((uint32)pointer_4) {
                            if (web_pages_long_221a88) {
                                buffer_1[0] = 0;
                                web_pages_byte_221cb0 = 0;
                                pointer_3 = pointer_2;
                                ((long (*)())web_pages_long_221a88)(buffer_1, (uint32)pointer_4, pointer_2);
                                if (!buffer_1[0])
                                LABEL_16:
                                    *pointer_3 = 0;
                            }
                        }
                    }
                }
            }
        }
    }
    return (*((int64(**)(int64, uint64)) & web_pages_block_221a30 + 1))(arg_1, arg_2);
}

extern _UNKNOWN inside_1ced0;

// Validates a frame object before attaching to it. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 check_web_frame_object(int64 arg_1) {
    int64 value_1;

    if (AT(uint32, arg_1, 16) < 2u || !**(uint8 **)(arg_1 + 8) ||
        (value_1 = *(uint64 *)(*(uint64 *)arg_1 + 8LL), (uint64)(value_1 - 0x10000) >> 16 > 0x7FFFFFFE))
        continue_at(inside_1ced0);
    return attach_web_frame_once(arg_1, value_1);
}

// Hashes the frame's name and injects the bridge when it is a new one. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 attach_web_frame_once(int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, result;
    uint32 value_2;
    int value_4, value_5, value_6, value_7, value_8;
    int64 *pointer_1;
    uint8 buffer_1[20];

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    value_1 = *pointer_1;
    memcpy_import();
    memcpy_import();
    value_2 = (16777619 *
               ((16777619 *
                 ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                  ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                value_7 ^
                ((16777619 *
                  ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                 15))) ^
              value_8 ^
              ((16777619 *
                ((16777619 *
                  ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                 value_7 ^
                 ((16777619 *
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                    ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                  15))) >>
               15);
    value_3 = (value_1 << 32) | (16777619 * value_2) ^ ((16777619 * value_2) >> 15) | 1;
    if (web_pages_long_221a98 == value_3 || (LOW8(result) = inject_web_bridge_script(value_1, buffer_1), (uint8)result)) {
        web_pages_long_221a98 = value_3;
        return memset();
    }
    return result;
}

// Clears the stored frame hash when it belongs to the frame going away. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
uint64 forget_attached_web_frame(uint32 **pointer_1) {
    uint64 result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (HIGH32(result) == **pointer_1)
        return atomic_compare_exchange(&web_pages_long_221a98, 0, result);
    return result;
}

// Parses a memory:$0x request of a page and answers it, else forwards it.
int64 handle_page_memory_message(int64 arg_1, char *text_1, int arg_2) {
    int64 value_2, value_3, value_4, value_7;
    char value_5, value_8;
    uint64 value_6;
    int16 value_9;
    int value_10;
    uint32 value_11;
    void (*value_1)(int64 *, int64, uint64, void *, uint64);
    char *text_2;
    uint8 *pointer_1;
    char *text_3;
    uint8 *pointer_2;

    value_1 = (void (*)(int64 *, int64, uint64, void *, uint64))web_pages_long_221a80;
    value_9 = 0;
    if (text_1 && web_pages_long_221a80 && *text_1 == 109 && text_1[1] == 101 && text_1[2] == 109 && text_1[3] == 111 && text_1[4] == 114 &&
        text_1[5] == 121 && text_1[6] == 58 && text_1[7] == 36) {
        text_2 = text_1 + 8;
        if (text_1[8] == 48 && text_1[9] == 120)
            text_2 = text_1 + 10;
        pointer_1 = text_2 + 1;
        value_2 = 0;
        while (1) {
            value_3 = (char)*(pointer_1 - 1);
            value_4 = -48;
            if ((uint8)(value_3 - 48) >= 0xAu) {
                value_4 = -87;
                if ((uint8)(value_3 - 97) >= 6u) {
                    value_4 = -55;
                    if ((uint8)(value_3 - 65) > 5u)
                        break;
                }
            }
            value_2 = (value_3 + value_4) | (16 * value_2);
            ++pointer_1;
        }
        if ((uint8)value_3 == 44) {
            value_5 = *pointer_1;
            value_6 = 0;
            if ((uint8)(*pointer_1 - 48) <= 9u) {
                while (value_6 <= 0x3FFFFFFF) {
                    value_6 = (uint8)(value_5 - 48) + 10 * value_6;
                    value_5 = *++pointer_1;
                    if ((uint8)(value_5 - 48) >= 0xAu)
                        goto LABEL_23;
                }
                goto LABEL_24;
            }
        LABEL_23:
            if ((uint8)(value_5 - 97) < 6u) {
            LABEL_24:
                pointer_2 = pointer_1;
                goto LABEL_31;
            }
            pointer_2 = pointer_1;
            if (value_5 == 44 && (uint64)(value_2 - 0x10000) >> 16 <= 0x7FFFFFFE && value_6 >= 5 && value_6 <= 0x3FFFFFFF) {
                value_11 = arg_2;
                memcpy_import();
                *(uint64 *)&arg_2 = value_11;
                if (value_10 == 809910866) {
                    value_7 = value_2;
                    value_1(&value_7, value_2, (uint32)value_6, &data_15b0c2, 0);
                    *(uint64 *)&arg_2 = value_11;
                }
            }
        }
    }
LABEL_31:
    text_3 = &value_8;
    if (!HIGH8(value_9))
        text_3 = text_1;
    return ((long (*)())web_pages_long_221a90)(arg_1, text_3, *(uint64 *)&arg_2);
}

// Probably: hashes the address and runs the bridge script in the page once.
bool inject_web_bridge_script(uint32 arg_1, int64 arg_2) {
    int64 value_1, i, value_6;
    uint32 value_2;
    uint64 value_3;
    int value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12;
    bool result;

    memcpy_import();
    value_2 = 16777619 *
              ((16777619 *
                ((16777619 *
                  ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) ^ value_10 ^
                   ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                 value_11 ^
                 ((16777619 *
                   ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) ^ value_10 ^
                    ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                  15))) ^
               value_12 ^
               ((16777619 *
                 ((16777619 *
                   ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) ^ value_10 ^
                    ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                  value_11 ^
                  ((16777619 *
                    ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) ^ value_10 ^
                     ((16777619 * ((16777619 * (value_8 ^ 0x811C9DC5)) ^ value_9 ^ ((16777619 * (value_8 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                   15))) >>
                15));
    value_3 = ((uint64)arg_1 << 32) | value_2 ^ (value_2 >> 15) | 1;
    for (i = 0; i != 512; i += 32) {
        value_4 = *(uint32 *)&aVviiiii[i + 8];
        value_5 = web_pages_int_221cb4;
        if (*(uint64 *)&aVviiiii[i] != value_3 ||
            (value_1 = (uint8)aVviiiii[i + 12], value_3 != atomic_compare_exchange((volatile int64 *)&aVviiiii[i], 0, value_3)) ||
            value_4 - value_5 < 0) {
            value_6 = *(uint32 *)&aVviiiii[i + 24];
            value_7 = web_pages_int_221cb4;
            if (*(uint64 *)&aVviiiii[i + 16] != value_3)
                continue;
            value_1 = (uint8)aVviiiii[i + 28];
            if (value_3 != atomic_compare_exchange((volatile int64 *)&aVviiiii[i + 16], 0, value_3))
                continue;
            value_6 = (uint32)(value_6 - value_7);
            if ((int)value_6 < 0)
                continue;
        }
        return (uint8)value_1 != 0;
    }
    result = 0;
    if (arg_1) {
        if (web_pages_long_221a88) {
            LOW8(value_8) = 0;
            web_pages_byte_221cb0 = 0;
            ((long (*)())web_pages_long_221a88)(&value_8, arg_1, arg_2, web_pages_long_221a88, value_1, value_6);
            return (uint8)value_8 == 0;
        }
    }
    return result;
}

// Probably: hands the next part of a string to a consumer callback and advances.
int64 read_text_stream_chunk(uint8 **pointer_1, int64 arg_1, int arg_2) {
    uint64 value_1, value_4;
    uint32 value_2;
    int64 value_3, value_5;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;

    pointer_2 = *pointer_1;
    value_1 = arg_2;
    pointer_3 = pointer_1[1];
    value_2 = **pointer_1;
    if ((value_2 & 1) != 0) {
        value_3 = *((uint64 *)pointer_2 + 1);
        pointer_4 = (uint8 *)*((uint64 *)pointer_2 + 2);
    } else {
        value_3 = value_2 >> 1;
        pointer_4 = pointer_2 + 1;
    }
    value_4 = value_3 - (uint64)pointer_3;
    value_5 = arg_1;
    if (value_4 >= value_1)
        value_4 = value_1;
    pointer_5 = &pointer_4[(uint64)pointer_3];
    memcpy_import();
    pointer_1[1] += value_4;
    pointer_6 = pointer_1[2];
    if (pointer_6)
        ((void (*)(int64, uint8 *))pointer_6)(value_5, pointer_5);
    return (uint32)value_4;
}

// Combines two 2D affine matrices with vector math.
Vec128 *multiply_affine_transforms(Vec128 *pointer_1, uint64 *pointer_2, int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    Vec128 *result;

    vector_1.m128_u64[0] = pointer_2[1];
    vector_1.m128_u64[1] = vector_1.m128_u64[0];
    vector_2.m128_u64[0] = *pointer_2;
    vector_2.m128_u64[1] = *pointer_2;
    vector_3.m128_i32[0] = AT(uint32, arg_1, 20);
    vector_3.m128_i32[1] = vector_3.m128_i32[0];
    vector_3.m128_i32[2] = vector_3.m128_i32[0];
    vector_3.m128_i32[3] = vector_3.m128_i32[0];
    result = pointer_1;
    vector_4.m128_i32[0] = AT(uint32, arg_1, 16);
    vector_4.m128_i32[1] = vector_4.m128_i32[0];
    vector_4.m128_i32[2] = vector_4.m128_i32[0];
    vector_4.m128_i32[3] = vector_4.m128_i32[0];
    *pointer_1 = v_fmadd213ps(v_shufps(*(Vec128 *)arg_1, (Vec128)AT(uint32, arg_1, 8), 0), vector_2,
                              v_mulps(v_shufps(AT(Vec128, arg_1, 4), (Vec128)AT(uint32, arg_1, 12), 0), vector_1));
    pointer_1[1].m128_u64[0] = v_addps((Vec128)pointer_2[2], v_fmadd231ps(v_mulps(vector_1, vector_3), vector_2, vector_4)).m128_u64[0];
    return result;
}

// Returns the square root of a matrix determinant's absolute value.
float get_transform_scale(float *pointer_1) {
    return sqrtf(AS_FLOAT(AS_UINT32((float)(*pointer_1 * pointer_1[3]) - (float)(pointer_1[2] * pointer_1[1])) & int_16c9d8));
}

// Starts a new contour of a vector path at a point.
double *path_move_to(uint64 arg_1, double amount_1) {
    int64 value_1, value_6, value_7, operator_new_2, value_9, value_11, value_12, value_14, value_18, value_19, value_20, value_23,
        value_24, value_25;
    uint64 value_2, value_3, value_4, value_5, value_8, value_10, value_13, value_16, value_17, value_21, value_22;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int value_15;
    double *pointer_1;
    double *pointer_2;
    char *text_1;
    char *text_2;
    uint32 *pointer_3;
    char *text_3;
    int64 **pointer_4;
    double *result;
    double *pointer_5;
    double *pointer_6;
    double *pointer_7;
    double *pointer_8;
    double *pointer_9;
    double *pointer_10;
    double **pointer_11;

    pointer_1 = *(double **)arg_1;
    pointer_2 = *(double **)(arg_1 + 8);
    value_2 = arg_1;
    if (*(double **)arg_1 == pointer_2) {
        pointer_2 = *(double **)arg_1;
        goto LABEL_38;
    }
    text_1 = *(char **)(arg_1 + 24);
    text_2 = *(char **)(arg_1 + 32);
    if (text_1 == text_2) {
        value_3 = (char *)pointer_2 - (char *)pointer_1;
    } else {
        value_3 = (char *)pointer_2 - (char *)pointer_1;
        if (pointer_2 - pointer_1 == *((uint32 *)text_2 - 1))
            goto LABEL_38;
    }
    value_4 = AT(uint64, arg_1, 40);
    value_5 = value_3 >> 3;
    if ((uint64)text_2 >= value_4) {
        text_3 = (char *)(text_2 - text_1);
        value_6 = (text_2 - text_1) >> 2;
        if ((uint64)(value_6 + 1) >> 62) {
            throw_vector_length_error_u32();
            BUG();
        }
        value_7 = value_4 - (uint64)text_1;
        value_1 = 0x7FFFFFFFFFFFFFFCLL;
        value_8 = value_7 >> 1;
        if (value_7 >> 1 <= (uint64)(value_6 + 1))
            value_8 = value_6 + 1;
        if ((uint64)value_7 >= 0x7FFFFFFFFFFFFFFCLL)
            value_8 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_8) {
            if (value_8 > 0x3FFFFFFFFFFFFFFFLL)
                goto LABEL_64;
            operator_new_2 = operator_new(4 * value_8);
            value_6 = (text_2 - text_1) >> 2;
            text_3 = (char *)(text_2 - text_1);
        } else {
            operator_new_2 = 0;
        }
        *(uint32 *)(operator_new_2 + 4 * value_6) = value_5;
        value_9 = operator_new_2 + 4 * value_6;
        value_10 = operator_new_2 + 4 * value_8;
        pointer_3 = (uint32 *)(value_9 + 4);
        if (text_1 == text_2)
            goto LABEL_27;
        if ((uint64)(text_3 - 4) >= 0x7C) {
            if ((uint64)(text_2 - &text_3[operator_new_2]) >= 0x80) {
                value_11 = operator_new_2 + 4 * value_6 - 32;
                value_12 = 0;
                value_13 = ((uint64)(text_3 - 4) >> 2) + 1;
                value_14 = 4 * (value_13 & 0x7FFFFFFFFFFFFFE0LL);
                value_9 -= value_14;
                value_1 = (int64)&text_2[-value_14];
                do {
                    wide_2 = *(uint128 *)&text_2[4 * value_12 - 112];
                    wide_1 = *(uint128 *)&text_2[4 * value_12 - 128];
                    wide_4 = *(uint128 *)&text_2[4 * value_12 - 80];
                    wide_3 = *(uint128 *)&text_2[4 * value_12 - 96];
                    wide_6 = *(uint128 *)&text_2[4 * value_12 - 48];
                    wide_5 = *(uint128 *)&text_2[4 * value_12 - 64];
                    wide_7 = *(uint128 *)&text_2[4 * value_12 - 16];
                    *(uint128 *)(value_11 + 4 * value_12) = *(uint128 *)&text_2[4 * value_12 - 32];
                    *(uint128 *)(value_11 + 4 * value_12 + 16) = wide_7;
                    *(uint128 *)(value_11 + 4 * value_12 - 32) = wide_5;
                    *(uint128 *)(value_11 + 4 * value_12 - 32 + 16) = wide_6;
                    *(uint128 *)(value_11 + 4 * value_12 - 64) = wide_3;
                    *(uint128 *)(value_11 + 4 * value_12 - 64 + 16) = wide_4;
                    *(uint128 *)(value_11 + 4 * value_12 - 96) = wide_1;
                    *(uint128 *)(value_11 + 4 * value_12 - 96 + 16) = wide_2;
                    value_12 -= 32;
                } while (-(int64)(value_13 & 0xFFFFFFFFFFFFFFE0LL) != value_12);
                if (value_13 == (value_13 & 0x7FFFFFFFFFFFFFE0LL)) {
                LABEL_27:
                    AT(uint64, value_2, 24) = value_9;
                    AT(uint64, value_2, 32) = pointer_3;
                    AT(uint64, value_2, 40) = value_10;
                    if (text_1)
                        operator_delete();
                    goto LABEL_29;
                }
            } else {
                value_1 = (int64)text_2;
            }
        } else {
            value_1 = (int64)text_2;
        }
        do {
            value_15 = *(uint32 *)(value_1 - 4);
            value_1 -= 4;
            *(uint32 *)(value_9 - 4) = value_15;
            value_9 -= 4;
        } while ((char *)value_1 != text_1);
        goto LABEL_27;
    }
    *(uint32 *)text_2 = value_5;
    pointer_3 = text_2 + 4;
LABEL_29:
    AT(uint64, value_2, 32) = pointer_3;
    value_16 = AT(uint64, value_2, 56);
    if (value_16 == AT(uint64, value_2, 64) << 6) {
        pointer_4 = (int64 **)(value_2 + 48);
        if ((int64)(value_16 + 1) < 0) {
            fill_graphics_path(pointer_4, (uint32 *)value_1);
            BUG();
        }
        if (value_16 >= 0x3FFFFFFFFFFFFFFFLL) {
            value_17 = 0x7FFFFFFFFFFFFFFFLL;
        } else {
            value_17 = (value_16 & 0x3FFFFFFFFFFFFFC0LL) + 64;
            if (AT(uint64, value_2, 64) << 7 > value_17)
                value_17 = AT(uint64, value_2, 64) << 7;
        }
        reserve_bit_vector(pointer_4, value_17);
        value_16 = AT(uint64, value_2, 56);
    }
    AT(uint64, value_2, 56) = value_16 + 1;
    *(uint64 *)(AT(uint64, value_2, 48) + 8 * (value_16 >> 6)) &= __ROL8__(-2, value_16);
    pointer_2 = *(double **)(value_2 + 8);
LABEL_38:
    result = *(double **)(value_2 + 16);
    if (pointer_2 < result) {
        *pointer_2 = amount_1;
        pointer_5 = pointer_2 + 1;
        goto LABEL_62;
    }
    pointer_6 = *(double **)value_2;
    pointer_11 = (double **)value_2;
    value_18 = (int64)pointer_2 - *(uint64 *)value_2;
    value_19 = value_18 >> 3;
    if ((uint64)((value_18 >> 3) + 1) >> 61) {
        throw_vector_length_error_c4e10();
        BUG();
    }
    value_20 = (char *)result - (char *)pointer_6;
    value_21 = value_20 >> 2;
    if (value_20 >> 2 <= (uint64)(value_19 + 1))
        value_21 = value_19 + 1;
    if ((uint64)value_20 >= 0x7FFFFFFFFFFFFFF8LL)
        value_21 = 0x1FFFFFFFFFFFFFFFLL;
    if (value_21) {
        if (value_21 <= 0x1FFFFFFFFFFFFFFFLL) {
            result = (double *)operator_new(8 * value_21);
            goto LABEL_49;
        }
    LABEL_64:
        throw_bad_array_new_length();
        BUG();
    }
    result = 0;
LABEL_49:
    pointer_7 = &result[value_19];
    pointer_8 = &result[value_21];
    pointer_5 = pointer_7 + 1;
    *pointer_7 = amount_1;
    if (pointer_2 == pointer_6) {
        value_2 = (uint64)pointer_11;
        goto LABEL_60;
    }
    value_2 = (uint64)pointer_11;
    value_22 = (char *)pointer_2 - (char *)pointer_6 - 8;
    if (value_22 >= 0x78) {
        if ((uint64)((char *)pointer_2 - ((char *)result + value_18)) >= 0x80) {
            result = &result[value_19 - 4];
            value_23 = 0;
            value_24 = (value_22 >> 3) + 1;
            value_25 = 8 * (value_24 & 0x3FFFFFFFFFFFFFF0LL);
            pointer_7 = (double *)((char *)pointer_7 - value_25);
            pointer_9 = &pointer_2[value_25 / 0xFFFFFFFFFFFFFFF8LL];
            do {
                wide_9 = *(uint128 *)&pointer_2[value_23 - 14];
                wide_8 = *(uint128 *)&pointer_2[value_23 - 16];
                wide_11 = *(uint128 *)&pointer_2[value_23 - 10];
                wide_10 = *(uint128 *)&pointer_2[value_23 - 12];
                wide_13 = *(uint128 *)&pointer_2[value_23 - 6];
                wide_12 = *(uint128 *)&pointer_2[value_23 - 8];
                wide_14 = *(uint128 *)&pointer_2[value_23 - 2];
                *(uint128 *)&result[value_23] = *(uint128 *)&pointer_2[value_23 - 4];
                *(uint128 *)&result[value_23 + 2] = wide_14;
                *(uint128 *)&result[value_23 - 4] = wide_12;
                *(uint128 *)&result[value_23 - 2] = wide_13;
                *(uint128 *)&result[value_23 - 8] = wide_10;
                *(uint128 *)&result[value_23 - 6] = wide_11;
                *(uint128 *)&result[value_23 - 12] = wide_8;
                *(uint128 *)&result[value_23 - 10] = wide_9;
                value_23 -= 16;
            } while (-(int64)(value_24 & 0xFFFFFFFFFFFFFFF0LL) != value_23);
            if (value_24 == (value_24 & 0x3FFFFFFFFFFFFFF0LL))
                goto LABEL_59;
        } else {
            pointer_9 = pointer_2;
        }
    } else {
        pointer_9 = pointer_2;
    }
    do {
        result = (double *)*((uint64 *)pointer_9-- - 1);
        *((uint64 *)pointer_7-- - 1) = result;
    } while (pointer_9 != pointer_6);
LABEL_59:
    pointer_2 = *pointer_11;
LABEL_60:
    *(uint64 *)value_2 = pointer_7;
    AT(uint64, value_2, 8) = pointer_5;
    AT(uint64, value_2, 16) = pointer_8;
    if (pointer_2) {
        pointer_10 = pointer_5;
        result = (double *)operator_delete();
        pointer_5 = pointer_10;
    }
LABEL_62:
    AT(uint64, value_2, 8) = pointer_5;
    return result;
}

// Appends a point to a growing array.
double *push_path_point(double **pointer_1, double amount_1) {
    int64 value_1, value_2, value_3, value_6, value_7, value_9;
    uint64 value_4, value_5, value_8;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    double *pointer_2;
    double *result;
    double *pointer_3;
    double *pointer_4;
    double *pointer_5;
    double *pointer_6;
    double *pointer_7;

    pointer_2 = pointer_1[1];
    result = pointer_1[2];
    if (pointer_2 < result) {
        *pointer_2 = amount_1;
        pointer_3 = pointer_2 + 1;
        goto LABEL_24;
    }
    pointer_4 = *pointer_1;
    value_1 = (char *)pointer_2 - (char *)*pointer_1;
    value_2 = value_1 >> 3;
    if ((uint64)((value_1 >> 3) + 1) >> 61) {
        throw_vector_length_error_c4e10();
        BUG();
    }
    value_3 = (char *)result - (char *)pointer_4;
    value_4 = value_3 >> 2;
    if (value_3 >> 2 <= (uint64)(value_2 + 1))
        value_4 = value_2 + 1;
    if ((uint64)value_3 >= 0x7FFFFFFFFFFFFFF8LL)
        value_4 = 0x1FFFFFFFFFFFFFFFLL;
    if (value_4) {
        value_9 = (char *)pointer_2 - (char *)*pointer_1;
        if (value_4 > 0x1FFFFFFFFFFFFFFFLL) {
            throw_bad_array_new_length();
            BUG();
        }
        result = (double *)operator_new(8 * value_4);
        value_1 = value_9;
    } else {
        result = 0;
    }
    pointer_5 = &result[value_4];
    pointer_6 = &result[value_2];
    pointer_3 = pointer_6 + 1;
    *pointer_6 = amount_1;
    if (pointer_2 != pointer_4) {
        value_5 = (char *)pointer_2 - (char *)pointer_4 - 8;
        if (value_5 >= 0x78) {
            if ((uint64)((char *)pointer_2 - ((char *)result + value_1)) >= 0x80) {
                result = &result[value_2 - 4];
                value_6 = 0;
                value_7 = (value_5 >> 3) + 1;
                value_8 = 8 * (value_7 & 0xFFFFFFFFFFFFFFF0LL);
                pointer_6 = (double *)((char *)pointer_6 - value_8);
                pointer_7 = &pointer_2[value_8 / 0xFFFFFFFFFFFFFFF8LL];
                do {
                    wide_2 = *(uint128 *)&pointer_2[value_6 - 14];
                    wide_1 = *(uint128 *)&pointer_2[value_6 - 16];
                    wide_4 = *(uint128 *)&pointer_2[value_6 - 10];
                    wide_3 = *(uint128 *)&pointer_2[value_6 - 12];
                    wide_6 = *(uint128 *)&pointer_2[value_6 - 6];
                    wide_5 = *(uint128 *)&pointer_2[value_6 - 8];
                    wide_7 = *(uint128 *)&pointer_2[value_6 - 2];
                    *(uint128 *)&result[value_6] = *(uint128 *)&pointer_2[value_6 - 4];
                    *(uint128 *)&result[value_6 + 2] = wide_7;
                    *(uint128 *)&result[value_6 - 4] = wide_5;
                    *(uint128 *)&result[value_6 - 2] = wide_6;
                    *(uint128 *)&result[value_6 - 8] = wide_3;
                    *(uint128 *)&result[value_6 - 6] = wide_4;
                    *(uint128 *)&result[value_6 - 12] = wide_1;
                    *(uint128 *)&result[value_6 - 10] = wide_2;
                    value_6 -= 16;
                } while (-(int64)(value_7 & 0xFFFFFFFFFFFFFFF0LL) != value_6);
                if (value_7 == (value_7 & 0xFFFFFFFFFFFFFFF0LL))
                    goto LABEL_21;
            } else {
                pointer_7 = pointer_2;
            }
        } else {
            pointer_7 = pointer_2;
        }
        do {
            result = (double *)*((uint64 *)pointer_7-- - 1);
            *((uint64 *)pointer_6-- - 1) = result;
        } while (pointer_7 != pointer_4);
    LABEL_21:
        pointer_2 = *pointer_1;
    }
    *pointer_1 = pointer_6;
    pointer_1[1] = pointer_3;
    pointer_1[2] = pointer_5;
    if (pointer_2)
        result = (double *)operator_delete();
LABEL_24:
    pointer_1[1] = pointer_3;
    return result;
}

// Flattens a quadratic curve into points of the path.
int64 add_quadratic_curve(int64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 value_1, result;
    int128 wide_1;
    uint64 value_2, value_6, value_7;
    int value_3, value_4, value_5, value_8, value_9, value_10;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    float amount_1, amount_2, amount_3, amount_4;

    value_1 = AT(uint64, arg_1, 8);
    LOW32(wide_1) = int_16c9d8;
    DWORD1(wide_1) = int_16c9d8;
    DWORD2(wide_1) = int_16c9d8;
    HIGH32(wide_1) = int_16c9d8;
    LOW32(value_2) = vector_2.m128_i32[0];
    HIGH32(value_2) = vector_1.m128_i32[0];
    value_3 = 1;
    value_4 = 24;
    value_5 = 1;
    LOW32(value_6) = vector_1.m128_i32[0];
    HIGH32(value_6) = *(uint64 *)(value_1 - 8);
    vector_8 = (Vec128) * (uint64 *)(value_1 - 8);
    vector_3 = v_subps((Vec128)value_6, (Vec128)value_2);
    HIGH32(value_6) = vector_1.m128_i32[1];
    LOW32(value_6) = vector_2.m128_i32[1];
    vector_4 = (Vec128)(*(uint128 *)&vector_3 & wide_1);
    vector_3.m128_i32[1] = HIGH32(*(uint64 *)(value_1 - 8));
    vector_3.m128_i32[0] = vector_1.m128_i32[1];
    value_7 =
        v_addps(vector_4, (Vec128)(*(uint128 *)&PUT_DOWN(v_subps((Vec128)vector_3.m128_u64[0], (Vec128)value_6)) & wide_1)).m128_u64[0];
    value_8 = (int)(float)(sqrtf(*(float *)&value_7 + *((float *)&value_7 + 1)) * *(float *)&web_pages_int_16c978);
    if (value_8 >= 2)
        value_3 = value_8;
    value_9 = value_3 + 1;
    if (value_8 < 23)
        value_4 = value_9;
    amount_1 = (float)value_4;
    value_10 = -value_4;
    amount_4 = amount_1;
    do {
        amount_2 = (float)value_5 / amount_4;
        amount_3 = *(float *)&int_16c594 - amount_2;
        vector_5.m128_f32[0] = amount_3 * amount_3;
        vector_6.m128_f32[0] = amount_2 * (float)(amount_3 + amount_3);
        vector_5.m128_i32[1] = vector_5.m128_i32[0];
        vector_5.m128_i32[2] = vector_5.m128_i32[0];
        vector_5.m128_i32[3] = vector_5.m128_i32[0];
        vector_6.m128_i32[1] = vector_6.m128_i32[0];
        vector_6.m128_i32[2] = vector_6.m128_i32[0];
        vector_6.m128_i32[3] = vector_6.m128_i32[0];
        vector_7.m128_f32[0] = amount_2 * amount_2;
        vector_7.m128_i32[1] = vector_7.m128_i32[0];
        vector_7.m128_i32[2] = vector_7.m128_i32[0];
        vector_7.m128_i32[3] = vector_7.m128_i32[0];
        push_path_point(
            (double **)arg_1,
            *(double *)v_fmadd132ps(vector_7, v_fmadd132ps(vector_5, v_mulps(vector_6, vector_1), vector_8), vector_2).m128_u64);
        result = (uint32)(value_10 + value_5++ + 1);
    } while ((uint32)result != 1);
    return result;
}

// Flattens a cubic curve into points of the path.
int64 add_cubic_curve(int64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, result;
    int128 wide_1;
    uint64 value_2, value_6, value_7;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    int value_3, value_4, value_5, value_8, value_9, value_10;
    float amount_1, amount_2, amount_3, amount_4, amount_5;

    value_1 = AT(uint64, arg_1, 8);
    LOW32(wide_1) = int_16c9d8;
    DWORD1(wide_1) = int_16c9d8;
    DWORD2(wide_1) = int_16c9d8;
    HIGH32(wide_1) = int_16c9d8;
    LOW32(value_2) = vector_2.m128_i32[0];
    HIGH32(value_2) = vector_1.m128_i32[0];
    vector_4 = v_subps(vector_2, vector_3);
    value_3 = 1;
    value_4 = 24;
    value_5 = 1;
    LOW32(value_6) = vector_1.m128_i32[0];
    HIGH32(value_6) = *(uint64 *)(value_1 - 8);
    vector_11 = (Vec128) * (uint64 *)(value_1 - 8);
    vector_5 = v_subps((Vec128)value_6, (Vec128)value_2);
    HIGH32(value_6) = HIGH32(*(uint64 *)(value_1 - 8));
    LOW32(value_6) = vector_1.m128_i32[1];
    vector_6 = (Vec128)(*(uint128 *)&vector_5 & wide_1);
    vector_5.m128_i32[1] = vector_1.m128_i32[1];
    vector_5.m128_i32[0] = vector_2.m128_i32[1];
    value_7 =
        v_addps(vector_6, (Vec128)(*(uint128 *)&PUT_DOWN(v_subps((Vec128)value_6, (Vec128)vector_5.m128_u64[0])) & wide_1)).m128_u64[0];
    value_8 = (int)(float)(sqrtf((float)(AS_FLOAT(vector_4.m128_i32[0] & int_16c9d8) +
                                         v_shufps((Vec128)(*(uint128 *)&vector_4 & wide_1), (Vec128)(*(uint128 *)&vector_4 & wide_1), 245)
                                             .m128_f32[0]) +
                                 (float)(*(float *)&value_7 + *((float *)&value_7 + 1))) *
                           *(float *)&web_pages_int_16c978);
    if (value_8 >= 2)
        value_3 = value_8;
    value_9 = value_3 + 1;
    if (value_8 < 23)
        value_4 = value_9;
    amount_1 = (float)value_4;
    value_10 = -value_4;
    amount_5 = amount_1;
    do {
        amount_2 = (float)value_5 / amount_5;
        amount_3 = (float)(*(float *)&int_16c594 - amount_2) * *(float *)&int_16c910;
        vector_7.m128_f32[0] = (float)(*(float *)&int_16c594 - amount_2) *
                               (float)((float)(*(float *)&int_16c594 - amount_2) * (float)(*(float *)&int_16c594 - amount_2));
        vector_7.m128_f32[1] = vector_7.m128_f32[0];
        vector_7.m128_f32[2] = vector_7.m128_f32[0];
        vector_7.m128_f32[3] = vector_7.m128_f32[0];
        vector_8.m128_f32[0] = amount_2 * (float)((float)(*(float *)&int_16c594 - amount_2) * amount_3);
        amount_4 = amount_2 * (float)(amount_2 * amount_3);
        vector_8.m128_f32[1] = vector_8.m128_f32[0];
        vector_8.m128_f32[2] = vector_8.m128_f32[0];
        vector_8.m128_f32[3] = vector_8.m128_f32[0];
        vector_9.m128_f32[0] = amount_2 * (float)(amount_2 * amount_2);
        vector_9.m128_i32[1] = vector_9.m128_i32[0];
        vector_9.m128_i32[2] = vector_9.m128_i32[0];
        vector_9.m128_i32[3] = vector_9.m128_i32[0];
        vector_10 = v_fmadd132ps(vector_7, v_mulps(vector_8, vector_1), vector_11);
        vector_8.m128_f32[0] = amount_4;
        vector_8.m128_f32[1] = amount_4;
        vector_8.m128_f32[2] = amount_4;
        vector_8.m128_f32[3] = amount_4;
        push_path_point((double **)arg_1,
                        *(double *)v_fmadd132ps(vector_9, v_fmadd132ps(vector_8, vector_10, vector_2), vector_3).m128_u64);
        result = (uint32)(value_10 + value_5++ + 1);
    } while ((uint32)result != 1);
    return result;
}

// Ends the current contour and records whether it is closed.
int64 close_path_contour(int64 *pointer_1) {
    int64 result, value_1, value_2, value_3, value_6, value_7, value_8, operator_new_2, value_10, value_11, value_12, value_13, value_15;
    uint64 value_4, value_5, value_9, value_14, value_17, value_18;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int value_16;
    uint32 *pointer_2;
    char *text_1;
    uint32 *pointer_3;
    int64 **pointer_4;

    result = *pointer_1;
    value_1 = pointer_1[1];
    if (*pointer_1 == value_1)
        return result;
    value_2 = pointer_1[3];
    pointer_2 = (uint32 *)pointer_1[4];
    if ((uint32 *)value_2 == pointer_2) {
        value_3 = value_1 - result;
    } else {
        value_3 = value_1 - result;
        result = value_3 >> 3;
        if (value_3 >> 3 == *(pointer_2 - 1))
            return result;
    }
    value_4 = pointer_1[5];
    value_5 = (uint64)value_3 >> 3;
    if ((uint64)pointer_2 >= value_4) {
        text_1 = (char *)pointer_2 - value_2;
        value_7 = ((int64)pointer_2 - value_2) >> 2;
        if ((uint64)(value_7 + 1) >> 62) {
            throw_vector_length_error_u32();
            BUG();
        }
        value_8 = value_4 - value_2;
        value_9 = value_8 >> 1;
        if (value_8 >> 1 <= (uint64)(value_7 + 1))
            value_9 = value_7 + 1;
        if ((uint64)value_8 >= 0x7FFFFFFFFFFFFFFCLL)
            value_9 = 0x3FFFFFFFFFFFFFFFLL;
        if (value_9) {
            if (value_9 > 0x3FFFFFFFFFFFFFFFLL) {
                throw_bad_array_new_length();
                BUG();
            }
            operator_new_2 = operator_new(4 * value_9);
            value_7 = ((int64)pointer_2 - value_2) >> 2;
            text_1 = (char *)pointer_2 - value_2;
        } else {
            operator_new_2 = 0;
        }
        *(uint32 *)(operator_new_2 + 4 * value_7) = value_5;
        value_10 = operator_new_2 + 4 * value_7;
        value_11 = operator_new_2 + 4 * value_9;
        value_6 = value_10 + 4;
        if ((uint32 *)value_2 == pointer_2)
            goto LABEL_26;
        if ((uint64)(text_1 - 4) >= 0x7C) {
            if ((uint64)((char *)pointer_2 - &text_1[operator_new_2]) >= 0x80) {
                value_12 = operator_new_2 + 4 * value_7 - 32;
                value_13 = 0;
                value_14 = ((uint64)(text_1 - 4) >> 2) + 1;
                value_15 = 4 * (value_14 & 0x7FFFFFFFFFFFFFE0LL);
                value_10 -= value_15;
                pointer_3 = &pointer_2[value_15 / 0xFFFFFFFFFFFFFFFCLL];
                do {
                    wide_2 = *(uint128 *)&pointer_2[value_13 - 28];
                    wide_1 = *(uint128 *)&pointer_2[value_13 - 32];
                    wide_4 = *(uint128 *)&pointer_2[value_13 - 20];
                    wide_3 = *(uint128 *)&pointer_2[value_13 - 24];
                    wide_6 = *(uint128 *)&pointer_2[value_13 - 12];
                    wide_5 = *(uint128 *)&pointer_2[value_13 - 16];
                    wide_7 = *(uint128 *)&pointer_2[value_13 - 4];
                    *(uint128 *)(value_12 + 4 * value_13) = *(uint128 *)&pointer_2[value_13 - 8];
                    *(uint128 *)(value_12 + 4 * value_13 + 16) = wide_7;
                    *(uint128 *)(value_12 + 4 * value_13 - 32) = wide_5;
                    *(uint128 *)(value_12 + 4 * value_13 - 32 + 16) = wide_6;
                    *(uint128 *)(value_12 + 4 * value_13 - 64) = wide_3;
                    *(uint128 *)(value_12 + 4 * value_13 - 64 + 16) = wide_4;
                    *(uint128 *)(value_12 + 4 * value_13 - 96) = wide_1;
                    *(uint128 *)(value_12 + 4 * value_13 - 96 + 16) = wide_2;
                    value_13 -= 32;
                } while (-(int64)(value_14 & 0xFFFFFFFFFFFFFFE0LL) != value_13);
                if (value_14 == (value_14 & 0x7FFFFFFFFFFFFFE0LL)) {
                LABEL_26:
                    pointer_1[3] = value_10;
                    pointer_1[4] = value_6;
                    pointer_1[5] = value_11;
                    if (value_2)
                        operator_delete();
                    goto LABEL_28;
                }
            } else {
                pointer_3 = pointer_2;
            }
        } else {
            pointer_3 = pointer_2;
        }
        do {
            value_16 = *--pointer_3;
            *(uint32 *)(value_10 - 4) = value_16;
            value_10 -= 4;
        } while (pointer_3 != (uint32 *)value_2);
        goto LABEL_26;
    }
    *pointer_2 = value_5;
    value_6 = (int64)(pointer_2 + 1);
LABEL_28:
    pointer_1[4] = value_6;
    value_17 = pointer_1[7];
    if (value_17 == pointer_1[8] << 6) {
        pointer_4 = (int64 **)(pointer_1 + 6);
        if ((int64)(value_17 + 1) < 0) {
            fill_graphics_path(pointer_4, (uint32 *)value_17);
            BUG();
        }
        if (value_17 >= 0x3FFFFFFFFFFFFFFFLL) {
            value_18 = 0x7FFFFFFFFFFFFFFFLL;
        } else {
            value_18 = (value_17 & 0x3FFFFFFFFFFFFFC0LL) + 64;
            if (pointer_1[8] << 7 > value_18)
                value_18 = pointer_1[8] << 7;
        }
        reserve_bit_vector(pointer_4, value_18);
        value_17 = pointer_1[7];
    }
    pointer_1[7] = value_17 + 1;
    result = pointer_1[6];
    *(uint64 *)(result + 8 * (value_17 >> 6)) |= 1LL << value_17;
    return result;
}

// Adds a polygon as contour with a consistent winding direction.
int64 append_oriented_polygon(int64 arg_1, int64 arg_2, uint32 arg_3) {
    float amount_1, amount_2, amount_3;
    int64 value_1, value_2, value_3, value_4;
    uint32 value_5;
    int value_6;
    int value_7;

    if ((int)arg_3 > 0) {
        amount_1 = 0.0;
        value_1 = 1;
        do {
            value_2 = value_1;
            if (value_1 == arg_3)
                value_2 = 0;
            amount_2 = (float)(*(float *)(arg_2 + 8 * value_1 - 8) * *(float *)(arg_2 + 8 * value_2 + 4)) -
                       (float)(*(float *)(arg_2 + 8 * value_1 - 4) * *(float *)(arg_2 + 8 * value_2));
            value_3 = value_1 - arg_3 + 1;
            ++value_1;
            amount_1 = amount_1 + amount_2;
        } while (value_3 != 1);
        value_4 = 0;
        if (amount_1 < 0.0)
            value_4 = arg_3 - 1;
        path_move_to(arg_1, *(double *)(arg_2 + 8 * value_4));
        amount_3 = amount_1;
        if (arg_3 != 1) {
            value_5 = arg_3 - 2;
            value_6 = 1;
            do {
                value_7 = value_6;
                if (amount_3 < 0.0)
                    value_7 = value_5;
                push_path_point((double **)arg_1, *(double *)(arg_2 + 8LL * value_7));
                amount_3 = amount_1;
                ++value_6;
            } while (value_5-- != 0);
        }
    }
    return close_path_contour((int64 *)arg_1);
}

// Computes the bounding box of all path points.
uint64 *get_path_bounds(uint64 **pointer_1, uint128 *pointer_2) {
    Vec128 vector_1, vector_2, vector_3;
    uint64 *result;
    uint64 *pointer_3;

    result = *pointer_1;
    pointer_3 = pointer_1[1];
    if (*pointer_1 == pointer_3) {
        *pointer_2 = 0u;
    } else {
        vector_1 = (Vec128)*result;
        vector_2 = vector_1;
        do {
            vector_3 = (Vec128)*result++;
            vector_1 = v_minps(vector_3, vector_1);
            vector_2 = v_maxps(vector_3, vector_2);
        } while (result != pointer_3);
        *pointer_2 = AS(uint128, v_movlhps(vector_1, v_subps(vector_2, vector_1)));
    }
    return result;
}

// Fills a path into pixel coverage with a winding rule inside a clip area.
uint64 rasterize_path(uint64 **pointer_1, uint32 arg_1, int32 arg_2, uint32 arg_3, int32 arg_4, Vec128 *pointer_2, uint8 arg_5) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_9, vector_14, vector_15, vector_16, vector_17, vector_18,
        vector_19, vector_20;
    Vec128 vector_21, vector_22, vector_23, vector_24, vector_25;
    Vec128 vector_7, vector_8, vector_10, vector_11, vector_12;
    Vec128 vector_13;
    uint64 result, value_3, value_4, value_7, value_8, value_10;
    int value_1, value_5, value_9, i, value_11, value_20, value_21;
    int64 value_2, value_6, value_12, value_13, value_14, value_15, value_16;
    float amount_1, amount_2, amount_3;
    uint128 wide_1, wide_2, wide_3, wide_4;
    int128 operator_new_2;
    uint32 value_17, value_18;
    uint32 value_19;
    uint64 *pointer_3;
    uint64 *pointer_4;
    uint64 *pointer_5;
    uint32 *pointer_6;
    uint64 *pointer_7;
    Vec128 *pointer_8;
    uint64 buffer_1[6];
    uint32 *buffer_2[3];
    Vec128 *pointer_9;

    pointer_3 = *pointer_1;
    pointer_4 = pointer_1[1];
    if (*pointer_1 == pointer_4) {
        vector_4 = AS(Vec128, 0u);
        vector_2 = AS(Vec128, 0u);
    } else {
        vector_1 = (Vec128)*pointer_3;
        pointer_5 = *pointer_1;
        vector_2 = vector_1;
        do {
            vector_3 = (Vec128)*pointer_5++;
            vector_2 = v_minps(vector_3, vector_2);
            vector_1 = v_maxps(vector_3, vector_1);
        } while (pointer_5 != pointer_4);
        vector_4 = v_subps(vector_1, vector_2);
    }
    vector_5 = v_roundps(vector_2, 9);
    vector_6 = v_roundps(v_addps(vector_4, vector_2), 10);
    vector_7 = (Vec128)v_cvttps2dq(vector_5);
    vector_8 = (Vec128)arg_1;
    vector_8.m128i_i32[1] = arg_2;
    vector_9 = (Vec128)v_pmaxsd(vector_7, vector_8);
    vector_10 = v_psubd((Vec128)v_cvttps2dq(vector_6), v_pcmpeqd(vector_7, vector_7));
    vector_11 = (Vec128)arg_3;
    vector_11.m128i_i32[1] = arg_4;
    vector_12 = v_psubd(v_pminsd(vector_10, vector_11), (Vec128)vector_9);
    *pointer_2 = v_punpcklqdq((Vec128)vector_9, vector_12);
    vector_11.m128i_i32[0] = int_16c83c;
    vector_11.m128i_i32[1] = int_16c83c;
    vector_11.m128i_i32[2] = int_16c83c;
    vector_11.m128i_i32[3] = int_16c83c;
    vector_13 = (Vec128)v_pmovsxdq(v_pcmpgtd(vector_11, vector_12));
    if (v_testpdz(vector_13, vector_13)) {
        value_20 = vector_12.m128i_i32[0];
        value_21 = vector_12.m128i_i32[1];
        pointer_9 = pointer_2;
        value_16 = 0;
        operator_new_2 = 0u;
        value_15 = vector_12.m128i_u32[0];
        value_1 = vector_12.m128i_i32[1] * (vector_12.m128i_i32[0] + 2);
        if (value_1 < 0) {
            throw_vector_length_error_int();
            BUG();
        }
        value_2 = (uint32)value_1;
        *(uint64 *)&operator_new_2 = operator_new(4LL * (uint32)value_1);
        value_16 = operator_new_2 + 4 * value_2;
        memset();
        *((uint64 *)&operator_new_2 + 1) = value_16;
        value_19 = 0;
        buffer_1[0] = &value_17;
        buffer_1[1] = &value_18;
        buffer_1[2] = &value_21;
        buffer_1[3] = &operator_new_2;
        buffer_1[4] = &value_20;
        buffer_1[5] = &amount_3;
        buffer_2[0] = &value_19;
        buffer_2[1] = (uint32 *)buffer_1;
        buffer_2[2] = (uint32 *)pointer_1;
        value_17 = v_cvtdq2ps(vector_9).m128_u32[0];
        value_18 = v_cvtdq2ps(v_shufps(vector_9, vector_9, 85)).m128_u32[0];
        amount_3 = (float)(int)value_15;
        pointer_6 = (uint32 *)pointer_1[3];
        pointer_7 = pointer_1[4];
        if (pointer_6 == (uint32 *)pointer_7) {
            value_3 = 0;
        } else {
            do
                extend_coverage_rows(buffer_2, *pointer_6++);
            while (pointer_6 != (uint32 *)pointer_7);
            value_3 = value_19;
            pointer_3 = *pointer_1;
            pointer_4 = pointer_1[1];
        }
        value_4 = pointer_4 - pointer_3;
        if (value_4 > value_3)
            extend_coverage_rows(buffer_2, value_4);
        value_5 = value_21;
        result = value_21 * (int64)value_20;
        value_6 = pointer_9[1].m128i_i64[0];
        pointer_8 = pointer_9 + 1;
        value_7 = pointer_9[1].m128i_i64[1] - value_6;
        if (result <= value_7) {
            if (result < value_7)
                pointer_9[1].m128i_i64[1] = result + value_6;
        } else {
            result = vector_append_zero_bytes(pointer_9[1].m128i_i64, result - value_7);
            value_5 = value_21;
        }
        if (value_5 > 0) {
            LOW32(value_8) = int_16c9d8;
            HIGH32(value_8) = int_16c9d8;
            vector_14 = (Vec128)(uint32)int_16c594;
            amount_1 = *(float *)&int_16c700;
            amount_2 = *(float *)&int_16c5e8;
            vector_15 = (Vec128)(uint32)int_16c738;
            vector_16 = (Vec128)(uint32)int_16c898;
            vector_17.m128_i32[0] = int_16c898;
            vector_17.m128_i32[1] = int_16c898;
            vector_17.m128_i32[2] = int_16c898;
            vector_17.m128_i32[3] = int_16c898;
            result = arg_5;
            value_9 = value_20;
            for (i = 0; i < value_5; ++i) {
                if (value_9 > 0) {
                    value_10 = 0;
                    value_11 = 0;
                    value_12 = operator_new_2 + 4LL * i * (value_9 + 2);
                    value_13 = pointer_8->m128i_i64[0] + i * value_9;
                    do {
                        LOW32(value_14) = value_11 + 8;
                        if (value_11 + 8 <= value_9 &&
                            v256_ptestz(*(Vec256 *)(value_12 + 4LL * value_11), *(Vec256 *)(value_12 + 4LL * value_11))) {
                            wide_3 = value_10 & (uint128)value_8;
                            vector_22 = (Vec128)(value_10 & value_8);
                            if (arg_5 && *(float *)&wide_3 > vector_14.m128_f32[0]) {
                                wide_4 = value_10 & (uint128)value_8;
                                *(float *)&wide_4 = *(float *)&wide_3 * amount_1;
                                vector_23 = v_roundss((Vec128)wide_4, (Vec128)wide_4, 9);
                                vector_23.m128_f32[0] = (float)(vector_23.m128_f32[0] * amount_2) + *(float *)&wide_3;
                                vector_24 = vector_15;
                                vector_24.m128_f32[0] = vector_15.m128_f32[0] - vector_23.m128_f32[0];
                                vector_22 = v_blendvps(vector_23, vector_24, v_cmpltss(vector_14, vector_23));
                            }
                            vector_25 = vector_16;
                            vector_25.m128_f32[0] = (float)(vector_22.m128_f32[0] * vector_16.m128_f32[0]) + amount_1;
                            AT(uint64, value_13, value_11) =
                                0x101010101010101LL *
                                (uint8)(int)v_blendvps(vector_25, vector_17, v_cmpless(vector_14, vector_22)).m128_f32[0];
                        } else if (value_9 <= value_11) {
                            LOW32(value_14) = value_11;
                        } else {
                            if ((int)value_14 < value_9)
                                value_9 = value_11 + 8;
                            value_14 = value_11;
                            do {
                                *(float *)&value_10 = *(float *)&value_10 + *(float *)(value_12 + 4 * value_14);
                                wide_1 = value_10 & (uint128)value_8;
                                vector_19 = (Vec128)(value_10 & value_8);
                                if (arg_5 && *(float *)&wide_1 > vector_14.m128_f32[0]) {
                                    wide_2 = value_10 & (uint128)value_8;
                                    *(float *)&wide_2 = *(float *)&wide_1 * amount_1;
                                    vector_20 = v_roundss((Vec128)wide_2, (Vec128)wide_2, 9);
                                    vector_20.m128_f32[0] = (float)(vector_20.m128_f32[0] * amount_2) + *(float *)&wide_1;
                                    vector_21 = vector_15;
                                    vector_21.m128_f32[0] = vector_15.m128_f32[0] - vector_20.m128_f32[0];
                                    vector_19 = v_blendvps(vector_20, vector_21, v_cmpltss(vector_14, vector_20));
                                }
                                vector_18 = vector_16;
                                vector_18.m128_f32[0] = (float)(vector_19.m128_f32[0] * vector_16.m128_f32[0]) + amount_1;
                                *(uint8 *)(value_13 + value_14++) =
                                    (int)v_blendvps(vector_18, vector_17, v_cmpless(vector_14, vector_19)).m128_f32[0];
                            } while (value_14 < value_9);
                            value_9 = value_20;
                        }
                        value_11 = value_14;
                    } while ((int)value_14 < value_9);
                    value_5 = value_21;
                }
            }
        }
        if ((uint64)operator_new_2) {
            *((uint64 *)&operator_new_2 + 1) = operator_new_2;
            return operator_delete();
        }
    } else {
        pointer_2->m128i_i64[1] = 0;
        result = pointer_2[1].m128i_u64[0];
        pointer_2[1].m128i_i64[1] = result;
    }
    return result;
}

// Probably: computes further entries of a lazily built table up to a given index.
uint32 *extend_coverage_rows(uint32 **pointer_1, uint32 arg_1) {
    uint32 value_1, value_28;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_18, vector_19;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16;
    uint64 value_2, value_21;
    int64 value_3, value_4, value_11, value_12, value_13, value_17, value_18, value_19, value_20, value_22, value_23, value_25, value_26,
        value_27;
    int64 value_29;
    int128 wide_1;
    int value_5, value_6, value_7, value_8, value_9, value_14, value_15, value_16;
    int32 value_10;
    Vec256 vector_13, vector_14;
    Vec256 vector_15, vector_16, vector_17;
    bool value_24;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *result;
    uint32 *pointer_4;
    float *pointer_5;
    uint32 *pointer_6;
    int64 *pointer_7;
    float *pointer_8;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_13);
    value_1 = **pointer_1;
    pointer_4 = *pointer_1;
    if (value_1 < arg_1) {
        pointer_2 = pointer_1[1];
        vector_1.m128_i32[0] = int_16c594;
        vector_1.m128_i32[1] = int_16c594;
        vector_1.m128_i32[2] = int_16c594;
        vector_1.m128_i32[3] = int_16c594;
        vector_2.m128_i32[0] = int_16c684;
        vector_2.m128_i32[1] = int_16c684;
        vector_2.m128_i32[2] = int_16c684;
        vector_2.m128_i32[3] = int_16c684;
        amount_1 = *(float *)&int_16c700;
        value_2 = **pointer_1;
        value_28 = **pointer_1;
        value_3 = *(uint64 *)pointer_1[2];
        pointer_8 = (float *)*((uint64 *)pointer_2 + 1);
        vector_19 = vector_2;
        value_27 = value_3;
        vector_18 = vector_1;
        while (1) {
            vector_3 = (Vec128) * (uint64 *)(value_3 + 8 * value_2++);
            value_4 = value_1;
            if (value_2 < arg_1)
                value_4 = (uint32)value_2;
            vector_4 = (Vec128) * (uint64 *)(value_3 + 8 * value_4);
            amount_2 = *pointer_8;
            vector_5.m128_i32[0] = vector_3.m128_i32[1];
            *(uint64 *)((char *)vector_5.m128_u64 + 4) = JOIN64(vector_3.m128_u32[3], vector_3.m128_u32[1]);
            vector_5.m128_i32[3] = vector_3.m128_i32[3];
            vector_7 = vector_5;
            vector_6.m128_i32[0] = vector_4.m128_i32[1];
            vector_6.m128_i32[1] = HIGH32(*(uint64 *)(value_3 + 8 * value_4));
            vector_6.m128_i32[2] = vector_4.m128_i32[3];
            vector_6.m128_i32[3] = vector_4.m128_i32[3];
            vector_8 = vector_6;
            vector_7.m128_f32[0] = vector_3.m128_f32[1] - *pointer_8;
            vector_8.m128_f32[0] = vector_4.m128_f32[1] - *pointer_8;
            if ((float)(vector_3.m128_f32[1] - amount_2) != (float)(vector_4.m128_f32[1] - amount_2)) {
                wide_1 = **(uint32 **)pointer_2;
                vector_3.m128_f32[0] = vector_3.m128_f32[0] - *(float *)&wide_1;
                vector_4.m128_f32[0] = vector_4.m128_f32[0] - *(float *)&wide_1;
                vector_3.m128_f32[1] = vector_3.m128_f32[1] - amount_2;
                vector_4.m128_f32[1] = vector_4.m128_f32[1] - amount_2;
                amount_3 = v_blendvps(vector_19, vector_1, v_cmpltss(vector_7, vector_8)).m128_f32[0];
                if (amount_3 < 0.0) {
                    vector_9 = vector_3;
                    vector_3 = vector_4;
                } else {
                    vector_9 = vector_4;
                }
                vector_10.m128_i32[0] = vector_9.m128_i32[1];
                *(uint64 *)((char *)vector_10.m128_u64 + 4) = JOIN64(vector_9.m128_u32[3], vector_9.m128_u32[1]);
                vector_10.m128_i32[3] = vector_9.m128_i32[3];
                if (vector_9.m128_f32[1] > 0.0) {
                    value_5 = **((uint32 **)pointer_2 + 2);
                    if (vector_3.m128_f32[1] < (float)value_5) {
                        amount_4 =
                            (float)(vector_9.m128_f32[0] - vector_3.m128_f32[0]) / (float)(vector_9.m128_f32[1] - vector_3.m128_f32[1]);
                        if (vector_3.m128_f32[1] < 0.0) {
                            vector_3.m128_f32[0] = vector_3.m128_f32[0] - (float)(vector_3.m128_f32[1] * amount_4);
                            vector_3.m128_u64[0] = v_blendps(vector_3, (Vec128)(*(int128 *)0x16C010LL), 14).m128_u64[0];
                        }
                        amount_5 = *(float *)&int_16c594;
                        value_6 = (int)v_roundss(vector_10, vector_10, 10).m128_f32[0];
                        if (value_5 < value_6)
                            value_6 = **((uint32 **)pointer_2 + 2);
                        value_7 = (int)vector_3.m128_f32[1];
                        if (value_6 > (int)vector_3.m128_f32[1])
                            break;
                    }
                }
            }
        LABEL_3:
            if (value_2 == arg_1)
                goto LABEL_34;
        }
        amount_16 = amount_4;
        pointer_7 = (int64 *)*((uint64 *)pointer_2 + 3);
        pointer_6 = (uint32 *)*((uint64 *)pointer_2 + 4);
        pointer_5 = (float *)*((uint64 *)pointer_2 + 5);
        while (1) {
            value_9 = value_7 + 1;
            amount_8 = minf(vector_10.m128_f32[0], (float)(value_7 + 1)) - maxf(vector_3.m128_f32[1], (float)value_7);
            if (amount_8 <= 0.0)
                goto LABEL_20;
            *(float *)&value_10 = amount_8 * amount_3;
            amount_9 = (float)(amount_4 * amount_8) + vector_3.m128_f32[0];
            value_11 = value_7 * (*pointer_6 + 2);
            value_12 = *pointer_7;
            value_13 = *pointer_7 + 4 * value_11;
            amount_10 = minf(*pointer_5, maxf(0.0, minf(amount_9, vector_3.m128_f32[0])));
            vector_11 = (Vec128) * (uint32 *)pointer_5;
            vector_11.m128_f32[0] = amount_10;
            amount_11 = minf(*pointer_5, maxf(0.0, maxf(amount_9, vector_3.m128_f32[0])));
            vector_12 = (Vec128) * (uint32 *)pointer_5;
            vector_12.m128_f32[0] = amount_11;
            amount_12 = v_roundss(vector_11, vector_11, 9).m128_f32[0];
            value_14 = (int)amount_12;
            value_8 = (int)v_roundss(vector_12, vector_12, 10).m128_f32[0];
            value_15 = (int)amount_12 + 1;
            if (value_15 < value_8)
                break;
            value_8 = (int)amount_12 + 1;
            amount_6 = (float)((float)(amount_11 + amount_10) * amount_1) - amount_12;
            amount_7 = amount_5 - amount_6;
        LABEL_19:
            *(float *)(value_13 + 4LL * value_14) = (float)(*(float *)&value_10 * amount_7) + *(float *)(value_13 + 4LL * value_14);
            *(float *)(value_13 + 4LL * value_8) = (float)(*(float *)&value_10 * amount_6) + *(float *)(value_13 + 4LL * value_8);
            vector_3.m128_f32[0] = amount_9;
        LABEL_20:
            value_7 = value_9;
            if (value_9 == value_6)
                goto LABEL_3;
        }
        amount_13 = amount_5 / (float)(amount_11 - amount_10);
        amount_14 = (float)(amount_5 - (float)(amount_10 - amount_12)) *
                    (float)((float)(amount_13 * amount_1) * (float)(amount_5 - (float)(amount_10 - amount_12)));
        *(float *)(value_13 + 4LL * value_14) = (float)(*(float *)&value_10 * amount_14) + *(float *)(value_13 + 4LL * value_14);
        value_16 = value_14 + 2;
        if (value_14 + 2 == value_8) {
        LABEL_33:
            value_14 = value_15;
            amount_6 = (float)(amount_5 + (float)(amount_11 - (float)value_8)) *
                       (float)((float)(amount_13 * amount_1) * (float)(amount_5 + (float)(amount_11 - (float)value_8)));
            amount_1 = *(float *)&int_16c700;
            amount_7 = (float)(amount_5 - amount_14) - amount_6;
            amount_4 = amount_16;
            goto LABEL_19;
        }
        amount_15 = amount_13 * (float)(*(float *)&int_16c648 - (float)(amount_10 - amount_12));
        *(float *)(value_13 + 4LL * value_15) =
            (float)(*(float *)&value_10 * (float)(amount_15 - amount_14)) + *(float *)(value_13 + 4LL * value_15);
        value_15 = value_8 - 1;
        if (value_16 < value_8 - 1) {
            pointer_3 = pointer_2;
            value_17 = value_16;
            value_18 = (uint32)(value_8 - value_14 - 4);
            if ((uint32)value_18 >= 0x1F) {
                value_20 = value_18 + 1;
                LOW32(vector_13.m256_f32[0]) = value_10;
                LOW32(vector_13.m256_f32[1]) = value_10;
                LOW32(vector_13.m256_f32[2]) = value_10;
                LOW32(vector_13.m256_f32[3]) = value_10;
                LOW32(vector_13.m256_f32[4]) = value_10;
                LOW32(vector_13.m256_f32[5]) = value_10;
                LOW32(vector_13.m256_f32[6]) = value_10;
                LOW32(vector_13.m256_f32[7]) = value_10;
                vector_14.m256_f32[0] = amount_5 / (float)(amount_11 - amount_10);
                vector_14.m256_f32[1] = vector_14.m256_f32[0];
                vector_14.m256_f32[2] = vector_14.m256_f32[0];
                vector_14.m256_f32[3] = vector_14.m256_f32[0];
                vector_14.m256_f32[4] = vector_14.m256_f32[0];
                vector_14.m256_f32[5] = vector_14.m256_f32[0];
                vector_14.m256_f32[6] = vector_14.m256_f32[0];
                vector_14.m256_f32[7] = vector_14.m256_f32[0];
                value_21 = value_20 & 0xFFFFFFFFFFFFFFE0LL;
                value_29 = (value_20 & 0xFFFFFFFFFFFFFFE0LL) + value_17;
                value_22 = 0;
                value_23 = value_12 + 4 * value_17 + 4 * value_11 + 96;
                do {
                    vector_15 = (Vec256)v256_fmadd231ps(*(Vec256 *)(value_23 + 4 * value_22 - 64), vector_13, vector_14);
                    vector_16 = (Vec256)v256_fmadd231ps(*(Vec256 *)(value_23 + 4 * value_22 - 32), vector_13, vector_14);
                    vector_17 = (Vec256)v256_fmadd231ps(*(Vec256 *)(value_23 + 4 * value_22), vector_13, vector_14);
                    *(Vec256 *)(value_23 + 4 * value_22 - 96) =
                        v256_fmadd231ps(*(Vec256 *)(value_23 + 4 * value_22 - 96), vector_13, vector_14);
                    *(Vec256 *)(value_23 + 4 * value_22 - 64) = vector_15;
                    *(Vec256 *)(value_23 + 4 * value_22 - 32) = vector_16;
                    *(Vec256 *)(value_23 + 4 * value_22) = vector_17;
                    value_22 += 32;
                } while (value_21 != value_22);
                vector_1 = vector_18;
                amount_5 = *(float *)&int_16c594;
                pointer_2 = pointer_3;
                value_1 = value_28;
                value_3 = value_27;
                value_24 = value_20 == value_21;
                value_19 = value_29;
                if (value_24)
                    goto LABEL_32;
            } else {
                value_19 = value_17;
                pointer_2 = pointer_3;
                value_3 = value_27;
            }
            value_25 = 4 * value_11 + 4 * value_19 + value_12;
            value_26 = 0;
            do {
                *(float *)(value_25 + 4 * value_26) = (float)(*(float *)&value_10 * amount_13) + *(float *)(value_25 + 4 * value_26);
                ++value_26;
            } while (value_8 + ~(uint32)value_19 != (uint32)value_26);
        }
    LABEL_32:
        amount_14 = (float)((float)(value_8 - value_14 - 3) * amount_13) + amount_15;
        goto LABEL_33;
    }
LABEL_34:
    result = pointer_4;
    *pointer_4 = arg_1;
    return result;
}

// Prepares per-contour data for outlining a path with a line width.
uint64 stroke_path_outline(uint64 *pointer_1, int64 arg_1, float amount_1, float amount_2) {
    int64 value_1, value_4, value_6;
    uint64 value_2, result, value_5;
    uint32 value_3, value_7;
    float amount_3, amount_4;
    uint32 *buffer_1[5];

    amount_3 = amount_1;
    amount_4 = amount_2;
    value_6 = arg_1;
    value_7 = 0;
    buffer_1[0] = &value_7;
    buffer_1[1] = (uint32 *)pointer_1;
    buffer_1[2] = (uint32 *)&value_6;
    buffer_1[3] = (uint32 *)&amount_3;
    buffer_1[4] = (uint32 *)&amount_4;
    value_1 = pointer_1[3];
    if (pointer_1[4] == value_1) {
        result = 0;
    } else {
        value_2 = 0;
        do {
            value_3 = *(uint32 *)(value_1 + 4 * value_2);
            value_4 = *(uint64 *)(pointer_1[6] + 8 * (value_2 >> 6));
            stroke_contours_up_to(buffer_1, value_3, _bittest64(&value_4, value_2));
            value_1 = pointer_1[3];
            ++value_2;
        } while (value_2 < (pointer_1[4] - value_1) >> 2);
        result = value_7;
    }
    value_5 = (int64)(pointer_1[1] - *pointer_1) >> 3;
    if (value_5 > result)
        return (uint64)stroke_contours_up_to(buffer_1, value_5, 0);
    return result;
}

// Probably: processes further contours of the outline up to a given index.
uint32 *stroke_contours_up_to(uint32 **pointer_1, uint32 arg_1, int arg_2) {
    uint64 value_1, value_6, value_10, value_13, value_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8;
    int value_2, value_3, value_4, value_5, value_12, value_14;
    double amount_1, amount_2;
    uint32 value_7, value_15;
    int64 value_8;
    Vec128 vector_1, vector_4, vector_6, vector_9;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    int32 value_9;
    Vec256 vector_2;
    Vec256 vector_3, vector_5, vector_7, vector_8, vector_10;
    int64 value_11;
    uint32 *result;
    uint32 *pointer_2;
    double ***pointer_3;
    double **pointer_4;
    double **pointer_5;
    uint32 **pointer_6;
    float buffer_1[11];

    result = *pointer_1;
    value_14 = arg_2;
    value_1 = *result;
    if ((uint32)value_1 < arg_1) {
        value_15 = arg_1;
        pointer_6 = pointer_1;
        value_13 = arg_1;
        value_12 = int_16c9d8;
        do {
            pointer_2 = pointer_1[1];
            pointer_3 = (double ***)pointer_1[2];
            value_16 = value_1;
            pointer_4 = *pointer_3;
            wide_1 = *(uint64 *)(*(uint64 *)pointer_2 + 8 * value_1);
            value_2 = 1;
            wide_2 = *pointer_1[4];
            wide_5 = *pointer_1[3];
            wide_7 = wide_1;
            wide_6 = wide_2;
            value_3 = (int)(float)(sqrtf((float)(AS_FLOAT(wide_5 & value_12) + AS_FLOAT(wide_2 & value_12)) * *(float *)&int_16c688) *
                                   *(float *)&web_pages_int_16c978);
            LOW32(wide_3) = DWORD1(wide_1);
            *(uint64 *)((char *)&wide_3 + 4) = JOIN64(HIGH32(wide_1), DWORD1(wide_1));
            HIGH32(wide_3) = HIGH32(wide_1);
            wide_8 = wide_3;
            if (value_3 >= 2)
                value_2 = value_3;
            value_4 = 4 * value_2 + 4;
            if (value_3 >= 23)
                value_4 = 96;
            if (value_4 > 0) {
                amount_13 = (float)value_4;
                compute_sincos_floats(&amount_10, &amount_11, 0.0 / (float)value_4);
                *(float *)&amount_1 = (float)(amount_10 * 0.0) + (float)((float)(*(float *)&wide_5 * amount_11) + *(float *)&wide_7);
                *((float *)&amount_1 + 1) = (float)(amount_10 * *(float *)&wide_6) + (float)((float)(0.0 * amount_11) + *(float *)&wide_8);
                path_move_to(pointer_4, amount_1);
                value_5 = 1;
                do {
                    compute_sincos_floats(buffer_1, &amount_12, (float)((float)value_5 * *(float *)&web_pages_int_16c568) / amount_13);
                    *(float *)&amount_2 = (float)(buffer_1[0] * 0.0) + (float)((float)(*(float *)&wide_5 * amount_12) + *(float *)&wide_7);
                    *((float *)&amount_2 + 1) =
                        (float)(buffer_1[0] * *(float *)&wide_6) + (float)((float)(0.0 * amount_12) + *(float *)&wide_8);
                    push_path_point(pointer_4, amount_2);
                    ++value_5;
                } while (value_4 != value_5);
            }
            close_path_contour((int64 *)pointer_4);
            value_6 = value_13;
            pointer_1 = pointer_6;
            value_1 = value_16 + 1;
            if (value_16 + 1 >= value_13 && !(uint8)value_14)
                break;
            value_7 = value_16 + 1;
            if (value_1 >= value_13)
                value_7 = **pointer_6;
            value_8 = *(uint64 *)pointer_6[1];
            vector_1 = (Vec128)*pointer_6[3];
            amount_3 = *(float *)(value_8 + 8LL * value_7 + 4);
            amount_4 = (float)(*(float *)(value_8 + 8LL * value_7) - *(float *)&wide_7) / vector_1.m128_f32[0];
            amount_5 = (float)(amount_3 - *(float *)&wide_8) / *(float *)pointer_6[4];
            *(float *)&value_9 = sqrtf((float)(amount_4 * amount_4) + (float)(amount_5 * amount_5));
            if (*(float *)&int_16c9ac <= *(float *)&value_9) {
                vector_1.m128_i32[1] = *pointer_6[4];
                *(uint64 *)&wide_4 = wide_7;
                DWORD2(wide_4) = *(uint32 *)(value_8 + 8LL * value_7);
                ++value_16;
                *((float *)&wide_4 + 3) = amount_3;
                *(uint128 *)vector_2.m256i_i8 = wide_4;
                vector_2.m256i_i64[2] = 0;
                vector_2.m256i_i64[3] = 0;
                vector_3 = (Vec256)v256_permpd(vector_2, 20);
                amount_6 = amount_4;
                LOW32(value_10) = LOW32(amount_5) ^ int_16c7a0;
                *((float *)&value_10 + 1) = amount_6;
                vector_4.m128_i32[0] = value_9;
                vector_4.m128_i32[1] = value_9;
                vector_4.m128_i32[2] = value_9;
                vector_4.m128_i32[3] = value_9;
                *(uint64 *)vector_5.m256_f32 = v_mulps(vector_1, v_divps((Vec128)value_10, vector_4)).m128_u64[0];
                *(uint64 *)&vector_5.m256_f32[2] = *(uint64 *)vector_5.m256_f32;
                *(uint64 *)&vector_5.m256_f32[4] = *(uint64 *)vector_5.m256_f32;
                *(uint64 *)&vector_5.m256_f32[6] = *(uint64 *)vector_5.m256_f32;
                vector_7 = v256_addps(vector_3, vector_5);
                vector_6 = *(Vec128 *)vector_7.m256_f32;
                vector_8 = v256_subps(vector_3, vector_5);
                vector_9 = *(Vec128 *)&vector_8.m256_f32[4];
                vector_4.m128_f32[0] = v_shufps(vector_6, vector_6, 255).m128_f32[0];
                vector_10 = v256_blendps(vector_7, vector_8, 240);
                amount_7 = *(float *)v_shufpd((Vec128)vector_6, (Vec128)vector_6, 1).m128d_f64;
                pointer_5 = *(double ***)pointer_6[2];
                amount_8 = *(float *)v_shufpd((Vec128)vector_9, (Vec128)vector_9, 1).m128d_f64;
                amount_9 = v_shufps(vector_9, vector_9, 255).m128_f32[0];
                vector_9.m128_f32[0] =
                    (float)((float)((float)((float)((float)(vector_6.m128_f32[0] * vector_4.m128_f32[0]) -
                                                    (float)(vector_6.m128_f32[1] * amount_7)) +
                                            0.0) +
                                    (float)((float)(vector_9.m128_f32[1] * amount_7) -
                                            (float)(vector_4.m128_f32[0] * vector_9.m128_f32[0]))) +
                            (float)((float)(amount_9 * vector_9.m128_f32[0]) - (float)(vector_9.m128_f32[1] * amount_8))) +
                    (float)((float)(amount_8 * vector_6.m128_f32[1]) - (float)(amount_9 * vector_6.m128_f32[0]));
                value_11 = vector_9.m128_f32[0] < 0.0;
                path_move_to(pointer_5, *(double *)&vector_10.m256_f32[6 * value_11]);
                push_path_point(pointer_5, *(double *)&vector_10.m256_f32[2 * value_11 + 2]);
                push_path_point(pointer_5, *(double *)&vector_10.m256_f32[2 * (2 - value_11)]);
                push_path_point(pointer_5, *(double *)&vector_10.m256_f32[6 * (vector_9.m128_f32[0] >= 0.0)]);
                close_path_contour((int64 *)pointer_5);
                value_6 = value_13;
                value_1 = value_16;
                pointer_1 = pointer_6;
            }
        } while (value_1 != value_6);
        result = *pointer_1;
        arg_1 = value_15;
    }
    *result = arg_1;
    return result;
}

// Parses SVG path text into path contours and draws it.
uint64 parse_svg_path(int64 arg_1, float *pointer_1, int64 arg_2, double amount_1) {
    uint64 result, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_11, value_12, value_13, value_14, value_15,
        value_16;
    uint64 value_17, value_18, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_35, value_36;
    int64 value_1, value_28, value_37;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67,
        vector_68, vector_69, vector_70;
    Vec128 vector_71, vector_72, vector_73, vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81,
        vector_82, vector_83, vector_84;
    Vec128 vector_85, vector_86, vector_87, vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95,
        vector_96, vector_97, vector_98;
    Vec128 vector_99;
    int value_2, value_10, value_29, value_30, value_31, value_32, value_33, value_34, value_38, value_39, value_41, value_42, value_43,
        value_44;
    int value_46, value_47, value_48, value_49, value_50, value_51, value_52, value_53, value_54, value_57;
    bool svg_number, svg_number_2, svg_number_3, svg_number_4, svg_number_5, svg_number_6, svg_number_7, svg_number_8, svg_number_9,
        value_19, value_20, svg_number_10, svg_number_11, svg_number_12;
    bool svg_number_13, svg_number_14;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26,
        amount_27, amount_28, amount_29;
    int32 value_40, value_55, value_56;
    int128 wide_1, wide_2;
    char value_45;
    double **pointer_2;
    uint8 *pointer_3;
    float *pointer_4;
    double **pointer_5;
    float *pointer_6;
    uint8 *pointer_7;
    float *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    uint8 *pointer_15;
    uint8 *pointer_16;
    uint8 *pointer_17;
    uint8 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    float *pointer_21;
    uint8 *pointer_22;
    float buffer_1[11];

    if ((*(uint8 *)arg_1 & 1) != 0)
        pointer_3 = *(uint8 **)(arg_1 + 16);
    else
        pointer_3 = (uint8 *)(arg_1 + 1);
    result = 0;
    value_1 = 0x100100003600LL;
    vector_1 = AS(Vec128, 0u);
    value_2 = 0;
    pointer_22 = pointer_3;
    vector_92 = AS(Vec128, 0u);
    vector_93 = AS(Vec128, 0u);
    while (1) {
        while (1) {
            value_3 = *pointer_3;
            if (value_3 > 0x2C)
                goto LABEL_9;
            if (!_bittest64(&value_1, value_3))
                break;
            pointer_22 = ++pointer_3;
        }
        if (!*pointer_3)
            return result;
    LABEL_9:
        if ((uint8)((value_3 | 0x20) - 97) <= 0x19u) {
            pointer_22 = pointer_3 + 1;
            value_2 = *pointer_3++;
        LABEL_14:
            vector_2 = vector_1;
            if ((char)value_2 < 97)
                vector_2 = AS(Vec128, 0u);
            LOW32(pointer_2) = value_2;
            LOW8(pointer_2) = value_2 | 0x20;
            value_57 = value_2;
            switch ((uint8)value_2 | 0x20) {
            case 'a':
                while (1) {
                    value_4 = *pointer_3++;
                    if (value_4 > 0x2C || !_bittest64(&value_1, value_4))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                vector_97 = vector_1;
                buffer_1[0] = 0.0;
                svg_number_5 = parse_svg_number(&pointer_22, buffer_1);
                pointer_11 = pointer_22;
                if (!svg_number_5 && *pointer_22)
                    pointer_11 = ++pointer_22;
                vector_96 = (Vec128)LOW32(buffer_1[0]);
                while (1) {
                    value_15 = *pointer_11++;
                    if (value_15 > 0x2C || !_bittest64(&value_1, value_15))
                        break;
                    pointer_22 = pointer_11;
                }
                buffer_1[0] = 0.0;
                svg_number_6 = parse_svg_number(&pointer_22, buffer_1);
                pointer_12 = pointer_22;
                if (!svg_number_6 && *pointer_22)
                    pointer_12 = ++pointer_22;
                vector_94 = (Vec128)LOW32(buffer_1[0]);
                while (1) {
                    value_16 = *pointer_12++;
                    if (value_16 > 0x2C || !_bittest64(&value_1, value_16))
                        break;
                    pointer_22 = pointer_12;
                }
                buffer_1[0] = 0.0;
                svg_number_7 = parse_svg_number(&pointer_22, buffer_1);
                pointer_13 = pointer_22;
                if (!svg_number_7 && *pointer_22)
                    pointer_13 = ++pointer_22;
                amount_22 = (float)(*(float *)&int_16c96c * buffer_1[0]) / *(float *)&int_16c8c0;
                while (2) {
                    value_17 = *pointer_13;
                    if (value_17 > 0x2C)
                        goto LABEL_126;
                    if (_bittest64(&value_1, value_17)) {
                        pointer_22 = ++pointer_13;
                        continue;
                    }
                    break;
                }
                if (*pointer_13) {
                LABEL_126:
                    pointer_2 = (double **)arg_2;
                    pointer_22 = pointer_13 + 1;
                    value_20 = *pointer_13++ == 49;
                    value_19 = value_20;
                } else {
                    pointer_2 = (double **)arg_2;
                    value_19 = 0;
                }
                while (2) {
                    value_21 = *pointer_13;
                    if (value_21 > 0x2C)
                        goto LABEL_132;
                    if (_bittest64(&value_1, value_21)) {
                        pointer_22 = ++pointer_13;
                        continue;
                    }
                    break;
                }
                if (*pointer_13) {
                LABEL_132:
                    pointer_22 = pointer_13 + 1;
                    LOW8(pointer_13) = *pointer_13 == 49;
                    LOW32(pointer_21) = (uint32)pointer_13;
                    pointer_13 = pointer_22;
                } else {
                    LOW32(pointer_21) = 0;
                }
                while (1) {
                    value_22 = *pointer_13++;
                    if (value_22 > 0x2C || !_bittest64(&value_1, value_22))
                        break;
                    pointer_22 = pointer_13;
                }
                buffer_1[0] = 0.0;
                svg_number_10 = parse_svg_number(&pointer_22, buffer_1);
                pointer_16 = pointer_22;
                if (!svg_number_10 && *pointer_22)
                    pointer_16 = ++pointer_22;
                vector_98.m128_f32[0] = buffer_1[0];
                while (1) {
                    value_23 = *pointer_16++;
                    if (value_23 > 0x2C || !_bittest64(&value_1, value_23))
                        break;
                    pointer_22 = pointer_16;
                }
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_29.m128_i32[0] = vector_99.m128_i32[1];
                *(uint64 *)((char *)vector_29.m128_u64 + 4) = JOIN64(vector_99.m128_u32[3], vector_99.m128_u32[1]);
                vector_29.m128_i32[3] = vector_99.m128_i32[3];
                vector_30 = vector_29;
                vector_30.m128_f32[0] = vector_99.m128_f32[1] + buffer_1[0];
                vector_31 = vector_99;
                vector_31.m128_f32[0] = vector_99.m128_f32[0] + vector_98.m128_f32[0];
                vector_99 = vector_31;
                vector_31.m128_i32[1] = vector_30.m128_i32[0];
                vector_98 = vector_30;
                vector_95 = vector_31;
                if (vector_96.m128_f32[0] == *(float *)&int_16c598 || vector_94.m128_f32[0] == *(float *)&int_16c598 ||
                    (amount_2 = vector_97.m128_f32[1], vector_97.m128_f32[0] == vector_99.m128_f32[0]) &&
                        vector_97.m128_f32[1] == vector_98.m128_f32[0]) {
                    vector_32.m128_i32[0] = vector_98.m128_i32[0];
                    vector_32.m128_i32[1] = vector_98.m128_i32[0];
                    vector_32.m128_i32[2] = vector_98.m128_i32[0];
                    vector_32.m128_i32[3] = vector_98.m128_i32[0];
                    vector_33.m128_i32[0] = vector_99.m128_i32[0];
                    vector_33.m128_i32[1] = vector_99.m128_i32[0];
                    vector_33.m128_i32[2] = vector_99.m128_i32[0];
                    vector_33.m128_i32[3] = vector_99.m128_i32[0];
                    arg_2 = (int64)pointer_2;
                    push_path_point(pointer_2, *(double *)v_addps((Vec128) * ((uint64 *)pointer_1 + 2),
                                                                  v_fmadd213ps(vector_33, (Vec128) * (uint64 *)pointer_1,
                                                                               v_mulps(vector_32, (Vec128) * ((uint64 *)pointer_1 + 1))))
                                                    .m128_u64);
                    LOW8(pointer_2) = 97;
                } else {
                    value_53 = int_16c9d8;
                    value_55 = int_16c9d8 & vector_96.m128_i32[0];
                    value_56 = int_16c9d8 & vector_94.m128_i32[0];
                    compute_sincos_floats(&amount_24, &amount_25, amount_22);
                    vector_78 = (Vec128)LOW32(amount_24);
                    amount_18 = amount_24;
                    amount_23 = amount_25;
                    vector_79.m128_f32[0] = (float)(amount_2 - vector_98.m128_f32[0]) * *(float *)&int_16c700;
                    vector_79.m128_f32[1] = vector_79.m128_f32[0];
                    vector_79.m128_f32[2] = vector_79.m128_f32[0];
                    vector_79.m128_f32[3] = vector_79.m128_f32[0];
                    vector_80 = vector_96;
                    vector_78.m128_f32[1] = amount_25;
                    vector_80.m128_i32[1] = vector_94.m128_i32[0];
                    vector_81 = v_mulps(vector_78, vector_79);
                    vector_82 = (Vec128)LOW32(amount_25);
                    vector_82.m128_i32[1] = LOW32(amount_24) ^ int_16c7a0;
                    vector_83.m128_f32[0] = (float)(vector_97.m128_f32[0] - vector_99.m128_f32[0]) * *(float *)&int_16c700;
                    vector_83.m128_f32[1] = vector_83.m128_f32[0];
                    vector_83.m128_f32[2] = vector_83.m128_f32[0];
                    vector_83.m128_f32[3] = vector_83.m128_f32[0];
                    value_54 = LOW32(amount_24) ^ int_16c7a0;
                    vector_84 = v_fmadd213ps(vector_83, vector_82, vector_81);
                    LOW32(wide_1) = vector_84.m128_i32[1];
                    *(uint64 *)((char *)&wide_1 + 4) = JOIN64(vector_84.m128_u32[3], vector_84.m128_u32[1]);
                    HIGH32(wide_1) = vector_84.m128_i32[3];
                    vector_85 = v_divps(v_mulps(vector_84, vector_84), v_mulps(vector_80, vector_80));
                    vector_85.m128_f32[0] = vector_85.m128_f32[0] + vector_85.m128_f32[1];
                    vector_86 = vector_85;
                    vector_86.m128_i32[0] = sqrtf(vector_85.m128_f32[0]);
                    vector_80.m128_i32[0] = int_16c594;
                    vector_80.m128_i32[1] = int_16c594;
                    vector_80.m128_i32[2] = int_16c594;
                    vector_80.m128_i32[3] = int_16c594;
                    vector_85.m128_f32[0] = v_blendvps(vector_80, vector_86, v_cmpltss((Vec128)(uint32)int_16c594, vector_85)).m128_f32[0];
                    vector_80.m128_f32[0] = vector_85.m128_f32[0] * *(float *)&value_56;
                    vector_85.m128_f32[0] = vector_85.m128_f32[0] * *(float *)&value_55;
                    vector_96.m128_i32[0] = vector_80.m128_i32[0];
                    amount_11 = vector_85.m128_f32[0] * vector_85.m128_f32[0];
                    vector_94.m128_i32[0] = vector_85.m128_i32[0];
                    amount_12 = (float)(vector_84.m128_f32[1] *
                                        (float)(vector_84.m128_f32[1] * (float)(vector_85.m128_f32[0] * vector_85.m128_f32[0]))) +
                                (float)(vector_84.m128_f32[0] *
                                        (float)(vector_84.m128_f32[0] * (float)(vector_80.m128_f32[0] * vector_80.m128_f32[0])));
                    amount_13 = 0.0;
                    if (amount_12 > 0.0)
                        amount_13 = sqrtf(maxf(
                            (float)((float)(vector_96.m128_f32[0] * (float)(vector_96.m128_f32[0] * amount_11)) - amount_12) / amount_12,
                            *(float *)&int_16c598));
                    LOW32(wide_2) = int_16c7a0;
                    DWORD1(wide_2) = int_16c7a0;
                    DWORD2(wide_2) = int_16c7a0;
                    HIGH32(wide_2) = int_16c7a0;
                    value_45 = (char)pointer_21;
                    if ((uint8)pointer_21 == value_19)
                        LOW32(amount_13) ^= int_16c7a0;
                    arg_2 = (int64)pointer_2;
                    amount_29 = (float)(*(float *)&wide_1 * (float)(vector_94.m128_f32[0] * amount_13)) / vector_96.m128_f32[0];
                    amount_28 = (float)(vector_84.m128_f32[0] * (float)(vector_96.m128_f32[0] * AS_FLOAT(LOW32(amount_13) ^ int_16c7a0))) /
                                vector_94.m128_f32[0];
                    amount_14 = (float)(*(float *)&wide_1 - amount_28) / vector_96.m128_f32[0];
                    import_thunk_math_1c8();
                    amount_19 = amount_14;
                    vector_87 = (Vec128)(wide_2 ^ wide_1);
                    vector_87.m128_f32[0] = (float)(AS_FLOAT(wide_2 ^ wide_1) - amount_28) / vector_96.m128_f32[0];
                    import_thunk_math_1c8();
                    vector_88 = vector_87;
                    vector_88.m128_f32[0] = vector_87.m128_f32[0] - amount_19;
                    if (value_45) {
                        vector_89 = vector_88;
                        vector_89.m128_f32[0] = vector_88.m128_f32[0] + *(float *)&web_pages_int_16c568;
                        vector_88 = v_blendvps(vector_88, vector_89, v_cmpltss(vector_88, (Vec128)(uint32)int_16c598));
                    }
                    amount_15 = vector_97.m128_f32[0];
                    if (!value_45)
                        vector_88 = v_blendvps(vector_88, vector_88, v_cmpnltss((Vec128)0, vector_88));
                    value_46 = 1;
                    pointer_21 = pointer_1;
                    vector_97 = vector_88;
                    amount_21 = (float)((float)(amount_15 + vector_99.m128_f32[0]) * *(float *)&int_16c700) +
                                (float)((float)(amount_23 * amount_29) + (float)(amount_28 * *(float *)&value_54));
                    amount_20 = (float)((float)(amount_2 + vector_98.m128_f32[0]) * *(float *)&int_16c700) +
                                (float)((float)(amount_29 * amount_18) + (float)(amount_23 * amount_28));
                    amount_16 = (float)(*pointer_1 * pointer_1[3]) - (float)(pointer_1[2] * pointer_1[1]);
                    value_47 = 1;
                    value_48 = (int)(float)(sqrtf((float)(vector_94.m128_f32[0] + vector_96.m128_f32[0]) *
                                                  sqrtf(AS_FLOAT(LOW32(amount_16) & value_53))) *
                                            *(float *)&web_pages_int_16c978);
                    if (value_48 >= 2)
                        value_46 = value_48;
                    value_49 = value_46 + 1;
                    if (value_48 >= 23)
                        value_49 = 24;
                    value_50 = (int)(float)((float)((float)(AS_FLOAT(vector_88.m128_i32[0] & value_53) / *(float *)&web_pages_int_16c568) *
                                                    *(float *)&int_16c7a8) *
                                            (float)value_49);
                    if (value_50 < 3)
                        value_50 = 2;
                    amount_17 = (float)value_50;
                    value_51 = -value_50;
                    amount_29 = amount_17;
                    do {
                        vector_90.m128_i32[0] = vector_98.m128_i32[0];
                        vector_91.m128_i32[0] = vector_99.m128_i32[0];
                        if (value_47 + value_51) {
                            compute_sincos_floats(&amount_26, &amount_27,
                                                  (float)((float)((float)value_47 * vector_97.m128_f32[0]) / amount_29) + amount_19);
                            vector_91.m128_f32[0] = (float)((float)(vector_96.m128_f32[0] * amount_26) * *(float *)&value_54) +
                                                    (float)((float)(amount_23 * (float)(vector_94.m128_f32[0] * amount_27)) + amount_21);
                            vector_90.m128_f32[0] = (float)(amount_23 * (float)(vector_96.m128_f32[0] * amount_26)) +
                                                    (float)((float)((float)(vector_94.m128_f32[0] * amount_27) * amount_18) + amount_20);
                        }
                        vector_90.m128_i32[1] = vector_90.m128_i32[0];
                        vector_90.m128_i32[2] = vector_90.m128_i32[0];
                        vector_90.m128_i32[3] = vector_90.m128_i32[0];
                        vector_91.m128_i32[1] = vector_91.m128_i32[0];
                        vector_91.m128_i32[2] = vector_91.m128_i32[0];
                        vector_91.m128_i32[3] = vector_91.m128_i32[0];
                        push_path_point((double **)arg_2,
                                        *(double *)v_addps((Vec128) * ((uint64 *)pointer_21 + 2),
                                                           v_fmadd213ps(vector_91, (Vec128) * (uint64 *)pointer_21,
                                                                        v_mulps(vector_90, (Vec128) * ((uint64 *)pointer_21 + 1))))
                                             .m128_u64);
                        value_52 = value_51 + value_47 + 1;
                        LOW8(pointer_2) = 97;
                        ++value_47;
                    } while (value_52 != 1);
                LABEL_216:
                    pointer_1 = pointer_21;
                }
                vector_1 = vector_95;
                value_2 = value_57;
                goto LABEL_218;
            case 'c':
                while (1) {
                    value_6 = *pointer_3++;
                    if (value_6 > 0x2C || !_bittest64(&value_1, value_6))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                buffer_1[0] = 0.0;
                svg_number_2 = parse_svg_number(&pointer_22, buffer_1);
                pointer_9 = pointer_22;
                if (!svg_number_2 && *pointer_22)
                    pointer_9 = ++pointer_22;
                vector_98 = (Vec128)LOW32(buffer_1[0]);
                while (1) {
                    value_12 = *pointer_9++;
                    if (value_12 > 0x2C || !_bittest64(&value_1, value_12))
                        break;
                    pointer_22 = pointer_9;
                }
                buffer_1[0] = 0.0;
                svg_number_3 = parse_svg_number(&pointer_22, buffer_1);
                pointer_3 = pointer_22;
                if (svg_number_3) {
                    vector_2 = vector_99;
                } else {
                    vector_2 = vector_99;
                    if (*pointer_22)
                        pointer_3 = ++pointer_22;
                }
                vector_36 = vector_98;
                vector_36.m128_f32[1] = buffer_1[0];
                vector_1 = v_addps(vector_2, vector_36);
                goto LABEL_160;
            case 'h':
                while (1) {
                    value_5 = *pointer_3++;
                    if (value_5 > 0x2C || !_bittest64(&value_1, value_5))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                vector_97 = vector_1;
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_8 = (Vec128) * (uint64 *)pointer_1;
                vector_9.m128_f32[0] = vector_99.m128_f32[0] + buffer_1[0];
                vector_9.m128_f32[1] = vector_99.m128_f32[0] + buffer_1[0];
                vector_9.m128_f32[2] = vector_99.m128_f32[0] + buffer_1[0];
                vector_9.m128_f32[3] = vector_99.m128_f32[0] + buffer_1[0];
                vector_10.m128_i32[0] = vector_97.m128_i32[1];
                *(uint64 *)((char *)vector_10.m128_u64 + 4) = JOIN64(vector_97.m128_u32[3], vector_97.m128_u32[1]);
                vector_10.m128_i32[3] = vector_97.m128_i32[3];
                vector_11 = v_mulps(vector_10, (Vec128) * ((uint64 *)pointer_1 + 1));
                vector_12 = (Vec128) * ((uint64 *)pointer_1 + 2);
                vector_95 = v_blendps(vector_97, vector_9, 1);
                push_path_point((double **)arg_2, *(double *)v_addps(vector_12, v_fmadd231ps(vector_11, vector_9, vector_8)).m128_u64);
                vector_1 = vector_95;
                value_2 = value_57;
                LOW8(pointer_2) = 104;
                goto LABEL_218;
            case 'l':
                vector_1 = vector_2;
                goto LABEL_36;
            case 'm':
                while (1) {
                    value_7 = *pointer_3++;
                    if (value_7 > 0x2C || !_bittest64(&value_1, value_7))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                buffer_1[0] = 0.0;
                svg_number_4 = parse_svg_number(&pointer_22, buffer_1);
                pointer_10 = pointer_22;
                if (!svg_number_4 && *pointer_22)
                    pointer_10 = ++pointer_22;
                vector_98 = (Vec128)LOW32(buffer_1[0]);
                while (1) {
                    value_13 = *pointer_10++;
                    if (value_13 > 0x2C || !_bittest64(&value_1, value_13))
                        break;
                    pointer_22 = pointer_10;
                }
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_13 = vector_98;
                vector_14 = (Vec128) * ((uint64 *)pointer_1 + 1);
                vector_15 = (Vec128) * (uint64 *)pointer_1;
                vector_13.m128_f32[1] = buffer_1[0];
                vector_16 = v_addps(vector_13, vector_99);
                vector_17.m128_i32[0] = vector_16.m128_i32[1];
                *(uint64 *)((char *)vector_17.m128_u64 + 4) = JOIN64(vector_16.m128_u32[3], vector_16.m128_u32[1]);
                vector_17.m128_i32[3] = vector_16.m128_i32[3];
                vector_93 = vector_16;
                vector_16.m128_i32[1] = vector_16.m128_i32[0];
                vector_16.m128_i32[2] = vector_16.m128_i32[0];
                vector_16.m128_i32[3] = vector_16.m128_i32[0];
                path_move_to(arg_2, *(double *)v_addps((Vec128) * ((uint64 *)pointer_1 + 2),
                                                       v_fmadd213ps(vector_16, vector_15, v_mulps(vector_17, vector_14)))
                                         .m128_u64);
                vector_1 = vector_93;
                value_2 = value_57;
                LOW8(pointer_2) = 109;
                goto LABEL_218;
            case 'q':
                while (1) {
                    value_8 = *pointer_3++;
                    if (value_8 > 0x2C || !_bittest64(&value_1, value_8))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                buffer_1[0] = 0.0;
                svg_number_8 = parse_svg_number(&pointer_22, buffer_1);
                pointer_15 = pointer_22;
                if (!svg_number_8 && *pointer_22)
                    pointer_15 = ++pointer_22;
                while (1) {
                    value_18 = *pointer_15++;
                    if (value_18 > 0x2C || !_bittest64(&value_1, value_18))
                        break;
                    pointer_22 = pointer_15;
                }
                vector_98 = (Vec128)LOW32(buffer_1[0]);
                buffer_1[0] = 0.0;
                svg_number_9 = parse_svg_number(&pointer_22, buffer_1);
                pointer_3 = pointer_22;
                if (svg_number_9) {
                    vector_2 = vector_99;
                    vector_27 = vector_98;
                } else {
                    vector_2 = vector_99;
                    vector_27 = vector_98;
                    if (*pointer_22)
                        pointer_3 = ++pointer_22;
                }
                vector_27.m128_f32[1] = buffer_1[0];
                vector_1 = v_addps(vector_2, vector_27);
                goto LABEL_197;
            case 's':
                if ((result & 0xEF) == 0x63) {
                    vector_26.m128_i32[0] = int_16c738;
                    vector_26.m128_i32[1] = int_16c738;
                    vector_26.m128_i32[2] = int_16c738;
                    vector_26.m128_i32[3] = int_16c738;
                    vector_1 = v_fmsub213ps(vector_26, vector_1, vector_92);
                }
            LABEL_160:
                while (1) {
                    value_24 = *pointer_3++;
                    if (value_24 > 0x2C || !_bittest64(&value_1, value_24))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                vector_97 = vector_1;
                buffer_1[0] = 0.0;
                svg_number_11 = parse_svg_number(&pointer_22, buffer_1);
                pointer_17 = pointer_22;
                if (!svg_number_11 && *pointer_22)
                    pointer_17 = ++pointer_22;
                while (1) {
                    value_25 = *pointer_17++;
                    if (value_25 > 0x2C || !_bittest64(&value_1, value_25))
                        break;
                    pointer_22 = pointer_17;
                }
                vector_98.m128_f32[0] = buffer_1[0];
                buffer_1[0] = 0.0;
                svg_number_12 = parse_svg_number(&pointer_22, buffer_1);
                pointer_18 = pointer_22;
                if (svg_number_12) {
                    vector_37 = vector_99;
                    amount_3 = vector_98.m128_f32[0];
                } else {
                    vector_37 = vector_99;
                    amount_3 = vector_98.m128_f32[0];
                    if (*pointer_22)
                        pointer_18 = ++pointer_22;
                }
                vector_39.m128_i32[0] = vector_37.m128_i32[1];
                *(uint64 *)((char *)vector_39.m128_u64 + 4) = JOIN64(vector_37.m128_u32[3], vector_37.m128_u32[1]);
                vector_39.m128_i32[3] = vector_37.m128_i32[3];
                vector_38 = vector_39;
                vector_37.m128_f32[0] = vector_37.m128_f32[0] + amount_3;
                vector_94 = vector_39;
                vector_38.m128_f32[0] = vector_37.m128_f32[1] + buffer_1[0];
                vector_98 = vector_37;
                vector_96 = vector_38;
                while (1) {
                    value_26 = *pointer_18++;
                    if (value_26 > 0x2C || !_bittest64(&value_1, value_26))
                        break;
                    pointer_22 = pointer_18;
                }
                buffer_1[0] = 0.0;
                svg_number_13 = parse_svg_number(&pointer_22, buffer_1);
                pointer_19 = pointer_22;
                if (!svg_number_13 && *pointer_22)
                    pointer_19 = ++pointer_22;
                vector_40 = vector_98;
                vector_40.m128_i32[1] = vector_96.m128_i32[0];
                vector_95.m128_f32[0] = buffer_1[0];
                vector_92 = vector_40;
                while (1) {
                    value_27 = *pointer_19++;
                    if (value_27 > 0x2C || !_bittest64(&value_1, value_27))
                        break;
                    pointer_22 = pointer_19;
                }
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_41 = (Vec128) * ((uint64 *)pointer_1 + 1);
                vector_42 = (Vec128) * (uint64 *)pointer_1;
                vector_43 = (Vec128) * ((uint64 *)pointer_1 + 2);
                value_28 = AT(uint64, arg_2, 8);
                pointer_21 = pointer_1;
                value_29 = 1;
                value_30 = 1;
                vector_44 = vector_94;
                vector_44.m128_f32[0] = vector_94.m128_f32[0] + buffer_1[0];
                vector_45 = (Vec128)vector_95.m128_u32[0];
                vector_45.m128_f32[0] = vector_95.m128_f32[0] + vector_99.m128_f32[0];
                vector_46.m128_i32[0] = vector_97.m128_i32[1];
                *(uint64 *)((char *)vector_46.m128_u64 + 4) = JOIN64(vector_97.m128_u32[3], vector_97.m128_u32[1]);
                vector_46.m128_i32[3] = vector_97.m128_i32[3];
                vector_47.m128_i32[0] = vector_97.m128_i32[0];
                vector_47.m128_i32[1] = vector_97.m128_i32[0];
                vector_47.m128_i32[2] = vector_97.m128_i32[0];
                vector_47.m128_i32[3] = vector_97.m128_i32[0];
                vector_95 = vector_44;
                vector_48.m128_i32[0] = vector_96.m128_i32[0];
                vector_48.m128_i32[1] = vector_96.m128_i32[0];
                vector_48.m128_i32[2] = vector_96.m128_i32[0];
                vector_48.m128_i32[3] = vector_96.m128_i32[0];
                vector_49 = v_addps(vector_43, v_fmadd213ps(vector_47, vector_42, v_mulps(vector_46, vector_41)));
                vector_47.m128_i32[0] = vector_98.m128_i32[0];
                vector_47.m128_i32[1] = vector_98.m128_i32[0];
                vector_47.m128_i32[2] = vector_98.m128_i32[0];
                vector_47.m128_i32[3] = vector_98.m128_i32[0];
                vector_99 = vector_49;
                vector_50 = v_fmadd213ps(vector_47, vector_42, v_mulps(vector_48, vector_41));
                vector_48.m128_f32[0] = vector_94.m128_f32[0] + buffer_1[0];
                vector_48.m128_f32[1] = vector_94.m128_f32[0] + buffer_1[0];
                vector_48.m128_f32[2] = vector_94.m128_f32[0] + buffer_1[0];
                vector_48.m128_f32[3] = vector_94.m128_f32[0] + buffer_1[0];
                vector_51 = v_mulps(vector_48, vector_41);
                vector_41.m128_i32[0] = vector_45.m128_i32[0];
                vector_41.m128_i32[1] = vector_45.m128_i32[0];
                vector_41.m128_i32[2] = vector_45.m128_i32[0];
                vector_41.m128_i32[3] = vector_45.m128_i32[0];
                vector_52 = v_fmadd213ps(vector_41, vector_42, vector_51);
                vector_53 = v_addps(vector_43, vector_50);
                vector_42.m128_i32[0] = vector_53.m128_i32[0];
                vector_42.m128_i32[1] = vector_49.m128_i32[0];
                vector_98 = vector_53;
                vector_54 = v_addps(vector_43, vector_52);
                vector_55 = (Vec128) * (uint64 *)(value_28 - 8);
                vector_43.m128_i32[1] = vector_49.m128_i32[1];
                vector_43.m128_i32[0] = vector_53.m128_i32[1];
                vector_96 = vector_54;
                vector_51.m128_i32[0] = vector_49.m128_i32[0];
                vector_51.m128_i32[1] = vector_55.m128_i32[0];
                vector_94 = vector_55;
                vector_55.m128_i32[0] = vector_49.m128_i32[1];
                vector_56 = v_subps((Vec128)vector_51.m128_u64[0], (Vec128)vector_42.m128_u64[0]);
                vector_42.m128_i32[0] = int_16c9d8;
                vector_42.m128_i32[1] = int_16c9d8;
                vector_42.m128_i32[2] = int_16c9d8;
                vector_42.m128_i32[3] = int_16c9d8;
                vector_56.m128_u64[0] =
                    v_addps((Vec128)(*(uint128 *)&vector_56 & *(uint128 *)&vector_42),
                            (Vec128)(*(uint128 *)&PUT_DOWN(v_subps((Vec128)vector_55.m128_u64[0], (Vec128)vector_43.m128_u64[0])) &
                                     *(uint128 *)&vector_42))
                        .m128_u64[0];
                vector_57 = v_subps(vector_53, vector_54);
                value_31 = (int)(float)(sqrtf((float)(AS_FLOAT(vector_57.m128_i32[0] & int_16c9d8) +
                                                      v_shufps((Vec128)(*(uint128 *)&vector_57 & *(uint128 *)&vector_42),
                                                               (Vec128)(*(uint128 *)&vector_57 & *(uint128 *)&vector_42), 245)
                                                          .m128_f32[0]) +
                                              (float)(vector_56.m128_f32[0] + vector_56.m128_f32[1])) *
                                        *(float *)&web_pages_int_16c978);
                if (value_31 >= 2)
                    value_29 = value_31;
                value_32 = value_29 + 1;
                if (value_31 >= 23)
                    value_32 = 24;
                amount_4 = (float)value_32;
                value_33 = -value_32;
                vector_97.m128_f32[0] = amount_4;
                do {
                    amount_5 = (float)value_30 / vector_97.m128_f32[0];
                    amount_6 = (float)(*(float *)&int_16c594 - amount_5) * *(float *)&int_16c910;
                    vector_58.m128_f32[0] = (float)(*(float *)&int_16c594 - amount_5) *
                                            (float)((float)(*(float *)&int_16c594 - amount_5) * (float)(*(float *)&int_16c594 - amount_5));
                    vector_58.m128_f32[1] = vector_58.m128_f32[0];
                    vector_58.m128_f32[2] = vector_58.m128_f32[0];
                    vector_58.m128_f32[3] = vector_58.m128_f32[0];
                    vector_59.m128_f32[0] = amount_5 * (float)((float)(*(float *)&int_16c594 - amount_5) * amount_6);
                    amount_7 = amount_5 * (float)(amount_5 * amount_6);
                    vector_59.m128_f32[1] = vector_59.m128_f32[0];
                    vector_59.m128_f32[2] = vector_59.m128_f32[0];
                    vector_59.m128_f32[3] = vector_59.m128_f32[0];
                    vector_60.m128_f32[0] = amount_5 * (float)(amount_5 * amount_5);
                    vector_60.m128_i32[1] = vector_60.m128_i32[0];
                    vector_60.m128_i32[2] = vector_60.m128_i32[0];
                    vector_60.m128_i32[3] = vector_60.m128_i32[0];
                    vector_61 = v_fmadd132ps(vector_58, v_mulps(vector_59, vector_99), vector_94);
                    vector_59.m128_f32[0] = amount_7;
                    vector_59.m128_f32[1] = amount_7;
                    vector_59.m128_f32[2] = amount_7;
                    vector_59.m128_f32[3] = amount_7;
                    push_path_point((double **)arg_2,
                                    *(double *)v_fmadd132ps(vector_60, v_fmadd132ps(vector_59, vector_61, vector_98), vector_96).m128_u64);
                    value_34 = value_33 + value_30++ + 1;
                } while (value_34 != 1);
                pointer_1 = pointer_21;
                value_2 = value_57;
                vector_1 = vector_45;
                vector_1.m128_i32[1] = vector_95.m128_i32[0];
                goto LABEL_218;
            case 't':
                if ((uint8)result == 116 || (uint8)result == 113) {
                    vector_28.m128_i32[0] = int_16c738;
                    vector_28.m128_i32[1] = int_16c738;
                    vector_28.m128_i32[2] = int_16c738;
                    vector_28.m128_i32[3] = int_16c738;
                    vector_1 = v_fmsub213ps(vector_28, vector_1, vector_92);
                }
            LABEL_197:
                while (1) {
                    value_35 = *pointer_3++;
                    if (value_35 > 0x2C || !_bittest64(&value_1, value_35))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_99 = vector_2;
                vector_97 = vector_1;
                buffer_1[0] = 0.0;
                svg_number_14 = parse_svg_number(&pointer_22, buffer_1);
                pointer_20 = pointer_22;
                if (!svg_number_14 && *pointer_22)
                    pointer_20 = ++pointer_22;
                vector_98 = (Vec128)LOW32(buffer_1[0]);
                while (1) {
                    value_36 = *pointer_20++;
                    if (value_36 > 0x2C || !_bittest64(&value_1, value_36))
                        break;
                    pointer_22 = pointer_20;
                }
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_62 = vector_98;
                vector_63 = (Vec128) * ((uint64 *)pointer_1 + 1);
                vector_64 = (Vec128) * (uint64 *)pointer_1;
                vector_65 = (Vec128) * ((uint64 *)pointer_1 + 2);
                value_37 = AT(uint64, arg_2, 8);
                pointer_21 = pointer_1;
                value_38 = 1;
                value_39 = 1;
                vector_62.m128_f32[1] = buffer_1[0];
                vector_66 = v_addps(vector_62, vector_99);
                vector_67.m128_i32[0] = vector_97.m128_i32[1];
                *(uint64 *)((char *)vector_67.m128_u64 + 4) = JOIN64(vector_97.m128_u32[3], vector_97.m128_u32[1]);
                vector_67.m128_i32[3] = vector_97.m128_i32[3];
                vector_68.m128_i32[0] = vector_97.m128_i32[0];
                vector_68.m128_i32[1] = vector_97.m128_i32[0];
                vector_68.m128_i32[2] = vector_97.m128_i32[0];
                vector_68.m128_i32[3] = vector_97.m128_i32[0];
                vector_69 = v_fmadd213ps(vector_68, vector_64, v_mulps(vector_67, vector_63));
                vector_70.m128_i32[0] = vector_66.m128_i32[1];
                *(uint64 *)((char *)vector_70.m128_u64 + 4) = JOIN64(vector_66.m128_u32[3], vector_66.m128_u32[1]);
                vector_70.m128_i32[3] = vector_66.m128_i32[3];
                vector_95 = vector_66;
                vector_71 = v_mulps(vector_70, vector_63);
                vector_63.m128_i32[0] = vector_66.m128_i32[0];
                vector_63.m128_i32[1] = vector_66.m128_i32[0];
                vector_63.m128_i32[2] = vector_66.m128_i32[0];
                vector_63.m128_i32[3] = vector_66.m128_i32[0];
                vector_99 = v_addps(vector_65, vector_69);
                vector_72 = v_addps(vector_65, v_fmadd213ps(vector_63, vector_64, vector_71));
                vector_73 = (Vec128) * (uint64 *)(value_37 - 8);
                vector_64.m128_i32[0] = vector_72.m128_i32[0];
                vector_64.m128_i32[1] = vector_99.m128_i32[0];
                vector_98 = vector_72;
                value_40 = vector_72.m128_i32[1];
                vector_72.m128_i32[1] = vector_99.m128_i32[1];
                vector_72.m128_i32[0] = value_40;
                vector_71.m128_i32[0] = vector_99.m128_i32[0];
                vector_71.m128_i32[1] = vector_73.m128_i32[0];
                vector_96 = vector_73;
                vector_73.m128_i32[0] = vector_99.m128_i32[1];
                vector_74 = v_subps((Vec128)vector_71.m128_u64[0], (Vec128)vector_64.m128_u64[0]);
                vector_64.m128_i32[0] = int_16c9d8;
                vector_64.m128_i32[1] = int_16c9d8;
                vector_64.m128_i32[2] = int_16c9d8;
                vector_64.m128_i32[3] = int_16c9d8;
                vector_74.m128_u64[0] =
                    v_addps((Vec128)(*(uint128 *)&vector_74 & *(uint128 *)&vector_64),
                            (Vec128)(*(uint128 *)&PUT_DOWN(v_subps((Vec128)vector_73.m128_u64[0], (Vec128)vector_72.m128_u64[0])) &
                                     *(uint128 *)&vector_64))
                        .m128_u64[0];
                value_41 = (int)(float)(sqrtf(vector_74.m128_f32[0] + vector_74.m128_f32[1]) * *(float *)&web_pages_int_16c978);
                if (value_41 >= 2)
                    value_38 = value_41;
                value_42 = value_38 + 1;
                if (value_41 >= 23)
                    value_42 = 24;
                amount_8 = (float)value_42;
                value_43 = -value_42;
                vector_94.m128_f32[0] = amount_8;
                do {
                    amount_9 = (float)value_39 / vector_94.m128_f32[0];
                    amount_10 = *(float *)&int_16c594 - amount_9;
                    vector_75.m128_f32[0] = amount_10 * amount_10;
                    vector_76.m128_f32[0] = amount_9 * (float)(amount_10 + amount_10);
                    vector_75.m128_i32[1] = vector_75.m128_i32[0];
                    vector_75.m128_i32[2] = vector_75.m128_i32[0];
                    vector_75.m128_i32[3] = vector_75.m128_i32[0];
                    vector_76.m128_i32[1] = vector_76.m128_i32[0];
                    vector_76.m128_i32[2] = vector_76.m128_i32[0];
                    vector_76.m128_i32[3] = vector_76.m128_i32[0];
                    vector_77.m128_f32[0] = amount_9 * amount_9;
                    vector_77.m128_i32[1] = vector_77.m128_i32[0];
                    vector_77.m128_i32[2] = vector_77.m128_i32[0];
                    vector_77.m128_i32[3] = vector_77.m128_i32[0];
                    push_path_point(
                        (double **)arg_2,
                        *(double *)v_fmadd132ps(vector_77, v_fmadd132ps(vector_75, v_mulps(vector_76, vector_99), vector_96), vector_98)
                             .m128_u64);
                    value_44 = value_43 + value_39++ + 1;
                } while (value_44 != 1);
                vector_92 = vector_97;
                goto LABEL_216;
            case 'v':
                vector_19.m128_i32[0] = vector_1.m128_i32[1];
                *(uint64 *)((char *)vector_19.m128_u64 + 4) = JOIN64(vector_1.m128_u32[3], vector_1.m128_u32[1]);
                vector_19.m128_i32[3] = vector_1.m128_i32[3];
                vector_18 = vector_19;
                while (1) {
                    value_14 = *pointer_3++;
                    if (value_14 > 0x2C || !_bittest64(&value_1, value_14))
                        break;
                    pointer_22 = pointer_3;
                }
                vector_97 = vector_1;
                if ((char)value_2 < 97)
                    vector_18 = AS(Vec128, 0u);
                vector_99 = vector_18;
                buffer_1[0] = 0.0;
                if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
                    ++pointer_22;
                vector_20 = (Vec128) * (uint64 *)pointer_1;
                vector_21 = (Vec128) * ((uint64 *)pointer_1 + 2);
                vector_22.m128_f32[0] = vector_99.m128_f32[0] + buffer_1[0];
                vector_22.m128_f32[1] = vector_99.m128_f32[0] + buffer_1[0];
                vector_22.m128_f32[2] = vector_99.m128_f32[0] + buffer_1[0];
                vector_22.m128_f32[3] = vector_99.m128_f32[0] + buffer_1[0];
                vector_23 = v_blendps(vector_97, vector_22, 2);
                vector_24 = v_mulps(vector_22, (Vec128) * ((uint64 *)pointer_1 + 1));
                vector_25.m128_i32[0] = vector_97.m128_i32[0];
                vector_25.m128_i32[1] = vector_97.m128_i32[0];
                vector_25.m128_i32[2] = vector_97.m128_i32[0];
                vector_25.m128_i32[3] = vector_97.m128_i32[0];
                vector_95 = vector_23;
                push_path_point((double **)arg_2, *(double *)v_addps(vector_21, v_fmadd213ps(vector_25, vector_20, vector_24)).m128_u64);
                vector_1 = vector_95;
                value_2 = value_57;
                LOW8(pointer_2) = 118;
                goto LABEL_218;
            case 'z':
                close_path_contour((int64 *)arg_2);
                value_2 = value_57;
                pointer_14 = pointer_22;
                break;
            default:
                return result;
            }
            while (1) {
                result = *pointer_14++;
                if (result > 0x2C)
                    goto LABEL_151;
                if (!_bittest64(&value_1, result))
                    break;
                pointer_22 = pointer_14;
            }
            if (*(pointer_14 - 1)) {
            LABEL_151:
                if ((uint8)((result | 0x20) - 97) > 0x19u)
                    return result;
                LOW8(pointer_2) = 122;
                if (*(pointer_14 - 1) && (uint32)result != 77 && (uint32)result != 109) {
                    vector_34.m128_i32[0] = vector_93.m128_i32[1];
                    *(uint64 *)((char *)vector_34.m128_u64 + 4) = JOIN64(vector_93.m128_u32[3], vector_93.m128_u32[1]);
                    vector_34.m128_i32[3] = vector_93.m128_i32[3];
                    vector_35.m128_i32[0] = vector_93.m128_i32[0];
                    vector_35.m128_i32[1] = vector_93.m128_i32[0];
                    vector_35.m128_i32[2] = vector_93.m128_i32[0];
                    vector_35.m128_i32[3] = vector_93.m128_i32[0];
                    path_move_to(arg_2, *(double *)v_addps((Vec128) * ((uint64 *)pointer_1 + 2),
                                                           v_fmadd213ps(vector_35, (Vec128) * (uint64 *)pointer_1,
                                                                        v_mulps(vector_34, (Vec128) * ((uint64 *)pointer_1 + 1))))
                                             .m128_u64);
                    value_2 = value_57;
                }
            } else {
                LOW8(pointer_2) = 122;
            }
            vector_1 = vector_93;
            goto LABEL_218;
        }
        if ((uint8)value_2 != 77)
            break;
        LOW8(value_2) = 76;
        vector_1 = AS(Vec128, 0u);
    LABEL_36:
        while (1) {
            value_9 = *pointer_3++;
            if (value_9 > 0x2C || !_bittest64(&value_1, value_9))
                break;
            pointer_22 = pointer_3;
        }
        pointer_4 = pointer_1;
        pointer_5 = (double **)arg_2;
        vector_97 = vector_1;
        value_10 = value_2;
        buffer_1[0] = 0.0;
        pointer_6 = pointer_4;
        svg_number = parse_svg_number(&pointer_22, buffer_1);
        pointer_7 = pointer_22;
        if (!svg_number && *pointer_22)
            pointer_7 = ++pointer_22;
        vector_99 = (Vec128)LOW32(buffer_1[0]);
        while (1) {
            value_11 = *pointer_7++;
            if (value_11 > 0x2C || !_bittest64(&value_1, value_11))
                break;
            pointer_22 = pointer_7;
        }
        buffer_1[0] = 0.0;
        if (!parse_svg_number(&pointer_22, buffer_1) && *pointer_22)
            ++pointer_22;
        vector_3 = vector_99;
        vector_4 = (Vec128) * ((uint64 *)pointer_6 + 1);
        vector_5 = (Vec128) * (uint64 *)pointer_6;
        vector_3.m128_f32[1] = buffer_1[0];
        vector_6 = v_addps(vector_3, vector_97);
        vector_7.m128_i32[0] = vector_6.m128_i32[1];
        *(uint64 *)((char *)vector_7.m128_u64 + 4) = JOIN64(vector_6.m128_u32[3], vector_6.m128_u32[1]);
        vector_7.m128_i32[3] = vector_6.m128_i32[3];
        vector_95 = vector_6;
        vector_6.m128_i32[1] = vector_6.m128_i32[0];
        vector_6.m128_i32[2] = vector_6.m128_i32[0];
        vector_6.m128_i32[3] = vector_6.m128_i32[0];
        push_path_point(pointer_5, *(double *)v_addps((Vec128) * ((uint64 *)pointer_6 + 2),
                                                      v_fmadd213ps(vector_6, vector_5, v_mulps(vector_7, vector_4)))
                                        .m128_u64);
        vector_1 = vector_95;
        pointer_8 = pointer_6;
        value_2 = value_10;
        arg_2 = (int64)pointer_5;
        LOW8(pointer_2) = 108;
        pointer_1 = pointer_8;
    LABEL_218:
        pointer_3 = pointer_22;
        result = (uint32)pointer_2;
    }
    if ((uint8)value_2 == 109) {
        LOW8(value_2) = 108;
        goto LABEL_36;
    }
    if ((uint8)value_2)
        goto LABEL_14;
    return result;
}

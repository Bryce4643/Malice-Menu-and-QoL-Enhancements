// ============================================================================
//  Hooks
//  Places the hooks and code patches in the game, calls game functions once
//  and applies the VI-Patches.
//
//  In this file:
//    One Shot Calls                               3
//    Entry Hook                                   4
//    Data Hooks                                   4
//    Code Patches                                 2
//    Game Patches                                 3
//    Built Again For Game 1.003.001               16
// ============================================================================

#include "functions.h"

// ============================================================================
//  One Shot Calls
// ============================================================================

extern Vec256 ymmword_10EA3D0;

// Places a stub in the game and redirects the pad import so one function can be called.
int64 prepare_one_shot_call(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_1, current_game_image_base, value_13, value_14, value_15, value_16, value_17, value_18, value_19, value_20;
    int64 value_2, value_3, value_6, value_9, value_10, result, value_11, value_12, value_23, value_24, value_25;
    bool value_4, value_22;
    uint64 value_5, value_7;
    uint32 current_one_shot_call_slot, value_21;
    char value_8;
    Vec256 s2;
    char *text;
    uint64 buffer_1[16];
    char s1[128];
    uint64 buffer_2[16];
    uint8 buffer_3[28];

    value_24 = 0;
    if (menu_install_stage == 4)
        return 0xFFFFFFFFLL;
    menu_install_stage = 6;
    wide_1 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
    *(uint128 *)&buffer_3[12] = data_10ea40c;
    *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
    *(uint128 *)&s2.m256_f32[4] = wide_1;
    wide_5 = *(uint128 *)&data_10ea3f0;
    *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
    value_25 = arg_1;
    if (is_game_code_locked == 1) {
        value_1 = -1;
        value_2 = game_image_base + 247230464;
        one_shot_call_slot = game_image_base + 247230464;
        if (game_image_base + 247230720 <= (uint64)(game_image_base + 247234560)) {
            while (2) {
                wide_2 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
                one_shot_call_code_address = value_2 + 128;
                *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
                *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
                *(uint128 *)&s2.m256_f32[4] = wide_2;
                wide_5 = *(uint128 *)&data_10ea3f0;
                *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
                *(float *)((char *)&s2.m256_f32[1] + 2) = NAN;
                *(uint32 *)&buffer_3[24] = -204;
                if (!(uint32)read_game_memory((void *)pid, value_2, buffer_1, 256)) {
                    if (!memcmp(s1, &s2, 0x4Cu)) {
                        value_1 = 1;
                    } else {
                        value_3 = 0;
                        do {
                            if ((uint32)value_3 == 256) {
                                value_1 = 0;
                                goto LABEL_21;
                            }
                            value_4 = *((uint8 *)buffer_1 + value_3++) == 0;
                        } while (value_4);
                        value_2 = one_shot_call_slot + 256;
                        value_5 = one_shot_call_slot + 512;
                        one_shot_call_slot += 256;
                        if (value_5 <= game_image_base + 247234560)
                            continue;
                    }
                }
                break;
            }
        }
    } else {
        wide_3 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
        one_shot_call_code_address = game_image_base + 154578208;
        one_shot_call_slot = game_image_base + 240010752;
        *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
        *(uint128 *)&s2.m256_f32[4] = wide_3;
        wide_5 = *(uint128 *)&data_10ea3f0;
        *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
        *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
        *(float *)((char *)&s2.m256_f32[1] + 2) = 7.1280574e-36;
        *(uint32 *)&buffer_3[24] = 85432468;
        value_1 = -1;
        if (!(uint32)read_game_memory((void *)pid, (int)game_image_base + 154571520, &one_shot_original_code, 11520)) {
            if (!memcmp(&hooks_data_36ad450, &s2, 0x4Cu)) {
                result = 0xFFFFFFFFLL;
                if (is_ps5debug_broken)
                    return result;
                goto LABEL_23;
            }
            current_one_shot_call_slot = one_shot_call_slot;
            if (one_shot_call_slot + 128 <= (uint64)(game_image_base + 240022784)) {
                while (2) {
                    if (!(uint32)read_game_memory((void *)pid, current_one_shot_call_slot, buffer_2, 128)) {
                        value_6 = 0;
                        do {
                            if ((uint32)value_6 == 128) {
                                value_11 = 0;
                                do {
                                    if ((uint32)value_11 == 96) {
                                        value_19 = 6688;
                                    LABEL_68:
                                        wide_4 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
                                        value_1 = 0;
                                        value_23 = game_image_base + (uint32)value_19 + 154571520;
                                        one_shot_call_code_address = value_23;
                                        *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
                                        *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
                                        *(uint128 *)&s2.m256_f32[4] = wide_4;
                                        wide_5 = *(uint128 *)&data_10ea3f0;
                                        *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
                                        *(uint32 *)((char *)&s2.m256_f32[1] + 2) = one_shot_call_slot - value_23 - 10;
                                        *(uint32 *)&buffer_3[24] = one_shot_call_slot - value_23 - 76;
                                        if ((game_image_base + 154578208) ^ value_23 | (game_image_base + 240010752) ^ one_shot_call_slot) {
                                            value_1 = 0;
                                            log_printf("one-shot call: another mod sits at 0x%lx or 0x%lx, moved to 0x%lx / 0x%lx",
                                                       game_image_base + 154578208, game_image_base + 240010752, value_23,
                                                       one_shot_call_slot);
                                        }
                                        goto LABEL_21;
                                    }
                                    value_4 = *((uint8 *)&one_shot_original_code + value_11 + 6688) == 0;
                                    ++value_11;
                                } while (value_4);
                                value_12 = 0;
                                value_13 = 0;
                                value_14 = 0;
                                value_15 = 0;
                                do {
                                    if (*((uint8 *)&one_shot_original_code + value_12)) {
                                        value_16 = value_12 - value_13;
                                        value_13 = value_12 + 1;
                                        if (value_16 > value_15) {
                                            value_15 = value_16;
                                            value_14 = value_12;
                                        }
                                    }
                                    ++value_12;
                                } while (value_12 != 11520);
                                value_20 = 11520 - value_13;
                                value_21 = (value_14 & 0xFFFFFFF0) - 128;
                                value_22 = 11520 - value_13 <= value_15;
                                if (11520 - value_13 <= value_15)
                                    value_20 = value_15;
                                value_19 = 11392;
                                if (value_22)
                                    value_19 = value_21;
                                if (value_20 >= 176 && value_19 >= 0)
                                    goto LABEL_68;
                                goto LABEL_21;
                            }
                            value_4 = *((uint8 *)buffer_2 + value_6++) == 0;
                        } while (value_4);
                        current_one_shot_call_slot = one_shot_call_slot + 256;
                        value_7 = one_shot_call_slot + 384;
                        one_shot_call_slot += 256;
                        if (value_7 <= game_image_base + 240022784)
                            continue;
                    }
                    break;
                }
            }
        }
    }
LABEL_21:
    if (is_ps5debug_broken)
        return 0xFFFFFFFFLL;
    if (value_1 == 1) {
    LABEL_23:
        if (!(uint32)read_game_memory((void *)pid, (int)one_shot_call_slot + 8, &value_24, 8)) {
            if (value_24 == 2) {
                log_printf("one-shot call: the game is still suspended inside an earlier one", 1.968339234056331e-306,
                           1.984068447646885e-114, 55.0882635431104);
                menu_install_stage = 4;
                return 0xFFFFFFFFLL;
            }
            current_game_image_base = game_image_base;
            value_8 = 1;
            goto LABEL_43;
        }
        return 0xFFFFFFFFLL;
    }
    current_game_image_base = game_image_base;
    if (value_1 < 0) {
        value_9 = game_image_base + 154571520;
        text = "one-shot call: no room, other mods fill the zeros behind the game's code (0x%lx) or 0x%lx";
        value_10 = game_image_base + 247230464;
        if (!is_game_code_locked)
            value_10 = game_image_base + 240010752;
        goto LABEL_57;
    }
    value_8 = 0;
LABEL_43:
    buffer_1[0] = 0;
    read_game_memory((void *)pid, current_game_image_base + 176072576, buffer_1, 8);
    value_9 = buffer_1[0];
    value_10 = value_25;
    value_24 = buffer_1[0];
    if (buffer_1[0] != value_25) {
        text = "one-shot call: the pad import holds 0x%lx, not 0x%lx any more";
    LABEL_57:
        log_printf(text, value_9, value_10, 1.968339234056331e-306, 1.984068447646885e-114, 55.0882635431104);
        menu_install_stage = 3;
        return 0xFFFFFFFFLL;
    }
    one_shot_call_memory = value_25;
    is_one_shot_call_installed = 1;
    if (value_8 && (uint32)write_game_memory((void *)pid, (int)one_shot_call_slot + 8, &hooks_data_b00d10, 120) ||
        (buffer_1[0] = value_25, (uint32)write_game_memory((void *)pid, one_shot_call_slot, buffer_1, 8)) ||
        (uint32)write_game_memory((void *)pid, one_shot_call_code_address, &s2, 76) ||
        (uint32)read_game_memory((void *)pid, one_shot_call_code_address, buffer_1, 76) || memcmp(buffer_1, &s2, 0x4Cu) ||
        (buffer_2[0] = 0, read_game_memory((void *)pid, one_shot_call_slot, buffer_2, 8), buffer_2[0] != value_25) ||
        (buffer_2[0] = 0, read_game_memory((void *)pid, game_image_base + 176072576, buffer_2, 8), buffer_2[0] != value_25)) {
        log_printf("one-shot call: not written", 1.968339234056331e-306, 1.984068447646885e-114, 55.0882635431104);
        goto LABEL_59;
    }
    one_shot_call_old_protection = 0;
    if (is_game_code_locked == 1) {
        LOW32(buffer_2[0]) = 0;
        if ((int)find_game_memory_map((void *)pid, one_shot_call_slot, buffer_2, 0) <= 0 ||
            (value_17 = buffer_2[0], value_18 = LOW32(buffer_2[0]) | 4,
             (uint32)set_game_memory_protection(pid, one_shot_call_slot, 0x100u, LOW32(buffer_2[0]) | 4u))) {
            log_printf("one-shot call: 0x%lx could not be made executable", one_shot_call_slot);
        LABEL_59:
            remove_one_shot_call();
            return 0xFFFFFFFFLL;
        }
        one_shot_call_old_protection = value_17;
        log_printf("one-shot call: in the game's data at 0x%lx, rights 0x%x -> 0x%x", one_shot_call_slot, value_17, value_18);
    }
    is_one_shot_call_installed = 0;
    if ((uint32)write_hook_slot(game_image_base + 176072576, value_25, one_shot_call_code_address))
        goto LABEL_59;
    result = 0;
    menu_install_stage = 0;
    return result;
}

// Restores the pad import, clears the stub and resets the page rights.
void remove_one_shot_call(void) {
    int64 current_one_shot_call_memory, value_2;
    uint32 value_1;
    uint64 buffer_1[6];

    current_one_shot_call_memory = one_shot_call_memory;
    value_2 = 2;
    if (one_shot_call_memory) {
        if (!is_one_shot_call_installed) {
            if (is_ps5debug_broken) {
            LABEL_15:
                log_printf("pad import not put back: the stub stays in, it passes every read on");
                return;
            }
            value_1 = 0;
            while (1) {
                buffer_1[0] = current_one_shot_call_memory;
                if (!(uint32)write_game_memory((void *)pid, (int)game_image_base + 176072576, buffer_1, 8)) {
                    buffer_1[0] = 0;
                    read_game_memory((void *)pid, game_image_base + 176072576, buffer_1, 8);
                    if (buffer_1[0] == current_one_shot_call_memory)
                        break;
                }
                usleep(0x7D0u);
                if (value_1 <= 0x62) {
                    ++value_1;
                    if ((is_ps5debug_broken & 1) == 0)
                        continue;
                }
                goto LABEL_15;
            }
            --installed_hook_count;
            is_one_shot_call_installed = 1;
            usleep(0x186A0u);
        }
        if (!(uint32)read_game_memory((void *)pid, (int)one_shot_call_slot + 8, &value_2, 8)) {
            if (value_2) {
                if (value_2 == 1) {
                    buffer_1[0] = 0;
                    write_game_memory((void *)pid, one_shot_call_slot + 8, buffer_1, 8);
                }
                log_printf("one-shot call: the game is suspended, its code stays until the next loader");
            LABEL_8:
                one_shot_call_memory = 0;
                is_one_shot_call_installed = 0;
                return;
            }
            if (!(uint32)write_game_memory((void *)pid, one_shot_call_code_address, &hooks_data_b00dc0, 76) &&
                !(uint32)write_game_memory((void *)pid, one_shot_call_slot, &hooks_data_b00dc0, 128)) {
                if (one_shot_call_old_protection &&
                    (uint32)set_game_memory_protection(pid, one_shot_call_slot, 0x100u, one_shot_call_old_protection))
                    log_printf("one-shot call: the rights of 0x%lx not put back (harmless)", one_shot_call_slot);
                goto LABEL_8;
            }
        }
    }
}

// Hands a function call to the stub in the game and waits for its result. Careful: this C does not know where
// the original gets r8, r9, rdx from; the ELF uses the exact code.
int64 run_one_shot_call(void *game_symbol, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_2;
    int128 wide_1, wide_2, wide_3;
    int64 value_3, value_4, value_5, value_6, value_8, text;
    BOOL value_7;
    Vec256 vector_1;
    void *game_symbol_2;
    int64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    game_symbol_2 = game_symbol;
    value_1 = -1;
    wide_1 = AT(uint128, arg_1, 16);
    *(uint128 *)vector_1.m256_f32 = *(uint128 *)arg_1;
    *(uint128 *)&vector_1.m256_f32[4] = wide_1;
    wide_2 = AT(uint128, arg_1, 32);
    buffer_1[0] = 1;
    wide_3 = wide_2;
    value_8 = -1;
    if (one_shot_call_memory && !(uint32)write_game_memory((void *)pid, (int)one_shot_call_slot + 16, &game_symbol_2, 64)) {
        text = 1;
        write_game_memory((void *)pid, one_shot_call_slot + 8, &text, 8);
        if (is_ps5debug_broken) {
        LABEL_4:
            remove_one_shot_call();
            return value_1;
        }
        value_2 = 0;
        do {
            usleep(0x1388u);
            value_3 = one_shot_call_slot + 8;
            if ((uint32)read_game_memory((void *)pid, (int)one_shot_call_slot + 8, buffer_1, 8)) {
                LOW8(value_7) = 1;
                buffer_1[0] = 1;
            } else {
                value_7 = buffer_1[0] != 0;
            }
            if (is_ps5debug_broken)
                break;
            if (value_2 > 0x256)
                break;
            ++value_2;
        } while (value_7);
        if (value_7) {
            if (!is_ps5debug_broken) {
                menu_install_stage = 4;
                log_printf("one-shot call: the game did not run it in 3 s (paused?)", value_3, value_4, 0, value_5, value_6, game_symbol_2,
                           *(uint128 *)vector_1.m256_f32, *(uint128 *)&vector_1.m256_f32[4], wide_3, value_8);
            }
            goto LABEL_4;
        }
        if (!(uint32)read_game_memory((void *)pid, (int)one_shot_call_slot + 72, arg_2, 8))
            return (uint32) - (*(uint64 *)arg_2 == -1);
    }
    return value_1;
}

// ============================================================================
//  Entry Hook
// ============================================================================

// Uses a hook's known place or moves it to free space if another mod sits there.
int64 choose_hook_location(int64 text, int64 arg_1, int arg_2, int arg_3) {
    int64 current_hook_trampoline_address;
    uint32 patch_game_code_2, patch_game_code_3;
    int value_1, write_game_memory_2, game_memory, value_2;
    uint64 n, value_3;
    uint8 s1[512];
    uint8 s2[520];

    if (arg_1 == game_image_base) {
        current_hook_trampoline_address = 0;
        log_printf("hook %s: its place in game 01.002.001 is not known, left out", (char *)text);
    } else {
        patch_game_code_2 = ((int64 (*)())patch_game_code)(arg_1, 0);
        if (patch_game_code_2 >= 2) {
            current_hook_trampoline_address = hook_trampoline_address;
            if (arg_3 >= 513 || hook_trampoline_address == 0)
                goto LABEL_10;
            n = arg_3;
            value_3 = hook_trampoline_address + arg_3;
            if (value_3 > long_369a9b8)
                goto LABEL_10;
            value_1 = arg_2;
            patch_game_code_3 = patch_game_code_2;
            copy_code_relocated((uint32)s2, value_1, arg_3, arg_1, hook_trampoline_address, 0, 0, 0);
            write_game_memory_2 = write_game_memory((void *)pid, current_hook_trampoline_address, s2, (uint32)arg_3);
            patch_game_code_2 = patch_game_code_3;
            if (write_game_memory_2 ||
                (game_memory = read_game_memory((void *)pid, current_hook_trampoline_address, s1, (uint32)arg_3),
                 patch_game_code_2 = patch_game_code_3, game_memory) ||
                (value_2 = memcmp(s1, s2, n), patch_game_code_2 = patch_game_code_3, value_2)) {
            LABEL_10:
                current_hook_trampoline_address = 0;
                log_printf("hook %s: its place 0x%lx is not free (%d), left out", (char *)text, arg_1, patch_game_code_2);
            } else {
                hook_trampoline_address = (value_3 + 15) & 0xFFFFFFFFFFFFFFF0LL;
                log_printf("hook %s: another mod sits at 0x%lx (%d), moved to 0x%lx", (char *)text, arg_1, patch_game_code_3,
                           current_hook_trampoline_address);
            }
        } else {
            return arg_1;
        }
    }
    return current_hook_trampoline_address;
}

// Writes the menu's entry code behind the game's constants and points a slot at it.
const char *install_entry_hook(int64 arg_1) {
    int current_game_image_base, value_2, write_game_memory_2, write_game_memory_3, current_game_image_base_2;
    Vec256 s2, vector_1, vector_2, vector_3, vector_4, vector_5;
    char *value_1;
    uint8 buffer_1[144];
    uint8 s1[192];
    uint64 buffer_2[5];

    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&s2, 0, sizeof(s2));
    value_1 = "no room behind the game's constants";
    if (!(uint32)read_game_memory((void *)pid, (int)game_image_base + 176086016, s1, 192) && !memcmp(s1, &s2, 0xC0u)) {
        current_game_image_base = game_image_base;
        value_2 = game_image_base + 154582544;
        copy_code_relocated((uint32)buffer_1, (uint32)&data_b00b10, 137, game_image_base + 154582544, game_image_base + 154582544,
                            game_image_base + 247234176, 20, -71148160);
        copy_code_relocated((uint32)&vector_1, (uint32)buffer_1, 137, value_2, current_game_image_base + 176086048, 0, 0, 0);
        *(uint64 *)&s2.m256_f32[4] = AT(uint64, arg_1, 16);
        *(uint128 *)s2.m256_f32 = *(uint128 *)arg_1;
        write_game_memory_2 = write_game_memory((void *)pid, current_game_image_base + 176086016, &s2, 192);
        value_1 = "its code could not be written";
        if (!write_game_memory_2 && !(uint32)read_game_memory((void *)pid, (int)game_image_base + 176086016, s1, 192) &&
            !memcmp(s1, &s2, 0xC0u)) {
            if ((uint32)protect_game_range(game_image_base + 176086016, 0xC0u, 5u)) {
                return "its page could not be made executable";
            } else {
                buffer_2[0] = game_image_base + 176086048;
                write_game_memory_3 = write_game_memory((void *)pid, (int)game_image_base + 176073216, buffer_2, 8);
                current_game_image_base_2 = game_image_base;
                if (write_game_memory_3 || (buffer_2[0] = 0, read_game_memory((void *)pid, game_image_base + 176073216, buffer_2, 8),
                                            current_game_image_base_2 = game_image_base, buffer_2[0] != game_image_base + 176086048)) {
                    buffer_2[0] = *(uint64 *)arg_1;
                    write_game_memory((void *)pid, current_game_image_base_2 + 176073216, buffer_2, 8);
                    return "the slot write failed";
                } else {
                    return 0;
                }
            }
        }
    }
    return value_1;
}

// Finds a long enough run of zero bytes on a page to hold new code.
int64 find_free_code_gap(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 result, value_1, value_2;
    int value_3, value_4, value_5, value_6, value_7;
    uint32 value_8;

    result = arg_2;
    value_1 = 0;
    while (arg_3 != (uint32)value_1) {
        if (*(uint8 *)(arg_1 + (int)arg_2 + value_1++) != 0) {
            value_2 = 0;
            value_3 = 0;
            value_4 = 0;
            value_5 = 0;
            do {
                if (AT(uint8, arg_1, value_2)) {
                    value_6 = value_2 - value_3;
                    value_3 = value_2 + 1;
                    if (value_6 > value_5) {
                        value_5 = value_6;
                        value_4 = value_2;
                    }
                }
                ++value_2;
            } while (value_2 != 11520);
            value_7 = 11520 - value_3;
            if (11520 - value_3 > value_5)
                value_4 = 11520;
            if (value_7 <= value_5)
                value_7 = value_5;
            result = 0xFFFFFFFFLL;
            value_8 = ((value_4 - arg_3) & 0xFFFFFFF0) - 32;
            if (value_7 >= arg_3 + 80)
                return value_8;
            return result;
        }
    }
    return result;
}

// Copies machine code to a new address and fixes its relative references.
uint64 copy_code_relocated(char *text_1, const void *pointer_1, int arg_1, uint64 arg_2, int arg_3, uint64 arg_4, uint32 arg_5,
                           int64 arg_6) {
    int64 value_1, value_11, value_12;
    uint64 result, value_2, value_5, value_13;
    int value_3, value_4, value_14, value_16;
    bool value_6;
    char value_7, value_15;
    uint8 value_8;
    uint32 value_9, value_10;
    char *text_2;
    char *text_3;

    value_1 = arg_1;
    result = (uint64)memcpy(text_1, pointer_1, arg_1);
    if ((int)value_1 >= 5) {
        value_2 = arg_2 + value_1;
        value_3 = 321;
        value_4 = 0;
        value_16 = arg_2 - arg_3;
        text_2 = (char *)0x401000LL + game_image_base;
        value_5 = game_image_base + 247234560;
        do {
            value_7 = 1;
            value_8 = text_1[value_4];
            value_9 = value_8 - 131;
            if ((value_9 > 8 || !_bittest(&value_3, value_9)) && value_8 != 199 && value_8 != 255)
                value_7 = 0;
            text_3 = &text_1[value_4];
            value_10 = 1;
            if ((value_8 & 0xFE) == 0xE8) {
            LABEL_11:
                value_11 = value_10;
                value_12 = *(int *)&text_3[value_10];
                value_13 = value_12 + arg_2 + (int)(value_4 + value_10 + 4);
                if (value_13 >= (uint64)text_2 && value_13 < value_5 && (value_13 >= value_2 || value_13 < arg_2)) {
                    value_14 = 0;
                    value_4 += value_11 + 3;
                    if (value_13 < arg_4 + arg_5)
                        value_14 = arg_6;
                    if (value_13 < arg_4)
                        value_14 = 0;
                    *(uint32 *)&text_3[value_11] = value_14 + value_16 + value_12;
                }
                goto LABEL_4;
            }
            if (value_4 + 6 <= arg_1) {
                if (value_8 == 15) {
                    value_15 = text_3[1];
                    if (((value_15 >= -112) & (uint8)value_7) == 0) {
                        value_10 = 2;
                        if (value_15 <= -113)
                            goto LABEL_11;
                        goto LABEL_4;
                    }
                } else {
                    if (!value_7)
                        goto LABEL_4;
                    value_15 = text_3[1];
                }
                value_10 = 2;
                if ((value_15 & 0xC7) == 5)
                    goto LABEL_11;
            }
        LABEL_4:
            result = (uint32)(value_4 + 1);
            value_6 = value_4 + 6 <= arg_1;
            ++value_4;
        } while (value_6);
    }
    return result;
}

// ============================================================================
//  Data Hooks
// ============================================================================

// Swaps a pointer in the game, remembers it for rollback and verifies the write.
int64 write_hook_slot(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, write_game_memory_2, game_memory;
    int64 value_2, value_4, text_2;
    uint32 value_3;
    void *pointer_1;
    char *text;
    uint64 buffer_1[6];

    buffer_1[0] = 0;
    text_2 = arg_3;
    value_1 = installed_hook_count + 1;
    value_2 = 16LL * installed_hook_count;
    *(uint64 *)((char *)&hook_slot_backups + value_2) = arg_1;
    pointer_1 = (void *)pid;
    *(uint64 *)((char *)&hook_slot_backups + value_2 + 8) = arg_2;
    installed_hook_count = value_1;
    write_game_memory_2 = write_game_memory(pointer_1, arg_1, &text_2, 8);
    text = " FAILED";
    value_3 = -1;
    if (write_game_memory_2) {
        value_4 = 0;
    } else {
        game_memory = read_game_memory((void *)pid, arg_1, buffer_1, 8);
        value_4 = buffer_1[0];
        if (game_memory) {
            text = " FAILED";
        } else {
            text = &byte_a816a4;
            if (buffer_1[0] != arg_3)
                text = " FAILED";
            value_3 = -(buffer_1[0] != arg_3);
        }
    }
    log_printf("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s", arg_1, arg_2, arg_3, value_4, text);
    return value_3;
}

// Appends a two value record with a name to a table kept in the game.
int64 record_hook_entry(int64 arg_1, int64 arg_2, int64 text) {
    int64 result;
    Vec256 vector_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    memset(&vector_1, 0, sizeof(vector_1));
    if (next_hook_entry_address) {
        snprintf((char *)&vector_1, 0x20u, "%s", (char *)text);
        result = write_game_memory((void *)pid, next_hook_entry_address, buffer_1, 48);
        next_hook_entry_address += 48;
    }
    return result;
}

// Points the script interpreter's table at the menu's page to count and run natives.
const char *hook_script_interpreter(uint64 arg_1, int64 arg_2) {
    int64 value_1, value_2, current_game_image_base, current_game_image_base_2, value_4, current_game_image_base_3,
        current_next_hook_entry_address, value_10, value_14, value_17, value_19, value_21, value_23, value_25;
    int64 value_27, value_48;
    uint64 value_3, value_9, value_11, value_16, value_18, value_20, value_22, value_24, value_26, value_28, value_49;
    int value_6, value_7, s2, value_30, value_32, value_35, value_37, value_40, value_42, value_45;
    uint32 value_8;
    uint16 value_12;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    char value_13, value_15, value_29, value_34, value_39, value_44, value_47;
    int16 value_31, value_33, value_36, value_38, value_41, value_43, value_46;
    char *value_5;
    char *text_1;
    char *text_2;
    uint64 buffer_1[2];
    uint128 s[2];
    uint8 s1[15];
    uint8 buffer_2[23];
    uint8 buffer_3[23];
    uint8 buffer_4[18];

    value_1 = game_image_base + 170755720;
    value_48 = arg_2;
    *(uint64 *)s1 = 0;
    read_game_memory((void *)pid, game_image_base + 170755720, s1, 8);
    value_2 = *(uint64 *)s1;
    *(uint64 *)s1 = 0;
    read_game_memory((void *)pid, game_image_base + 244605664, s1, 8);
    current_game_image_base = game_image_base;
    value_3 = *(uint64 *)s1;
    log_printf("script table 0x%lx entry %d: 0x%lx (the game's own 0x%lx), natives count from 0x%lx", game_image_base + 170754608, 139,
               value_2, (char *)&data_13953f0 + game_image_base, *(uint64 *)s1);
    current_game_image_base_2 = game_image_base;
    if ((uint8 *)value_2 == (uint8 *)((char *)&data_13953f0 + game_image_base)) {
        value_4 = current_game_image_base + 117948880;
    } else {
        if ((value_2 & 0x3FFF) != 0x400)
            return "another mod sits in the script interpreter's table";
        if ((uint32)read_game_memory((void *)pid, value_2, s1, 57))
            return "another mod sits in the script interpreter's table";
        value_4 = value_2 - 1008;
        if ((uint32)read_game_memory((void *)pid, (int)value_2 - 1008, &s2, 6))
            return "another mod sits in the script interpreter's table";
        if (*(uint64 *)s1 ^ 0xC0B60F04E8C1D089LL | *(uint64 *)&s1[3] ^ 0xD8D48C0B60F04E8LL)
            return "another mod sits in the script interpreter's table";
        if (LOW32(vector_1.m256_f32[7]) ^ 0x25FF | (uint16)wide_1)
            return "another mod sits in the script interpreter's table";
        current_game_image_base_2 = game_image_base;
        if (*(uint8 **)((char *)&wide_1 + 2) != (uint8 *)((char *)&data_13953f0 + game_image_base) || s2 ^ 0x25FF | value_12)
            return "another mod sits in the script interpreter's table";
    }
    if (value_4 != current_game_image_base_2 + 117948880) {
        log_printf("GoodLoader is in that table already: its mods run behind our page");
        current_game_image_base_2 = game_image_base;
    }
    if (value_3 != current_game_image_base_2 + 0x400000)
        return "the game counts its natives from another place";
    value_5 = "our page is too far from the game";
    value_49 = arg_1;
    if (arg_1 > value_3 && arg_1 - value_3 + 0x4000 <= 0x100000000LL) {
        value_6 = current_game_image_base_2 - value_3;
        value_47 = 0;
        wide_5 = 0u;
        wide_3 = 0u;
        wide_4 = 0u;
        memset(&vector_6, 0, sizeof(vector_6));
        memset(&vector_5, 0, sizeof(vector_5));
        memset(&vector_4, 0, sizeof(vector_4));
        *(uint128 *)&buffer_4[2] = 0u;
        memset(&vector_2, 0, 17);
        *(uint128 *)&buffer_3[7] = 0u;
        wide_2 = 0u;
        *(uint128 *)&buffer_2[7] = 0u;
        value_15 = 0;
        wide_1 = 0u;
        value_13 = 0;
        memset(&vector_1, 0, sizeof(vector_1));
        *(uint64 *)s1 = 0x5F0000003915FF57LL;
        *(uint64 *)&s1[7] = 0xC30000003A25FF5FLL;
        value_14 = value_48 + 28606;
        *(uint64 *)&buffer_2[8] = value_2;
        *(uint16 *)((char *)&vector_2.m256_f32[4] + 1) = -1407;
        *(uint32 *)((char *)&vector_2.m256_f32[4] + 3) = value_6 + 117948880;
        *(uint16 *)((char *)&vector_2.m256_f32[5] + 3) = 1397;
        BYTE1(vector_2.m256_f32[6]) = -70;
        value_7 = value_49 - value_3;
        value_8 = value_49;
        *(uint32 *)((char *)&vector_2.m256_f32[6] + 2) = value_7;
        value_16 = 0xCCCC0000000225FFLL;
        value_17 = value_48 + 266;
        HIGH16(vector_2.m256_f32[7]) = -1407;
        LOW32(vector_3.m256_f32[0]) = value_6 + 117956464;
        LOW16(vector_3.m256_f32[1]) = 1397;
        BYTE2(vector_3.m256_f32[1]) = -70;
        *(uint32 *)((char *)&vector_3.m256_f32[1] + 3) = value_7 + 96;
        value_18 = 0xCCCC0000000225FFLL;
        value_19 = value_48 + 289;
        *(uint16 *)((char *)&vector_3.m256_f32[2] + 3) = -1407;
        *(uint32 *)((char *)&vector_3.m256_f32[3] + 1) = value_6 + 118883568;
        *(uint16 *)((char *)&vector_3.m256_f32[4] + 1) = 1397;
        HIGH8(vector_3.m256_f32[4]) = -70;
        LOW32(vector_3.m256_f32[5]) = value_7 + 112;
        value_20 = 0xCCCC0000000225FFLL;
        value_21 = value_48 + 476;
        LOW16(vector_3.m256_f32[6]) = -1407;
        *(uint32 *)((char *)&vector_3.m256_f32[6] + 2) = value_6 + 116211040;
        HIGH16(vector_3.m256_f32[7]) = 1397;
        value_29 = -70;
        value_30 = value_7 + 128;
        value_22 = 0xCCCC0000000225FFLL;
        value_23 = value_48 + 656;
        value_31 = -1407;
        value_32 = value_6 + 116221856;
        value_33 = 1397;
        value_34 = -70;
        value_35 = value_7 + 144;
        value_24 = 0xCCCC0000000225FFLL;
        value_25 = value_48 + 369;
        value_36 = -1407;
        value_37 = value_6 + 117128512;
        value_38 = 1397;
        value_39 = -70;
        value_40 = value_7 + 160;
        value_26 = 0xCCCC0000000225FFLL;
        value_27 = value_48 + 463;
        value_41 = -1407;
        value_42 = value_6 + 117128992;
        value_43 = 1397;
        value_44 = -70;
        value_45 = value_7 + 176;
        value_28 = 0xCCCC0000000225FFLL;
        *(uint64 *)buffer_3 = value_48 + 28576;
        value_46 = -1407;
        *(uint32 *)buffer_4 = value_6 + 117048960;
        *(uint16 *)&buffer_4[4] = 1397;
        buffer_4[6] = -70;
        *(uint32 *)&buffer_4[7] = value_7 + 192;
        *(uint16 *)&buffer_4[11] = 9727;
        *(uint32 *)&buffer_4[13] = -286;
        *(uint64 *)buffer_2 = value_4;
        value_5 = "the page of the script hook could not be written";
        if (!(uint32)write_game_memory((void *)pid, value_49, s1, 512) && !(uint32)read_game_memory((void *)pid, value_8, &s2, 512) &&
            !memcmp(s1, &s2, 0x200u)) {
            value_9 = value_49;
            if ((uint32)write_hook_slot(value_1, value_2, value_49 + 256)) {
                buffer_1[0] = value_2;
                write_game_memory((void *)pid, value_1, buffer_1, 8);
                --installed_hook_count;
                return "the script interpreter's table could not be written";
            } else {
                current_game_image_base_3 = game_image_base;
                current_next_hook_entry_address = next_hook_entry_address;
                value_10 = 2;
                value_11 = value_9 + 104;
                value_5 = 0;
                do {
                    text_1 = (&hooks_pointer_a347f0)[value_10];
                    text_2 = (&hooks_pointer_a347f0)[value_10 - 2];
                    buffer_1[0] = value_11;
                    buffer_1[1] = &text_1[current_game_image_base_3];
                    memset(s, 0, sizeof(s));
                    if (current_next_hook_entry_address) {
                        snprintf((char *)s, 0x20u, "%s", text_2);
                        write_game_memory((void *)pid, next_hook_entry_address, buffer_1, 48);
                        current_game_image_base_3 = game_image_base;
                        current_next_hook_entry_address = next_hook_entry_address + 48;
                        next_hook_entry_address += 48;
                    } else {
                        current_next_hook_entry_address = 0;
                    }
                    value_11 += 16LL;
                    value_10 += 3;
                } while (value_10 != 23);
            }
        }
    }
    return value_5;
}

// Redirects a list of the game's data pointers to the menu after checking each original value.
int64 install_data_hooks(int64 arg_1) {
    int64 value_1, value_3, value_4;
    int value_2, value_5;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    void *pointer_1;
    char *text_5;
    uint64 buffer_1[2];
    uint128 s[2];
    char *text_6;
    char *text_7;

    text = "gd_update_hook";
    value_1 = 4;
    value_4 = arg_1;
    value_5 = 0;
    do {
        text_1 = (&hooks_pointer_a348b0)[value_1 - 2];
        text_7 = text;
        buffer_1[0] = 0;
        text_2 = &text_1[game_image_base];
        text_3 = &(&hooks_pointer_a348b0)[value_1 - 1][game_image_base];
        read_game_memory((void *)pid, (uint32)text_2, buffer_1, 8);
        if ((char *)buffer_1[0] != text_3) {
            log_printf("data hook %s: 0x%lx holds 0x%lx, not the game's 0x%lx: left out");
            goto LABEL_3;
        }
        text_4 = &(&hooks_pointer_a348b0)[value_1 - 3][value_4];
        pointer_1 = (void *)pid;
        text_6 = 0;
        value_2 = installed_hook_count + 1;
        value_3 = 16LL * installed_hook_count;
        *(uint64 *)((char *)&hook_slot_backups + value_3) = text_2;
        *(uint64 *)((char *)&hook_slot_backups + value_3 + 8) = text_3;
        installed_hook_count = value_2;
        buffer_1[0] = text_4;
        if ((uint32)write_game_memory(pointer_1, (uint32)text_2, buffer_1, 8) ||
            (uint32)read_game_memory((void *)pid, (uint32)text_2, &text_6, 8)) {
            log_printf("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s");
        LABEL_8:
            buffer_1[0] = text_3;
            write_game_memory((void *)pid, (uint32)text_2, buffer_1, 8);
            --installed_hook_count;
            goto LABEL_3;
        }
        text_5 = text_6;
        log_printf("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s");
        if (text_5 != text_4)
            goto LABEL_8;
        buffer_1[0] = text_2;
        buffer_1[1] = text_3;
        memset(s, 0, sizeof(s));
        if (next_hook_entry_address) {
            snprintf((char *)s, 0x20u, "%s", text_7);
            write_game_memory((void *)pid, next_hook_entry_address, buffer_1, 48);
            next_hook_entry_address += 48;
        }
        ++value_5;
    LABEL_3:
        text = (&hooks_pointer_a348b0)[value_1];
        value_1 += 4;
    } while ((uint32)(value_1 * 8) != 224);
    return log_printf("data hooks: %d of %d in, %d natives replaced");
}

// ============================================================================
//  Code Patches
// ============================================================================

// Writes a code patch into the game after checking the range and reads it back.
int64 patch_game_code(uint64 arg_1, const void *pointer_1, void *pointer_2, int64 arg_2) {
    int value_1, value_2, value_6, value_8, value_10, value_11, game_memory_2, game_memory_3, value_15, value_16, value_17, game_memory,
        current_game_memory, value_23;
    int value_28;
    int64 result, value_14, value_18, value_20, value_22, value_24, value_25, value_27;
    bool value_3, value_21;
    uint64 value_4, value_9, value_12, value_13, value_19, value_26, value_29, value_30;
    uint32 value_5, value_7;
    void *pointer_3;
    void *pointer_4;
    void *pointer_5;
    void *pointer_6;
    void *pointer_7;
    int64 *current_code_patch_verify_buffer;
    int64 *pointer_8;
    int64 *pointer_9;
    int64 dest[18];
    int64 buffer_1[18];
    uint64 s1[18];
    void *pointer_10;
    uint64 n[6];

    value_1 = arg_1 & 7;
    value_2 = arg_2 + value_1 + 14;
    if ((int)arg_2 + value_1 + 7 >= 0)
        value_2 = arg_2 + value_1 + 7;
    if (arg_1 == game_image_base) {
        log_printf("code patch left out: its place in game 01.002.001 is not known", dest[0]);
        return 2;
    }
    if (arg_1 < (uint64)0x401000LL + game_image_base)
        return 0xFFFFFFFFLL;
    value_3 = pointer_2 == 0 || pointer_1 == 0;
    value_4 = game_image_base + 154583040;
    if (!value_3)
        value_4 = game_image_base + 170704896;
    if (arg_1 + (int)arg_2 > value_4)
        return 0xFFFFFFFFLL;
    pointer_3 = &hooks_data_b02b20;
    pointer_4 = pointer_1;
    if (!pointer_1)
        pointer_4 = &hooks_data_b02b20;
    if (pointer_2)
        pointer_3 = pointer_2;
    if (value_3) {
        if ((uint32)(arg_2 - 2049) < 0xFFFFF800)
            return 0xFFFFFFFFLL;
        pointer_5 = pointer_3;
        value_5 = arg_2;
        n[0] = (int)arg_2;
        if ((uint32)read_game_memory((void *)pid, arg_1, &code_patch_verify_buffer, arg_2))
            return 0xFFFFFFFFLL;
        if (memcmp(&code_patch_verify_buffer, pointer_5, n[0])) {
            value_6 = memcmp(&code_patch_verify_buffer, pointer_4, n[0]);
            result = 2;
            if (value_6)
                return result;
            if (!is_ps5debug_broken) {
                value_7 = 0;
                while ((uint32)write_game_memory((void *)pid, arg_1, pointer_5, value_5)) {
                    usleep(0x7D0u);
                    if (value_7 <= 0x62) {
                        ++value_7;
                        if ((is_ps5debug_broken & 1) == 0)
                            continue;
                    }
                    return 0xFFFFFFFFLL;
                }
                game_memory = read_game_memory((void *)pid, arg_1, &code_patch_verify_buffer, value_5);
                value_12 = n[0];
                current_game_memory = game_memory;
                result = 0xFFFFFFFFLL;
                if (!current_game_memory) {
                    current_code_patch_verify_buffer = (int64 *)&code_patch_verify_buffer;
                    pointer_7 = pointer_5;
                    return (uint32) - (memcmp(current_code_patch_verify_buffer, pointer_7, value_12) != 0);
                }
                return result;
            }
            return 0xFFFFFFFFLL;
        }
        return 1;
    }
    if ((int)arg_2 <= 0)
        return 0xFFFFFFFFLL;
    value_8 = value_2 >> 3;
    if ((uint32)value_8 > 0x11)
        return 0xFFFFFFFFLL;
    value_26 = arg_1;
    pointer_10 = pointer_3;
    value_27 = arg_2;
    n[0] = (int)arg_2;
    LOW32(value_29) = 8 * value_8;
    if ((uint32)read_game_memory((void *)pid, (uint32)arg_1 & 0xFFFFFFF8, s1, (uint32)(8 * value_8)))
        return 0xFFFFFFFFLL;
    value_30 = arg_1 & 0xFFFFFFFFFFFFFFF8LL;
    value_9 = value_26 & 7;
    if (!memcmp((char *)s1 + value_9, pointer_2, n[0]))
        return 1;
    value_10 = memcmp((char *)s1 + value_9, pointer_1, n[0]);
    result = 2;
    if (value_10)
        return result;
    value_28 = value_1 + value_27;
    memcpy(dest, s1, (uint32)value_29);
    pointer_6 = pointer_2;
    value_11 = value_28;
    value_29 = value_9;
    memcpy((char *)dest + value_9, pointer_6, n[0]);
    if ((uint32)value_11 > 8) {
        value_13 = value_30;
        if (value_1 == 7)
            return 0xFFFFFFFFLL;
        value_14 = value_30;
        buffer_1[0] = s1[0];
        *(uint16 *)((char *)buffer_1 + value_29) = -277;
        if ((uint32)write_game_pointer_retrying(value_14, buffer_1[0])) {
            if (is_ps5debug_broken == 1)
                connect_ps5debug();
            value_15 = value_8;
            value_16 = value_8 + 1;
            value_17 = 8 * value_15 - 8;
            do {
                write_game_pointer_retrying(value_13 + (value_17 & 0xFFFFFFF8), *(uint64 *)((char *)s1 + (value_17 & 0xFFFFFFF8)));
                --value_16;
                value_17 -= 8;
            } while (value_16 > 1);
            return 0xFFFFFFFFLL;
        }
        usleep(0x3E8u);
        value_18 = (uint32)(value_8 - 1);
        if (value_11 >= 9) {
            value_22 = value_18;
            value_23 = value_8;
            while (1) {
                value_24 = dest[value_22];
                if (value_24 != s1[value_22]) {
                    if ((uint32)write_game_pointer_retrying(value_30 + value_22 * 8, value_24))
                        break;
                }
                --value_23;
                --value_22;
                if (value_23 <= 1)
                    goto LABEL_47;
            }
            if (is_ps5debug_broken == 1)
                connect_ps5debug();
            pointer_9 = &s1[value_18];
            value_25 = value_30 + 8 * value_18;
            do {
                write_game_pointer_retrying(value_25, *pointer_9--);
                value_25 -= 8;
                value_21 = value_8-- <= 1;
            } while (!value_21);
            return 0xFFFFFFFFLL;
        }
    LABEL_47:
        value_19 = value_30;
        if ((uint32)write_game_pointer_retrying(value_30, dest[0])) {
            if (is_ps5debug_broken == 1)
                connect_ps5debug();
            pointer_8 = &s1[value_18];
            value_20 = value_19 + 8 * value_18;
            do {
                write_game_pointer_retrying(value_20, *pointer_8--);
                value_20 -= 8;
                value_21 = value_8-- <= 1;
            } while (!value_21);
            return 0xFFFFFFFFLL;
        }
    } else if ((uint32)write_game_pointer_retrying(value_30, dest[0])) {
        return 0xFFFFFFFFLL;
    }
    game_memory_2 = read_game_memory((void *)pid, value_26, buffer_1, value_27);
    value_12 = n[0];
    game_memory_3 = game_memory_2;
    result = 0xFFFFFFFFLL;
    if (!game_memory_3) {
        pointer_7 = pointer_10;
        current_code_patch_verify_buffer = buffer_1;
        return (uint32) - (memcmp(current_code_patch_verify_buffer, pointer_7, value_12) != 0);
    }
    return result;
}

// Writes an 8 byte value into the game, retrying up to a hundred times.
int64 write_game_pointer_retrying(int64 arg_1, int64 arg_2) {
    int64 result, text;
    uint32 value_1;

    result = 0xFFFFFFFFLL;
    if (!is_ps5debug_broken) {
        text = 0xFFFFFFFFLL;
        value_1 = 0;
        while (1) {
            text = arg_2;
            if (!(uint32)write_game_memory((void *)pid, arg_1, &text, 8))
                break;
            usleep(0x7D0u);
            if (value_1 <= 0x62) {
                ++value_1;
                if ((is_ps5debug_broken & 1) == 0)
                    continue;
            }
            return 0xFFFFFFFFLL;
        }
        return 0;
    }
    return result;
}

// ============================================================================
//  Game Patches
// ============================================================================

// Switches the game's display output to 120 Hz and adjusts the frame lock.
int64 enable_120hz_output(void) {
    int64 result, value_2;
    bool game_memory, value_4;
    int patch_game_code_2, value_1, patch_game_code_3, patch_game_code_4, patch_game_code_5, patch_game_code_6, value_3, patch_game_code_7;
    char *text;
    char *text_2;
    char *text_1;
    uint64 tp[2];
    uint128 buffer_1[4];

    buffer_1[0] = 0u;
    if (output_120hz_state != 2 && (vipatch_config_mask & 0x4000000) != 0) {
        game_memory = (uint32)read_game_memory((void *)(uint32)pid, (int)game_display_settings_address + 24, buffer_1, 16) == 0;
        result = LOW32(buffer_1[0]);
        if (game_memory && LOW32(buffer_1[0]) < 3) {
            if (output_120hz_state) {
                if (LOW32(buffer_1[0]))
                    goto LABEL_6;
            } else {
                tp[0] = 0;
                result = read_game_memory((void *)(uint32)pid, (int)game_image_base + 247230464, tp, 8);
                if (tp[0])
                    return result;
                result = LOW32(buffer_1[0]);
                if (LOW32(buffer_1[0])) {
                LABEL_6:
                    output_120hz_state = 2;
                    log_printf("120 Hz: screen handle 0x%x, IsOutputSupported(120 Hz) = 0x%x, ConfigureOutput = 0x%x");
                    if (LOW32(buffer_1[0]) != 1) {
                        log_line("120 Hz: not offered by this display / the console's Video Output settings: the output stays at 60 Hz, "
                                 "nothing else changed");
                        text_2 = "120 Hz is not available on this display (or it is off in the console's Video Output settings). Staying "
                                 "at 60 Hz.";
                        return notify_and_log(text_2, tp[0]);
                    }
                    if (is_game_code_locked) {
                        text = "120 Hz on: the frame lock is held by the menu (locked code: feat/misc/fps_mode.h)";
                    LABEL_9:
                        log_line(text);
                    LABEL_18:
                        text_2 = "120 Hz output on.";
                        return notify_and_log(text_2, tp[0]);
                    }
                    patch_game_code_2 = patch_game_code(game_image_base + 76165742, &hooks_data_b00c58, &hooks_data_b00c59, 1);
                    if (patch_game_code_2 != 2 && patch_game_code_2 >= 0) {
                        value_1 = patch_game_code_2 == 0;
                        patch_game_code_3 = patch_game_code(game_image_base + 76165768, &hooks_data_b00c68, &hooks_data_b00c69, 1);
                        value_2 = 1;
                        if (patch_game_code_3 != 2 && patch_game_code_3 >= 0) {
                            value_1 += 2 * (patch_game_code_3 == 0);
                            patch_game_code_4 = patch_game_code(game_image_base + 143771678, &hooks_data_b00c78, &hooks_data_b00c79, 1);
                            value_2 = 2;
                            if (patch_game_code_4 != 2 && patch_game_code_4 >= 0) {
                                value_1 += 4 * (patch_game_code_4 == 0);
                                patch_game_code_5 = patch_game_code(game_image_base + 143771704, &hooks_data_b00c88, &hooks_data_b00c89, 1);
                                value_2 = 3;
                                if (patch_game_code_5 != 2 && patch_game_code_5 >= 0) {
                                    value_1 += 8 * (patch_game_code_5 == 0);
                                    patch_game_code_6 =
                                        patch_game_code(game_image_base + 143794828, &hooks_data_b00c98, &hooks_data_b00c99, 1);
                                    value_2 = 4;
                                    if (patch_game_code_6 != 2 && patch_game_code_6 >= 0) {
                                        value_3 = 0;
                                        value_4 = patch_game_code_6 == 0;
                                        patch_game_code_7 =
                                            patch_game_code(game_image_base + 143794855, &hooks_data_b00ca8, &hooks_data_b00ca9, 1);
                                        if (patch_game_code_7 != 2 && patch_game_code_7 >= 0) {
                                            LOW8(tp[0]) = -1;
                                            text = "120 Hz on: frame lock = 120 / fps refreshes (30 fps 4, 40 fps 3, 60 fps 2)";
                                            is_120hz_patch_applied =
                                                write_game_memory((void *)(uint32)pid, (int)game_image_base + 247184136, tp, 1) == 0;
                                            goto LABEL_9;
                                        }
                                        LOW8(value_3) = value_4;
                                        value_2 = 5;
                                        value_1 |= 16 * value_3;
                                    }
                                }
                            }
                        }
                        text_1 = (char *)&hooks_pointer_b00c50 + (uint32)(16 * value_2) - 8;
                        do {
                            if (_bittest(&value_1, --value_2))
                                patch_game_code(*((uint64 *)text_1 - 1) + game_image_base, text_1 + 1, text_1, 1);
                            text_1 -= 16;
                        } while ((uint64)(value_2 + 1) > 1);
                    }
                    log_printf(
                        "120 Hz on, but the frame-lock divider at 0x%lx has %s: left stock (40 FPS works, the rest keeps its 60 Hz lock)");
                    goto LABEL_18;
                }
            }
            if (output_120hz_state == 1) {
                clock_gettime(4, tp);
                result = 1000LL * tp[0];
                if (1000LL * tp[0] + tp[1] / 0xF4240uLL - hook_wait_started_at >= 0xEA61) {
                    output_120hz_state = 2;
                    LOW32(result) = log_line("120 Hz: the game did not open the screen through the hook in 60 s (hook too late?), 60 Hz");
                }
            }
        }
    }
    return result;
}

// Applies the saved VI-Patches one by one and logs each result.
int64 apply_saved_vipatches(int arg_1) {
    int64 result, i, value_4;
    int value_1, value_2;
    uint32 apply_vipatch_2;
    char value_3;
    uint64 value_5;
    char **pointer_1;

    if (!is_game_code_locked) {
        result = (uint32)vipatch_config_mask;
        if ((vipatch_config_mask & 0xFFFFE7FF) != 0 && (vipatch_config_mask & arg_1 & ~vipatch_unsafe_mask & 0x3FFFBF) != 0) {
            if (!vipatch_applying_since)
                increment_counter_file("/data/leonida/config/vipatch.applying");
            clock_gettime(4, &value_4);
            result = (uint32)vipatch_config_mask;
            vipatch_applying_since = (1000 * value_4 + value_5 / 0xF4240) | 1;
        }
        pointer_1 = &hooks_pointer_a34990;
        for (i = 0; i != 22; ++i) {
            value_1 = result & arg_1;
            if (_bittest(&value_1, i)) {
                value_2 = 1 << i;
                if (((1 << i) & vipatch_unsafe_mask) == 0) {
                    vipatch_unsafe_mask |= value_2;
                    apply_vipatch_2 = apply_vipatch(i, 1);
                    if ((value_2 & 0x3FC000) == 0 && apply_vipatch_2 < 2) {
                        vipatch_applied_mask |= value_2;
                        if (apply_vipatch_2 == 1)
                            vipatch_failed_mask |= value_2;
                    }
                    log_printf("VI-Patches saved patch %s: %s", value_3);
                    result = (uint32)vipatch_config_mask;
                }
            }
            pointer_1 += 6;
        }
    }
    return result;
}

// Turns one VI-Patch on or off by writing its code pieces and returns its state.
int64 apply_vipatch(uint32 arg_1, int arg_2) {
    int value_1, value_3, value_4, value_7, value_9, current_vipatch_applied_mask, value_18, value_20, current_vipatch_applied_mask_2,
        value_26, value_29, value_30, value_31, value_32;
    uint32 value_2, value_21, value_27;
    int64 result, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_19, value_23,
        value_24;
    int64 value_25, s1, value_28;
    uint64 value_17, value_22;
    char **pointer_1;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char **pointer_2;
    char *text_7;
    char *text_8;

    value_1 = arg_2;
    text_6 = (char *)arg_1;
    if (arg_2) {
        pointer_1 = &(&hooks_pointer_a34990)[6 * arg_1];
        if (arg_1 == 1) {
            value_2 = *((uint32 *)pointer_1 + 8);
            if ((uint32)read_game_memory((void *)pid, *((uint32 *)pointer_1 + 6) + (int)game_image_base, &s1, value_2))
                return 0xFFFFFFFFLL;
            if (!memcmp(&s1, pointer_1[5], (int)value_2))
                return 1;
        }
        value_3 = 1792;
        if (_bittest(&value_3, arg_1)) {
            s1 = 0;
            read_game_memory((void *)pid, game_image_base + 247230464, &s1, 8);
            if (s1) {
                log_printf("%s: left out, its state lies on the page that another mod uses (0x%lx, a frame generator?)", *pointer_1,
                           game_image_base + 247230464);
                return 2;
            }
        }
    }
    value_32 = 0;
    value_30 = arg_2;
    pointer_2 = &(&hooks_pointer_a34990)[6 * arg_1];
    text_1 = pointer_2[2];
    text_7 = text_1;
    result = 1;
    value_31 = *((uint32 *)pointer_2 + 2);
    value_4 = value_31;
    if (value_31 >= 2)
        result = (uint32)value_31;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_24 = result;
    LOW32(result) = 0;
    value_26 = (1 << arg_1) & 0x600;
    while (2) {
        value_28 = value_5;
        value_9 = value_4 + ~(uint32)value_5;
        if (value_1)
            value_9 = value_5;
        text_2 = &text_1[32 * value_9];
        if (value_1) {
            value_10 = *(uint64 *)text_2 + game_image_base;
            value_11 = *((uint64 *)text_2 + 2);
            goto LABEL_19;
        }
        value_27 = result;
        value_29 = value_7;
        value_25 = value_6;
        current_vipatch_applied_mask_2 = vipatch_applied_mask;
        text_3 = 0;
        do {
            text_8 = text_3;
            if (text_3 != text_6) {
                current_vipatch_applied_mask = current_vipatch_applied_mask_2;
                if (_bittest(&current_vipatch_applied_mask, (uint32)text_8)) {
                    value_13 = *(uint64 *)text_2;
                    value_14 = LOW32((&hooks_pointer_a34990)[6 * (uint64)text_8 + 1]);
                    text_4 = (&hooks_pointer_a34990)[6 * (uint64)text_8 + 2];
                    if ((int)value_14 < 2)
                        value_14 = 1;
                    value_15 = 0;
                    value_16 = 32 * value_14;
                    while (1) {
                        if (*(uint64 *)&text_4[value_15] == value_13) {
                            value_17 = *(int *)&text_4[value_15 + 8];
                            if ((uint32)value_17 == *((uint32 *)text_2 + 2)) {
                                text_5 = text_2;
                                value_18 = memcmp(*(void **)&text_4[value_15 + 24], *((void **)text_2 + 3), value_17);
                                text_2 = text_5;
                                if (!value_18)
                                    break;
                            }
                        }
                        value_15 += 32;
                        if (value_16 == value_15)
                            goto LABEL_25;
                    }
                    value_1 = value_30;
                    value_6 = value_25;
                    goto LABEL_13;
                }
            }
        LABEL_25:
            text_3 = text_8 + 1;
        } while (text_8 != (uint8 *)0x10LL + 5);
        value_19 = *((uint64 *)text_2 + 2);
        value_6 = value_25;
        if (!value_19 && value_26) {
            value_1 = value_30;
        LABEL_13:
            value_4 = value_31;
            result = value_27;
            value_8 = value_28;
            value_7 = value_29;
            text_1 = text_7;
            goto LABEL_14;
        }
        value_1 = value_30;
        value_4 = value_31;
        value_7 = value_29;
        text_1 = text_7;
        if (value_28 != 0 && value_32 == 0) {
            value_32 = 0;
            if (!value_19) {
                text_8 = text_2;
                usleep(0x30D40u);
                text_2 = text_8;
                value_32 = 1;
            }
        }
        value_10 = *(uint64 *)text_2 + game_image_base;
        value_11 = *((uint64 *)text_2 + 3);
    LABEL_19:
        result = ((int64 (*)())patch_game_code)(value_10, value_11);
        if ((int)result >= 0 && (uint32)result != 2) {
            value_8 = value_28;
            value_12 = 1LL << value_28;
            if ((uint32)result)
                value_12 = 0;
            value_7 |= (uint32)result == 0;
            value_6 |= value_12;
        LABEL_14:
            value_5 = value_8 + 1;
            if (value_5 != value_24)
                continue;
            value_20 = value_24;
            if ((uint32)value_24 != value_4)
                goto LABEL_45;
            return (value_1 != 0) & (uint8)(value_7 == 0);
        }
        break;
    }
    value_20 = value_28;
    if ((uint32)value_28 == value_4)
        return (value_1 != 0) & (uint8)(value_7 == 0);
LABEL_45:
    if (value_1 && value_20 > 0) {
        value_21 = result;
        value_22 = (uint32)value_20 + 1LL;
        value_23 = 32LL * (uint32)value_20 - 8;
        do {
            if (_bittest64(&value_6, (uint8)(value_22 - 2)))
                ((int64 (*)())patch_game_code)(*(uint64 *)&pointer_2[2][value_23 - 24] + game_image_base,
                                               *(uint64 *)&pointer_2[2][value_23]);
            --value_22;
            value_23 -= 32;
        } while (value_22 > 1);
        return value_21;
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Switches the game's display output to 120 Hz and adjusts the frame lock.
int64 enable_120hz_output_80d60(void) {
    int64 result, value_2;
    bool game_memory, value_4;
    int patch_game_code_2, value_1, patch_game_code_3, patch_game_code_4, patch_game_code_5, patch_game_code_6, value_3, patch_game_code_7;
    char *text;
    char *text_2;
    char *text_1;
    uint64 tp[2];
    uint128 buffer_1[4];

    buffer_1[0] = 0u;
    if (output_120hz_state_v1003 != 2 && (vipatch_config_mask_v1003 & 0x4000000) != 0) {
        game_memory = (uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)game_display_settings_address_v1003 + 24,
                                                     buffer_1, 16) == 0;
        result = LOW32(buffer_1[0]);
        if (game_memory && LOW32(buffer_1[0]) < 3) {
            if (output_120hz_state_v1003) {
                if (LOW32(buffer_1[0]))
                    goto LABEL_6;
            } else {
                tp[0] = 0;
                result = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)game_image_base_v1003 + 246296576, tp, 8);
                if (tp[0])
                    return result;
                result = LOW32(buffer_1[0]);
                if (LOW32(buffer_1[0])) {
                LABEL_6:
                    output_120hz_state_v1003 = 2;
                    log_printf_7eef0("120 Hz: screen handle 0x%x, IsOutputSupported(120 Hz) = 0x%x, ConfigureOutput = 0x%x");
                    if (LOW32(buffer_1[0]) != 1) {
                        log_line_7ede0("120 Hz: not offered by this display / the console's Video Output settings: the output stays at 60 "
                                       "Hz, nothing else changed");
                        text_2 = "120 Hz is not available on this display (or it is off in the console's Video Output settings). Staying "
                                 "at 60 Hz.";
                        return notify_and_log_7efb0(text_2, tp[0]);
                    }
                    if (is_game_code_locked_v1003) {
                        text = "120 Hz on: the frame lock is held by the menu (locked code: feat/misc/fps_mode.h)";
                    LABEL_9:
                        log_line_7ede0(text);
                    LABEL_18:
                        text_2 = "120 Hz output on.";
                        return notify_and_log_7efb0(text_2, tp[0]);
                    }
                    patch_game_code_2 = patch_game_code_85c50(game_image_base_v1003 + 74809774, &hooks_data_b46918, &hooks_data_b46919, 1);
                    if (patch_game_code_2 != 2 && patch_game_code_2 >= 0) {
                        value_1 = patch_game_code_2 == 0;
                        patch_game_code_3 =
                            patch_game_code_85c50(game_image_base_v1003 + 74809800, &hooks_data_b46928, &hooks_data_b46929, 1);
                        value_2 = 1;
                        if (patch_game_code_3 != 2 && patch_game_code_3 >= 0) {
                            value_1 += 2 * (patch_game_code_3 == 0);
                            patch_game_code_4 =
                                patch_game_code_85c50(game_image_base_v1003 + 143201742, &hooks_data_b46938, &hooks_data_b46939, 1);
                            value_2 = 2;
                            if (patch_game_code_4 != 2 && patch_game_code_4 >= 0) {
                                value_1 += 4 * (patch_game_code_4 == 0);
                                patch_game_code_5 =
                                    patch_game_code_85c50(game_image_base_v1003 + 143201768, &hooks_data_b46948, &hooks_data_b46949, 1);
                                value_2 = 3;
                                if (patch_game_code_5 != 2 && patch_game_code_5 >= 0) {
                                    value_1 += 8 * (patch_game_code_5 == 0);
                                    patch_game_code_6 =
                                        patch_game_code_85c50(game_image_base_v1003 + 143224892, &hooks_data_b46958, &hooks_data_b46959, 1);
                                    value_2 = 4;
                                    if (patch_game_code_6 != 2 && patch_game_code_6 >= 0) {
                                        value_3 = 0;
                                        value_4 = patch_game_code_6 == 0;
                                        patch_game_code_7 = patch_game_code_85c50(game_image_base_v1003 + 143224919, &hooks_data_b46968,
                                                                                  &hooks_data_b46969, 1);
                                        if (patch_game_code_7 != 2 && patch_game_code_7 >= 0) {
                                            LOW8(tp[0]) = -1;
                                            text = "120 Hz on: frame lock = 120 / fps refreshes (30 fps 4, 40 fps 3, 60 fps 2)";
                                            is_120hz_patch_applied_v1003 =
                                                write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                                        (int)game_image_base_v1003 + 246252072, tp, 1) == 0;
                                            goto LABEL_9;
                                        }
                                        LOW8(value_3) = value_4;
                                        value_2 = 5;
                                        value_1 |= 16 * value_3;
                                    }
                                }
                            }
                        }
                        text_1 = (char *)&hooks_pointer_b46910 + (uint32)(16 * value_2) - 8;
                        do {
                            if (_bittest(&value_1, --value_2))
                                patch_game_code_85c50(*((uint64 *)text_1 - 1) + game_image_base_v1003, text_1 + 1, text_1, 1);
                            text_1 -= 16;
                        } while ((uint64)(value_2 + 1) > 1);
                    }
                    log_printf_7eef0(
                        "120 Hz on, but the frame-lock divider at 0x%lx has %s: left stock (40 FPS works, the rest keeps its 60 Hz lock)");
                    goto LABEL_18;
                }
            }
            if (output_120hz_state_v1003 == 1) {
                clock_gettime(4, tp);
                result = 1000LL * tp[0];
                if (1000LL * tp[0] + tp[1] / 0xF4240uLL - hook_wait_started_at_v1003 >= 0xEA61) {
                    output_120hz_state_v1003 = 2;
                    LOW32(result) =
                        log_line_7ede0("120 Hz: the game did not open the screen through the hook in 60 s (hook too late?), 60 Hz");
                }
            }
        }
    }
    return result;
}

// Applies the saved VI-Patches one by one and logs each result.
int64 apply_saved_vipatches_81180(int arg_1) {
    int64 result, i, value_3;
    int value_1, value_2;
    uint32 apply_vipatch_2;
    uint64 value_4;
    char **pointer_1;

    if (!is_game_code_locked_v1003) {
        result = (uint32)vipatch_config_mask_v1003;
        if ((vipatch_config_mask_v1003 & 0xFFFFE7FF) != 0 &&
            (vipatch_config_mask_v1003 & arg_1 & ~vipatch_unsafe_mask_v1003 & 0x3FFFBF) != 0) {
            if (!vipatch_applying_since_v1003)
                increment_counter_file_81f90("/data/leonida/config/vipatch.applying");
            clock_gettime(4, &value_3);
            result = (uint32)vipatch_config_mask_v1003;
            vipatch_applying_since_v1003 = (1000 * value_3 + value_4 / 0xF4240) | 1;
        }
        pointer_1 = &hooks_pointer_a37de0;
        for (i = 0; i != 22; ++i) {
            value_1 = result & arg_1;
            if (_bittest(&value_1, i)) {
                value_2 = 1 << i;
                if (((1 << i) & vipatch_unsafe_mask_v1003) == 0) {
                    vipatch_unsafe_mask_v1003 |= value_2;
                    apply_vipatch_2 = apply_vipatch_86d50(i, 1);
                    if ((value_2 & 0x3FC000) == 0 && apply_vipatch_2 < 2) {
                        vipatch_applied_mask_v1003 |= value_2;
                        if (apply_vipatch_2 == 1)
                            vipatch_failed_mask_v1003 |= value_2;
                    }
                    log_printf_7eef0("VI-Patches saved patch %s: %s");
                    result = (uint32)vipatch_config_mask_v1003;
                }
            }
            pointer_1 += 6;
        }
    }
    return result;
}

extern Vec256 ymmword_10EA3D0;

// Places a stub in the game and redirects the pad import so one function can be called.
int64 prepare_one_shot_call_82040(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int value_1, current_game_image_base_v1003, value_13, value_14, value_15, value_16, value_17, value_18, value_19, value_20;
    int64 value_2, value_3, value_6, value_9, value_10, result, value_11, value_12, value_23, value_24, value_25;
    bool value_4, value_22;
    uint64 value_5, value_7;
    uint32 current_one_shot_call_slot_v1003, value_21;
    char value_8;
    Vec256 s2;
    char *text;
    uint64 buffer_1[16];
    char s1[128];
    uint64 buffer_2[16];
    uint8 buffer_3[28];

    value_24 = 0;
    if (menu_install_stage_v1003 == 4)
        return 0xFFFFFFFFLL;
    menu_install_stage_v1003 = 6;
    wide_1 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
    *(uint128 *)&buffer_3[12] = data_10ea40c;
    *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
    *(uint128 *)&s2.m256_f32[4] = wide_1;
    wide_5 = *(uint128 *)&data_10ea3f0;
    *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
    value_25 = arg_1;
    if (is_game_code_locked_v1003 == 1) {
        value_1 = -1;
        value_2 = game_image_base_v1003 + 246296576;
        one_shot_call_slot_v1003 = game_image_base_v1003 + 246296576;
        if (game_image_base_v1003 + 246296832 <= (uint64)(game_image_base_v1003 + 246300672)) {
            while (2) {
                wide_2 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
                one_shot_call_code_address_v1003 = value_2 + 128;
                *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
                *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
                *(uint128 *)&s2.m256_f32[4] = wide_2;
                wide_5 = *(uint128 *)&data_10ea3f0;
                *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
                *(float *)((char *)&s2.m256_f32[1] + 2) = NAN;
                *(uint32 *)&buffer_3[24] = -204;
                if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, value_2, buffer_1, 256)) {
                    if (!memcmp(s1, &s2, 0x4Cu)) {
                        value_1 = 1;
                    } else {
                        value_3 = 0;
                        do {
                            if ((uint32)value_3 == 256) {
                                value_1 = 0;
                                goto LABEL_21;
                            }
                            value_4 = *((uint8 *)buffer_1 + value_3++) == 0;
                        } while (value_4);
                        value_2 = one_shot_call_slot_v1003 + 256;
                        value_5 = one_shot_call_slot_v1003 + 512;
                        one_shot_call_slot_v1003 += 256;
                        if (value_5 <= game_image_base_v1003 + 246300672)
                            continue;
                    }
                }
                break;
            }
        }
    } else {
        wide_3 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
        one_shot_call_code_address_v1003 = game_image_base_v1003 + 153922848;
        one_shot_call_slot_v1003 = game_image_base_v1003 + 239078528;
        *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
        *(uint128 *)&s2.m256_f32[4] = wide_3;
        wide_5 = *(uint128 *)&data_10ea3f0;
        *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
        *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
        *(float *)((char *)&s2.m256_f32[1] + 2) = 6.9294172e-36;
        *(uint32 *)&buffer_3[24] = 85155604;
        value_1 = -1;
        if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 153916160,
                                            &one_shot_original_code_v1003, 11520)) {
            if (!memcmp(&hooks_data_4483970, &s2, 0x4Cu)) {
                result = 0xFFFFFFFFLL;
                if (is_ps5debug_broken_v1003)
                    return result;
                goto LABEL_23;
            }
            current_one_shot_call_slot_v1003 = one_shot_call_slot_v1003;
            if (one_shot_call_slot_v1003 + 128 <= (uint64)(game_image_base_v1003 + 239090560)) {
                while (2) {
                    if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, current_one_shot_call_slot_v1003, buffer_2, 128)) {
                        value_6 = 0;
                        do {
                            if ((uint32)value_6 == 128) {
                                value_11 = 0;
                                do {
                                    if ((uint32)value_11 == 96) {
                                        value_19 = 6688;
                                    LABEL_68:
                                        wide_4 = *(uint128 *)&ymmword_10EA3D0.m256_f32[4];
                                        value_1 = 0;
                                        value_23 = game_image_base_v1003 + (uint32)value_19 + 153916160;
                                        one_shot_call_code_address_v1003 = value_23;
                                        *(uint64 *)&buffer_3[16] = 0x25FF5B5F5E000000LL;
                                        *(uint128 *)s2.m256_f32 = *(uint128 *)ymmword_10EA3D0.m256_f32;
                                        *(uint128 *)&s2.m256_f32[4] = wide_4;
                                        wide_5 = *(uint128 *)&data_10ea3f0;
                                        *(uint128 *)buffer_3 = *(uint128 *)((char *)&data_10ea3fc + 4);
                                        *(uint32 *)((char *)&s2.m256_f32[1] + 2) = one_shot_call_slot_v1003 - value_23 - 10;
                                        *(uint32 *)&buffer_3[24] = one_shot_call_slot_v1003 - value_23 - 76;
                                        if ((game_image_base_v1003 + 153922848) ^ value_23 |
                                            (game_image_base_v1003 + 239078528) ^ one_shot_call_slot_v1003) {
                                            value_1 = 0;
                                            log_printf_7eef0("one-shot call: another mod sits at 0x%lx or 0x%lx, moved to 0x%lx / 0x%lx",
                                                             game_image_base_v1003 + 153922848, game_image_base_v1003 + 239078528, value_23,
                                                             one_shot_call_slot_v1003);
                                        }
                                        goto LABEL_21;
                                    }
                                    value_4 = *((uint8 *)&one_shot_original_code_v1003 + value_11 + 6688) == 0;
                                    ++value_11;
                                } while (value_4);
                                value_12 = 0;
                                value_13 = 0;
                                value_14 = 0;
                                value_15 = 0;
                                do {
                                    if (*((uint8 *)&one_shot_original_code_v1003 + value_12)) {
                                        value_16 = value_12 - value_13;
                                        value_13 = value_12 + 1;
                                        if (value_16 > value_15) {
                                            value_15 = value_16;
                                            value_14 = value_12;
                                        }
                                    }
                                    ++value_12;
                                } while (value_12 != 11520);
                                value_20 = 11520 - value_13;
                                value_21 = (value_14 & 0xFFFFFFF0) - 128;
                                value_22 = 11520 - value_13 <= value_15;
                                if (11520 - value_13 <= value_15)
                                    value_20 = value_15;
                                value_19 = 11392;
                                if (value_22)
                                    value_19 = value_21;
                                if (value_20 >= 176 && value_19 >= 0)
                                    goto LABEL_68;
                                goto LABEL_21;
                            }
                            value_4 = *((uint8 *)buffer_2 + value_6++) == 0;
                        } while (value_4);
                        current_one_shot_call_slot_v1003 = one_shot_call_slot_v1003 + 256;
                        value_7 = one_shot_call_slot_v1003 + 384;
                        one_shot_call_slot_v1003 += 256;
                        if (value_7 <= game_image_base_v1003 + 239090560)
                            continue;
                    }
                    break;
                }
            }
        }
    }
LABEL_21:
    if (is_ps5debug_broken_v1003)
        return 0xFFFFFFFFLL;
    if (value_1 == 1) {
    LABEL_23:
        if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 8, &value_24, 8)) {
            if (value_24 == 2) {
                log_printf_7eef0("one-shot call: the game is still suspended inside an earlier one", 1.968339234056331e-306,
                                 1.984068447646885e-114, 55.0882635431104);
                menu_install_stage_v1003 = 4;
                return 0xFFFFFFFFLL;
            }
            current_game_image_base_v1003 = game_image_base_v1003;
            value_8 = 1;
            goto LABEL_43;
        }
        return 0xFFFFFFFFLL;
    }
    current_game_image_base_v1003 = game_image_base_v1003;
    if (value_1 < 0) {
        value_9 = game_image_base_v1003 + 153916160;
        text = "one-shot call: no room, other mods fill the zeros behind the game's code (0x%lx) or 0x%lx";
        value_10 = game_image_base_v1003 + 246296576;
        if (!is_game_code_locked_v1003)
            value_10 = game_image_base_v1003 + 239078528;
        goto LABEL_57;
    }
    value_8 = 0;
LABEL_43:
    buffer_1[0] = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, current_game_image_base_v1003 + 175401080, buffer_1, 8);
    value_9 = buffer_1[0];
    value_10 = value_25;
    value_24 = buffer_1[0];
    if (buffer_1[0] != value_25) {
        text = "one-shot call: the pad import holds 0x%lx, not 0x%lx any more";
    LABEL_57:
        log_printf_7eef0(text, value_9, value_10, 1.968339234056331e-306, 1.984068447646885e-114, 55.0882635431104);
        menu_install_stage_v1003 = 3;
        return 0xFFFFFFFFLL;
    }
    one_shot_call_memory_v1003 = value_25;
    is_one_shot_call_installed_v1003 = 1;
    if (value_8 &&
            (uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 8, &hooks_data_b469d0, 120) ||
        (buffer_1[0] = value_25, (uint32)write_game_memory_83b50((void *)game_process_pid_v1003, one_shot_call_slot_v1003, buffer_1, 8)) ||
        (uint32)write_game_memory_83b50((void *)game_process_pid_v1003, one_shot_call_code_address_v1003, &s2, 76) ||
        (uint32)read_game_memory_81670((void *)game_process_pid_v1003, one_shot_call_code_address_v1003, buffer_1, 76) ||
        memcmp(buffer_1, &s2, 0x4Cu) ||
        (buffer_2[0] = 0, read_game_memory_81670((void *)game_process_pid_v1003, one_shot_call_slot_v1003, buffer_2, 8),
         buffer_2[0] != value_25) ||
        (buffer_2[0] = 0, read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 175401080, buffer_2, 8),
         buffer_2[0] != value_25)) {
        log_printf_7eef0("one-shot call: not written", 1.968339234056331e-306, 1.984068447646885e-114, 55.0882635431104);
        goto LABEL_59;
    }
    one_shot_call_old_protection_v1003 = 0;
    if (is_game_code_locked_v1003 == 1) {
        LOW32(buffer_2[0]) = 0;
        if ((int)find_game_memory_map_80930((void *)game_process_pid_v1003, one_shot_call_slot_v1003, buffer_2, 0) <= 0 ||
            (value_17 = buffer_2[0], value_18 = LOW32(buffer_2[0]) | 4,
             (uint32)set_game_memory_protection_83190(game_process_pid_v1003, one_shot_call_slot_v1003, 0x100u, LOW32(buffer_2[0]) | 4u))) {
            log_printf_7eef0("one-shot call: 0x%lx could not be made executable", one_shot_call_slot_v1003);
        LABEL_59:
            remove_one_shot_call_82ac0();
            return 0xFFFFFFFFLL;
        }
        one_shot_call_old_protection_v1003 = value_17;
        log_printf_7eef0("one-shot call: in the game's data at 0x%lx, rights 0x%x -> 0x%x", one_shot_call_slot_v1003, value_17, value_18);
    }
    is_one_shot_call_installed_v1003 = 0;
    if ((uint32)write_hook_slot_85af0(game_image_base_v1003 + 175401080, value_25, one_shot_call_code_address_v1003))
        goto LABEL_59;
    result = 0;
    menu_install_stage_v1003 = 0;
    return result;
}

// Restores the pad import, clears the stub and resets the page rights.
void remove_one_shot_call_82ac0(void) {
    int64 current_one_shot_call_memory_v1003, value_2;
    uint32 value_1;
    uint64 buffer_1[6];

    current_one_shot_call_memory_v1003 = one_shot_call_memory_v1003;
    value_2 = 2;
    if (one_shot_call_memory_v1003) {
        if (!is_one_shot_call_installed_v1003) {
            if (is_ps5debug_broken_v1003) {
            LABEL_15:
                log_printf_7eef0("pad import not put back: the stub stays in, it passes every read on");
                return;
            }
            value_1 = 0;
            while (1) {
                buffer_1[0] = current_one_shot_call_memory_v1003;
                if (!(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 175401080, buffer_1, 8)) {
                    buffer_1[0] = 0;
                    read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 175401080, buffer_1, 8);
                    if (buffer_1[0] == current_one_shot_call_memory_v1003)
                        break;
                }
                usleep(0x7D0u);
                if (value_1 <= 0x62) {
                    ++value_1;
                    if ((is_ps5debug_broken_v1003 & 1) == 0)
                        continue;
                }
                goto LABEL_15;
            }
            --installed_hook_count_v1003;
            is_one_shot_call_installed_v1003 = 1;
            usleep(0x186A0u);
        }
        if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 8, &value_2, 8)) {
            if (value_2) {
                if (value_2 == 1) {
                    buffer_1[0] = 0;
                    write_game_memory_83b50((void *)game_process_pid_v1003, one_shot_call_slot_v1003 + 8, buffer_1, 8);
                }
                log_printf_7eef0("one-shot call: the game is suspended, its code stays until the next loader");
            LABEL_8:
                one_shot_call_memory_v1003 = 0;
                is_one_shot_call_installed_v1003 = 0;
                return;
            }
            if (!(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, one_shot_call_code_address_v1003, &hooks_data_b46a80,
                                                 76) &&
                !(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, one_shot_call_slot_v1003, &hooks_data_b46a80, 128)) {
                if (one_shot_call_old_protection_v1003 &&
                    (uint32)set_game_memory_protection_83190(game_process_pid_v1003, one_shot_call_slot_v1003, 0x100u,
                                                             one_shot_call_old_protection_v1003))
                    log_printf_7eef0("one-shot call: the rights of 0x%lx not put back (harmless)", one_shot_call_slot_v1003);
                goto LABEL_8;
            }
        }
    }
}

// Swaps a pointer in the game, remembers it for rollback and verifies the write.
int64 write_hook_slot_85af0(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1, value_4;
    int value_2;
    int64 value_3, text;
    void *current_game_process_pid_v1003;
    uint64 buffer_1[6];

    value_1 = arg_1;
    buffer_1[0] = 0;
    text = arg_3;
    value_2 = installed_hook_count_v1003 + 1;
    value_3 = 16LL * installed_hook_count_v1003;
    *(uint64 *)((char *)&hook_slot_backups_v1003 + value_3) = arg_1;
    current_game_process_pid_v1003 = (void *)game_process_pid_v1003;
    *(uint64 *)((char *)&hook_slot_backups_v1003 + value_3 + 8) = arg_2;
    installed_hook_count_v1003 = value_2;
    value_4 = -1;
    if (!(uint32)write_game_memory_83b50(current_game_process_pid_v1003, value_1, &text, 8) &&
        !(uint32)read_game_memory_81670((void *)game_process_pid_v1003, value_1, buffer_1, 8))
        value_4 = -(buffer_1[0] != arg_3);
    log_printf_7eef0("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s");
    return value_4;
}

// Appends a two value record with a name to a table kept in the game.
int64 record_hook_entry_85be0(int64 arg_1, int64 arg_2, int64 text) {
    int64 result;
    Vec256 vector_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    memset(&vector_1, 0, sizeof(vector_1));
    if (next_hook_entry_address_v1003) {
        snprintf((char *)&vector_1, 0x20u, "%s", (char *)text);
        result = write_game_memory_83b50((void *)game_process_pid_v1003, next_hook_entry_address_v1003, buffer_1, 48);
        next_hook_entry_address_v1003 += 48;
    }
    return result;
}

// Writes a code patch into the game after checking the range and reads it back.
int64 patch_game_code_85c50(uint64 arg_1, const void *pointer_1, void *pointer_2, int64 arg_2) {
    int value_1, value_2, value_6, value_8, value_10, value_11, game_memory, game_memory_2, value_15, value_16, value_17, game_memory_81670,
        value_18, value_24;
    int value_29;
    int64 result, value_14, value_19, value_21, value_23, value_25, value_26, value_28;
    bool value_3, value_22;
    uint64 value_4, value_9, value_12, value_13, value_20, value_27, value_30, value_31;
    uint32 value_5, value_7;
    void *pointer_3;
    void *pointer_4;
    void *pointer_5;
    void *pointer_6;
    void *pointer_7;
    int64 *code_patch_verify_buffer_v1003_2;
    int64 *pointer_8;
    int64 *pointer_9;
    int64 dest[18];
    int64 buffer_1[18];
    uint64 s1[18];
    void *pointer_10;
    uint64 n[6];

    value_1 = arg_1 & 7;
    value_2 = arg_2 + value_1 + 14;
    if ((int)arg_2 + value_1 + 7 >= 0)
        value_2 = arg_2 + value_1 + 7;
    if (arg_1 == game_image_base_v1003) {
        log_printf_7eef0("code patch left out: its place in game 01.003.001 is not known");
        return 2;
    }
    if (arg_1 < (uint64)0x401000LL + game_image_base_v1003)
        return 0xFFFFFFFFLL;
    value_3 = pointer_2 == 0 || pointer_1 == 0;
    value_4 = game_image_base_v1003 + 153927680;
    if (!value_3)
        value_4 = game_image_base_v1003 + 170033152;
    if (arg_1 + (int)arg_2 > value_4)
        return 0xFFFFFFFFLL;
    pointer_3 = &hooks_data_b487f0;
    pointer_4 = pointer_1;
    if (!pointer_1)
        pointer_4 = &hooks_data_b487f0;
    if (pointer_2)
        pointer_3 = pointer_2;
    if (value_3) {
        if ((uint32)(arg_2 - 2049) < 0xFFFFF800)
            return 0xFFFFFFFFLL;
        pointer_5 = pointer_3;
        value_5 = arg_2;
        n[0] = (int)arg_2;
        if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, arg_1, &code_patch_verify_buffer_v1003, arg_2))
            return 0xFFFFFFFFLL;
        if (memcmp(&code_patch_verify_buffer_v1003, pointer_5, n[0])) {
            value_6 = memcmp(&code_patch_verify_buffer_v1003, pointer_4, n[0]);
            result = 2;
            if (value_6)
                return result;
            if (!is_ps5debug_broken_v1003) {
                value_7 = 0;
                while ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, arg_1, pointer_5, value_5)) {
                    usleep(0x7D0u);
                    if (value_7 <= 0x62) {
                        ++value_7;
                        if ((is_ps5debug_broken_v1003 & 1) == 0)
                            continue;
                    }
                    return 0xFFFFFFFFLL;
                }
                game_memory_81670 = read_game_memory_81670((void *)game_process_pid_v1003, arg_1, &code_patch_verify_buffer_v1003, value_5);
                value_12 = n[0];
                value_18 = game_memory_81670;
                result = 0xFFFFFFFFLL;
                if (!value_18) {
                    code_patch_verify_buffer_v1003_2 = (int64 *)&code_patch_verify_buffer_v1003;
                    pointer_7 = pointer_5;
                    return (uint32) - (memcmp(code_patch_verify_buffer_v1003_2, pointer_7, value_12) != 0);
                }
                return result;
            }
            return 0xFFFFFFFFLL;
        }
        return 1;
    }
    if ((int)arg_2 <= 0)
        return 0xFFFFFFFFLL;
    value_8 = value_2 >> 3;
    if ((uint32)value_8 > 0x11)
        return 0xFFFFFFFFLL;
    value_27 = arg_1;
    pointer_10 = pointer_3;
    value_28 = arg_2;
    n[0] = (int)arg_2;
    LOW32(value_30) = 8 * value_8;
    if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (uint32)arg_1 & 0xFFFFFFF8, s1, (uint32)(8 * value_8)))
        return 0xFFFFFFFFLL;
    value_31 = arg_1 & 0xFFFFFFFFFFFFFFF8LL;
    value_9 = value_27 & 7;
    if (!memcmp((char *)s1 + value_9, pointer_2, n[0]))
        return 1;
    value_10 = memcmp((char *)s1 + value_9, pointer_1, n[0]);
    result = 2;
    if (value_10)
        return result;
    value_29 = value_1 + value_28;
    memcpy(dest, s1, (uint32)value_30);
    pointer_6 = pointer_2;
    value_11 = value_29;
    value_30 = value_9;
    memcpy((char *)dest + value_9, pointer_6, n[0]);
    if ((uint32)value_11 > 8) {
        value_13 = value_31;
        if (value_1 == 7)
            return 0xFFFFFFFFLL;
        value_14 = value_31;
        buffer_1[0] = s1[0];
        *(uint16 *)((char *)buffer_1 + value_30) = -277;
        if ((uint32)write_game_pointer_retrying_a16a0(value_14, buffer_1[0])) {
            if (is_ps5debug_broken_v1003 == 1)
                connect_ps5debug_7f570();
            value_15 = value_8;
            value_16 = value_8 + 1;
            value_17 = 8 * value_15 - 8;
            do {
                write_game_pointer_retrying_a16a0(value_13 + (value_17 & 0xFFFFFFF8), *(uint64 *)((char *)s1 + (value_17 & 0xFFFFFFF8)));
                --value_16;
                value_17 -= 8;
            } while (value_16 > 1);
            return 0xFFFFFFFFLL;
        }
        usleep(0x3E8u);
        value_19 = (uint32)(value_8 - 1);
        if (value_11 >= 9) {
            value_23 = value_19;
            value_24 = value_8;
            while (1) {
                value_25 = dest[value_23];
                if (value_25 != s1[value_23]) {
                    if ((uint32)write_game_pointer_retrying_a16a0(value_31 + value_23 * 8, value_25))
                        break;
                }
                --value_24;
                --value_23;
                if (value_24 <= 1)
                    goto LABEL_47;
            }
            if (is_ps5debug_broken_v1003 == 1)
                connect_ps5debug_7f570();
            pointer_9 = &s1[value_19];
            value_26 = value_31 + 8 * value_19;
            do {
                write_game_pointer_retrying_a16a0(value_26, *pointer_9--);
                value_26 -= 8;
                value_22 = value_8-- <= 1;
            } while (!value_22);
            return 0xFFFFFFFFLL;
        }
    LABEL_47:
        value_20 = value_31;
        if ((uint32)write_game_pointer_retrying_a16a0(value_31, dest[0])) {
            if (is_ps5debug_broken_v1003 == 1)
                connect_ps5debug_7f570();
            pointer_8 = &s1[value_19];
            value_21 = value_20 + 8 * value_19;
            do {
                write_game_pointer_retrying_a16a0(value_21, *pointer_8--);
                value_21 -= 8;
                value_22 = value_8-- <= 1;
            } while (!value_22);
            return 0xFFFFFFFFLL;
        }
    } else if ((uint32)write_game_pointer_retrying_a16a0(value_31, dest[0])) {
        return 0xFFFFFFFFLL;
    }
    game_memory = read_game_memory_81670((void *)game_process_pid_v1003, value_27, buffer_1, value_28);
    value_12 = n[0];
    game_memory_2 = game_memory;
    result = 0xFFFFFFFFLL;
    if (!game_memory_2) {
        pointer_7 = pointer_10;
        code_patch_verify_buffer_v1003_2 = buffer_1;
        return (uint32) - (memcmp(code_patch_verify_buffer_v1003_2, pointer_7, value_12) != 0);
    }
    return result;
}

// Points the script interpreter's table at the menu's page to count and run natives.
const char *hook_script_interpreter_860d0(const char *text_1, int64 arg_1) {
    int64 value_1, value_2, current_game_image_base_v1003, current_game_image_base_v1003_2, value_4, current_game_image_base_v1003_3,
        current_next_hook_entry_address_v1003, value_9, value_12, value_13, value_16, value_18, value_20, value_22;
    int64 value_24, value_26, value_47;
    uint64 value_3, value_15, value_17, value_19, value_21, value_23, value_25, value_27;
    int value_6, value_7, s2, value_29, value_31, value_34, value_36, value_39, value_41, value_44;
    uint32 value_8;
    uint16 value_10;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    char value_11, value_14, value_28, value_33, value_38, value_43, value_46;
    int16 value_30, value_32, value_35, value_37, value_40, value_42, value_45;
    char *value_5;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    uint64 buffer_1[2];
    uint128 s[2];
    uint8 s1[15];
    uint8 buffer_2[15];
    uint8 buffer_3[23];
    uint8 buffer_4[18];
    char *text_6;

    value_1 = game_image_base_v1003 + 170083480;
    value_47 = arg_1;
    *(uint64 *)s1 = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 170083480, s1, 8);
    value_2 = *(uint64 *)s1;
    *(uint64 *)s1 = 0;
    read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 243673504, s1, 8);
    current_game_image_base_v1003 = game_image_base_v1003;
    value_3 = *(uint64 *)s1;
    log_printf_7eef0("script table 0x%lx entry %d: 0x%lx (the game's own 0x%lx), natives count from 0x%lx",
                     game_image_base_v1003 + 170082368, 139, value_2, (char *)&data_11d3fb0 + game_image_base_v1003, *(uint64 *)s1);
    current_game_image_base_v1003_2 = game_image_base_v1003;
    if ((uint8 *)value_2 == (uint8 *)((char *)&data_11d3fb0 + game_image_base_v1003)) {
        value_4 = current_game_image_base_v1003 + 117018288;
    } else {
        if ((value_2 & 0x3FFF) != 0x400)
            return "another mod sits in the script interpreter's table";
        if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, value_2, s1, 57))
            return "another mod sits in the script interpreter's table";
        value_4 = value_2 - 1008;
        if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)value_2 - 1008, &s2, 6))
            return "another mod sits in the script interpreter's table";
        if (*(uint64 *)s1 ^ 0xC0B60F04E8C1D089LL | *(uint64 *)&s1[3] ^ 0xD8D48C0B60F04E8LL)
            return "another mod sits in the script interpreter's table";
        if (LOW32(vector_1.m256_f32[7]) ^ 0x25FF | (uint16)wide_1)
            return "another mod sits in the script interpreter's table";
        current_game_image_base_v1003_2 = game_image_base_v1003;
        if (*(uint8 **)((char *)&wide_1 + 2) != (uint8 *)((char *)&data_11d3fb0 + game_image_base_v1003) || s2 ^ 0x25FF | value_10)
            return "another mod sits in the script interpreter's table";
    }
    if (value_4 != current_game_image_base_v1003_2 + 117018288) {
        log_printf_7eef0("GoodLoader is in that table already: its mods run behind our page");
        current_game_image_base_v1003_2 = game_image_base_v1003;
    }
    if (value_3 != current_game_image_base_v1003_2 + 0x400000)
        return "the game counts its natives from another place";
    value_5 = "our page is too far from the game";
    text_6 = text_1;
    if ((uint64)text_1 > value_3 && (uint64)&text_1[-value_3 + 0x4000] <= 0x100000000LL) {
        value_6 = current_game_image_base_v1003_2 - value_3;
        value_46 = 0;
        wide_5 = 0u;
        wide_3 = 0u;
        wide_4 = 0u;
        memset(&vector_6, 0, sizeof(vector_6));
        memset(&vector_5, 0, sizeof(vector_5));
        memset(&vector_4, 0, sizeof(vector_4));
        *(uint128 *)&buffer_4[2] = 0u;
        memset(&vector_2, 0, 17);
        *(uint128 *)&buffer_3[7] = 0u;
        wide_2 = 0u;
        *(uint64 *)&buffer_2[7] = 0;
        value_14 = 0;
        wide_1 = 0u;
        value_11 = 0;
        memset(&vector_1, 0, sizeof(vector_1));
        *(uint64 *)s1 = 0x5F0000003915FF57LL;
        *(uint64 *)&s1[7] = 0xC30000003A25FF5FLL;
        value_12 = value_47 + 28854;
        *(uint64 *)buffer_2 = value_2;
        *(uint16 *)((char *)&vector_2.m256_f32[4] + 1) = -1407;
        *(uint32 *)((char *)&vector_2.m256_f32[4] + 3) = value_6 + 117018288;
        *(uint16 *)((char *)&vector_2.m256_f32[5] + 3) = 1397;
        BYTE1(vector_2.m256_f32[6]) = -70;
        value_7 = (uint32)text_6 - value_3;
        value_8 = (uint32)text_6;
        *(uint32 *)((char *)&vector_2.m256_f32[6] + 2) = value_7;
        value_15 = 0xCCCC0000000225FFLL;
        value_16 = value_47 + 266;
        HIGH16(vector_2.m256_f32[7]) = -1407;
        LOW32(vector_3.m256_f32[0]) = value_6 + 117025872;
        LOW16(vector_3.m256_f32[1]) = 1397;
        BYTE2(vector_3.m256_f32[1]) = -70;
        *(uint32 *)((char *)&vector_3.m256_f32[1] + 3) = value_7 + 96;
        value_17 = 0xCCCC0000000225FFLL;
        value_18 = value_47 + 289;
        *(uint16 *)((char *)&vector_3.m256_f32[2] + 3) = -1407;
        *(uint32 *)((char *)&vector_3.m256_f32[3] + 1) = value_6 + 117946768;
        *(uint16 *)((char *)&vector_3.m256_f32[4] + 1) = 1397;
        HIGH8(vector_3.m256_f32[4]) = -70;
        LOW32(vector_3.m256_f32[5]) = value_7 + 112;
        value_19 = 0xCCCC0000000225FFLL;
        value_20 = value_47 + 476;
        LOW16(vector_3.m256_f32[6]) = -1407;
        *(uint32 *)((char *)&vector_3.m256_f32[6] + 2) = value_6 + 115301296;
        HIGH16(vector_3.m256_f32[7]) = 1397;
        value_28 = -70;
        value_29 = value_7 + 128;
        value_21 = 0xCCCC0000000225FFLL;
        value_22 = value_47 + 656;
        value_30 = -1407;
        value_31 = value_6 + 115312096;
        value_32 = 1397;
        value_33 = -70;
        value_34 = value_7 + 144;
        value_23 = 0xCCCC0000000225FFLL;
        value_24 = value_47 + 369;
        value_35 = -1407;
        value_36 = value_6 + 116219248;
        value_37 = 1397;
        value_38 = -70;
        value_39 = value_7 + 160;
        value_25 = 0xCCCC0000000225FFLL;
        value_26 = value_47 + 463;
        value_40 = -1407;
        value_41 = value_6 + 116219728;
        value_42 = 1397;
        value_43 = -70;
        value_44 = value_7 + 176;
        value_27 = 0xCCCC0000000225FFLL;
        *(uint64 *)buffer_3 = value_47 + 28824;
        value_45 = -1407;
        *(uint32 *)buffer_4 = value_6 + 116138576;
        *(uint16 *)&buffer_4[4] = 1397;
        buffer_4[6] = -70;
        *(uint32 *)&buffer_4[7] = value_7 + 192;
        *(uint16 *)&buffer_4[11] = 9727;
        *(uint32 *)&buffer_4[13] = -286;
        value_13 = value_4;
        value_5 = "the page of the script hook could not be written";
        if (!(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (uint32)text_6, s1, 512) &&
            !(uint32)read_game_memory_81670((void *)game_process_pid_v1003, value_8, &s2, 512) && !memcmp(s1, &s2, 0x200u)) {
            text_2 = text_6;
            if ((uint32)write_hook_slot_85af0(value_1, value_2, (int64)(text_6 + 256))) {
                buffer_1[0] = value_2;
                write_game_memory_83b50((void *)game_process_pid_v1003, value_1, buffer_1, 8);
                --installed_hook_count_v1003;
                return "the script interpreter's table could not be written";
            } else {
                current_game_image_base_v1003_3 = game_image_base_v1003;
                current_next_hook_entry_address_v1003 = next_hook_entry_address_v1003;
                value_9 = 2;
                text_3 = text_2 + 104;
                value_5 = 0;
                do {
                    text_4 = (&hooks_pointer_a37c40)[value_9];
                    text_5 = (&hooks_pointer_a37c40)[value_9 - 2];
                    buffer_1[0] = text_3;
                    buffer_1[1] = &text_4[current_game_image_base_v1003_3];
                    memset(s, 0, sizeof(s));
                    if (current_next_hook_entry_address_v1003) {
                        snprintf((char *)s, 0x20u, "%s", text_5);
                        write_game_memory_83b50((void *)game_process_pid_v1003, next_hook_entry_address_v1003, buffer_1, 48);
                        current_game_image_base_v1003_3 = game_image_base_v1003;
                        current_next_hook_entry_address_v1003 = next_hook_entry_address_v1003 + 48;
                        next_hook_entry_address_v1003 += 48;
                    } else {
                        current_next_hook_entry_address_v1003 = 0;
                    }
                    text_3 += 16;
                    value_9 += 3;
                } while (value_9 != 23);
            }
        }
    }
    return value_5;
}

// Redirects a list of the game's data pointers to the menu after checking each original value.
int64 install_data_hooks_86790(int64 arg_1) {
    int64 value_1, value_3, value_4;
    int value_2, value_5;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    void *current_game_process_pid_v1003;
    char *text_5;
    uint64 buffer_1[2];
    uint128 s[2];
    char *text_6;
    char *text_7;

    text = "gd_update_hook";
    value_1 = 4;
    value_4 = arg_1;
    value_5 = 0;
    do {
        text_1 = (&hooks_pointer_a37d00)[value_1 - 2];
        text_7 = text;
        buffer_1[0] = 0;
        text_2 = &text_1[game_image_base_v1003];
        text_3 = &(&hooks_pointer_a37d00)[value_1 - 1][game_image_base_v1003];
        read_game_memory_81670((void *)game_process_pid_v1003, (uint32)text_2, buffer_1, 8);
        if ((char *)buffer_1[0] != text_3) {
            log_printf_7eef0("data hook %s: 0x%lx holds 0x%lx, not the game's 0x%lx: left out");
            goto LABEL_3;
        }
        text_4 = &(&hooks_pointer_a37d00)[value_1 - 3][value_4];
        current_game_process_pid_v1003 = (void *)game_process_pid_v1003;
        text_6 = 0;
        value_2 = installed_hook_count_v1003 + 1;
        value_3 = 16LL * installed_hook_count_v1003;
        *(uint64 *)((char *)&hook_slot_backups_v1003 + value_3) = text_2;
        *(uint64 *)((char *)&hook_slot_backups_v1003 + value_3 + 8) = text_3;
        installed_hook_count_v1003 = value_2;
        buffer_1[0] = text_4;
        if ((uint32)write_game_memory_83b50(current_game_process_pid_v1003, (uint32)text_2, buffer_1, 8) ||
            (uint32)read_game_memory_81670((void *)game_process_pid_v1003, (uint32)text_2, &text_6, 8)) {
            log_printf_7eef0("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s");
        LABEL_8:
            buffer_1[0] = text_3;
            write_game_memory_83b50((void *)game_process_pid_v1003, (uint32)text_2, buffer_1, 8);
            --installed_hook_count_v1003;
            goto LABEL_3;
        }
        text_5 = text_6;
        log_printf_7eef0("hook slot 0x%lx: 0x%lx -> 0x%lx (reads 0x%lx)%s");
        if (text_5 != text_4)
            goto LABEL_8;
        buffer_1[0] = text_2;
        buffer_1[1] = text_3;
        memset(s, 0, sizeof(s));
        if (next_hook_entry_address_v1003) {
            snprintf((char *)s, 0x20u, "%s", text_7);
            write_game_memory_83b50((void *)game_process_pid_v1003, next_hook_entry_address_v1003, buffer_1, 48);
            next_hook_entry_address_v1003 += 48;
        }
        ++value_5;
    LABEL_3:
        text = (&hooks_pointer_a37d00)[value_1];
        value_1 += 4;
    } while ((uint32)(value_1 * 8) != 224);
    return log_printf_7eef0("data hooks: %d of %d in, %d natives replaced");
}

// Uses a hook's known place or moves it to free space if another mod sits there.
int64 choose_hook_location_86a80(int64 text, int64 arg_1, int arg_2, int arg_3) {
    int64 current_hook_trampoline_address_v1003;
    uint64 n, value_1;
    uint8 s1[512];
    uint8 s2[520];

    if (arg_1 == game_image_base_v1003) {
        current_hook_trampoline_address_v1003 = 0;
        log_printf_7eef0("hook %s: its place in game 01.003.001 is not known, left out");
    } else if ((uint32)((int64 (*)())patch_game_code_85c50)(arg_1, 0) >= 2) {
        current_hook_trampoline_address_v1003 = hook_trampoline_address_v1003;
        if (arg_3 < 513 && hook_trampoline_address_v1003 != 0 &&
            (n = arg_3, value_1 = hook_trampoline_address_v1003 + arg_3, value_1 <= long_4470ed8) &&
            (copy_code_relocated_93910((uint32)s2, arg_2, arg_3, arg_1, hook_trampoline_address_v1003, 0, 0, 0),
             !(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, current_hook_trampoline_address_v1003, s2, (uint32)arg_3)) &&
            !(uint32)read_game_memory_81670((void *)game_process_pid_v1003, current_hook_trampoline_address_v1003, s1, (uint32)arg_3) &&
            !memcmp(s1, s2, n)) {
            hook_trampoline_address_v1003 = (value_1 + 15) & 0xFFFFFFFFFFFFFFF0LL;
            log_printf_7eef0("hook %s: another mod sits at 0x%lx (%d), moved to 0x%lx");
        } else {
            current_hook_trampoline_address_v1003 = 0;
            log_printf_7eef0("hook %s: its place 0x%lx is not free (%d), left out");
        }
    } else {
        return arg_1;
    }
    return current_hook_trampoline_address_v1003;
}

// Turns one VI-Patch on or off by writing its code pieces and returns its state.
int64 apply_vipatch_86d50(uint32 arg_1, int arg_2) {
    int value_1, value_3, value_4, value_7, value_9, current_vipatch_applied_mask_v1003, value_18, value_20,
        current_vipatch_applied_mask_v1003_2, value_26, value_29, value_30, value_31, value_32;
    uint32 value_2, value_21, value_27;
    int64 result, value_5, value_6, value_8, value_10, value_11, value_12, value_13, value_14, value_15, value_16, value_19, value_23,
        value_24;
    int64 value_25, s1, value_28;
    uint64 value_17, value_22;
    char **pointer_1;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char **pointer_2;
    char *text_7;
    char *text_8;

    value_1 = arg_2;
    text_6 = (char *)arg_1;
    if (arg_2) {
        pointer_1 = &(&hooks_pointer_a37de0)[6 * arg_1];
        if (arg_1 == 1) {
            value_2 = *((uint32 *)pointer_1 + 8);
            if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, *((uint32 *)pointer_1 + 6) + (int)game_image_base_v1003, &s1,
                                               value_2))
                return 0xFFFFFFFFLL;
            if (!memcmp(&s1, pointer_1[5], (int)value_2))
                return 1;
        }
        value_3 = 1792;
        if (_bittest(&value_3, arg_1)) {
            s1 = 0;
            read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 246296576, &s1, 8);
            if (s1) {
                log_printf_7eef0("%s: left out, its state lies on the page that another mod uses (0x%lx, a frame generator?)");
                return 2;
            }
        }
    }
    value_32 = 0;
    value_30 = arg_2;
    pointer_2 = &(&hooks_pointer_a37de0)[6 * arg_1];
    text_1 = pointer_2[2];
    text_7 = text_1;
    result = 1;
    value_31 = *((uint32 *)pointer_2 + 2);
    value_4 = value_31;
    if (value_31 >= 2)
        result = (uint32)value_31;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_24 = result;
    LOW32(result) = 0;
    value_26 = (1 << arg_1) & 0x600;
    while (2) {
        value_28 = value_5;
        value_9 = value_4 + ~(uint32)value_5;
        if (value_1)
            value_9 = value_5;
        text_2 = &text_1[32 * value_9];
        if (value_1) {
            value_10 = *(uint64 *)text_2 + game_image_base_v1003;
            value_11 = *((uint64 *)text_2 + 2);
            goto LABEL_19;
        }
        value_27 = result;
        value_29 = value_7;
        value_25 = value_6;
        current_vipatch_applied_mask_v1003_2 = vipatch_applied_mask_v1003;
        text_3 = 0;
        do {
            text_8 = text_3;
            if (text_3 != text_6) {
                current_vipatch_applied_mask_v1003 = current_vipatch_applied_mask_v1003_2;
                if (_bittest(&current_vipatch_applied_mask_v1003, (uint32)text_8)) {
                    value_13 = *(uint64 *)text_2;
                    value_14 = LOW32((&hooks_pointer_a37de0)[6 * (uint64)text_8 + 1]);
                    text_4 = (&hooks_pointer_a37de0)[6 * (uint64)text_8 + 2];
                    if ((int)value_14 < 2)
                        value_14 = 1;
                    value_15 = 0;
                    value_16 = 32 * value_14;
                    while (1) {
                        if (*(uint64 *)&text_4[value_15] == value_13) {
                            value_17 = *(int *)&text_4[value_15 + 8];
                            if ((uint32)value_17 == *((uint32 *)text_2 + 2)) {
                                text_5 = text_2;
                                value_18 = memcmp(*(void **)&text_4[value_15 + 24], *((void **)text_2 + 3), value_17);
                                text_2 = text_5;
                                if (!value_18)
                                    break;
                            }
                        }
                        value_15 += 32;
                        if (value_16 == value_15)
                            goto LABEL_25;
                    }
                    value_1 = value_30;
                    value_6 = value_25;
                    goto LABEL_13;
                }
            }
        LABEL_25:
            text_3 = text_8 + 1;
        } while (text_8 != (uint8 *)0x10LL + 5);
        value_19 = *((uint64 *)text_2 + 2);
        value_6 = value_25;
        if (!value_19 && value_26) {
            value_1 = value_30;
        LABEL_13:
            value_4 = value_31;
            result = value_27;
            value_8 = value_28;
            value_7 = value_29;
            text_1 = text_7;
            goto LABEL_14;
        }
        value_1 = value_30;
        value_4 = value_31;
        value_7 = value_29;
        text_1 = text_7;
        if (value_28 != 0 && value_32 == 0) {
            value_32 = 0;
            if (!value_19) {
                text_8 = text_2;
                usleep(0x30D40u);
                text_2 = text_8;
                value_32 = 1;
            }
        }
        value_10 = *(uint64 *)text_2 + game_image_base_v1003;
        value_11 = *((uint64 *)text_2 + 3);
    LABEL_19:
        result = ((int64 (*)())patch_game_code_85c50)(value_10, value_11);
        if ((int)result >= 0 && (uint32)result != 2) {
            value_8 = value_28;
            value_12 = 1LL << value_28;
            if ((uint32)result)
                value_12 = 0;
            value_7 |= (uint32)result == 0;
            value_6 |= value_12;
        LABEL_14:
            value_5 = value_8 + 1;
            if (value_5 != value_24)
                continue;
            value_20 = value_24;
            if ((uint32)value_24 != value_4)
                goto LABEL_45;
            return (value_1 != 0) & (uint8)(value_7 == 0);
        }
        break;
    }
    value_20 = value_28;
    if ((uint32)value_28 == value_4)
        return (value_1 != 0) & (uint8)(value_7 == 0);
LABEL_45:
    if (value_1 && value_20 > 0) {
        value_21 = result;
        value_22 = (uint32)value_20 + 1LL;
        value_23 = 32LL * (uint32)value_20 - 8;
        do {
            if (_bittest64(&value_6, (uint8)(value_22 - 2)))
                ((int64 (*)())patch_game_code_85c50)(*(uint64 *)&pointer_2[2][value_23 - 24] + game_image_base_v1003,
                                                     *(uint64 *)&pointer_2[2][value_23]);
            --value_22;
            value_23 -= 32;
        } while (value_22 > 1);
        return value_21;
    }
    return result;
}

// Writes the menu's entry code behind the game's constants and points a slot at it.
const char *install_entry_hook_93610(int64 arg_1) {
    int current_game_image_base_v1003, value_2, write_game_memory_2, write_game_memory_3, current_game_image_base_v1003_2;
    Vec256 s2, vector_1, vector_2, vector_3, vector_4, vector_5;
    char *value_1;
    uint8 buffer_1[144];
    uint8 s1[192];
    uint64 buffer_2[5];

    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    memset(&s2, 0, sizeof(s2));
    value_1 = "no room behind the game's constants";
    if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 175414272, s1, 192) &&
        !memcmp(s1, &s2, 0xC0u)) {
        current_game_image_base_v1003 = game_image_base_v1003;
        value_2 = game_image_base_v1003 + 153927184;
        copy_code_relocated_93910((uint32)buffer_1, (uint32)&data_b467d0, 137, game_image_base_v1003 + 153927184,
                                  game_image_base_v1003 + 153927184, game_image_base_v1003 + 246300288, 20, -70886016);
        copy_code_relocated_93910((uint32)&vector_1, (uint32)buffer_1, 137, value_2, current_game_image_base_v1003 + 175414304, 0, 0, 0);
        *(uint64 *)&s2.m256_f32[4] = AT(uint64, arg_1, 16);
        *(uint128 *)s2.m256_f32 = *(uint128 *)arg_1;
        write_game_memory_2 = write_game_memory_83b50((void *)game_process_pid_v1003, current_game_image_base_v1003 + 175414272, &s2, 192);
        value_1 = "its code could not be written";
        if (!write_game_memory_2 &&
            !(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 175414272, s1, 192) &&
            !memcmp(s1, &s2, 0xC0u)) {
            if ((uint32)protect_game_range_93ad0(game_image_base_v1003 + 175414272, 0xC0u, 5u)) {
                return "its page could not be made executable";
            } else {
                buffer_2[0] = game_image_base_v1003 + 175414304;
                write_game_memory_3 =
                    write_game_memory_83b50((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 175401720, buffer_2, 8);
                current_game_image_base_v1003_2 = game_image_base_v1003;
                if (write_game_memory_3 ||
                    (buffer_2[0] = 0,
                     read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 175401720, buffer_2, 8),
                     current_game_image_base_v1003_2 = game_image_base_v1003, buffer_2[0] != game_image_base_v1003 + 175414304)) {
                    buffer_2[0] = *(uint64 *)arg_1;
                    write_game_memory_83b50((void *)game_process_pid_v1003, current_game_image_base_v1003_2 + 175401720, buffer_2, 8);
                    return "the slot write failed";
                } else {
                    return 0;
                }
            }
        }
    }
    return value_1;
}

// Finds a long enough run of zero bytes on a page to hold new code.
int64 find_free_code_gap_93880(int64 arg_1, uint32 arg_2, int arg_3) {
    int64 result, value_1, value_2;
    int value_3, value_4, value_5, value_6, value_7;
    uint32 value_8;

    result = arg_2;
    value_1 = 0;
    while (arg_3 != (uint32)value_1) {
        if (*(uint8 *)(arg_1 + (int)arg_2 + value_1++) != 0) {
            value_2 = 0;
            value_3 = 0;
            value_4 = 0;
            value_5 = 0;
            do {
                if (AT(uint8, arg_1, value_2)) {
                    value_6 = value_2 - value_3;
                    value_3 = value_2 + 1;
                    if (value_6 > value_5) {
                        value_5 = value_6;
                        value_4 = value_2;
                    }
                }
                ++value_2;
            } while (value_2 != 11520);
            value_7 = 11520 - value_3;
            if (11520 - value_3 > value_5)
                value_4 = 11520;
            if (value_7 <= value_5)
                value_7 = value_5;
            result = 0xFFFFFFFFLL;
            value_8 = ((value_4 - arg_3) & 0xFFFFFFF0) - 32;
            if (value_7 >= arg_3 + 80)
                return value_8;
            return result;
        }
    }
    return result;
}

// Copies machine code to a new address and fixes its relative references.
uint64 copy_code_relocated_93910(char *text_1, const void *pointer_1, int arg_1, uint64 arg_2, int arg_3, uint64 arg_4, uint32 arg_5,
                                 int64 arg_6) {
    int64 value_1, value_11, value_12;
    uint64 result, value_2, value_5, value_13;
    int value_3, value_4, value_14, value_16;
    bool value_6;
    char value_7, value_15;
    uint8 value_8;
    uint32 value_9, value_10;
    char *text_2;
    char *text_3;

    value_1 = arg_1;
    result = (uint64)memcpy(text_1, pointer_1, arg_1);
    if ((int)value_1 >= 5) {
        value_2 = arg_2 + value_1;
        value_3 = 321;
        value_4 = 0;
        value_16 = arg_2 - arg_3;
        text_2 = (char *)0x401000LL + game_image_base_v1003;
        value_5 = game_image_base_v1003 + 246300672;
        do {
            value_7 = 1;
            value_8 = text_1[value_4];
            value_9 = value_8 - 131;
            if ((value_9 > 8 || !_bittest(&value_3, value_9)) && value_8 != 199 && value_8 != 255)
                value_7 = 0;
            text_3 = &text_1[value_4];
            value_10 = 1;
            if ((value_8 & 0xFE) == 0xE8) {
            LABEL_11:
                value_11 = value_10;
                value_12 = *(int *)&text_3[value_10];
                value_13 = value_12 + arg_2 + (int)(value_4 + value_10 + 4);
                if (value_13 >= (uint64)text_2 && value_13 < value_5 && (value_13 >= value_2 || value_13 < arg_2)) {
                    value_14 = 0;
                    value_4 += value_11 + 3;
                    if (value_13 < arg_4 + arg_5)
                        value_14 = arg_6;
                    if (value_13 < arg_4)
                        value_14 = 0;
                    *(uint32 *)&text_3[value_11] = value_14 + value_16 + value_12;
                }
                goto LABEL_4;
            }
            if (value_4 + 6 <= arg_1) {
                if (value_8 == 15) {
                    value_15 = text_3[1];
                    if (((value_15 >= -112) & (uint8)value_7) == 0) {
                        value_10 = 2;
                        if (value_15 <= -113)
                            goto LABEL_11;
                        goto LABEL_4;
                    }
                } else {
                    if (!value_7)
                        goto LABEL_4;
                    value_15 = text_3[1];
                }
                value_10 = 2;
                if ((value_15 & 0xC7) == 5)
                    goto LABEL_11;
            }
        LABEL_4:
            result = (uint32)(value_4 + 1);
            value_6 = value_4 + 6 <= arg_1;
            ++value_4;
        } while (value_6);
    }
    return result;
}

// Hands a function call to the stub in the game and waits for its result. Careful: this C does not know where
// the original gets rdx from; the ELF uses the exact code.
int64 run_one_shot_call_94300(void *game_symbol, double amount_1, int64 arg_1) {
    uint32 value_1, value_2;
    int128 wide_1, wide_2, wide_3;
    BOOL value_3;
    Vec256 vector_1;
    int64 value_4, text;
    uint64 *pointer_1;
    void *game_symbol_2;
    int64 buffer_1[6];

    game_symbol_2 = game_symbol;
    value_1 = -1;
    wide_1 = AT(uint128, arg_1, 16);
    *(uint128 *)vector_1.m256_f32 = *(uint128 *)arg_1;
    *(uint128 *)&vector_1.m256_f32[4] = wide_1;
    wide_2 = AT(uint128, arg_1, 32);
    buffer_1[0] = 1;
    wide_3 = wide_2;
    value_4 = -1;
    if (one_shot_call_memory_v1003) {
        if (!(uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 16, &game_symbol_2,
                                             64)) {
            text = 1;
            write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, one_shot_call_slot_v1003 + 8, &text, 8);
            if (is_ps5debug_broken_v1003) {
            LABEL_4:
                remove_one_shot_call_82ac0();
                return value_1;
            }
            value_2 = 0;
            do {
                usleep(0x1388u);
                if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 8, buffer_1,
                                                   8)) {
                    LOW8(value_3) = 1;
                    buffer_1[0] = 1;
                } else {
                    value_3 = buffer_1[0] != 0;
                }
                if (is_ps5debug_broken_v1003)
                    break;
                if (value_2 > 0x256)
                    break;
                ++value_2;
            } while (value_3);
            if (value_3) {
                if (!is_ps5debug_broken_v1003) {
                    menu_install_stage_v1003 = 4;
                    log_printf_7eef0("one-shot call: the game did not run it in 3 s (paused?)", (char)game_symbol_2);
                }
                goto LABEL_4;
            }
            if (!(uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 72, pointer_1, 8))
                return (uint32) - (*pointer_1 == -1);
        }
    }
    return value_1;
}

// Writes an 8 byte value into the game, retrying up to a hundred times.
int64 write_game_pointer_retrying_a16a0(int64 arg_1, int64 arg_2) {
    int64 result, text;
    uint32 value_1;

    result = 0xFFFFFFFFLL;
    if (!is_ps5debug_broken_v1003) {
        text = 0xFFFFFFFFLL;
        value_1 = 0;
        while (1) {
            text = arg_2;
            if (!(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, arg_1, &text, 8))
                break;
            usleep(0x7D0u);
            if (value_1 <= 0x62) {
                ++value_1;
                if ((is_ps5debug_broken_v1003 & 1) == 0)
                    continue;
            }
            return 0xFFFFFFFFLL;
        }
        return 0;
    }
    return result;
}

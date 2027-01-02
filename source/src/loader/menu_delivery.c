// ============================================================================
//  Menu Delivery
//  Prepares the carried menu image and the memory of the game for it, and
//  undoes the changes on failure.
//
//  In this file:
//    Menu Image                                   4
//    Game Memory                                  4
//    Menu Data                                    3
//    Built Again For Game 1.003.001               11
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Image
// ============================================================================

// Applies compact relative relocations of the menu image by adding the load base.
void apply_packed_relocations(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5) {
    int64 value_1, value_2, value_3, value_4;
    uint64 value_5, i;

    if (arg_2 >= 8) {
        value_1 = 8;
        value_2 = 0;
        value_3 = 0;
        do {
            value_4 = AT(uint64, arg_1, value_2);
            value_2 = value_1;
            if ((value_4 & 1) != 0) {
                value_5 = value_3 + 8;
                for (i = 1; i != 64; ++i) {
                    if (_bittest64(&value_4, i)) {
                        if (value_5 > arg_4)
                            return;
                        if (arg_3)
                            *(uint64 *)(arg_3 + value_5 - 8) += arg_5;
                    }
                    value_5 += 8LL;
                }
                value_3 += 504;
            } else {
                value_3 = value_4 + 8;
                if (value_4 + 8 > arg_4)
                    return;
                if (arg_3)
                    AT(uint64, arg_3, value_4) += arg_5;
            }
            value_1 = value_2 + 8;
        } while (value_2 + 8 <= arg_2);
    }
}

// Steps through the menu image and returns the next read only section.
int64 next_readonly_menu_section(uint32 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, uint64 *pointer_4) {
    int64 value_1, result, value_2;
    uint64 value_3;
    uint64 *i;

    value_1 = (uint32)*pointer_1;
    result = 0;
    if ((int)value_1 >= 0 && (uint32)value_1 < unk_B4D1FC) {
        for (i = (uint64 *)((char *)&data_b4d1c0 + 64 * value_1 + unk_B4D1E8 + 32);; i += 8) {
            LOW32(value_1) = value_1 + 1;
            *pointer_1 = value_1;
            if ((*(uint32 *)(i - 3) & 3) == 2) {
                value_2 = *i;
                value_3 = *(i - 1);
                if (*((uint32 *)i - 7) != 8 && *i != 0 && (uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0) >= value_3 &&
                    *i <= (uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0) - value_3)
                    break;
            }
            if ((uint32)value_1 >= unk_B4D1FC)
                return result;
        }
        *pointer_2 = value_3;
        *pointer_3 = *(i - 2);
        result = 1;
        *pointer_4 = value_2;
    }
    return result;
}

// Finds the .text section of the carried menu image.
int64 find_menu_text_section(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    int64 result, value_4;
    uint64 value_1, value_2, value_3, value_5, value_6, value_8, value_9;
    bool value_7;
    char *text_1;
    char *text_2;

    result = 0;
    text_1 = (char *)&data_b4d1c0 + unk_B4D1E8;
    value_1 = *(uint64 *)((char *)&data_b4d1c0 + unk_B4D1E8 + 920);
    value_2 = *(uint64 *)((char *)&data_b4d1c0 + unk_B4D1E8 + 928);
    value_3 = (uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0);
    if ((uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0) >= value_1 &&
        value_2 <= (uint8 *)(&data_e1bab8) - (uint8 *)(&data_b4d1c0) - value_1) {
        text_2 = (char *)&data_b4d1c0 + value_1;
        value_4 = 0;
        while (1) {
            value_5 = *(uint32 *)((char *)&data_b4d1c0 + unk_B4D1E8 + value_4);
            if (value_2 > value_5 && value_2 - value_5 >= 6 &&
                !(*(uint32 *)&text_2[value_5] ^ 0x7865742E | *(uint16 *)&text_2[value_5 + 4] ^ 0x74))
                break;
            value_4 += 64;
            if (value_4 == 960)
                return 0;
        }
        value_6 = *(uint64 *)&text_1[value_4 + 24];
        value_7 = value_3 < value_6;
        value_8 = value_3 - value_6;
        result = 0;
        if (*(uint32 *)&text_1[value_4 + 4] == 1) {
            value_9 = *(uint64 *)&text_1[value_4 + 32];
            if (value_9) {
                if (!value_7 && value_9 <= value_8) {
                    *pointer_1 = value_6;
                    *pointer_2 = *(uint64 *)((char *)&data_b4d1c0 + unk_B4D1E8 + value_4 + 16);
                    *pointer_3 = value_9;
                    return 1;
                }
            }
        }
    }
    return result;
}

// Adjusts listed 32 bit offsets in the menu code by a slide value.
int64 rebase_menu_code_offsets(int64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_4, value_7;
    int64 value_2, value_3;
    char value_5, value_6;
    int value_8;

    if (!arg_3)
        return 0;
    value_1 = 0;
    value_2 = 0;
    while (1) {
        value_3 = 0;
        value_4 = 0;
        do {
            value_5 = menu_delivery_data_b01670[value_1++];
            value_6 = value_5;
            value_7 = (uint64)(value_5 & 0x7F) << value_3;
            value_3 += 7;
            value_4 |= value_7;
        } while (value_6 < 0);
        if ((value_4 >> 1) + value_2 + 4 > arg_2)
            break;
        value_2 += value_4 >> 1;
        value_8 = -(int)arg_3;
        if ((value_4 & 1) == 0)
            value_8 = arg_3;
        AT(uint32, arg_1, value_2) += value_8;
        if (value_1 >= 0x12DF)
            return 0;
    }
    return 0xFFFFFFFFLL;
}

// ============================================================================
//  Game Memory
// ============================================================================

// Checks that the console has enough free system memory for the menu.
int64 check_free_system_memory(int64 arg_1) {
    uint32 value_1;
    int64 value_2, result, value_3;
    int raw_syscall_2;
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    buffer_1[0] = 0;
    value_3 = 8;
    value_1 = getpid();
    raw_syscall_2 = raw_syscall(610, value_1, value_2);
    if (sysctlbyname("vm.budgets.mlock_avail", buffer_1, &value_3, 0, 0)) {
        buffer_1[0] = 0;
    LABEL_5:
        log_printf("system memory: %u MB free (process type %d), the menu needs %u KB%s", value_3);
        return 1;
    }
    if (buffer_1[0] == 0 || raw_syscall_2 != 2 || buffer_1[0] >= (arg_1 | 0x4000000uLL))
        goto LABEL_5;
    log_printf("system memory: %u MB free (process type %d), the menu needs %u KB%s", value_3);
    result = 0;
    menu_install_stage = 2;
    return result;
}

// Makes the game itself allocate a block of system memory for the menu.
uint64 allocate_game_system_memory(int64 game_symbol, int64 game_symbol_2, int64 arg_1, int64 arg_2) {
    int value_1;
    Vec256 vector_1, vector_2;
    char value_2;
    int64 value_3, value_5, value_6;
    uint32 value_4;
    uint64 buffer_1[2];
    uint64 buffer_2[7];
    uint64 buffer_3[5];

    value_6 = 0;
    buffer_3[0] = 0;
    value_2 = 0;
    buffer_2[0] = one_shot_call_slot + 80;
    buffer_2[1] = arg_2;
    buffer_2[2] = 3;
    buffer_2[3] = 0;
    buffer_2[4] = one_shot_call_slot + 88;
    buffer_2[5] = 0;
    vector_1 = menu_delivery_block_b00d90;
    if (one_shot_call_memory) {
        menu_install_stage = 6;
        if ((int)find_game_memory_map((void *)pid, arg_1, 0, &value_3) > 0 && !(value_3 ^ 0x4D6164696E6F654CLL | value_4 ^ 0x756E65LL)) {
            log_printf("system memory: 0x%lx is left over from an attempt that broke off", arg_1);
            buffer_1[0] = arg_1;
            buffer_1[1] = arg_2;
            value_5 = 0;
            memset(&vector_2, 0, sizeof(vector_2));
            if ((uint32)run_one_shot_call((void *)game_symbol_2, buffer_1, &value_5) || value_5)
                log_printf("system memory: 0x%lx not given back, it goes when the game closes", arg_1);
        }
        buffer_1[0] = arg_1;
        if (!(uint32)write_game_memory((void *)pid, (int)one_shot_call_slot + 80, buffer_1, 8) &&
            !(uint32)write_game_memory((void *)pid, (int)one_shot_call_slot + 88, &vector_1, 16) &&
            !(uint32)run_one_shot_call((void *)game_symbol, buffer_2, &value_6)) {
            value_1 = value_6;
            if (!(uint32)value_6) {
                if (!(uint32)read_game_memory((void *)pid, (int)one_shot_call_slot + 80, buffer_3, 8) && buffer_3[0] >= 0x4000 &&
                    (buffer_3[0] & 0xFFFFFF0000003FFFLL) == 0) {
                    menu_install_stage = 0;
                    log_printf("system memory: 0x%lx bytes at 0x%lx", arg_2, buffer_3[0]);
                    return buffer_3[0];
                }
                value_1 = value_6;
            }
            menu_install_stage = 5;
            log_printf("system memory: 0x%lx bytes refused (0x%x)", arg_2, value_1);
        }
    }
    return 0;
}

// Makes the game give back the allocated system memory block.
void release_game_system_memory(int64 game_symbol, int64 arg_1, int64 arg_2) {
    Vec256 vector_1;
    int64 value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    value_1 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_1 && ((uint32)run_one_shot_call((void *)game_symbol, buffer_1, &value_1) || value_1))
        log_printf("system memory: 0x%lx not given back, it goes when the game closes", arg_1);
}

// Restores all hooked slots and frees memory given to the game after a failure.
void roll_back_game_changes() {
    int current_installed_hook_count, write_game_memory_2;
    uint64 value_1;
    int64 value_2, current_menu_image_address, current_menu_image_address_2, current_menu_code_memory, current_menu_control_memory,
        current_menu_image_address_3, current_rollback_memory_size;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    int64 *pointer_1;
    char *text;
    uint64 buffer_1[6];

    if (is_ps5debug_broken == 1 && connect_ps5debug()) {
        log_line("rollback: ps5debug reconnect failed, nothing restored");
    } else {
        remove_one_shot_call();
        current_installed_hook_count = installed_hook_count;
        if (installed_hook_count > 0) {
            value_1 = installed_hook_count + 1LL;
            pointer_1 = (int64 *)((char *)&hook_slot_backups + 16 * installed_hook_count - 8);
            do {
                value_2 = *(pointer_1 - 1);
                current_menu_image_address_3 = *pointer_1;
                current_menu_image_address = current_menu_image_address_3;
                write_game_memory_2 = write_game_memory((void *)pid, value_2, &current_menu_image_address_3, 8);
                text = "FAILED";
                if (!write_game_memory_2)
                    text = "ok";
                log_printf("rollback: slot 0x%lx -> 0x%lx %s", value_2, current_menu_image_address, text);
                --value_1;
                pointer_1 -= 2;
            } while (value_1 > 1);
            current_installed_hook_count = installed_hook_count;
        }
        if (current_installed_hook_count)
            usleep(0x186A0u);
        installed_hook_count = 0;
        LOW32(current_menu_image_address_3) = 0;
        if (is_game_modified && !(uint32)read_game_memory((void *)pid, 0x830u, &current_menu_image_address_3, 4) &&
            (uint32)current_menu_image_address_3) {
            remove("/data/leonida/config/sysmem.applying");
            is_game_modified = 0;
        }
        if (byte_368a988 == 1)
            write_game_memory((void *)pid, 0, &menu_delivery_data_b00e40, 2096);
        if (rollback_pending_value) {
            if ((uint32)prepare_one_shot_call(long_368a8d8)) {
                log_line("our memory stays in the game until the next loader takes it over or the game closes");
            } else {
                current_menu_image_address_2 = menu_image_address;
                wide_1 = 0u;
                wide_2 = 0u;
                buffer_1[0] = 0;
                current_menu_image_address_3 = menu_image_address;
                current_rollback_memory_size = (uint32)rollback_memory_size;
                memset(&vector_1, 0, sizeof(vector_1));
                if (menu_image_address) {
                    wide_1 = 0u;
                    wide_2 = 0u;
                    if ((uint32)run_one_shot_call((void *)rollback_pending_value, &current_menu_image_address_3, buffer_1) || buffer_1[0]) {
                        log_printf("system memory: 0x%lx not given back, it goes when the game closes", current_menu_image_address_2);
                        wide_1 = 0u;
                        wide_2 = 0u;
                    }
                }
                current_menu_code_memory = menu_code_memory;
                buffer_1[0] = 0;
                current_menu_image_address_3 = menu_code_memory;
                current_rollback_memory_size = 0x10000;
                *(uint128 *)vector_1.m256_f32 = wide_1;
                *(uint128 *)&vector_1.m256_f32[4] = wide_2;
                if (menu_code_memory &&
                    ((uint32)run_one_shot_call((void *)rollback_pending_value, &current_menu_image_address_3, buffer_1) || buffer_1[0]))
                    log_printf("system memory: 0x%lx not given back, it goes when the game closes", current_menu_code_memory);
                current_menu_control_memory = menu_control_memory;
                buffer_1[0] = 0;
                current_menu_image_address_3 = menu_control_memory;
                current_rollback_memory_size = 0x4000;
                memset(&vector_1, 0, sizeof(vector_1));
                if (menu_control_memory &&
                    ((uint32)run_one_shot_call((void *)rollback_pending_value, &current_menu_image_address_3, buffer_1) || buffer_1[0]))
                    log_printf("system memory: 0x%lx not given back, it goes when the game closes", current_menu_control_memory);
                remove_one_shot_call();
            }
        } else {
            if (menu_image_address)
                free_game_memory(pid, menu_image_address, rollback_memory_size);
            if (menu_control_memory)
                free_game_memory(pid, menu_control_memory, 0x4000);
            if (menu_code_memory)
                free_game_memory(pid, menu_code_memory, 0x10000);
        }
        rollback_pending_value = 0;
        menu_code_memory = 0;
        menu_control_memory = 0;
        menu_image_address = 0;
    }
}

// ============================================================================
//  Menu Data
// ============================================================================

extern Vec256 ymmword_36C1340;
extern Vec256 ymmword_36C1360;
extern Vec256 ymmword_36C1380;
extern Vec256 ymmword_36C13A0;
extern Vec256 ymmword_36C13C0;
extern Vec256 ymmword_36C13E0;
extern Vec256 ymmword_36C1400;
extern Vec256 ymmword_36C1420;
extern Vec256 ymmword_36C1440;
extern Vec256 ymmword_36C1460;
extern Vec256 ymmword_36C1480;
extern Vec256 ymmword_36C14A0;
extern Vec256 ymmword_36C14C0;
extern Vec256 ymmword_36C14E0;
extern Vec256 ymmword_36C1950;
extern Vec256 ymmword_36C1300;
extern Vec256 ymmword_36C1320;

// Writes built in data files and prepares the mailboxes the menu uses to talk to the loader.
int64 set_up_menu_data_boxes(int64 arg_1) {
    int64 value_1, value_3, value_5, value_15, result, value_16, value_22, i, value_39, value_46, value_80, value_81, value_82, value_84;
    int64 value_85, value_86, value_87, value_88, value_90;
    int write_file_atomically_2, value_6, write_file_atomically_3, value_7, value_8, value_9, value_10, value_11, value_12, value_13,
        game_memory_direct, game_memory_direct_2, current_is_web_render_configured, game_memory_direct_3;
    int value_59, value_72, game_memory_direct_4, value_83, value_89;
    uint64 value_2, value_4, value_18, value_19, value_20, value_34, value_41, value_48, value_53, value_61, value_66, value_74;
    BOOL value_14;
    int64 value_17;
    char value_21, value_23, value_24, value_25, value_27, value_28, value_29, value_30, value_31, value_32, value_33, value_35, value_36,
        value_37;
    char value_38, value_40, value_42, value_43, value_44, value_45, value_47, value_49, value_50, value_51, value_52, value_54, value_55,
        value_56;
    char value_57, value_58, value_60, value_62, value_63, value_64, value_65, value_67, value_68, value_69, value_70, value_71, value_73,
        value_75;
    char value_76, value_77, value_78;
    bool value_26, value_79;
    double amount_1, amount_2;
    Vec256 vector_1;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, s1;
    Vec256 vector_15;
    char *text_2;
    char *text_1;
    char *text_3;
    void *pointer_1;
    void *pointer_2;
    char *text_4;
    void *pointer_3;
    void *pointer_4;
    char *text_5;
    void *pointer_5;
    void *pointer_6;
    char *text_6;
    char *text_7;
    void *pointer_7;
    void *pointer_8;
    char *text_8;
    char *text_9;
    char *text_10;
    char *current_web_render_server_host;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    uint8 buffer_1[20];
    uint8 buffer_2[12];
    int name[16];
    uint8 buffer_3[12];
    Vec256 s2[16];
    void *buf;

    // Never set in the original either: leftovers of the registers.
    value_39 = 0;
    value_46 = 0;
    value_80 = 0;
    value_81 = 0;
    value_82 = 0;
    value_84 = 0;
    value_1 = 0;
    value_90 = arg_1;
    value_85 = 0;
    memset(&vector_9, 0, sizeof(vector_9));
    vector_9.m256_f32[0] = 0.0000000030014053;
    do {
        text_1 = (&pointer_a344a0)[3 * value_1 + 1];
        snprintf((char *)s2, 0x60u, "/data/leonida/data/%s", (&pointer_a344a0)[3 * value_1]);
        text_3 = (&pointer_a344a0)[3 * value_1 + 2];
        buf = text_1;
        value_2 = text_3 - text_1;
        pointer_1 = fopen((char *)s2, "rb");
        if (!pointer_1)
            goto LABEL_3;
        value_88 = value_1;
        pointer_2 = pointer_1;
        value_3 = 0;
        while (1) {
            value_4 = fread(&menu_delivery_data_36aee80, 1u, 0x10000u, pointer_2);
            if (!value_4)
                break;
            value_5 = value_4 + value_3;
            if (value_4 + value_3 <= value_2) {
                value_6 = memcmp(&menu_delivery_data_36aee80, (char *)buf + value_3, value_4);
                value_3 = value_5;
                if (!value_6)
                    continue;
            }
            fclose(pointer_2);
            value_1 = value_88;
            goto LABEL_3;
        }
        fclose(pointer_2);
        value_1 = value_88;
        if (value_3 == value_2) {
            log_printf("helper: %s up to date (%lu bytes)", (char *)s2, value_2);
        } else {
        LABEL_3:
            write_file_atomically_2 = write_file_atomically((char *)s2, buf, value_2);
            text_2 = "FAILED, errno";
            if (!write_file_atomically_2)
                text_2 = "ok";
            log_printf("helper: %s written (%lu bytes): %s %d", s2, value_2, text_2, (uint32)-write_file_atomically_2);
        }
        ++value_1;
    } while (value_1 != 6);
    if (stat("/data/leonida/images/blood_moon.gif", s2)) {
        write_file_atomically_3 = write_file_atomically("/data/leonida/images/blood_moon.gif", &menu_delivery_data_1d9b730,
                                                        &menu_delivery_data_2113095 - &menu_delivery_data_1d9b730);
        text_4 = "FAILED, errno";
        if (!write_file_atomically_3)
            text_4 = "ok";
        log_printf("helper: built-in %s written (%ld bytes): %s %d", "/data/leonida/images/blood_moon.gif",
                   &menu_delivery_data_2113095 - &menu_delivery_data_1d9b730, text_4, (uint32)-write_file_atomically_3, 0.0);
    }
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    value_7 = value_90;
    if ((uint32)write_game_memory((void *)pid, (int)value_90 + 64632, &vector_9, 40))
        log_line("warn: animations mailbox not written: Animations Menu cannot browse");
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    vector_2.m256_f32[0] = 0.0000000030888874;
    if ((uint32)write_game_memory((void *)pid, value_7 + 64672, &vector_2, 128))
        log_line("warn: data tables mailbox not written: the menu's big lists say data not available");
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_8, 0, sizeof(vector_8));
    vector_7.m256_f32[0] = 3093.3311;
    if ((uint32)write_game_memory((void *)pid, value_7 + 65472, &vector_7, 64))
        log_line("warn: Lua plugins unavailable");
    value_86 = 0;
    memset(&vector_10, 0, sizeof(vector_10));
    vector_10.m256_f32[0] = 0.0000000028857858;
    if ((uint32)write_game_memory((void *)pid, value_7 + 64592, &vector_10, 40))
        log_line("warn: outfits mailbox not written: outfit presets kept until restart");
    value_8 = 0;
    memset(&menu_theme_box, 0, 0x450u);
    menu_theme_box = 827345992;
    pointer_3 = fopen("/data/leonida/config/theme.cfg", "rb");
    if (pointer_3) {
        pointer_4 = pointer_3;
        value_9 = fread(&menu_delivery_data_36aea80, 1u, 0x200u, pointer_3);
        fclose(pointer_4);
        value_10 = -2147352571;
        text_5 = " (read error)";
        if (value_9 > 0) {
            value_10 = value_9;
            value_8 = value_9;
            text_5 = &byte_a816a4;
        }
        theme_config_value = value_10;
    } else {
        theme_config_value = *__error() | 0x80020000;
        text_5 = " (read error)";
        if (theme_config_value == -2147352574)
            text_5 = " (no file yet)";
    }
    value_11 = 0;
    log_printf("helper: %s: %d bytes%s", "/data/leonida/config/theme.cfg", value_8, text_5);
    pointer_5 = fopen("/data/leonida/config/layout.cfg", "rb");
    if (pointer_5) {
        pointer_6 = pointer_5;
        value_12 = fread(&menu_delivery_data_36aec80, 1u, 0x200u, pointer_5);
        fclose(pointer_6);
        value_13 = -2147352571;
        text_6 = " (read error)";
        if (value_12 > 0) {
            value_13 = value_12;
            value_11 = value_12;
            text_6 = &byte_a816a4;
        }
        layout_config_value = value_13;
    } else {
        layout_config_value = *__error() | 0x80020000;
        text_6 = " (read error)";
        if (layout_config_value == -2147352574)
            text_6 = " (no file yet)";
    }
    value_14 = 0;
    log_printf("helper: %s: %d bytes%s", "/data/leonida/config/layout.cfg", value_11, text_6);
    value_15 = value_90;
    menu_mailbox_address = value_90 + 63488;
    if ((uint32)write_game_memory((void *)pid, (int)value_90 + 63488, &menu_theme_box, 1104)) {
        menu_mailbox_address = 0;
        return 0xFFFFFFFFLL;
    }
    value_87 = 0;
    value_89 = 0;
    game_memory_direct = copy_game_memory_direct(0x9200000000uLL, &value_87, 8u, 0);
    text_7 = "ps5debug";
    if (!game_memory_direct && value_87 == 0x324C4E454D534242LL) {
        game_memory_direct_2 = copy_game_memory_direct(menu_mailbox_address + 4, &value_89, 4u, 1);
        text_7 = "ps5debug";
        value_14 = game_memory_direct_2 == 0;
        if (!game_memory_direct_2)
            text_7 = "kernel copyin/out";
    }
    is_direct_memory_access_enabled = value_14;
    log_printf("helper: box 0x%lx, game memory via %s", menu_mailbox_address, text_7);
    s2[0].m256_f32[0] = 0.0000000028280329;
    if (!menu_delivery_byte_36bee80) {
        menu_delivery_byte_36bee80 = 1;
        pthread_mutex_init(&header_picture_lock, 0);
    }
    if (is_direct_memory_access_enabled) {
        if (!(uint32)copy_game_memory_direct(value_15 + 65344, s2, 4u, 1))
            goto LABEL_50;
        goto LABEL_49;
    }
    if ((uint32)write_game_memory((void *)pid, (int)value_15 + 65344, s2, 4))
    LABEL_49:
        log_line("warn: web mailbox not written: the phone's Chrome app cannot load pages");
LABEL_50:
    pthread_mutex_init(&web_render_lock, 0);
    pthread_mutex_init(&data_35541f8, 0);
    web_render_server_port = 9050;
    pointer_7 = fopen("/data/leonida/webrender.cfg", "r");
    pointer_8 = pointer_7;
    if (pointer_7) {
        if (fgets((char *)s2, 512, pointer_7)) {
            value_16 = 0x100002400LL;
            do {
                text_8 = strchr((char *)s2, 61);
                if (text_8) {
                    text_9 = text_8;
                    *text_8 = 0;
                    text_10 = text_8 + 1;
                    value_17 = strlen(text_8 + 1);
                    if (value_17 > 0) {
                        value_18 = value_17 + 2;
                        do {
                            value_19 = (uint8)text_9[value_18 - 2];
                            if (value_19 > 0x20)
                                break;
                            if (!_bittest64(&value_16, value_19))
                                break;
                            text_9[value_18-- - 2] = 0;
                        } while (value_18 > 2);
                    }
                    if (!(LOW32(s2[0].m256_f32[0]) ^ 0x74736F68 | LOW8(s2[0].m256_f32[1]))) {
                        value_20 = 256;
                        current_web_render_server_host = &web_render_server_host;
                        goto LABEL_66;
                    }
                    if (LOW32(s2[0].m256_f32[0]) ^ 0x74726F70 | LOW8(s2[0].m256_f32[1])) {
                        if (!(LOW32(s2[0].m256_f32[0]) ^ 0x656B6F74 | LOW16(s2[0].m256_f32[1]) ^ 0x6E)) {
                            value_20 = 128;
                            current_web_render_server_host = web_render_auth_token;
                        LABEL_66:
                            snprintf(current_web_render_server_host, value_20, "%s", text_10);
                        }
                    } else {
                        web_render_server_port = atoi(text_10);
                    }
                }
            } while (fgets((char *)s2, 512, pointer_8));
        }
        fclose(pointer_8);
        value_15 = value_90;
    }
    if (web_render_server_host)
        LOW8(current_is_web_render_configured) = strlen(web_render_auth_token) >= 0x10 && (uint32)(web_render_server_port - 1) < 0xFFFF;
    else
        LOW8(current_is_web_render_configured) = 0;
    current_is_web_render_configured = (uint8)current_is_web_render_configured;
    is_web_render_configured = (uint8)current_is_web_render_configured;
    if (pointer_8) {
        text_11 = "/data/leonida/webrender.cfg incomplete (host=, port=, token= of 16+ characters)";
        if ((uint8)current_is_web_render_configured)
            text_11 = "remote renderer configured";
        log_printf("webrender: %s", text_11, 0.0);
        current_is_web_render_configured = is_web_render_configured;
    }
    name[0] = 826426952;
    name[1] = 4 * (current_is_web_render_configured != 0);
    if (is_direct_memory_access_enabled) {
        if (!(uint32)copy_game_memory_direct(value_15 + 65392, name, 8u, 1))
            goto LABEL_80;
        goto LABEL_79;
    }
    if ((uint32)write_game_memory((void *)pid, (int)value_15 + 65392, name, 8))
    LABEL_79:
        log_line("warn: framebuffer mailbox not written: the phone's Chrome stays on the text renderer");
LABEL_80:
    *(uint128 *)s2[0].m256_f32 = menu_delivery_block_ab5920;
    if (is_direct_memory_access_enabled)
        game_memory_direct_3 = copy_game_memory_direct(value_15 + 65408, s2, 8u, 1);
    else
        game_memory_direct_3 = write_game_memory((void *)pid, (int)value_15 + 65408, s2, 8);
    text_12 = "box: not written, Custom TV is off";
    if (!game_memory_direct_3)
        text_12 = "box: installed (stream engine: FFmpeg, LGPL)";
    log_tv_message(text_12);
    s2[0].m256_f32[0] = 0.000000002827635;
    LOW32(s2[0].m256_f32[1]) = is_direct_memory_access_enabled != 0;
    *(uint64 *)&s2[0].m256_f32[2] = 0;
    if (is_direct_memory_access_enabled) {
        if ((uint32)copy_game_memory_direct(value_15 + 65424, s2, 8u, 1)) {
        LABEL_89:
            log_line("hdrpic: box not written: no header / footer pictures");
            goto LABEL_97;
        }
    } else if ((uint32)write_game_memory((void *)pid, (int)value_15 + 65424, s2, 8)) {
        goto LABEL_89;
    }
    header_box_address = value_15;
    data_36beea8 = 1;
    if (!is_direct_memory_access_enabled) {
        text_13 = "hdrpic: off (game memory via ps5debug)";
        goto LABEL_95;
    }
    if (pthread_create(&data_36beea0, 0, (void *(*)(void *))run_header_picture_thread, 0)) {
        text_13 = "hdrpic: thread not started";
    LABEL_95:
        log_line(text_13);
        data_36beea8 = 0;
        goto LABEL_97;
    }
    data_36beeac = 1;
    log_printf("hdrpic: box installed (%s)", "/data/leonida/images");
LABEL_97:
    value_21 = 55;
    value_22 = 0;
    memset(&vector_6, 0, sizeof(vector_6));
    do {
        value_23 = a77076d0a7318a5[2 * value_22 + 1];
        if (!value_23)
            break;
        value_24 = value_21 + 9 * (value_21 >= 58);
        value_25 = value_23 - 48;
        value_26 = value_23 < 58;
        value_27 = (value_23 | 0x20) - 87;
        if (value_26)
            value_27 = value_25;
        value_21 = a77076d0a7318a5[2 * value_22 + 2];
        *((uint8 *)vector_15.m256_f32 + value_22++) = value_27 | (16 * value_24);
    } while (value_22 != 32);
    value_28 = 53;
    for (i = 0; i != 32; ++i) {
        value_29 = a5dab087e624a8a[2 * i + 1];
        if (!value_29)
            break;
        value_30 = value_28 + 9 * (value_28 >= 58);
        value_31 = value_29 - 48;
        value_26 = value_29 < 58;
        value_32 = (value_29 | 0x20) - 87;
        if (value_26)
            value_32 = value_31;
        value_28 = a5dab087e624a8a[2 * i + 2];
        *((uint8 *)vector_12.m256_f32 + i) = value_32 | (16 * value_30);
    }
    ((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, &data_b02ad0, "5dab087e624a8a4b79e17f8b83800ee66f3bb1292618b6fd1c2f8b27ff88e0eb",
                                          0.0);
    value_33 = 56;
    value_34 = 0;
    while (1) {
        value_35 = a8520f0098930a7[2 * value_34 + 1];
        if (!value_35)
            break;
        value_36 = value_33 + 9 * (value_33 >= 58);
        value_37 = value_35 - 48;
        value_26 = value_35 < 58;
        value_38 = (value_35 | 0x20) - 87;
        if (value_26)
            value_38 = value_37;
        value_33 = a8520f0098930a7[2 * value_34 + 2];
        *((uint8 *)s2[0].m256_f32 + value_34++) = value_38 | (16 * value_36);
        if (value_34 == 32) {
            value_34 = 32;
            break;
        }
    }
    if (!memcmp(&s1, s2, value_34)) {
        ((int64 (*)())x25519_scalar_multiply)(name, &vector_12, &data_b02ad0, value_39, 0.0);
        value_40 = 100;
        value_41 = 0;
        while (1) {
            value_42 = aDe9edb7d7b7dc1[2 * value_41 + 1];
            if (!value_42)
                break;
            value_43 = value_40 + 9 * (value_40 >= 58);
            value_44 = value_42 - 48;
            value_26 = value_42 < 58;
            value_45 = (value_42 | 0x20) - 87;
            if (value_26)
                value_45 = value_44;
            value_40 = aDe9edb7d7b7dc1[2 * value_41 + 2];
            *((uint8 *)s2[0].m256_f32 + value_41++) = value_45 | (16 * value_43);
            if (value_41 == 32) {
                value_41 = 32;
                break;
            }
        }
        if (!memcmp(name, s2, value_41)) {
            text_14 = "x25519 shared";
            if (!(uint32)((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, name, value_46, 0.0)) {
                value_47 = 52;
                value_48 = 0;
                while (1) {
                    value_49 = a4a5d9d5ba4ce2d[2 * value_48 + 1];
                    if (!value_49)
                        break;
                    value_50 = value_47 + 9 * (value_47 >= 58);
                    value_51 = value_49 - 48;
                    value_26 = value_49 < 58;
                    value_52 = (value_49 | 0x20) - 87;
                    if (value_26)
                        value_52 = value_51;
                    value_47 = a4a5d9d5ba4ce2d[2 * value_48 + 2];
                    *((uint8 *)s2[0].m256_f32 + value_48++) = value_52 | (16 * value_50);
                    if (value_48 == 32) {
                        value_48 = 32;
                        break;
                    }
                }
                if (!memcmp(&s1, s2, value_48)) {
                    value_53 = 0;
                    chacha20_block(s2, &s1, 0, "LO1-srv-chan");
                    value_54 = 101;
                    vector_14 = s2[0];
                    vector_11 = s2[1];
                    memset(s2, 0, 64);
                    while (1) {
                        value_55 = aE08466f497f203[2 * value_53 + 1];
                        if (!value_55)
                            break;
                        value_56 = value_54 + 9 * (value_54 >= 58);
                        value_57 = value_55 - 48;
                        value_26 = value_55 < 58;
                        value_58 = (value_55 | 0x20) - 87;
                        if (value_26)
                            value_58 = value_57;
                        value_54 = aE08466f497f203[2 * value_53 + 2];
                        *((uint8 *)s2[0].m256_f32 + value_53++) = value_58 | (16 * value_56);
                        if (value_53 == 32) {
                            value_53 = 32;
                            break;
                        }
                    }
                    value_59 = memcmp(&vector_14, s2, value_53);
                    text_14 = "kdf srv";
                    if (!value_59) {
                        value_60 = 49;
                        value_61 = 0;
                        while (1) {
                            value_62 = a18b28cc379415f[2 * value_61 + 1];
                            if (!value_62)
                                break;
                            value_63 = value_60 + 9 * (value_60 >= 58);
                            value_64 = value_62 - 48;
                            value_26 = value_62 < 58;
                            value_65 = (value_62 | 0x20) - 87;
                            if (value_26)
                                value_65 = value_64;
                            value_60 = a18b28cc379415f[2 * value_61 + 2];
                            *((uint8 *)s2[0].m256_f32 + value_61++) = value_65 | (16 * value_63);
                            if (value_61 == 32) {
                                value_61 = 32;
                                break;
                            }
                        }
                        if (!memcmp(&vector_11, s2, value_61)) {
                            value_66 = 0;
                            chacha20_block(s2, &s1, 0, "LO1-p2p-chan");
                            value_67 = 48;
                            vector_14 = s2[0];
                            vector_11 = s2[1];
                            memset(s2, 0, 64);
                            while (1) {
                                value_68 = a05761b9ce0d86a[2 * value_66 + 1];
                                if (!value_68)
                                    break;
                                value_69 = value_67 + 9 * (value_67 >= 58);
                                value_70 = value_68 - 48;
                                value_26 = value_68 < 58;
                                value_71 = (value_68 | 0x20) - 87;
                                if (value_26)
                                    value_71 = value_70;
                                value_67 = a05761b9ce0d86a[2 * value_66 + 2];
                                *((uint8 *)s2[0].m256_f32 + value_66++) = value_71 | (16 * value_69);
                                if (value_66 == 32) {
                                    value_66 = 32;
                                    break;
                                }
                            }
                            value_72 = memcmp(&vector_14, s2, value_66);
                            text_14 = "kdf p2p";
                            if (!value_72) {
                                value_73 = 51;
                                value_74 = 0;
                                while (1) {
                                    value_75 = a3d7cda3bf8ca27[2 * value_74 + 1];
                                    if (!value_75)
                                        break;
                                    value_76 = value_73 + 9 * (value_73 >= 58);
                                    value_77 = value_75 - 48;
                                    value_26 = value_75 < 58;
                                    value_78 = (value_75 | 0x20) - 87;
                                    if (value_26)
                                        value_78 = value_77;
                                    value_73 = a3d7cda3bf8ca27[2 * value_74 + 2];
                                    *((uint8 *)s2[0].m256_f32 + value_74++) = value_78 | (16 * value_76);
                                    if (value_74 == 32) {
                                        value_74 = 32;
                                        break;
                                    }
                                }
                                if (!memcmp(&vector_11, s2, value_74)) {
                                    *(uint128 *)((char *)&s2[0].m256_f32[3] + 3) = *(uint128 *)&menu_delivery_data_b02abf;
                                    *(uint128 *)s2[0].m256_f32 = menu_delivery_block_b02ab0;
                                    text_14 = "seal";
                                    if ((uint32)seal_packet_with_counter(&vector_14, s2, 7u) == 31 &&
                                        matches_hex_bytes(s2, "4401020007000000a3df070dda8593a5bcc144451cf439393e1792d2926c2d")) {
                                        BYTE2(s2[0].m256_f32[7]) ^= 1u;
                                        if ((uint32)open_packet_with_counter((int)&vector_14, s2, 0x1Fu) == -1) {
                                            BYTE2(s2[0].m256_f32[7]) ^= 1u;
                                            if ((uint32)open_packet_with_counter((int)&vector_14, s2, 0x1Fu) == 7 &&
                                                !(LOW32(s2[0].m256_f32[2]) ^ 0x6E6F656C |
                                                  *(uint32 *)((char *)&s2[0].m256_f32[2] + 3) ^ 0x6164696E)) {
                                                decode_hex_bytes(&vector_15,
                                                                 "a546e36bf0527c9d3b16154b82465edd62144c0ac1fc5a18506a2244ba449ac4");
                                                decode_hex_bytes(&vector_12,
                                                                 "e6db6867583030db3594c1a424b15f7c726624ec26b3353b10a903a6d0ab1c4c");
                                                text_14 = "x25519 5.2";
                                                if (!(uint32)((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, &vector_12, value_80,
                                                                                                   0.0) &&
                                                    matches_hex_bytes(&s1,
                                                                      "c3da55379de9c6908e94ea4df28d084f32eccf03491c71f754b4075577a28552")) {
                                                    memset(&vector_15, 0, sizeof(vector_15));
                                                    LOW8(vector_15.m256_f32[0]) = 9;
                                                    ((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, &vector_15, value_81, 0.0);
                                                    amount_2 = *(double *)vector_15.m256_f32;
                                                    vector_12 = vector_15;
                                                    vector_15 = s1;
                                                    if (matches_hex_bytes(
                                                            &s1, "422c8e7a6227d7bca1350b3e2bb7279f7897b87bb6854b783c60e80311ae3079")) {
                                                        value_83 = 999;
                                                        do {
                                                            ((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, &vector_12, value_82,
                                                                                                  amount_2);
                                                            amount_2 = *(double *)vector_15.m256_f32;
                                                            --value_83;
                                                            vector_12 = vector_15;
                                                            vector_15 = s1;
                                                        } while (value_83);
                                                        if (matches_hex_bytes(
                                                                &vector_15,
                                                                "684cf59ba83309552800ef566f2f4d3c1c3887c49360e3875f2eb94d99532c51")) {
                                                            if ((uint32)((int64 (*)())x25519_scalar_multiply)(&s1, &vector_15, &vector_6,
                                                                                                              value_84, amount_2) == -1) {
                                                                vector_13 = block_aed120;
                                                                decode_hex_bytes(buffer_3, "000000090000004a00000000");
                                                                chacha20_block(name, &vector_13, 1, buffer_3);
                                                                if (matches_hex_bytes(name, "10f1e7e4d13b5915500fdd1fa32071c4")) {
                                                                    vector_13 = block_aecb40;
                                                                    decode_hex_bytes(buffer_3, "000000000001020304050607");
                                                                    chacha20_block(name, &vector_13, 0, buffer_3);
                                                                    if (matches_hex_bytes(name, "8ad5a08b905f81cc815040274ab29471a833b637e3"
                                                                                                "fd0da508dbb8e2fdd1a646")) {
                                                                        copy_memory(
                                                                            s2,
                                                                            "Ladies and Gentlemen of the class of '99: If I could offer "
                                                                            "you only one tip for the future, sunscreen would be it.",
                                                                            114);
                                                                        decode_hex_bytes(buffer_3, "070000004041424344454647");
                                                                        decode_hex_bytes(buffer_2, "50515253c0c1c2c3c4c5c6c7");
                                                                        chacha20_poly1305_encrypt(&vector_13, buffer_3, buffer_2, 0xCu, s2,
                                                                                                  0x72u);
                                                                        text_14 = "aead 2.8.2";
                                                                        if (matches_hex_bytes(s2, "d31a8d34648e60db7b86afbc53ef7ec2") &&
                                                                            matches_hex_bytes(buffer_1,
                                                                                              "1ae10b594f09e26a7e902ecbd0600691")) {
                                                                            if ((uint32)chacha20_poly1305_decrypt(&vector_13, buffer_3,
                                                                                                                  buffer_2, 12, s2, 114)) {
                                                                                text_14 = "aead open";
                                                                            } else {
                                                                                text_14 = 0;
                                                                                if (memcmp(s2, "Ladies and Gentlemen", 0x14u))
                                                                                    text_14 = "aead open";
                                                                            }
                                                                        }
                                                                    } else {
                                                                        text_14 = "chacha20 2.6.2";
                                                                    }
                                                                } else {
                                                                    text_14 = "chacha20 2.3.2";
                                                                }
                                                            } else {
                                                                text_14 = "x25519 zero point";
                                                            }
                                                        } else {
                                                            text_14 = "x25519 iterated 1000";
                                                        }
                                                    } else {
                                                        text_14 = "x25519 iterated 1";
                                                    }
                                                }
                                            } else {
                                                text_14 = "open";
                                            }
                                        } else {
                                            text_14 = "open took a bad tag";
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            text_14 = "x25519 b pub";
        }
    } else {
        text_14 = "x25519 a pub";
    }
    *(uint64 *)vector_15.m256_f32 = 32;
    *(uint64 *)name = 0x2500000001LL;
    value_79 = sysctl(name, 2u, s2, &vector_15, 0, 0) == 0;
    memset(&online_status_publish_at, 0, 0x240u);
    amount_1 = *(double *)ymmword_36C1950.m256_f32;
    *(uint128 *)vector_1.m256i_i8 = 0u;
    vector_1.m256i_i64[2] = 0;
    vector_1.m256i_i64[3] = 0;
    online_server_socket = -1;
    online_ping_ms = -1;
    *(uint128 *)ymmword_36C1300.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1300.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1320.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1320.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1340.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1340.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1360.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1360.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1380.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1380.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C13A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C13A0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C13C0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C13C0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C13E0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C13E0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1400.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1400.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1420.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1420.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1440.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1440.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1460.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1460.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C1480.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C1480.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C14A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C14A0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C14C0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C14C0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_36C14E0.m256_f32 = 0u;
    *(uint128 *)&ymmword_36C14E0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    published_online_status = (Vec256)v256_pcmpeqd(vector_1, vector_1);
    menu_delivery_block_36c1768 = published_online_status;
    menu_delivery_block_36c1788 = published_online_status;
    menu_delivery_block_36c17a8 = published_online_status;
    menu_delivery_block_36c17c8 = published_online_status;
    menu_delivery_block_36c17e8 = published_online_status;
    menu_delivery_block_36c1808 = published_online_status;
    menu_delivery_block_36c1828 = published_online_status;
    menu_delivery_block_36c1848 = published_online_status;
    menu_delivery_block_36c1868 = published_online_status;
    menu_delivery_block_36c1888 = published_online_status;
    menu_delivery_block_36c18a8 = published_online_status;
    menu_delivery_block_36c18c8 = published_online_status;
    menu_delivery_block_36c18e8 = published_online_status;
    menu_delivery_block_36c1908 = published_online_status;
    menu_delivery_block_36c1928 = published_online_status;
    online_box_address = value_90 + 64800;
    if (v256_ptestz((Vec256)online_account_key, (Vec256)online_account_key))
        online_account_key = menu_delivery_block_aed7c0;
    is_online_key_missing = v256_ptestz((Vec256)online_account_key, (Vec256)online_account_key) != 0;
    if (text_14) {
        log_printf("vi2gether: self-test FAILED (%s): Online off", text_14);
    } else {
        text_15 = "FAILED: no session can be made";
        if (*(uint64 *)vector_15.m256_f32 == 32 && value_79)
            text_15 = "ok";
        log_printf("vi2gether: self-test ok (random %s)", text_15, *(double *)ymmword_36C1950.m256_f32, amount_1);
    }
    if (is_online_key_missing)
        log_printf("vi2gether: no server key (OL_SRV_PK is zero): Online off");
    ymmword_36C1300.m256_f32[0] = 0.000000002973042;
    LOW16(ymmword_36C1300.m256_f32[1]) = 3;
    HIGH8(ymmword_36C1320.m256_f32[5]) = 3;
    HIGH16(ymmword_36C1300.m256_f32[1]) = 16 * (text_14 != 0);
    HIGH16(ymmword_36C1320.m256_f32[0]) = -1;
    if (online_box_address - 1 >= (uint64)(online_box_address + 4) || online_box_address + 384 < (uint64)(online_box_address + 4)) {
        if (!online_box_write_count++)
            log_printf("vi2gether: write kind %d at 0x%lx (%u B) refused", 3, online_box_address + 4, 380);
        goto LABEL_189;
    }
    if (is_direct_memory_access_enabled) {
        if ((uint32)copy_game_memory_direct(online_box_address + 4, (int64)&ymmword_36C1300.m256_f32[1], 0x17Cu, 1))
            goto LABEL_189;
    } else if ((uint32)write_game_memory((void *)pid, (int)online_box_address + 4, (int64)&ymmword_36C1300.m256_f32[1], 380)) {
        goto LABEL_189;
    }
    if (online_box_address + 4 <= (uint64)(online_box_address + 384) && (uint64)(online_box_address + 4) >= 5) {
        if (is_direct_memory_access_enabled)
            game_memory_direct_4 = copy_game_memory_direct(online_box_address, &online_status_block_a, 4u, 1);
        else
            game_memory_direct_4 = write_game_memory((void *)pid, online_box_address, &online_status_block_a, 4);
        if (!game_memory_direct_4) {
            memcpy(&published_online_status, &online_status_block_a, 0x180u);
            is_online_enabled = text_14 == 0;
            log_printf("vi2gether: box 0x%lx, nick ''", online_box_address);
            goto LABEL_190;
        }
    } else if (!online_box_write_count++) {
        log_printf("vi2gether: write kind %d at 0x%lx (%u B) refused", 3, online_box_address, 4);
    }
LABEL_189:
    log_printf("vi2gether: box not written: Online off");
    online_box_address = 0;
LABEL_190:
    result = 0;
    strcpy((char *)&ymmword_36C1320.m256_f32[6], "Player");
    return result;
}

// Probably: reads a display value from the game and writes it to the menu's control page.
int64 publish_display_mode(void) {
    int64 value_1;
    uint32 value_2;

    value_2 = 0;
    if ((uint32)read_game_memory((void *)pid, (int)game_display_settings_address + 24, &value_2, 4) || value_2 > 2 ||
        !output_120hz_state && (value_1 = 0, read_game_memory((void *)pid, game_image_base + 247230464, &value_1, 8), value_1)) {
        value_2 = 0;
    }
    return write_game_memory((void *)pid, 0x850u, &value_2, 4);
}

// Detects a saved player model swap in the game and tells the menu about it.
int64 publish_model_swap_state(void) {
    int value_1, value_2, value_3;
    int64 value_4;
    uint32 buffer_1[2];
    int buffer_2[5];

    memset(buffer_1, 0, 5);
    value_4 = 0;
    buffer_2[0] = 0;
    value_1 = 0;
    if (!(uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 22266508, buffer_1, 5) && LOW8(buffer_1[0]) == 0xE9 &&
        *(uint32 *)((char *)buffer_1 + 1) == 132306031) {
        buffer_2[0] = 3;
        value_1 = 3;
        if (!(uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 154572567, &value_4, 8)) {
            value_1 = 1;
            if (value_4 != 0x95460BFDB3907738LL)
                value_1 = (value_4 == 0x63073D1EE4A0783ALL) ^ 3;
            buffer_2[0] = value_1;
        }
    }
    value_2 = (uint16)vipatch_applied_mask & (uint16) ~(uint16)vipatch_failed_mask & 0x600;
    if (value_1)
        log_printf("%s model swap in the game: %s replaces Lucia");
    value_3 = 0;
    if (!value_2)
        value_3 = value_1;
    int_36ca1c0 = value_3;
    return write_game_memory((void *)(uint32)pid, 0x848u, buffer_2, 4);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Applies compact relative relocations of the menu image by adding the load base.
void apply_packed_relocations_81d30(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5) {
    int64 value_1, value_2, value_3, value_4;
    uint64 value_5, i;

    if (arg_2 >= 8) {
        value_1 = 8;
        value_2 = 0;
        value_3 = 0;
        do {
            value_4 = AT(uint64, arg_1, value_2);
            value_2 = value_1;
            if ((value_4 & 1) != 0) {
                value_5 = value_3 + 8;
                for (i = 1; i != 64; ++i) {
                    if (_bittest64(&value_4, i)) {
                        if (value_5 > arg_4)
                            return;
                        if (arg_3)
                            *(uint64 *)(arg_3 + value_5 - 8) += arg_5;
                    }
                    value_5 += 8LL;
                }
                value_3 += 504;
            } else {
                value_3 = value_4 + 8;
                if (value_4 + 8 > arg_4)
                    return;
                if (arg_3)
                    AT(uint64, arg_3, value_4) += arg_5;
            }
            value_1 = value_2 + 8;
        } while (value_2 + 8 <= arg_2);
    }
}

// Checks that the console has enough free system memory for the menu.
int64 check_free_system_memory_81e90(int64 arg_1) {
    uint32 value_1, raw_syscall_2;
    int64 value_2, value_3, raw_syscall_3, result, value_8;
    uint64 value_4, value_5, value_6, value_7;
    uint64 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    buffer_1[0] = 0;
    value_8 = 8;
    value_1 = getpid();
    raw_syscall_2 = raw_syscall(610, value_1, value_2);
    if (sysctlbyname("vm.budgets.mlock_avail", buffer_1, &value_8, 0, 0)) {
        buffer_1[0] = 0;
        value_4 = 0;
    LABEL_6:
        value_7 = value_4 >> 20;
        value_5 = (uint64)arg_1 >> 10;
        raw_syscall_3 = raw_syscall_2;
        goto LABEL_7;
    }
    value_4 = buffer_1[0];
    if (buffer_1[0] == 0 || raw_syscall_2 != 2)
        goto LABEL_6;
    value_5 = (uint64)arg_1 >> 10;
    value_6 = buffer_1[0] >> 20;
    if (buffer_1[0] >= (arg_1 | 0x4000000uLL)) {
        value_7 = (uint32)value_6;
        raw_syscall_3 = 2;
    LABEL_7:
        log_printf_7eef0("system memory: %u MB free (process type %d), the menu needs %u KB%s", value_7, raw_syscall_3, (uint32)value_5,
                         &byte_a816a4, value_3, value_8, buffer_1[0]);
        return 1;
    }
    log_printf_7eef0("system memory: %u MB free (process type %d), the menu needs %u KB%s", value_6, 2, value_5, ": not used");
    result = 0;
    menu_install_stage_v1003 = 2;
    return result;
}

// Makes the game itself allocate a block of system memory for the menu.
uint64 allocate_game_system_memory_82810(int64 game_symbol, int64 game_symbol_2, int64 arg_1, int64 arg_2) {
    double amount_1;
    int value_1;
    Vec256 vector_1, vector_2;
    char value_2;
    int64 value_3, value_5, value_6;
    uint32 value_4;
    uint64 buffer_1[2];
    uint64 buffer_2[7];
    uint64 buffer_3[5];

    amount_1 = 5.723799981267984e64;
    value_6 = 0;
    buffer_3[0] = 0;
    value_2 = 0;
    buffer_2[0] = one_shot_call_slot_v1003 + 80;
    buffer_2[1] = arg_2;
    buffer_2[2] = 3;
    buffer_2[3] = 0;
    buffer_2[4] = one_shot_call_slot_v1003 + 88;
    buffer_2[5] = 0;
    vector_1 = menu_delivery_block_b46a50;
    if (one_shot_call_memory_v1003) {
        menu_install_stage_v1003 = 6;
        if ((int)find_game_memory_map_80930((void *)game_process_pid_v1003, arg_1, 0, &value_3) > 0 &&
            !(value_3 ^ 0x4D6164696E6F654CLL | value_4 ^ 0x756E65LL)) {
            log_printf_7eef0("system memory: 0x%lx is left over from an attempt that broke off", arg_1);
            amount_1 = 0.0;
            buffer_1[0] = arg_1;
            buffer_1[1] = arg_2;
            value_5 = 0;
            memset(&vector_2, 0, sizeof(vector_2));
            if ((uint32)run_one_shot_call_94300((void *)game_symbol_2, 0.0, buffer_1) || value_5)
                log_printf_7eef0("system memory: 0x%lx not given back, it goes when the game closes", arg_1);
        }
        buffer_1[0] = arg_1;
        if (!(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 80, buffer_1, 8) &&
            !(uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 88, &vector_1, 16) &&
            !(uint32)run_one_shot_call_94300((void *)game_symbol, amount_1, buffer_2)) {
            value_1 = value_6;
            if (!(uint32)value_6) {
                if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)one_shot_call_slot_v1003 + 80, buffer_3, 8) &&
                    buffer_3[0] >= 0x4000 && (buffer_3[0] & 0xFFFFFF0000003FFFLL) == 0) {
                    menu_install_stage_v1003 = 0;
                    log_printf_7eef0("system memory: 0x%lx bytes at 0x%lx", arg_2, buffer_3[0]);
                    return buffer_3[0];
                }
                value_1 = value_6;
            }
            menu_install_stage_v1003 = 5;
            log_printf_7eef0("system memory: 0x%lx bytes refused (0x%x)", arg_2, value_1);
        }
    }
    return 0;
}

// Makes the game give back the allocated system memory block.
void release_game_system_memory_82a60(int64 game_symbol, int64 arg_1, int64 arg_2) {
    Vec256 vector_1;
    int64 value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2;
    value_1 = 0;
    memset(&vector_1, 0, sizeof(vector_1));
    if (arg_1 && ((uint32)run_one_shot_call_94300((void *)game_symbol, 0.0, buffer_1) || value_1))
        log_printf_7eef0("system memory: 0x%lx not given back, it goes when the game closes", arg_1);
}

// Restores all hooked slots and frees memory given to the game after a failure.
void roll_back_game_changes_82ce0(void) {
    int current_installed_hook_count_v1003, write_game_memory_2;
    uint64 value_1;
    int64 value_2, current_menu_image_address_v1003, current_menu_image_address_v1003_2, current_menu_code_memory_v1003,
        current_menu_control_memory_v1003, current_menu_image_address_v1003_3, current_rollback_memory_size_v1003, value_3;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    int64 *pointer_1;
    char *text;

    if (is_ps5debug_broken_v1003 == 1 && connect_ps5debug_7f570()) {
        log_line_7ede0("rollback: ps5debug reconnect failed, nothing restored");
    } else {
        remove_one_shot_call_82ac0();
        current_installed_hook_count_v1003 = installed_hook_count_v1003;
        if (installed_hook_count_v1003 > 0) {
            value_1 = installed_hook_count_v1003 + 1LL;
            pointer_1 = (int64 *)((char *)&hook_slot_backups_v1003 + 16 * installed_hook_count_v1003 - 8);
            do {
                value_2 = *(pointer_1 - 1);
                current_menu_image_address_v1003_3 = *pointer_1;
                current_menu_image_address_v1003 = current_menu_image_address_v1003_3;
                write_game_memory_2 =
                    write_game_memory_83b50((void *)game_process_pid_v1003, value_2, &current_menu_image_address_v1003_3, 8);
                text = "FAILED";
                if (!write_game_memory_2)
                    text = "ok";
                log_printf_7eef0("rollback: slot 0x%lx -> 0x%lx %s", value_2, current_menu_image_address_v1003, text);
                --value_1;
                pointer_1 -= 2;
            } while (value_1 > 1);
            current_installed_hook_count_v1003 = installed_hook_count_v1003;
        }
        if (current_installed_hook_count_v1003)
            usleep(0x186A0u);
        installed_hook_count_v1003 = 0;
        LOW32(current_menu_image_address_v1003_3) = 0;
        if (is_game_modified_v1003 &&
            !(uint32)read_game_memory_81670((void *)game_process_pid_v1003, 0x830u, &current_menu_image_address_v1003_3, 4) &&
            (uint32)current_menu_image_address_v1003_3) {
            remove("/data/leonida/config/sysmem.applying");
            is_game_modified_v1003 = 0;
        }
        if (byte_4460ea8 == 1)
            write_game_memory_83b50((void *)game_process_pid_v1003, 0, &menu_delivery_data_b46b00, 2096);
        if (rollback_pending_value_v1003) {
            if ((uint32)prepare_one_shot_call_82040(long_4460df8)) {
                log_line_7ede0("our memory stays in the game until the next loader takes it over or the game closes");
            } else {
                current_menu_image_address_v1003_2 = menu_image_address_v1003;
                wide_1 = 0u;
                wide_2 = 0u;
                value_3 = 0;
                current_menu_image_address_v1003_3 = menu_image_address_v1003;
                current_rollback_memory_size_v1003 = (uint32)rollback_memory_size_v1003;
                memset(&vector_1, 0, sizeof(vector_1));
                if (menu_image_address_v1003) {
                    wide_1 = 0u;
                    wide_2 = 0u;
                    if ((uint32)run_one_shot_call_94300((void *)rollback_pending_value_v1003, 0.0, &current_menu_image_address_v1003_3) ||
                        value_3) {
                        log_printf_7eef0("system memory: 0x%lx not given back, it goes when the game closes",
                                         current_menu_image_address_v1003_2);
                        wide_1 = 0u;
                        wide_2 = 0u;
                    }
                }
                current_menu_code_memory_v1003 = menu_code_memory_v1003;
                value_3 = 0;
                current_menu_image_address_v1003_3 = menu_code_memory_v1003;
                current_rollback_memory_size_v1003 = 0x10000;
                *(uint128 *)vector_1.m256_f32 = wide_1;
                *(uint128 *)&vector_1.m256_f32[4] = wide_2;
                if (menu_code_memory_v1003 &&
                    ((uint32)run_one_shot_call_94300((void *)rollback_pending_value_v1003, 0.0, &current_menu_image_address_v1003_3) ||
                     value_3))
                    log_printf_7eef0("system memory: 0x%lx not given back, it goes when the game closes", current_menu_code_memory_v1003);
                current_menu_control_memory_v1003 = menu_control_memory_v1003;
                value_3 = 0;
                current_menu_image_address_v1003_3 = menu_control_memory_v1003;
                current_rollback_memory_size_v1003 = 0x4000;
                memset(&vector_1, 0, sizeof(vector_1));
                if (menu_control_memory_v1003 &&
                    ((uint32)run_one_shot_call_94300((void *)rollback_pending_value_v1003, 0.0, &current_menu_image_address_v1003_3) ||
                     value_3))
                    log_printf_7eef0("system memory: 0x%lx not given back, it goes when the game closes",
                                     current_menu_control_memory_v1003);
                remove_one_shot_call_82ac0();
            }
        } else {
            if (menu_image_address_v1003)
                free_game_memory_83340(game_process_pid_v1003, menu_image_address_v1003, rollback_memory_size_v1003);
            if (menu_control_memory_v1003)
                free_game_memory_83340(game_process_pid_v1003, menu_control_memory_v1003, 0x4000);
            if (menu_code_memory_v1003)
                free_game_memory_83340(game_process_pid_v1003, menu_code_memory_v1003, 0x10000);
        }
        rollback_pending_value_v1003 = 0;
        menu_code_memory_v1003 = 0;
        menu_control_memory_v1003 = 0;
        menu_image_address_v1003 = 0;
    }
}

// Steps through the menu image and returns the next read only section.
int64 next_readonly_menu_section_83440(uint32 *pointer_1, uint64 *pointer_2, uint64 *pointer_3, uint64 *pointer_4) {
    int64 value_1, result, value_2;
    uint64 value_3;
    uint64 *i;

    value_1 = (uint32)*pointer_1;
    result = 0;
    if ((uint32)value_1 <= 0xE) {
        for (i = (uint64 *)((char *)&data_e1bac0 + 64 * value_1 + unk_E1BAE8 + 32);; i += 8) {
            LOW32(value_1) = value_1 + 1;
            *pointer_1 = value_1;
            if ((*(uint32 *)(i - 3) & 3) == 2) {
                value_2 = *i;
                value_3 = *(i - 1);
                if (*((uint32 *)i - 7) != 8 && *i != 0 && (uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0) >= value_3 &&
                    *i <= (uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0) - value_3)
                    break;
            }
            if ((uint32)value_1 >= 0xF)
                return result;
        }
        *pointer_2 = value_3;
        *pointer_3 = *(i - 2);
        result = 1;
        *pointer_4 = value_2;
    }
    return result;
}

// Finds the .text section of the carried menu image.
int64 find_menu_text_section_83500(uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    int64 result, value_4;
    uint64 value_1, value_2, value_3, value_5, value_6, value_8, value_9;
    bool value_7;
    char *text_1;
    char *text_2;

    result = 0;
    text_1 = (char *)&data_e1bac0 + unk_E1BAE8;
    value_1 = *(uint64 *)((char *)&data_e1bac0 + unk_E1BAE8 + 920);
    value_2 = *(uint64 *)((char *)&data_e1bac0 + unk_E1BAE8 + 928);
    value_3 = (uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0);
    if ((uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0) >= value_1 &&
        value_2 <= (uint8 *)(&data_10ea3c8) - (uint8 *)(&data_e1bac0) - value_1) {
        text_2 = (char *)&data_e1bac0 + value_1;
        value_4 = 0;
        while (1) {
            value_5 = *(uint32 *)((char *)&data_e1bac0 + unk_E1BAE8 + value_4);
            if (value_2 > value_5 && value_2 - value_5 >= 6 &&
                !(*(uint32 *)&text_2[value_5] ^ 0x7865742E | *(uint16 *)&text_2[value_5 + 4] ^ 0x74))
                break;
            value_4 += 64;
            if (value_4 == 960)
                return 0;
        }
        value_6 = *(uint64 *)&text_1[value_4 + 24];
        value_7 = value_3 < value_6;
        value_8 = value_3 - value_6;
        result = 0;
        if (*(uint32 *)&text_1[value_4 + 4] == 1) {
            value_9 = *(uint64 *)&text_1[value_4 + 32];
            if (value_9) {
                if (!value_7 && value_9 <= value_8) {
                    *pointer_1 = value_6;
                    *pointer_2 = *(uint64 *)((char *)&data_e1bac0 + unk_E1BAE8 + value_4 + 16);
                    *pointer_3 = value_9;
                    return 1;
                }
            }
        }
    }
    return result;
}

// Adjusts listed 32 bit offsets in the menu code by a slide value.
int64 rebase_menu_code_offsets_83610(int64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_4, value_7;
    int64 value_2, value_3;
    char value_5, value_6;
    int value_8;

    if (!arg_3)
        return 0;
    value_1 = 0;
    value_2 = 0;
    while (1) {
        value_3 = 0;
        value_4 = 0;
        do {
            value_5 = menu_delivery_data_b47330[value_1++];
            value_6 = value_5;
            value_7 = (uint64)(value_5 & 0x7F) << value_3;
            value_3 += 7;
            value_4 |= value_7;
        } while (value_6 < 0);
        if ((value_4 >> 1) + value_2 + 4 > arg_2)
            break;
        value_2 += value_4 >> 1;
        value_8 = -(int)arg_3;
        if ((value_4 & 1) == 0)
            value_8 = arg_3;
        AT(uint32, arg_1, value_2) += value_8;
        if (value_1 >= 0x12E9)
            return 0;
    }
    return 0xFFFFFFFFLL;
}

extern Vec256 ymmword_4497860;
extern Vec256 ymmword_4497880;
extern Vec256 ymmword_44978A0;
extern Vec256 ymmword_44978C0;
extern Vec256 ymmword_44978E0;
extern Vec256 ymmword_4497900;
extern Vec256 ymmword_4497920;
extern Vec256 ymmword_4497940;
extern Vec256 ymmword_4497960;
extern Vec256 ymmword_4497980;
extern Vec256 ymmword_44979A0;
extern Vec256 ymmword_44979C0;
extern Vec256 ymmword_44979E0;
extern Vec256 ymmword_4497A00;
extern Vec256 ymmword_4497E70;
extern Vec256 ymmword_4497820;
extern Vec256 ymmword_4497840;

// Writes built in data files and prepares the mailboxes the menu uses to talk to the loader.
int64 set_up_menu_data_boxes_83f50(int64 arg_1) {
    int64 value_1, value_3, value_5, value_15, result, value_16, value_22, i, value_39, value_46, value_80, value_81, value_82, value_84;
    int64 value_85, value_86, value_87, value_88, value_90;
    int write_file_atomically_2, value_6, write_file_atomically_3, value_7, value_8, value_9, value_10, value_11, value_12, value_13,
        game_memory_direct, game_memory_direct_2, is_web_render_configured_v1003_2, game_memory_direct_3;
    int value_59, value_72, game_memory_direct_4, value_83, value_89;
    uint64 value_2, value_4, value_18, value_19, value_20, value_34, value_41, value_48, value_53, value_61, value_66, value_74;
    BOOL value_14;
    int64 value_17;
    char value_21, value_23, value_24, value_25, value_27, value_28, value_29, value_30, value_31, value_32, value_33, value_35, value_36,
        value_37;
    char value_38, value_40, value_42, value_43, value_44, value_45, value_47, value_49, value_50, value_51, value_52, value_54, value_55,
        value_56;
    char value_57, value_58, value_60, value_62, value_63, value_64, value_65, value_67, value_68, value_69, value_70, value_71, value_73,
        value_75;
    char value_76, value_77, value_78;
    bool value_26, value_79;
    double amount_1, amount_2;
    Vec256 vector_1;
    Vec256 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, s1;
    Vec256 vector_15;
    char *text_2;
    char *text_1;
    char *text_3;
    void *pointer_1;
    void *pointer_2;
    char *text_4;
    void *pointer_3;
    void *pointer_4;
    char *text_5;
    void *pointer_5;
    void *pointer_6;
    char *text_6;
    char *text_7;
    void *pointer_7;
    void *pointer_8;
    char *text_8;
    char *text_9;
    char *text_10;
    char *current_web_render_server_host_v1003;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    uint8 buffer_1[20];
    uint8 buffer_2[12];
    int name[16];
    uint8 buffer_3[12];
    Vec256 s2[16];
    void *buf;

    // Never set in the original either: leftovers of the registers.
    value_39 = 0;
    value_46 = 0;
    value_80 = 0;
    value_81 = 0;
    value_82 = 0;
    value_84 = 0;
    value_1 = 0;
    value_90 = arg_1;
    value_85 = 0;
    memset(&vector_9, 0, sizeof(vector_9));
    vector_9.m256_f32[0] = 0.0000000030014053;
    do {
        text_1 = (&pointer_a378f0)[3 * value_1 + 1];
        snprintf((char *)s2, 0x60u, "/data/leonida/data/%s", (&pointer_a378f0)[3 * value_1]);
        text_3 = (&pointer_a378f0)[3 * value_1 + 2];
        buf = text_1;
        value_2 = text_3 - text_1;
        pointer_1 = fopen((char *)s2, "rb");
        if (!pointer_1)
            goto LABEL_3;
        value_88 = value_1;
        pointer_2 = pointer_1;
        value_3 = 0;
        while (1) {
            value_4 = fread(&menu_delivery_data_44853a0, 1u, 0x10000u, pointer_2);
            if (!value_4)
                break;
            value_5 = value_4 + value_3;
            if (value_4 + value_3 <= value_2) {
                value_6 = memcmp(&menu_delivery_data_44853a0, (char *)buf + value_3, value_4);
                value_3 = value_5;
                if (!value_6)
                    continue;
            }
            fclose(pointer_2);
            value_1 = value_88;
            goto LABEL_3;
        }
        fclose(pointer_2);
        value_1 = value_88;
        if (value_3 == value_2) {
            log_printf_7eef0("helper: %s up to date (%lu bytes)", (char *)s2, value_2);
        } else {
        LABEL_3:
            write_file_atomically_2 = write_file_atomically_93410((char *)s2, buf, value_2);
            text_2 = "FAILED, errno";
            if (!write_file_atomically_2)
                text_2 = "ok";
            log_printf_7eef0("helper: %s written (%lu bytes): %s %d", s2, value_2, text_2, (uint32)-write_file_atomically_2);
        }
        ++value_1;
    } while (value_1 != 6);
    if (stat("/data/leonida/images/blood_moon.gif", s2)) {
        write_file_atomically_3 = write_file_atomically_93410("/data/leonida/images/blood_moon.gif", &menu_delivery_data_1d9b730,
                                                              &menu_delivery_data_2113095 - &menu_delivery_data_1d9b730);
        text_4 = "FAILED, errno";
        if (!write_file_atomically_3)
            text_4 = "ok";
        log_printf_7eef0("helper: built-in %s written (%ld bytes): %s %d", "/data/leonida/images/blood_moon.gif",
                         &menu_delivery_data_2113095 - &menu_delivery_data_1d9b730, text_4, (uint32)-write_file_atomically_3, 0.0);
    }
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    value_7 = value_90;
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_90 + 64632, &vector_9, 40))
        log_line_7ede0("warn: animations mailbox not written: Animations Menu cannot browse");
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    vector_2.m256_f32[0] = 0.0000000030888874;
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, value_7 + 64672, &vector_2, 128))
        log_line_7ede0("warn: data tables mailbox not written: the menu's big lists say data not available");
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_8, 0, sizeof(vector_8));
    vector_7.m256_f32[0] = 3093.3311;
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, value_7 + 65472, &vector_7, 64))
        log_line_7ede0("warn: Lua plugins unavailable");
    value_86 = 0;
    memset(&vector_10, 0, sizeof(vector_10));
    vector_10.m256_f32[0] = 0.0000000028857858;
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, value_7 + 64592, &vector_10, 40))
        log_line_7ede0("warn: outfits mailbox not written: outfit presets kept until restart");
    value_8 = 0;
    memset(&menu_theme_box_v1003, 0, 0x450u);
    menu_theme_box_v1003 = 827345992;
    pointer_3 = fopen("/data/leonida/config/theme.cfg", "rb");
    if (pointer_3) {
        pointer_4 = pointer_3;
        value_9 = fread(&menu_delivery_data_4484fa0, 1u, 0x200u, pointer_3);
        fclose(pointer_4);
        value_10 = -2147352571;
        text_5 = " (read error)";
        if (value_9 > 0) {
            value_10 = value_9;
            value_8 = value_9;
            text_5 = &byte_a816a4;
        }
        theme_config_value_v1003 = value_10;
    } else {
        theme_config_value_v1003 = *__error() | 0x80020000;
        text_5 = " (read error)";
        if (theme_config_value_v1003 == -2147352574)
            text_5 = " (no file yet)";
    }
    value_11 = 0;
    log_printf_7eef0("helper: %s: %d bytes%s", "/data/leonida/config/theme.cfg", value_8, text_5);
    pointer_5 = fopen("/data/leonida/config/layout.cfg", "rb");
    if (pointer_5) {
        pointer_6 = pointer_5;
        value_12 = fread(&menu_delivery_data_44851a0, 1u, 0x200u, pointer_5);
        fclose(pointer_6);
        value_13 = -2147352571;
        text_6 = " (read error)";
        if (value_12 > 0) {
            value_13 = value_12;
            value_11 = value_12;
            text_6 = &byte_a816a4;
        }
        layout_config_value_v1003 = value_13;
    } else {
        layout_config_value_v1003 = *__error() | 0x80020000;
        text_6 = " (read error)";
        if (layout_config_value_v1003 == -2147352574)
            text_6 = " (no file yet)";
    }
    value_14 = 0;
    log_printf_7eef0("helper: %s: %d bytes%s", "/data/leonida/config/layout.cfg", value_11, text_6);
    value_15 = value_90;
    menu_mailbox_address_v1003 = value_90 + 63488;
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_90 + 63488, &menu_theme_box_v1003, 1104)) {
        menu_mailbox_address_v1003 = 0;
        return 0xFFFFFFFFLL;
    }
    value_87 = 0;
    value_89 = 0;
    game_memory_direct = copy_game_memory_direct_944a0((void *)0x9200000000LL, (uint32)&value_87, 8, 0);
    text_7 = "ps5debug";
    if (!game_memory_direct && value_87 == 0x324C4E454D534242LL) {
        game_memory_direct_2 = copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 4), (uint32)&value_89, 4, 1);
        text_7 = "ps5debug";
        value_14 = game_memory_direct_2 == 0;
        if (!game_memory_direct_2)
            text_7 = "kernel copyin/out";
    }
    is_direct_memory_access_enabled_v1003 = value_14;
    log_printf_7eef0("helper: box 0x%lx, game memory via %s", menu_mailbox_address_v1003, text_7);
    s2[0].m256_f32[0] = 0.0000000028280329;
    if (!menu_delivery_byte_44953a0) {
        menu_delivery_byte_44953a0 = 1;
        pthread_mutex_init(&header_picture_lock_v1003, 0);
    }
    if (is_direct_memory_access_enabled_v1003) {
        if (!(uint32)copy_game_memory_direct_944a0((void *)(value_15 + 65344), (uint32)s2, 4, 1))
            goto LABEL_50;
        goto LABEL_49;
    }
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_15 + 65344, s2, 4))
    LABEL_49:
        log_line_7ede0("warn: web mailbox not written: the phone's Chrome app cannot load pages");
LABEL_50:
    pthread_mutex_init(&web_render_lock_v1003, 0);
    pthread_mutex_init(&data_35e75a8, 0);
    web_render_server_port_v1003 = 9050;
    pointer_7 = fopen("/data/leonida/webrender.cfg", "r");
    pointer_8 = pointer_7;
    if (pointer_7) {
        if (fgets((char *)s2, 512, pointer_7)) {
            value_16 = 0x100002400LL;
            do {
                text_8 = strchr((char *)s2, 61);
                if (text_8) {
                    text_9 = text_8;
                    *text_8 = 0;
                    text_10 = text_8 + 1;
                    value_17 = strlen(text_8 + 1);
                    if (value_17 > 0) {
                        value_18 = value_17 + 2;
                        do {
                            value_19 = (uint8)text_9[value_18 - 2];
                            if (value_19 > 0x20)
                                break;
                            if (!_bittest64(&value_16, value_19))
                                break;
                            text_9[value_18-- - 2] = 0;
                        } while (value_18 > 2);
                    }
                    if (!(LOW32(s2[0].m256_f32[0]) ^ 0x74736F68 | LOW8(s2[0].m256_f32[1]))) {
                        value_20 = 256;
                        current_web_render_server_host_v1003 = &web_render_server_host_v1003;
                        goto LABEL_66;
                    }
                    if (LOW32(s2[0].m256_f32[0]) ^ 0x74726F70 | LOW8(s2[0].m256_f32[1])) {
                        if (!(LOW32(s2[0].m256_f32[0]) ^ 0x656B6F74 | LOW16(s2[0].m256_f32[1]) ^ 0x6E)) {
                            value_20 = 128;
                            current_web_render_server_host_v1003 = web_render_auth_token_v1003;
                        LABEL_66:
                            snprintf(current_web_render_server_host_v1003, value_20, "%s", text_10);
                        }
                    } else {
                        web_render_server_port_v1003 = atoi(text_10);
                    }
                }
            } while (fgets((char *)s2, 512, pointer_8));
        }
        fclose(pointer_8);
        value_15 = value_90;
    }
    if (web_render_server_host_v1003)
        LOW8(is_web_render_configured_v1003_2) =
            strlen(web_render_auth_token_v1003) >= 0x10 && (uint32)(web_render_server_port_v1003 - 1) < 0xFFFF;
    else
        LOW8(is_web_render_configured_v1003_2) = 0;
    is_web_render_configured_v1003_2 = (uint8)is_web_render_configured_v1003_2;
    is_web_render_configured_v1003 = (uint8)is_web_render_configured_v1003_2;
    if (pointer_8) {
        text_11 = "/data/leonida/webrender.cfg incomplete (host=, port=, token= of 16+ characters)";
        if ((uint8)is_web_render_configured_v1003_2)
            text_11 = "remote renderer configured";
        log_printf_7eef0("webrender: %s", text_11, 0.0);
        is_web_render_configured_v1003_2 = is_web_render_configured_v1003;
    }
    name[0] = 826426952;
    name[1] = 4 * (is_web_render_configured_v1003_2 != 0);
    if (is_direct_memory_access_enabled_v1003) {
        if (!(uint32)copy_game_memory_direct_944a0((void *)(value_15 + 65392), (uint32)name, 8, 1))
            goto LABEL_80;
        goto LABEL_79;
    }
    if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_15 + 65392, name, 8))
    LABEL_79:
        log_line_7ede0("warn: framebuffer mailbox not written: the phone's Chrome stays on the text renderer");
LABEL_80:
    *(uint128 *)s2[0].m256_f32 = menu_delivery_block_ab5920;
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_3 = copy_game_memory_direct_944a0((void *)(value_15 + 65408), (uint32)s2, 8, 1);
    else
        game_memory_direct_3 = write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_15 + 65408, s2, 8);
    text_12 = "box: not written, Custom TV is off";
    if (!game_memory_direct_3)
        text_12 = "box: installed (stream engine: FFmpeg, LGPL)";
    log_tv_message_947f0(text_12);
    s2[0].m256_f32[0] = 0.000000002827635;
    LOW32(s2[0].m256_f32[1]) = is_direct_memory_access_enabled_v1003 != 0;
    *(uint64 *)&s2[0].m256_f32[2] = 0;
    if (is_direct_memory_access_enabled_v1003) {
        if ((uint32)copy_game_memory_direct_944a0((void *)(value_15 + 65424), (uint32)s2, 8, 1)) {
        LABEL_89:
            log_line_7ede0("hdrpic: box not written: no header / footer pictures");
            goto LABEL_97;
        }
    } else if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)value_15 + 65424, s2, 8)) {
        goto LABEL_89;
    }
    header_box_address_v1003 = value_15;
    data_44953c8 = 1;
    if (!is_direct_memory_access_enabled_v1003) {
        text_13 = "hdrpic: off (game memory via ps5debug)";
        goto LABEL_95;
    }
    if (pthread_create(&data_44953c0, 0, (void *(*)(void *))run_header_picture_thread_949b0, 0)) {
        text_13 = "hdrpic: thread not started";
    LABEL_95:
        log_line_7ede0(text_13);
        data_44953c8 = 0;
        goto LABEL_97;
    }
    data_44953cc = 1;
    log_printf_7eef0("hdrpic: box installed (%s)", "/data/leonida/images");
LABEL_97:
    value_21 = 55;
    value_22 = 0;
    memset(&vector_6, 0, sizeof(vector_6));
    do {
        value_23 = a77076d0a7318a5[2 * value_22 + 1];
        if (!value_23)
            break;
        value_24 = value_21 + 9 * (value_21 >= 58);
        value_25 = value_23 - 48;
        value_26 = value_23 < 58;
        value_27 = (value_23 | 0x20) - 87;
        if (value_26)
            value_27 = value_25;
        value_21 = a77076d0a7318a5[2 * value_22 + 2];
        *((uint8 *)vector_15.m256_f32 + value_22++) = value_27 | (16 * value_24);
    } while (value_22 != 32);
    value_28 = 53;
    for (i = 0; i != 32; ++i) {
        value_29 = a5dab087e624a8a[2 * i + 1];
        if (!value_29)
            break;
        value_30 = value_28 + 9 * (value_28 >= 58);
        value_31 = value_29 - 48;
        value_26 = value_29 < 58;
        value_32 = (value_29 | 0x20) - 87;
        if (value_26)
            value_32 = value_31;
        value_28 = a5dab087e624a8a[2 * i + 2];
        *((uint8 *)vector_12.m256_f32 + i) = value_32 | (16 * value_30);
    }
    ((int64 (*)())x25519_scalar_multiply_9d0b0)(&s1, &vector_15, &data_b487a0,
                                                "5dab087e624a8a4b79e17f8b83800ee66f3bb1292618b6fd1c2f8b27ff88e0eb", 0.0);
    value_33 = 56;
    value_34 = 0;
    while (1) {
        value_35 = a8520f0098930a7[2 * value_34 + 1];
        if (!value_35)
            break;
        value_36 = value_33 + 9 * (value_33 >= 58);
        value_37 = value_35 - 48;
        value_26 = value_35 < 58;
        value_38 = (value_35 | 0x20) - 87;
        if (value_26)
            value_38 = value_37;
        value_33 = a8520f0098930a7[2 * value_34 + 2];
        *((uint8 *)s2[0].m256_f32 + value_34++) = value_38 | (16 * value_36);
        if (value_34 == 32) {
            value_34 = 32;
            break;
        }
    }
    if (!memcmp(&s1, s2, value_34)) {
        ((int64 (*)())x25519_scalar_multiply_9d0b0)(name, &vector_12, &data_b487a0, value_39, 0.0);
        value_40 = 100;
        value_41 = 0;
        while (1) {
            value_42 = aDe9edb7d7b7dc1[2 * value_41 + 1];
            if (!value_42)
                break;
            value_43 = value_40 + 9 * (value_40 >= 58);
            value_44 = value_42 - 48;
            value_26 = value_42 < 58;
            value_45 = (value_42 | 0x20) - 87;
            if (value_26)
                value_45 = value_44;
            value_40 = aDe9edb7d7b7dc1[2 * value_41 + 2];
            *((uint8 *)s2[0].m256_f32 + value_41++) = value_45 | (16 * value_43);
            if (value_41 == 32) {
                value_41 = 32;
                break;
            }
        }
        if (!memcmp(name, s2, value_41)) {
            text_14 = "x25519 shared";
            if (!(uint32)((int64 (*)())x25519_scalar_multiply_9d0b0)(&s1, &vector_15, name, value_46, 0.0)) {
                value_47 = 52;
                value_48 = 0;
                while (1) {
                    value_49 = a4a5d9d5ba4ce2d[2 * value_48 + 1];
                    if (!value_49)
                        break;
                    value_50 = value_47 + 9 * (value_47 >= 58);
                    value_51 = value_49 - 48;
                    value_26 = value_49 < 58;
                    value_52 = (value_49 | 0x20) - 87;
                    if (value_26)
                        value_52 = value_51;
                    value_47 = a4a5d9d5ba4ce2d[2 * value_48 + 2];
                    *((uint8 *)s2[0].m256_f32 + value_48++) = value_52 | (16 * value_50);
                    if (value_48 == 32) {
                        value_48 = 32;
                        break;
                    }
                }
                if (!memcmp(&s1, s2, value_48)) {
                    value_53 = 0;
                    chacha20_block_9ecc0(s2, &s1, 0, "LO1-srv-chan");
                    value_54 = 101;
                    vector_14 = s2[0];
                    vector_11 = s2[1];
                    memset(s2, 0, 64);
                    while (1) {
                        value_55 = aE08466f497f203[2 * value_53 + 1];
                        if (!value_55)
                            break;
                        value_56 = value_54 + 9 * (value_54 >= 58);
                        value_57 = value_55 - 48;
                        value_26 = value_55 < 58;
                        value_58 = (value_55 | 0x20) - 87;
                        if (value_26)
                            value_58 = value_57;
                        value_54 = aE08466f497f203[2 * value_53 + 2];
                        *((uint8 *)s2[0].m256_f32 + value_53++) = value_58 | (16 * value_56);
                        if (value_53 == 32) {
                            value_53 = 32;
                            break;
                        }
                    }
                    value_59 = memcmp(&vector_14, s2, value_53);
                    text_14 = "kdf srv";
                    if (!value_59) {
                        value_60 = 49;
                        value_61 = 0;
                        while (1) {
                            value_62 = a18b28cc379415f[2 * value_61 + 1];
                            if (!value_62)
                                break;
                            value_63 = value_60 + 9 * (value_60 >= 58);
                            value_64 = value_62 - 48;
                            value_26 = value_62 < 58;
                            value_65 = (value_62 | 0x20) - 87;
                            if (value_26)
                                value_65 = value_64;
                            value_60 = a18b28cc379415f[2 * value_61 + 2];
                            *((uint8 *)s2[0].m256_f32 + value_61++) = value_65 | (16 * value_63);
                            if (value_61 == 32) {
                                value_61 = 32;
                                break;
                            }
                        }
                        if (!memcmp(&vector_11, s2, value_61)) {
                            value_66 = 0;
                            chacha20_block_9ecc0(s2, &s1, 0, "LO1-p2p-chan");
                            value_67 = 48;
                            vector_14 = s2[0];
                            vector_11 = s2[1];
                            memset(s2, 0, 64);
                            while (1) {
                                value_68 = a05761b9ce0d86a[2 * value_66 + 1];
                                if (!value_68)
                                    break;
                                value_69 = value_67 + 9 * (value_67 >= 58);
                                value_70 = value_68 - 48;
                                value_26 = value_68 < 58;
                                value_71 = (value_68 | 0x20) - 87;
                                if (value_26)
                                    value_71 = value_70;
                                value_67 = a05761b9ce0d86a[2 * value_66 + 2];
                                *((uint8 *)s2[0].m256_f32 + value_66++) = value_71 | (16 * value_69);
                                if (value_66 == 32) {
                                    value_66 = 32;
                                    break;
                                }
                            }
                            value_72 = memcmp(&vector_14, s2, value_66);
                            text_14 = "kdf p2p";
                            if (!value_72) {
                                value_73 = 51;
                                value_74 = 0;
                                while (1) {
                                    value_75 = a3d7cda3bf8ca27[2 * value_74 + 1];
                                    if (!value_75)
                                        break;
                                    value_76 = value_73 + 9 * (value_73 >= 58);
                                    value_77 = value_75 - 48;
                                    value_26 = value_75 < 58;
                                    value_78 = (value_75 | 0x20) - 87;
                                    if (value_26)
                                        value_78 = value_77;
                                    value_73 = a3d7cda3bf8ca27[2 * value_74 + 2];
                                    *((uint8 *)s2[0].m256_f32 + value_74++) = value_78 | (16 * value_76);
                                    if (value_74 == 32) {
                                        value_74 = 32;
                                        break;
                                    }
                                }
                                if (!memcmp(&vector_11, s2, value_74)) {
                                    *(uint128 *)((char *)&s2[0].m256_f32[3] + 3) = *(uint128 *)&menu_delivery_data_b4878f;
                                    *(uint128 *)s2[0].m256_f32 = menu_delivery_block_b48780;
                                    text_14 = "seal";
                                    if ((uint32)seal_packet_with_counter_9ebd0(&vector_14, s2, 7u) == 31) {
                                        if ((uint32)matches_hex_bytes_9d020(
                                                s2, "4401020007000000a3df070dda8593a5bcc144451cf439393e1792d2926c2d")) {
                                            BYTE2(s2[0].m256_f32[7]) ^= 1u;
                                            if ((uint32)open_packet_with_counter_9ec50((int)&vector_14, s2, 0x1Fu) == -1) {
                                                BYTE2(s2[0].m256_f32[7]) ^= 1u;
                                                if ((uint32)open_packet_with_counter_9ec50((int)&vector_14, s2, 0x1Fu) == 7 &&
                                                    !(LOW32(s2[0].m256_f32[2]) ^ 0x6E6F656C |
                                                      *(uint32 *)((char *)&s2[0].m256_f32[2] + 3) ^ 0x6164696E)) {
                                                    decode_hex_bytes_9cfc0(
                                                        &vector_15, "a546e36bf0527c9d3b16154b82465edd62144c0ac1fc5a18506a2244ba449ac4");
                                                    decode_hex_bytes_9cfc0(
                                                        &vector_12, "e6db6867583030db3594c1a424b15f7c726624ec26b3353b10a903a6d0ab1c4c");
                                                    text_14 = "x25519 5.2";
                                                    if (!(uint32)((int64 (*)())x25519_scalar_multiply_9d0b0)(&s1, &vector_15, &vector_12,
                                                                                                             value_80, 0.0) &&
                                                        (uint32)matches_hex_bytes_9d020(
                                                            &s1, "c3da55379de9c6908e94ea4df28d084f32eccf03491c71f754b4075577a28552")) {
                                                        memset(&vector_15, 0, sizeof(vector_15));
                                                        LOW8(vector_15.m256_f32[0]) = 9;
                                                        ((int64 (*)())x25519_scalar_multiply_9d0b0)(&s1, &vector_15, &vector_15, value_81,
                                                                                                    0.0);
                                                        amount_2 = *(double *)vector_15.m256_f32;
                                                        vector_12 = vector_15;
                                                        vector_15 = s1;
                                                        if ((uint32)matches_hex_bytes_9d020(
                                                                &s1, "422c8e7a6227d7bca1350b3e2bb7279f7897b87bb6854b783c60e80311ae3079")) {
                                                            value_83 = 999;
                                                            do {
                                                                ((int64 (*)())x25519_scalar_multiply_9d0b0)(&s1, &vector_15, &vector_12,
                                                                                                            value_82, amount_2);
                                                                amount_2 = *(double *)vector_15.m256_f32;
                                                                --value_83;
                                                                vector_12 = vector_15;
                                                                vector_15 = s1;
                                                            } while (value_83);
                                                            if ((uint32)matches_hex_bytes_9d020(
                                                                    &vector_15,
                                                                    "684cf59ba83309552800ef566f2f4d3c1c3887c49360e3875f2eb94d99532c51")) {
                                                                if ((uint32)((int64 (*)())x25519_scalar_multiply_9d0b0)(
                                                                        &s1, &vector_15, &vector_6, value_84, amount_2) == -1) {
                                                                    vector_13 = block_aed120;
                                                                    decode_hex_bytes_9cfc0(buffer_3, "000000090000004a00000000");
                                                                    chacha20_block_9ecc0(name, &vector_13, 1, buffer_3);
                                                                    if ((uint32)matches_hex_bytes_9d020(
                                                                            name, "10f1e7e4d13b5915500fdd1fa32071c4")) {
                                                                        vector_13 = block_aecb40;
                                                                        decode_hex_bytes_9cfc0(buffer_3, "000000000001020304050607");
                                                                        chacha20_block_9ecc0(name, &vector_13, 0, buffer_3);
                                                                        if ((uint32)matches_hex_bytes_9d020(
                                                                                name, "8ad5a08b905f81cc815040274ab29471a833b637e3fd0da508db"
                                                                                      "b8e2fdd1a646")) {
                                                                            copy_memory(s2,
                                                                                        "Ladies and Gentlemen of the class of '99: If I "
                                                                                        "could offer you only one tip for the future, "
                                                                                        "sunscreen would be it.",
                                                                                        114);
                                                                            decode_hex_bytes_9cfc0(buffer_3, "070000004041424344454647");
                                                                            decode_hex_bytes_9cfc0(buffer_2, "50515253c0c1c2c3c4c5c6c7");
                                                                            chacha20_poly1305_encrypt_a0680(&vector_13, buffer_3, buffer_2,
                                                                                                            0xCu, s2, 0x72u);
                                                                            text_14 = "aead 2.8.2";
                                                                            if ((uint32)matches_hex_bytes_9d020(
                                                                                    s2, "d31a8d34648e60db7b86afbc53ef7ec2") &&
                                                                                (uint32)matches_hex_bytes_9d020(
                                                                                    buffer_1, "1ae10b594f09e26a7e902ecbd0600691")) {
                                                                                if ((uint32)chacha20_poly1305_decrypt_a06e0(
                                                                                        &vector_13, buffer_3, buffer_2, 12, s2, 114)) {
                                                                                    text_14 = "aead open";
                                                                                } else {
                                                                                    text_14 = 0;
                                                                                    if (memcmp(s2, "Ladies and Gentlemen", 0x14u))
                                                                                        text_14 = "aead open";
                                                                                }
                                                                            }
                                                                        } else {
                                                                            text_14 = "chacha20 2.6.2";
                                                                        }
                                                                    } else {
                                                                        text_14 = "chacha20 2.3.2";
                                                                    }
                                                                } else {
                                                                    text_14 = "x25519 zero point";
                                                                }
                                                            } else {
                                                                text_14 = "x25519 iterated 1000";
                                                            }
                                                        } else {
                                                            text_14 = "x25519 iterated 1";
                                                        }
                                                    }
                                                } else {
                                                    text_14 = "open";
                                                }
                                            } else {
                                                text_14 = "open took a bad tag";
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } else {
            text_14 = "x25519 b pub";
        }
    } else {
        text_14 = "x25519 a pub";
    }
    *(uint64 *)vector_15.m256_f32 = 32;
    *(uint64 *)name = 0x2500000001LL;
    value_79 = sysctl(name, 2u, s2, &vector_15, 0, 0) == 0;
    memset(&online_status_publish_at_v1003, 0, 0x240u);
    amount_1 = *(double *)ymmword_4497E70.m256_f32;
    *(uint128 *)vector_1.m256i_i8 = 0u;
    vector_1.m256i_i64[2] = 0;
    vector_1.m256i_i64[3] = 0;
    online_server_socket_v1003 = -1;
    online_ping_ms_v1003 = -1;
    *(uint128 *)ymmword_4497820.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497820.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497840.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497840.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497860.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497860.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497880.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497880.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44978A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44978A0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44978C0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44978C0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44978E0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44978E0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497900.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497900.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497920.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497920.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497940.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497940.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497960.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497960.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497980.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497980.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44979A0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44979A0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44979C0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44979C0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_44979E0.m256_f32 = 0u;
    *(uint128 *)&ymmword_44979E0.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    *(uint128 *)ymmword_4497A00.m256_f32 = 0u;
    *(uint128 *)&ymmword_4497A00.m256_f32[4] = *(uint128 *)&vector_1.m256i_u64[2];
    published_online_status_v1003 = (Vec256)v256_pcmpeqd(vector_1, vector_1);
    menu_delivery_block_4497c88 = published_online_status_v1003;
    menu_delivery_block_4497ca8 = published_online_status_v1003;
    menu_delivery_block_4497cc8 = published_online_status_v1003;
    menu_delivery_block_4497ce8 = published_online_status_v1003;
    menu_delivery_block_4497d08 = published_online_status_v1003;
    menu_delivery_block_4497d28 = published_online_status_v1003;
    menu_delivery_block_4497d48 = published_online_status_v1003;
    menu_delivery_block_4497d68 = published_online_status_v1003;
    menu_delivery_block_4497d88 = published_online_status_v1003;
    menu_delivery_block_4497da8 = published_online_status_v1003;
    menu_delivery_block_4497dc8 = published_online_status_v1003;
    menu_delivery_block_4497de8 = published_online_status_v1003;
    menu_delivery_block_4497e08 = published_online_status_v1003;
    menu_delivery_block_4497e28 = published_online_status_v1003;
    menu_delivery_block_4497e48 = published_online_status_v1003;
    online_box_address_v1003 = value_90 + 64800;
    if (v256_ptestz((Vec256)online_account_key_v1003, (Vec256)online_account_key_v1003))
        online_account_key_v1003 = menu_delivery_block_aed7c0;
    is_online_key_missing_v1003 = v256_ptestz((Vec256)online_account_key_v1003, (Vec256)online_account_key_v1003) != 0;
    if (text_14) {
        log_printf_7eef0("vi2gether: self-test FAILED (%s): Online off", text_14);
    } else {
        text_15 = "FAILED: no session can be made";
        if (*(uint64 *)vector_15.m256_f32 == 32 && value_79)
            text_15 = "ok";
        log_printf_7eef0("vi2gether: self-test ok (random %s)", text_15, *(double *)ymmword_4497E70.m256_f32, amount_1);
    }
    if (is_online_key_missing_v1003)
        log_printf_7eef0("vi2gether: no server key (OL_SRV_PK is zero): Online off");
    ymmword_4497820.m256_f32[0] = 0.000000002973042;
    LOW16(ymmword_4497820.m256_f32[1]) = 3;
    HIGH8(ymmword_4497840.m256_f32[5]) = 3;
    HIGH16(ymmword_4497820.m256_f32[1]) = 16 * (text_14 != 0);
    HIGH16(ymmword_4497840.m256_f32[0]) = -1;
    if (online_box_address_v1003 - 1 >= (uint64)(online_box_address_v1003 + 4) ||
        online_box_address_v1003 + 384 < (uint64)(online_box_address_v1003 + 4)) {
        if (!online_box_write_count_v1003++)
            log_printf_7eef0("vi2gether: write kind %d at 0x%lx (%u B) refused", 3, online_box_address_v1003 + 4, 380);
        goto LABEL_189;
    }
    if (is_direct_memory_access_enabled_v1003) {
        if ((uint32)copy_game_memory_direct_944a0((void *)(online_box_address_v1003 + 4), (uint32)&ymmword_4497820.m256_f32[1], 380, 1))
            goto LABEL_189;
    } else if ((uint32)write_game_memory_83b50((void *)game_process_pid_v1003, (int)online_box_address_v1003 + 4,
                                               (int64)&ymmword_4497820.m256_f32[1], 380)) {
        goto LABEL_189;
    }
    if (online_box_address_v1003 + 4 <= (uint64)(online_box_address_v1003 + 384) && (uint64)(online_box_address_v1003 + 4) >= 5) {
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct_4 =
                copy_game_memory_direct_944a0((void *)online_box_address_v1003, (uint32)&online_status_block_a_v1003, 4, 1);
        else
            game_memory_direct_4 =
                write_game_memory_83b50((void *)game_process_pid_v1003, online_box_address_v1003, &online_status_block_a_v1003, 4);
        if (!game_memory_direct_4) {
            memcpy(&published_online_status_v1003, &online_status_block_a_v1003, 0x180u);
            is_online_enabled_v1003 = text_14 == 0;
            log_printf_7eef0("vi2gether: box 0x%lx, nick ''", online_box_address_v1003);
            goto LABEL_190;
        }
    } else if (!online_box_write_count_v1003++) {
        log_printf_7eef0("vi2gether: write kind %d at 0x%lx (%u B) refused", 3, online_box_address_v1003, 4);
    }
LABEL_189:
    log_printf_7eef0("vi2gether: box not written: Online off");
    online_box_address_v1003 = 0;
LABEL_190:
    result = 0;
    strcpy((char *)&ymmword_4497840.m256_f32[6], "Player");
    return result;
}

// Probably: reads a display value from the game and writes it to the menu's control page.
int64 publish_display_mode_869e0(void) {
    int64 value_1;
    uint32 value_2;

    value_2 = 0;
    if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_display_settings_address_v1003 + 24, &value_2, 4) ||
        value_2 > 2 ||
        !output_120hz_state_v1003 &&
            (value_1 = 0, read_game_memory_81670((void *)game_process_pid_v1003, game_image_base_v1003 + 246296576, &value_1, 8),
             value_1)) {
        value_2 = 0;
    }
    return write_game_memory_83b50((void *)game_process_pid_v1003, 0x850u, &value_2, 4);
}

// Detects a saved player model swap in the game and tells the menu about it.
int64 publish_model_swap_state_86c00(void) {
    int value_1, value_2, value_3;
    int64 value_4;
    uint32 buffer_1[2];
    int buffer_2[5];

    memset(buffer_1, 0, 5);
    value_4 = 0;
    buffer_2[0] = 0;
    value_1 = 0;
    if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 21458156, buffer_1, 5) &&
        LOW8(buffer_1[0]) == 0xE9 && *(uint32 *)((char *)buffer_1 + 1) == 132459023) {
        buffer_2[0] = 3;
        value_1 = 3;
        if (!(uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)game_image_base_v1003 + 153917207, &value_4, 8)) {
            value_1 = 1;
            if (value_4 != 0x95460BFDB3907738LL)
                value_1 = (value_4 == 0x63073D1EE4A0783ALL) ^ 3;
            buffer_2[0] = value_1;
        }
    }
    value_2 = (uint16)vipatch_applied_mask_v1003 & (uint16) ~(uint16)vipatch_failed_mask_v1003 & 0x600;
    if (value_1)
        log_printf_7eef0("%s model swap in the game: %s replaces Lucia");
    value_3 = 0;
    if (!value_2)
        value_3 = value_1;
    int_44a06e0 = value_3;
    return write_game_memory_83b50((void *)game_process_pid_v1003, 0x848u, buffer_2, 4);
}

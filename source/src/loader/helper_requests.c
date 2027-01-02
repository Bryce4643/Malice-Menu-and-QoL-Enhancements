// ============================================================================
//  Helper Requests
//  Serves the mailboxes through which the menu asks the loader for files,
//  saves, logs and music data.
//
//  In this file:
//    Menu Mailboxes                               4
//    Menu Requests                                2
//    Range Checks                                 2
//    Music Publishing                             3
//    Built Again For Game 1.003.001               7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Mailboxes
// ============================================================================

extern Vec256 ymmword_401A638;

// Main helper pass: serves the menu's mailboxes for saves, settings, files, logs and sensors.
int64 service_menu_requests(double amount_1) {
    uint32 value_1, value_2, value_4, value_5, value_16, current_menu_request_serial_2, value_22, handle_teleport_request_2,
        handle_spooner_file_request_2, value_50, current_web_fetch_result, apply_vipatch_2, current_web_page_size, value_72;
    uint32 value_74, handle_config_request_2, value_76, write_file_atomically_3, value_80, value_83, value_93, value_94, value_95,
        value_102;
    int64 value_3, value_7, value_13, current_menu_mailbox_address, value_19, value_21, value_23, value_24, value_26, value_36, value_40,
        current_menu_mailbox_address_2, value_54, current_menu_mailbox_address_3;
    int64 i, value_62, value_71, value_75, current_menu_mailbox_address_4, value_77, value_88, value_91;
    int game_memory, current_menu_request_serial, value_9, value_10, value_11, value_12, write_file_atomically_2, game_memory_direct,
        game_memory_direct_2, value_14, game_memory_direct_3, current_menu_request_serial_3, value_17, value_18;
    int value_20, language_file, language_file_2, menu_memory, menu_memory_2, serve_emote_requests_2, serve_data_file_pages_2,
        game_memory_direct_4, value_27, value_28, value_29, value_31, game_memory_direct_5, value_32;
    int value_33, value_34, value_35, value_37, patch_game_code_2, value_41, value_42, value_43, value_45, value_46, value_47,
        current_request_reply_field_a, current_request_reply_field_b, game_memory_direct_6;
    int value_48, value_49, game_memory_direct_7, game_memory_direct_8, value_52, publish_web_result_2, current_vipatch_applied_mask,
        value_53, value_55, value_56, value_57, value_58, apply_vipatch_3, value_59;
    int value_60, value_61, value_63, patch_game_code_3, current_ps5debug_reconnect_tries, patch_game_code_4, value_64, value_65, value_66,
        game_memory_direct_9, current_http_last_status, value_68, value_69, value_70;
    int menu_memory_3, thread, game_memory_direct_10, patch_game_code_5, menu_memory_4, is_in_menu_arena_2, save_handling_file_2, value_81,
        handle_mods_request_2, handle_mods_request_3, write_menu_memory_2, value_86, handle_outfits_file_request_2, value_87;
    int value_89, value_90, language_file_4, value_96, value_97, value_100, value_101;
    char value_6, value_79, value_82, value_84, value_85, value_98, value_99;
    bool value_8, value_15, value_44, value_78;
    uint64 value_25, value_30, value_51, value_67, value_73, value_92;
    int64 value_38, value_39;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint16 *language_file_3;
    char *text_8;
    void *dlopen_2;
    void *dlsym_2;
    char *text_9;
    char *text_10;
    void *pointer_1;
    void *pointer_2;
    char *current_web_request_url;
    char *text_11;
    uint64 **pointer_3;
    char *text_12;
    uint64 **pointer_4;
    char *text_13;
    char *text_14;
    char *text_15;
    uint64 *pointer_5;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    char *text_26;
    char *text_27;
    char *text_28;
    uint32 *pointer_6;
    uint32 *pointer_7;
    char *text_29;
    char *text_30;
    char *text_31;
    char *text_32;
    uint8 buffer_1[4];
    uint32 buffer_2[264];
    uint64 src[130];
    char *text_33;
    uint8 buffer_3[28];
    char *filename;
    char *text_34;
    uint16 buffer_4[22];

    value_1 = -1;
    if (!menu_mailbox_address)
        return value_1;
    if (is_direct_memory_access_enabled) {
        if ((uint32)copy_game_memory_direct(menu_mailbox_address, &value_89, 0x450u, 0))
            return value_1;
    } else if ((uint32)read_game_memory((void *)pid, menu_mailbox_address, &value_89, 1104)) {
        return value_1;
    }
    if (value_89 != 827345992)
        return value_1;
    if (is_direct_memory_access_enabled) {
        if ((uint32)copy_game_memory_direct(menu_mailbox_address + 4, buffer_1, 4u, 1))
            return value_1;
    } else if ((uint32)write_game_memory((void *)pid, (int)menu_mailbox_address + 4, buffer_1, 4)) {
        return value_1;
    }
    value_2 = value_93;
    value_100 = 0;
    value_96 = 0;
    if (value_91 != 0 && value_93 >= 2 && value_94 >= 0x10) {
        value_3 = value_94;
        value_4 = value_93 * value_94;
        if (value_93 * value_94 <= 0x4000) {
            if (helper_requests_byte_370a1d0 != 1 || value_90 != helper_requests_int_370a1d4) {
                helper_requests_byte_370a1d0 = 1;
                helper_requests_int_370a1d4 = value_90;
                menu_request_serial = 0;
                log_printf("helper: menu image boot %u, log ring 0x%lx (%u x %u)", value_90, value_91, value_93, value_94);
            }
            if (is_direct_memory_access_enabled)
                game_memory = copy_game_memory_direct(value_92, &value_100, 4u, 0);
            else
                game_memory = read_game_memory((void *)pid, value_92, &value_100, 4);
            if (game_memory)
                return value_1;
            current_menu_request_serial = menu_request_serial;
            if (value_100 - menu_request_serial < 0) {
                current_menu_request_serial = 0;
                menu_request_serial = 0;
            }
            value_5 = value_100 - current_menu_request_serial;
            if (value_100 != current_menu_request_serial) {
                value_15 = value_5 < value_2;
                value_16 = value_5 - value_2;
                if (!value_15) {
                    menu_request_serial = value_100 - value_2 + 1;
                    handled_request_total += value_16 + 1;
                }
                if ((uint32)read_menu_memory(value_91, &helper_requests_data_370a1e0, value_4) ||
                    (uint32)read_menu_memory(value_92, &value_96, 4u))
                    return value_1;
                current_menu_request_serial_2 = menu_request_serial;
                current_menu_request_serial_3 = value_100;
                if (menu_request_serial == value_100) {
                    current_menu_request_serial_3 = menu_request_serial;
                } else {
                    do {
                        if ((int)(value_2 + current_menu_request_serial_2 - value_96) > 0) {
                            text_7 = (char *)&helper_requests_data_370a1e0 + value_3 * (current_menu_request_serial_2 % value_2);
                            text_7[(uint32)(value_3 - 1)] = 0;
                            value_25 = strlen(text_7);
                            append_menu_log(text_7, value_25);
                            current_menu_request_serial_3 = value_100;
                        } else {
                            ++handled_request_total;
                        }
                        ++current_menu_request_serial_2;
                    } while (current_menu_request_serial_2 != current_menu_request_serial_3);
                }
                menu_request_serial = current_menu_request_serial_3;
                if (handled_request_total) {
                    value_17 = snprintf((char *)src, 0x40u, "  (helper: %u lines lost, ring full)\n", handled_request_total);
                    append_menu_log(src, value_17);
                    handled_request_total = 0;
                }
                if (stream)
                    fflush(stream);
            }
        }
    }
    value_6 = 1;
    text_1 = buffer_3;
    value_7 = 0;
    text_34 = "ok";
    do {
        value_9 = buffer_2[value_7];
        value_10 = buffer_2[value_7 + 2];
        *(uint32 *)buffer_3 = 0;
        LOW32(src[0]) = value_9;
        if ((value_9 & 1) == 0 && value_9 != value_10) {
            if (is_direct_memory_access_enabled) {
                if ((uint32)copy_game_memory_direct(menu_mailbox_address + 4 * value_7 + 48, text_1, 4u, 0))
                    return (uint32)-1;
            } else if ((uint32)read_game_memory((void *)pid, (int)menu_mailbox_address + 4 * (int)value_7 + 48, text_1, 4)) {
                return (uint32)-1;
            }
            if (*(uint32 *)buffer_3 == LOW32(src[0])) {
                value_11 = buffer_2[value_7 + 4];
                text_2 = text_1;
                value_12 = -22;
                text_3 = helper_requests_pointer_a34490[value_7];
                text = "FAILED, errno";
                if ((uint32)(value_11 - 1) <= 0x1FF) {
                    write_file_atomically_2 =
                        ((int64 (*)())write_file_atomically)(helper_requests_pointer_a34490[value_7], &buffer_2[128 * value_7 + 8]);
                    text = "FAILED, errno";
                    value_12 = write_file_atomically_2;
                    if (!write_file_atomically_2)
                        text = "ok";
                }
                value_101 = value_12;
                value_13 = 4 * value_7;
                log_printf("helper: save %s (%d bytes): %s %d", text_3, value_11, text, -value_12);
                if (is_direct_memory_access_enabled)
                    game_memory_direct = copy_game_memory_direct(menu_mailbox_address + value_13 + 72, &value_101, 4u, 1);
                else
                    game_memory_direct = write_game_memory((void *)pid, (int)menu_mailbox_address + (int)value_13 + 72, &value_101, 4);
                text_1 = text_2;
                if (game_memory_direct)
                    return (uint32)-1;
                if (is_direct_memory_access_enabled) {
                    if ((uint32)copy_game_memory_direct(menu_mailbox_address + value_13 + 56, src, 4u, 1))
                        return (uint32)-1;
                } else if ((uint32)write_game_memory((void *)pid, (int)menu_mailbox_address + (int)value_13 + 56, src, 4)) {
                    return (uint32)-1;
                }
            }
        }
        value_7 = 1;
        value_8 = (value_6 & 1) == 0;
        value_6 = 0;
    } while (!value_8);
    current_menu_mailbox_address = menu_mailbox_address;
    if (risky_option_started_at) {
        clock_gettime(4, src);
        if (1000LL * src[0] + src[1] / 0xF4240uLL - risky_option_started_at >= 0xEA61) {
            remove("/data/leonida/config/config.applying");
            risky_option_started_at = 0;
            log_line("helper: saved settings applied 60 s ago, game still running: guard removed");
        }
    }
    if (is_direct_memory_access_enabled)
        game_memory_direct_2 = copy_game_memory_direct(current_menu_mailbox_address + 1104, src, 0x28u, 0);
    else
        game_memory_direct_2 = read_game_memory((void *)pid, (int)current_menu_mailbox_address + 1104, src, 40);
    value_14 = 0;
    if (!game_memory_direct_2 && LOW32(src[0]) == 826691400 && !((LOW32(src[1]) == HIGH32(src[1])) | src[1] & 1)) {
        value_101 = src[1];
        if (is_direct_memory_access_enabled)
            game_memory_direct_3 = copy_game_memory_direct(current_menu_mailbox_address + 1104, src, 0x28u, 0);
        else
            game_memory_direct_3 = read_game_memory((void *)pid, (int)current_menu_mailbox_address + 1104, src, 40);
        if (game_memory_direct_3) {
            value_18 = -1;
        LABEL_106:
            value_14 = value_18;
            goto LABEL_107;
        }
        value_18 = 0;
        if (LOW32(src[1]) != value_101)
            goto LABEL_106;
        value_19 = HIGH32(src[0]);
        if (HIGH32(src[0]) == 5) {
            value_20 = src[3];
            value_21 = src[2];
            *(uint32 *)buffer_4 = 0;
            value_102 = 0;
            *(uint64 *)buffer_3 = 0;
            if (src[2] + (uint64)LOW32(src[3]) > src[2] && LOW32(src[3]) < 0x100001 && src[2] >= 0x10000u) {
                if (!(uint32)read_menu_memory(src[2], buffer_4, 4u) && *(uint32 *)buffer_4 == 826753356) {
                    language_file = ((int64 (*)())load_language_file)(LOW32(src[3]), buffer_3, &value_102, amount_1);
                    value_22 = value_102;
                    value_21 = src[2];
                    language_file_4 = language_file;
                    if (language_file) {
                        value_20 = src[3];
                        language_file_2 = language_file;
                        text_4 = "FAILED, errno";
                    } else {
                        value_74 = value_102;
                        value_18 = -1;
                        if ((uint32)write_menu_memory(src[2], *(int64 *)buffer_3, value_102))
                            goto LABEL_106;
                        value_21 = src[2];
                        value_20 = src[3];
                        text_4 = "ok";
                        language_file_2 = 0;
                        value_22 = value_74;
                    }
                    goto LABEL_102;
                }
                value_21 = src[2];
                value_20 = src[3];
            }
            language_file_4 = -22;
            text_4 = "FAILED, errno";
            language_file_2 = -22;
            value_22 = 0;
        LABEL_102:
            log_printf("helper: language.json -> 0x%lx cap %u: %u bytes, %s %d", value_21, value_20, value_22, text_4, -language_file_2);
            value_18 = -1;
            if ((uint32)write_menu_memory(current_menu_mailbox_address + 1132, &value_102, 4u))
                goto LABEL_106;
            value_26 = current_menu_mailbox_address + 1136;
            language_file_3 = (uint16 *)&language_file_4;
            goto LABEL_104;
        }
        if ((uint32)(HIGH32(src[0]) - 10) <= 2) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if (LOW32(src[3]) == 16096 && (uint64)(src[2] - 0x10000LL) < 0xFFFFFFFFFFFEC120LL &&
                (menu_memory = read_menu_memory(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_teleport_request_2 = handle_teleport_request((void *)HIGH32(src[0]), src[2], LOW32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_23 = *(uint32 *)buffer_4;
                value_102 = handle_teleport_request_2;
                text_5 = "FAILED, errno";
                if (!handle_teleport_request_2)
                    text_5 = "ok";
            } else {
                value_102 = -22;
                text_5 = "FAILED, errno";
                value_23 = 0;
            }
            log_printf("helper: saved locations op %u: %u bytes, %s %d", value_19, value_23, text_5, amount_1);
        LABEL_98:
            value_18 = -1;
            if ((uint32)write_menu_memory(current_menu_mailbox_address + 1132, buffer_4, 4u))
                goto LABEL_106;
            value_26 = current_menu_mailbox_address + 1136;
            language_file_3 = (uint16 *)&value_102;
        LABEL_104:
            if (!(uint32)write_menu_memory(value_26, language_file_3, 4u))
                value_18 = -((uint32)write_menu_memory(current_menu_mailbox_address + 1116, &value_101, 4u) != 0);
            goto LABEL_106;
        }
        if ((uint32)(HIGH32(src[0]) - 13) < 4 || HIGH32(src[0]) == 19) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if ((LOW32(src[3]) == 19752 || LOW32(src[3]) == 35176) && src[2] >= 0x10000u && src[2] + (uint64)LOW32(src[3]) > src[2] &&
                (menu_memory_2 = read_menu_memory(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory_2) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_spooner_file_request_2 = handle_spooner_file_request((void *)HIGH32(src[0]), src[2], LOW32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_24 = *(uint32 *)buffer_4;
                value_102 = handle_spooner_file_request_2;
                text_6 = "FAILED, errno";
                if (!handle_spooner_file_request_2)
                    text_6 = "ok";
            } else {
                value_102 = -22;
                text_6 = "FAILED, errno";
                value_24 = 0;
            }
            log_printf("helper: xml records op %u: %u bytes, %s %d", value_19, value_24, text_6, amount_1);
            goto LABEL_98;
        }
        if ((uint32)(HIGH32(src[0]) - 6) <= 3) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if (src[2] + (uint64)LOW32(src[3]) > src[2] && (uint32)(LOW32(src[3]) - 8) < 0x3FF9 && src[2] >= 0x10000u &&
                (menu_memory_4 = read_menu_memory(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory_4) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_config_request_2 = handle_config_request((void *)HIGH32(src[0]), src[2], LOW32(src[3]), HIGH32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_75 = *(uint32 *)buffer_4;
                value_102 = handle_config_request_2;
                text_19 = "FAILED, errno";
                if (!handle_config_request_2)
                    text_19 = "ok";
            } else {
                value_102 = -22;
                text_19 = "FAILED, errno";
                value_75 = 0;
            }
            log_printf("helper: config.json op %u: %u bytes, %s %d", value_19, value_75, text_19, amount_1);
            goto LABEL_98;
        }
        current_menu_mailbox_address_4 = menu_mailbox_address;
        is_in_menu_arena_2 = is_in_menu_arena(src[2], LOW32(src[3]));
        value_18 = -1;
        if (is_in_menu_arena_2 < 0)
            goto LABEL_106;
        value_76 = HIGH32(src[3]);
        filename = text_1;
        if (LOW32(src[3]) >= 0x4001 || HIGH32(src[3]) > LOW32(src[3]))
            goto LABEL_336;
        value_77 = src[2];
        if (__CFADD__(LOW32(src[3]), src[2]))
            goto LABEL_336;
        if (is_in_menu_arena_2) {
            write_file_atomically_3 = HIGH32(src[0]);
            value_78 = 1;
            *(uint32 *)buffer_4 = -22;
            value_102 = 0;
            if ((uint32)(HIGH32(src[0]) - 29) < 2)
                goto LABEL_348;
            goto LABEL_355;
        }
        if (src[2] < (uint64)(current_menu_mailbox_address_4 - 63488))
        LABEL_336:
            value_78 = 0;
        else
            value_78 = (uint64)LOW32(src[3]) + src[2] <= current_menu_mailbox_address_4 + 2048;
        write_file_atomically_3 = HIGH32(src[0]);
        *(uint32 *)buffer_4 = -22;
        value_102 = 0;
        if ((uint32)(HIGH32(src[0]) - 29) < 2) {
            if (!value_78) {
                text_21 = "read";
                if ((src[0] & 0x100000000LL) == 0)
                    text_21 = "write";
                value_80 = 0;
                value_81 = 0;
                text_34 = "FAILED, errno";
                save_handling_file_2 = -22;
                goto LABEL_366;
            }
            value_77 = src[2];
        LABEL_348:
            if ((uint32)read_menu_memory(value_77, &request_payload_buffer, src[3]))
                goto LABEL_106;
            save_handling_file_2 = save_handling_file((void *)HIGH32(src[0]), LOW32(src[3]), HIGH32(src[3]), &value_102);
            value_79 = BYTE4(src[0]);
            value_80 = value_102;
            *(uint32 *)buffer_4 = save_handling_file_2;
            if (!save_handling_file_2) {
                if (((value_102 != 0) & BYTE4(src[0])) == 0) {
                    text_21 = "read";
                    value_81 = 28;
                    if ((src[0] & 0x100000000LL) == 0)
                        text_21 = "write";
                    save_handling_file_2 = 0;
                    goto LABEL_366;
                }
                if ((uint32)write_menu_memory(src[2] + 32LL, &file_transfer_buffer, value_102))
                    goto LABEL_106;
                value_79 = BYTE4(src[0]);
                value_80 = value_102;
                save_handling_file_2 = *(uint32 *)buffer_4;
            }
            text_20 = text_34;
            text_21 = "read";
            if ((value_79 & 1) == 0)
                text_21 = "write";
            if (save_handling_file_2)
                text_20 = "FAILED, errno";
            text_34 = text_20;
            value_81 = 28;
        LABEL_366:
            log_printf("helper: handling %s \"%.*s\": %u bytes, %s %d", text_21, value_81, request_payload_body, value_80, text_34,
                       -save_handling_file_2);
            goto LABEL_370;
        }
    LABEL_355:
        if (write_file_atomically_3 - 31 <= 2) {
            if (value_78 && LOW32(src[3]) == 9856) {
                if ((uint32)read_menu_memory(src[2], &request_payload_buffer, 0x80u))
                    goto LABEL_106;
                handle_mods_request_2 = handle_mods_request((void *)HIGH32(src[0]), &value_102);
                *(uint32 *)buffer_4 = handle_mods_request_2;
                if (value_102) {
                    if ((uint32)write_menu_memory(src[2], &request_payload_buffer, value_102))
                        goto LABEL_106;
                    handle_mods_request_3 = *(uint32 *)buffer_4;
                } else {
                    handle_mods_request_3 = handle_mods_request_2;
                }
                if (!(handle_mods_request_3 | HIGH32(src[0]) ^ 0x1F))
                    goto LABEL_370;
                text_22 = text_34;
                text_23 = "switch";
                if (HIGH32(src[0]) == 31)
                    text_23 = "list";
                if (handle_mods_request_3)
                    text_22 = "FAILED, errno";
            } else {
                text_22 = "FAILED, errno";
                text_23 = "switch";
                handle_mods_request_3 = -22;
                if (write_file_atomically_3 == 31)
                    text_23 = "list";
            }
            text_34 = text_22;
            log_printf("helper: PC mods %s: %s %d", text_23, text_22, -handle_mods_request_3);
        LABEL_370:
            write_menu_memory_2 = write_menu_memory(current_menu_mailbox_address + 1132, &value_102, 4u);
        LABEL_421:
            if (write_menu_memory_2)
                goto LABEL_106;
            value_26 = current_menu_mailbox_address + 1136;
            language_file_3 = buffer_4;
            goto LABEL_104;
        }
        value_82 = 1;
        text_33 = "garage";
        if (write_file_atomically_3 - 3 >= 2) {
            if (write_file_atomically_3 - 35 >= 0x12) {
                text_25 = "/data/leonida/config/outfits.cfg";
                text_26 = "outfits";
                value_82 = (write_file_atomically_3 < 0x1D) & (0x18060006u >> write_file_atomically_3);
                if (write_file_atomically_3 - 27 < 2) {
                    text_25 = "/data/leonida/config/odometer.cfg";
                    text_26 = "odometer";
                }
                text_27 = "/data/leonida/config/favorites.cfg";
                text_28 = "favorites";
                if (write_file_atomically_3 - 17 >= 2) {
                    text_27 = (char *)text_25;
                    text_28 = text_26;
                }
                filename = text_27;
                text_33 = text_28;
            } else {
                amount_1 = 3.654825985799723e180;
                value_83 = (write_file_atomically_3 - 33) >> 1;
                copy_memory(buffer_3, "/data/leonida/config/garage_", sizeof(buffer_3));
                if (write_file_atomically_3 < 0x33) {
                    text_24 = &value_98;
                } else {
                    text_24 = &value_99;
                    value_98 = 49;
                }
                value_8 = value_83 == 9;
                value_84 = value_83 + 49;
                value_85 = 48;
                if (!value_8)
                    value_85 = value_84;
                *text_24 = value_85;
                strcpy(text_24 + 1, ".cfg");
            }
        } else {
            filename = "/data/leonida/config/garage.cfg";
        }
        if (((uint8)value_82 & value_78) != 1) {
        LABEL_414:
            text_29 = "read";
            text_30 = "op?";
            value_87 = *(uint32 *)buffer_4;
            value_88 = src[2];
            if ((write_file_atomically_3 & 1) == 0)
                text_29 = "write";
            value_8 = value_82 == 0;
            text_31 = "FAILED, errno";
            if (!value_8)
                text_30 = text_29;
            value_95 = value_102;
            value_97 = src[3];
            if (!*(uint32 *)buffer_4)
                text_31 = "ok";
            text_32 = strrchr(filename, 47);
            log_printf("helper: %s %s 0x%lx cap %u len %u: %s %d (%s)", text_33, text_30, value_88, value_97, value_95, text_31, -value_87,
                       text_32 + 1);
            write_menu_memory_2 = write_menu_memory(current_menu_mailbox_address + 1132, &value_102, 4u);
            value_18 = -1;
            goto LABEL_421;
        }
        if ((write_file_atomically_3 & 1) != 0) {
            pointer_6 = fopen(filename, "rb");
            if (pointer_6) {
                pointer_7 = pointer_6;
                value_102 = fread(&request_payload_buffer, 1u, LOW32(src[3]), pointer_6);
                if (__isthreaded)
                    value_86 = ferror(pointer_7);
                else
                    value_86 = (pointer_7[4] >> 6) & 1;
                *(uint32 *)buffer_4 = 5 * (value_86 == 0) - 5;
                fclose(pointer_7);
                write_file_atomically_3 = *(uint32 *)buffer_4;
                if (*(uint32 *)buffer_4 == 0 && value_102 != 0) {
                    if ((uint32)write_menu_memory(src[2], &request_payload_buffer, value_102))
                        goto LABEL_106;
                    write_file_atomically_3 = *(uint32 *)buffer_4;
                }
                goto LABEL_411;
            }
            write_file_atomically_3 = -*__error();
        } else {
            if ((uint32)read_menu_memory(src[2], &request_payload_buffer, value_76))
                goto LABEL_106;
            value_102 = HIGH32(src[3]);
            write_file_atomically_3 = ((int64 (*)())write_file_atomically)(filename, &request_payload_buffer);
        }
        *(uint32 *)buffer_4 = write_file_atomically_3;
    LABEL_411:
        value_8 = write_file_atomically_3 == 0;
        LOW8(write_file_atomically_3) = BYTE4(src[0]);
        if (value_8 && (uint32)(HIGH32(src[0]) - 1) < 2) {
            handle_outfits_file_request_2 = handle_outfits_file_request(value_102, HIGH32(src[0]) == 2);
            LOW8(write_file_atomically_3) = BYTE4(src[0]);
            if (handle_outfits_file_request_2) {
                log_printf("helper: outfits.json export FAILED, errno %d (outfits.cfg op %u succeeded)", -handle_outfits_file_request_2,
                           HIGH32(src[0]));
                LOW8(write_file_atomically_3) = BYTE4(src[0]);
            }
        }
        goto LABEL_414;
    }
LABEL_107:
    serve_emote_requests_2 = serve_emote_requests(amount_1);
    serve_data_file_pages_2 = serve_data_file_pages();
    *(uint32 *)buffer_3 = 0;
    LOW32(text_34) = vipatch_applied_mask;
    if (is_direct_memory_access_enabled)
        game_memory_direct_4 = copy_game_memory_direct(0x9200000840uLL, buffer_3, 4u, 0);
    else
        game_memory_direct_4 = read_game_memory((void *)pid, 0x840u, buffer_3, 4);
    value_27 = -1;
    if (game_memory_direct_4)
        goto LABEL_127;
    value_28 = *(uint32 *)buffer_3;
    value_27 = 0;
    value_29 = *(uint32 *)buffer_3 & 0x5FFFFFF | 0x2000000;
    *(uint32 *)buffer_3 &= 0x3FFFFFu;
    value_101 = value_29;
    if (is_menu_service_allowed != 1)
        goto LABEL_127;
    value_30 = 0;
    *(uint32 *)buffer_4 = 0;
    if (value_28 >= 0 && value_29 != vipatch_config_mask) {
        value_31 = is_direct_memory_access_enabled ? copy_game_memory_direct(0x920000083CuLL, buffer_4, 4u, 0)
                                                   : read_game_memory((void *)pid, 0x83Cu, buffer_4, 4);
        value_30 = 0;
        if (!value_31 && *(uint32 *)buffer_4 == 1) {
            if (value_101 == helper_requests_int_401a0e0 && code_toggle_address) {
                clock_gettime(4, src);
                if (1000LL * src[0] + src[1] / 0xF4240uLL - code_toggle_address >= 0x5DC) {
                    code_toggle_address = 0;
                    save_vipatch_config(value_101);
                    value_27 = -1;
                    if ((uint32)write_menu_memory(0x920000084CLL, &value_101, 4u))
                        goto LABEL_127;
                }
                goto LABEL_126;
            }
            helper_requests_int_401a0e0 = value_101;
            clock_gettime(4, src);
            value_30 = (1000LL * src[0] + src[1] / 0xF4240uLL) | 1;
        }
    }
    code_toggle_address = value_30;
LABEL_126:
    value_27 = 0;
    if (is_game_code_locked)
        goto LABEL_127;
    requested_patch_mask &= *(uint32 *)buffer_3 & 0xFFC039FF;
    current_vipatch_applied_mask = vipatch_applied_mask;
    *(uint32 *)buffer_3 = *(uint32 *)buffer_3 & 0xFFC039FF ^ requested_patch_mask;
    if (*(uint32 *)buffer_3 == vipatch_applied_mask || ps5debug_reconnect_tries > 2)
        goto LABEL_127;
    value_53 = fd;
    if (fd < 0) {
        if (connect_ps5debug()) {
            value_27 = 0;
            log_printf("code toggle: ps5debug reconnect failed (try %d of 3)", ++ps5debug_reconnect_tries);
            close(fd);
            fd = -1;
            goto LABEL_127;
        }
        current_vipatch_applied_mask = vipatch_applied_mask;
        text_11 = "reconnected";
        value_97 = value_53;
        LOW32(text_33) = value_14;
    } else {
        value_97 = fd;
        LOW32(text_33) = value_14;
        text_11 = "helper connection";
    }
    pointer_3 = &helper_requests_pointer_a349a0;
    value_54 = 0;
    LOW32(filename) = serve_data_file_pages_2;
    do {
        value_55 = current_vipatch_applied_mask ^ *(uint32 *)buffer_3;
        if (_bittest(&value_55, value_54)) {
            value_56 = 1 << value_54;
            if (((1 << value_54) & *(uint32 *)buffer_3) == 0) {
                text_12 = "left as another tool set it";
                if ((value_56 & vipatch_failed_mask) == 0) {
                    apply_vipatch_2 = apply_vipatch(value_54, 0);
                    if (apply_vipatch_2 > 1) {
                        ++ps5debug_reconnect_tries;
                        text_12 = "write FAILED";
                        if (apply_vipatch_2 == 2)
                            text_12 = "other bytes there, not touched";
                        goto LABEL_202;
                    }
                    text_12 = "write FAILED";
                    if (apply_vipatch_2 == 1)
                        text_12 = "left as another tool set it";
                    value_8 = apply_vipatch_2 == 0;
                    current_vipatch_applied_mask = vipatch_applied_mask;
                    if (value_8)
                        text_12 = "written";
                }
                vipatch_applied_mask = value_56 ^ current_vipatch_applied_mask;
            LABEL_202:
                log_printf("code toggle %s %s at 0x%lx via ps5debug (%s): %s", (char *)*(pointer_3 - 2), "off",
                           **pointer_3 + game_image_base, text_11, text_12);
                current_vipatch_applied_mask = vipatch_applied_mask;
            }
        }
        ++value_54;
        pointer_3 += 6;
    } while (value_54 != 22);
    pointer_4 = &helper_requests_pointer_a349a0;
    for (i = 0; i != 22; ++i) {
        value_57 = current_vipatch_applied_mask ^ *(uint32 *)buffer_3;
        if (_bittest(&value_57, i)) {
            value_58 = 1 << i;
            if (((1 << i) & *(uint32 *)buffer_3) != 0) {
                apply_vipatch_3 = apply_vipatch(i, 1);
                if (apply_vipatch_3) {
                    if (apply_vipatch_3 == 1) {
                        vipatch_failed_mask |= value_58;
                        vipatch_applied_mask ^= value_58;
                        text_13 = "already there (another tool)";
                    } else if (apply_vipatch_3 == 2) {
                        requested_patch_mask |= value_58;
                        text_13 = "other bytes there, not touched";
                    } else {
                        ++ps5debug_reconnect_tries;
                        text_13 = "write FAILED";
                    }
                } else {
                    vipatch_applied_mask ^= value_58;
                    text_13 = "written";
                }
                log_printf("code toggle %s %s at 0x%lx via ps5debug (%s): %s", (char *)*(pointer_4 - 2), "on",
                           **pointer_4 + game_image_base, text_11, text_13);
                current_vipatch_applied_mask = vipatch_applied_mask;
            }
        }
        pointer_4 += 6;
    }
    serve_data_file_pages_2 = (int)filename;
    value_14 = (int)text_33;
    if ((((uint16)current_vipatch_applied_mask ^ (uint16)text_34) & 0x600) == 0)
        goto LABEL_251;
    value_59 = 2;
    if ((current_vipatch_applied_mask & 0x400) == 0)
        value_59 = int_36ca1c0;
    value_60 = 1;
    if ((current_vipatch_applied_mask & 0x200) == 0)
        value_60 = value_59;
    LOW32(src[0]) = value_60;
    value_61 = is_direct_memory_access_enabled ? copy_game_memory_direct(0x9200000848uLL, src, 4u, 1)
                                               : write_game_memory((void *)pid, 0x848u, src, 4);
    value_27 = -1;
    if (!value_61) {
    LABEL_251:
        if (value_97 < 0) {
            close(fd);
            current_ps5debug_reconnect_tries = ps5debug_reconnect_tries;
            fd = -1;
            is_ps5debug_broken = 0;
        } else {
            current_ps5debug_reconnect_tries = ps5debug_reconnect_tries;
            if (is_ps5debug_broken == 1) {
                value_27 = 0;
                ++ps5debug_reconnect_tries;
                goto LABEL_127;
            }
        }
        if (current_ps5debug_reconnect_tries >= 3)
            log_line("code toggle: giving up for this session");
        value_27 = -((uint32)write_menu_memory(0x9200000844LL, &vipatch_applied_mask, 4u) != 0);
    }
LABEL_127:
    LOW32(src[0]) = 0;
    if (is_direct_memory_access_enabled)
        game_memory_direct_5 = copy_game_memory_direct(0x9200003FD8uLL, src, 4u, 0);
    else
        game_memory_direct_5 = read_game_memory((void *)pid, 0x3FD8u, src, 4);
    value_32 = value_14 | serve_emote_requests_2;
    value_33 = -1;
    if (game_memory_direct_5)
        goto LABEL_131;
    value_37 = LOW32(src[0]) == 1;
    value_33 = 0;
    LOW32(src[0]) = value_37;
    if (is_menu_service_allowed != 1 || (is_game_code_locked & 1) != 0 || code_toggle_value == value_37 || code_toggle_tries > 2)
        goto LABEL_131;
    LOW32(text_34) = fd;
    if (fd >= 0)
        goto LABEL_140;
    if (connect_ps5debug()) {
        ++code_toggle_tries;
        close(fd);
        fd = -1;
        goto LABEL_131;
    }
    value_37 = src[0];
LABEL_140:
    value_38 = value_37 == 0;
    value_39 = value_37 != 0;
    value_40 = 96 * (uint32)(value_37 == 0);
    patch_game_code_2 = patch_game_code(*(uint64 *)((char *)&helper_requests_data_a35f80 + value_40) + game_image_base,
                                        *(uint64 *)((char *)&helper_requests_data_a35f80 + 8 * value_38 + value_40 + 16),
                                        *(uint64 *)((char *)&helper_requests_data_a35f80 + 8 * value_39 + value_40 + 16),
                                        *(uint32 *)((char *)&helper_requests_data_a35f80 + value_40 + 8));
    value_41 = src[0];
    value_42 = 0;
    if (patch_game_code_2 < 0) {
        value_62 = 0;
        value_63 = 0;
        goto LABEL_303;
    }
    if (LOW32(src[0]) == 0 || patch_game_code_2 != 2) {
        LOW32(filename) = patch_game_code_2;
        text_14 = (char *)&helper_requests_data_a35f80 + 32 * (uint32)(LOW32(src[0]) == 0);
        patch_game_code_3 = patch_game_code(*((uint64 *)text_14 + 4) + game_image_base, *(uint64 *)&text_14[8 * (LOW32(src[0]) == 0) + 48],
                                            *(uint64 *)&text_14[8 * (LOW32(src[0]) != 0) + 48], *((uint32 *)text_14 + 10));
        value_41 = src[0];
        if (patch_game_code_3 < 0) {
            value_63 = 1;
            value_62 = 1;
        } else {
            if (LOW32(src[0]) != 0 && patch_game_code_3 == 2) {
                value_62 = 1;
                value_63 = 1;
            LABEL_243:
                value_43 = 2;
                goto LABEL_306;
            }
            text_15 = (char *)&helper_requests_data_a35f80 + (uint32)(32 * (((LOW32(src[0]) | 0x200000000uLL) - 1) >> 32));
            patch_game_code_4 = patch_game_code(*(uint64 *)text_15 + game_image_base, *(uint64 *)&text_15[8 * (LOW32(src[0]) == 0) + 16],
                                                *(uint64 *)&text_15[8 * (LOW32(src[0]) != 0) + 16], *((uint32 *)text_15 + 2));
            value_41 = src[0];
            if (patch_game_code_4 < 0) {
                patch_game_code_2 = (int)filename;
                value_62 = 2;
                value_42 = 0;
                value_63 = 2;
                goto LABEL_303;
            }
            value_62 = 2;
            value_43 = 2;
            if (LOW32(src[0]) != 0 && patch_game_code_4 == 2) {
                value_63 = 2;
                goto LABEL_306;
            }
            text_18 = (char *)&helper_requests_data_a35f80 + 96 * (uint32)(LOW32(src[0]) != 0);
            patch_game_code_5 = patch_game_code(*(uint64 *)text_18 + game_image_base, *(uint64 *)&text_18[8 * (LOW32(src[0]) == 0) + 16],
                                                *(uint64 *)&text_18[8 * (LOW32(src[0]) != 0) + 16], *((uint32 *)text_18 + 2));
            value_41 = src[0];
            if (patch_game_code_5 >= 0) {
                if (LOW32(src[0]) == 0 || patch_game_code_5 != 2) {
                    text_16 = "on";
                    code_toggle_value = src[0];
                    text_17 = "done";
                    value_43 = patch_game_code_5;
                    if (!LOW32(src[0]))
                        text_16 = "off";
                    value_42 = 4;
                    goto LABEL_311;
                }
                value_62 = 3;
                value_63 = 3;
                goto LABEL_243;
            }
            value_63 = 3;
            value_62 = 3;
        }
        patch_game_code_2 = (int)filename;
        value_42 = 0;
    LABEL_303:
        value_43 = -1;
        value_44 = value_41 == 0;
        if (value_44) {
            value_42 = value_63;
            goto LABEL_309;
        }
        if (patch_game_code_2 < 0)
            goto LABEL_309;
    LABEL_306:
        LOW32(filename) = serve_data_file_pages_2;
        value_73 = value_62 + 1;
        LOW32(text_33) = value_43;
        pointer_5 = (uint64 *)((char *)&helper_requests_data_a35f80 + (uint32)(32 * value_62) - 8);
        do {
            patch_game_code(*(pointer_5 - 3) + game_image_base, *pointer_5, *(pointer_5 - 1), *((uint32 *)pointer_5 - 4));
            --value_73;
            pointer_5 -= 4;
        } while (value_73 > 1);
        serve_data_file_pages_2 = (int)filename;
        value_43 = (int)text_33;
        value_42 = value_63;
        value_44 = LOW32(src[0]) == 0;
        goto LABEL_309;
    }
    value_43 = 2;
    value_42 = 0;
    value_44 = 0;
LABEL_309:
    ++code_toggle_tries;
    value_8 = !value_44;
    text_16 = "on";
    text_17 = "FAILED, nothing changed";
    if (!value_8) {
        text_16 = "off";
        text_17 = "FAILED, tried again";
    }
LABEL_311:
    log_printf("No altitude & map limit %s: %s (piece %d of %d, %d)", text_16, text_17, value_42, 4, value_43);
    if ((int)text_34 < 0) {
        close(fd);
        fd = -1;
        is_ps5debug_broken = 0;
    }
    if (is_direct_memory_access_enabled)
        game_memory_direct_10 = copy_game_memory_direct(0x9200003FDCuLL, &code_toggle_value, 4u, 1);
    else
        game_memory_direct_10 = write_game_memory((void *)pid, 0x3FDCu, &code_toggle_value, 4);
    value_33 = -(game_memory_direct_10 != 0);
LABEL_131:
    text_8 = (char *)src;
    LOW32(text_34) = value_33;
    value_34 = serve_data_file_pages_2 | value_32;
    clock_gettime(4, src);
    value_35 = 0;
    value_36 = 0x431BDE82D7B634DBLL;
    if (src[1] / 0xF4240uLL >= helper_requests_long_401a100) {
        helper_requests_long_401a100 = src[1] / 0xF4240uLL + 500;
        if (!helper_requests_byte_401a128) {
            pthread_mutex_lock(&mutex);
            dlopen_2 = dlopen("libkernel_sys.sprx", 1);
            pthread_mutex_unlock(&mutex);
            helper_requests_byte_401a128 = 1;
            if (dlopen_2) {
                loader_symbol_a = (int64 (*)(uint64, uint64, uint64, double))dlsym(dlopen_2, "sceKernelGetCpuTemperature");
                loader_symbol_b = (int64 (*)(uint64, uint64, uint64, double))dlsym(dlopen_2, "sceKernelGetSocSensorTemperature");
                dlsym_2 = dlsym(dlopen_2, "sceKernelGetCurrentFanDuty");
                loader_module_handle = (int64 (*)(uint64, uint64, uint64, double))dlsym_2;
            } else {
                dlsym_2 = loader_module_handle;
            }
            text_9 = "ok";
            text_8 = "ok";
            text_10 = "ok";
            if (!loader_symbol_a)
                text_8 = "MISSING";
            if (!loader_symbol_b)
                text_10 = "MISSING";
            if (!dlsym_2)
                text_9 = "MISSING";
            log_printf("helper: sensor functions: cpu %s, soc %s, fan %s", text_8, text_10, text_9);
        }
        request_reply_header = 827216712;
        ++helper_requests_int_401a10c;
        value_45 = -2;
        value_46 = -2;
        *(uint32 *)buffer_3 = -1000;
        value_101 = -1000;
        buffer_4[0] = -1;
        memset(src, 0, 32);
        if (loader_symbol_a)
            value_46 = loader_symbol_a(buffer_3, text_8, value_36, 0.0);
        request_reply_field_a = value_46;
        if (loader_symbol_b)
            value_45 = loader_symbol_b(0, &value_101, value_36, 0.0);
        request_reply_field_b = value_45;
        if (loader_module_handle)
            value_47 = loader_module_handle(buffer_4, src, value_36, 0.0);
        else
            value_47 = -2;
        helper_requests_int_401a124 = value_47;
        current_request_reply_field_a = request_reply_field_a;
        if (!request_reply_field_a) {
            current_request_reply_field_a = 0;
            if ((uint32)(*(uint32 *)buffer_3 - 131) <= 0xFFFFFF7D) {
                current_request_reply_field_a = -1;
                request_reply_field_a = -1;
            }
        }
        current_request_reply_field_b = request_reply_field_b;
        if (!request_reply_field_b) {
            current_request_reply_field_b = 0;
            if ((uint32)(value_101 - 131) <= 0xFFFFFF7D) {
                current_request_reply_field_b = -1;
                request_reply_field_b = -1;
            }
        }
        if (value_47 == 0 && buffer_4[0] >= 0x401u) {
            value_47 = -1;
            helper_requests_int_401a124 = -1;
        }
        helper_requests_int_401a110 = *(uint32 *)buffer_3;
        helper_requests_int_401a114 = value_101;
        helper_requests_int_401a118 = buffer_4[0];
        if (current_request_reply_field_a != helper_requests_int_3565fc0 || current_request_reply_field_b != helper_requests_int_3565fc4 ||
            value_47 != helper_requests_int_3565fc8) {
            helper_requests_int_3565fc8 = value_47;
            helper_requests_int_3565fc0 = current_request_reply_field_a;
            helper_requests_int_3565fc4 = current_request_reply_field_b;
            log_printf("helper: sensors cpu %d C (0x%x), soc0 %d C (0x%x), fan duty %u/1024 (0x%x)", *(uint32 *)buffer_3,
                       current_request_reply_field_a, value_101, current_request_reply_field_b, buffer_4[0], value_47);
        }
        if (is_direct_memory_access_enabled)
            game_memory_direct_6 = copy_game_memory_direct(menu_mailbox_address + 1824, &request_reply_header, 0x20u, 1);
        else
            game_memory_direct_6 = write_game_memory((void *)pid, (int)menu_mailbox_address + 1824, &request_reply_header, 32);
        value_35 = -(game_memory_direct_6 != 0);
    }
    value_48 = value_27 | value_34;
    current_menu_mailbox_address_2 = menu_mailbox_address;
    if (!helper_requests_byte_401a148) {
        helper_requests_byte_401a148 = 1;
        pointer_1 = fopen("/data/leonida/web_probe.txt", "r");
        if (pointer_1) {
            pointer_2 = pointer_1;
            memset(&th, 0, 0x428u);
            current_web_request_url = &web_request_url;
            web_request_limits = 0x100100000LL;
            *((uint8 *)&th + fread(&web_request_url, 1u, 0x3FFu, pointer_2) + 40) = 0;
            while (1) {
                if (*current_web_request_url == 13) {
                    *current_web_request_url = 10;
                } else if (!*current_web_request_url) {
                    fclose(pointer_2);
                    log_printf("web: probe of the URLs in /data/leonida/web_probe.txt (one a line)");
                    pthread_attr_init(src);
                    pthread_attr_setstacksize(src, 0x100000u);
                    is_web_fetch_done = 0;
                    is_web_fetch_started = 1;
                    is_web_fetch_cancelled = 0;
                    value_49 = pthread_create(&th, src, (void *(*)(void *))web_fetch_thread, 0);
                    pthread_attr_destroy(src);
                    if (value_49) {
                        is_web_fetch_started = 0;
                        log_line("web: probe thread not started");
                    }
                    break;
                }
                ++current_web_request_url;
            }
        }
    }
    value_50 = (uint32)text_34 | value_48;
    value_51 = current_menu_mailbox_address_2 + 1856;
    if (is_direct_memory_access_enabled)
        game_memory_direct_7 = copy_game_memory_direct(current_menu_mailbox_address_2 + 1856, buffer_3, 0x28u, 0);
    else
        game_memory_direct_7 = read_game_memory((void *)pid, (int)current_menu_mailbox_address_2 + 1856, buffer_3, 40);
    game_memory_direct_8 = game_memory_direct_7;
    value_52 = value_35 | value_50;
    publish_web_result_2 = 0;
    if (game_memory_direct_8 || *(uint32 *)buffer_3 != 826431304)
        return publish_web_result_2 | value_52 | (uint32)service_web_browser(menu_mailbox_address - 63488);
    if (!is_web_fetch_started || !is_web_fetch_done)
        goto LABEL_425;
    pthread_join(th, 0);
    is_web_fetch_started = 0;
    LOW32(src[0]) = 0;
    current_web_fetch_result = web_fetch_result;
    if (HIGH32(web_request_limits)) {
        log_line("web: probe done");
        goto LABEL_262;
    }
    if (*(uint32 *)&buffer_3[8] != web_request_id || (buffer_3[8] & 1) != 0 || web_fetch_result == -100)
        goto LABEL_262;
    current_menu_mailbox_address_3 = current_menu_mailbox_address_2;
    current_web_page_size = 0;
    text_34 = "error";
    if (!web_fetch_result) {
        current_web_fetch_result = -10;
        if (*(uint64 *)&buffer_3[16] >= 0x10000u && *(uint32 *)&buffer_3[24] >= (uint32)web_page_size &&
            !(uint32)read_menu_memory(*(int64 *)&buffer_3[16], src, 4u) && LOW32(src[0]) == 1364346199) {
            if (!(uint32)write_game_memory_paged(*(int64 *)&buffer_3[16], web_page_buffer, web_page_size)) {
                current_web_page_size = web_page_size;
                current_web_fetch_result = 0;
                text_34 = "ok";
                goto LABEL_216;
            }
        LABEL_217:
            publish_web_result_2 = -1;
            return publish_web_result_2 | value_52 | (uint32)service_web_browser(menu_mailbox_address - 63488);
        }
    }
LABEL_216:
    if ((uint32)publish_web_result(value_51, *(int *)&buffer_3[8], current_web_fetch_result, current_web_page_size))
        goto LABEL_217;
    log_printf("web: request %u answered: %s %d (system 0x%x), %u bytes", *(uint32 *)&buffer_3[8], text_34, current_web_fetch_result,
               web_fetch_system_error, current_web_page_size);
    current_menu_mailbox_address_2 = current_menu_mailbox_address_3;
LABEL_262:
    helper_request_descriptor = -1;
    value_64 = is_direct_memory_access_enabled ? copy_game_memory_direct(value_51, buffer_3, 0x28u, 0)
                                               : read_game_memory((void *)pid, value_51, buffer_3, 40);
    value_65 = value_64;
    publish_web_result_2 = -1;
    if (!value_65) {
    LABEL_425:
        if (is_web_fetch_started ||
            (value_66 = *(uint32 *)&buffer_3[8], (*(uint32 *)&buffer_3[8] == *(uint32 *)&buffer_3[12]) | buffer_3[8] & 1)) {
            if (is_web_fetch_started) {
                if (!HIGH32(web_request_limits) && *(uint32 *)&buffer_3[8] != web_request_id && !is_web_fetch_cancelled) {
                    is_web_fetch_cancelled = 1;
                    if (web_fetch_connection_id >= 0 && *(uint64 *)&ymmword_401A638.m256_f32[4] != 0)
                        (*(void (**)(void))&ymmword_401A638.m256_f32[4])();
                }
            }
            goto LABEL_276;
        }
        value_101 = 0;
        if (is_direct_memory_access_enabled)
            game_memory_direct_9 = copy_game_memory_direct(value_51, buffer_3, 0x28u, 0);
        else
            game_memory_direct_9 = read_game_memory((void *)pid, value_51, buffer_3, 40);
        if (!game_memory_direct_9 && *(uint32 *)&buffer_3[8] == value_66) {
            value_70 = 0;
            value_71 = *(uint64 *)&buffer_3[16];
            if (*(uint32 *)&buffer_3[4] != 1 || *(uint64 *)&buffer_3[16] < 0x10000u || *(uint32 *)&buffer_3[24] < 0x10000u ||
                (menu_memory_3 = read_menu_memory(*(int64 *)&buffer_3[16], &value_101, 4u), value_70 = value_101,
                 value_71 = *(uint64 *)&buffer_3[16], menu_memory_3 | value_101 ^ 0x51524557)) {
            LABEL_294:
                log_printf("web: request %u refused (op %u, block 0x%lx, cap %u, magic 0x%x)", value_66, *(uint32 *)&buffer_3[4], value_71,
                           *(uint32 *)&buffer_3[24], value_70);
                value_72 = -1;
            } else {
                if ((uint32)read_menu_memory(*(int64 *)&buffer_3[16], src, 0x408u)) {
                    value_71 = *(uint64 *)&buffer_3[16];
                    value_70 = value_101;
                    goto LABEL_294;
                }
                HIGH8(src[128]) = 0;
                memcpy(&web_request_url, &src[1], 0x400u);
                web_request_id = value_66;
                web_request_type = HIGH32(src[0]);
                web_request_limits = *(uint32 *)&buffer_3[24];
                thread = start_web_fetch_thread();
                value_72 = -10;
                if (!thread) {
                LABEL_276:
                    current_http_last_status = 0;
                    if (is_web_fetch_started && !HIGH32(web_request_limits))
                        current_http_last_status = http_last_status;
                    LOW32(src[0]) = current_http_last_status;
                    if (current_http_last_status != helper_request_descriptor) {
                        value_67 = current_menu_mailbox_address_2 + 1892;
                        helper_request_descriptor = current_http_last_status;
                        value_68 = is_direct_memory_access_enabled ? copy_game_memory_direct(value_67, src, 4u, 1)
                                                                   : write_game_memory((void *)pid, value_67, src, 4);
                        value_69 = value_68;
                        publish_web_result_2 = -1;
                        if (value_69)
                            return publish_web_result_2 | value_52 | (uint32)service_web_browser(menu_mailbox_address - 63488);
                    }
                    goto LABEL_296;
                }
            }
            publish_web_result_2 = publish_web_result(value_51, value_66, value_72, 0);
            return publish_web_result_2 | value_52 | (uint32)service_web_browser(menu_mailbox_address - 63488);
        }
    LABEL_296:
        publish_web_result_2 = 0;
    }
    return publish_web_result_2 | value_52 | (uint32)service_web_browser(menu_mailbox_address - 63488);
}

extern Vec256 ymmword_368A920;

// Probably: reads the menu's control page and reacts to a flagged condition.
// LEOSTRIP: removed (anti-tamper: hashed the menu in game memory, E-31 C2).
int64 handle_menu_control_page(void) {
    return 0;
}

// Probably: polls a 64 byte mailbox at a short interval and answers it.
void service_fast_mailbox(uint64 arg_1) {
    uint64 current_plugin_output_header, value_6, value_8;
    int64 value_1, current_menu_mailbox_address, value_2, value_3, value_7, value_9, value_13;
    int value_4, value_5, publish_snapshot_to_plugins_2, publish_snapshot_to_plugins_3, value_10, value_11, value_12, value_14;
    uint8 buffer_1[680];
    uint32 buffer_2[13];

    if (arg_1 >= fast_mailbox_last_time) {
        current_plugin_output_header = plugin_output_header;
        value_1 = 40;
        current_menu_mailbox_address = menu_mailbox_address;
        value_2 = menu_mailbox_address + 1984;
        if (!plugin_output_pending)
            value_1 = 200;
        value_3 = 4;
        if (arg_1 >= (uint64)plugin_output_header)
            value_3 = value_1;
        fast_mailbox_last_time = arg_1 + value_3;
        if (is_direct_memory_access_enabled) {
            if ((uint32)copy_game_memory_direct(menu_mailbox_address + 1984, &value_10, 0x40u, 0))
                return;
        } else if ((uint32)read_game_memory((void *)pid, (int)menu_mailbox_address + 1984, &value_10, 64)) {
            return;
        }
        if (value_10 == 1161909580) {
            if (is_direct_memory_access_enabled) {
                if ((uint32)copy_game_memory_direct(menu_mailbox_address + 12, buffer_2, 4u, 0))
                    return;
            } else if ((uint32)read_game_memory((void *)pid, (int)menu_mailbox_address + 12, buffer_2, 4)) {
                return;
            }
            value_4 = buffer_2[0];
            if (has_fast_mailbox) {
                if (buffer_2[0] != helper_requests_int_369a9e0) {
                    stop_plugin_thread();
                    value_4 = buffer_2[0];
                    plugin_output_pending = 0;
                    plugin_output_header = 0u;
                    if (value_11 != value_12 && value_14 != buffer_2[0]) {
                        if ((uint32)write_menu_memory(current_menu_mailbox_address + 1992, &value_11, 4u))
                            return;
                        value_12 = value_11;
                        value_4 = buffer_2[0];
                    }
                }
            }
            value_5 = value_11;
            has_fast_mailbox = 1;
            helper_requests_int_369a9e0 = value_4;
            if (value_11 != value_12) {
                value_6 = arg_1 + 16;
                if (arg_1 < current_plugin_output_header)
                    value_6 = arg_1 + 2;
                fast_mailbox_last_time = value_6;
                if (!DWORD2(plugin_output_header)) {
                    if ((uint32)read_menu_memory(value_2, &value_10, 0x40u) || value_11 != value_5 || value_11 == value_12 ||
                        (uint32)is_in_menu_arena(value_13, 41012) != 1 || (uint32)read_menu_memory(value_13, buffer_1, 0x2A8u)) {
                        return;
                    }
                    helper_requests_int_369a9e4 = value_5;
                    helper_requests_long_369a9e8 = value_13;
                    DWORD2(plugin_output_header) = 1;
                    publish_snapshot_to_plugins_2 = publish_snapshot_to_plugins(&value_10, buffer_1, log_line);
                    if (publish_snapshot_to_plugins_2) {
                        publish_snapshot_to_plugins_3 = publish_snapshot_to_plugins_2;
                        memset(&plugin_output_buffer, 0, 0xA034u);
                        helper_requests_int_369acf4 = publish_snapshot_to_plugins_3;
                        HIGH32(plugin_output_header) = 1;
                    }
                }
                if (HIGH32(plugin_output_header) || (HIGH32(plugin_output_header) = take_plugin_output(&plugin_output_buffer)) != 0) {
                    if (value_11 == helper_requests_int_369a9e4 && value_13 == helper_requests_long_369a9e8) {
                        if ((uint32)is_in_menu_arena(value_13, 41012) == 1 &&
                            !(uint32)write_menu_memory(value_13, &plugin_output_buffer, 0xA034u) &&
                            !(uint32)write_menu_memory(current_menu_mailbox_address + 1992, &value_11, 4u)) {
                            *((uint64 *)&plugin_output_header + 1) = 0;
                            value_7 = 40;
                            if (!plugin_output_pending)
                                value_7 = 150;
                            value_8 = 0;
                            value_9 = 4;
                            if (plugin_output_pending != 0 && helper_requests_byte_369ab14 != 0)
                                value_8 = arg_1 + 250;
                            else
                                value_9 = value_7;
                            *(uint64 *)&plugin_output_header = value_8;
                            fast_mailbox_last_time = arg_1 + value_9;
                        }
                    } else {
                        *((uint64 *)&plugin_output_header + 1) = 0;
                    }
                }
            }
        }
    }
}

// Thread that finds the game and the menu's mailbox and carries out its commands.
void *game_mailbox_thread(double amount_1) {
    int64 value_1, value_2, value_3, value_4, value_6, value_7, value_9, value_11, value_14, value_15, value_20, value_21, value_23,
        value_25;
    int64 value_26, value_28, value_30, value_31, value_33, value_36, value_38, value_42, value_46, value_47, value_48, value_50, value_53,
        value_54;
    int64 value_55, value_56, value_57, value_58, value_62;
    uint64 value_5, value_13, value_49, value_51, value_52;
    int32 current_media_helper_game_pid, value_12, value_19, value_69;
    int value_8, value_10, value_16, value_17, value_18, current_cover_art_size, value_27, value_29, current_media_track_progress,
        current_cover_art_serial, value_37, value_43, value_44, value_45;
    int current_is_airplay_track_active, value_59, value_60, value_61, current_media_track_change_count, value_64, value_66, value_70,
        current_cover_art_serial_2;
    uint32 value_22, value_34, value_35, value_39, value_63, value_65;
    bool value_24, value_67, value_68;
    int64 value_32;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint32 value_40, value_41;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_4 = 0;
    value_6 = 0;
    value_9 = 0;
    value_21 = 0;
    value_25 = 0;
    value_28 = 0;
    value_31 = 0;
    value_33 = 0;
    value_36 = 0;
    value_38 = 0;
    if (is_media_helper_stopping) {
        atomic_exchange(&game_audio_ring_address, 0);
        atomic_exchange(&game_audio_data_address, 0);
        return 0;
    }
    value_1 = 0;
    value_2 = 0;
    value_64 = -1;
    value_52 = 0;
    value_49 = 0;
    value_51 = 0;
    value_54 = 0;
    current_cover_art_serial_2 = 0;
    value_53 = 0;
    current_media_track_change_count = -1;
    value_61 = 0;
    value_65 = 0;
    value_69 = 0;
    value_57 = 0;
    value_70 = -1;
    value_56 = 0;
    value_59 = -1;
    value_60 = -1;
    do {
        clock_gettime(4, &wide_1);
        value_50 = 0;
        value_48 = 0;
        value_5 = 1000 * wide_1 + *((uint64 *)&wide_1 + 1) / 0xF4240uLL;
        if (value_5 - value_51 >= 0x3E8) {
            current_media_helper_game_pid = media_helper_game_pid;
            value_51 = 1000 * wide_1 + *((uint64 *)&wide_1 + 1) / 0xF4240uLL;
            if (media_helper_game_pid != mailbox_last_sequence) {
                if (media_helper_game_pid <= 0)
                    write_airplay_log("game: not running");
                else
                    write_airplay_logf("game: eboot.bin pid %d", media_helper_game_pid);
                atomic_exchange(&game_audio_ring_address, 0);
                value_1 = 0;
                atomic_exchange(&game_audio_data_address, 0);
                atomic_exchange(&mailbox_last_sequence, current_media_helper_game_pid);
                value_51 = value_5;
            }
        }
        if (mailbox_last_sequence <= 0 || (uint32)((long (*)())game_memory_read_function)(0x9200000000LL, &value_48, 8, 0, value_4) ||
            value_48 != 0x324C4E454D534242LL || (uint32)((long (*)())game_memory_read_function)(0x9200000800LL, &value_50, 8, 0, value_6) ||
            !value_50 || (value_50 & 0xFFFFFF0000003FFFLL) != 0) {
            if (value_1) {
                write_airplay_log("mailbox: lost (menu not loaded or game memory not readable)");
                atomic_exchange(&game_audio_ring_address, 0);
                atomic_exchange(&game_audio_data_address, 0);
            }
            value_7 = 0;
        } else if (value_50 == value_1) {
            value_7 = value_1;
        } else {
            value_57 = 0;
            write_airplay_logf("mailbox: ext 0x%lx, AirBox 0x%lx", value_50, value_50 + 19968);
            value_7 = value_50;
            if (!(uint32)((long (*)())game_memory_read_function)(value_50 + 20044, &value_63, 4, 0, value_21))
                value_65 = value_63;
            atomic_exchange(&game_audio_data_address, 0);
            value_2 = 0;
            atomic_exchange(&game_audio_ring_address, value_7 + 19968);
            value_70 = -1;
            value_56 = 0;
            value_64 = -1;
            value_69 = 0;
            current_media_track_change_count = -1;
            value_54 = 0;
            value_52 = value_5;
        }
        value_8 = access("/data/leonida/airplay_rx.force", 0);
        value_10 = value_8 == 0;
        if (value_60 != value_10) {
            text = "off";
            if (!value_8)
                text = "on (/data/leonida/airplay_rx.force: the menu plays the stream untuned)";
            write_airplay_logf("force: %s", text, amount_1);
            value_60 = value_10;
        }
        value_55 = value_7;
        if (!value_7) {
            value_12 = 0;
        LABEL_39:
            if (!value_59)
                goto LABEL_4;
        LABEL_40:
            text_2 = "tuned";
            if (!value_12)
                text_2 = "not tuned";
            write_airplay_logf("menu: station %s", text_2, amount_1);
            value_59 = value_12;
            goto LABEL_4;
        }
        value_11 = value_7 + 20032;
        value_12 = 0;
        if ((uint32)((long (*)())game_memory_read_function)(value_11, buffer_1, 64, 0, value_9))
            goto LABEL_39;
        value_13 = value_52;
        value_66 = buffer_1[0];
        if (buffer_1[0] != current_cover_art_serial_2)
            value_13 = value_5;
        value_14 = value_47;
        if (value_47) {
            if ((value_47 & 7) != 0)
                value_14 = 0;
            if (HIGH32(value_47) >= 0x100)
                value_14 = 0;
        } else {
            value_14 = 0;
        }
        atomic_exchange(&music_control_address, value_14);
        value_52 = value_13;
        value_15 = value_42;
        value_16 = value_44;
        value_67 = buffer_1[1] != 0;
        value_68 = value_5 - value_13 < 0x3E8;
        if (value_44 != value_64 || value_42 != value_54 || value_41 != value_69) {
            value_69 = value_41;
            if (value_41 - 4096 <= 0xFF000 && (value_41 & (value_41 - 1)) == 0 && value_42 != 0) {
                value_17 = value_43;
                value_18 = value_45;
                text_3 = "on";
                if (!value_44)
                    text_3 = "off";
                if (value_42 + (uint64)value_41 < 0x10000000000LL) {
                    write_airplay_logf("ring: 0x%lx size %u %s, gen %u, readPos %u%s", value_42, value_69, text_3, value_45, value_43,
                                       &byte_a816a4);
                    value_19 = value_41;
                    value_20 = value_42;
                LABEL_60:
                    atomic_exchange(&game_audio_data_address, 0);
                    atomic_exchange(&game_audio_ring_size, value_19);
                    atomic_exchange(&game_audio_data_address, value_20);
                    value_64 = value_16;
                    value_54 = value_15;
                    goto LABEL_61;
                }
            } else {
                if (!value_42) {
                    value_19 = value_69;
                    goto LABEL_59;
                }
                value_17 = value_43;
                value_18 = value_45;
                text_3 = "on";
                if (!value_44)
                    text_3 = "off";
            }
            write_airplay_logf("ring: 0x%lx size %u %s, gen %u, readPos %u%s", value_42, value_69, text_3, value_18, value_17,
                               " -> REFUSED (not a power of two 4 KB..1 MB)");
            value_19 = value_41;
        LABEL_59:
            value_20 = 0;
            goto LABEL_60;
        }
    LABEL_61:
        value_22 = value_39;
        if (value_39 != value_65) {
            text_4 = "?";
            if (value_40 - 1 <= 4) {
                atomic_exchange(&pending_media_command, value_40);
                text_4 = (char *)data_a3a680[value_40];
            }
            text_5 = &byte_a816a4;
            if (!is_airplay_streaming)
                text_5 = ": not connected, last AirPlay sender";
            write_airplay_logf("command %u (%s) from the menu%s", value_40, text_4, text_5, amount_1);
            value_65 = value_22;
        }
        value_23 = 0;
        value_58 = value_46;
        value_24 = value_46 != 0 && (value_46 ^ value_2 | value_46 & 3) == 0 && (uint64)(value_46 + 0x10000) < 0x10000000000LL;
        if (value_24)
            value_23 = value_46;
        pthread_mutex_lock(&media_audio_lock);
        current_cover_art_size = cover_art_size;
        current_cover_art_serial_2 = cover_art_serial;
        current_is_airplay_track_active = is_airplay_track_active;
        if (is_airplay_track_active) {
            value_62 = value_5 - airplay_last_audio_at < 0x9C4;
            if (value_5 - airplay_last_audio_at >= 0x9C4)
                current_cover_art_size = 0;
            if (current_cover_art_size != mailbox_last_request) {
            LABEL_73:
                mailbox_last_request = current_cover_art_size;
                value_70 = -1;
            }
        } else {
            value_62 = 0;
            if (cover_art_size != mailbox_last_request)
                goto LABEL_73;
        }
        if (current_cover_art_serial_2 != value_70) {
            if (!current_cover_art_size) {
                pthread_mutex_unlock(&media_audio_lock);
                goto LABEL_90;
            }
        LABEL_79:
            memcpy(&helper_requests_data_53d2200, &data_53c01c0, 0x10000u);
            goto LABEL_80;
        }
        if (value_23 != value_56 && current_cover_art_size)
            goto LABEL_79;
    LABEL_80:
        pthread_mutex_unlock(&media_audio_lock);
        if (current_cover_art_serial_2 != value_70 || value_23 != value_56) {
            if (current_cover_art_size != 0 && value_24) {
                if (!(uint32)((long (*)())game_memory_read_function)(value_23, &helper_requests_data_53d2200, 0x10000, 1, value_25)) {
                    text_6 = "cover out";
                    value_26 = (uint32)(current_cover_art_serial_2 == 0) + current_cover_art_serial_2;
                LABEL_91:
                    value_57 = value_26;
                    write_airplay_logf("art: %s (gen %u, buffer 0x%lx)", text_6, value_26, value_23);
                    value_56 = value_23;
                    goto LABEL_92;
                }
            LABEL_88:
                value_26 = 0;
                text_6 = "cover waits (no menu buffer)";
                goto LABEL_91;
            }
            if (current_cover_art_size)
                goto LABEL_88;
        LABEL_90:
            value_26 = 0;
            text_6 = "none (icon)";
            goto LABEL_91;
        }
    LABEL_92:
        value_27 = value_43;
        value_70 = value_44;
        pthread_mutex_lock(&media_audio_lock);
        if (media_track_change_count != current_media_track_change_count) {
            value_29 = value_53;
            value_30 = value_55;
            value_63 = value_53 + 1;
            ((long (*)())game_memory_read_function)(value_55 + 19996, &value_63, 4, 1, value_28);
            ((long (*)())game_memory_read_function)(value_30 + 20096, media_track_title, 384, 1, value_31);
            value_53 = (uint32)(value_29 + 2);
            current_media_track_change_count = media_track_change_count;
        }
        amount_1 = 0.0;
        LOW32(value_32) = 1;
        wide_3 = 0u;
        wide_4 = 0u;
        wide_1 = 0u;
        wide_2 = 0u;
        if (!is_airplay_streaming)
            value_32 = has_music_skip_request != 0;
        HIGH32(wide_1) = value_32;
        LOW32(wide_2) = has_media_track_info;
        *(uint64 *)((char *)&wide_2 + 4) = media_track_progress;
        if (current_is_airplay_track_active)
            LOW32(wide_2) = value_62;
        if (has_media_track_info != 0 && media_progress_updated_at != 0) {
            current_media_track_progress = HIGH32(media_track_progress) + value_5 - media_progress_updated_at;
            if (HIGH32(media_track_progress) + value_5 - media_progress_updated_at > (uint32)media_track_progress)
                current_media_track_progress = media_track_progress;
            if (!(uint32)media_track_progress)
                current_media_track_progress = HIGH32(media_track_progress) + value_5 - media_progress_updated_at;
            DWORD2(wide_2) = current_media_track_progress;
        }
        value_62 = value_55 + 19968;
        pthread_mutex_unlock(&media_audio_lock);
        value_34 = 0;
        if (value_70) {
            value_35 = value_57;
            if (game_audio_write_position - value_27 <= (uint32)game_audio_ring_size)
                value_34 = (game_audio_write_position - value_27) / 0xC0u;
        } else {
            value_35 = value_57;
        }
        LOW32(wide_1) = 826429523;
        *(uint64 *)((char *)&wide_1 + 4) = JOIN64(value_65, ++value_61);
        HIGH32(wide_2) = value_53;
        DWORD1(wide_3) = value_34;
        HIGH32(wide_3) = int_53d21ec / 0x30u;
        LOW32(wide_4) = 2;
        *((uint64 *)&wide_4 + 1) = JOIN64(value_35, value_10);
        if ((uint32)((long (*)())game_memory_read_function)(value_62, &wide_1, 52, 1, value_33) ||
            (uint32)((long (*)())game_memory_read_function)(value_55 + 20024, (char *)&wide_4 + 8, 8, 1, value_36))
            write_airplay_log("mailbox: write failed");
        value_12 = value_68 && value_67;
        if (HIGH32(wide_1) && value_12 & 1 | (is_airplay_streaming != 0) && value_5 - value_49 >= 0x7530) {
            text_7 = "on";
            if (!value_70)
                text_7 = "off";
            write_airplay_logf("stats: in %u frames, ring %s, fill %u ms, dropped %u ms, tuned %d", (uint32)airplay_frames_received, text_7,
                               value_34, HIGH32(wide_3), value_68 & (uint8)value_67, 0.0);
            value_2 = value_58;
            current_cover_art_serial = current_cover_art_serial_2;
            value_37 = value_66;
            value_49 = value_5;
        } else {
            current_cover_art_serial = current_cover_art_serial_2;
            value_37 = value_66;
            value_2 = value_58;
        }
        value_70 = current_cover_art_serial;
        current_cover_art_serial_2 = value_37;
        if (value_12 != value_59)
            goto LABEL_40;
    LABEL_4:
        atomic_exchange(&int_53e2200, value_12);
        value_1 = value_55;
        if (!value_55)
            atomic_exchange(&music_control_address, 0);
        usleep(0x186A0u);
    } while (!is_media_helper_stopping);
    atomic_exchange(&game_audio_ring_address, 0);
    atomic_exchange(&game_audio_data_address, 0);
    if (value_1) {
        ((long (*)())game_memory_read_function)(value_1 + 19968, &helper_requests_data_3480250, 52, 1, value_3);
        ((long (*)())game_memory_read_function)(value_1 + 20024, &helper_requests_data_3480250, 8, 1, value_38);
        write_airplay_log("mailbox: cleared (magic 0)");
    }
    return 0;
}

// ============================================================================
//  Menu Requests
// ============================================================================

// Answers the menu's animation and emote file requests from its mailbox.
int64 serve_emote_requests(double amount_1) {
    int64 current_menu_mailbox_address, value_1, result, value_17, value_22, value_23, value_31, value_33, value_34;
    int game_memory, current_game_memory, value_2, value_3, value_4, is_in_menu_arena_2, write_menu_memory_2, value_13, value_14, value_16,
        value_24, value_25, value_26, value_27;
    int game_memory_direct, game_memory_direct_2, value_32, value_36, value_37, value_38, value_39, value_40;
    uint64 value_5, value_8, value_10, value_15, value_30, value_41;
    uint32 value_6, value_11, value_12, value_18, value_19, value_20, value_21, value_28, value_29, value_42, value_43, offset, offset_4;
    bool value_7, value_9, write_menu_memory_3;
    int64 value_35;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 buf[32];
    char *text_4;
    int buffer_1[11];

    current_menu_mailbox_address = menu_mailbox_address;
    value_1 = menu_mailbox_address + 1144;
    if (is_direct_memory_access_enabled)
        game_memory = copy_game_memory_direct(menu_mailbox_address + 1144, &value_37, 0x28u, 0);
    else
        game_memory = read_game_memory((void *)(uint32)pid, (int)menu_mailbox_address + 1144, &value_37, 40);
    current_game_memory = game_memory;
    result = 0;
    if (current_game_memory)
        return result;
    if (value_37 != 827212104)
        return result;
    value_2 = value_39;
    if ((value_39 == value_40) | value_39 & 1)
        return result;
    value_36 = value_39;
    value_3 = is_direct_memory_access_enabled ? copy_game_memory_direct(value_1, &value_37, 0x28u, 0)
                                              : read_game_memory((void *)(uint32)pid, value_1, &value_37, 40);
    value_4 = value_3;
    result = 0xFFFFFFFFLL;
    if (value_4)
        return result;
    result = 0;
    if (value_39 != value_2)
        return result;
    is_in_menu_arena_2 = is_in_menu_arena(value_41, value_42);
    result = 0xFFFFFFFFLL;
    if (is_in_menu_arena_2 < 0)
        return result;
    value_5 = value_42;
    value_6 = 0x4000;
    buffer_1[0] = -22;
    offset_4 = 0;
    if (value_38 == 3)
        value_6 = 0x40000;
    value_7 = value_6 >= value_42 && is_in_menu_arena_2 != 0;
    if (value_7 && value_38 == 3 && offset < 0x60000000) {
        value_8 = offset & 0xFFFFFFF;
        text_1 = (&pointer_a344a0)[3 * (offset >> 28) + 1];
        text_2 = (char *)((&pointer_a344a0)[3 * (offset >> 28) + 2] - text_1);
        value_9 = (uint64)text_2 <= value_8;
        value_10 = (uint64)&text_2[-value_8];
        if (value_9)
            goto LABEL_51;
        buffer_1[0] = 0;
        if (value_10 < value_42)
            value_5 = value_10;
        offset_4 = value_5;
        if (value_5) {
            write_menu_memory_2 = write_menu_memory(value_41, (int64)&text_1[value_8], value_5);
            result = 0xFFFFFFFFLL;
            if (write_menu_memory_2)
                return result;
        LABEL_42:
            value_24 = value_38;
            goto LABEL_43;
        }
        goto LABEL_52;
    }
    if (!value_7 || value_38 != 4 || value_43 >= 0x41) {
        if (value_38 != 5)
            goto LABEL_51;
        if (is_in_menu_arena_2) {
            if (value_42 >= 0x40001)
                goto LABEL_51;
        } else if (value_42 > 0x100000 || !is_in_menu_package_area(value_41, value_42)) {
            goto LABEL_51;
        }
        value_25 = open("/data/leonida/mods/vi_emotes/emotes.bin", 260, amount_1);
        if (value_25 < 0) {
            value_27 = -*__error();
            buffer_1[0] = value_27;
            goto LABEL_79;
        }
        value_26 = value_25;
        if (fstat(value_25, buf))
            goto LABEL_50;
        if (LOW_INT16(buf[1]) > -28673) {
            value_27 = -22;
            goto LABEL_78;
        }
        if (lseek(value_26, offset, 0) < 0) {
        LABEL_50:
            value_27 = -*__error();
            buffer_1[0] = value_27;
            goto LABEL_78;
        }
        value_28 = value_42;
        value_27 = 0;
        buffer_1[0] = 0;
        if (!value_42)
            goto LABEL_78;
        value_29 = 0;
        while (1) {
            value_30 = value_28 - value_29;
            if ((uint32)value_30 >= 0x40000)
                value_30 = 0x40000;
            value_31 = read(value_26, emote_file_chunk_buffer, value_30);
            if (value_31 < 0) {
                if (*__error() != 4) {
                    value_27 = -*__error();
                    offset_4 = 0;
                    buffer_1[0] = value_27;
                LABEL_78:
                    close(value_26);
                LABEL_79:
                    value_24 = value_38;
                    if (value_27) {
                    LABEL_51:
                        log_printf("helper: anims op %u off 0x%x cap %u len %u: %s %d");
                        goto LABEL_52;
                    }
                LABEL_43:
                    if (value_24 != 3 && value_24 != 5)
                        goto LABEL_51;
                LABEL_52:
                    if (is_direct_memory_access_enabled)
                        game_memory_direct = copy_game_memory_direct(current_menu_mailbox_address + 1172, &offset_4, 4u, 1);
                    else
                        game_memory_direct = write_game_memory((void *)(uint32)pid, (int)current_menu_mailbox_address + 1172, &offset_4, 4);
                    game_memory_direct_2 = game_memory_direct;
                    result = 0xFFFFFFFFLL;
                    if (!game_memory_direct_2) {
                        if ((uint32)write_menu_memory(current_menu_mailbox_address + 1176, buffer_1, 4u))
                            return 0xFFFFFFFFLL;
                        write_menu_memory_3 = (uint32)write_menu_memory(current_menu_mailbox_address + 1156, &value_36, 4u) == 0;
                        result = 0xFFFFFFFFLL;
                        if (write_menu_memory_3) {
                            clock_gettime(4, buf);
                            next_service_at = 1000LL * buf[0] + buf[1] / 0xF4240uLL + 3000;
                            return 0;
                        }
                    }
                    return result;
                }
            } else {
                if (!value_31) {
                    value_27 = 0;
                    goto LABEL_78;
                }
                value_32 = value_31;
                if ((uint32)write_menu_memory(value_41 + value_29, emote_file_chunk_buffer, value_31)) {
                    close(value_26);
                    return 0xFFFFFFFFLL;
                }
                value_29 += value_32;
                offset_4 = value_29;
            }
            value_28 = value_42;
            value_27 = 0;
            if (value_29 >= value_42)
                goto LABEL_78;
        }
    }
    if (32 * value_43 + 256 > value_42)
        goto LABEL_51;
    if (!value_43)
        goto LABEL_41;
    if ((uint32)read_menu_memory(value_41, buf, 4 * value_43))
        return 0xFFFFFFFFLL;
    value_11 = value_43;
    memset(emote_file_chunk_buffer, 0, 32 * value_43);
    if (!value_11)
        goto LABEL_41;
    value_12 = value_11;
    value_13 = 118834;
    value_14 = data_10ea4b8;
    value_33 = 118834;
    value_34 = data_10ea4b8;
    value_15 = &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0;
    value_35 = &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0;
    text_3 = (char *)&helper_requests_int_10ea4a0 + data_10ea4b4;
    value_16 = 0;
    value_17 = 0;
    text_4 = (char *)&helper_requests_int_10ea4a0 + data_10ea4b8;
    while (2) {
        if ((uint64)data_10ea4b4 + 950672 > &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0 ||
            data_10ea4b8 > (uint64)(&helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0)) {
            goto LABEL_28;
        }
        value_18 = *((uint32 *)buf + value_17);
        value_19 = 0;
        value_20 = value_13;
        while (1) {
            value_21 = (value_20 + value_19) >> 1;
            value_22 = 8 * value_21;
            if (*(uint32 *)&text_3[value_22] >= value_18)
                break;
            value_21 = value_20;
            value_19 = ((value_20 + value_19) >> 1) + 1;
        LABEL_32:
            value_20 = value_21;
            if (value_19 >= value_21)
                goto LABEL_28;
        }
        if (*(uint32 *)&text_3[value_22] > value_18)
            goto LABEL_32;
        value_23 = *(uint32 *)&text_3[value_22 + 4];
        if ((uint32)(value_23 + value_14) < value_15) {
            snprintf(&emote_file_chunk_buffer[(uint32)(32 * value_17)], 0x20u, "%s", &text_4[value_23]);
            value_15 = value_35;
            value_14 = value_34;
            value_13 = value_33;
            value_12 = value_43;
            offset_4 = ++value_16;
        }
    LABEL_28:
        if (++value_17 < (uint64)value_12)
            continue;
        break;
    }
    if (!value_12 || !(uint32)write_menu_memory(value_41 + 256, emote_file_chunk_buffer, 32 * value_12)) {
    LABEL_41:
        buffer_1[0] = 0;
        goto LABEL_42;
    }
    return 0xFFFFFFFFLL;
}

extern Vec256 ymmword_445E100;
extern Vec256 ymmword_445E0E0;
extern Vec256 ymmword_445E0C0;
extern Vec256 ymmword_445E0A0;
extern Vec256 ymmword_445E080;
extern Vec256 ymmword_445E060;
extern Vec256 ymmword_445E040;
extern Vec256 ymmword_445E020;
extern Vec256 ymmword_445E000;
extern Vec256 ymmword_445DFE0;
extern Vec256 ymmword_445DFC0;
extern Vec256 ymmword_445DFA0;
extern Vec256 ymmword_445DF80;
extern Vec256 ymmword_445DF60;
extern Vec256 ymmword_445DF40;
extern Vec256 ymmword_445DF20;

// Writes requested pages of built in data files into the game.
int64 serve_data_file_pages(void) {
    int64 current_menu_mailbox_address, value_1, result, value_9, value_12, value_19, tp, value_26;
    int game_memory, current_game_memory, value_2, value_3, value_4, value_6, value_7, is_in_menu_arena_2, game_memory_direct,
        game_memory_direct_2, game_memory_direct_3, write_menu_memory_2, value_20, value_21;
    int value_22, value_25, value_27;
    uint32 value_5, value_8, value_14, value_23, value_24;
    bool value_10, value_16, value_18, value_28;
    uint64 value_11, value_13, value_15, value_17, tp_8;
    char buffer_1[8];
    uint32 buffer_2[16];
    uint16 buffer_3[18];

    current_menu_mailbox_address = menu_mailbox_address;
    value_1 = menu_mailbox_address + 1184;
    if (is_direct_memory_access_enabled)
        game_memory = copy_game_memory_direct(menu_mailbox_address + 1184, &value_20, 0x80u, 0);
    else
        game_memory = read_game_memory((void *)pid, (int)menu_mailbox_address + 1184, &value_20, 128);
    current_game_memory = game_memory;
    result = 0;
    if (!current_game_memory && value_20 == 827606088) {
        value_2 = value_21;
        if (!((value_21 == value_22) | value_21 & 1)) {
            value_25 = value_21;
            value_3 = is_direct_memory_access_enabled ? copy_game_memory_direct(value_1, &value_20, 0x80u, 0)
                                                      : read_game_memory((void *)pid, value_1, &value_20, 128);
            value_4 = value_3;
            result = 0xFFFFFFFFLL;
            if (!value_4) {
                result = 0;
                if (value_21 == value_2) {
                    value_5 = value_24;
                    value_6 = -22;
                    value_7 = 0;
                    if (value_23 < 6 && value_24 < 0x11)
                        value_6 = 0;
                    value_28 = value_23 < 6 && value_24 < 0x11;
                    value_27 = value_6;
                    if (!value_28 || value_24 == 0) {
                    LABEL_30:
                        if (value_28) {
                        LABEL_33:
                            if (is_direct_memory_access_enabled)
                                game_memory_direct_2 = copy_game_memory_direct(current_menu_mailbox_address + 1212, &value_27, 4u, 1);
                            else
                                game_memory_direct_2 =
                                    write_game_memory((void *)pid, (int)current_menu_mailbox_address + 1212, &value_27, 4);
                            game_memory_direct_3 = game_memory_direct_2;
                            result = 0xFFFFFFFFLL;
                            if (!game_memory_direct_3) {
                                write_menu_memory_2 = write_menu_memory(current_menu_mailbox_address + 1192, &value_25, 4u);
                                result = 0xFFFFFFFFLL;
                                if (!write_menu_memory_2) {
                                    clock_gettime(4, &tp);
                                    next_service_at = 1000 * tp + tp_8 / 0xF4240 + 3000;
                                    return 0;
                                }
                            }
                            return result;
                        }
                        value_8 = value_23;
                        value_7 = 0;
                    LABEL_32:
                        log_printf("helper: data file %u: %u pages, #%u page %u slot %u base 0x%lx: refused", value_8, value_5, value_7,
                                   buffer_2[value_7], (uint16)buffer_3[value_7], *(uint64 *)buffer_1);
                        goto LABEL_33;
                    }
                    value_8 = value_23;
                    value_9 = buffer_3[0] << 9;
                    value_10 = __CFADD__(*(uint64 *)buffer_1, value_9);
                    value_11 = *(uint64 *)buffer_1 + value_9;
                    if (value_10) {
                    LABEL_16:
                        value_27 = -22;
                        goto LABEL_32;
                    }
                    value_12 = 0;
                    value_13 = (&pointer_a344a0)[3 * value_23 + 2] - (&pointer_a344a0)[3 * value_23 + 1];
                    value_14 = buffer_2[0];
                    while (1) {
                        value_26 = value_12;
                        value_15 = (uint64)value_14 << 9;
                        is_in_menu_arena_2 = is_in_menu_arena(value_11, 512);
                        result = 0xFFFFFFFFLL;
                        if (is_in_menu_arena_2 < 0)
                            break;
                        value_8 = value_23;
                        if (!is_in_menu_arena_2 || (value_16 = value_13 <= value_15, value_17 = value_13 - value_15, value_16)) {
                            value_5 = value_24;
                            value_7 = value_26;
                            goto LABEL_16;
                        }
                        if (value_17 >= 0x200)
                            value_17 = 512;
                        *(uint128 *)ymmword_445E100.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E100.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E0E0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E0E0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E0C0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E0C0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E0A0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E0A0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E080.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E080.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E060.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E060.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E040.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E040.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E020.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E020.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445E000.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445E000.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DFE0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DFE0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DFC0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DFC0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DFA0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DFA0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DF80.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DF80.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DF60.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DF60.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DF40.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DF40.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_445DF20.m256_f32 = 0u;
                        *(uint128 *)&ymmword_445DF20.m256_f32[4] = 0u;
                        memcpy(&data_file_page_header, &(&pointer_a344a0)[3 * value_23 + 1][value_15], value_17);
                        if (is_direct_memory_access_enabled)
                            game_memory_direct = copy_game_memory_direct(value_11, &data_file_page_header, 0x200u, 1);
                        else
                            game_memory_direct = write_game_memory((void *)pid, value_11, &data_file_page_header, 512);
                        value_18 = game_memory_direct == 0;
                        result = 0xFFFFFFFFLL;
                        if (!value_18)
                            return result;
                        value_5 = value_24;
                        if ((int)value_26 + 1 >= value_24)
                            goto LABEL_30;
                        value_8 = value_23;
                        value_19 = (uint16)buffer_3[value_26 + 1] << 9;
                        value_13 = (&pointer_a344a0)[3 * value_23 + 2] - (&pointer_a344a0)[3 * value_23 + 1];
                        value_10 = __CFADD__(*(uint64 *)buffer_1, value_19);
                        value_11 = *(uint64 *)buffer_1 + value_19;
                        value_14 = buffer_2[value_26 + 1];
                        value_7 = value_26 + 1;
                        value_12 = value_26 + 1;
                        if (value_10)
                            goto LABEL_16;
                    }
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Range Checks
// ============================================================================

// Checks that a range lies inside a tagged arena block of the menu.
int64 is_in_menu_arena(uint64 arg_1, int64 arg_2) {
    int game_memory, current_game_memory, game_memory_direct, game_memory_direct_2;
    int64 result, value_4, value_6;
    uint64 value_1, value_5;
    bool value_2, value_3;
    int128 wide_1, wide_2;
    uint64 buffer_1[4];

    buffer_1[0] = 0;
    wide_1 = 0u;
    wide_2 = 0u;
    if (is_direct_memory_access_enabled)
        game_memory = copy_game_memory_direct(0x9200000020uLL, &wide_1, 0x10u, 0);
    else
        game_memory = read_game_memory((void *)pid, 0x20u, &wide_1, 16);
    current_game_memory = game_memory;
    result = 0xFFFFFFFFLL;
    if (current_game_memory)
        return result;
    result = 0;
    value_1 = arg_1 + arg_2;
    if (__CFADD__(arg_1, arg_2))
        return result;
    if (arg_1 >= (uint64)wide_1) {
        result = 1;
        if (value_1 <= *((uint64 *)&wide_1 + 1) + (uint64)wide_1)
            return result;
    }
    if (!is_direct_memory_access_enabled) {
        if ((uint32)read_game_memory((void *)pid, 0x728u, &value_4, 24))
            goto LABEL_16;
    LABEL_12:
        if (value_4 == 0x3150454B4B434150LL && value_5 >= 0x10000 && arg_1 >= value_5) {
            result = 1;
            if (value_1 <= value_6 + value_5)
                return result;
        }
        goto LABEL_16;
    }
    if (!(uint32)copy_game_memory_direct(0x9200000728uLL, &value_4, 0x18u, 0))
        goto LABEL_12;
LABEL_16:
    if (is_direct_memory_access_enabled)
        game_memory_direct = copy_game_memory_direct(0x9200000700uLL, buffer_1, 8u, 0);
    else
        game_memory_direct = read_game_memory((void *)pid, 0x700u, buffer_1, 8);
    value_2 = game_memory_direct == 0 && buffer_1[0] != 0;
    result = 0;
    if (value_2) {
        if (is_direct_memory_access_enabled)
            game_memory_direct_2 = copy_game_memory_direct(buffer_1[0], &wide_2, 0x10u, 0);
        else
            game_memory_direct_2 = read_game_memory((void *)pid, buffer_1[0], &wide_2, 16);
        value_3 = game_memory_direct_2 == 0;
        result = 0;
        if (value_3 && (uint64)wide_2 == 0x31414E5241454CLL && buffer_1[0] + *((uint64 *)&wide_2 + 1) > buffer_1[0] &&
            arg_1 >= buffer_1[0] + 64)
            return value_1 <= buffer_1[0] + *((uint64 *)&wide_2 + 1);
    }
    return result;
}

// Checks that a range lies inside the area described by a tagged header.
int64 is_in_menu_package_area(uint64 arg_1, uint32 arg_2) {
    int game_memory, current_game_memory, value_4;
    int64 result;
    int64 value_1;
    uint64 value_2;
    uint32 value_3;

    if (is_direct_memory_access_enabled)
        game_memory = copy_game_memory_direct(0x9200000710uLL, &value_1, 0x18u, 0);
    else
        game_memory = read_game_memory((void *)pid, 0x710u, &value_1, 24);
    current_game_memory = game_memory;
    result = 0;
    if (!current_game_memory && value_1 == 0x31564B504D454CLL && !value_4 && value_2 >= 0x10000 && arg_1 >= value_2 &&
        !__CFADD__(arg_2, arg_1))
        return arg_2 + arg_1 <= value_3 + value_2;
    return result;
}

// ============================================================================
//  Music Publishing
// ============================================================================

extern Vec256 ymmword_5410E60;
extern Vec256 ymmword_5410E40;

// Scans the station folders and sends names and pictures to the menu.
// LEOSTRIP: removed (custom radio: station list for the menu).
int64 publish_radio_stations(int64 arg_1, double amount_1) {
    return 0;
}

extern Vec256 ymmword_54A13F0;
extern Vec256 ymmword_54A13D0;
extern Vec256 ymmword_54A13B0;
extern Vec256 ymmword_54A1390;
extern Vec256 ymmword_54A1370;
extern Vec256 ymmword_54A1350;
extern Vec256 ymmword_54A1330;
extern Vec256 ymmword_54A1310;

// Writes the current song's data to the menu when it changed. Careful: this C does not know where the original
// gets ecx, edx, esi, r8d, r9 from; the ELF uses the exact code.
// LEOSTRIP: removed (custom radio: song titles for the menu).
int64 publish_track_info(void *pointer_1) {
    return 0;
}

// Sends the current cover picture to the menu's buffer and logs it. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
// LEOSTRIP: removed (custom radio: cover pictures for the menu).
uint8 publish_cover_art(int64 arg_1, int64 arg_2) {
    return 0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Answers the menu's animation and emote file requests from its mailbox.
int64 serve_emote_requests_87120(void) {
    int64 current_menu_mailbox_address_v1003, result, value_15, value_20, value_21, value_29, value_31, value_32;
    int game_memory_81670, value_1, value_2, is_direct_memory_access_enabled_v1003_2, is_direct_memory_access_enabled_v1003_3,
        is_in_menu_arena_a1720_2, write_menu_memory_2, value_11, value_12, value_14, value_22, value_23, value_24, value_25;
    int game_memory_direct, game_memory_direct_2, value_30, value_34, value_35, value_36, value_37, value_38;
    uint64 value_3, value_6, value_8, value_13, value_28, value_39;
    uint32 value_4, value_9, value_10, value_16, value_17, value_18, value_19, value_26, value_27, value_40, value_41, offset, offset_4;
    bool value_5, value_7, write_menu_memory_3;
    int64 value_33;
    void *pointer_1;
    char *text_1;
    char *text_2;
    char *text_3;
    uint64 buf[32];
    char *text_4;
    int buffer_1[11];

    current_menu_mailbox_address_v1003 = menu_mailbox_address_v1003;
    pointer_1 = (void *)(menu_mailbox_address_v1003 + 1144);
    if (is_direct_memory_access_enabled_v1003)
        game_memory_81670 = copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1144), (uint32)&value_35, 40, 0);
    else
        game_memory_81670 =
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1144, &value_35, 40);
    value_1 = game_memory_81670;
    result = 0;
    if (value_1)
        return result;
    if (value_35 != 827212104)
        return result;
    value_2 = value_37;
    if ((value_37 == value_38) | value_37 & 1)
        return result;
    value_34 = value_37;
    is_direct_memory_access_enabled_v1003_2 =
        is_direct_memory_access_enabled_v1003
            ? copy_game_memory_direct_944a0(pointer_1, (uint32)&value_35, 40, 0)
            : read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_1, &value_35, 40);
    is_direct_memory_access_enabled_v1003_3 = is_direct_memory_access_enabled_v1003_2;
    result = 0xFFFFFFFFLL;
    if (is_direct_memory_access_enabled_v1003_3)
        return result;
    result = 0;
    if (value_37 != value_2)
        return result;
    is_in_menu_arena_a1720_2 = is_in_menu_arena_a1720(value_39, value_40);
    result = 0xFFFFFFFFLL;
    if (is_in_menu_arena_a1720_2 < 0)
        return result;
    value_3 = value_40;
    value_4 = 0x4000;
    buffer_1[0] = -22;
    offset_4 = 0;
    if (value_36 == 3)
        value_4 = 0x40000;
    value_5 = value_4 >= value_40 && is_in_menu_arena_a1720_2 != 0;
    if (value_5 && value_36 == 3 && offset < 0x60000000) {
        value_6 = offset & 0xFFFFFFF;
        text_1 = (&pointer_a378f0)[3 * (offset >> 28) + 1];
        text_2 = (char *)((&pointer_a378f0)[3 * (offset >> 28) + 2] - text_1);
        value_7 = (uint64)text_2 <= value_6;
        value_8 = (uint64)&text_2[-value_6];
        if (value_7)
            goto LABEL_51;
        buffer_1[0] = 0;
        if (value_8 < value_40)
            value_3 = value_8;
        offset_4 = value_3;
        if (value_3) {
            write_menu_memory_2 = write_menu_memory_947c0(value_39, (int64)&text_1[value_6], value_3);
            result = 0xFFFFFFFFLL;
            if (write_menu_memory_2)
                return result;
        LABEL_42:
            value_22 = value_36;
            goto LABEL_43;
        }
        goto LABEL_52;
    }
    if (!value_5 || value_36 != 4 || value_41 >= 0x41) {
        if (value_36 != 5)
            goto LABEL_51;
        if (is_in_menu_arena_a1720_2) {
            if (value_40 >= 0x40001)
                goto LABEL_51;
        } else if (value_40 > 0x100000 || !is_in_menu_package_area_a1920(value_39, value_40)) {
            goto LABEL_51;
        }
        value_23 = open("/data/leonida/mods/vi_emotes/emotes.bin", 260);
        if (value_23 < 0) {
            value_25 = -*__error();
            buffer_1[0] = value_25;
            goto LABEL_79;
        }
        value_24 = value_23;
        if (fstat(value_23, buf))
            goto LABEL_50;
        if (LOW_INT16(buf[1]) > -28673) {
            value_25 = -22;
            goto LABEL_78;
        }
        if (lseek(value_24, offset, 0) < 0) {
        LABEL_50:
            value_25 = -*__error();
            buffer_1[0] = value_25;
            goto LABEL_78;
        }
        value_26 = value_40;
        value_25 = 0;
        buffer_1[0] = 0;
        if (!value_40)
            goto LABEL_78;
        value_27 = 0;
        while (1) {
            value_28 = value_26 - value_27;
            if ((uint32)value_28 >= 0x40000)
                value_28 = 0x40000;
            value_29 = read(value_24, emote_file_chunk_buffer_v1003, value_28);
            if (value_29 < 0) {
                if (*__error() != 4) {
                    value_25 = -*__error();
                    offset_4 = 0;
                    buffer_1[0] = value_25;
                LABEL_78:
                    close(value_24);
                LABEL_79:
                    value_22 = value_36;
                    if (value_25) {
                    LABEL_51:
                        log_printf_7eef0("helper: anims op %u off 0x%x cap %u len %u: %s %d");
                        goto LABEL_52;
                    }
                LABEL_43:
                    if (value_22 != 3 && value_22 != 5)
                        goto LABEL_51;
                LABEL_52:
                    if (is_direct_memory_access_enabled_v1003)
                        game_memory_direct =
                            copy_game_memory_direct_944a0((void *)(current_menu_mailbox_address_v1003 + 1172), (uint32)&offset_4, 4, 1);
                    else
                        game_memory_direct = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                                     (int)current_menu_mailbox_address_v1003 + 1172, &offset_4, 4);
                    game_memory_direct_2 = game_memory_direct;
                    result = 0xFFFFFFFFLL;
                    if (!game_memory_direct_2) {
                        if ((uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1176, buffer_1, 4u))
                            return 0xFFFFFFFFLL;
                        write_menu_memory_3 =
                            (uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1156, &value_34, 4u) == 0;
                        result = 0xFFFFFFFFLL;
                        if (write_menu_memory_3) {
                            clock_gettime(4, buf);
                            next_service_at_v1003 = 1000LL * buf[0] + buf[1] / 0xF4240uLL + 3000;
                            return 0;
                        }
                    }
                    return result;
                }
            } else {
                if (!value_29) {
                    value_25 = 0;
                    goto LABEL_78;
                }
                value_30 = value_29;
                if ((uint32)write_menu_memory_947c0(value_39 + value_27, emote_file_chunk_buffer_v1003, value_29)) {
                    close(value_24);
                    return 0xFFFFFFFFLL;
                }
                value_27 += value_30;
                offset_4 = value_27;
            }
            value_26 = value_40;
            value_25 = 0;
            if (value_27 >= value_40)
                goto LABEL_78;
        }
    }
    if (32 * value_41 + 256 > value_40)
        goto LABEL_51;
    if (!value_41)
        goto LABEL_41;
    if ((uint32)read_menu_memory_908c0(value_39, buf, 4 * value_41))
        return 0xFFFFFFFFLL;
    value_9 = value_41;
    memset(emote_file_chunk_buffer_v1003, 0, 32 * value_41);
    if (!value_9)
        goto LABEL_41;
    value_10 = value_9;
    value_11 = 118834;
    value_12 = data_10ea4b8;
    value_31 = 118834;
    value_32 = data_10ea4b8;
    value_13 = &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0;
    value_33 = &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0;
    text_3 = (char *)&helper_requests_int_10ea4a0 + data_10ea4b4;
    value_14 = 0;
    value_15 = 0;
    text_4 = (char *)&helper_requests_int_10ea4a0 + data_10ea4b8;
    while (2) {
        if ((uint64)data_10ea4b4 + 950672 > &helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0 ||
            data_10ea4b8 > (uint64)(&helper_requests_data_174b415 - (uint8 *)&helper_requests_int_10ea4a0)) {
            goto LABEL_28;
        }
        value_16 = *((uint32 *)buf + value_15);
        value_17 = 0;
        value_18 = value_11;
        while (1) {
            value_19 = (value_18 + value_17) >> 1;
            value_20 = 8 * value_19;
            if (*(uint32 *)&text_3[value_20] >= value_16)
                break;
            value_19 = value_18;
            value_17 = ((value_18 + value_17) >> 1) + 1;
        LABEL_32:
            value_18 = value_19;
            if (value_17 >= value_19)
                goto LABEL_28;
        }
        if (*(uint32 *)&text_3[value_20] > value_16)
            goto LABEL_32;
        value_21 = *(uint32 *)&text_3[value_20 + 4];
        if ((uint32)(value_21 + value_12) < value_13) {
            snprintf(&emote_file_chunk_buffer_v1003[(uint32)(32 * value_15)], 0x20u, "%s", &text_4[value_21]);
            value_13 = value_33;
            value_12 = value_32;
            value_11 = value_31;
            value_10 = value_41;
            offset_4 = ++value_14;
        }
    LABEL_28:
        if (++value_15 < (uint64)value_10)
            continue;
        break;
    }
    if (!value_10 || !(uint32)write_menu_memory_947c0(value_39 + 256, emote_file_chunk_buffer_v1003, 32 * value_10)) {
    LABEL_41:
        buffer_1[0] = 0;
        goto LABEL_42;
    }
    return 0xFFFFFFFFLL;
}

extern Vec256 ymmword_4DF0B58;

// Main helper pass: serves the menu's mailboxes for saves, settings, files, logs and sensors.
int64 service_menu_requests_87760(void) {
    uint32 value_1, value_2, value_4, value_5, value_16, current_menu_request_serial_v1003_2, value_22, handle_teleport_request_2,
        handle_spooner_file_request_2, value_49, apply_vipatch_2, value_65, handle_config_request_2, value_67;
    uint32 write_file_atomically_3, value_71, value_74, value_83, value_84, value_85, value_91;
    int64 value_3, value_7, value_13, current_menu_mailbox_address_v1003, value_19, value_21, value_23, value_24, value_26, value_35,
        value_39, current_menu_mailbox_address_v1003_2, value_51, current_menu_mailbox_address_v1003_3;
    int64 i, value_58, value_62, value_66, current_menu_mailbox_address_v1003_4, value_68, value_79, value_82;
    int game_memory_81670, current_menu_request_serial_v1003, value_9, value_10, value_11, value_12, write_file_atomically_2,
        game_memory_direct, game_memory_direct_2, value_14, game_memory_direct_3, current_menu_request_serial_v1003_3, value_17, value_18;
    int value_20, language_file, language_file_2, menu_memory_908c0, menu_memory, serve_emote_requests_2, serve_data_file_pages_2,
        game_memory_direct_4, value_27, value_28, value_29, is_direct_memory_access_enabled_v1003_2, game_memory_direct_5, value_31;
    int value_32, value_33, value_34, value_36, patch_game_code_2, value_40, value_41, value_42, value_44, value_45, value_46,
        current_request_reply_field_a_v1003, current_request_reply_field_b_v1003, game_memory_direct_6;
    int value_47, value_48, game_memory_direct_7, game_memory_direct_8, value_50, publish_web_result_2, current_web_fetch_result_v1003,
        current_vipatch_applied_mask_v1003, current_ps5debug_socket_v1003, value_52, value_53, current_web_page_size_v1003, value_54,
        value_55;
    int apply_vipatch_3, value_56, value_57, is_direct_memory_access_enabled_v1003_3, value_59, patch_game_code_3,
        ps5debug_reconnect_tries_v1003_2, patch_game_code_4, is_direct_memory_access_enabled_v1003_4,
        is_direct_memory_access_enabled_v1003_5, value_60, game_memory_direct_9, current_http_last_status_v1003,
        is_direct_memory_access_enabled_v1003_6;
    int is_direct_memory_access_enabled_v1003_7, value_61, menu_memory_2, value_63, thread_b0010, game_memory_direct_10, patch_game_code_5,
        menu_memory_3, is_in_menu_arena_a1720_2, save_handling_file_2, value_72, handle_mods_request_2, handle_mods_request_3,
        write_menu_memory_2;
    int value_77, handle_outfits_file_request_2, value_78, value_80, value_81, language_file_4, value_86, current_ps5debug_socket_v1003_2,
        value_89, value_90;
    char value_6, value_70, value_73, value_75, value_76, value_87, value_88;
    bool value_8, value_15, value_43, value_69;
    uint64 value_25, value_30, value_64;
    int64 value_37, value_38;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint16 *language_file_3;
    char *text_8;
    void *dlopen_2;
    void *dlsym_2;
    char *text_9;
    char *text_10;
    void *pointer_1;
    void *pointer_2;
    char *current_web_request_url_v1003;
    void *pointer_3;
    char *text_11;
    uint64 **pointer_4;
    char *text_12;
    uint64 **pointer_5;
    char *text_13;
    char *text_14;
    char *text_15;
    void *pointer_6;
    uint64 *pointer_7;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    char *text_26;
    char *text_27;
    char *text_28;
    uint32 *pointer_8;
    uint32 *pointer_9;
    char *text_29;
    char *text_30;
    char *text_31;
    char *text_32;
    uint8 buffer_1[4];
    void *pointer_10;
    uint32 buffer_2[264];
    uint64 src[130];
    char *text_33;
    uint8 buffer_3[28];
    char *filename;
    char *text_34;
    uint16 buffer_4[22];

    value_1 = -1;
    if (!menu_mailbox_address_v1003)
        return value_1;
    if (is_direct_memory_access_enabled_v1003) {
        if ((uint32)copy_game_memory_direct_944a0((void *)menu_mailbox_address_v1003, (uint32)&value_80, 1104, 0))
            return value_1;
    } else if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, menu_mailbox_address_v1003, &value_80, 1104)) {
        return value_1;
    }
    if (value_80 != 827345992)
        return value_1;
    if (is_direct_memory_access_enabled_v1003) {
        if ((uint32)copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 4), (uint32)buffer_1, 4, 1))
            return value_1;
    } else if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 4, buffer_1, 4)) {
        return value_1;
    }
    value_2 = value_83;
    value_89 = 0;
    value_86 = 0;
    if (value_82 != 0 && value_83 >= 2 && value_84 >= 0x10) {
        value_3 = value_84;
        value_4 = value_83 * value_84;
        if (value_83 * value_84 <= 0x4000) {
            if (helper_requests_byte_44e06f0 != 1 || value_81 != helper_requests_int_44e06f4) {
                helper_requests_byte_44e06f0 = 1;
                helper_requests_int_44e06f4 = value_81;
                menu_request_serial_v1003 = 0;
                log_printf_7eef0("helper: menu image boot %u, log ring 0x%lx (%u x %u)", value_81, value_82, value_83, value_84);
            }
            if (is_direct_memory_access_enabled_v1003)
                game_memory_81670 = copy_game_memory_direct_944a0(pointer_10, (uint32)&value_89, 4, 0);
            else
                game_memory_81670 = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_10, &value_89, 4);
            if (game_memory_81670)
                return value_1;
            current_menu_request_serial_v1003 = menu_request_serial_v1003;
            if (value_89 - menu_request_serial_v1003 < 0) {
                current_menu_request_serial_v1003 = 0;
                menu_request_serial_v1003 = 0;
            }
            value_5 = value_89 - current_menu_request_serial_v1003;
            if (value_89 != current_menu_request_serial_v1003) {
                value_15 = value_5 < value_2;
                value_16 = value_5 - value_2;
                if (!value_15) {
                    menu_request_serial_v1003 = value_89 - value_2 + 1;
                    handled_request_total_v1003 += value_16 + 1;
                }
                if ((uint32)read_menu_memory_908c0(value_82, &helper_requests_data_44e0700, value_4) ||
                    (uint32)read_menu_memory_908c0(pointer_10, &value_86, 4u))
                    return value_1;
                current_menu_request_serial_v1003_2 = menu_request_serial_v1003;
                current_menu_request_serial_v1003_3 = value_89;
                if (menu_request_serial_v1003 == value_89) {
                    current_menu_request_serial_v1003_3 = menu_request_serial_v1003;
                } else {
                    do {
                        if ((int)(value_2 + current_menu_request_serial_v1003_2 - value_86) > 0) {
                            text_7 = (char *)&helper_requests_data_44e0700 + value_3 * (current_menu_request_serial_v1003_2 % value_2);
                            text_7[(uint32)(value_3 - 1)] = 0;
                            value_25 = strlen(text_7);
                            append_menu_log_a19c0(text_7, value_25);
                            current_menu_request_serial_v1003_3 = value_89;
                        } else {
                            ++handled_request_total_v1003;
                        }
                        ++current_menu_request_serial_v1003_2;
                    } while (current_menu_request_serial_v1003_2 != current_menu_request_serial_v1003_3);
                }
                menu_request_serial_v1003 = current_menu_request_serial_v1003_3;
                if (handled_request_total_v1003) {
                    value_17 = snprintf((char *)src, 0x40u, "  (helper: %u lines lost, ring full)\n", handled_request_total_v1003);
                    append_menu_log_a19c0(src, value_17);
                    handled_request_total_v1003 = 0;
                }
                if (long_447af60)
                    fflush(long_447af60);
            }
        }
    }
    value_6 = 1;
    text_1 = buffer_3;
    value_7 = 0;
    text_34 = "ok";
    do {
        value_9 = buffer_2[value_7];
        value_10 = buffer_2[value_7 + 2];
        *(uint32 *)buffer_3 = 0;
        LOW32(src[0]) = value_9;
        if ((value_9 & 1) == 0 && value_9 != value_10) {
            if (is_direct_memory_access_enabled_v1003) {
                if ((uint32)copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 4 * value_7 + 48), (uint32)text_1, 4, 0))
                    return (uint32)-1;
            } else if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                      (int)menu_mailbox_address_v1003 + 4 * (int)value_7 + 48, text_1, 4)) {
                return (uint32)-1;
            }
            if (*(uint32 *)buffer_3 == LOW32(src[0])) {
                value_11 = buffer_2[value_7 + 4];
                text_2 = text_1;
                value_12 = -22;
                text_3 = helper_requests_pointer_a378e0[value_7];
                text = "FAILED, errno";
                if ((uint32)(value_11 - 1) <= 0x1FF) {
                    write_file_atomically_2 =
                        ((int64 (*)())write_file_atomically_93410)(helper_requests_pointer_a378e0[value_7], &buffer_2[128 * value_7 + 8]);
                    text = "FAILED, errno";
                    value_12 = write_file_atomically_2;
                    if (!write_file_atomically_2)
                        text = "ok";
                }
                value_90 = value_12;
                value_13 = 4 * value_7;
                log_printf_7eef0("helper: save %s (%d bytes): %s %d", text_3, value_11, text, -value_12);
                if (is_direct_memory_access_enabled_v1003)
                    game_memory_direct =
                        copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + value_13 + 72), (uint32)&value_90, 4, 1);
                else
                    game_memory_direct = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                                 (int)menu_mailbox_address_v1003 + (int)value_13 + 72, &value_90, 4);
                text_1 = text_2;
                if (game_memory_direct)
                    return (uint32)-1;
                if (is_direct_memory_access_enabled_v1003) {
                    if ((uint32)copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + value_13 + 56), (uint32)src, 4, 1))
                        return (uint32)-1;
                } else if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                           (int)menu_mailbox_address_v1003 + (int)value_13 + 56, src, 4)) {
                    return (uint32)-1;
                }
            }
        }
        value_7 = 1;
        value_8 = (value_6 & 1) == 0;
        value_6 = 0;
    } while (!value_8);
    current_menu_mailbox_address_v1003 = menu_mailbox_address_v1003;
    if (risky_option_started_at_v1003) {
        clock_gettime(4, src);
        if (1000LL * src[0] + src[1] / 0xF4240uLL - risky_option_started_at_v1003 >= 0xEA61) {
            remove("/data/leonida/config/config.applying");
            risky_option_started_at_v1003 = 0;
            log_line_7ede0("helper: saved settings applied 60 s ago, game still running: guard removed");
        }
    }
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_2 = copy_game_memory_direct_944a0((void *)(current_menu_mailbox_address_v1003 + 1104), (uint32)src, 40, 0);
    else
        game_memory_direct_2 =
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)current_menu_mailbox_address_v1003 + 1104, src, 40);
    value_14 = 0;
    if (!game_memory_direct_2 && LOW32(src[0]) == 826691400 && !((LOW32(src[1]) == HIGH32(src[1])) | src[1] & 1)) {
        value_90 = src[1];
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct_3 = copy_game_memory_direct_944a0((void *)(current_menu_mailbox_address_v1003 + 1104), (uint32)src, 40, 0);
        else
            game_memory_direct_3 =
                read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)current_menu_mailbox_address_v1003 + 1104, src, 40);
        if (game_memory_direct_3) {
            value_18 = -1;
        LABEL_106:
            value_14 = value_18;
            goto LABEL_107;
        }
        value_18 = 0;
        if (LOW32(src[1]) != value_90)
            goto LABEL_106;
        value_19 = HIGH32(src[0]);
        if (HIGH32(src[0]) == 5) {
            value_20 = src[3];
            value_21 = src[2];
            *(uint32 *)buffer_4 = 0;
            value_91 = 0;
            *(uint64 *)buffer_3 = 0;
            if (src[2] + (uint64)LOW32(src[3]) > src[2] && LOW32(src[3]) < 0x100001 && src[2] >= 0x10000u) {
                if (!(uint32)read_menu_memory_908c0(src[2], buffer_4, 4u) && *(uint32 *)buffer_4 == 826753356) {
                    language_file = load_language_file_a1ac0(LOW32(src[3]), buffer_3, &value_91);
                    value_22 = value_91;
                    value_21 = src[2];
                    language_file_4 = language_file;
                    if (language_file) {
                        value_20 = src[3];
                        language_file_2 = language_file;
                        text_4 = "FAILED, errno";
                    } else {
                        value_65 = value_91;
                        value_18 = -1;
                        if ((uint32)write_menu_memory_947c0(src[2], *(int64 *)buffer_3, value_91))
                            goto LABEL_106;
                        value_21 = src[2];
                        value_20 = src[3];
                        text_4 = "ok";
                        language_file_2 = 0;
                        value_22 = value_65;
                    }
                    goto LABEL_102;
                }
                value_21 = src[2];
                value_20 = src[3];
            }
            language_file_4 = -22;
            text_4 = "FAILED, errno";
            language_file_2 = -22;
            value_22 = 0;
        LABEL_102:
            log_printf_7eef0("helper: language.json -> 0x%lx cap %u: %u bytes, %s %d", value_21, value_20, value_22, text_4,
                             -language_file_2);
            value_18 = -1;
            if ((uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1132, &value_91, 4u))
                goto LABEL_106;
            value_26 = current_menu_mailbox_address_v1003 + 1136;
            language_file_3 = (uint16 *)&language_file_4;
            goto LABEL_104;
        }
        if ((uint32)(HIGH32(src[0]) - 10) <= 2) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if (LOW32(src[3]) == 16096 && (uint64)(src[2] - 0x10000LL) < 0xFFFFFFFFFFFEC120LL &&
                (menu_memory_908c0 = read_menu_memory_908c0(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory_908c0) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_teleport_request_2 = handle_teleport_request_a25d0((void *)HIGH32(src[0]), src[2], LOW32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_23 = *(uint32 *)buffer_4;
                value_91 = handle_teleport_request_2;
                text_5 = "FAILED, errno";
                if (!handle_teleport_request_2)
                    text_5 = "ok";
            } else {
                value_91 = -22;
                text_5 = "FAILED, errno";
                value_23 = 0;
            }
            log_printf_7eef0("helper: saved locations op %u: %u bytes, %s %d", value_19, value_23, text_5);
        LABEL_98:
            value_18 = -1;
            if ((uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1132, buffer_4, 4u))
                goto LABEL_106;
            value_26 = current_menu_mailbox_address_v1003 + 1136;
            language_file_3 = (uint16 *)&value_91;
        LABEL_104:
            if (!(uint32)write_menu_memory_947c0(value_26, language_file_3, 4u))
                value_18 = -((uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1116, &value_90, 4u) != 0);
            goto LABEL_106;
        }
        if ((uint32)(HIGH32(src[0]) - 13) < 4 || HIGH32(src[0]) == 19) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if ((LOW32(src[3]) == 19752 || LOW32(src[3]) == 35176) && src[2] >= 0x10000u && src[2] + (uint64)LOW32(src[3]) > src[2] &&
                (menu_memory = read_menu_memory_908c0(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_spooner_file_request_2 = handle_spooner_file_request_a3100((void *)HIGH32(src[0]), src[2], LOW32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_24 = *(uint32 *)buffer_4;
                value_91 = handle_spooner_file_request_2;
                text_6 = "FAILED, errno";
                if (!handle_spooner_file_request_2)
                    text_6 = "ok";
            } else {
                value_91 = -22;
                text_6 = "FAILED, errno";
                value_24 = 0;
            }
            log_printf_7eef0("helper: xml records op %u: %u bytes, %s %d", value_19, value_24, text_6);
            goto LABEL_98;
        }
        if ((uint32)(HIGH32(src[0]) - 6) <= 3) {
            *(uint32 *)buffer_3 = 0;
            *(uint32 *)buffer_4 = 0;
            if (src[2] + (uint64)LOW32(src[3]) > src[2] && (uint32)(LOW32(src[3]) - 8) < 0x3FF9 && src[2] >= 0x10000u &&
                (menu_memory_3 = read_menu_memory_908c0(src[2], buffer_3, 4u), value_19 = HIGH32(src[0]), !menu_memory_3) &&
                *(uint32 *)buffer_3 == 826753356) {
                handle_config_request_2 =
                    handle_config_request_a37b0((void *)HIGH32(src[0]), src[2], LOW32(src[3]), HIGH32(src[3]), buffer_4);
                value_19 = HIGH32(src[0]);
                value_66 = *(uint32 *)buffer_4;
                value_91 = handle_config_request_2;
                text_19 = "FAILED, errno";
                if (!handle_config_request_2)
                    text_19 = "ok";
            } else {
                value_91 = -22;
                text_19 = "FAILED, errno";
                value_66 = 0;
            }
            log_printf_7eef0("helper: config.json op %u: %u bytes, %s %d", value_19, value_66, text_19);
            goto LABEL_98;
        }
        current_menu_mailbox_address_v1003_4 = menu_mailbox_address_v1003;
        is_in_menu_arena_a1720_2 = is_in_menu_arena_a1720(src[2], LOW32(src[3]));
        value_18 = -1;
        if (is_in_menu_arena_a1720_2 < 0)
            goto LABEL_106;
        value_67 = HIGH32(src[3]);
        filename = text_1;
        if (LOW32(src[3]) >= 0x4001 || HIGH32(src[3]) > LOW32(src[3]))
            goto LABEL_336;
        value_68 = src[2];
        if (__CFADD__(LOW32(src[3]), src[2]))
            goto LABEL_336;
        if (is_in_menu_arena_a1720_2) {
            write_file_atomically_3 = HIGH32(src[0]);
            value_69 = 1;
            *(uint32 *)buffer_4 = -22;
            value_91 = 0;
            if ((uint32)(HIGH32(src[0]) - 29) < 2)
                goto LABEL_348;
            goto LABEL_355;
        }
        if (src[2] < (uint64)(current_menu_mailbox_address_v1003_4 - 63488))
        LABEL_336:
            value_69 = 0;
        else
            value_69 = (uint64)LOW32(src[3]) + src[2] <= current_menu_mailbox_address_v1003_4 + 2048;
        write_file_atomically_3 = HIGH32(src[0]);
        *(uint32 *)buffer_4 = -22;
        value_91 = 0;
        if ((uint32)(HIGH32(src[0]) - 29) < 2) {
            if (!value_69) {
                text_21 = "read";
                if ((src[0] & 0x100000000LL) == 0)
                    text_21 = "write";
                value_71 = 0;
                value_72 = 0;
                text_34 = "FAILED, errno";
                save_handling_file_2 = -22;
                goto LABEL_366;
            }
            value_68 = src[2];
        LABEL_348:
            if ((uint32)read_menu_memory_908c0(value_68, &request_payload_buffer_v1003, src[3]))
                goto LABEL_106;
            save_handling_file_2 = save_handling_file_a3c80((void *)HIGH32(src[0]), LOW32(src[3]), HIGH32(src[3]), &value_91);
            value_70 = BYTE4(src[0]);
            value_71 = value_91;
            *(uint32 *)buffer_4 = save_handling_file_2;
            if (!save_handling_file_2) {
                if (((value_91 != 0) & BYTE4(src[0])) == 0) {
                    text_21 = "read";
                    value_72 = 28;
                    if ((src[0] & 0x100000000LL) == 0)
                        text_21 = "write";
                    save_handling_file_2 = 0;
                    goto LABEL_366;
                }
                if ((uint32)write_menu_memory_947c0(src[2] + 32LL, &file_transfer_buffer_v1003, value_91))
                    goto LABEL_106;
                value_70 = BYTE4(src[0]);
                value_71 = value_91;
                save_handling_file_2 = *(uint32 *)buffer_4;
            }
            text_20 = text_34;
            text_21 = "read";
            if ((value_70 & 1) == 0)
                text_21 = "write";
            if (save_handling_file_2)
                text_20 = "FAILED, errno";
            text_34 = text_20;
            value_72 = 28;
        LABEL_366:
            log_printf_7eef0("helper: handling %s \"%.*s\": %u bytes, %s %d", text_21, value_72, request_payload_body_v1003, value_71,
                             text_34, -save_handling_file_2);
            goto LABEL_370;
        }
    LABEL_355:
        if (write_file_atomically_3 - 31 <= 2) {
            if (value_69 && LOW32(src[3]) == 9856) {
                if ((uint32)read_menu_memory_908c0(src[2], &request_payload_buffer_v1003, 0x80u))
                    goto LABEL_106;
                handle_mods_request_2 = handle_mods_request_a3f20((void *)HIGH32(src[0]), &value_91);
                *(uint32 *)buffer_4 = handle_mods_request_2;
                if (value_91) {
                    if ((uint32)write_menu_memory_947c0(src[2], &request_payload_buffer_v1003, value_91))
                        goto LABEL_106;
                    handle_mods_request_3 = *(uint32 *)buffer_4;
                } else {
                    handle_mods_request_3 = handle_mods_request_2;
                }
                if (!(handle_mods_request_3 | HIGH32(src[0]) ^ 0x1F))
                    goto LABEL_370;
                text_22 = text_34;
                text_23 = "switch";
                if (HIGH32(src[0]) == 31)
                    text_23 = "list";
                if (handle_mods_request_3)
                    text_22 = "FAILED, errno";
            } else {
                text_22 = "FAILED, errno";
                text_23 = "switch";
                handle_mods_request_3 = -22;
                if (write_file_atomically_3 == 31)
                    text_23 = "list";
            }
            text_34 = text_22;
            log_printf_7eef0("helper: PC mods %s: %s %d", text_23, text_22, -handle_mods_request_3);
        LABEL_370:
            write_menu_memory_2 = write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1132, &value_91, 4u);
        LABEL_421:
            if (write_menu_memory_2)
                goto LABEL_106;
            value_26 = current_menu_mailbox_address_v1003 + 1136;
            language_file_3 = buffer_4;
            goto LABEL_104;
        }
        value_73 = 1;
        text_33 = "garage";
        if (write_file_atomically_3 - 3 >= 2) {
            if (write_file_atomically_3 - 35 >= 0x12) {
                text_25 = "/data/leonida/config/outfits.cfg";
                text_26 = "outfits";
                value_73 = (write_file_atomically_3 < 0x1D) & (0x18060006u >> write_file_atomically_3);
                if (write_file_atomically_3 - 27 < 2) {
                    text_25 = "/data/leonida/config/odometer.cfg";
                    text_26 = "odometer";
                }
                text_27 = "/data/leonida/config/favorites.cfg";
                text_28 = "favorites";
                if (write_file_atomically_3 - 17 >= 2) {
                    text_27 = (char *)text_25;
                    text_28 = text_26;
                }
                filename = text_27;
                text_33 = text_28;
            } else {
                value_74 = (write_file_atomically_3 - 33) >> 1;
                copy_memory(buffer_3, "/data/leonida/config/garage_", sizeof(buffer_3));
                if (write_file_atomically_3 < 0x33) {
                    text_24 = &value_87;
                } else {
                    text_24 = &value_88;
                    value_87 = 49;
                }
                value_8 = value_74 == 9;
                value_75 = value_74 + 49;
                value_76 = 48;
                if (!value_8)
                    value_76 = value_75;
                *text_24 = value_76;
                strcpy(text_24 + 1, ".cfg");
            }
        } else {
            filename = "/data/leonida/config/garage.cfg";
        }
        if (((uint8)value_73 & value_69) != 1) {
        LABEL_414:
            text_29 = "read";
            text_30 = "op?";
            value_78 = *(uint32 *)buffer_4;
            value_79 = src[2];
            if ((write_file_atomically_3 & 1) == 0)
                text_29 = "write";
            value_8 = value_73 == 0;
            text_31 = "FAILED, errno";
            if (!value_8)
                text_30 = text_29;
            value_85 = value_91;
            current_ps5debug_socket_v1003_2 = src[3];
            if (!*(uint32 *)buffer_4)
                text_31 = "ok";
            text_32 = strrchr(filename, 47);
            log_printf_7eef0("helper: %s %s 0x%lx cap %u len %u: %s %d (%s)", text_33, text_30, value_79, current_ps5debug_socket_v1003_2,
                             value_85, text_31, -value_78, text_32 + 1);
            write_menu_memory_2 = write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1132, &value_91, 4u);
            value_18 = -1;
            goto LABEL_421;
        }
        if ((write_file_atomically_3 & 1) != 0) {
            pointer_8 = fopen(filename, "rb");
            if (pointer_8) {
                pointer_9 = pointer_8;
                value_91 = fread(&request_payload_buffer_v1003, 1u, LOW32(src[3]), pointer_8);
                if (__isthreaded)
                    value_77 = ferror(pointer_9);
                else
                    value_77 = (pointer_9[4] >> 6) & 1;
                *(uint32 *)buffer_4 = 5 * (value_77 == 0) - 5;
                fclose(pointer_9);
                write_file_atomically_3 = *(uint32 *)buffer_4;
                if (*(uint32 *)buffer_4 == 0 && value_91 != 0) {
                    if ((uint32)write_menu_memory_947c0(src[2], &request_payload_buffer_v1003, value_91))
                        goto LABEL_106;
                    write_file_atomically_3 = *(uint32 *)buffer_4;
                }
                goto LABEL_411;
            }
            write_file_atomically_3 = -*__error();
        } else {
            if ((uint32)read_menu_memory_908c0(src[2], &request_payload_buffer_v1003, value_67))
                goto LABEL_106;
            value_91 = HIGH32(src[3]);
            write_file_atomically_3 = ((int64 (*)())write_file_atomically_93410)(filename, &request_payload_buffer_v1003);
        }
        *(uint32 *)buffer_4 = write_file_atomically_3;
    LABEL_411:
        value_8 = write_file_atomically_3 == 0;
        LOW8(write_file_atomically_3) = BYTE4(src[0]);
        if (value_8 && (uint32)(HIGH32(src[0]) - 1) < 2) {
            handle_outfits_file_request_2 = handle_outfits_file_request_a5040(value_91, HIGH32(src[0]) == 2);
            LOW8(write_file_atomically_3) = BYTE4(src[0]);
            if (handle_outfits_file_request_2) {
                log_printf_7eef0("helper: outfits.json export FAILED, errno %d (outfits.cfg op %u succeeded)",
                                 -handle_outfits_file_request_2, HIGH32(src[0]));
                LOW8(write_file_atomically_3) = BYTE4(src[0]);
            }
        }
        goto LABEL_414;
    }
LABEL_107:
    serve_emote_requests_2 = serve_emote_requests_87120();
    serve_data_file_pages_2 = serve_data_file_pages_914a0();
    *(uint32 *)buffer_3 = 0;
    LOW32(text_34) = vipatch_applied_mask_v1003;
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_4 = copy_game_memory_direct_944a0((void *)0x9200000840LL, (uint32)buffer_3, 4, 0);
    else
        game_memory_direct_4 = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0x840u, buffer_3, 4);
    value_27 = -1;
    if (game_memory_direct_4)
        goto LABEL_127;
    value_28 = *(uint32 *)buffer_3;
    value_27 = 0;
    value_29 = *(uint32 *)buffer_3 & 0x5FFFFFF | 0x2000000;
    *(uint32 *)buffer_3 &= 0x3FFFFFu;
    value_90 = value_29;
    if (is_menu_service_allowed_v1003 != 1)
        goto LABEL_127;
    value_30 = 0;
    *(uint32 *)buffer_4 = 0;
    if (value_28 >= 0 && value_29 != vipatch_config_mask_v1003) {
        is_direct_memory_access_enabled_v1003_2 = is_direct_memory_access_enabled_v1003
                                                      ? copy_game_memory_direct_944a0((void *)0x920000083CLL, (uint32)buffer_4, 4, 0)
                                                      : read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0x83Cu, buffer_4, 4);
        value_30 = 0;
        if (!is_direct_memory_access_enabled_v1003_2 && *(uint32 *)buffer_4 == 1) {
            if (value_90 == helper_requests_int_4df0600 && code_toggle_address_v1003) {
                clock_gettime(4, src);
                if (1000LL * src[0] + src[1] / 0xF4240uLL - code_toggle_address_v1003 >= 0x5DC) {
                    code_toggle_address_v1003 = 0;
                    save_vipatch_config_93510(value_90);
                    value_27 = -1;
                    if ((uint32)write_menu_memory_947c0(0x920000084CLL, &value_90, 4u))
                        goto LABEL_127;
                }
                goto LABEL_126;
            }
            helper_requests_int_4df0600 = value_90;
            clock_gettime(4, src);
            value_30 = (1000LL * src[0] + src[1] / 0xF4240uLL) | 1;
        }
    }
    code_toggle_address_v1003 = value_30;
LABEL_126:
    value_27 = 0;
    if (is_game_code_locked_v1003)
        goto LABEL_127;
    requested_patch_mask_v1003 &= *(uint32 *)buffer_3 & 0xFFC039FF;
    current_vipatch_applied_mask_v1003 = vipatch_applied_mask_v1003;
    *(uint32 *)buffer_3 = *(uint32 *)buffer_3 & 0xFFC039FF ^ requested_patch_mask_v1003;
    if (*(uint32 *)buffer_3 == vipatch_applied_mask_v1003 || ps5debug_reconnect_tries_v1003 > 2)
        goto LABEL_127;
    current_ps5debug_socket_v1003 = ps5debug_socket_v1003;
    if (ps5debug_socket_v1003 < 0) {
        if (connect_ps5debug_7f570()) {
            value_27 = 0;
            log_printf_7eef0("code toggle: ps5debug reconnect failed (try %d of 3)", ++ps5debug_reconnect_tries_v1003);
            close(ps5debug_socket_v1003);
            ps5debug_socket_v1003 = -1;
            goto LABEL_127;
        }
        current_vipatch_applied_mask_v1003 = vipatch_applied_mask_v1003;
        text_11 = "reconnected";
        current_ps5debug_socket_v1003_2 = current_ps5debug_socket_v1003;
        LOW32(text_33) = value_14;
    } else {
        current_ps5debug_socket_v1003_2 = ps5debug_socket_v1003;
        LOW32(text_33) = value_14;
        text_11 = "helper connection";
    }
    pointer_4 = &helper_requests_pointer_a37df0;
    value_51 = 0;
    LOW32(filename) = serve_data_file_pages_2;
    do {
        value_52 = current_vipatch_applied_mask_v1003 ^ *(uint32 *)buffer_3;
        if (_bittest(&value_52, value_51)) {
            value_53 = 1 << value_51;
            if (((1 << value_51) & *(uint32 *)buffer_3) == 0) {
                text_12 = "left as another tool set it";
                if ((value_53 & vipatch_failed_mask_v1003) == 0) {
                    apply_vipatch_2 = apply_vipatch_86d50(value_51, 0);
                    if (apply_vipatch_2 > 1) {
                        ++ps5debug_reconnect_tries_v1003;
                        text_12 = "write FAILED";
                        if (apply_vipatch_2 == 2)
                            text_12 = "other bytes there, not touched";
                        goto LABEL_202;
                    }
                    text_12 = "write FAILED";
                    if (apply_vipatch_2 == 1)
                        text_12 = "left as another tool set it";
                    value_8 = apply_vipatch_2 == 0;
                    current_vipatch_applied_mask_v1003 = vipatch_applied_mask_v1003;
                    if (value_8)
                        text_12 = "written";
                }
                vipatch_applied_mask_v1003 = value_53 ^ current_vipatch_applied_mask_v1003;
            LABEL_202:
                log_printf_7eef0("code toggle %s %s at 0x%lx via ps5debug (%s): %s", (char *)*(pointer_4 - 2), "off",
                                 **pointer_4 + game_image_base_v1003, text_11, text_12);
                current_vipatch_applied_mask_v1003 = vipatch_applied_mask_v1003;
            }
        }
        ++value_51;
        pointer_4 += 6;
    } while (value_51 != 22);
    pointer_5 = &helper_requests_pointer_a37df0;
    for (i = 0; i != 22; ++i) {
        value_54 = current_vipatch_applied_mask_v1003 ^ *(uint32 *)buffer_3;
        if (_bittest(&value_54, i)) {
            value_55 = 1 << i;
            if (((1 << i) & *(uint32 *)buffer_3) != 0) {
                apply_vipatch_3 = apply_vipatch_86d50(i, 1);
                if (apply_vipatch_3) {
                    if (apply_vipatch_3 == 1) {
                        vipatch_failed_mask_v1003 |= value_55;
                        vipatch_applied_mask_v1003 ^= value_55;
                        text_13 = "already there (another tool)";
                    } else if (apply_vipatch_3 == 2) {
                        requested_patch_mask_v1003 |= value_55;
                        text_13 = "other bytes there, not touched";
                    } else {
                        ++ps5debug_reconnect_tries_v1003;
                        text_13 = "write FAILED";
                    }
                } else {
                    vipatch_applied_mask_v1003 ^= value_55;
                    text_13 = "written";
                }
                log_printf_7eef0("code toggle %s %s at 0x%lx via ps5debug (%s): %s", (char *)*(pointer_5 - 2), "on",
                                 **pointer_5 + game_image_base_v1003, text_11, text_13);
                current_vipatch_applied_mask_v1003 = vipatch_applied_mask_v1003;
            }
        }
        pointer_5 += 6;
    }
    serve_data_file_pages_2 = (int)filename;
    value_14 = (int)text_33;
    if ((((uint16)current_vipatch_applied_mask_v1003 ^ (uint16)text_34) & 0x600) == 0)
        goto LABEL_251;
    value_56 = 2;
    if ((current_vipatch_applied_mask_v1003 & 0x400) == 0)
        value_56 = int_44a06e0;
    value_57 = 1;
    if ((current_vipatch_applied_mask_v1003 & 0x200) == 0)
        value_57 = value_56;
    LOW32(src[0]) = value_57;
    is_direct_memory_access_enabled_v1003_3 = is_direct_memory_access_enabled_v1003
                                                  ? copy_game_memory_direct_944a0((void *)0x9200000848LL, (uint32)src, 4, 1)
                                                  : write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x848u, src, 4);
    value_27 = -1;
    if (!is_direct_memory_access_enabled_v1003_3) {
    LABEL_251:
        if (current_ps5debug_socket_v1003_2 < 0) {
            close(ps5debug_socket_v1003);
            ps5debug_reconnect_tries_v1003_2 = ps5debug_reconnect_tries_v1003;
            ps5debug_socket_v1003 = -1;
            is_ps5debug_broken_v1003 = 0;
        } else {
            ps5debug_reconnect_tries_v1003_2 = ps5debug_reconnect_tries_v1003;
            if (is_ps5debug_broken_v1003 == 1) {
                value_27 = 0;
                ++ps5debug_reconnect_tries_v1003;
                goto LABEL_127;
            }
        }
        if (ps5debug_reconnect_tries_v1003_2 >= 3)
            log_line_7ede0("code toggle: giving up for this session");
        value_27 = -((uint32)write_menu_memory_947c0(0x9200000844LL, &vipatch_applied_mask_v1003, 4u) != 0);
    }
LABEL_127:
    LOW32(src[0]) = 0;
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_5 = copy_game_memory_direct_944a0((void *)0x9200003FD8LL, (uint32)src, 4, 0);
    else
        game_memory_direct_5 = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0x3FD8u, src, 4);
    value_31 = value_14 | serve_emote_requests_2;
    value_32 = -1;
    if (game_memory_direct_5)
        goto LABEL_131;
    value_36 = LOW32(src[0]) == 1;
    value_32 = 0;
    LOW32(src[0]) = value_36;
    if (is_menu_service_allowed_v1003 != 1 || (is_game_code_locked_v1003 & 1) != 0 || code_toggle_value_v1003 == value_36 ||
        code_toggle_tries_v1003 > 2)
        goto LABEL_131;
    LOW32(text_34) = ps5debug_socket_v1003;
    if (ps5debug_socket_v1003 >= 0)
        goto LABEL_140;
    if (connect_ps5debug_7f570()) {
        ++code_toggle_tries_v1003;
        close(ps5debug_socket_v1003);
        ps5debug_socket_v1003 = -1;
        goto LABEL_131;
    }
    value_36 = src[0];
LABEL_140:
    value_37 = value_36 == 0;
    value_38 = value_36 != 0;
    value_39 = 96 * (uint32)(value_36 == 0);
    patch_game_code_2 = patch_game_code_85c50(*(uint64 *)((char *)&helper_requests_data_a39450 + value_39) + game_image_base_v1003,
                                              *(uint64 *)((char *)&helper_requests_data_a39450 + 8 * value_37 + value_39 + 16),
                                              *(uint64 *)((char *)&helper_requests_data_a39450 + 8 * value_38 + value_39 + 16),
                                              *(uint32 *)((char *)&helper_requests_data_a39450 + value_39 + 8));
    value_40 = src[0];
    value_41 = 0;
    if (patch_game_code_2 < 0) {
        value_58 = 0;
        value_59 = 0;
        goto LABEL_303;
    }
    if (LOW32(src[0]) == 0 || patch_game_code_2 != 2) {
        LOW32(filename) = patch_game_code_2;
        text_14 = (char *)&helper_requests_data_a39450 + 32 * (uint32)(LOW32(src[0]) == 0);
        patch_game_code_3 =
            patch_game_code_85c50(*((uint64 *)text_14 + 4) + game_image_base_v1003, *(uint64 *)&text_14[8 * (LOW32(src[0]) == 0) + 48],
                                  *(uint64 *)&text_14[8 * (LOW32(src[0]) != 0) + 48], *((uint32 *)text_14 + 10));
        value_40 = src[0];
        if (patch_game_code_3 < 0) {
            value_59 = 1;
            value_58 = 1;
        } else {
            if (LOW32(src[0]) != 0 && patch_game_code_3 == 2) {
                value_58 = 1;
                value_59 = 1;
            LABEL_243:
                value_42 = 2;
                goto LABEL_306;
            }
            text_15 = (char *)&helper_requests_data_a39450 + (uint32)(32 * (((LOW32(src[0]) | 0x200000000uLL) - 1) >> 32));
            patch_game_code_4 =
                patch_game_code_85c50(*(uint64 *)text_15 + game_image_base_v1003, *(uint64 *)&text_15[8 * (LOW32(src[0]) == 0) + 16],
                                      *(uint64 *)&text_15[8 * (LOW32(src[0]) != 0) + 16], *((uint32 *)text_15 + 2));
            value_40 = src[0];
            if (patch_game_code_4 < 0) {
                patch_game_code_2 = (int)filename;
                value_58 = 2;
                value_41 = 0;
                value_59 = 2;
                goto LABEL_303;
            }
            value_58 = 2;
            value_42 = 2;
            if (LOW32(src[0]) != 0 && patch_game_code_4 == 2) {
                value_59 = 2;
                goto LABEL_306;
            }
            text_18 = (char *)&helper_requests_data_a39450 + 96 * (uint32)(LOW32(src[0]) != 0);
            patch_game_code_5 =
                patch_game_code_85c50(*(uint64 *)text_18 + game_image_base_v1003, *(uint64 *)&text_18[8 * (LOW32(src[0]) == 0) + 16],
                                      *(uint64 *)&text_18[8 * (LOW32(src[0]) != 0) + 16], *((uint32 *)text_18 + 2));
            value_40 = src[0];
            if (patch_game_code_5 >= 0) {
                if (LOW32(src[0]) == 0 || patch_game_code_5 != 2) {
                    text_16 = "on";
                    code_toggle_value_v1003 = src[0];
                    text_17 = "done";
                    value_42 = patch_game_code_5;
                    if (!LOW32(src[0]))
                        text_16 = "off";
                    value_41 = 4;
                    goto LABEL_311;
                }
                value_58 = 3;
                value_59 = 3;
                goto LABEL_243;
            }
            value_59 = 3;
            value_58 = 3;
        }
        patch_game_code_2 = (int)filename;
        value_41 = 0;
    LABEL_303:
        value_42 = -1;
        value_43 = value_40 == 0;
        if (value_43) {
            value_41 = value_59;
            goto LABEL_309;
        }
        if (patch_game_code_2 < 0)
            goto LABEL_309;
    LABEL_306:
        LOW32(filename) = serve_data_file_pages_2;
        value_64 = value_58 + 1;
        LOW32(text_33) = value_42;
        pointer_7 = (uint64 *)((char *)&helper_requests_data_a39450 + (uint32)(32 * value_58) - 8);
        do {
            patch_game_code_85c50(*(pointer_7 - 3) + game_image_base_v1003, *pointer_7, *(pointer_7 - 1), *((uint32 *)pointer_7 - 4));
            --value_64;
            pointer_7 -= 4;
        } while (value_64 > 1);
        serve_data_file_pages_2 = (int)filename;
        value_42 = (int)text_33;
        value_41 = value_59;
        value_43 = LOW32(src[0]) == 0;
        goto LABEL_309;
    }
    value_42 = 2;
    value_41 = 0;
    value_43 = 0;
LABEL_309:
    ++code_toggle_tries_v1003;
    value_8 = !value_43;
    text_16 = "on";
    text_17 = "FAILED, nothing changed";
    if (!value_8) {
        text_16 = "off";
        text_17 = "FAILED, tried again";
    }
LABEL_311:
    log_printf_7eef0("No altitude & map limit %s: %s (piece %d of %d, %d)", text_16, text_17, value_41, 4, value_42);
    if ((int)text_34 < 0) {
        close(ps5debug_socket_v1003);
        ps5debug_socket_v1003 = -1;
        is_ps5debug_broken_v1003 = 0;
    }
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_10 = copy_game_memory_direct_944a0((void *)0x9200003FDCLL, (uint32)&code_toggle_value_v1003, 4, 1);
    else
        game_memory_direct_10 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x3FDCu, &code_toggle_value_v1003, 4);
    value_32 = -(game_memory_direct_10 != 0);
LABEL_131:
    text_8 = (char *)src;
    LOW32(text_34) = value_32;
    value_33 = serve_data_file_pages_2 | value_31;
    clock_gettime(4, src);
    value_34 = 0;
    value_35 = 0x431BDE82D7B634DBLL;
    if (src[1] / 0xF4240uLL >= helper_requests_long_4df0620) {
        helper_requests_long_4df0620 = src[1] / 0xF4240uLL + 500;
        if (!helper_requests_byte_4df0648) {
            pthread_mutex_lock(&game_memory_lock_v1003);
            dlopen_2 = dlopen("libkernel_sys.sprx", 1);
            pthread_mutex_unlock(&game_memory_lock_v1003);
            helper_requests_byte_4df0648 = 1;
            if (dlopen_2) {
                loader_symbol_a_v1003 = (int64 (*)(uint64, uint64, uint64, double))dlsym(dlopen_2, "sceKernelGetCpuTemperature");
                loader_symbol_b_v1003 = (int64 (*)(uint64, uint64, uint64, double))dlsym(dlopen_2, "sceKernelGetSocSensorTemperature");
                dlsym_2 = dlsym(dlopen_2, "sceKernelGetCurrentFanDuty");
                loader_module_handle_v1003 = (int64 (*)(uint64, uint64, uint64, double))dlsym_2;
            } else {
                dlsym_2 = loader_module_handle_v1003;
            }
            text_9 = "ok";
            text_8 = "ok";
            text_10 = "ok";
            if (!loader_symbol_a_v1003)
                text_8 = "MISSING";
            if (!loader_symbol_b_v1003)
                text_10 = "MISSING";
            if (!dlsym_2)
                text_9 = "MISSING";
            log_printf_7eef0("helper: sensor functions: cpu %s, soc %s, fan %s", text_8, text_10, text_9);
        }
        request_reply_header_v1003 = 827216712;
        ++helper_requests_int_4df062c;
        value_44 = -2;
        value_45 = -2;
        *(uint32 *)buffer_3 = -1000;
        value_90 = -1000;
        buffer_4[0] = -1;
        memset(src, 0, 32);
        if (loader_symbol_a_v1003)
            value_45 = loader_symbol_a_v1003(buffer_3, text_8, value_35, 0.0);
        request_reply_field_a_v1003 = value_45;
        if (loader_symbol_b_v1003)
            value_44 = loader_symbol_b_v1003(0, &value_90, value_35, 0.0);
        request_reply_field_b_v1003 = value_44;
        if (loader_module_handle_v1003)
            value_46 = loader_module_handle_v1003(buffer_4, src, value_35, 0.0);
        else
            value_46 = -2;
        helper_requests_int_4df0644 = value_46;
        current_request_reply_field_a_v1003 = request_reply_field_a_v1003;
        if (!request_reply_field_a_v1003) {
            current_request_reply_field_a_v1003 = 0;
            if ((uint32)(*(uint32 *)buffer_3 - 131) <= 0xFFFFFF7D) {
                current_request_reply_field_a_v1003 = -1;
                request_reply_field_a_v1003 = -1;
            }
        }
        current_request_reply_field_b_v1003 = request_reply_field_b_v1003;
        if (!request_reply_field_b_v1003) {
            current_request_reply_field_b_v1003 = 0;
            if ((uint32)(value_90 - 131) <= 0xFFFFFF7D) {
                current_request_reply_field_b_v1003 = -1;
                request_reply_field_b_v1003 = -1;
            }
        }
        if (value_46 == 0 && buffer_4[0] >= 0x401u) {
            value_46 = -1;
            helper_requests_int_4df0644 = -1;
        }
        helper_requests_int_4df0630 = *(uint32 *)buffer_3;
        helper_requests_int_4df0634 = value_90;
        helper_requests_int_4df0638 = buffer_4[0];
        if (current_request_reply_field_a_v1003 != helper_requests_int_35f9370 ||
            current_request_reply_field_b_v1003 != helper_requests_int_35f9374 || value_46 != helper_requests_int_35f9378) {
            helper_requests_int_35f9378 = value_46;
            helper_requests_int_35f9370 = current_request_reply_field_a_v1003;
            helper_requests_int_35f9374 = current_request_reply_field_b_v1003;
            log_printf_7eef0("helper: sensors cpu %d C (0x%x), soc0 %d C (0x%x), fan duty %u/1024 (0x%x)", *(uint32 *)buffer_3,
                             current_request_reply_field_a_v1003, value_90, current_request_reply_field_b_v1003, buffer_4[0], value_46);
        }
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct_6 =
                copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1824), (uint32)&request_reply_header_v1003, 32, 1);
        else
            game_memory_direct_6 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1824,
                                                           &request_reply_header_v1003, 32);
        value_34 = -(game_memory_direct_6 != 0);
    }
    value_47 = value_27 | value_33;
    current_menu_mailbox_address_v1003_2 = menu_mailbox_address_v1003;
    if (!helper_requests_byte_4df0668) {
        helper_requests_byte_4df0668 = 1;
        pointer_1 = fopen("/data/leonida/web_probe.txt", "r");
        if (pointer_1) {
            pointer_2 = pointer_1;
            memset(&long_4df0670, 0, 0x428u);
            current_web_request_url_v1003 = &web_request_url_v1003;
            web_request_limits_v1003 = 0x100100000LL;
            *((uint8 *)&long_4df0670 + fread(&web_request_url_v1003, 1u, 0x3FFu, pointer_2) + 40) = 0;
            while (1) {
                if (*current_web_request_url_v1003 == 13) {
                    *current_web_request_url_v1003 = 10;
                } else if (!*current_web_request_url_v1003) {
                    fclose(pointer_2);
                    log_printf_7eef0("web: probe of the URLs in /data/leonida/web_probe.txt (one a line)");
                    pthread_attr_init(src);
                    pthread_attr_setstacksize(src, 0x100000u);
                    is_web_fetch_done_v1003 = 0;
                    is_web_fetch_started_v1003 = 1;
                    is_web_fetch_cancelled_v1003 = 0;
                    value_48 = pthread_create(&long_4df0670, src, (void *(*)(void *))web_fetch_thread_b0240, 0);
                    pthread_attr_destroy(src);
                    if (value_48) {
                        is_web_fetch_started_v1003 = 0;
                        log_line_7ede0("web: probe thread not started");
                    }
                    break;
                }
                ++current_web_request_url_v1003;
            }
        }
    }
    value_49 = (uint32)text_34 | value_47;
    pointer_3 = (void *)(current_menu_mailbox_address_v1003_2 + 1856);
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct_7 =
            copy_game_memory_direct_944a0((void *)(current_menu_mailbox_address_v1003_2 + 1856), (uint32)buffer_3, 40, 0);
    else
        game_memory_direct_7 =
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)current_menu_mailbox_address_v1003_2 + 1856, buffer_3, 40);
    game_memory_direct_8 = game_memory_direct_7;
    value_50 = value_34 | value_49;
    publish_web_result_2 = 0;
    if (game_memory_direct_8 || *(uint32 *)buffer_3 != 826431304)
        return publish_web_result_2 | value_50 | (uint32)service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
    if (!is_web_fetch_started_v1003 || !is_web_fetch_done_v1003)
        goto LABEL_425;
    pthread_join(long_4df0670, 0);
    is_web_fetch_started_v1003 = 0;
    LOW32(src[0]) = 0;
    current_web_fetch_result_v1003 = web_fetch_result_v1003;
    if (HIGH32(web_request_limits_v1003)) {
        log_line_7ede0("web: probe done");
        goto LABEL_262;
    }
    if (*(uint32 *)&buffer_3[8] != web_request_id_v1003 || (buffer_3[8] & 1) != 0 || web_fetch_result_v1003 == -100)
        goto LABEL_262;
    current_menu_mailbox_address_v1003_3 = current_menu_mailbox_address_v1003_2;
    current_web_page_size_v1003 = 0;
    text_34 = "error";
    if (!web_fetch_result_v1003) {
        current_web_fetch_result_v1003 = -10;
        if (*(uint64 *)&buffer_3[16] >= 0x10000u && *(uint32 *)&buffer_3[24] >= (uint32)web_page_size_v1003 &&
            !(uint32)read_menu_memory_908c0(*(int64 *)&buffer_3[16], src, 4u) && LOW32(src[0]) == 1364346199) {
            if (!(uint32)write_game_memory_paged_b00a0(*(int64 *)&buffer_3[16], web_page_buffer_v1003, web_page_size_v1003)) {
                current_web_page_size_v1003 = web_page_size_v1003;
                current_web_fetch_result_v1003 = 0;
                text_34 = "ok";
                goto LABEL_216;
            }
        LABEL_217:
            publish_web_result_2 = -1;
            return publish_web_result_2 | value_50 | (uint32)service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
        }
    }
LABEL_216:
    if ((uint32)publish_web_result_b0140(pointer_3, *(int *)&buffer_3[8], current_web_fetch_result_v1003, current_web_page_size_v1003))
        goto LABEL_217;
    log_printf_7eef0("web: request %u answered: %s %d (system 0x%x), %u bytes", *(uint32 *)&buffer_3[8], text_34,
                     current_web_fetch_result_v1003, web_fetch_system_error_v1003, current_web_page_size_v1003);
    current_menu_mailbox_address_v1003_2 = current_menu_mailbox_address_v1003_3;
LABEL_262:
    helper_request_descriptor_v1003 = -1;
    is_direct_memory_access_enabled_v1003_4 =
        is_direct_memory_access_enabled_v1003
            ? copy_game_memory_direct_944a0(pointer_3, (uint32)buffer_3, 40, 0)
            : read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_3, buffer_3, 40);
    is_direct_memory_access_enabled_v1003_5 = is_direct_memory_access_enabled_v1003_4;
    publish_web_result_2 = -1;
    if (!is_direct_memory_access_enabled_v1003_5) {
    LABEL_425:
        if (is_web_fetch_started_v1003 ||
            (value_60 = *(uint32 *)&buffer_3[8], (*(uint32 *)&buffer_3[8] == *(uint32 *)&buffer_3[12]) | buffer_3[8] & 1)) {
            if (is_web_fetch_started_v1003) {
                if (!HIGH32(web_request_limits_v1003) && *(uint32 *)&buffer_3[8] != web_request_id_v1003 && !is_web_fetch_cancelled_v1003) {
                    is_web_fetch_cancelled_v1003 = 1;
                    if (web_fetch_connection_id_v1003 >= 0 && *(uint64 *)&ymmword_4DF0B58.m256_f32[4] != 0)
                        (*(void (**)(void))&ymmword_4DF0B58.m256_f32[4])();
                }
            }
            goto LABEL_276;
        }
        value_90 = 0;
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct_9 = copy_game_memory_direct_944a0(pointer_3, (uint32)buffer_3, 40, 0);
        else
            game_memory_direct_9 = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_3, buffer_3, 40);
        if (!game_memory_direct_9 && *(uint32 *)&buffer_3[8] == value_60) {
            value_61 = 0;
            value_62 = *(uint64 *)&buffer_3[16];
            if (*(uint32 *)&buffer_3[4] != 1 || *(uint64 *)&buffer_3[16] < 0x10000u || *(uint32 *)&buffer_3[24] < 0x10000u ||
                (menu_memory_2 = read_menu_memory_908c0(*(int64 *)&buffer_3[16], &value_90, 4u), value_61 = value_90,
                 value_62 = *(uint64 *)&buffer_3[16], menu_memory_2 | value_90 ^ 0x51524557)) {
            LABEL_294:
                log_printf_7eef0("web: request %u refused (op %u, block 0x%lx, cap %u, magic 0x%x)", value_60, *(uint32 *)&buffer_3[4],
                                 value_62, *(uint32 *)&buffer_3[24], value_61);
                value_63 = -1;
            } else {
                if ((uint32)read_menu_memory_908c0(*(int64 *)&buffer_3[16], src, 0x408u)) {
                    value_62 = *(uint64 *)&buffer_3[16];
                    value_61 = value_90;
                    goto LABEL_294;
                }
                HIGH8(src[128]) = 0;
                memcpy(&web_request_url_v1003, &src[1], 0x400u);
                web_request_id_v1003 = value_60;
                web_request_type_v1003 = HIGH32(src[0]);
                web_request_limits_v1003 = *(uint32 *)&buffer_3[24];
                thread_b0010 = start_web_fetch_thread_b0010();
                value_63 = -10;
                if (!thread_b0010) {
                LABEL_276:
                    current_http_last_status_v1003 = 0;
                    if (is_web_fetch_started_v1003 && !HIGH32(web_request_limits_v1003))
                        current_http_last_status_v1003 = http_last_status_v1003;
                    LOW32(src[0]) = current_http_last_status_v1003;
                    if (current_http_last_status_v1003 != helper_request_descriptor_v1003) {
                        pointer_6 = (void *)(current_menu_mailbox_address_v1003_2 + 1892);
                        helper_request_descriptor_v1003 = current_http_last_status_v1003;
                        is_direct_memory_access_enabled_v1003_6 =
                            is_direct_memory_access_enabled_v1003
                                ? copy_game_memory_direct_944a0(pointer_6, (uint32)src, 4, 1)
                                : write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_6, src, 4);
                        is_direct_memory_access_enabled_v1003_7 = is_direct_memory_access_enabled_v1003_6;
                        publish_web_result_2 = -1;
                        if (is_direct_memory_access_enabled_v1003_7)
                            return publish_web_result_2 | value_50 | (uint32)service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
                    }
                    goto LABEL_296;
                }
            }
            publish_web_result_2 = publish_web_result_b0140(pointer_3, value_60, value_63, 0);
            return publish_web_result_2 | value_50 | (uint32)service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
        }
    LABEL_296:
        publish_web_result_2 = 0;
    }
    return publish_web_result_2 | value_50 | (uint32)service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
}

extern Vec256 ymmword_4460E40;

// Probably: reads the menu's control page and reacts to a flagged condition.
// LEOSTRIP: removed (anti-tamper: hashed the menu in game memory, E-31 C2).
int64 handle_menu_control_page_908f0(void) {
    return 0;
}

// Probably: polls a 64 byte mailbox at a short interval and answers it.
void service_fast_mailbox_90c30(uint64 arg_1) {
    uint64 current_plugin_output_header_v1003, value_6, value_8;
    int64 value_1, current_menu_mailbox_address_v1003, value_2, value_3, value_7, value_9, value_13;
    int value_4, value_5, publish_snapshot_to_plugins_2, publish_snapshot_to_plugins_3, value_10, value_11, value_12, value_14;
    uint8 buffer_1[680];
    uint32 buffer_2[13];

    if (arg_1 >= fast_mailbox_last_time_v1003) {
        current_plugin_output_header_v1003 = plugin_output_header_v1003;
        value_1 = 40;
        current_menu_mailbox_address_v1003 = menu_mailbox_address_v1003;
        value_2 = menu_mailbox_address_v1003 + 1984;
        if (!plugin_output_pending_v1003)
            value_1 = 200;
        value_3 = 4;
        if (arg_1 >= (uint64)plugin_output_header_v1003)
            value_3 = value_1;
        fast_mailbox_last_time_v1003 = arg_1 + value_3;
        if (is_direct_memory_access_enabled_v1003) {
            if ((uint32)copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1984), (uint32)&value_10, 64, 0))
                return;
        } else if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1984, &value_10, 64)) {
            return;
        }
        if (value_10 == 1161909580) {
            if (is_direct_memory_access_enabled_v1003) {
                if ((uint32)copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 12), (uint32)buffer_2, 4, 0))
                    return;
            } else if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 12, buffer_2, 4)) {
                return;
            }
            value_4 = buffer_2[0];
            if (has_fast_mailbox_v1003) {
                if (buffer_2[0] != helper_requests_int_4470f00) {
                    stop_plugin_thread();
                    value_4 = buffer_2[0];
                    plugin_output_pending_v1003 = 0;
                    plugin_output_header_v1003 = 0u;
                    if (value_11 != value_12 && value_14 != buffer_2[0]) {
                        if ((uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1992, &value_11, 4u))
                            return;
                        value_12 = value_11;
                        value_4 = buffer_2[0];
                    }
                }
            }
            value_5 = value_11;
            has_fast_mailbox_v1003 = 1;
            helper_requests_int_4470f00 = value_4;
            if (value_11 != value_12) {
                value_6 = arg_1 + 16;
                if (arg_1 < current_plugin_output_header_v1003)
                    value_6 = arg_1 + 2;
                fast_mailbox_last_time_v1003 = value_6;
                if (!DWORD2(plugin_output_header_v1003)) {
                    if ((uint32)read_menu_memory_908c0(value_2, &value_10, 0x40u) || value_11 != value_5 || value_11 == value_12 ||
                        (uint32)is_in_menu_arena_a1720(value_13, 41012) != 1 ||
                        (uint32)read_menu_memory_908c0(value_13, buffer_1, 0x2A8u)) {
                        return;
                    }
                    helper_requests_int_4470f04 = value_5;
                    helper_requests_long_4470f08 = value_13;
                    DWORD2(plugin_output_header_v1003) = 1;
                    publish_snapshot_to_plugins_2 = publish_snapshot_to_plugins(&value_10, buffer_1, log_line_7ede0);
                    if (publish_snapshot_to_plugins_2) {
                        publish_snapshot_to_plugins_3 = publish_snapshot_to_plugins_2;
                        memset(&plugin_output_buffer_v1003, 0, 0xA034u);
                        helper_requests_int_4471214 = publish_snapshot_to_plugins_3;
                        HIGH32(plugin_output_header_v1003) = 1;
                    }
                }
                if (HIGH32(plugin_output_header_v1003) ||
                    (HIGH32(plugin_output_header_v1003) = take_plugin_output(&plugin_output_buffer_v1003)) != 0) {
                    if (value_11 == helper_requests_int_4470f04 && value_13 == helper_requests_long_4470f08) {
                        if ((uint32)is_in_menu_arena_a1720(value_13, 41012) == 1 &&
                            !(uint32)write_menu_memory_947c0(value_13, &plugin_output_buffer_v1003, 0xA034u) &&
                            !(uint32)write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1992, &value_11, 4u)) {
                            *((uint64 *)&plugin_output_header_v1003 + 1) = 0;
                            value_7 = 40;
                            if (!plugin_output_pending_v1003)
                                value_7 = 150;
                            value_8 = 0;
                            value_9 = 4;
                            if (plugin_output_pending_v1003 != 0 && helper_requests_byte_4471034 != 0)
                                value_8 = arg_1 + 250;
                            else
                                value_9 = value_7;
                            *(uint64 *)&plugin_output_header_v1003 = value_8;
                            fast_mailbox_last_time_v1003 = arg_1 + value_9;
                        }
                    } else {
                        *((uint64 *)&plugin_output_header_v1003 + 1) = 0;
                    }
                }
            }
        }
    }
}

extern Vec256 ymmword_5234620;
extern Vec256 ymmword_5234600;
extern Vec256 ymmword_52345E0;
extern Vec256 ymmword_52345C0;
extern Vec256 ymmword_52345A0;
extern Vec256 ymmword_5234580;
extern Vec256 ymmword_5234560;
extern Vec256 ymmword_5234540;
extern Vec256 ymmword_5234520;
extern Vec256 ymmword_5234500;
extern Vec256 ymmword_52344E0;
extern Vec256 ymmword_52344C0;
extern Vec256 ymmword_52344A0;
extern Vec256 ymmword_5234480;
extern Vec256 ymmword_5234460;
extern Vec256 ymmword_5234440;

// Writes requested pages of built in data files into the game.
int64 serve_data_file_pages_914a0(void) {
    int64 current_menu_mailbox_address_v1003, result, value_7, value_9, value_16, tp, value_23;
    int game_memory_81670, value_1, value_2, is_direct_memory_access_enabled_v1003_2, is_direct_memory_access_enabled_v1003_3, value_4,
        value_5, is_in_menu_arena_a1720_2, game_memory_direct, game_memory_direct_2, game_memory_direct_3, write_menu_memory_2, value_17,
        value_18;
    int value_19, value_22, value_24;
    uint32 value_3, value_6, value_11, value_20, value_21;
    bool value_8, value_13, value_15, value_25;
    uint64 value_10, value_12, value_14, tp_8;
    void *pointer_1;
    void *pointer_2;
    char buffer_1[8];
    uint32 buffer_2[16];
    uint16 buffer_3[18];

    current_menu_mailbox_address_v1003 = menu_mailbox_address_v1003;
    pointer_1 = (void *)(menu_mailbox_address_v1003 + 1184);
    if (is_direct_memory_access_enabled_v1003)
        game_memory_81670 = copy_game_memory_direct_944a0((void *)(menu_mailbox_address_v1003 + 1184), (uint32)&value_17, 128, 0);
    else
        game_memory_81670 =
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)menu_mailbox_address_v1003 + 1184, &value_17, 128);
    value_1 = game_memory_81670;
    result = 0;
    if (!value_1 && value_17 == 827606088) {
        value_2 = value_18;
        if (!((value_18 == value_19) | value_18 & 1)) {
            value_22 = value_18;
            is_direct_memory_access_enabled_v1003_2 =
                is_direct_memory_access_enabled_v1003
                    ? copy_game_memory_direct_944a0(pointer_1, (uint32)&value_17, 128, 0)
                    : read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_1, &value_17, 128);
            is_direct_memory_access_enabled_v1003_3 = is_direct_memory_access_enabled_v1003_2;
            result = 0xFFFFFFFFLL;
            if (!is_direct_memory_access_enabled_v1003_3) {
                result = 0;
                if (value_18 == value_2) {
                    value_3 = value_21;
                    value_4 = -22;
                    value_5 = 0;
                    if (value_20 < 6 && value_21 < 0x11)
                        value_4 = 0;
                    value_25 = value_20 < 6 && value_21 < 0x11;
                    value_24 = value_4;
                    if (!value_25 || value_21 == 0) {
                    LABEL_30:
                        if (value_25) {
                        LABEL_33:
                            if (is_direct_memory_access_enabled_v1003)
                                game_memory_direct_2 = copy_game_memory_direct_944a0((void *)(current_menu_mailbox_address_v1003 + 1212),
                                                                                     (uint32)&value_24, 4, 1);
                            else
                                game_memory_direct_2 = write_game_memory_83b50(
                                    (void *)(uint32)game_process_pid_v1003, (int)current_menu_mailbox_address_v1003 + 1212, &value_24, 4);
                            game_memory_direct_3 = game_memory_direct_2;
                            result = 0xFFFFFFFFLL;
                            if (!game_memory_direct_3) {
                                write_menu_memory_2 = write_menu_memory_947c0(current_menu_mailbox_address_v1003 + 1192, &value_22, 4u);
                                result = 0xFFFFFFFFLL;
                                if (!write_menu_memory_2) {
                                    clock_gettime(4, &tp);
                                    next_service_at_v1003 = 1000 * tp + tp_8 / 0xF4240 + 3000;
                                    return 0;
                                }
                            }
                            return result;
                        }
                        value_6 = value_20;
                        value_5 = 0;
                    LABEL_32:
                        log_printf_7eef0("helper: data file %u: %u pages, #%u page %u slot %u base 0x%lx: refused", value_6, value_3,
                                         value_5, buffer_2[value_5], (uint16)buffer_3[value_5], *(uint64 *)buffer_1);
                        goto LABEL_33;
                    }
                    value_6 = value_20;
                    value_7 = buffer_3[0] << 9;
                    value_8 = __CFADD__(*(uint64 *)buffer_1, value_7);
                    pointer_2 = (void *)(*(uint64 *)buffer_1 + value_7);
                    if (value_8) {
                    LABEL_16:
                        value_24 = -22;
                        goto LABEL_32;
                    }
                    value_9 = 0;
                    value_10 = (&pointer_a378f0)[3 * value_20 + 2] - (&pointer_a378f0)[3 * value_20 + 1];
                    value_11 = buffer_2[0];
                    while (1) {
                        value_23 = value_9;
                        value_12 = (uint64)value_11 << 9;
                        is_in_menu_arena_a1720_2 = is_in_menu_arena_a1720(pointer_2, 512);
                        result = 0xFFFFFFFFLL;
                        if (is_in_menu_arena_a1720_2 < 0)
                            break;
                        value_6 = value_20;
                        if (!is_in_menu_arena_a1720_2 || (value_13 = value_10 <= value_12, value_14 = value_10 - value_12, value_13)) {
                            value_3 = value_21;
                            value_5 = value_23;
                            goto LABEL_16;
                        }
                        if (value_14 >= 0x200)
                            value_14 = 512;
                        *(uint128 *)ymmword_5234620.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234620.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234600.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234600.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52345E0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52345E0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52345C0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52345C0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52345A0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52345A0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234580.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234580.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234560.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234560.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234540.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234540.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234520.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234520.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234500.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234500.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52344E0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52344E0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52344C0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52344C0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52344A0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52344A0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234480.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234480.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234460.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234460.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_5234440.m256_f32 = 0u;
                        *(uint128 *)&ymmword_5234440.m256_f32[4] = 0u;
                        memcpy(&data_file_page_header_v1003, &(&pointer_a378f0)[3 * value_20 + 1][value_12], value_14);
                        if (is_direct_memory_access_enabled_v1003)
                            game_memory_direct = copy_game_memory_direct_944a0(pointer_2, (uint32)&data_file_page_header_v1003, 512, 1);
                        else
                            game_memory_direct = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_2,
                                                                         &data_file_page_header_v1003, 512);
                        value_15 = game_memory_direct == 0;
                        result = 0xFFFFFFFFLL;
                        if (!value_15)
                            return result;
                        value_3 = value_21;
                        if ((int)value_23 + 1 >= value_21)
                            goto LABEL_30;
                        value_6 = value_20;
                        value_16 = (uint16)buffer_3[value_23 + 1] << 9;
                        value_10 = (&pointer_a378f0)[3 * value_20 + 2] - (&pointer_a378f0)[3 * value_20 + 1];
                        value_8 = __CFADD__(*(uint64 *)buffer_1, value_16);
                        pointer_2 = (void *)(*(uint64 *)buffer_1 + value_16);
                        value_11 = buffer_2[value_23 + 1];
                        value_5 = value_23 + 1;
                        value_9 = value_23 + 1;
                        if (value_8)
                            goto LABEL_16;
                    }
                }
            }
        }
    }
    return result;
}

// Checks that a range lies inside a tagged arena block of the menu.
int64 is_in_menu_arena_a1720(uint64 arg_1, int64 arg_2) {
    int game_memory_81670, value_1, game_memory_direct, game_memory_direct_2;
    int64 result, value_4, value_6;
    bool value_2, value_3;
    uint64 value_5;
    int128 wide_1, wide_2;
    char *text_1;
    void *buffer_1[4];

    buffer_1[0] = 0;
    wide_1 = 0u;
    wide_2 = 0u;
    if (is_direct_memory_access_enabled_v1003)
        game_memory_81670 = copy_game_memory_direct_944a0((void *)0x9200000020LL, (uint32)&wide_1, 16, 0);
    else
        game_memory_81670 = read_game_memory_81670((void *)game_process_pid_v1003, 0x20u, &wide_1, 16);
    value_1 = game_memory_81670;
    result = 0xFFFFFFFFLL;
    if (value_1)
        return result;
    result = 0;
    text_1 = (char *)(arg_1 + arg_2);
    if (__CFADD__(arg_1, arg_2))
        return result;
    if (arg_1 >= (uint64)wide_1) {
        result = 1;
        if ((uint64)text_1 <= *((uint64 *)&wide_1 + 1) + (uint64)wide_1)
            return result;
    }
    if (!is_direct_memory_access_enabled_v1003) {
        if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, 0x728u, &value_4, 24))
            goto LABEL_16;
    LABEL_12:
        if (value_4 == 0x3150454B4B434150LL && value_5 >= 0x10000 && arg_1 >= value_5) {
            result = 1;
            if ((uint64)text_1 <= value_6 + value_5)
                return result;
        }
        goto LABEL_16;
    }
    if (!(uint32)copy_game_memory_direct_944a0((void *)0x9200000728LL, (uint32)&value_4, 24, 0))
        goto LABEL_12;
LABEL_16:
    if (is_direct_memory_access_enabled_v1003)
        game_memory_direct = copy_game_memory_direct_944a0((void *)0x9200000700LL, (uint32)buffer_1, 8, 0);
    else
        game_memory_direct = read_game_memory_81670((void *)game_process_pid_v1003, 0x700u, buffer_1, 8);
    value_2 = game_memory_direct == 0 && buffer_1[0] != 0;
    result = 0;
    if (value_2) {
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct_2 = copy_game_memory_direct_944a0(buffer_1[0], (uint32)&wide_2, 16, 0);
        else
            game_memory_direct_2 = read_game_memory_81670((void *)game_process_pid_v1003, (uint32)buffer_1[0], &wide_2, 16);
        value_3 = game_memory_direct_2 == 0;
        result = 0;
        if (value_3 && (uint64)wide_2 == 0x31414E5241454CLL && (char *)buffer_1[0] + *((uint64 *)&wide_2 + 1) > buffer_1[0] &&
            (void *)arg_1 >= (char *)buffer_1[0] + 64)
            return text_1 <= (char *)buffer_1[0] + *((uint64 *)&wide_2 + 1);
    }
    return result;
}

// Checks that a range lies inside the area described by a tagged header.
int64 is_in_menu_package_area_a1920(uint64 arg_1, uint32 arg_2) {
    int game_memory_81670, value_1, value_5;
    int64 result;
    int64 value_2;
    uint64 value_3;
    uint32 value_4;

    if (is_direct_memory_access_enabled_v1003)
        game_memory_81670 = copy_game_memory_direct_944a0((void *)0x9200000710LL, (uint32)&value_2, 24, 0);
    else
        game_memory_81670 = read_game_memory_81670((void *)game_process_pid_v1003, 0x710u, &value_2, 24);
    value_1 = game_memory_81670;
    result = 0;
    if (!value_1 && value_2 == 0x31564B504D454CLL && !value_5 && value_3 >= 0x10000 && arg_1 >= value_3 && !__CFADD__(arg_2, arg_1))
        return arg_2 + arg_1 <= value_4 + value_3;
    return result;
}

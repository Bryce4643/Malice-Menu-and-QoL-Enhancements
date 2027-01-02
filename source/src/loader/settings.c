// ============================================================================
//  Settings
//  Reads and saves config.json, the theme, online privacy and VI-Patch
//  settings, with a crash guard.
//
//  In this file:
//    Menu Config                                  5
//    Patch Settings                               4
//    Built Again For Game 1.003.001               9
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Config
// ============================================================================

// Reads the saved theme file and formats the theme and variant names.
int read_saved_theme_name(void) {
    int value_1, value_5, value_7, ptr_, value_9;
    int64 value_2, value_3, value_4, value_6;
    uint32 value_8;
    uint8 value_10, value_11;
    void *pointer_1;
    void *pointer_2;
    uint8 buffer_1[198];

    pointer_1 = fopen("/data/leonida/config/theme.cfg", "rb");
    if (!pointer_1)
        goto LABEL_15;
    pointer_2 = pointer_1;
    value_1 = fread(&ptr_, 1u, 0x200u, pointer_1);
    fclose(pointer_2);
    if (value_1 < 12)
        goto LABEL_15;
    value_2 = 0;
    if (ptr_ != 826823756 || (uint16)value_8 != 1 || value_8 < 0xC80000)
        goto LABEL_16;
    value_3 = HIGH16(value_8);
    value_4 = 0;
    if ((int)value_3 - 1 >= (uint32)(value_1 - 12))
        return snprintf(loaded_version_or_theme_name, 0x20u, "%s + %s", &settings_data_b00c20[9 * value_2], &aRight[6 * value_4]);
    value_5 = -2128831035;
    value_6 = 0;
    do {
        value_7 = (uint8)buffer_1[value_6++];
        value_5 = 16777619 * (value_5 ^ value_7);
    } while (value_3 != value_6);
    if (value_5 != value_9) {
    LABEL_15:
        value_2 = 0;
    LABEL_16:
        value_4 = 0;
        return snprintf(loaded_version_or_theme_name, 0x20u, "%s + %s", &settings_data_b00c20[9 * value_2], &aRight[6 * value_4]);
    }
    value_4 = value_10 - 1LL;
    value_2 = value_11 - 1LL;
    if ((uint8)(value_11 - 1) >= 5u)
        value_2 = 0;
    if ((uint8)(value_10 - 1) >= 7u)
        value_4 = 0;
    return snprintf(loaded_version_or_theme_name, 0x20u, "%s + %s", &settings_data_b00c20[9 * value_2], &aRight[6 * value_4]);
}

// Loads, saves or resets config.json for the menu, with a crash guard.
int64 handle_config_request(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_8, value_15, value_16, value_22;
    int64 value_3, result, value_5, value_7, value_9, value_10, value_17, value_18, value_19, value_20, value_21, value_25, value_26, tp;
    int64 value_27, value_28, value_29;
    int value_4, game_memory, value_11, value_12, value_13, value_23, game_memory_direct, value_30;
    bool value_6;
    double amount_1;
    uint8 value_14;
    uint64 value_24, tp_8;
    void *pointer_2;
    char *text_1;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint32 nmemb[176];
    uint32 *pointer_5;
    char buffer_1[4];

    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = arg_1;
    value_4 = (int)pointer_1;
    value_30 = 0;
    *(uint32 *)buffer_1 = 0;
    create_data_folders();
    move_file_to_folder("/data/leonida/config.json", "/data/leonida/config/config.json", (char *)nmemb);
    if (LOW8(nmemb[0]))
        log_line((char *)nmemb);
    switch ((uint32)pointer_1) {
    case 8:
        return ((int64 (*)())write_file_atomically)("/data/leonida/config/config.json", "{}\n");
    case 7:
        result = 4294967291LL;
        if (value_1 <= value_2 - 4) {
            value_5 = arg_1 + 4;
            if (is_direct_memory_access_enabled)
                game_memory = copy_game_memory_direct(value_5, config_request_data, value_1, 0);
            else
                game_memory = read_game_memory((void *)pid, value_5, config_request_data, value_1);
            value_6 = game_memory == 0;
            result = 4294967291LL;
            if (value_6)
                return update_config_json((char *)config_request_data, value_1);
        }
        return result;
    case 9:
        pointer_2 = fopen("/data/leonida/config/config.applying", "rb");
        if (pointer_2) {
            fclose(pointer_2);
            remove("/data/leonida/config/config.applying");
            update_config_json("loadOnStart=false", 17);
            log_line("helper: config.json NOT applied: the game closed last time right after applying it "
                     "(/data/leonida/config/config.applying was still there); loadOnStart set to false");
            notify_and_log("Saved settings not loaded: the game closed last time right after loading them");
            return 4294967259LL;
        }
        break;
    }
    result = ((int64 (*)())read_config_file)(&settings_data_39b4090);
    if (!(uint32)result) {
        result = json_index_object((uint32)&settings_data_39b4090, value_27, (uint32)config_patch_keys, (uint32)nmemb,
                                   (uint32)&settings_data_3efa0d0, (uint32)&value_30, (int64)buffer_1);
        if ((uint32)result) {
            if ((uint32)result == -86) {
                log_printf("helper: /data/leonida/config/config.json: not valid JSON at line %d, column %d: not loaded", value_30,
                           *(uint32 *)buffer_1);
                return 4294967210LL;
            }
            return result;
        }
        value_7 = nmemb[0];
        pointer_5 = (uint32 *)arg_4;
        qsort(config_patch_keys, nmemb[0], 0x28u, compare_json_keys);
        value_28 = value_7;
        if (!value_7) {
            value_8 = 0;
            goto LABEL_45;
        }
        value_29 = arg_1;
        value_8 = 0;
        value_9 = 0;
        while (1) {
            if (!value_9 || (uint32)((int (*)())strcmp)(config_patch_keys[5 * value_9])) {
                value_10 = 5 * value_9;
                text_1 = (char *)config_patch_keys[5 * value_9 + 2];
                value_11 = *(uint8 *)text_1;
                if (value_11 == 45)
                    goto LABEL_29;
                if (value_11 == 116 || value_11 == 102) {
                    value_12 = (uint8)value_11 == 116;
                LABEL_31:
                    pointer_3 = (uint8 *)config_patch_keys[value_10];
                    value_13 = -2128831035;
                    if (pointer_3) {
                        value_14 = *pointer_3;
                        if (*pointer_3) {
                            pointer_4 = pointer_3 + 1;
                            do {
                                value_13 = 16777619 * (value_13 ^ value_14);
                                value_14 = *pointer_4++;
                            } while (value_14);
                        }
                    }
                    if (8 * value_8 + 16 > value_2)
                        return 4294967269LL;
                    value_15 = value_8 + 1;
                    value_16 = 2 * value_8;
                    config_request_data[value_16 + 2] = value_13;
                    config_request_data[value_16 + 3] = value_12;
                    value_8 = value_15;
                    goto LABEL_21;
                }
                if ((uint8)(value_11 - 48) <= 9u) {
                LABEL_29:
                    amount_1 = strtod(text_1, 0);
                    value_10 = 5 * value_9;
                    value_12 = (int)max_double(-2147483648.0, amount_1);
                    if (amount_1 >= 2147483647.0)
                        value_12 = 0x7FFFFFFF;
                    goto LABEL_31;
                }
            }
        LABEL_21:
            if (++value_9 == value_28) {
                value_3 = value_29;
                if (value_8 >= 2) {
                    value_17 = 1;
                    value_18 = 8;
                    do {
                        value_19 = value_18;
                        do {
                            value_20 = (uint32)value_19 & 0xFFFFFFF8;
                            if (*(int *)((char *)config_request_data + value_20) <= *(uint32 *)((char *)&config_request_data[2] + value_20))
                                break;
                            value_6 = value_19 == 8;
                            value_19 -= 8;
                            *(Vec128 *)((char *)config_request_data + value_20) =
                                v_permilps(*(Vec128 *)((char *)config_request_data + value_20), 78);
                        } while (!value_6);
                        ++value_17;
                        value_18 += 8;
                    } while (value_17 != value_8);
                }
            LABEL_45:
                value_21 = 8 * value_8 + 8;
                config_request_data[0] = value_8;
                settings_int_3ab40a4 = 0;
                *pointer_5 = value_21;
                if (value_4 == 9) {
                    value_22 = config_request_data[0];
                    if (config_request_data[0]) {
                        value_29 = value_3;
                        value_23 = 0;
                        value_24 = 0;
                        do {
                            value_25 = value_23 & 0xFFFFFFF8;
                            if (*(int *)((char *)&config_request_data[2] + value_25) == -257561800 &&
                                *(int *)((char *)&config_request_data[3] + value_25)) {
                                value_26 = time(0);
                                snprintf((char *)nmemb, 0x20u, "%lu\n", value_26);
                                ((int64 (*)())write_file_atomically)("/data/leonida/config/config.applying", nmemb);
                                clock_gettime(4, &tp);
                                value_22 = config_request_data[0];
                                risky_option_started_at = (1000 * tp + tp_8 / 0xF4240) | 1;
                            }
                            ++value_24;
                            value_23 += 8;
                        } while (value_24 < value_22);
                        value_3 = value_29;
                        value_21 = (uint32)*pointer_5;
                    }
                }
                if (is_direct_memory_access_enabled)
                    game_memory_direct = copy_game_memory_direct(value_3, config_request_data, value_21, 1);
                else
                    game_memory_direct = write_game_memory((void *)pid, value_3, config_request_data, value_21);
                return 5 * (uint32)(game_memory_direct == 0) - 5;
            }
        }
    }
    return result;
}

// Merges key=value settings from the menu into config.json.
int64 update_config_json(char *s, int64 arg_1) {
    int64 result, value_2, value_4, value_6;
    uint32 value_1, value_24;
    uint64 value_3, value_8, value_9, value_10, value_11, value_12, value_13, value_14, i, value_15, value_16, value_17, value_18, value_19;
    uint64 value_20, value_21, value_22, nmemb;
    int value_5, value_7, value_23, value_25;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *current_config_json_keys;
    char *text_6;
    char *text_7;
    char buffer_1[4];
    void *src;

    text_1 = s;
    value_25 = 0;
    *(uint32 *)buffer_1 = 0;
    result = ((int64 (*)())read_config_file)(&settings_data_3ab80a0);
    if (!(uint32)result) {
        result = ((int64 (*)())json_index_object)((uint32)&settings_data_3ab80a0, value_23, (uint32)&config_json_keys, (uint32)&value_24,
                                                  (uint32)&settings_data_3cd00b0, &value_25);
        if ((uint32)result) {
            if ((uint32)result == -86) {
                log_printf("helper: /data/leonida/config/config.json: not valid JSON at line %d, column %d: not written (fix or delete it)",
                           (char)buffer_1);
                return 4294967210LL;
            }
            return result;
        }
        src = (void *)value_24;
        if (arg_1) {
            text_2 = &s[arg_1];
            do {
                text_3 = (char *)memchr(text_1, 61, text_2 - text_1);
                text_4 = (char *)memchr(text_1, 10, text_2 - text_1);
                if (!text_4)
                    text_4 = text_2;
                if ((uint32)src == 2048)
                    return 4294967269LL;
                if (text_3 > text_1 && text_3 && text_3 < text_4) {
                    value_1 = (uint32)src + 0x80000000;
                    value_2 = 5LL * (uint32)src;
                    src = (void *)(uint32)((uint32)src + 1);
                    (&config_json_keys)[value_2] = text_1;
                    (&config_json_keys)[value_2 + 1] = 0;
                    (&config_json_keys)[value_2 + 2] = text_3 + 1;
                    (&config_json_keys)[value_2 + 3] = (char *)(uint32)((uint32)text_3 - (uint32)text_1);
                    LOW32((&config_json_keys)[value_2 + 4]) = (uint32)text_4 + ~(uint32)text_3;
                    *((uint32 *)&config_json_keys + 2 * value_2 + 9) = value_1;
                }
                text_1 = text_4 + 1;
            } while (text_4 + 1 < text_2);
        }
        if ((uint32)src) {
            text_5 = (char *)&settings_data_3dd00c0;
            value_3 = 0;
            nmemb = (uint32)src;
            value_4 = 40LL * (uint32)src;
            do {
                if (!(&config_json_keys)[value_3 / 8 + 1]) {
                    value_5 = (int)(&config_json_keys)[value_3 / 8 + 3];
                    if (value_5 >= 63)
                        value_5 = 63;
                    value_6 = value_5;
                    memcpy(text_5, (&config_json_keys)[value_3 / 8], value_5);
                    text_5[value_6] = 0;
                    (&config_json_keys)[value_3 / 8] = text_5;
                }
                text_5 += 64;
                value_3 += 40LL;
            } while (value_4 != value_3);
            qsort(&config_json_keys, nmemb, 0x28u, compare_json_keys);
            config_json_output[0] = 123;
            settings_short_3bb80b1 = 8202;
            settings_byte_3bb80b3 = 32;
            if (settings_long_3cbc0b8) {
                value_7 = (int)src;
                value_8 = settings_int_3cbc0cc + 4LL;
                if (value_8 > 0x104000)
                    return 4294967269LL;
                memcpy(&settings_byte_3bb80b4, settings_long_3cbc0b8, settings_int_3cbc0cc);
            } else {
                current_config_json_keys = config_json_keys;
                settings_byte_3bb80b4 = 34;
                value_11 = strlen(config_json_keys);
                value_7 = (int)src;
                if (value_11 - 1064956 < 0xFFFFFFFFFFEFBFFFLL)
                    return 4294967269LL;
                memcpy(&settings_data_3bb80b5, config_json_keys, value_11);
                value_12 = strlen(current_config_json_keys);
                value_8 = value_12 + 6;
                if (value_12 + 6 > 0x104000)
                    return 4294967269LL;
                config_json_output[value_12 + 5] = 34;
            }
            if (value_8 > 0x103FFE)
                return 4294967269LL;
            value_13 = settings_int_3cbc0d0;
            *(uint16 *)&config_json_output[value_8] = 8250;
            value_14 = value_8 + 2;
            value_10 = value_14 + value_13;
            if (value_14 + value_13 > 0x104000)
                return 4294967269LL;
            memcpy(&config_json_output[value_14], settings_long_3cbc0c0, value_13);
            value_9 = 3;
            src = "\n}\n";
            if (value_7 != 1) {
                for (i = 40; value_4 != i; i += 40LL) {
                    if (strcmp((&config_json_keys)[i / 8], (&config_json_keys)[i / 8 - 5])) {
                        if (value_10 > 0x103FFC)
                            return 4294967269LL;
                        value_15 = value_10 + 4;
                        *(uint32 *)&config_json_output[value_10] = 538970668;
                        text_6 = (&config_json_keys)[i / 8 + 1];
                        if (text_6) {
                            value_16 = *((int *)&config_json_keys + 2 * (i / 8) + 7);
                            value_17 = value_15 + value_16;
                            if (value_15 + value_16 > 0x104000)
                                return 4294967269LL;
                            memcpy(&config_json_output[value_15], text_6, value_16);
                        } else {
                            if (value_10 == 1064956)
                                return 4294967269LL;
                            config_json_output[value_15] = 34;
                            value_18 = value_10 + 5;
                            text_7 = (&config_json_keys)[i / 8];
                            value_19 = strlen(text_7);
                            if (value_19 + value_18 > 0x104000)
                                return 4294967269LL;
                            memcpy(&config_json_output[value_18], text_7, value_19);
                            value_20 = strlen(text_7);
                            value_17 = value_20 + value_18 + 1;
                            if (value_17 > 0x104000)
                                return 4294967269LL;
                            config_json_output[value_18 + value_20] = 34;
                        }
                        if (value_17 > 0x103FFE)
                            return 4294967269LL;
                        *(uint16 *)&config_json_output[value_17] = 8250;
                        value_21 = value_17 + 2;
                        value_22 = LOW_INT32((&config_json_keys)[i / 8 + 4]);
                        value_10 = value_21 + value_22;
                        if (value_21 + value_22 > 0x104000)
                            return 4294967269LL;
                        memcpy(&config_json_output[value_21], (&config_json_keys)[i / 8 + 2], value_22);
                    }
                }
            }
        } else {
            qsort(&config_json_keys, 0, 0x28u, compare_json_keys);
            config_json_output[0] = 123;
            value_9 = 2;
            value_10 = 1;
            src = "}\n";
        }
        if (value_9 + value_10 <= 0x104000) {
            memcpy(&config_json_output[value_10], src, value_9);
            return ((int64 (*)())write_file_atomically)("/data/leonida/config/config.json", config_json_output);
        }
        return 4294967269LL;
    }
    return result;
}

// Reads config.json into a buffer.
int64 read_config_file(void *ptr_, uint64 *pointer_1) {
    int value_1;
    int64 result;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int *pointer_4;

    pointer_2 = fopen("/data/leonida/config/config.json", "rb");
    *pointer_1 = 0;
    if (pointer_2) {
        pointer_3 = pointer_2;
        *pointer_1 = fread(ptr_, 1u, 0x100001u, pointer_2);
        if (__isthreaded)
            value_1 = ferror(pointer_3);
        else
            value_1 = (pointer_3[4] >> 6) & 1;
        fclose(pointer_3);
        result = 4294967291LL;
        if (!value_1) {
            result = 4294967269LL;
            if (*pointer_1 < 0x100001)
                return 0;
        }
    } else {
        pointer_4 = __error();
        result = 0;
        if (*pointer_4 != 2)
            return (uint32) - *__error();
    }
    return result;
}

// Reads or writes two online privacy settings in vi2gether.cfg.
char load_or_save_online_config(int arg_1) {
    char result, value_2;
    uint64 value_1;
    uint8 ptr_;
    char *text;
    void *pointer_1;

    text = "wb";
    if (!arg_1)
        text = "rb";
    pointer_1 = fopen("/data/leonida/config/vi2gether.cfg", text);
    ptr_ = data_356629c;
    result = is_voice_chat_enabled == 0;
    value_2 = (is_voice_chat_enabled == 0) | (2 * (is_voice_option_enabled == 0));
    if (pointer_1) {
        if (arg_1) {
            fwrite(&ptr_, 1u, 2u, pointer_1);
        } else {
            value_1 = fread(&ptr_, 1u, 2u, pointer_1);
            if (value_1) {
                if (ptr_ <= 2u)
                    data_356629c = ptr_;
                if (value_1 == 2) {
                    is_voice_chat_enabled = (value_2 & 1) == 0;
                    is_voice_option_enabled = (value_2 & 2) == 0;
                }
            }
        }
        return fclose(pointer_1);
    }
    return result;
}

// ============================================================================
//  Patch Settings
// ============================================================================

// Loads saved VI-Patches unless the game closed right after them twice in a row.
int check_vipatch_crash_guard(void) {
    int value_1, write_file_atomically_2;
    uint32 value_2;
    void *pointer_1;
    void *pointer_2;
    char *text;
    char s[4];

    pointer_1 = fopen("/data/leonida/config/vipatch.applying", "r");
    *(uint32 *)s = 0;
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (fscanf(pointer_1, "%d", s) != 1 || *(int *)s <= 0)
            *(uint32 *)s = 1;
        fclose(pointer_2);
        LOW32(pointer_1) = *(uint32 *)s;
        value_1 = 99;
        vipatch_applying_since = 0;
        if (*(int *)s < 99)
            value_1 = *(uint32 *)s;
        if (*(uint32 *)s) {
            if (*(int *)s <= 1 && (vipatch_config_mask & 0xFDFFE7BF) != 0) {
                LOW32(pointer_1) = log_printf("VI-Patches: the game closed within 60 s of the saved patches going in (%d of %d in a row): "
                                              "0x%x kept (/data/leonida/config/vipatch.applying)",
                                              value_1, 2, vipatch_config_mask & 0xFFFFE7FF);
            } else {
                LOW32(pointer_1) = remove("/data/leonida/config/vipatch.applying");
                vipatch_applying_since = 0;
                if ((vipatch_config_mask & 0xFDFFE7BF) != 0) {
                    log_printf("VI-Patches NOT put in: the game closed %d times in a row within 60 s of putting them in "
                               "(/data/leonida/config/vipatch.applying); 0x%x dropped, only "
                               "the weather choice and Close game fix kept",
                               2, vipatch_config_mask & 0xFDFFE7BF);
                    notify_and_log("VI-Patches not applied: the game closed right after they went in, twice in a row. Turn them on again.",
                                   s[0]);
                    value_2 = vipatch_config_mask & 0x1840 | 0x2000000;
                    snprintf(s, 0x10u, "%08x\n", value_2);
                    write_file_atomically_2 = ((int64 (*)())write_file_atomically)("/data/leonida/config/vipatch.cfg", s);
                    text = "FAILED, errno";
                    vipatch_config_mask = value_2;
                    if (!write_file_atomically_2)
                        text = "ok";
                    LOW32(pointer_1) = log_printf("VI-Patches: saved 0x%x to %s (put in at the next game start): %s %d", value_2,
                                                  "/data/leonida/config/vipatch.cfg", text, (uint32)-write_file_atomically_2);
                }
            }
        }
    } else {
        vipatch_applying_since = 0;
    }
    return (int)pointer_1;
}

// Writes the VI-Patch attempt marker file and notes the time.
int64 mark_vipatches_applying(void) {
    int64 result, value_1;
    uint64 value_2;

    if ((vipatch_config_mask & 0xFFFFE7FF) != 0) {
        if (!vipatch_applying_since)
            increment_counter_file("/data/leonida/config/vipatch.applying");
        clock_gettime(4, &value_1);
        result = 1000 * value_1;
        vipatch_applying_since = (1000 * value_1 + value_2 / 0xF4240) | 1;
    }
    return result;
}

// Removes the VI-Patch marker after the game has kept running for 60 seconds.
int64 clear_vipatch_crash_guard(void) {
    int64 result, value_1;
    uint64 value_2;

    if (vipatch_applying_since) {
        clock_gettime(4, &value_1);
        result = 1000 * value_1;
        if (1000 * value_1 + value_2 / 0xF4240 - vipatch_applying_since >= 0xEA61) {
            remove("/data/leonida/config/vipatch.applying");
            vipatch_applying_since = 0;
            LOW32(result) = log_line("VI-Patches: game still running 60 s after the saved patches went in: guard removed");
        }
    }
    return result;
}

// Saves the chosen VI-Patch bits to vipatch.cfg.
int64 save_vipatch_config(int arg_1) {
    char s[48];

    snprintf(s, 0x10u, "%08x\n", arg_1);
    ((int64 (*)())write_file_atomically)("/data/leonida/config/vipatch.cfg", s);
    vipatch_config_mask = arg_1;
    return log_printf("VI-Patches: saved 0x%x to %s (put in at the next game start): %s %d", s[0]);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Loads saved VI-Patches unless the game closed right after them twice in a row.
int check_vipatch_crash_guard_7f9c0(void) {
    int value_1, write_file_atomically_2;
    uint32 value_2;
    void *pointer_1;
    void *pointer_2;
    char *text;
    char s[4];

    pointer_1 = fopen("/data/leonida/config/vipatch.applying", "r");
    *(uint32 *)s = 0;
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (fscanf(pointer_1, "%d", s) != 1 || *(int *)s <= 0)
            *(uint32 *)s = 1;
        fclose(pointer_2);
        LOW32(pointer_1) = *(uint32 *)s;
        value_1 = 99;
        vipatch_applying_since_v1003 = 0;
        if (*(int *)s < 99)
            value_1 = *(uint32 *)s;
        if (*(uint32 *)s) {
            if (*(int *)s <= 1 && (vipatch_config_mask_v1003 & 0xFDFFE7BF) != 0) {
                LOW32(pointer_1) = log_printf_7eef0("VI-Patches: the game closed within 60 s of the saved patches going in (%d of %d in a "
                                                    "row): 0x%x kept (/data/leonida/config/vipatch.applying)",
                                                    value_1, 2, vipatch_config_mask_v1003 & 0xFFFFE7FF);
            } else {
                LOW32(pointer_1) = remove("/data/leonida/config/vipatch.applying");
                vipatch_applying_since_v1003 = 0;
                if ((vipatch_config_mask_v1003 & 0xFDFFE7BF) != 0) {
                    log_printf_7eef0("VI-Patches NOT put in: the game closed %d times in a row within 60 s of putting them in "
                                     "(/data/leonida/config/vipatch.applying); 0x%x dropped, only "
                                     "the weather choice and Close game fix kept",
                                     2, vipatch_config_mask_v1003 & 0xFDFFE7BF);
                    notify_and_log_7efb0(
                        "VI-Patches not applied: the game closed right after they went in, twice in a row. Turn them on again.", s[0]);
                    value_2 = vipatch_config_mask_v1003 & 0x1840 | 0x2000000;
                    snprintf(s, 0x10u, "%08x\n", value_2);
                    write_file_atomically_2 = ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/vipatch.cfg", s);
                    text = "FAILED, errno";
                    vipatch_config_mask_v1003 = value_2;
                    if (!write_file_atomically_2)
                        text = "ok";
                    LOW32(pointer_1) = log_printf_7eef0("VI-Patches: saved 0x%x to %s (put in at the next game start): %s %d", value_2,
                                                        "/data/leonida/config/vipatch.cfg", text, (uint32)-write_file_atomically_2);
                }
            }
        }
    } else {
        vipatch_applying_since_v1003 = 0;
    }
    return (int)pointer_1;
}

// Reads the saved theme file and formats the theme and variant names.
int read_saved_theme_name_80c20(void) {
    int value_1, value_5, value_7, ptr_, value_9;
    int64 value_2, value_3, value_4, value_6;
    uint32 value_8;
    uint8 value_10, value_11;
    void *pointer_1;
    void *pointer_2;
    uint8 buffer_1[198];

    pointer_1 = fopen("/data/leonida/config/theme.cfg", "rb");
    if (!pointer_1)
        goto LABEL_15;
    pointer_2 = pointer_1;
    value_1 = fread(&ptr_, 1u, 0x200u, pointer_1);
    fclose(pointer_2);
    if (value_1 < 12)
        goto LABEL_15;
    value_2 = 0;
    if (ptr_ != 826823756 || (uint16)value_8 != 1 || value_8 < 0xC80000)
        goto LABEL_16;
    value_3 = HIGH16(value_8);
    value_4 = 0;
    if ((int)value_3 - 1 >= (uint32)(value_1 - 12))
        return snprintf(loaded_version_or_theme_name_v1003, 0x20u, "%s + %s", &settings_data_b468e0[9 * value_2], &aRight_0[6 * value_4]);
    value_5 = -2128831035;
    value_6 = 0;
    do {
        value_7 = (uint8)buffer_1[value_6++];
        value_5 = 16777619 * (value_5 ^ value_7);
    } while (value_3 != value_6);
    if (value_5 != value_9) {
    LABEL_15:
        value_2 = 0;
    LABEL_16:
        value_4 = 0;
        return snprintf(loaded_version_or_theme_name_v1003, 0x20u, "%s + %s", &settings_data_b468e0[9 * value_2], &aRight_0[6 * value_4]);
    }
    value_4 = value_10 - 1LL;
    value_2 = value_11 - 1LL;
    if ((uint8)(value_11 - 1) >= 5u)
        value_2 = 0;
    if ((uint8)(value_10 - 1) >= 7u)
        value_4 = 0;
    return snprintf(loaded_version_or_theme_name_v1003, 0x20u, "%s + %s", &settings_data_b468e0[9 * value_2], &aRight_0[6 * value_4]);
}

// Writes the VI-Patch attempt marker file and notes the time.
int64 mark_vipatches_applying_85a80(void) {
    int64 result, value_1;
    uint64 value_2;

    if ((vipatch_config_mask_v1003 & 0xFFFFE7FF) != 0) {
        if (!vipatch_applying_since_v1003)
            increment_counter_file_81f90("/data/leonida/config/vipatch.applying");
        clock_gettime(4, &value_1);
        result = 1000 * value_1;
        vipatch_applying_since_v1003 = (1000 * value_1 + value_2 / 0xF4240) | 1;
    }
    return result;
}

// Removes the VI-Patch marker after the game has kept running for 60 seconds.
int64 clear_vipatch_crash_guard_90840(void) {
    int64 result, value_1;
    uint64 value_2;

    if (vipatch_applying_since_v1003) {
        clock_gettime(4, &value_1);
        result = 1000 * value_1;
        if (1000 * value_1 + value_2 / 0xF4240 - vipatch_applying_since_v1003 >= 0xEA61) {
            remove("/data/leonida/config/vipatch.applying");
            vipatch_applying_since_v1003 = 0;
            LOW32(result) = log_line_7ede0("VI-Patches: game still running 60 s after the saved patches went in: guard removed");
        }
    }
    return result;
}

// Saves the chosen VI-Patch bits to vipatch.cfg.
int64 save_vipatch_config_93510(int arg_1) {
    char s[48];

    snprintf(s, 0x10u, "%08x\n", arg_1);
    ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/vipatch.cfg", s);
    vipatch_config_mask_v1003 = arg_1;
    return log_printf_7eef0("VI-Patches: saved 0x%x to %s (put in at the next game start): %s %d", s[0]);
}

// Loads, saves or resets config.json for the menu, with a crash guard.
int64 handle_config_request_a37b0(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_2, value_6, value_13, value_14, value_20;
    int value_3, game_memory_81670, value_9, value_10, value_11, value_21, game_memory_direct, value_28;
    int64 result, value_5, value_7, value_8, value_15, value_16, value_17, value_18, value_19, value_23, value_24, tp, value_25, value_26;
    int64 value_27;
    bool value_4;
    double amount_1;
    uint8 value_12;
    uint64 value_22, tp_8;
    void *pointer_2;
    void *pointer_3;
    void *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint32 nmemb[176];
    uint32 *pointer_7;
    char buffer_1[4];

    value_1 = arg_3;
    value_2 = arg_2;
    pointer_2 = (void *)arg_1;
    value_3 = (int)pointer_1;
    value_28 = 0;
    *(uint32 *)buffer_1 = 0;
    create_data_folders_92cf0();
    move_file_to_folder_92a00("/data/leonida/config.json", "/data/leonida/config/config.json", (char *)nmemb);
    if (LOW8(nmemb[0]))
        log_line_7ede0((char *)nmemb);
    switch ((uint32)pointer_1) {
    case 8:
        return ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/config.json", "{}\n");
    case 7:
        result = 4294967291LL;
        if (value_1 <= value_2 - 4) {
            pointer_3 = (void *)(arg_1 + 4);
            if (is_direct_memory_access_enabled_v1003)
                game_memory_81670 = copy_game_memory_direct_944a0(pointer_3, (uint32)config_request_data_v1003, value_1, 0);
            else
                game_memory_81670 =
                    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)pointer_3, config_request_data_v1003, value_1);
            value_4 = game_memory_81670 == 0;
            result = 4294967291LL;
            if (value_4)
                return update_config_json_aee70((char *)config_request_data_v1003, value_1);
        }
        return result;
    case 9:
        pointer_4 = fopen("/data/leonida/config/config.applying", "rb");
        if (pointer_4) {
            fclose(pointer_4);
            remove("/data/leonida/config/config.applying");
            update_config_json_aee70("loadOnStart=false", 17);
            log_line_7ede0("helper: config.json NOT applied: the game closed last time right after applying it "
                           "(/data/leonida/config/config.applying was still there); loadOnStart set to false");
            notify_and_log_7efb0("Saved settings not loaded: the game closed last time right after loading them");
            return 4294967259LL;
        }
        break;
    }
    result = ((int64 (*)())read_config_file_af370)(&settings_data_478a5b0);
    if (!(uint32)result) {
        result = json_index_object_af430((uint32)&settings_data_478a5b0, value_25, (uint32)&config_patch_keys_v1003, (uint32)nmemb,
                                         (uint32)&settings_data_4cd05f0, (uint32)&value_28, (int64)buffer_1);
        if ((uint32)result) {
            if ((uint32)result == -86) {
                log_printf_7eef0("helper: /data/leonida/config/config.json: not valid JSON at line %d, column %d: not loaded", value_28,
                                 *(uint32 *)buffer_1);
                return 4294967210LL;
            }
            return result;
        }
        value_5 = nmemb[0];
        pointer_7 = (uint32 *)arg_4;
        qsort(&config_patch_keys_v1003, nmemb[0], 0x28u, compare_json_keys_af7b0);
        value_26 = value_5;
        if (!value_5) {
            value_6 = 0;
            goto LABEL_45;
        }
        value_27 = arg_1;
        value_6 = 0;
        value_7 = 0;
        while (1) {
            if (!value_7 ||
                strcmp(*((char **)&config_patch_keys_v1003 + 5 * value_7), *((char **)&config_patch_keys_v1003 + 5 * value_7 - 5))) {
                value_8 = 5 * value_7;
                text_1 = (char *)*((uint64 *)&config_patch_keys_v1003 + 5 * value_7 + 2);
                value_9 = *(uint8 *)text_1;
                if (value_9 == 45)
                    goto LABEL_29;
                if (value_9 == 116 || value_9 == 102) {
                    value_10 = (uint8)value_9 == 116;
                LABEL_31:
                    pointer_5 = (uint8 *)*((uint64 *)&config_patch_keys_v1003 + value_8);
                    value_11 = -2128831035;
                    if (pointer_5) {
                        value_12 = *pointer_5;
                        if (*pointer_5) {
                            pointer_6 = pointer_5 + 1;
                            do {
                                value_11 = 16777619 * (value_11 ^ value_12);
                                value_12 = *pointer_6++;
                            } while (value_12);
                        }
                    }
                    if (8 * value_6 + 16 > value_2)
                        return 4294967269LL;
                    value_13 = value_6 + 1;
                    value_14 = 2 * value_6;
                    config_request_data_v1003[value_14 + 2] = value_11;
                    config_request_data_v1003[value_14 + 3] = value_10;
                    value_6 = value_13;
                    goto LABEL_21;
                }
                if ((uint8)(value_9 - 48) <= 9u) {
                LABEL_29:
                    amount_1 = strtod(text_1, 0);
                    value_8 = 5 * value_7;
                    value_10 = (int)max_double(-2147483648.0, amount_1);
                    if (amount_1 >= 2147483647.0)
                        value_10 = 0x7FFFFFFF;
                    goto LABEL_31;
                }
            }
        LABEL_21:
            if (++value_7 == value_26) {
                pointer_2 = (void *)value_27;
                if (value_6 >= 2) {
                    value_15 = 1;
                    value_16 = 8;
                    do {
                        value_17 = value_16;
                        do {
                            value_18 = (uint32)value_17 & 0xFFFFFFF8;
                            if (*(int *)((char *)config_request_data_v1003 + value_18) <=
                                *(uint32 *)((char *)&config_request_data_v1003[2] + value_18))
                                break;
                            value_4 = value_17 == 8;
                            value_17 -= 8;
                            *(Vec128 *)((char *)config_request_data_v1003 + value_18) =
                                v_permilps(*(Vec128 *)((char *)config_request_data_v1003 + value_18), 78);
                        } while (!value_4);
                        ++value_15;
                        value_16 += 8;
                    } while (value_15 != value_6);
                }
            LABEL_45:
                value_19 = 8 * value_6 + 8;
                config_request_data_v1003[0] = value_6;
                settings_int_488a5c4 = 0;
                *pointer_7 = value_19;
                if (value_3 == 9) {
                    value_20 = config_request_data_v1003[0];
                    if (config_request_data_v1003[0]) {
                        value_27 = (int64)pointer_2;
                        value_21 = 0;
                        value_22 = 0;
                        do {
                            value_23 = value_21 & 0xFFFFFFF8;
                            if (*(int *)((char *)&config_request_data_v1003[2] + value_23) == -257561800 &&
                                *(int *)((char *)&config_request_data_v1003[3] + value_23)) {
                                value_24 = time(0);
                                snprintf((char *)nmemb, 0x20u, "%lu\n", value_24);
                                ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/config.applying", nmemb);
                                clock_gettime(4, &tp);
                                value_20 = config_request_data_v1003[0];
                                risky_option_started_at_v1003 = (1000 * tp + tp_8 / 0xF4240) | 1;
                            }
                            ++value_22;
                            value_21 += 8;
                        } while (value_22 < value_20);
                        pointer_2 = (void *)value_27;
                        value_19 = (uint32)*pointer_7;
                    }
                }
                if (is_direct_memory_access_enabled_v1003)
                    game_memory_direct = copy_game_memory_direct_944a0(pointer_2, (uint32)config_request_data_v1003, value_19, 1);
                else
                    game_memory_direct = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)pointer_2,
                                                                 config_request_data_v1003, value_19);
                return 5 * (uint32)(game_memory_direct == 0) - 5;
            }
        }
    }
    return result;
}

// Merges key=value settings from the menu into config.json.
int64 update_config_json_aee70(char *s, int64 arg_1) {
    int64 result, value_2, value_4, value_6;
    uint32 value_1, value_24;
    uint64 value_3, value_8, value_9, value_10, value_11, value_12, value_13, value_14, i, value_15, value_16, value_17, value_18, value_19;
    uint64 value_20, value_21, value_22, nmemb;
    int value_5, value_7, value_23, value_25;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *current_config_json_keys_v1003;
    char *text_6;
    char *text_7;
    char buffer_1[4];
    void *src;

    text_1 = s;
    value_25 = 0;
    *(uint32 *)buffer_1 = 0;
    result = ((int64 (*)())read_config_file_af370)(&settings_data_488e5c0);
    if (!(uint32)result) {
        result = ((int64 (*)())json_index_object_af430)((uint32)&settings_data_488e5c0, value_23, (uint32)&config_json_keys_v1003,
                                                        (uint32)&value_24, (uint32)&settings_data_4aa65d0, (int64)&value_25);
        if ((uint32)result) {
            if ((uint32)result == -86) {
                log_printf_7eef0(
                    "helper: /data/leonida/config/config.json: not valid JSON at line %d, column %d: not written (fix or delete it)");
                return 4294967210LL;
            }
            return result;
        }
        src = (void *)value_24;
        if (arg_1) {
            text_2 = &s[arg_1];
            do {
                text_3 = (char *)memchr(text_1, 61, text_2 - text_1);
                text_4 = (char *)memchr(text_1, 10, text_2 - text_1);
                if (!text_4)
                    text_4 = text_2;
                if ((uint32)src == 2048)
                    return 4294967269LL;
                if (text_3 > text_1 && text_3 && text_3 < text_4) {
                    value_1 = (uint32)src + 0x80000000;
                    value_2 = 5LL * (uint32)src;
                    src = (void *)(uint32)((uint32)src + 1);
                    (&config_json_keys_v1003)[value_2] = text_1;
                    (&config_json_keys_v1003)[value_2 + 1] = 0;
                    (&config_json_keys_v1003)[value_2 + 2] = text_3 + 1;
                    (&config_json_keys_v1003)[value_2 + 3] = (char *)(uint32)((uint32)text_3 - (uint32)text_1);
                    LOW32((&config_json_keys_v1003)[value_2 + 4]) = (uint32)text_4 + ~(uint32)text_3;
                    *((uint32 *)&config_json_keys_v1003 + 2 * value_2 + 9) = value_1;
                }
                text_1 = text_4 + 1;
            } while (text_4 + 1 < text_2);
        }
        if ((uint32)src) {
            text_5 = (char *)&settings_data_4ba65e0;
            value_3 = 0;
            nmemb = (uint32)src;
            value_4 = 40LL * (uint32)src;
            do {
                if (!(&config_json_keys_v1003)[value_3 / 8 + 1]) {
                    value_5 = (int)(&config_json_keys_v1003)[value_3 / 8 + 3];
                    if (value_5 >= 63)
                        value_5 = 63;
                    value_6 = value_5;
                    memcpy(text_5, (&config_json_keys_v1003)[value_3 / 8], value_5);
                    text_5[value_6] = 0;
                    (&config_json_keys_v1003)[value_3 / 8] = text_5;
                }
                text_5 += 64;
                value_3 += 40LL;
            } while (value_4 != value_3);
            qsort(&config_json_keys_v1003, nmemb, 0x28u, compare_json_keys_af7b0);
            config_json_output_v1003[0] = 123;
            settings_short_498e5d1 = 8202;
            settings_byte_498e5d3 = 32;
            if (settings_long_4a925d8) {
                value_7 = (int)src;
                value_8 = settings_int_4a925ec + 4LL;
                if (value_8 > 0x104000)
                    return 4294967269LL;
                memcpy(&settings_byte_498e5d4, settings_long_4a925d8, settings_int_4a925ec);
            } else {
                current_config_json_keys_v1003 = config_json_keys_v1003;
                settings_byte_498e5d4 = 34;
                value_11 = strlen(config_json_keys_v1003);
                value_7 = (int)src;
                if (value_11 - 1064956 < 0xFFFFFFFFFFEFBFFFLL)
                    return 4294967269LL;
                memcpy(&settings_data_498e5d5, config_json_keys_v1003, value_11);
                value_12 = strlen(current_config_json_keys_v1003);
                value_8 = value_12 + 6;
                if (value_12 + 6 > 0x104000)
                    return 4294967269LL;
                config_json_output_v1003[value_12 + 5] = 34;
            }
            if (value_8 > 0x103FFE)
                return 4294967269LL;
            value_13 = settings_int_4a925f0;
            *(uint16 *)&config_json_output_v1003[value_8] = 8250;
            value_14 = value_8 + 2;
            value_10 = value_14 + value_13;
            if (value_14 + value_13 > 0x104000)
                return 4294967269LL;
            memcpy(&config_json_output_v1003[value_14], settings_long_4a925e0, value_13);
            value_9 = 3;
            src = "\n}\n";
            if (value_7 != 1) {
                for (i = 40; value_4 != i; i += 40LL) {
                    if ((uint32)strcmp((&config_json_keys_v1003)[i / 8], (&config_json_keys_v1003)[i / 8 - 5])) {
                        if (value_10 > 0x103FFC)
                            return 4294967269LL;
                        value_15 = value_10 + 4;
                        *(uint32 *)&config_json_output_v1003[value_10] = 538970668;
                        text_6 = (&config_json_keys_v1003)[i / 8 + 1];
                        if (text_6) {
                            value_16 = *((int *)&config_json_keys_v1003 + 2 * (i / 8) + 7);
                            value_17 = value_15 + value_16;
                            if (value_15 + value_16 > 0x104000)
                                return 4294967269LL;
                            memcpy(&config_json_output_v1003[value_15], text_6, value_16);
                        } else {
                            if (value_10 == 1064956)
                                return 4294967269LL;
                            config_json_output_v1003[value_15] = 34;
                            value_18 = value_10 + 5;
                            text_7 = (&config_json_keys_v1003)[i / 8];
                            value_19 = strlen(text_7);
                            if (value_19 + value_18 > 0x104000)
                                return 4294967269LL;
                            memcpy(&config_json_output_v1003[value_18], text_7, value_19);
                            value_20 = strlen(text_7);
                            value_17 = value_20 + value_18 + 1;
                            if (value_17 > 0x104000)
                                return 4294967269LL;
                            config_json_output_v1003[value_18 + value_20] = 34;
                        }
                        if (value_17 > 0x103FFE)
                            return 4294967269LL;
                        *(uint16 *)&config_json_output_v1003[value_17] = 8250;
                        value_21 = value_17 + 2;
                        value_22 = LOW_INT32((&config_json_keys_v1003)[i / 8 + 4]);
                        value_10 = value_21 + value_22;
                        if (value_21 + value_22 > 0x104000)
                            return 4294967269LL;
                        memcpy(&config_json_output_v1003[value_21], (&config_json_keys_v1003)[i / 8 + 2], value_22);
                    }
                }
            }
        } else {
            qsort(&config_json_keys_v1003, 0, 0x28u, compare_json_keys_af7b0);
            config_json_output_v1003[0] = 123;
            value_9 = 2;
            value_10 = 1;
            src = "}\n";
        }
        if (value_9 + value_10 <= 0x104000) {
            memcpy(&config_json_output_v1003[value_10], src, value_9);
            return ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/config.json", config_json_output_v1003);
        }
        return 4294967269LL;
    }
    return result;
}

// Reads config.json into a buffer.
int64 read_config_file_af370(void *ptr_, uint64 *pointer_1) {
    int value_1;
    int64 result;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int *pointer_4;

    pointer_2 = fopen("/data/leonida/config/config.json", "rb");
    *pointer_1 = 0;
    if (pointer_2) {
        pointer_3 = pointer_2;
        *pointer_1 = fread(ptr_, 1u, 0x100001u, pointer_2);
        if (__isthreaded)
            value_1 = ferror(pointer_3);
        else
            value_1 = (pointer_3[4] >> 6) & 1;
        fclose(pointer_3);
        result = 4294967291LL;
        if (!value_1) {
            result = 4294967269LL;
            if (*pointer_1 < 0x100001)
                return 0;
        }
    } else {
        pointer_4 = __error();
        result = 0;
        if (*pointer_4 != 2)
            return (uint32) - *__error();
    }
    return result;
}

// Reads or writes the two byte vi2gether.cfg holding the voice mode and two switches.
char load_or_save_voice_config(int arg_1) {
    char result, value_2;
    uint64 value_1;
    uint8 ptr_;
    char *text;
    void *pointer_1;

    text = "wb";
    if (!arg_1)
        text = "rb";
    pointer_1 = fopen("/data/leonida/config/vi2gether.cfg", text);
    ptr_ = data_35f964c;
    result = is_voice_chat_enabled_v1003 == 0;
    value_2 = (is_voice_chat_enabled_v1003 == 0) | (2 * (is_voice_option_enabled_v1003 == 0));
    if (pointer_1) {
        if (arg_1) {
            fwrite(&ptr_, 1u, 2u, pointer_1);
        } else {
            value_1 = fread(&ptr_, 1u, 2u, pointer_1);
            if (value_1) {
                if (ptr_ <= 2u)
                    data_35f964c = ptr_;
                if (value_1 == 2) {
                    is_voice_chat_enabled_v1003 = (value_2 & 1) == 0;
                    is_voice_option_enabled_v1003 = (value_2 & 2) == 0;
                }
            }
        }
        return fclose(pointer_1);
    }
    return result;
}

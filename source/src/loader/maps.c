// ============================================================================
//  Maps
//  Loads, checks and saves spooner maps and vehicles as XML files.
//
//  In this file:
//    Requests And Files                           6
//    XML Contents                                 3
//    Names And Hashes                             6
//    Built Again For Game 1.003.001               15
// ============================================================================

#include "functions.h"

// ============================================================================
//  Requests And Files
// ============================================================================

extern _UNKNOWN ptr;

// Lists, loads, saves, renames and deletes spooner XML files for the menu.
int64 handle_spooner_file_request(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_3, list_xml_records_2, game_memory, value_7, value_8, save_spooner_file_2, list_xml_records_3, value_9, value_10,
        value_12, value_13;
    int64 value_2, value_5, value_11, current_spooner_attachment_value_2, value_14;
    uint32 rename_spooner_file_2, value_4, current_spooner_entry_count, current_spooner_attachment_value, value_6, delete_spooner_file_2,
        validate_spooner_record_2;
    char current_spooner_file_kind, current_spooner_file_kind_2;
    Vec256 ptr_;
    int *current_spooner_parse_counts;
    char *text;
    void *pointer_2;
    void *pointer_3;
    uint32 *pointer_4;
    int current_spooner_file_kind_3[2];

    value_1 = arg_2;
    value_2 = arg_1 + 16;
    if (is_direct_memory_access_enabled) {
        if ((uint32)copy_game_memory_direct(value_2, dest, 0x58u, 0))
            return (uint32)-5;
    } else if ((uint32)read_game_memory((void *)pid, (int)arg_1 + 16, dest, 88)) {
        return (uint32)-5;
    }
    value_14 = arg_1;
    current_spooner_file_kind = spooner_file_kind;
    pointer_4 = (uint32 *)arg_3;
    rename_spooner_file_2 = -22;
    if ((uint8)(spooner_file_kind - 6) < 0xFBu)
        return rename_spooner_file_2;
    value_3 = 19752;
    if ((uint8)spooner_file_kind >= 4u)
        value_3 = 35176;
    if (value_1 != value_3)
        return rename_spooner_file_2;
    buf[31] = 0;
    dest[31] = 0;
    current_spooner_attachment_value_2 = 0;
    *(uint64 *)current_spooner_file_kind_3 = (uint8)spooner_file_kind;
    snprintf(spooner_folder_path, 0x60u, "/data/leonida/xml/%s", *(char **)&data_a35e90[10 * (uint8)spooner_file_kind]);
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/spooner", 0x1FFu);
    mkdir(spooner_folder_path, 0x1FFu);
    if ((uint32)pointer_1 != 14) {
        if ((uint8)current_spooner_file_kind < 4u || (uint32)pointer_1 != 15) {
            if ((uint32)pointer_1 == 15) {
                current_spooner_file_kind_2 = current_spooner_file_kind;
                if ((uint8)current_spooner_file_kind > 3u ||
                    (uint16)spooner_entry_count <= 0x100u &&
                        (!spooner_entry_count ||
                         !(uint32)read_menu_memory(value_14 + 104, &spooner_entry_ids, 8 * (uint32)(uint16)spooner_entry_count))) {
                LABEL_46:
                    save_spooner_file_2 = save_spooner_file();
                    if (save_spooner_file_2 >= 0) {
                        text = "helper: already saved as %s: nothing written";
                        if (!save_spooner_file_2)
                            text = "helper: written %s";
                        log_printf(text, &spooner_file_path);
                        if (*(uint64 *)buf != 0x6E776F6E6B6E75LL) {
                            strlen(buf);
                            ((int64 (*)())write_file_atomically)("/data/leonida/config/teleport_author.txt", buf);
                        }
                        goto LABEL_54;
                    }
                    rename_spooner_file_2 = save_spooner_file_2;
                LABEL_52:
                    if (rename_spooner_file_2 == -3)
                        return rename_spooner_file_2;
                    if (rename_spooner_file_2) {
                        log_printf("helper: %s op %u: errno %d (%s)", spooner_folder_path, (uint32)pointer_1, -rename_spooner_file_2,
                                   &spooner_file_path);
                        return rename_spooner_file_2;
                    }
                LABEL_54:
                    list_xml_records_3 = list_xml_records(current_spooner_file_kind_3[0], (uint32)&maps_int_386ea50, 200, (uint32)&value_12,
                                                          (uint32)&value_13, (uint32)maps_int_3873010, 0, 0);
                    if (list_xml_records_3 < 0)
                        return (uint32)list_xml_records_3;
                    value_9 = value_13;
                    if (value_13)
                        log_printf("helper: %s: %d file(s) skipped, the first: %s", spooner_folder_path, value_13,
                                   (char *)maps_int_3873010);
                    value_10 = value_12;
                    if (value_12 > list_xml_records_3)
                        log_printf("helper: %s: %d files, the menu lists %d", spooner_folder_path, value_12, list_xml_records_3);
                    maps_int_38669e0 = 826753356;
                    maps_int_38669e4 = list_xml_records_3;
                    maps_int_38669e8 = value_9;
                    maps_int_38669ec = value_10;
                    *(uint128 *)&buf[24] = 0u;
                    *(uint128 *)&spooner_header_block = 0u;
                    *(uint128 *)dest = 0u;
                    *(uint128 *)&dest[16] = 0u;
                    *(uint128 *)buf = 0u;
                    *(uint128 *)&buf[16] = 0u;
                    spooner_file_kind = current_spooner_file_kind_2;
                    pointer_2 = fopen("/data/leonida/config/teleport_author.txt", "rb");
                    if (pointer_2) {
                        pointer_3 = pointer_2;
                        memset(&ptr_, 0, sizeof(ptr_));
                        fread(&ptr_, 1u, 0x1Fu, pointer_2);
                        fclose(pointer_3);
                        sanitize_display_name(buf, (char *)&ptr_);
                    }
                    value_8 = 88 * list_xml_records_3;
                    value_11 = value_14;
                    *pointer_4 = 88 * list_xml_records_3 + 2152;
                    rename_spooner_file_2 = -5;
                    if ((uint32)write_menu_memory(value_11, &maps_int_38669e0, 0x68u))
                        return rename_spooner_file_2;
                    if (list_xml_records_3) {
                        current_spooner_parse_counts = &maps_int_386ea50;
                        value_5 = value_14 + 2152;
                        goto LABEL_64;
                    }
                    return 0;
                }
            } else {
                current_spooner_file_kind_2 = current_spooner_file_kind;
                if ((uint32)pointer_1 != 19) {
                    if ((uint32)pointer_1 != 16)
                        goto LABEL_54;
                    delete_spooner_file_2 = delete_spooner_file();
                    if (delete_spooner_file_2 == -3)
                        goto LABEL_29;
                    rename_spooner_file_2 = delete_spooner_file_2;
                    if (!delete_spooner_file_2) {
                        log_printf("helper: deleted %s", &spooner_file_path);
                        goto LABEL_54;
                    }
                    goto LABEL_52;
                }
                memset(&ptr_, 0, sizeof(ptr_));
                if (!(uint32)read_menu_memory(value_14 + 104, &ptr_, 0x20u)) {
                    HIGH8((*(Vec256 *)&ptr).m256_f32[7]) = 0;
                    rename_spooner_file_2 = rename_spooner_file(&ptr_);
                    if (rename_spooner_file_2 == -3) {
                        log_printf("helper: %s: that file changed or is no longer listed: Reload folder", spooner_folder_path);
                    } else if (!rename_spooner_file_2) {
                        log_printf("helper: renamed %s to %s", &spooner_file_path, (char *)&ptr_);
                    }
                    goto LABEL_52;
                }
            }
        } else {
            current_spooner_file_kind_2 = current_spooner_file_kind;
            if (is_direct_memory_access_enabled)
                game_memory = copy_game_memory_direct(value_14 + 19752, spooner_record_buffer, 0x3C40u, 0);
            else
                game_memory = read_game_memory((void *)pid, (int)value_14 + 19752, spooner_record_buffer, 15424);
            if (!game_memory) {
                validate_spooner_record_2 = validate_spooner_record(current_spooner_file_kind_3[0]);
                if (validate_spooner_record_2) {
                    rename_spooner_file_2 = validate_spooner_record_2;
                    log_printf("helper: %s: the menu's record is not valid: nothing written", spooner_folder_path);
                    return rename_spooner_file_2;
                }
                goto LABEL_46;
            }
        }
        return (uint32)-5;
    }
    if (current_spooner_file_kind == 3)
        current_spooner_attachment_value_2 = (uint32)spooner_attachment_value;
    list_xml_records_2 =
        list_xml_records(current_spooner_file_kind_3[0], 0, 0, (uint32)&value_12, (uint32)&value_13, 0, dest, &spooner_entry_ids);
    if (list_xml_records_2 <= 0) {
        rename_spooner_file_2 = list_xml_records_2;
        if (list_xml_records_2)
            return rename_spooner_file_2;
    LABEL_29:
        log_printf("helper: %s: that file is not in the folder any more (FTP edit?): Reload folder", spooner_folder_path);
        return (uint32)-3;
    }
    log_printf("helper: read %s (%u entries)", &spooner_file_path, (uint16)spooner_entry_count);
    if ((uint8)current_spooner_file_kind < 4u) {
        current_spooner_entry_count = (uint16)spooner_entry_count;
        current_spooner_attachment_value = current_spooner_attachment_value_2;
        spooner_attachment_value = current_spooner_attachment_value_2;
        value_6 = (uint16)spooner_entry_count - (uint32)current_spooner_attachment_value_2;
        if ((uint16)spooner_entry_count < (uint32)current_spooner_attachment_value_2)
            value_6 = 0;
        value_7 = 256;
        if (value_6 < 0x100)
            value_7 = value_6;
        *pointer_4 = 8 * value_7 + 104;
        rename_spooner_file_2 = -5;
        if ((uint32)write_menu_memory(value_2, dest, 0x58u))
            return rename_spooner_file_2;
        if (current_spooner_attachment_value < current_spooner_entry_count) {
            value_8 = 8 * value_7;
            current_spooner_parse_counts = (int *)((char *)&spooner_entry_ids + 8 * current_spooner_attachment_value);
            value_5 = value_14 + 104;
        LABEL_64:
            value_4 = value_8;
            return 5 * (uint32)((uint32)write_menu_memory(value_5, current_spooner_parse_counts, value_4) == 0) - 5;
        }
        return 0;
    }
    if (spooner_skipped_count)
        log_printf("helper: %s: %u entries left out, the first: %s", &spooner_file_path, spooner_skipped_count, spooner_first_skipped_name);
    *pointer_4 = 35176;
    rename_spooner_file_2 = -5;
    if (!(uint32)write_menu_memory(value_2, dest, 0x58u)) {
        current_spooner_parse_counts = &spooner_parse_counts;
        value_4 = 15424;
        value_5 = value_14 + 19752;
        return 5 * (uint32)((uint32)write_menu_memory(value_5, current_spooner_parse_counts, value_4) == 0) - 5;
    }
    return rename_spooner_file_2;
}

// Scans one XML category folder and builds its list or loads one record.
int64 list_xml_records(uint32 arg_1, void *pointer_1, int arg_2, uint32 *pointer_2, int *pointer_3, char *text_1, char *s2, void *dest) {
    uint32 value_1, current_spooner_parse_counts_3, value_13, value_15, value_16, value_29;
    int64 value_2, value_3, i, current_spooner_parse_counts_4, value_14, value_25, value_26;
    int value_4, text_file_limited, value_6, value_8, value_9, value_10, value_11, value_12, value_18, value_20, value_22, value_23,
        value_24, value_28;
    uint64 value_5, value_17, value_19, value_21, value_27;
    bool value_7;
    uint8 current_spooner_file_path;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    Vec256 vector_1;
    int value_30;
    void *malloc_thunk_2;
    char *text_2;
    DIR *pointer_4;
    DIR *pointer_5;
    char *text_3;
    char *text_4;
    char *text;
    int *current_spooner_parse_counts;
    char *text_5;
    char *text_6;
    int *current_spooner_parse_counts_2;
    char *text_7;
    char *text_8;
    char *text_9;
    uint8 *pointer_6;
    char *text_10;
    uint8 *current_xml_listing_text;
    int *current_spooner_parse_counts_5;
    uint8 *pointer_7;
    uint8 *pointer_8;
    char s[208];
    char buffer_1[32];
    uint8 buffer_2[24];
    uint32 *pointer_9;
    char *text_11;
    char *text_12;
    char *text_13;
    int *pointer_10;
    void *ptr_;
    void *base;
    DIR *dirp;

    text_13 = text_1;
    pointer_10 = pointer_3;
    value_28 = arg_2;
    value_29 = arg_1;
    if (arg_1 == 3) {
        malloc_thunk_2 = malloc_thunk(0x100001u);
        if (!malloc_thunk_2) {
            value_1 = -12;
            *pointer_10 = 0;
            *pointer_2 = 0;
            return value_1;
        }
    } else {
        malloc_thunk_2 = &maps_data_387aaa0;
    }
    snprintf(s, 0xC8u, "%s/%s", "/data/leonida/xml", *((char **)&data_a35e90 + 5 * value_29));
    pointer_9 = pointer_2;
    *pointer_10 = 0;
    text_2 = text_13;
    *pointer_2 = 0;
    if (text_2)
        *text_2 = 0;
    pointer_4 = (DIR *)opendir(s);
    if (pointer_4) {
        pointer_5 = pointer_4;
        base = pointer_1;
        ptr_ = malloc_thunk_2;
        text_3 = (char *)readdir(pointer_4);
        value_30 = 0;
        if (text_3) {
            text_4 = text_3;
            text = "over 64 KB";
            current_spooner_parse_counts = &spooner_parse_counts;
            value_30 = 0;
            dirp = pointer_5;
            value_2 = 0x10000;
            text_12 = s2 + 32;
            if (value_29 == 3) {
                text = "over 1 MB";
                value_2 = 0x100000;
            }
            value_3 = 393216;
            if (value_29 <= 3)
                value_3 = value_2;
            text_5 = "over 384 KB";
            if (value_29 <= 3)
                text_5 = text;
            value_4 = 0;
            value_26 = value_3;
            text_11 = text_5;
            do {
                if (value_4 == 2000)
                    break;
                text_6 = text_4 + 8;
                current_spooner_parse_counts_2 = current_spooner_parse_counts;
                value_5 = strlen(text_4 + 8);
                if (text_4[8] == 46 || value_5 - 201 < 0xFFFFFFFFFFFFFF3CLL || strcasecmp(&text_6[value_5 - 4], ".xml"))
                    goto LABEL_25;
                snprintf(&spooner_file_path, 0x100u, "%s/%s", s, text_6);
                text_7 = (char *)ptr_;
                text_file_limited = read_text_file_limited(&spooner_file_path, ptr_, &value_27, value_26);
                if (text_file_limited) {
                    text_8 = "not readable";
                    if (text_file_limited == -27)
                        text_8 = text_11;
                LABEL_23:
                    text_9 = text_13;
                    value_6 = *pointer_10;
                    value_7 = text_13 == 0;
                    ++*pointer_10;
                    if (!value_7 && value_6 == 0)
                        snprintf(text_9, 0x12Cu, "%s: %s", text_6, text_8);
                LABEL_25:
                    current_spooner_parse_counts = current_spooner_parse_counts_2;
                    pointer_5 = dirp;
                    goto LABEL_26;
                }
                text_8 = parse_spooner_xml(text_7, value_27, value_29, &vector_1, xml_listing_text);
                if (text_8)
                    goto LABEL_23;
                if (LOW8(vector_1.m256_f32[0])) {
                    if (value_29 < 4)
                        goto LABEL_35;
                } else {
                    snprintf(buffer_1, 0x20u, "%.*s", value_5 - 4, text_6);
                    sanitize_display_name(&vector_1, buffer_1);
                    if (value_29 < 4) {
                    LABEL_35:
                        current_spooner_parse_counts = current_spooner_parse_counts_2;
                        if (WORD4(wide_17)) {
                            text_10 = (char *)base;
                            value_9 = value_30;
                            pointer_5 = dirp;
                            current_xml_listing_text = xml_listing_text;
                            value_10 = -2128831035;
                            do {
                                value_11 = *current_xml_listing_text++;
                                value_10 = 16777619 * (value_10 ^ value_11);
                            } while (current_xml_listing_text < &xml_listing_text[8 * WORD4(wide_17)]);
                        } else {
                            text_10 = (char *)base;
                            value_9 = value_30;
                            pointer_5 = dirp;
                            value_10 = -2128831035;
                        }
                        goto LABEL_63;
                    }
                }
                current_spooner_file_path = spooner_file_path;
                current_spooner_parse_counts = current_spooner_parse_counts_2;
                value_8 = -2128831035;
                if (spooner_file_path) {
                    pointer_5 = dirp;
                    pointer_6 = (uint8 *)&maps_data_3872f11;
                    do {
                        value_8 = 16777619 * (value_8 ^ current_spooner_file_path);
                        current_spooner_file_path = *pointer_6++;
                    } while (current_spooner_file_path);
                } else {
                    pointer_5 = dirp;
                }
                if (value_27) {
                    for (i = 0; i != value_27; ++i) {
                        value_12 = (uint8)text_7[i];
                        value_8 = 16777619 * (value_8 ^ value_12);
                    }
                }
                HIGH32(wide_17) = (value_8 == 0) + value_8;
                current_spooner_parse_counts_3 = 72;
                if ((uint32)spooner_parse_counts < 0x48)
                    current_spooner_parse_counts_3 = spooner_parse_counts;
                current_spooner_parse_counts_4 = current_spooner_parse_counts_3;
                if (spooner_parse_counts) {
                    text_10 = (char *)base;
                    value_9 = value_30;
                    value_13 = 0;
                    value_14 = 0;
                    do {
                        value_15 = HIGH16(current_spooner_parse_counts[value_14 + 22]) + LOW16(current_spooner_parse_counts[value_14 + 23]);
                        value_16 = value_13;
                        if (value_15 < 0x801)
                            value_16 =
                                HIGH16(current_spooner_parse_counts[value_14 + 22]) + LOW16(current_spooner_parse_counts[value_14 + 23]);
                        if (value_15 <= value_13)
                            value_16 = value_13;
                        value_14 += 24;
                        value_13 = value_16;
                    } while (24LL * current_spooner_parse_counts_3 != value_14);
                } else {
                    text_10 = (char *)base;
                    value_9 = value_30;
                    value_16 = 0;
                }
                current_spooner_parse_counts_5 = current_spooner_parse_counts;
                value_17 = (uint64)&current_spooner_parse_counts[24 * current_spooner_parse_counts_3 + 8];
                value_10 = -2128831035;
                do {
                    value_18 = *(uint8 *)current_spooner_parse_counts_5;
                    current_spooner_parse_counts_5 = (int *)((char *)current_spooner_parse_counts_5 + 1);
                    value_10 = 16777619 * (value_10 ^ value_18);
                } while ((uint64)current_spooner_parse_counts_5 < value_17);
                if (value_16) {
                    pointer_7 = (uint8 *)&maps_data_3874cc0;
                    value_19 = (uint64)&current_spooner_parse_counts[value_16 + 1736];
                    do {
                        value_20 = *pointer_7++;
                        value_10 = 16777619 * (value_10 ^ value_20);
                    } while ((uint64)pointer_7 < value_19);
                }
                if (spooner_parse_counts) {
                    value_21 = (uint64)&current_spooner_parse_counts[current_spooner_parse_counts_4 + 3784];
                    pointer_8 = (uint8 *)&maps_data_3876cc0;
                    do {
                        value_22 = *pointer_8++;
                        value_10 = 16777619 * (value_10 ^ value_22);
                    } while ((uint64)pointer_8 < value_21);
                }
            LABEL_63:
                DWORD1(wide_17) = value_10;
                ++*pointer_9;
                if (s2) {
                    if (BYTE11(wide_17) == s2[83] && *(uint64 *)&buffer_2[16] == *((uint64 *)s2 + 8)) {
                        value_23 = WORD4(wide_17);
                        if (WORD4(wide_17) == *((uint16 *)s2 + 40) && value_10 == *((uint32 *)s2 + 19) &&
                            !strncmp((char *)&vector_1, s2, 0x20u) && !strncmp((char *)&wide_16, text_12, 0x20u)) {
                            if (value_29 < 4) {
                                wide_7 = *(uint128 *)&vector_1.m256_f32[4];
                                wide_6 = *(uint128 *)vector_1.m256_f32;
                                wide_9 = *(uint128 *)buffer_2;
                                wide_8 = wide_16;
                                wide_10 = wide_17;
                                AT(uint128, s2, 56) = *(uint128 *)&buffer_2[8];
                                AT(uint128, s2, 72) = wide_10;
                                *((uint128 *)s2 + 2) = wide_8;
                                *((uint128 *)s2 + 3) = wide_9;
                                *(uint128 *)s2 = wide_6;
                                *((uint128 *)s2 + 1) = wide_7;
                                if (dest)
                                    memcpy(dest, xml_listing_text, (uint32)(8 * value_23));
                                goto LABEL_85;
                            }
                            value_24 = *((uint32 *)s2 + 21);
                            if (!value_24 || value_24 == HIGH32(wide_17)) {
                                wide_12 = *(uint128 *)&vector_1.m256_f32[4];
                                wide_11 = *(uint128 *)vector_1.m256_f32;
                                wide_14 = *(uint128 *)buffer_2;
                                wide_13 = wide_16;
                                wide_15 = wide_17;
                                AT(uint128, s2, 56) = *(uint128 *)&buffer_2[8];
                                AT(uint128, s2, 72) = wide_15;
                                *((uint128 *)s2 + 2) = wide_13;
                                *((uint128 *)s2 + 3) = wide_14;
                                *(uint128 *)s2 = wide_11;
                                *((uint128 *)s2 + 1) = wide_12;
                            LABEL_85:
                                closedir(dirp);
                                malloc_thunk_2 = ptr_;
                                value_1 = 1;
                                goto LABEL_79;
                            }
                        }
                    }
                } else if (value_9 < value_28) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    wide_4 = *(uint128 *)buffer_2;
                    wide_3 = wide_16;
                    wide_5 = wide_17;
                    value_25 = 88LL * value_9;
                    value_30 = value_9 + 1;
                    *(uint128 *)&text_10[value_25 + 56] = *(uint128 *)&buffer_2[8];
                    *(uint128 *)&text_10[value_25 + 72] = wide_5;
                    *(uint128 *)&text_10[value_25 + 32] = wide_3;
                    *(uint128 *)&text_10[value_25 + 48] = wide_4;
                    *(uint128 *)&text_10[value_25] = wide_1;
                    *(uint128 *)&text_10[value_25 + 16] = wide_2;
                }
            LABEL_26:
                ++value_4;
                text_4 = (char *)readdir(pointer_5);
            } while (text_4);
        }
        closedir(pointer_5);
        malloc_thunk_2 = ptr_;
        value_1 = 0;
        if (!s2) {
            value_1 = value_30;
            qsort(base, value_30, 0x58u, compare_xml_list_entries);
        }
    } else {
        value_1 = -*__error();
    }
LABEL_79:
    if (malloc_thunk_2 != &maps_data_387aaa0)
        free_thunk(malloc_thunk_2);
    return value_1;
}

// Checks and clamps a spooner record and its attachments sent by the menu.
int64 validate_spooner_record(int arg_1) {
    int64 result, value_2, value_3, value_5, value_17, value_18, value_19, value_22, value_24, value_26, value_27, value_31, value_32,
        value_33;
    int64 value_34;
    uint32 value_1, value_11, value_12, value_15, value_16, value_21;
    int128 wide_1, wide_2;
    int value_4, value_6, value_7, value_29, value_30, current_spooner_attachment_index, value_35;
    char value_8, value_10, value_23, value_25, value_28;
    uint8 value_9, value_13;
    uint16 value_14;
    bool value_20;
    Vec256 vector_1, vector_2;
    char *text_1;
    int *pointer_1;
    int *pointer_2;

    result = 4294967274LL;
    value_31 = 0;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)(spooner_record_buffer[0] - 73) >= 0xFFFFFFB8 && (arg_1 != 5 || maps_byte_3876ebe == 2)) {
        text_1 = (char *)&maps_data_3876ec8;
        value_1 = 0;
        value_34 = (uint32)spooner_record_buffer[0];
        value_35 = arg_1;
        while (1) {
            value_33 = value_1;
            value_2 = 24LL * value_1;
            wide_1 = *(uint128 *)&spooner_record_buffer[value_2 + 26];
            pointer_1 = &spooner_record_buffer[value_2 + 8];
            pointer_2 = &spooner_record_buffer[value_2 + 26];
            value_3 = 0;
            value_32 = *(uint64 *)&spooner_record_buffer[value_2 + 30];
            wide_2 = wide_1;
            HIGH8(value_32) = 0;
            while (1) {
                value_4 = *((char *)&wide_2 + value_3);
                if (!*((uint8 *)&wide_2 + value_3))
                    break;
                if (!isalnum(*((uint8 *)&wide_2 + value_3)) && !memchr("_.-", value_4, 4u))
                    LOW8(value_4) = 95;
                text_1[value_3++] = value_4;
                if (value_3 == 23) {
                    LOW32(value_3) = 23;
                    break;
                }
            }
            memset((char *)pointer_2 + (uint32)value_3, 0, 24 - (int)value_3);
            *((uint16 *)pointer_1 + 35) = 0;
            value_5 = value_34;
            value_6 = value_35;
            value_7 = value_33;
            value_8 = *((uint8 *)pointer_1 + 62);
            if ((uint8)(value_8 - 4) < 0xFDu)
                return 4294967274LL;
            if (!*(uint64 *)pointer_1)
                return 4294967274LL;
            value_9 = *((uint8 *)pointer_1 + 68);
            if (value_9 > 2u || value_8 != 1 && (value_9 || spooner_record_buffer[value_33 + 3784]))
                return 4294967274LL;
            value_10 = *((uint8 *)pointer_1 + 63);
            if (value_10 < 0)
                return 4294967274LL;
            if ((value_10 & 0x60) == 0x60)
                return 4294967274LL;
            if ((value_10 & 0x20) != 0) {
                if (value_8 != 2)
                    return 4294967274LL;
                if (!((uint32)value_33 | value_35 ^ 5))
                    return 4294967274LL;
                value_11 = *((char *)pointer_1 + 66);
                if ((uint32)value_34 <= value_11 || (uint32)value_33 == value_11)
                    return 4294967274LL;
            }
            if ((uint8)value_10 >= 0x40u) {
                value_12 = *((char *)pointer_1 + 66);
                if ((uint32)value_34 <= value_12 || (uint32)value_33 == value_12)
                    return 4294967274LL;
            }
            if (value_8 == 1) {
                value_13 = *((uint8 *)pointer_1 + 67);
                value_14 = *((uint16 *)pointer_1 + 30);
                value_15 = 2 * (value_13 & 1);
                value_16 = value_14 - value_15;
                if (value_14 < value_15)
                    value_16 = 0;
                value_17 = *((uint16 *)pointer_1 + 29);
                if (value_14 + (uint32) * ((uint16 *)pointer_1 + 29) > 0x800 || value_15 > value_14 ||
                    value_15 < value_14 && (value_16 < 3 || (value_16 & 0xE01) != 1) ||
                    (value_13 & 1) != 0 && !spooner_record_buffer[value_17 + 1736] || value_13 > 0xBu ||
                    !(value_13 & 1 | (value_13 == 0))) {
                    value_14 = 0;
                    *((uint16 *)pointer_1 + 30) = 0;
                    *((uint8 *)pointer_1 + 67) = 0;
                }
                if ((value_15 | 1) < value_14) {
                    value_18 = (uint32)(4 * value_17);
                    value_19 = value_15 + 1737LL;
                    while (*(int *)((char *)&spooner_record_buffer[value_19] + value_18)) {
                        value_20 = value_19 - 1734 < (uint64)value_14;
                        value_19 += 2;
                        if (!value_20)
                            goto LABEL_55;
                    }
                    return 4294967274LL;
                }
            } else {
                *((uint8 *)pointer_1 + 67) = 0;
                value_21 = *((uint16 *)pointer_1 + 30);
                if (value_21 <= 0xFA && value_8 == 2 && value_21 + *((uint16 *)pointer_1 + 29) < 0x801 ||
                    (LOW16(value_21) = 0, *((uint16 *)pointer_1 + 30) = 0, value_8 == 2)) {
                    if ((uint16)value_21) {
                        value_22 = 0;
                        while (spooner_record_buffer[*((uint16 *)pointer_1 + 29) + 1736 + value_22]) {
                            if ((uint16)value_21 == (uint32)++value_22)
                                goto LABEL_55;
                        }
                        return 4294967274LL;
                    }
                }
            }
        LABEL_55:
            if (!(value_7 | value_6 ^ 5))
                break;
            value_23 = *((uint8 *)pointer_1 + 66);
            if (value_7 == value_23 || value_23 < -3 || (int)value_5 <= value_23)
                break;
            if (*((uint8 *)pointer_1 + 64) >= 6u)
                goto LABEL_60;
        LABEL_61:
            if ((uint16)(*((uint16 *)pointer_1 + 28) - 1001) <= 0xFC20u)
                *((uint16 *)pointer_1 + 28) = 100;
            value_1 = value_7 + 1;
            text_1 += 96;
            if (value_1 == (uint32)value_5) {
                value_24 = 0;
                while (1) {
                    value_25 = HIGH8(spooner_record_buffer[24 * value_24 + 23]);
                    if ((value_25 & 0x20) != 0) {
                        value_27 = SBYTE2(spooner_record_buffer[24 * value_24 + 24]);
                        if (value_27 < 0)
                            return 4294967274LL;
                        if ((value_25 & 0x10) != 0)
                            return 4294967274LL;
                        if (BYTE2(spooner_record_buffer[24 * value_27 + 23]) != 2)
                            return 4294967274LL;
                        value_28 = *((uint8 *)vector_1.m256_f32 + value_27);
                        *((uint8 *)vector_1.m256_f32 + value_27) = value_28 + 1;
                        if (value_28)
                            return 4294967274LL;
                    } else if ((value_25 & 0x40) != 0) {
                        value_26 = SBYTE2(spooner_record_buffer[24 * value_24 + 24]);
                        if (value_26 < 0 || BYTE2(spooner_record_buffer[24 * value_26 + 23]) != 2)
                            return 4294967274LL;
                    }
                    if ((int)value_24 >= 0)
                        break;
                LABEL_66:
                    if (++value_24 == value_5) {
                        current_spooner_attachment_index = 100;
                        if ((uint32)spooner_attachment_index < 0x64)
                            current_spooner_attachment_index = spooner_attachment_index;
                        result = 0;
                        spooner_attachment_index = current_spooner_attachment_index;
                        return result;
                    }
                }
                value_29 = 0;
                value_30 = value_24;
                while (value_30 < (int)value_5 && value_29 <= (int)value_5) {
                    ++value_29;
                    value_30 = SBYTE2(spooner_record_buffer[24 * value_30 + 24]);
                    if (value_30 < 0)
                        goto LABEL_66;
                }
                return 4294967274LL;
            }
        }
        *((uint8 *)pointer_1 + 66) = -1;
        if (*((uint8 *)pointer_1 + 64) < 6u)
            goto LABEL_61;
    LABEL_60:
        *((uint8 *)pointer_1 + 64) = 0;
        goto LABEL_61;
    }
    return result;
}

// Writes the menu's record as a new XML file under a free name.
int64 save_spooner_file(void) {
    int64 current_spooner_file_kind, result, value_1, value_3, value_5, list_xml_records_3, value_15, current_spooner_owner_id,
        current_spooner_file_kind_2;
    uint32 value_2, value_4, value_6;
    int value_7, value_8, value_9, value_10, value_11, value_12, value_13, list_xml_records_2, value_14, strcmp_2, value_16, value_17,
        value_18, value_19;
    int list_xml_records_4;
    double amount_1, amount_2, amount_3;
    Vec256 vector_1, vector_2;
    int128 wide_1, wide_2, wide_3;
    uint8 *current_spooner_entry_ids;
    int *current_spooner_record_buffer;
    int *pointer_1;
    uint8 *pointer_2;
    int *pointer_3;
    int *pointer_4;
    uint8 *pointer_5;
    uint32 *pointer_6;
    char *current_spooner_name_list;
    char *text;
    char *text_1;
    char buf[168];
    char buffer_1[48];
    char *text_2;
    uint32 *pointer_7;

    current_spooner_file_kind = (uint8)spooner_file_kind;
    result = 4294967274LL;
    if ((uint8)(spooner_file_kind - 6) < 0xFBu || (uint16)spooner_entry_count > 0xFFu ||
        data_a35e90[10 * (uint8)spooner_file_kind + 8] < (int)(uint16)spooner_entry_count ||
        spooner_owner_id == 0 && ((uint8)spooner_file_kind < 3u || spooner_file_kind == 5)) {
        return result;
    }
    if ((uint8)spooner_file_kind < 4u && spooner_entry_count != 0) {
        value_1 = 0;
        while (*((uint32 *)&spooner_entry_ids + 2 * value_1) ||
               spooner_file_kind == 3 && *((uint32 *)&spooner_entry_ids + 2 * value_1 + 1)) {
            if (++value_1 >= (uint64)(uint16)spooner_entry_count)
                goto LABEL_7;
        }
        return result;
    }
LABEL_7:
    if ((uint8)spooner_file_kind >= 4u) {
        if (spooner_record_buffer[0] != (uint16)spooner_entry_count || spooner_file_kind == 5 && spooner_owner_id != maps_long_3876e80)
            return result;
        spooner_header_block = 0;
        goto LABEL_21;
    }
    if (spooner_file_kind == 1) {
        spooner_save_flag = 0;
    } else {
        spooner_header_block = 0;
        if (spooner_file_kind != 2) {
        LABEL_21:
            spooner_save_flag = 0;
            if ((uint8)(spooner_file_kind - 3) <= 1u)
                spooner_owner_id = 0;
        }
    }
    vector_2 = *(Vec256 *)dest;
    HIGH8(vector_2.m256_f32[7]) = 0;
    sanitize_display_name(dest, (char *)&vector_2);
    vector_2 = *(Vec256 *)buf;
    HIGH8(vector_2.m256_f32[7]) = 0;
    sanitize_display_name(buf, (char *)&vector_2);
    if (!buf[0])
        strcpy(buf, "unknown");
    if ((uint8)current_spooner_file_kind < 4u) {
        if (spooner_entry_count) {
            current_spooner_entry_ids = (uint8 *)&spooner_entry_ids;
            value_8 = -2128831035;
            do {
                value_9 = *current_spooner_entry_ids++;
                value_8 = 16777619 * (value_8 ^ value_9);
            } while (current_spooner_entry_ids < (uint8 *)&spooner_entry_ids + 8 * (uint16)spooner_entry_count);
        } else {
            value_8 = -2128831035;
        }
    } else {
        value_2 = 72;
        if (spooner_record_buffer[0] < 0x48u)
            value_2 = spooner_record_buffer[0];
        value_3 = value_2;
        if (spooner_record_buffer[0]) {
            value_4 = 0;
            value_5 = 0;
            do {
                value_6 = HIGH16(spooner_record_buffer[value_5 + 22]) + LOW16(spooner_record_buffer[value_5 + 23]);
                value_7 = value_4;
                if (value_6 < 0x801)
                    value_7 = HIGH16(spooner_record_buffer[value_5 + 22]) + LOW16(spooner_record_buffer[value_5 + 23]);
                if (value_6 <= value_4)
                    value_7 = value_4;
                value_5 += 24;
                value_4 = value_7;
            } while (24LL * value_2 != value_5);
        } else {
            value_7 = 0;
        }
        current_spooner_record_buffer = spooner_record_buffer;
        pointer_1 = &spooner_record_buffer[24 * value_2 + 8];
        value_8 = -2128831035;
        do {
            value_10 = *(uint8 *)current_spooner_record_buffer;
            current_spooner_record_buffer = (int *)((char *)current_spooner_record_buffer + 1);
            value_8 = 16777619 * (value_8 ^ value_10);
        } while (current_spooner_record_buffer < pointer_1);
        if (value_7) {
            pointer_2 = (uint8 *)&maps_data_3878980;
            pointer_3 = &spooner_record_buffer[value_7 + 1736];
            do {
                value_11 = *pointer_2++;
                value_8 = 16777619 * (value_8 ^ value_11);
            } while (pointer_2 < (uint8 *)pointer_3);
        }
        if (spooner_record_buffer[0]) {
            pointer_4 = &spooner_record_buffer[value_3 + 3784];
            pointer_5 = (uint8 *)&maps_data_387a980;
            do {
                value_12 = *pointer_5++;
                value_8 = 16777619 * (value_8 ^ value_12);
            } while (pointer_5 < (uint8 *)pointer_4);
        }
    }
    maps_int_3866a3c = value_8;
    spooner_attachment_value = 0;
    pointer_6 = &data_a35e90[10 * current_spooner_file_kind];
    current_spooner_file_kind_2 = current_spooner_file_kind;
    amount_1 = *(double *)&buf[24];
    amount_2 = *(double *)dest;
    amount_3 = *(double *)buf;
    current_spooner_owner_id = spooner_owner_id;
    wide_3 = *(uint128 *)&spooner_header_block;
    wide_1 = *(uint128 *)buf;
    wide_2 = *(uint128 *)&buf[16];
    vector_1 = *(Vec256 *)dest;
    if (dest[0]) {
        if ((uint32)list_xml_records((uint8)spooner_file_kind, 0, 0, (uint32)&value_17, (uint32)&value_18, 0, (char *)&vector_1,
                                     &maps_data_38eb880) == 1 &&
            (uint32)wide_3 == spooner_header_block && BYTE10(wide_3) == spooner_save_flag) {
            result = 1;
            if ((uint8)current_spooner_file_kind > 3u)
                return result;
            value_13 = memcmp(&maps_data_38eb880, &spooner_entry_ids, 8 * (uint32)(uint16)spooner_entry_count);
            result = 1;
            if (!value_13)
                return result;
        }
        if (dest[0])
            goto LABEL_59;
    }
    current_spooner_name_list = spooner_name_list;
    amount_1 = 0.0;
    list_xml_records_2 =
        list_xml_records((uint8)spooner_file_kind, (uint32)spooner_name_list, 200, (uint32)&value_17, (uint32)&value_18, 0, 0, 0);
    if (dest[0]) {
    LABEL_59:
        text = (char *)*((uint64 *)pointer_6 + 3);
    } else {
        text = (char *)*((uint64 *)pointer_6 + 3);
        pointer_7 = pointer_6;
        list_xml_records_3 = list_xml_records_2;
        value_14 = 1;
        list_xml_records_4 = list_xml_records_2;
        text_2 = text;
        do {
            value_19 = value_14;
            snprintf((char *)&vector_2, 0x20u, "%s %d", text, value_14);
            if (list_xml_records_4 <= 0)
                goto LABEL_61;
            value_15 = 1;
            do {
                strcmp_2 = strcmp(current_spooner_name_list, &vector_2);
                if (value_15 >= list_xml_records_3)
                    break;
                current_spooner_name_list += 88;
                ++value_15;
            } while (strcmp_2);
            text = text_2;
            current_spooner_name_list = spooner_name_list;
            if (strcmp_2)
            LABEL_61:
                strcpy(dest, (char *)&vector_2);
            value_14 = value_19 + 1;
        } while (!dest[0]);
        pointer_6 = pointer_7;
    }
    ((uint8 * (*)()) make_safe_file_name)(&buf[120], dest, text, amount_1, amount_2, amount_3);
    ((uint8 * (*)()) make_safe_file_name)(buffer_1, buf, "unknown", amount_1, amount_2, amount_3);
    text_1 = *(char **)pointer_6;
    snprintf(&spooner_file_path, 0x100u, "%s/%s/%s_by_%s.xml", "/data/leonida/xml", text_1, &buf[120], buffer_1);
    if (!stat(&spooner_file_path, buf) || *__error() != 2) {
        value_16 = 2;
        while (1) {
            snprintf(&spooner_file_path, 0x100u, "%s/%s/%s_by_%s (%d).xml", "/data/leonida/xml", text_1, &buf[120], buffer_1, value_16);
            if (stat(&spooner_file_path, buf)) {
                if (*__error() == 2)
                    break;
            }
            if (++value_16 == 100)
                return 4294967279LL;
        }
    }
    if ((uint8)current_spooner_file_kind_2 < 4u)
        write_xml_record_header();
    else
        build_spooner_xml();
    return ((int64 (*)())write_file_atomically)(&spooner_file_path, xml_output_buffer);
}

// Finds the chosen XML record and removes its file. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 delete_spooner_file() {
    uint32 value_1;
    int list_xml_records_2;
    int buffer_1[4];

    value_1 = 0;
    list_xml_records_2 = list_xml_records((uint8)spooner_file_kind, 0, 0, (uint32)buffer_1, (uint32)&buffer_1[1], 0, dest, 0);
    if (list_xml_records_2 <= 0) {
        if (!list_xml_records_2)
            return (uint32)-3;
        return (uint32)list_xml_records_2;
    } else if (remove(&spooner_file_path)) {
        return (uint32) - *__error();
    }
    return value_1;
}

// Gives a saved XML record a new name and file name.
int64 rename_spooner_file(int64 arg_1) {
    double amount_1, amount_2, amount_3;
    int current_spooner_file_kind, value_1, hash_path, xml_name_attribute, value_11, value_12, value_13, value_16, is_xml_name_taken_3,
        is_xml_name_taken_4, hash_spooner_record_2, hash_path_2, value_17, value_18;
    uint32 hash_xml_file_2, is_xml_name_taken_2;
    int64 value_2, buf_72, buf_192, current_spooner_owner_id, current_spooner_owner_id_2, value_19, value_20, value_21;
    uint64 value_3, value_5, value_6, value_9, value_10, value_14, value_15, n, value_22;
    bool value_4, is_same_record_header_2, value_7;
    char value_8;
    int16 buf_128;
    int128 buf_288, wide_1, wide_2, wide_3, wide_4;
    Vec256 vector_1;
    char *text_1;
    char *current_spooner_file_path;
    char *text_2;
    char *xml_escape_text_2;
    char *text_3;
    void *pointer_1;
    void *pointer_2;
    char buffer_1[208];
    char dest[208];
    char s[320];
    uint32 buf[18];
    uint32 buf_120[2];
    uint128 buf_240[3];
    uint8 buffer_2[76];
    char buffer_3[32];
    int64 buffer_4[6];

    amount_1 = *(double *)&buf[24];
    amount_2 = *(double *)dest;
    amount_3 = *(double *)buf;
    current_spooner_file_kind = (uint8)spooner_file_kind;
    hash_xml_file_2 = -22;
    current_spooner_owner_id = spooner_owner_id;
    wide_1 = *(uint128 *)&spooner_header_block;
    current_spooner_owner_id_2 = spooner_owner_id;
    wide_4 = *(uint128 *)&spooner_header_block;
    buf_240[2] = *(uint128 *)buf;
    buf_288 = *(uint128 *)&buf[16];
    buf_240[0] = *(uint128 *)dest;
    buf_240[1] = *(uint128 *)&dest[16];
    wide_2 = *(uint128 *)buf;
    wide_3 = *(uint128 *)&buf[16];
    vector_1 = *(Vec256 *)dest;
    if ((uint8)(spooner_file_kind - 6) >= 0xFEu) {
        if (spooner_attachment_value) {
            ((uint64 (*)())sanitize_display_name)(buffer_3, arg_1, *(double *)&buf[24], *(double *)buf, *(double *)dest);
            if (buffer_3[0]) {
                hash_xml_file_2 = -3;
                if ((uint32)list_xml_records(current_spooner_file_kind, 0, 0, (uint32)&value_17, (uint32)&value_18, 0, (char *)&vector_1,
                                             0) == 1) {
                    value_1 = HIGH32(wide_4);
                    if (HIGH32(wide_4) == HIGH32(wide_1)) {
                        is_xml_name_taken_2 = is_xml_name_taken((uint8)spooner_file_kind, buffer_3);
                        if ((is_xml_name_taken_2 & 0x80000000) != 0)
                            return is_xml_name_taken_2;
                        hash_xml_file_2 = -17;
                        if (!is_xml_name_taken_2) {
                            is_xml_name_taken_2 = ((int64 (*)())hash_xml_file)((struct stat *)buf_120);
                            if (is_xml_name_taken_2)
                                return is_xml_name_taken_2;
                            is_xml_name_taken_2 = read_text_file_limited(&spooner_file_path, xml_read_buffer, &value_22, 393216);
                            if (is_xml_name_taken_2)
                                return is_xml_name_taken_2;
                            value_2 = value_22;
                            hash_xml_file_2 = -22;
                            if (!parse_spooner_xml(xml_read_buffer, value_22, (uint8)spooner_file_kind, buffer_2, &maps_data_39b3890)) {
                                if (!buffer_2[0]) {
                                    text_1 = strrchr(&spooner_file_path, 47);
                                    current_spooner_file_path = text_1 + 1;
                                    if (!text_1)
                                        current_spooner_file_path = &spooner_file_path;
                                    value_3 = strlen(current_spooner_file_path);
                                    value_4 = value_3 < 4;
                                    value_5 = value_3 - 4;
                                    value_6 = 0;
                                    if (!value_4)
                                        value_6 = value_5;
                                    snprintf(s, 0x20u, "%.*s", value_6, current_spooner_file_path);
                                    ((uint64 (*)())sanitize_display_name)(buffer_2, s, amount_1, amount_3, amount_2);
                                }
                                hash_spooner_record_2 = hash_spooner_record(&spooner_parse_counts);
                                hash_path = hash_path_and_bytes(xml_read_buffer, value_2);
                                hash_path_2 = hash_path;
                                is_same_record_header_2 = is_same_record_header(buffer_2, buf_240);
                                value_7 = hash_path == value_1;
                                hash_xml_file_2 = -70;
                                if (is_same_record_header_2 && value_7) {
                                    xml_name_attribute = find_xml_name_attribute(value_2, (uint8)spooner_file_kind, buffer_4, &value_21);
                                    hash_xml_file_2 = -22;
                                    if (xml_name_attribute) {
                                        if (xml_name_attribute == 1) {
                                            text_2 = dest;
                                            value_8 = 34;
                                            if (xml_read_buffer[buffer_4[0]] == 39) {
                                                text_2 = dest;
                                                value_8 = 5 * (strchr(buffer_3, 39) == 0) + 34;
                                            }
                                        } else {
                                            text_2 = (char *)stpcpy(dest, " name=");
                                            value_8 = 34;
                                        }
                                        *text_2 = value_8;
                                        xml_escape_text_2 = (char *)((char *(*)())xml_escape_text)(text_2 + 1);
                                        *xml_escape_text_2 = value_8;
                                        hash_xml_file_2 = -27;
                                        value_9 = value_22 + buffer_4[0] - value_21 + xml_escape_text_2 - dest + 1;
                                        if (value_9 <= 0x60000) {
                                            text_3 = &xml_read_buffer[buffer_4[0]];
                                            value_10 = xml_escape_text_2 - dest + 1;
                                            memmove(&xml_read_buffer[buffer_4[0] + value_10], &xml_read_buffer[value_21],
                                                    value_22 - value_21 + 1);
                                            memcpy(text_3, dest, value_10);
                                            hash_xml_file_2 = -63;
                                            if ((uint32)snprintf(buffer_1, 0xC8u, "%s/%s", "/data/leonida/xml",
                                                                 *((char **)&data_a35e90 + 5 * (uint8)spooner_file_kind)) <= 0xC7) {
                                                value_11 = 0;
                                                n = value_9;
                                                while (1) {
                                                    if ((uint32)snprintf(s, 0x140u, "%s/.rename-%08x-%02d.tmp", buffer_1, value_1,
                                                                         value_11) > 0x13F)
                                                        return hash_xml_file_2;
                                                    value_12 = open(s, 2561, buf_128 & 0x1FF);
                                                    if (value_12 >= 0)
                                                        break;
                                                    if (*__error() == 17) {
                                                        value_7 = value_11++ == 99;
                                                        if (!value_7)
                                                            continue;
                                                    }
                                                    return (uint32) - *__error();
                                                }
                                                value_13 = value_12;
                                                pointer_1 = fdopen(value_12, "wb");
                                                if (pointer_1) {
                                                    pointer_2 = pointer_1;
                                                    if (fchmod(value_13, buf_128 & 0x1FF)) {
                                                        fclose(pointer_2);
                                                    LABEL_36:
                                                        unlink(s);
                                                        return (uint32)-5;
                                                    }
                                                    value_14 = n;
                                                    value_15 = fwrite(xml_read_buffer, 1u, n, pointer_2);
                                                    value_16 = fclose(pointer_2);
                                                    if (value_15 != value_14 || value_16)
                                                        goto LABEL_36;
                                                    hash_xml_file_2 = ((int64 (*)())hash_xml_file)((struct stat *)buf);
                                                    if (!hash_xml_file_2) {
                                                        hash_xml_file_2 = -70;
                                                        if (buf_120[0] == buf[0] && buf_120[1] == buf[1] && buf_192 == buf_72 &&
                                                            value_19 == value_20) {
                                                            is_xml_name_taken_3 = is_xml_name_taken((uint8)spooner_file_kind, buffer_3);
                                                            if (is_xml_name_taken_3) {
                                                                is_xml_name_taken_4 = is_xml_name_taken_3;
                                                                unlink(s);
                                                                hash_xml_file_2 = -17;
                                                                if (is_xml_name_taken_4 < 0)
                                                                    return (uint32)is_xml_name_taken_4;
                                                                return hash_xml_file_2;
                                                            }
                                                            if (!rename(s, &spooner_file_path))
                                                                return 0;
                                                            hash_xml_file_2 = -*__error();
                                                        }
                                                    }
                                                } else {
                                                    hash_xml_file_2 = -*__error();
                                                    close(value_13);
                                                }
                                                unlink(s);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return hash_xml_file_2;
}

// ============================================================================
//  XML Contents
// ============================================================================

// Parses a spooner map or vehicle XML file and returns an error text on failure.
const char *parse_spooner_xml(const char *text_1, uint64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_77, value_82, value_117, value_128, value_186, value_211, value_220;
    uint64 value_2, value_3, value_6, value_9, value_10, value_11, value_12, value_13, value_15, value_17, value_19, value_26, value_44,
        value_48;
    uint64 value_51, value_54, value_101, value_104, value_105, value_107, value_108, value_111, value_112, value_114, value_118, value_119,
        value_132, value_137;
    uint64 value_141, value_145, value_170, value_187, value_199, value_201, value_203, value_204, value_205, value_213, value_214,
        value_216, value_217, value_218;
    uint64 value_221;
    int value_4, value_8, value_20, value_23, value_25, value_30, attribute, value_41, value_43, value_47, value_50, value_53, value_64,
        value_70;
    int xml_parse_flag_2, xml_parse_flag_3, xml_parse_flag_4, value_78, value_79, xml_parse_unsigned_3, xml_parse_unsigned_4, value_80,
        value_81, value_83, xml_parse_flag_5, value_87, value_89, value_90;
    int xml_parse_unsigned_7, value_98, model_hash, model_hash_2, value_99, value_103, value_110, xml_next_attribute_2, value_116,
        xml_next_attribute_3, value_120, value_122, value_123, value_125;
    int xml_next_attribute_4, value_133, value_134, value_136, value_138, value_140, value_142, value_144, value_148, value_149, value_153,
        value_156, value_159, value_161;
    int m, value_167, value_171, value_172, value_173, value_174, value_177, value_179, value_180, value_182, value_184, value_200,
        value_206, value_207;
    int64 value_5, value_7, value_16, value_29, value_31, value_32, value_33, value_34, value_36, value_37, value_38, value_39, value_40,
        value_56;
    int64 value_58, value_61, value_62, value_65, value_66, value_67, value_68, value_71, value_72, value_73, value_74, value_76, value_84,
        value_85;
    int64 value_86, value_88, value_91, value_95, value_96, value_100, value_102, value_109, value_113, value_127, value_129, value_130,
        value_131, value_147;
    int64 value_158, value_160, value_162, value_163, value_164, ii, value_168, value_175, value_176, value_178, value_181, value_185,
        value_188, value_189;
    int64 value_190, value_192, value_193, value_194, value_195, value_196, value_198, value_202, value_208, value_209, value_210,
        value_212, value_215, value_219;
    int64 n;
    BOOL value_14;
    char value_18, value_22, value_27, value_28, value_42, value_46, value_49, value_52, value_75, value_92, value_93, value_94, value_97,
        value_106;
    char value_121, value_124, value_135, value_139, value_143, value_151, value_152, value_155, value_157, value_165, value_166, value_169,
        value_191, value_197;
    int value_21;
    int16 value_24;
    int128 wide_1, wide_2, wide_3, wide_9, wide_11, wide_12, wide_13, wide_14, wide_15, wide_16, wide_17;
    bool value_35, value_45, value_55, value_57, value_60, value_146, value_150, value_154;
    uint128 wide_4, wide_5, wide_6, wide_7, wide_8, wide_10;
    uint8 xml_parse_unsigned_2, value_69, xml_parse_unsigned_5, xml_parse_unsigned_6, value_115, value_126;
    uint16 value_59, value_63, value_183;
    float amount_1, amount_2;
    Vec256 vector_1, vector_2;
    char *text;
    char *text_2;
    char *j;
    char *i;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    uint128 *pointer_1;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *k;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;
    char *text_17;
    int *pointer_5;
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
    char *text_29;
    char *text_30;
    char *text_31;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    char *text_38;
    char *text_39;
    char *text_40;
    char *text_41;
    char *text_42;
    char *text_43;
    char *text_44;
    char *text_45;
    char *text_46;
    char *text_47;
    char *text_48;
    char *text_49;
    void *pointer_6;
    void *pointer_7;
    char *text_50;
    char *text_51;
    char *kk;
    char *text_52;
    char *jj;
    int *pointer_8;
    uint128 *pointer_9;
    char *text_53;
    char *i1;
    char *text_54;
    char *mm;
    int *pointer_10;
    char *text_55;
    char *nn;
    int *pointer_11;
    int *pointer_12;
    char *result;
    char *text_56;
    char *text_57;
    char *text_58;
    char *current_spooner_current_record;
    char *current_spooner_current_model;
    char *text_59;
    char *text_60;
    char *text_61;
    char *text_62;
    char *text_63;
    char *text_64;
    char *text_65;
    char *text_66;
    char *text_67;
    char *text_68;
    char *text_69;
    char *text_70;
    char *text_71;
    uint32 *current_spooner_current_record_2;
    char *text_72;
    char *text_73;
    char *text_74;
    char *text_75;
    char *text_76;
    char *text_77;
    char *text_78;
    char *text_79;
    uint8 *pointer_13;
    char *text_80;
    char *text_81;
    char *text_82;
    char *text_83;
    char *text_84;
    char *endptr[38];
    char *buffer_1[33];
    char **pointer_14;
    char *text_85;
    char *text_86;
    char *s;
    char *text_87;
    void *s1;
    char *text_88;

    value_1 = arg_2;
    value_2 = arg_1;
    text_88 = text_1;
    if (arg_2 >= 4) {
        memset(spooner_parse_counts, 0, 0x3C40u);
        AT(uint128, arg_3, 56) = 0u;
        AT(uint128, arg_3, 72) = 0u;
        *(uint128 *)arg_3 = 0u;
        AT(uint128, arg_3, 16) = 0u;
        AT(uint128, arg_3, 32) = 0u;
        AT(uint128, arg_3, 48) = 0u;
        AT(uint8, arg_3, 83) = value_1;
        spooner_first_skipped_name[0] = 0;
        if (!arg_1)
            goto LABEL_638;
        text = text_88;
        value_220 = value_1;
        value_209 = arg_3;
        LOW32(value_219) = -1;
        value_205 = 0;
        value_218 = 0;
        LOW32(value_217) = -1;
        value_215 = 0;
        value_213 = 0;
        LOW8(s) = value_1 == 5;
        value_201 = arg_1 - 4;
        value_3 = arg_1 - 2;
        value_4 = 0;
        value_200 = -(value_1 != 5);
        value_5 = value_1;
        value_6 = 0;
        text_2 = text_88 + 2;
        value_7 = arg_3 + 32;
        value_8 = 0;
        value_202 = value_7;
        pointer_14 = (char **)&data_a35e90[10 * value_5];
        text_86 = text_88 + 4;
        while (1) {
            LOW32(value_212) = value_8;
            value_9 = value_6;
            while (1) {
                while (text[value_9] != 60) {
                    if (++value_9 >= value_2)
                        goto LABEL_633;
                }
                if (value_2 - value_9 < 4)
                    break;
                if (*(uint32 *)&text[value_9] == 757932348) {
                    if (value_9 + 4 >= value_2)
                        return "a comment is not closed";
                    value_12 = -7LL - value_9;
                    value_13 = value_201 - value_9;
                    for (i = &text_86[value_9]; value_13 < 3 || *(uint16 *)i ^ 0x2D2D | *((uint8 *)i + 2) ^ 0x3E; ++i) {
                        --value_12;
                        if (!--value_13)
                            return "a comment is not closed";
                    }
                    value_9 = -(int64)value_12;
                    if (-(int64)value_12 >= value_2) {
                    LABEL_633:
                        value_8 = value_212;
                        goto LABEL_634;
                    }
                } else {
                LABEL_11:
                    if (*(uint16 *)&text[value_9] != 16188) {
                        if (*(uint16 *)&text[value_9] == 8508)
                            return "<! (CDATA / DOCTYPE) is not understood";
                        value_14 = *(uint16 *)&text[value_9] == 12092;
                        goto LABEL_28;
                    }
                    if (value_9 + 2 >= value_2)
                        return "<? is not closed";
                    value_10 = -4LL - value_9;
                    value_11 = value_3 - value_9;
                    for (j = &text_2[value_9]; value_11 < 2 || *(uint16 *)j != 15935; ++j) {
                        --value_10;
                        if (!--value_11)
                            return "<? is not closed";
                    }
                    value_9 = -(int64)value_10;
                    if (-(int64)value_10 >= value_2)
                        goto LABEL_633;
                }
            }
            if (value_2 - value_9 >= 2)
                goto LABEL_11;
            value_14 = 0;
        LABEL_28:
            value_15 = value_9 + value_14 + 1;
            if (value_15 >= value_2)
                return "a tag is not understood";
            value_221 = value_2;
            text_3 = (char *)&text[value_15];
            text_4 = 0;
            value_211 = value_14;
            text_87 = text_2;
            value_214 = value_3;
            n = value_9 + value_14 + 1;
            s1 = text_3;
            do {
                value_18 = text_4[(uint64)text_3];
                if (!isalnum((uint8)value_18) && !memchr("_-:.", value_18, 5u)) {
                    value_16 = n;
                    text_3 = (char *)s1;
                    value_19 = (uint64)&text_4[n];
                    goto LABEL_35;
                }
                value_16 = n;
                text_3 = (char *)s1;
                value_17 = (uint64) & (text_4++)[n + 1];
            } while (value_17 < value_221);
            value_19 = value_221;
        LABEL_35:
            value_20 = (uint8)s;
            value_21 = value_218;
            if (!text_4)
                return "a tag is not understood";
            if (!value_211) {
                text_5 = text_88;
                if ((int)value_218 > 14)
                    return "nested too deep";
                value_23 = value_218 + 1;
                *(&value_194 + (int)value_218) = value_16;
                value_208 = value_21;
                *(&value_192 + value_21) = (int64)text_4;
                value_211 = value_21 + 1;
                if (value_21) {
                    if ((value_220 ^ 4 | value_23 ^ 2) == 0 && text_4 == (uint8 *)&loc_7 + 2) {
                        value_24 = value_213;
                        value_25 = 0;
                        wide_1 = 0u;
                        wide_2 = 0u;
                        if (!(*(uint64 *)&text_5[value_16] ^ 0x6E656D6563616C50LL | (uint8)text_5[value_16 + 8] ^ 0x74LL)) {
                            LOW32(value_16) = 0;
                            goto LABEL_73;
                        }
                    LABEL_90:
                        value_35 = text_4 == (uint8 *)&loc_7 + 3;
                        LOW32(value_16) = 0;
                    LABEL_116:
                        value_207 = value_16;
                        if ((value_217 & 0x80000000) != 0LL)
                            goto LABEL_122;
                        if (value_21 != (uint32)value_215 + 1 || !value_35 ||
                            *(uint64 *)&text_5[n] ^ 0x656D686361747441LL | *(uint16 *)&text_5[n + 8] ^ 0x746ELL) {
                            if (value_21 == (uint32)value_215 + 1 && text_4 == (uint8 *)0x10LL + 1) {
                                wide_6 = maps_block_ab74b0 ^ *(uint128 *)&text_5[n] | (uint8)text_5[n + 16] ^ (uint128)maps_block_ab9360;
                                if (v_ptestz((Vec128)wide_6, (Vec128)wide_6)) {
                                    value_25 = 3;
                                    value_39 = 96LL * (uint32)value_217;
                                    value_40 = 48LL * (uint32)value_217;
                                    *(uint16 *)((char *)&spooner_parsed_records + value_39 + 58) = value_24;
                                    *(uint16 *)((char *)&spooner_parsed_records + value_39 + 60) = 0;
                                    ++*((uint8 *)&spooner_current_record + value_40 + 27);
                                    *((uint8 *)&spooner_current_record + value_40 + 29) = 1;
                                }
                                goto LABEL_122;
                            }
                            value_60 = text_4 == (uint8 *)0x1LL + 3;
                            if (value_21 != (uint32)value_215 + 2 || text_4 != (uint8 *)0x1LL + 3) {
                                value_146 = text_4 == (uint8 *)0x1LL + 5;
                                value_2 = value_221;
                                if (value_21 != (uint32)value_215 + 2 || !value_146)
                                    goto LABEL_260;
                                if ((*(uint32 *)&text_5[n] ^ 0x6674754F | *(uint16 *)&text_5[n + 4] ^ 0x7469) == 0 && value_21 > 0) {
                                    value_65 = (uint32)(value_21 - 1);
                                    if (*(&value_192 + value_65) == 13 &&
                                        !(*(uint64 *)&text_5[*(&value_194 + value_65)] ^ 0x65706F7250646550LL |
                                          *(uint64 *)&text_5[*(&value_194 + value_65) + 5] ^ 0x736569747265706FLL)) {
                                        value_25 = 5;
                                        value_66 = 96LL * (uint32)value_217;
                                        value_67 = 48LL * (uint32)value_217;
                                        ++*((uint8 *)&spooner_current_record + value_67 + 28);
                                        *((uint8 *)&spooner_current_record + value_67 + 29) = 2;
                                        *(uint32 *)((char *)&spooner_parsed_records + value_66 + 58) = (uint16)value_213;
                                    }
                                }
                            } else {
                                value_60 = 1;
                                if (*(uint32 *)&text_5[n] == 1953653072 && value_21 > 0) {
                                    value_61 = (uint32)(value_21 - 1);
                                    value_2 = value_221;
                                    if (*(&value_192 + value_61) == 17) {
                                        wide_7 = maps_block_ab74b0 ^ *(uint128 *)&text_5[*(&value_194 + value_61)] |
                                                 (uint8)text_5[*(&value_194 + value_61) + 16] ^ (uint128)maps_block_ab9360;
                                        if (v_ptestz((Vec128)wide_7, (Vec128)wide_7)) {
                                            value_25 = 4;
                                            goto LABEL_123;
                                        }
                                    }
                                } else {
                                    value_2 = value_221;
                                }
                            LABEL_260:
                                if (value_21 == (uint32)value_215 + 3 && value_60 && *(uint32 *)&text_5[n] == 1835365449 && value_21 > 0) {
                                    value_71 = (uint32)(value_21 - 1);
                                    if (*(&value_192 + value_71) == 6 && !(*(uint32 *)&text_5[*(&value_194 + value_71)] ^ 0x6674754F |
                                                                           *(uint16 *)&text_5[*(&value_194 + value_71) + 4] ^ 0x7469)) {
                                        if (endptr[value_208 + 36] == (uint8 *)&loc_B + 2) {
                                            LOW32(text_5) = (uint32)text_88;
                                            if (!(*(uint64 *)&text_88[*(&value_194 + value_208 - 2)] ^ 0x65706F7250646550LL |
                                                  *(uint64 *)&text_88[*(&value_194 + value_208 - 2) + 5] ^ 0x736569747265706FLL))
                                                value_25 = 6;
                                        LABEL_122:
                                            value_2 = value_221;
                                            goto LABEL_123;
                                        }
                                        value_2 = value_221;
                                        LOW32(text_5) = (uint32)text_88;
                                    }
                                }
                            }
                        } else {
                            value_2 = value_221;
                            value_25 = 2;
                            value_68 = 48LL * (uint32)value_217;
                            *((uint8 *)&spooner_current_record + value_68 + 21) = 0;
                            value_69 = *((uint8 *)&spooner_current_record + value_68 + 22) + 1;
                            *((uint8 *)&spooner_current_record + value_68 + 22) = value_69;
                            if (value_69 >= 2u) {
                                text_27 = (char *)&spooner_current_record + value_68;
                                text_28 = (char *)*((uint64 *)text_27 + 5);
                                if (!text_28)
                                    text_28 = "multiple Attachment elements";
                                *((uint64 *)text_27 + 5) = text_28;
                            }
                        }
                    LABEL_123:
                        value_204 = value_19;
                        value_199 = value_216;
                        attribute = xml_next_attribute((uint32)text_5, value_2, (uint32)&value_204, (uint32)&value_210, (uint32)&value_198,
                                                       (uint32)buffer_1, &value_206);
                        if (attribute > 0) {
                            value_203 = 0;
                            LOW32(value_208) = 0;
                            n = 0;
                            text_7 = (char *)&spooner_current_record + 48 * (int)value_217;
                            text_85 = (char *)&spooner_parsed_records + 96 * (int)value_217;
                            LOW8(s1) = ((value_25 - 4) & 0xFFFFFFFD) == 0;
                            while (1) {
                                value_41 = (int)text_88;
                                if (value_25 == 1 && value_198 == 4)
                                    break;
                                if (value_25 == 1 && value_198 == 6) {
                                    if (!(*(uint32 *)&text_88[value_210] ^ 0x68747561 | *(uint16 *)&text_88[value_210 + 4] ^ 0x726F)) {
                                        pointer_1 = (uint128 *)value_202;
                                    LABEL_154:
                                        sanitize_display_name(pointer_1, (char *)buffer_1);
                                    LABEL_155:
                                        value_41 = (int)text_88;
                                    }
                                } else {
                                    if (value_25 != 2 || value_198 != 10) {
                                        if (value_198 == 4 && value_25 == 3 && *(uint32 *)&text_88[value_210] == 1852794222) {
                                            text_14 = &value_197;
                                            do
                                                value_49 = *++text_14;
                                            while (value_49 == 32);
                                            text_10 = "bad neon";
                                            if ((uint8)(value_49 - 48) <= 9u) {
                                                *__error() = 0;
                                                value_50 = 10;
                                                if (*text_14 == 48 && (text_14[1] & 0xDF) == 0x58)
                                                    value_50 = 16;
                                                value_51 = strtoull(text_14, endptr, value_50);
                                                text_15 = endptr[0];
                                                value_41 = (int)text_88;
                                                text_10 = "bad neon";
                                                while (*text_15 == 32)
                                                    ++text_15;
                                                if (!*text_15) {
                                                    pointer_5 = __error();
                                                    value_41 = (int)text_88;
                                                    text_10 = "bad neon";
                                                    if (!*pointer_5 && value_51 < 0x100) {
                                                        value_199 = value_51;
                                                        text_85[65] = value_51;
                                                        goto LABEL_128;
                                                    }
                                                }
                                            }
                                        LABEL_125:
                                            text_8 = (char *)*((uint64 *)text_7 + 5);
                                            if (!text_8)
                                                text_8 = text_10;
                                            *((uint64 *)text_7 + 5) = text_8;
                                            goto LABEL_128;
                                        }
                                    LABEL_132:
                                        if (((uint8)s1 & (value_198 == 4)) == 1 && *(uint32 *)&text_88[value_210] == 1752392040) {
                                            text_16 = &value_197;
                                            do
                                                value_52 = *++text_16;
                                            while (value_52 == 32);
                                            if ((uint8)(value_52 - 48) > 9u) {
                                                value_55 = 0;
                                            } else {
                                                *__error() = 0;
                                                value_53 = 10;
                                                if (*text_16 == 48 && (text_16[1] & 0xDF) == 0x58)
                                                    value_53 = 16;
                                                value_54 = strtoull(text_16, endptr, value_53);
                                                for (k = endptr[0]; *k == 32; ++k)
                                                    ;
                                                if (*k) {
                                                    value_55 = 0;
                                                } else {
                                                    pointer_2 = __error();
                                                    value_56 = n;
                                                    value_55 = *pointer_2 == 0 && HIGH32(value_54) == 0;
                                                    if (value_55)
                                                        value_56 = value_54;
                                                    n = value_56;
                                                }
                                                value_41 = (int)text_88;
                                            }
                                            LOW32(value_208) = value_55 && n != 0;
                                            goto LABEL_128;
                                        }
                                        if (value_198 == 4 && value_25 == 5) {
                                            if (*(uint32 *)&text_88[value_210] != 1702060386)
                                                goto LABEL_129;
                                            text_9 = &value_197;
                                            do
                                                value_42 = *++text_9;
                                            while (value_42 == 32);
                                            text_10 = "bad Outfit base";
                                            if ((uint8)(value_42 - 48) > 9u)
                                                goto LABEL_125;
                                            *__error() = 0;
                                            value_43 = 10;
                                            if (*text_9 == 48 && (text_9[1] & 0xDF) == 0x58)
                                                value_43 = 16;
                                            value_44 = strtoull(text_9, endptr, value_43);
                                            text_11 = endptr[0];
                                            value_41 = (int)text_88;
                                            text_10 = "bad Outfit base";
                                            while (*text_11 == 32)
                                                ++text_11;
                                            if (*text_11)
                                                goto LABEL_125;
                                            pointer_3 = __error();
                                            value_41 = (int)text_88;
                                            text_10 = "bad Outfit base";
                                            if (*pointer_3 || HIGH32(value_44))
                                                goto LABEL_125;
                                            n = value_44;
                                        } else {
                                            if (value_25 != 6 || value_198 != 7 ||
                                                *(uint32 *)&text_88[value_210] ^ 0x69726176 |
                                                    *(uint32 *)&text_88[value_210 + 3] ^ 0x746E6169)
                                                goto LABEL_129;
                                            text_12 = &value_197;
                                            do
                                                value_46 = *++text_12;
                                            while (value_46 == 32);
                                            text_10 = "bad Item variant";
                                            if ((uint8)(value_46 - 48) > 9u)
                                                goto LABEL_125;
                                            *__error() = 0;
                                            value_47 = 10;
                                            if (*text_12 == 48 && (text_12[1] & 0xDF) == 0x58)
                                                value_47 = 16;
                                            value_48 = strtoull(text_12, endptr, value_47);
                                            text_13 = endptr[0];
                                            value_41 = (int)text_88;
                                            text_10 = "bad Item variant";
                                            while (*text_13 == 32)
                                                ++text_13;
                                            if (*text_13)
                                                goto LABEL_125;
                                            pointer_4 = __error();
                                            value_41 = (int)text_88;
                                            text_10 = "bad Item variant";
                                            if (*pointer_4 || HIGH32(value_48))
                                                goto LABEL_125;
                                            value_203 = value_48;
                                        }
                                    LABEL_128:
                                        value_2 = value_221;
                                        goto LABEL_129;
                                    }
                                    if (!(*(uint64 *)&text_88[value_210] ^ 0x6863617474417369LL |
                                          *(uint16 *)&text_88[value_210 + 8] ^ 0x6465LL)) {
                                        value_45 =
                                            !strcasecmp((char *)buffer_1, "true") || LOW8(buffer_1[0]) == 49 && BYTE1(buffer_1[0]) == 0;
                                        if (!strcasecmp((char *)buffer_1, "false") || value_45 ||
                                            (BYTE1(buffer_1[0]) | LOW8(buffer_1[0]) ^ 0x30) == 0) {
                                            text_7[21] = value_45;
                                        } else {
                                            text_17 = (char *)*((uint64 *)text_7 + 5);
                                            if (!text_17)
                                                text_17 = "bad isAttached";
                                            *((uint64 *)text_7 + 5) = text_17;
                                            text_7[21] = 0;
                                        }
                                        value_2 = value_221;
                                        goto LABEL_155;
                                    }
                                }
                            LABEL_129:
                                attribute = xml_next_attribute(value_41, value_2, (uint32)&value_204, (uint32)&value_210,
                                                               (uint32)&value_198, (uint32)buffer_1, &value_206);
                                text_2 = text_87;
                                if (attribute <= 0) {
                                    text = text_88;
                                    value_57 = (uint32)value_208 == 0;
                                    goto LABEL_218;
                                }
                            }
                            if (*(uint32 *)&text_88[value_210] == 1701667182) {
                                pointer_1 = (uint128 *)value_209;
                                goto LABEL_154;
                            }
                            goto LABEL_132;
                        }
                        text = text_88;
                        text_2 = text_87;
                        value_57 = 1;
                        n = 0;
                        value_203 = 0;
                    LABEL_218:
                        value_216 = value_199;
                        value_3 = value_214;
                        if (attribute < 0)
                            return "a tag is not understood";
                        if (value_25 == 4) {
                            if ((uint32)value_217 != 72) {
                                text_18 = (char *)&spooner_current_record + 48 * (int)value_217;
                                value_8 = value_212;
                                if (value_57) {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "a Part has no valid hash";
                                    goto LABEL_242;
                                }
                                if ((uint8)text_18[27] > 1u ||
                                    (value_62 = 96LL * (int)value_217,
                                     value_63 = *(uint16 *)((char *)&spooner_parsed_records + value_62 + 60), value_63 >= 0xFAu)) {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "too many Parts (250 per vehicle)";
                                    goto LABEL_242;
                                }
                                if ((uint32)value_213 < 0x800) {
                                    value_78 = value_213;
                                    value_79 = n;
                                    *(uint16 *)((char *)&spooner_parsed_records + value_62 + 60) = value_63 + 1;
                                    value_3 = value_214;
                                    value_213 = (uint32)(value_78 + 1);
                                    spooner_parsed_ids[value_78] = value_79;
                                    text_2 = text_87;
                                } else {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "too many Parts in the file (2048)";
                                LABEL_242:
                                    if (!text_19)
                                        text_19 = text_20;
                                    value_3 = value_214;
                                    *((uint64 *)text_18 + 5) = text_19;
                                }
                            LABEL_361:
                                value_6 = value_204;
                                value_82 = value_211;
                                if (value_206) {
                                    if ((value_217 & 0x80000000) == 0LL && (uint32)value_218 == (uint32)value_215) {
                                        value_215 = 0;
                                        if (value_220 == 4 || (uint32)value_218 != 0)
                                            LOW32(value_217) = (uint8)value_207 - 1;
                                    }
                                    value_82 = value_218;
                                    if (!(uint32)value_218)
                                        value_8 = 2;
                                } else {
                                    LOW32(value_219) = value_211;
                                    value_205 = value_204;
                                }
                                goto LABEL_401;
                            }
                        } else {
                            if (value_25 == 5 && (uint32)value_217 != 72) {
                                text_21 = (char *)&spooner_current_record + 48 * (int)value_217;
                                if ((uint8)text_21[28] < 2u) {
                                    value_64 = value_213;
                                    value_8 = value_212;
                                    if ((uint32)value_213 < 0x800) {
                                        value_70 = n;
                                        value_213 = (uint32)(value_213 + 1);
                                        *((uint16 *)&spooner_parsed_records + 48 * (int)value_217 + 30) = 1;
                                        spooner_parsed_ids[value_64] = value_70;
                                        value_3 = value_214;
                                    } else {
                                        text_26 = (char *)*((uint64 *)text_21 + 5);
                                        if (!text_26)
                                            text_26 = "too many Parts / Items in the file (2048)";
                                        value_3 = value_214;
                                        *((uint64 *)text_21 + 5) = text_26;
                                    }
                                    goto LABEL_361;
                                }
                                text_22 = (char *)*((uint64 *)text_21 + 5);
                                if (!text_22)
                                    text_22 = "two Outfits in one ped";
                                value_3 = value_214;
                                *((uint64 *)text_21 + 5) = text_22;
                                goto LABEL_360;
                            }
                            if (value_25 == 6) {
                                value_8 = value_212;
                                if ((uint32)value_217 == 72)
                                    goto LABEL_361;
                                value_58 = 96LL * (int)value_217;
                                value_59 = *(uint16 *)((char *)&spooner_parsed_records + value_58 + 60);
                                if (value_59) {
                                    text_23 = (char *)&spooner_current_record + 48 * (int)value_217;
                                    if (value_57) {
                                        text_24 = (char *)*((uint64 *)text_23 + 5);
                                        text_25 = "an Item has no valid hash";
                                    } else {
                                        if (value_59 <= 0x1FEu && (uint8)text_23[28] < 2u) {
                                            if ((uint32)(value_213 - 2047) > 0xFFFFF7FE) {
                                                value_80 = value_213;
                                                value_81 = n;
                                                *(uint16 *)((char *)&spooner_parsed_records + value_58 + 60) = value_59 + 2;
                                                spooner_parsed_ids[value_80] = value_81;
                                                value_213 = (uint32)(value_80 + 2);
                                                spooner_parsed_ids[value_80 + 1] = value_203;
                                            } else {
                                                text_29 = (char *)*((uint64 *)text_23 + 5);
                                                if (!text_29)
                                                    text_29 = "too many Parts / Items in the file (2048)";
                                                *((uint64 *)text_23 + 5) = text_29;
                                            }
                                            value_3 = value_214;
                                            text_2 = text_87;
                                            goto LABEL_360;
                                        }
                                        text_24 = (char *)*((uint64 *)text_23 + 5);
                                        text_25 = "too many Items (255 per ped)";
                                    }
                                    if (!text_24)
                                        text_24 = text_25;
                                    *((uint64 *)text_23 + 5) = text_24;
                                }
                                value_3 = value_214;
                                text_2 = text_87;
                                goto LABEL_361;
                            }
                        }
                    LABEL_360:
                        value_8 = value_212;
                        goto LABEL_361;
                    }
                    value_24 = value_213;
                    wide_1 = 0u;
                    wide_2 = 0u;
                    value_35 = text_4 == (uint8 *)&loc_7 + 3;
                    value_25 = 0;
                    if (text_4 != (uint8 *)&loc_7 + 3 || (value_220 ^ 5 | value_23 ^ 3) != 0) {
                        LOW32(value_16) = value_20;
                        goto LABEL_116;
                    }
                    value_35 = 1;
                    if (*(uint64 *)&text_5[value_16] ^ 0x656D686361747441LL | *(uint16 *)&text_5[value_16 + 8] ^ 0x746ELL ||
                        value_193 != 18) {
                        LOW8(value_16) = 1;
                        goto LABEL_116;
                    }
                    value_25 = 0;
                    LOW8(value_16) = 1;
                    value_35 = 1;
                    wide_4 = maps_block_ab8030 ^ *(uint128 *)&text_5[value_195] |
                             *(uint16 *)&text_5[value_195 + 16] ^ (uint128)maps_block_ab5900;
                    if (!v_ptestz((Vec128)wide_4, (Vec128)wide_4))
                        goto LABEL_116;
                } else {
                    if (text_4 != (char *)strlen(pointer_14[1]) || memcmp(s1, pointer_14[1], text_4)) {
                        value_146 = value_220 == 4;
                        goto LABEL_639;
                    }
                    text_5 = text_88;
                    value_24 = value_213;
                    value_21 = value_218;
                    LOW8(value_16) = 1;
                    value_25 = 1;
                    wide_1 = 0u;
                    wide_2 = 0u;
                    LOW32(value_212) = 1;
                    if (value_220 != 5)
                        goto LABEL_90;
                }
            LABEL_73:
                value_30 = 72;
                if (value_4 < 72)
                    value_30 = value_4;
                LOW32(value_217) = value_30;
                value_31 = 3LL * value_30;
                value_32 = 16 * value_31;
                value_33 = 32 * value_31;
                *(uint128 *)((char *)&spooner_current_record + value_32 + 16) = wide_1;
                *(uint128 *)((char *)&spooner_current_record + value_32 + 32) = wide_2;
                *(uint128 *)((char *)&spooner_current_record + value_32) = wide_1;
                *(uint128 *)((char *)&spooner_current_record + value_32 + 16) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records + value_33 + 64) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records + value_33 + 80) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records + value_33 + 32) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records + value_33 + 48) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records + value_33) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records + value_33 + 16) = wide_2;
                *(uint16 *)((char *)&spooner_parsed_records + value_33 + 56) = 100;
                *((uint8 *)&spooner_parsed_records + value_33 + 66) = -1;
                *(uint16 *)((char *)&spooner_parsed_records + value_33 + 58) = value_24;
                if (value_4 >= 72)
                    *(uint64 *)((char *)&spooner_current_record + value_32 + 40) = "too many entries (72)";
                value_2 = value_221;
                ++value_4;
                value_207 = value_16;
                if (value_21) {
                    value_215 = (uint32)value_21;
                } else {
                    value_215 = 0;
                    *((uint8 *)&spooner_parsed_records + value_33 + 62) = 2;
                }
                goto LABEL_123;
            }
            if (!(uint32)value_218 || text_4 != endptr[(int)value_218 + 37])
                return "an end tag does not match its start tag";
            if (memcmp(text_3, &text_88[*(&value_194 + (int)value_218 - 1)], text_4))
                return "an end tag does not match its start tag";
            if (value_19 >= value_221)
                return "an end tag is not understood";
            text = text_88;
            text_2 = text_87;
            value_211 = value_218 - 1;
            while (1) {
                value_22 = text_88[value_19];
                if ((uint8)value_22 > 0x3Fu || ((1LL << value_22) & 0x100002601LL) == 0)
                    break;
                if (value_221 == ++value_19)
                    return "an end tag is not understood";
            }
            value_204 = value_19;
            if (value_22 != 62)
                return "an end tag is not understood";
            if ((uint32)value_219 == (uint32)value_218 && (value_217 & 0x80000000) == 0LL) {
                value_26 = value_205;
                if (value_9 > value_205) {
                    value_26 = value_205;
                    do {
                        value_27 = text_88[value_26];
                        if ((uint8)value_27 > 0x3Fu || ((1LL << value_27) & 0x100002601LL) == 0)
                            goto LABEL_60;
                        ++value_26;
                    } while (value_9 != value_26);
                    value_26 = value_9;
                }
            LABEL_60:
                if (value_9 > value_26) {
                    do {
                        value_28 = text_88[value_9 - 1];
                        if ((uint8)value_28 > 0x3Fu || ((1LL << value_28) & 0x100002601LL) == 0)
                            goto LABEL_65;
                        --value_9;
                    } while (value_9 > value_26);
                    value_9 = value_26;
                }
            LABEL_65:
                xml_decode_entities((int64)&text_88[value_26], value_9 - value_26, buffer_1);
                LOW32(value_29) = value_217;
                if (text_4 == (uint8 *)0x10LL + 1) {
                    text_2 = text_87;
                    wide_5 = maps_block_ab9170 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)0x72u;
                    if (!v_ptestz((Vec128)wide_5, (Vec128)wide_5)) {
                        wide_3 = maps_block_ab8380;
                        text = text_88;
                        LOW32(n) = 0;
                        LOW32(value_29) = 0;
                        goto LABEL_103;
                    }
                    wide_3 = maps_block_ab8380;
                    text = text_88;
                    if ((int)value_218 >= 2 && (uint32)value_218 == (uint32)value_215 + 3) {
                        value_74 = (uint32)(value_218 - 2);
                        if (*(&value_192 + value_74) == 10 && !(*(uint64 *)&text_88[*(&value_194 + value_74)] ^ 0x656D686361747441LL |
                                                                *(uint16 *)&text_88[*(&value_194 + value_74) + 8] ^ 0x746ELL)) {
                            LOW32(n) = 0;
                            LOW32(value_29) = 0;
                            goto LABEL_103;
                        }
                    }
                    value_73 = 48LL * (uint32)value_217;
                    text_30 = "AttachedToTrailer must be inside Attachment";
                LABEL_284:
                    text_31 = *(char **)((char *)&spooner_current_record + value_73 + 40);
                    if (!text_31)
                        text_31 = text_30;
                    *(uint64 *)((char *)&spooner_current_record + value_73 + 40) = text_31;
                    goto LABEL_393;
                }
                text_2 = text_87;
                if (text_4 != (uint8 *)&loc_B + 1) {
                    wide_3 = maps_block_ab8380;
                    text = text_88;
                    LOW8(value_29) = 1;
                    if (text_4 == (char *)&loc_7) {
                        LOW32(value_29) = *(uint32 *)s1 ^ 0x65776F54;
                        if ((uint32)value_29 | *(uint32 *)((char *)s1 + 3) ^ 0x79426465) {
                            LOW32(n) = 0;
                            LOW8(value_29) = 1;
                            goto LABEL_103;
                        }
                        text_32 = (char *)&spooner_current_record + 48 * (uint32)value_217;
                        if ((uint32)value_218 == (uint32)value_215 + 2) {
                            value_75 = text_32[23] + 1;
                            text_32[23] = value_75;
                            if ((uint8)value_75 >= 2u) {
                                text_33 = (char *)*((uint64 *)text_32 + 5);
                                text_34 = "multiple TowedBy elements";
                                goto LABEL_383;
                            }
                            xml_parse_unsigned_5 = xml_parse_unsigned(buffer_1, &value_216, 0xFFFFFFFFLL);
                            value_83 = value_216;
                            if (((value_216 != 0) & xml_parse_unsigned_5) != 0) {
                                text_32[20] = 3;
                                *((uint32 *)text_32 + 1) = value_83;
                            } else {
                                text_33 = (char *)*((uint64 *)text_32 + 5);
                                text_34 = "bad TowedBy InitialHandle";
                            LABEL_383:
                                if (!text_33)
                                    text_33 = text_34;
                                *((uint64 *)text_32 + 5) = text_33;
                            }
                        LABEL_392:
                            text = text_88;
                            text_2 = text_87;
                        } else {
                            text_36 = (char *)*((uint64 *)text_32 + 5);
                            if (!text_36)
                                text_36 = "TowedBy must be outside Attachment";
                            *((uint64 *)text_32 + 5) = text_36;
                        }
                        goto LABEL_393;
                    }
                    LOW32(n) = 0;
                    goto LABEL_103;
                }
                wide_3 = maps_block_ab8380;
                text = text_88;
                value_29 = *(uint64 *)s1 ^ 0x6E6F6974616C6552LL;
                value_146 = (value_29 | *((uint32 *)s1 + 2) ^ 0x70696873LL) == 0;
                LOW8(value_29) = 1;
                LOW32(n) = value_29;
                if (!value_146) {
                    LOW8(value_29) = 1;
                    goto LABEL_103;
                }
                if ((int)value_218 < 2 || (uint32)value_218 != (uint32)value_215 + 3 ||
                    (value_72 = (uint32)(value_218 - 2), *(&value_192 + value_72) != 13) ||
                    (LOW8(value_29) = 1, *(uint64 *)&text_88[*(&value_194 + value_72)] ^ 0x65706F7250646550LL |
                                             *(uint64 *)&text_88[*(&value_194 + value_72) + 5] ^ 0x736569747265706FLL)) {
                    value_73 = 48LL * (uint32)value_217;
                    text_30 = "Relationship must be inside PedProperties";
                    goto LABEL_284;
                }
            LABEL_103:
                value_219 = 3LL * (uint32)value_217;
                text_6 = (char *)&spooner_parsed_records + 96 * (uint32)value_217;
                if ((uint32)value_218 == (uint32)value_215 + 2) {
                    switch ((uint64)text_4) {
                    case 4uLL:
                        if (*(uint32 *)s1 != 1701869908)
                            goto LABEL_300;
                        xml_parse_unsigned_2 = xml_parse_unsigned(buffer_1, &value_216, 3);
                        if (((value_216 != 0) & xml_parse_unsigned_2) != 0) {
                            text_6[62] = value_216;
                            goto LABEL_392;
                        }
                        value_85 = value_219;
                        text_38 = "bad Type (1 ped, 2 vehicle, 3 object)";
                        goto LABEL_389;
                    case 8uLL:
                        if (*(uint64 *)s1 != 0x656D614E68736148LL)
                            goto LABEL_300;
                        copy_safe_short_name((int64)(text_6 + 72), buffer_1);
                        text_2 = text_87;
                        text = text_88;
                        goto LABEL_393;
                    case 9uLL:
                        if (*(uint64 *)s1 ^ 0x7361486C65646F4DLL | *((uint8 *)s1 + 8) ^ 0x68LL) {
                            if (!(*(uint64 *)s1 ^ 0x6F506E657A6F7246LL | *((uint8 *)s1 + 8) ^ 0x73LL)) {
                                xml_parse_flag_5 = xml_parse_flag(buffer_1, (uint8)text_6 + 63, 1, 0);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_5)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad FrozenPos";
                                goto LABEL_378;
                            }
                            if (!(*(uint64 *)s1 ^ 0x6C62697369567349LL | *((uint8 *)s1 + 8) ^ 0x65LL)) {
                                xml_parse_flag_2 = xml_parse_flag(buffer_1, (uint8)text_6 + 63, 4, 1);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_2)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad IsVisible";
                            LABEL_378:
                                value_84 = 16 * value_76;
                                text_37 = *(char **)((char *)&spooner_current_record + value_84 + 40);
                                if (!text_37)
                                    text_37 = text_35;
                                *(uint64 *)((char *)&spooner_current_record + value_84 + 40) = text_37;
                                goto LABEL_393;
                            }
                        LABEL_300:
                            if ((uint8)n && !(*(uint64 *)s1 ^ 0x636E69766E497349LL | *((uint32 *)s1 + 2) ^ 0x656C6269LL)) {
                                xml_parse_flag_4 = xml_parse_flag(buffer_1, (uint8)text_6 + 63, 8, 0);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_4)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad IsInvincible";
                                goto LABEL_378;
                            }
                            if (text_4 != (uint8 *)0x1LL + 4) {
                                if (text_4 == (char *)0x10LL &&
                                    v_ptestz((Vec128)(wide_3 ^ *(uint128 *)s1), (Vec128)(wide_3 ^ *(uint128 *)s1))) {
                                    xml_parse_flag_3 = xml_parse_flag(buffer_1, (uint8)text_6 + 63, 2, 0);
                                    text_2 = text_87;
                                    text = text_88;
                                    if (xml_parse_flag_3)
                                        goto LABEL_393;
                                    value_76 = value_219;
                                    text_35 = "bad IsCollisionProof";
                                    goto LABEL_378;
                                }
                            LABEL_308:
                                if ((uint8)n && !(*(uint64 *)s1 ^ 0x4C7974696361704FLL | *((uint32 *)s1 + 2) ^ 0x6C657665LL)) {
                                    xml_parse_unsigned_4 = xml_parse_unsigned(buffer_1, &value_216, 255);
                                    text_2 = text_87;
                                    text = text_88;
                                    if (xml_parse_unsigned_4)
                                        text_6[69] = ~(uint8)value_216;
                                } else {
                                    if (text_4 != (char *)&loc_B) {
                                        if (text_4 != (uint8 *)&loc_B + 4 || value_220 != 5 ||
                                            *(uint64 *)s1 ^ 0x6E49726579616C50LL | *(uint64 *)((char *)s1 + 7) ^ 0x656C62697369766ELL ||
                                            (uint32)value_217) {
                                            goto LABEL_393;
                                        }
                                        LOW8(endptr[0]) = 0;
                                        if ((uint32)xml_parse_flag(buffer_1, (char)endptr, 1, 0))
                                            maps_int_38731a4 = LOW8(endptr[0]);
                                        goto LABEL_392;
                                    }
                                    if (value_220 == 5 &&
                                        !(*(uint64 *)s1 ^ 0x6C41726579616C50LL | *(uint64 *)((char *)s1 + 3) ^ 0x6168706C41726579LL) &&
                                        !(uint32)value_217) {
                                        xml_parse_unsigned_3 = xml_parse_unsigned(buffer_1, &value_216, 100);
                                        text_2 = text_87;
                                        text = text_88;
                                        if (xml_parse_unsigned_3)
                                            maps_int_38731ac = value_216;
                                    }
                                }
                                goto LABEL_393;
                            }
                            if (*(uint32 *)s1 ^ 0x6C616353 | *((uint8 *)s1 + 4) ^ 0x65)
                                goto LABEL_308;
                            if ((uint32)xml_parse_float((char *)buffer_1, (float *)endptr) && *(float *)endptr >= 0.1 &&
                                *(float *)endptr <= 10.0) {
                                *((uint16 *)text_6 + 28) = (int)(float)((float)(100.0 * *(float *)endptr) + 0.5);
                                goto LABEL_392;
                            }
                            value_85 = value_219;
                            text_38 = "Scale is not 0.1 - 10";
                        } else {
                            if ((uint32)xml_parse_unsigned(buffer_1, &value_216, -1)) {
                                *(uint64 *)text_6 = value_216;
                                goto LABEL_392;
                            }
                            value_85 = value_219;
                            text_38 = "bad ModelHash";
                        }
                    LABEL_389:
                        value_86 = 16 * value_85;
                        text_39 = *(char **)((char *)&spooner_current_record + value_86 + 40);
                        if (!text_39)
                            text_39 = text_38;
                        *(uint64 *)((char *)&spooner_current_record + value_86 + 40) = text_39;
                        goto LABEL_392;
                    case 0xDuLL:
                        if (*(uint64 *)s1 ^ 0x486C616974696E49LL | *(uint64 *)((char *)s1 + 5) ^ 0x656C646E61486C61LL)
                            goto LABEL_300;
                        if ((uint32)xml_parse_unsigned(buffer_1, &value_216, 0xFFFFFFFFLL)) {
                            *((uint32 *)&spooner_current_record + 4 * value_219) = value_216;
                            goto LABEL_392;
                        }
                        value_85 = value_219;
                        text_38 = "bad InitialHandle";
                        goto LABEL_389;
                    default:
                        goto LABEL_300;
                    }
                }
                if ((int)value_218 < 2 || (uint32)value_218 != (uint32)value_215 + 3)
                    goto LABEL_393;
                value_36 = (uint32)(value_218 - 2);
                value_37 = *(&value_192 + value_36);
                if (value_37 != 10) {
                    if (value_37 == 13) {
                        text_2 = text_87;
                        if (*(uint64 *)&text[*(&value_194 + value_36)] ^ 0x65706F7250646550LL |
                            *(uint64 *)&text[*(&value_194 + value_36) + 5] ^ 0x736569747265706FLL)
                            goto LABEL_393;
                        LOW8(vector_1.m256_f32[0]) = 0;
                        if (!(uint8)value_29 &&
                            (wide_8 = maps_block_ab76a0 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)maps_block_ab8370,
                             v_ptestz((Vec128)wide_8, (Vec128)wide_8))) {
                            text_41 = (char *)&spooner_current_record + 16 * value_219;
                            if (!*((uint32 *)text_41 + 4)) {
                                xml_parse_unsigned_6 = xml_parse_unsigned(buffer_1, &value_216, 0xFFFFFFFFLL);
                                if (((value_216 != 0) & xml_parse_unsigned_6) != 0) {
                                    *((uint32 *)text_41 + 4) = value_216;
                                    goto LABEL_392;
                                }
                            }
                            text_42 = (char *)*((uint64 *)text_41 + 5);
                            text_43 = "duplicate or invalid ScenarioPointType";
                        } else {
                            if (!(uint8)n || *(uint64 *)s1 ^ 0x6E6F6974616C6552LL | *((uint32 *)s1 + 2) ^ 0x70696873LL) {
                                if (text_4 == (uint8 *)&loc_7 + 1) {
                                    if (*(uint64 *)s1 == 0x746369446D696E41LL) {
                                        model_hash = parse_model_hash((uint8 *)buffer_1);
                                        *((uint32 *)&spooner_current_record + 4 * value_219 + 2) = model_hash;
                                        goto LABEL_392;
                                    }
                                    if (*(uint64 *)s1 == 0x656D614E6D696E41LL) {
                                        model_hash_2 = parse_model_hash((uint8 *)buffer_1);
                                        *((uint32 *)&spooner_current_record + 4 * value_219 + 3) = model_hash_2;
                                        goto LABEL_392;
                                    }
                                    if (*(uint64 *)s1 != 0x706F6F4C6D696E41LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_flag(buffer_1, (char)&vector_1, 1, 0)) {
                                        *((uint8 *)&spooner_current_record + 16 * value_219 + 31) = LOW8(vector_1.m256_f32[0]) == 0;
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "bad AnimLoop";
                                } else if (text_4 == (uint8 *)&loc_7 + 2) {
                                    if (*(uint64 *)s1 ^ 0x6E656C426D696E41LL | *((uint8 *)s1 + 8) ^ 0x64LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_float((char *)buffer_1, (float *)endptr) && *(float *)endptr >= 0.0 &&
                                        *(float *)endptr <= 10.0) {
                                        value_93 = 2 - (*(float *)endptr < 0.75);
                                        if (*(float *)endptr < 0.375)
                                            value_93 = 0;
                                        *((uint8 *)&spooner_current_record + 16 * value_219 + 32) = value_93;
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "AnimBlend is not 0 - 10 (seconds)";
                                } else {
                                    if (text_4 != (uint8 *)&loc_7 + 3 ||
                                        *(uint64 *)s1 ^ 0x697463416D696E41LL | *((uint16 *)s1 + 4) ^ 0x6576LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_flag(buffer_1, (char)&vector_1, 1, 0)) {
                                        *((uint8 *)&spooner_current_record + 16 * value_219 + 30) = LOW8(vector_1.m256_f32[0]);
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "bad AnimActive";
                                }
                            LABEL_463:
                                value_96 = 16 * value_91;
                            LABEL_464:
                                text_46 = *(char **)((char *)&spooner_current_record + value_96 + 40);
                                if (!text_46)
                                    text_46 = text_40;
                                *(uint64 *)((char *)&spooner_current_record + value_96 + 40) = text_46;
                                goto LABEL_392;
                            }
                            value_94 = *((uint8 *)&spooner_current_record + 16 * value_219 + 26);
                            text_41 = (char *)&spooner_current_record + 16 * value_219;
                            text_41[26] = value_94 + 1;
                            if (value_94) {
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "multiple Relationship values";
                            } else {
                                if (!strcasecmp((char *)buffer_1, "Default")) {
                                    text_6[68] = 0;
                                    goto LABEL_392;
                                }
                                if (!strcasecmp((char *)buffer_1, "Ally")) {
                                    text_6[68] = 1;
                                    goto LABEL_392;
                                }
                                if (!strcasecmp((char *)buffer_1, "Enemy")) {
                                    text_6[68] = 2;
                                    goto LABEL_392;
                                }
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "Relationship is not Default, Ally or Enemy";
                            }
                        }
                    } else {
                        if (value_37 != 16)
                            goto LABEL_393;
                        LOW32(n) = value_29;
                        value_38 = *(&value_194 + value_36);
                        if (!v_ptestz((Vec128)(maps_block_ab6760 ^ *(uint128 *)&text[value_38]),
                                      (Vec128)(maps_block_ab6760 ^ *(uint128 *)&text[value_38])))
                            goto LABEL_393;
                        LOW8(value_38) = 1;
                        LOW32(value_218) = value_38;
                    LABEL_338:
                        switch ((uint64)text_4) {
                        case 1uLL:
                            value_77 = 2;
                            if (*(uint8 *)s1 == 90)
                                goto LABEL_457;
                            value_77 = -(*(uint8 *)s1 != 88);
                            if (*(uint8 *)s1 == 89)
                                value_77 = 1;
                            if ((value_77 & 0x80000000) == 0)
                                goto LABEL_457;
                            goto LABEL_431;
                        case 3uLL:
                            if (*(uint16 *)s1 ^ 0x6159 | *((uint8 *)s1 + 2) ^ 0x77)
                                goto LABEL_431;
                            value_77 = 5;
                            goto LABEL_457;
                        case 4uLL:
                            if (*(uint32 *)s1 == 1819045714) {
                                value_77 = 4;
                            LABEL_457:
                                if (!(uint32)xml_parse_float((char *)buffer_1, (float *)endptr)) {
                                    value_91 = value_219;
                                    text_40 = "a coordinate is not a number";
                                    goto LABEL_463;
                                }
                                value_95 = value_77 - 3;
                                if (value_77 < 3)
                                    value_95 = value_77;
                                if ((uint8)value_218) {
                                    text_44 = text_6 + 20;
                                    text_45 = text_6 + 8;
                                } else {
                                    text_44 = text_6 + 44;
                                    text_45 = text_6 + 32;
                                }
                                if (value_77 >= 3)
                                    text_45 = text_44;
                                *(uint32 *)&text_45[4 * value_95] = endptr[0];
                                goto LABEL_392;
                            }
                            if ((uint8)value_218)
                                goto LABEL_392;
                            if (*(uint32 *)s1 != 1701736258)
                                goto LABEL_431;
                            value_90 = -(strcasecmp((char *)buffer_1, "root") != 0);
                            if (!strcasecmp((char *)buffer_1, "skel_head"))
                                value_90 = 1;
                            if (!strcasecmp((char *)buffer_1, "skel_spine3"))
                                value_90 = 2;
                            if (!strcasecmp((char *)buffer_1, "skel_l_hand"))
                                value_90 = 3;
                            if (!strcasecmp((char *)buffer_1, "skel_r_hand"))
                                value_90 = 4;
                            if (!strcasecmp((char *)buffer_1, "skel_pelvis"))
                                value_90 = 5;
                            if (value_90 >= 0) {
                                text_6[64] = value_90;
                                goto LABEL_392;
                            }
                            value_91 = value_219;
                            text_40 = "unknown Bone";
                            goto LABEL_463;
                        case 5uLL:
                            if (*(uint32 *)s1 ^ 0x63746950 | *((uint8 *)s1 + 4) ^ 0x68)
                                goto LABEL_431;
                            value_77 = 3;
                            goto LABEL_457;
                        default:
                            if ((uint8)value_218 | (text_4 != (uint8 *)&loc_7 + 3)) {
                                if (!((uint8)value_218 | (text_4 != (uint8 *)0x10LL + 6))) {
                                    wide_9 = maps_block_ab5d50 ^ *(uint128 *)s1 | maps_block_ab8690 ^ *(uint128 *)((char *)s1 + 6);
                                    if (v_ptestz((Vec128)wide_9, (Vec128)wide_9)) {
                                        if ((uint32)xml_parse_flag(buffer_1, (uint8)text_6 + 63, 16, 0))
                                            goto LABEL_392;
                                        value_91 = value_219;
                                        text_40 = "bad CollisionWhileAttached";
                                        goto LABEL_463;
                                    }
                                }
                            } else if (!(*(uint64 *)s1 ^ 0x6465686361747441LL | *((uint16 *)s1 + 4) ^ 0x6F54LL)) {
                                if (!strcasecmp((char *)buffer_1, "PLAYER")) {
                                    value_97 = 1;
                                } else if (!strcasecmp((char *)buffer_1, "VEHICLE")) {
                                    value_97 = 2;
                                } else {
                                    xml_parse_unsigned_7 = xml_parse_unsigned(buffer_1, &value_216, 0xFFFFFFFFLL);
                                    value_97 = 3;
                                    if (!xml_parse_unsigned_7) {
                                        value_98 = value_216;
                                        text_40 = "AttachedTo is not PLAYER, VEHICLE or an InitialHandle";
                                        value_96 = 16 * value_219;
                                        *((uint8 *)&spooner_current_record + value_96 + 20) = 0;
                                        *(uint32 *)((char *)&spooner_current_record + value_96 + 4) = value_98;
                                        goto LABEL_464;
                                    }
                                }
                                value_99 = value_216;
                                value_100 = 16 * value_219;
                                *((uint8 *)&spooner_current_record + value_100 + 20) = value_97;
                                *(uint32 *)((char *)&spooner_current_record + value_100 + 4) = value_99;
                                goto LABEL_392;
                            }
                        LABEL_431:
                            if ((uint8)value_218 | (uint8)n)
                                goto LABEL_392;
                            wide_10 = maps_block_ab9170 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)maps_block_ab7cc0;
                            if (!v_ptestz((Vec128)wide_10, (Vec128)wide_10))
                                goto LABEL_392;
                            LOW8(endptr[0]) = 0;
                            value_92 = *((uint8 *)&spooner_current_record + 16 * value_219 + 25);
                            text_41 = (char *)&spooner_current_record + 16 * value_219;
                            text_41[25] = value_92 + 1;
                            if (value_92) {
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "multiple AttachedToTrailer values";
                                break;
                            }
                            if ((uint32)xml_parse_flag(buffer_1, (char)endptr, 1, 0)) {
                                text_41[24] = (char)endptr[0];
                                goto LABEL_392;
                            }
                            text_42 = (char *)*((uint64 *)text_41 + 5);
                            text_43 = "bad AttachedToTrailer";
                            break;
                        }
                    }
                    if (!text_42)
                        text_42 = text_43;
                    *((uint64 *)text_41 + 5) = text_42;
                    goto LABEL_392;
                }
                LOW32(n) = value_29;
                if (*(uint64 *)&text[*(&value_194 + value_36)] ^ 0x656D686361747441LL |
                    *(uint16 *)&text[*(&value_194 + value_36) + 8] ^ 0x746ELL)
                    goto LABEL_393;
                LOW32(value_218) = 0;
                goto LABEL_338;
            }
            if ((uint32)value_219 == (uint32)value_218 && value_220 == 4 && (uint32)value_218 == 3 && value_193 == 15 &&
                !(*(uint64 *)&text_88[value_195] ^ 0x636E657265666552LL | *(uint64 *)&text_88[value_195 + 7] ^ 0x7364726F6F436563LL)) {
                xml_decode_entities((int64)&text_88[value_205], value_9 - value_205, buffer_1);
                if (text_4 == (char *)0x1LL && (uint8)(*(uint8 *)s1 - 88) <= 2u &&
                    (uint32)xml_parse_float((char *)buffer_1, (float *)endptr)) {
                    value_34 = (uint32)(*(uint8 *)s1 != 89) + 1;
                    if (*(uint8 *)s1 == 88)
                        value_34 = 0;
                    ((int *)&spooner_parse_counts)[value_34 + 4] = (int)endptr[0];
                }
                goto LABEL_392;
            }
        LABEL_393:
            value_87 = value_217;
            value_88 = value_215;
            value_82 = value_211;
            LOW32(value_219) = -1;
            value_89 = value_217;
            LOW8(s1) = (value_217 & 0x80000000) == 0LL;
            value_6 = value_19 + 1;
            LOW8(n) = value_211 == (uint32)value_215;
            if ((uint32)value_215)
                value_89 = value_200;
            if (value_220 == 4)
                value_89 = value_200;
            if (((uint8)n & (uint8)s1) != 0) {
                value_88 = 0;
                value_87 = value_89;
            }
            value_3 = value_214;
            value_215 = value_88;
            value_8 = value_212;
            LOW32(value_217) = value_87;
            value_2 = value_221;
            if (!value_211)
                value_8 = 2;
        LABEL_401:
            if (value_6 < value_2) {
                value_218 = value_82;
                if (value_8 < 2)
                    continue;
            }
        LABEL_634:
            value_1 = value_220;
            if (value_8) {
                if (value_8 < 2)
                    return "the root element is not closed";
                if (value_4 < 73) {
                    wide_17 = 0u;
                    if (value_4 <= 0) {
                        value_169 = 0;
                        goto LABEL_831;
                    }
                } else {
                    spooner_skipped_count = value_4 - 72;
                    value_4 = 72;
                    wide_17 = 0u;
                }
                value_147 = 0;
                value_148 = 253;
                LOW8(value_221) = maps_byte_38e462a;
                LOW32(s1) = maps_int_38e4620;
                if (value_220 == 5)
                    value_148 = 0;
                LOW32(s) = value_148;
                while (2) {
                    if (!*((uint64 *)&spooner_parsed_records + 12 * value_147)) {
                        text_56 = (char *)*((uint64 *)&spooner_current_record + 6 * value_147 + 5);
                        if (!text_56)
                            text_56 = "no ModelHash";
                        *((uint64 *)&spooner_current_record + 6 * value_147 + 5) = text_56;
                    }
                    text_57 = (char *)&spooner_parsed_records + 96 * value_147;
                    value_149 = (uint8)text_57[62];
                    if ((uint8)(value_149 - 4) <= 0xFCu) {
                        text_58 = (char *)*((uint64 *)&spooner_current_record + 6 * value_147 + 5);
                        if (!text_58)
                            text_58 = "no Type";
                        *((uint64 *)&spooner_current_record + 6 * value_147 + 5) = text_58;
                    }
                    value_150 = value_220 != 5 || value_147 != 0;
                    if (!value_150) {
                        if (value_149 == 2) {
                            current_spooner_current_record = (char *)&spooner_current_record;
                            if (!(uint8)value_221) {
                                current_spooner_current_record = (char *)&spooner_current_record;
                                if (!(uint32)s1)
                                    goto LABEL_678;
                            LABEL_675:
                                text_60 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                if (!text_60)
                                    text_60 = "ScenarioPointType is only valid for a ped";
                                *((uint64 *)current_spooner_current_record + 5) = text_60;
                            LABEL_678:
                                if ((uint8)text_57[68] >= 3u) {
                                    text_61 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_61)
                                        text_61 = "bad Relationship value";
                                    *((uint64 *)current_spooner_current_record + 5) = text_61;
                                }
                                value_151 = current_spooner_current_record[23];
                                if (value_151 && current_spooner_current_record[22]) {
                                    text_62 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_62)
                                        text_62 = "TowedBy cannot be mixed with Attachment";
                                    *((uint64 *)current_spooner_current_record + 5) = text_62;
                                }
                                if (current_spooner_current_record[25] && !current_spooner_current_record[22]) {
                                    text_63 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_63)
                                        text_63 = "AttachedToTrailer needs Attachment";
                                    *((uint64 *)current_spooner_current_record + 5) = text_63;
                                }
                                value_152 = current_spooner_current_record[24];
                                if (value_152 && !current_spooner_current_record[21]) {
                                    text_64 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_64)
                                        text_64 = "AttachedToTrailer needs isAttached=true";
                                    *((uint64 *)current_spooner_current_record + 5) = text_64;
                                }
                                if (value_151) {
                                    if (value_149 != 2 || !value_150) {
                                        text_65 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                        if (!text_65)
                                            text_65 = "TowedBy is only valid for an attached trailer vehicle";
                                        *((uint64 *)current_spooner_current_record + 5) = text_65;
                                        goto LABEL_702;
                                    }
                                LABEL_703:
                                    value_153 = 1;
                                    value_154 = 0;
                                    text_66 = "too many vehicles (8)";
                                } else {
                                LABEL_702:
                                    if (value_149 == 2)
                                        goto LABEL_703;
                                    text_66 = "too many objects (32)";
                                    text_57[65] = 0;
                                    value_154 = value_149 == 1;
                                    value_153 = (value_149 == 1) ^ 3;
                                }
                                text_88 = text_66;
                                if (value_153 == (uint8)current_spooner_current_record[29]) {
                                    if (value_154) {
                                        if (*((uint16 *)text_57 + 30) <= 2u)
                                            *((uint16 *)text_57 + 30) = 0;
                                    LABEL_710:
                                        value_146 = current_spooner_current_record[30] == 0;
                                        text_88 = "too many peds (32)";
                                        if (!value_146) {
                                            value_146 = *((uint32 *)current_spooner_current_record + 2) == 0;
                                            text_88 = "too many peds (32)";
                                            if (!value_146) {
                                                value_155 = ((2 * (current_spooner_current_record[31] == 0)) |
                                                             (4 * current_spooner_current_record[32])) +
                                                            1;
                                                text_88 = "too many peds (32)";
                                                text_57[67] = value_155;
                                            }
                                        }
                                    }
                                } else {
                                    *((uint16 *)text_57 + 30) = 0;
                                    if (value_154)
                                        goto LABEL_710;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 5) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 6) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 7) & 0x7FFFFFFF) > 360.0) {
                                    text_67 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_67)
                                        text_67 = "a rotation is not -360 - 360";
                                    *((uint64 *)current_spooner_current_record + 5) = text_67;
                                }
                                if (current_spooner_current_record[21]) {
                                    if (!value_150)
                                        goto LABEL_721;
                                } else if (value_151 == 0 || !value_150) {
                                LABEL_721:
                                    current_spooner_current_record[20] = 0;
                                }
                                value_156 = (uint8)current_spooner_current_record[20];
                                if (value_147 == 0 || value_220 != 5) {
                                    if (!current_spooner_current_record[20])
                                        goto LABEL_745;
                                } else if (!current_spooner_current_record[20]) {
                                    text_68 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_68)
                                        text_68 = "not attached (a vehicle build holds attachments only)";
                                    *((uint64 *)current_spooner_current_record + 5) = text_68;
                                LABEL_745:
                                    text_57[64] = 0;
                                    text_57[63] &= ~0x10u;
                                    if (value_150) {
                                        if (AS_FLOAT(*((uint32 *)text_57 + 2) & 0x7FFFFFFF) > 12000.0 ||
                                            AS_FLOAT(*((uint32 *)text_57 + 3) & 0x7FFFFFFF) > 12000.0 ||
                                            (amount_2 = *((float *)text_57 + 4), amount_2 < -200.0) || amount_2 > 3000.0) {
                                            text_71 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                            if (!text_71)
                                                text_71 = "the position is outside the map";
                                            *((uint64 *)current_spooner_current_record + 5) = text_71;
                                        }
                                    }
                                LABEL_793:
                                    if ((uint8)(value_149 - 1) <= 2u && !*((uint64 *)current_spooner_current_record + 5)) {
                                        value_160 = (uint32)(4 * value_149);
                                        value_161 = *(uint32 *)((char *)&wide_17 + value_160);
                                        *(uint32 *)((char *)&wide_17 + value_160) = value_161 + 1;
                                        if (value_161 >= *(uint32 *)((char *)&maps_data_ab8570 + value_160))
                                            *((uint64 *)current_spooner_current_record + 5) = text_88;
                                    }
                                    if (++value_147 == value_4) {
                                        value_162 = 0;
                                        value_163 = (uint32)value_4;
                                        value_196 = 0;
                                        memset(&vector_2, 0, sizeof(vector_2));
                                        memset(&vector_1, 0, sizeof(vector_1));
                                        do {
                                            if (!*(uint64 *)((char *)&spooner_current_record + value_162 + 40)) {
                                                value_164 = *((char *)&spooner_parsed_records + 2 * value_162 + 66);
                                                if (value_164 >= 0) {
                                                    value_165 = *((uint8 *)&spooner_parsed_records + 2 * value_162 + 63);
                                                    text_77 = "a placement cannot be both TowedBy and AttachedToTrailer";
                                                    if ((~value_165 & 0x60) == 0)
                                                        goto LABEL_804;
                                                    text_78 = (char *)&spooner_parsed_records + 96 * value_164;
                                                    if ((value_165 & 0x20) != 0) {
                                                        text_77 = "TowedBy must refer to a vehicle";
                                                        if (text_78[62] != 2)
                                                            goto LABEL_804;
                                                        value_166 = *((uint8 *)vector_1.m256_f32 + value_164);
                                                        *((uint8 *)vector_1.m256_f32 + value_164) = value_166 + 1;
                                                        text_77 = "vehicle already towing a trailer";
                                                        if (value_166)
                                                            goto LABEL_804;
                                                    }
                                                    if ((value_165 & 0x40) != 0) {
                                                        text_77 = "AttachedToTrailer must refer to a vehicle";
                                                        if (text_78[62] != 2)
                                                        LABEL_804:
                                                            *(uint64 *)((char *)&spooner_current_record + value_162 + 40) = text_77;
                                                    }
                                                }
                                            }
                                            value_162 += 48;
                                            --value_163;
                                        } while (value_163);
                                        for (m = 0; m != value_4; ++m) {
                                            for (ii = 0; ii != value_4; ++ii) {
                                                value_167 = -1;
                                                value_168 = ii;
                                                while (1) {
                                                    value_168 = *((char *)&spooner_parsed_records + 96 * value_168 + 66);
                                                    if (value_168 < 0)
                                                        goto LABEL_819;
                                                    if (value_4 == value_167)
                                                        break;
                                                    ++value_167;
                                                    if (*((uint64 *)&spooner_current_record + 6 * value_168 + 5))
                                                        goto LABEL_826;
                                                }
                                                value_167 = value_4 + 1;
                                            LABEL_826:
                                                if (!*((uint64 *)&spooner_current_record + 6 * ii + 5)) {
                                                    text_79 = "attachments make a loop";
                                                    if (value_167 < value_4)
                                                        text_79 = "attached to an entry that was left out";
                                                    *((uint64 *)&spooner_current_record + 6 * ii + 5) = text_79;
                                                }
                                            LABEL_819:;
                                            }
                                        }
                                        value_169 = 1;
                                    LABEL_831:
                                        result = (char *)spooner_current_model;
                                        if (spooner_current_model != 0 && value_220 == 5)
                                            return result;
                                        if (spooner_skipped_count)
                                            snprintf(spooner_first_skipped_name, 0x80u, "more than %d entries", 72);
                                        if (!value_169) {
                                            ((int *)&spooner_parse_counts)[0] = 0;
                                            return "no valid entry";
                                        }
                                        value_170 = (uint32)value_4;
                                        pointer_13 = &maps_data_38e2af8;
                                        text_80 = (char *)&maps_data_38e4618;
                                        text_81 = 0;
                                        text_88 = 0;
                                        LOW32(value_221) = 0;
                                        s1 = (void *)value_170;
                                        while (2) {
                                            if (*((uint64 *)text_80 + 4)) {
                                                value_171 = spooner_skipped_count++;
                                                if (!value_171 || *(uint32 *)spooner_first_skipped_name == 1701998445) {
                                                    text_82 = pointer_13;
                                                    if (!*pointer_13)
                                                        text_82 = "no HashName";
                                                    snprintf(spooner_first_skipped_name, 0x80u, "entry %d (%s): %s",
                                                             (uint32)((uint32)text_81 + 1), text_82);
                                                }
                                                *((uint32 *)endptr + (uint64)text_81) = -1;
                                            LABEL_840:
                                                ++text_81;
                                                pointer_13 += 96;
                                                text_80 += 48;
                                                if ((char *)value_170 == text_81) {
                                                    value_184 = value_221;
                                                    value_185 = value_209;
                                                    value_186 = value_220;
                                                    ((int *)&spooner_parse_counts)[0] = value_221;
                                                    if ((int)value_221 > 0) {
                                                        value_187 = 0;
                                                        value_188 = 96LL * (uint32)value_221;
                                                        do {
                                                            value_189 = SBYTE2(((int *)&spooner_parse_counts)[value_187 / 4 + 24]);
                                                            if (value_189 >= 0)
                                                                BYTE2(((int *)&spooner_parse_counts)[value_187 / 4 + 24]) =
                                                                    *((uint8 *)endptr + 4 * value_189);
                                                            value_187 += 96LL;
                                                        } while (value_188 != value_187);
                                                    }
                                                    if (!value_184)
                                                        return "no valid entry";
                                                    value_190 = 0;
                                                    AT(uint16, value_185, 80) = value_184;
                                                    if (value_186 == 5)
                                                        value_190 = maps_long_38731c0;
                                                    AT(uint64, value_185, 64) = value_190;
                                                    return 0;
                                                }
                                                continue;
                                            }
                                            break;
                                        }
                                        wide_12 = *(uint128 *)(pointer_13 - 56);
                                        wide_11 = *(uint128 *)(pointer_13 - 72);
                                        wide_14 = *(uint128 *)(pointer_13 - 24);
                                        wide_13 = *(uint128 *)(pointer_13 - 40);
                                        wide_16 = AT(uint128, pointer_13, 8);
                                        wide_15 = *(uint128 *)(pointer_13 - 8);
                                        value_172 = value_221;
                                        value_173 = *((uint32 *)text_80 + 2);
                                        value_174 = *((uint16 *)pointer_13 - 6);
                                        value_175 = (int)value_221;
                                        *((uint32 *)endptr + (uint64)text_81) = value_221;
                                        value_176 = 3 * value_175;
                                        ((int *)&spooner_parse_counts)[value_175 + 3784] = value_173;
                                        value_177 = (int)text_88;
                                        value_178 = 8 * value_176;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 24] = wide_15;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 28] = wide_16;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 16] = wide_13;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 20] = wide_14;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 8] = wide_11;
                                        *(uint128 *)&((int *)&spooner_parse_counts)[value_178 + 12] = wide_12;
                                        s = (char *)&((int *)&spooner_parse_counts)[value_178 + 8];
                                        value_179 = (2 * HIGH8(((int *)&spooner_parse_counts)[value_178 + 24])) & 2;
                                        if ((uint32)(value_179 + value_177 + value_174) >= 0x801) {
                                            HIGH8(((int *)&spooner_parse_counts)[value_178 + 24]) = 0;
                                            goto LABEL_849;
                                        }
                                        if ((uint8)value_179) {
                                            value_180 = *((uint32 *)text_80 + 1);
                                            value_181 = (uint32)((uint32)text_88 + 1);
                                            ((int *)&spooner_parse_counts)[value_177 + 1736] = *(uint32 *)text_80;
                                            ((int *)&spooner_parse_counts)[value_181 + 1736] = value_180;
                                        } else {
                                        LABEL_849:
                                            value_179 = 0;
                                        }
                                        LOW32(value_221) = value_172 + 1;
                                        memcpy(&((int *)&spooner_parse_counts)[value_177 + 1736 + value_179],
                                               &spooner_parsed_ids[*((uint16 *)pointer_13 - 7)], (uint32)(4 * value_174));
                                        value_182 = (int)text_88;
                                        text_83 = s;
                                        value_183 = value_179 + value_174;
                                        value_170 = (uint64)s1;
                                        *((uint16 *)s + 29) = (uint16)text_88;
                                        *((uint16 *)text_83 + 30) = value_183;
                                        text_88 = (char *)((uint32)value_183 + value_182);
                                        goto LABEL_840;
                                    }
                                    continue;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 8) & 0x7FFFFFFF) > 500.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 9) & 0x7FFFFFFF) > 500.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 10) & 0x7FFFFFFF) > 500.0) {
                                    text_69 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_69)
                                        text_69 = "an attachment offset is over 500 m";
                                    *((uint64 *)current_spooner_current_record + 5) = text_69;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 11) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 12) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 13) & 0x7FFFFFFF) > 360.0) {
                                    text_70 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                    if (!text_70)
                                        text_70 = "an attachment rotation is not -360 - 360";
                                    *((uint64 *)current_spooner_current_record + 5) = text_70;
                                }
                                if (value_156 == 1) {
                                    value_157 = -2;
                                LABEL_752:
                                    text_57[66] = value_157;
                                    if (value_157 == -2)
                                        goto LABEL_753;
                                LABEL_771:
                                    if (value_157 >= 0) {
                                        if (*((uint8 *)&spooner_parsed_records + 96 * value_157 + 62) != 1)
                                            text_57[64] = 0;
                                        goto LABEL_778;
                                    }
                                } else {
                                    if (value_156 == 2) {
                                        value_157 = (char)s;
                                        goto LABEL_752;
                                    }
                                    value_157 = -1;
                                    text_57[66] = -1;
                                    if (value_156 == 3) {
                                        value_158 = 0;
                                        current_spooner_current_record_2 = &spooner_current_record;
                                        value_159 = 0;
                                        do {
                                            if (value_147 != value_158 && *current_spooner_current_record_2 &&
                                                *current_spooner_current_record_2 == *((uint32 *)current_spooner_current_record + 1)) {
                                                ++value_159;
                                                value_157 = value_158;
                                                text_57[66] = value_158;
                                            }
                                            ++value_158;
                                            current_spooner_current_record_2 += 12;
                                        } while (value_4 != value_158);
                                        if (value_157 == -1) {
                                            text_72 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                            if (!text_72)
                                                text_72 = "AttachedTo: no entry has that InitialHandle";
                                            *((uint64 *)current_spooner_current_record + 5) = text_72;
                                        }
                                        if (value_159 >= 2 && value_151 != 0) {
                                            text_73 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                            if (!text_73)
                                                text_73 = "TowedBy InitialHandle is ambiguous";
                                            *((uint64 *)current_spooner_current_record + 5) = text_73;
                                        }
                                        if (value_157 != -2)
                                            goto LABEL_771;
                                    LABEL_753:
                                        value_157 = -2;
                                        if (!value_152) {
                                        LABEL_778:
                                            if (value_220 == 4) {
                                                if (value_151) {
                                                    if (AS_FLOAT(*((uint32 *)text_57 + 2) & 0x7FFFFFFF) > 12000.0 ||
                                                        AS_FLOAT(*((uint32 *)text_57 + 3) & 0x7FFFFFFF) > 12000.0 ||
                                                        (amount_1 = *((float *)text_57 + 4), amount_1 < -200.0) || amount_1 > 3000.0) {
                                                        text_75 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                                        if (!text_75)
                                                            text_75 = "the trailer position is outside the map";
                                                        *((uint64 *)current_spooner_current_record + 5) = text_75;
                                                    }
                                                }
                                            }
                                            if (value_147 == value_157) {
                                                text_76 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                                if (!text_76)
                                                    text_76 = "attached to itself";
                                                *((uint64 *)current_spooner_current_record + 5) = text_76;
                                            }
                                            if (value_151) {
                                                text_57[63] |= 0x20u;
                                            } else if (value_152) {
                                                text_57[63] |= 0x40u;
                                            }
                                            goto LABEL_793;
                                        }
                                    LABEL_775:
                                        text_74 = (char *)*((uint64 *)current_spooner_current_record + 5);
                                        if (!text_74)
                                            text_74 = "AttachedToTrailer needs an explicit vehicle";
                                        *((uint64 *)current_spooner_current_record + 5) = text_74;
                                        goto LABEL_778;
                                    }
                                }
                                text_57[64] = 0;
                                if (!value_152)
                                    goto LABEL_778;
                                goto LABEL_775;
                            }
                        LABEL_670:
                            text_59 = (char *)*((uint64 *)&spooner_current_record + 6 * value_147 + 5);
                            if (!text_59)
                                text_59 = "Relationship is only valid for a ped";
                            *((uint64 *)&spooner_current_record + 6 * value_147 + 5) = text_59;
                            goto LABEL_673;
                        }
                        current_spooner_current_model = (char *)spooner_current_model;
                        if (!spooner_current_model)
                            current_spooner_current_model = "the build's car is not a vehicle";
                        spooner_current_model = (int64)current_spooner_current_model;
                    }
                    break;
                }
                current_spooner_current_record = (char *)&spooner_current_record + 48 * value_147;
                if (current_spooner_current_record[26]) {
                    if (value_149 == 1)
                        goto LABEL_678;
                    goto LABEL_670;
                }
            LABEL_673:
                if (value_149 != 1 && *((uint32 *)current_spooner_current_record + 4))
                    goto LABEL_675;
                goto LABEL_678;
            }
        LABEL_638:
            value_146 = value_1 == 4;
        LABEL_639:
            result = "no <Vehicle>";
            if (value_146)
                return "no <SpoonerPlacements>";
            return result;
        }
    }
    value_221 = arg_1;
    value_212 = arg_4;
    text_47 = *(char **)&data_a35e90[10 * arg_2 + 4];
    s1 = *(void **)&data_a35e90[10 * arg_2 + 2];
    n = strlen((char *)s1);
    s = text_47;
    value_101 = strlen(text_47);
    LOW32(wide_17) = 0;
    value_220 = value_1;
    AT(uint128, arg_3, 56) = 0u;
    AT(uint128, arg_3, 72) = 0u;
    AT(uint128, arg_3, 32) = 0u;
    AT(uint128, arg_3, 48) = 0u;
    *(uint128 *)arg_3 = 0u;
    AT(uint128, arg_3, 16) = 0u;
    AT(uint8, arg_3, 83) = value_1;
    if (!arg_1) {
    LABEL_873:
        text_84 = "no <Favorites>";
        if (value_220 == 2)
            text_84 = "no <Vehicle>";
        result = "no <Outfit>";
        if (value_220 != 1)
            return text_84;
        return result;
    }
    text_48 = text_88;
    value_102 = 0;
    value_103 = 0;
    value_209 = arg_3;
    value_217 = value_101 + 1;
    value_104 = arg_1;
    value_219 = (int64)&data_a35e90[10 * value_1];
    value_202 = arg_3 + 32;
    value_218 = n + 2;
    text_86 = text_88 + 4;
    value_215 = n + 1;
    value_201 = arg_1 - 4;
    while (1) {
        value_105 = value_104 - value_102;
        if (value_105 >= 4 && *(uint32 *)&text_48[value_102] == 757932348) {
            value_104 = value_221;
            if (value_102 + 4 < value_221) {
                value_113 = -6 - value_102;
                value_114 = value_201 - value_102;
                text_50 = &text_86[value_102];
                do {
                    if (value_114 >= 3 && !(*(uint16 *)text_50 ^ 0x2D2D | *((uint8 *)text_50 + 2) ^ 0x3E)) {
                        value_102 = -value_113;
                        goto LABEL_497;
                    }
                    --value_113;
                    ++text_50;
                    --value_114;
                } while (value_114);
            }
            return "a comment is not closed";
        }
        value_106 = text_48[value_102];
        text_49 = &text_48[value_102];
        if (!value_103)
            break;
        value_107 = strlen(s);
        if (value_106 == 60) {
            value_108 = value_107;
            if (value_105 > value_107 + 1 && !memcmp(text_49 + 1, s, value_107)) {
                value_115 = text_49[value_108 + 1];
                if (value_115) {
                    if (value_115 <= 0x3Fu && ((1LL << value_115) & 0x4000800100002601LL) != 0) {
                        value_104 = value_221;
                        value_194 = value_217 + value_102;
                        xml_next_attribute_2 = xml_next_attribute((uint32)text_88, value_221, (uint32)&value_194, (uint32)&value_192,
                                                                  (uint32)&vector_1, (uint32)endptr, &wide_17);
                        value_116 = 0;
                        if (xml_next_attribute_2 <= 0) {
                            value_117 = value_220;
                            value_119 = 0;
                            LOW32(value_118) = 0;
                            if (xml_next_attribute_2)
                                return "an entry is not understood (hash, \"/>\")";
                        } else {
                            value_117 = value_220;
                            value_118 = 0;
                            value_119 = 0;
                            do {
                                value_120 = (int)text_88;
                                if (*(uint64 *)vector_1.m256_f32 == 7) {
                                    value_123 = 0;
                                    if (value_117 == 1) {
                                        LOW8(value_123) = (*(uint32 *)&text_88[value_192] ^ 0x69726176 |
                                                           *(uint32 *)&text_88[value_192 + 3] ^ 0x746E6169) != 0;
                                        if (!value_123) {
                                            text_52 = &value_191;
                                            do
                                                value_124 = *++text_52;
                                            while (value_124 == 32);
                                            if ((uint8)(value_124 - 48) > 9u)
                                                return "bad variant";
                                            *__error() = 0;
                                            value_125 = 10;
                                            if (*text_52 == 48 && (text_52[1] & 0xDF) == 0x58)
                                                value_125 = 16;
                                            value_118 = strtoull(text_52, buffer_1, value_125);
                                            for (jj = buffer_1[0]; *jj == 32; ++jj)
                                                ;
                                            if (*jj || *__error() || HIGH32(value_118))
                                                return "bad variant";
                                            value_120 = (int)text_88;
                                        }
                                    }
                                } else if (*(uint64 *)vector_1.m256_f32 == 4 && *(uint32 *)&text_88[value_192] == 1752392040) {
                                    value_213 = value_118;
                                    text_51 = &value_191;
                                    do
                                        value_121 = *++text_51;
                                    while (value_121 == 32);
                                    if ((uint8)(value_121 - 48) > 9u)
                                        return "bad hash";
                                    *__error() = 0;
                                    value_122 = 10;
                                    if (*text_51 == 48 && (text_51[1] & 0xDF) == 0x58)
                                        value_122 = 16;
                                    value_119 = strtoull(text_51, buffer_1, value_122);
                                    for (kk = buffer_1[0]; *kk == 32; ++kk)
                                        ;
                                    if (*kk)
                                        return "bad hash";
                                    pointer_8 = __error();
                                    value_120 = (int)text_88;
                                    if (*pointer_8 || HIGH32(value_119) != 0 && value_117 != 3)
                                        return "bad hash";
                                    value_104 = value_221;
                                    value_118 = value_213;
                                    value_116 = 1;
                                }
                                xml_next_attribute_3 = xml_next_attribute(value_120, value_104, (uint32)&value_194, (uint32)&value_192,
                                                                          (uint32)&vector_1, (uint32)endptr, &wide_17);
                            } while (xml_next_attribute_3 > 0);
                            LOW8(value_116) = value_116 != 0;
                            if (xml_next_attribute_3)
                                return "an entry is not understood (hash, \"/>\")";
                        }
                        text_48 = text_88;
                        if ((uint32)wide_17 && (uint8)value_116 && value_119) {
                            value_129 = value_209;
                            value_130 = AT(uint16, value_209, 80);
                            if (AT(uint32, value_219, 32) <= (int)value_130)
                                return "too many entries";
                            value_131 = value_212;
                            value_132 = HIGH32(value_119);
                            if (value_117 != 3)
                                LOW32(value_132) = value_118;
                            *(uint32 *)(value_212 + 8 * value_130) = value_119;
                            *(uint32 *)(value_131 + 8 * value_130 + 4) = value_132;
                            AT(uint16, value_129, 80) = value_130 + 1;
                            goto LABEL_630;
                        }
                        return "an entry is not understood (hash, \"/>\")";
                    }
                }
            }
        }
        value_103 = 1;
        if (value_105 < 2)
            goto LABEL_496;
        value_109 = n;
        if (*(uint16 *)text_49 != 12092 || value_105 <= value_218)
            goto LABEL_496;
        pointer_6 = text_49 + 2;
        value_110 = memcmp(pointer_6, s1, n);
        value_104 = value_221;
        if (value_110) {
            text_48 = text_88;
            value_103 = 1;
            goto LABEL_497;
        }
        text_48 = text_88;
        value_103 = 1;
        if (*((uint8 *)pointer_6 + value_109) == 62)
            goto LABEL_878;
    LABEL_497:
        if (++value_102 >= value_104)
            goto LABEL_870;
    }
    value_111 = strlen((char *)s1);
    value_103 = 0;
    if (value_106 != 60 || value_105 <= value_111 + 1) {
    LABEL_496:
        value_104 = value_221;
        text_48 = text_88;
        goto LABEL_497;
    }
    pointer_7 = text_49 + 1;
    value_112 = value_111;
    if (memcmp(pointer_7, s1, value_111)) {
        value_104 = value_221;
        text_48 = text_88;
        value_103 = 0;
        goto LABEL_497;
    }
    value_126 = *((uint8 *)pointer_7 + value_112);
    text_48 = text_88;
    value_103 = 0;
    if (!value_126) {
        value_104 = value_221;
        goto LABEL_497;
    }
    value_104 = value_221;
    if (value_126 > 0x3Fu || ((1LL << value_126) & 0x4000800100002601LL) == 0)
        goto LABEL_497;
    value_194 = value_215 + value_102;
    xml_next_attribute_4 =
        xml_next_attribute((uint32)text_88, value_221, (uint32)&value_194, (uint32)&value_192, (uint32)&vector_1, (uint32)endptr, &wide_17);
    if (xml_next_attribute_4 <= 0)
        goto LABEL_628;
    value_127 = value_209;
    value_128 = value_220;
    while (2) {
        value_133 = (int)text_88;
        if (*(uint64 *)vector_1.m256_f32 == 6) {
            if (*(uint32 *)&text_88[value_192] ^ 0x68747561 | *(uint16 *)&text_88[value_192 + 4] ^ 0x726F)
                goto LABEL_574;
            pointer_9 = (uint128 *)value_202;
        LABEL_573:
            sanitize_display_name(pointer_9, (char *)endptr);
            value_133 = (int)text_88;
            goto LABEL_574;
        }
        if (*(uint64 *)vector_1.m256_f32 == 5) {
            value_138 = 0;
            if (value_128 != 3) {
                LOW8(value_138) = (*(uint32 *)&text_88[value_192] ^ 0x65646F6D | (uint8)text_88[value_192 + 4] ^ 0x6C) != 0;
                if (!value_138) {
                    text_54 = &value_191;
                    do
                        value_139 = *++text_54;
                    while (value_139 == 32);
                    if ((uint8)(value_139 - 48) > 9u)
                        return "bad model";
                    *__error() = 0;
                    value_140 = 10;
                    if (*text_54 == 48 && (text_54[1] & 0xDF) == 0x58)
                        value_140 = 16;
                    value_141 = strtoull(text_54, buffer_1, value_140);
                    for (mm = buffer_1[0]; *mm == 32; ++mm)
                        ;
                    if (*mm)
                        return "bad model";
                    pointer_10 = __error();
                    value_133 = (int)text_88;
                    if (*pointer_10)
                        return "bad model";
                    AT(uint64, value_127, 64) = value_141;
                }
            }
            goto LABEL_574;
        }
        if (*(uint64 *)vector_1.m256_f32 != 4)
            goto LABEL_574;
        if (*(uint32 *)&text_88[value_192] == 1701667182) {
            pointer_9 = (uint128 *)value_127;
            goto LABEL_573;
        }
        value_134 = 0;
        if (value_128 != 1 || (LOW8(value_134) = *(uint32 *)&text_88[value_192] != 1702060386, value_134)) {
            value_142 = 0;
            if (value_128 == 2) {
                LOW8(value_142) = *(uint32 *)&text_88[value_192] != 1852794222;
                if (!value_142) {
                    text_55 = &value_191;
                    do
                        value_143 = *++text_55;
                    while (value_143 == 32);
                    if ((uint8)(value_143 - 48) > 9u)
                        return "bad neon";
                    *__error() = 0;
                    value_144 = 10;
                    if (*text_55 == 48 && (text_55[1] & 0xDF) == 0x58)
                        value_144 = 16;
                    value_145 = strtoull(text_55, buffer_1, value_144);
                    for (nn = buffer_1[0]; *nn == 32; ++nn)
                        ;
                    if (*nn)
                        return "bad neon";
                    pointer_12 = __error();
                    value_133 = (int)text_88;
                    if (*pointer_12 || value_145 >= 0x100)
                        return "bad neon";
                    AT(uint8, value_127, 82) = value_145;
                }
            }
        } else {
            text_53 = &value_191;
            do
                value_135 = *++text_53;
            while (value_135 == 32);
            if ((uint8)(value_135 - 48) > 9u)
                return "bad base";
            *__error() = 0;
            value_136 = 10;
            if (*text_53 == 48 && (text_53[1] & 0xDF) == 0x58)
                value_136 = 16;
            value_137 = strtoull(text_53, buffer_1, value_136);
            for (i1 = buffer_1[0]; *i1 == 32; ++i1)
                ;
            if (*i1)
                return "bad base";
            pointer_11 = __error();
            value_133 = (int)text_88;
            if (*pointer_11 || HIGH32(value_137))
                return "bad base";
            AT(uint32, value_127, 72) = value_137;
        }
    LABEL_574:
        xml_next_attribute_4 =
            xml_next_attribute(value_133, value_221, (uint32)&value_194, (uint32)&value_192, (uint32)&vector_1, (uint32)endptr, &wide_17);
        if (xml_next_attribute_4 > 0)
            continue;
        break;
    }
    value_104 = value_221;
LABEL_628:
    text_48 = text_88;
    if (xml_next_attribute_4 < 0)
        return "the root element is not understood";
    if (!(uint32)wide_17) {
    LABEL_630:
        value_103 = 1;
        value_102 = value_194 - 1;
        goto LABEL_497;
    }
    value_103 = wide_17 + 1;
LABEL_870:
    if (!value_103)
        goto LABEL_873;
    if (value_103 < 2)
        return "the root element is not closed";
LABEL_878:
    if (value_220 == 3 || AT(uint64, value_209, 64))
        return 0;
    return "no model";
}

// Builds the whole XML text of a spooner map or vehicle.
int64 build_spooner_xml(void) {
    char value_1, value_2;
    int64 write_xml_attachment_2, value_3, write_xml_attachment_3, value_5, write_xml_attachment_4, current_spooner_file_kind;
    uint32 value_4;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;

    text = "vehicle build";
    current_spooner_file_kind = (uint8)spooner_file_kind;
    if (spooner_file_kind == 4)
        text = "map";
    text_12 = (char *)*((uint64 *)&data_a35e90 + 5 * (uint8)spooner_file_kind + 1);
    text_1 = dest;
    text_2 = &xml_output_buffer[sprintf(xml_output_buffer,
                                        "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
                                        "<!-- Leonida Spooner %s (XML_COMMUNITY.md, \"Spooner maps and vehicles\"). Share it: copy this "
                                        "file into /data/leonida/xml/%s/ -->\n"
                                        "<%s version=\"1\" name=\"",
                                        text, *((char **)&data_a35e90 + 5 * (uint8)spooner_file_kind), text_12)];
    while (2) {
        value_1 = *text_1;
        switch (*text_1) {
        case '"':
            text_3 = "&quot;";
            goto LABEL_5;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_11;
        case '&':
            text_3 = "&amp;";
            goto LABEL_5;
        case '<':
            text_3 = "&lt;";
            goto LABEL_5;
        case '>':
            text_3 = "&gt;";
        LABEL_5:
            text_2 = (char *)stpcpy(text_2, text_3);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_11:
                if ((uint8)value_1 < 0x21u)
                    value_1 = 32;
                ++text_1;
                *text_2++ = value_1;
                continue;
            }
            text_4 = (char *)stpcpy(text_2, "\" author=\"");
            text_5 = buf;
            while (2) {
                value_2 = *text_5;
                switch (*text_5) {
                case '"':
                    text_6 = text_4;
                    text_7 = "&quot;";
                    goto LABEL_16;
                case '#':
                case '$':
                case '%':
                case '\'':
                case '(':
                case ')':
                case '*':
                case '+':
                case ',':
                case '-':
                case '.':
                case '/':
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                case ':':
                case ';':
                case '=':
                    goto LABEL_22;
                case '&':
                    text_6 = text_4;
                    text_7 = "&amp;";
                    goto LABEL_16;
                case '<':
                    text_6 = text_4;
                    text_7 = "&lt;";
                    goto LABEL_16;
                case '>':
                    text_6 = text_4;
                    text_7 = "&gt;";
                LABEL_16:
                    text_4 = (char *)stpcpy(text_6, text_7);
                    ++text_5;
                    continue;
                default:
                    if (*text_5) {
                    LABEL_22:
                        if ((uint8)value_2 < 0x21u)
                            value_2 = 32;
                        ++text_5;
                        *text_4++ = value_2;
                        continue;
                    }
                    text_8 = (char *)stpcpy(text_4, "\">\n");
                    if ((uint32)current_spooner_file_kind != 4) {
                        if (!spooner_record_buffer)
                            goto LABEL_37;
                        if ((uint32)current_spooner_file_kind == 5) {
                            write_xml_attachment_2 = write_xml_attachment(text_8, 0, 5, "  ");
                            text_8 = (char *)stpcpy(write_xml_attachment_2, "  <SpoonerAttachments>\n");
                            text_9 = "    <Attachment>\n";
                            text_10 = "      ";
                            text_11 = "    </Attachment>\n";
                            if ((uint32)spooner_record_buffer < 2)
                                goto LABEL_37;
                        } else {
                            text_9 = "    <Attachment>\n";
                            text_10 = "      ";
                            text_11 = "    </Attachment>\n";
                        LABEL_33:
                            value_3 = stpcpy(text_8, text_9);
                            write_xml_attachment_3 = write_xml_attachment(value_3, 0, current_spooner_file_kind, text_10);
                            text_8 = (char *)stpcpy(write_xml_attachment_3, text_11);
                            if ((uint32)spooner_record_buffer < 2)
                                goto LABEL_37;
                        }
                        value_4 = 1;
                        do {
                            value_5 = stpcpy(text_8, text_9);
                            write_xml_attachment_4 = write_xml_attachment(value_5, value_4, current_spooner_file_kind, text_10);
                            text_8 = (char *)stpcpy(write_xml_attachment_4, text_11);
                            if (value_4 + 1 >= spooner_record_buffer)
                                break;
                        } while (value_4++ < 0x47);
                    LABEL_37:
                        if ((uint32)current_spooner_file_kind == 5)
                            text_8 = (char *)stpcpy(text_8, "  </SpoonerAttachments>\n");
                        return (uint32)text_8 + sprintf(text_8, "</%s>\n", text_12) - (uint32)xml_output_buffer;
                    }
                    text_8 += sprintf(text_8, "  <ReferenceCoords><X>%.4f</X><Y>%.4f</Y><Z>%.4f</Z></ReferenceCoords>\n",
                                      *(float *)&maps_int_3876e70, *(float *)&maps_int_3876e74, *(float *)&maps_int_3876e78);
                    if (spooner_record_buffer) {
                        text_9 = "  <Placement>\n";
                        text_10 = "    ";
                        text_11 = "  </Placement>\n";
                        goto LABEL_33;
                    }
                    return (uint32)text_8 + sprintf(text_8, "</%s>\n", text_12) - (uint32)xml_output_buffer;
                }
            }
        }
    }
}

// Writes one entity and its properties as XML.
char *write_xml_attachment(char *text_1, uint32 arg_1, uint32 arg_2, const char *text) {
    int64 value_1, value_5, current_spooner_attachment_index, value_10, value_11, value_13, value_16, value_21, value_23, value_28,
        value_31, value_33, value_34;
    int value_2, value_3, value_4, value_12, value_15, value_17, value_18, value_19, value_24, value_27, value_29, value_30, value_32,
        value_36;
    int value_38;
    uint16 value_6;
    char value_7, value_9;
    bool value_8, value_40;
    uint32 value_14, value_20, value_35;
    uint8 value_22;
    uint64 value_25, value_26, value_37, value_39;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    int *pointer_1;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    int *pointer_2;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    int *pointer_3;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    char *text_26;
    char *text_27;
    char *text_28;
    char *text_29;
    char *text_30;
    char *text_31;
    int *pointer_4;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    char *text_38;
    char *text_39;
    int *pointer_5;
    char *text_40;

    value_37 = JOIN64(arg_1, arg_2);
    value_1 = 24LL * arg_1;
    value_2 = sprintf(text_1, "%s<ModelHash>0x%016llX</ModelHash>\n%s<Type>%u</Type>\n", text,
                      *(uint64 *)&spooner_record_buffer[value_1 + 8], text, BYTE2(spooner_record_buffer[value_1 + 23]));
    text_2 = &text_1[value_2];
    if (LOW8(spooner_record_buffer[value_1 + 26]))
        text_2 += sprintf(&text_1[value_2], "%s<HashName>%.23s</HashName>\n", text, (char *)&spooner_record_buffer[value_1 + 26]);
    text_3 = "true";
    text_4 = &text_2[sprintf(text_2, "%s<InitialHandle>%d</InitialHandle>\n", text, arg_1 + 1)];
    text_5 = "true";
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x1000000) == 0)
        text_5 = "false";
    value_3 = sprintf(text_4, "%s<%s>%s</%s>\n", text, "FrozenPos", text_5, "FrozenPos");
    text_6 = "false";
    text_7 = &text_4[value_3];
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x4000000) == 0)
        text_6 = "true";
    value_4 = sprintf(&text_4[value_3], "%s<%s>%s</%s>\n", text, "IsVisible", text_6, "IsVisible");
    text_8 = "true";
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x8000000) == 0)
        text_8 = "false";
    text_9 = &text_7[value_4 + sprintf(&text_7[value_4], "%s<%s>%s</%s>\n", text, "IsInvincible", text_8, "IsInvincible")];
    pointer_1 = &spooner_record_buffer[24 * arg_1 + 8];
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x2000000) == 0)
        text_3 = "false";
    value_5 = sprintf(text_9, "%s<%s>%s</%s>\n", text, "IsCollisionProof", text_3, "IsCollisionProof");
    value_6 = spooner_record_buffer[24 * arg_1 + 22];
    text_10 = &text_9[value_5];
    if (value_6 != 100 || BYTE2(spooner_record_buffer[24 * arg_1 + 23]) == 3)
        text_10 += sprintf(text_10, "%s<Scale>%.2f</Scale>\n", text, (double)value_6 / 100.0);
    value_7 = BYTE1(spooner_record_buffer[24 * arg_1 + 25]);
    text_11 = text;
    if (value_7)
        text_10 += sprintf(text_10, "%s<OpacityLevel>%u</OpacityLevel>\n", text, (uint8)~value_7);
    value_8 = value_37 != 5;
    if (value_37 == 5) {
        text_12 = "true";
        current_spooner_attachment_index = 100;
        if ((maps_byte_3876e64 & 1) == 0)
            text_12 = "false";
        if ((uint32)spooner_attachment_index < 0x64)
            current_spooner_attachment_index = (uint32)spooner_attachment_index;
        text_10 += sprintf(text_10, "%s<PlayerInvisible>%s</PlayerInvisible>\n%s<PlayerAlpha>%u</PlayerAlpha>\n", text_11, text_12, text_11,
                           current_spooner_attachment_index);
    }
    value_9 = BYTE2(spooner_record_buffer[24 * arg_1 + 23]);
    value_40 = value_37 != 5;
    if (value_9 == 2) {
        text_13 = text_11;
        text_14 = &text_10[sprintf(text_10, "%s<VehicleProperties neon=\"%u\">\n", text_11, BYTE1(spooner_record_buffer[24 * arg_1 + 24]))];
        if (LOW16(spooner_record_buffer[24 * arg_1 + 23])) {
            value_10 = 0;
            do {
                value_11 = HIGH16(spooner_record_buffer[24 * arg_1 + 22]);
                if ((uint32)(value_10 + value_11) >= 0x800)
                    break;
                value_12 = sprintf(text_14, "%s  <Part hash=\"0x%08X\"/>\n", text_13, spooner_record_buffer[value_10 + 1736 + value_11]);
                ++value_10;
                text_14 += value_12;
            } while ((uint32)value_10 < LOW16(spooner_record_buffer[24 * arg_1 + 23]));
        }
        text_11 = text_13;
        value_13 = sprintf(text_14, "%s</VehicleProperties>\n", text_13);
        value_9 = BYTE2(spooner_record_buffer[24 * arg_1 + 23]);
        value_8 = value_37 != 5;
        text_10 = &text_14[value_13];
    }
    text_40 = text_11;
    if (value_9 == 1) {
        if (!LOW8(spooner_record_buffer[24 * arg_1 + 25]) && !spooner_record_buffer[arg_1 + 3784] &&
            (!LOW16(spooner_record_buffer[24 * arg_1 + 23]) ||
             LOW16(spooner_record_buffer[24 * arg_1 + 23]) + (uint32)HIGH16(spooner_record_buffer[24 * arg_1 + 22]) > 0x800)) {
            if (!value_8)
                return text_10;
            goto LABEL_57;
        }
        value_14 = HIGH16(spooner_record_buffer[24 * arg_1 + 22]);
        value_15 = LOW16(spooner_record_buffer[24 * arg_1 + 23]);
        value_16 = 0;
        if (value_14 < 0x801)
            value_16 = HIGH16(spooner_record_buffer[24 * arg_1 + 22]);
        if (value_15 + value_14 >= 0x801)
            value_15 = 0;
        value_38 = value_15;
        text_15 = &text_10[sprintf(text_10, "%s<PedProperties>\n", text_40, 0)];
        value_17 = spooner_record_buffer[arg_1 + 3784];
        if (value_17)
            text_15 += sprintf(text_15, "%s  <ScenarioPointType>0x%08X</ScenarioPointType>\n", text_40, value_17);
        value_18 = LOW8(spooner_record_buffer[24 * arg_1 + 25]);
        if (value_18 == 1) {
            value_19 = sprintf(text_15, "%s  <Relationship>Ally</Relationship>\n", text_40);
        } else {
            if (value_18 != 2)
                goto LABEL_41;
            value_19 = sprintf(text_15, "%s  <Relationship>Enemy</Relationship>\n", text_40);
        }
        text_15 += value_19;
    LABEL_41:
        pointer_2 = &spooner_record_buffer[value_16 + 1736];
        if ((spooner_record_buffer[24 * arg_1 + 24] & 0x1000000) != 0) {
            text_11 = text_40;
            pointer_5 = pointer_2;
            value_21 =
                sprintf(text_15, "%s  <AnimActive>true</AnimActive>\n%s  <AnimDict>0x%08X</AnimDict>\n%s  <AnimName>0x%08X</AnimName>\n",
                        text_40, text_40, *pointer_2, text_40, pointer_2[1]);
            value_22 = HIGH8(spooner_record_buffer[24 * arg_1 + 24]);
            text_16 = "true";
            text_17 = &text_15[value_21];
            if ((value_22 & 2) == 0)
                text_16 = "false";
            value_23 = (value_22 >> 2) & 3;
            if ((uint32)value_23 == 3)
                value_23 = 0;
            text_15 = &text_17[sprintf(text_17, "%s  <AnimLoop>%s</AnimLoop>\n%s  <AnimBlend>%s</AnimBlend>\n", text_40, text_16, text_40,
                                       (char *)&maps_data_b05004 + *((int *)&maps_data_b05004 + value_23))];
            value_20 = value_38 - 2;
            pointer_2 = pointer_5 + 2;
            if (value_38 - 2 <= 0)
                goto LABEL_55;
        } else {
            text_11 = text_40;
            value_20 = value_38;
            if (value_38 <= 0) {
            LABEL_55:
                value_8 = value_40;
                text_10 = &text_15[sprintf(text_15, "%s</PedProperties>\n", text_11)];
                goto LABEL_56;
            }
        }
        value_24 = sprintf(text_15, "%s  <Outfit base=\"0x%08X\">\n", text_11, *pointer_2);
        text_18 = &text_15[value_24];
        if (value_20 < 3) {
            text_20 = &text_15[value_24];
            text_19 = text_11;
        } else {
            value_25 = value_20;
            text_19 = text_11;
            value_26 = 2;
            pointer_3 = pointer_2;
            value_39 = value_25;
            do {
                value_27 = sprintf(text_18, "%s    <Item hash=\"0x%08X\" variant=\"0x%08X\"/>\n", text_19, pointer_3[value_26 - 1],
                                   pointer_3[value_26]);
                value_26 += 2LL;
                text_20 = &text_18[value_27];
                text_18 = text_20;
            } while (value_26 < value_39);
        }
        pointer_1 = &spooner_record_buffer[24 * arg_1 + 8];
        text_11 = text_19;
        text_15 = &text_20[sprintf(text_20, "%s  </Outfit>\n", text_19)];
        goto LABEL_55;
    }
LABEL_56:
    if (!value_8)
        return text_10;
LABEL_57:
    value_28 = stpcpy(text_10, text_11);
    text_21 = (char *)stpcpy(value_28, "<PositionRotation>");
    text_22 = &text_21[sprintf(text_21, "<%s>%.4f</%s>", "X", *((float *)pointer_1 + 2), "X")];
    text_23 = &text_22[sprintf(text_22, "<%s>%.4f</%s>", "Y", *(float *)&spooner_record_buffer[24 * arg_1 + 11], "Y")];
    text_24 = &text_23[sprintf(text_23, "<%s>%.4f</%s>", "Z", *(float *)&spooner_record_buffer[24 * arg_1 + 12], "Z")];
    text_25 = &text_24[sprintf(text_24, "<%s>%.4f</%s>", "Pitch", *(float *)&spooner_record_buffer[24 * arg_1 + 13], "Pitch")];
    text_26 = &text_25[sprintf(text_25, "<%s>%.4f</%s>", "Roll", *(float *)&spooner_record_buffer[24 * arg_1 + 14], "Roll")];
    text_27 = &text_26[sprintf(text_26, "<%s>%.4f</%s>", "Yaw", *(float *)&spooner_record_buffer[24 * arg_1 + 15], "Yaw")];
    text_28 = (char *)stpcpy(text_27, "</PositionRotation>\n");
    value_29 = SBYTE2(spooner_record_buffer[24 * arg_1 + 24]);
    text_29 = text_28;
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x20000000) != 0) {
        value_32 = sprintf(text_28, "%s<TowedBy>%d</TowedBy>\n", text_40, value_29 + 1);
        return &text_29[value_32];
    }
    if ((uint8)value_29 == 0xFF) {
        value_32 = sprintf(text_28, "%s<Attachment isAttached=\"false\"/>\n", text_40);
        return &text_29[value_32];
    }
    text_30 = &text_28[sprintf(text_28, "%s<Attachment isAttached=\"true\">\n%s  <AttachedTo>", text_40, text_40)];
    value_30 = BYTE2(spooner_record_buffer[24 * arg_1 + 24]);
    if (value_30 == 253) {
    LABEL_71:
        *(uint64 *)text_30 = 0x454C4349484556LL;
        value_31 = 7;
        goto LABEL_73;
    }
    if (value_30 != 254) {
        if ((uint32)value_37 != 5 || (uint8)value_30) {
            value_31 = sprintf(text_30, "%d", (char)value_30 + 1);
            goto LABEL_73;
        }
        goto LABEL_71;
    }
    strcpy(text_30, "PLAYER");
    value_31 = 6;
LABEL_73:
    value_33 = stpcpy(&text_30[value_31], "</AttachedTo>\n");
    text_31 = (char *)value_33;
    if ((spooner_record_buffer[24 * arg_1 + 23] & 0x40000000) != 0) {
        value_34 = stpcpy(value_33, text_40);
        text_31 = (char *)stpcpy(value_34, "  <AttachedToTrailer>true</AttachedToTrailer>\n");
    }
    value_35 = SBYTE2(spooner_record_buffer[24 * arg_1 + 24]);
    if (value_35 == -2 ||
        (value_35 & 0x80u) == 0 && spooner_record_buffer[0] > value_35 && BYTE2(spooner_record_buffer[24 * value_35 + 23]) == 1) {
        pointer_4 = &spooner_record_buffer[24 * arg_1 + 8];
        value_36 = spooner_record_buffer[24 * arg_1 + 24];
        if ((uint8)value_36 >= 6u)
            LOW8(value_36) = 0;
        text_31 += sprintf(text_31, "%s  <Bone>%s</Bone>\n", text_40, (char *)maps_data_b04fec + maps_data_b04fec[(uint8)value_36]);
    } else {
        pointer_4 = &spooner_record_buffer[24 * arg_1 + 8];
    }
    text_32 = "true";
    if ((*((uint8 *)pointer_4 + 63) & 0x10) == 0)
        text_32 = "false";
    text_33 = &text_31[sprintf(text_31, "%s  <CollisionWhileAttached>%s</CollisionWhileAttached>\n%s  ", text_40, text_32, text_40)];
    text_34 = &text_33[sprintf(text_33, "<%s>%.4f</%s>", "X", *((float *)pointer_4 + 8), "X")];
    text_35 = &text_34[sprintf(text_34, "<%s>%.4f</%s>", "Y", *((float *)pointer_4 + 9), "Y")];
    text_36 = &text_35[sprintf(text_35, "<%s>%.4f</%s>", "Z", *((float *)pointer_4 + 10), "Z")];
    text_37 = &text_36[sprintf(text_36, "<%s>%.4f</%s>", "Pitch", *((float *)pointer_4 + 11), "Pitch")];
    text_38 = &text_37[sprintf(text_37, "<%s>%.4f</%s>", "Roll", *((float *)pointer_4 + 12), "Roll")];
    text_39 = &text_38[sprintf(text_38, "<%s>%.4f</%s>", "Yaw", *((float *)pointer_4 + 13), "Yaw")];
    return &text_39[sprintf(text_39, "\n%s</Attachment>\n", text_40)];
}

// ============================================================================
//  Names And Hashes
// ============================================================================

// Hashes the current file path together with a buffer.
int64 hash_path_and_bytes(int64 arg_1, int64 arg_2) {
    uint8 current_spooner_file_path;
    int value_1, value_2;
    int64 i;
    uint8 *pointer_1;

    current_spooner_file_path = spooner_file_path;
    value_1 = -2128831035;
    if (spooner_file_path) {
        pointer_1 = (uint8 *)&maps_data_3872f11;
        do {
            value_1 = 16777619 * (value_1 ^ current_spooner_file_path);
            current_spooner_file_path = *pointer_1++;
        } while (current_spooner_file_path);
    }
    if (arg_2) {
        for (i = 0; i != arg_2; ++i) {
            value_2 = AT(uint8, arg_1, i);
            value_1 = 16777619 * (value_1 ^ value_2);
        }
    }
    return (uint32)(value_1 == 0) + value_1;
}

// Computes a hash over a record's entries and string data.
int64 hash_spooner_record(uint32 *pointer_1) {
    int value_1, value_7, value_8, value_9, value_10;
    uint32 value_2, value_4, value_6;
    int64 value_3, value_5, result;
    char *text_1;
    char *text_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    value_1 = *pointer_1;
    value_2 = 72;
    if (*pointer_1 < 0x48u)
        value_2 = *pointer_1;
    value_3 = value_2;
    if (value_1) {
        value_4 = 0;
        value_5 = 0;
        do {
            value_6 = HIGH16(pointer_1[value_5 + 22]) + LOW16(pointer_1[value_5 + 23]);
            value_7 = value_4;
            if (value_6 < 0x801)
                value_7 = HIGH16(pointer_1[value_5 + 22]) + LOW16(pointer_1[value_5 + 23]);
            if (value_6 <= value_4)
                value_7 = value_4;
            value_5 += 24;
            value_4 = value_7;
        } while (24LL * value_2 != value_5);
    } else {
        value_7 = 0;
    }
    text_1 = (char *)pointer_1;
    text_2 = (char *)&pointer_1[24 * value_2 + 8];
    LOW32(result) = -2128831035;
    do {
        value_8 = (uint8)*text_1++;
        result = 16777619 * ((uint32)result ^ value_8);
    } while (text_1 < text_2);
    if (value_7) {
        pointer_2 = pointer_1 + 1736;
        pointer_3 = &pointer_1[value_7 + 1736];
        do {
            value_9 = *(uint8 *)pointer_2;
            pointer_2 = (uint32 *)((char *)pointer_2 + 1);
            result = 16777619 * ((uint32)result ^ value_9);
        } while (pointer_2 < pointer_3);
    }
    if (value_1) {
        pointer_4 = &pointer_1[value_3 + 3784];
        pointer_5 = pointer_1 + 3784;
        do {
            value_10 = *(uint8 *)pointer_5;
            pointer_5 = (uint32 *)((char *)pointer_5 + 1);
            result = 16777619 * ((uint32)result ^ value_10);
        } while (pointer_5 < pointer_4);
    }
    return result;
}

// Compares the header fields and names of two records.
int64 is_same_record_header(int64 arg_1, int64 arg_2) {
    int64 result;
    int value_1;

    result = 0;
    if (AT(uint8, arg_1, 83) == AT(uint8, arg_2, 83) && AT(uint64, arg_1, 64) == AT(uint64, arg_2, 64) &&
        AT(uint16, arg_1, 80) == AT(uint16, arg_2, 80) && AT(uint32, arg_1, 76) == AT(uint32, arg_2, 76)) {
        value_1 = strncmp((char *)arg_1, (char *)arg_2, 0x20u);
        result = 0;
        if (!value_1)
            return strncmp((char *)(arg_1 + 32), (char *)(arg_2 + 32), 0x20u) == 0;
    }
    return result;
}

// Sort callback ordering list entries by two names.
int compare_xml_list_entries(const char *text_1, const char *text_2) {
    int result;

    result = strcasecmp(text_1, text_2);
    if (!result)
        return strcasecmp(text_1 + 32, text_2 + 32);
    return result;
}

// Checks whether another XML file in a folder already uses a name.
int64 is_xml_name_taken(uint32 arg_1, int64 arg_2) {
    uint64 value_1, value_2;
    int value_3, value_5;
    uint32 value_4;
    void *pointer_1;
    void *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    uint32 *pointer_3;
    uint32 *pointer_4;
    char s1[256];
    char s[208];
    char buffer_1[32];
    char buffer_2[88];
    char *text_4;

    value_4 = arg_1;
    snprintf(s, 0xC8u, "%s/%s", "/data/leonida/xml", *((char **)&data_a35e90 + 5 * arg_1));
    pointer_1 = opendir(s);
    if (pointer_1) {
        pointer_2 = pointer_1;
        text_4 = (char *)arg_2;
        text_1 = (char *)readdir(pointer_1);
        if (text_1) {
            text_2 = text_1;
            do {
                text_3 = text_2 + 8;
                value_1 = strlen(text_2 + 8);
                if (text_2[8] == 46 || value_1 - 201 < 0xFFFFFFFFFFFFFF3CLL)
                    goto LABEL_6;
                if (strcasecmp(&text_3[value_1 - 4], ".xml"))
                    goto LABEL_6;
                snprintf(s1, 0x100u, "%s/%s", s, text_3);
                if (!strcmp(s1, &spooner_file_path))
                    goto LABEL_6;
                pointer_3 = fopen(s1, "rb");
                if (pointer_3) {
                    pointer_4 = pointer_3;
                    value_2 = fread(xml_read_buffer, 1u, 0x60001u, pointer_3);
                    if (__isthreaded)
                        value_3 = ferror(pointer_4);
                    else
                        value_3 = (pointer_4[4] >> 6) & 1;
                    value_5 = value_3;
                    fclose(pointer_4);
                    if (value_2 > 0x60000 || value_5)
                        goto LABEL_6;
                    xml_read_buffer[value_2] = 0;
                } else {
                    if (*__error())
                        goto LABEL_6;
                    value_2 = 0;
                }
                if (!parse_spooner_xml(xml_read_buffer, value_2, value_4, buffer_2, &maps_data_39b3890)) {
                    if (!buffer_2[0]) {
                        snprintf(buffer_1, 0x20u, "%.*s", value_1 - 4, text_3);
                        sanitize_display_name(buffer_2, buffer_1);
                    }
                    if (!strcasecmp(buffer_2, text_4)) {
                        closedir(pointer_2);
                        return 1;
                    }
                }
            LABEL_6:
                text_2 = (char *)readdir(pointer_2);
            } while (text_2);
        }
        closedir(pointer_2);
        return 0;
    } else {
        return (uint32) - *__error();
    }
}

// Stats the current XML file and hashes its content.
int64 hash_xml_file(struct stat *buf, int64 *pointer_1) {
    int64 result, value_1, j, value_2;
    uint64 i;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int64 *pointer_4;
    struct stat *pointer_5;
    uint8 ptr_[4096];
    uint8 buffer_1[24];
    int64 *pointer_6;
    struct stat *pointer_7;

    if (lstat(&spooner_file_path, buf))
        return (uint32) - *__error();
    result = 4294967274LL;
    if (*((int16 *)buf + 4) <= -28673) {
        pointer_2 = fopen(&spooner_file_path, "rb");
        if (pointer_2) {
            pointer_3 = pointer_2;
            pointer_7 = buf;
            pointer_6 = pointer_1;
            value_1 = 0xCBF29CE484222325LL;
            for (i = fread(ptr_, 1u, 0x1000u, pointer_2); i; i = fread(ptr_, 1u, 0x1000u, pointer_3)) {
                for (j = 0; j != i; ++j) {
                    value_2 = (uint8)ptr_[j];
                    value_1 = 0x100000001B3LL * (value_2 ^ value_1);
                }
            }
            pointer_4 = pointer_6;
            pointer_5 = pointer_7;
            if (__isthreaded)
                value_3 = ferror(pointer_3);
            else
                value_3 = (pointer_3[4] >> 6) & 1;
            fclose(pointer_3);
            result = 4294967291LL;
            if (value_3)
                return result;
            if (!lstat(&spooner_file_path, &vector_1)) {
                result = 4294967226LL;
                if (LOW_INT16(vector_1.m256_f32[2]) <= -28673 && *(uint64 *)pointer_5 == *(uint64 *)vector_1.m256_f32 &&
                    *((uint64 *)pointer_5 + 9) == *((uint64 *)&wide_7 + 1)) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    wide_4 = *(uint128 *)&vector_2.m256_f32[4];
                    wide_3 = *(uint128 *)vector_2.m256_f32;
                    wide_6 = *(uint128 *)buffer_1;
                    wide_5 = wide_7;
                    result = 0;
                    *(uint128 *)((char *)pointer_5 + 88) = *(uint128 *)&buffer_1[8];
                    *((uint128 *)pointer_5 + 4) = wide_5;
                    *((uint128 *)pointer_5 + 5) = wide_6;
                    *((uint128 *)pointer_5 + 2) = wide_3;
                    *((uint128 *)pointer_5 + 3) = wide_4;
                    *(uint128 *)pointer_5 = wide_1;
                    *((uint128 *)pointer_5 + 1) = wide_2;
                    *pointer_4 = value_1;
                }
                return result;
            }
        }
        return (uint32) - *__error();
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

extern _UNKNOWN ptr;

// Lists, loads, saves, renames and deletes spooner XML files for the menu.
int64 handle_spooner_file_request_a3100(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1, value_2, list_xml_records_2, game_memory_81670, value_6, value_7, save_spooner_file_2, list_xml_records_3, value_8,
        value_9, value_11, value_12;
    uint32 rename_spooner_file_2, value_3, current_spooner_entry_count_v1003, spooner_attachment_value_v1003_2, value_5,
        delete_spooner_file_2, validate_spooner_record_2;
    char current_spooner_file_kind_v1003, current_spooner_file_kind_v1003_2;
    int64 value_4, value_10, spooner_attachment_value_v1003_3, value_13;
    Vec256 ptr_;
    void *pointer_2;
    int *current_spooner_parse_counts_v1003;
    char *text;
    void *pointer_3;
    void *pointer_4;
    uint32 *pointer_5;
    int current_spooner_file_kind_v1003_3[2];

    value_1 = arg_2;
    pointer_2 = (void *)(arg_1 + 16);
    if (is_direct_memory_access_enabled_v1003) {
        if ((uint32)copy_game_memory_direct_944a0(pointer_2, (uint32)block_463cf10, 88, 0))
            return (uint32)-5;
    } else if ((uint32)read_game_memory_81670((void *)game_process_pid_v1003, (int)arg_1 + 16, block_463cf10, 88)) {
        return (uint32)-5;
    }
    value_13 = arg_1;
    current_spooner_file_kind_v1003 = spooner_file_kind_v1003;
    pointer_5 = (uint32 *)arg_3;
    rename_spooner_file_2 = -22;
    if ((uint8)(spooner_file_kind_v1003 - 6) < 0xFBu)
        return rename_spooner_file_2;
    value_2 = 19752;
    if ((uint8)spooner_file_kind_v1003 >= 4u)
        value_2 = 35176;
    if (value_1 != value_2)
        return rename_spooner_file_2;
    block_463cf30[31] = 0;
    block_463cf10[31] = 0;
    spooner_attachment_value_v1003_3 = 0;
    *(uint64 *)current_spooner_file_kind_v1003_3 = (uint8)spooner_file_kind_v1003;
    snprintf(spooner_folder_path_v1003, 0x60u, "/data/leonida/xml/%s", *(char **)&data_a39360[10 * (uint8)spooner_file_kind_v1003]);
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/spooner", 0x1FFu);
    mkdir(spooner_folder_path_v1003, 0x1FFu);
    if ((uint32)pointer_1 != 14) {
        if ((uint8)current_spooner_file_kind_v1003 < 4u || (uint32)pointer_1 != 15) {
            if ((uint32)pointer_1 == 15) {
                current_spooner_file_kind_v1003_2 = current_spooner_file_kind_v1003;
                if ((uint8)current_spooner_file_kind_v1003 > 3u ||
                    (uint16)spooner_entry_count_v1003 <= 0x100u &&
                        (!spooner_entry_count_v1003 || !(uint32)read_menu_memory_908c0(value_13 + 104, &spooner_entry_ids_v1003,
                                                                                       8 * (uint32)(uint16)spooner_entry_count_v1003))) {
                LABEL_46:
                    save_spooner_file_2 = save_spooner_file_a8480();
                    if (save_spooner_file_2 >= 0) {
                        text = "helper: already saved as %s: nothing written";
                        if (!save_spooner_file_2)
                            text = "helper: written %s";
                        log_printf_7eef0(text, &spooner_file_path_v1003);
                        if (*(uint64 *)block_463cf30 != 0x6E776F6E6B6E75LL) {
                            strlen(block_463cf30);
                            ((int64 (*)())write_file_atomically_93410)("/data/leonida/config/teleport_author.txt", block_463cf30);
                        }
                        goto LABEL_54;
                    }
                    rename_spooner_file_2 = save_spooner_file_2;
                LABEL_52:
                    if (rename_spooner_file_2 == -3)
                        return rename_spooner_file_2;
                    if (rename_spooner_file_2) {
                        log_printf_7eef0("helper: %s op %u: errno %d (%s)", spooner_folder_path_v1003, (uint32)pointer_1,
                                         -rename_spooner_file_2, &spooner_file_path_v1003);
                        return rename_spooner_file_2;
                    }
                LABEL_54:
                    list_xml_records_3 = list_xml_records_a78c0(current_spooner_file_kind_v1003_3[0], (uint32)&maps_int_4644f70, 200,
                                                                (uint32)&value_11, (uint32)&value_12, (uint32)maps_int_4649530, 0, 0);
                    if (list_xml_records_3 < 0)
                        return (uint32)list_xml_records_3;
                    value_8 = value_12;
                    if (value_12)
                        log_printf_7eef0("helper: %s: %d file(s) skipped, the first: %s", spooner_folder_path_v1003, value_12,
                                         (char *)maps_int_4649530);
                    value_9 = value_11;
                    if (value_11 > list_xml_records_3)
                        log_printf_7eef0("helper: %s: %d files, the menu lists %d", spooner_folder_path_v1003, value_11,
                                         list_xml_records_3);
                    maps_int_463cf00 = 826753356;
                    maps_int_463cf04 = list_xml_records_3;
                    maps_int_463cf08 = value_8;
                    maps_int_463cf0c = value_9;
                    *(uint128 *)&block_463cf30[24] = 0u;
                    *(uint128 *)&spooner_header_block_v1003 = 0u;
                    *(uint128 *)block_463cf10 = 0u;
                    *(uint128 *)&block_463cf10[16] = 0u;
                    *(uint128 *)block_463cf30 = 0u;
                    *(uint128 *)&block_463cf30[16] = 0u;
                    spooner_file_kind_v1003 = current_spooner_file_kind_v1003_2;
                    pointer_3 = fopen("/data/leonida/config/teleport_author.txt", "rb");
                    if (pointer_3) {
                        pointer_4 = pointer_3;
                        memset(&ptr_, 0, sizeof(ptr_));
                        fread(&ptr_, 1u, 0x1Fu, pointer_3);
                        fclose(pointer_4);
                        sanitize_display_name_a64e0(block_463cf30, (char *)&ptr_);
                    }
                    value_7 = 88 * list_xml_records_3;
                    value_10 = value_13;
                    *pointer_5 = 88 * list_xml_records_3 + 2152;
                    rename_spooner_file_2 = -5;
                    if ((uint32)write_menu_memory_947c0(value_10, &maps_int_463cf00, 0x68u))
                        return rename_spooner_file_2;
                    if (list_xml_records_3) {
                        current_spooner_parse_counts_v1003 = &maps_int_4644f70;
                        value_4 = value_13 + 2152;
                        goto LABEL_64;
                    }
                    return 0;
                }
            } else {
                current_spooner_file_kind_v1003_2 = current_spooner_file_kind_v1003;
                if ((uint32)pointer_1 != 19) {
                    if ((uint32)pointer_1 != 16)
                        goto LABEL_54;
                    delete_spooner_file_2 = delete_spooner_file_a8aa0();
                    if (delete_spooner_file_2 == -3)
                        goto LABEL_29;
                    rename_spooner_file_2 = delete_spooner_file_2;
                    if (!delete_spooner_file_2) {
                        log_printf_7eef0("helper: deleted %s", &spooner_file_path_v1003);
                        goto LABEL_54;
                    }
                    goto LABEL_52;
                }
                memset(&ptr_, 0, sizeof(ptr_));
                if (!(uint32)read_menu_memory_908c0(value_13 + 104, &ptr_, 0x20u)) {
                    HIGH8((*(Vec256 *)&ptr).m256_f32[7]) = 0;
                    rename_spooner_file_2 = rename_spooner_file_a8b10(&ptr_);
                    if (rename_spooner_file_2 == -3) {
                        log_printf_7eef0("helper: %s: that file changed or is no longer listed: Reload folder", spooner_folder_path_v1003);
                    } else if (!rename_spooner_file_2) {
                        log_printf_7eef0("helper: renamed %s to %s", &spooner_file_path_v1003, (char *)&ptr_);
                    }
                    goto LABEL_52;
                }
            }
        } else {
            current_spooner_file_kind_v1003_2 = current_spooner_file_kind_v1003;
            if (is_direct_memory_access_enabled_v1003)
                game_memory_81670 =
                    copy_game_memory_direct_944a0((void *)(value_13 + 19752), (uint32)spooner_record_buffer_v1003, 15424, 0);
            else
                game_memory_81670 =
                    read_game_memory_81670((void *)game_process_pid_v1003, (int)value_13 + 19752, spooner_record_buffer_v1003, 15424);
            if (!game_memory_81670) {
                validate_spooner_record_2 = validate_spooner_record_a7fc0(current_spooner_file_kind_v1003_3[0]);
                if (validate_spooner_record_2) {
                    rename_spooner_file_2 = validate_spooner_record_2;
                    log_printf_7eef0("helper: %s: the menu's record is not valid: nothing written", spooner_folder_path_v1003);
                    return rename_spooner_file_2;
                }
                goto LABEL_46;
            }
        }
        return (uint32)-5;
    }
    if (current_spooner_file_kind_v1003 == 3)
        spooner_attachment_value_v1003_3 = (uint32)spooner_attachment_value_v1003;
    list_xml_records_2 = list_xml_records_a78c0(current_spooner_file_kind_v1003_3[0], 0, 0, (uint32)&value_11, (uint32)&value_12, 0,
                                                block_463cf10, &spooner_entry_ids_v1003);
    if (list_xml_records_2 <= 0) {
        rename_spooner_file_2 = list_xml_records_2;
        if (list_xml_records_2)
            return rename_spooner_file_2;
    LABEL_29:
        log_printf_7eef0("helper: %s: that file is not in the folder any more (FTP edit?): Reload folder", spooner_folder_path_v1003);
        return (uint32)-3;
    }
    log_printf_7eef0("helper: read %s (%u entries)", &spooner_file_path_v1003, (uint16)spooner_entry_count_v1003);
    if ((uint8)current_spooner_file_kind_v1003 < 4u) {
        current_spooner_entry_count_v1003 = (uint16)spooner_entry_count_v1003;
        spooner_attachment_value_v1003_2 = spooner_attachment_value_v1003_3;
        spooner_attachment_value_v1003 = spooner_attachment_value_v1003_3;
        value_5 = (uint16)spooner_entry_count_v1003 - (uint32)spooner_attachment_value_v1003_3;
        if ((uint16)spooner_entry_count_v1003 < (uint32)spooner_attachment_value_v1003_3)
            value_5 = 0;
        value_6 = 256;
        if (value_5 < 0x100)
            value_6 = value_5;
        *pointer_5 = 8 * value_6 + 104;
        rename_spooner_file_2 = -5;
        if ((uint32)write_menu_memory_947c0(pointer_2, block_463cf10, 0x58u))
            return rename_spooner_file_2;
        if (spooner_attachment_value_v1003_2 < current_spooner_entry_count_v1003) {
            value_7 = 8 * value_6;
            current_spooner_parse_counts_v1003 = (int *)((char *)&spooner_entry_ids_v1003 + 8 * spooner_attachment_value_v1003_2);
            value_4 = value_13 + 104;
        LABEL_64:
            value_3 = value_7;
            return 5 * (uint32)((uint32)write_menu_memory_947c0(value_4, current_spooner_parse_counts_v1003, value_3) == 0) - 5;
        }
        return 0;
    }
    if (spooner_skipped_count_v1003)
        log_printf_7eef0("helper: %s: %u entries left out, the first: %s", &spooner_file_path_v1003, spooner_skipped_count_v1003,
                         spooner_first_skipped_name_v1003);
    *pointer_5 = 35176;
    rename_spooner_file_2 = -5;
    if (!(uint32)write_menu_memory_947c0(pointer_2, block_463cf10, 0x58u)) {
        current_spooner_parse_counts_v1003 = &spooner_parse_counts_v1003;
        value_3 = 15424;
        value_4 = value_13 + 19752;
        return 5 * (uint32)((uint32)write_menu_memory_947c0(value_4, current_spooner_parse_counts_v1003, value_3) == 0) - 5;
    }
    return rename_spooner_file_2;
}

// Scans one XML category folder and builds its list or loads one record.
int64 list_xml_records_a78c0(uint32 arg_1, void *pointer_1, int arg_2, uint32 *pointer_2, int *pointer_3, char *text_1, char *s2,
                             void *dest) {
    uint32 value_1, current_spooner_parse_counts_v1003_3, value_13, value_15, value_16, value_29;
    int64 value_2, value_3, i, current_spooner_parse_counts_v1003_4, value_14, value_25, value_26;
    int value_4, text_file_limited, value_6, value_8, value_9, value_10, value_11, value_12, value_18, value_20, value_22, value_23,
        value_24, value_28;
    uint64 value_5, value_17, value_19, value_21, value_27;
    bool value_7;
    uint8 current_spooner_file_path_v1003;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    Vec256 vector_1;
    int value_30;
    void *malloc_thunk_2;
    char *text_2;
    DIR *pointer_4;
    DIR *pointer_5;
    char *text_3;
    char *text_4;
    char *text;
    int *current_spooner_parse_counts_v1003;
    char *text_5;
    char *text_6;
    int *current_spooner_parse_counts_v1003_2;
    char *text_7;
    char *text_8;
    char *text_9;
    uint8 *pointer_6;
    char *text_10;
    uint8 *current_xml_listing_text_v1003;
    int *current_spooner_parse_counts_v1003_5;
    uint8 *pointer_7;
    uint8 *pointer_8;
    char s[208];
    char buffer_1[32];
    uint8 buffer_2[24];
    uint32 *pointer_9;
    char *text_11;
    char *text_12;
    char *text_13;
    int *pointer_10;
    void *ptr_;
    void *base;
    DIR *dirp;

    text_13 = text_1;
    pointer_10 = pointer_3;
    value_28 = arg_2;
    value_29 = arg_1;
    if (arg_1 == 3) {
        malloc_thunk_2 = (void *)malloc_thunk(1048577);
        if (!malloc_thunk_2) {
            value_1 = -12;
            *pointer_10 = 0;
            *pointer_2 = 0;
            return value_1;
        }
    } else {
        malloc_thunk_2 = &maps_data_4650fc0;
    }
    snprintf(s, 0xC8u, "%s/%s", "/data/leonida/xml", *((char **)&data_a39360 + 5 * value_29));
    pointer_9 = pointer_2;
    *pointer_10 = 0;
    text_2 = text_13;
    *pointer_2 = 0;
    if (text_2)
        *text_2 = 0;
    pointer_4 = (DIR *)opendir(s);
    if (pointer_4) {
        pointer_5 = pointer_4;
        base = pointer_1;
        ptr_ = malloc_thunk_2;
        text_3 = (char *)readdir(pointer_4);
        value_30 = 0;
        if (text_3) {
            text_4 = text_3;
            text = "over 64 KB";
            current_spooner_parse_counts_v1003 = &spooner_parse_counts_v1003;
            value_30 = 0;
            dirp = pointer_5;
            value_2 = 0x10000;
            text_12 = s2 + 32;
            if (value_29 == 3) {
                text = "over 1 MB";
                value_2 = 0x100000;
            }
            value_3 = 393216;
            if (value_29 <= 3)
                value_3 = value_2;
            text_5 = "over 384 KB";
            if (value_29 <= 3)
                text_5 = text;
            value_4 = 0;
            value_26 = value_3;
            text_11 = text_5;
            do {
                if (value_4 == 2000)
                    break;
                text_6 = text_4 + 8;
                current_spooner_parse_counts_v1003_2 = current_spooner_parse_counts_v1003;
                value_5 = strlen(text_4 + 8);
                if (text_4[8] == 46 || value_5 - 201 < 0xFFFFFFFFFFFFFF3CLL || strcasecmp(&text_6[value_5 - 4], ".xml"))
                    goto LABEL_25;
                snprintf(&spooner_file_path_v1003, 0x100u, "%s/%s", s, text_6);
                text_7 = (char *)ptr_;
                text_file_limited = read_text_file_limited_a9090(&spooner_file_path_v1003, ptr_, &value_27, value_26);
                if (text_file_limited) {
                    text_8 = "not readable";
                    if (text_file_limited == -27)
                        text_8 = text_11;
                LABEL_23:
                    text_9 = text_13;
                    value_6 = *pointer_10;
                    value_7 = text_13 == 0;
                    ++*pointer_10;
                    if (!value_7 && value_6 == 0)
                        snprintf(text_9, 0x12Cu, "%s: %s", text_6, text_8);
                LABEL_25:
                    current_spooner_parse_counts_v1003 = current_spooner_parse_counts_v1003_2;
                    pointer_5 = dirp;
                    goto LABEL_26;
                }
                text_8 = parse_spooner_xml_a9150(text_7, value_27, value_29, &vector_1, xml_listing_text_v1003);
                if (text_8)
                    goto LABEL_23;
                if (LOW8(vector_1.m256_f32[0])) {
                    if (value_29 < 4)
                        goto LABEL_35;
                } else {
                    snprintf(buffer_1, 0x20u, "%.*s", value_5 - 4, text_6);
                    sanitize_display_name_a64e0(&vector_1, buffer_1);
                    if (value_29 < 4) {
                    LABEL_35:
                        current_spooner_parse_counts_v1003 = current_spooner_parse_counts_v1003_2;
                        if (WORD4(wide_17)) {
                            text_10 = (char *)base;
                            value_9 = value_30;
                            pointer_5 = dirp;
                            current_xml_listing_text_v1003 = xml_listing_text_v1003;
                            value_10 = -2128831035;
                            do {
                                value_11 = *current_xml_listing_text_v1003++;
                                value_10 = 16777619 * (value_10 ^ value_11);
                            } while (current_xml_listing_text_v1003 < &xml_listing_text_v1003[8 * WORD4(wide_17)]);
                        } else {
                            text_10 = (char *)base;
                            value_9 = value_30;
                            pointer_5 = dirp;
                            value_10 = -2128831035;
                        }
                        goto LABEL_63;
                    }
                }
                current_spooner_file_path_v1003 = spooner_file_path_v1003;
                current_spooner_parse_counts_v1003 = current_spooner_parse_counts_v1003_2;
                value_8 = -2128831035;
                if (spooner_file_path_v1003) {
                    pointer_5 = dirp;
                    pointer_6 = (uint8 *)&maps_data_4649431;
                    do {
                        value_8 = 16777619 * (value_8 ^ current_spooner_file_path_v1003);
                        current_spooner_file_path_v1003 = *pointer_6++;
                    } while (current_spooner_file_path_v1003);
                } else {
                    pointer_5 = dirp;
                }
                if (value_27) {
                    for (i = 0; i != value_27; ++i) {
                        value_12 = (uint8)text_7[i];
                        value_8 = 16777619 * (value_8 ^ value_12);
                    }
                }
                HIGH32(wide_17) = (value_8 == 0) + value_8;
                current_spooner_parse_counts_v1003_3 = 72;
                if ((uint32)spooner_parse_counts_v1003 < 0x48)
                    current_spooner_parse_counts_v1003_3 = spooner_parse_counts_v1003;
                current_spooner_parse_counts_v1003_4 = current_spooner_parse_counts_v1003_3;
                if (spooner_parse_counts_v1003) {
                    text_10 = (char *)base;
                    value_9 = value_30;
                    value_13 = 0;
                    value_14 = 0;
                    do {
                        value_15 = HIGH16(current_spooner_parse_counts_v1003[value_14 + 22]) +
                                   LOW16(current_spooner_parse_counts_v1003[value_14 + 23]);
                        value_16 = value_13;
                        if (value_15 < 0x801)
                            value_16 = HIGH16(current_spooner_parse_counts_v1003[value_14 + 22]) +
                                       LOW16(current_spooner_parse_counts_v1003[value_14 + 23]);
                        if (value_15 <= value_13)
                            value_16 = value_13;
                        value_14 += 24;
                        value_13 = value_16;
                    } while (24LL * current_spooner_parse_counts_v1003_3 != value_14);
                } else {
                    text_10 = (char *)base;
                    value_9 = value_30;
                    value_16 = 0;
                }
                current_spooner_parse_counts_v1003_5 = current_spooner_parse_counts_v1003;
                value_17 = (uint64)&current_spooner_parse_counts_v1003[24 * current_spooner_parse_counts_v1003_3 + 8];
                value_10 = -2128831035;
                do {
                    value_18 = *(uint8 *)current_spooner_parse_counts_v1003_5;
                    current_spooner_parse_counts_v1003_5 = (int *)((char *)current_spooner_parse_counts_v1003_5 + 1);
                    value_10 = 16777619 * (value_10 ^ value_18);
                } while ((uint64)current_spooner_parse_counts_v1003_5 < value_17);
                if (value_16) {
                    pointer_7 = (uint8 *)&maps_data_464b1e0;
                    value_19 = (uint64)&current_spooner_parse_counts_v1003[value_16 + 1736];
                    do {
                        value_20 = *pointer_7++;
                        value_10 = 16777619 * (value_10 ^ value_20);
                    } while ((uint64)pointer_7 < value_19);
                }
                if (spooner_parse_counts_v1003) {
                    value_21 = (uint64)&current_spooner_parse_counts_v1003[current_spooner_parse_counts_v1003_4 + 3784];
                    pointer_8 = (uint8 *)&maps_data_464d1e0;
                    do {
                        value_22 = *pointer_8++;
                        value_10 = 16777619 * (value_10 ^ value_22);
                    } while ((uint64)pointer_8 < value_21);
                }
            LABEL_63:
                DWORD1(wide_17) = value_10;
                ++*pointer_9;
                if (s2) {
                    if (BYTE11(wide_17) == s2[83] && *(uint64 *)&buffer_2[16] == *((uint64 *)s2 + 8)) {
                        value_23 = WORD4(wide_17);
                        if (WORD4(wide_17) == *((uint16 *)s2 + 40) && value_10 == *((uint32 *)s2 + 19) &&
                            !strncmp((char *)&vector_1, s2, 0x20u) && !strncmp((char *)&wide_16, text_12, 0x20u)) {
                            if (value_29 < 4) {
                                wide_7 = *(uint128 *)&vector_1.m256_f32[4];
                                wide_6 = *(uint128 *)vector_1.m256_f32;
                                wide_9 = *(uint128 *)buffer_2;
                                wide_8 = wide_16;
                                wide_10 = wide_17;
                                AT(uint128, s2, 56) = *(uint128 *)&buffer_2[8];
                                AT(uint128, s2, 72) = wide_10;
                                *((uint128 *)s2 + 2) = wide_8;
                                *((uint128 *)s2 + 3) = wide_9;
                                *(uint128 *)s2 = wide_6;
                                *((uint128 *)s2 + 1) = wide_7;
                                if (dest)
                                    memcpy(dest, xml_listing_text_v1003, (uint32)(8 * value_23));
                                goto LABEL_85;
                            }
                            value_24 = *((uint32 *)s2 + 21);
                            if (!value_24 || value_24 == HIGH32(wide_17)) {
                                wide_12 = *(uint128 *)&vector_1.m256_f32[4];
                                wide_11 = *(uint128 *)vector_1.m256_f32;
                                wide_14 = *(uint128 *)buffer_2;
                                wide_13 = wide_16;
                                wide_15 = wide_17;
                                AT(uint128, s2, 56) = *(uint128 *)&buffer_2[8];
                                AT(uint128, s2, 72) = wide_15;
                                *((uint128 *)s2 + 2) = wide_13;
                                *((uint128 *)s2 + 3) = wide_14;
                                *(uint128 *)s2 = wide_11;
                                *((uint128 *)s2 + 1) = wide_12;
                            LABEL_85:
                                closedir(dirp);
                                malloc_thunk_2 = ptr_;
                                value_1 = 1;
                                goto LABEL_79;
                            }
                        }
                    }
                } else if (value_9 < value_28) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    wide_4 = *(uint128 *)buffer_2;
                    wide_3 = wide_16;
                    wide_5 = wide_17;
                    value_25 = 88LL * value_9;
                    value_30 = value_9 + 1;
                    *(uint128 *)&text_10[value_25 + 56] = *(uint128 *)&buffer_2[8];
                    *(uint128 *)&text_10[value_25 + 72] = wide_5;
                    *(uint128 *)&text_10[value_25 + 32] = wide_3;
                    *(uint128 *)&text_10[value_25 + 48] = wide_4;
                    *(uint128 *)&text_10[value_25] = wide_1;
                    *(uint128 *)&text_10[value_25 + 16] = wide_2;
                }
            LABEL_26:
                ++value_4;
                text_4 = (char *)readdir(pointer_5);
            } while (text_4);
        }
        closedir(pointer_5);
        malloc_thunk_2 = ptr_;
        value_1 = 0;
        if (!s2) {
            value_1 = value_30;
            qsort(base, value_30, 0x58u, compare_xml_list_entries_ad0d0);
        }
    } else {
        value_1 = -*__error();
    }
LABEL_79:
    if (malloc_thunk_2 != &maps_data_4650fc0)
        free_thunk(malloc_thunk_2);
    return value_1;
}

// Checks and clamps a spooner record and its attachments sent by the menu.
int64 validate_spooner_record_a7fc0(int arg_1) {
    int64 result, value_2, value_3, value_5, value_17, value_18, value_19, value_22, value_24, value_26, value_27, value_31, value_32,
        value_33;
    int64 value_34;
    uint32 value_1, value_11, value_12, value_15, value_16, value_21;
    int128 wide_1, wide_2;
    int value_4, value_6, value_7, value_29, value_30, spooner_attachment_index_v1003_2, value_35;
    char value_8, value_10, value_23, value_25, value_28;
    uint8 value_9, value_13;
    uint16 value_14;
    bool value_20;
    Vec256 vector_1, vector_2;
    char *text_1;
    int *pointer_1;
    int *pointer_2;

    result = 4294967274LL;
    value_31 = 0;
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    if ((uint32)(spooner_record_buffer_v1003[0] - 73) >= 0xFFFFFFB8 && (arg_1 != 5 || maps_byte_464d3de == 2)) {
        text_1 = (char *)&maps_data_464d3e8;
        value_1 = 0;
        value_34 = (uint32)spooner_record_buffer_v1003[0];
        value_35 = arg_1;
        while (1) {
            value_33 = value_1;
            value_2 = 24LL * value_1;
            wide_1 = *(uint128 *)&spooner_record_buffer_v1003[value_2 + 26];
            pointer_1 = &spooner_record_buffer_v1003[value_2 + 8];
            pointer_2 = &spooner_record_buffer_v1003[value_2 + 26];
            value_3 = 0;
            value_32 = *(uint64 *)&spooner_record_buffer_v1003[value_2 + 30];
            wide_2 = wide_1;
            HIGH8(value_32) = 0;
            while (1) {
                value_4 = *((char *)&wide_2 + value_3);
                if (!*((uint8 *)&wide_2 + value_3))
                    break;
                if (!isalnum(*((uint8 *)&wide_2 + value_3)) && !memchr("_.-", value_4, 4u))
                    LOW8(value_4) = 95;
                text_1[value_3++] = value_4;
                if (value_3 == 23) {
                    LOW32(value_3) = 23;
                    break;
                }
            }
            memset((char *)pointer_2 + (uint32)value_3, 0, 24 - (int)value_3);
            *((uint16 *)pointer_1 + 35) = 0;
            value_5 = value_34;
            value_6 = value_35;
            value_7 = value_33;
            value_8 = *((uint8 *)pointer_1 + 62);
            if ((uint8)(value_8 - 4) < 0xFDu)
                return 4294967274LL;
            if (!*(uint64 *)pointer_1)
                return 4294967274LL;
            value_9 = *((uint8 *)pointer_1 + 68);
            if (value_9 > 2u || value_8 != 1 && (value_9 || spooner_record_buffer_v1003[value_33 + 3784]))
                return 4294967274LL;
            value_10 = *((uint8 *)pointer_1 + 63);
            if (value_10 < 0)
                return 4294967274LL;
            if ((value_10 & 0x60) == 0x60)
                return 4294967274LL;
            if ((value_10 & 0x20) != 0) {
                if (value_8 != 2)
                    return 4294967274LL;
                if (!((uint32)value_33 | value_35 ^ 5))
                    return 4294967274LL;
                value_11 = *((char *)pointer_1 + 66);
                if ((uint32)value_34 <= value_11 || (uint32)value_33 == value_11)
                    return 4294967274LL;
            }
            if ((uint8)value_10 >= 0x40u) {
                value_12 = *((char *)pointer_1 + 66);
                if ((uint32)value_34 <= value_12 || (uint32)value_33 == value_12)
                    return 4294967274LL;
            }
            if (value_8 == 1) {
                value_13 = *((uint8 *)pointer_1 + 67);
                value_14 = *((uint16 *)pointer_1 + 30);
                value_15 = 2 * (value_13 & 1);
                value_16 = value_14 - value_15;
                if (value_14 < value_15)
                    value_16 = 0;
                value_17 = *((uint16 *)pointer_1 + 29);
                if (value_14 + (uint32) * ((uint16 *)pointer_1 + 29) > 0x800 || value_15 > value_14 ||
                    value_15 < value_14 && (value_16 < 3 || (value_16 & 0xE01) != 1) ||
                    (value_13 & 1) != 0 && !spooner_record_buffer_v1003[value_17 + 1736] || value_13 > 0xBu ||
                    !(value_13 & 1 | (value_13 == 0))) {
                    value_14 = 0;
                    *((uint16 *)pointer_1 + 30) = 0;
                    *((uint8 *)pointer_1 + 67) = 0;
                }
                if ((value_15 | 1) < value_14) {
                    value_18 = (uint32)(4 * value_17);
                    value_19 = value_15 + 1737LL;
                    while (*(int *)((char *)&spooner_record_buffer_v1003[value_19] + value_18)) {
                        value_20 = value_19 - 1734 < (uint64)value_14;
                        value_19 += 2;
                        if (!value_20)
                            goto LABEL_55;
                    }
                    return 4294967274LL;
                }
            } else {
                *((uint8 *)pointer_1 + 67) = 0;
                value_21 = *((uint16 *)pointer_1 + 30);
                if (value_21 <= 0xFA && value_8 == 2 && value_21 + *((uint16 *)pointer_1 + 29) < 0x801 ||
                    (LOW16(value_21) = 0, *((uint16 *)pointer_1 + 30) = 0, value_8 == 2)) {
                    if ((uint16)value_21) {
                        value_22 = 0;
                        while (spooner_record_buffer_v1003[*((uint16 *)pointer_1 + 29) + 1736 + value_22]) {
                            if ((uint16)value_21 == (uint32)++value_22)
                                goto LABEL_55;
                        }
                        return 4294967274LL;
                    }
                }
            }
        LABEL_55:
            if (!(value_7 | value_6 ^ 5))
                break;
            value_23 = *((uint8 *)pointer_1 + 66);
            if (value_7 == value_23 || value_23 < -3 || (int)value_5 <= value_23)
                break;
            if (*((uint8 *)pointer_1 + 64) >= 6u)
                goto LABEL_60;
        LABEL_61:
            if ((uint16)(*((uint16 *)pointer_1 + 28) - 1001) <= 0xFC20u)
                *((uint16 *)pointer_1 + 28) = 100;
            value_1 = value_7 + 1;
            text_1 += 96;
            if (value_1 == (uint32)value_5) {
                value_24 = 0;
                while (1) {
                    value_25 = HIGH8(spooner_record_buffer_v1003[24 * value_24 + 23]);
                    if ((value_25 & 0x20) != 0) {
                        value_27 = SBYTE2(spooner_record_buffer_v1003[24 * value_24 + 24]);
                        if (value_27 < 0)
                            return 4294967274LL;
                        if ((value_25 & 0x10) != 0)
                            return 4294967274LL;
                        if (BYTE2(spooner_record_buffer_v1003[24 * value_27 + 23]) != 2)
                            return 4294967274LL;
                        value_28 = *((uint8 *)vector_1.m256_f32 + value_27);
                        *((uint8 *)vector_1.m256_f32 + value_27) = value_28 + 1;
                        if (value_28)
                            return 4294967274LL;
                    } else if ((value_25 & 0x40) != 0) {
                        value_26 = SBYTE2(spooner_record_buffer_v1003[24 * value_24 + 24]);
                        if (value_26 < 0 || BYTE2(spooner_record_buffer_v1003[24 * value_26 + 23]) != 2)
                            return 4294967274LL;
                    }
                    if ((int)value_24 >= 0)
                        break;
                LABEL_66:
                    if (++value_24 == value_5) {
                        spooner_attachment_index_v1003_2 = 100;
                        if ((uint32)spooner_attachment_index_v1003 < 0x64)
                            spooner_attachment_index_v1003_2 = spooner_attachment_index_v1003;
                        result = 0;
                        spooner_attachment_index_v1003 = spooner_attachment_index_v1003_2;
                        return result;
                    }
                }
                value_29 = 0;
                value_30 = value_24;
                while (value_30 < (int)value_5 && value_29 <= (int)value_5) {
                    ++value_29;
                    value_30 = SBYTE2(spooner_record_buffer_v1003[24 * value_30 + 24]);
                    if (value_30 < 0)
                        goto LABEL_66;
                }
                return 4294967274LL;
            }
        }
        *((uint8 *)pointer_1 + 66) = -1;
        if (*((uint8 *)pointer_1 + 64) < 6u)
            goto LABEL_61;
    LABEL_60:
        *((uint8 *)pointer_1 + 64) = 0;
        goto LABEL_61;
    }
    return result;
}

// Writes the menu's record as a new XML file under a free name.
int64 save_spooner_file_a8480(void) {
    int64 current_spooner_file_kind_v1003, result, value_1, value_3, value_5, list_xml_records_3, value_15, current_spooner_owner_id_v1003,
        current_spooner_file_kind_v1003_2;
    uint32 value_2, value_4, value_6;
    int value_7, value_8, value_9, value_10, value_11, value_12, value_13, list_xml_records_2, value_14, strcmp_2, value_16, value_17,
        value_18, value_19;
    int list_xml_records_4;
    double amount_1, amount_2, amount_3;
    Vec256 vector_1, vector_2;
    int128 wide_1, wide_2, wide_3;
    uint8 *current_spooner_entry_ids_v1003;
    int *current_spooner_record_buffer_v1003;
    int *pointer_1;
    uint8 *pointer_2;
    int *pointer_3;
    int *pointer_4;
    uint8 *pointer_5;
    uint32 *pointer_6;
    char *current_spooner_name_list_v1003;
    char *text;
    char *text_1;
    char buf[168];
    char buffer_1[48];
    char *text_2;
    uint32 *pointer_7;

    current_spooner_file_kind_v1003 = (uint8)spooner_file_kind_v1003;
    result = 4294967274LL;
    if ((uint8)(spooner_file_kind_v1003 - 6) < 0xFBu || (uint16)spooner_entry_count_v1003 > 0xFFu ||
        data_a39360[10 * (uint8)spooner_file_kind_v1003 + 8] < (int)(uint16)spooner_entry_count_v1003 ||
        spooner_owner_id_v1003 == 0 && ((uint8)spooner_file_kind_v1003 < 3u || spooner_file_kind_v1003 == 5)) {
        return result;
    }
    if ((uint8)spooner_file_kind_v1003 < 4u && spooner_entry_count_v1003 != 0) {
        value_1 = 0;
        while (*((uint32 *)&spooner_entry_ids_v1003 + 2 * value_1) ||
               spooner_file_kind_v1003 == 3 && *((uint32 *)&spooner_entry_ids_v1003 + 2 * value_1 + 1)) {
            if (++value_1 >= (uint64)(uint16)spooner_entry_count_v1003)
                goto LABEL_7;
        }
        return result;
    }
LABEL_7:
    if ((uint8)spooner_file_kind_v1003 >= 4u) {
        if (spooner_record_buffer_v1003[0] != (uint16)spooner_entry_count_v1003 ||
            spooner_file_kind_v1003 == 5 && spooner_owner_id_v1003 != maps_long_464d3a0)
            return result;
        spooner_header_block_v1003 = 0;
        goto LABEL_21;
    }
    if (spooner_file_kind_v1003 == 1) {
        spooner_save_flag_v1003 = 0;
    } else {
        spooner_header_block_v1003 = 0;
        if (spooner_file_kind_v1003 != 2) {
        LABEL_21:
            spooner_save_flag_v1003 = 0;
            if ((uint8)(spooner_file_kind_v1003 - 3) <= 1u)
                spooner_owner_id_v1003 = 0;
        }
    }
    vector_2 = *(Vec256 *)block_463cf10;
    HIGH8(vector_2.m256_f32[7]) = 0;
    sanitize_display_name_a64e0(block_463cf10, (char *)&vector_2);
    vector_2 = *(Vec256 *)block_463cf30;
    HIGH8(vector_2.m256_f32[7]) = 0;
    sanitize_display_name_a64e0(block_463cf30, (char *)&vector_2);
    if (!block_463cf30[0])
        strcpy(block_463cf30, "unknown");
    if ((uint8)current_spooner_file_kind_v1003 < 4u) {
        if (spooner_entry_count_v1003) {
            current_spooner_entry_ids_v1003 = (uint8 *)&spooner_entry_ids_v1003;
            value_8 = -2128831035;
            do {
                value_9 = *current_spooner_entry_ids_v1003++;
                value_8 = 16777619 * (value_8 ^ value_9);
            } while (current_spooner_entry_ids_v1003 < (uint8 *)&spooner_entry_ids_v1003 + 8 * (uint16)spooner_entry_count_v1003);
        } else {
            value_8 = -2128831035;
        }
    } else {
        value_2 = 72;
        if (spooner_record_buffer_v1003[0] < 0x48u)
            value_2 = spooner_record_buffer_v1003[0];
        value_3 = value_2;
        if (spooner_record_buffer_v1003[0]) {
            value_4 = 0;
            value_5 = 0;
            do {
                value_6 = HIGH16(spooner_record_buffer_v1003[value_5 + 22]) + LOW16(spooner_record_buffer_v1003[value_5 + 23]);
                value_7 = value_4;
                if (value_6 < 0x801)
                    value_7 = HIGH16(spooner_record_buffer_v1003[value_5 + 22]) + LOW16(spooner_record_buffer_v1003[value_5 + 23]);
                if (value_6 <= value_4)
                    value_7 = value_4;
                value_5 += 24;
                value_4 = value_7;
            } while (24LL * value_2 != value_5);
        } else {
            value_7 = 0;
        }
        current_spooner_record_buffer_v1003 = spooner_record_buffer_v1003;
        pointer_1 = &spooner_record_buffer_v1003[24 * value_2 + 8];
        value_8 = -2128831035;
        do {
            value_10 = *(uint8 *)current_spooner_record_buffer_v1003;
            current_spooner_record_buffer_v1003 = (int *)((char *)current_spooner_record_buffer_v1003 + 1);
            value_8 = 16777619 * (value_8 ^ value_10);
        } while (current_spooner_record_buffer_v1003 < pointer_1);
        if (value_7) {
            pointer_2 = (uint8 *)&maps_data_464eea0;
            pointer_3 = &spooner_record_buffer_v1003[value_7 + 1736];
            do {
                value_11 = *pointer_2++;
                value_8 = 16777619 * (value_8 ^ value_11);
            } while (pointer_2 < (uint8 *)pointer_3);
        }
        if (spooner_record_buffer_v1003[0]) {
            pointer_4 = &spooner_record_buffer_v1003[value_3 + 3784];
            pointer_5 = (uint8 *)&maps_data_4650ea0;
            do {
                value_12 = *pointer_5++;
                value_8 = 16777619 * (value_8 ^ value_12);
            } while (pointer_5 < (uint8 *)pointer_4);
        }
    }
    maps_int_463cf5c = value_8;
    spooner_attachment_value_v1003 = 0;
    pointer_6 = &data_a39360[10 * current_spooner_file_kind_v1003];
    current_spooner_file_kind_v1003_2 = current_spooner_file_kind_v1003;
    amount_1 = *(double *)&block_463cf30[24];
    amount_2 = *(double *)block_463cf10;
    amount_3 = *(double *)block_463cf30;
    current_spooner_owner_id_v1003 = spooner_owner_id_v1003;
    wide_3 = *(uint128 *)&spooner_header_block_v1003;
    wide_1 = *(uint128 *)block_463cf30;
    wide_2 = *(uint128 *)&block_463cf30[16];
    vector_1 = *(Vec256 *)block_463cf10;
    if (block_463cf10[0]) {
        if ((uint32)list_xml_records_a78c0((uint8)spooner_file_kind_v1003, 0, 0, (uint32)&value_17, (uint32)&value_18, 0, (char *)&vector_1,
                                           &maps_data_46c1da0) == 1 &&
            (uint32)wide_3 == spooner_header_block_v1003 && BYTE10(wide_3) == spooner_save_flag_v1003) {
            result = 1;
            if ((uint8)current_spooner_file_kind_v1003 > 3u)
                return result;
            value_13 = memcmp(&maps_data_46c1da0, &spooner_entry_ids_v1003, 8 * (uint32)(uint16)spooner_entry_count_v1003);
            result = 1;
            if (!value_13)
                return result;
        }
        if (block_463cf10[0])
            goto LABEL_59;
    }
    current_spooner_name_list_v1003 = spooner_name_list_v1003;
    amount_1 = 0.0;
    list_xml_records_2 = list_xml_records_a78c0((uint8)spooner_file_kind_v1003, (uint32)spooner_name_list_v1003, 200, (uint32)&value_17,
                                                (uint32)&value_18, 0, 0, 0);
    if (block_463cf10[0]) {
    LABEL_59:
        text = (char *)*((uint64 *)pointer_6 + 3);
    } else {
        text = (char *)*((uint64 *)pointer_6 + 3);
        pointer_7 = pointer_6;
        list_xml_records_3 = list_xml_records_2;
        value_14 = 1;
        list_xml_records_4 = list_xml_records_2;
        text_2 = text;
        do {
            value_19 = value_14;
            snprintf((char *)&vector_2, 0x20u, "%s %d", text, value_14);
            if (list_xml_records_4 <= 0)
                goto LABEL_61;
            value_15 = 1;
            do {
                strcmp_2 = strcmp(current_spooner_name_list_v1003, (char *)&vector_2);
                if (value_15 >= list_xml_records_3)
                    break;
                current_spooner_name_list_v1003 += 88;
                ++value_15;
            } while (strcmp_2);
            text = text_2;
            current_spooner_name_list_v1003 = spooner_name_list_v1003;
            if (strcmp_2)
            LABEL_61:
                strcpy(block_463cf10, (char *)&vector_2);
            value_14 = value_19 + 1;
        } while (!block_463cf10[0]);
        pointer_6 = pointer_7;
    }
    ((uint8 * (*)()) make_safe_file_name_a7700)(&buf[120], block_463cf10, text, amount_1, amount_2, amount_3);
    ((uint8 * (*)()) make_safe_file_name_a7700)(buffer_1, block_463cf30, "unknown", amount_1, amount_2, amount_3);
    text_1 = *(char **)pointer_6;
    snprintf(&spooner_file_path_v1003, 0x100u, "%s/%s/%s_by_%s.xml", "/data/leonida/xml", text_1, &buf[120], buffer_1);
    if (!stat(&spooner_file_path_v1003, buf) || *__error() != 2) {
        value_16 = 2;
        while (1) {
            snprintf(&spooner_file_path_v1003, 0x100u, "%s/%s/%s_by_%s (%d).xml", "/data/leonida/xml", text_1, &buf[120], buffer_1,
                     value_16);
            if (stat(&spooner_file_path_v1003, buf)) {
                if (*__error() == 2)
                    break;
            }
            if (++value_16 == 100)
                return 4294967279LL;
        }
    }
    if ((uint8)current_spooner_file_kind_v1003_2 < 4u)
        build_simple_record_xml();
    else
        build_spooner_xml_ad700();
    return ((int64 (*)())write_file_atomically_93410)(&spooner_file_path_v1003, xml_output_buffer_v1003);
}

// Finds the chosen XML record and removes its file. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 delete_spooner_file_a8aa0() {
    uint32 value_1;
    int list_xml_records_2;
    int buffer_1[4];

    value_1 = 0;
    list_xml_records_2 =
        list_xml_records_a78c0((uint8)spooner_file_kind_v1003, 0, 0, (uint32)buffer_1, (uint32)&buffer_1[1], 0, block_463cf10, 0);
    if (list_xml_records_2 <= 0) {
        if (!list_xml_records_2)
            return (uint32)-3;
        return (uint32)list_xml_records_2;
    } else if (remove(&spooner_file_path_v1003)) {
        return (uint32) - *__error();
    }
    return value_1;
}

// Gives a saved XML record a new name and file name.
int64 rename_spooner_file_a8b10(int64 arg_1) {
    double amount_1, amount_2, amount_3;
    int current_spooner_file_kind_v1003, value_1, hash_path, xml_name_attribute_aeb40, value_11, value_12, value_13, value_16,
        is_xml_name_taken_ae6c0_3, is_xml_name_taken_ae6c0_4, hash_spooner_record_2, hash_path_2, value_17, value_18;
    uint32 hash_xml_file_2, is_xml_name_taken_ae6c0_2;
    int64 value_2, buf_72, buf_192, current_spooner_owner_id_v1003, current_spooner_owner_id_v1003_2, value_19, value_20, value_21;
    uint64 value_3, value_5, value_6, value_9, value_10, value_14, value_15, n, value_22;
    bool value_4, is_same_record_header_ad060_2, value_7;
    char value_8;
    int16 buf_128;
    int128 buf_288, wide_1, wide_2, wide_3, wide_4;
    Vec256 vector_1;
    char *text_1;
    char *current_spooner_file_path_v1003;
    char *text_2;
    char *xml_escape_text_2;
    char *text_3;
    void *pointer_1;
    void *pointer_2;
    char buffer_1[208];
    char dest[208];
    char s[320];
    uint32 buf[18];
    uint32 buf_120[2];
    uint128 buf_240[3];
    uint8 buffer_2[76];
    char buffer_3[32];
    int64 buffer_4[6];

    amount_1 = *(double *)&((char *)&block_463cf30)[24];
    amount_2 = *(double *)block_463cf10;
    amount_3 = *(double *)block_463cf30;
    current_spooner_file_kind_v1003 = (uint8)spooner_file_kind_v1003;
    hash_xml_file_2 = -22;
    current_spooner_owner_id_v1003 = spooner_owner_id_v1003;
    wide_1 = *(uint128 *)&spooner_header_block_v1003;
    current_spooner_owner_id_v1003_2 = spooner_owner_id_v1003;
    wide_4 = *(uint128 *)&spooner_header_block_v1003;
    buf_240[2] = *(uint128 *)block_463cf30;
    buf_288 = *(uint128 *)&((char *)&block_463cf30)[16];
    buf_240[0] = *(uint128 *)block_463cf10;
    buf_240[1] = *(uint128 *)&((char *)&block_463cf10)[16];
    wide_2 = *(uint128 *)block_463cf30;
    wide_3 = *(uint128 *)&((char *)&block_463cf30)[16];
    vector_1 = *(Vec256 *)block_463cf10;
    if ((uint8)(spooner_file_kind_v1003 - 6) >= 0xFEu) {
        if (spooner_attachment_value_v1003) {
            ((uint64 (*)())sanitize_display_name_a64e0)(buffer_3, arg_1, *(double *)&((char *)&block_463cf30)[24], *(double *)block_463cf30,
                                                        *(double *)block_463cf10);
            if (buffer_3[0]) {
                hash_xml_file_2 = -3;
                if ((uint32)list_xml_records_a78c0(current_spooner_file_kind_v1003, 0, 0, (uint32)&value_17, (uint32)&value_18, 0,
                                                   (char *)&vector_1, 0) == 1) {
                    value_1 = HIGH32(wide_4);
                    if (HIGH32(wide_4) == HIGH32(wide_1)) {
                        is_xml_name_taken_ae6c0_2 = is_xml_name_taken_ae6c0((void *)(uint8)spooner_file_kind_v1003, buffer_3);
                        if ((is_xml_name_taken_ae6c0_2 & 0x80000000) != 0)
                            return is_xml_name_taken_ae6c0_2;
                        hash_xml_file_2 = -17;
                        if (!is_xml_name_taken_ae6c0_2) {
                            is_xml_name_taken_ae6c0_2 = ((int64 (*)())hash_xml_file_ae960)((struct stat *)buf_120);
                            if (is_xml_name_taken_ae6c0_2)
                                return is_xml_name_taken_ae6c0_2;
                            is_xml_name_taken_ae6c0_2 =
                                read_text_file_limited_a9090(&spooner_file_path_v1003, xml_read_buffer_v1003, &value_22, 393216);
                            if (is_xml_name_taken_ae6c0_2)
                                return is_xml_name_taken_ae6c0_2;
                            value_2 = value_22;
                            hash_xml_file_2 = -22;
                            if (!parse_spooner_xml_a9150(xml_read_buffer_v1003, value_22, (uint8)spooner_file_kind_v1003, buffer_2,
                                                         &maps_data_4789db0)) {
                                if (!buffer_2[0]) {
                                    text_1 = strrchr(&spooner_file_path_v1003, 47);
                                    current_spooner_file_path_v1003 = text_1 + 1;
                                    if (!text_1)
                                        current_spooner_file_path_v1003 = &spooner_file_path_v1003;
                                    value_3 = strlen(current_spooner_file_path_v1003);
                                    value_4 = value_3 < 4;
                                    value_5 = value_3 - 4;
                                    value_6 = 0;
                                    if (!value_4)
                                        value_6 = value_5;
                                    snprintf(s, 0x20u, "%.*s", value_6, current_spooner_file_path_v1003);
                                    ((uint64 (*)())sanitize_display_name_a64e0)(buffer_2, s, amount_1, amount_3, amount_2);
                                }
                                hash_spooner_record_2 = hash_spooner_record_acf60(&spooner_parse_counts_v1003);
                                hash_path = hash_path_and_bytes_acf00(xml_read_buffer_v1003, value_2);
                                hash_path_2 = hash_path;
                                is_same_record_header_ad060_2 = is_same_record_header_ad060(buffer_2, buf_240);
                                value_7 = hash_path == value_1;
                                hash_xml_file_2 = -70;
                                if (is_same_record_header_ad060_2 && value_7) {
                                    xml_name_attribute_aeb40 =
                                        find_xml_name_attribute_aeb40(value_2, (uint8)spooner_file_kind_v1003, buffer_4, &value_21);
                                    hash_xml_file_2 = -22;
                                    if (xml_name_attribute_aeb40) {
                                        if (xml_name_attribute_aeb40 == 1) {
                                            text_2 = dest;
                                            value_8 = 34;
                                            if (xml_read_buffer_v1003[buffer_4[0]] == 39) {
                                                text_2 = dest;
                                                value_8 = 5 * (strchr(buffer_3, 39) == 0) + 34;
                                            }
                                        } else {
                                            text_2 = (char *)stpcpy(dest, " name=");
                                            value_8 = 34;
                                        }
                                        *text_2 = value_8;
                                        xml_escape_text_2 = (char *)((char *(*)())xml_escape_text_a77e0)(text_2 + 1);
                                        *xml_escape_text_2 = value_8;
                                        hash_xml_file_2 = -27;
                                        value_9 = value_22 + buffer_4[0] - value_21 + xml_escape_text_2 - dest + 1;
                                        if (value_9 <= 0x60000) {
                                            text_3 = &xml_read_buffer_v1003[buffer_4[0]];
                                            value_10 = xml_escape_text_2 - dest + 1;
                                            memmove(&xml_read_buffer_v1003[buffer_4[0] + value_10], &xml_read_buffer_v1003[value_21],
                                                    value_22 - value_21 + 1);
                                            memcpy(text_3, dest, value_10);
                                            hash_xml_file_2 = -63;
                                            if ((uint32)snprintf(buffer_1, 0xC8u, "%s/%s", "/data/leonida/xml",
                                                                 *((char **)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003)) <= 0xC7) {
                                                value_11 = 0;
                                                n = value_9;
                                                while (1) {
                                                    if ((uint32)snprintf(s, 0x140u, "%s/.rename-%08x-%02d.tmp", buffer_1, value_1,
                                                                         value_11) > 0x13F)
                                                        return hash_xml_file_2;
                                                    value_12 = open(s, 2561, buf_128 & 0x1FF);
                                                    if (value_12 >= 0)
                                                        break;
                                                    if (*__error() == 17) {
                                                        value_7 = value_11++ == 99;
                                                        if (!value_7)
                                                            continue;
                                                    }
                                                    return (uint32) - *__error();
                                                }
                                                value_13 = value_12;
                                                pointer_1 = fdopen(value_12, "wb");
                                                if (pointer_1) {
                                                    pointer_2 = pointer_1;
                                                    if (fchmod(value_13, buf_128 & 0x1FF)) {
                                                        fclose(pointer_2);
                                                    LABEL_36:
                                                        unlink(s);
                                                        return (uint32)-5;
                                                    }
                                                    value_14 = n;
                                                    value_15 = fwrite(xml_read_buffer_v1003, 1u, n, pointer_2);
                                                    value_16 = fclose(pointer_2);
                                                    if (value_15 != value_14 || value_16)
                                                        goto LABEL_36;
                                                    hash_xml_file_2 = ((int64 (*)())hash_xml_file_ae960)((struct stat *)buf);
                                                    if (!hash_xml_file_2) {
                                                        hash_xml_file_2 = -70;
                                                        if (buf_120[0] == buf[0] && buf_120[1] == buf[1] && buf_192 == buf_72 &&
                                                            value_19 == value_20) {
                                                            is_xml_name_taken_ae6c0_3 =
                                                                is_xml_name_taken_ae6c0((void *)(uint8)spooner_file_kind_v1003, buffer_3);
                                                            if (is_xml_name_taken_ae6c0_3) {
                                                                is_xml_name_taken_ae6c0_4 = is_xml_name_taken_ae6c0_3;
                                                                unlink(s);
                                                                hash_xml_file_2 = -17;
                                                                if (is_xml_name_taken_ae6c0_4 < 0)
                                                                    return (uint32)is_xml_name_taken_ae6c0_4;
                                                                return hash_xml_file_2;
                                                            }
                                                            if (!rename(s, &spooner_file_path_v1003))
                                                                return 0;
                                                            hash_xml_file_2 = -*__error();
                                                        }
                                                    }
                                                } else {
                                                    hash_xml_file_2 = -*__error();
                                                    close(value_13);
                                                }
                                                unlink(s);
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return hash_xml_file_2;
}

// Parses a spooner map or vehicle XML file and returns an error text on failure.
const char *parse_spooner_xml_a9150(const char *text_1, uint64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1, value_77, value_82, value_117, value_128, value_186, value_211, value_220;
    uint64 value_2, value_3, value_6, value_9, value_10, value_11, value_12, value_13, value_15, value_17, value_19, value_26, value_44,
        value_48;
    uint64 value_51, value_54, value_101, value_104, value_105, value_107, value_108, value_111, value_112, value_114, value_118, value_119,
        value_132, value_137;
    uint64 value_141, value_145, value_170, value_187, value_199, value_201, value_203, value_204, value_205, value_213, value_214,
        value_216, value_217, value_218;
    uint64 value_221;
    int value_4, value_8, value_20, value_23, value_25, value_30, attribute_ad110, value_41, value_43, value_47, value_50, value_53,
        value_64, value_70;
    int xml_parse_flag_2, xml_parse_flag_3, xml_parse_flag_4, value_78, value_79, xml_parse_unsigned_3, xml_parse_unsigned_4, value_80,
        value_81, value_83, xml_parse_flag_5, value_87, value_89, value_90;
    int xml_parse_unsigned_7, value_98, model_hash, model_hash_2, value_99, value_103, value_110, xml_next_attribute_2, value_116,
        xml_next_attribute_3, value_120, value_122, value_123, value_125;
    int xml_next_attribute_4, value_133, value_134, value_136, value_138, value_140, value_142, value_144, value_148, value_149, value_153,
        value_156, value_159, value_161;
    int m, value_167, value_171, value_172, value_173, value_174, value_177, value_179, value_180, value_182, value_184, value_200,
        value_206, value_207;
    int64 value_5, value_7, value_16, value_29, value_31, value_32, value_33, value_34, value_36, value_37, value_38, value_39, value_40,
        value_56;
    int64 value_58, value_61, value_62, value_65, value_66, value_67, value_68, value_71, value_72, value_73, value_74, value_76, value_84,
        value_85;
    int64 value_86, value_88, value_91, value_95, value_96, value_100, value_102, value_109, value_113, value_127, value_129, value_130,
        value_131, value_147;
    int64 value_158, value_160, value_162, value_163, value_164, ii, value_168, value_175, value_176, value_178, value_181, value_185,
        value_188, value_189;
    int64 value_190, value_192, value_193, value_194, value_195, value_196, value_198, value_202, value_208, value_209, value_210,
        value_212, value_215, value_219;
    int64 n;
    BOOL value_14;
    char value_18, value_22, value_27, value_28, value_42, value_46, value_49, value_52, value_75, value_92, value_93, value_94, value_97,
        value_106;
    char value_121, value_124, value_135, value_139, value_143, value_151, value_152, value_155, value_157, value_165, value_166, value_169,
        value_191, value_197;
    int value_21;
    int16 value_24;
    int128 wide_1, wide_2, wide_3, wide_9, wide_11, wide_12, wide_13, wide_14, wide_15, wide_16, wide_17;
    bool value_35, value_45, value_55, value_57, value_60, value_146, value_150, value_154;
    uint128 wide_4, wide_5, wide_6, wide_7, wide_8, wide_10;
    uint8 xml_parse_unsigned_2, value_69, xml_parse_unsigned_5, xml_parse_unsigned_6, value_115, value_126;
    uint16 value_59, value_63, value_183;
    float amount_1, amount_2;
    Vec256 vector_1, vector_2;
    char *text;
    char *text_2;
    char *j;
    char *i;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    uint128 *pointer_1;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *k;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;
    char *text_17;
    int *pointer_5;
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
    char *text_29;
    char *text_30;
    char *text_31;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    char *text_38;
    char *text_39;
    char *text_40;
    char *text_41;
    char *text_42;
    char *text_43;
    char *text_44;
    char *text_45;
    char *text_46;
    char *text_47;
    char *text_48;
    char *text_49;
    void *pointer_6;
    void *pointer_7;
    char *text_50;
    char *text_51;
    char *kk;
    char *text_52;
    char *jj;
    int *pointer_8;
    uint128 *pointer_9;
    char *text_53;
    char *i1;
    char *text_54;
    char *mm;
    int *pointer_10;
    char *text_55;
    char *nn;
    int *pointer_11;
    int *pointer_12;
    char *result;
    char *text_56;
    char *text_57;
    char *text_58;
    char *current_spooner_current_record_v1003;
    char *current_spooner_current_model_v1003;
    char *text_59;
    char *text_60;
    char *text_61;
    char *text_62;
    char *text_63;
    char *text_64;
    char *text_65;
    char *text_66;
    char *text_67;
    char *text_68;
    char *text_69;
    char *text_70;
    char *text_71;
    uint32 *current_spooner_current_record_v1003_2;
    char *text_72;
    char *text_73;
    char *text_74;
    char *text_75;
    char *text_76;
    char *text_77;
    char *text_78;
    char *text_79;
    uint8 *pointer_13;
    char *text_80;
    char *text_81;
    char *text_82;
    char *text_83;
    char *text_84;
    char *endptr[38];
    char *buffer_1[33];
    char **pointer_14;
    char *text_85;
    char *text_86;
    char *s;
    char *text_87;
    void *s1;
    char *text_88;

    value_1 = arg_2;
    value_2 = arg_1;
    text_88 = text_1;
    if (arg_2 >= 4) {
        memset(spooner_parse_counts_v1003, 0, 0x3C40u);
        AT(uint128, arg_3, 56) = 0u;
        AT(uint128, arg_3, 72) = 0u;
        *(uint128 *)arg_3 = 0u;
        AT(uint128, arg_3, 16) = 0u;
        AT(uint128, arg_3, 32) = 0u;
        AT(uint128, arg_3, 48) = 0u;
        AT(uint8, arg_3, 83) = value_1;
        ((char *)&spooner_first_skipped_name_v1003)[0] = 0;
        if (!arg_1)
            goto LABEL_638;
        text = text_88;
        value_220 = value_1;
        value_209 = arg_3;
        LOW32(value_219) = -1;
        value_205 = 0;
        value_218 = 0;
        LOW32(value_217) = -1;
        value_215 = 0;
        value_213 = 0;
        LOW8(s) = value_1 == 5;
        value_201 = arg_1 - 4;
        value_3 = arg_1 - 2;
        value_4 = 0;
        value_200 = -(value_1 != 5);
        value_5 = value_1;
        value_6 = 0;
        text_2 = text_88 + 2;
        value_7 = arg_3 + 32;
        value_8 = 0;
        value_202 = value_7;
        pointer_14 = (char **)&data_a39360[10 * value_5];
        text_86 = text_88 + 4;
        while (1) {
            LOW32(value_212) = value_8;
            value_9 = value_6;
            while (1) {
                while (text[value_9] != 60) {
                    if (++value_9 >= value_2)
                        goto LABEL_633;
                }
                if (value_2 - value_9 < 4)
                    break;
                if (*(uint32 *)&text[value_9] == 757932348) {
                    if (value_9 + 4 >= value_2)
                        return "a comment is not closed";
                    value_12 = -7LL - value_9;
                    value_13 = value_201 - value_9;
                    for (i = &text_86[value_9]; value_13 < 3 || *(uint16 *)i ^ 0x2D2D | *((uint8 *)i + 2) ^ 0x3E; ++i) {
                        --value_12;
                        if (!--value_13)
                            return "a comment is not closed";
                    }
                    value_9 = -(int64)value_12;
                    if (-(int64)value_12 >= value_2) {
                    LABEL_633:
                        value_8 = value_212;
                        goto LABEL_634;
                    }
                } else {
                LABEL_11:
                    if (*(uint16 *)&text[value_9] != 16188) {
                        if (*(uint16 *)&text[value_9] == 8508)
                            return "<! (CDATA / DOCTYPE) is not understood";
                        value_14 = *(uint16 *)&text[value_9] == 12092;
                        goto LABEL_28;
                    }
                    if (value_9 + 2 >= value_2)
                        return "<? is not closed";
                    value_10 = -4LL - value_9;
                    value_11 = value_3 - value_9;
                    for (j = &text_2[value_9]; value_11 < 2 || *(uint16 *)j != 15935; ++j) {
                        --value_10;
                        if (!--value_11)
                            return "<? is not closed";
                    }
                    value_9 = -(int64)value_10;
                    if (-(int64)value_10 >= value_2)
                        goto LABEL_633;
                }
            }
            if (value_2 - value_9 >= 2)
                goto LABEL_11;
            value_14 = 0;
        LABEL_28:
            value_15 = value_9 + value_14 + 1;
            if (value_15 >= value_2)
                return "a tag is not understood";
            value_221 = value_2;
            text_3 = (char *)&text[value_15];
            text_4 = 0;
            value_211 = value_14;
            text_87 = text_2;
            value_214 = value_3;
            n = value_9 + value_14 + 1;
            s1 = text_3;
            do {
                value_18 = text_4[(uint64)text_3];
                if (!isalnum((uint8)value_18) && !memchr("_-:.", value_18, 5u)) {
                    value_16 = n;
                    text_3 = (char *)s1;
                    value_19 = (uint64)&text_4[n];
                    goto LABEL_35;
                }
                value_16 = n;
                text_3 = (char *)s1;
                value_17 = (uint64) & (text_4++)[n + 1];
            } while (value_17 < value_221);
            value_19 = value_221;
        LABEL_35:
            value_20 = (uint8)s;
            value_21 = value_218;
            if (!text_4)
                return "a tag is not understood";
            if (!value_211) {
                text_5 = text_88;
                if ((int)value_218 > 14)
                    return "nested too deep";
                value_23 = value_218 + 1;
                *(&value_194 + (int)value_218) = value_16;
                value_208 = value_21;
                *(&value_192 + value_21) = (int64)text_4;
                value_211 = value_21 + 1;
                if (value_21) {
                    if ((value_220 ^ 4 | value_23 ^ 2) == 0 && text_4 == (uint8 *)&loc_7 + 2) {
                        value_24 = value_213;
                        value_25 = 0;
                        wide_1 = 0u;
                        wide_2 = 0u;
                        if (!(*(uint64 *)&text_5[value_16] ^ 0x6E656D6563616C50LL | (uint8)text_5[value_16 + 8] ^ 0x74LL)) {
                            LOW32(value_16) = 0;
                            goto LABEL_73;
                        }
                    LABEL_90:
                        value_35 = text_4 == (uint8 *)&loc_7 + 3;
                        LOW32(value_16) = 0;
                    LABEL_116:
                        value_207 = value_16;
                        if ((value_217 & 0x80000000) != 0LL)
                            goto LABEL_122;
                        if (value_21 != (uint32)value_215 + 1 || !value_35 ||
                            *(uint64 *)&text_5[n] ^ 0x656D686361747441LL | *(uint16 *)&text_5[n + 8] ^ 0x746ELL) {
                            if (value_21 == (uint32)value_215 + 1 && text_4 == (uint8 *)0x10LL + 1) {
                                wide_6 = maps_block_ab74b0 ^ *(uint128 *)&text_5[n] | (uint8)text_5[n + 16] ^ (uint128)maps_block_ab9360;
                                if (v_ptestz((Vec128)wide_6, (Vec128)wide_6)) {
                                    value_25 = 3;
                                    value_39 = 96LL * (uint32)value_217;
                                    value_40 = 48LL * (uint32)value_217;
                                    *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_39 + 58) = value_24;
                                    *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_39 + 60) = 0;
                                    ++*((uint8 *)&spooner_current_record_v1003 + value_40 + 27);
                                    *((uint8 *)&spooner_current_record_v1003 + value_40 + 29) = 1;
                                }
                                goto LABEL_122;
                            }
                            value_60 = text_4 == (uint8 *)0x1LL + 3;
                            if (value_21 != (uint32)value_215 + 2 || text_4 != (uint8 *)0x1LL + 3) {
                                value_146 = text_4 == (uint8 *)0x1LL + 5;
                                value_2 = value_221;
                                if (value_21 != (uint32)value_215 + 2 || !value_146)
                                    goto LABEL_260;
                                if ((*(uint32 *)&text_5[n] ^ 0x6674754F | *(uint16 *)&text_5[n + 4] ^ 0x7469) == 0 && value_21 > 0) {
                                    value_65 = (uint32)(value_21 - 1);
                                    if (*(&value_192 + value_65) == 13 &&
                                        !(*(uint64 *)&text_5[*(&value_194 + value_65)] ^ 0x65706F7250646550LL |
                                          *(uint64 *)&text_5[*(&value_194 + value_65) + 5] ^ 0x736569747265706FLL)) {
                                        value_25 = 5;
                                        value_66 = 96LL * (uint32)value_217;
                                        value_67 = 48LL * (uint32)value_217;
                                        ++*((uint8 *)&spooner_current_record_v1003 + value_67 + 28);
                                        *((uint8 *)&spooner_current_record_v1003 + value_67 + 29) = 2;
                                        *(uint32 *)((char *)&spooner_parsed_records_v1003 + value_66 + 58) = (uint16)value_213;
                                    }
                                }
                            } else {
                                value_60 = 1;
                                if (*(uint32 *)&text_5[n] == 1953653072 && value_21 > 0) {
                                    value_61 = (uint32)(value_21 - 1);
                                    value_2 = value_221;
                                    if (*(&value_192 + value_61) == 17) {
                                        wide_7 = maps_block_ab74b0 ^ *(uint128 *)&text_5[*(&value_194 + value_61)] |
                                                 (uint8)text_5[*(&value_194 + value_61) + 16] ^ (uint128)maps_block_ab9360;
                                        if (v_ptestz((Vec128)wide_7, (Vec128)wide_7)) {
                                            value_25 = 4;
                                            goto LABEL_123;
                                        }
                                    }
                                } else {
                                    value_2 = value_221;
                                }
                            LABEL_260:
                                if (value_21 == (uint32)value_215 + 3 && value_60 && *(uint32 *)&text_5[n] == 1835365449 && value_21 > 0) {
                                    value_71 = (uint32)(value_21 - 1);
                                    if (*(&value_192 + value_71) == 6 && !(*(uint32 *)&text_5[*(&value_194 + value_71)] ^ 0x6674754F |
                                                                           *(uint16 *)&text_5[*(&value_194 + value_71) + 4] ^ 0x7469)) {
                                        if (endptr[value_208 + 36] == (uint8 *)&loc_B + 2) {
                                            LOW32(text_5) = (uint32)text_88;
                                            if (!(*(uint64 *)&text_88[*(&value_194 + value_208 - 2)] ^ 0x65706F7250646550LL |
                                                  *(uint64 *)&text_88[*(&value_194 + value_208 - 2) + 5] ^ 0x736569747265706FLL))
                                                value_25 = 6;
                                        LABEL_122:
                                            value_2 = value_221;
                                            goto LABEL_123;
                                        }
                                        value_2 = value_221;
                                        LOW32(text_5) = (uint32)text_88;
                                    }
                                }
                            }
                        } else {
                            value_2 = value_221;
                            value_25 = 2;
                            value_68 = 48LL * (uint32)value_217;
                            *((uint8 *)&spooner_current_record_v1003 + value_68 + 21) = 0;
                            value_69 = *((uint8 *)&spooner_current_record_v1003 + value_68 + 22) + 1;
                            *((uint8 *)&spooner_current_record_v1003 + value_68 + 22) = value_69;
                            if (value_69 >= 2u) {
                                text_27 = (char *)&spooner_current_record_v1003 + value_68;
                                text_28 = (char *)*((uint64 *)text_27 + 5);
                                if (!text_28)
                                    text_28 = "multiple Attachment elements";
                                *((uint64 *)text_27 + 5) = text_28;
                            }
                        }
                    LABEL_123:
                        value_204 = value_19;
                        value_199 = value_216;
                        attribute_ad110 = xml_next_attribute_ad110((uint32)text_5, value_2, (uint32)&value_204, (uint32)&value_210,
                                                                   (uint32)&value_198, (uint32)buffer_1, (int64)&value_206);
                        if (attribute_ad110 > 0) {
                            value_203 = 0;
                            LOW32(value_208) = 0;
                            n = 0;
                            text_7 = (char *)&spooner_current_record_v1003 + 48 * (int)value_217;
                            text_85 = (char *)&spooner_parsed_records_v1003 + 96 * (int)value_217;
                            LOW8(s1) = ((value_25 - 4) & 0xFFFFFFFD) == 0;
                            while (1) {
                                value_41 = (int)text_88;
                                if (value_25 == 1 && value_198 == 4)
                                    break;
                                if (value_25 == 1 && value_198 == 6) {
                                    if (!(*(uint32 *)&text_88[value_210] ^ 0x68747561 | *(uint16 *)&text_88[value_210 + 4] ^ 0x726F)) {
                                        pointer_1 = (uint128 *)value_202;
                                    LABEL_154:
                                        sanitize_display_name_a64e0(pointer_1, (char *)buffer_1);
                                    LABEL_155:
                                        value_41 = (int)text_88;
                                    }
                                } else {
                                    if (value_25 != 2 || value_198 != 10) {
                                        if (value_198 == 4 && value_25 == 3 && *(uint32 *)&text_88[value_210] == 1852794222) {
                                            text_14 = &value_197;
                                            do
                                                value_49 = *++text_14;
                                            while (value_49 == 32);
                                            text_10 = "bad neon";
                                            if ((uint8)(value_49 - 48) <= 9u) {
                                                *__error() = 0;
                                                value_50 = 10;
                                                if (*text_14 == 48 && (text_14[1] & 0xDF) == 0x58)
                                                    value_50 = 16;
                                                value_51 = strtoull(text_14, endptr, value_50);
                                                text_15 = endptr[0];
                                                value_41 = (int)text_88;
                                                text_10 = "bad neon";
                                                while (*text_15 == 32)
                                                    ++text_15;
                                                if (!*text_15) {
                                                    pointer_5 = __error();
                                                    value_41 = (int)text_88;
                                                    text_10 = "bad neon";
                                                    if (!*pointer_5 && value_51 < 0x100) {
                                                        value_199 = value_51;
                                                        text_85[65] = value_51;
                                                        goto LABEL_128;
                                                    }
                                                }
                                            }
                                        LABEL_125:
                                            text_8 = (char *)*((uint64 *)text_7 + 5);
                                            if (!text_8)
                                                text_8 = text_10;
                                            *((uint64 *)text_7 + 5) = text_8;
                                            goto LABEL_128;
                                        }
                                    LABEL_132:
                                        if (((uint8)s1 & (value_198 == 4)) == 1 && *(uint32 *)&text_88[value_210] == 1752392040) {
                                            text_16 = &value_197;
                                            do
                                                value_52 = *++text_16;
                                            while (value_52 == 32);
                                            if ((uint8)(value_52 - 48) > 9u) {
                                                value_55 = 0;
                                            } else {
                                                *__error() = 0;
                                                value_53 = 10;
                                                if (*text_16 == 48 && (text_16[1] & 0xDF) == 0x58)
                                                    value_53 = 16;
                                                value_54 = strtoull(text_16, endptr, value_53);
                                                for (k = endptr[0]; *k == 32; ++k)
                                                    ;
                                                if (*k) {
                                                    value_55 = 0;
                                                } else {
                                                    pointer_2 = __error();
                                                    value_56 = n;
                                                    value_55 = *pointer_2 == 0 && HIGH32(value_54) == 0;
                                                    if (value_55)
                                                        value_56 = value_54;
                                                    n = value_56;
                                                }
                                                value_41 = (int)text_88;
                                            }
                                            LOW32(value_208) = value_55 && n != 0;
                                            goto LABEL_128;
                                        }
                                        if (value_198 == 4 && value_25 == 5) {
                                            if (*(uint32 *)&text_88[value_210] != 1702060386)
                                                goto LABEL_129;
                                            text_9 = &value_197;
                                            do
                                                value_42 = *++text_9;
                                            while (value_42 == 32);
                                            text_10 = "bad Outfit base";
                                            if ((uint8)(value_42 - 48) > 9u)
                                                goto LABEL_125;
                                            *__error() = 0;
                                            value_43 = 10;
                                            if (*text_9 == 48 && (text_9[1] & 0xDF) == 0x58)
                                                value_43 = 16;
                                            value_44 = strtoull(text_9, endptr, value_43);
                                            text_11 = endptr[0];
                                            value_41 = (int)text_88;
                                            text_10 = "bad Outfit base";
                                            while (*text_11 == 32)
                                                ++text_11;
                                            if (*text_11)
                                                goto LABEL_125;
                                            pointer_3 = __error();
                                            value_41 = (int)text_88;
                                            text_10 = "bad Outfit base";
                                            if (*pointer_3 || HIGH32(value_44))
                                                goto LABEL_125;
                                            n = value_44;
                                        } else {
                                            if (value_25 != 6 || value_198 != 7 ||
                                                *(uint32 *)&text_88[value_210] ^ 0x69726176 |
                                                    *(uint32 *)&text_88[value_210 + 3] ^ 0x746E6169)
                                                goto LABEL_129;
                                            text_12 = &value_197;
                                            do
                                                value_46 = *++text_12;
                                            while (value_46 == 32);
                                            text_10 = "bad Item variant";
                                            if ((uint8)(value_46 - 48) > 9u)
                                                goto LABEL_125;
                                            *__error() = 0;
                                            value_47 = 10;
                                            if (*text_12 == 48 && (text_12[1] & 0xDF) == 0x58)
                                                value_47 = 16;
                                            value_48 = strtoull(text_12, endptr, value_47);
                                            text_13 = endptr[0];
                                            value_41 = (int)text_88;
                                            text_10 = "bad Item variant";
                                            while (*text_13 == 32)
                                                ++text_13;
                                            if (*text_13)
                                                goto LABEL_125;
                                            pointer_4 = __error();
                                            value_41 = (int)text_88;
                                            text_10 = "bad Item variant";
                                            if (*pointer_4 || HIGH32(value_48))
                                                goto LABEL_125;
                                            value_203 = value_48;
                                        }
                                    LABEL_128:
                                        value_2 = value_221;
                                        goto LABEL_129;
                                    }
                                    if (!(*(uint64 *)&text_88[value_210] ^ 0x6863617474417369LL |
                                          *(uint16 *)&text_88[value_210 + 8] ^ 0x6465LL)) {
                                        value_45 =
                                            !strcasecmp((char *)buffer_1, "true") || LOW8(buffer_1[0]) == 49 && BYTE1(buffer_1[0]) == 0;
                                        if (!strcasecmp((char *)buffer_1, "false") || value_45 ||
                                            (BYTE1(buffer_1[0]) | LOW8(buffer_1[0]) ^ 0x30) == 0) {
                                            text_7[21] = value_45;
                                        } else {
                                            text_17 = (char *)*((uint64 *)text_7 + 5);
                                            if (!text_17)
                                                text_17 = "bad isAttached";
                                            *((uint64 *)text_7 + 5) = text_17;
                                            text_7[21] = 0;
                                        }
                                        value_2 = value_221;
                                        goto LABEL_155;
                                    }
                                }
                            LABEL_129:
                                attribute_ad110 = xml_next_attribute_ad110(value_41, value_2, (uint32)&value_204, (uint32)&value_210,
                                                                           (uint32)&value_198, (uint32)buffer_1, (int64)&value_206);
                                text_2 = text_87;
                                if (attribute_ad110 <= 0) {
                                    text = text_88;
                                    value_57 = (uint32)value_208 == 0;
                                    goto LABEL_218;
                                }
                            }
                            if (*(uint32 *)&text_88[value_210] == 1701667182) {
                                pointer_1 = (uint128 *)value_209;
                                goto LABEL_154;
                            }
                            goto LABEL_132;
                        }
                        text = text_88;
                        text_2 = text_87;
                        value_57 = 1;
                        n = 0;
                        value_203 = 0;
                    LABEL_218:
                        value_216 = value_199;
                        value_3 = value_214;
                        if (attribute_ad110 < 0)
                            return "a tag is not understood";
                        if (value_25 == 4) {
                            if ((uint32)value_217 != 72) {
                                text_18 = (char *)&spooner_current_record_v1003 + 48 * (int)value_217;
                                value_8 = value_212;
                                if (value_57) {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "a Part has no valid hash";
                                    goto LABEL_242;
                                }
                                if ((uint8)text_18[27] > 1u ||
                                    (value_62 = 96LL * (int)value_217,
                                     value_63 = *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_62 + 60), value_63 >= 0xFAu)) {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "too many Parts (250 per vehicle)";
                                    goto LABEL_242;
                                }
                                if ((uint32)value_213 < 0x800) {
                                    value_78 = value_213;
                                    value_79 = n;
                                    *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_62 + 60) = value_63 + 1;
                                    value_3 = value_214;
                                    value_213 = (uint32)(value_78 + 1);
                                    spooner_parsed_ids_v1003[value_78] = value_79;
                                    text_2 = text_87;
                                } else {
                                    text_19 = (char *)*((uint64 *)text_18 + 5);
                                    text_20 = "too many Parts in the file (2048)";
                                LABEL_242:
                                    if (!text_19)
                                        text_19 = text_20;
                                    value_3 = value_214;
                                    *((uint64 *)text_18 + 5) = text_19;
                                }
                            LABEL_361:
                                value_6 = value_204;
                                value_82 = value_211;
                                if (value_206) {
                                    if ((value_217 & 0x80000000) == 0LL && (uint32)value_218 == (uint32)value_215) {
                                        value_215 = 0;
                                        if (value_220 == 4 || (uint32)value_218 != 0)
                                            LOW32(value_217) = (uint8)value_207 - 1;
                                    }
                                    value_82 = value_218;
                                    if (!(uint32)value_218)
                                        value_8 = 2;
                                } else {
                                    LOW32(value_219) = value_211;
                                    value_205 = value_204;
                                }
                                goto LABEL_401;
                            }
                        } else {
                            if (value_25 == 5 && (uint32)value_217 != 72) {
                                text_21 = (char *)&spooner_current_record_v1003 + 48 * (int)value_217;
                                if ((uint8)text_21[28] < 2u) {
                                    value_64 = value_213;
                                    value_8 = value_212;
                                    if ((uint32)value_213 < 0x800) {
                                        value_70 = n;
                                        value_213 = (uint32)(value_213 + 1);
                                        *((uint16 *)&spooner_parsed_records_v1003 + 48 * (int)value_217 + 30) = 1;
                                        spooner_parsed_ids_v1003[value_64] = value_70;
                                        value_3 = value_214;
                                    } else {
                                        text_26 = (char *)*((uint64 *)text_21 + 5);
                                        if (!text_26)
                                            text_26 = "too many Parts / Items in the file (2048)";
                                        value_3 = value_214;
                                        *((uint64 *)text_21 + 5) = text_26;
                                    }
                                    goto LABEL_361;
                                }
                                text_22 = (char *)*((uint64 *)text_21 + 5);
                                if (!text_22)
                                    text_22 = "two Outfits in one ped";
                                value_3 = value_214;
                                *((uint64 *)text_21 + 5) = text_22;
                                goto LABEL_360;
                            }
                            if (value_25 == 6) {
                                value_8 = value_212;
                                if ((uint32)value_217 == 72)
                                    goto LABEL_361;
                                value_58 = 96LL * (int)value_217;
                                value_59 = *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_58 + 60);
                                if (value_59) {
                                    text_23 = (char *)&spooner_current_record_v1003 + 48 * (int)value_217;
                                    if (value_57) {
                                        text_24 = (char *)*((uint64 *)text_23 + 5);
                                        text_25 = "an Item has no valid hash";
                                    } else {
                                        if (value_59 <= 0x1FEu && (uint8)text_23[28] < 2u) {
                                            if ((uint32)(value_213 - 2047) > 0xFFFFF7FE) {
                                                value_80 = value_213;
                                                value_81 = n;
                                                *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_58 + 60) = value_59 + 2;
                                                spooner_parsed_ids_v1003[value_80] = value_81;
                                                value_213 = (uint32)(value_80 + 2);
                                                spooner_parsed_ids_v1003[value_80 + 1] = value_203;
                                            } else {
                                                text_29 = (char *)*((uint64 *)text_23 + 5);
                                                if (!text_29)
                                                    text_29 = "too many Parts / Items in the file (2048)";
                                                *((uint64 *)text_23 + 5) = text_29;
                                            }
                                            value_3 = value_214;
                                            text_2 = text_87;
                                            goto LABEL_360;
                                        }
                                        text_24 = (char *)*((uint64 *)text_23 + 5);
                                        text_25 = "too many Items (255 per ped)";
                                    }
                                    if (!text_24)
                                        text_24 = text_25;
                                    *((uint64 *)text_23 + 5) = text_24;
                                }
                                value_3 = value_214;
                                text_2 = text_87;
                                goto LABEL_361;
                            }
                        }
                    LABEL_360:
                        value_8 = value_212;
                        goto LABEL_361;
                    }
                    value_24 = value_213;
                    wide_1 = 0u;
                    wide_2 = 0u;
                    value_35 = text_4 == (uint8 *)&loc_7 + 3;
                    value_25 = 0;
                    if (text_4 != (uint8 *)&loc_7 + 3 || (value_220 ^ 5 | value_23 ^ 3) != 0) {
                        LOW32(value_16) = value_20;
                        goto LABEL_116;
                    }
                    value_35 = 1;
                    if (*(uint64 *)&text_5[value_16] ^ 0x656D686361747441LL | *(uint16 *)&text_5[value_16 + 8] ^ 0x746ELL ||
                        value_193 != 18) {
                        LOW8(value_16) = 1;
                        goto LABEL_116;
                    }
                    value_25 = 0;
                    LOW8(value_16) = 1;
                    value_35 = 1;
                    wide_4 = maps_block_ab8030 ^ *(uint128 *)&text_5[value_195] |
                             *(uint16 *)&text_5[value_195 + 16] ^ (uint128)maps_block_ab5900;
                    if (!v_ptestz((Vec128)wide_4, (Vec128)wide_4))
                        goto LABEL_116;
                } else {
                    if (text_4 != (char *)strlen(pointer_14[1]) || memcmp(s1, pointer_14[1], text_4)) {
                        value_146 = value_220 == 4;
                        goto LABEL_639;
                    }
                    text_5 = text_88;
                    value_24 = value_213;
                    value_21 = value_218;
                    LOW8(value_16) = 1;
                    value_25 = 1;
                    wide_1 = 0u;
                    wide_2 = 0u;
                    LOW32(value_212) = 1;
                    if (value_220 != 5)
                        goto LABEL_90;
                }
            LABEL_73:
                value_30 = 72;
                if (value_4 < 72)
                    value_30 = value_4;
                LOW32(value_217) = value_30;
                value_31 = 3LL * value_30;
                value_32 = 16 * value_31;
                value_33 = 32 * value_31;
                *(uint128 *)((char *)&spooner_current_record_v1003 + value_32 + 16) = wide_1;
                *(uint128 *)((char *)&spooner_current_record_v1003 + value_32 + 32) = wide_2;
                *(uint128 *)((char *)&spooner_current_record_v1003 + value_32) = wide_1;
                *(uint128 *)((char *)&spooner_current_record_v1003 + value_32 + 16) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33 + 64) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33 + 80) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33 + 32) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33 + 48) = wide_2;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33) = wide_1;
                *(uint128 *)((char *)&spooner_parsed_records_v1003 + value_33 + 16) = wide_2;
                *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_33 + 56) = 100;
                *((uint8 *)&spooner_parsed_records_v1003 + value_33 + 66) = -1;
                *(uint16 *)((char *)&spooner_parsed_records_v1003 + value_33 + 58) = value_24;
                if (value_4 >= 72)
                    *(uint64 *)((char *)&spooner_current_record_v1003 + value_32 + 40) = "too many entries (72)";
                value_2 = value_221;
                ++value_4;
                value_207 = value_16;
                if (value_21) {
                    value_215 = (uint32)value_21;
                } else {
                    value_215 = 0;
                    *((uint8 *)&spooner_parsed_records_v1003 + value_33 + 62) = 2;
                }
                goto LABEL_123;
            }
            if (!(uint32)value_218 || text_4 != endptr[(int)value_218 + 37])
                return "an end tag does not match its start tag";
            if (memcmp(text_3, &text_88[*(&value_194 + (int)value_218 - 1)], text_4))
                return "an end tag does not match its start tag";
            if (value_19 >= value_221)
                return "an end tag is not understood";
            text = text_88;
            text_2 = text_87;
            value_211 = value_218 - 1;
            while (1) {
                value_22 = text_88[value_19];
                if ((uint8)value_22 > 0x3Fu || ((1LL << value_22) & 0x100002601LL) == 0)
                    break;
                if (value_221 == ++value_19)
                    return "an end tag is not understood";
            }
            value_204 = value_19;
            if (value_22 != 62)
                return "an end tag is not understood";
            if ((uint32)value_219 == (uint32)value_218 && (value_217 & 0x80000000) == 0LL) {
                value_26 = value_205;
                if (value_9 > value_205) {
                    value_26 = value_205;
                    do {
                        value_27 = text_88[value_26];
                        if ((uint8)value_27 > 0x3Fu || ((1LL << value_27) & 0x100002601LL) == 0)
                            goto LABEL_60;
                        ++value_26;
                    } while (value_9 != value_26);
                    value_26 = value_9;
                }
            LABEL_60:
                if (value_9 > value_26) {
                    do {
                        value_28 = text_88[value_9 - 1];
                        if ((uint8)value_28 > 0x3Fu || ((1LL << value_28) & 0x100002601LL) == 0)
                            goto LABEL_65;
                        --value_9;
                    } while (value_9 > value_26);
                    value_9 = value_26;
                }
            LABEL_65:
                xml_decode_entities_a73c0((int64)&text_88[value_26], value_9 - value_26, buffer_1);
                LOW32(value_29) = value_217;
                if (text_4 == (uint8 *)0x10LL + 1) {
                    text_2 = text_87;
                    wide_5 = maps_block_ab9170 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)0x72u;
                    if (!v_ptestz((Vec128)wide_5, (Vec128)wide_5)) {
                        wide_3 = maps_block_ab8380;
                        text = text_88;
                        LOW32(n) = 0;
                        LOW32(value_29) = 0;
                        goto LABEL_103;
                    }
                    wide_3 = maps_block_ab8380;
                    text = text_88;
                    if ((int)value_218 >= 2 && (uint32)value_218 == (uint32)value_215 + 3) {
                        value_74 = (uint32)(value_218 - 2);
                        if (*(&value_192 + value_74) == 10 && !(*(uint64 *)&text_88[*(&value_194 + value_74)] ^ 0x656D686361747441LL |
                                                                *(uint16 *)&text_88[*(&value_194 + value_74) + 8] ^ 0x746ELL)) {
                            LOW32(n) = 0;
                            LOW32(value_29) = 0;
                            goto LABEL_103;
                        }
                    }
                    value_73 = 48LL * (uint32)value_217;
                    text_30 = "AttachedToTrailer must be inside Attachment";
                LABEL_284:
                    text_31 = *(char **)((char *)&spooner_current_record_v1003 + value_73 + 40);
                    if (!text_31)
                        text_31 = text_30;
                    *(uint64 *)((char *)&spooner_current_record_v1003 + value_73 + 40) = text_31;
                    goto LABEL_393;
                }
                text_2 = text_87;
                if (text_4 != (uint8 *)&loc_B + 1) {
                    wide_3 = maps_block_ab8380;
                    text = text_88;
                    LOW8(value_29) = 1;
                    if (text_4 == (char *)&loc_7) {
                        LOW32(value_29) = *(uint32 *)s1 ^ 0x65776F54;
                        if ((uint32)value_29 | *(uint32 *)((char *)s1 + 3) ^ 0x79426465) {
                            LOW32(n) = 0;
                            LOW8(value_29) = 1;
                            goto LABEL_103;
                        }
                        text_32 = (char *)&spooner_current_record_v1003 + 48 * (uint32)value_217;
                        if ((uint32)value_218 == (uint32)value_215 + 2) {
                            value_75 = text_32[23] + 1;
                            text_32[23] = value_75;
                            if ((uint8)value_75 >= 2u) {
                                text_33 = (char *)*((uint64 *)text_32 + 5);
                                text_34 = "multiple TowedBy elements";
                                goto LABEL_383;
                            }
                            xml_parse_unsigned_5 = xml_parse_unsigned_ad330(buffer_1, &value_216, 0xFFFFFFFFLL);
                            value_83 = value_216;
                            if (((value_216 != 0) & xml_parse_unsigned_5) != 0) {
                                text_32[20] = 3;
                                *((uint32 *)text_32 + 1) = value_83;
                            } else {
                                text_33 = (char *)*((uint64 *)text_32 + 5);
                                text_34 = "bad TowedBy InitialHandle";
                            LABEL_383:
                                if (!text_33)
                                    text_33 = text_34;
                                *((uint64 *)text_32 + 5) = text_33;
                            }
                        LABEL_392:
                            text = text_88;
                            text_2 = text_87;
                        } else {
                            text_36 = (char *)*((uint64 *)text_32 + 5);
                            if (!text_36)
                                text_36 = "TowedBy must be outside Attachment";
                            *((uint64 *)text_32 + 5) = text_36;
                        }
                        goto LABEL_393;
                    }
                    LOW32(n) = 0;
                    goto LABEL_103;
                }
                wide_3 = maps_block_ab8380;
                text = text_88;
                value_29 = *(uint64 *)s1 ^ 0x6E6F6974616C6552LL;
                value_146 = (value_29 | *((uint32 *)s1 + 2) ^ 0x70696873LL) == 0;
                LOW8(value_29) = 1;
                LOW32(n) = value_29;
                if (!value_146) {
                    LOW8(value_29) = 1;
                    goto LABEL_103;
                }
                if ((int)value_218 < 2 || (uint32)value_218 != (uint32)value_215 + 3 ||
                    (value_72 = (uint32)(value_218 - 2), *(&value_192 + value_72) != 13) ||
                    (LOW8(value_29) = 1, *(uint64 *)&text_88[*(&value_194 + value_72)] ^ 0x65706F7250646550LL |
                                             *(uint64 *)&text_88[*(&value_194 + value_72) + 5] ^ 0x736569747265706FLL)) {
                    value_73 = 48LL * (uint32)value_217;
                    text_30 = "Relationship must be inside PedProperties";
                    goto LABEL_284;
                }
            LABEL_103:
                value_219 = 3LL * (uint32)value_217;
                text_6 = (char *)&spooner_parsed_records_v1003 + 96 * (uint32)value_217;
                if ((uint32)value_218 == (uint32)value_215 + 2) {
                    switch ((uint64)text_4) {
                    case 4uLL:
                        if (*(uint32 *)s1 != 1701869908)
                            goto LABEL_300;
                        xml_parse_unsigned_2 = xml_parse_unsigned_ad330(buffer_1, &value_216, 3);
                        if (((value_216 != 0) & xml_parse_unsigned_2) != 0) {
                            text_6[62] = value_216;
                            goto LABEL_392;
                        }
                        value_85 = value_219;
                        text_38 = "bad Type (1 ped, 2 vehicle, 3 object)";
                        goto LABEL_389;
                    case 8uLL:
                        if (*(uint64 *)s1 != 0x656D614E68736148LL)
                            goto LABEL_300;
                        copy_safe_short_name_ad3f0((int64)(text_6 + 72), buffer_1);
                        text_2 = text_87;
                        text = text_88;
                        goto LABEL_393;
                    case 9uLL:
                        if (*(uint64 *)s1 ^ 0x7361486C65646F4DLL | *((uint8 *)s1 + 8) ^ 0x68LL) {
                            if (!(*(uint64 *)s1 ^ 0x6F506E657A6F7246LL | *((uint8 *)s1 + 8) ^ 0x73LL)) {
                                xml_parse_flag_5 = xml_parse_flag_ad490(buffer_1, (uint8)text_6 + 63, 1, 0);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_5)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad FrozenPos";
                                goto LABEL_378;
                            }
                            if (!(*(uint64 *)s1 ^ 0x6C62697369567349LL | *((uint8 *)s1 + 8) ^ 0x65LL)) {
                                xml_parse_flag_2 = xml_parse_flag_ad490(buffer_1, (uint8)text_6 + 63, 4, 1);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_2)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad IsVisible";
                            LABEL_378:
                                value_84 = 16 * value_76;
                                text_37 = *(char **)((char *)&spooner_current_record_v1003 + value_84 + 40);
                                if (!text_37)
                                    text_37 = text_35;
                                *(uint64 *)((char *)&spooner_current_record_v1003 + value_84 + 40) = text_37;
                                goto LABEL_393;
                            }
                        LABEL_300:
                            if ((uint8)n && !(*(uint64 *)s1 ^ 0x636E69766E497349LL | *((uint32 *)s1 + 2) ^ 0x656C6269LL)) {
                                xml_parse_flag_4 = xml_parse_flag_ad490(buffer_1, (uint8)text_6 + 63, 8, 0);
                                text_2 = text_87;
                                text = text_88;
                                if (xml_parse_flag_4)
                                    goto LABEL_393;
                                value_76 = value_219;
                                text_35 = "bad IsInvincible";
                                goto LABEL_378;
                            }
                            if (text_4 != (uint8 *)0x1LL + 4) {
                                if (text_4 == (char *)0x10LL &&
                                    v_ptestz((Vec128)(wide_3 ^ *(uint128 *)s1), (Vec128)(wide_3 ^ *(uint128 *)s1))) {
                                    xml_parse_flag_3 = xml_parse_flag_ad490(buffer_1, (uint8)text_6 + 63, 2, 0);
                                    text_2 = text_87;
                                    text = text_88;
                                    if (xml_parse_flag_3)
                                        goto LABEL_393;
                                    value_76 = value_219;
                                    text_35 = "bad IsCollisionProof";
                                    goto LABEL_378;
                                }
                            LABEL_308:
                                if ((uint8)n && !(*(uint64 *)s1 ^ 0x4C7974696361704FLL | *((uint32 *)s1 + 2) ^ 0x6C657665LL)) {
                                    xml_parse_unsigned_4 = xml_parse_unsigned_ad330(buffer_1, &value_216, 255);
                                    text_2 = text_87;
                                    text = text_88;
                                    if (xml_parse_unsigned_4)
                                        text_6[69] = ~(uint8)value_216;
                                } else {
                                    if (text_4 != (char *)&loc_B) {
                                        if (text_4 != (uint8 *)&loc_B + 4 || value_220 != 5 ||
                                            *(uint64 *)s1 ^ 0x6E49726579616C50LL | *(uint64 *)((char *)s1 + 7) ^ 0x656C62697369766ELL ||
                                            (uint32)value_217) {
                                            goto LABEL_393;
                                        }
                                        LOW8(endptr[0]) = 0;
                                        if ((uint32)xml_parse_flag_ad490(buffer_1, (char)endptr, 1, 0))
                                            maps_int_46496c4 = LOW8(endptr[0]);
                                        goto LABEL_392;
                                    }
                                    if (value_220 == 5 &&
                                        !(*(uint64 *)s1 ^ 0x6C41726579616C50LL | *(uint64 *)((char *)s1 + 3) ^ 0x6168706C41726579LL) &&
                                        !(uint32)value_217) {
                                        xml_parse_unsigned_3 = xml_parse_unsigned_ad330(buffer_1, &value_216, 100);
                                        text_2 = text_87;
                                        text = text_88;
                                        if (xml_parse_unsigned_3)
                                            maps_int_46496cc = value_216;
                                    }
                                }
                                goto LABEL_393;
                            }
                            if (*(uint32 *)s1 ^ 0x6C616353 | *((uint8 *)s1 + 4) ^ 0x65)
                                goto LABEL_308;
                            if ((uint32)xml_parse_float_ad530((char *)buffer_1, (float *)endptr) && *(float *)endptr >= 0.1 &&
                                *(float *)endptr <= 10.0) {
                                *((uint16 *)text_6 + 28) = (int)(float)((float)(100.0 * *(float *)endptr) + 0.5);
                                goto LABEL_392;
                            }
                            value_85 = value_219;
                            text_38 = "Scale is not 0.1 - 10";
                        } else {
                            if ((uint32)xml_parse_unsigned_ad330(buffer_1, &value_216, -1)) {
                                *(uint64 *)text_6 = value_216;
                                goto LABEL_392;
                            }
                            value_85 = value_219;
                            text_38 = "bad ModelHash";
                        }
                    LABEL_389:
                        value_86 = 16 * value_85;
                        text_39 = *(char **)((char *)&spooner_current_record_v1003 + value_86 + 40);
                        if (!text_39)
                            text_39 = text_38;
                        *(uint64 *)((char *)&spooner_current_record_v1003 + value_86 + 40) = text_39;
                        goto LABEL_392;
                    case 0xDuLL:
                        if (*(uint64 *)s1 ^ 0x486C616974696E49LL | *(uint64 *)((char *)s1 + 5) ^ 0x656C646E61486C61LL)
                            goto LABEL_300;
                        if ((uint32)xml_parse_unsigned_ad330(buffer_1, &value_216, 0xFFFFFFFFLL)) {
                            *((uint32 *)&spooner_current_record_v1003 + 4 * value_219) = value_216;
                            goto LABEL_392;
                        }
                        value_85 = value_219;
                        text_38 = "bad InitialHandle";
                        goto LABEL_389;
                    default:
                        goto LABEL_300;
                    }
                }
                if ((int)value_218 < 2 || (uint32)value_218 != (uint32)value_215 + 3)
                    goto LABEL_393;
                value_36 = (uint32)(value_218 - 2);
                value_37 = *(&value_192 + value_36);
                if (value_37 != 10) {
                    if (value_37 == 13) {
                        text_2 = text_87;
                        if (*(uint64 *)&text[*(&value_194 + value_36)] ^ 0x65706F7250646550LL |
                            *(uint64 *)&text[*(&value_194 + value_36) + 5] ^ 0x736569747265706FLL)
                            goto LABEL_393;
                        LOW8(vector_1.m256_f32[0]) = 0;
                        if (!(uint8)value_29 &&
                            (wide_8 = maps_block_ab76a0 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)maps_block_ab8370,
                             v_ptestz((Vec128)wide_8, (Vec128)wide_8))) {
                            text_41 = (char *)&spooner_current_record_v1003 + 16 * value_219;
                            if (!*((uint32 *)text_41 + 4)) {
                                xml_parse_unsigned_6 = xml_parse_unsigned_ad330(buffer_1, &value_216, 0xFFFFFFFFLL);
                                if (((value_216 != 0) & xml_parse_unsigned_6) != 0) {
                                    *((uint32 *)text_41 + 4) = value_216;
                                    goto LABEL_392;
                                }
                            }
                            text_42 = (char *)*((uint64 *)text_41 + 5);
                            text_43 = "duplicate or invalid ScenarioPointType";
                        } else {
                            if (!(uint8)n || *(uint64 *)s1 ^ 0x6E6F6974616C6552LL | *((uint32 *)s1 + 2) ^ 0x70696873LL) {
                                if (text_4 == (uint8 *)&loc_7 + 1) {
                                    if (*(uint64 *)s1 == 0x746369446D696E41LL) {
                                        model_hash = parse_model_hash_ad600((uint8 *)buffer_1);
                                        *((uint32 *)&spooner_current_record_v1003 + 4 * value_219 + 2) = model_hash;
                                        goto LABEL_392;
                                    }
                                    if (*(uint64 *)s1 == 0x656D614E6D696E41LL) {
                                        model_hash_2 = parse_model_hash_ad600((uint8 *)buffer_1);
                                        *((uint32 *)&spooner_current_record_v1003 + 4 * value_219 + 3) = model_hash_2;
                                        goto LABEL_392;
                                    }
                                    if (*(uint64 *)s1 != 0x706F6F4C6D696E41LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_flag_ad490(buffer_1, (char)&vector_1, 1, 0)) {
                                        *((uint8 *)&spooner_current_record_v1003 + 16 * value_219 + 31) = LOW8(vector_1.m256_f32[0]) == 0;
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "bad AnimLoop";
                                } else if (text_4 == (uint8 *)&loc_7 + 2) {
                                    if (*(uint64 *)s1 ^ 0x6E656C426D696E41LL | *((uint8 *)s1 + 8) ^ 0x64LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_float_ad530((char *)buffer_1, (float *)endptr) && *(float *)endptr >= 0.0 &&
                                        *(float *)endptr <= 10.0) {
                                        value_93 = 2 - (*(float *)endptr < 0.75);
                                        if (*(float *)endptr < 0.375)
                                            value_93 = 0;
                                        *((uint8 *)&spooner_current_record_v1003 + 16 * value_219 + 32) = value_93;
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "AnimBlend is not 0 - 10 (seconds)";
                                } else {
                                    if (text_4 != (uint8 *)&loc_7 + 3 ||
                                        *(uint64 *)s1 ^ 0x697463416D696E41LL | *((uint16 *)s1 + 4) ^ 0x6576LL)
                                        goto LABEL_392;
                                    if ((uint32)xml_parse_flag_ad490(buffer_1, (char)&vector_1, 1, 0)) {
                                        *((uint8 *)&spooner_current_record_v1003 + 16 * value_219 + 30) = LOW8(vector_1.m256_f32[0]);
                                        goto LABEL_392;
                                    }
                                    value_91 = value_219;
                                    text_40 = "bad AnimActive";
                                }
                            LABEL_463:
                                value_96 = 16 * value_91;
                            LABEL_464:
                                text_46 = *(char **)((char *)&spooner_current_record_v1003 + value_96 + 40);
                                if (!text_46)
                                    text_46 = text_40;
                                *(uint64 *)((char *)&spooner_current_record_v1003 + value_96 + 40) = text_46;
                                goto LABEL_392;
                            }
                            value_94 = *((uint8 *)&spooner_current_record_v1003 + 16 * value_219 + 26);
                            text_41 = (char *)&spooner_current_record_v1003 + 16 * value_219;
                            text_41[26] = value_94 + 1;
                            if (value_94) {
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "multiple Relationship values";
                            } else {
                                if (!strcasecmp((char *)buffer_1, "Default")) {
                                    text_6[68] = 0;
                                    goto LABEL_392;
                                }
                                if (!strcasecmp((char *)buffer_1, "Ally")) {
                                    text_6[68] = 1;
                                    goto LABEL_392;
                                }
                                if (!strcasecmp((char *)buffer_1, "Enemy")) {
                                    text_6[68] = 2;
                                    goto LABEL_392;
                                }
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "Relationship is not Default, Ally or Enemy";
                            }
                        }
                    } else {
                        if (value_37 != 16)
                            goto LABEL_393;
                        LOW32(n) = value_29;
                        value_38 = *(&value_194 + value_36);
                        if (!v_ptestz((Vec128)(maps_block_ab6760 ^ *(uint128 *)&text[value_38]),
                                      (Vec128)(maps_block_ab6760 ^ *(uint128 *)&text[value_38])))
                            goto LABEL_393;
                        LOW8(value_38) = 1;
                        LOW32(value_218) = value_38;
                    LABEL_338:
                        switch ((uint64)text_4) {
                        case 1uLL:
                            value_77 = 2;
                            if (*(uint8 *)s1 == 90)
                                goto LABEL_457;
                            value_77 = -(*(uint8 *)s1 != 88);
                            if (*(uint8 *)s1 == 89)
                                value_77 = 1;
                            if ((value_77 & 0x80000000) == 0)
                                goto LABEL_457;
                            goto LABEL_431;
                        case 3uLL:
                            if (*(uint16 *)s1 ^ 0x6159 | *((uint8 *)s1 + 2) ^ 0x77)
                                goto LABEL_431;
                            value_77 = 5;
                            goto LABEL_457;
                        case 4uLL:
                            if (*(uint32 *)s1 == 1819045714) {
                                value_77 = 4;
                            LABEL_457:
                                if (!(uint32)xml_parse_float_ad530((char *)buffer_1, (float *)endptr)) {
                                    value_91 = value_219;
                                    text_40 = "a coordinate is not a number";
                                    goto LABEL_463;
                                }
                                value_95 = value_77 - 3;
                                if (value_77 < 3)
                                    value_95 = value_77;
                                if ((uint8)value_218) {
                                    text_44 = text_6 + 20;
                                    text_45 = text_6 + 8;
                                } else {
                                    text_44 = text_6 + 44;
                                    text_45 = text_6 + 32;
                                }
                                if (value_77 >= 3)
                                    text_45 = text_44;
                                *(uint32 *)&text_45[4 * value_95] = endptr[0];
                                goto LABEL_392;
                            }
                            if ((uint8)value_218)
                                goto LABEL_392;
                            if (*(uint32 *)s1 != 1701736258)
                                goto LABEL_431;
                            value_90 = -(strcasecmp((char *)buffer_1, "root") != 0);
                            if (!strcasecmp((char *)buffer_1, "skel_head"))
                                value_90 = 1;
                            if (!strcasecmp((char *)buffer_1, "skel_spine3"))
                                value_90 = 2;
                            if (!strcasecmp((char *)buffer_1, "skel_l_hand"))
                                value_90 = 3;
                            if (!strcasecmp((char *)buffer_1, "skel_r_hand"))
                                value_90 = 4;
                            if (!strcasecmp((char *)buffer_1, "skel_pelvis"))
                                value_90 = 5;
                            if (value_90 >= 0) {
                                text_6[64] = value_90;
                                goto LABEL_392;
                            }
                            value_91 = value_219;
                            text_40 = "unknown Bone";
                            goto LABEL_463;
                        case 5uLL:
                            if (*(uint32 *)s1 ^ 0x63746950 | *((uint8 *)s1 + 4) ^ 0x68)
                                goto LABEL_431;
                            value_77 = 3;
                            goto LABEL_457;
                        default:
                            if ((uint8)value_218 | (text_4 != (uint8 *)&loc_7 + 3)) {
                                if (!((uint8)value_218 | (text_4 != (uint8 *)0x10LL + 6))) {
                                    wide_9 = maps_block_ab5d50 ^ *(uint128 *)s1 | maps_block_ab8690 ^ *(uint128 *)((char *)s1 + 6);
                                    if (v_ptestz((Vec128)wide_9, (Vec128)wide_9)) {
                                        if ((uint32)xml_parse_flag_ad490(buffer_1, (uint8)text_6 + 63, 16, 0))
                                            goto LABEL_392;
                                        value_91 = value_219;
                                        text_40 = "bad CollisionWhileAttached";
                                        goto LABEL_463;
                                    }
                                }
                            } else if (!(*(uint64 *)s1 ^ 0x6465686361747441LL | *((uint16 *)s1 + 4) ^ 0x6F54LL)) {
                                if (!strcasecmp((char *)buffer_1, "PLAYER")) {
                                    value_97 = 1;
                                } else if (!strcasecmp((char *)buffer_1, "VEHICLE")) {
                                    value_97 = 2;
                                } else {
                                    xml_parse_unsigned_7 = xml_parse_unsigned_ad330(buffer_1, &value_216, 0xFFFFFFFFLL);
                                    value_97 = 3;
                                    if (!xml_parse_unsigned_7) {
                                        value_98 = value_216;
                                        text_40 = "AttachedTo is not PLAYER, VEHICLE or an InitialHandle";
                                        value_96 = 16 * value_219;
                                        *((uint8 *)&spooner_current_record_v1003 + value_96 + 20) = 0;
                                        *(uint32 *)((char *)&spooner_current_record_v1003 + value_96 + 4) = value_98;
                                        goto LABEL_464;
                                    }
                                }
                                value_99 = value_216;
                                value_100 = 16 * value_219;
                                *((uint8 *)&spooner_current_record_v1003 + value_100 + 20) = value_97;
                                *(uint32 *)((char *)&spooner_current_record_v1003 + value_100 + 4) = value_99;
                                goto LABEL_392;
                            }
                        LABEL_431:
                            if ((uint8)value_218 | (uint8)n)
                                goto LABEL_392;
                            wide_10 = maps_block_ab9170 ^ *(uint128 *)s1 | *((uint8 *)s1 + 16) ^ (uint128)maps_block_ab7cc0;
                            if (!v_ptestz((Vec128)wide_10, (Vec128)wide_10))
                                goto LABEL_392;
                            LOW8(endptr[0]) = 0;
                            value_92 = *((uint8 *)&spooner_current_record_v1003 + 16 * value_219 + 25);
                            text_41 = (char *)&spooner_current_record_v1003 + 16 * value_219;
                            text_41[25] = value_92 + 1;
                            if (value_92) {
                                text_42 = (char *)*((uint64 *)text_41 + 5);
                                text_43 = "multiple AttachedToTrailer values";
                                break;
                            }
                            if ((uint32)xml_parse_flag_ad490(buffer_1, (char)endptr, 1, 0)) {
                                text_41[24] = (char)endptr[0];
                                goto LABEL_392;
                            }
                            text_42 = (char *)*((uint64 *)text_41 + 5);
                            text_43 = "bad AttachedToTrailer";
                            break;
                        }
                    }
                    if (!text_42)
                        text_42 = text_43;
                    *((uint64 *)text_41 + 5) = text_42;
                    goto LABEL_392;
                }
                LOW32(n) = value_29;
                if (*(uint64 *)&text[*(&value_194 + value_36)] ^ 0x656D686361747441LL |
                    *(uint16 *)&text[*(&value_194 + value_36) + 8] ^ 0x746ELL)
                    goto LABEL_393;
                LOW32(value_218) = 0;
                goto LABEL_338;
            }
            if ((uint32)value_219 == (uint32)value_218 && value_220 == 4 && (uint32)value_218 == 3 && value_193 == 15 &&
                !(*(uint64 *)&text_88[value_195] ^ 0x636E657265666552LL | *(uint64 *)&text_88[value_195 + 7] ^ 0x7364726F6F436563LL)) {
                xml_decode_entities_a73c0((int64)&text_88[value_205], value_9 - value_205, buffer_1);
                if (text_4 == (char *)0x1LL && (uint8)(*(uint8 *)s1 - 88) <= 2u &&
                    (uint32)xml_parse_float_ad530((char *)buffer_1, (float *)endptr)) {
                    value_34 = (uint32)(*(uint8 *)s1 != 89) + 1;
                    if (*(uint8 *)s1 == 88)
                        value_34 = 0;
                    ((int *)&spooner_parse_counts_v1003)[value_34 + 4] = (int)endptr[0];
                }
                goto LABEL_392;
            }
        LABEL_393:
            value_87 = value_217;
            value_88 = value_215;
            value_82 = value_211;
            LOW32(value_219) = -1;
            value_89 = value_217;
            LOW8(s1) = (value_217 & 0x80000000) == 0LL;
            value_6 = value_19 + 1;
            LOW8(n) = value_211 == (uint32)value_215;
            if ((uint32)value_215)
                value_89 = value_200;
            if (value_220 == 4)
                value_89 = value_200;
            if (((uint8)n & (uint8)s1) != 0) {
                value_88 = 0;
                value_87 = value_89;
            }
            value_3 = value_214;
            value_215 = value_88;
            value_8 = value_212;
            LOW32(value_217) = value_87;
            value_2 = value_221;
            if (!value_211)
                value_8 = 2;
        LABEL_401:
            if (value_6 < value_2) {
                value_218 = value_82;
                if (value_8 < 2)
                    continue;
            }
        LABEL_634:
            value_1 = value_220;
            if (value_8) {
                if (value_8 < 2)
                    return "the root element is not closed";
                if (value_4 < 73) {
                    wide_17 = 0u;
                    if (value_4 <= 0) {
                        value_169 = 0;
                        goto LABEL_831;
                    }
                } else {
                    spooner_skipped_count_v1003 = value_4 - 72;
                    value_4 = 72;
                    wide_17 = 0u;
                }
                value_147 = 0;
                value_148 = 253;
                LOW8(value_221) = maps_byte_46bab4a;
                LOW32(s1) = maps_int_46bab40;
                if (value_220 == 5)
                    value_148 = 0;
                LOW32(s) = value_148;
                while (2) {
                    if (!*((uint64 *)&spooner_parsed_records_v1003 + 12 * value_147)) {
                        text_56 = (char *)*((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5);
                        if (!text_56)
                            text_56 = "no ModelHash";
                        *((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5) = text_56;
                    }
                    text_57 = (char *)&spooner_parsed_records_v1003 + 96 * value_147;
                    value_149 = (uint8)text_57[62];
                    if ((uint8)(value_149 - 4) <= 0xFCu) {
                        text_58 = (char *)*((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5);
                        if (!text_58)
                            text_58 = "no Type";
                        *((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5) = text_58;
                    }
                    value_150 = value_220 != 5 || value_147 != 0;
                    if (!value_150) {
                        if (value_149 == 2) {
                            current_spooner_current_record_v1003 = (char *)&spooner_current_record_v1003;
                            if (!(uint8)value_221) {
                                current_spooner_current_record_v1003 = (char *)&spooner_current_record_v1003;
                                if (!(uint32)s1)
                                    goto LABEL_678;
                            LABEL_675:
                                text_60 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                if (!text_60)
                                    text_60 = "ScenarioPointType is only valid for a ped";
                                *((uint64 *)current_spooner_current_record_v1003 + 5) = text_60;
                            LABEL_678:
                                if ((uint8)text_57[68] >= 3u) {
                                    text_61 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_61)
                                        text_61 = "bad Relationship value";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_61;
                                }
                                value_151 = current_spooner_current_record_v1003[23];
                                if (value_151 && current_spooner_current_record_v1003[22]) {
                                    text_62 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_62)
                                        text_62 = "TowedBy cannot be mixed with Attachment";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_62;
                                }
                                if (current_spooner_current_record_v1003[25] && !current_spooner_current_record_v1003[22]) {
                                    text_63 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_63)
                                        text_63 = "AttachedToTrailer needs Attachment";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_63;
                                }
                                value_152 = current_spooner_current_record_v1003[24];
                                if (value_152 && !current_spooner_current_record_v1003[21]) {
                                    text_64 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_64)
                                        text_64 = "AttachedToTrailer needs isAttached=true";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_64;
                                }
                                if (value_151) {
                                    if (value_149 != 2 || !value_150) {
                                        text_65 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                        if (!text_65)
                                            text_65 = "TowedBy is only valid for an attached trailer vehicle";
                                        *((uint64 *)current_spooner_current_record_v1003 + 5) = text_65;
                                        goto LABEL_702;
                                    }
                                LABEL_703:
                                    value_153 = 1;
                                    value_154 = 0;
                                    text_66 = "too many vehicles (8)";
                                } else {
                                LABEL_702:
                                    if (value_149 == 2)
                                        goto LABEL_703;
                                    text_66 = "too many objects (32)";
                                    text_57[65] = 0;
                                    value_154 = value_149 == 1;
                                    value_153 = (value_149 == 1) ^ 3;
                                }
                                text_88 = text_66;
                                if (value_153 == (uint8)current_spooner_current_record_v1003[29]) {
                                    if (value_154) {
                                        if (*((uint16 *)text_57 + 30) <= 2u)
                                            *((uint16 *)text_57 + 30) = 0;
                                    LABEL_710:
                                        value_146 = current_spooner_current_record_v1003[30] == 0;
                                        text_88 = "too many peds (32)";
                                        if (!value_146) {
                                            value_146 = *((uint32 *)current_spooner_current_record_v1003 + 2) == 0;
                                            text_88 = "too many peds (32)";
                                            if (!value_146) {
                                                value_155 = ((2 * (current_spooner_current_record_v1003[31] == 0)) |
                                                             (4 * current_spooner_current_record_v1003[32])) +
                                                            1;
                                                text_88 = "too many peds (32)";
                                                text_57[67] = value_155;
                                            }
                                        }
                                    }
                                } else {
                                    *((uint16 *)text_57 + 30) = 0;
                                    if (value_154)
                                        goto LABEL_710;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 5) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 6) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 7) & 0x7FFFFFFF) > 360.0) {
                                    text_67 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_67)
                                        text_67 = "a rotation is not -360 - 360";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_67;
                                }
                                if (current_spooner_current_record_v1003[21]) {
                                    if (!value_150)
                                        goto LABEL_721;
                                } else if (value_151 == 0 || !value_150) {
                                LABEL_721:
                                    current_spooner_current_record_v1003[20] = 0;
                                }
                                value_156 = (uint8)current_spooner_current_record_v1003[20];
                                if (value_147 == 0 || value_220 != 5) {
                                    if (!current_spooner_current_record_v1003[20])
                                        goto LABEL_745;
                                } else if (!current_spooner_current_record_v1003[20]) {
                                    text_68 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_68)
                                        text_68 = "not attached (a vehicle build holds attachments only)";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_68;
                                LABEL_745:
                                    text_57[64] = 0;
                                    text_57[63] &= ~0x10u;
                                    if (value_150) {
                                        if (AS_FLOAT(*((uint32 *)text_57 + 2) & 0x7FFFFFFF) > 12000.0 ||
                                            AS_FLOAT(*((uint32 *)text_57 + 3) & 0x7FFFFFFF) > 12000.0 ||
                                            (amount_2 = *((float *)text_57 + 4), amount_2 < -200.0) || amount_2 > 3000.0) {
                                            text_71 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                            if (!text_71)
                                                text_71 = "the position is outside the map";
                                            *((uint64 *)current_spooner_current_record_v1003 + 5) = text_71;
                                        }
                                    }
                                LABEL_793:
                                    if ((uint8)(value_149 - 1) <= 2u && !*((uint64 *)current_spooner_current_record_v1003 + 5)) {
                                        value_160 = (uint32)(4 * value_149);
                                        value_161 = *(uint32 *)((char *)&wide_17 + value_160);
                                        *(uint32 *)((char *)&wide_17 + value_160) = value_161 + 1;
                                        if (value_161 >= *(uint32 *)((char *)&maps_data_ab8570 + value_160))
                                            *((uint64 *)current_spooner_current_record_v1003 + 5) = text_88;
                                    }
                                    if (++value_147 == value_4) {
                                        value_162 = 0;
                                        value_163 = (uint32)value_4;
                                        value_196 = 0;
                                        memset(&vector_2, 0, sizeof(vector_2));
                                        memset(&vector_1, 0, sizeof(vector_1));
                                        do {
                                            if (!*(uint64 *)((char *)&spooner_current_record_v1003 + value_162 + 40)) {
                                                value_164 = *((char *)&spooner_parsed_records_v1003 + 2 * value_162 + 66);
                                                if (value_164 >= 0) {
                                                    value_165 = *((uint8 *)&spooner_parsed_records_v1003 + 2 * value_162 + 63);
                                                    text_77 = "a placement cannot be both TowedBy and AttachedToTrailer";
                                                    if ((~value_165 & 0x60) == 0)
                                                        goto LABEL_804;
                                                    text_78 = (char *)&spooner_parsed_records_v1003 + 96 * value_164;
                                                    if ((value_165 & 0x20) != 0) {
                                                        text_77 = "TowedBy must refer to a vehicle";
                                                        if (text_78[62] != 2)
                                                            goto LABEL_804;
                                                        value_166 = *((uint8 *)vector_1.m256_f32 + value_164);
                                                        *((uint8 *)vector_1.m256_f32 + value_164) = value_166 + 1;
                                                        text_77 = "vehicle already towing a trailer";
                                                        if (value_166)
                                                            goto LABEL_804;
                                                    }
                                                    if ((value_165 & 0x40) != 0) {
                                                        text_77 = "AttachedToTrailer must refer to a vehicle";
                                                        if (text_78[62] != 2)
                                                        LABEL_804:
                                                            *(uint64 *)((char *)&spooner_current_record_v1003 + value_162 + 40) = text_77;
                                                    }
                                                }
                                            }
                                            value_162 += 48;
                                            --value_163;
                                        } while (value_163);
                                        for (m = 0; m != value_4; ++m) {
                                            for (ii = 0; ii != value_4; ++ii) {
                                                value_167 = -1;
                                                value_168 = ii;
                                                while (1) {
                                                    value_168 = *((char *)&spooner_parsed_records_v1003 + 96 * value_168 + 66);
                                                    if (value_168 < 0)
                                                        goto LABEL_819;
                                                    if (value_4 == value_167)
                                                        break;
                                                    ++value_167;
                                                    if (*((uint64 *)&spooner_current_record_v1003 + 6 * value_168 + 5))
                                                        goto LABEL_826;
                                                }
                                                value_167 = value_4 + 1;
                                            LABEL_826:
                                                if (!*((uint64 *)&spooner_current_record_v1003 + 6 * ii + 5)) {
                                                    text_79 = "attachments make a loop";
                                                    if (value_167 < value_4)
                                                        text_79 = "attached to an entry that was left out";
                                                    *((uint64 *)&spooner_current_record_v1003 + 6 * ii + 5) = text_79;
                                                }
                                            LABEL_819:;
                                            }
                                        }
                                        value_169 = 1;
                                    LABEL_831:
                                        result = (char *)spooner_current_model_v1003;
                                        if (spooner_current_model_v1003 != 0 && value_220 == 5)
                                            return result;
                                        if (spooner_skipped_count_v1003)
                                            snprintf(spooner_first_skipped_name_v1003, 0x80u, "more than %d entries", 72);
                                        if (!value_169) {
                                            ((int *)&spooner_parse_counts_v1003)[0] = 0;
                                            return "no valid entry";
                                        }
                                        value_170 = (uint32)value_4;
                                        pointer_13 = &maps_data_46b9018;
                                        text_80 = (char *)&maps_data_46bab38;
                                        text_81 = 0;
                                        text_88 = 0;
                                        LOW32(value_221) = 0;
                                        s1 = (void *)value_170;
                                        while (2) {
                                            if (*((uint64 *)text_80 + 4)) {
                                                value_171 = spooner_skipped_count_v1003++;
                                                if (!value_171 || *(uint32 *)spooner_first_skipped_name_v1003 == 1701998445) {
                                                    text_82 = pointer_13;
                                                    if (!*pointer_13)
                                                        text_82 = "no HashName";
                                                    snprintf(spooner_first_skipped_name_v1003, 0x80u, "entry %d (%s): %s",
                                                             (uint32)((uint32)text_81 + 1), text_82);
                                                }
                                                *((uint32 *)endptr + (uint64)text_81) = -1;
                                            LABEL_840:
                                                ++text_81;
                                                pointer_13 += 96;
                                                text_80 += 48;
                                                if ((char *)value_170 == text_81) {
                                                    value_184 = value_221;
                                                    value_185 = value_209;
                                                    value_186 = value_220;
                                                    ((int *)&spooner_parse_counts_v1003)[0] = value_221;
                                                    if ((int)value_221 > 0) {
                                                        value_187 = 0;
                                                        value_188 = 96LL * (uint32)value_221;
                                                        do {
                                                            value_189 = SBYTE2(((int *)&spooner_parse_counts_v1003)[value_187 / 4 + 24]);
                                                            if (value_189 >= 0)
                                                                BYTE2(((int *)&spooner_parse_counts_v1003)[value_187 / 4 + 24]) =
                                                                    *((uint8 *)endptr + 4 * value_189);
                                                            value_187 += 96LL;
                                                        } while (value_188 != value_187);
                                                    }
                                                    if (!value_184)
                                                        return "no valid entry";
                                                    value_190 = 0;
                                                    AT(uint16, value_185, 80) = value_184;
                                                    if (value_186 == 5)
                                                        value_190 = maps_long_46496e0;
                                                    AT(uint64, value_185, 64) = value_190;
                                                    return 0;
                                                }
                                                continue;
                                            }
                                            break;
                                        }
                                        wide_12 = *(uint128 *)(pointer_13 - 56);
                                        wide_11 = *(uint128 *)(pointer_13 - 72);
                                        wide_14 = *(uint128 *)(pointer_13 - 24);
                                        wide_13 = *(uint128 *)(pointer_13 - 40);
                                        wide_16 = AT(uint128, pointer_13, 8);
                                        wide_15 = *(uint128 *)(pointer_13 - 8);
                                        value_172 = value_221;
                                        value_173 = *((uint32 *)text_80 + 2);
                                        value_174 = *((uint16 *)pointer_13 - 6);
                                        value_175 = (int)value_221;
                                        *((uint32 *)endptr + (uint64)text_81) = value_221;
                                        value_176 = 3 * value_175;
                                        ((int *)&spooner_parse_counts_v1003)[value_175 + 3784] = value_173;
                                        value_177 = (int)text_88;
                                        value_178 = 8 * value_176;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 24] = wide_15;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 28] = wide_16;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 16] = wide_13;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 20] = wide_14;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 8] = wide_11;
                                        *(uint128 *)&((int *)&spooner_parse_counts_v1003)[value_178 + 12] = wide_12;
                                        s = (char *)&((int *)&spooner_parse_counts_v1003)[value_178 + 8];
                                        value_179 = (2 * HIGH8(((int *)&spooner_parse_counts_v1003)[value_178 + 24])) & 2;
                                        if ((uint32)(value_179 + value_177 + value_174) >= 0x801) {
                                            HIGH8(((int *)&spooner_parse_counts_v1003)[value_178 + 24]) = 0;
                                            goto LABEL_849;
                                        }
                                        if ((uint8)value_179) {
                                            value_180 = *((uint32 *)text_80 + 1);
                                            value_181 = (uint32)((uint32)text_88 + 1);
                                            ((int *)&spooner_parse_counts_v1003)[value_177 + 1736] = *(uint32 *)text_80;
                                            ((int *)&spooner_parse_counts_v1003)[value_181 + 1736] = value_180;
                                        } else {
                                        LABEL_849:
                                            value_179 = 0;
                                        }
                                        LOW32(value_221) = value_172 + 1;
                                        memcpy(&((int *)&spooner_parse_counts_v1003)[value_177 + 1736 + value_179],
                                               &spooner_parsed_ids_v1003[*((uint16 *)pointer_13 - 7)], (uint32)(4 * value_174));
                                        value_182 = (int)text_88;
                                        text_83 = s;
                                        value_183 = value_179 + value_174;
                                        value_170 = (uint64)s1;
                                        *((uint16 *)s + 29) = (uint16)text_88;
                                        *((uint16 *)text_83 + 30) = value_183;
                                        text_88 = (char *)((uint32)value_183 + value_182);
                                        goto LABEL_840;
                                    }
                                    continue;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 8) & 0x7FFFFFFF) > 500.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 9) & 0x7FFFFFFF) > 500.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 10) & 0x7FFFFFFF) > 500.0) {
                                    text_69 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_69)
                                        text_69 = "an attachment offset is over 500 m";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_69;
                                }
                                if (AS_FLOAT(*((uint32 *)text_57 + 11) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 12) & 0x7FFFFFFF) > 360.0 ||
                                    AS_FLOAT(*((uint32 *)text_57 + 13) & 0x7FFFFFFF) > 360.0) {
                                    text_70 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                    if (!text_70)
                                        text_70 = "an attachment rotation is not -360 - 360";
                                    *((uint64 *)current_spooner_current_record_v1003 + 5) = text_70;
                                }
                                if (value_156 == 1) {
                                    value_157 = -2;
                                LABEL_752:
                                    text_57[66] = value_157;
                                    if (value_157 == -2)
                                        goto LABEL_753;
                                LABEL_771:
                                    if (value_157 >= 0) {
                                        if (*((uint8 *)&spooner_parsed_records_v1003 + 96 * value_157 + 62) != 1)
                                            text_57[64] = 0;
                                        goto LABEL_778;
                                    }
                                } else {
                                    if (value_156 == 2) {
                                        value_157 = (char)s;
                                        goto LABEL_752;
                                    }
                                    value_157 = -1;
                                    text_57[66] = -1;
                                    if (value_156 == 3) {
                                        value_158 = 0;
                                        current_spooner_current_record_v1003_2 = &spooner_current_record_v1003;
                                        value_159 = 0;
                                        do {
                                            if (value_147 != value_158 && *current_spooner_current_record_v1003_2 &&
                                                *current_spooner_current_record_v1003_2 ==
                                                    *((uint32 *)current_spooner_current_record_v1003 + 1)) {
                                                ++value_159;
                                                value_157 = value_158;
                                                text_57[66] = value_158;
                                            }
                                            ++value_158;
                                            current_spooner_current_record_v1003_2 += 12;
                                        } while (value_4 != value_158);
                                        if (value_157 == -1) {
                                            text_72 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                            if (!text_72)
                                                text_72 = "AttachedTo: no entry has that InitialHandle";
                                            *((uint64 *)current_spooner_current_record_v1003 + 5) = text_72;
                                        }
                                        if (value_159 >= 2 && value_151 != 0) {
                                            text_73 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                            if (!text_73)
                                                text_73 = "TowedBy InitialHandle is ambiguous";
                                            *((uint64 *)current_spooner_current_record_v1003 + 5) = text_73;
                                        }
                                        if (value_157 != -2)
                                            goto LABEL_771;
                                    LABEL_753:
                                        value_157 = -2;
                                        if (!value_152) {
                                        LABEL_778:
                                            if (value_220 == 4) {
                                                if (value_151) {
                                                    if (AS_FLOAT(*((uint32 *)text_57 + 2) & 0x7FFFFFFF) > 12000.0 ||
                                                        AS_FLOAT(*((uint32 *)text_57 + 3) & 0x7FFFFFFF) > 12000.0 ||
                                                        (amount_1 = *((float *)text_57 + 4), amount_1 < -200.0) || amount_1 > 3000.0) {
                                                        text_75 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                                        if (!text_75)
                                                            text_75 = "the trailer position is outside the map";
                                                        *((uint64 *)current_spooner_current_record_v1003 + 5) = text_75;
                                                    }
                                                }
                                            }
                                            if (value_147 == value_157) {
                                                text_76 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                                if (!text_76)
                                                    text_76 = "attached to itself";
                                                *((uint64 *)current_spooner_current_record_v1003 + 5) = text_76;
                                            }
                                            if (value_151) {
                                                text_57[63] |= 0x20u;
                                            } else if (value_152) {
                                                text_57[63] |= 0x40u;
                                            }
                                            goto LABEL_793;
                                        }
                                    LABEL_775:
                                        text_74 = (char *)*((uint64 *)current_spooner_current_record_v1003 + 5);
                                        if (!text_74)
                                            text_74 = "AttachedToTrailer needs an explicit vehicle";
                                        *((uint64 *)current_spooner_current_record_v1003 + 5) = text_74;
                                        goto LABEL_778;
                                    }
                                }
                                text_57[64] = 0;
                                if (!value_152)
                                    goto LABEL_778;
                                goto LABEL_775;
                            }
                        LABEL_670:
                            text_59 = (char *)*((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5);
                            if (!text_59)
                                text_59 = "Relationship is only valid for a ped";
                            *((uint64 *)&spooner_current_record_v1003 + 6 * value_147 + 5) = text_59;
                            goto LABEL_673;
                        }
                        current_spooner_current_model_v1003 = (char *)spooner_current_model_v1003;
                        if (!spooner_current_model_v1003)
                            current_spooner_current_model_v1003 = "the build's car is not a vehicle";
                        spooner_current_model_v1003 = (int64)current_spooner_current_model_v1003;
                    }
                    break;
                }
                current_spooner_current_record_v1003 = (char *)&spooner_current_record_v1003 + 48 * value_147;
                if (current_spooner_current_record_v1003[26]) {
                    if (value_149 == 1)
                        goto LABEL_678;
                    goto LABEL_670;
                }
            LABEL_673:
                if (value_149 != 1 && *((uint32 *)current_spooner_current_record_v1003 + 4))
                    goto LABEL_675;
                goto LABEL_678;
            }
        LABEL_638:
            value_146 = value_1 == 4;
        LABEL_639:
            result = "no <Vehicle>";
            if (value_146)
                return "no <SpoonerPlacements>";
            return result;
        }
    }
    value_221 = arg_1;
    value_212 = arg_4;
    text_47 = *(char **)&data_a39360[10 * arg_2 + 4];
    s1 = *(void **)&data_a39360[10 * arg_2 + 2];
    n = strlen((char *)s1);
    s = text_47;
    value_101 = strlen(text_47);
    LOW32(wide_17) = 0;
    value_220 = value_1;
    AT(uint128, arg_3, 56) = 0u;
    AT(uint128, arg_3, 72) = 0u;
    AT(uint128, arg_3, 32) = 0u;
    AT(uint128, arg_3, 48) = 0u;
    *(uint128 *)arg_3 = 0u;
    AT(uint128, arg_3, 16) = 0u;
    AT(uint8, arg_3, 83) = value_1;
    if (!arg_1) {
    LABEL_873:
        text_84 = "no <Favorites>";
        if (value_220 == 2)
            text_84 = "no <Vehicle>";
        result = "no <Outfit>";
        if (value_220 != 1)
            return text_84;
        return result;
    }
    text_48 = text_88;
    value_102 = 0;
    value_103 = 0;
    value_209 = arg_3;
    value_217 = value_101 + 1;
    value_104 = arg_1;
    value_219 = (int64)&data_a39360[10 * value_1];
    value_202 = arg_3 + 32;
    value_218 = n + 2;
    text_86 = text_88 + 4;
    value_215 = n + 1;
    value_201 = arg_1 - 4;
    while (1) {
        value_105 = value_104 - value_102;
        if (value_105 >= 4 && *(uint32 *)&text_48[value_102] == 757932348) {
            value_104 = value_221;
            if (value_102 + 4 < value_221) {
                value_113 = -6 - value_102;
                value_114 = value_201 - value_102;
                text_50 = &text_86[value_102];
                do {
                    if (value_114 >= 3 && !(*(uint16 *)text_50 ^ 0x2D2D | *((uint8 *)text_50 + 2) ^ 0x3E)) {
                        value_102 = -value_113;
                        goto LABEL_497;
                    }
                    --value_113;
                    ++text_50;
                    --value_114;
                } while (value_114);
            }
            return "a comment is not closed";
        }
        value_106 = text_48[value_102];
        text_49 = &text_48[value_102];
        if (!value_103)
            break;
        value_107 = strlen(s);
        if (value_106 == 60) {
            value_108 = value_107;
            if (value_105 > value_107 + 1 && !memcmp(text_49 + 1, s, value_107)) {
                value_115 = text_49[value_108 + 1];
                if (value_115) {
                    if (value_115 <= 0x3Fu && ((1LL << value_115) & 0x4000800100002601LL) != 0) {
                        value_104 = value_221;
                        value_194 = value_217 + value_102;
                        xml_next_attribute_2 = xml_next_attribute_ad110((uint32)text_88, value_221, (uint32)&value_194, (uint32)&value_192,
                                                                        (uint32)&vector_1, (uint32)endptr, (int64)&wide_17);
                        value_116 = 0;
                        if (xml_next_attribute_2 <= 0) {
                            value_117 = value_220;
                            value_119 = 0;
                            LOW32(value_118) = 0;
                            if (xml_next_attribute_2)
                                return "an entry is not understood (hash, \"/>\")";
                        } else {
                            value_117 = value_220;
                            value_118 = 0;
                            value_119 = 0;
                            do {
                                value_120 = (int)text_88;
                                if (*(uint64 *)vector_1.m256_f32 == 7) {
                                    value_123 = 0;
                                    if (value_117 == 1) {
                                        LOW8(value_123) = (*(uint32 *)&text_88[value_192] ^ 0x69726176 |
                                                           *(uint32 *)&text_88[value_192 + 3] ^ 0x746E6169) != 0;
                                        if (!value_123) {
                                            text_52 = &value_191;
                                            do
                                                value_124 = *++text_52;
                                            while (value_124 == 32);
                                            if ((uint8)(value_124 - 48) > 9u)
                                                return "bad variant";
                                            *__error() = 0;
                                            value_125 = 10;
                                            if (*text_52 == 48 && (text_52[1] & 0xDF) == 0x58)
                                                value_125 = 16;
                                            value_118 = strtoull(text_52, buffer_1, value_125);
                                            for (jj = buffer_1[0]; *jj == 32; ++jj)
                                                ;
                                            if (*jj || *__error() || HIGH32(value_118))
                                                return "bad variant";
                                            value_120 = (int)text_88;
                                        }
                                    }
                                } else if (*(uint64 *)vector_1.m256_f32 == 4 && *(uint32 *)&text_88[value_192] == 1752392040) {
                                    value_213 = value_118;
                                    text_51 = &value_191;
                                    do
                                        value_121 = *++text_51;
                                    while (value_121 == 32);
                                    if ((uint8)(value_121 - 48) > 9u)
                                        return "bad hash";
                                    *__error() = 0;
                                    value_122 = 10;
                                    if (*text_51 == 48 && (text_51[1] & 0xDF) == 0x58)
                                        value_122 = 16;
                                    value_119 = strtoull(text_51, buffer_1, value_122);
                                    for (kk = buffer_1[0]; *kk == 32; ++kk)
                                        ;
                                    if (*kk)
                                        return "bad hash";
                                    pointer_8 = __error();
                                    value_120 = (int)text_88;
                                    if (*pointer_8 || HIGH32(value_119) != 0 && value_117 != 3)
                                        return "bad hash";
                                    value_104 = value_221;
                                    value_118 = value_213;
                                    value_116 = 1;
                                }
                                xml_next_attribute_3 =
                                    xml_next_attribute_ad110(value_120, value_104, (uint32)&value_194, (uint32)&value_192,
                                                             (uint32)&vector_1, (uint32)endptr, &wide_17);
                            } while (xml_next_attribute_3 > 0);
                            LOW8(value_116) = value_116 != 0;
                            if (xml_next_attribute_3)
                                return "an entry is not understood (hash, \"/>\")";
                        }
                        text_48 = text_88;
                        if ((uint32)wide_17 && (uint8)value_116 && value_119) {
                            value_129 = value_209;
                            value_130 = AT(uint16, value_209, 80);
                            if (AT(uint32, value_219, 32) <= (int)value_130)
                                return "too many entries";
                            value_131 = value_212;
                            value_132 = HIGH32(value_119);
                            if (value_117 != 3)
                                LOW32(value_132) = value_118;
                            *(uint32 *)(value_212 + 8 * value_130) = value_119;
                            *(uint32 *)(value_131 + 8 * value_130 + 4) = value_132;
                            AT(uint16, value_129, 80) = value_130 + 1;
                            goto LABEL_630;
                        }
                        return "an entry is not understood (hash, \"/>\")";
                    }
                }
            }
        }
        value_103 = 1;
        if (value_105 < 2)
            goto LABEL_496;
        value_109 = n;
        if (*(uint16 *)text_49 != 12092 || value_105 <= value_218)
            goto LABEL_496;
        pointer_6 = text_49 + 2;
        value_110 = memcmp(pointer_6, s1, n);
        value_104 = value_221;
        if (value_110) {
            text_48 = text_88;
            value_103 = 1;
            goto LABEL_497;
        }
        text_48 = text_88;
        value_103 = 1;
        if (*((uint8 *)pointer_6 + value_109) == 62)
            goto LABEL_878;
    LABEL_497:
        if (++value_102 >= value_104)
            goto LABEL_870;
    }
    value_111 = strlen((char *)s1);
    value_103 = 0;
    if (value_106 != 60 || value_105 <= value_111 + 1) {
    LABEL_496:
        value_104 = value_221;
        text_48 = text_88;
        goto LABEL_497;
    }
    pointer_7 = text_49 + 1;
    value_112 = value_111;
    if (memcmp(pointer_7, s1, value_111)) {
        value_104 = value_221;
        text_48 = text_88;
        value_103 = 0;
        goto LABEL_497;
    }
    value_126 = *((uint8 *)pointer_7 + value_112);
    text_48 = text_88;
    value_103 = 0;
    if (!value_126) {
        value_104 = value_221;
        goto LABEL_497;
    }
    value_104 = value_221;
    if (value_126 > 0x3Fu || ((1LL << value_126) & 0x4000800100002601LL) == 0)
        goto LABEL_497;
    value_194 = value_215 + value_102;
    xml_next_attribute_4 = xml_next_attribute_ad110((uint32)text_88, value_221, (uint32)&value_194, (uint32)&value_192, (uint32)&vector_1,
                                                    (uint32)endptr, &wide_17);
    if (xml_next_attribute_4 <= 0)
        goto LABEL_628;
    value_127 = value_209;
    value_128 = value_220;
    while (2) {
        value_133 = (int)text_88;
        if (*(uint64 *)vector_1.m256_f32 == 6) {
            if (*(uint32 *)&text_88[value_192] ^ 0x68747561 | *(uint16 *)&text_88[value_192 + 4] ^ 0x726F)
                goto LABEL_574;
            pointer_9 = (uint128 *)value_202;
        LABEL_573:
            sanitize_display_name_a64e0(pointer_9, (char *)endptr);
            value_133 = (int)text_88;
            goto LABEL_574;
        }
        if (*(uint64 *)vector_1.m256_f32 == 5) {
            value_138 = 0;
            if (value_128 != 3) {
                LOW8(value_138) = (*(uint32 *)&text_88[value_192] ^ 0x65646F6D | (uint8)text_88[value_192 + 4] ^ 0x6C) != 0;
                if (!value_138) {
                    text_54 = &value_191;
                    do
                        value_139 = *++text_54;
                    while (value_139 == 32);
                    if ((uint8)(value_139 - 48) > 9u)
                        return "bad model";
                    *__error() = 0;
                    value_140 = 10;
                    if (*text_54 == 48 && (text_54[1] & 0xDF) == 0x58)
                        value_140 = 16;
                    value_141 = strtoull(text_54, buffer_1, value_140);
                    for (mm = buffer_1[0]; *mm == 32; ++mm)
                        ;
                    if (*mm)
                        return "bad model";
                    pointer_10 = __error();
                    value_133 = (int)text_88;
                    if (*pointer_10)
                        return "bad model";
                    AT(uint64, value_127, 64) = value_141;
                }
            }
            goto LABEL_574;
        }
        if (*(uint64 *)vector_1.m256_f32 != 4)
            goto LABEL_574;
        if (*(uint32 *)&text_88[value_192] == 1701667182) {
            pointer_9 = (uint128 *)value_127;
            goto LABEL_573;
        }
        value_134 = 0;
        if (value_128 != 1 || (LOW8(value_134) = *(uint32 *)&text_88[value_192] != 1702060386, value_134)) {
            value_142 = 0;
            if (value_128 == 2) {
                LOW8(value_142) = *(uint32 *)&text_88[value_192] != 1852794222;
                if (!value_142) {
                    text_55 = &value_191;
                    do
                        value_143 = *++text_55;
                    while (value_143 == 32);
                    if ((uint8)(value_143 - 48) > 9u)
                        return "bad neon";
                    *__error() = 0;
                    value_144 = 10;
                    if (*text_55 == 48 && (text_55[1] & 0xDF) == 0x58)
                        value_144 = 16;
                    value_145 = strtoull(text_55, buffer_1, value_144);
                    for (nn = buffer_1[0]; *nn == 32; ++nn)
                        ;
                    if (*nn)
                        return "bad neon";
                    pointer_12 = __error();
                    value_133 = (int)text_88;
                    if (*pointer_12 || value_145 >= 0x100)
                        return "bad neon";
                    AT(uint8, value_127, 82) = value_145;
                }
            }
        } else {
            text_53 = &value_191;
            do
                value_135 = *++text_53;
            while (value_135 == 32);
            if ((uint8)(value_135 - 48) > 9u)
                return "bad base";
            *__error() = 0;
            value_136 = 10;
            if (*text_53 == 48 && (text_53[1] & 0xDF) == 0x58)
                value_136 = 16;
            value_137 = strtoull(text_53, buffer_1, value_136);
            for (i1 = buffer_1[0]; *i1 == 32; ++i1)
                ;
            if (*i1)
                return "bad base";
            pointer_11 = __error();
            value_133 = (int)text_88;
            if (*pointer_11 || HIGH32(value_137))
                return "bad base";
            AT(uint32, value_127, 72) = value_137;
        }
    LABEL_574:
        xml_next_attribute_4 = xml_next_attribute_ad110(value_133, value_221, (uint32)&value_194, (uint32)&value_192, (uint32)&vector_1,
                                                        (uint32)endptr, &wide_17);
        if (xml_next_attribute_4 > 0)
            continue;
        break;
    }
    value_104 = value_221;
LABEL_628:
    text_48 = text_88;
    if (xml_next_attribute_4 < 0)
        return "the root element is not understood";
    if (!(uint32)wide_17) {
    LABEL_630:
        value_103 = 1;
        value_102 = value_194 - 1;
        goto LABEL_497;
    }
    value_103 = wide_17 + 1;
LABEL_870:
    if (!value_103)
        goto LABEL_873;
    if (value_103 < 2)
        return "the root element is not closed";
LABEL_878:
    if (value_220 == 3 || AT(uint64, value_209, 64))
        return 0;
    return "no model";
}

// Hashes the current file path together with a buffer.
int64 hash_path_and_bytes_acf00(int64 arg_1, int64 arg_2) {
    uint8 current_spooner_file_path_v1003;
    int value_1, value_2;
    int64 i;
    uint8 *pointer_1;

    current_spooner_file_path_v1003 = spooner_file_path_v1003;
    value_1 = -2128831035;
    if (spooner_file_path_v1003) {
        pointer_1 = (uint8 *)&maps_data_4649431;
        do {
            value_1 = 16777619 * (value_1 ^ current_spooner_file_path_v1003);
            current_spooner_file_path_v1003 = *pointer_1++;
        } while (current_spooner_file_path_v1003);
    }
    if (arg_2) {
        for (i = 0; i != arg_2; ++i) {
            value_2 = AT(uint8, arg_1, i);
            value_1 = 16777619 * (value_1 ^ value_2);
        }
    }
    return (uint32)(value_1 == 0) + value_1;
}

// Computes a hash over a record's entries and string data.
int64 hash_spooner_record_acf60(uint32 *pointer_1) {
    int value_1, value_7, value_8, value_9, value_10;
    uint32 value_2, value_4, value_6;
    int64 value_3, value_5, result;
    char *text_1;
    char *text_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    value_1 = *pointer_1;
    value_2 = 72;
    if (*pointer_1 < 0x48u)
        value_2 = *pointer_1;
    value_3 = value_2;
    if (value_1) {
        value_4 = 0;
        value_5 = 0;
        do {
            value_6 = HIGH16(pointer_1[value_5 + 22]) + LOW16(pointer_1[value_5 + 23]);
            value_7 = value_4;
            if (value_6 < 0x801)
                value_7 = HIGH16(pointer_1[value_5 + 22]) + LOW16(pointer_1[value_5 + 23]);
            if (value_6 <= value_4)
                value_7 = value_4;
            value_5 += 24;
            value_4 = value_7;
        } while (24LL * value_2 != value_5);
    } else {
        value_7 = 0;
    }
    text_1 = (char *)pointer_1;
    text_2 = (char *)&pointer_1[24 * value_2 + 8];
    LOW32(result) = -2128831035;
    do {
        value_8 = (uint8)*text_1++;
        result = 16777619 * ((uint32)result ^ value_8);
    } while (text_1 < text_2);
    if (value_7) {
        pointer_2 = pointer_1 + 1736;
        pointer_3 = &pointer_1[value_7 + 1736];
        do {
            value_9 = *(uint8 *)pointer_2;
            pointer_2 = (uint32 *)((char *)pointer_2 + 1);
            result = 16777619 * ((uint32)result ^ value_9);
        } while (pointer_2 < pointer_3);
    }
    if (value_1) {
        pointer_4 = &pointer_1[value_3 + 3784];
        pointer_5 = pointer_1 + 3784;
        do {
            value_10 = *(uint8 *)pointer_5;
            pointer_5 = (uint32 *)((char *)pointer_5 + 1);
            result = 16777619 * ((uint32)result ^ value_10);
        } while (pointer_5 < pointer_4);
    }
    return result;
}

// Compares the header fields and names of two records.
int64 is_same_record_header_ad060(int64 arg_1, int64 arg_2) {
    int64 result;
    int value_1;

    result = 0;
    if (AT(uint8, arg_1, 83) == AT(uint8, arg_2, 83) && AT(uint64, arg_1, 64) == AT(uint64, arg_2, 64) &&
        AT(uint16, arg_1, 80) == AT(uint16, arg_2, 80) && AT(uint32, arg_1, 76) == AT(uint32, arg_2, 76)) {
        value_1 = strncmp((char *)arg_1, (char *)arg_2, 0x20u);
        result = 0;
        if (!value_1)
            return strncmp((char *)(arg_1 + 32), (char *)(arg_2 + 32), 0x20u) == 0;
    }
    return result;
}

// Sort callback ordering list entries by two names.
int compare_xml_list_entries_ad0d0(const char *text_1, const char *text_2) {
    int result;

    result = strcasecmp(text_1, text_2);
    if (!result)
        return strcasecmp(text_1 + 32, text_2 + 32);
    return result;
}

// Builds the whole XML text of a spooner map or vehicle.
int64 build_spooner_xml_ad700(void) {
    char value_1, value_2;
    int64 write_xml_attachment_2, value_3, write_xml_attachment_3, value_5, write_xml_attachment_4, current_spooner_file_kind_v1003;
    uint32 value_4;
    char *text;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;

    text = "vehicle build";
    current_spooner_file_kind_v1003 = (uint8)spooner_file_kind_v1003;
    if (spooner_file_kind_v1003 == 4)
        text = "map";
    text_12 = (char *)*((uint64 *)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003 + 1);
    text_1 = block_463cf10;
    text_2 = &xml_output_buffer_v1003[sprintf(xml_output_buffer_v1003,
                                              "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
                                              "<!-- Leonida Spooner %s (XML_COMMUNITY.md, \"Spooner maps and vehicles\"). Share it: copy "
                                              "this file into /data/leonida/xml/%s/ -->\n"
                                              "<%s version=\"1\" name=\"",
                                              text, *((char **)&data_a39360 + 5 * (uint8)spooner_file_kind_v1003), text_12)];
    while (2) {
        value_1 = *text_1;
        switch (*text_1) {
        case '"':
            text_3 = "&quot;";
            goto LABEL_5;
        case '#':
        case '$':
        case '%':
        case '\'':
        case '(':
        case ')':
        case '*':
        case '+':
        case ',':
        case '-':
        case '.':
        case '/':
        case '0':
        case '1':
        case '2':
        case '3':
        case '4':
        case '5':
        case '6':
        case '7':
        case '8':
        case '9':
        case ':':
        case ';':
        case '=':
            goto LABEL_11;
        case '&':
            text_3 = "&amp;";
            goto LABEL_5;
        case '<':
            text_3 = "&lt;";
            goto LABEL_5;
        case '>':
            text_3 = "&gt;";
        LABEL_5:
            text_2 = (char *)stpcpy(text_2, text_3);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_11:
                if ((uint8)value_1 < 0x21u)
                    value_1 = 32;
                ++text_1;
                *text_2++ = value_1;
                continue;
            }
            text_4 = (char *)stpcpy(text_2, "\" author=\"");
            text_5 = block_463cf30;
            while (2) {
                value_2 = *text_5;
                switch (*text_5) {
                case '"':
                    text_6 = text_4;
                    text_7 = "&quot;";
                    goto LABEL_16;
                case '#':
                case '$':
                case '%':
                case '\'':
                case '(':
                case ')':
                case '*':
                case '+':
                case ',':
                case '-':
                case '.':
                case '/':
                case '0':
                case '1':
                case '2':
                case '3':
                case '4':
                case '5':
                case '6':
                case '7':
                case '8':
                case '9':
                case ':':
                case ';':
                case '=':
                    goto LABEL_22;
                case '&':
                    text_6 = text_4;
                    text_7 = "&amp;";
                    goto LABEL_16;
                case '<':
                    text_6 = text_4;
                    text_7 = "&lt;";
                    goto LABEL_16;
                case '>':
                    text_6 = text_4;
                    text_7 = "&gt;";
                LABEL_16:
                    text_4 = (char *)stpcpy(text_6, text_7);
                    ++text_5;
                    continue;
                default:
                    if (*text_5) {
                    LABEL_22:
                        if ((uint8)value_2 < 0x21u)
                            value_2 = 32;
                        ++text_5;
                        *text_4++ = value_2;
                        continue;
                    }
                    text_8 = (char *)stpcpy(text_4, "\">\n");
                    if ((uint32)current_spooner_file_kind_v1003 != 4) {
                        if (!spooner_record_buffer_v1003)
                            goto LABEL_37;
                        if ((uint32)current_spooner_file_kind_v1003 == 5) {
                            write_xml_attachment_2 = write_xml_attachment_add20(text_8, 0, 5, "  ");
                            text_8 = (char *)stpcpy(write_xml_attachment_2, "  <SpoonerAttachments>\n");
                            text_9 = "    <Attachment>\n";
                            text_10 = "      ";
                            text_11 = "    </Attachment>\n";
                            if ((uint32)spooner_record_buffer_v1003 < 2)
                                goto LABEL_37;
                        } else {
                            text_9 = "    <Attachment>\n";
                            text_10 = "      ";
                            text_11 = "    </Attachment>\n";
                        LABEL_33:
                            value_3 = stpcpy(text_8, text_9);
                            write_xml_attachment_3 = write_xml_attachment_add20(value_3, 0, current_spooner_file_kind_v1003, text_10);
                            text_8 = (char *)stpcpy(write_xml_attachment_3, text_11);
                            if ((uint32)spooner_record_buffer_v1003 < 2)
                                goto LABEL_37;
                        }
                        value_4 = 1;
                        do {
                            value_5 = stpcpy(text_8, text_9);
                            write_xml_attachment_4 = write_xml_attachment_add20(value_5, value_4, current_spooner_file_kind_v1003, text_10);
                            text_8 = (char *)stpcpy(write_xml_attachment_4, text_11);
                            if (value_4 + 1 >= spooner_record_buffer_v1003)
                                break;
                        } while (value_4++ < 0x47);
                    LABEL_37:
                        if ((uint32)current_spooner_file_kind_v1003 == 5)
                            text_8 = (char *)stpcpy(text_8, "  </SpoonerAttachments>\n");
                        return (uint32)text_8 + sprintf(text_8, "</%s>\n", text_12) - (uint32)xml_output_buffer_v1003;
                    }
                    text_8 += sprintf(text_8, "  <ReferenceCoords><X>%.4f</X><Y>%.4f</Y><Z>%.4f</Z></ReferenceCoords>\n",
                                      *(float *)&maps_int_464d390, *(float *)&maps_int_464d394, *(float *)&maps_int_464d398);
                    if (spooner_record_buffer_v1003) {
                        text_9 = "  <Placement>\n";
                        text_10 = "    ";
                        text_11 = "  </Placement>\n";
                        goto LABEL_33;
                    }
                    return (uint32)text_8 + sprintf(text_8, "</%s>\n", text_12) - (uint32)xml_output_buffer_v1003;
                }
            }
        }
    }
}

// Writes one entity and its properties as XML.
char *write_xml_attachment_add20(char *text_1, uint32 arg_1, uint32 arg_2, const char *text) {
    int64 value_1, value_5, spooner_attachment_index_v1003_2, value_10, value_11, value_13, value_16, value_21, value_23, value_28,
        value_31, value_33, value_34;
    int value_2, value_3, value_4, value_12, value_15, value_17, value_18, value_19, value_24, value_27, value_29, value_30, value_32,
        value_36;
    int value_38;
    uint16 value_6;
    char value_7, value_9;
    bool value_8, value_40;
    uint32 value_14, value_20, value_35;
    uint8 value_22;
    uint64 value_25, value_26, value_37, value_39;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    int *pointer_1;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    int *pointer_2;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    int *pointer_3;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    char *text_26;
    char *text_27;
    char *text_28;
    char *text_29;
    char *text_30;
    char *text_31;
    int *pointer_4;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    char *text_38;
    char *text_39;
    int *pointer_5;
    char *text_40;

    value_37 = JOIN64(arg_1, arg_2);
    value_1 = 24LL * arg_1;
    value_2 = sprintf(text_1, "%s<ModelHash>0x%016llX</ModelHash>\n%s<Type>%u</Type>\n", text,
                      *(uint64 *)&spooner_record_buffer_v1003[value_1 + 8], text, BYTE2(spooner_record_buffer_v1003[value_1 + 23]));
    text_2 = &text_1[value_2];
    if (LOW8(spooner_record_buffer_v1003[value_1 + 26]))
        text_2 += sprintf(&text_1[value_2], "%s<HashName>%.23s</HashName>\n", text, (char *)&spooner_record_buffer_v1003[value_1 + 26]);
    text_3 = "true";
    text_4 = &text_2[sprintf(text_2, "%s<InitialHandle>%d</InitialHandle>\n", text, arg_1 + 1)];
    text_5 = "true";
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x1000000) == 0)
        text_5 = "false";
    value_3 = sprintf(text_4, "%s<%s>%s</%s>\n", text, "FrozenPos", text_5, "FrozenPos");
    text_6 = "false";
    text_7 = &text_4[value_3];
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x4000000) == 0)
        text_6 = "true";
    value_4 = sprintf(&text_4[value_3], "%s<%s>%s</%s>\n", text, "IsVisible", text_6, "IsVisible");
    text_8 = "true";
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x8000000) == 0)
        text_8 = "false";
    text_9 = &text_7[value_4 + sprintf(&text_7[value_4], "%s<%s>%s</%s>\n", text, "IsInvincible", text_8, "IsInvincible")];
    pointer_1 = &spooner_record_buffer_v1003[24 * arg_1 + 8];
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x2000000) == 0)
        text_3 = "false";
    value_5 = sprintf(text_9, "%s<%s>%s</%s>\n", text, "IsCollisionProof", text_3, "IsCollisionProof");
    value_6 = spooner_record_buffer_v1003[24 * arg_1 + 22];
    text_10 = &text_9[value_5];
    if (value_6 != 100 || BYTE2(spooner_record_buffer_v1003[24 * arg_1 + 23]) == 3)
        text_10 += sprintf(text_10, "%s<Scale>%.2f</Scale>\n", text, (double)value_6 / 100.0);
    value_7 = BYTE1(spooner_record_buffer_v1003[24 * arg_1 + 25]);
    text_11 = text;
    if (value_7)
        text_10 += sprintf(text_10, "%s<OpacityLevel>%u</OpacityLevel>\n", text, (uint8)~value_7);
    value_8 = value_37 != 5;
    if (value_37 == 5) {
        text_12 = "true";
        spooner_attachment_index_v1003_2 = 100;
        if ((maps_byte_464d384 & 1) == 0)
            text_12 = "false";
        if ((uint32)spooner_attachment_index_v1003 < 0x64)
            spooner_attachment_index_v1003_2 = (uint32)spooner_attachment_index_v1003;
        text_10 += sprintf(text_10, "%s<PlayerInvisible>%s</PlayerInvisible>\n%s<PlayerAlpha>%u</PlayerAlpha>\n", text_11, text_12, text_11,
                           spooner_attachment_index_v1003_2);
    }
    value_9 = BYTE2(spooner_record_buffer_v1003[24 * arg_1 + 23]);
    value_40 = value_37 != 5;
    if (value_9 == 2) {
        text_13 = text_11;
        text_14 =
            &text_10[sprintf(text_10, "%s<VehicleProperties neon=\"%u\">\n", text_11, BYTE1(spooner_record_buffer_v1003[24 * arg_1 + 24]))];
        if (LOW16(spooner_record_buffer_v1003[24 * arg_1 + 23])) {
            value_10 = 0;
            do {
                value_11 = HIGH16(spooner_record_buffer_v1003[24 * arg_1 + 22]);
                if ((uint32)(value_10 + value_11) >= 0x800)
                    break;
                value_12 =
                    sprintf(text_14, "%s  <Part hash=\"0x%08X\"/>\n", text_13, spooner_record_buffer_v1003[value_10 + 1736 + value_11]);
                ++value_10;
                text_14 += value_12;
            } while ((uint32)value_10 < LOW16(spooner_record_buffer_v1003[24 * arg_1 + 23]));
        }
        text_11 = text_13;
        value_13 = sprintf(text_14, "%s</VehicleProperties>\n", text_13);
        value_9 = BYTE2(spooner_record_buffer_v1003[24 * arg_1 + 23]);
        value_8 = value_37 != 5;
        text_10 = &text_14[value_13];
    }
    text_40 = text_11;
    if (value_9 == 1) {
        if (!LOW8(spooner_record_buffer_v1003[24 * arg_1 + 25]) && !spooner_record_buffer_v1003[arg_1 + 3784] &&
            (!LOW16(spooner_record_buffer_v1003[24 * arg_1 + 23]) ||
             LOW16(spooner_record_buffer_v1003[24 * arg_1 + 23]) + (uint32)HIGH16(spooner_record_buffer_v1003[24 * arg_1 + 22]) > 0x800)) {
            if (!value_8)
                return text_10;
            goto LABEL_57;
        }
        value_14 = HIGH16(spooner_record_buffer_v1003[24 * arg_1 + 22]);
        value_15 = LOW16(spooner_record_buffer_v1003[24 * arg_1 + 23]);
        value_16 = 0;
        if (value_14 < 0x801)
            value_16 = HIGH16(spooner_record_buffer_v1003[24 * arg_1 + 22]);
        if (value_15 + value_14 >= 0x801)
            value_15 = 0;
        value_38 = value_15;
        text_15 = &text_10[sprintf(text_10, "%s<PedProperties>\n", text_40, 0)];
        value_17 = spooner_record_buffer_v1003[arg_1 + 3784];
        if (value_17)
            text_15 += sprintf(text_15, "%s  <ScenarioPointType>0x%08X</ScenarioPointType>\n", text_40, value_17);
        value_18 = LOW8(spooner_record_buffer_v1003[24 * arg_1 + 25]);
        if (value_18 == 1) {
            value_19 = sprintf(text_15, "%s  <Relationship>Ally</Relationship>\n", text_40);
        } else {
            if (value_18 != 2)
                goto LABEL_41;
            value_19 = sprintf(text_15, "%s  <Relationship>Enemy</Relationship>\n", text_40);
        }
        text_15 += value_19;
    LABEL_41:
        pointer_2 = &spooner_record_buffer_v1003[value_16 + 1736];
        if ((spooner_record_buffer_v1003[24 * arg_1 + 24] & 0x1000000) != 0) {
            text_11 = text_40;
            pointer_5 = pointer_2;
            value_21 =
                sprintf(text_15, "%s  <AnimActive>true</AnimActive>\n%s  <AnimDict>0x%08X</AnimDict>\n%s  <AnimName>0x%08X</AnimName>\n",
                        text_40, text_40, *pointer_2, text_40, pointer_2[1]);
            value_22 = HIGH8(spooner_record_buffer_v1003[24 * arg_1 + 24]);
            text_16 = "true";
            text_17 = &text_15[value_21];
            if ((value_22 & 2) == 0)
                text_16 = "false";
            value_23 = (value_22 >> 2) & 3;
            if ((uint32)value_23 == 3)
                value_23 = 0;
            text_15 = &text_17[sprintf(text_17, "%s  <AnimLoop>%s</AnimLoop>\n%s  <AnimBlend>%s</AnimBlend>\n", text_40, text_16, text_40,
                                       (char *)&maps_data_b4ac98 + *((int *)&maps_data_b4ac98 + value_23))];
            value_20 = value_38 - 2;
            pointer_2 = pointer_5 + 2;
            if (value_38 - 2 <= 0)
                goto LABEL_55;
        } else {
            text_11 = text_40;
            value_20 = value_38;
            if (value_38 <= 0) {
            LABEL_55:
                value_8 = value_40;
                text_10 = &text_15[sprintf(text_15, "%s</PedProperties>\n", text_11)];
                goto LABEL_56;
            }
        }
        value_24 = sprintf(text_15, "%s  <Outfit base=\"0x%08X\">\n", text_11, *pointer_2);
        text_18 = &text_15[value_24];
        if (value_20 < 3) {
            text_20 = &text_15[value_24];
            text_19 = text_11;
        } else {
            value_25 = value_20;
            text_19 = text_11;
            value_26 = 2;
            pointer_3 = pointer_2;
            value_39 = value_25;
            do {
                value_27 = sprintf(text_18, "%s    <Item hash=\"0x%08X\" variant=\"0x%08X\"/>\n", text_19, pointer_3[value_26 - 1],
                                   pointer_3[value_26]);
                value_26 += 2LL;
                text_20 = &text_18[value_27];
                text_18 = text_20;
            } while (value_26 < value_39);
        }
        pointer_1 = &spooner_record_buffer_v1003[24 * arg_1 + 8];
        text_11 = text_19;
        text_15 = &text_20[sprintf(text_20, "%s  </Outfit>\n", text_19)];
        goto LABEL_55;
    }
LABEL_56:
    if (!value_8)
        return text_10;
LABEL_57:
    value_28 = stpcpy(text_10, text_11);
    text_21 = (char *)stpcpy(value_28, "<PositionRotation>");
    text_22 = &text_21[sprintf(text_21, "<%s>%.4f</%s>", "X", *((float *)pointer_1 + 2), "X")];
    text_23 = &text_22[sprintf(text_22, "<%s>%.4f</%s>", "Y", *(float *)&spooner_record_buffer_v1003[24 * arg_1 + 11], "Y")];
    text_24 = &text_23[sprintf(text_23, "<%s>%.4f</%s>", "Z", *(float *)&spooner_record_buffer_v1003[24 * arg_1 + 12], "Z")];
    text_25 = &text_24[sprintf(text_24, "<%s>%.4f</%s>", "Pitch", *(float *)&spooner_record_buffer_v1003[24 * arg_1 + 13], "Pitch")];
    text_26 = &text_25[sprintf(text_25, "<%s>%.4f</%s>", "Roll", *(float *)&spooner_record_buffer_v1003[24 * arg_1 + 14], "Roll")];
    text_27 = &text_26[sprintf(text_26, "<%s>%.4f</%s>", "Yaw", *(float *)&spooner_record_buffer_v1003[24 * arg_1 + 15], "Yaw")];
    text_28 = (char *)stpcpy(text_27, "</PositionRotation>\n");
    value_29 = SBYTE2(spooner_record_buffer_v1003[24 * arg_1 + 24]);
    text_29 = text_28;
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x20000000) != 0) {
        value_32 = sprintf(text_28, "%s<TowedBy>%d</TowedBy>\n", text_40, value_29 + 1);
        return &text_29[value_32];
    }
    if ((uint8)value_29 == 0xFF) {
        value_32 = sprintf(text_28, "%s<Attachment isAttached=\"false\"/>\n", text_40);
        return &text_29[value_32];
    }
    text_30 = &text_28[sprintf(text_28, "%s<Attachment isAttached=\"true\">\n%s  <AttachedTo>", text_40, text_40)];
    value_30 = BYTE2(spooner_record_buffer_v1003[24 * arg_1 + 24]);
    if (value_30 == 253) {
    LABEL_71:
        *(uint64 *)text_30 = 0x454C4349484556LL;
        value_31 = 7;
        goto LABEL_73;
    }
    if (value_30 != 254) {
        if ((uint32)value_37 != 5 || (uint8)value_30) {
            value_31 = sprintf(text_30, "%d", (char)value_30 + 1);
            goto LABEL_73;
        }
        goto LABEL_71;
    }
    strcpy(text_30, "PLAYER");
    value_31 = 6;
LABEL_73:
    value_33 = stpcpy(&text_30[value_31], "</AttachedTo>\n");
    text_31 = (char *)value_33;
    if ((spooner_record_buffer_v1003[24 * arg_1 + 23] & 0x40000000) != 0) {
        value_34 = stpcpy(value_33, text_40);
        text_31 = (char *)stpcpy(value_34, "  <AttachedToTrailer>true</AttachedToTrailer>\n");
    }
    value_35 = SBYTE2(spooner_record_buffer_v1003[24 * arg_1 + 24]);
    if (value_35 == -2 || (value_35 & 0x80u) == 0 && spooner_record_buffer_v1003[0] > value_35 &&
                              BYTE2(spooner_record_buffer_v1003[24 * value_35 + 23]) == 1) {
        pointer_4 = &spooner_record_buffer_v1003[24 * arg_1 + 8];
        value_36 = spooner_record_buffer_v1003[24 * arg_1 + 24];
        if ((uint8)value_36 >= 6u)
            LOW8(value_36) = 0;
        text_31 += sprintf(text_31, "%s  <Bone>%s</Bone>\n", text_40, (char *)maps_data_b4ac80 + maps_data_b4ac80[(uint8)value_36]);
    } else {
        pointer_4 = &spooner_record_buffer_v1003[24 * arg_1 + 8];
    }
    text_32 = "true";
    if ((*((uint8 *)pointer_4 + 63) & 0x10) == 0)
        text_32 = "false";
    text_33 = &text_31[sprintf(text_31, "%s  <CollisionWhileAttached>%s</CollisionWhileAttached>\n%s  ", text_40, text_32, text_40)];
    text_34 = &text_33[sprintf(text_33, "<%s>%.4f</%s>", "X", *((float *)pointer_4 + 8), "X")];
    text_35 = &text_34[sprintf(text_34, "<%s>%.4f</%s>", "Y", *((float *)pointer_4 + 9), "Y")];
    text_36 = &text_35[sprintf(text_35, "<%s>%.4f</%s>", "Z", *((float *)pointer_4 + 10), "Z")];
    text_37 = &text_36[sprintf(text_36, "<%s>%.4f</%s>", "Pitch", *((float *)pointer_4 + 11), "Pitch")];
    text_38 = &text_37[sprintf(text_37, "<%s>%.4f</%s>", "Roll", *((float *)pointer_4 + 12), "Roll")];
    text_39 = &text_38[sprintf(text_38, "<%s>%.4f</%s>", "Yaw", *((float *)pointer_4 + 13), "Yaw")];
    return &text_39[sprintf(text_39, "\n%s</Attachment>\n", text_40)];
}

// Checks whether another XML file in a folder already uses a name.
int64 is_xml_name_taken_ae6c0(void *pointer_1, int64 arg_1) {
    uint64 value_1, value_2;
    int value_3, value_5;
    uint32 value_4;
    void *pointer_2;
    void *pointer_3;
    char *text_1;
    char *text_2;
    char *text_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char s1[256];
    char s[208];
    char buffer_1[32];
    char buffer_2[88];
    char *text_4;

    value_4 = (uint32)pointer_1;
    snprintf(s, 0xC8u, "%s/%s", "/data/leonida/xml", *((char **)&data_a39360 + 5 * (uint32)pointer_1));
    pointer_2 = opendir(s);
    if (pointer_2) {
        pointer_3 = pointer_2;
        text_4 = (char *)arg_1;
        text_1 = (char *)readdir(pointer_2);
        if (text_1) {
            text_2 = text_1;
            do {
                text_3 = text_2 + 8;
                value_1 = strlen(text_2 + 8);
                if (text_2[8] == 46 || value_1 - 201 < 0xFFFFFFFFFFFFFF3CLL)
                    goto LABEL_6;
                if (strcasecmp(&text_3[value_1 - 4], ".xml"))
                    goto LABEL_6;
                snprintf(s1, 0x100u, "%s/%s", s, text_3);
                if (!(uint32)strcmp(s1, &spooner_file_path_v1003))
                    goto LABEL_6;
                pointer_4 = fopen(s1, "rb");
                if (pointer_4) {
                    pointer_5 = pointer_4;
                    value_2 = fread(xml_read_buffer_v1003, 1u, 0x60001u, pointer_4);
                    if (__isthreaded)
                        value_3 = ferror(pointer_5);
                    else
                        value_3 = (pointer_5[4] >> 6) & 1;
                    value_5 = value_3;
                    fclose(pointer_5);
                    if (value_2 > 0x60000 || value_5)
                        goto LABEL_6;
                    xml_read_buffer_v1003[value_2] = 0;
                } else {
                    if (*__error())
                        goto LABEL_6;
                    value_2 = 0;
                }
                if (!parse_spooner_xml_a9150(xml_read_buffer_v1003, value_2, value_4, buffer_2, &maps_data_4789db0)) {
                    if (!buffer_2[0]) {
                        snprintf(buffer_1, 0x20u, "%.*s", value_1 - 4, text_3);
                        sanitize_display_name_a64e0(buffer_2, buffer_1);
                    }
                    if (!strcasecmp(buffer_2, text_4)) {
                        closedir(pointer_3);
                        return 1;
                    }
                }
            LABEL_6:
                text_2 = (char *)readdir(pointer_3);
            } while (text_2);
        }
        closedir(pointer_3);
        return 0;
    } else {
        return (uint32) - *__error();
    }
}

// Stats the current XML file and hashes its content.
int64 hash_xml_file_ae960(struct stat *buf, int64 *pointer_1) {
    int64 result, value_1, j, value_2;
    uint64 i;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec256 vector_1, vector_2;
    uint32 *pointer_2;
    uint32 *pointer_3;
    int64 *pointer_4;
    struct stat *pointer_5;
    uint8 ptr_[4096];
    uint8 buffer_1[24];
    int64 *pointer_6;
    struct stat *pointer_7;

    if (lstat(&spooner_file_path_v1003, buf))
        return (uint32) - *__error();
    result = 4294967274LL;
    if (*((int16 *)buf + 4) <= -28673) {
        pointer_2 = fopen(&spooner_file_path_v1003, "rb");
        if (pointer_2) {
            pointer_3 = pointer_2;
            pointer_7 = buf;
            pointer_6 = pointer_1;
            value_1 = 0xCBF29CE484222325LL;
            for (i = fread(ptr_, 1u, 0x1000u, pointer_2); i; i = fread(ptr_, 1u, 0x1000u, pointer_3)) {
                for (j = 0; j != i; ++j) {
                    value_2 = (uint8)ptr_[j];
                    value_1 = 0x100000001B3LL * (value_2 ^ value_1);
                }
            }
            pointer_4 = pointer_6;
            pointer_5 = pointer_7;
            if (__isthreaded)
                value_3 = ferror(pointer_3);
            else
                value_3 = (pointer_3[4] >> 6) & 1;
            fclose(pointer_3);
            result = 4294967291LL;
            if (value_3)
                return result;
            if (!lstat(&spooner_file_path_v1003, &vector_1)) {
                result = 4294967226LL;
                if (LOW_INT16(vector_1.m256_f32[2]) <= -28673 && *(uint64 *)pointer_5 == *(uint64 *)vector_1.m256_f32 &&
                    *((uint64 *)pointer_5 + 9) == *((uint64 *)&wide_7 + 1)) {
                    wide_2 = *(uint128 *)&vector_1.m256_f32[4];
                    wide_1 = *(uint128 *)vector_1.m256_f32;
                    wide_4 = *(uint128 *)&vector_2.m256_f32[4];
                    wide_3 = *(uint128 *)vector_2.m256_f32;
                    wide_6 = *(uint128 *)buffer_1;
                    wide_5 = wide_7;
                    result = 0;
                    *(uint128 *)((char *)pointer_5 + 88) = *(uint128 *)&buffer_1[8];
                    *((uint128 *)pointer_5 + 4) = wide_5;
                    *((uint128 *)pointer_5 + 5) = wide_6;
                    *((uint128 *)pointer_5 + 2) = wide_3;
                    *((uint128 *)pointer_5 + 3) = wide_4;
                    *(uint128 *)pointer_5 = wide_1;
                    *((uint128 *)pointer_5 + 1) = wide_2;
                    *pointer_4 = value_1;
                }
                return result;
            }
        }
        return (uint32) - *__error();
    }
    return result;
}

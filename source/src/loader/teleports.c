// ============================================================================
//  Teleports
//  Saves, loads and lists teleport locations in XML files.
//
//  In this file:
//    Menu Requests                                2
//    Loading Locations                            3
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Menu Requests
// ============================================================================

extern Vec256 ymmword_3812218;
extern Vec256 ymmword_3812238;

// Lists, saves and deletes saved locations in XML files for the menu.
int64 handle_teleport_request(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, teleport_xml_2, value_6, value_7, value_8, value_9, teleport_xml_4, value_10, value_13, value_19, value_31,
        value_32, value_33;
    int64 value_36;
    int xml_file, value_3, value_4, xml_file_2, xml_file_3, teleport_xml, value_5, game_memory, game_memory_direct, teleport_folder,
        teleport_xml_3, value_11, value_18, value_26;
    int teleport_xml_5, value_34, value_35, value_37;
    uint32 current_teleport_folder;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    char value_12, value_22, value_27, value_28;
    uint64 value_14, value_15, value_16, value_17, value_20, value_21, value_23, value_24, value_25, value_29, value_30;
    Vec256 ptr_;
    int *pointer_2;
    char *text_1;
    float *pointer_3;
    void *pointer_4;
    void *pointer_5;
    float *pointer_6;
    char *text_2;
    uint32 buffer_1[3];
    char s2[32];
    char s[31];
    char buffer_2[4];
    char buffer_3[4];
    uint8 buffer_4[12];
    uint8 buffer_5[4];

    value_1 = arg_1;
    value_37 = (int)pointer_1;
    value_2 = (uint32)arg_2;
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    xml_file = read_xml_file("/data/leonida/xml/teleports.xml", &teleports_data_3816320, &value_29);
    value_35 = 0;
    value_34 = 0;
    if (xml_file == -2) {
        value_4 = value_37;
        goto LABEL_15;
    }
    value_33 = value_2;
    if (!xml_file) {
        value_32 = arg_3;
        value_36 = arg_1;
        snprintf(teleport_migrated_path, 0x100u, "%s.migrated", "/data/leonida/xml/teleports.xml");
        if (!stat(teleport_migrated_path, &ptr_) || *__error() != 2) {
            value_3 = 2;
            while (1) {
                snprintf(teleport_migrated_path, 0x100u, "%s.migrated%d", "/data/leonida/xml/teleports.xml", value_3);
                if (stat(teleport_migrated_path, &ptr_)) {
                    if (*__error() == 2)
                        break;
                }
                if (++value_3 == 100) {
                    value_1 = value_36;
                    arg_3 = value_32;
                    value_4 = value_37;
                    xml_file = -17;
                    goto LABEL_18;
                }
            }
        }
        if (!rename("/data/leonida/xml/teleports.xml", teleport_migrated_path)) {
            text_1 = (char *)&teleports_data_3826330;
            teleport_xml = parse_teleport_xml((uint32)&teleports_data_3816320, value_29, (uint32)&teleports_data_3826330, 200,
                                              (uint32)&value_34, (uint32)&value_35, (int64)buffer_5, 0, (int64)buffer_4);
            value_1 = value_36;
            if (teleport_xml <= 0) {
                xml_file_3 = 0;
            } else {
                teleport_xml_2 = (uint32)teleport_xml;
                xml_file_3 = 0;
                do {
                    xml_file_3 += save_teleport_location(text_1, buffer_1) == 0;
                    text_1 += 80;
                    --teleport_xml_2;
                } while (teleport_xml_2);
            }
            xml_file_2 = value_34;
            xml_file = value_35;
            arg_3 = value_32;
            value_4 = value_37;
            goto LABEL_25;
        }
        pointer_2 = __error();
        value_1 = value_36;
        arg_3 = value_32;
        value_2 = value_33;
        xml_file = -*pointer_2;
    }
    value_4 = value_37;
    if (xml_file == 1) {
    LABEL_15:
        if (value_4 == 10)
            goto LABEL_27;
        goto LABEL_35;
    }
    xml_file_2 = xml_file;
    xml_file_3 = xml_file;
    if (xml_file) {
    LABEL_18:
        log_printf("helper: /data/leonida/xml/teleports.xml not moved into /data/leonida/xml/teleports/: errno %d", -xml_file);
        goto LABEL_26;
    }
LABEL_25:
    log_printf("helper: /data/leonida/xml/teleports.xml: %d of %d locations moved into /data/leonida/xml/teleports/ (%d not understood), "
               "the old file kept as %s",
               xml_file_3, xml_file_2, xml_file, teleport_migrated_path);
LABEL_26:
    value_2 = value_33;
    if (value_4 == 10)
        goto LABEL_27;
LABEL_35:
    if (is_direct_memory_access_enabled)
        game_memory = copy_game_memory_direct(value_1 + 16, buffer_1, 0x50u, 0);
    else
        game_memory = read_game_memory((void *)pid, (int)value_1 + 16, buffer_1, 80);
    current_teleport_folder = -5;
    if (game_memory)
        return current_teleport_folder;
    if (value_4 != 11) {
        value_27 = 0;
        s2[31] = 0;
        teleport_folder = ((int64 (*)())load_teleport_folder)(0, teleport_migrated_path);
        if (teleport_folder <= 0) {
            if (!teleport_folder)
                goto LABEL_124;
        } else {
            teleport_folder = read_xml_file(teleport_migrated_path, teleport_xml_text, &value_29);
            if (!teleport_folder) {
                value_33 = value_2;
                value_32 = arg_3;
                value_30 = value_29;
                teleport_xml_3 =
                    parse_teleport_xml((uint32)teleport_xml_text, value_29, (uint32)&teleports_data_384e050, 200, (uint32)buffer_5,
                                       (uint32)&value_28, (int64)buffer_2, (int64)&teleport_entry_flags, (int64)&ptr_);
                if (teleport_xml_3 > 0) {
                    value_36 = value_1;
                    teleport_xml_4 = (uint32)teleport_xml_3;
                    text_2 = s1;
                    value_10 = 0;
                    teleport_xml_5 = teleport_xml_3;
                    amount_9 = *(float *)buffer_1;
                    amount_10 = *(float *)&buffer_1[1];
                    amount_11 = *(float *)&buffer_1[2];
                    do {
                        if (!strncmp(text_2 - 32, s2, 0x20u) && !strncmp(text_2, s, 0x20u) && *((float *)text_2 - 12) == amount_9 &&
                            *((float *)text_2 - 11) == amount_10 && *((float *)text_2 - 10) == amount_11) {
                            value_1 = value_36;
                            value_4 = value_37;
                            teleport_xml_3 = teleport_xml_5;
                            goto LABEL_97;
                        }
                        ++value_10;
                        text_2 += 80;
                    } while (teleport_xml_4 != value_10);
                    value_1 = value_36;
                    value_4 = value_37;
                    arg_3 = value_32;
                    current_teleport_folder = -3;
                LABEL_123:
                    if (current_teleport_folder == -3)
                        goto LABEL_124;
                    goto LABEL_89;
                }
                LOW32(value_10) = 0;
            LABEL_97:
                current_teleport_folder = -3;
                if ((uint32)value_10 == teleport_xml_3)
                    goto LABEL_122;
                value_12 = 1;
                value_13 = 16LL * (uint32)value_10;
                value_14 = *(uint64 *)((char *)&teleport_entry_flags + value_13);
                value_15 = *(uint64 *)((char *)&teleport_entry_flags + value_13 + 8);
                if (value_14) {
                    value_16 = value_30;
                    value_17 = *(uint64 *)((char *)&teleport_entry_flags + value_13);
                    do {
                        value_18 = teleport_xml_text[value_17 - 1];
                        if (value_18 != 32 && value_18 != 9) {
                            value_12 = 0;
                            goto LABEL_106;
                        }
                        --value_17;
                    } while (value_17);
                    value_17 = 0;
                } else {
                    value_16 = value_30;
                    value_17 = 0;
                }
            LABEL_106:
                if (value_15 >= value_16) {
                    value_22 = 0;
                    value_20 = value_15;
                } else {
                    value_19 = 0x100002200LL;
                    value_20 = value_15;
                    while (1) {
                        value_21 = teleport_xml_text[value_20];
                        if (value_21 > 0x20 || !_bittest64(&value_19, value_21))
                            break;
                        if (value_16 == ++value_20) {
                            value_22 = 0;
                            value_20 = value_16;
                            goto LABEL_114;
                        }
                    }
                    value_22 = 1;
                }
            LABEL_114:
                if ((value_12 || teleport_xml_text[value_17 - 1] == 10) && (!value_22 || teleport_xml_text[value_20] == 10)) {
                    value_23 = value_20 + 1;
                    value_14 = value_17;
                    if (!value_22)
                        value_23 = value_16;
                    value_15 = value_23;
                }
                current_teleport_folder = -27;
                value_24 = value_16 + value_14 - value_15;
                if (value_24 >= 0x10002) {
                LABEL_122:
                    arg_3 = value_32;
                    goto LABEL_123;
                }
                value_36 = value_1;
                value_25 = value_14;
                memcpy(&teleport_xml_rewrite, teleport_xml_text, value_14);
                memcpy((char *)&teleport_xml_rewrite + value_25, &teleport_xml_text[value_15], value_30 - value_15);
                parse_teleport_xml((uint32)&teleport_xml_rewrite, value_24, 0, 0, (uint32)&value_31, (uint32)&value_31 + 4, buffer_3, 0,
                                   buffer_4);
                if (!value_31) {
                    value_26 = remove(teleport_migrated_path);
                    value_1 = value_36;
                    arg_3 = value_32;
                    value_4 = value_37;
                    if (!value_26)
                        goto LABEL_90;
                    current_teleport_folder = -*__error();
                    goto LABEL_123;
                }
                teleport_folder = write_file_atomically(teleport_migrated_path, &teleport_xml_rewrite, value_24);
                value_1 = value_36;
                arg_3 = value_32;
                value_4 = value_37;
            }
        }
        current_teleport_folder = teleport_folder;
        if (teleport_folder != -3) {
        LABEL_89:
            if (current_teleport_folder)
                goto LABEL_91;
        LABEL_90:
            log_printf("helper: saved location deleted from %s", teleport_migrated_path);
            goto LABEL_27;
        }
    LABEL_124:
        log_line("helper: /data/leonida/xml/teleports: that location is not in the folder any more (FTP edit?): Reload folder");
        return (uint32)-3;
    }
    if (AS_FLOAT(LOW32(amount_8) & 0x7FFFFFFF) <= 7.0) {
        amount_8 = amount_8 * 57.29578;
        if (amount_8 >= 0.0)
            goto LABEL_84;
        amount_1 = amount_8 + 360.0;
    } else {
        amount_1 = 1000000000.0;
    }
    amount_8 = amount_1;
LABEL_84:
    current_teleport_folder = save_teleport_location(buffer_1, teleport_migrated_path);
    if (!current_teleport_folder) {
        log_printf("helper: saved location written: %s", teleport_migrated_path);
        if (*(uint64 *)s != 0x6E776F6E6B6E75LL) {
            value_11 = strlen(s);
            write_file_atomically("/data/leonida/config/teleport_author.txt", s, value_11);
        }
    LABEL_27:
        current_teleport_folder = ((int64 (*)())load_teleport_folder)(&teleports_data_3812268, teleport_migrated_path);
        if ((current_teleport_folder & 0x80000000) != 0)
            return current_teleport_folder;
        value_5 = value_34;
        teleport_list_box[0] = 826753356;
        teleports_int_381220c = current_teleport_folder;
        teleports_int_3812210 = value_35;
        teleports_int_3812214 = value_34;
        if (value_35)
            log_printf("helper: /data/leonida/xml/teleports: %d file(s) skipped or with a bad <Location>, the first: %s", value_35,
                       teleports_data_38161f0);
        if (value_5 > (int)current_teleport_folder)
            log_printf("helper: /data/leonida/xml/teleports: %d locations, the menu lists %d", value_5, current_teleport_folder);
        if (!current_teleport_folder)
            goto LABEL_59;
        if (current_teleport_folder >= 8) {
            vector_1.m128_i32[0] = 1315859240;
            vector_1.m128_i32[1] = 1315859240;
            vector_1.m128_i32[2] = 1315859240;
            vector_1.m128_i32[3] = 1315859240;
            pointer_3 = (float *)&teleports_data_38124a4;
            value_6 = current_teleport_folder & 0x7FFFFFF8;
            value_7 = value_6;
            do {
                vector_2.m128_f32[0] = *(pointer_3 - 140);
                if (vector_2.m128_f32[0] != 1000000000.0)
                    *(pointer_3 - 140) = vector_2.m128_f32[0] * 0.017453291;
                amount_2 = *(pointer_3 - 60);
                amount_3 = *(pointer_3 - 40);
                amount_4 = *(pointer_3 - 100);
                amount_5 = *(pointer_3 - 20);
                amount_6 = *(pointer_3 - 80);
                amount_7 = *pointer_3;
                vector_3.m128_f32[0] = amount_2;
                vector_3.m128_f32[1] = amount_3;
                vector_2.m128_f32[1] = *(pointer_3 - 120);
                vector_3.m128_f32[2] = amount_5;
                vector_2.m128_f32[2] = amount_4;
                vector_3.m128_f32[3] = *pointer_3;
                vector_2.m128_f32[3] = amount_6;
                if ((v_cmpneqps(vector_2, vector_1).m128_i8[4] & 1) != 0)
                    *(pointer_3 - 120) = *(pointer_3 - 120) * 0.017453291;
                if ((v_cmpneqps(vector_2, vector_1).m128_i8[8] & 1) != 0) {
                    *(pointer_3 - 100) = amount_4 * 0.017453291;
                    *(pointer_3 - 80) = amount_6 * 0.017453291;
                }
                if ((v_cmpneqss(vector_3, (Vec128)0x4E6E6B28u).m128_u8[0] & 1) != 0)
                    *(pointer_3 - 60) = amount_2 * 0.017453291;
                vector_4 = v_cmpneqps(vector_3, vector_1);
                if ((vector_4.m128_i8[4] & 1) != 0)
                    *(pointer_3 - 40) = amount_3 * 0.017453291;
                if ((vector_4.m128_i8[8] & 1) != 0)
                    *(pointer_3 - 20) = amount_5 * 0.017453291;
                if ((vector_4.m128_i8[12] & 1) != 0)
                    *pointer_3 = amount_7 * 0.017453291;
                pointer_3 += 160;
                value_7 -= 8;
            } while (value_7);
            if ((uint32)value_6 == current_teleport_folder)
                goto LABEL_59;
        } else {
            value_6 = 0;
        }
        value_9 = current_teleport_folder - value_6;
        pointer_6 = (float *)&teleport_list_box[20 * value_6 + 27];
        do {
            if (*pointer_6 != 1000000000.0)
                *pointer_6 = *pointer_6 * 0.017453291;
            pointer_6 += 20;
            --value_9;
        } while (value_9);
    LABEL_59:
        data_3812258 = 0u;
        *(uint128 *)ymmword_3812238.m256_f32 = 0u;
        *(uint128 *)&ymmword_3812238.m256_f32[4] = 0u;
        *(uint128 *)ymmword_3812218.m256_f32 = 0u;
        *(uint128 *)&ymmword_3812218.m256_f32[4] = 0u;
        pointer_4 = fopen("/data/leonida/config/teleport_author.txt", "rb");
        if (pointer_4) {
            pointer_5 = pointer_4;
            memset(&ptr_, 0, sizeof(ptr_));
            fread(&ptr_, 1u, 0x1Fu, pointer_4);
            fclose(pointer_5);
            ((uint64 (*)())sanitize_display_name)(&ymmword_3812238.m256_f32[4], &ptr_, 0.0);
        }
        value_8 = (uint32)(80 * teleports_int_381220c + 96);
        *(uint32 *)arg_3 = value_8;
        if (is_direct_memory_access_enabled)
            game_memory_direct = copy_game_memory_direct(value_1, teleport_list_box, value_8, 1);
        else
            game_memory_direct = write_game_memory((void *)pid, value_1, teleport_list_box, value_8);
        return 5 * (uint32)(game_memory_direct == 0) - 5;
    }
LABEL_91:
    if (current_teleport_folder != -3) {
        if (current_teleport_folder == -33)
            log_line("helper: /data/leonida/xml/teleports: position outside the map: not saved");
        log_printf("helper: /data/leonida/xml/teleports op %u: errno %d (%s)", value_4, -current_teleport_folder, teleport_migrated_path);
    }
    return current_teleport_folder;
}

// Writes one saved location as a new XML file.
int64 save_teleport_location(void *pointer_1, int64 arg_1) {
    int value_1, teleport_folder, value_3, value_6, value_7, strcmp_2, value_9, current_teleport_folder_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 result, current_teleport_folder, value_8;
    float amount_1, amount_2;
    bool value_2;
    char value_4, value_5;
    Vec256 vector_1;
    char *text_1;
    uint64 *pointer_2;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text;
    char *text_6;
    char *text_7;
    char *text_8;
    float *pointer_3;
    char *text_9;
    char *text_10;
    char *text_11;
    char dest[904];
    char buf[168];
    char buffer_1[48];
    float *pointer_4;
    char *s;

    value_1 = *(uint32 *)pointer_1;
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    result = 4294967263LL;
    s = (char *)arg_1;
    if (AS_FLOAT(value_1 & 0x7FFFFFFF) > 12000.0)
        return result;
    if (AS_FLOAT(*((uint32 *)pointer_1 + 1) & 0x7FFFFFFF) > 12000.0)
        return result;
    amount_1 = *((float *)pointer_1 + 2);
    if (amount_1 < -200.0 || amount_1 > 3000.0)
        return result;
    wide_3 = *((uint128 *)pointer_1 + 2);
    wide_2 = *((uint128 *)pointer_1 + 1);
    text_1 = (char *)pointer_1 + 16;
    wide_5 = wide_1;
    *(uint128 *)vector_1.m256_f32 = wide_2;
    *(uint128 *)&vector_1.m256_f32[4] = wide_3;
    HIGH8(vector_1.m256_f32[7]) = 0;
    ((uint64 (*)())sanitize_display_name)((char *)pointer_1 + 16, &vector_1, *(double *)&wide_2);
    wide_4 = *((uint128 *)pointer_1 + 4);
    pointer_2 = (char *)pointer_1 + 48;
    *(uint128 *)vector_1.m256_f32 = *((uint128 *)pointer_1 + 3);
    *(uint128 *)&vector_1.m256_f32[4] = wide_4;
    HIGH8(vector_1.m256_f32[7]) = 0;
    ((uint64 (*)())sanitize_display_name)((char *)pointer_1 + 48, &vector_1, *(double *)vector_1.m256_f32);
    value_2 = *((uint8 *)pointer_1 + 48) == 0;
    pointer_4 = (float *)pointer_1;
    if (value_2)
        *pointer_2 = 0x6E776F6E6B6E75LL;
    if (!*text_1) {
        teleport_folder = ((int64 (*)())load_teleport_folder)(&teleports_data_382a1b0, s);
        value_2 = *text_1 == 0;
        current_teleport_folder_2 = teleport_folder;
        if (value_2) {
            current_teleport_folder = current_teleport_folder_2;
            value_7 = 1;
            do {
                snprintf((char *)&vector_1, 0x20u, "Location %d", value_7);
                if (current_teleport_folder_2 <= 0)
                    goto LABEL_43;
                value_9 = value_7;
                value_8 = 1;
                text_11 = teleports_byte_382a1c0;
                do {
                    strcmp_2 = strcmp(text_11, &vector_1);
                    if (value_8 >= current_teleport_folder)
                        break;
                    text_11 += 80;
                    ++value_8;
                } while (strcmp_2);
                value_7 = value_9;
                if (strcmp_2)
                LABEL_43:
                    strcpy(text_1, (char *)&vector_1);
                ++value_7;
            } while (!*text_1);
        }
    }
    make_safe_file_name(&buf[120], text_1, "Location");
    make_safe_file_name(buffer_1, pointer_2, "unknown");
    text_2 = s;
    snprintf(s, 0x100u, "%s/%s_by_%s.xml", "/data/leonida/xml/teleports", &buf[120], buffer_1);
    if (!stat(text_2, buf) || *__error() != 2) {
        text_3 = s;
        value_3 = 2;
        while (1) {
            snprintf(text_3, 0x100u, "%s/%s_by_%s (%d).xml", "/data/leonida/xml/teleports", &buf[120], buffer_1, value_3);
            if (stat(text_3, buf)) {
                if (*__error() == 2)
                    break;
            }
            if (++value_3 == 100)
                return 4294967279LL;
        }
    }
    text_4 = (char *)stpcpy(
        dest, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
              "<!-- Leonida saved location (XML_TELEPORTS.md). Share it: copy this file into /data/leonida/xml/teleports/ -->\n"
              "<Teleports version=\"2\">\n"
              "  <Location name=\"");
    while (2) {
        value_4 = *text_1;
        switch (*text_1) {
        case '"':
            text_5 = text_4;
            text = "&quot;";
            goto LABEL_17;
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
            goto LABEL_23;
        case '&':
            text_5 = text_4;
            text = "&amp;";
            goto LABEL_17;
        case '<':
            text_5 = text_4;
            text = "&lt;";
            goto LABEL_17;
        case '>':
            text_5 = text_4;
            text = "&gt;";
        LABEL_17:
            text_4 = (char *)stpcpy(text_5, text);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_23:
                if ((uint8)value_4 < 0x21u)
                    value_4 = 32;
                ++text_1;
                *text_4++ = value_4;
                continue;
            }
            text_6 = (char *)stpcpy(text_4, "\" author=\"");
            while (2) {
                value_5 = *(uint8 *)pointer_2;
                switch (*(uint8 *)pointer_2) {
                case '"':
                    text_7 = text_6;
                    text_8 = "&quot;";
                    goto LABEL_28;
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
                    goto LABEL_34;
                case '&':
                    text_7 = text_6;
                    text_8 = "&amp;";
                    goto LABEL_28;
                case '<':
                    text_7 = text_6;
                    text_8 = "&lt;";
                    goto LABEL_28;
                case '>':
                    text_7 = text_6;
                    text_8 = "&gt;";
                LABEL_28:
                    text_6 = (char *)stpcpy(text_7, text_8);
                    pointer_2 = (uint64 *)((char *)pointer_2 + 1);
                    continue;
                default:
                    if (*(uint8 *)pointer_2) {
                    LABEL_34:
                        if ((uint8)value_5 < 0x21u)
                            value_5 = 32;
                        pointer_2 = (uint64 *)((char *)pointer_2 + 1);
                        *text_6++ = value_5;
                        continue;
                    }
                    pointer_3 = pointer_4;
                    text_9 = text_6;
                    value_6 = snprintf(text_6, 0x60u, "\" x=\"%.2f\" y=\"%.2f\" z=\"%.2f\"", *pointer_4, pointer_4[1], pointer_4[2]);
                    amount_2 = pointer_3[3];
                    text_10 = &text_9[value_6];
                    if (AS_FLOAT(LOW32(amount_2) & wide_5) <= 360.0)
                        text_10 += snprintf(&text_9[value_6], 0x20u, " heading=\"%.1f\"", amount_2);
                    stpcpy(text_10, "/>\n</Teleports>\n");
                    return ((int64 (*)())write_file_atomically)(s, dest);
                }
            }
        }
    }
}

// ============================================================================
//  Loading Locations
// ============================================================================

// Reads every XML file in the teleports folder and sorts the locations.
int64 load_teleport_folder(char *base, int arg_1, uint32 *pointer_1, int *pointer_2, char *text_1, int64 arg_2, char *s) {
    int value_1, value_2, xml_file, value_4, value_5, value_9, value_10, value_11, teleport_xml_2, value_12;
    uint64 value_3;
    bool value_6;
    int64 teleport_xml, value_7, result, value_8, value_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    DIR *pointer_3;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text;
    char *text_6;
    char *text_7;
    char buffer_1[12];
    char buffer_2[4];
    char *s2;
    char *text_8;
    uint32 *pointer_4;
    int *pointer_5;
    char *text_9;
    DIR *dirp;

    value_13 = arg_2;
    value_11 = arg_1;
    pointer_3 = (DIR *)opendir("/data/leonida/xml/teleports");
    *pointer_2 = 0;
    pointer_5 = pointer_2;
    pointer_4 = pointer_1;
    *pointer_1 = 0;
    if (text_1)
        *text_1 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    text_9 = text_1;
    dirp = pointer_3;
    text_2 = (char *)readdir(pointer_3);
    value_1 = 0;
    if (text_2) {
        text_3 = text_2;
        value_1 = 0;
        value_2 = 0;
        s2 = (char *)(value_13 + 16);
        text_8 = (char *)(value_13 + 48);
        while (value_2 != 2000) {
            text_4 = text_3 + 8;
            value_3 = strlen(text_3 + 8);
            if (text_3[8] != 46 && value_3 - 201 >= 0xFFFFFFFFFFFFFF3CLL && !strcasecmp(&text_4[value_3 - 4], ".xml")) {
                teleport_xml_2 = 0;
                snprintf(s, 0x100u, "%s/%s", "/data/leonida/xml/teleports", text_4);
                xml_file = read_xml_file(s, &teleports_data_3852b50, &value_8);
                value_4 = 0;
                value_12 = 0;
                if (xml_file ||
                    (teleport_xml_2 = parse_teleport_xml((uint32)&teleports_data_3852b50, value_8, (uint32)&teleports_data_3862b60, 200,
                                                         (uint32)&value_9, (uint32)&value_10, (int64)buffer_2, 0, (int64)buffer_1),
                     value_4 = value_10, value_12 = value_9, value_9 == 0 || value_10 != 0)) {
                    text_5 = text_9;
                    value_5 = *pointer_5;
                    value_6 = text_9 == 0;
                    ++*pointer_5;
                    if (!value_6 && value_5 == 0) {
                        text = "not readable";
                        text_6 = "a <Location> not understood";
                        if (xml_file == -27)
                            text = "over 64 KB";
                        if (!value_4)
                            text_6 = "no <Location>";
                        if (xml_file)
                            text_6 = text;
                        snprintf(text_5, 0x12Cu, "%s: %s", text_4, text_6);
                    }
                }
                if (teleport_xml_2 > 0) {
                    teleport_xml = (uint32)teleport_xml_2;
                    text_7 = teleports_byte_3862b90;
                    while (!value_13 || strncmp(text_7 - 32, s2, 0x20u) || strncmp(text_7, text_8, 0x20u) ||
                           *((float *)text_7 - 12) != *(float *)value_13 || *((float *)text_7 - 11) != AT(float, value_13, 4) ||
                           *((float *)text_7 - 10) != AT(float, value_13, 8)) {
                        if (value_1 < value_11) {
                            wide_2 = *((uint128 *)text_7 - 2);
                            wide_1 = *((uint128 *)text_7 - 3);
                            wide_4 = *(uint128 *)text_7;
                            wide_3 = *((uint128 *)text_7 - 1);
                            wide_5 = *((uint128 *)text_7 + 1);
                            value_7 = value_1++;
                            value_7 *= 80;
                            *(uint128 *)&base[value_7 + 48] = *(uint128 *)text_7;
                            *(uint128 *)&base[value_7 + 64] = wide_5;
                            *(uint128 *)&base[value_7 + 32] = wide_3;
                            *(uint128 *)&base[value_7 + 48] = wide_4;
                            *(uint128 *)&base[value_7] = wide_1;
                            *(uint128 *)&base[value_7 + 16] = wide_2;
                        }
                        text_7 += 80;
                        if (!--teleport_xml)
                            goto LABEL_6;
                    }
                    closedir(dirp);
                    return 1;
                }
            LABEL_6:
                *pointer_4 += value_12;
            }
            ++value_2;
            text_3 = (char *)readdir(dirp);
            if (!text_3)
                break;
        }
    }
    closedir(dirp);
    result = 0;
    if (!value_13) {
        qsort(base, value_1, 0x50u, compare_teleport_entries);
        return (uint32)value_1;
    }
    return result;
}

// Parses Location entries from a teleport XML text.
int64 parse_teleport_xml(int64 arg_1, uint64 arg_2, int64 arg_3, int arg_4, uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3,
                         int64 arg_5, uint64 *pointer_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19;
    uint64 value_1, value_4, value_5, value_6, value_7, value_8, value_10, value_11, value_12, value_14, value_15, value_17, value_19,
        value_24;
    uint64 value_31, value_33, value_36, value_37, value_43, value_48, value_51, value_52, value_54;
    uint32 value_2;
    int64 value_3, value_16, value_20, value_23, value_38, value_39, value_40, value_41, value_42, value_44, value_45, value_46, value_49,
        value_55;
    int64 value_56, value_57, value_58, value_59, value_60;
    char value_9, value_13, value_22, value_26, value_28, value_29, value_30;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_9, vector_10, vector_11, vector_12, vector_18, vector_19, vector_20, vector_21,
        vector_22;
    int value_18, value_21, value_25, value_27, value_34, value_47, value_50, value_53;
    bool value_32;
    uint32 value_35;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_13, vector_14, vector_15, vector_16, vector_17;
    Vec256 vector_23, vector_24, vector_25;
    uint64 *pointer_5;
    uint64 *pointer_6;
    char *text_1;
    Vec256 *pointer_7;
    char *text_2;
    char *text_3;
    char *text_4;
    uint32 *pointer_8;
    uint32 *pointer_9;
    char *endptr;
    char nptr[328];

    pointer_5 = pointer_4;
    *pointer_3 = 0;
    *pointer_2 = 0;
    *pointer_1 = 0;
    *pointer_4 = arg_2;
    if (arg_2) {
        LOW32(wide_1) = 0x7FFFFFFF;
        DWORD1(wide_1) = 0x7FFFFFFF;
        DWORD2(wide_1) = 0x7FFFFFFF;
        HIGH32(wide_1) = 0x7FFFFFFF;
        LOW32(wide_2) = 1;
        DWORD1(wide_2) = 1;
        DWORD2(wide_2) = 1;
        HIGH32(wide_2) = 1;
        LOW32(wide_3) = 1;
        DWORD1(wide_3) = 1;
        DWORD2(wide_3) = 1;
        HIGH32(wide_3) = 1;
        LOW32(wide_4) = 1;
        DWORD1(wide_4) = 1;
        DWORD2(wide_4) = 1;
        HIGH32(wide_4) = 1;
        value_55 = arg_3;
        value_1 = 0;
        value_2 = 0;
        value_53 = arg_4;
        value_60 = arg_2 - 4;
        value_3 = -(int64)arg_2;
        value_57 = arg_2 - 1;
        value_56 = arg_1 + 1;
        value_58 = arg_1 - 8;
        value_59 = arg_1 - 4;
        while (1) {
            value_4 = arg_2 - value_1;
            if (arg_2 - value_1 < 4)
                break;
            if (AT(uint32, arg_1, value_1) == 757932348) {
                value_5 = value_1 + 4;
                value_6 = arg_2;
                if (value_1 + 4 < arg_2) {
                    value_7 = value_60 - value_1;
                    do {
                        if (value_7 >= 3 && !(AT(uint16, arg_1, value_5) ^ 0x2D2D | *(uint8 *)(arg_1 + value_5 + 2) ^ 0x3E)) {
                            value_6 = value_5;
                            goto LABEL_95;
                        }
                        ++value_5;
                        --value_7;
                    } while (value_5 + value_3);
                    value_6 = arg_2;
                }
            LABEL_95:
                value_1 = value_6 + 3;
                if (value_6 >= arg_2)
                    value_1 = arg_2;
                goto LABEL_7;
            }
            if (value_4 >= 0xC) {
                if (!(AT(uint64, arg_1, value_1) ^ 0x6F70656C65542F3CLL | *(uint32 *)(arg_1 + value_1 + 8) ^ 0x3E737472LL))
                    *pointer_5 = value_1;
            } else if (value_4 < 9) {
                break;
            }
            if (AT(uint64, arg_1, value_1) ^ 0x6F697461636F4C3CLL | *(uint8 *)(arg_1 + value_1 + 8) ^ 0x6ELL)
                break;
            value_8 = value_1 + 9;
            if (value_1 + 9 >= arg_2)
                break;
            value_9 = AT(uint8, arg_1, value_8);
            if ((uint8)(value_9 - 64) < 0xC1u || ((1LL << value_9) & 0x4000800100002601LL) == 0)
                break;
            value_49 = arg_1;
            value_48 = arg_2;
            wide_19 = wide_1;
            vector_24.m256_f32[3] = 1000000000.0;
            pointer_9 = pointer_2;
            pointer_8 = pointer_1;
            wide_18 = wide_2;
            *(uint128 *)vector_23.m256_f32 = wide_3;
            *(uint128 *)&vector_23.m256_f32[4] = wide_4;
            value_47 = value_2;
            ((uint64 (*)())sanitize_display_name)(&vector_24.m256_f32[4], &byte_a816a4, *(double *)&wide_1);
            ((uint64 (*)())sanitize_display_name)(&vector_25, &byte_a816a4, *(double *)&wide_1);
            wide_3 = *(uint128 *)vector_23.m256_f32;
            wide_4 = *(uint128 *)&vector_23.m256_f32[4];
            vector_1 = (Vec128)teleports_block_ab7b10;
            vector_2 = (Vec128)0x1020304050607uLL;
            vector_3 = (Vec128)teleports_block_ab9570;
            vector_4 = (Vec128)teleports_block_ab5b40;
            value_2 = value_47;
            pointer_1 = pointer_8;
            pointer_2 = pointer_9;
            value_50 = 0;
        LABEL_23:
            pointer_6 = (uint64 *)(arg_1 + value_8);
            value_10 = value_8;
            value_11 = -11LL - value_8;
            value_12 = arg_2 - value_8;
            while (1) {
                value_13 = AT(uint8, arg_1, value_10);
                if ((uint8)(value_13 - 64) < 0xC1u || ((1LL << value_13) & 0x100002601LL) == 0)
                    break;
                ++value_10;
                --value_11;
                --value_12;
                pointer_6 = (uint64 *)((char *)pointer_6 + 1);
                if (value_10 >= arg_2) {
                LABEL_115:
                    value_31 = arg_2;
                    goto LABEL_116;
                }
            }
            if (arg_2 - value_10 < 2 || AT(uint16, arg_1, value_10) != 15919) {
                value_51 = value_10;
                if (value_13 == 62) {
                    do {
                        if (value_12 >= 0xB) {
                            value_10 = value_51;
                            if (!(*pointer_6 ^ 0x697461636F4C2F3CLL | *(uint64 *)((char *)pointer_6 + 3) ^ 0x3E6E6F697461636FLL)) {
                                value_31 = -(int64)value_11;
                                goto LABEL_141;
                            }
                        }
                        --value_11;
                        pointer_6 = (uint64 *)((char *)pointer_6 + 1);
                        --value_12;
                    } while (value_12);
                    value_31 = value_10 + 1;
                } else {
                    value_14 = value_10;
                    if (arg_2 <= value_10)
                        goto LABEL_105;
                    while (1) {
                        value_18 = AT(uint8, arg_1, value_14);
                        if (!isalnum(value_18)) {
                            value_19 = (uint32)(value_18 - 45);
                            if ((uint32)value_19 > 0x32)
                                break;
                            value_20 = 0x4000000002001LL;
                            if (!_bittest64(&value_20, value_19))
                                break;
                        }
                        arg_2 = value_48;
                        arg_1 = value_49;
                        if (++value_14 >= value_48)
                            goto LABEL_105;
                    }
                    arg_2 = value_48;
                    arg_1 = value_49;
                    if (value_14 < value_48) {
                        vector_4 = (Vec128)teleports_block_ab5b40;
                        vector_3 = (Vec128)teleports_block_ab9570;
                        wide_2 = wide_18;
                        vector_2 = (Vec128)0x1020304050607uLL;
                        vector_1 = (Vec128)teleports_block_ab7b10;
                        wide_3 = *(uint128 *)vector_23.m256_f32;
                        wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                        pointer_2 = pointer_9;
                        pointer_1 = pointer_8;
                        value_2 = value_47;
                        value_15 = value_14 + 2;
                        value_8 = value_14 + 3;
                        value_16 = 0;
                        value_17 = value_14;
                        while (1) {
                            value_21 = AT(uint8, value_49, value_17);
                            if (value_21 != 32 && value_21 != 9)
                                break;
                            ++value_17;
                            ++value_15;
                            ++value_8;
                            ++value_16;
                            if (value_48 == value_17) {
                                value_17 = value_48;
                                goto LABEL_107;
                            }
                        }
                        if (value_14 == value_51 || (value_54 = value_14 - value_51, (uint8)value_21 != 61)) {
                            while (AT(uint8, value_49, value_17) != 62) {
                                if (value_48 == ++value_17)
                                    goto LABEL_105;
                            }
                            goto LABEL_106;
                        }
                        if (value_17 + 1 >= value_48) {
                        LABEL_111:
                            value_2 = value_47;
                        LABEL_112:
                            value_33 = value_48;
                        } else {
                            while (2) {
                                value_22 = *(uint8 *)(value_49 + value_15 - 1);
                                switch (value_22) {
                                case 9:
                                case 32:
                                    ++value_8;
                                    ++value_16;
                                    value_32 = value_15++ < value_48;
                                    if (!value_32)
                                        goto LABEL_111;
                                    continue;
                                case 34:
                                case 39:
                                    if (value_15 >= value_48)
                                        goto LABEL_114;
                                    value_23 = value_49 + value_15;
                                    value_24 = 0;
                                    while (AT(uint8, value_23, value_24) != value_22) {
                                        ++value_24;
                                        value_32 = value_8++ < value_48;
                                        if (!value_32) {
                                        LABEL_114:
                                            value_2 = value_47;
                                            goto LABEL_115;
                                        }
                                    }
                                    xml_decode_entities(value_23, value_24, nptr);
                                    arg_1 = value_49;
                                    switch (value_54) {
                                    case 1uLL:
                                        value_25 = AT(uint8, value_49, value_51);
                                        switch (value_25) {
                                        case 'z':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_4 = endptr - 1;
                                            do
                                                value_30 = *++text_4;
                                            while (value_30 == 32);
                                            value_27 = 8;
                                            if (text_4 != nptr && !value_30 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                value_27 = 4;
                                                LOW32(vector_24.m256_f32[2]) = wide_1;
                                            }
                                            break;
                                        case 'y':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_3 = endptr - 1;
                                            do
                                                value_29 = *++text_3;
                                            while (value_29 == 32);
                                            value_27 = 8;
                                            if (text_3 != nptr && !value_29 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                LOW32(vector_24.m256_f32[1]) = wide_1;
                                                value_50 |= 2u;
                                                goto LABEL_91;
                                            }
                                            break;
                                        case 'x':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_1 = endptr - 1;
                                            do
                                                value_26 = *++text_1;
                                            while (value_26 == 32);
                                            value_27 = 8;
                                            if (text_1 != nptr && !value_26 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                value_27 = 1;
                                                LOW32(vector_24.m256_f32[0]) = wide_1;
                                            }
                                            break;
                                        default:
                                            goto LABEL_91;
                                        }
                                        value_50 |= value_27;
                                        goto LABEL_91;
                                    case 2uLL:
                                    case 3uLL:
                                    case 5uLL:
                                        pointer_2 = pointer_9;
                                        pointer_1 = pointer_8;
                                        arg_2 = value_48;
                                        goto LABEL_92;
                                    case 4uLL:
                                        if (AT(uint32, value_49, value_51) != 1701667182)
                                            goto LABEL_91;
                                        pointer_7 = (Vec256 *)&vector_24.m256_f32[4];
                                        break;
                                    case 6uLL:
                                        if (AT(uint32, value_49, value_51) ^ 0x68747561 | *(uint16 *)(value_49 + value_51 + 4) ^ 0x726F)
                                            goto LABEL_91;
                                        pointer_7 = &vector_25;
                                        break;
                                    case 7uLL:
                                        if (!(AT(uint32, value_49, value_51) ^ 0x64616568 |
                                              *(uint32 *)(value_49 + value_51 + 3) ^ 0x676E6964)) {
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_2 = endptr - 1;
                                            do
                                                value_28 = *++text_2;
                                            while (value_28 == 32);
                                            if (text_2 == nptr || value_28 || AS_FLOAT(wide_1 & wide_19) > 100000.0)
                                                value_50 |= 8u;
                                            else
                                                LOW32(vector_24.m256_f32[3]) = wide_1;
                                        }
                                        goto LABEL_91;
                                    default:
                                        goto LABEL_91;
                                    }
                                    ((uint64 (*)())sanitize_display_name)(pointer_7, nptr, *(double *)&wide_1);
                                LABEL_91:
                                    pointer_2 = pointer_9;
                                    pointer_1 = pointer_8;
                                    arg_2 = value_48;
                                    arg_1 = value_49;
                                LABEL_92:
                                    vector_4 = (Vec128)teleports_block_ab5b40;
                                    vector_3 = (Vec128)teleports_block_ab9570;
                                    wide_2 = wide_18;
                                    vector_2 = (Vec128)0x1020304050607uLL;
                                    vector_1 = (Vec128)teleports_block_ab7b10;
                                    wide_3 = *(uint128 *)vector_23.m256_f32;
                                    wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                                    value_2 = value_47;
                                    if (value_8 >= arg_2)
                                        goto LABEL_115;
                                    goto LABEL_23;
                                default:
                                    value_2 = value_47;
                                    value_33 = value_15 - 1;
                                    value_41 = value_57 - value_14;
                                    value_42 = value_56 + value_14;
                                    break;
                                }
                                break;
                            }
                            while (AT(uint8, value_42, value_16) != 62) {
                                ++value_33;
                                if (value_41 == ++value_16)
                                    goto LABEL_112;
                            }
                        }
                        value_31 = value_33 + 1;
                        value_32 = value_33 < value_48;
                    } else {
                    LABEL_105:
                        value_17 = arg_2;
                    LABEL_106:
                        vector_4 = (Vec128)teleports_block_ab5b40;
                        vector_3 = (Vec128)teleports_block_ab9570;
                        wide_2 = wide_18;
                        vector_2 = (Vec128)0x1020304050607uLL;
                        vector_1 = (Vec128)teleports_block_ab7b10;
                        wide_3 = *(uint128 *)vector_23.m256_f32;
                        wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                        pointer_2 = pointer_9;
                        pointer_1 = pointer_8;
                        value_2 = value_47;
                    LABEL_107:
                        value_31 = value_17 + 1;
                        value_32 = value_17 < arg_2;
                    }
                    if (!value_32)
                        value_31 = arg_2;
                }
            LABEL_116:
                wide_1 = wide_19;
                value_34 = *pointer_2;
                pointer_5 = pointer_4;
                ++*pointer_2;
                if (value_34)
                    goto LABEL_132;
                value_35 = 1;
                if (value_1) {
                    value_36 = value_1;
                    if (value_1 < 4)
                        goto LABEL_130;
                    if (value_1 >= 0x20) {
                        *(uint128 *)vector_5.m256i_i8 = 1u;
                        vector_5.m256i_i64[2] = 0;
                        vector_5.m256i_i64[3] = 0;
                        *(uint128 *)vector_6.m256i_i8 = 0u;
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        value_38 = 0;
                        *(uint128 *)vector_7.m256i_i8 = 0u;
                        vector_7.m256i_i64[2] = 0;
                        vector_7.m256i_i64[3] = 0;
                        *(uint128 *)vector_8.m256i_i8 = 0u;
                        vector_8.m256i_i64[2] = 0;
                        vector_8.m256i_i64[3] = 0;
                        value_37 = value_1 & 0xFFFFFFFFFFFFFFE0LL;
                        value_39 = value_1 + value_58;
                        do {
                            vector_9 = (Vec128)AT(uint64, value_39, value_38);
                            vector_10 = (Vec128) * (uint64 *)(value_39 + value_38 - 8);
                            vector_11 = (Vec128) * (uint64 *)(value_39 + value_38 - 16);
                            vector_12 = (Vec128) * (uint64 *)(value_39 + value_38 - 24);
                            value_38 -= 32;
                            vector_13 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_9, vector_2)));
                            *(uint64 *)&wide_5 = wide_3 & vector_13.m256i_i64[0];
                            *((uint64 *)&wide_5 + 1) = *((uint64 *)&wide_3 + 1) & vector_13.m256i_i64[1];
                            *(uint64 *)&wide_6 = wide_4 & vector_13.m256i_i64[2];
                            *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_4 + 1) & vector_13.m256i_i64[3];
                            *(uint128 *)vector_13.m256i_i8 = wide_5;
                            *(uint128 *)&vector_13.m256i_u64[2] = wide_6;
                            vector_5 = v256_paddd(vector_5, vector_13);
                            vector_14 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_10, vector_2)));
                            *(uint64 *)&wide_7 = wide_3 & vector_14.m256i_i64[0];
                            *((uint64 *)&wide_7 + 1) = *((uint64 *)&wide_3 + 1) & vector_14.m256i_i64[1];
                            *(uint64 *)&wide_8 = wide_4 & vector_14.m256i_i64[2];
                            *((uint64 *)&wide_8 + 1) = *((uint64 *)&wide_4 + 1) & vector_14.m256i_i64[3];
                            *(uint128 *)vector_14.m256i_i8 = wide_7;
                            *(uint128 *)&vector_14.m256i_u64[2] = wide_8;
                            vector_6 = v256_paddd(vector_6, vector_14);
                            vector_15 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_11, vector_2)));
                            *(uint64 *)&wide_9 = wide_3 & vector_15.m256i_i64[0];
                            *((uint64 *)&wide_9 + 1) = *((uint64 *)&wide_3 + 1) & vector_15.m256i_i64[1];
                            *(uint64 *)&wide_10 = wide_4 & vector_15.m256i_i64[2];
                            *((uint64 *)&wide_10 + 1) = *((uint64 *)&wide_4 + 1) & vector_15.m256i_i64[3];
                            *(uint128 *)vector_15.m256i_i8 = wide_9;
                            *(uint128 *)&vector_15.m256i_u64[2] = wide_10;
                            vector_7 = v256_paddd(vector_7, vector_15);
                            vector_16 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_12, vector_2)));
                            *(uint64 *)&wide_11 = wide_3 & vector_16.m256i_i64[0];
                            *((uint64 *)&wide_11 + 1) = *((uint64 *)&wide_3 + 1) & vector_16.m256i_i64[1];
                            *(uint64 *)&wide_12 = wide_4 & vector_16.m256i_i64[2];
                            *((uint64 *)&wide_12 + 1) = *((uint64 *)&wide_4 + 1) & vector_16.m256i_i64[3];
                            *(uint128 *)vector_16.m256i_i8 = wide_11;
                            *(uint128 *)&vector_16.m256i_u64[2] = wide_12;
                            vector_8 = v256_paddd(vector_8, vector_16);
                        } while (-(int64)(value_1 & 0xFFFFFFFFFFFFFFE0LL) != value_38);
                        vector_17 = v256_paddd(vector_8, v256_paddd(vector_7, v256_paddd(vector_6, vector_5)));
                        vector_18 = v_paddd(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]);
                        vector_19 = v_paddd(vector_18, v_pshufd(vector_18, 238));
                        value_35 = v_paddd(vector_19, v_pshufd(vector_19, 85)).m128i_u32[0];
                        if (value_1 == value_37) {
                            wide_1 = wide_19;
                        } else {
                            if ((value_1 & 0x1C) != 0) {
                                value_52 = value_31;
                                goto LABEL_127;
                            }
                            wide_1 = wide_19;
                            value_36 = value_1 & 0x1F;
                            do
                            LABEL_130:
                                value_35 += *(uint8 *)(arg_1 + value_36-- - 1) == 10;
                            while (value_36);
                        }
                    } else {
                        value_52 = value_31;
                        value_37 = 0;
                    LABEL_127:
                        vector_20 = (Vec128)value_35;
                        value_40 = -(int64)value_37;
                        value_36 = value_1 & 3;
                        do {
                            vector_21 = (Vec128) * (uint32 *)(value_59 + value_1 + value_40);
                            value_40 -= 4;
                            vector_20 = v_paddd(
                                vector_20, (Vec128)(wide_2 & *(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_3, v_pshufb(vector_21, vector_4)))));
                        } while (-(int64)(value_1 & 0xFFFFFFFFFFFFFFFCLL) != value_40);
                        value_31 = value_52;
                        vector_22 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                        value_35 = v_paddd(vector_22, v_pshufd(vector_22, 85)).m128i_u32[0];
                        wide_1 = wide_19;
                        if (value_1 != (value_1 & 0xFFFFFFFFFFFFFFFCLL))
                            goto LABEL_130;
                    }
                }
                *pointer_3 = value_35;
                goto LABEL_132;
            }
            value_31 = value_10 + 2;
        LABEL_141:
            if (value_50 != 7 || AS_FLOAT(LOW32(vector_24.m256_f32[0]) & wide_19) > 12000.0 ||
                AS_FLOAT(LOW32(vector_24.m256_f32[1]) & wide_19) > 12000.0)
                goto LABEL_116;
            value_43 = value_31;
            if (vector_24.m256_f32[2] < -200.0 || vector_24.m256_f32[2] > 3000.0) {
                vector_4 = (Vec128)teleports_block_ab5b40;
                vector_3 = (Vec128)teleports_block_ab9570;
                wide_2 = wide_18;
                vector_2 = (Vec128)0x1020304050607uLL;
                vector_1 = (Vec128)teleports_block_ab7b10;
                wide_3 = *(uint128 *)vector_23.m256_f32;
                wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                pointer_2 = pointer_9;
                pointer_1 = pointer_8;
                arg_2 = value_48;
                arg_1 = value_49;
                value_2 = value_47;
                goto LABEL_116;
            }
            if (!LOW8(vector_24.m256_f32[4]))
                snprintf((char *)&vector_24.m256_f32[4], 0x20u, "Location %d", *pointer_8 + 1);
            if (value_47 < value_53) {
                wide_14 = *(uint128 *)&vector_24.m256_f32[4];
                wide_13 = *(uint128 *)vector_24.m256_f32;
                wide_16 = *(uint128 *)vector_25.m256_f32;
                wide_17 = *(uint128 *)&vector_25.m256_f32[4];
                value_44 = value_55;
                value_45 = 80LL * value_47;
                *(uint128 *)(value_55 + value_45 + 48) = *(uint128 *)vector_25.m256_f32;
                *(uint128 *)(value_44 + value_45 + 64) = wide_17;
                *(uint128 *)(value_44 + value_45 + 32) = wide_15;
                *(uint128 *)(value_44 + value_45 + 48) = wide_16;
                AT(uint128, value_44, value_45) = wide_13;
                *(uint128 *)(value_44 + value_45 + 16) = wide_14;
                if (arg_5) {
                    value_46 = 16LL * value_47;
                    AT(uint64, arg_5, value_46) = value_1;
                    *(uint64 *)(arg_5 + value_46 + 8) = value_43;
                }
                ++value_47;
            }
            pointer_1 = pointer_8;
            wide_1 = wide_19;
            wide_2 = wide_18;
            wide_3 = *(uint128 *)vector_23.m256_f32;
            wide_4 = *(uint128 *)&vector_23.m256_f32[4];
            pointer_2 = pointer_9;
            arg_2 = value_48;
            arg_1 = value_49;
            pointer_5 = pointer_4;
            value_2 = value_47;
            value_31 = value_43;
            ++*pointer_8;
        LABEL_132:
            if (value_31 > ++value_1)
                value_1 = value_31;
        LABEL_7:
            if (value_1 >= arg_2)
                return value_2;
        }
        ++value_1;
        goto LABEL_7;
    }
    return 0;
}

// Sort callback ordering locations by two names.
int compare_teleport_entries(int64 arg_1, int64 arg_2) {
    int result;

    result = strcasecmp((char *)(arg_1 + 16), (char *)(arg_2 + 16));
    if (!result)
        return strcasecmp((char *)(arg_1 + 48), (char *)(arg_2 + 48));
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

extern Vec256 ymmword_45E8738;
extern Vec256 ymmword_45E8758;

// Lists, saves and deletes saved locations in XML files for the menu.
int64 handle_teleport_request_a25d0(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_2, teleport_xml_2, value_6, value_7, value_8, value_9, teleport_xml_4, value_10, value_13, value_19, value_31,
        value_32, value_33;
    int64 value_36;
    int xml_file, value_3, value_4, xml_file_2, xml_file_3, teleport_xml, value_5, game_memory_81670, game_memory_direct,
        teleport_folder_a6160, teleport_xml_3, value_11, value_18, value_26;
    int teleport_xml_5, value_34, value_35, value_37;
    uint32 save_teleport_location_2;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    char value_12, value_22, value_27, value_28;
    uint64 value_14, value_15, value_16, value_17, value_20, value_21, value_23, value_24, value_25, value_29, value_30;
    Vec256 ptr_;
    int *pointer_2;
    char *text_1;
    float *pointer_3;
    void *pointer_4;
    void *pointer_5;
    float *pointer_6;
    char *text_2;
    uint32 buffer_1[3];
    char s2[32];
    char s[31];
    char buffer_2[4];
    char buffer_3[4];
    uint8 buffer_4[12];
    uint8 buffer_5[4];

    value_1 = arg_1;
    value_37 = (int)pointer_1;
    value_2 = (uint32)arg_2;
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    xml_file = read_xml_file_a66d0("/data/leonida/xml/teleports.xml", &teleports_data_45ec840, &value_29);
    value_35 = 0;
    value_34 = 0;
    if (xml_file == -2) {
        value_4 = value_37;
        goto LABEL_15;
    }
    value_33 = value_2;
    if (!xml_file) {
        value_32 = arg_3;
        value_36 = arg_1;
        snprintf(teleport_migrated_path_v1003, 0x100u, "%s.migrated", "/data/leonida/xml/teleports.xml");
        if (!stat(teleport_migrated_path_v1003, &ptr_) || *__error() != 2) {
            value_3 = 2;
            while (1) {
                snprintf(teleport_migrated_path_v1003, 0x100u, "%s.migrated%d", "/data/leonida/xml/teleports.xml", value_3);
                if (stat(teleport_migrated_path_v1003, &ptr_)) {
                    if (*__error() == 2)
                        break;
                }
                if (++value_3 == 100) {
                    value_1 = value_36;
                    arg_3 = value_32;
                    value_4 = value_37;
                    xml_file = -17;
                    goto LABEL_18;
                }
            }
        }
        if (!rename("/data/leonida/xml/teleports.xml", teleport_migrated_path_v1003)) {
            text_1 = (char *)&teleports_data_45fc850;
            teleport_xml = parse_teleport_xml_a6780((uint32)&teleports_data_45ec840, value_29, (uint32)&teleports_data_45fc850, 200,
                                                    (uint32)&value_34, (uint32)&value_35, (int64)buffer_5, 0, (int64)buffer_4);
            value_1 = value_36;
            if (teleport_xml <= 0) {
                xml_file_3 = 0;
            } else {
                teleport_xml_2 = (uint32)teleport_xml;
                xml_file_3 = 0;
                do {
                    xml_file_3 += save_teleport_location_a5d00(text_1, buffer_1) == 0;
                    text_1 += 80;
                    --teleport_xml_2;
                } while (teleport_xml_2);
            }
            xml_file_2 = value_34;
            xml_file = value_35;
            arg_3 = value_32;
            value_4 = value_37;
            goto LABEL_25;
        }
        pointer_2 = __error();
        value_1 = value_36;
        arg_3 = value_32;
        value_2 = value_33;
        xml_file = -*pointer_2;
    }
    value_4 = value_37;
    if (xml_file == 1) {
    LABEL_15:
        if (value_4 == 10)
            goto LABEL_27;
        goto LABEL_35;
    }
    xml_file_2 = xml_file;
    xml_file_3 = xml_file;
    if (xml_file) {
    LABEL_18:
        log_printf_7eef0("helper: /data/leonida/xml/teleports.xml not moved into /data/leonida/xml/teleports/: errno %d", -xml_file);
        goto LABEL_26;
    }
LABEL_25:
    log_printf_7eef0("helper: /data/leonida/xml/teleports.xml: %d of %d locations moved into /data/leonida/xml/teleports/ (%d not "
                     "understood), the old file kept as %s",
                     xml_file_3, xml_file_2, xml_file, teleport_migrated_path_v1003);
LABEL_26:
    value_2 = value_33;
    if (value_4 == 10)
        goto LABEL_27;
LABEL_35:
    if (is_direct_memory_access_enabled_v1003)
        game_memory_81670 = copy_game_memory_direct_944a0((void *)(value_1 + 16), (uint32)buffer_1, 80, 0);
    else
        game_memory_81670 = read_game_memory_81670((void *)game_process_pid_v1003, (int)value_1 + 16, buffer_1, 80);
    save_teleport_location_2 = -5;
    if (game_memory_81670)
        return save_teleport_location_2;
    if (value_4 != 11) {
        value_27 = 0;
        s2[31] = 0;
        teleport_folder_a6160 = ((int64 (*)())load_teleport_folder_a6160)(0, teleport_migrated_path_v1003);
        if (teleport_folder_a6160 <= 0) {
            if (!teleport_folder_a6160)
                goto LABEL_124;
        } else {
            teleport_folder_a6160 = read_xml_file_a66d0(teleport_migrated_path_v1003, teleport_xml_text_v1003, &value_29);
            if (!teleport_folder_a6160) {
                value_33 = value_2;
                value_32 = arg_3;
                value_30 = value_29;
                teleport_xml_3 = parse_teleport_xml_a6780((uint32)teleport_xml_text_v1003, value_29, (uint32)&teleports_data_4624570, 200,
                                                          (uint32)buffer_5, (uint32)&value_28, (int64)buffer_2,
                                                          (int64)&teleport_entry_flags_v1003, (int64)&ptr_);
                if (teleport_xml_3 > 0) {
                    value_36 = value_1;
                    teleport_xml_4 = (uint32)teleport_xml_3;
                    text_2 = teleports_byte_46245a0;
                    value_10 = 0;
                    teleport_xml_5 = teleport_xml_3;
                    amount_9 = *(float *)buffer_1;
                    amount_10 = *(float *)&buffer_1[1];
                    amount_11 = *(float *)&buffer_1[2];
                    do {
                        if (!strncmp(text_2 - 32, s2, 0x20u) && !strncmp(text_2, s, 0x20u) && *((float *)text_2 - 12) == amount_9 &&
                            *((float *)text_2 - 11) == amount_10 && *((float *)text_2 - 10) == amount_11) {
                            value_1 = value_36;
                            value_4 = value_37;
                            teleport_xml_3 = teleport_xml_5;
                            goto LABEL_97;
                        }
                        ++value_10;
                        text_2 += 80;
                    } while (teleport_xml_4 != value_10);
                    value_1 = value_36;
                    value_4 = value_37;
                    arg_3 = value_32;
                    save_teleport_location_2 = -3;
                LABEL_123:
                    if (save_teleport_location_2 == -3)
                        goto LABEL_124;
                    goto LABEL_89;
                }
                LOW32(value_10) = 0;
            LABEL_97:
                save_teleport_location_2 = -3;
                if ((uint32)value_10 == teleport_xml_3)
                    goto LABEL_122;
                value_12 = 1;
                value_13 = 16LL * (uint32)value_10;
                value_14 = *(uint64 *)((char *)&teleport_entry_flags_v1003 + value_13);
                value_15 = *(uint64 *)((char *)&teleport_entry_flags_v1003 + value_13 + 8);
                if (value_14) {
                    value_16 = value_30;
                    value_17 = *(uint64 *)((char *)&teleport_entry_flags_v1003 + value_13);
                    do {
                        value_18 = teleport_xml_text_v1003[value_17 - 1];
                        if (value_18 != 32 && value_18 != 9) {
                            value_12 = 0;
                            goto LABEL_106;
                        }
                        --value_17;
                    } while (value_17);
                    value_17 = 0;
                } else {
                    value_16 = value_30;
                    value_17 = 0;
                }
            LABEL_106:
                if (value_15 >= value_16) {
                    value_22 = 0;
                    value_20 = value_15;
                } else {
                    value_19 = 0x100002200LL;
                    value_20 = value_15;
                    while (1) {
                        value_21 = teleport_xml_text_v1003[value_20];
                        if (value_21 > 0x20 || !_bittest64(&value_19, value_21))
                            break;
                        if (value_16 == ++value_20) {
                            value_22 = 0;
                            value_20 = value_16;
                            goto LABEL_114;
                        }
                    }
                    value_22 = 1;
                }
            LABEL_114:
                if ((value_12 || teleport_xml_text_v1003[value_17 - 1] == 10) && (!value_22 || teleport_xml_text_v1003[value_20] == 10)) {
                    value_23 = value_20 + 1;
                    value_14 = value_17;
                    if (!value_22)
                        value_23 = value_16;
                    value_15 = value_23;
                }
                save_teleport_location_2 = -27;
                value_24 = value_16 + value_14 - value_15;
                if (value_24 >= 0x10002) {
                LABEL_122:
                    arg_3 = value_32;
                    goto LABEL_123;
                }
                value_36 = value_1;
                value_25 = value_14;
                memcpy(&teleport_xml_rewrite_v1003, teleport_xml_text_v1003, value_14);
                memcpy((char *)&teleport_xml_rewrite_v1003 + value_25, &teleport_xml_text_v1003[value_15], value_30 - value_15);
                parse_teleport_xml_a6780((uint32)&teleport_xml_rewrite_v1003, value_24, 0, 0, (uint32)&value_31, (uint32)&value_31 + 4,
                                         buffer_3, 0, buffer_4);
                if (!value_31) {
                    value_26 = remove(teleport_migrated_path_v1003);
                    value_1 = value_36;
                    arg_3 = value_32;
                    value_4 = value_37;
                    if (!value_26)
                        goto LABEL_90;
                    save_teleport_location_2 = -*__error();
                    goto LABEL_123;
                }
                teleport_folder_a6160 = write_file_atomically_93410(teleport_migrated_path_v1003, &teleport_xml_rewrite_v1003, value_24);
                value_1 = value_36;
                arg_3 = value_32;
                value_4 = value_37;
            }
        }
        save_teleport_location_2 = teleport_folder_a6160;
        if (teleport_folder_a6160 != -3) {
        LABEL_89:
            if (save_teleport_location_2)
                goto LABEL_91;
        LABEL_90:
            log_printf_7eef0("helper: saved location deleted from %s", teleport_migrated_path_v1003);
            goto LABEL_27;
        }
    LABEL_124:
        log_line_7ede0("helper: /data/leonida/xml/teleports: that location is not in the folder any more (FTP edit?): Reload folder");
        return (uint32)-3;
    }
    if (AS_FLOAT(LOW32(amount_8) & 0x7FFFFFFF) <= 7.0) {
        amount_8 = amount_8 * 57.29578;
        if (amount_8 >= 0.0)
            goto LABEL_84;
        amount_1 = amount_8 + 360.0;
    } else {
        amount_1 = 1000000000.0;
    }
    amount_8 = amount_1;
LABEL_84:
    save_teleport_location_2 = save_teleport_location_a5d00(buffer_1, teleport_migrated_path_v1003);
    if (!save_teleport_location_2) {
        log_printf_7eef0("helper: saved location written: %s", teleport_migrated_path_v1003);
        if (*(uint64 *)s != 0x6E776F6E6B6E75LL) {
            value_11 = strlen(s);
            write_file_atomically_93410("/data/leonida/config/teleport_author.txt", s, value_11);
        }
    LABEL_27:
        save_teleport_location_2 = ((int64 (*)())load_teleport_folder_a6160)(&teleports_data_45e8788, teleport_migrated_path_v1003);
        if ((save_teleport_location_2 & 0x80000000) != 0)
            return save_teleport_location_2;
        value_5 = value_34;
        teleport_list_box_v1003[0] = 826753356;
        teleports_int_45e872c = save_teleport_location_2;
        teleports_int_45e8730 = value_35;
        teleports_int_45e8734 = value_34;
        if (value_35)
            log_printf_7eef0("helper: /data/leonida/xml/teleports: %d file(s) skipped or with a bad <Location>, the first: %s", value_35,
                             teleports_data_45ec710);
        if (value_5 > (int)save_teleport_location_2)
            log_printf_7eef0("helper: /data/leonida/xml/teleports: %d locations, the menu lists %d", value_5, save_teleport_location_2);
        if (!save_teleport_location_2)
            goto LABEL_59;
        if (save_teleport_location_2 >= 8) {
            vector_1.m128_i32[0] = 1315859240;
            vector_1.m128_i32[1] = 1315859240;
            vector_1.m128_i32[2] = 1315859240;
            vector_1.m128_i32[3] = 1315859240;
            pointer_3 = (float *)&teleports_data_45e89c4;
            value_6 = save_teleport_location_2 & 0x7FFFFFF8;
            value_7 = value_6;
            do {
                vector_2.m128_f32[0] = *(pointer_3 - 140);
                if (vector_2.m128_f32[0] != 1000000000.0)
                    *(pointer_3 - 140) = vector_2.m128_f32[0] * 0.017453291;
                amount_2 = *(pointer_3 - 60);
                amount_3 = *(pointer_3 - 40);
                amount_4 = *(pointer_3 - 100);
                amount_5 = *(pointer_3 - 20);
                amount_6 = *(pointer_3 - 80);
                amount_7 = *pointer_3;
                vector_3.m128_f32[0] = amount_2;
                vector_3.m128_f32[1] = amount_3;
                vector_2.m128_f32[1] = *(pointer_3 - 120);
                vector_3.m128_f32[2] = amount_5;
                vector_2.m128_f32[2] = amount_4;
                vector_3.m128_f32[3] = *pointer_3;
                vector_2.m128_f32[3] = amount_6;
                if ((v_cmpneqps(vector_2, vector_1).m128_i8[4] & 1) != 0)
                    *(pointer_3 - 120) = *(pointer_3 - 120) * 0.017453291;
                if ((v_cmpneqps(vector_2, vector_1).m128_i8[8] & 1) != 0) {
                    *(pointer_3 - 100) = amount_4 * 0.017453291;
                    *(pointer_3 - 80) = amount_6 * 0.017453291;
                }
                if ((v_cmpneqss(vector_3, (Vec128)0x4E6E6B28u).m128_u8[0] & 1) != 0)
                    *(pointer_3 - 60) = amount_2 * 0.017453291;
                vector_4 = v_cmpneqps(vector_3, vector_1);
                if ((vector_4.m128_i8[4] & 1) != 0)
                    *(pointer_3 - 40) = amount_3 * 0.017453291;
                if ((vector_4.m128_i8[8] & 1) != 0)
                    *(pointer_3 - 20) = amount_5 * 0.017453291;
                if ((vector_4.m128_i8[12] & 1) != 0)
                    *pointer_3 = amount_7 * 0.017453291;
                pointer_3 += 160;
                value_7 -= 8;
            } while (value_7);
            if ((uint32)value_6 == save_teleport_location_2)
                goto LABEL_59;
        } else {
            value_6 = 0;
        }
        value_9 = save_teleport_location_2 - value_6;
        pointer_6 = (float *)&teleport_list_box_v1003[20 * value_6 + 27];
        do {
            if (*pointer_6 != 1000000000.0)
                *pointer_6 = *pointer_6 * 0.017453291;
            pointer_6 += 20;
            --value_9;
        } while (value_9);
    LABEL_59:
        data_45e8778 = 0u;
        *(uint128 *)ymmword_45E8758.m256_f32 = 0u;
        *(uint128 *)&ymmword_45E8758.m256_f32[4] = 0u;
        *(uint128 *)ymmword_45E8738.m256_f32 = 0u;
        *(uint128 *)&ymmword_45E8738.m256_f32[4] = 0u;
        pointer_4 = fopen("/data/leonida/config/teleport_author.txt", "rb");
        if (pointer_4) {
            pointer_5 = pointer_4;
            memset(&ptr_, 0, sizeof(ptr_));
            fread(&ptr_, 1u, 0x1Fu, pointer_4);
            fclose(pointer_5);
            ((uint64 (*)())sanitize_display_name_a64e0)(&ymmword_45E8758.m256_f32[4], &ptr_, 0.0);
        }
        value_8 = (uint32)(80 * teleports_int_45e872c + 96);
        *(uint32 *)arg_3 = value_8;
        if (is_direct_memory_access_enabled_v1003)
            game_memory_direct = copy_game_memory_direct_944a0((void *)value_1, (uint32)teleport_list_box_v1003, value_8, 1);
        else
            game_memory_direct = write_game_memory_83b50((void *)game_process_pid_v1003, value_1, teleport_list_box_v1003, value_8);
        return 5 * (uint32)(game_memory_direct == 0) - 5;
    }
LABEL_91:
    if (save_teleport_location_2 != -3) {
        if (save_teleport_location_2 == -33)
            log_line_7ede0("helper: /data/leonida/xml/teleports: position outside the map: not saved");
        log_printf_7eef0("helper: /data/leonida/xml/teleports op %u: errno %d (%s)", value_4, -save_teleport_location_2,
                         teleport_migrated_path_v1003);
    }
    return save_teleport_location_2;
}

// Writes one saved location as a new XML file.
int64 save_teleport_location_a5d00(void *pointer_1, int64 arg_1) {
    int value_1, teleport_folder, value_3, value_6, value_7, strcmp_2, value_9, value_10, value_11, teleport_folder_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 result, teleport_folder_2, value_8;
    float amount_1, amount_2;
    bool value_2;
    char value_4, value_5;
    Vec256 vector_1;
    char *text_1;
    uint64 *pointer_2;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text;
    char *text_6;
    char *text_7;
    char *text_8;
    float *pointer_3;
    char *text_9;
    char *text_10;
    char *text_11;
    char dest[904];
    char buf[168];
    char buffer_1[48];
    float *pointer_4;
    char *s;

    value_1 = *(uint32 *)pointer_1;
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    result = 4294967263LL;
    s = (char *)arg_1;
    if (AS_FLOAT(value_1 & 0x7FFFFFFF) > 12000.0)
        return result;
    if (AS_FLOAT(*((uint32 *)pointer_1 + 1) & 0x7FFFFFFF) > 12000.0)
        return result;
    amount_1 = *((float *)pointer_1 + 2);
    if (amount_1 < -200.0 || amount_1 > 3000.0)
        return result;
    wide_3 = *((uint128 *)pointer_1 + 2);
    wide_2 = *((uint128 *)pointer_1 + 1);
    text_1 = (char *)pointer_1 + 16;
    wide_5 = wide_1;
    *(uint128 *)vector_1.m256_f32 = wide_2;
    *(uint128 *)&vector_1.m256_f32[4] = wide_3;
    HIGH8(vector_1.m256_f32[7]) = 0;
    ((uint64 (*)())sanitize_display_name_a64e0)((char *)pointer_1 + 16, &vector_1, *(double *)&wide_2);
    wide_4 = *((uint128 *)pointer_1 + 4);
    pointer_2 = (char *)pointer_1 + 48;
    *(uint128 *)vector_1.m256_f32 = *((uint128 *)pointer_1 + 3);
    *(uint128 *)&vector_1.m256_f32[4] = wide_4;
    HIGH8(vector_1.m256_f32[7]) = 0;
    ((uint64 (*)())sanitize_display_name_a64e0)((char *)pointer_1 + 48, &vector_1, *(double *)vector_1.m256_f32);
    value_2 = *((uint8 *)pointer_1 + 48) == 0;
    pointer_4 = (float *)pointer_1;
    if (value_2)
        *pointer_2 = 0x6E776F6E6B6E75LL;
    if (!*text_1) {
        teleport_folder = load_teleport_folder_a6160(teleports_data_46006d0, 200, &value_9, &value_10, 0, 0, s);
        value_2 = *text_1 == 0;
        teleport_folder_3 = teleport_folder;
        if (value_2) {
            teleport_folder_2 = teleport_folder_3;
            value_7 = 1;
            do {
                snprintf((char *)&vector_1, 0x20u, "Location %d", value_7);
                if (teleport_folder_3 <= 0)
                    goto LABEL_43;
                value_11 = value_7;
                value_8 = 1;
                text_11 = teleports_byte_46006e0;
                do {
                    strcmp_2 = ((int (*)())strcmp)(text_11);
                    if (value_8 >= teleport_folder_2)
                        break;
                    text_11 += 80;
                    ++value_8;
                } while (strcmp_2);
                value_7 = value_11;
                if (strcmp_2)
                LABEL_43:
                    strcpy(text_1, (char *)&vector_1);
                ++value_7;
            } while (!*text_1);
        }
    }
    make_safe_file_name_a7700(&buf[120], text_1, "Location");
    make_safe_file_name_a7700(buffer_1, pointer_2, "unknown");
    text_2 = s;
    snprintf(s, 0x100u, "%s/%s_by_%s.xml", "/data/leonida/xml/teleports", &buf[120], buffer_1);
    if (!stat(text_2, buf) || *__error() != 2) {
        text_3 = s;
        value_3 = 2;
        while (1) {
            snprintf(text_3, 0x100u, "%s/%s_by_%s (%d).xml", "/data/leonida/xml/teleports", &buf[120], buffer_1, value_3);
            if (stat(text_3, buf)) {
                if (*__error() == 2)
                    break;
            }
            if (++value_3 == 100)
                return 4294967279LL;
        }
    }
    text_4 = (char *)stpcpy(
        dest, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"
              "<!-- Leonida saved location (XML_TELEPORTS.md). Share it: copy this file into /data/leonida/xml/teleports/ -->\n"
              "<Teleports version=\"2\">\n"
              "  <Location name=\"");
    while (2) {
        value_4 = *text_1;
        switch (*text_1) {
        case '"':
            text_5 = text_4;
            text = "&quot;";
            goto LABEL_17;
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
            goto LABEL_23;
        case '&':
            text_5 = text_4;
            text = "&amp;";
            goto LABEL_17;
        case '<':
            text_5 = text_4;
            text = "&lt;";
            goto LABEL_17;
        case '>':
            text_5 = text_4;
            text = "&gt;";
        LABEL_17:
            text_4 = (char *)stpcpy(text_5, text);
            ++text_1;
            continue;
        default:
            if (*text_1) {
            LABEL_23:
                if ((uint8)value_4 < 0x21u)
                    value_4 = 32;
                ++text_1;
                *text_4++ = value_4;
                continue;
            }
            text_6 = (char *)stpcpy(text_4, "\" author=\"");
            while (2) {
                value_5 = *(uint8 *)pointer_2;
                switch (*(uint8 *)pointer_2) {
                case '"':
                    text_7 = text_6;
                    text_8 = "&quot;";
                    goto LABEL_28;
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
                    goto LABEL_34;
                case '&':
                    text_7 = text_6;
                    text_8 = "&amp;";
                    goto LABEL_28;
                case '<':
                    text_7 = text_6;
                    text_8 = "&lt;";
                    goto LABEL_28;
                case '>':
                    text_7 = text_6;
                    text_8 = "&gt;";
                LABEL_28:
                    text_6 = (char *)stpcpy(text_7, text_8);
                    pointer_2 = (uint64 *)((char *)pointer_2 + 1);
                    continue;
                default:
                    if (*(uint8 *)pointer_2) {
                    LABEL_34:
                        if ((uint8)value_5 < 0x21u)
                            value_5 = 32;
                        pointer_2 = (uint64 *)((char *)pointer_2 + 1);
                        *text_6++ = value_5;
                        continue;
                    }
                    pointer_3 = pointer_4;
                    text_9 = text_6;
                    value_6 = snprintf(text_6, 0x60u, "\" x=\"%.2f\" y=\"%.2f\" z=\"%.2f\"", *pointer_4, pointer_4[1], pointer_4[2]);
                    amount_2 = pointer_3[3];
                    text_10 = &text_9[value_6];
                    if (AS_FLOAT(LOW32(amount_2) & wide_5) <= 360.0)
                        text_10 += snprintf(&text_9[value_6], 0x20u, " heading=\"%.1f\"", amount_2);
                    stpcpy(text_10, "/>\n</Teleports>\n");
                    return ((int64 (*)())write_file_atomically_93410)(s, dest);
                }
            }
        }
    }
}

// Reads every XML file in the teleports folder and sorts the locations.
int64 load_teleport_folder_a6160(char *base, int arg_1, uint32 *pointer_1, int *pointer_2, char *text_1, int64 arg_2, char *s) {
    int value_1, value_2, xml_file, value_4, value_5, value_9, value_10, value_11, teleport_xml_2, value_12;
    uint64 value_3, value_8;
    bool value_6;
    int64 teleport_xml, value_7, result, value_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    DIR *pointer_3;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text;
    char *text_6;
    char *text_7;
    char buffer_1[12];
    char buffer_2[4];
    char *s2;
    char *text_8;
    uint32 *pointer_4;
    int *pointer_5;
    char *text_9;
    DIR *dirp;

    value_13 = arg_2;
    value_11 = arg_1;
    pointer_3 = (DIR *)opendir("/data/leonida/xml/teleports");
    *pointer_2 = 0;
    pointer_5 = pointer_2;
    pointer_4 = pointer_1;
    *pointer_1 = 0;
    if (text_1)
        *text_1 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    text_9 = text_1;
    dirp = pointer_3;
    text_2 = (char *)readdir(pointer_3);
    value_1 = 0;
    if (text_2) {
        text_3 = text_2;
        value_1 = 0;
        value_2 = 0;
        s2 = (char *)(value_13 + 16);
        text_8 = (char *)(value_13 + 48);
        while (value_2 != 2000) {
            text_4 = text_3 + 8;
            value_3 = strlen(text_3 + 8);
            if (text_3[8] != 46 && value_3 - 201 >= 0xFFFFFFFFFFFFFF3CLL && !strcasecmp(&text_4[value_3 - 4], ".xml")) {
                teleport_xml_2 = 0;
                snprintf(s, 0x100u, "%s/%s", "/data/leonida/xml/teleports", text_4);
                xml_file = read_xml_file_a66d0(s, &teleports_data_4629070, &value_8);
                value_4 = 0;
                value_12 = 0;
                if (xml_file || (teleport_xml_2 = parse_teleport_xml_a6780((uint32)&teleports_data_4629070, value_8,
                                                                           (uint32)&teleports_data_4639080, 200, (uint32)&value_9,
                                                                           (uint32)&value_10, (int64)buffer_2, 0, (int64)buffer_1),
                                 value_4 = value_10, value_12 = value_9, value_9 == 0 || value_10 != 0)) {
                    text_5 = text_9;
                    value_5 = *pointer_5;
                    value_6 = text_9 == 0;
                    ++*pointer_5;
                    if (!value_6 && value_5 == 0) {
                        text = "not readable";
                        text_6 = "a <Location> not understood";
                        if (xml_file == -27)
                            text = "over 64 KB";
                        if (!value_4)
                            text_6 = "no <Location>";
                        if (xml_file)
                            text_6 = text;
                        snprintf(text_5, 0x12Cu, "%s: %s", text_4, text_6);
                    }
                }
                if (teleport_xml_2 > 0) {
                    teleport_xml = (uint32)teleport_xml_2;
                    text_7 = teleports_byte_46390b0;
                    while (!value_13 || strncmp(text_7 - 32, s2, 0x20u) || strncmp(text_7, text_8, 0x20u) ||
                           *((float *)text_7 - 12) != *(float *)value_13 || *((float *)text_7 - 11) != AT(float, value_13, 4) ||
                           *((float *)text_7 - 10) != AT(float, value_13, 8)) {
                        if (value_1 < value_11) {
                            wide_2 = *((uint128 *)text_7 - 2);
                            wide_1 = *((uint128 *)text_7 - 3);
                            wide_4 = *(uint128 *)text_7;
                            wide_3 = *((uint128 *)text_7 - 1);
                            wide_5 = *((uint128 *)text_7 + 1);
                            value_7 = value_1++;
                            value_7 *= 80;
                            *(uint128 *)&base[value_7 + 48] = *(uint128 *)text_7;
                            *(uint128 *)&base[value_7 + 64] = wide_5;
                            *(uint128 *)&base[value_7 + 32] = wide_3;
                            *(uint128 *)&base[value_7 + 48] = wide_4;
                            *(uint128 *)&base[value_7] = wide_1;
                            *(uint128 *)&base[value_7 + 16] = wide_2;
                        }
                        text_7 += 80;
                        if (!--teleport_xml)
                            goto LABEL_6;
                    }
                    closedir(dirp);
                    return 1;
                }
            LABEL_6:
                *pointer_4 += value_12;
            }
            ++value_2;
            text_3 = (char *)readdir(dirp);
            if (!text_3)
                break;
        }
    }
    closedir(dirp);
    result = 0;
    if (!value_13) {
        qsort(base, value_1, 0x50u, compare_teleport_entries_a7880);
        return (uint32)value_1;
    }
    return result;
}

// Parses Location entries from a teleport XML text.
int64 parse_teleport_xml_a6780(int64 arg_1, uint64 arg_2, int64 arg_3, int arg_4, uint32 *pointer_1, uint32 *pointer_2, uint32 *pointer_3,
                               int64 arg_5, uint64 *pointer_4) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19;
    uint64 value_1, value_4, value_5, value_6, value_7, value_8, value_10, value_11, value_12, value_14, value_15, value_17, value_19,
        value_24;
    uint64 value_31, value_33, value_36, value_37, value_43, value_48, value_51, value_52, value_54;
    uint32 value_2;
    int64 value_3, value_16, value_20, value_23, value_38, value_39, value_40, value_41, value_42, value_44, value_45, value_46, value_49,
        value_55;
    int64 value_56, value_57, value_58, value_59, value_60;
    char value_9, value_13, value_22, value_26, value_28, value_29, value_30;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_9, vector_10, vector_11, vector_12, vector_18, vector_19, vector_20, vector_21,
        vector_22;
    int value_18, value_21, value_25, value_27, value_34, value_47, value_50, value_53;
    bool value_32;
    uint32 value_35;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_13, vector_14, vector_15, vector_16, vector_17;
    Vec256 vector_23, vector_24, vector_25;
    uint64 *pointer_5;
    uint64 *pointer_6;
    char *text_1;
    Vec256 *pointer_7;
    char *text_2;
    char *text_3;
    char *text_4;
    uint32 *pointer_8;
    uint32 *pointer_9;
    char *endptr;
    char nptr[328];

    pointer_5 = pointer_4;
    *pointer_3 = 0;
    *pointer_2 = 0;
    *pointer_1 = 0;
    *pointer_4 = arg_2;
    if (arg_2) {
        LOW32(wide_1) = 0x7FFFFFFF;
        DWORD1(wide_1) = 0x7FFFFFFF;
        DWORD2(wide_1) = 0x7FFFFFFF;
        HIGH32(wide_1) = 0x7FFFFFFF;
        LOW32(wide_2) = 1;
        DWORD1(wide_2) = 1;
        DWORD2(wide_2) = 1;
        HIGH32(wide_2) = 1;
        LOW32(wide_3) = 1;
        DWORD1(wide_3) = 1;
        DWORD2(wide_3) = 1;
        HIGH32(wide_3) = 1;
        LOW32(wide_4) = 1;
        DWORD1(wide_4) = 1;
        DWORD2(wide_4) = 1;
        HIGH32(wide_4) = 1;
        value_55 = arg_3;
        value_1 = 0;
        value_2 = 0;
        value_53 = arg_4;
        value_60 = arg_2 - 4;
        value_3 = -(int64)arg_2;
        value_57 = arg_2 - 1;
        value_56 = arg_1 + 1;
        value_58 = arg_1 - 8;
        value_59 = arg_1 - 4;
        while (1) {
            value_4 = arg_2 - value_1;
            if (arg_2 - value_1 < 4)
                break;
            if (AT(uint32, arg_1, value_1) == 757932348) {
                value_5 = value_1 + 4;
                value_6 = arg_2;
                if (value_1 + 4 < arg_2) {
                    value_7 = value_60 - value_1;
                    do {
                        if (value_7 >= 3 && !(AT(uint16, arg_1, value_5) ^ 0x2D2D | *(uint8 *)(arg_1 + value_5 + 2) ^ 0x3E)) {
                            value_6 = value_5;
                            goto LABEL_95;
                        }
                        ++value_5;
                        --value_7;
                    } while (value_5 + value_3);
                    value_6 = arg_2;
                }
            LABEL_95:
                value_1 = value_6 + 3;
                if (value_6 >= arg_2)
                    value_1 = arg_2;
                goto LABEL_7;
            }
            if (value_4 >= 0xC) {
                if (!(AT(uint64, arg_1, value_1) ^ 0x6F70656C65542F3CLL | *(uint32 *)(arg_1 + value_1 + 8) ^ 0x3E737472LL))
                    *pointer_5 = value_1;
            } else if (value_4 < 9) {
                break;
            }
            if (AT(uint64, arg_1, value_1) ^ 0x6F697461636F4C3CLL | *(uint8 *)(arg_1 + value_1 + 8) ^ 0x6ELL)
                break;
            value_8 = value_1 + 9;
            if (value_1 + 9 >= arg_2)
                break;
            value_9 = AT(uint8, arg_1, value_8);
            if ((uint8)(value_9 - 64) < 0xC1u || ((1LL << value_9) & 0x4000800100002601LL) == 0)
                break;
            value_49 = arg_1;
            value_48 = arg_2;
            wide_19 = wide_1;
            vector_24.m256_f32[3] = 1000000000.0;
            pointer_9 = pointer_2;
            pointer_8 = pointer_1;
            wide_18 = wide_2;
            *(uint128 *)vector_23.m256_f32 = wide_3;
            *(uint128 *)&vector_23.m256_f32[4] = wide_4;
            value_47 = value_2;
            ((uint64 (*)())sanitize_display_name_a64e0)(&vector_24.m256_f32[4], &byte_a816a4, *(double *)&wide_1);
            ((uint64 (*)())sanitize_display_name_a64e0)(&vector_25, &byte_a816a4, *(double *)&wide_1);
            wide_3 = *(uint128 *)vector_23.m256_f32;
            wide_4 = *(uint128 *)&vector_23.m256_f32[4];
            vector_1 = (Vec128)teleports_block_ab7b10;
            vector_2 = (Vec128)0x1020304050607uLL;
            vector_3 = (Vec128)teleports_block_ab9570;
            vector_4 = (Vec128)teleports_block_ab5b40;
            value_2 = value_47;
            pointer_1 = pointer_8;
            pointer_2 = pointer_9;
            value_50 = 0;
        LABEL_23:
            pointer_6 = (uint64 *)(arg_1 + value_8);
            value_10 = value_8;
            value_11 = -11LL - value_8;
            value_12 = arg_2 - value_8;
            while (1) {
                value_13 = AT(uint8, arg_1, value_10);
                if ((uint8)(value_13 - 64) < 0xC1u || ((1LL << value_13) & 0x100002601LL) == 0)
                    break;
                ++value_10;
                --value_11;
                --value_12;
                pointer_6 = (uint64 *)((char *)pointer_6 + 1);
                if (value_10 >= arg_2) {
                LABEL_115:
                    value_31 = arg_2;
                    goto LABEL_116;
                }
            }
            if (arg_2 - value_10 < 2 || AT(uint16, arg_1, value_10) != 15919) {
                value_51 = value_10;
                if (value_13 == 62) {
                    do {
                        if (value_12 >= 0xB) {
                            value_10 = value_51;
                            if (!(*pointer_6 ^ 0x697461636F4C2F3CLL | *(uint64 *)((char *)pointer_6 + 3) ^ 0x3E6E6F697461636FLL)) {
                                value_31 = -(int64)value_11;
                                goto LABEL_141;
                            }
                        }
                        --value_11;
                        pointer_6 = (uint64 *)((char *)pointer_6 + 1);
                        --value_12;
                    } while (value_12);
                    value_31 = value_10 + 1;
                } else {
                    value_14 = value_10;
                    if (arg_2 <= value_10)
                        goto LABEL_105;
                    while (1) {
                        value_18 = AT(uint8, arg_1, value_14);
                        if (!isalnum(value_18)) {
                            value_19 = (uint32)(value_18 - 45);
                            if ((uint32)value_19 > 0x32)
                                break;
                            value_20 = 0x4000000002001LL;
                            if (!_bittest64(&value_20, value_19))
                                break;
                        }
                        arg_2 = value_48;
                        arg_1 = value_49;
                        if (++value_14 >= value_48)
                            goto LABEL_105;
                    }
                    arg_2 = value_48;
                    arg_1 = value_49;
                    if (value_14 < value_48) {
                        vector_4 = (Vec128)teleports_block_ab5b40;
                        vector_3 = (Vec128)teleports_block_ab9570;
                        wide_2 = wide_18;
                        vector_2 = (Vec128)0x1020304050607uLL;
                        vector_1 = (Vec128)teleports_block_ab7b10;
                        wide_3 = *(uint128 *)vector_23.m256_f32;
                        wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                        pointer_2 = pointer_9;
                        pointer_1 = pointer_8;
                        value_2 = value_47;
                        value_15 = value_14 + 2;
                        value_8 = value_14 + 3;
                        value_16 = 0;
                        value_17 = value_14;
                        while (1) {
                            value_21 = AT(uint8, value_49, value_17);
                            if (value_21 != 32 && value_21 != 9)
                                break;
                            ++value_17;
                            ++value_15;
                            ++value_8;
                            ++value_16;
                            if (value_48 == value_17) {
                                value_17 = value_48;
                                goto LABEL_107;
                            }
                        }
                        if (value_14 == value_51 || (value_54 = value_14 - value_51, (uint8)value_21 != 61)) {
                            while (AT(uint8, value_49, value_17) != 62) {
                                if (value_48 == ++value_17)
                                    goto LABEL_105;
                            }
                            goto LABEL_106;
                        }
                        if (value_17 + 1 >= value_48) {
                        LABEL_111:
                            value_2 = value_47;
                        LABEL_112:
                            value_33 = value_48;
                        } else {
                            while (2) {
                                value_22 = *(uint8 *)(value_49 + value_15 - 1);
                                switch (value_22) {
                                case 9:
                                case 32:
                                    ++value_8;
                                    ++value_16;
                                    value_32 = value_15++ < value_48;
                                    if (!value_32)
                                        goto LABEL_111;
                                    continue;
                                case 34:
                                case 39:
                                    if (value_15 >= value_48)
                                        goto LABEL_114;
                                    value_23 = value_49 + value_15;
                                    value_24 = 0;
                                    while (AT(uint8, value_23, value_24) != value_22) {
                                        ++value_24;
                                        value_32 = value_8++ < value_48;
                                        if (!value_32) {
                                        LABEL_114:
                                            value_2 = value_47;
                                            goto LABEL_115;
                                        }
                                    }
                                    xml_decode_entities_a73c0(value_23, value_24, nptr);
                                    arg_1 = value_49;
                                    switch (value_54) {
                                    case 1uLL:
                                        value_25 = AT(uint8, value_49, value_51);
                                        switch (value_25) {
                                        case 'z':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_4 = endptr - 1;
                                            do
                                                value_30 = *++text_4;
                                            while (value_30 == 32);
                                            value_27 = 8;
                                            if (text_4 != nptr && !value_30 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                value_27 = 4;
                                                LOW32(vector_24.m256_f32[2]) = wide_1;
                                            }
                                            break;
                                        case 'y':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_3 = endptr - 1;
                                            do
                                                value_29 = *++text_3;
                                            while (value_29 == 32);
                                            value_27 = 8;
                                            if (text_3 != nptr && !value_29 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                LOW32(vector_24.m256_f32[1]) = wide_1;
                                                value_50 |= 2u;
                                                goto LABEL_91;
                                            }
                                            break;
                                        case 'x':
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_1 = endptr - 1;
                                            do
                                                value_26 = *++text_1;
                                            while (value_26 == 32);
                                            value_27 = 8;
                                            if (text_1 != nptr && !value_26 && AS_FLOAT(wide_1 & wide_19) <= 100000.0) {
                                                value_27 = 1;
                                                LOW32(vector_24.m256_f32[0]) = wide_1;
                                            }
                                            break;
                                        default:
                                            goto LABEL_91;
                                        }
                                        value_50 |= value_27;
                                        goto LABEL_91;
                                    case 2uLL:
                                    case 3uLL:
                                    case 5uLL:
                                        pointer_2 = pointer_9;
                                        pointer_1 = pointer_8;
                                        arg_2 = value_48;
                                        goto LABEL_92;
                                    case 4uLL:
                                        if (AT(uint32, value_49, value_51) != 1701667182)
                                            goto LABEL_91;
                                        pointer_7 = (Vec256 *)&vector_24.m256_f32[4];
                                        break;
                                    case 6uLL:
                                        if (AT(uint32, value_49, value_51) ^ 0x68747561 | *(uint16 *)(value_49 + value_51 + 4) ^ 0x726F)
                                            goto LABEL_91;
                                        pointer_7 = &vector_25;
                                        break;
                                    case 7uLL:
                                        if (!(AT(uint32, value_49, value_51) ^ 0x64616568 |
                                              *(uint32 *)(value_49 + value_51 + 3) ^ 0x676E6964)) {
                                            *(float *)&wide_1 = strtof(nptr, &endptr);
                                            text_2 = endptr - 1;
                                            do
                                                value_28 = *++text_2;
                                            while (value_28 == 32);
                                            if (text_2 == nptr || value_28 || AS_FLOAT(wide_1 & wide_19) > 100000.0)
                                                value_50 |= 8u;
                                            else
                                                LOW32(vector_24.m256_f32[3]) = wide_1;
                                        }
                                        goto LABEL_91;
                                    default:
                                        goto LABEL_91;
                                    }
                                    ((uint64 (*)())sanitize_display_name_a64e0)(pointer_7, nptr, *(double *)&wide_1);
                                LABEL_91:
                                    pointer_2 = pointer_9;
                                    pointer_1 = pointer_8;
                                    arg_2 = value_48;
                                    arg_1 = value_49;
                                LABEL_92:
                                    vector_4 = (Vec128)teleports_block_ab5b40;
                                    vector_3 = (Vec128)teleports_block_ab9570;
                                    wide_2 = wide_18;
                                    vector_2 = (Vec128)0x1020304050607uLL;
                                    vector_1 = (Vec128)teleports_block_ab7b10;
                                    wide_3 = *(uint128 *)vector_23.m256_f32;
                                    wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                                    value_2 = value_47;
                                    if (value_8 >= arg_2)
                                        goto LABEL_115;
                                    goto LABEL_23;
                                default:
                                    value_2 = value_47;
                                    value_33 = value_15 - 1;
                                    value_41 = value_57 - value_14;
                                    value_42 = value_56 + value_14;
                                    break;
                                }
                                break;
                            }
                            while (AT(uint8, value_42, value_16) != 62) {
                                ++value_33;
                                if (value_41 == ++value_16)
                                    goto LABEL_112;
                            }
                        }
                        value_31 = value_33 + 1;
                        value_32 = value_33 < value_48;
                    } else {
                    LABEL_105:
                        value_17 = arg_2;
                    LABEL_106:
                        vector_4 = (Vec128)teleports_block_ab5b40;
                        vector_3 = (Vec128)teleports_block_ab9570;
                        wide_2 = wide_18;
                        vector_2 = (Vec128)0x1020304050607uLL;
                        vector_1 = (Vec128)teleports_block_ab7b10;
                        wide_3 = *(uint128 *)vector_23.m256_f32;
                        wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                        pointer_2 = pointer_9;
                        pointer_1 = pointer_8;
                        value_2 = value_47;
                    LABEL_107:
                        value_31 = value_17 + 1;
                        value_32 = value_17 < arg_2;
                    }
                    if (!value_32)
                        value_31 = arg_2;
                }
            LABEL_116:
                wide_1 = wide_19;
                value_34 = *pointer_2;
                pointer_5 = pointer_4;
                ++*pointer_2;
                if (value_34)
                    goto LABEL_132;
                value_35 = 1;
                if (value_1) {
                    value_36 = value_1;
                    if (value_1 < 4)
                        goto LABEL_130;
                    if (value_1 >= 0x20) {
                        *(uint128 *)vector_5.m256i_i8 = 1u;
                        vector_5.m256i_i64[2] = 0;
                        vector_5.m256i_i64[3] = 0;
                        *(uint128 *)vector_6.m256i_i8 = 0u;
                        vector_6.m256i_i64[2] = 0;
                        vector_6.m256i_i64[3] = 0;
                        value_38 = 0;
                        *(uint128 *)vector_7.m256i_i8 = 0u;
                        vector_7.m256i_i64[2] = 0;
                        vector_7.m256i_i64[3] = 0;
                        *(uint128 *)vector_8.m256i_i8 = 0u;
                        vector_8.m256i_i64[2] = 0;
                        vector_8.m256i_i64[3] = 0;
                        value_37 = value_1 & 0xFFFFFFFFFFFFFFE0LL;
                        value_39 = value_1 + value_58;
                        do {
                            vector_9 = (Vec128)AT(uint64, value_39, value_38);
                            vector_10 = (Vec128) * (uint64 *)(value_39 + value_38 - 8);
                            vector_11 = (Vec128) * (uint64 *)(value_39 + value_38 - 16);
                            vector_12 = (Vec128) * (uint64 *)(value_39 + value_38 - 24);
                            value_38 -= 32;
                            vector_13 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_9, vector_2)));
                            *(uint64 *)&wide_5 = wide_3 & vector_13.m256i_i64[0];
                            *((uint64 *)&wide_5 + 1) = *((uint64 *)&wide_3 + 1) & vector_13.m256i_i64[1];
                            *(uint64 *)&wide_6 = wide_4 & vector_13.m256i_i64[2];
                            *((uint64 *)&wide_6 + 1) = *((uint64 *)&wide_4 + 1) & vector_13.m256i_i64[3];
                            *(uint128 *)vector_13.m256i_i8 = wide_5;
                            *(uint128 *)&vector_13.m256i_u64[2] = wide_6;
                            vector_5 = v256_paddd(vector_5, vector_13);
                            vector_14 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_10, vector_2)));
                            *(uint64 *)&wide_7 = wide_3 & vector_14.m256i_i64[0];
                            *((uint64 *)&wide_7 + 1) = *((uint64 *)&wide_3 + 1) & vector_14.m256i_i64[1];
                            *(uint64 *)&wide_8 = wide_4 & vector_14.m256i_i64[2];
                            *((uint64 *)&wide_8 + 1) = *((uint64 *)&wide_4 + 1) & vector_14.m256i_i64[3];
                            *(uint128 *)vector_14.m256i_i8 = wide_7;
                            *(uint128 *)&vector_14.m256i_u64[2] = wide_8;
                            vector_6 = v256_paddd(vector_6, vector_14);
                            vector_15 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_11, vector_2)));
                            *(uint64 *)&wide_9 = wide_3 & vector_15.m256i_i64[0];
                            *((uint64 *)&wide_9 + 1) = *((uint64 *)&wide_3 + 1) & vector_15.m256i_i64[1];
                            *(uint64 *)&wide_10 = wide_4 & vector_15.m256i_i64[2];
                            *((uint64 *)&wide_10 + 1) = *((uint64 *)&wide_4 + 1) & vector_15.m256i_i64[3];
                            *(uint128 *)vector_15.m256i_i8 = wide_9;
                            *(uint128 *)&vector_15.m256i_u64[2] = wide_10;
                            vector_7 = v256_paddd(vector_7, vector_15);
                            vector_16 = v256_pmovzxbd(v_pcmpeqb(vector_1, v_pshufb(vector_12, vector_2)));
                            *(uint64 *)&wide_11 = wide_3 & vector_16.m256i_i64[0];
                            *((uint64 *)&wide_11 + 1) = *((uint64 *)&wide_3 + 1) & vector_16.m256i_i64[1];
                            *(uint64 *)&wide_12 = wide_4 & vector_16.m256i_i64[2];
                            *((uint64 *)&wide_12 + 1) = *((uint64 *)&wide_4 + 1) & vector_16.m256i_i64[3];
                            *(uint128 *)vector_16.m256i_i8 = wide_11;
                            *(uint128 *)&vector_16.m256i_u64[2] = wide_12;
                            vector_8 = v256_paddd(vector_8, vector_16);
                        } while (-(int64)(value_1 & 0xFFFFFFFFFFFFFFE0LL) != value_38);
                        vector_17 = v256_paddd(vector_8, v256_paddd(vector_7, v256_paddd(vector_6, vector_5)));
                        vector_18 = v_paddd(*(Vec128 *)vector_17.m256i_i8, *(Vec128 *)&vector_17.m256i_u64[2]);
                        vector_19 = v_paddd(vector_18, v_pshufd(vector_18, 238));
                        value_35 = v_paddd(vector_19, v_pshufd(vector_19, 85)).m128i_u32[0];
                        if (value_1 == value_37) {
                            wide_1 = wide_19;
                        } else {
                            if ((value_1 & 0x1C) != 0) {
                                value_52 = value_31;
                                goto LABEL_127;
                            }
                            wide_1 = wide_19;
                            value_36 = value_1 & 0x1F;
                            do
                            LABEL_130:
                                value_35 += *(uint8 *)(arg_1 + value_36-- - 1) == 10;
                            while (value_36);
                        }
                    } else {
                        value_52 = value_31;
                        value_37 = 0;
                    LABEL_127:
                        vector_20 = (Vec128)value_35;
                        value_40 = -(int64)value_37;
                        value_36 = value_1 & 3;
                        do {
                            vector_21 = (Vec128) * (uint32 *)(value_59 + value_1 + value_40);
                            value_40 -= 4;
                            vector_20 = v_paddd(
                                vector_20, (Vec128)(wide_2 & *(uint128 *)&PUT_DOWN(v_pcmpeqb(vector_3, v_pshufb(vector_21, vector_4)))));
                        } while (-(int64)(value_1 & 0xFFFFFFFFFFFFFFFCLL) != value_40);
                        value_31 = value_52;
                        vector_22 = v_paddd(vector_20, v_pshufd(vector_20, 238));
                        value_35 = v_paddd(vector_22, v_pshufd(vector_22, 85)).m128i_u32[0];
                        wide_1 = wide_19;
                        if (value_1 != (value_1 & 0xFFFFFFFFFFFFFFFCLL))
                            goto LABEL_130;
                    }
                }
                *pointer_3 = value_35;
                goto LABEL_132;
            }
            value_31 = value_10 + 2;
        LABEL_141:
            if (value_50 != 7 || AS_FLOAT(LOW32(vector_24.m256_f32[0]) & wide_19) > 12000.0 ||
                AS_FLOAT(LOW32(vector_24.m256_f32[1]) & wide_19) > 12000.0)
                goto LABEL_116;
            value_43 = value_31;
            if (vector_24.m256_f32[2] < -200.0 || vector_24.m256_f32[2] > 3000.0) {
                vector_4 = (Vec128)teleports_block_ab5b40;
                vector_3 = (Vec128)teleports_block_ab9570;
                wide_2 = wide_18;
                vector_2 = (Vec128)0x1020304050607uLL;
                vector_1 = (Vec128)teleports_block_ab7b10;
                wide_3 = *(uint128 *)vector_23.m256_f32;
                wide_4 = *(uint128 *)&vector_23.m256_f32[4];
                pointer_2 = pointer_9;
                pointer_1 = pointer_8;
                arg_2 = value_48;
                arg_1 = value_49;
                value_2 = value_47;
                goto LABEL_116;
            }
            if (!LOW8(vector_24.m256_f32[4]))
                snprintf((char *)&vector_24.m256_f32[4], 0x20u, "Location %d", *pointer_8 + 1);
            if (value_47 < value_53) {
                wide_14 = *(uint128 *)&vector_24.m256_f32[4];
                wide_13 = *(uint128 *)vector_24.m256_f32;
                wide_16 = *(uint128 *)vector_25.m256_f32;
                wide_17 = *(uint128 *)&vector_25.m256_f32[4];
                value_44 = value_55;
                value_45 = 80LL * value_47;
                *(uint128 *)(value_55 + value_45 + 48) = *(uint128 *)vector_25.m256_f32;
                *(uint128 *)(value_44 + value_45 + 64) = wide_17;
                *(uint128 *)(value_44 + value_45 + 32) = wide_15;
                *(uint128 *)(value_44 + value_45 + 48) = wide_16;
                AT(uint128, value_44, value_45) = wide_13;
                *(uint128 *)(value_44 + value_45 + 16) = wide_14;
                if (arg_5) {
                    value_46 = 16LL * value_47;
                    AT(uint64, arg_5, value_46) = value_1;
                    *(uint64 *)(arg_5 + value_46 + 8) = value_43;
                }
                ++value_47;
            }
            pointer_1 = pointer_8;
            wide_1 = wide_19;
            wide_2 = wide_18;
            wide_3 = *(uint128 *)vector_23.m256_f32;
            wide_4 = *(uint128 *)&vector_23.m256_f32[4];
            pointer_2 = pointer_9;
            arg_2 = value_48;
            arg_1 = value_49;
            pointer_5 = pointer_4;
            value_2 = value_47;
            value_31 = value_43;
            ++*pointer_8;
        LABEL_132:
            if (value_31 > ++value_1)
                value_1 = value_31;
        LABEL_7:
            if (value_1 >= arg_2)
                return value_2;
        }
        ++value_1;
        goto LABEL_7;
    }
    return 0;
}

// Sort callback ordering locations by two names.
int compare_teleport_entries_a7880(int64 arg_1, int64 arg_2) {
    int result;

    result = strcasecmp((char *)(arg_1 + 16), (char *)(arg_2 + 16));
    if (!result)
        return strcasecmp((char *)(arg_1 + 48), (char *)(arg_2 + 48));
    return result;
}

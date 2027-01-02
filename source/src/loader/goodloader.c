// ============================================================================
//  Goodloader
//  Stops GoodLoader and lists PC mods and switches them on or off.
//
//  In this file:
//    PC Mods                                      3
//    Mod Switches                                 2
//    Built Again For Game 1.003.001               5
// ============================================================================

#include "functions.h"

// ============================================================================
//  PC Mods
// ============================================================================

// Asks a running GoodLoader to stop and reports whether it did.
int stop_goodloader() {
    int local_port_socket, value_1, local_port_socket_2, local_port_socket_3;
    char value_2;
    int *pointer_1;
    char *text;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;
    int *pointer_5;
    int *pointer_6;
    int *pointer_7;
    int *pointer_8;
    int *pointer_9;

    if (is_goodloader_running) {
        local_port_socket = open_local_port_socket(7441, 1);
        pointer_1 = __error();
        if (local_port_socket >= 0) {
            LOW32(pointer_1) = close(local_port_socket);
            return (int)pointer_1;
        }
        if (*pointer_1 != 48)
            return (int)pointer_1;
        sleep(3u);
        if ((int)find_game_process_id(0) > 0 || (value_1 = open("/data/leonida/mods/thirdparty/.goodloader/stop", 513, 438), value_1 < 0) &&
                                                    (pointer_4 = __error(), strerror(*pointer_4))) {
            text = "GoodLoader was not stopped: %s.";
            goto LABEL_30;
        }
        close(value_1);
        local_port_socket_2 = open_local_port_socket(7441, 1);
        pointer_2 = __error();
        if (local_port_socket_2 < 0) {
            if (*pointer_2 != 48)
                goto LABEL_11;
            sleep(1u);
            local_port_socket_2 = open_local_port_socket(7441, 1);
            pointer_5 = __error();
            if (local_port_socket_2 < 0) {
                if (*pointer_5 != 48)
                    goto LABEL_11;
                sleep(1u);
                local_port_socket_2 = open_local_port_socket(7441, 1);
                pointer_6 = __error();
                if (local_port_socket_2 < 0) {
                    if (*pointer_6 != 48)
                        goto LABEL_11;
                    sleep(1u);
                    local_port_socket_2 = open_local_port_socket(7441, 1);
                    pointer_7 = __error();
                    if (local_port_socket_2 < 0) {
                        if (*pointer_7 != 48)
                            goto LABEL_11;
                        sleep(1u);
                        local_port_socket_2 = open_local_port_socket(7441, 1);
                        pointer_8 = __error();
                        if (local_port_socket_2 < 0) {
                            if (*pointer_8 != 48)
                                goto LABEL_11;
                            sleep(1u);
                            local_port_socket_2 = open_local_port_socket(7441, 1);
                            pointer_9 = __error();
                            if (local_port_socket_2 < 0) {
                                if (*pointer_9 == 48)
                                    sleep(1u);
                                goto LABEL_11;
                            }
                        }
                    }
                }
            }
        }
        close(local_port_socket_2);
    LABEL_11:
        local_port_socket_3 = open_local_port_socket(7441, 1);
        pointer_3 = __error();
        if (local_port_socket_3 < 0) {
            if (*pointer_3 == 48) {
                LOW32(pointer_1) = notify_and_log("GoodLoader is busy with its files and stops after that.", value_2);
                return (int)pointer_1;
            }
        } else {
            close(local_port_socket_3);
        }
        text = "GoodLoader has stopped.%s";
        access("/data/leonida/config/goodloader.off", 0);
    LABEL_30:
        LOW32(pointer_1) = notify_and_log(text, value_2);
    }
    return (int)pointer_1;
}

// Searches a folder tree for .asi or .dll files.
int64 folder_has_pc_mods(const char *text, int arg_1) {
    int value_1, value_4;
    uint32 value_2;
    uint64 value_3;
    void *pointer_1;
    void *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char s[512];
    char *buf[22];

    value_1 = 0;
    buf[15] = text;
    HIGH32(buf[16]) = arg_1 - 1;
    while (2) {
        pointer_1 = opendir(buf[15]);
        value_2 = 0;
        if (!pointer_1)
            goto LABEL_4;
        pointer_2 = pointer_1;
        text_1 = (char *)readdir(pointer_1);
        if (!text_1) {
        LABEL_2:
            value_2 = 0;
            goto LABEL_3;
        }
        text_2 = text_1;
        while (value_1) {
            if (arg_1 && text_2[8] != 46 && snprintf(s, 0x200u, "%s/%s", buf[15], text_2 + 8) <= 511 && !stat(s, buf) &&
                ((int64)buf[1] & 0xF000) == 0x4000 && (uint32)folder_has_pc_mods(s, HIGH_INT32(buf[16]))) {
                goto LABEL_23;
            }
        LABEL_9:
            text_2 = (char *)readdir(pointer_2);
            if (!text_2)
                goto LABEL_2;
        }
        text_3 = text_2 + 8;
        value_3 = strlen(text_3);
        if (value_3 < 5)
            goto LABEL_9;
        if (*text_3 == 46)
            goto LABEL_9;
        text_4 = &text_3[value_3 - 4];
        value_4 = value_3;
        if (strcasecmp(text_4, ".asi")) {
            if (strcasecmp(text_4, ".dll"))
                goto LABEL_9;
        }
        if (value_4 < 5)
            goto LABEL_9;
    LABEL_23:
        value_2 = 1;
    LABEL_3:
        closedir(pointer_2);
    LABEL_4:
        if ((value_2 | value_1++) == 0)
            continue;
        return value_2;
    }
}

extern Vec256 ymmword_370E250;
extern Vec256 ymmword_370E230;
extern Vec256 ymmword_370E210;

// Lists PC mods and switches them on or off for the menu.
int64 handle_mods_request(void *pointer_1, int64 arg_1) {
    double amount_1, amount_2, amount_3;
    uint64 value_1, value_3, value_8, value_9, value_10, value_12, value_14, value_15, value_16, value_18, value_20, value_21, value_25,
        value_29;
    uint64 value_35, value_37, value_44, value_46, value_47, value_49, value_54;
    int value_2, value_4, value_5, value_6, value_24, value_26, value_30, value_31, value_42, value_43, value_52, value_55, value_56,
        value_57;
    int value_58, value_59, current_goodloader_counter_b, current_goodloader_status_bits;
    uint32 write_file_atomically_2, value_53, current_goodloader_process_value;
    int64 value_7, value_11, value_17, value_22, value_27, value_32, value_33, value_34, value_36, current_goodloader_counter_a, value_41,
        current_goodloader_counter_a_2, value_48, current_goodloader_counter_a_3;
    int64 value_51, value_60, current_goodloader_counter_a_4;
    uint8 value_13, value_23, value_38, value_39, value_50;
    char value_19, value_40, value_61, value_62;
    bool value_28, value_45;
    int128 wide_1;
    Vec256 current_file_transfer_buffer, vector_1, vector_2;
    BOOL value_63;
    uint32 *pointer_2;
    void *malloc_thunk_2;
    void *pointer_3;
    uint8 *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    char *text_2;
    char *text_3;
    uint8 *pointer_6;
    char *text_4;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    char *text_5;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    char *text_6;
    uint32 *pointer_15;
    uint32 *pointer_16;
    void *pointer_17;
    void *pointer_18;
    char *text_7;
    char *text_8;
    uint8 *pointer_19;
    char *text_9;
    uint8 *pointer_20;
    uint8 *pointer_21;
    uint8 *pointer_22;
    char *text_10;
    char *current_goodloader_status_byte;
    char *current_goodloader_status_byte_2;
    char *text_11;
    char *text;
    uint8 *pointer_23;
    char *text_12;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    int *pointer_28;
    char *current_goodloader_status_byte_3;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    void *pointer_29;
    char *text_18;
    char *text_19;
    void *pointer_30;
    uint8 dest[304];
    void *buf;
    void *ptr_;
    char *text_20;
    void *src;

    pointer_2 = (uint32 *)arg_1;
    malloc_thunk_2 = malloc_thunk(0x80080u);
    if ((uint32)pointer_1 == 33)
        is_goodloader_running = goodloader_process_value != 0;
    if (malloc_thunk_2) {
        amount_1 = *(double *)ymmword_370E250.m256_f32;
        amount_2 = *(double *)ymmword_370E230.m256_f32;
        amount_3 = *(double *)ymmword_370E210.m256_f32;
        current_goodloader_process_value = goodloader_process_value;
        LOW32(buf) = (uint32)pointer_1;
        value_63 = goodloader_process_value != 0;
        ptr_ = malloc_thunk_2;
        value_60 = arg_1;
        vector_2 = goodloader_block_370e250;
        vector_1 = goodloader_block_370e230;
        current_file_transfer_buffer = file_transfer_buffer;
        HIGH8(vector_2.m256_f32[7]) = 0;
        memset(request_payload_buffer, 0, 0x2680u);
        *(uint32 *)request_payload_body = 1;
        LOW32(value_1) = ((int64 (*)())open_local_port_socket)(7441, 1, amount_1, amount_3, amount_2);
        value_2 = *__error();
        if ((value_1 & 0x80000000) == 0LL)
            close(value_1);
        goodloader_status_bits = (value_1 & 0x80000000) != 0LL && value_2 == 48;
        is_goodloader_allowed = access("/data/leonida/config/goodloader.off", 0) != 0;
        is_goodloader_running &= goodloader_status_bits;
        goodloader_int_370e200 = is_goodloader_running;
        pointer_3 = fopen("/data/leonida/mods/thirdparty/state.txt", "rb");
        if (pointer_3) {
            value_1 = (uint64)pointer_3;
            value_3 = fread(ptr_, 1u, 0x40000u, pointer_3);
            if (__isthreaded)
                value_4 = ferror((void *)value_1);
            else
                value_4 = (AT(uint32, value_1, 16) >> 6) & 1;
            fclose((void *)value_1);
            value_6 = -27;
            if (value_3 != 0x40000)
                value_6 = value_3;
            if (value_4)
                goto LABEL_123;
        } else {
            value_6 = -*__error();
        }
        if (value_6 > 0) {
            pointer_4 = ptr_;
            current_goodloader_counter_b = goodloader_counter_b;
            text_1 = (char *)ptr_ + (uint32)value_6;
            current_goodloader_status_bits = goodloader_status_bits;
            text_20 = text_1;
            current_goodloader_counter_a_4 = (uint32)goodloader_counter_a;
            do {
                while (1) {
                    pointer_5 = pointer_4;
                    value_1 = (uint64)memchr(pointer_4, 10, (uint8 *)(text_1) - (uint8 *)(pointer_4));
                    text_2 = (char *)(value_1 + 1);
                    memset(dest, 0, 300);
                    *(uint32 *)&dest[300] = 1;
                    if (!value_1) {
                        value_1 = (uint64)text_1;
                        text_2 = (char *)text_1;
                    }
                    src = text_2;
                    text_3 = (char *)memchr(pointer_5, 124, value_1 - (uint64)pointer_5);
                    if (!text_3)
                        goto LABEL_17;
                    pointer_6 = text_3;
                    text_4 = (char *)memchr(text_3 + 1, 124, value_1 - (uint64)(text_3 + 1));
                    if (!text_4)
                        goto LABEL_17;
                    pointer_7 = text_4 + 1;
                    value_7 = ((int64 (*)(char *, int64, uint64, double))0x56C4FD0LL)(text_4 + 1, 124, value_1 - (uint64)(text_4 + 1), 0.0);
                    if (!value_7) {
                        text_1 = text_20;
                        goto LABEL_17;
                    }
                    value_8 = value_7;
                    pointer_4 = src;
                    if (src != (void *)value_1 && *pointer_5 != 35)
                        break;
                    text_1 = text_20;
                    if (src >= text_20)
                        goto LABEL_123;
                }
                if (pointer_5 < pointer_6) {
                    while (*pointer_5 <= 0x20u) {
                        if (++pointer_5 == pointer_6) {
                            pointer_5 = pointer_6;
                            break;
                        }
                    }
                }
                value_9 = pointer_6 - pointer_5;
                do {
                    pointer_8 = pointer_6;
                    value_10 = value_9;
                    if (pointer_6 <= pointer_5)
                        break;
                    --pointer_6;
                    --value_9;
                } while (*(pointer_8 - 1) < 0x21u);
                value_11 = 95;
                if (value_10 < 0x5F)
                    value_11 = value_10;
                if (pointer_8 != pointer_5 && value_10 >= 0x60) {
                    while ((char)pointer_5[value_11] <= -65) {
                        value_12 = value_11 - 1;
                        if (value_11 - 1 < value_10) {
                            if (--value_11)
                                continue;
                        }
                        goto LABEL_44;
                    }
                }
                value_12 = value_11;
            LABEL_44:
                memcpy(dest, pointer_5, value_12);
                dest[value_12] = 0;
                value_13 = dest[0];
                if (dest[0]) {
                    pointer_9 = &dest[1];
                    do {
                        if (value_13 <= 0x1Fu)
                            *(pointer_9 - 1) = 32;
                        value_13 = *pointer_9++;
                    } while (value_13);
                }
                if ((uint64)pointer_7 < value_8) {
                    while (*pointer_7 <= 0x20u) {
                        if (++pointer_7 == (uint8 *)value_8) {
                            pointer_7 = (uint8 *)value_8;
                            break;
                        }
                    }
                }
                value_14 = value_8;
                value_15 = value_8 - (uint64)pointer_7;
                do {
                    pointer_10 = (uint8 *)value_14;
                    value_16 = value_15;
                    if (value_14 <= (uint64)pointer_7)
                        break;
                    --value_14;
                    --value_15;
                } while (*(pointer_10 - 1) < 0x21u);
                value_17 = 15;
                if (value_16 < 0xF)
                    value_17 = value_16;
                if (pointer_10 != pointer_7 && value_16 >= 0x10) {
                    while ((char)pointer_7[value_17] <= -65) {
                        value_18 = value_17 - 1;
                        if (value_17 - 1 < value_16) {
                            if (--value_17)
                                continue;
                        }
                        goto LABEL_65;
                    }
                }
                value_18 = value_17;
            LABEL_65:
                memcpy(&value_61, pointer_7, value_18);
                *(&value_61 + value_18) = 0;
                value_19 = value_61;
                if (value_61) {
                    text_5 = &value_62;
                    do {
                        if ((uint8)value_19 <= 0x1Fu)
                            *(text_5 - 1) = 32;
                        value_19 = *text_5++;
                    } while (value_19);
                }
                pointer_11 = (uint8 *)(value_8 + 1);
                pointer_12 = memchr((void *)(value_8 + 1), 124, value_1 + ~value_8);
                if (!pointer_12)
                    pointer_12 = (uint8 *)value_1;
                if (pointer_11 >= pointer_12) {
                    text_1 = text_20;
                } else {
                    text_1 = text_20;
                    while (*pointer_11 <= 0x20u) {
                        if (++pointer_11 == pointer_12) {
                            pointer_11 = pointer_12;
                            break;
                        }
                    }
                }
                value_20 = pointer_12 - pointer_11;
                do {
                    pointer_13 = pointer_12;
                    value_21 = value_20;
                    if (pointer_12 <= pointer_11)
                        break;
                    --pointer_12;
                    --value_20;
                } while (*(pointer_13 - 1) < 0x21u);
                value_22 = 199;
                if (value_21 < 0xC7)
                    value_22 = value_21;
                if (pointer_13 != pointer_11 && value_21 >= 0xC8) {
                    while ((char)pointer_11[value_22] <= -65) {
                        value_1 = value_22 - 1;
                        if (value_22 - 1 < value_21) {
                            if (--value_22)
                                continue;
                        }
                        goto LABEL_90;
                    }
                }
                value_1 = value_22;
            LABEL_90:
                memcpy(&dest[96], pointer_11, value_1);
                dest[value_1 + 96] = 0;
                value_23 = dest[96];
                if (dest[96]) {
                    pointer_14 = &dest[97];
                    do {
                        if (value_23 <= 0x1Fu)
                            *(pointer_14 - 1) = 32;
                        value_23 = *pointer_14++;
                    } while (value_23);
                }
                if (!dest[0])
                    goto LABEL_17;
                LOW32(value_1) = *(uint32 *)&dest[296];
                if (*(uint32 *)&dest[296] <= 4uLL) {
                    text_6 = &goodloader_data_b0506c[4 * *(uint32 *)&dest[296]];
                    while (strcasecmp(&value_61, &goodloader_data_b0506c[*(int *)text_6])) {
                        LOW32(value_1) = value_1 + 1;
                        text_6 += 4;
                        if ((uint32)value_1 == 5)
                            goto LABEL_105;
                    }
                }
                *(uint32 *)&dest[296] = value_1;
                if ((uint32)value_1 == 5) {
                LABEL_105:
                    text_1 = text_20;
                    *(uint32 *)&dest[296] = 0;
                    if (!current_goodloader_status_bits)
                        goto LABEL_114;
                } else {
                    if ((uint32)value_1 == 2) {
                        text_1 = text_20;
                        if (!current_goodloader_status_bits) {
                            value_24 = 0;
                        LABEL_113:
                            *(uint32 *)&dest[296] = value_24;
                            goto LABEL_114;
                        }
                        goto LABEL_114;
                    }
                    text_1 = text_20;
                    if (current_goodloader_status_bits == 0 || (uint32)value_1 != 0) {
                        if ((uint32)value_1 != 1 || *(uint64 *)&dest[96] ^ 0x6465656E20746F6ELL | *(uint16 *)&dest[104] ^ 0x6465LL)
                            goto LABEL_114;
                        value_24 = 5;
                        goto LABEL_113;
                    }
                }
                if (v_ptestz((Vec128)(goodloader_block_ab89a0 ^ *(uint128 *)&dest[96] |
                                      *(uint32 *)&dest[112] ^ (uint128)goodloader_block_ab74a0),
                             (Vec128)(goodloader_block_ab89a0 ^ *(uint128 *)&dest[96] |
                                      *(uint32 *)&dest[112] ^ (uint128)goodloader_block_ab74a0))) {
                    value_24 = 2;
                    goto LABEL_113;
                }
            LABEL_114:
                if (v_ptestz(
                        (Vec128)(goodloader_block_ab8020 ^ *(uint128 *)&dest[96] | goodloader_block_ab6750 ^ *(uint128 *)&dest[101]),
                        (Vec128)(goodloader_block_ab8020 ^ *(uint128 *)&dest[96] | goodloader_block_ab6750 ^ *(uint128 *)&dest[101]))) {
                    dest[96] = 0;
                }
                if (v_ptestz(
                        (Vec128)(goodloader_block_ab8560 ^ *(uint128 *)&dest[96] | goodloader_block_ab6be0 ^ *(uint128 *)&dest[109]),
                        (Vec128)(goodloader_block_ab8560 ^ *(uint128 *)&dest[96] | goodloader_block_ab6be0 ^ *(uint128 *)&dest[109]))) {
                    dest[96] = 0;
                }
                if (v_ptestz((Vec128)(goodloader_block_ab9160 ^ *(uint128 *)&dest[96] | goodloader_block_ab8220 ^ *(uint128 *)&dest[99]),
                             (Vec128)(goodloader_block_ab9160 ^ *(uint128 *)&dest[96] | goodloader_block_ab8220 ^ *(uint128 *)&dest[99]))) {
                    dest[96] = 0;
                    if ((uint32)current_goodloader_counter_a_4 > 0x1F) {
                    LABEL_122:
                        goodloader_counter_b = ++current_goodloader_counter_b;
                        goto LABEL_17;
                    }
                } else if ((uint32)current_goodloader_counter_a_4 > 0x1F) {
                    goto LABEL_122;
                }
                LOW32(value_1) = current_goodloader_counter_a_4 + 1;
                goodloader_counter_a = current_goodloader_counter_a_4 + 1;
                memcpy(&request_payload_buffer[76 * (uint32)current_goodloader_counter_a_4 + 32], dest, 0x130u);
                current_goodloader_counter_a_4 = (uint32)value_1;
            LABEL_17:
                pointer_4 = src;
            } while (src < text_1);
        }
    LABEL_123:
        if (!goodloader_counter_b) {
            LOW8(value_1) = 1;
            value_27 = 0;
            do {
                pointer_17 = opendir((char *)&goodloader_data_b00b00 + *((int *)&goodloader_data_b00b00 + value_27));
                if (pointer_17) {
                    pointer_18 = pointer_17;
                    LOW32(src) = value_1;
                    text_7 = (char *)readdir(pointer_17);
                    if (text_7) {
                        text_8 = text_7;
                        do {
                            pointer_19 = text_8 + 8;
                            memset(dest, 0, 300);
                            *(uint32 *)&dest[300] = 1;
                            value_29 = strlen(text_8 + 8);
                            if (value_29 >= 5 && *pointer_19 != 46) {
                                text_9 = &pointer_19[value_29 - 4];
                                value_30 = value_29;
                                if (!strcasecmp(text_9, ".asi") || !strcasecmp(text_9, ".dll")) {
                                    value_31 = value_30 - 4;
                                    if (value_30 != 4) {
                                        value_32 = value_31;
                                        pointer_20 = &pointer_19[value_31];
                                        if (value_30 >= 5) {
                                            value_33 = value_32;
                                            while (*pointer_19 <= 0x20u) {
                                                ++pointer_19;
                                                if (!--value_33) {
                                                    pointer_19 = pointer_20;
                                                    break;
                                                }
                                            }
                                        }
                                        value_34 = (uint8 *)(&text_8[value_32]) - (uint8 *)(pointer_19) + 8;
                                        do {
                                            pointer_21 = pointer_20;
                                            value_35 = value_34;
                                            if (pointer_20 <= pointer_19)
                                                break;
                                            --pointer_20;
                                            --value_34;
                                        } while (*(pointer_21 - 1) < 0x21u);
                                        value_36 = 95;
                                        if (value_35 < 0x5F)
                                            value_36 = value_35;
                                        if (pointer_21 == pointer_19) {
                                            value_37 = value_36;
                                        } else {
                                            if (value_35 >= 0x60) {
                                                while ((char)pointer_19[value_36] <= -65) {
                                                    value_37 = value_36 - 1;
                                                    if (value_36 - 1 < value_35) {
                                                        if (--value_36)
                                                            continue;
                                                    }
                                                    goto LABEL_158;
                                                }
                                            }
                                            value_37 = value_36;
                                        }
                                    LABEL_158:
                                        memcpy(dest, pointer_19, value_37);
                                        dest[value_37] = 0;
                                        value_38 = dest[0];
                                        if (dest[0]) {
                                            pointer_22 = &dest[1];
                                            do {
                                                if (value_38 <= 0x1Fu)
                                                    *(pointer_22 - 1) = 32;
                                                value_38 = *pointer_22++;
                                            } while (value_38);
                                            value_39 = dest[0];
                                            if (dest[0]) {
                                                if (memchr("=|/\\", dest[0], 5u) ||
                                                    value_39 <= 0x3Fu && ((1LL << value_39) & 0x800000800000001LL) != 0)
                                                    dest[0] = 95;
                                                value_40 = dest[1];
                                                text_10 = &dest[2];
                                                while (value_40) {
                                                    if (memchr("=|/\\", value_40, 5u))
                                                        *(text_10 - 1) = 95;
                                                    value_40 = *text_10++;
                                                }
                                            }
                                        }
                                        current_goodloader_counter_a = (uint32)goodloader_counter_a;
                                        if (goodloader_counter_a) {
                                            current_goodloader_status_byte = goodloader_status_byte;
                                            value_41 = 0;
                                            while (!(uint32)is_same_mod_name(current_goodloader_status_byte, dest)) {
                                                ++value_41;
                                                current_goodloader_status_byte += 304;
                                                if (current_goodloader_counter_a == value_41)
                                                    goto LABEL_180;
                                            }
                                            if ((uint32)current_goodloader_counter_a != (uint32)value_41)
                                                goto LABEL_134;
                                        LABEL_180:
                                            current_goodloader_counter_a_2 = current_goodloader_counter_a;
                                            if ((uint32)current_goodloader_counter_a > 0x1F) {
                                                ++goodloader_counter_b;
                                                goto LABEL_134;
                                            }
                                        } else {
                                            current_goodloader_counter_a_2 = 0;
                                        }
                                        goodloader_counter_a = current_goodloader_counter_a + 1;
                                        memcpy(&request_payload_buffer[76 * current_goodloader_counter_a_2 + 32], dest, 0x130u);
                                    }
                                }
                            }
                        LABEL_134:
                            text_8 = (char *)readdir(pointer_18);
                        } while (text_8);
                    }
                    closedir(pointer_18);
                    LOW8(value_1) = (uint8)src;
                }
                value_27 = 1;
                value_28 = ((goodloader_counter_b == 0) & (uint8)value_1) == 0;
                LOW32(value_1) = 0;
            } while (!value_28);
        }
        pointer_15 = fopen("/data/leonida/mods/thirdparty/switches.cfg", "rb");
        if (pointer_15) {
            pointer_16 = pointer_15;
            value_25 = fread(ptr_, 1u, 0x40000u, pointer_15);
            if (__isthreaded)
                value_26 = ferror(pointer_16);
            else
                value_26 = (pointer_16[4] >> 6) & 1;
            fclose(pointer_16);
            value_42 = -27;
            value_43 = -5;
            if (value_25 != 0x40000)
                value_42 = value_25;
            if (value_26)
                goto LABEL_223;
        } else {
            value_42 = -*__error();
        }
        if (value_42 > 0 && goodloader_counter_a) {
            current_goodloader_status_byte_2 = goodloader_status_byte;
            text_11 = (char *)&goodloader_data_370e2d1;
            do {
                if ((uint32)((int64 (*)())find_mod_switch_line)(ptr_)) {
                    wide_1 = *(uint128 *)dest;
                    value_45 = 1;
                    switch (*(uint64 *)&dest[8] + ~*(uint64 *)dest) {
                    case 0LL:
                        value_44 = 1;
                        text = "0";
                        goto LABEL_191;
                    case 1LL:
                        value_44 = 2;
                        text = "no";
                        goto LABEL_191;
                    case 2LL:
                        value_44 = 3;
                        text = "off";
                        goto LABEL_191;
                    case 4LL:
                        value_44 = 5;
                        text = "false";
                    LABEL_191:
                        value_45 = strncasecmp(*(char **)dest, text, value_44) != 0;
                        goto LABEL_192;
                    case 6LL:
                        if (strncasecmp(*(char **)dest, "crashed", 7u))
                            goto LABEL_192;
                        *((uint32 *)current_goodloader_status_byte_2 + 75) = 0;
                        if (*((uint32 *)current_goodloader_status_byte_2 + 74) == 4)
                            goto LABEL_193;
                        pointer_23 = *(uint8 **)&dest[16];
                        *((uint32 *)current_goodloader_status_byte_2 + 74) = 4;
                        text_12 = (char *)memchr(*((void **)&wide_1 + 1), 35, (uint64)&pointer_23[-*((uint64 *)&wide_1 + 1)]);
                        if (!text_12)
                            goto LABEL_193;
                        pointer_24 = text_12 + 1;
                        if (pointer_24 >= pointer_23)
                            goto LABEL_206;
                        break;
                    default:
                    LABEL_192:
                        *((uint32 *)current_goodloader_status_byte_2 + 75) = value_45;
                        goto LABEL_193;
                    }
                    while (*pointer_24 <= 0x20u) {
                        if (++pointer_24 == pointer_23) {
                            pointer_24 = pointer_23;
                            break;
                        }
                    }
                LABEL_206:
                    pointer_25 = (uint8 *)(current_goodloader_status_byte_2 + 96);
                    value_46 = pointer_23 - pointer_24;
                    do {
                        pointer_26 = pointer_23;
                        value_47 = value_46;
                        if (pointer_23 <= pointer_24)
                            break;
                        --pointer_23;
                        --value_46;
                    } while (*(pointer_26 - 1) < 0x21u);
                    value_48 = 199;
                    if (value_47 < 0xC7)
                        value_48 = value_47;
                    if (value_47 > 0xC7 && pointer_26 != pointer_24) {
                        while ((char)pointer_24[value_48] <= -65) {
                            value_49 = value_48 - 1;
                            if (value_48 - 1 < value_47) {
                                if (--value_48)
                                    continue;
                            }
                            goto LABEL_217;
                        }
                    }
                    value_49 = value_48;
                LABEL_217:
                    memcpy(current_goodloader_status_byte_2 + 96, pointer_24, value_49);
                    pointer_25[value_49] = 0;
                    value_50 = *pointer_25;
                    if (*pointer_25) {
                        pointer_27 = (uint8 *)text_11;
                        do {
                            if (value_50 <= 0x1Fu)
                                *(pointer_27 - 1) = 32;
                            value_50 = *pointer_27++;
                        } while (value_50);
                    }
                }
            LABEL_193:
                current_goodloader_status_byte_2 += 304;
                text_11 += 304;
            } while (current_goodloader_status_byte_2 < (char *)&request_payload_buffer[76 * goodloader_counter_a + 32]);
        }
        value_43 = value_42;
    LABEL_223:
        if ((uint32)buf != 32 || LOW8(current_file_transfer_buffer.m256_f32[0])) {
            write_file_atomically_2 = 0;
            if ((uint32)buf != 32)
                goto LABEL_265;
            current_goodloader_counter_a_3 = (uint32)goodloader_counter_a;
            if (goodloader_counter_a) {
                current_goodloader_status_byte_3 = goodloader_status_byte;
                value_51 = 0;
                LOW32(src) = value_43;
                while ((uint32)strcmp(current_goodloader_status_byte_3, &current_file_transfer_buffer)) {
                    ++value_51;
                    current_goodloader_status_byte_3 += 304;
                    if (current_goodloader_counter_a_3 == value_51) {
                        write_file_atomically_2 = -3;
                        goto LABEL_265;
                    }
                }
                value_43 = (int)src;
            } else {
                LOW32(value_51) = 0;
            }
            write_file_atomically_2 = -3;
            if ((uint32)value_51 == (uint32)current_goodloader_counter_a_3)
                goto LABEL_265;
            if (value_43 != -2 && value_43 < 0) {
                write_file_atomically_2 = value_43;
                goto LABEL_265;
            }
            text_13 = (char *)ptr_;
            text_14 = "off";
            value_52 = value_43;
            value_53 = value_43 & ~(value_43 >> 31);
            text_15 = (char *)0x40000LL + (uint64)ptr_;
            if (current_goodloader_process_value)
                text_14 = "on";
            text_20 = text_14;
            if ((uint32)((int64 (*)())find_mod_switch_line)(ptr_)) {
                current_goodloader_process_value = value_53;
                text_16 = *(char **)dest;
                value_54 = *(uint32 *)dest - (int)text_13;
                src = (void *)(*(uint64 *)dest - (uint64)text_13);
                memcpy(text_15, text_13, value_54);
                buf = text_15;
                text_17 = &text_15[value_54];
                pointer_29 = *(void **)&dest[8];
                if (text_16 == *(char **)&dest[8]) {
                    text_18 = &byte_a816a4;
                    if (*(text_16 - 1) == 61)
                        text_18 = " ";
                } else {
                    text_18 = &byte_a816a4;
                }
                value_55 = snprintf(text_17, 8u, "%s%s", text_18, text_20);
                value_56 = (uint32)src + value_55;
                src = pointer_29;
                if ((uint8 *)((uint8 *)pointer_29) - (uint8 *)(text_16) == 7) {
                    value_57 = strncasecmp(text_16, "crashed", 7u);
                    text_15 = (char *)buf;
                    if (!value_57) {
                        pointer_30 = (void *)(*(uint64 *)&dest[16] - 1LL);
                        if (*(uint8 *)(*(uint64 *)&dest[16] - 1LL) != 13)
                            pointer_30 = *(void **)&dest[16];
                        src = pointer_30;
                    }
                } else {
                    text_15 = (char *)buf;
                }
                value_58 = current_goodloader_process_value + (uint32)ptr_ - (uint32)src;
                memcpy(&text_15[value_56], src, (uint8 *)ptr_ + current_goodloader_process_value - (uint8 *)src);
                value_59 = value_58 + value_56;
            } else {
                LOW32(src) = value_52;
                memcpy(text_15, text_13, value_53);
                if ((int)src <= 0) {
                    text_19 = &byte_a816a4;
                } else {
                    text_19 = "\n";
                    if (text_13[value_53 - 1] == 10)
                        text_19 = &byte_a816a4;
                }
                value_59 =
                    value_53 + snprintf(&text_15[value_53], 0x80u, "%s%s = %s\n", text_19, (char *)&current_file_transfer_buffer, text_20);
            }
            write_file_atomically_2 = write_file_atomically("/data/leonida/mods/thirdparty/switches.cfg", text_15, value_59);
            if (write_file_atomically_2)
                goto LABEL_265;
            request_payload_buffer[76 * (uint32)value_51 + 107] = value_63;
        } else {
            if (current_goodloader_process_value) {
                if (remove("/data/leonida/config/goodloader.off")) {
                    if (*__error() != 2) {
                        pointer_28 = __error();
                        write_file_atomically_2 = -*pointer_28;
                        if (*pointer_28)
                            goto LABEL_265;
                    }
                }
            } else {
                write_file_atomically_2 = write_file_atomically(
                    "/data/leonida/config/goodloader.off",
                    "While this file is here Leonida does not start GoodLoader (Plugin Loader Menu -> PC mods).\n", 91);
                if (write_file_atomically_2) {
                LABEL_265:
                    free_thunk(ptr_);
                    pointer_2 = (uint32 *)value_60;
                    value_5 = 304 * goodloader_counter_a + 128;
                    goto LABEL_266;
                }
            }
            is_goodloader_allowed = value_63;
        }
        write_file_atomically_2 = 0;
        goto LABEL_265;
    }
    write_file_atomically_2 = -12;
    value_5 = 0;
LABEL_266:
    *pointer_2 = value_5;
    return write_file_atomically_2;
}

// ============================================================================
//  Mod Switches
// ============================================================================

// Compares two mod file names ignoring the .asi or .dll ending.
int64 is_same_mod_name(char *s1, char *s2) {
    uint64 value_1, value_2, value_4, value_5;
    int value_3, value_6;
    int64 result;

    value_1 = strlen(s1);
    value_2 = value_1;
    value_3 = 0;
    if (value_1 >= 5 && *s1 != 46 && (!strcasecmp(&s1[value_1 - 4], ".asi") || !strcasecmp(&s1[value_2 - 4], ".dll")))
        value_3 = value_2 - 4;
    value_4 = strlen(s2);
    value_5 = value_4;
    if (value_4 >= 5 && *s2 != 46 && (!strcasecmp(&s2[value_4 - 4], ".asi") || !strcasecmp(&s2[value_5 - 4], ".dll"))) {
        value_6 = value_5 - 4;
        if (value_3)
            LOW32(value_2) = value_3;
        if ((uint32)value_5 == 4)
            value_6 = 4;
        LOW32(value_5) = value_6;
    } else if (value_3) {
        LOW32(value_2) = value_3;
    }
    result = 0;
    if ((uint32)value_2) {
        if ((uint32)value_2 == (uint32)value_5)
            return strncasecmp(s1, s2, (int)value_2) == 0;
    }
    return result;
}

// Finds the line of a mod in the switches file.
int64 find_mod_switch_line(char *src, int arg_1, char *text_1, uint8 **pointer_1) {
    int64 value_1;
    int value_2;
    uint64 value_3, value_4, value_6, value_8;
    int64 value_5;
    char value_7, dest, value_9;
    uint32 value_10;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 **pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_5;
    uint8 *pointer_8;
    char *text_6;
    uint8 *pointer_9;
    char *text_7;
    uint8 *pointer_10;
    char *text_8;
    char *s2;
    char *text_9;
    uint8 **pointer_11;

    pointer_11 = pointer_1;
    s2 = text_1;
    if (arg_1 <= 0) {
        return 0;
    } else {
        text_2 = src;
        text_3 = src;
        value_10 = 0;
        text_9 = src;
        text_4 = &src[arg_1];
        text_8 = text_4;
        do {
            pointer_3 = (uint8 *)text_3;
            pointer_4 = (uint8 *)memchr(text_3, 10, text_4 - text_3);
            text_3 = (char *)(pointer_4 + 1);
            if (!pointer_4) {
                pointer_4 = (uint8 *)text_4;
                text_3 = text_4;
            }
            if (pointer_3 == (uint8 *)text_2 && pointer_4 - pointer_3 >= 3)
                pointer_3 += 3 * ((*(uint16 *)pointer_3 ^ 0xBBEF | pointer_3[2] ^ 0xBF) == 0);
            if (pointer_3 < pointer_4) {
                value_1 = pointer_4 - pointer_3;
                while (*pointer_3 <= 0x20u) {
                    ++pointer_3;
                    if (!--value_1) {
                        pointer_3 = pointer_4;
                        break;
                    }
                }
            }
            if (pointer_3 != pointer_4) {
                value_2 = *pointer_3;
                if (value_2 != 35 && value_2 != 59) {
                    pointer_5 = (uint8 *)memchr(pointer_3, 61, pointer_4 - pointer_3);
                    if (pointer_5) {
                        pointer_6 = pointer_5;
                        if (pointer_3 < pointer_5) {
                            while (*pointer_3 <= 0x20u) {
                                if (++pointer_3 == pointer_5) {
                                    pointer_3 = pointer_5;
                                    break;
                                }
                            }
                        }
                        value_3 = pointer_5 - pointer_3;
                        do {
                            pointer_7 = pointer_5;
                            value_4 = value_3;
                            if (pointer_5 <= pointer_3)
                                break;
                            --pointer_5;
                            --value_3;
                        } while (*(pointer_7 - 1) < 0x21u);
                        value_5 = 95;
                        if (value_4 < 0x5F)
                            value_5 = value_4;
                        if (pointer_7 != pointer_3 && value_4 >= 0x60) {
                            while ((char)pointer_3[value_5] <= -65) {
                                value_6 = value_5 - 1;
                                if (value_5 - 1 < value_4) {
                                    if (--value_5)
                                        continue;
                                }
                                goto LABEL_35;
                            }
                        }
                        value_6 = value_5;
                    LABEL_35:
                        memcpy(&dest, pointer_3, value_6);
                        *(&dest + value_6) = 0;
                        text_2 = text_9;
                        value_7 = dest;
                        if (dest) {
                            text_5 = &value_9;
                            do {
                                if ((uint8)value_7 <= 0x1Fu)
                                    *(text_5 - 1) = 32;
                                value_7 = *text_5++;
                            } while (value_7);
                        }
                        if (is_same_mod_name(&dest, s2)) {
                            pointer_8 = pointer_6 + 1;
                            text_6 = (char *)&pointer_4[~(uint64)pointer_6];
                            do {
                                pointer_9 = pointer_8;
                                value_8 = (uint64)text_6;
                                if (pointer_8 >= pointer_4)
                                    break;
                                ++pointer_8;
                                --text_6;
                            } while (*pointer_9 < 0x21u);
                            text_7 = (char *)memchr(pointer_9, 35, value_8);
                            if (!text_7)
                                text_7 = (char *)pointer_4;
                            do {
                                pointer_10 = (uint8 *)text_7;
                                if (text_7 <= (char *)pointer_9)
                                    break;
                                --text_7;
                            } while (*(pointer_10 - 1) < 0x21u);
                            pointer_2 = pointer_11;
                            value_10 = 1;
                            *pointer_11 = pointer_9;
                            pointer_2[1] = pointer_10;
                            pointer_2[2] = pointer_4;
                        }
                    }
                }
            }
            text_4 = text_8;
        } while (text_3 < text_8);
    }
    return value_10;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Asks a running GoodLoader to stop and reports whether it did.
int stop_goodloader_927a0() {
    int local_port_socket, value_1, local_port_socket_2, local_port_socket_3;
    char value_2;
    int *pointer_1;
    char *text;
    int *pointer_2;
    int *pointer_3;
    int *pointer_4;
    int *pointer_5;
    int *pointer_6;
    int *pointer_7;
    int *pointer_8;
    int *pointer_9;

    if (is_goodloader_running_v1003) {
        local_port_socket = open_local_port_socket_92fb0(7441, 1);
        pointer_1 = __error();
        if (local_port_socket >= 0) {
            LOW32(pointer_1) = close(local_port_socket);
            return (int)pointer_1;
        }
        if (*pointer_1 != 48)
            return (int)pointer_1;
        sleep(3u);
        if ((int)find_game_process_id_7f0c0(0) > 0 ||
            (value_1 = open("/data/leonida/mods/thirdparty/.goodloader/stop", 513, 438), value_1 < 0) &&
                (pointer_4 = __error(), strerror(*pointer_4))) {
            text = "GoodLoader was not stopped: %s.";
            goto LABEL_30;
        }
        close(value_1);
        local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
        pointer_2 = __error();
        if (local_port_socket_2 < 0) {
            if (*pointer_2 != 48)
                goto LABEL_11;
            sleep(1u);
            local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
            pointer_5 = __error();
            if (local_port_socket_2 < 0) {
                if (*pointer_5 != 48)
                    goto LABEL_11;
                sleep(1u);
                local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
                pointer_6 = __error();
                if (local_port_socket_2 < 0) {
                    if (*pointer_6 != 48)
                        goto LABEL_11;
                    sleep(1u);
                    local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
                    pointer_7 = __error();
                    if (local_port_socket_2 < 0) {
                        if (*pointer_7 != 48)
                            goto LABEL_11;
                        sleep(1u);
                        local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
                        pointer_8 = __error();
                        if (local_port_socket_2 < 0) {
                            if (*pointer_8 != 48)
                                goto LABEL_11;
                            sleep(1u);
                            local_port_socket_2 = open_local_port_socket_92fb0(7441, 1);
                            pointer_9 = __error();
                            if (local_port_socket_2 < 0) {
                                if (*pointer_9 == 48)
                                    sleep(1u);
                                goto LABEL_11;
                            }
                        }
                    }
                }
            }
        }
        close(local_port_socket_2);
    LABEL_11:
        local_port_socket_3 = open_local_port_socket_92fb0(7441, 1);
        pointer_3 = __error();
        if (local_port_socket_3 < 0) {
            if (*pointer_3 == 48) {
                LOW32(pointer_1) = notify_and_log_7efb0("GoodLoader is busy with its files and stops after that.", value_2);
                return (int)pointer_1;
            }
        } else {
            close(local_port_socket_3);
        }
        text = "GoodLoader has stopped.%s";
        access("/data/leonida/config/goodloader.off", 0);
    LABEL_30:
        LOW32(pointer_1) = notify_and_log_7efb0(text, value_2);
    }
    return (int)pointer_1;
}

// Searches a folder tree for .asi or .dll files.
int64 folder_has_pc_mods_92e00(const char *text, int arg_1) {
    int value_1, value_4;
    uint32 value_2;
    uint64 value_3;
    void *pointer_1;
    void *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char s[512];
    char *buf[22];

    value_1 = 0;
    buf[15] = text;
    HIGH32(buf[16]) = arg_1 - 1;
    while (2) {
        pointer_1 = opendir(buf[15]);
        value_2 = 0;
        if (!pointer_1)
            goto LABEL_4;
        pointer_2 = pointer_1;
        text_1 = (char *)readdir(pointer_1);
        if (!text_1) {
        LABEL_2:
            value_2 = 0;
            goto LABEL_3;
        }
        text_2 = text_1;
        while (value_1) {
            if (arg_1 && text_2[8] != 46 && snprintf(s, 0x200u, "%s/%s", buf[15], text_2 + 8) <= 511 && !stat(s, buf) &&
                ((int64)buf[1] & 0xF000) == 0x4000 && (uint32)folder_has_pc_mods_92e00(s, HIGH_INT32(buf[16]))) {
                goto LABEL_23;
            }
        LABEL_9:
            text_2 = (char *)readdir(pointer_2);
            if (!text_2)
                goto LABEL_2;
        }
        text_3 = text_2 + 8;
        value_3 = strlen(text_3);
        if (value_3 < 5)
            goto LABEL_9;
        if (*text_3 == 46)
            goto LABEL_9;
        text_4 = &text_3[value_3 - 4];
        value_4 = value_3;
        if (strcasecmp(text_4, ".asi")) {
            if (strcasecmp(text_4, ".dll"))
                goto LABEL_9;
        }
        if (value_4 < 5)
            goto LABEL_9;
    LABEL_23:
        value_2 = 1;
    LABEL_3:
        closedir(pointer_2);
    LABEL_4:
        if ((value_2 | value_1++) == 0)
            continue;
        return value_2;
    }
}

extern Vec256 ymmword_44E4750;
extern Vec256 ymmword_44E4730;

// Lists PC mods and switches them on or off for the menu.
int64 handle_mods_request_a3f20(void *pointer_1, int64 arg_1) {
    double amount_1;
    int64 value_1, value_8, value_12, value_18, value_23, value_28, value_33, value_34, value_35, value_37,
        current_goodloader_counter_a_v1003, value_42, current_goodloader_counter_a_v1003_2, value_49;
    int64 current_goodloader_counter_a_v1003_3, value_52, value_61, current_goodloader_counter_a_v1003_4;
    uint64 value_2, value_4, value_9, value_10, value_11, value_13, value_15, value_16, value_17, value_19, value_21, value_22, value_26,
        value_30;
    uint64 value_36, value_38, value_45, value_47, value_48, value_50, value_55;
    int value_3, value_5, value_6, value_7, value_25, value_27, value_31, value_32, value_43, value_44, value_53, value_56, value_57,
        value_58;
    int value_59, value_60, current_goodloader_counter_b_v1003, current_goodloader_status_bits_v1003;
    uint32 write_file_atomically_2, value_54, goodloader_process_value_v1003_2;
    uint8 value_14, value_24, value_39, value_40, value_51;
    char value_20, value_41, value_62, value_63;
    bool value_29, value_46;
    int128 wide_1;
    Vec256 current_file_transfer_buffer_v1003, vector_1, vector_2;
    BOOL value_64;
    uint32 *pointer_2;
    void *malloc_thunk_2;
    void *pointer_3;
    uint8 *pointer_4;
    char *text_1;
    uint8 *pointer_5;
    char *text_2;
    char *text_3;
    uint8 *pointer_6;
    char *text_4;
    uint8 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    char *text_5;
    uint8 *pointer_11;
    uint8 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    char *text_6;
    uint32 *pointer_15;
    uint32 *pointer_16;
    void *pointer_17;
    void *pointer_18;
    char *text_7;
    char *text_8;
    uint8 *pointer_19;
    char *text_9;
    uint8 *pointer_20;
    uint8 *pointer_21;
    uint8 *pointer_22;
    char *text_10;
    char *current_goodloader_status_byte_v1003;
    char *current_goodloader_status_byte_v1003_2;
    char *text_11;
    char *text;
    uint8 *pointer_23;
    char *text_12;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint8 *pointer_27;
    int *pointer_28;
    char *current_goodloader_status_byte_v1003_3;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    void *pointer_29;
    char *text_18;
    char *text_19;
    void *pointer_30;
    uint8 dest[304];
    void *buf;
    void *ptr_;
    char *text_20;
    void *src;

    pointer_2 = (uint32 *)arg_1;
    malloc_thunk_2 = (void *)malloc_thunk(524416);
    if ((uint32)pointer_1 == 33)
        is_goodloader_running_v1003 = goodloader_process_value_v1003 != 0;
    if (malloc_thunk_2) {
        amount_1 = *(double *)ymmword_44E4750.m256_f32;
        value_1 = *(uint64 *)ymmword_44E4730.m256_f32;
        goodloader_process_value_v1003_2 = goodloader_process_value_v1003;
        LOW32(buf) = (uint32)pointer_1;
        value_64 = goodloader_process_value_v1003 != 0;
        ptr_ = malloc_thunk_2;
        value_61 = arg_1;
        vector_2 = goodloader_block_44e4770;
        vector_1 = goodloader_block_44e4750;
        current_file_transfer_buffer_v1003 = file_transfer_buffer_v1003;
        HIGH8(vector_2.m256_f32[7]) = 0;
        memset(request_payload_buffer_v1003, 0, 0x2680u);
        *(uint32 *)request_payload_body_v1003 = 1;
        LOW32(value_2) = open_local_port_socket_92fb0(7441, 1);
        value_3 = *__error();
        if ((value_2 & 0x80000000) == 0LL)
            close(value_2);
        goodloader_status_bits_v1003 = (value_2 & 0x80000000) != 0LL && value_3 == 48;
        is_goodloader_allowed_v1003 = access("/data/leonida/config/goodloader.off", 0) != 0;
        is_goodloader_running_v1003 &= goodloader_status_bits_v1003;
        goodloader_int_44e4720 = is_goodloader_running_v1003;
        pointer_3 = fopen("/data/leonida/mods/thirdparty/state.txt", "rb");
        if (pointer_3) {
            value_2 = (uint64)pointer_3;
            value_4 = fread(ptr_, 1u, 0x40000u, pointer_3);
            if (__isthreaded)
                value_5 = ferror((void *)value_2);
            else
                value_5 = (AT(uint32, value_2, 16) >> 6) & 1;
            fclose((void *)value_2);
            value_7 = -27;
            if (value_4 != 0x40000)
                value_7 = value_4;
            if (value_5)
                goto LABEL_123;
        } else {
            value_7 = -*__error();
        }
        if (value_7 > 0) {
            pointer_4 = ptr_;
            current_goodloader_counter_b_v1003 = goodloader_counter_b_v1003;
            text_1 = (char *)ptr_ + (uint32)value_7;
            current_goodloader_status_bits_v1003 = goodloader_status_bits_v1003;
            text_20 = text_1;
            current_goodloader_counter_a_v1003_4 = (uint32)goodloader_counter_a_v1003;
            do {
                while (1) {
                    pointer_5 = pointer_4;
                    value_2 = (uint64)memchr(pointer_4, 10, (uint8 *)(text_1) - (uint8 *)(pointer_4));
                    text_2 = (char *)(value_2 + 1);
                    memset(dest, 0, 300);
                    *(uint32 *)&dest[300] = 1;
                    if (!value_2) {
                        value_2 = (uint64)text_1;
                        text_2 = (char *)text_1;
                    }
                    src = text_2;
                    text_3 = (char *)memchr(pointer_5, 124, value_2 - (uint64)pointer_5);
                    if (!text_3)
                        goto LABEL_17;
                    pointer_6 = text_3;
                    text_4 = (char *)memchr(text_3 + 1, 124, value_2 - (uint64)(text_3 + 1));
                    if (!text_4)
                        goto LABEL_17;
                    pointer_7 = text_4 + 1;
                    value_8 = ((int64 (*)(char *, int64, uint64, double, double, double))0x56C4FD0LL)(
                        text_4 + 1, 124, value_2 - (uint64)(text_4 + 1), 0.0, *(double *)&value_1, amount_1);
                    if (!value_8) {
                        text_1 = text_20;
                        goto LABEL_17;
                    }
                    value_9 = value_8;
                    pointer_4 = src;
                    if (src != (void *)value_2 && *pointer_5 != 35)
                        break;
                    text_1 = text_20;
                    if (src >= text_20)
                        goto LABEL_123;
                }
                if (pointer_5 < pointer_6) {
                    while (*pointer_5 <= 0x20u) {
                        if (++pointer_5 == pointer_6) {
                            pointer_5 = pointer_6;
                            break;
                        }
                    }
                }
                value_10 = pointer_6 - pointer_5;
                do {
                    pointer_8 = pointer_6;
                    value_11 = value_10;
                    if (pointer_6 <= pointer_5)
                        break;
                    --pointer_6;
                    --value_10;
                } while (*(pointer_8 - 1) < 0x21u);
                value_12 = 95;
                if (value_11 < 0x5F)
                    value_12 = value_11;
                if (pointer_8 != pointer_5 && value_11 >= 0x60) {
                    while ((char)pointer_5[value_12] <= -65) {
                        value_13 = value_12 - 1;
                        if (value_12 - 1 < value_11) {
                            if (--value_12)
                                continue;
                        }
                        goto LABEL_44;
                    }
                }
                value_13 = value_12;
            LABEL_44:
                memcpy(dest, pointer_5, value_13);
                dest[value_13] = 0;
                value_14 = dest[0];
                if (dest[0]) {
                    pointer_9 = &dest[1];
                    do {
                        if (value_14 <= 0x1Fu)
                            *(pointer_9 - 1) = 32;
                        value_14 = *pointer_9++;
                    } while (value_14);
                }
                if ((uint64)pointer_7 < value_9) {
                    while (*pointer_7 <= 0x20u) {
                        if (++pointer_7 == (uint8 *)value_9) {
                            pointer_7 = (uint8 *)value_9;
                            break;
                        }
                    }
                }
                value_15 = value_9;
                value_16 = value_9 - (uint64)pointer_7;
                do {
                    pointer_10 = (uint8 *)value_15;
                    value_17 = value_16;
                    if (value_15 <= (uint64)pointer_7)
                        break;
                    --value_15;
                    --value_16;
                } while (*(pointer_10 - 1) < 0x21u);
                value_18 = 15;
                if (value_17 < 0xF)
                    value_18 = value_17;
                if (pointer_10 != pointer_7 && value_17 >= 0x10) {
                    while ((char)pointer_7[value_18] <= -65) {
                        value_19 = value_18 - 1;
                        if (value_18 - 1 < value_17) {
                            if (--value_18)
                                continue;
                        }
                        goto LABEL_65;
                    }
                }
                value_19 = value_18;
            LABEL_65:
                memcpy(&value_62, pointer_7, value_19);
                *(&value_62 + value_19) = 0;
                value_20 = value_62;
                if (value_62) {
                    text_5 = &value_63;
                    do {
                        if ((uint8)value_20 <= 0x1Fu)
                            *(text_5 - 1) = 32;
                        value_20 = *text_5++;
                    } while (value_20);
                }
                pointer_11 = (uint8 *)(value_9 + 1);
                pointer_12 = memchr((void *)(value_9 + 1), 124, value_2 + ~value_9);
                if (!pointer_12)
                    pointer_12 = (uint8 *)value_2;
                if (pointer_11 >= pointer_12) {
                    text_1 = text_20;
                } else {
                    text_1 = text_20;
                    while (*pointer_11 <= 0x20u) {
                        if (++pointer_11 == pointer_12) {
                            pointer_11 = pointer_12;
                            break;
                        }
                    }
                }
                value_21 = pointer_12 - pointer_11;
                do {
                    pointer_13 = pointer_12;
                    value_22 = value_21;
                    if (pointer_12 <= pointer_11)
                        break;
                    --pointer_12;
                    --value_21;
                } while (*(pointer_13 - 1) < 0x21u);
                value_23 = 199;
                if (value_22 < 0xC7)
                    value_23 = value_22;
                if (pointer_13 != pointer_11 && value_22 >= 0xC8) {
                    while ((char)pointer_11[value_23] <= -65) {
                        value_2 = value_23 - 1;
                        if (value_23 - 1 < value_22) {
                            if (--value_23)
                                continue;
                        }
                        goto LABEL_90;
                    }
                }
                value_2 = value_23;
            LABEL_90:
                memcpy(&dest[96], pointer_11, value_2);
                dest[value_2 + 96] = 0;
                value_24 = dest[96];
                if (dest[96]) {
                    pointer_14 = &dest[97];
                    do {
                        if (value_24 <= 0x1Fu)
                            *(pointer_14 - 1) = 32;
                        value_24 = *pointer_14++;
                    } while (value_24);
                }
                if (!dest[0])
                    goto LABEL_17;
                LOW32(value_2) = *(uint32 *)&dest[296];
                if (*(uint32 *)&dest[296] <= 4uLL) {
                    text_6 = &goodloader_data_b4ad0c[4 * *(uint32 *)&dest[296]];
                    while (strcasecmp(&value_62, &goodloader_data_b4ad0c[*(int *)text_6])) {
                        LOW32(value_2) = value_2 + 1;
                        text_6 += 4;
                        if ((uint32)value_2 == 5)
                            goto LABEL_105;
                    }
                }
                *(uint32 *)&dest[296] = value_2;
                if ((uint32)value_2 == 5) {
                LABEL_105:
                    text_1 = text_20;
                    *(uint32 *)&dest[296] = 0;
                    if (!current_goodloader_status_bits_v1003)
                        goto LABEL_114;
                } else {
                    if ((uint32)value_2 == 2) {
                        text_1 = text_20;
                        if (!current_goodloader_status_bits_v1003) {
                            value_25 = 0;
                        LABEL_113:
                            *(uint32 *)&dest[296] = value_25;
                            goto LABEL_114;
                        }
                        goto LABEL_114;
                    }
                    text_1 = text_20;
                    if (current_goodloader_status_bits_v1003 == 0 || (uint32)value_2 != 0) {
                        if ((uint32)value_2 != 1 || *(uint64 *)&dest[96] ^ 0x6465656E20746F6ELL | *(uint16 *)&dest[104] ^ 0x6465LL)
                            goto LABEL_114;
                        value_25 = 5;
                        goto LABEL_113;
                    }
                }
                if (v_ptestz((Vec128)(goodloader_block_ab89a0 ^ *(uint128 *)&dest[96] |
                                      *(uint32 *)&dest[112] ^ (uint128)goodloader_block_ab74a0),
                             (Vec128)(goodloader_block_ab89a0 ^ *(uint128 *)&dest[96] |
                                      *(uint32 *)&dest[112] ^ (uint128)goodloader_block_ab74a0))) {
                    value_25 = 2;
                    goto LABEL_113;
                }
            LABEL_114:
                if (v_ptestz(
                        (Vec128)(goodloader_block_ab8020 ^ *(uint128 *)&dest[96] | goodloader_block_ab6750 ^ *(uint128 *)&dest[101]),
                        (Vec128)(goodloader_block_ab8020 ^ *(uint128 *)&dest[96] | goodloader_block_ab6750 ^ *(uint128 *)&dest[101]))) {
                    dest[96] = 0;
                }
                if (v_ptestz(
                        (Vec128)(goodloader_block_ab8560 ^ *(uint128 *)&dest[96] | goodloader_block_ab6be0 ^ *(uint128 *)&dest[109]),
                        (Vec128)(goodloader_block_ab8560 ^ *(uint128 *)&dest[96] | goodloader_block_ab6be0 ^ *(uint128 *)&dest[109]))) {
                    dest[96] = 0;
                }
                value_1 = *(uint64 *)&dest[96] ^ 0x65736F6C63207469LL;
                if (v_ptestz((Vec128)(goodloader_block_ab9160 ^ *(uint128 *)&dest[96] | goodloader_block_ab8220 ^ *(uint128 *)&dest[99]),
                             (Vec128)(goodloader_block_ab9160 ^ *(uint128 *)&dest[96] | goodloader_block_ab8220 ^ *(uint128 *)&dest[99]))) {
                    dest[96] = 0;
                    if ((uint32)current_goodloader_counter_a_v1003_4 > 0x1F) {
                    LABEL_122:
                        goodloader_counter_b_v1003 = ++current_goodloader_counter_b_v1003;
                        goto LABEL_17;
                    }
                } else if ((uint32)current_goodloader_counter_a_v1003_4 > 0x1F) {
                    goto LABEL_122;
                }
                LOW32(value_2) = current_goodloader_counter_a_v1003_4 + 1;
                goodloader_counter_a_v1003 = current_goodloader_counter_a_v1003_4 + 1;
                memcpy(&request_payload_buffer_v1003[76 * (uint32)current_goodloader_counter_a_v1003_4 + 32], dest, 0x130u);
                current_goodloader_counter_a_v1003_4 = (uint32)value_2;
            LABEL_17:
                pointer_4 = src;
            } while (src < text_1);
        }
    LABEL_123:
        if (!goodloader_counter_b_v1003) {
            LOW8(value_2) = 1;
            value_28 = 0;
            do {
                pointer_17 = opendir((char *)&goodloader_data_b467c4 + *((int *)&goodloader_data_b467c4 + value_28));
                if (pointer_17) {
                    pointer_18 = pointer_17;
                    LOW32(src) = value_2;
                    text_7 = (char *)readdir(pointer_17);
                    if (text_7) {
                        text_8 = text_7;
                        do {
                            pointer_19 = text_8 + 8;
                            memset(dest, 0, 300);
                            *(uint32 *)&dest[300] = 1;
                            value_30 = strlen(text_8 + 8);
                            if (value_30 >= 5 && *pointer_19 != 46) {
                                text_9 = &pointer_19[value_30 - 4];
                                value_31 = value_30;
                                if (!strcasecmp(text_9, ".asi") || !strcasecmp(text_9, ".dll")) {
                                    value_32 = value_31 - 4;
                                    if (value_31 != 4) {
                                        value_33 = value_32;
                                        pointer_20 = &pointer_19[value_32];
                                        if (value_31 >= 5) {
                                            value_34 = value_33;
                                            while (*pointer_19 <= 0x20u) {
                                                ++pointer_19;
                                                if (!--value_34) {
                                                    pointer_19 = pointer_20;
                                                    break;
                                                }
                                            }
                                        }
                                        value_35 = (uint8 *)(&text_8[value_33]) - (uint8 *)(pointer_19) + 8;
                                        do {
                                            pointer_21 = pointer_20;
                                            value_36 = value_35;
                                            if (pointer_20 <= pointer_19)
                                                break;
                                            --pointer_20;
                                            --value_35;
                                        } while (*(pointer_21 - 1) < 0x21u);
                                        value_37 = 95;
                                        if (value_36 < 0x5F)
                                            value_37 = value_36;
                                        if (pointer_21 == pointer_19) {
                                            value_38 = value_37;
                                        } else {
                                            if (value_36 >= 0x60) {
                                                while ((char)pointer_19[value_37] <= -65) {
                                                    value_38 = value_37 - 1;
                                                    if (value_37 - 1 < value_36) {
                                                        if (--value_37)
                                                            continue;
                                                    }
                                                    goto LABEL_158;
                                                }
                                            }
                                            value_38 = value_37;
                                        }
                                    LABEL_158:
                                        memcpy(dest, pointer_19, value_38);
                                        dest[value_38] = 0;
                                        value_39 = dest[0];
                                        if (dest[0]) {
                                            pointer_22 = &dest[1];
                                            do {
                                                if (value_39 <= 0x1Fu)
                                                    *(pointer_22 - 1) = 32;
                                                value_39 = *pointer_22++;
                                            } while (value_39);
                                            value_40 = dest[0];
                                            if (dest[0]) {
                                                if (memchr("=|/\\", dest[0], 5u) ||
                                                    value_40 <= 0x3Fu && ((1LL << value_40) & 0x800000800000001LL) != 0)
                                                    dest[0] = 95;
                                                value_41 = dest[1];
                                                text_10 = &dest[2];
                                                while (value_41) {
                                                    if (memchr("=|/\\", value_41, 5u))
                                                        *(text_10 - 1) = 95;
                                                    value_41 = *text_10++;
                                                }
                                            }
                                        }
                                        current_goodloader_counter_a_v1003 = (uint32)goodloader_counter_a_v1003;
                                        if (goodloader_counter_a_v1003) {
                                            current_goodloader_status_byte_v1003 = goodloader_status_byte_v1003;
                                            value_42 = 0;
                                            while (!(uint32)is_same_mod_name_afb70(current_goodloader_status_byte_v1003, dest)) {
                                                ++value_42;
                                                current_goodloader_status_byte_v1003 += 304;
                                                if (current_goodloader_counter_a_v1003 == value_42)
                                                    goto LABEL_180;
                                            }
                                            if ((uint32)current_goodloader_counter_a_v1003 != (uint32)value_42)
                                                goto LABEL_134;
                                        LABEL_180:
                                            current_goodloader_counter_a_v1003_2 = current_goodloader_counter_a_v1003;
                                            if ((uint32)current_goodloader_counter_a_v1003 > 0x1F) {
                                                ++goodloader_counter_b_v1003;
                                                goto LABEL_134;
                                            }
                                        } else {
                                            current_goodloader_counter_a_v1003_2 = 0;
                                        }
                                        goodloader_counter_a_v1003 = current_goodloader_counter_a_v1003 + 1;
                                        memcpy(&request_payload_buffer_v1003[76 * current_goodloader_counter_a_v1003_2 + 32], dest, 0x130u);
                                    }
                                }
                            }
                        LABEL_134:
                            text_8 = (char *)readdir(pointer_18);
                        } while (text_8);
                    }
                    closedir(pointer_18);
                    LOW8(value_2) = (uint8)src;
                }
                value_28 = 1;
                value_29 = ((goodloader_counter_b_v1003 == 0) & (uint8)value_2) == 0;
                LOW32(value_2) = 0;
            } while (!value_29);
        }
        pointer_15 = fopen("/data/leonida/mods/thirdparty/switches.cfg", "rb");
        if (pointer_15) {
            pointer_16 = pointer_15;
            value_26 = fread(ptr_, 1u, 0x40000u, pointer_15);
            if (__isthreaded)
                value_27 = ferror(pointer_16);
            else
                value_27 = (pointer_16[4] >> 6) & 1;
            fclose(pointer_16);
            value_43 = -27;
            value_44 = -5;
            if (value_26 != 0x40000)
                value_43 = value_26;
            if (value_27)
                goto LABEL_223;
        } else {
            value_43 = -*__error();
        }
        if (value_43 > 0 && goodloader_counter_a_v1003) {
            current_goodloader_status_byte_v1003_2 = goodloader_status_byte_v1003;
            text_11 = (char *)&goodloader_data_44e47f1;
            do {
                if ((uint32)((int64 (*)())find_mod_switch_line_afc70)(ptr_)) {
                    wide_1 = *(uint128 *)dest;
                    value_46 = 1;
                    switch (*(uint64 *)&dest[8] + ~*(uint64 *)dest) {
                    case 0LL:
                        value_45 = 1;
                        text = "0";
                        goto LABEL_191;
                    case 1LL:
                        value_45 = 2;
                        text = "no";
                        goto LABEL_191;
                    case 2LL:
                        value_45 = 3;
                        text = "off";
                        goto LABEL_191;
                    case 4LL:
                        value_45 = 5;
                        text = "false";
                    LABEL_191:
                        value_46 = strncasecmp(*(char **)dest, text, value_45) != 0;
                        goto LABEL_192;
                    case 6LL:
                        if (strncasecmp(*(char **)dest, "crashed", 7u))
                            goto LABEL_192;
                        *((uint32 *)current_goodloader_status_byte_v1003_2 + 75) = 0;
                        if (*((uint32 *)current_goodloader_status_byte_v1003_2 + 74) == 4)
                            goto LABEL_193;
                        pointer_23 = *(uint8 **)&dest[16];
                        *((uint32 *)current_goodloader_status_byte_v1003_2 + 74) = 4;
                        text_12 = (char *)memchr(*((void **)&wide_1 + 1), 35, (uint64)&pointer_23[-*((uint64 *)&wide_1 + 1)]);
                        if (!text_12)
                            goto LABEL_193;
                        pointer_24 = text_12 + 1;
                        if (pointer_24 >= pointer_23)
                            goto LABEL_206;
                        break;
                    default:
                    LABEL_192:
                        *((uint32 *)current_goodloader_status_byte_v1003_2 + 75) = value_46;
                        goto LABEL_193;
                    }
                    while (*pointer_24 <= 0x20u) {
                        if (++pointer_24 == pointer_23) {
                            pointer_24 = pointer_23;
                            break;
                        }
                    }
                LABEL_206:
                    pointer_25 = (uint8 *)(current_goodloader_status_byte_v1003_2 + 96);
                    value_47 = pointer_23 - pointer_24;
                    do {
                        pointer_26 = pointer_23;
                        value_48 = value_47;
                        if (pointer_23 <= pointer_24)
                            break;
                        --pointer_23;
                        --value_47;
                    } while (*(pointer_26 - 1) < 0x21u);
                    value_49 = 199;
                    if (value_48 < 0xC7)
                        value_49 = value_48;
                    if (value_48 > 0xC7 && pointer_26 != pointer_24) {
                        while ((char)pointer_24[value_49] <= -65) {
                            value_50 = value_49 - 1;
                            if (value_49 - 1 < value_48) {
                                if (--value_49)
                                    continue;
                            }
                            goto LABEL_217;
                        }
                    }
                    value_50 = value_49;
                LABEL_217:
                    memcpy(current_goodloader_status_byte_v1003_2 + 96, pointer_24, value_50);
                    pointer_25[value_50] = 0;
                    value_51 = *pointer_25;
                    if (*pointer_25) {
                        pointer_27 = (uint8 *)text_11;
                        do {
                            if (value_51 <= 0x1Fu)
                                *(pointer_27 - 1) = 32;
                            value_51 = *pointer_27++;
                        } while (value_51);
                    }
                }
            LABEL_193:
                current_goodloader_status_byte_v1003_2 += 304;
                text_11 += 304;
            } while (current_goodloader_status_byte_v1003_2 < (char *)&request_payload_buffer_v1003[76 * goodloader_counter_a_v1003 + 32]);
        }
        value_44 = value_43;
    LABEL_223:
        if ((uint32)buf != 32 || LOW8(current_file_transfer_buffer_v1003.m256_f32[0])) {
            write_file_atomically_2 = 0;
            if ((uint32)buf != 32)
                goto LABEL_265;
            current_goodloader_counter_a_v1003_3 = (uint32)goodloader_counter_a_v1003;
            if (goodloader_counter_a_v1003) {
                current_goodloader_status_byte_v1003_3 = goodloader_status_byte_v1003;
                value_52 = 0;
                LOW32(src) = value_44;
                while ((uint32)strcmp(current_goodloader_status_byte_v1003_3, &current_file_transfer_buffer_v1003)) {
                    ++value_52;
                    current_goodloader_status_byte_v1003_3 += 304;
                    if (current_goodloader_counter_a_v1003_3 == value_52) {
                        write_file_atomically_2 = -3;
                        goto LABEL_265;
                    }
                }
                value_44 = (int)src;
            } else {
                LOW32(value_52) = 0;
            }
            write_file_atomically_2 = -3;
            if ((uint32)value_52 == (uint32)current_goodloader_counter_a_v1003_3)
                goto LABEL_265;
            if (value_44 != -2 && value_44 < 0) {
                write_file_atomically_2 = value_44;
                goto LABEL_265;
            }
            text_13 = (char *)ptr_;
            text_14 = "off";
            value_53 = value_44;
            value_54 = value_44 & ~(value_44 >> 31);
            text_15 = (char *)0x40000LL + (uint64)ptr_;
            if (goodloader_process_value_v1003_2)
                text_14 = "on";
            text_20 = text_14;
            if ((uint32)((int64 (*)())find_mod_switch_line_afc70)(ptr_)) {
                goodloader_process_value_v1003_2 = value_54;
                text_16 = *(char **)dest;
                value_55 = *(uint32 *)dest - (int)text_13;
                src = (void *)(*(uint64 *)dest - (uint64)text_13);
                memcpy(text_15, text_13, value_55);
                buf = text_15;
                text_17 = &text_15[value_55];
                pointer_29 = *(void **)&dest[8];
                if (text_16 == *(char **)&dest[8]) {
                    text_18 = &byte_a816a4;
                    if (*(text_16 - 1) == 61)
                        text_18 = " ";
                } else {
                    text_18 = &byte_a816a4;
                }
                value_56 = snprintf(text_17, 8u, "%s%s", text_18, text_20);
                value_57 = (uint32)src + value_56;
                src = pointer_29;
                if ((uint8 *)((uint8 *)pointer_29) - (uint8 *)(text_16) == 7) {
                    value_58 = strncasecmp(text_16, "crashed", 7u);
                    text_15 = (char *)buf;
                    if (!value_58) {
                        pointer_30 = (void *)(*(uint64 *)&dest[16] - 1LL);
                        if (*(uint8 *)(*(uint64 *)&dest[16] - 1LL) != 13)
                            pointer_30 = *(void **)&dest[16];
                        src = pointer_30;
                    }
                } else {
                    text_15 = (char *)buf;
                }
                value_59 = goodloader_process_value_v1003_2 + (uint32)ptr_ - (uint32)src;
                memcpy(&text_15[value_57], src, (uint8 *)ptr_ + goodloader_process_value_v1003_2 - (uint8 *)src);
                value_60 = value_59 + value_57;
            } else {
                LOW32(src) = value_53;
                memcpy(text_15, text_13, value_54);
                if ((int)src <= 0) {
                    text_19 = &byte_a816a4;
                } else {
                    text_19 = "\n";
                    if (text_13[value_54 - 1] == 10)
                        text_19 = &byte_a816a4;
                }
                value_60 = value_54 + snprintf(&text_15[value_54], 0x80u, "%s%s = %s\n", text_19,
                                               (char *)&current_file_transfer_buffer_v1003, text_20);
            }
            write_file_atomically_2 = write_file_atomically_93410("/data/leonida/mods/thirdparty/switches.cfg", text_15, value_60);
            if (write_file_atomically_2)
                goto LABEL_265;
            request_payload_buffer_v1003[76 * (uint32)value_52 + 107] = value_64;
        } else {
            if (goodloader_process_value_v1003_2) {
                if (remove("/data/leonida/config/goodloader.off")) {
                    if (*__error() != 2) {
                        pointer_28 = __error();
                        write_file_atomically_2 = -*pointer_28;
                        if (*pointer_28)
                            goto LABEL_265;
                    }
                }
            } else {
                write_file_atomically_2 = write_file_atomically_93410(
                    "/data/leonida/config/goodloader.off",
                    "While this file is here Leonida does not start GoodLoader (Plugin Loader Menu -> PC mods).\n", 91);
                if (write_file_atomically_2) {
                LABEL_265:
                    free_thunk(ptr_);
                    pointer_2 = (uint32 *)value_61;
                    value_6 = 304 * goodloader_counter_a_v1003 + 128;
                    goto LABEL_266;
                }
            }
            is_goodloader_allowed_v1003 = value_64;
        }
        write_file_atomically_2 = 0;
        goto LABEL_265;
    }
    write_file_atomically_2 = -12;
    value_6 = 0;
LABEL_266:
    *pointer_2 = value_6;
    return write_file_atomically_2;
}

// Compares two mod file names ignoring the .asi or .dll ending.
int64 is_same_mod_name_afb70(char *s1, char *s2) {
    uint64 value_1, value_2, value_4, value_5;
    int value_3, value_6;
    int64 result;

    value_1 = strlen(s1);
    value_2 = value_1;
    value_3 = 0;
    if (value_1 >= 5 && *s1 != 46 && (!strcasecmp(&s1[value_1 - 4], ".asi") || !strcasecmp(&s1[value_2 - 4], ".dll")))
        value_3 = value_2 - 4;
    value_4 = strlen(s2);
    value_5 = value_4;
    if (value_4 >= 5 && *s2 != 46 && (!strcasecmp(&s2[value_4 - 4], ".asi") || !strcasecmp(&s2[value_5 - 4], ".dll"))) {
        value_6 = value_5 - 4;
        if (value_3)
            LOW32(value_2) = value_3;
        if ((uint32)value_5 == 4)
            value_6 = 4;
        LOW32(value_5) = value_6;
    } else if (value_3) {
        LOW32(value_2) = value_3;
    }
    result = 0;
    if ((uint32)value_2) {
        if ((uint32)value_2 == (uint32)value_5)
            return strncasecmp(s1, s2, (int)value_2) == 0;
    }
    return result;
}

// Finds the line of a mod in the switches file.
int64 find_mod_switch_line_afc70(char *src, int arg_1, char *text_1, uint8 **pointer_1) {
    int64 value_1;
    int value_2;
    uint64 value_3, value_4, value_6, value_8;
    int64 value_5;
    char value_7, dest, value_9;
    uint32 value_10;
    char *text_2;
    char *text_3;
    char *text_4;
    uint8 **pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char *text_5;
    uint8 *pointer_8;
    char *text_6;
    uint8 *pointer_9;
    char *text_7;
    uint8 *pointer_10;
    char *text_8;
    char *s2;
    char *text_9;
    uint8 **pointer_11;

    pointer_11 = pointer_1;
    s2 = text_1;
    if (arg_1 <= 0) {
        return 0;
    } else {
        text_2 = src;
        text_3 = src;
        value_10 = 0;
        text_9 = src;
        text_4 = &src[arg_1];
        text_8 = text_4;
        do {
            pointer_3 = (uint8 *)text_3;
            pointer_4 = (uint8 *)memchr(text_3, 10, text_4 - text_3);
            text_3 = (char *)(pointer_4 + 1);
            if (!pointer_4) {
                pointer_4 = (uint8 *)text_4;
                text_3 = text_4;
            }
            if (pointer_3 == (uint8 *)text_2 && pointer_4 - pointer_3 >= 3)
                pointer_3 += 3 * ((*(uint16 *)pointer_3 ^ 0xBBEF | pointer_3[2] ^ 0xBF) == 0);
            if (pointer_3 < pointer_4) {
                value_1 = pointer_4 - pointer_3;
                while (*pointer_3 <= 0x20u) {
                    ++pointer_3;
                    if (!--value_1) {
                        pointer_3 = pointer_4;
                        break;
                    }
                }
            }
            if (pointer_3 != pointer_4) {
                value_2 = *pointer_3;
                if (value_2 != 35 && value_2 != 59) {
                    pointer_5 = (uint8 *)memchr(pointer_3, 61, pointer_4 - pointer_3);
                    if (pointer_5) {
                        pointer_6 = pointer_5;
                        if (pointer_3 < pointer_5) {
                            while (*pointer_3 <= 0x20u) {
                                if (++pointer_3 == pointer_5) {
                                    pointer_3 = pointer_5;
                                    break;
                                }
                            }
                        }
                        value_3 = pointer_5 - pointer_3;
                        do {
                            pointer_7 = pointer_5;
                            value_4 = value_3;
                            if (pointer_5 <= pointer_3)
                                break;
                            --pointer_5;
                            --value_3;
                        } while (*(pointer_7 - 1) < 0x21u);
                        value_5 = 95;
                        if (value_4 < 0x5F)
                            value_5 = value_4;
                        if (pointer_7 != pointer_3 && value_4 >= 0x60) {
                            while ((char)pointer_3[value_5] <= -65) {
                                value_6 = value_5 - 1;
                                if (value_5 - 1 < value_4) {
                                    if (--value_5)
                                        continue;
                                }
                                goto LABEL_35;
                            }
                        }
                        value_6 = value_5;
                    LABEL_35:
                        memcpy(&dest, pointer_3, value_6);
                        *(&dest + value_6) = 0;
                        text_2 = text_9;
                        value_7 = dest;
                        if (dest) {
                            text_5 = &value_9;
                            do {
                                if ((uint8)value_7 <= 0x1Fu)
                                    *(text_5 - 1) = 32;
                                value_7 = *text_5++;
                            } while (value_7);
                        }
                        if ((uint32)is_same_mod_name_afb70(&dest, s2)) {
                            pointer_8 = pointer_6 + 1;
                            text_6 = (char *)&pointer_4[~(uint64)pointer_6];
                            do {
                                pointer_9 = pointer_8;
                                value_8 = (uint64)text_6;
                                if (pointer_8 >= pointer_4)
                                    break;
                                ++pointer_8;
                                --text_6;
                            } while (*pointer_9 < 0x21u);
                            text_7 = (char *)memchr(pointer_9, 35, value_8);
                            if (!text_7)
                                text_7 = (char *)pointer_4;
                            do {
                                pointer_10 = (uint8 *)text_7;
                                if (text_7 <= (char *)pointer_9)
                                    break;
                                --text_7;
                            } while (*(pointer_10 - 1) < 0x21u);
                            pointer_2 = pointer_11;
                            value_10 = 1;
                            *pointer_11 = pointer_9;
                            pointer_2[1] = pointer_10;
                            pointer_2[2] = pointer_4;
                        }
                    }
                }
            }
            text_4 = text_8;
        } while (text_3 < text_8);
    }
    return value_10;
}

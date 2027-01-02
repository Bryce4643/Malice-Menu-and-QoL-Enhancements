// ============================================================================
//  Vehicles
//  Saves vehicle handling files.
//
//  In this file:
//    Handling Files                               1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Handling Files
// ============================================================================

// Saves a vehicle handling text file under a checked name.
int64 save_handling_file(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    uint32 value_1, value_7;
    int value_2, value_8;
    uint64 value_3, value_5, value_6;
    bool value_4;
    uint32 *pointer_2;
    uint32 *pointer_3;
    char buffer_1[96];
    char buffer_2[96];
    char buffer_3[152];

    result = 4294967274LL;
    *(uint32 *)arg_3 = 0;
    if ((uint32)arg_1 >= 0x21) {
        value_1 = arg_1 - 32;
        if ((uint32)arg_2 <= value_1) {
            value_2 = arg_2;
            if (!memchr(request_payload_body, 0, 0x1Cu))
                return 4294967274LL;
            value_3 = strspn(request_payload_body, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_");
            if (value_3 - 1 > 0x1A)
                return 4294967274LL;
            value_4 = *((uint8 *)&request_payload_buffer + value_3 + 4) == 0;
            result = 4294967274LL;
            if (!value_4)
                return result;
            if ((uint32)snprintf(buffer_2, 0x60u, "/data/leonida/handling/%s%s", request_payload_body, ".txt") > 0x5F)
                return 4294967274LL;
            value_5 = strspn(request_payload_body, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_");
            if (value_5 - 1 > 0x1A)
                return 4294967274LL;
            value_4 = *((uint8 *)&request_payload_buffer + value_5 + 4) == 0;
            result = 4294967274LL;
            if (!value_4)
                return result;
            if ((uint32)snprintf(buffer_1, 0x60u, "/data/leonida/handling/%s%s", request_payload_body, ".old.txt") <= 0x5F &&
                (value_6 = strspn(request_payload_body, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"),
                 value_6 - 1 <= 0x1A)) {
                value_4 = *((uint8 *)&request_payload_buffer + value_6 + 4) == 0;
                result = 4294967274LL;
                if (value_4) {
                    value_7 = snprintf(buffer_3, 0x60u, "/data/leonida/handling/%s%s", request_payload_body, ".new");
                    result = 4294967274LL;
                    if (value_7 <= 0x5F) {
                        if (((uint8)pointer_1 & 1) != 0) {
                            pointer_2 = fopen(buffer_2, "rb");
                            if (!pointer_2)
                                return (uint32) - *__error();
                            pointer_3 = pointer_2;
                            *(uint32 *)arg_3 = fread(&file_transfer_buffer, 1u, value_1, pointer_2);
                            if (__isthreaded)
                                value_8 = ferror(pointer_3);
                            else
                                value_8 = (pointer_3[4] >> 6) & 1;
                            fclose(pointer_3);
                            result = 4294967291LL;
                            if (!value_8) {
                                result = 4294967269LL;
                                if (*(uint32 *)arg_3 != value_1)
                                    return 0;
                            }
                        } else {
                            result = ((int64 (*)())write_file_atomically)(buffer_3, &file_transfer_buffer);
                            if (!(uint32)result) {
                                rename(buffer_2, buffer_1);
                                if (!rename(buffer_3, buffer_2)) {
                                    result = 0;
                                    *(uint32 *)arg_3 = value_2;
                                    return result;
                                }
                                return (uint32) - *__error();
                            }
                        }
                    }
                }
            } else {
                return 4294967274LL;
            }
        }
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Saves a vehicle handling text file under a checked name.
int64 save_handling_file_a3c80(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    uint32 value_1, value_7;
    int value_2, value_8;
    uint64 value_3, value_5, value_6;
    bool value_4;
    uint32 *pointer_2;
    uint32 *pointer_3;
    char buffer_1[96];
    char buffer_2[96];
    char buffer_3[152];

    result = 4294967274LL;
    *(uint32 *)arg_3 = 0;
    if ((uint32)arg_1 >= 0x21) {
        value_1 = arg_1 - 32;
        if ((uint32)arg_2 <= value_1) {
            value_2 = arg_2;
            if (!memchr(request_payload_body_v1003, 0, 0x1Cu))
                return 4294967274LL;
            value_3 = strspn(request_payload_body_v1003, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_");
            if (value_3 - 1 > 0x1A)
                return 4294967274LL;
            value_4 = *((uint8 *)&request_payload_buffer_v1003 + value_3 + 4) == 0;
            result = 4294967274LL;
            if (!value_4)
                return result;
            if ((uint32)snprintf(buffer_2, 0x60u, "/data/leonida/handling/%s%s", request_payload_body_v1003, ".txt") > 0x5F)
                return 4294967274LL;
            value_5 = strspn(request_payload_body_v1003, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_");
            if (value_5 - 1 > 0x1A)
                return 4294967274LL;
            value_4 = *((uint8 *)&request_payload_buffer_v1003 + value_5 + 4) == 0;
            result = 4294967274LL;
            if (!value_4)
                return result;
            if ((uint32)snprintf(buffer_1, 0x60u, "/data/leonida/handling/%s%s", request_payload_body_v1003, ".old.txt") <= 0x5F &&
                (value_6 = strspn(request_payload_body_v1003, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"),
                 value_6 - 1 <= 0x1A)) {
                value_4 = *((uint8 *)&request_payload_buffer_v1003 + value_6 + 4) == 0;
                result = 4294967274LL;
                if (value_4) {
                    value_7 = snprintf(buffer_3, 0x60u, "/data/leonida/handling/%s%s", request_payload_body_v1003, ".new");
                    result = 4294967274LL;
                    if (value_7 <= 0x5F) {
                        if (((uint8)pointer_1 & 1) != 0) {
                            pointer_2 = fopen(buffer_2, "rb");
                            if (!pointer_2)
                                return (uint32) - *__error();
                            pointer_3 = pointer_2;
                            *(uint32 *)arg_3 = fread(&file_transfer_buffer_v1003, 1u, value_1, pointer_2);
                            if (__isthreaded)
                                value_8 = ferror(pointer_3);
                            else
                                value_8 = (pointer_3[4] >> 6) & 1;
                            fclose(pointer_3);
                            result = 4294967291LL;
                            if (!value_8) {
                                result = 4294967269LL;
                                if (*(uint32 *)arg_3 != value_1)
                                    return 0;
                            }
                        } else {
                            result = ((int64 (*)())write_file_atomically_93410)(buffer_3, &file_transfer_buffer_v1003);
                            if (!(uint32)result) {
                                rename(buffer_2, buffer_1);
                                if (!rename(buffer_3, buffer_2)) {
                                    result = 0;
                                    *(uint32 *)arg_3 = value_2;
                                    return result;
                                }
                                return (uint32) - *__error();
                            }
                        }
                    }
                }
            } else {
                return 4294967274LL;
            }
        }
    }
    return result;
}

// ============================================================================
//  Windows Network
//  Sockets and web requests of the mods.
//
//  In this file:
//    Windows Network                              29
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Network
// ============================================================================

// Returns a placeholder connection handle and logs the server.
void *PC_CALL WinHttpConnect(int64 arg_1, int64 arg_2) {
    int value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    void *value_2;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    if (arg_1) {
        convert_wide_name_for_log(buffer_2, arg_2);
        value_1 = 0;
        measure_text_length_import();
        log_refused_action_once(buffer_1, retaddr);
        value_2 = &windows_network_data_3e1ce4;
    } else {
        value_1 = 6;
        value_2 = 0;
    }
    *(uint32 *)(get_current_thread_block() + 7820) = value_1;
    return value_2;
}

// Returns a placeholder connection handle and logs the server.
void *PC_CALL InternetConnectA(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return &windows_network_data_3e1ce4;
}

// Returns a placeholder connection handle and logs the server.
void *PC_CALL InternetConnectW(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return &windows_network_data_3e1ce4;
}

// Fails to open an address with cannot connect and logs it.
int64 PC_CALL InternetOpenUrlA(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 12029;
    return 0;
}

// Fails to open an address with cannot connect and logs it.
int64 PC_CALL InternetOpenUrlW(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 12029;
    return 0;
}

// Fails a download and logs the address.
int64 PC_CALL URLDownloadToFileA(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_2 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 2148270084LL;
}

// Fails a download and logs the address.
int64 PC_CALL URLDownloadToFileW(int64 arg_1, int64 arg_2) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_2);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    return 2148270084LL;
}

// WSAStartup: stores the version and succeeds.
int64 PC_CALL start_winsock(int64 arg_1, int64 arg_2) {
    int16 value_1;

    value_1 = arg_1;
    memset();
    *(uint16 *)arg_2 = value_1;
    AT(uint16, arg_2, 2) = 514;
    return 0;
}

// Refuses to create a socket with access denied.
int64 PC_CALL socket() {
    int64 retaddr;

    log_refused_action_once(aNetworkASocket, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 10013;
    return -1;
}

// Refuses to create a socket with access denied.
int64 PC_CALL WSASocketW() {
    int64 retaddr;

    log_refused_action_once(aNetworkASocket, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 10013;
    return -1;
}

// Fails a narrow name lookup with host not found.
int64 PC_CALL resolve_address_info_ansi(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_1 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 11001;
    return 11001;
}

// Fails a wide name lookup with host not found.
int64 PC_CALL resolve_address_info_wide(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    int64 retaddr;
    uint8 buffer_1[200];
    uint8 buffer_2[120];

    convert_wide_name_for_log(buffer_2, arg_1);
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 11001;
    return 11001;
}

// Fails a host lookup and logs the name.
int64 PC_CALL gethostbyname(int64 arg_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_1, retaddr;
    uint8 buffer_1[200];

    wide_7 = 0;
    wide_6 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    if ((uint64)arg_1 >= 0x10000)
        measure_text_length_import();
    measure_text_length_import();
    log_refused_action_once(buffer_1, retaddr);
    *(uint32 *)(get_current_thread_block() + 7820) = 11001;
    return 0;
}

// Swaps the two bytes of a 16-bit number.
int16 htons(int64 arg_1, int64 arg_2, int64 arg_3, int16 arg_4) {
    return __ROL2__(arg_4, 8);
}

// Probably: stub that returns -1.
int64 fail_network_call(void) {
    return -1;
}

// Returns a placeholder internet handle.
void *open_internet_session(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return &windows_network_data_3e1ce4;
}

// Sets cannot connect and returns false.
int64 fail_internet_cannot_connect(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 12029;
    return 0;
}

// Clears the last error and returns true.
int64 return_true_internet_stub(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 0;
    return 1;
}

// Stub that returns zero.
int64 return_zero_network_stub(void) {
    return 0;
}

// Clears the byte count and fails with cannot connect.
int64 fail_internet_read(int64 arg_1, int64 arg_2, int64 arg_3, uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return fail_internet_read_error();
}

// Sets cannot connect and returns false.
int64 fail_internet_read_error(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 12029;
    return 0;
}

// Clears an output number and returns zero.
int64 report_no_network_data(uint32 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 0;
}

// Sets socket access denied and returns -1.
int64 fail_socket_access(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 10013;
    return 0xFFFFFFFFLL;
}

// Empty routine.
void clean_up_network_stub(void) {
    ;
}

// Returns console as the host name.
int64 get_host_name(uint64 *pointer_1, int64 arg_1) {
    if (!pointer_1 || (int)arg_1 < 8)
        return fail_host_name_buffer();
    *pointer_1 = 0x656C6F736E6F63LL;
    return 0;
}

// Sets a socket error and returns -1.
int64 fail_host_name_buffer(void) {
    *(uint32 *)(get_current_thread_block() + 7820) = 10013;
    return 0xFFFFFFFFLL;
}

// Swaps the byte order of a 32-bit number.
int64 htonl(uint32 arg_1) {
    return swap_bytes32(arg_1);
}

extern _UNKNOWN inside_dde4d;

// Parses an address string if the pointer is not null. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 inet_addr_checked(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_dde4d);
    return parse_ipv4_address((char *)arg_1);
}

// Parses a dotted IPv4 address into a number.
int64 parse_ipv4_address(char *text_1) {
    uint64 value_1;
    int64 value_2, result;
    uint32 value_3;
    char *text_2;
    uint32 buffer_1[4];

    value_1 = 0;
    text_2 = text_1;
    while ((uint8)(*text_2 - 58) >= 0xF6u) {
        buffer_1[value_1] = 0;
        LOW8(value_2) = *text_2;
        if ((uint8)(*text_2 - 48) <= 9u) {
            value_3 = 0;
            while (value_3 <= 0xFF) {
                value_3 = (uint8)(value_2 - 48) + 10 * value_3;
                buffer_1[value_1] = value_3;
                value_2 = (uint8) * ++text_2;
                if ((uint8)(value_2 - 48) >= 0xAu) {
                    if (value_3 > 0xFF)
                        return result;
                    goto LABEL_8;
                }
            }
            return result;
        }
    LABEL_8:
        if (value_1 > 2) {
            if ((uint8)value_2)
                return result;
        } else {
            if ((uint8)value_2 != 46)
                return result;
            ++text_2;
        }
        if (++value_1 == 4) {
            if (text_1)
                return buffer_1[0] | (buffer_1[1] << 8) | (uint32)((buffer_1[2] << 16) | (buffer_1[3] << 24));
            return result;
        }
    }
    return result;
}

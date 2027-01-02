// ============================================================================
//  Startup
//  Entry point of the loader: sets up the runtime and runs the main routine
//  that brings the menu into the game.
//
//  In this file:
//    Entry And Setup                              6
//    Loader Run                                   1
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Entry And Setup
// ============================================================================

extern _UNKNOWN inside_e7;

// Entry point: clears the zeroed data area, keeps the payload arguments, sets up and runs the program. Careful:
// it goes on inside of another function, and this C does not show what it hands over; the ELF uses the exact
// code.
int64 start_payload(int64 arg_1) {
    int64 value_1;

    if (&payload_bss_start < (int64 *)&munmap) {
        value_1 = 0;
        do
            *((uint8 *)&payload_bss_start + value_1++) = 0;
        while ((char *)&munmap - (char *)&payload_bss_start != value_1);
    }
    payload_bss_start = arg_1;
    if ((uint32)init_syscall_gadget(arg_1))
        continue_at(inside_e7);
    return init_payload_runtime(arg_1);
}

// Initializes syscalls, kernel access, rtld and patches, resolves libc symbols, then runs and exits. Careful:
// this C does not know where the original gets r14, rbp from; the ELF uses the exact code.
int64 init_payload_runtime(int64 arg_1) {
    int64 value_1, value_2, symbol_3, symbol_4, value_8, symbol_5, symbol_7, main_library, current_main_library, value_11;
    uint32 inited, value_4, value_7, library_reference, value_9;
    int value_3, raise_own_privileges_2, runtime_linker, close_library_reference_2, run_library_init_2, kernel_offsets, run_library_fini_2;
    uint32 *symbol_2;
    char *text;
    uint32 *pointer_1;
    int64 (*value_5)(void);
    int64 (*value_6)(void);
    char *symbol_6;
    int *close_library_reference_3;
    uint32 *current_kernel_offsets;
    uint32 *pointer_2;
    void (*value_10)(uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    inited = init_kernel_access((uint64 *)arg_1);
    if (inited || (inited = resolve_log_functions()) != 0) {
    LABEL_10:
        value_4 = inited;
        ((void (*)(int64, uint64))0x6FC0LL)(value_2, inited);
        pointer_1 = *(uint32 **)(value_2 + 40);
        if (pointer_1)
            *pointer_1 = value_4;
        goto LABEL_31;
    }
    value_3 = -1;
    symbol_2 = (uint32 *)resolve_symbol_by_name(0xFFFFFFFF, 2u, "__isthreaded");
    if (!symbol_2) {
        text = "Unable to resolve the symbol '__isthreaded'";
        goto LABEL_9;
    }
    *symbol_2 = 1;
    raise_own_privileges_2 = raise_own_privileges();
    if (raise_own_privileges_2) {
        value_3 = raise_own_privileges_2;
        text = "Unable to initialize patches";
    LABEL_9:
        klog_puts(text);
        inited = value_3;
        goto LABEL_10;
    }
    runtime_linker = init_runtime_linker();
    if (runtime_linker) {
        value_3 = runtime_linker;
        text = "Unable to initialize rtld";
        goto LABEL_9;
    }
    *(uint64 *)(value_1 - 48) = value_2;
    startup_long_3687310 = value_1;
    startup_long_3687320 = (int64)&value_11;
    startup_long_3687318 = (int64)&startup_data_13e;
    symbol_3 = resolve_symbol_by_name(0xFFFFFFFF, 1u, "getargc");
    if ((symbol_3 || (symbol_3 = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "getargc")) != 0) &&
        ((value_5 = (int64 (*)(void))symbol_3, (symbol_4 = resolve_symbol_by_name(0xFFFFFFFF, 1u, "getargv")) != 0) ||
         (symbol_4 = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "getargv")) != 0)) {
        value_6 = (int64 (*)(void))symbol_4;
        value_7 = value_5();
        value_8 = value_6();
    } else {
        value_8 = 0;
        value_7 = 0;
    }
    symbol_5 = resolve_symbol_by_name(0xFFFFFFFF, 1u, "environ");
    if (!symbol_5)
        symbol_5 = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "environ");
    close_library_reference_2 = -1;
    symbol_6 = (char *)resolve_symbol_by_name(0xFFFFFFFF, 1u, "__progname");
    if (!symbol_6) {
        symbol_7 = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "__progname");
        symbol_6 = &byte_a816a4;
        if (symbol_7)
            symbol_6 = (char *)symbol_7;
    }
    main_library = create_main_library(symbol_6);
    if (!main_library)
        goto LABEL_29;
    current_main_library = main_library;
    set_default_library_handle(main_library);
    library_reference = open_library_reference(current_main_library);
    if (library_reference) {
        close_library_reference_2 = library_reference;
        ((void (*)(int64, uint64))0x6FC0LL)(payload_bss_start, library_reference);
    LABEL_28:
        destroy_library(current_main_library);
    LABEL_29:
        close_library_reference_3 = *(int **)(*(uint64 *)(value_1 - 48) + 40LL);
        if (close_library_reference_3)
            *close_library_reference_3 = close_library_reference_2;
        goto LABEL_31;
    }
    run_library_init_2 = run_library_init(current_main_library, value_7, value_8, symbol_5);
    if (run_library_init_2) {
        close_library_reference_2 = run_library_init_2;
        close_library_reference(current_main_library);
        goto LABEL_28;
    }
    kernel_offsets = find_kernel_offsets();
    current_kernel_offsets = *(uint32 **)(payload_bss_start + 40);
    if (current_kernel_offsets)
        *current_kernel_offsets = kernel_offsets;
    run_library_fini_2 = run_library_fini(current_main_library);
    close_library_reference_2 = close_library_reference(current_main_library);
    destroy_library(current_main_library);
    if (run_library_fini_2)
        close_library_reference_2 = run_library_fini_2;
    if (close_library_reference_2)
        goto LABEL_29;
LABEL_31:
    if (!resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "sceKernelDlsym")) {
        pointer_2 = *(uint32 **)(payload_bss_start + 40);
        value_9 = 0;
        if (pointer_2)
            value_9 = *pointer_2;
        value_10 = (void (*)(uint64))resolve_symbol_by_name(0xFFFFFFFF, 2u, "exit");
        if (value_10)
            value_10(value_9);
        BUG();
    }
    return 0;
}

// Resolves sceKernelDlsym and getpid and keeps the address used for raw syscalls.
int64 init_syscall_gadget(void (**pointer_1)(int64, const char *, int64 *)) {
    uint64 buffer_1[2];

    buffer_1[0] = 0;
    if (((uint32 (*)(int64, char *, uint64 *))*pointer_1)(1, "sceKernelDlsym", buffer_1))
        (*pointer_1)(8193, "sceKernelDlsym", buffer_1);
    if ((void (*)(int64, char *, int64 *))buffer_1[0] == *pointer_1) {
        if (((uint32 (*)(int64, char *, int64 *))*pointer_1)(1, "getpid", &syscall_gadget_address))
            (*pointer_1)(8193, "getpid", &syscall_gadget_address);
    } else {
        syscall_gadget_address = (int64)*pointer_1;
    }
    if (!syscall_gadget_address)
        return 0xFFFFFFFFLL;
    syscall_gadget_address += 10;
    return 0;
}

// Resolves the C functions of the loader and sets up all library backends.
int64 init_runtime_linker(void) {
    uint32 value_1, sprx_loader_functions;

    value_1 = -1;
    linker_strcpy = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcpy");
    if (!linker_strcpy)
        return value_1;
    linker_strcat = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcat");
    if (!linker_strcat)
        return value_1;
    linker_strcmp = (int64 (*)(uint64))resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcmp");
    if (!linker_strcmp)
        return value_1;
    linker_strncmp = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strncmp");
    if (!linker_strncmp)
        return value_1;
    linker_strlen = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strlen");
    if (!linker_strlen)
        return value_1;
    linker_sprintf = resolve_symbol_by_name(0xFFFFFFFF, 2u, "sprintf");
    if (!linker_sprintf)
        return value_1;
    linker_calloc = resolve_symbol_by_name(0xFFFFFFFF, 2u, "calloc");
    if (!linker_calloc)
        return value_1;
    linker_free = resolve_symbol_by_name(0xFFFFFFFF, 2u, "free");
    if (!linker_free)
        return value_1;
    linker_getenv = resolve_symbol_by_name(0xFFFFFFFF, 2u, "getenv");
    if (!linker_getenv)
        return value_1;
    sprx_loader_functions = resolve_sprx_loader_functions();
    if (sprx_loader_functions)
        return sprx_loader_functions;
    sprx_loader_functions = resolve_elf_loader_functions();
    if (sprx_loader_functions)
        return sprx_loader_functions;
    sprx_loader_functions = resolve_main_library_functions();
    if (sprx_loader_functions)
        return sprx_loader_functions;
    return resolve_argument_functions();
}

// Shows a notification and log line that the firmware is not supported, then exits.
uint64 *report_unsupported_firmware(uint32 (**pointer_1)(int64, const char *, int64 (**)(uint64)), uint32 arg_1) {
    int64 value_1, j, value_4, value_5, do_syscall_2, do_syscall_3, text, value_6;
    uint32 firmware_version, value_2, i, value_3, value_9;
    bool value_7;
    uint64 *result;
    int64 (*value_8)(uint64);
    uint64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_5 = 0;
    text = 0;
    value_6 = 0;
    value_9 = arg_1;
    buffer_1[0] = 0;
    value_8 = 0;
    value_1 = 0;
    firmware_version = get_firmware_version();
    do {
        *((uint8 *)&unsupported_firmware_message + value_1 + 45) = aLeonidaCannotS[value_1];
        ++value_1;
    } while (value_1 != 43);
    value_2 = 43;
    for (i = 32; i > 0x13; i -= 4) {
        value_3 = value_2 + 1;
        *((uint8 *)&unsupported_firmware_message + value_2 + 45) = a0123456789abcd[(firmware_version >> (i - 4)) & 0xF];
        if (i == 28) {
            value_2 += 2;
            *((uint8 *)&unsupported_firmware_message + value_3 + 45) = 46;
        } else {
            ++value_2;
        }
    }
    for (j = 0; j != 60; ++j)
        *((uint8 *)&unsupported_firmware_message + value_2 + (uint32)j + 45) = aNothingWasChan[j];
    if ((*pointer_1)(1, "sceKernelSendNotificationRequest", (int64(**)(uint64))buffer_1))
        (*pointer_1)(8193, "sceKernelSendNotificationRequest", (int64(**)(uint64))buffer_1);
    if (buffer_1[0])
        ((void (*)(uint64, void *, int64, uint64))buffer_1[0])(0, &unsupported_firmware_message, 3120, 0);
    do_syscall(136, "/data/leonida", 511, value_4);
    do_syscall(136, "/data/leonida/logs", 511, value_5);
    do_syscall_2 = do_syscall(5, "/data/leonida/logs/loader.log", 521, 438);
    if (do_syscall_2 >= 0) {
        do_syscall_3 = do_syscall_2;
        *((uint8 *)&unsupported_firmware_message + value_2 + 105) = 10;
        do_syscall(4, do_syscall_2, &startup_data_3687c45, value_2 + 61);
        do_syscall(6, do_syscall_3, text, value_6);
    }
    result = &kernel_process_list_address;
    if (!kernel_process_list_address) {
        value_7 = (*pointer_1)(2, "exit", &value_8) == 0;
        result = value_8;
        if (value_7 && value_8 != 0)
            return (uint64 *)value_8(value_9);
    }
    return result;
}

// Unmaps the empty pages between two parts of the loaded image.
int unmap_unused_image_gap(int arg_1) {
    uint64 value_1, value_2, value_3, value_5;
    bool value_4;
    int result;
    void *pointer_1;

    value_1 = (uint64)&startup_data_445ed70;
    if (arg_1 == 2) {
        value_2 = (uint64)&data_4462d6f;
        value_1 = (uint64)&startup_data_5235290;
    } else {
        value_2 = (uint64)&data_368c84f;
    }
    pointer_1 = (void *)(value_2 & 0xFFFFFFFFFFFFC000LL);
    value_3 = value_1 & 0xFFFFFFFFFFFFC000LL;
    value_4 = value_3 <= (uint64)pointer_1;
    value_5 = value_3 - (uint64)pointer_1;
    if (!value_4)
        return munmap(pointer_1, value_5);
    return result;
}

// ============================================================================
//  Loader Run
// ============================================================================

extern Vec256 ymmword_368A920;
extern Vec256 ymmword_368A940;
extern Vec256 ymmword_368A960;

// Main routine of the loader: locks, logs, checks the game and delivers the menu into it.
int64 run_loader(void) {
    int value_1, value_3, value_6, firmware_version, local_port_socket, value_9, value_10, game_process_id, dynlib_handle_by_name,
        game_memory, value_17, value_18, value_21, game_image;
    int check_game_fingerprint_2, current_game_version_match_count, game_memory_map, value_24, current_is_game_image_low, value_25,
        free_code_gap, patch_game_code_2, local_port_socket_2, local_port_socket_3, value_30, game_memory_map_2, game_memory_map_3,
        value_34;
    int value_36, value_51, value_53, value_54, value_56, verify_signed_digest_2, menu_seal_record, value_57, value_59, value_61, value_65,
        dynlib_handle, game_memory_map_4, check_free_system_memory_2;
    int value_78, game_process_id_2, game_process_id_3, value_82, game_process_id_4, game_process_id_5, game_process_id_6,
        game_process_id_7, game_process_id_8, game_process_id_9, game_process_id_10, game_process_id_11, game_memory_map_5,
        game_process_id_12;
    int value_92, value_97, game_process_id_13, menu_text_section, value_99, game_process_id_14, game_process_id_15, write_game_memory_2,
        write_game_memory_3, value_102, game_process_id_16, game_process_id_17, game_process_id_18, game_process_id_19;
    int game_process_id_20, value_112, strcmp_2, current_game_image_base_2, patch_game_code_5, game_memory_9, value_123, value_124,
        value_125, patch_game_code_7, value_131, service_online_requests_2, value_136, service_movie_playback_2;
    int value_138, value_139, handle_menu_control_page_2, serve_emote_requests_2, serve_data_file_pages_2, service_web_browser_2,
        service_menu_requests_2, connect_ps5debug_2, value_151, value_152, value_153;
    char value_2, current_is_ps5debug_broken, value_33, value_52, value_79, value_80, current_is_ps5debug_broken_2, value_84,
        current_is_ps5debug_broken_3, current_is_ps5debug_broken_4, current_is_ps5debug_broken_5, current_is_ps5debug_broken_6,
        current_is_ps5debug_broken_7, current_is_ps5debug_broken_8;
    char current_is_ps5debug_broken_9, current_is_ps5debug_broken_10, current_is_ps5debug_broken_11, current_is_ps5debug_broken_12,
        current_is_ps5debug_broken_13, current_is_ps5debug_broken_14, current_is_ps5debug_broken_15, current_is_ps5debug_broken_16;
    int64 value_4, i, value_11, value_13, symbol, symbol_2, verify_data_checksum_2, value_22, current_game_display_settings_address,
        value_27, value_28, process_ucred_field, kernel_root_vnode, current_game_image_base;
    int64 value_39, value_41, value_46, value_50, j, verify_menu_seal_record_2, k, m, ii, value_68, value_69, value_70, value_71,
        game_symbol;
    int64 nid, nid_2, nid_3, nid_4, nid_5, nid_6, nid_7, nid_8, current_menu_install_stage, value_75, value_76, value_77, value_81,
        game_symbol_2;
    int64 current_menu_code_memory, game_memory_5, value_83, value_86, game_symbol_3, value_95, value_96, game_symbol_4, nid_10, symbol_3,
        game_symbol_5, value_114, hook_location, hook_location_2;
    int64 hook_location_3, hook_location_4, hook_location_5, value_115, value_119, value_120, value_121, value_129, value_130, value_133,
        value_140, value_142, value_144, value_145;
    int64 value_147, game_symbol_6, game_symbol_7, nid_13, value_148, value_150, current_menu_install_stage_2, symbol_4, game_symbol_8,
        value_155, value_156, value_158, hook_location_6, game_symbol_9;
    uint64 value_5, value_26, value_32, value_42, value_43, value_44, value_45, value_47, value_48, value_49, value_62, value_63, value_66,
        value_67;
    uint64 value_72, mm, kk, game_memory_2, game_memory_3, game_memory_4, game_system_memory, game_memory_6, game_memory_7, game_memory_8,
        value_93, value_94, nn, value_106;
    uint64 value_116, value_117, value_118, value_122, value_127, value_134, value_135, value_137, value_141, value_143,
        current_game_system_memory, game_memory_10, value_154, current_menu_code_memory_2;
    uint64 value_157, game_memory_11, n;
    uint32 move_file_to_folder_2, value_7, firmware_version_2, firmware_version_3, wait_2, value_8, verify_kernel_data_base_2,
        firmware_version_4, value_12, verify_kernel_data_base_3, verify_kernel_data_base_4, value_16, value_19, value_20;
    uint32 firmware_version_6, value_23, current_free_code_gap, value_31, value_35, value_37, value_64, counter_file,
        current_rollback_memory_size, value_89, value_103, value_104, value_105, value_113;
    uint32 patch_game_code_3, patch_game_code_4, patch_game_code_6, value_126, apply_vipatch_2, apply_vipatch_3, value_132,
        service_online_requests_3, value_146, value_149, value_159;
    double log_printf_2, log_printf_3, log_printf_5, log_printf_6, log_printf_7, log_printf_8, log_printf_9, log_printf_10, log_printf_11;
    int128 log_printf_4, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, nid_9, wide_8, wide_9, wide_10, wide_11, nid_12;
    bool value_14, firmware_version_5, value_38, value_40, value_73, value_85, value_87, value_88, value_90, value_91, value_98, value_100,
        value_101, value_107;
    bool value_108, value_109, value_110, value_111, value_128;
    int64 value_15, value_29;
    Vec256 vector_1, vector_2;
    uint8 value_55, value_58, value_60, value_74;
    int16 current_vipatch_config_mask;
    Vec256 vector_3, vector_4, vector_5, vector_6, s1;
    char *text_1;
    int *pointer_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    Vec256 *pointer_2;
    int *pointer_3;
    char *text_5;
    void *pointer_4;
    void *pointer_5;
    char *text_6;
    char *text_7;
    char *text_8;
    int *pointer_6;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *game_content_version;
    char *current_game_content_version;
    char *text_14;
    Vec256 *pointer_7;
    char *text_15;
    void *pointer_8;
    char *text_16;
    char *text_17;
    char *text_18;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    Vec256 *pointer_9;
    char *text_25;
    char *text_26;
    void *pointer_10;
    void *pointer_11;
    int *pointer_12;
    char *text_27;
    char *text_28;
    char *text_29;
    char *text_30;
    int *pointer_13;
    char *text_31;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    Vec256 *pointer_14;
    char *text_36;
    Vec256 *jj;
    char *text_37;
    char *text_38;
    char *text_39;
    char *text_40;
    char *text_41;
    Vec256 *pointer_15;
    char *text_42;
    char *text_43;
    char *text_44;
    char *text_45;
    uint64 *pointer_16;
    Vec256 *pointer_17;
    char *text_46;
    char *text_47;
    char *text_48;
    char *hook_script_interpreter_2;
    Vec256 *pointer_18;
    void *pointer_19;
    Vec256 *pointer_20;
    void *pointer_21;
    char *text_49;
    char *text_50;
    uint8 **pointer_22;
    char *text_51;
    char *text_52;
    uint64 *pointer_23;
    char *text_53;
    char *text_54;
    char *text_55;
    char *text_56;
    char *text_57;
    char *text_58;
    char *text_59;
    char *text_60;
    char *text_61;
    Vec256 *pointer_24;
    char *text_62;
    uint128 buf[31];
    char buffer_1[32];
    Vec256 ptr_[22];
    uint128 buffer_2[2];
    uint8 buffer_3[48];
    uint8 nid_11[24];
    int64 buffer_4[2];
    int64 dest[3];
    uint128 buffer_5[4];
    char *text_63;
    char buffer_6[8];
    Vec256 *pointer_25;
    uint32 buffer_7[2];
    Vec256 *p_s1;
    void *pointer_26;

    // Never set in the original either: leftovers of the registers.
    value_142 = 0;
    value_144 = 0;
    value_145 = 0;
    if (startup_data_355401c)
        sceKernelSetProcessName("LeonidaLoader.elf");
    signal(13, 0x1LL);
    pthread_mutex_init(&mutex, 0);
    read_menu_version_text(buffer_1);
    if (!startup_data_355401c) {
        log_printf_2 = log_printf("game 01.002.001, menu %s", buffer_1);
        goto LABEL_55;
    }
    mkdir("/data/leonida", 0x1FFu);
    value_1 = open("/data/leonida/loader.lock", 514, 438);
    if (value_1 >= 0 && flock(value_1, 6) && *__error() == 35) {
        log_line("====");
        value_2 = 1;
        value_3 = 0;
        goto LABEL_33;
    }
    value_4 = 0;
    value_3 = 0;
    value_5 = 0;
    startup_data_3688870[0] = 0;
    do {
        LOW8(ptr_[0].m256_f32[0]) = 0;
        text_1 = startup_pointer_a34370[value_4];
        if (mkdir(text_1, 0x1FFu) && *__error() != 17) {
            pointer_1 = __error();
            snprintf((char *)ptr_, 0x2BCu, "folders: mkdir %s failed (errno %d)", text_1, *pointer_1);
            if (!LOW8(ptr_[0].m256_f32[0]))
                goto LABEL_9;
        LABEL_18:
            ++value_3;
            if (value_5 <= 0x1FFF)
                value_5 += snprintf(&startup_data_3688870[value_5], 0x2000 - value_5, "%s\n", (char *)ptr_);
            goto LABEL_9;
        }
        if (stat(text_1, buf) || (WORD4(buf[0]) & 0xF000) != 0x4000)
            snprintf((char *)ptr_, 0x2BCu, "folders: %s is not a folder: its files cannot be kept there", text_1);
        if (LOW8(ptr_[0].m256_f32[0]))
            goto LABEL_18;
    LABEL_9:
        ++value_4;
    } while (value_4 != 17);
    for (i = 1; i != 39; i += 2) {
        move_file_to_folder_2 = move_file_to_folder(startup_pointer_a34240[i - 1], startup_pointer_a34240[i], (char *)ptr_);
        if (LOW8(ptr_[0].m256_f32[0]) && value_5 <= 0x1FFF)
            value_5 += snprintf(&startup_data_3688870[value_5], 0x2000 - value_5, "%s\n", (char *)ptr_);
        value_3 += move_file_to_folder_2 >> 31;
    }
    snprintf((char *)ptr_, 0x100u, "%s.1", "/data/leonida/logs/loader.log");
    if (stat("/data/leonida/logs/loader.log", buf) || *((int64 *)&buf[4] + 1) <= 0x100000) {
        text = "====";
    LABEL_31:
        log_line(text);
    } else {
        value_6 = rename("/data/leonida/logs/loader.log", (char *)ptr_);
        log_line("====");
        if (!value_6) {
            text = "loader.log was over 1 MB: the earlier runs are in loader.log.1";
            goto LABEL_31;
        }
    }
    value_2 = 0;
LABEL_33:
    log_printf("LeonidaLoader 2.0, menu %s, built Dec 29 2026 06:46:18, for games 01.002.001 and 01.003.001", buffer_1);
    text_2 = startup_data_3688870;
    text_3 = strchr(startup_data_3688870, 10);
    if (text_3) {
        text_4 = text_3;
        do {
            *text_4 = 0;
            log_line(text_2);
            text_2 = text_4 + 1;
            text_4 = strchr(text_4 + 1, 10);
        } while (text_4);
    }
    if (value_3)
        log_printf("warn: folders: %d folder(s) / file(s) could not be made or moved (lines above)", value_3);
    pointer_2 = ptr_;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    ptr_[3].m256_f32[2] = 0.0;
    *(Vec256 *)((char *)ptr_ + 8) = block_ae98e0;
    update_sha256(ptr_, "abc", 3);
    ((int64 (*)())finish_sha256)(ptr_, buf, -1.56712498683446e-22);
    *(uint64 *)&buf[0] = 159;
    memset(ptr_, 0, 160);
    if (sysctlbyname("kern.version", ptr_, buf, 0, 0))
        LOW16(ptr_[0].m256_f32[0]) = 63;
    while (LOW8(pointer_2->m256_f32[0])) {
        if (LOW8(pointer_2->m256_f32[0]) == 10) {
            LOW8(pointer_2->m256_f32[0]) = 0;
            break;
        }
        pointer_2 = (Vec256 *)((char *)pointer_2 + 1);
    }
    firmware_version = get_firmware_version();
    log_printf_3 = log_printf("console: firmware 0x%08x, kernel %s", firmware_version, (char *)ptr_);
    if (value_2) {
        notify_and_log("a Leonida loader is already running (waiting for ps5debug or GTA VI, or serving the menu). Nothing was done.",
                       log_printf_3);
        value_7 = 17;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 17);
        return value_7;
    }
    firmware_version_2 = get_firmware_version();
    snprintf((char *)ptr_, 8u, "%x.%02x", HIGH8(firmware_version_2), BYTE2(firmware_version_2));
    notify_and_log("Loader 2.0 started, firmware %s. Looking for GTA VI...", (char *)ptr_);
    find_game_process_id(1);
    if (!access("/data/leonida/config/goodloader.off", 0)) {
        text_5 = "switched off on the page PC mods";
        goto LABEL_54;
    }
    if (!(uint32)folder_has_pc_mods("/data/leonida/mods/thirdparty/asi", 4) &&
        !(uint32)folder_has_pc_mods("/data/leonida/mods/thirdparty/dll", 4)) {
        value_31 = 0;
        while (1) {
            text_21 = "dll";
            if ((value_31 & 1) == 0)
                text_21 = "asi";
            snprintf((char *)buf, 0x60u, "/mnt/usb%d/leonida/mods/thirdparty/%s", value_31 >> 1, text_21, log_printf_3);
            if ((uint32)folder_has_pc_mods((char *)buf, 4))
                break;
            if (++value_31 == 16) {
                text_5 = "no .asi or .dll in /data/leonida/mods/thirdparty/asi or /dll, on a USB drive neither";
                goto LABEL_54;
            }
        }
    }
    local_port_socket = ((int64 (*)())open_local_port_socket)(7441, 1, log_printf_3);
    pointer_3 = __error();
    if (local_port_socket >= 0) {
        close(local_port_socket);
        goto LABEL_291;
    }
    if (*pointer_3 != 48) {
    LABEL_291:
        remove("/data/leonida/mods/thirdparty/.goodloader/stop");
        buf[0] = block_ab7330;
        local_port_socket_2 = ((int64 (*)())open_local_port_socket)(9021, 0, AS_DOUBLE(2));
        LOW8(ptr_[0].m256_f32[0]) = 0;
        if (local_port_socket_2 < 0) {
            value_30 = *__error();
            if (value_30)
                goto LABEL_303;
        } else {
            local_port_socket_3 = local_port_socket_2;
            setsockopt(local_port_socket_2, 0xFFFF, 4102, buf, 0x10u);
            setsockopt(local_port_socket_3, 0xFFFF, 4101, buf, 0x10u);
            if (&startup_data_347fa68 != &startup_data_2dd06f0) {
                text_19 = (char *)&startup_data_2dd06f0;
                value_26 = &startup_data_347fa68 - &startup_data_2dd06f0;
                while (1) {
                    value_27 = send(local_port_socket_3, text_19, value_26, 0);
                    if (value_27 <= 0)
                        break;
                    text_19 += value_27;
                    value_26 -= value_27;
                    if (!value_26)
                        goto LABEL_296;
                }
                if (value_27)
                    value_30 = *__error();
                else
                    value_30 = 32;
                close(local_port_socket_3);
                if (!value_30)
                    goto LABEL_345;
            LABEL_303:
                text_20 = strerror(value_30);
                log_printf_2 =
                    log_printf("PC mods: GoodLoader not started: the ELF loader on port %d does not take it (%s)", 9021, text_20);
                goto LABEL_55;
            }
        LABEL_296:
            shutdown(local_port_socket_3, 1);
            value_28 = recv(local_port_socket_3, ptr_, 0xC7u, 0);
            if (value_28 > 0) {
                *((uint8 *)ptr_[0].m256_f32 + value_28) = 0;
                *((uint8 *)ptr_[0].m256_f32 + strcspn((char *)ptr_, "\r\n")) = 0;
            }
            close(local_port_socket_3);
        }
    LABEL_345:
        text_23 = ": ";
        if (!LOW8(ptr_[0].m256_f32[0]))
            text_23 = &byte_a816a4;
        log_printf_2 = log_printf("PC mods: GoodLoader sent to the ELF loader (%u bytes)%s%s",
                                  (uint32)&startup_data_347fa68 - (uint32)&startup_data_2dd06f0, text_23, ptr_);
        goto LABEL_55;
    }
    text_5 = "it is running already";
LABEL_54:
    log_printf_2 = log_printf("PC mods: GoodLoader not started: %s", text_5);
LABEL_55:
    startup_data_355401c = 0;
    pointer_4 = fopen("/data/leonida/config/vipatch.cfg", "r");
    pointer_5 = pointer_4;
    ptr_[0].m256_f32[0] = 0.0;
    if (pointer_4) {
        if (fscanf(pointer_4, "%x", ptr_) == 1)
            vipatch_config_mask = LOW32(ptr_[0].m256_f32[0]) & 0x7FFFFFF;
        fclose(pointer_5);
    }
    if ((vipatch_config_mask & 0x2000000) == 0)
        vipatch_config_mask |= 0x2000040u;
    text_6 = "read";
    if (!pointer_5)
        text_6 = "not there (defaults)";
    *(double *)&log_printf_4 = log_printf("VI-Patches: %s %s: 0x%x", "/data/leonida/config/vipatch.cfg", text_6, log_printf_2);
    check_vipatch_crash_guard();
    firmware_version_3 = get_firmware_version();
    is_game_image_low = firmware_version_3 < 0x14000000;
    if (firmware_version_3 < 0x14000000) {
        wait_2 = wait_for_ps5debug();
        if (wait_2)
            return wait_2;
    }
    text_7 = &byte_a816a4;
    value_8 = -1;
    pointer_26 = 0;
    hook_location_6 = 0;
    LOW32(p_s1) = 0;
    text_63 = &byte_a816a4;
    pointer_25 = (Vec256 *)"PPSA not readable";
    value_159 = data_3554020;
    if (!data_3554024)
        text_7 = 0;
    value_9 = 0;
    value_10 = 0;
    value_155 = (int64)text_7;
    while (2) {
        game_process_id = find_game_process_id(0);
        pid = game_process_id;
        if (game_process_id <= 0) {
            if (fd >= 0) {
                close(fd);
                fd = -1;
                goto LABEL_78;
            }
        LABEL_90:
            text_9 = (char *)value_155;
            if (game_process_id < 0) {
                vipatch_unsafe_mask = 0;
                vipatch_failed_mask = 0;
                vipatch_applied_mask = 0;
                is_120hz_patch_applied = 0;
                output_120hz_state = 0;
                is_game_code_locked = 0;
                firmware_version_4 = get_firmware_version();
                value_8 = -1;
                value_159 = 1;
                is_game_image_low = firmware_version_4 < 0x14000000;
                if (vipatch_applying_since && !(uint32)check_third_party_mod_crash())
                    check_vipatch_crash_guard();
                text_8 = "start GTA VI";
                if (text_9)
                    goto LABEL_221;
            } else {
                text_8 = "?";
                if (value_155)
                    goto LABEL_221;
            }
            goto LABEL_97;
        }
        if (is_ps5debug_retry_needed == 1 && fd < 0 && connect_ps5debug()) {
            close(fd);
            text_8 = "ps5debug not reachable";
            fd = -1;
            pid = 0;
            goto LABEL_220;
        }
    LABEL_78:
        game_process_id = pid;
        if (pid <= 0)
            goto LABEL_90;
        if (pid == startup_int_368a898)
            goto LABEL_150;
        verify_kernel_data_base_2 = 0;
        startup_int_368a898 = pid;
        if (pid != previous_game_process_id && (uint32)locate_game_image())
            verify_kernel_data_base_2 = verify_kernel_data_base(game_image_base, read_game_memory_locked);
        if ((verify_kernel_data_base_2 & 0x80000000) != 0 || verify_kernel_data_base_2 == 2) {
            loader_sign_value = verify_kernel_data_base_2 >> 31;
            previous_game_process_id = pid;
        }
        if (verify_kernel_data_base_2 != 2 && (int)verify_kernel_data_base_2 > 0)
            goto LABEL_150;
        if (!value_159) {
            if ((vipatch_config_mask & 0x4000000) != 0)
                log_line("120 Hz: the game was already running: it goes in at the next game start (send the loader before the game)");
            goto LABEL_150;
        }
        if ((vipatch_config_mask & 0x4000000) != 0) {
            *(uint64 *)vector_6.m256_f32 = 0;
            LOW32(buffer_2[0]) = 0;
            is_120hz_patch_applied = 0;
            output_120hz_state = 0;
            memset(buffer_3, 0, 17);
            *(uint64 *)&log_printf_4 = 0;
            memset(&vector_5, 0, sizeof(vector_5));
            memset(&vector_4, 0, sizeof(vector_4));
            if (kill(pid, 17)) {
                pointer_6 = __error();
                *(double *)&log_printf_4 = log_printf("120 Hz: the game could not be stopped (errno %d), nothing done", *pointer_6);
                goto LABEL_150;
            }
            if (is_ps5debug_broken) {
                value_11 = 0;
                text_10 = ", ps5debug connection lost";
                value_12 = 0;
                goto LABEL_148;
            }
            value_13 = 0;
            LOW32(value_157) = -1;
            *(uint64 *)buffer_6 = 0;
            symbol_4 = 0;
            value_156 = 0;
            value_158 = 0;
            LOW32(n) = value_8;
            while (2) {
                if ((uint32)value_13) {
                    kill(pid, 19);
                    usleep(0x1388u);
                    kill(pid, 17);
                    value_8 = n;
                }
                value_14 = 1;
                if (buffer_3[0]) {
                LABEL_108:
                    if (value_14) {
                        LOW32(value_15) = value_157;
                        if ((value_157 & 0x80000000) != 0LL) {
                            LOW32(value_15) = 1;
                            if (*(uint64 *)buffer_3 ^ 0x3035383341535050LL | *(uint16 *)&buffer_3[8] ^ 0x30LL) {
                                if (*(uint64 *)buffer_3 ^ 0x3435313041535050LL | *(uint16 *)&buffer_3[8] ^ 0x37LL) {
                                    read_game_content_version(buffer_3, buf);
                                    value_15 = is_game_title_confirmed != 0;
                                }
                            }
                        }
                    } else {
                        LOW32(value_15) = value_157;
                    }
                    if (!value_15) {
                        current_is_ps5debug_broken = is_ps5debug_broken;
                        value_12 = value_13;
                    LABEL_146:
                        value_11 = value_156;
                        text_10 = &byte_a816a4;
                        if ((current_is_ps5debug_broken & 1) != 0)
                            text_10 = ", ps5debug connection lost";
                    LABEL_148:
                        *(double *)&log_printf_4 =
                            log_printf("120 Hz: not put in (title '%s', libSceVideoOut Open 0x%lx, slot 0x%lx after %d steps%s)", buffer_3,
                                       value_11, *(uint64 *)vector_6.m256_f32, value_12, text_10);
                    LABEL_149:
                        kill(pid, 19);
                        break;
                    }
                    LOW32(value_157) = value_15;
                    if ((int)locate_game_image() > 0) {
                        verify_kernel_data_base_3 = 0;
                        if (pid != previous_game_process_id && (uint32)locate_game_image())
                            verify_kernel_data_base_3 = verify_kernel_data_base(game_image_base, read_game_memory_locked);
                        if ((verify_kernel_data_base_3 & 0x80000000) != 0 || verify_kernel_data_base_3 == 2) {
                            loader_sign_value = verify_kernel_data_base_3 >> 31;
                            previous_game_process_id = pid;
                        }
                        if (verify_kernel_data_base_3 != 2 && (int)verify_kernel_data_base_3 > 0)
                            goto LABEL_149;
                        if (pid == previous_game_process_id) {
                            pthread_mutex_lock(&mutex);
                            dynlib_handle_by_name =
                                ((int64 (*)())find_dynlib_handle_by_name)((uint32)pid, "libSceVideoOut.sprx", buffer_2, 0.0);
                            if (dynlib_handle_by_name == 0 && LOW32(buffer_2[0]) != 0) {
                                symbol = resolve_symbol_by_name(pid, buffer_2[0], "sceVideoOutOpen");
                                value_150 = value_13;
                                value_13 = symbol;
                                *(uint64 *)vector_4.m256_f32 = symbol;
                                symbol_4 = resolve_symbol_by_name(pid, buffer_2[0], "sceVideoOutIsOutputSupported");
                                *(uint64 *)&vector_4.m256_f32[2] = symbol_4;
                                symbol_2 = resolve_symbol_by_name(pid, buffer_2[0], "sceVideoOutConfigureOutput");
                                value_8 = n;
                                value_156 = value_13;
                                value_158 = value_13;
                                LOW32(value_13) = value_150;
                                *(uint64 *)buffer_6 = symbol_2;
                                *(uint64 *)&vector_4.m256_f32[4] = symbol_2;
                            }
                            pthread_mutex_unlock(&mutex);
                            if (value_158) {
                                if (!(uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 176073216, &vector_6, 8)) {
                                    if (*(uint64 *)buffer_6 && symbol_4 && value_156 && *(uint64 *)vector_6.m256_f32 &&
                                        *(uint64 *)vector_6.m256_f32 != 150370454 &&
                                        *(uint64 *)vector_6.m256_f32 != game_image_base + 154564758) {
                                        text_16 = "our hook";
                                        if (*(uint64 *)vector_6.m256_f32 == game_image_base + 154582544)
                                            goto LABEL_248;
                                        text_16 = "our hook";
                                        if (*(uint64 *)vector_6.m256_f32 == game_image_base + 176086048)
                                            goto LABEL_248;
                                        current_is_game_image_low = is_game_image_low;
                                        if (*(uint64 *)vector_6.m256_f32 != value_156 || is_game_image_low != 0) {
                                            text_16 = "another tool's hook (VI-Patch 120 Hz?)";
                                            if (*(uint64 *)vector_6.m256_f32 != value_156) {
                                            LABEL_248:
                                                output_120hz_state = 1;
                                                clock_gettime(4, buf);
                                                hook_wait_started_at = 1000LL * *(uint64 *)&buf[0] + *((uint64 *)&buf[0] + 1) / 0xF4240uLL;
                                                *(double *)&log_printf_4 =
                                                    log_printf("120 Hz: the Open slot already holds %s (0x%lx), left as it is", text_16,
                                                               *(uint64 *)vector_6.m256_f32);
                                                goto LABEL_149;
                                            }
                                            if (!loader_sign_value) {
                                            LABEL_256:
                                                value_25 = value_13 + 1;
                                                if (!current_is_game_image_low) {
                                                    text_18 = "its data is not 01.002.001's, or not there yet";
                                                    if (game_version_match_count >= 10 &&
                                                        (text_18 = "its data is not 01.002.001's, or not there yet",
                                                         verify_script_engine_checksums()) &&
                                                        (check_game_code_lock(), mark_vipatches_applying(),
                                                         (text_18 = install_entry_hook(&vector_4)) == 0)) {
                                                        output_120hz_state = 1;
                                                        clock_gettime(4, buf);
                                                        hook_wait_started_at =
                                                            1000LL * *(uint64 *)&buf[0] + *((uint64 *)&buf[0] + 1) / 0xF4240uLL;
                                                        *(double *)&log_printf_4 = log_printf(
                                                            "120 Hz: the game's code is locked, sceVideoOutOpen slot 0x%lx -> 0x%lx behind "
                                                            "its constants (Open 0x%lx, %d steps)",
                                                            game_image_base + 176073216, game_image_base + 176086048, value_156, value_25);
                                                    } else {
                                                        *(double *)&log_printf_4 =
                                                            log_printf("120 Hz: the game's code is locked, %s: left out", text_18);
                                                    }
                                                    goto LABEL_271;
                                                }
                                                if (!is_ps5debug_retry_needed &&
                                                    (connect_ps5debug() || (uint32)check_debugger_version((char *)ptr_))) {
                                                    close(fd);
                                                    text_17 = "120 Hz: no ps5debug-NG that fits on port 744 yet: left out";
                                                    fd = -1;
                                                    is_ps5debug_broken = 0;
                                                    goto LABEL_270;
                                                }
                                                if ((uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 154564752, &s1,
                                                                             6) ||
                                                    LOW32(s1.m256_f32[0]) ^ 0x316A25FF | LOW16(s1.m256_f32[1]) ^ 0x148 ||
                                                    (uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 4198480, &s1,
                                                                             16) ||
                                                    (log_printf_4 = startup_block_ab8d70 ^ *(uint128 *)s1.m256_f32,
                                                     !v_ptestz((Vec128)log_printf_4, (Vec128)log_printf_4))) {
                                                    text_17 =
                                                        "120 Hz: the game's code is not 01.002.001 (or not readable yet), nothing written";
                                                    goto LABEL_270;
                                                }
                                                *(uint64 *)&buf[0] = 0;
                                                read_game_memory((void *)(uint32)pid, game_image_base + 247230464, buf, 8);
                                                if (!*(uint64 *)&buf[0] &&
                                                    !(uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 247234176, &s1,
                                                                              64)) {
                                                    wide_1 = *(uint128 *)s1.m256_f32;
                                                    wide_2 = *(uint128 *)&s1.m256_f32[4];
                                                    *(uint128 *)vector_1.m256i_i8 =
                                                        JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)s1.m256_f32) | buffer_5[0];
                                                    *(uint128 *)&vector_1.m256i_u64[2] =
                                                        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&s1.m256_f32[4]) | buffer_5[1];
                                                    log_printf_4 = *(uint128 *)vector_1.m256i_i8;
                                                    if (v256_ptestz(vector_1, vector_1))
                                                        goto LABEL_989;
                                                }
                                                game_display_settings_address = game_image_base + 247230080;
                                                if ((uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 247230080, &s1,
                                                                             64) ||
                                                    (wide_3 = *(uint128 *)s1.m256_f32, wide_4 = *(uint128 *)&s1.m256_f32[4],
                                                     *(uint128 *)vector_2.m256i_i8 =
                                                         JOIN128(*((uint64 *)&wide_3 + 1), *(uint64 *)s1.m256_f32) | buffer_5[0],
                                                     *(uint128 *)&vector_2.m256i_u64[2] =
                                                         JOIN128(*((uint64 *)&wide_4 + 1), *(uint64 *)&s1.m256_f32[4]) | buffer_5[1],
                                                     log_printf_4 = *(uint128 *)vector_2.m256i_i8, !v256_ptestz(vector_2, vector_2))) {
                                                    game_display_settings_address = game_image_base + 247234176;
                                                    *(double *)&log_printf_4 = log_printf(
                                                        "120 Hz: other mods use both places for its state (0x%lx, 0x%lx), left out",
                                                        game_image_base + 247234176, game_image_base + 247230080);
                                                } else {
                                                LABEL_989:
                                                    if ((uint32)read_game_memory((void *)(uint32)pid, (int)game_image_base + 154571520,
                                                                                 &startup_data_36a4a60, 11520) ||
                                                        (free_code_gap = find_free_code_gap(&startup_data_36a4a60, 0x2B10u, 137),
                                                         free_code_gap < 0)) {
                                                        text_17 =
                                                            "120 Hz: no room for its code behind the game's, other mods fill it: left out";
                                                        game_display_settings_address = game_image_base + 247234176;
                                                    } else {
                                                        current_free_code_gap = free_code_gap;
                                                        mark_vipatches_applying();
                                                        current_game_display_settings_address = game_display_settings_address;
                                                        value_157 = current_free_code_gap + game_image_base + 154571520;
                                                        LOW8(value_158) = game_display_settings_address == game_image_base + 247234176;
                                                        copy_code_relocated((uint32)buf, (uint32)&data_b00b10, 137,
                                                                            game_image_base + 154582544,
                                                                            current_free_code_gap + game_image_base + 154571520,
                                                                            game_image_base + 247234176, 64,
                                                                            game_display_settings_address - (game_image_base + 247234176));
                                                        if (((current_free_code_gap == 11024) & (uint8)value_158) == 0)
                                                            *(double *)&log_printf_4 =
                                                                log_printf("120 Hz: another mod sits at its place, code moved to 0x%lx, "
                                                                           "state to 0x%lx",
                                                                           value_157, current_game_display_settings_address);
                                                        patch_game_code_2 = ((int64 (*)())patch_game_code)(value_157, 0, buf, 137,
                                                                                                           *(double *)&log_printf_4);
                                                        if (patch_game_code_2 == 2 || patch_game_code_2 < 0) {
                                                            *(double *)&log_printf_4 =
                                                                log_printf("120 Hz: cave 0x%lx not free (%d), nothing hooked", value_157,
                                                                           patch_game_code_2);
                                                            goto LABEL_271;
                                                        }
                                                        if (!(uint32)write_game_memory((void *)(uint32)pid, game_display_settings_address,
                                                                                       &vector_4, 64)) {
                                                            *(uint64 *)&wide_11 = value_157;
                                                            if (!(uint32)write_game_memory((void *)(uint32)pid,
                                                                                           (int)game_image_base + 176073216, &wide_11, 8)) {
                                                                *(uint64 *)&wide_11 = 0;
                                                                read_game_memory((void *)(uint32)pid, game_image_base + 176073216, &wide_11,
                                                                                 8);
                                                                if ((uint64)wide_11 == value_157) {
                                                                    output_120hz_state = 1;
                                                                    clock_gettime(4, &wide_11);
                                                                    hook_wait_started_at =
                                                                        1000 * wide_11 + *((uint64 *)&wide_11 + 1) / 0xF4240uLL;
                                                                    *(double *)&log_printf_4 = log_printf(
                                                                        "120 Hz: sceVideoOutOpen slot 0x%lx -> cave 0x%lx (Open 0x%lx, "
                                                                        "IsOutputSupported 0x%lx, ConfigureOutput 0x%lx, %d steps)",
                                                                        game_image_base + 176073216, value_157,
                                                                        *(uint64 *)vector_4.m256_f32, *(uint64 *)&vector_4.m256_f32[2],
                                                                        *(uint64 *)&vector_4.m256_f32[4], value_25);
                                                                    goto LABEL_271;
                                                                }
                                                            }
                                                        }
                                                        text_17 = "120 Hz: the slot write FAILED";
                                                    }
                                                LABEL_270:
                                                    log_line(text_17);
                                                }
                                            LABEL_271:
                                                value_8 = n;
                                                goto LABEL_149;
                                            }
                                        } else {
                                            check_game_fingerprint();
                                            current_is_game_image_low = is_game_image_low;
                                            if (game_version_match_count != 0 && game_version_match_count < 10 && is_game_image_low == 0) {
                                                do {
                                                    kill(pid, 19);
                                                    usleep(0x1388u);
                                                    kill(pid, 17);
                                                    check_game_fingerprint();
                                                    current_is_game_image_low = is_game_image_low;
                                                } while (game_version_match_count && game_version_match_count <= 9 && !is_game_image_low);
                                            }
                                            if (!loader_sign_value)
                                                goto LABEL_256;
                                        }
                                        log_line("120 Hz: nobody knows this version of the game: left out");
                                        goto LABEL_271;
                                    }
                                    value_158 = value_156;
                                }
                            } else {
                                value_158 = 0;
                            }
                        }
                    }
                } else {
                    if ((uint32)read_game_title_id(buffer_3)) {
                        buffer_3[0] = 0;
                    } else if (buffer_3[0]) {
                        goto LABEL_108;
                    }
                    if ((uint32)get_firmware_version() >= 0x14000000 && (uint32)value_13 >= 0x14) {
                        value_14 = buffer_3[0] != 0;
                        goto LABEL_108;
                    }
                }
                current_is_ps5debug_broken = is_ps5debug_broken;
                value_12 = value_13 + 1;
                if ((uint32)value_13 > 0x4AE)
                    goto LABEL_146;
                value_13 = value_12;
                if ((is_ps5debug_broken & 1) != 0)
                    goto LABEL_146;
                continue;
            }
        }
    LABEL_150:
        if (pid == value_8)
            goto LABEL_158;
        verify_kernel_data_base_4 = 0;
        if (pid != previous_game_process_id && (uint32)locate_game_image())
            verify_kernel_data_base_4 = verify_kernel_data_base(game_image_base, read_game_memory_locked);
        if ((verify_kernel_data_base_4 & 0x80000000) != 0 || verify_kernel_data_base_4 == 2) {
            loader_sign_value = verify_kernel_data_base_4 >> 31;
            previous_game_process_id = pid;
        }
        if (verify_kernel_data_base_4 != 2 && (int)verify_kernel_data_base_4 > 0) {
            value_29 = value_155 != 0;
            if (fd >= 0) {
                close(fd);
                fd = -1;
            }
            data_3554020 = value_159;
            data_3554024 = value_29;
            log_line("this game is not 01.002.001 but the other version this loader knows: its program goes on");
            return 64;
        }
        if (pid == value_8) {
        LABEL_158:
            text_8 = "?";
            if (value_8 == pid)
                goto LABEL_159;
        LABEL_220:
            text_9 = (char *)value_155;
            if (value_155) {
            LABEL_221:
                if (text_8 != text_9) {
                LABEL_222:
                    value_23 = hook_location_6 + 1;
                    if ((int)hook_location_6 < 4) {
                        LOW32(p_s1) = 0;
                        if (pid <= 0)
                            *(double *)&log_printf_4 =
                                log_printf("waiting for GTA VI... Start the game and load story mode: the menu loads by itself.");
                        else
                            *(double *)&log_printf_4 = log_printf("waiting for story mode: %s...", text_8);
                    } else {
                        LOW32(p_s1) = 0;
                        *(double *)&log_printf_4 = log_printf("waiting: %s", text_8);
                    }
                    value_10 = 1;
                    value_155 = (int64)text_8;
                    hook_location_6 = value_23;
                    goto LABEL_227;
                }
            LABEL_98:
                value_10 = 1;
                LOW32(p_s1) = 0;
                if ((uint32)(-286331153 * value_9) <= 0x11111111) {
                    LOW32(p_s1) = 0;
                    *(double *)&log_printf_4 =
                        log_printf("waiting %ds: %s (pid %d, hud children %u)", value_9, text_8, pid, hud_movie_child_count);
                }
                goto LABEL_227;
            }
        LABEL_97:
            notify_and_log("waiting for GTA VI... Start the game and load story mode: the menu loads by itself.", *(double *)&log_printf_4);
            if (text_8 != text_9)
                goto LABEL_222;
            goto LABEL_98;
        }
        game_image = locate_game_image();
        if (game_image) {
            if (is_game_image_low) {
                if ((is_ps5debug_retry_needed & 1) == 0) {
                    wait_2 = wait_for_ps5debug();
                    if (wait_2)
                        return wait_2;
                }
            }
        }
        if (game_image) {
            check_game_fingerprint_2 = 0;
            if (!is_game_code_locked)
                check_game_fingerprint_2 = check_game_fingerprint();
        } else {
            check_game_fingerprint_2 = -1;
        }
        if (is_ps5debug_broken == 1)
            goto LABEL_615;
        LOW32(value_154) = value_10;
        if (((check_game_fingerprint_2 >= 0) & (uint8)(is_game_code_locked | is_ps5debug_retry_needed | (check_game_fingerprint_2 != 0))) !=
            0) {
        LABEL_189:
            memset(ptr_, 0, 17);
            if ((uint32)read_game_title_id(ptr_))
                log_printf("warn: title id not readable");
            text_12 = (char *)buf;
            text_13 = (char *)ptr_;
            if (!LOW8(ptr_[0].m256_f32[0]))
                text_13 = "PPSA38500";
            game_content_version = read_game_content_version(text_13, buf);
            if (!game_content_version)
                text_12 = "unknown";
            current_game_content_version = game_content_version;
            if (!game_content_version)
                current_game_content_version = "no param.json readable";
            log_printf_5 = log_printf("game version: %s (%s)", text_12, current_game_content_version);
            if (check_game_fingerprint_2) {
                if (LOW8(ptr_[0].m256_f32[0])) {
                    if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                        *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                        pointer_25 = ptr_;
                        if (!is_game_title_confirmed) {
                            notify_and_log("the running game is %s, not GTA VI. Start GTA VI first.", (char *)ptr_);
                            value_7 = 8;
                        LABEL_361:
                            log_printf("exit %d (log: /data/leonida/logs/loader.log)", value_7);
                            return value_7;
                        }
                    } else {
                        pointer_25 = ptr_;
                    }
                }
                text_24 = (char *)buf;
                if (!game_content_version)
                    text_24 = "(this version)";
                notify_and_log(
                    "GTA VI %s, %s is not supported, nothing was changed. This menu works only on game versions 01.002.001 and 01.003.001.",
                    text_24, pointer_25, log_printf_5);
                value_7 = 9;
                goto LABEL_361;
            }
            if (game_content_version && *(uint64 *)&buf[0] ^ 0x302E3230302E3130LL | *(uint64 *)((char *)buf + 3) ^ 0x3130302E323030LL)
                log_printf_5 = log_printf("warn: param.json says %s, build bytes match 01.002.001: continuing", (char *)buf);
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                log_printf_5 = log_printf("warn: title id '%s' (known: PPSA38500, PPSA01547), build bytes match", (char *)ptr_);
            }
            if (game_image < 0) {
                notify_and_log(
                    "the console loaded GTA VI at a place the menu cannot work with (0x%lx). Restart the game and send the loader again.",
                    game_image_base + 0x400000);
                value_7 = 18;
                goto LABEL_361;
            }
            LOW32(n) = pid;
            game_memory_map = find_game_memory_map((void *)(uint32)pid, 0x9200000000LL, &vector_4, 0);
            pointer_26 = 0;
            if (game_memory_map) {
                *(uint64 *)s1.m256_f32 = 0;
                read_game_memory((void *)(uint32)pid, 0, &s1, 8);
                if (*(uint64 *)s1.m256_f32 == 0x324C4E454D534242LL) {
                    read_saved_theme_name();
                    notify_and_log("the menu is already loaded (%s). Restart the game to load a new version.",
                                   loaded_version_or_theme_name);
                LABEL_332:
                    value_7 = 15;
                    log_printf("exit %d (log: /data/leonida/logs/loader.log)", 15);
                    return value_7;
                }
            }
            text_14 = &byte_a816a4;
            if (game_memory_map > 0)
                text_14 = ", ctrl page left from an earlier attempt (reused)";
            *(double *)&log_printf_4 = log_printf("pid %d, title %s, build 01.002.001 ok%s", (uint32)pid, ptr_, text_14, log_printf_5);
            firmware_version_6 = get_firmware_version();
            snprintf((char *)&s1, 8u, "%x.%02x", HIGH8(firmware_version_6), BYTE2(firmware_version_6));
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                pointer_7 = ptr_;
                text_15 = "GTA VI 01.002.001, %s, firmware %s: EXPERIMENTAL. Nobody has tried this edition yet.";
                if (!LOW8(ptr_[0].m256_f32[0]))
                    pointer_7 = (Vec256 *)"PPSA not readable";
            } else {
                text_15 = "GTA VI 01.002.001, %s, firmware %s: supported.";
                pointer_7 = ptr_;
            }
            notify_and_log(text_15, pointer_7, &s1, *(double *)&log_printf_4);
            pointer_8 = pointer_26;
            LOW8(pointer_8) = game_memory_map > 0;
            value_8 = n;
            value_10 = value_154;
            text_8 = "?";
            LOW32(p_s1) = 0;
            pointer_26 = pointer_8;
            if ((uint32)n != pid)
                goto LABEL_220;
        } else {
            firmware_version_5 = (uint32)get_firmware_version() < 0x14000000;
            current_game_version_match_count = game_version_match_count;
            if (!firmware_version_5 && game_version_match_count >= 2) {
                if ((uint32)game_version_match_count > 9 ||
                    (*(uint64 *)ptr_[0].m256_f32 = 0, read_game_memory((void *)(uint32)pid, game_image_base + 235781296, ptr_, 8),
                     *(uint64 *)ptr_[0].m256_f32)) {
                    check_game_fingerprint_2 = 1;
                    verify_data_checksum_2 =
                        verify_data_checksum("the script interpreter's handlers", game_image_base + 170754608, 530, 8u, 139, 1);
                    value_22 = verify_data_checksum_2 |
                               verify_data_checksum("class and function tables", game_image_base + 170709960, 650, 0x2000u, -1, 1);
                    if (!(value_22 | verify_data_checksum("constants", game_image_base + 154583296, 62, 0x40000u, -1, 0) |
                          (uint32)engine_checksum_mismatch)) {
                        check_game_code_lock();
                        check_game_fingerprint_2 = 0;
                    }
                    goto LABEL_189;
                }
                current_game_version_match_count = game_version_match_count;
            }
            text_8 = "game is starting";
            if (current_game_version_match_count >= 10)
                text_8 = "the game's code cannot be read (a locked copy?)";
            if (!game_image)
                text_8 = "the console does not say yet where the game is";
            if (value_8 != pid)
                goto LABEL_220;
        }
    LABEL_159:
        LOW32(buf[0]) = 1;
        game_memory = read_game_memory((void *)value_8, (int)game_image_base + 188405232, buf, 4);
        text_8 = "loading screen";
        if (!(LOW32(buf[0]) | game_memory)) {
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory((void *)(uint32)pid, game_image_base + 235781296, ptr_, 8);
            value_16 = LOW32(ptr_[0].m256_f32[0]);
            text_8 = "no character loaded yet";
            if (*(uint64 *)ptr_[0].m256_f32) {
                text_8 = "no character loaded yet";
                if (*(uint64 *)ptr_[0].m256_f32 >= 0x100000u && (*(uint64 *)ptr_[0].m256_f32 & 0xFFFFFF800000000FLL) == 0) {
                    *(uint64 *)ptr_[0].m256_f32 = 0;
                    read_game_memory((void *)(uint32)pid, value_16, ptr_, 8);
                    text_8 = "character not ready";
                    if (*(uint64 *)ptr_[0].m256_f32 >= (uint64)(game_image_base + 0x400000) &&
                        *(uint64 *)ptr_[0].m256_f32 < (uint64)(game_image_base + 0x10000000)) {
                        text_8 = 0;
                        hud_movie_object = find_hud_movie_object();
                        if (!hud_movie_object)
                            text_8 = "HUD not on screen (loading, pause menu or cutscene)";
                    }
                }
            }
        }
        enable_120hz_output();
        if (value_8 == pid && !vipatch_unsafe_mask) {
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory((void *)value_8, game_image_base + 235781296, ptr_, 8);
            vipatch_unsafe_mask = 0x80000000;
            if (*(uint64 *)ptr_[0].m256_f32 && (*(uint64 *)ptr_[0].m256_f32 & 0xFFFFFF800000000FLL) == 0 &&
                *(uint64 *)ptr_[0].m256_f32 >= 0x100000u) {
                apply_saved_vipatches(64);
                text_11 = "VI-Patches: story mode (or the title screen) loaded: \"(restart)\" patches work from the next start, the rest "
                          "go in with the menu (send the loader"
                          " before you load story mode)";
                if ((vipatch_config_mask & 0x1FC7BF) == 0)
                    goto LABEL_219;
            } else {
                value_17 = value_9;
                value_18 = value_10;
                value_19 = value_8;
                value_20 = value_159;
                value_21 = 2082815;
                if (!value_159)
                    value_21 = 2047;
                apply_saved_vipatches(value_21);
                value_40 = value_20 == 0;
                value_8 = value_19;
                value_10 = value_18;
                value_9 = value_17;
                if (!value_40)
                    goto LABEL_219;
                text_11 = "VI-Patches: the game was already running: \"(restart)\" patches wait for the next start";
                value_159 = 0;
                if ((*(uint16 *)((uint8 *)&vipatch_config_mask + 1) & 0x1FC0) == 0)
                    goto LABEL_219;
            }
            log_line(text_11);
        }
    LABEL_219:
        if (text_8)
            goto LABEL_220;
        LOW32(p_s1) = (uint32)p_s1 + 1;
        if ((int)p_s1 < 3 * (value_10 != 0) + 2) {
        LABEL_227:
            if (is_ps5debug_broken == 1)
                goto LABEL_615;
            if (pid < 0 && (vipatch_config_mask & 0x4000000) != 0) {
                value_24 = 100;
                do {
                    if ((int)find_game_process_id(0) >= 0)
                        break;
                    usleep(0x4E20u);
                    --value_24;
                } while (value_24);
            } else {
                sleep(2u);
            }
            value_9 += 2;
            continue;
        }
        break;
    }
    unmap_unused_image_gap(2);
    is_hud_search_logged = 1;
    find_hud_movie_object();
    is_hud_search_logged = 0;
    log_printf_6 = log_printf("in story mode: hud 0x%lx (%u children)", hud_movie_object, hud_movie_child_count);
    process_ucred_field = get_process_ucred_field((uint32)pid);
    kernel_root_vnode = read_kernel_root_vnode();
    text_22 = "sandboxed (menu.log may not open)";
    if (process_ucred_field == kernel_root_vnode)
        text_22 = "not sandboxed";
    log_printf_7 = log_printf("game root dir 0x%lx, system root 0x%lx: %s", process_ucred_field, kernel_root_vnode, text_22, log_printf_6);
    value_153 = (((uint8)is_game_code_locked ^ 1) << 7) + 128;
    if (loader_startup_descriptor < 0) {
        value_36 = open("/data/leonida/run/install.lock", 514, 438, log_printf_7);
        loader_startup_descriptor = value_36;
        if (value_36 < 0) {
            pointer_12 = __error();
            text_27 = strerror(*pointer_12);
            log_printf("install lock: no file (%s), going on without it", text_27);
        } else {
            if (!flock(value_36, 6))
                goto LABEL_315;
            value_37 = 0;
            if (*__error() == 35) {
                log_printf("install lock: GoodLoader is working in the game, waiting for it");
                usleep(0x186A0u);
                if (!flock(loader_startup_descriptor, 6))
                    goto LABEL_315;
                value_37 = 100;
                while (*__error() == 35 && value_37 < 0x4E20) {
                    usleep(0x186A0u);
                    value_37 += 100;
                    if (!flock(loader_startup_descriptor, 6))
                        goto LABEL_315;
                }
            }
            if (*__error() == 35) {
                text_29 = "still taken";
            } else {
                pointer_13 = __error();
                text_29 = strerror(*pointer_13);
            }
            log_printf("install lock: %s after %d ms, going on", text_29, value_37);
            if (loader_startup_descriptor >= 0)
                close(loader_startup_descriptor);
            loader_startup_descriptor = -1;
        }
    }
LABEL_315:
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory((void *)(uint32)pid, game_image_base + 176072576, ptr_, 8);
    value_32 = *(uint64 *)ptr_[0].m256_f32;
    if (!is_ps5debug_broken) {
        value_35 = 0;
        do {
            if (value_32 < game_image_base + 154583040)
                break;
            if (value_32 >= game_image_base + 247234560)
                break;
            if ((uint32)read_game_memory((void *)(uint32)pid, value_32, ptr_, 9))
                break;
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x52565750E5894855LL | LOW8(ptr_[0].m256_f32[2]) ^ 0x51LL)
                break;
            usleep(0xC350u);
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory((void *)(uint32)pid, game_image_base + 176072576, ptr_, 8);
            value_32 = *(uint64 *)ptr_[0].m256_f32;
            if (value_35 > 0x62)
                break;
            ++value_35;
        } while ((is_ps5debug_broken & 1) == 0);
    }
    log_printf_8 = 0.0;
    memset(ptr_, 0, 33);
    game_memory_map_2 = find_game_memory_map((void *)(uint32)pid, value_32, &s1, ptr_);
    if (!value_32 || (is_ps5debug_broken & 1) != 0) {
        notify_and_log("pad input slot holds 0x%lx (broken by another mod?). Restart the game.", value_32);
        goto LABEL_334;
    }
    game_memory_map_3 = game_memory_map_2;
    if (value_32 >= game_image_base + 154583040 && value_32 < game_image_base + 247234560 &&
        !(uint32)read_game_memory((void *)(uint32)pid, value_32, buf, 9) &&
        !(*(uint64 *)&buf[0] ^ 0x52565750E5894855LL | BYTE8(buf[0]) ^ 0x51LL)) {
        notify_and_log("another mod loader is busy in the game. Send the loader again in a moment.", 0.0);
        goto LABEL_334;
    }
    if (game_memory_map_3 < 0) {
        value_33 = 0;
        value_34 = 0;
    } else if (!game_memory_map_3 || (value_33 = 0, value_34 = 0, !strstr((char *)ptr_, "libScePad"))) {
        log_printf_8 = log_printf("another mod hooks the controller (0x%lx: Web Trainer, basic-menu?). Leonida chains after it.", value_32);
        value_34 = 1;
        value_33 = 1;
    }
    pointer_9 = (Vec256 *)"map unknown";
    value_155 = 0;
    if (game_memory_map_3 > 0)
        pointer_9 = ptr_;
    log_printf("pad slot 0x%lx (%s)", value_32, pointer_9, log_printf_8);
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory((void *)(uint32)pid, game_image_base + 174895088, ptr_, 8);
    text_25 = *(char **)ptr_[0].m256_f32;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    text_26 = (char *)&data_1b53b30 + game_image_base;
    read_game_memory((void *)(uint32)pid, game_image_base + 176027040, ptr_, 8);
    log_printf_9 = log_printf("OnAcquire slot 0x%lx (expected 0x%lx), ImageCreator slot 0x%lx (expected 0x%lx)", text_25, text_26,
                              *(uint64 *)ptr_[0].m256_f32, game_image_base + 151981072);
    if (text_25 != (char *)&data_1b53b30 + game_image_base) {
        notify_and_log("conflict with another mod at GFx OnAcquire 0x%lx (holds 0x%lx). Menu cannot draw: close the other menu/patch.",
                       game_image_base + 174895088, text_25);
        goto LABEL_374;
    }
    pointer_10 = fopen("/data/leonida/config/dbg_skip.txt", "rb");
    if (pointer_10) {
        pointer_11 = pointer_10;
        *(uint128 *)ptr_[0].m256_f32 = 0u;
        fread(ptr_, 1u, 0xFu, pointer_10);
        fclose(pointer_11);
        value_155 = strtol((char *)ptr_, 0, 0);
        log_printf_9 = log_printf("dbg_skip.txt: %d (1 underwater hooks, 2 FPS sites, 4 ImageCreator hook) left out", value_155);
    }
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory((void *)(uint32)pid, game_image_base + 176027040, ptr_, 8);
    value_38 = *(uint64 *)ptr_[0].m256_f32 == game_image_base + 151981072 && (value_155 & 4) == 0;
    if (!value_38) {
        ++value_34;
        log_printf_9 = log_printf("conflict with another mod at ImageCreator 0x%lx: menu blur off.", game_image_base + 176027040);
    }
    apply_saved_vipatches(0x200000);
    LOW8(p_s1) = value_38;
    if (is_game_code_locked) {
        if (is_ps5debug_broken != 1) {
            hook_location_6 = 0;
            text_63 = &byte_a816a4;
            goto LABEL_404;
        }
    LABEL_403:
        notify_and_log("lost the connection to ps5debug. Nothing was changed; restart ps5debug and try again.", log_printf_9);
    LABEL_616:
        value_7 = 13;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 13);
        return value_7;
    }
    BYTE4(buf[0]) = 0;
    LOW32(buf[0]) = 0;
    read_game_memory((void *)(uint32)pid, game_image_base + 117948923, buf, 5);
    current_game_image_base = game_image_base;
    value_39 = game_image_base + *(int *)((char *)buf + 1) + 117948928;
    if (value_39 == game_image_base + 4198480 && LOW8(buf[0]) == 232) {
        text_28 = 0;
        hook_location_6 = game_image_base + 117948923;
        goto LABEL_397;
    }
    if (LOW8(buf[0]) == 232) {
        LOW8(ptr_[0].m256_f32[2]) = 0;
        *(uint64 *)ptr_[0].m256_f32 = 0;
        read_game_memory((void *)(uint32)pid, game_image_base + *(uint32 *)((char *)buf + 1) + 117948928, ptr_, 9);
        current_game_image_base = game_image_base;
        text_28 = "call redirected by unknown mod";
        hook_location_6 = 0;
        value_40 = (*(uint64 *)ptr_[0].m256_f32 ^ 0x5F0000003915FF57LL | LOW8(ptr_[0].m256_f32[2]) ^ 0xE9LL) == 0;
        text_31 = "old Leonida hook, restart the game";
    } else {
        if (LOW8(buf[0]) != 233) {
            text_28 = "code changed by unknown mod";
            hook_location_6 = 0;
            goto LABEL_397;
        }
        LOW8(ptr_[0].m256_f32[1]) = 0;
        ptr_[0].m256_f32[0] = 0.0;
        read_game_memory((void *)(uint32)pid, game_image_base + *(uint32 *)((char *)buf + 1) + 117948928, ptr_, 5);
        current_game_image_base = game_image_base;
        if (LOW8(ptr_[0].m256_f32[0]) == 0xE8 && value_39 + *(int *)((char *)ptr_[0].m256_f32 + 1) + 5 == game_image_base + 4198480) {
            text_30 = "another mod's detour";
            hook_location_6 = value_39;
            if (value_39 == game_image_base + 154572800)
                text_30 = "VI-Patch \"No clothing\"";
            text_28 = 0;
            text_63 = text_30;
            goto LABEL_397;
        }
        text_31 = "VI-Patch \"No clothing\"";
        text_28 = "unknown detour";
        hook_location_6 = 0;
        value_40 = value_39 == game_image_base + 154572800;
    }
    if (value_40)
        text_28 = text_31;
LABEL_397:
    value_41 = current_game_image_base + 117948923;
    if (text_28) {
        log_printf_9 = log_printf("PPID site 0x%lx: %02x %02x %02x %02x %02x -> 0x%lx (%s)", value_41, LOW8(buf[0]), BYTE1(buf[0]),
                                  BYTE2(buf[0]), BYTE3(buf[0]), BYTE4(buf[0]), value_39, text_28);
        if (is_ps5debug_broken)
            goto LABEL_403;
        value_159 = value_34 + 1;
        log_printf_9 = log_printf("OPTIONS WILL DO NOTHING (the menu only shows): the game code at 0x%lx is changed (%s). Use the original "
                                  "01.002.001 game without other patches/backp"
                                  "ort changes there.",
                                  game_image_base + 117948923, text_28);
        text_32 = text_63;
    } else {
        text_33 = "original";
        if (*text_63)
            text_33 = text_63;
        log_printf_9 = log_printf("PPID site 0x%lx: %02x %02x %02x %02x %02x -> 0x%lx (%s)", value_41, LOW8(buf[0]), BYTE1(buf[0]),
                                  BYTE2(buf[0]), BYTE3(buf[0]), BYTE4(buf[0]), value_39, text_33);
        if (is_ps5debug_broken)
            goto LABEL_403;
    LABEL_404:
        text_32 = text_63;
        if (*text_63) {
            value_159 = value_34 + 1;
            log_printf_9 = log_printf("script hook chained into %s.", text_63);
        } else {
            value_159 = value_34;
        }
    }
    value_42 = &data_e1bab8 - (uint8 *)data_b4d1c0;
    if ((uint64)(&data_e1bab8 - (uint8 *)data_b4d1c0) < 0x40)
        goto LABEL_442;
    if (LOW8(data_b4d1c0[1]) != 2)
        goto LABEL_442;
    if (HIGH16(data_b4d1c0[13]) != 56)
        goto LABEL_442;
    if (HIGH16(data_b4d1c0[14]) != 64)
        goto LABEL_442;
    value_43 = LOW16(data_b4d1c0[14]);
    value_44 = *(uint64 *)&data_b4d1c0[8];
    value_154 = value_43;
    n = value_44;
    if (value_43 == 0 || value_44 > &data_e1bab8 - (uint8 *)data_b4d1c0)
        goto LABEL_442;
    value_157 = *(uint64 *)&data_b4d1c0[10];
    if (56 * value_154 > value_42 - n || value_157 > value_42)
        goto LABEL_442;
    pointer_25 = (Vec256 *)LOW16(data_b4d1c0[15]);
    if ((uint32)((uint32)pointer_25 << 6) > value_42 - value_157)
        goto LABEL_442;
    text_63 = text_32;
    value_45 = 0;
    value_46 = 0;
    text_34 = (char *)data_b4d1c0 + n;
    text_35 = (char *)&data_b4d1c0[10] + n;
    do {
        if (*(uint32 *)((char *)data_b4d1c0 + n + value_46) == 1) {
            value_47 = *(uint64 *)&text_35[value_46 - 8];
            value_48 = *(uint64 *)&text_35[value_46];
            if (value_47 > value_48)
                goto LABEL_442;
            if (value_42 < *(uint64 *)&text_35[value_46 - 32])
                goto LABEL_442;
            if (value_47 > value_42 - *(uint64 *)&text_35[value_46 - 32])
                goto LABEL_442;
            firmware_version_5 = __CFADD__(*(uint64 *)&text_35[value_46 - 24], value_48);
            value_49 = *(uint64 *)&text_35[value_46 - 24] + value_48;
            if (firmware_version_5)
                goto LABEL_442;
            if (value_49 > value_45)
                value_45 = value_49;
        }
        value_46 += 56;
    } while (56 * value_154 != value_46);
    compute_sha256(data_b4d1c0, &data_e1bab8 - (uint8 *)data_b4d1c0, &vector_6);
    value_50 = 3;
    value_51 = -1640531527;
    pointer_14 = &vector_4;
    do {
        value_52 = value_50;
        value_50 += 5;
        value_53 = value_51 ^ startup_data_b00cb0[value_52 & 0xF];
        value_51 -= 1640531527;
        LOW32(pointer_14->m256_f32[0]) = value_53 ^ 0x7369676E;
        pointer_14 = (Vec256 *)((char *)pointer_14 + 4);
    } while (value_50 != 83);
    decode_hidden_32_bytes(buffer_2);
    value_54 = 0;
    for (j = 0; j != 64; ++j) {
        value_55 = *((uint8 *)vector_4.m256_f32 + j) ^ startup_data_aeff80[j];
        value_56 = value_54 | value_55;
        value_54 = value_56;
    }
    if (value_56) {
        verify_signed_digest_2 = ((int64 (*)())verify_signed_digest)(&vector_4, &vector_6, buffer_2, &vector_4);
        LOW8(verify_signed_digest_2) = verify_signed_digest_2 == 1;
        LOW32(value_156) = verify_signed_digest_2;
    } else {
        LOW32(value_156) = 0;
    }
    menu_seal_record = read_menu_seal_record(buf);
    value_57 = 0;
    value_158 = 0;
    if (!menu_seal_record) {
        verify_menu_seal_record_2 = verify_menu_seal_record(buf, value_45);
        LOW8(verify_menu_seal_record_2) = (uint32)verify_menu_seal_record_2 == 0;
        value_158 = verify_menu_seal_record_2;
    }
    for (k = 0; k != 32; ++k) {
        value_58 = *((uint8 *)vector_6.m256_f32 + k) ^ startup_data_aeffc0[k];
        value_57 |= value_58;
    }
    for (m = 0; m != 56; ++m)
        buffer_3[m] = startup_data_36871c0[m];
    if (*(uint32 *)buffer_3 == 1195463756) {
        value_59 = 0;
        for (ii = 0; ii != 32; ++ii) {
            value_60 = *((uint8 *)vector_6.m256_f32 + ii) ^ buffer_3[ii + 24];
            value_61 = value_59 | value_60;
            value_59 = value_61;
        }
        value_57 |= value_61;
    }
    if (((uint8)value_156 ^ 1) + 2 * ((uint8)value_158 ^ 1) + 4 * (value_57 != 0)) {
    LABEL_442:
        notify_and_log("Loader error E-31: download Leonida again from the official link.", log_printf_9);
    LABEL_443:
        value_7 = 6;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 6);
        return value_7;
    }
    value_62 = 0;
    value_63 = value_154;
    value_150 = 0;
    do {
        if (*(uint32 *)text_34 == 1 && *((uint64 *)text_34 + 2) + *((uint64 *)text_34 + 5) > value_62)
            value_62 = *((uint64 *)text_34 + 2) + *((uint64 *)text_34 + 5);
        text_34 += 56;
        --value_63;
    } while (value_63);
    value_64 = (value_62 + 0x3FFF) & 0xFFFFC000;
    if (pointer_25) {
        text_36 = (char *)data_b4d1c0 + value_157;
        for (jj = 0; jj != pointer_25; jj = (Vec256 *)((char *)jj + 1)) {
            value_65 = *(uint32 *)&text_36[64 * (uint64)jj + 4];
            value_66 = *(uint64 *)&text_36[64 * (uint64)jj + 24];
            value_67 = *(uint64 *)&text_36[64 * (uint64)jj + 32];
            if (value_65 == 4) {
                for (kk = value_66 + value_67; value_66 < kk; value_66 += 24LL) {
                    if (*(uint32 *)((char *)&data_b4d1c0[2] + value_66) != 8 ||
                        *(uint64 *)((char *)data_b4d1c0 + value_66) + 8LL > (uint64)value_64) {
                        notify_and_log("menu image has an unsupported relocation (rebuild the menu).", log_printf_9);
                        goto LABEL_443;
                    }
                }
            } else if (value_65 == 19 && value_67 >= 8) {
                text_37 = (char *)data_b4d1c0 + value_66;
                value_68 = 8;
                value_69 = 0;
                value_70 = 0;
                do {
                    value_71 = *(uint64 *)&text_37[value_70];
                    value_70 = value_68;
                    if ((value_71 & 1) != 0) {
                        value_72 = value_69 + 8;
                        for (mm = 1; mm != 64; ++mm) {
                            if (_bittest64(&value_71, mm) && value_72 > value_64)
                                goto LABEL_473;
                            value_72 += 8LL;
                        }
                        value_69 += 504;
                    } else {
                        value_69 = value_71 + 8;
                        if (value_71 + 8 > (uint64)value_64) {
                        LABEL_473:
                            notify_and_log("menu image has a bad packed relocation (rebuild the menu).", log_printf_9);
                            goto LABEL_443;
                        }
                    }
                    value_68 = value_70 + 8;
                } while (value_70 + 8 <= value_67);
            }
        }
    }
    if (value_64 >= 0x1000001) {
        notify_and_log("menu image 0x%x is larger than 0x%x (rebuild the menu smaller).", value_64, 0x1000000);
        goto LABEL_443;
    }
    game_symbol = resolve_game_symbol("1jfXLRVzisc");
    symbol_4 = resolve_game_symbol("ejekcaNQNq0");
    game_symbol_6 = resolve_game_symbol("-o5uEDpN+oY");
    game_symbol_7 = game_symbol;
    if (!game_symbol) {
        notify_and_log("could not resolve libkernel in the game (sceKernelUsleep).", log_printf_9);
        goto LABEL_616;
    }
    if (game_symbol_6 == 0 || symbol_4 == 0)
        log_line("warn: no console clock functions - Time menu sync hidden");
    nid = resolve_nid_in_process((uint32)pid, 1, "1G3lF1Gg1k8");
    if (!nid)
        nid = resolve_nid_in_process((uint32)pid, 8193, "1G3lF1Gg1k8");
    *(uint64 *)&wide_11 = nid;
    *(uint32 *)buffer_6 = nid == 0;
    nid_2 = resolve_nid_in_process((uint32)pid, 1, "4wSze92BhLI");
    if (!nid_2)
        nid_2 = resolve_nid_in_process((uint32)pid, 8193, "4wSze92BhLI");
    *((uint64 *)&wide_11 + 1) = nid_2;
    *(uint32 *)buffer_6 += nid_2 == 0;
    nid_3 = resolve_nid_in_process((uint32)pid, 1, "UK2Tl2DWUns");
    if (!nid_3)
        nid_3 = resolve_nid_in_process((uint32)pid, 8193, "UK2Tl2DWUns");
    *(uint64 *)nid_11 = nid_3;
    *(uint32 *)buffer_6 += nid_3 == 0;
    nid_4 = resolve_nid_in_process((uint32)pid, 1, "1-LFLmRFxxM");
    if (!nid_4)
        nid_4 = resolve_nid_in_process((uint32)pid, 8193, "1-LFLmRFxxM");
    *(uint64 *)&nid_11[8] = nid_4;
    *(uint32 *)buffer_6 += nid_4 == 0;
    nid_5 = resolve_nid_in_process((uint32)pid, 1, "52NcYU9+lEo");
    if (!nid_5)
        nid_5 = resolve_nid_in_process((uint32)pid, 8193, "52NcYU9+lEo");
    *(uint64 *)&nid_11[16] = nid_5;
    *(uint32 *)buffer_6 += nid_5 == 0;
    nid_6 = resolve_nid_in_process((uint32)pid, 1, "oib76F-12fk");
    if (!nid_6)
        nid_6 = resolve_nid_in_process((uint32)pid, 8193, "oib76F-12fk");
    *(uint64 *)&nid_12 = nid_6;
    *(uint32 *)buffer_6 += nid_6 == 0;
    nid_7 = resolve_nid_in_process((uint32)pid, 1, "Cg4srZ6TKbU");
    if (!nid_7)
        nid_7 = resolve_nid_in_process((uint32)pid, 8193, "Cg4srZ6TKbU");
    *((uint64 *)&nid_12 + 1) = nid_7;
    *(uint32 *)buffer_6 += nid_7 == 0;
    pthread_mutex_lock(&mutex);
    value_149 = 0;
    dynlib_handle = ((int64 (*)())find_dynlib_handle_by_name)((uint32)pid, "libScePad.sprx", &value_149, log_printf_9);
    if (dynlib_handle == 0 && value_149 != 0) {
        nid_8 = resolve_nid_in_process((uint32)pid, value_149, "q1cHNfGycLI");
        pthread_mutex_unlock(&mutex);
        text_38 = &byte_a816a4;
        nid_13 = nid_8;
        if (!nid_8)
            text_38 = " - taps shorter than a frame stay unseen";
    } else {
        pthread_mutex_unlock(&mutex);
        text_38 = " - taps shorter than a frame stay unseen";
        nid_13 = 0;
    }
    log_printf("scePadRead in game: 0x%lx%s", nid_13, text_38);
    game_symbol_9 = resolve_game_symbol("kc+LEEIYakc");
    game_symbol_8 = resolve_game_symbol("UqDGjXA5yUM");
    log_printf("libkernel in game: usleep 0x%lx gettimeofday 0x%lx utc2local 0x%lx open 0x%lx write 0x%lx (%d log fns missing)",
               game_symbol_7, symbol_4, game_symbol_6, (uint64)wide_11, *((uint64 *)&wide_11 + 1), *(uint32 *)buffer_6);
    *(uint64 *)&log_printf_4 = 0;
    memset(ptr_, 0, 33);
    value_147 = 0x9200400000LL;
    game_memory_map_4 = find_game_memory_map((void *)(uint32)pid, 0x9200400000LL, 0, ptr_);
    *(uint64 *)s1.m256_f32 = 0;
    read_game_memory((void *)(uint32)pid, 0, &s1, 8);
    if (*(uint64 *)s1.m256_f32 == 0x324C4E454D534242LL ||
        game_memory_map_4 > 0 && *(uint64 *)ptr_[0].m256_f32 ^ 0x4D6164696E6F654CLL | LOW32(ptr_[0].m256_f32[2]) ^ 0x756E65LL) {
        read_saved_theme_name();
        notify_and_log("the menu is already loaded or loading (%s). Restart the game to load a new version.", loaded_version_or_theme_name);
        goto LABEL_332;
    }
    LOW32(value_148) = value_64 + 0x8000;
    menu_system_memory_size = value_64 + 0x8000;
    if (game_symbol_8 == 0 || game_symbol_9 == 0) {
        text_39 = "sceKernelMapNamedSystemFlexibleMemory";
        menu_install_stage = 1;
        if (game_symbol_9)
            text_39 = "munmap";
        *(double *)&log_printf_4 = log_printf("system memory: this firmware has no %s", text_39, 0.0);
    }
    counter_file = read_counter_file("/data/leonida/config/sysmem.applying");
    value_73 = value_64 >= 0x200001;
    if (counter_file) {
        text_40 = ": the old way";
        if (value_64 >= 0x200001)
            text_40 = &byte_a816a4;
        value_73 = 0;
        *(double *)&log_printf_4 = log_printf(
            "system memory: the game closed the last time the menu went in this way (%d in a row, /data/leonida/config/sysmem.applying)%s",
            counter_file, text_40, *(double *)&log_printf_4);
        if (value_64 >= 0x200001) {
            notify_and_log("the game closed the last time the menu was loading. If it happens again: send /data/leonida/logs/loader.log to "
                           "the Discord.",
                           *(double *)&log_printf_4);
            value_73 = 1;
        }
    }
    current_menu_install_stage = (uint32)menu_install_stage;
    value_74 = is_game_code_locked | value_73;
    if (menu_install_stage || !(value_74 & 1 | (counter_file == 0))) {
        if ((value_74 & 1) != 0) {
        LABEL_516:
            LOW32(current_menu_install_stage) = current_menu_install_stage - 1;
            if ((uint32)current_menu_install_stage <= 5) {
                current_menu_install_stage = (uint32)current_menu_install_stage;
            LABEL_518:
                text_41 = startup_pointer_a36f80[current_menu_install_stage];
            LABEL_648:
                notify_and_log("%s", text_41);
                goto LABEL_649;
            }
        LABEL_647:
            text_41 = "the console has no memory for the menu right now. Restart the console and send the loader in story mode.";
            goto LABEL_648;
        }
        value_77 = (int64)pointer_26;
        if (pointer_26)
            value_77 = 0x9200000000LL;
        LOW8(current_menu_install_stage) = pointer_26 != 0;
        current_menu_install_stage_2 = current_menu_install_stage;
        game_memory_10 = value_77;
    LABEL_527:
        value_78 = 0x200000;
        if ((uint32)value_148 < 0x200000)
            value_78 = value_148;
        menu_system_memory_size = value_78;
        game_memory_2 = allocate_game_memory(pid, 0x4000, 0x4000);
        game_memory_11 = game_memory_2;
        if (game_memory_2 < 0x4000 || (game_memory_2 & 0xFFFFFF0000003FFFLL) != 0) {
            LOW8(game_memory_2) = 1;
            game_symbol_9 = 0;
            current_menu_code_memory_2 = 0;
            LOW32(pointer_26) = game_memory_2;
            if (game_memory_11 < 0x4000)
                goto LABEL_563;
        } else {
            game_memory_3 = allocate_game_memory(pid, 0x8000, 0x10000);
            current_menu_code_memory_2 = game_memory_3;
            LOW8(game_memory_3) = 1;
            game_symbol_9 = 0;
            LOW32(pointer_26) = game_memory_3;
        }
        goto LABEL_532;
    }
    check_free_system_memory_2 = check_free_system_memory((uint32)menu_system_memory_size);
    if ((value_74 & (check_free_system_memory_2 == 0)) == 1) {
        LOW32(current_menu_install_stage) = menu_install_stage;
        goto LABEL_516;
    }
    value_76 = 0x9200000000LL;
    if (!pointer_26)
        value_76 = 0;
    LOW8(value_75) = pointer_26 != 0;
    current_menu_install_stage_2 = value_75;
    game_memory_10 = value_76;
    if (!check_free_system_memory_2)
        goto LABEL_527;
    long_368a8d8 = value_32;
    rollback_pending_value = game_symbol_8;
    rollback_memory_size = menu_system_memory_size;
    increment_counter_file("/data/leonida/config/sysmem.applying");
    if ((uint32)prepare_one_shot_call(value_32)) {
        game_symbol_9 = 0;
        current_menu_code_memory_2 = 0;
        game_memory_11 = 0;
    } else {
        value_81 = 0x4000;
        if (is_game_code_locked)
            value_81 = 2415919104LL;
        menu_control_memory = allocate_game_system_memory(game_symbol_9, game_symbol_8, value_81, 0x4000);
        game_memory_11 = menu_control_memory;
        if (menu_control_memory) {
            menu_code_memory = allocate_game_system_memory(game_symbol_9, game_symbol_8, value_81 + 0x4000, 0x10000);
            current_menu_code_memory_2 = menu_code_memory;
            if (!menu_code_memory || pointer_26)
                game_system_memory = game_memory_10;
            else
                game_system_memory = allocate_game_system_memory(game_symbol_9, game_symbol_8, 0x9200000000LL, 0x4000);
        } else {
            game_system_memory = game_memory_10;
            current_menu_code_memory_2 = 0;
        }
        current_game_system_memory = game_system_memory;
        if (game_system_memory == 0x9200000000LL) {
            game_symbol_9 = allocate_game_system_memory(game_symbol_9, game_symbol_8, 0x9200400000LL, (uint32)rollback_memory_size);
            menu_image_address = game_symbol_9;
        } else {
            game_symbol_9 = 0;
        }
        if (game_symbol_9 || (is_ps5debug_broken & 1) != 0) {
            game_memory_10 = current_game_system_memory;
        } else {
            game_symbol_2 = game_symbol_8;
            release_game_system_memory(game_symbol_8, game_memory_11, 0x4000);
            release_game_system_memory(game_symbol_2, current_menu_code_memory_2, 0x10000);
            if (!pointer_26)
                release_game_system_memory(game_symbol_8, current_game_system_memory, 0x4000);
            menu_code_memory = 0;
            menu_control_memory = 0;
            current_menu_code_memory_2 = 0;
            game_memory_11 = 0;
        }
        remove_one_shot_call();
    }
    game_process_id_2 = find_game_process_id(0);
    if (game_process_id_2 != -2 && game_process_id_2 != pid)
        goto LABEL_613;
    remove("/data/leonida/config/sysmem.applying");
    if (is_ps5debug_broken == 1) {
        roll_back_game_changes();
        game_process_id_3 = find_game_process_id(0);
        value_82 = pid;
        game_process_id_4 = game_process_id_3;
        *(double *)&log_printf_4 =
            log_printf("the step that failed: lost the connection to ps5debug. Restart ps5debug and try again.", *(double *)&log_printf_4);
        if (game_process_id_4 == -2 || game_process_id_4 == value_82)
            goto LABEL_615;
    LABEL_613:
        notify_and_log("the game was closed while the menu was loading. Start the game and send the loader in story mode.",
                       *(double *)&log_printf_4);
        value_7 = 1;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 1);
        return value_7;
    }
    if (!game_symbol_9) {
        if ((menu_install_stage == 4) | value_74 & 1) {
            roll_back_game_changes();
            game_process_id_10 = find_game_process_id(0);
            value_89 = menu_install_stage - 1;
            if (game_process_id_10 != -2 && game_process_id_10 != pid) {
                if (value_89 > 5)
                    text_45 = "the console has no memory for the menu right now. Restart the console and send the loader in story mode.";
                else
                    text_45 = startup_pointer_a36f80[value_89];
                *(double *)&log_printf_4 = log_printf("the step that failed: %s", text_45);
                goto LABEL_613;
            }
            if (value_89 <= 5) {
                current_menu_install_stage = value_89;
                goto LABEL_518;
            }
            goto LABEL_647;
        }
        rollback_pending_value = 0;
        goto LABEL_527;
    }
    LOW32(pointer_26) = 0;
    if (game_memory_11 < 0x4000) {
    LABEL_563:
        game_memory_4 = game_memory_11;
        value_80 = 0;
        value_79 = 0;
        goto LABEL_564;
    }
LABEL_532:
    value_79 = 1;
    game_memory_4 = game_memory_11 & 0xFFFFFF0000003FFFLL;
    value_80 = 0;
    if (!(((game_memory_11 & 0xFFFFFF0000003FFFLL) != 0 || game_memory_11 == 0x4000) |
          ((uint8)current_menu_install_stage_2 | (uint8)value_33) & 1) &&
        (is_game_code_locked & 1) == 0) {
        s1.m256_f32[0] = 0.0;
        memset(ptr_, 0, 33);
        pointer_15 = (Vec256 *)"unmapped?";
        if ((int)find_game_memory_map((void *)(uint32)pid, 0x4000, &s1, ptr_) > 0)
            pointer_15 = ptr_;
        game_memory_4 = 0;
        *(double *)&log_printf_4 = log_printf("low gap taken by the game: 0x4000 is %s (prot %d), T 0x%lx ext 0x%lx", pointer_15,
                                              LOW32(s1.m256_f32[0]), game_memory_11, current_menu_code_memory_2, 0.0);
        value_80 = 1;
        value_79 = 1;
        current_menu_install_stage_2 = 0;
    }
LABEL_564:
    current_menu_code_memory = 0;
    game_memory_5 = 0;
    if (!game_memory_4)
        game_memory_5 = game_memory_11;
    if (!value_79)
        game_memory_5 = 0;
    menu_control_memory = game_memory_5;
    if (current_menu_code_memory_2 >= 0x4000 && (current_menu_code_memory_2 & 0xFFFFFF0000003FFFLL) == 0)
        current_menu_code_memory = current_menu_code_memory_2;
    menu_code_memory = current_menu_code_memory;
    if (rollback_pending_value) {
        menu_image_address = game_symbol_9;
        rollback_memory_size = menu_system_memory_size;
    }
    if ((game_memory_5 == 0) | value_80 & 1 |
        (current_menu_code_memory_2 < 0x4000 || (current_menu_code_memory_2 & 0xFFFFFF0000003FFFLL) != 0)) {
        *(double *)&log_printf_4 = log_printf("T 0x%lx ext 0x%lx", game_memory_11, current_menu_code_memory_2);
        current_is_ps5debug_broken_2 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_5 = find_game_process_id(0);
        LOW8(value_83) = game_process_id_5 != pid && game_process_id_5 != -2;
        value_84 = current_is_ps5debug_broken_2 | value_83;
        if (value_80) {
            if ((value_84 & 1) != 0)
                *(double *)&log_printf_4 = log_printf("the step that failed: the game's low memory is taken this session (the menu would "
                                                      "freeze the game). Restart the game and send the loader again.",
                                                      *(double *)&log_printf_4);
            if ((uint8)value_83)
                goto LABEL_613;
            if ((current_is_ps5debug_broken_2 & 1) == 0) {
                notify_and_log("the game's low memory is taken this session (the menu would freeze the game). Restart the game and send "
                               "the loader again.",
                               *(double *)&log_printf_4);
            LABEL_649:
                value_7 = 3;
                log_printf("exit %d (log: /data/leonida/logs/loader.log)", 3);
                return value_7;
            }
            goto LABEL_615;
        }
    LABEL_610:
        if ((value_84 & 1) != 0)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: out of game memory (ps5debug alloc failed). Restart the game and send the loader in story mode.",
                *(double *)&log_printf_4);
        if ((uint8)value_83)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_2 & 1) == 0) {
            notify_and_log("out of game memory (ps5debug alloc failed). Restart the game and send the loader in story mode.",
                           *(double *)&log_printf_4);
            goto LABEL_649;
        }
    LABEL_615:
        notify_and_log("lost the connection to ps5debug. Restart ps5debug and try again.", *(double *)&log_printf_4);
        goto LABEL_616;
    }
    game_memory_6 = game_memory_11;
    ptr_[0].m256_f32[0] = 0.0;
    if ((uint32)set_game_memory_protection(pid, game_memory_11, 0x4000u, 7u) ||
        (game_memory_6 = game_memory_11, (int)find_game_memory_map((void *)(uint32)pid, game_memory_11, ptr_, 0) > 0) &&
            (LOW8(ptr_[0].m256_f32[0]) & 4) == 0) {
        current_is_ps5debug_broken_3 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_6 = find_game_process_id(0);
        value_85 = game_process_id_6 != pid && game_process_id_6 != -2;
        if (current_is_ps5debug_broken_3 & 1 | value_85)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: could not make the menu code executable (ps5debug PROTECT failed).", *(double *)&log_printf_4);
        text_42 = "could not make the menu code executable (ps5debug PROTECT failed).";
        text_43 = "the game was closed while the menu was loading. Start the game and send the loader in story mode.";
        if ((current_is_ps5debug_broken_3 & 1) != 0)
            text_42 = "lost the connection to ps5debug. Restart ps5debug and try again.";
        current_is_ps5debug_broken_4 = current_is_ps5debug_broken_3;
        value_7 = 1;
        if (!value_85) {
            text_43 = text_42;
            value_7 = 14 - (current_is_ps5debug_broken_4 & 1);
        }
        notify_and_log(text_43, game_memory_6, 14 - (current_is_ps5debug_broken_4 & 1u), *(double *)&log_printf_4);
        goto LABEL_361;
    }
    if ((uint8)pointer_26) {
        value_86 = value_147;
        game_memory_7 = allocate_game_memory(pid, value_147, menu_system_memory_size);
        game_symbol_9 = value_86;
        if (game_memory_7 != value_86) {
            if (game_memory_7 >= 0x4000 && (game_memory_7 & 0xFFFFFF0000003FFFLL) == 0)
                free_game_memory(pid, game_memory_7, menu_system_memory_size);
            game_symbol_9 = 0;
            log_printf("image slot 0x%x at 0x%lx, wanted 0x%lx (game memory budget?)", menu_system_memory_size, game_memory_7,
                       0x9200400000LL);
        }
    }
    game_symbol_3 = game_symbol_9;
    menu_image_address = game_symbol_9;
    rollback_memory_size = menu_system_memory_size;
    *(double *)&log_printf_4 = log_printf("IMAGE 0x%lx B 0x%lx slot 0x%x T 0x%lx ext 0x%lx", game_symbol_9, 0, menu_system_memory_size,
                                          game_memory_11, current_menu_code_memory_2);
    if (!game_symbol_3) {
        current_is_ps5debug_broken_2 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_8 = find_game_process_id(0);
        value_83 = (game_process_id_8 != pid) & (uint8)(game_process_id_8 != -2);
        value_84 = current_is_ps5debug_broken_2 | value_83;
        goto LABEL_610;
    }
    if (!game_memory_10)
        game_memory_10 = allocate_game_memory(pid, 0x9200000000LL, 0x4000);
    game_memory_8 = game_memory_10;
    text_44 = " (reused)";
    if (!(uint8)current_menu_install_stage_2)
        text_44 = &byte_a816a4;
    *(double *)&log_printf_4 = log_printf("ctrl 0x%lx%s", game_memory_10, text_44, *(double *)&log_printf_4);
    if (game_memory_8 != 0x9200000000LL) {
        current_is_ps5debug_broken_6 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_9 = find_game_process_id(0);
        value_88 = game_process_id_9 != pid && game_process_id_9 != -2;
        if (current_is_ps5debug_broken_6 & 1 | value_88)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: control page did not land at 0x9200000000 (memory taken by another mod?). Restart the game.",
                *(double *)&log_printf_4);
        if (!value_88) {
            if ((current_is_ps5debug_broken_6 & 1) == 0) {
                notify_and_log("control page did not land at 0x9200000000 (memory taken by another mod?). Restart the game.",
                               *(double *)&log_printf_4);
                value_7 = 4;
                log_printf("exit %d (log: /data/leonida/logs/loader.log)", 4);
                return value_7;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    if (!is_game_code_locked && (game_memory_11 > 0x7F000000 || hook_location_6 && (game_memory_11 - hook_location_6 + 2147483643) >> 32)) {
        current_is_ps5debug_broken_7 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_11 = find_game_process_id(0);
        value_90 = game_process_id_11 != pid && game_process_id_11 != -2;
        if (current_is_ps5debug_broken_7 & 1 | value_90)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: hook memory out of reach (0x%lx). Restart the game.", game_memory_11);
        if (!value_90) {
            if ((current_is_ps5debug_broken_7 & 1) == 0) {
                notify_and_log("hook memory out of reach (0x%lx). Restart the game.", game_memory_11);
                value_7 = 5;
                log_printf("exit %d (log: /data/leonida/logs/loader.log)", 5);
                return value_7;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    current_rollback_memory_size = value_64;
    if (is_game_code_locked)
        current_rollback_memory_size = rollback_memory_size;
    if ((uint32)set_game_memory_protection(pid, game_symbol_9, current_rollback_memory_size, 7u)) {
        current_is_ps5debug_broken_5 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_7 = find_game_process_id(0);
        value_87 = game_process_id_7 != pid && game_process_id_7 != -2;
        if (current_is_ps5debug_broken_5 & 1 | value_87)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: could not make the menu code executable (ps5debug PROTECT failed).", *(double *)&log_printf_4);
        if (!value_87) {
            if ((current_is_ps5debug_broken_5 & 1) == 0) {
                notify_and_log("could not make the menu code executable (ps5debug PROTECT failed).", *(double *)&log_printf_4);
                value_7 = 14;
                log_printf("exit %d (log: /data/leonida/logs/loader.log)", 14);
                return value_7;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    ptr_[0].m256_f32[0] = 0.0;
    game_memory_map_5 = find_game_memory_map((void *)(uint32)pid, game_symbol_9, ptr_, 0);
    if (!game_memory_map_5 || game_memory_map_5 > 0 && (LOW8(ptr_[0].m256_f32[0]) & 4) == 0) {
        current_is_ps5debug_broken_8 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_12 = find_game_process_id(0);
        value_91 = game_process_id_12 != pid && game_process_id_12 != -2;
        if (current_is_ps5debug_broken_8 & 1 | value_91)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: menu memory is not executable (prot %d). Restart the game.", LOW32(ptr_[0].m256_f32[0]));
        if (value_91) {
            notify_and_log("the game was closed while the menu was loading. Start the game and send the loader in story mode.",
                           *(double *)&log_printf_4);
            value_7 = 1;
        } else if ((current_is_ps5debug_broken_8 & 1) != 0) {
            notify_and_log("lost the connection to ps5debug. Restart ps5debug and try again.", *(double *)&log_printf_4);
            value_7 = 13;
        } else {
            notify_and_log("menu memory is not executable (prot %d). Restart the game.", LOW32(ptr_[0].m256_f32[0]));
            value_7 = 14;
        }
        goto LABEL_361;
    }
    pointer_26 = calloc(1u, value_64);
    if (!pointer_26) {
        current_is_ps5debug_broken_9 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_13 = find_game_process_id(0);
        value_98 = game_process_id_13 != pid && game_process_id_13 != -2;
        if (current_is_ps5debug_broken_9 & 1 | value_98)
            *(double *)&log_printf_4 = log_printf("the step that failed: loader out of memory.", *(double *)&log_printf_4);
        if (value_98)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_9 & 1) == 0) {
            notify_and_log("loader out of memory.", *(double *)&log_printf_4);
            goto LABEL_649;
        }
        goto LABEL_615;
    }
    pointer_16 = (uint64 *)((char *)&data_b4d1c0[8] + n);
    do {
        if (*((uint32 *)pointer_16 - 8) == 1)
            memcpy((char *)pointer_26 + *(pointer_16 - 2), (char *)data_b4d1c0 + *(pointer_16 - 3), *pointer_16);
        pointer_16 += 7;
        --value_154;
    } while (value_154);
    if ((uint16)pointer_25) {
        pointer_17 = 0;
        value_157 += (uint64)data_b4d1c0;
        do {
            value_92 = *(uint32 *)(value_157 + ((uint64)pointer_17 << 6) + 4);
            value_93 = *(uint64 *)(value_157 + ((uint64)pointer_17 << 6) + 24);
            value_94 = *(uint64 *)(value_157 + ((uint64)pointer_17 << 6) + 32);
            if (value_92 == 19) {
                apply_packed_relocations((int64)data_b4d1c0 + value_93, value_94, pointer_26, value_64, game_symbol_9);
            } else if (value_92 == 4) {
                for (nn = value_93 + value_94; value_93 < nn; *(uint64 *)((char *)pointer_26 + value_96) = value_95) {
                    value_95 = game_symbol_9 + *(uint64 *)((char *)&data_b4d1c0[4] + value_93);
                    value_96 = *(uint64 *)((char *)data_b4d1c0 + value_93);
                    value_93 += 24LL;
                }
            }
            pointer_17 = (Vec256 *)((char *)pointer_17 + 1);
        } while (pointer_17 != pointer_25);
    }
    LOW32(dest[0]) = 0;
    if ((uint32)next_readonly_menu_section(dest, ptr_, &s1, &vector_3)) {
        value_97 = 1;
        do {
            if ((uint64)value_64 < *(uint64 *)s1.m256_f32 || *(uint64 *)vector_3.m256_f32 > (uint64)value_64 - *(uint64 *)s1.m256_f32 ||
                memcmp((char *)pointer_26 + *(uint64 *)s1.m256_f32, (char *)data_b4d1c0 + *(uint64 *)ptr_[0].m256_f32,
                       *(uint64 *)vector_3.m256_f32)) {
                value_97 = 0;
            }
        } while ((uint32)next_readonly_menu_section(dest, ptr_, &s1, &vector_3));
        LOW32(value_154) = value_97 == 0;
    } else {
        LOW32(value_154) = 0;
    }
    menu_text_section = find_menu_text_section(ptr_, &s1, dest);
    LOW8(value_99) = 1;
    LOW32(n) = value_99;
    if (menu_text_section && dest[0] + *(uint64 *)s1.m256_f32 <= (uint64)value_64) {
        compute_sha256((int64)pointer_26 + *(uint64 *)s1.m256_f32, dest[0], &vector_3);
        LOW32(n) = 0;
    }
    if ((uint32)rebase_menu_code_offsets(pointer_26, value_64, game_image_base)) {
        current_is_ps5debug_broken_10 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_14 = find_game_process_id(0);
        value_100 = game_process_id_14 != pid && game_process_id_14 != -2;
        if (current_is_ps5debug_broken_10 & 1 | value_100)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: the menu image does not fit its list of addresses (rebuild the loader).", *(double *)&log_printf_4);
        if (!value_100) {
            if ((current_is_ps5debug_broken_10 & 1) == 0) {
                notify_and_log("the menu image does not fit its list of addresses (rebuild the loader).", *(double *)&log_printf_4);
                goto LABEL_443;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    *(uint64 *)&log_printf_4 = 0xBB67AE856A09E667LL;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    ptr_[3].m256_f32[2] = 0.0;
    buffer_7[0] = 0;
    *(Vec256 *)((char *)ptr_ + 8) = block_ae98e0;
    if (!(uint8)value_154 && (uint32)next_readonly_menu_section(buffer_7, &s1, dest, buffer_4)) {
        do
            update_sha256(ptr_, (int64)pointer_26 + dest[0], buffer_4[0]);
        while ((uint32)next_readonly_menu_section(buffer_7, &s1, dest, buffer_4));
    }
    ((int64 (*)())finish_sha256)(ptr_, &data_368a900, -1.56712498683446e-22);
    if ((uint32)write_game_memory((void *)(uint32)pid, game_symbol_9, pointer_26, value_64)) {
        free_thunk(pointer_26);
        current_is_ps5debug_broken_11 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_15 = find_game_process_id(0);
        value_101 = game_process_id_15 != pid && game_process_id_15 != -2;
        if (current_is_ps5debug_broken_11 & 1 | value_101)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: writing the menu into the game failed (ps5debug). Restart the game.");
        if (!value_101) {
            if ((current_is_ps5debug_broken_11 & 1) == 0) {
                notify_and_log("writing the menu into the game failed (ps5debug). Restart the game.", *(double *)&log_printf_4);
                goto LABEL_616;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    write_game_memory((void *)(uint32)pid, current_menu_code_memory_2, &startup_data_aeffe0, 0x10000);
    memset(ptr_, 0, 0x220u);
    ymmword_368A920.m256_f32[0] = 3.6296049e12;
    *(uint64 *)ptr_[0].m256_f32 = value_150 ^ 0x324C4E454D534242LL;
    *(uint64 *)&ptr_[0].m256_f32[4] = game_image_base + 0x400000;
    *(uint64 *)&ptr_[0].m256_f32[6] = game_symbol_7;
    LOW32(ymmword_368A920.m256_f32[1]) = (uint8)value_156 + 2 * (uint8)value_158 + 4 * ((uint8)n ^ 1);
    *(Vec256 *)((char *)&menu_control_header + 8) = vector_6;
    if (!(uint8)n)
        *(Vec256 *)((char *)&menu_control_header_copy + 24) = vector_3;
    game_symbol_4 = game_symbol_9;
    byte_368a988 = 1;
    *(uint128 *)&ymmword_368A940.m256_f32[2] = *(uint128 *)&buffer_3[8];
    *(uint64 *)&wide_5 = *(uint64 *)ymmword_368A960.m256_f32;
    *(uint64 *)ptr_[15].m256_f32 = startup_long_368a980;
    ptr_[12] = menu_control_header;
    ptr_[14] = startup_data_368a960;
    ptr_[13] = menu_control_header_copy;
    *(uint64 *)ptr_[1].m256_f32 = game_symbol_9;
    *(uint64 *)&ptr_[1].m256_f32[2] = value_64;
    *(uint64 *)&ptr_[1].m256_f32[4] = value_32;
    *(uint64 *)&ptr_[1].m256_f32[6] = game_image_base + 28654384;
    *(uint64 *)ptr_[8].m256_f32 = hud_movie_object;
    value_147 = 0x9200000800LL;
    *(uint64 *)s1.m256_f32 = current_menu_code_memory_2;
    LOW32(n) = write_game_memory((void *)(uint32)pid, 0x800u, &s1, 8);
    LOW32(value_157) = write_game_memory((void *)(uint32)pid, 0, ptr_, 544);
    *(uint64 *)s1.m256_f32 = value_32;
    LOW32(pointer_25) = write_game_memory((void *)(uint32)pid, (uint32)0x2CEBF0LL + game_symbol_4, &s1, 8);
    *(uint64 *)s1.m256_f32 = 0x9200000000LL;
    LOW32(value_158) = write_game_memory((void *)(uint32)pid, (uint32)((int64 *)0x2CE8C8LL) + game_symbol_4, &s1, 8);
    *(uint64 *)s1.m256_f32 = game_image_base + 28654384;
    LOW32(value_156) = write_game_memory((void *)(uint32)pid, (int)game_symbol_4 + 2943952, &s1, 8);
    *(uint64 *)s1.m256_f32 = nid_13;
    write_game_memory_2 = write_game_memory((void *)(uint32)pid, (int)game_symbol_4 + 2943992, &s1, 8);
    *(uint64 *)s1.m256_f32 = symbol_4;
    LOW32(value_150) = write_game_memory((void *)(uint32)pid, (int)game_symbol_4 + 2944000, &s1, 8);
    *(uint64 *)s1.m256_f32 = game_symbol_6;
    LOW32(game_symbol_7) = write_game_memory((void *)(uint32)pid, (int)game_symbol_4 + 2944008, &s1, 8);
    LOW32(game_symbol_4) = write_game_memory((void *)(uint32)pid, (uint32)0x2CEC10LL + game_symbol_4, &wide_11, 56);
    *(uint64 *)s1.m256_f32 = 0;
    value_148 = 0x9200000830LL;
    LOW32(game_symbol_8) = write_game_memory((void *)(uint32)pid, 0x830u, &s1, 8);
    current_menu_install_stage_2 = 0x9200000834LL;
    write_game_memory_3 = write_game_memory((void *)(uint32)pid, 0x834u, &value_153, 4);
    value_102 = n | value_157 | (uint32)pointer_25 | value_158 | value_150 | value_156 | write_game_memory_2 | write_game_memory_3 |
                game_symbol_8 | game_symbol_7 | game_symbol_4;
    if (is_game_code_locked == 1) {
        *(uint64 *)s1.m256_f32 = game_memory_11;
        next_hook_entry_address = game_memory_11 + 512;
        value_102 |= write_game_memory((void *)(uint32)pid, 0x858u, &s1, 8);
    }
    text_46 = (char *)pointer_26;
    wide_6 = *(uint128 *)nid_11;
    log_printf_4 = wide_11;
    nid_9 = nid_12;
    wide_7 = *(uint128 *)&nid_11[8];
    nid_10 = nid_13;
    symbol_3 = symbol_4;
    *(uint64 *)((char *)0x2CEBF0LL + (uint64)pointer_26) = value_32;
    *(int64 *)((char *)((int64 *)0x2CE8C8LL) + (uint64)text_46) = 0x9200000000LL;
    *((uint64 *)text_46 + 367994) = game_image_base + 28654384;
    game_symbol_5 = game_symbol_6;
    *((uint64 *)text_46 + 367999) = nid_10;
    *((uint64 *)text_46 + 368000) = symbol_3;
    *((uint64 *)text_46 + 368001) = game_symbol_5;
    *(uint128 *)((char *)0x2CEC10LL + (uint64)text_46) = log_printf_4;
    *(uint128 *)((char *)0x2CEC10LL + (uint64)text_46 + 16) = wide_6;
    AT(uint128, text_46, 2944040) = wide_7;
    AT(uint128, text_46, 2944056) = nid_9;
    clock_gettime(4, &s1);
    value_157 = *(uint64 *)s1.m256_f32;
    n = (0x431BDE82D7B634DBLL * (uint128) * (uint64 *)&s1.m256_f32[2]) >> 64;
    if (!value_102 && value_64) {
        value_103 = 0;
        value_104 = value_64;
        while (1) {
            value_105 = 0x10000;
            if (value_104 < 0x10000)
                value_105 = value_104;
            if ((uint32)read_game_memory((void *)(uint32)pid, (uint32)game_symbol_9 + value_103, &menu_write_verify_buffer, value_105) ||
                memcmp(&menu_write_verify_buffer, (char *)pointer_26 + value_103, value_105)) {
                break;
            }
            value_103 += 0x10000;
            value_104 -= 0x10000;
            if (value_103 >= value_64)
                goto LABEL_716;
        }
        *(double *)&log_printf_4 = log_printf("image differs in the game at +0x%x", value_103);
    LABEL_735:
        free_thunk(pointer_26);
        current_is_ps5debug_broken_13 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_17 = find_game_process_id(0);
        value_108 = game_process_id_17 != pid && game_process_id_17 != -2;
        if (current_is_ps5debug_broken_13 & 1 | value_108)
            *(double *)&log_printf_4 = log_printf(
                "the step that failed: the menu did not reach the game's memory intact (ps5debug write). Restart the game and try again.",
                *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (!value_108) {
            if ((current_is_ps5debug_broken_13 & 1) == 0) {
                notify_and_log("the menu did not reach the game's memory intact (ps5debug write). Restart the game and try again.",
                               *(double *)&log_printf_4);
                goto LABEL_616;
            }
            goto LABEL_615;
        }
        goto LABEL_613;
    }
    if (value_102)
        goto LABEL_735;
LABEL_716:
    if ((uint32)read_game_memory((void *)(uint32)pid, 0, &menu_write_verify_buffer, 544) ||
        memcmp(&menu_write_verify_buffer, ptr_, 0x220u) ||
        (*(uint64 *)s1.m256_f32 = 0, read_game_memory((void *)(uint32)pid, value_147, &s1, 8),
         *(uint64 *)s1.m256_f32 != current_menu_code_memory_2)) {
        log_line("control block differs in the game");
        goto LABEL_735;
    }
    value_106 = n >> 18;
    free_thunk(pointer_26);
    clock_gettime(4, &s1);
    *(double *)&log_printf_4 = log_printf("image and control block verified in the game (0x%x bytes, %d ms)", value_64,
                                          1000 * (LOW32(s1.m256_f32[0]) - value_157) + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL - value_106);
    if ((uint32)set_up_menu_data_boxes(current_menu_code_memory_2)) {
        ++value_159;
        log_line("warn: helper box not written: menu.log and settings stay in memory");
    }
    write_game_memory((void *)(uint32)pid, 0x840u, &vipatch_config_mask, 4);
    write_game_memory((void *)(uint32)pid, 0x84Cu, &vipatch_config_mask, 4);
    if (!is_game_code_locked)
        mark_vipatches_applying();
    *(uint64 *)s1.m256_f32 = 0;
    read_game_memory((void *)(uint32)pid, game_image_base + 176072576, &s1, 8);
    if (*(uint64 *)s1.m256_f32 != value_32) {
        current_is_ps5debug_broken_14 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_18 = find_game_process_id(0);
        value_109 = game_process_id_18 != pid && game_process_id_18 != -2;
        if (current_is_ps5debug_broken_14 & 1 | value_109)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: another mod changed the controller hook during install. Try again.",
                           *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_109)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_14 & 1) != 0)
            goto LABEL_615;
        notify_and_log("another mod changed the controller hook during install. Try again.", *(double *)&log_printf_4);
    LABEL_334:
        value_7 = 12;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 12);
        return value_7;
    }
    if (rollback_pending_value) {
        increment_counter_file("/data/leonida/config/sysmem.applying");
        is_game_modified = 1;
    }
    if ((uint32)write_hook_slot(game_image_base + 176072576, value_32, game_symbol_9 + 718890)) {
        current_is_ps5debug_broken_12 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_16 = find_game_process_id(0);
        value_107 = game_process_id_16 != pid && game_process_id_16 != -2;
        if (current_is_ps5debug_broken_12 & 1 | value_107)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: could not install the controller hook. Nothing changed, restart the game.",
                           *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_107)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_12 & 1) != 0)
            goto LABEL_615;
        notify_and_log("could not install the controller hook. Nothing changed, restart the game.", *(double *)&log_printf_4,
                       *(double *)&wide_7, *(double *)&wide_5);
    LABEL_732:
        value_7 = 16;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 16);
        return value_7;
    }
    record_hook_entry(game_image_base + 176072576, value_32, "pad_hook");
    if ((uint8)p_s1) {
        *(uint64 *)s1.m256_f32 = game_image_base + 151981072;
        if ((uint32)write_game_memory((void *)(uint32)pid, (uint32)0x2CEBC8LL + game_symbol_9, &s1, 8) ||
            (*(uint64 *)s1.m256_f32 = 0, read_game_memory((void *)(uint32)pid, game_image_base + 176027040, &s1, 8),
             *(uint64 *)s1.m256_f32 != game_image_base + 151981072)) {
            ++value_159;
            *(double *)&log_printf_4 = log_printf("ImageCreator changed by another mod: menu blur off.", *(double *)&log_printf_4,
                                                  *(double *)&wide_7, *(double *)&wide_5);
        } else if ((uint32)write_hook_slot(game_image_base + 176027040, *(int64 *)s1.m256_f32, game_symbol_9 + 713290)) {
            *(uint64 *)s1.m256_f32 = game_image_base + 151981072;
            write_game_memory((void *)(uint32)pid, game_image_base + 176027040, &s1, 8);
            --installed_hook_count;
            ++value_159;
            *(double *)&log_printf_4 =
                log_printf("blur hook failed: menu without blur.", *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        } else {
            record_hook_entry(game_image_base + 176027040, game_image_base + 151981072, "img_hook");
        }
    }
    *(uint64 *)s1.m256_f32 = 0;
    p_s1 = &s1;
    read_game_memory((void *)(uint32)pid, game_image_base + 174895088, &s1, 8);
    if (*(uint8 **)s1.m256_f32 != (uint8 *)((char *)&data_1b53b30 + game_image_base)) {
        current_is_ps5debug_broken_16 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_20 = find_game_process_id(0);
        value_111 = game_process_id_20 != pid && game_process_id_20 != -2;
        if (current_is_ps5debug_broken_16 & 1 | value_111)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: another mod changed GFx OnAcquire 0x%lx during install. Nothing changed.",
                           game_image_base + 174895088);
        if (value_111)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_16 & 1) != 0)
            goto LABEL_615;
        notify_and_log("another mod changed GFx OnAcquire 0x%lx during install. Nothing changed.", game_image_base + 174895088);
    LABEL_374:
        value_7 = 11;
        log_printf("exit %d (log: /data/leonida/logs/loader.log)", 11);
        return value_7;
    }
    if ((uint32)write_hook_slot(game_image_base + 174895088, *(int64 *)s1.m256_f32, game_symbol_9 + 718362)) {
        current_is_ps5debug_broken_15 = is_ps5debug_broken;
        roll_back_game_changes();
        game_process_id_19 = find_game_process_id(0);
        value_110 = game_process_id_19 != pid && game_process_id_19 != -2;
        if (current_is_ps5debug_broken_15 & 1 | value_110)
            *(double *)&log_printf_4 =
                log_printf("the step that failed: could not install the GFx hook. Nothing changed, restart the game.",
                           *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_110)
            goto LABEL_613;
        if ((current_is_ps5debug_broken_15 & 1) != 0)
            goto LABEL_615;
        notify_and_log("could not install the GFx hook. Nothing changed, restart the game.", *(double *)&log_printf_4, *(double *)&wide_7,
                       *(double *)&wide_5);
        goto LABEL_732;
    }
    record_hook_entry(game_image_base + 174895088, game_image_base + 28654384, "acq_hook");
    hook_trampoline_address = game_memory_11 + 256;
    long_369a9b8 = game_memory_11 + 0x4000;
    if (!hook_location_6) {
        LOW32(value_158) = 0;
        goto LABEL_781;
    }
    memset(buffer_7, 0, 5);
    read_game_memory((void *)(uint32)pid, hook_location_6, buffer_7, 5);
    value_112 = *(uint32 *)((char *)buffer_7 + 1);
    *(int64 *)((char *)dest + 5) = 0;
    LOW8(s1.m256_f32[2]) = -23;
    dest[0] = 0;
    *(uint64 *)s1.m256_f32 = 0x5F0000003915FF57LL;
    *(uint32 *)((char *)&s1.m256_f32[2] + 1) = game_image_base - game_memory_11 + 4198467;
    if (LOW8(buffer_7[0]) != 0xE8 || hook_location_6 + *(uint32 *)((char *)buffer_7 + 1) + 5 != game_image_base + 4198480) {
        ++value_159;
        text_47 = "actions disabled: script hook blocked by another mod (changed during install).";
    LABEL_777:
        LOW32(value_158) = 0;
        *(double *)&log_printf_4 = log_printf(text_47, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        goto LABEL_781;
    }
    if ((uint32)write_game_memory((void *)(uint32)pid, game_memory_11, &s1, 13) ||
        (value_113 = game_memory_11 + 64, value_114 = game_symbol_9 + 28606, buffer_4[0] = game_symbol_9 + 28606,
         (uint32)write_game_memory((void *)(uint32)pid, (int)game_memory_11 + 64, buffer_4, 8)) ||
        (uint32)read_game_memory((void *)(uint32)pid, game_memory_11, dest, 13) ||
        *(uint64 *)s1.m256_f32 ^ dest[0] | *(uint64 *)((char *)&s1.m256_f32[1] + 1) ^ *(int64 *)((char *)dest + 5) ||
        (buffer_4[0] = 0, read_game_memory((void *)(uint32)pid, value_113, buffer_4, 8), buffer_4[0] != value_114)) {
        ++value_159;
        text_47 = "actions disabled: could not write the script hook trampoline (ps5debug).";
        goto LABEL_777;
    }
    hook_location = hook_location_6;
    LOW8(buffer_4[0]) = -24;
    LOW32(value_158) = 0;
    *(uint32 *)((char *)buffer_4 + 1) = game_memory_11 - (hook_location_6 + 5);
    log_printf_10 = log_printf("script hook: trampoline 0x%lx, site 0x%lx rel32 0x%x -> 0x%x", game_memory_11, hook_location_6, value_112,
                               *(uint32 *)((char *)buffer_4 + 1));
    if ((uint32)((int64 (*)())patch_game_code)(hook_location, buffer_7, buffer_4, 5, log_printf_10)) {
        ++value_159;
        *(double *)&log_printf_4 = log_printf("actions disabled: script hook write failed at 0x%lx.", hook_location_6);
    } else {
        text_48 = " (chained)";
        if (!*text_63)
            text_48 = &byte_a816a4;
        *(double *)&log_printf_4 = log_printf("script hook at 0x%lx -> 0x%lx%s", hook_location_6, game_memory_11, text_48, log_printf_10,
                                              *(double *)&wide_7, *(double *)&wide_5);
        LOW32(value_158) = 1;
    }
LABEL_781:
    if (is_game_code_locked == 1) {
        hook_script_interpreter_2 = hook_script_interpreter(game_memory_11, game_symbol_9);
        if (hook_script_interpreter_2) {
            ++value_159;
            *(double *)&log_printf_4 = log_printf("OPTIONS WILL DO NOTHING (the menu only shows): %s.", hook_script_interpreter_2);
        } else {
            log_line("script hook in the interpreter's table");
            LOW32(value_158) = 1;
        }
        install_data_hooks(game_symbol_9);
        publish_display_mode();
        log_line("the game's code is locked: no code hooks, no VI-Patches, no FPS sites");
        goto LABEL_888;
    }
    if (value_155 & 1 | ((uint32)value_158 == 0)) {
        *(uint64 *)s1.m256_f32 = 0;
        write_game_memory((void *)(uint32)pid, 0xE58u, &s1, 8);
        value_151 = 0;
        write_game_memory((void *)(uint32)pid, 0xE60u, &value_151, 4);
        goto LABEL_815;
    }
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory((void *)(uint32)pid, 0xE40u, &s1, 8);
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory((void *)(uint32)pid, 0xE48u, &s1, 8);
    hook_location_2 = choose_hook_location("walk underwater: swim decision", game_image_base + 154580992, (int)&startup_data_afffe0, 76);
    if (hook_location_2) {
        hook_location_3 = hook_location_2;
        LOW8(s1.m256_f32[0]) = -23;
        *(uint32 *)((char *)s1.m256_f32 + 1) = hook_location_2 - game_image_base - 20149589;
        patch_game_code_3 =
            ((int64 (*)())patch_game_code)((char *)&data_1337550 + game_image_base, &startup_data_a9eb21, &s1, 5, *(double *)&log_printf_4);
        if (patch_game_code_3 != 2 && (patch_game_code_3 & 0x80000000) == 0) {
            *(double *)&log_printf_4 = log_printf("walk underwater hook at 0x1337550 -> 0x%lx", hook_location_3);
            hook_location_4 =
                choose_hook_location("walk underwater: in-water read", game_image_base + 154581088, (int)&startup_data_b00030, 42);
            if (hook_location_4) {
                hook_location_5 = hook_location_4;
                LOW8(s1.m256_f32[0]) = -23;
                *(uint32 *)((char *)s1.m256_f32 + 1) = hook_location_4 - 1879048192 - game_image_base + 1858870192;
                patch_game_code_4 = ((int64 (*)())patch_game_code)(&((char *)0x133E44BLL)[game_image_base], &startup_data_a877f8, &s1, 5,
                                                                   *(double *)&log_printf_4);
                if (patch_game_code_4 != 2 && (patch_game_code_4 & 0x80000000) == 0)
                    *(double *)&log_printf_4 = log_printf("walk underwater locomotion hook at 0x133e44b -> 0x%lx", hook_location_5);
                else
                    *(double *)&log_printf_4 =
                        log_printf("walk underwater: in-water read 0x133e44b changed by another mod (%d).", patch_game_code_4,
                                   *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
            }
        } else {
            *(double *)&log_printf_4 = log_printf("walk underwater: swim decision 0x1337550 changed by another mod (%d), hook skipped.",
                                                  patch_game_code_3, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        }
    }
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory((void *)(uint32)pid, 0xE58u, &s1, 8);
    value_151 = 0;
    value_156 = 0x9200000E60LL;
    write_game_memory((void *)(uint32)pid, 0xE60u, &value_151, 4);
    value_115 = 0;
    hook_location_6 = 0;
    LOW32(text_63) = 0;
    while (2) {
        pointer_18 = *(Vec256 **)((char *)&startup_pointer_a33bc0 + value_115 + 16);
        pointer_26 = *(uint8 **)((char *)&startup_pointer_a33bc0 + value_115);
        strcmp_2 = strcmp((char *)pointer_26, "zone writer");
        if (value_115 == 192 && !strcmp_2) {
            wide_8 = *(uint128 *)&pointer_18->m256_f32[4];
            log_printf_4 = *(uint128 *)pointer_18->m256_f32;
            wide_9 = *(uint128 *)&pointer_18[1].m256_f32[4];
            wide_7 = *(uint128 *)pointer_18[1].m256_f32;
            wide_10 = *(uint128 *)((char *)&pointer_18[2].m256_f32[3] + 3);
            wide_5 = *(uint128 *)((char *)&pointer_18[1].m256_f32[7] + 3);
            pointer_18 = &s1;
            buffer_5[0] = wide_7;
            buffer_5[1] = wide_9;
            *(uint128 *)s1.m256_f32 = log_printf_4;
            *(uint128 *)&s1.m256_f32[4] = wide_8;
            *(uint128 *)((char *)&buffer_5[1] + 15) = wide_5;
            *(uint128 *)((char *)&buffer_5[2] + 15) = wide_10;
            *(uint32 *)((char *)&s1.m256_f32[2] + 2) = game_image_base + 235781296;
            goto LABEL_802;
        }
        if (!value_115) {
            pointer_19 = (void *)data_a33bc8;
            goto LABEL_805;
        }
    LABEL_802:
        pointer_19 = *(uint8 **)((char *)&startup_pointer_a33bc0 + value_115 + 8);
        if (pointer_19 != *(uint8 **)((char *)&startup_pointer_a33bc0 + value_115 - 56))
        LABEL_805:
            hook_location_6 = choose_hook_location(pointer_26, (int64)pointer_19 + game_image_base, (int)pointer_18,
                                                   *(uint32 *)((char *)&startup_pointer_a33bc0 + value_115 + 24));
        if (hook_location_6) {
            current_game_image_base_2 = game_image_base;
            pointer_20 = *(Vec256 **)((char *)&startup_pointer_a33bc0 + value_115 + 32);
            pointer_21 = *(uint8 **)((char *)&startup_pointer_a33bc0 + value_115 + 48);
            value_116 = *(int *)((char *)&startup_pointer_a33bc0 + value_115 + 56);
            n = *(uint64 *)((char *)&startup_pointer_a33bc0 + value_115 + 40);
            pointer_25 = pointer_20;
            value_157 = (uint64)pointer_20 + game_image_base;
            memcpy(dest, pointer_21, value_116);
            value_117 = value_157;
            value_118 = n;
            *(uint32 *)((char *)dest + (value_115 != 640)) += hook_location_6 - ((uint32)pointer_19 + current_game_image_base_2);
            patch_game_code_5 = ((int64 (*)())patch_game_code)(value_117, value_118, dest, (uint32)value_116, *(double *)&log_printf_4);
            if (patch_game_code_5 != 2 && patch_game_code_5 >= 0) {
                if (value_115 == 64) {
                    value_146 = 0x80000000;
                    write_game_memory((void *)(uint32)pid, value_156, &value_146, 4);
                }
                LOW32(text_63) = (uint32)text_63 + 1;
            } else {
                *(double *)&log_printf_4 = log_printf("hook %s: site 0x%lx changed by another mod (%d), skipped.", (char *)pointer_26,
                                                      (char *)pointer_25 + game_image_base, patch_game_code_5);
            }
        }
        value_115 += 64;
        if (value_115 != 1536)
            continue;
        break;
    }
    log_printf_11 = log_printf("menu code hooks: %d of %d in", (uint32)text_63, 24);
    patch_game_code_6 =
        ((int64 (*)())patch_game_code)(game_image_base + 50508187, &startup_data_ab35f4, &startup_data_a834da, 2, log_printf_11);
    if (patch_game_code_6 >= 3)
        text_49 = "write failed";
    else
        text_49 = (char *)startup_data_b07220 + startup_data_b07220[patch_game_code_6];
    *(double *)&log_printf_4 = log_printf("vehicle glass at size: %s", text_49);
LABEL_815:
    if ((value_155 & 2) != 0) {
        *(double *)&log_printf_4 =
            log_printf("dbg_skip: the four FPS code sites left alone.", *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        goto LABEL_864;
    }
    buffer_7[0] = 0;
    value_152 = 0;
    game_memory_9 = read_game_memory((void *)(uint32)pid, (int)game_image_base + 242999840, buffer_7, 4);
    LOW32(pointer_26) = 1;
    if (!game_memory_9)
        LOW32(pointer_26) = read_game_memory((void *)(uint32)pid, (int)game_image_base + 235433728, &value_152, 4) != 0;
    value_119 = 0;
    LOW32(value_157) = 0;
    LOW32(pointer_25) = 0;
    do {
        *((uint64 *)&log_printf_4 + 1) = 0;
        memset(dest, 0, 25);
        hook_location_6 = (int64) * (&startup_pointer_a341c0 + 4 * value_119);
        LOW32(value_155) = *((uint32 *)&startup_pointer_a341c0 + 8 * value_119 + 2);
        if ((uint32)read_game_memory((void *)(uint32)pid, (int)hook_location_6 + (int)game_image_base, (int64)&s1 + 8 * value_119,
                                     (uint32)value_155)) {
            *((uint32 *)buffer_4 + value_119) = -1;
            LOW32(pointer_26) = 1;
        } else {
            value_120 = 1;
            text_50 = (char *)dest;
            pointer_22 = &startup_pointer_a341c0 + 4 * value_119;
            if ((int)value_155 >= 2)
                value_120 = (uint32)value_155;
            value_121 = 0;
            n = (int)value_155;
            do {
                sprintf(text_50, "%02x ", *((uint8 *)p_s1->m256_f32 + value_121++));
                text_50 += 3;
            } while (value_120 != value_121);
            text_51 = (char *)pointer_22[2];
            if (!memcmp((char *)&s1 + 8 * value_119, text_51, n)) {
                value_124 = 0;
            } else {
                value_122 = *((int *)pointer_22 + 3);
                value_123 = memcmp((char *)&s1 + 8 * value_119, pointer_22[3], value_122);
                value_124 = 2;
                if (!value_123)
                    value_124 =
                        (((uint32)memcmp((char *)&s1 + 8 * value_119 + value_122, &text_51[value_122], (int)value_155 - (int)value_122) |
                          0x200000000uLL) -
                         1) >>
                        32;
            }
            text_52 = "another mod's patch";
            *((uint32 *)buffer_4 + value_119) = value_124;
            LOW32(pointer_25) = (value_124 == 2) + (uint32)pointer_25;
            value_125 = 0;
            if (value_124 == 1)
                text_52 = "ours";
            LOW8(value_125) = value_124 == 1;
            LOW32(value_157) = value_125 + value_157;
            if (!value_124)
                text_52 = "original";
            log_printf("60 FPS site 0x%lx: %s(%s)", game_image_base + hook_location_6, dest, text_52, 0.0, *(double *)&wide_7,
                       *(double *)&wide_5);
        }
        p_s1 = (Vec256 *)((char *)p_s1 + 8);
        ++value_119;
    } while (value_119 != 4);
    if (buffer_7[0])
        value_126 = (uint32)((buffer_7[0] >> 1) + 1000000) / buffer_7[0];
    else
        value_126 = 0;
    LOW32(dest[0]) = value_126;
    *(double *)&log_printf_4 = log_printf("60 FPS: game target %u us (%u fps), FPS_VAR %u", buffer_7[0], value_126, value_152);
    if ((uint32)pointer_25 || value_152 && !(uint32)value_157) {
        LOW8(value_153) = value_153 | 4;
        ++value_159;
        *(double *)&log_printf_4 = log_printf("60 FPS mode off: another FPS patch is active (VI-Patch / HSgod?), left as it is.",
                                              *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        goto LABEL_861;
    }
    if ((uint32)pointer_26 || (uint32)(LOW32(dest[0]) - 1001) <= 0xFFFFFC17) {
        text_54 = "60 FPS mode off: sites or the game's frame target not readable";
    LABEL_860:
        log_line(text_54);
        goto LABEL_861;
    }
    if (!value_152 && (uint32)write_game_memory((void *)(uint32)pid, (int)game_image_base + 235433728, dest, 4))
        goto LABEL_859;
    pointer_23 = &startup_pointer_a341d8;
    value_127 = 0;
    do {
        value_128 = 1;
        if (!*((uint32 *)buffer_4 + value_127)) {
            value_129 = *(pointer_23 - 3);
            patch_game_code_7 = ((int64 (*)())patch_game_code)(value_129 + game_image_base, *(pointer_23 - 1), *pointer_23,
                                                               *((uint32 *)pointer_23 - 3), *(double *)&log_printf_4);
            value_130 = game_image_base + value_129;
            text_53 = "FAILED";
            value_128 = patch_game_code_7 == 0;
            if (!patch_game_code_7)
                text_53 = "written";
            *(double *)&log_printf_4 =
                log_printf("60 FPS site 0x%lx: %s", value_130, text_53, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        }
        if (value_127 > 2)
            break;
        ++value_127;
        pointer_23 += 4;
    } while (value_128);
    if (!value_128) {
    LABEL_859:
        ++value_159;
        text_54 = "60 FPS mode off: a site write failed";
        goto LABEL_860;
    }
    LOW8(value_153) = value_153 | 2;
    value_131 = value_152;
    if (!value_152)
        value_131 = dest[0];
    *(double *)&log_printf_4 = log_printf("60 FPS mode ready (FPS_VAR %u)", value_131);
LABEL_861:
    enable_120hz_output();
    if (is_120hz_patch_applied)
        LOW8(value_153) = value_153 | 8;
    publish_display_mode();
    write_game_memory((void *)(uint32)pid, current_menu_install_stage_2, &value_153, 4);
LABEL_864:
    publish_model_swap_state();
    current_vipatch_config_mask = vipatch_config_mask;
    if ((vipatch_config_mask & 0x800) != 0) {
        apply_vipatch_2 = apply_vipatch(0xBu, 1);
        if (apply_vipatch_2 <= 1)
            BYTE1(vipatch_applied_mask) |= 8u;
        if (apply_vipatch_2 == 1)
            BYTE1(vipatch_failed_mask) |= 8u;
        text_55 = "already there (another tool)";
        text_56 = "write FAILED";
        if (!apply_vipatch_2)
            text_55 = "applied";
        if (apply_vipatch_2 == 2)
            text_56 = "other bytes there (another weather fix?), not applied";
        if (apply_vipatch_2 < 2)
            text_56 = text_55;
        *(double *)&log_printf_4 = log_printf("%s: %s", "weather fix", text_56, *(double *)&log_printf_4);
        current_vipatch_config_mask = vipatch_config_mask;
    }
    if ((current_vipatch_config_mask & 0x1000) != 0) {
        apply_vipatch_3 = apply_vipatch(0xCu, 1);
        if (apply_vipatch_3 <= 1)
            BYTE1(vipatch_applied_mask) |= 0x10u;
        if (apply_vipatch_3 == 1)
            BYTE1(vipatch_failed_mask) |= 0x10u;
        text_57 = "already there (another tool)";
        text_58 = "write FAILED";
        if (!apply_vipatch_3)
            text_57 = "applied";
        if (apply_vipatch_3 == 2)
            text_58 = "other bytes there (another weather fix?), not applied";
        if (apply_vipatch_3 < 2)
            text_58 = text_57;
        *(double *)&log_printf_4 = log_printf("%s: %s", "weather fix classic", text_58, *(double *)&log_printf_4);
    }
LABEL_888:
    write_game_memory((void *)(uint32)pid, 0x844u, &vipatch_applied_mask, 4);
    value_132 = 0;
    s1.m256_f32[0] = 0.0;
    do {
        usleep(0x3E80u);
        if (menu_mailbox_address)
            serve_emote_requests(*(double *)&log_printf_4);
        read_game_memory((void *)(uint32)pid, value_148, &s1, 4);
        if (value_132 > 0xB2)
            break;
        ++value_132;
    } while (!LOW32(s1.m256_f32[0]));
    if (is_game_modified && LOW32(s1.m256_f32[0])) {
        remove("/data/leonida/config/sysmem.applying");
        is_game_modified = 0;
    }
    service_menu_requests(*(double *)&log_printf_4);
    switch (LOW32(s1.m256_f32[0])) {
    case 0:
        text_59 = "menu log: not available (libkernel functions missing)";
        if (!*(uint32 *)buffer_6)
            text_59 = "menu log: no answer from the menu in 3 s";
        goto LABEL_904;
    case 1:
        text_59 = "menu log: /data/leonida/logs/menu.log open";
    LABEL_904:
        log_line(text_59);
        goto LABEL_906;
    case 2:
        text_59 = "menu log: written by the helper (/data/leonida/logs/menu.log)";
        goto LABEL_904;
    }
    log_printf("menu log: open failed 0x%x (game sandbox?): the menu keeps a memory-only log", LOW32(s1.m256_f32[0]));
LABEL_906:
    *(double *)&log_printf_4 = log_printf("%d warnings", value_159);
    read_saved_theme_name();
    text_60 = "Menu %s loaded. Open: %s.";
    if (!(uint32)value_158)
        text_60 = "Menu %s loaded, but options do nothing (another mod took the script hook). Open: %s.";
    notify_and_log(text_60, buffer_1, loaded_version_or_theme_name, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
    LOW32(s1.m256_f32[0]) = 1;
    if ((uint32)write_game_memory((void *)(uint32)pid, 0x83Cu, &s1, 4))
        log_line("menu ready flag: write failed (the menu will not open)");
    if (loader_startup_descriptor >= 0)
        close(loader_startup_descriptor);
    loader_startup_descriptor = -1;
    is_menu_service_allowed = 1;
    if (!is_direct_memory_access_enabled && menu_mailbox_address || (close(fd), fd = -1, menu_mailbox_address)) {
        log_line("helper: running until the game closes");
        if (menu_mailbox_address)
            start_airplay_receiver();
    }
    long_369a9d0 = game_symbol_9;
    if ((uint8)value_154) {
        log_line("note: C2 off");
        p_s1 = 0;
    } else {
        clock_gettime(4, &s1);
        p_s1 = (Vec256 *)(1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL + 30000);
    }
    value_133 = time(0);
    value_134 = 0;
    hook_location_6 = value_133;
    LOW32(value_155) = 0;
    pointer_26 = 0;
    value_154 = 0;
    n = 0;
    while (1) {
        value_135 = value_134;
        clock_gettime(4, &s1);
        service_online_requests_2 = 16;
        if (1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL < next_service_at)
            goto LABEL_929;
        if (!menu_mailbox_address || (service_online_requests_2 = 33, !is_direct_memory_access_enabled)) {
            value_136 = 150;
            service_online_requests_2 = 250;
            if (menu_blackbox_file < 0)
                value_136 = 250;
            if (menu_mailbox_address)
                service_online_requests_2 = value_136;
        LABEL_929:
            if (!menu_mailbox_address)
                goto LABEL_941;
        }
        service_online_requests_3 = service_online_requests_2;
        clock_gettime(4, &s1);
        service_online_requests_2 = service_online_requests(
            (void *)(1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL), AS(vec_f4, (Vec128)log_printf_4));
        if (service_online_requests_3 < service_online_requests_2)
            service_online_requests_2 = service_online_requests_3;
        if (menu_mailbox_address) {
            service_movie_playback_2 = service_movie_playback(menu_mailbox_address - 63488);
            if (service_online_requests_2 >= service_movie_playback_2)
                service_online_requests_2 = service_movie_playback_2;
            if (menu_mailbox_address && has_fast_mailbox) {
                clock_gettime(4, &s1);
                value_137 = 1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL;
                value_138 = fast_mailbox_last_time - value_137;
                if (fast_mailbox_last_time <= value_137)
                    value_138 = 1;
                if (service_online_requests_2 >= value_138)
                    service_online_requests_2 = value_138;
            }
        }
    LABEL_941:
        LOW32(s1.m256_f32[0]) = is_online_enabled == 0 ? -1 : online_server_socket;
        LOW32(s1.m256_f32[1]) = 1;
        if (s1.m256_f32[0] < 0.0)
            usleep(1000 * service_online_requests_2);
        else
            poll(&s1, 1u, service_online_requests_2);
        value_139 = time(0) - hook_location_6;
        value_140 = (int64)&s1;
        clock_gettime(4, &s1);
        value_141 = 1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL;
        text_61 = (char *)value_141;
        if (is_game_closed(value_141))
            break;
        if (value_139 >= 60 && (uint32)value_155 == 0) {
            text_61 = "game alive 60 s after the load";
            log_line("game alive 60 s after the load");
            LOW32(value_155) = 1;
        }
        clear_vipatch_crash_guard();
        if (is_game_modified - 1 < value_141) {
            text_61 = (char *)value_148;
            value_140 = (int64)&s1;
            s1.m256_f32[0] = 0.0;
            is_game_modified = value_141 + 1000;
            if (!(uint32)read_menu_memory(value_148, &s1, 4u)) {
                if (LOW32(s1.m256_f32[0])) {
                    text_61 = "/data/leonida/config/sysmem.applying";
                    remove("/data/leonida/config/sysmem.applying");
                    is_game_modified = 0;
                }
            }
        }
        if (menu_mailbox_address) {
            if (p_s1) {
                if (value_141 >= (uint64)p_s1) {
                    handle_menu_control_page_2 = handle_menu_control_page();
                    pointer_24 = (Vec256 *)(value_141 + 60000);
                    if (handle_menu_control_page_2)
                        pointer_24 = 0;
                    p_s1 = pointer_24;
                }
            } else {
                p_s1 = 0;
            }
            service_fast_mailbox(value_141);
            if (value_141 >= n) {
                n = value_141 + 132;
                save_menu_blackbox();
            }
            if (value_141 >= (uint64)pointer_26) {
                pointer_26 = (void *)(value_141 + 250);
                value_154 = value_141 + 16;
                service_menu_requests_2 = service_menu_requests(*(double *)&log_printf_4);
                value_134 = 0;
                if (!service_menu_requests_2)
                    continue;
            LABEL_968:
                if (!value_135)
                    value_135 = value_141;
                value_143 = value_141 - value_135;
                if (value_143 < 0x2710) {
                    value_134 = value_135;
                    if (!is_direct_memory_access_enabled) {
                        value_134 = value_135;
                        if ((is_ps5debug_broken & 1) != 0) {
                            connect_ps5debug_2 = connect_ps5debug();
                            value_134 = value_135;
                            if (connect_ps5debug_2) {
                                *(double *)&log_printf_4 = log_printf("helper: ps5debug reconnect failed (%d ms of errors)", value_143);
                                value_134 = value_135;
                            }
                        }
                    }
                } else {
                    text_62 = "kernel";
                    if (!is_direct_memory_access_enabled)
                        text_62 = "ps5debug";
                    *(double *)&log_printf_4 =
                        log_printf("helper: game memory not reachable for 10 s (%s), stopped. menu.log and settings saves are off.",
                                   text_62, value_142, value_134);
                    stop_online_services();
                    stop_media_helper_thread();
                    stop_web_fetch_thread();
                    stop_airplay_receiver();
                    stop_movie_playback("helper: game memory not reachable for 10 s (%s), stopped. menu.log and settings saves are off.",
                                        text_62, value_144);
                    stop_header_picture_thread();
                    value_134 = value_135;
                    menu_mailbox_address = 0;
                    if (fd >= 0) {
                        close(fd);
                        fd = -1;
                        value_134 = value_135;
                    }
                }
                continue;
            }
            value_134 = value_135;
            if (value_141 < next_service_at || is_direct_memory_access_enabled != 0) {
                value_134 = value_135;
                if (value_141 >= value_154) {
                    serve_emote_requests_2 = serve_emote_requests(*(double *)&log_printf_4);
                    serve_data_file_pages_2 = serve_data_file_pages();
                    service_web_browser_2 = 0;
                    if (value_141 < next_service_at)
                        service_web_browser_2 = service_web_browser(menu_mailbox_address - 63488);
                    value_154 = value_141 + 16;
                    value_134 = value_135;
                    if (service_web_browser_2 | serve_emote_requests_2 | serve_data_file_pages_2)
                        goto LABEL_968;
                }
            }
        } else {
            value_134 = value_135;
            if (value_139 > 59)
                goto LABEL_982;
        }
    }
    if (value_139 < 60) {
        text_61 = "game gone %d s after the load";
        value_140 = (uint32)value_139;
        log_printf("game gone %d s after the load", (uint32)value_139);
    } else {
        text_61 = "helper: game closed %d min after the load";
        value_140 = (uint32)value_139 / 0x3CuLL;
        log_printf("helper: game closed %d min after the load", value_140);
    }
LABEL_982:
    stop_media_helper_thread();
    stop_web_fetch_thread();
    stop_plugin_thread();
    stop_airplay_receiver();
    stop_movie_playback(text_61, value_140, value_145);
    stop_header_picture_thread();
    stop_online_services();
    if (stream)
        fclose(stream);
    if (risky_option_started_at | vipatch_applying_since)
        check_third_party_mod_crash();
    stop_goodloader();
    value_7 = 0;
    log_printf("exit 0 (%d warnings)", value_159);
    return value_7;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

extern _UNKNOWN loc_3FFE;
extern Vec256 ymmword_4460E40;
extern Vec256 ymmword_4460E60;
extern Vec256 ymmword_4460E80;

// Main routine of the loader: locks, logs, checks the game and delivers the menu into it. Careful: this C does
// not know where the original gets rdx from; the ELF uses the exact code.
int64 run_loader_78af0(void) {
    int value_1, value_3, value_6, firmware_version, local_port_socket, value_9, value_10, game_process_id_7f0c0, dynlib_handle_by_name,
        game_memory_81670, value_17, value_18, value_21, game_image_7fb50;
    int check_game_fingerprint_2, game_version_match_count_v1003_2, game_memory_map_80930, value_24, current_is_game_image_low_v1003,
        value_25, free_code_gap_93880, patch_game_code_2, local_port_socket_2, local_port_socket_3, value_31, game_memory_map,
        game_memory_map_2, value_35;
    int value_37, value_51, value_53, value_54, value_56, verify_signed_digest_2, menu_seal_record_81a40, value_57, value_59, value_61,
        value_65, dynlib_handle, game_memory_map_3, check_free_system_memory_2;
    int value_79, game_process_id, game_process_id_2, current_game_process_pid_v1003, game_process_id_3, game_process_id_4,
        game_process_id_5, game_process_id_6, game_process_id_7, game_process_id_8, game_process_id_9, game_process_id_10,
        game_memory_map_4, game_process_id_11;
    int value_92, value_97, game_process_id_12, menu_text_section_83500, value_99, game_process_id_13, game_process_id_14,
        write_game_memory_2, write_game_memory_3, value_102, write_game_memory_4, value_104, game_process_id_15, game_process_id_16;
    int game_process_id_17, game_process_id_18, game_process_id_19, value_114, strcmp_2, current_game_image_base_v1003_2, patch_game_code_5,
        game_memory_4, value_124, value_125, value_126, patch_game_code_7, value_132, service_online_requests_2;
    int value_137, service_movie_playback_2, value_139, value_140, handle_menu_control_page_2, serve_emote_requests_2,
        serve_data_file_pages_2, service_web_browser_2, service_menu_requests_2, connect_ps5debug_2, value_147, value_153, value_155,
        value_156;
    char value_2, current_is_ps5debug_broken_v1003, value_34, value_52, value_80, value_81, current_is_ps5debug_broken_v1003_2, value_84,
        current_is_ps5debug_broken_v1003_3, current_is_ps5debug_broken_v1003_4, current_is_ps5debug_broken_v1003_5,
        current_is_ps5debug_broken_v1003_6, current_is_ps5debug_broken_v1003_7, current_is_ps5debug_broken_v1003_8;
    char current_is_ps5debug_broken_v1003_9, current_is_ps5debug_broken_v1003_10, current_is_ps5debug_broken_v1003_11,
        current_is_ps5debug_broken_v1003_12, current_is_ps5debug_broken_v1003_13, current_is_ps5debug_broken_v1003_14,
        current_is_ps5debug_broken_v1003_15, current_is_ps5debug_broken_v1003_16;
    int64 value_4, i, value_11, value_13, symbol, symbol_2, verify_data_checksum_2, value_22, game_display_settings_address_v1003_2,
        value_28, value_29, process_ucred_field, kernel_root_vnode, current_game_image_base_v1003;
    int64 value_40, value_42, value_46, value_50, j, verify_menu_seal_record_2, k, m, ii, value_68, value_69, value_70, value_71,
        game_symbol;
    int64 nid, nid_2, nid_3, nid_4, nid_5, nid_6, nid_7, nid_8, current_menu_install_stage_v1003, value_76, value_77, value_78, value_82,
        game_symbol_2;
    int64 current_menu_code_memory_v1003, value_83, value_86, game_symbol_3, value_95, value_96, game_symbol_4, value_103, nid_10, symbol_3,
        game_symbol_5, value_116, hook_location, hook_location_2;
    int64 hook_location_3, hook_location_4, hook_location_5, value_117, value_118, value_120, value_121, value_122, value_130, value_131,
        value_134, value_141, value_143, value_145;
    int64 value_146, value_149, game_symbol_6, game_symbol_7, nid_13, value_150, value_152, current_menu_install_stage_v1003_2, symbol_4,
        game_symbol_8, value_158, value_159, value_160, value_161;
    int64 hook_location_6, game_symbol_9;
    uint64 value_5, value_27, value_33, value_43, value_44, value_45, value_47, value_48, value_49, value_62, value_63, value_66, value_67,
        value_72;
    uint64 kk, value_73, game_memory_83030, game_memory, game_system_memory_82810, game_memory_2, game_memory_3, value_93, value_94, mm,
        value_108, value_119, value_123, value_128;
    uint64 value_135, value_136, value_138, value_142, value_144, value_154, game_memory_5, value_157, current_menu_code_memory_v1003_2, n;
    uint32 move_file_to_folder_2, value_7, firmware_version_2, firmware_version_3, wait_2, value_8, verify_kernel_data_base_2,
        firmware_version_4, value_12, verify_kernel_data_base_3, verify_kernel_data_base_4, value_16, value_19, value_20;
    uint32 firmware_version_6, value_23, value_26, value_32, value_36, value_38, value_64, counter_file_81e20,
        current_rollback_memory_size_v1003, value_89, value_105, value_106, value_107, value_115;
    uint32 patch_game_code_3, patch_game_code_4, patch_game_code_6, value_127, apply_vipatch_2, apply_vipatch_3, value_133,
        service_online_requests_3, value_148, value_151, value_162;
    double log_printf_2, log_printf_3, log_printf_5, log_printf_6, log_printf_7, log_printf_8, log_printf_9;
    int128 log_printf_4, wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, nid_9, wide_8, wide_9, wide_10, wide_11, nid_12;
    bool value_14, firmware_version_5, value_39, value_41, value_74, value_85, value_87, value_88, value_90, value_91, value_98, value_100,
        value_101, value_109;
    bool value_110, value_111, value_112, value_113, value_129;
    int64 value_15, value_30;
    Vec256 vector_1, vector_2;
    uint8 value_55, value_58, value_60, value_75;
    int16 current_vipatch_config_mask_v1003;
    Vec256 vector_3, vector_4, vector_5, vector_6, s1;
    char *text_1;
    int *pointer_1;
    char *text;
    char *text_2;
    char *text_3;
    char *text_4;
    Vec256 *pointer_2;
    int *pointer_3;
    char *text_5;
    void *pointer_4;
    void *pointer_5;
    char *text_6;
    char *text_7;
    char *text_8;
    int *pointer_6;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *game_content_version_806e0;
    char *text_14;
    char *text_15;
    char *text_16;
    void *pointer_7;
    char *text_17;
    char *text_18;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    char *text_25;
    Vec256 *pointer_8;
    char *text_26;
    char *text_27;
    void *pointer_9;
    void *pointer_10;
    int *pointer_11;
    char *text_28;
    char *text_29;
    char *text_30;
    char *text_31;
    int *pointer_12;
    char *text_32;
    char *text_33;
    char *text_34;
    char *text_35;
    char *text_36;
    char *text_37;
    char *text_38;
    Vec256 *pointer_13;
    char *text_39;
    char *text_40;
    Vec256 *jj;
    char *text_41;
    char *text_42;
    char *text_43;
    char *text_44;
    char *current_menu_control_memory_v1003;
    Vec256 *pointer_14;
    char *current_menu_control_memory_v1003_2;
    char *text_45;
    char *text_46;
    char *text_47;
    char *text_48;
    char *text_49;
    uint64 *pointer_15;
    Vec256 *pointer_16;
    char *text_50;
    char *text_51;
    char *text_52;
    char *text_53;
    char *hook_script_interpreter_2;
    Vec256 *pointer_17;
    void *pointer_18;
    void *pointer_19;
    char *text_54;
    uint64 *pointer_20;
    uint8 **pointer_21;
    char *text_55;
    char *text_56;
    uint64 *pointer_22;
    char *text_57;
    char *text_58;
    char *text_59;
    char *text_60;
    char *text_61;
    char *text_62;
    char *text_63;
    char *text_64;
    char *text_65;
    Vec256 *pointer_23;
    char *text_66;
    uint128 buf[31];
    char buffer_1[32];
    Vec256 ptr_[22];
    uint128 buffer_2[2];
    uint8 buffer_3[48];
    uint8 nid_11[24];
    int64 buffer_4[2];
    uint64 dest[4];
    char *text_67;
    uint128 buffer_5[4];
    char buffer_6[8];
    Vec256 *pointer_24;
    uint32 buffer_7[2];
    Vec256 *p_s1;
    char *current_menu_control_memory_v1003_3;
    void *pointer_25;

    // Never set in the original either: leftovers of the registers.
    value_143 = 0;
    value_145 = 0;
    value_146 = 0;
    if (startup_data_355401c)
        sceKernelSetProcessName("LeonidaLoader.elf");
    signal(13, 0x1LL);
    pthread_mutex_init(&game_memory_lock_v1003, 0);
    read_menu_version_text_7ecb0(buffer_1);
    if (!startup_data_355401c) {
        log_printf_2 = log_printf_7eef0("game 01.003.001, menu %s", buffer_1);
        goto LABEL_55;
    }
    mkdir("/data/leonida", 0x1FFu);
    value_1 = open("/data/leonida/loader.lock", 514, 438);
    if (value_1 >= 0 && flock(value_1, 6) && *__error() == 35) {
        log_line_7ede0("====");
        value_2 = 1;
        value_3 = 0;
        goto LABEL_33;
    }
    value_4 = 0;
    value_3 = 0;
    value_5 = 0;
    startup_data_445ed90[0] = 0;
    do {
        LOW8(ptr_[0].m256_f32[0]) = 0;
        text_1 = startup_pointer_a37790[value_4];
        if (mkdir(text_1, 0x1FFu) && *__error() != 17) {
            pointer_1 = __error();
            snprintf((char *)ptr_, 0x2BCu, "folders: mkdir %s failed (errno %d)", text_1, *pointer_1);
            if (!LOW8(ptr_[0].m256_f32[0]))
                goto LABEL_9;
        LABEL_18:
            ++value_3;
            if (value_5 <= 0x1FFF)
                value_5 += snprintf(&startup_data_445ed90[value_5], 0x2000 - value_5, "%s\n", (char *)ptr_);
            goto LABEL_9;
        }
        if (stat(text_1, buf) || (WORD4(buf[0]) & 0xF000) != 0x4000)
            snprintf((char *)ptr_, 0x2BCu, "folders: %s is not a folder: its files cannot be kept there", text_1);
        if (LOW8(ptr_[0].m256_f32[0]))
            goto LABEL_18;
    LABEL_9:
        ++value_4;
    } while (value_4 != 17);
    for (i = 1; i != 39; i += 2) {
        move_file_to_folder_2 = move_file_to_folder_92a00(startup_pointer_a37660[i - 1], startup_pointer_a37660[i], (char *)ptr_);
        if (LOW8(ptr_[0].m256_f32[0]) && value_5 <= 0x1FFF)
            value_5 += snprintf(&startup_data_445ed90[value_5], 0x2000 - value_5, "%s\n", (char *)ptr_);
        value_3 += move_file_to_folder_2 >> 31;
    }
    snprintf((char *)ptr_, 0x100u, "%s.1", "/data/leonida/logs/loader.log");
    if (stat("/data/leonida/logs/loader.log", buf) || *((int64 *)&buf[4] + 1) <= 0x100000) {
        text = "====";
    LABEL_31:
        log_line_7ede0(text);
    } else {
        value_6 = rename("/data/leonida/logs/loader.log", (char *)ptr_);
        log_line_7ede0("====");
        if (!value_6) {
            text = "loader.log was over 1 MB: the earlier runs are in loader.log.1";
            goto LABEL_31;
        }
    }
    value_2 = 0;
LABEL_33:
    log_printf_7eef0("LeonidaLoader 2.0, menu %s, built Dec 29 2026 06:46:21, for games 01.002.001 and 01.003.001", buffer_1);
    text_2 = startup_data_445ed90;
    text_3 = strchr(startup_data_445ed90, 10);
    if (text_3) {
        text_4 = text_3;
        do {
            *text_4 = 0;
            log_line_7ede0(text_2);
            text_2 = text_4 + 1;
            text_4 = strchr(text_4 + 1, 10);
        } while (text_4);
    }
    if (value_3)
        log_printf_7eef0("warn: folders: %d folder(s) / file(s) could not be made or moved (lines above)", value_3);
    pointer_2 = ptr_;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    ptr_[3].m256_f32[2] = 0.0;
    *(Vec256 *)((char *)ptr_ + 8) = block_ae98e0;
    update_sha256_836a0(ptr_, "abc", 3);
    ((int64 (*)())finish_sha256_839d0)(ptr_, buf, -1.56712498683446e-22);
    *(uint64 *)&buf[0] = 159;
    memset(ptr_, 0, 160);
    if (sysctlbyname("kern.version", ptr_, buf, 0, 0))
        LOW16(ptr_[0].m256_f32[0]) = 63;
    while (LOW8(pointer_2->m256_f32[0])) {
        if (LOW8(pointer_2->m256_f32[0]) == 10) {
            LOW8(pointer_2->m256_f32[0]) = 0;
            break;
        }
        pointer_2 = (Vec256 *)((char *)pointer_2 + 1);
    }
    firmware_version = get_firmware_version();
    log_printf_3 = log_printf_7eef0("console: firmware 0x%08x, kernel %s", firmware_version, (char *)ptr_);
    if (value_2) {
        notify_and_log_7efb0(
            "a Leonida loader is already running (waiting for ps5debug or GTA VI, or serving the menu). Nothing was done.");
        value_7 = 17;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 17, log_printf_3);
        return value_7;
    }
    firmware_version_2 = get_firmware_version();
    snprintf((char *)ptr_, 8u, "%x.%02x", HIGH8(firmware_version_2), BYTE2(firmware_version_2));
    notify_and_log_7efb0("Loader 2.0 started, firmware %s. Looking for GTA VI...");
    find_game_process_id_7f0c0(1);
    if (!access("/data/leonida/config/goodloader.off", 0)) {
        text_5 = "switched off on the page PC mods";
        goto LABEL_54;
    }
    if (!(uint32)folder_has_pc_mods_92e00("/data/leonida/mods/thirdparty/asi", 4) &&
        !(uint32)folder_has_pc_mods_92e00("/data/leonida/mods/thirdparty/dll", 4)) {
        value_32 = 0;
        while (1) {
            text_22 = "dll";
            if ((value_32 & 1) == 0)
                text_22 = "asi";
            snprintf((char *)buf, 0x60u, "/mnt/usb%d/leonida/mods/thirdparty/%s", value_32 >> 1, text_22, log_printf_3);
            if ((uint32)folder_has_pc_mods_92e00((char *)buf, 4))
                break;
            if (++value_32 == 16) {
                text_5 = "no .asi or .dll in /data/leonida/mods/thirdparty/asi or /dll, on a USB drive neither";
                goto LABEL_54;
            }
        }
    }
    local_port_socket = ((int64 (*)())open_local_port_socket_92fb0)(7441, 1, log_printf_3);
    pointer_3 = __error();
    if (local_port_socket >= 0) {
        close(local_port_socket);
        goto LABEL_289;
    }
    if (*pointer_3 != 48) {
    LABEL_289:
        remove("/data/leonida/mods/thirdparty/.goodloader/stop");
        buf[0] = block_ab7330;
        local_port_socket_2 = ((int64 (*)())open_local_port_socket_92fb0)(9021, 0, AS_DOUBLE(2));
        LOW8(ptr_[0].m256_f32[0]) = 0;
        if (local_port_socket_2 < 0) {
            value_31 = *__error();
            if (value_31)
                goto LABEL_301;
        } else {
            local_port_socket_3 = local_port_socket_2;
            setsockopt(local_port_socket_2, 0xFFFF, 4102, buf, 0x10u);
            setsockopt(local_port_socket_3, 0xFFFF, 4101, buf, 0x10u);
            if (&startup_data_347fa68 != &startup_data_2dd06f0) {
                text_20 = (char *)&startup_data_2dd06f0;
                value_27 = &startup_data_347fa68 - &startup_data_2dd06f0;
                while (1) {
                    value_28 = send(local_port_socket_3, text_20, value_27, 0);
                    if (value_28 <= 0)
                        break;
                    text_20 += value_28;
                    value_27 -= value_28;
                    if (!value_27)
                        goto LABEL_294;
                }
                if (value_28)
                    value_31 = *__error();
                else
                    value_31 = 32;
                close(local_port_socket_3);
                if (!value_31)
                    goto LABEL_343;
            LABEL_301:
                text_21 = strerror(value_31);
                log_printf_2 =
                    log_printf_7eef0("PC mods: GoodLoader not started: the ELF loader on port %d does not take it (%s)", 9021, text_21);
                goto LABEL_55;
            }
        LABEL_294:
            shutdown(local_port_socket_3, 1);
            value_29 = recv(local_port_socket_3, ptr_, 0xC7u, 0);
            if (value_29 > 0) {
                *((uint8 *)ptr_[0].m256_f32 + value_29) = 0;
                *((uint8 *)ptr_[0].m256_f32 + strcspn((char *)ptr_, "\r\n")) = 0;
            }
            close(local_port_socket_3);
        }
    LABEL_343:
        text_25 = ": ";
        if (!LOW8(ptr_[0].m256_f32[0]))
            text_25 = &byte_a816a4;
        log_printf_2 = log_printf_7eef0("PC mods: GoodLoader sent to the ELF loader (%u bytes)%s%s",
                                        (uint32)&startup_data_347fa68 - (uint32)&startup_data_2dd06f0, text_25, ptr_);
        goto LABEL_55;
    }
    text_5 = "it is running already";
LABEL_54:
    log_printf_2 = log_printf_7eef0("PC mods: GoodLoader not started: %s", text_5);
LABEL_55:
    startup_data_355401c = 0;
    pointer_4 = fopen("/data/leonida/config/vipatch.cfg", "r");
    pointer_5 = pointer_4;
    ptr_[0].m256_f32[0] = 0.0;
    if (pointer_4) {
        if (fscanf(pointer_4, "%x", ptr_) == 1)
            vipatch_config_mask_v1003 = LOW32(ptr_[0].m256_f32[0]) & 0x7FFFFFF;
        fclose(pointer_5);
    }
    if ((vipatch_config_mask_v1003 & 0x2000000) == 0)
        vipatch_config_mask_v1003 |= 0x2000040u;
    text_6 = "read";
    if (!pointer_5)
        text_6 = "not there (defaults)";
    *(double *)&log_printf_4 = log_printf_7eef0("VI-Patches: %s %s: 0x%x", "/data/leonida/config/vipatch.cfg", text_6, log_printf_2);
    check_vipatch_crash_guard_7f9c0();
    firmware_version_3 = get_firmware_version();
    is_game_image_low_v1003 = firmware_version_3 < 0x14000000;
    if (firmware_version_3 < 0x14000000) {
        wait_2 = wait_for_ps5debug_7f2e0();
        if (wait_2)
            return wait_2;
    }
    text_7 = &byte_a816a4;
    value_8 = -1;
    pointer_25 = 0;
    hook_location_6 = 0;
    LOW32(p_s1) = 0;
    text_67 = &byte_a816a4;
    pointer_24 = (Vec256 *)"PPSA not readable";
    value_162 = data_3554020;
    if (!data_3554024)
        text_7 = 0;
    value_9 = 0;
    value_10 = 0;
    value_159 = (int64)text_7;
    while (2) {
        game_process_id_7f0c0 = find_game_process_id_7f0c0(0);
        game_process_pid_v1003 = game_process_id_7f0c0;
        if (game_process_id_7f0c0 <= 0) {
            if (ps5debug_socket_v1003 >= 0) {
                close(ps5debug_socket_v1003);
                ps5debug_socket_v1003 = -1;
                goto LABEL_78;
            }
        LABEL_90:
            text_9 = (char *)value_159;
            if (game_process_id_7f0c0 < 0) {
                vipatch_unsafe_mask_v1003 = 0;
                vipatch_failed_mask_v1003 = 0;
                vipatch_applied_mask_v1003 = 0;
                is_120hz_patch_applied_v1003 = 0;
                output_120hz_state_v1003 = 0;
                is_game_code_locked_v1003 = 0;
                firmware_version_4 = get_firmware_version();
                value_8 = -1;
                value_162 = 1;
                is_game_image_low_v1003 = firmware_version_4 < 0x14000000;
                if (vipatch_applying_since_v1003 && !(uint32)check_third_party_mod_crash_7f670())
                    check_vipatch_crash_guard_7f9c0();
                text_8 = "start GTA VI";
                if (text_9)
                    goto LABEL_219;
            } else {
                text_8 = "?";
                if (value_159)
                    goto LABEL_219;
            }
            goto LABEL_97;
        }
        if (is_ps5debug_retry_needed_v1003 == 1 && ps5debug_socket_v1003 < 0 && connect_ps5debug_7f570()) {
            close(ps5debug_socket_v1003);
            text_8 = "ps5debug not reachable";
            ps5debug_socket_v1003 = -1;
            game_process_pid_v1003 = 0;
            goto LABEL_218;
        }
    LABEL_78:
        game_process_id_7f0c0 = game_process_pid_v1003;
        if (game_process_pid_v1003 <= 0)
            goto LABEL_90;
        if (game_process_pid_v1003 == startup_int_4460db8)
            goto LABEL_150;
        verify_kernel_data_base_2 = 0;
        startup_int_4460db8 = game_process_pid_v1003;
        if (game_process_pid_v1003 != previous_game_process_id_v1003 && (uint32)locate_game_image_7fb50())
            verify_kernel_data_base_2 = verify_kernel_data_base(game_image_base_v1003, read_game_memory_locked_93590);
        if ((verify_kernel_data_base_2 & 0x80000000) != 0 || verify_kernel_data_base_2 == 3) {
            loader_sign_value_v1003 = verify_kernel_data_base_2 >> 31;
            previous_game_process_id_v1003 = game_process_pid_v1003;
        }
        if (verify_kernel_data_base_2 != 3 && (int)verify_kernel_data_base_2 > 0)
            goto LABEL_150;
        if (!value_162) {
            if ((vipatch_config_mask_v1003 & 0x4000000) != 0)
                log_line_7ede0("120 Hz: the game was already running: it goes in at the next game start (send the loader before the game)");
            goto LABEL_150;
        }
        if ((vipatch_config_mask_v1003 & 0x4000000) != 0) {
            *(uint64 *)vector_6.m256_f32 = 0;
            LOW32(buffer_2[0]) = 0;
            is_120hz_patch_applied_v1003 = 0;
            output_120hz_state_v1003 = 0;
            memset(buffer_3, 0, 17);
            *(uint64 *)&log_printf_4 = 0;
            memset(&vector_5, 0, sizeof(vector_5));
            memset(&vector_4, 0, sizeof(vector_4));
            if (kill(game_process_pid_v1003, 17)) {
                pointer_6 = __error();
                *(double *)&log_printf_4 = log_printf_7eef0("120 Hz: the game could not be stopped (errno %d), nothing done", *pointer_6);
                goto LABEL_150;
            }
            if (is_ps5debug_broken_v1003) {
                value_11 = 0;
                text_10 = ", ps5debug connection lost";
                value_12 = 0;
                goto LABEL_148;
            }
            value_13 = 0;
            LOW32(value_160) = -1;
            *(uint64 *)buffer_6 = 0;
            symbol_4 = 0;
            value_158 = 0;
            value_161 = 0;
            LOW32(n) = value_8;
            while (2) {
                if ((uint32)value_13) {
                    kill(game_process_pid_v1003, 19);
                    usleep(0x1388u);
                    kill(game_process_pid_v1003, 17);
                    value_8 = n;
                }
                value_14 = 1;
                if (buffer_3[0]) {
                LABEL_108:
                    if (value_14) {
                        LOW32(value_15) = value_160;
                        if ((int)value_160 < 0) {
                            LOW32(value_15) = 1;
                            if (*(uint64 *)buffer_3 ^ 0x3035383341535050LL | *(uint16 *)&buffer_3[8] ^ 0x30LL) {
                                if (*(uint64 *)buffer_3 ^ 0x3435313041535050LL | *(uint16 *)&buffer_3[8] ^ 0x37LL) {
                                    read_game_content_version_806e0(buffer_3, buf);
                                    value_15 = is_game_title_confirmed_v1003 != 0;
                                }
                            }
                        }
                    } else {
                        LOW32(value_15) = value_160;
                    }
                    if (!value_15) {
                        current_is_ps5debug_broken_v1003 = is_ps5debug_broken_v1003;
                        value_12 = value_13;
                    LABEL_146:
                        value_11 = value_158;
                        text_10 = &byte_a816a4;
                        if ((current_is_ps5debug_broken_v1003 & 1) != 0)
                            text_10 = ", ps5debug connection lost";
                    LABEL_148:
                        *(double *)&log_printf_4 =
                            log_printf_7eef0("120 Hz: not put in (title '%s', libSceVideoOut Open 0x%lx, slot 0x%lx after %d steps%s)",
                                             buffer_3, value_11, *(uint64 *)vector_6.m256_f32, value_12, text_10);
                    LABEL_149:
                        kill(game_process_pid_v1003, 19);
                        break;
                    }
                    LOW32(value_160) = value_15;
                    if ((int)locate_game_image_7fb50() > 0) {
                        verify_kernel_data_base_3 = 0;
                        if (game_process_pid_v1003 != previous_game_process_id_v1003 && (uint32)locate_game_image_7fb50())
                            verify_kernel_data_base_3 = verify_kernel_data_base(game_image_base_v1003, read_game_memory_locked_93590);
                        if ((verify_kernel_data_base_3 & 0x80000000) != 0 || verify_kernel_data_base_3 == 3) {
                            loader_sign_value_v1003 = verify_kernel_data_base_3 >> 31;
                            previous_game_process_id_v1003 = game_process_pid_v1003;
                        }
                        if (verify_kernel_data_base_3 != 3 && (int)verify_kernel_data_base_3 > 0)
                            goto LABEL_149;
                        if (game_process_pid_v1003 == previous_game_process_id_v1003) {
                            pthread_mutex_lock(&game_memory_lock_v1003);
                            dynlib_handle_by_name = ((int64 (*)())find_dynlib_handle_by_name)((uint32)game_process_pid_v1003,
                                                                                              "libSceVideoOut.sprx", buffer_2, 0.0);
                            if (dynlib_handle_by_name == 0 && LOW32(buffer_2[0]) != 0) {
                                symbol = resolve_symbol_by_name(game_process_pid_v1003, buffer_2[0], "sceVideoOutOpen");
                                value_152 = value_13;
                                value_13 = symbol;
                                *(uint64 *)vector_4.m256_f32 = symbol;
                                symbol_4 = resolve_symbol_by_name(game_process_pid_v1003, buffer_2[0], "sceVideoOutIsOutputSupported");
                                *(uint64 *)&vector_4.m256_f32[2] = symbol_4;
                                symbol_2 = resolve_symbol_by_name(game_process_pid_v1003, buffer_2[0], "sceVideoOutConfigureOutput");
                                value_8 = n;
                                value_158 = value_13;
                                value_161 = value_13;
                                LOW32(value_13) = value_152;
                                *(uint64 *)buffer_6 = symbol_2;
                                *(uint64 *)&vector_4.m256_f32[4] = symbol_2;
                            }
                            pthread_mutex_unlock(&game_memory_lock_v1003);
                            if (value_161) {
                                if (!(uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                    (int)game_image_base_v1003 + 175401720, &vector_6, 8)) {
                                    if (*(uint64 *)buffer_6 && symbol_4 && value_158 && *(uint64 *)vector_6.m256_f32 &&
                                        *(uint64 *)vector_6.m256_f32 != 149715078 &&
                                        *(uint64 *)vector_6.m256_f32 != game_image_base_v1003 + 153909382) {
                                        text_17 = "our hook";
                                        if (*(uint64 *)vector_6.m256_f32 == game_image_base_v1003 + 153927184)
                                            goto LABEL_246;
                                        text_17 = "our hook";
                                        if (*(uint64 *)vector_6.m256_f32 == game_image_base_v1003 + 175414304)
                                            goto LABEL_246;
                                        current_is_game_image_low_v1003 = is_game_image_low_v1003;
                                        if (*(uint64 *)vector_6.m256_f32 != value_158 || is_game_image_low_v1003 != 0) {
                                            text_17 = "another tool's hook (VI-Patch 120 Hz?)";
                                            if (*(uint64 *)vector_6.m256_f32 != value_158) {
                                            LABEL_246:
                                                output_120hz_state_v1003 = 1;
                                                clock_gettime(4, buf);
                                                hook_wait_started_at_v1003 =
                                                    1000LL * *(uint64 *)&buf[0] + *((uint64 *)&buf[0] + 1) / 0xF4240uLL;
                                                *(double *)&log_printf_4 =
                                                    log_printf_7eef0("120 Hz: the Open slot already holds %s (0x%lx), left as it is",
                                                                     text_17, *(uint64 *)vector_6.m256_f32);
                                                goto LABEL_149;
                                            }
                                            if (!loader_sign_value_v1003) {
                                            LABEL_254:
                                                value_25 = value_13 + 1;
                                                if (!current_is_game_image_low_v1003) {
                                                    text_19 = "its data is not 01.003.001's, or not there yet";
                                                    if (game_version_match_count_v1003 >= 10 &&
                                                        (text_19 = "its data is not 01.003.001's, or not there yet",
                                                         verify_script_engine_checksums_80200()) &&
                                                        (check_game_code_lock_802f0(), mark_vipatches_applying_85a80(),
                                                         (text_19 = install_entry_hook_93610(&vector_4)) == 0)) {
                                                        output_120hz_state_v1003 = 1;
                                                        clock_gettime(4, buf);
                                                        hook_wait_started_at_v1003 =
                                                            1000LL * *(uint64 *)&buf[0] + *((uint64 *)&buf[0] + 1) / 0xF4240uLL;
                                                        *(double *)&log_printf_4 =
                                                            log_printf_7eef0("120 Hz: the game's code is locked, sceVideoOutOpen slot "
                                                                             "0x%lx -> 0x%lx behind its constants (Open 0x%lx, %d steps)",
                                                                             game_image_base_v1003 + 175401720,
                                                                             game_image_base_v1003 + 175414304, value_158, value_25);
                                                    } else {
                                                        *(double *)&log_printf_4 =
                                                            log_printf_7eef0("120 Hz: the game's code is locked, %s: left out", text_19);
                                                    }
                                                    goto LABEL_269;
                                                }
                                                if (!is_ps5debug_retry_needed_v1003 &&
                                                    (connect_ps5debug_7f570() || (uint32)check_debugger_version_93110((char *)ptr_))) {
                                                    close(ps5debug_socket_v1003);
                                                    text_18 = "120 Hz: no ps5debug-NG that fits on port 744 yet: left out";
                                                    ps5debug_socket_v1003 = -1;
                                                    is_ps5debug_broken_v1003 = 0;
                                                    goto LABEL_268;
                                                }
                                                if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                   (int)game_image_base_v1003 + 153909376, &s1, 6) ||
                                                    LOW32(s1.m256_f32[0]) ^ 0xF27225FF | LOW16(s1.m256_f32[1]) ^ 0x147 ||
                                                    (uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                   (int)game_image_base_v1003 + 4198464, &s1, 16) ||
                                                    (log_printf_4 = startup_block_ab8d70 ^ *(uint128 *)s1.m256_f32,
                                                     !v_ptestz((Vec128)log_printf_4, (Vec128)log_printf_4))) {
                                                    text_18 =
                                                        "120 Hz: the game's code is not 01.003.001 (or not readable yet), nothing written";
                                                    goto LABEL_268;
                                                }
                                                *(uint64 *)&buf[0] = 0;
                                                read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                       game_image_base_v1003 + 246296576, buf, 8);
                                                if (!*(uint64 *)&buf[0] &&
                                                    !(uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                    (int)game_image_base_v1003 + 246300288, &s1, 64)) {
                                                    wide_1 = *(uint128 *)s1.m256_f32;
                                                    wide_2 = *(uint128 *)&s1.m256_f32[4];
                                                    *(uint128 *)vector_1.m256i_i8 =
                                                        JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)s1.m256_f32) | buffer_5[0];
                                                    *(uint128 *)&vector_1.m256i_u64[2] =
                                                        JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&s1.m256_f32[4]) | buffer_5[1];
                                                    log_printf_4 = *(uint128 *)vector_1.m256i_i8;
                                                    if (v256_ptestz(vector_1, vector_1))
                                                        goto LABEL_982;
                                                }
                                                game_display_settings_address_v1003 = game_image_base_v1003 + 246296192;
                                                if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                   (int)game_image_base_v1003 + 246296192, &s1, 64) ||
                                                    (wide_3 = *(uint128 *)s1.m256_f32, wide_4 = *(uint128 *)&s1.m256_f32[4],
                                                     *(uint128 *)vector_2.m256i_i8 =
                                                         JOIN128(*((uint64 *)&wide_3 + 1), *(uint64 *)s1.m256_f32) | buffer_5[0],
                                                     *(uint128 *)&vector_2.m256i_u64[2] =
                                                         JOIN128(*((uint64 *)&wide_4 + 1), *(uint64 *)&s1.m256_f32[4]) | buffer_5[1],
                                                     log_printf_4 = *(uint128 *)vector_2.m256i_i8, !v256_ptestz(vector_2, vector_2))) {
                                                    game_display_settings_address_v1003 = game_image_base_v1003 + 246300288;
                                                    *(double *)&log_printf_4 = log_printf_7eef0(
                                                        "120 Hz: other mods use both places for its state (0x%lx, 0x%lx), left out",
                                                        game_image_base_v1003 + 246300288, game_image_base_v1003 + 246296192);
                                                } else {
                                                LABEL_982:
                                                    if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                       (int)game_image_base_v1003 + 153916160,
                                                                                       (int64)&startup_data_447af80, 11520) ||
                                                        (free_code_gap_93880 =
                                                             find_free_code_gap_93880(&startup_data_447af80, 0x2B10u, 137),
                                                         free_code_gap_93880 < 0)) {
                                                        text_18 =
                                                            "120 Hz: no room for its code behind the game's, other mods fill it: left out";
                                                        game_display_settings_address_v1003 = game_image_base_v1003 + 246300288;
                                                    } else {
                                                        value_26 = free_code_gap_93880;
                                                        mark_vipatches_applying_85a80();
                                                        game_display_settings_address_v1003_2 = game_display_settings_address_v1003;
                                                        value_160 = value_26 + game_image_base_v1003 + 153916160;
                                                        LOW8(value_161) =
                                                            game_display_settings_address_v1003 == game_image_base_v1003 + 246300288;
                                                        copy_code_relocated_93910(
                                                            (uint32)buf, (uint32)&data_b467d0, 137, game_image_base_v1003 + 153927184,
                                                            value_26 + game_image_base_v1003 + 153916160, game_image_base_v1003 + 246300288,
                                                            64, game_display_settings_address_v1003 - (game_image_base_v1003 + 246300288));
                                                        if (((value_26 == 11024) & (uint8)value_161) == 0)
                                                            *(double *)&log_printf_4 =
                                                                log_printf_7eef0("120 Hz: another mod sits at its place, code moved to "
                                                                                 "0x%lx, state to 0x%lx",
                                                                                 value_160, game_display_settings_address_v1003_2);
                                                        patch_game_code_2 = ((int64 (*)())patch_game_code_85c50)(value_160, 0, buf, 137,
                                                                                                                 *(double *)&log_printf_4);
                                                        if (patch_game_code_2 == 2 || patch_game_code_2 < 0) {
                                                            *(double *)&log_printf_4 =
                                                                log_printf_7eef0("120 Hz: cave 0x%lx not free (%d), nothing hooked",
                                                                                 value_160, patch_game_code_2);
                                                            goto LABEL_269;
                                                        }
                                                        if (!(uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                                                             game_display_settings_address_v1003, &vector_4,
                                                                                             64)) {
                                                            *(uint64 *)&wide_11 = value_160;
                                                            if (!(uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003,
                                                                                                 (int)game_image_base_v1003 + 175401720,
                                                                                                 (int64)&wide_11, 8)) {
                                                                *(uint64 *)&wide_11 = 0;
                                                                read_game_memory_81670((void *)(uint32)game_process_pid_v1003,
                                                                                       game_image_base_v1003 + 175401720, &wide_11, 8);
                                                                if ((uint64)wide_11 == value_160) {
                                                                    output_120hz_state_v1003 = 1;
                                                                    clock_gettime(4, &wide_11);
                                                                    hook_wait_started_at_v1003 =
                                                                        1000 * wide_11 + *((uint64 *)&wide_11 + 1) / 0xF4240uLL;
                                                                    *(double *)&log_printf_4 = log_printf_7eef0(
                                                                        "120 Hz: sceVideoOutOpen slot 0x%lx -> cave 0x%lx (Open 0x%lx, "
                                                                        "IsOutputSupported 0x%lx, ConfigureOutput 0x%lx, %d steps)",
                                                                        game_image_base_v1003 + 175401720, value_160,
                                                                        *(uint64 *)vector_4.m256_f32, *(uint64 *)&vector_4.m256_f32[2],
                                                                        *(uint64 *)&vector_4.m256_f32[4], value_25);
                                                                    goto LABEL_269;
                                                                }
                                                            }
                                                        }
                                                        text_18 = "120 Hz: the slot write FAILED";
                                                    }
                                                LABEL_268:
                                                    log_line_7ede0(text_18);
                                                }
                                            LABEL_269:
                                                value_8 = n;
                                                goto LABEL_149;
                                            }
                                        } else {
                                            check_game_fingerprint_7fcc0();
                                            current_is_game_image_low_v1003 = is_game_image_low_v1003;
                                            if (game_version_match_count_v1003 != 0 && game_version_match_count_v1003 < 10 &&
                                                is_game_image_low_v1003 == 0) {
                                                do {
                                                    kill(game_process_pid_v1003, 19);
                                                    usleep(0x1388u);
                                                    kill(game_process_pid_v1003, 17);
                                                    check_game_fingerprint_7fcc0();
                                                    current_is_game_image_low_v1003 = is_game_image_low_v1003;
                                                } while (game_version_match_count_v1003 && game_version_match_count_v1003 <= 9 &&
                                                         !is_game_image_low_v1003);
                                            }
                                            if (!loader_sign_value_v1003)
                                                goto LABEL_254;
                                        }
                                        log_line_7ede0("120 Hz: nobody knows this version of the game: left out");
                                        goto LABEL_269;
                                    }
                                    value_161 = value_158;
                                }
                            } else {
                                value_161 = 0;
                            }
                        }
                    }
                } else {
                    if ((uint32)read_game_title_id_80400(buffer_3)) {
                        buffer_3[0] = 0;
                    } else if (buffer_3[0]) {
                        goto LABEL_108;
                    }
                    if ((uint32)get_firmware_version() >= 0x14000000 && (uint32)value_13 >= 0x14) {
                        value_14 = buffer_3[0] != 0;
                        goto LABEL_108;
                    }
                }
                current_is_ps5debug_broken_v1003 = is_ps5debug_broken_v1003;
                value_12 = value_13 + 1;
                if ((uint32)value_13 > 0x4AE)
                    goto LABEL_146;
                value_13 = value_12;
                if ((is_ps5debug_broken_v1003 & 1) != 0)
                    goto LABEL_146;
                continue;
            }
        }
    LABEL_150:
        if (game_process_pid_v1003 == value_8)
            goto LABEL_158;
        verify_kernel_data_base_4 = 0;
        if (game_process_pid_v1003 != previous_game_process_id_v1003 && (uint32)locate_game_image_7fb50())
            verify_kernel_data_base_4 = verify_kernel_data_base(game_image_base_v1003, read_game_memory_locked_93590);
        if ((verify_kernel_data_base_4 & 0x80000000) != 0 || verify_kernel_data_base_4 == 3) {
            loader_sign_value_v1003 = verify_kernel_data_base_4 >> 31;
            previous_game_process_id_v1003 = game_process_pid_v1003;
        }
        if (verify_kernel_data_base_4 != 3 && (int)verify_kernel_data_base_4 > 0) {
            value_30 = value_159 != 0;
            if (ps5debug_socket_v1003 >= 0) {
                close(ps5debug_socket_v1003);
                ps5debug_socket_v1003 = -1;
            }
            data_3554020 = value_162;
            data_3554024 = value_30;
            log_line_7ede0("this game is not 01.003.001 but the other version this loader knows: its program goes on");
            return 64;
        }
        if (game_process_pid_v1003 == value_8) {
        LABEL_158:
            text_8 = "?";
            if (value_8 == game_process_pid_v1003)
                goto LABEL_159;
        LABEL_218:
            text_9 = (char *)value_159;
            if (value_159) {
            LABEL_219:
                if (text_8 != text_9) {
                LABEL_220:
                    value_23 = hook_location_6 + 1;
                    if ((int)hook_location_6 < 4) {
                        LOW32(p_s1) = 0;
                        if (game_process_pid_v1003 <= 0)
                            *(double *)&log_printf_4 =
                                log_printf_7eef0("waiting for GTA VI... Start the game and load story mode: the menu loads by itself.",
                                                 *(double *)&log_printf_4);
                        else
                            *(double *)&log_printf_4 = log_printf_7eef0("waiting for story mode: %s...", text_8);
                    } else {
                        LOW32(p_s1) = 0;
                        *(double *)&log_printf_4 = log_printf_7eef0("waiting: %s", text_8);
                    }
                    value_10 = 1;
                    value_159 = (int64)text_8;
                    hook_location_6 = value_23;
                    goto LABEL_225;
                }
            LABEL_98:
                value_10 = 1;
                LOW32(p_s1) = 0;
                if ((uint32)(-286331153 * value_9) <= 0x11111111) {
                    LOW32(p_s1) = 0;
                    *(double *)&log_printf_4 = log_printf_7eef0("waiting %ds: %s (pid %d, hud children %u)", value_9, text_8,
                                                                game_process_pid_v1003, hud_movie_child_count_v1003);
                }
                goto LABEL_225;
            }
        LABEL_97:
            notify_and_log_7efb0("waiting for GTA VI... Start the game and load story mode: the menu loads by itself.");
            if (text_8 != text_9)
                goto LABEL_220;
            goto LABEL_98;
        }
        game_image_7fb50 = locate_game_image_7fb50();
        if (game_image_7fb50) {
            if (is_game_image_low_v1003) {
                if ((is_ps5debug_retry_needed_v1003 & 1) == 0) {
                    wait_2 = wait_for_ps5debug_7f2e0();
                    if (wait_2)
                        return wait_2;
                }
            }
        }
        if (game_image_7fb50) {
            check_game_fingerprint_2 = 0;
            if (!is_game_code_locked_v1003)
                check_game_fingerprint_2 = check_game_fingerprint_7fcc0();
        } else {
            check_game_fingerprint_2 = -1;
        }
        if (is_ps5debug_broken_v1003 == 1)
            goto LABEL_610;
        LOW32(value_157) = value_10;
        if (((check_game_fingerprint_2 >= 0) &
             (uint8)(is_game_code_locked_v1003 | is_ps5debug_retry_needed_v1003 | (check_game_fingerprint_2 != 0))) != 0) {
        LABEL_189:
            memset(ptr_, 0, 17);
            if ((uint32)read_game_title_id_80400(ptr_))
                log_printf_7eef0("warn: title id not readable");
            text_12 = (char *)buf;
            text_13 = (char *)ptr_;
            if (!LOW8(ptr_[0].m256_f32[0]))
                text_13 = "PPSA38500";
            game_content_version_806e0 = read_game_content_version_806e0(text_13, buf);
            if (!game_content_version_806e0)
                text_12 = "unknown";
            text_14 = game_content_version_806e0;
            if (!game_content_version_806e0)
                text_14 = "no param.json readable";
            *(double *)&log_printf_4 = log_printf_7eef0("game version: %s (%s)", text_12, text_14);
            if (check_game_fingerprint_2) {
                if (LOW8(ptr_[0].m256_f32[0])) {
                    if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                        *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                        pointer_24 = ptr_;
                        if (!is_game_title_confirmed_v1003) {
                            notify_and_log_7efb0("the running game is %s, not GTA VI. Start GTA VI first.");
                            value_7 = 8;
                        LABEL_357:
                            log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", value_7, *(double *)&log_printf_4);
                            return value_7;
                        }
                    } else {
                        pointer_24 = ptr_;
                    }
                }
                notify_and_log_7efb0("GTA VI %s, %s is not supported, nothing was changed. This menu works only on game versions "
                                     "01.002.001 and 01.003.001.");
                value_7 = 9;
                goto LABEL_357;
            }
            if (game_content_version_806e0 && *(uint64 *)&buf[0] ^ 0x302E3330302E3130LL | *(uint64 *)((char *)buf + 3) ^ 0x3130302E333030LL)
                *(double *)&log_printf_4 =
                    log_printf_7eef0("warn: param.json says %s, build bytes match 01.003.001: continuing", (char *)buf);
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                *(double *)&log_printf_4 =
                    log_printf_7eef0("warn: title id '%s' (known: PPSA38500, PPSA01547), build bytes match", (char *)ptr_);
            }
            if (game_image_7fb50 < 0) {
                notify_and_log_7efb0(
                    "the console loaded GTA VI at a place the menu cannot work with (0x%lx). Restart the game and send the loader again.");
                value_7 = 18;
                goto LABEL_357;
            }
            LOW32(n) = game_process_pid_v1003;
            game_memory_map_80930 = find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, 0x9200000000LL, &vector_4, 0);
            pointer_25 = 0;
            if (game_memory_map_80930) {
                *(uint64 *)s1.m256_f32 = 0;
                read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0, &s1, 8);
                if (*(uint64 *)s1.m256_f32 == 0x324C4E454D534242LL) {
                    read_saved_theme_name_80c20();
                    text_24 = "the menu is already loaded (%s). Restart the game to load a new version.";
                LABEL_330:
                    notify_and_log_7efb0(text_24);
                    value_7 = 15;
                    log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 15, *(double *)&log_printf_4);
                    return value_7;
                }
            }
            text_15 = &byte_a816a4;
            if (game_memory_map_80930 > 0)
                text_15 = ", ctrl page left from an earlier attempt (reused)";
            *(double *)&log_printf_4 = log_printf_7eef0("pid %d, title %s, build 01.003.001 ok%s", (uint32)game_process_pid_v1003, ptr_,
                                                        text_15, *(double *)&log_printf_4);
            firmware_version_6 = get_firmware_version();
            snprintf((char *)&s1, 8u, "%x.%02x", HIGH8(firmware_version_6), BYTE2(firmware_version_6));
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x3035383341535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x30LL &&
                *(uint64 *)ptr_[0].m256_f32 ^ 0x3435313041535050LL | LOW16(ptr_[0].m256_f32[2]) ^ 0x37LL) {
                text_16 = "GTA VI 01.003.001, %s, firmware %s: EXPERIMENTAL. Nobody has tried this edition yet.";
            } else {
                text_16 = "GTA VI 01.003.001, %s, firmware %s: supported.";
            }
            notify_and_log_7efb0(text_16);
            pointer_7 = pointer_25;
            LOW8(pointer_7) = game_memory_map_80930 > 0;
            value_8 = n;
            value_10 = value_157;
            text_8 = "?";
            LOW32(p_s1) = 0;
            pointer_25 = pointer_7;
            if ((uint32)n != game_process_pid_v1003)
                goto LABEL_218;
        } else {
            firmware_version_5 = (uint32)get_firmware_version() < 0x14000000;
            game_version_match_count_v1003_2 = game_version_match_count_v1003;
            if (!firmware_version_5 && game_version_match_count_v1003 >= 2) {
                if ((uint32)game_version_match_count_v1003 > 9 ||
                    (*(uint64 *)ptr_[0].m256_f32 = 0,
                     read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 234848256, ptr_, 8),
                     *(uint64 *)ptr_[0].m256_f32)) {
                    check_game_fingerprint_2 = 1;
                    verify_data_checksum_2 =
                        verify_data_checksum_93b30("the script interpreter's handlers", game_image_base_v1003 + 170082368, 530, 8u, 139, 1);
                    value_22 = verify_data_checksum_2 | verify_data_checksum_93b30("class and function tables",
                                                                                   game_image_base_v1003 + 170038216, 652, 0x2000u, -1, 1);
                    if (!(value_22 | verify_data_checksum_93b30("constants", game_image_base_v1003 + 153927936, 62, 0x40000u, -1, 0) |
                          (uint32)engine_checksum_mismatch_v1003)) {
                        check_game_code_lock_802f0();
                        check_game_fingerprint_2 = 0;
                    }
                    goto LABEL_189;
                }
                game_version_match_count_v1003_2 = game_version_match_count_v1003;
            }
            text_8 = "game is starting";
            if (game_version_match_count_v1003_2 >= 10)
                text_8 = "the game's code cannot be read (a locked copy?)";
            if (!game_image_7fb50)
                text_8 = "the console does not say yet where the game is";
            if (value_8 != game_process_pid_v1003)
                goto LABEL_218;
        }
    LABEL_159:
        LOW32(buf[0]) = 1;
        game_memory_81670 = read_game_memory_81670((void *)value_8, (int)game_image_base_v1003 + 187724160, buf, 4);
        text_8 = "loading screen";
        if (!(LOW32(buf[0]) | game_memory_81670)) {
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 234848256, ptr_, 8);
            value_16 = LOW32(ptr_[0].m256_f32[0]);
            text_8 = "no character loaded yet";
            if (*(uint64 *)ptr_[0].m256_f32) {
                text_8 = "no character loaded yet";
                if (*(uint64 *)ptr_[0].m256_f32 >= 0x100000u && (*(uint64 *)ptr_[0].m256_f32 & 0xFFFFFF800000000FLL) == 0) {
                    *(uint64 *)ptr_[0].m256_f32 = 0;
                    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_16, ptr_, 8);
                    text_8 = "character not ready";
                    if (*(uint64 *)ptr_[0].m256_f32 >= (uint64)(game_image_base_v1003 + 0x400000) &&
                        *(uint64 *)ptr_[0].m256_f32 < (uint64)(game_image_base_v1003 + 0x10000000)) {
                        text_8 = 0;
                        hud_movie_object_v1003 = find_hud_movie_object_81310();
                        if (!hud_movie_object_v1003)
                            text_8 = "HUD not on screen (loading, pause menu or cutscene)";
                    }
                }
            }
        }
        enable_120hz_output_80d60();
        if (value_8 == game_process_pid_v1003 && !vipatch_unsafe_mask_v1003) {
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory_81670((void *)value_8, game_image_base_v1003 + 234848256, ptr_, 8);
            vipatch_unsafe_mask_v1003 = 0x80000000;
            if (*(uint64 *)ptr_[0].m256_f32 && (*(uint64 *)ptr_[0].m256_f32 & 0xFFFFFF800000000FLL) == 0 &&
                *(uint64 *)ptr_[0].m256_f32 >= 0x100000u) {
                apply_saved_vipatches_81180(64);
                text_11 = "VI-Patches: story mode (or the title screen) loaded: \"(restart)\" patches work from the next start, the rest "
                          "go in with the menu (send the loader"
                          " before you load story mode)";
                if ((vipatch_config_mask_v1003 & 0x1FC7BF) == 0)
                    goto LABEL_217;
            } else {
                value_17 = value_9;
                value_18 = value_10;
                value_19 = value_8;
                value_20 = value_162;
                value_21 = 2082815;
                if (!value_162)
                    value_21 = 2047;
                apply_saved_vipatches_81180(value_21);
                value_41 = value_20 == 0;
                value_8 = value_19;
                value_10 = value_18;
                value_9 = value_17;
                if (!value_41)
                    goto LABEL_217;
                text_11 = "VI-Patches: the game was already running: \"(restart)\" patches wait for the next start";
                value_162 = 0;
                if ((*(uint16 *)((uint8 *)&vipatch_config_mask_v1003 + 1) & 0x1FC0) == 0)
                    goto LABEL_217;
            }
            log_line_7ede0(text_11);
        }
    LABEL_217:
        if (text_8)
            goto LABEL_218;
        LOW32(p_s1) = (uint32)p_s1 + 1;
        if ((int)p_s1 < 3 * (value_10 != 0) + 2) {
        LABEL_225:
            if (is_ps5debug_broken_v1003 == 1)
                goto LABEL_610;
            if (game_process_pid_v1003 < 0 && (vipatch_config_mask_v1003 & 0x4000000) != 0) {
                value_24 = 100;
                do {
                    if ((int)find_game_process_id_7f0c0(0) >= 0)
                        break;
                    usleep(0x4E20u);
                    --value_24;
                } while (value_24);
            } else {
                sleep(2u);
            }
            value_9 += 2;
            continue;
        }
        break;
    }
    unmap_unused_image_gap(3);
    is_hud_search_logged_v1003 = 1;
    find_hud_movie_object_81310();
    is_hud_search_logged_v1003 = 0;
    log_printf_5 = log_printf_7eef0("in story mode: hud 0x%lx (%u children)", hud_movie_object_v1003, hud_movie_child_count_v1003);
    process_ucred_field = get_process_ucred_field((uint32)game_process_pid_v1003);
    kernel_root_vnode = read_kernel_root_vnode();
    text_23 = "sandboxed (menu.log may not open)";
    if (process_ucred_field == kernel_root_vnode)
        text_23 = "not sandboxed";
    log_printf_6 =
        log_printf_7eef0("game root dir 0x%lx, system root 0x%lx: %s", process_ucred_field, kernel_root_vnode, text_23, log_printf_5);
    value_156 = (((uint8)is_game_code_locked_v1003 ^ 1) << 7) + 128;
    if (loader_startup_descriptor_v1003 < 0) {
        value_37 = open("/data/leonida/run/install.lock", 514, 438, log_printf_6);
        loader_startup_descriptor_v1003 = value_37;
        if (value_37 < 0) {
            pointer_11 = __error();
            text_28 = strerror(*pointer_11);
            log_printf_7eef0("install lock: no file (%s), going on without it", text_28);
        } else {
            if (!flock(value_37, 6))
                goto LABEL_313;
            value_38 = 0;
            if (*__error() == 35) {
                log_printf_7eef0("install lock: GoodLoader is working in the game, waiting for it");
                usleep(0x186A0u);
                if (!flock(loader_startup_descriptor_v1003, 6))
                    goto LABEL_313;
                value_38 = 100;
                while (*__error() == 35 && value_38 < 0x4E20) {
                    usleep(0x186A0u);
                    value_38 += 100;
                    if (!flock(loader_startup_descriptor_v1003, 6))
                        goto LABEL_313;
                }
            }
            if (*__error() == 35) {
                text_30 = "still taken";
            } else {
                pointer_12 = __error();
                text_30 = strerror(*pointer_12);
            }
            log_printf_7eef0("install lock: %s after %d ms, going on", text_30, value_38);
            if (loader_startup_descriptor_v1003 >= 0)
                close(loader_startup_descriptor_v1003);
            loader_startup_descriptor_v1003 = -1;
        }
    }
LABEL_313:
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175401080, ptr_, 8);
    value_33 = *(uint64 *)ptr_[0].m256_f32;
    if (!is_ps5debug_broken_v1003) {
        value_36 = 0;
        do {
            if (value_33 < game_image_base_v1003 + 153927680)
                break;
            if (value_33 >= game_image_base_v1003 + 246300672)
                break;
            if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_33, ptr_, 9))
                break;
            if (*(uint64 *)ptr_[0].m256_f32 ^ 0x52565750E5894855LL | LOW8(ptr_[0].m256_f32[2]) ^ 0x51LL)
                break;
            usleep(0xC350u);
            *(uint64 *)ptr_[0].m256_f32 = 0;
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175401080, ptr_, 8);
            value_33 = *(uint64 *)ptr_[0].m256_f32;
            if (value_36 > 0x62)
                break;
            ++value_36;
        } while ((is_ps5debug_broken_v1003 & 1) == 0);
    }
    *(uint64 *)&log_printf_4 = 0;
    memset(ptr_, 0, 33);
    game_memory_map = find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, value_33, &s1, ptr_);
    if (!value_33 || (is_ps5debug_broken_v1003 & 1) != 0) {
        notify_and_log_7efb0("pad input slot holds 0x%lx (broken by another mod?). Restart the game.");
    LABEL_332:
        value_7 = 12;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 12, *(double *)&log_printf_4);
        return value_7;
    }
    game_memory_map_2 = game_memory_map;
    if (value_33 >= game_image_base_v1003 + 153927680 && value_33 < game_image_base_v1003 + 246300672 &&
        !(uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_33, buf, 9) &&
        !(*(uint64 *)&buf[0] ^ 0x52565750E5894855LL | BYTE8(buf[0]) ^ 0x51LL)) {
        text_32 = "another mod loader is busy in the game. Send the loader again in a moment.";
    LABEL_388:
        notify_and_log_7efb0(text_32);
        goto LABEL_332;
    }
    if (game_memory_map_2 < 0) {
        value_34 = 0;
        value_35 = 0;
    } else if (!game_memory_map_2 || (value_34 = 0, value_35 = 0, !strstr((char *)ptr_, "libScePad"))) {
        *(double *)&log_printf_4 =
            log_printf_7eef0("another mod hooks the controller (0x%lx: Web Trainer, basic-menu?). Leonida chains after it.", value_33);
        value_35 = 1;
        value_34 = 1;
    }
    pointer_8 = (Vec256 *)"map unknown";
    value_159 = 0;
    if (game_memory_map_2 > 0)
        pointer_8 = ptr_;
    log_printf_7eef0("pad slot 0x%lx (%s)", value_33, pointer_8, *(double *)&log_printf_4);
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 174223040, ptr_, 8);
    text_26 = *(char **)ptr_[0].m256_f32;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    text_27 = (char *)&data_1d4fbf0 + game_image_base_v1003;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175355536, ptr_, 8);
    *(double *)&log_printf_4 = log_printf_7eef0("OnAcquire slot 0x%lx (expected 0x%lx), ImageCreator slot 0x%lx (expected 0x%lx)", text_26,
                                                text_27, *(uint64 *)ptr_[0].m256_f32, game_image_base_v1003 + 151369200);
    if (text_26 != (char *)&data_1d4fbf0 + game_image_base_v1003) {
        notify_and_log_7efb0(
            "conflict with another mod at GFx OnAcquire 0x%lx (holds 0x%lx). Menu cannot draw: close the other menu/patch.");
        goto LABEL_370;
    }
    pointer_9 = fopen("/data/leonida/config/dbg_skip.txt", "rb");
    if (pointer_9) {
        pointer_10 = pointer_9;
        *(uint128 *)ptr_[0].m256_f32 = 0u;
        fread(ptr_, 1u, 0xFu, pointer_9);
        fclose(pointer_10);
        value_159 = strtol((char *)ptr_, 0, 0);
        *(double *)&log_printf_4 =
            log_printf_7eef0("dbg_skip.txt: %d (1 underwater hooks, 2 FPS sites, 4 ImageCreator hook) left out", value_159);
    }
    *(uint64 *)ptr_[0].m256_f32 = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175355536, ptr_, 8);
    value_39 = *(uint64 *)ptr_[0].m256_f32 == game_image_base_v1003 + 151369200 && (value_159 & 4) == 0;
    if (!value_39) {
        ++value_35;
        *(double *)&log_printf_4 =
            log_printf_7eef0("conflict with another mod at ImageCreator 0x%lx: menu blur off.", game_image_base_v1003 + 175355536);
    }
    apply_saved_vipatches_81180(0x200000);
    LOW8(p_s1) = value_39;
    if (is_game_code_locked_v1003) {
        if (is_ps5debug_broken_v1003 != 1) {
            hook_location_6 = 0;
            text_67 = &byte_a816a4;
            goto LABEL_401;
        }
    LABEL_400:
        text_36 = "lost the connection to ps5debug. Nothing was changed; restart ps5debug and try again.";
    LABEL_611:
        notify_and_log_7efb0(text_36);
        value_7 = 13;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 13, *(double *)&log_printf_4);
        return value_7;
    }
    BYTE4(buf[0]) = 0;
    LOW32(buf[0]) = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 117018331, buf, 5);
    current_game_image_base_v1003 = game_image_base_v1003;
    value_40 = game_image_base_v1003 + *(int *)((char *)buf + 1) + 117018336;
    if (value_40 == game_image_base_v1003 + 4198464 && LOW8(buf[0]) == 232) {
        text_29 = 0;
        hook_location_6 = game_image_base_v1003 + 117018331;
        goto LABEL_394;
    }
    if (LOW8(buf[0]) == 232) {
        LOW8(ptr_[0].m256_f32[2]) = 0;
        *(uint64 *)ptr_[0].m256_f32 = 0;
        read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + *(uint32 *)((char *)buf + 1) + 117018336,
                               ptr_, 9);
        current_game_image_base_v1003 = game_image_base_v1003;
        text_29 = "call redirected by unknown mod";
        hook_location_6 = 0;
        value_41 = (*(uint64 *)ptr_[0].m256_f32 ^ 0x5F0000003915FF57LL | LOW8(ptr_[0].m256_f32[2]) ^ 0xE9LL) == 0;
        text_33 = "old Leonida hook, restart the game";
    } else {
        if (LOW8(buf[0]) != 233) {
            text_29 = "code changed by unknown mod";
            hook_location_6 = 0;
            goto LABEL_394;
        }
        LOW8(ptr_[0].m256_f32[1]) = 0;
        ptr_[0].m256_f32[0] = 0.0;
        read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + *(uint32 *)((char *)buf + 1) + 117018336,
                               ptr_, 5);
        current_game_image_base_v1003 = game_image_base_v1003;
        if (LOW8(ptr_[0].m256_f32[0]) == 0xE8 && value_40 + *(int *)((char *)ptr_[0].m256_f32 + 1) + 5 == game_image_base_v1003 + 4198464) {
            text_31 = "another mod's detour";
            hook_location_6 = value_40;
            if (value_40 == game_image_base_v1003 + 153917440)
                text_31 = "VI-Patch \"No clothing\"";
            text_29 = 0;
            text_67 = text_31;
            goto LABEL_394;
        }
        text_33 = "VI-Patch \"No clothing\"";
        text_29 = "unknown detour";
        hook_location_6 = 0;
        value_41 = value_40 == game_image_base_v1003 + 153917440;
    }
    if (value_41)
        text_29 = text_33;
LABEL_394:
    value_42 = current_game_image_base_v1003 + 117018331;
    if (text_29) {
        *(double *)&log_printf_4 = log_printf_7eef0("PPID site 0x%lx: %02x %02x %02x %02x %02x -> 0x%lx (%s)", value_42, LOW8(buf[0]),
                                                    BYTE1(buf[0]), BYTE2(buf[0]), BYTE3(buf[0]), BYTE4(buf[0]), value_40, text_29);
        if (is_ps5debug_broken_v1003)
            goto LABEL_400;
        value_162 = value_35 + 1;
        *(double *)&log_printf_4 = log_printf_7eef0("OPTIONS WILL DO NOTHING (the menu only shows): the game code at 0x%lx is changed "
                                                    "(%s). Use the original 01.003.001 game without other pa"
                                                    "tches/backport changes there.",
                                                    game_image_base_v1003 + 117018331, text_29);
        text_34 = text_67;
    } else {
        text_35 = "original";
        if (*text_67)
            text_35 = text_67;
        *(double *)&log_printf_4 = log_printf_7eef0("PPID site 0x%lx: %02x %02x %02x %02x %02x -> 0x%lx (%s)", value_42, LOW8(buf[0]),
                                                    BYTE1(buf[0]), BYTE2(buf[0]), BYTE3(buf[0]), BYTE4(buf[0]), value_40, text_35);
        if (is_ps5debug_broken_v1003)
            goto LABEL_400;
    LABEL_401:
        text_34 = text_67;
        if (*text_67) {
            value_162 = value_35 + 1;
            *(double *)&log_printf_4 = log_printf_7eef0("script hook chained into %s.", text_67);
        } else {
            value_162 = value_35;
        }
    }
    value_43 = &data_10ea3c8 - (uint8 *)data_e1bac0;
    if ((uint64)(&data_10ea3c8 - (uint8 *)data_e1bac0) < 0x40)
        goto LABEL_438;
    if (LOW8(data_e1bac0[1]) != 2)
        goto LABEL_438;
    if (unk_E1BAF6 != 56)
        goto LABEL_438;
    value_44 = *(uint64 *)&data_e1bac0[8];
    value_157 = 4;
    n = value_44;
    if (value_44 > &data_10ea3c8 - (uint8 *)data_e1bac0)
        goto LABEL_438;
    value_160 = unk_E1BAE8;
    if (56 * value_157 > value_43 - n || unk_E1BAE8 > value_43)
        goto LABEL_438;
    pointer_24 = (Vec256 *)(0xBLL + 4);
    if (value_43 - value_160 < 0x3C0)
        goto LABEL_438;
    text_67 = text_34;
    value_45 = 0;
    value_46 = 0;
    text_37 = (char *)data_e1bac0 + n;
    text_38 = (char *)&data_e1bac0[10] + n;
    do {
        if (*(uint32 *)((char *)data_e1bac0 + n + value_46) == 1) {
            value_47 = *(uint64 *)&text_38[value_46 - 8];
            value_48 = *(uint64 *)&text_38[value_46];
            if (value_47 > value_48)
                goto LABEL_438;
            if (value_43 < *(uint64 *)&text_38[value_46 - 32])
                goto LABEL_438;
            if (value_47 > value_43 - *(uint64 *)&text_38[value_46 - 32])
                goto LABEL_438;
            firmware_version_5 = __CFADD__(*(uint64 *)&text_38[value_46 - 24], value_48);
            value_49 = *(uint64 *)&text_38[value_46 - 24] + value_48;
            if (firmware_version_5)
                goto LABEL_438;
            if (value_49 > value_45)
                value_45 = value_49;
        }
        value_46 += 56;
    } while (56 * value_157 != value_46);
    compute_sha256_81970(data_e1bac0, &data_10ea3c8 - (uint8 *)data_e1bac0, &vector_6);
    value_50 = 3;
    value_51 = -1640531527;
    pointer_13 = &vector_4;
    do {
        value_52 = value_50;
        value_50 += 5;
        value_53 = value_51 ^ startup_data_b46970[value_52 & 0xF];
        value_51 -= 1640531527;
        LOW32(pointer_13->m256_f32[0]) = value_53 ^ 0x7369676E;
        pointer_13 = (Vec256 *)((char *)pointer_13 + 4);
    } while (value_50 != 83);
    decode_hidden_32_bytes_819d0(buffer_2);
    value_54 = 0;
    for (j = 0; j != 64; ++j) {
        value_55 = *((uint8 *)vector_4.m256_f32 + j) ^ startup_data_b35d80[j];
        value_56 = value_54 | value_55;
        value_54 = value_56;
    }
    if (value_56) {
        verify_signed_digest_2 = ((int64 (*)())verify_signed_digest)(&vector_4, &vector_6, buffer_2, &vector_4);
        LOW8(verify_signed_digest_2) = verify_signed_digest_2 == 1;
        LOW32(value_158) = verify_signed_digest_2;
    } else {
        LOW32(value_158) = 0;
    }
    menu_seal_record_81a40 = read_menu_seal_record_81a40(buf);
    value_57 = 0;
    value_161 = 0;
    if (!menu_seal_record_81a40) {
        verify_menu_seal_record_2 = verify_menu_seal_record_81b80(buf, value_45);
        LOW8(verify_menu_seal_record_2) = (uint32)verify_menu_seal_record_2 == 0;
        value_161 = verify_menu_seal_record_2;
    }
    for (k = 0; k != 32; ++k) {
        value_58 = *((uint8 *)vector_6.m256_f32 + k) ^ startup_data_b35dc0[k];
        value_57 |= value_58;
    }
    for (m = 0; m != 56; ++m)
        buffer_3[m] = startup_data_36871f8[m];
    if (*(uint32 *)buffer_3 == 1195463756) {
        value_59 = 0;
        for (ii = 0; ii != 32; ++ii) {
            value_60 = *((uint8 *)vector_6.m256_f32 + ii) ^ buffer_3[ii + 24];
            value_61 = value_59 | value_60;
            value_59 = value_61;
        }
        value_57 |= value_61;
    }
    if (((uint8)value_158 ^ 1) + 2 * ((uint8)value_161 ^ 1) + 4 * (value_57 != 0)) {
    LABEL_438:
        text_39 = "Loader error E-31: download Leonida again from the official link.";
        goto LABEL_439;
    }
    value_62 = 0;
    value_63 = value_157;
    value_152 = 0;
    do {
        if (*(uint32 *)text_37 == 1 && *((uint64 *)text_37 + 2) + *((uint64 *)text_37 + 5) > value_62)
            value_62 = *((uint64 *)text_37 + 2) + *((uint64 *)text_37 + 5);
        text_37 += 56;
        --value_63;
    } while (value_63);
    value_64 = (value_62 + 0x3FFF) & 0xFFFFC000;
    if (pointer_24) {
        text_40 = (char *)data_e1bac0 + value_160;
        for (jj = 0; jj != pointer_24; jj = (Vec256 *)((char *)jj + 1)) {
            value_65 = *(uint32 *)&text_40[64 * (uint64)jj + 4];
            value_66 = *(uint64 *)&text_40[64 * (uint64)jj + 24];
            value_67 = *(uint64 *)&text_40[64 * (uint64)jj + 32];
            if (value_65 == 4) {
                value_73 = value_66 + value_67;
                if (value_66 < value_73) {
                    while (*(uint32 *)((char *)&data_e1bac0[2] + value_66) == 8 &&
                           *(uint64 *)((char *)data_e1bac0 + value_66) + 8LL <= (uint64)value_64) {
                        value_66 += 24LL;
                        if (value_66 >= value_73)
                            goto LABEL_449;
                    }
                    text_39 = "menu image has an unsupported relocation (rebuild the menu).";
                LABEL_439:
                    notify_and_log_7efb0(text_39);
                LABEL_440:
                    value_7 = 6;
                    log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 6, *(double *)&log_printf_4);
                    return value_7;
                }
            } else if (value_65 == 19 && value_67 >= 8) {
                text_41 = (char *)data_e1bac0 + value_66;
                value_68 = 8;
                value_69 = 0;
                value_70 = 0;
                do {
                    value_71 = *(uint64 *)&text_41[value_70];
                    value_70 = value_68;
                    if ((value_71 & 1) != 0) {
                        value_72 = value_69 + 8;
                        for (kk = 1; kk != 64; ++kk) {
                            if (_bittest64(&value_71, kk) && value_72 > value_64)
                                goto LABEL_470;
                            value_72 += 8LL;
                        }
                        value_69 += 504;
                    } else {
                        value_69 = value_71 + 8;
                        if (value_71 + 8 > (uint64)value_64) {
                        LABEL_470:
                            text_39 = "menu image has a bad packed relocation (rebuild the menu).";
                            goto LABEL_439;
                        }
                    }
                    value_68 = value_70 + 8;
                } while (value_70 + 8 <= value_67);
            }
        LABEL_449:;
        }
    }
    if (value_64 >= 0x1000001) {
        notify_and_log_7efb0("menu image 0x%x is larger than 0x%x (rebuild the menu smaller).");
        goto LABEL_440;
    }
    game_symbol = resolve_game_symbol_81dd0("1jfXLRVzisc");
    symbol_4 = resolve_game_symbol_81dd0("ejekcaNQNq0");
    game_symbol_6 = resolve_game_symbol_81dd0("-o5uEDpN+oY");
    game_symbol_7 = game_symbol;
    if (!game_symbol) {
        text_36 = "could not resolve libkernel in the game (sceKernelUsleep).";
        goto LABEL_611;
    }
    if (game_symbol_6 == 0 || symbol_4 == 0)
        log_line_7ede0("warn: no console clock functions - Time menu sync hidden");
    nid = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "1G3lF1Gg1k8");
    if (!nid)
        nid = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "1G3lF1Gg1k8");
    *(uint64 *)&wide_11 = nid;
    *(uint32 *)buffer_6 = nid == 0;
    nid_2 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "4wSze92BhLI");
    if (!nid_2)
        nid_2 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "4wSze92BhLI");
    *((uint64 *)&wide_11 + 1) = nid_2;
    *(uint32 *)buffer_6 += nid_2 == 0;
    nid_3 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "UK2Tl2DWUns");
    if (!nid_3)
        nid_3 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "UK2Tl2DWUns");
    *(uint64 *)nid_11 = nid_3;
    *(uint32 *)buffer_6 += nid_3 == 0;
    nid_4 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "1-LFLmRFxxM");
    if (!nid_4)
        nid_4 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "1-LFLmRFxxM");
    *(uint64 *)&nid_11[8] = nid_4;
    *(uint32 *)buffer_6 += nid_4 == 0;
    nid_5 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "52NcYU9+lEo");
    if (!nid_5)
        nid_5 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "52NcYU9+lEo");
    *(uint64 *)&nid_11[16] = nid_5;
    *(uint32 *)buffer_6 += nid_5 == 0;
    nid_6 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "oib76F-12fk");
    if (!nid_6)
        nid_6 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "oib76F-12fk");
    *(uint64 *)&nid_12 = nid_6;
    *(uint32 *)buffer_6 += nid_6 == 0;
    nid_7 = resolve_nid_in_process((uint32)game_process_pid_v1003, 1, "Cg4srZ6TKbU");
    if (!nid_7)
        nid_7 = resolve_nid_in_process((uint32)game_process_pid_v1003, 8193, "Cg4srZ6TKbU");
    *((uint64 *)&nid_12 + 1) = nid_7;
    *(uint32 *)buffer_6 += nid_7 == 0;
    pthread_mutex_lock(&game_memory_lock_v1003);
    value_151 = 0;
    dynlib_handle =
        ((int64 (*)())find_dynlib_handle_by_name)((uint32)game_process_pid_v1003, "libScePad.sprx", &value_151, *(double *)&log_printf_4);
    if (dynlib_handle == 0 && value_151 != 0) {
        nid_8 = resolve_nid_in_process((uint32)game_process_pid_v1003, value_151, "q1cHNfGycLI");
        pthread_mutex_unlock(&game_memory_lock_v1003);
        text_42 = &byte_a816a4;
        nid_13 = nid_8;
        if (!nid_8)
            text_42 = " - taps shorter than a frame stay unseen";
    } else {
        pthread_mutex_unlock(&game_memory_lock_v1003);
        text_42 = " - taps shorter than a frame stay unseen";
        nid_13 = 0;
    }
    log_printf_7eef0("scePadRead in game: 0x%lx%s", nid_13, text_42);
    game_symbol_9 = resolve_game_symbol_81dd0("kc+LEEIYakc");
    game_symbol_8 = resolve_game_symbol_81dd0("UqDGjXA5yUM");
    log_printf_7eef0("libkernel in game: usleep 0x%lx gettimeofday 0x%lx utc2local 0x%lx open 0x%lx write 0x%lx (%d log fns missing)",
                     game_symbol_7, symbol_4, game_symbol_6, (uint64)wide_11, *((uint64 *)&wide_11 + 1), *(uint32 *)buffer_6);
    *(uint64 *)&log_printf_4 = 0;
    memset(ptr_, 0, 33);
    value_149 = 0x9200400000LL;
    game_memory_map_3 = find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, 0x9200400000LL, 0, ptr_);
    *(uint64 *)s1.m256_f32 = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0, &s1, 8);
    if (*(uint64 *)s1.m256_f32 == 0x324C4E454D534242LL ||
        game_memory_map_3 > 0 && *(uint64 *)ptr_[0].m256_f32 ^ 0x4D6164696E6F654CLL | LOW32(ptr_[0].m256_f32[2]) ^ 0x756E65LL) {
        read_saved_theme_name_80c20();
        text_24 = "the menu is already loaded or loading (%s). Restart the game to load a new version.";
        goto LABEL_330;
    }
    LOW32(value_150) = value_64 + 0x8000;
    menu_system_memory_size_v1003 = value_64 + 0x8000;
    if (game_symbol_8 == 0 || game_symbol_9 == 0) {
        text_43 = "sceKernelMapNamedSystemFlexibleMemory";
        menu_install_stage_v1003 = 1;
        if (game_symbol_9)
            text_43 = "munmap";
        *(double *)&log_printf_4 = log_printf_7eef0("system memory: this firmware has no %s", text_43, 0.0);
    }
    counter_file_81e20 = read_counter_file_81e20("/data/leonida/config/sysmem.applying");
    value_74 = value_64 >= 0x200001;
    if (counter_file_81e20) {
        text_44 = ": the old way";
        if (value_64 >= 0x200001)
            text_44 = &byte_a816a4;
        value_74 = 0;
        *(double *)&log_printf_4 = log_printf_7eef0(
            "system memory: the game closed the last time the menu went in this way (%d in a row, /data/leonida/config/sysmem.applying)%s",
            counter_file_81e20, text_44, *(double *)&log_printf_4);
        if (value_64 >= 0x200001) {
            notify_and_log_7efb0("the game closed the last time the menu was loading. If it happens again: send "
                                 "/data/leonida/logs/loader.log to the Discord.");
            value_74 = 1;
        }
    }
    current_menu_install_stage_v1003 = (uint32)menu_install_stage_v1003;
    value_75 = is_game_code_locked_v1003 | value_74;
    if (menu_install_stage_v1003 || !(value_75 & 1 | (counter_file_81e20 == 0))) {
        if ((value_75 & 1) != 0) {
        LABEL_641:
            notify_and_log_7efb0("%s");
            goto LABEL_642;
        }
        value_78 = (int64)pointer_25;
        if (pointer_25)
            value_78 = 0x9200000000LL;
        LOW8(current_menu_install_stage_v1003) = pointer_25 != 0;
        current_menu_install_stage_v1003_2 = current_menu_install_stage_v1003;
        game_memory_5 = value_78;
    LABEL_522:
        value_79 = 0x200000;
        if ((uint32)value_150 < 0x200000)
            value_79 = value_150;
        menu_system_memory_size_v1003 = value_79;
        game_memory_83030 = allocate_game_memory_83030(game_process_pid_v1003, 0x4000, 0x4000);
        current_menu_control_memory_v1003_3 = (char *)game_memory_83030;
        if (game_memory_83030 < 0x4000 || (game_memory_83030 & 0xFFFFFF0000003FFFLL) != 0) {
            LOW8(game_memory_83030) = 1;
            game_symbol_9 = 0;
            current_menu_code_memory_v1003_2 = 0;
            LOW32(pointer_25) = game_memory_83030;
            if ((uint64)current_menu_control_memory_v1003_3 < 0x4000)
                goto LABEL_558;
        } else {
            game_memory = allocate_game_memory_83030(game_process_pid_v1003, 0x8000, 0x10000);
            current_menu_code_memory_v1003_2 = game_memory;
            LOW8(game_memory) = 1;
            game_symbol_9 = 0;
            LOW32(pointer_25) = game_memory;
        }
        goto LABEL_527;
    }
    check_free_system_memory_2 = check_free_system_memory_81e90((uint32)menu_system_memory_size_v1003);
    if ((value_75 & (check_free_system_memory_2 == 0)) == 1)
        goto LABEL_641;
    value_77 = 0x9200000000LL;
    if (!pointer_25)
        value_77 = 0;
    LOW8(value_76) = pointer_25 != 0;
    current_menu_install_stage_v1003_2 = value_76;
    game_memory_5 = value_77;
    if (!check_free_system_memory_2)
        goto LABEL_522;
    long_4460df8 = value_33;
    rollback_pending_value_v1003 = game_symbol_8;
    rollback_memory_size_v1003 = menu_system_memory_size_v1003;
    increment_counter_file_81f90("/data/leonida/config/sysmem.applying");
    if ((uint32)prepare_one_shot_call_82040(value_33)) {
        game_symbol_9 = 0;
        current_menu_code_memory_v1003_2 = 0;
        current_menu_control_memory_v1003_3 = 0;
    } else {
        value_82 = 0x4000;
        if (is_game_code_locked_v1003)
            value_82 = 2415919104LL;
        menu_control_memory_v1003 = allocate_game_system_memory_82810(game_symbol_9, game_symbol_8, value_82, 0x4000);
        current_menu_control_memory_v1003_3 = (char *)menu_control_memory_v1003;
        if (menu_control_memory_v1003) {
            menu_code_memory_v1003 = allocate_game_system_memory_82810(game_symbol_9, game_symbol_8, value_82 + 0x4000, 0x10000);
            current_menu_code_memory_v1003_2 = menu_code_memory_v1003;
            if (!menu_code_memory_v1003 || pointer_25)
                game_system_memory_82810 = game_memory_5;
            else
                game_system_memory_82810 = allocate_game_system_memory_82810(game_symbol_9, game_symbol_8, 0x9200000000LL, 0x4000);
        } else {
            game_system_memory_82810 = game_memory_5;
            current_menu_code_memory_v1003_2 = 0;
        }
        value_154 = game_system_memory_82810;
        if (game_system_memory_82810 == 0x9200000000LL) {
            game_symbol_9 =
                allocate_game_system_memory_82810(game_symbol_9, game_symbol_8, 0x9200400000LL, (uint32)rollback_memory_size_v1003);
            menu_image_address_v1003 = game_symbol_9;
        } else {
            game_symbol_9 = 0;
        }
        if (game_symbol_9 || (is_ps5debug_broken_v1003 & 1) != 0) {
            game_memory_5 = value_154;
        } else {
            game_symbol_2 = game_symbol_8;
            release_game_system_memory_82a60(game_symbol_8, current_menu_control_memory_v1003_3, 0x4000);
            release_game_system_memory_82a60(game_symbol_2, current_menu_code_memory_v1003_2, 0x10000);
            if (!pointer_25)
                release_game_system_memory_82a60(game_symbol_8, value_154, 0x4000);
            menu_code_memory_v1003 = 0;
            menu_control_memory_v1003 = 0;
            current_menu_code_memory_v1003_2 = 0;
            current_menu_control_memory_v1003_3 = 0;
        }
        remove_one_shot_call_82ac0();
    }
    game_process_id = find_game_process_id_7f0c0(0);
    if (game_process_id != -2 && game_process_id != game_process_pid_v1003)
        goto LABEL_608;
    remove("/data/leonida/config/sysmem.applying");
    if (is_ps5debug_broken_v1003 == 1) {
        roll_back_game_changes_82ce0();
        game_process_id_2 = find_game_process_id_7f0c0(0);
        current_game_process_pid_v1003 = game_process_pid_v1003;
        game_process_id_3 = game_process_id_2;
        *(double *)&log_printf_4 = log_printf_7eef0(
            "the step that failed: lost the connection to ps5debug. Restart ps5debug and try again.", *(double *)&log_printf_4);
        if (game_process_id_3 == -2 || game_process_id_3 == current_game_process_pid_v1003)
            goto LABEL_610;
    LABEL_608:
        notify_and_log_7efb0("the game was closed while the menu was loading. Start the game and send the loader in story mode.");
        value_7 = 1;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 1, *(double *)&log_printf_4);
        return value_7;
    }
    if (!game_symbol_9) {
        if ((menu_install_stage_v1003 == 4) | value_75 & 1) {
            roll_back_game_changes_82ce0();
            game_process_id_9 = find_game_process_id_7f0c0(0);
            value_89 = menu_install_stage_v1003 - 1;
            if (game_process_id_9 != -2 && game_process_id_9 != game_process_pid_v1003) {
                if (value_89 > 5)
                    text_49 = "the console has no memory for the menu right now. Restart the console and send the loader in story mode.";
                else
                    text_49 = startup_pointer_a3a450[value_89];
                *(double *)&log_printf_4 = log_printf_7eef0("the step that failed: %s", text_49);
                goto LABEL_608;
            }
            goto LABEL_641;
        }
        rollback_pending_value_v1003 = 0;
        goto LABEL_522;
    }
    LOW32(pointer_25) = 0;
    if ((uint64)current_menu_control_memory_v1003_3 < 0x4000) {
    LABEL_558:
        current_menu_control_memory_v1003 = current_menu_control_memory_v1003_3;
        value_81 = 0;
        value_80 = 0;
        goto LABEL_559;
    }
LABEL_527:
    value_80 = 1;
    current_menu_control_memory_v1003 = (char *)((uint64)current_menu_control_memory_v1003_3 & 0xFFFFFF0000003FFFLL);
    value_81 = 0;
    if (!((((uint64)current_menu_control_memory_v1003_3 & 0xFFFFFF0000003FFFLL) != 0 ||
           current_menu_control_memory_v1003_3 == (uint8 *)&loc_3FFE + 2) |
          ((uint8)current_menu_install_stage_v1003_2 | (uint8)value_34) & 1) &&
        (is_game_code_locked_v1003 & 1) == 0) {
        s1.m256_f32[0] = 0.0;
        memset(ptr_, 0, 33);
        pointer_14 = (Vec256 *)"unmapped?";
        if ((int)find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, 0x4000, &s1, ptr_) > 0)
            pointer_14 = ptr_;
        current_menu_control_memory_v1003 = 0;
        *(double *)&log_printf_4 =
            log_printf_7eef0("low gap taken by the game: 0x4000 is %s (prot %d), T 0x%lx ext 0x%lx", pointer_14, LOW32(s1.m256_f32[0]),
                             current_menu_control_memory_v1003_3, current_menu_code_memory_v1003_2, 0.0);
        value_81 = 1;
        value_80 = 1;
        current_menu_install_stage_v1003_2 = 0;
    }
LABEL_559:
    current_menu_code_memory_v1003 = 0;
    current_menu_control_memory_v1003_2 = 0;
    if (!current_menu_control_memory_v1003)
        current_menu_control_memory_v1003_2 = current_menu_control_memory_v1003_3;
    if (!value_80)
        current_menu_control_memory_v1003_2 = 0;
    menu_control_memory_v1003 = (int64)current_menu_control_memory_v1003_2;
    if (current_menu_code_memory_v1003_2 >= 0x4000 && (current_menu_code_memory_v1003_2 & 0xFFFFFF0000003FFFLL) == 0)
        current_menu_code_memory_v1003 = current_menu_code_memory_v1003_2;
    menu_code_memory_v1003 = current_menu_code_memory_v1003;
    if (rollback_pending_value_v1003) {
        menu_image_address_v1003 = game_symbol_9;
        rollback_memory_size_v1003 = menu_system_memory_size_v1003;
    }
    if ((current_menu_control_memory_v1003_2 == 0) | value_81 & 1 |
        (current_menu_code_memory_v1003_2 < 0x4000 || (current_menu_code_memory_v1003_2 & 0xFFFFFF0000003FFFLL) != 0)) {
        *(double *)&log_printf_4 =
            log_printf_7eef0("T 0x%lx ext 0x%lx", current_menu_control_memory_v1003_3, current_menu_code_memory_v1003_2);
        current_is_ps5debug_broken_v1003_2 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_4 = find_game_process_id_7f0c0(0);
        LOW8(value_83) = game_process_id_4 != game_process_pid_v1003 && game_process_id_4 != -2;
        value_84 = current_is_ps5debug_broken_v1003_2 | value_83;
        if (value_81) {
            if ((value_84 & 1) != 0)
                *(double *)&log_printf_4 = log_printf_7eef0("the step that failed: the game's low memory is taken this session (the menu "
                                                            "would freeze the game). Restart the game and send the loader again.",
                                                            *(double *)&log_printf_4);
            if ((uint8)value_83)
                goto LABEL_608;
            if ((current_is_ps5debug_broken_v1003_2 & 1) == 0) {
                text_45 = "the game's low memory is taken this session (the menu would freeze the game). Restart the game and send the "
                          "loader again.";
                goto LABEL_614;
            }
        LABEL_610:
            text_36 = "lost the connection to ps5debug. Restart ps5debug and try again.";
            goto LABEL_611;
        }
    LABEL_605:
        if ((value_84 & 1) != 0)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: out of game memory (ps5debug alloc failed). Restart the game and send the loader in story mode.",
                *(double *)&log_printf_4);
        if ((uint8)value_83)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_2 & 1) != 0)
            goto LABEL_610;
        text_45 = "out of game memory (ps5debug alloc failed). Restart the game and send the loader in story mode.";
    LABEL_614:
        notify_and_log_7efb0(text_45);
    LABEL_642:
        value_7 = 3;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 3, *(double *)&log_printf_4);
        return value_7;
    }
    ptr_[0].m256_f32[0] = 0.0;
    if ((uint32)set_game_memory_protection_83190(game_process_pid_v1003, current_menu_control_memory_v1003_3, 0x4000u, 7u) ||
        (int)find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, current_menu_control_memory_v1003_3, ptr_, 0) > 0 &&
            (LOW8(ptr_[0].m256_f32[0]) & 4) == 0) {
        current_is_ps5debug_broken_v1003_3 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_5 = find_game_process_id_7f0c0(0);
        value_85 = game_process_id_5 != game_process_pid_v1003 && game_process_id_5 != -2;
        if (current_is_ps5debug_broken_v1003_3 & 1 | value_85)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: could not make the menu code executable (ps5debug PROTECT failed).", *(double *)&log_printf_4);
        text_46 = "could not make the menu code executable (ps5debug PROTECT failed).";
        text_47 = "the game was closed while the menu was loading. Start the game and send the loader in story mode.";
        if ((current_is_ps5debug_broken_v1003_3 & 1) != 0)
            text_46 = "lost the connection to ps5debug. Restart ps5debug and try again.";
        current_is_ps5debug_broken_v1003_4 = current_is_ps5debug_broken_v1003_3;
        value_7 = 1;
        if (!value_85) {
            text_47 = (char *)text_46;
            value_7 = 14 - (current_is_ps5debug_broken_v1003_4 & 1);
        }
        notify_and_log_7efb0(text_47);
        goto LABEL_357;
    }
    if ((uint8)pointer_25) {
        value_86 = value_149;
        game_memory_2 = allocate_game_memory_83030(game_process_pid_v1003, value_149, menu_system_memory_size_v1003);
        game_symbol_9 = value_86;
        if (game_memory_2 != value_86) {
            if (game_memory_2 >= 0x4000 && (game_memory_2 & 0xFFFFFF0000003FFFLL) == 0)
                free_game_memory_83340(game_process_pid_v1003, game_memory_2, menu_system_memory_size_v1003);
            game_symbol_9 = 0;
            log_printf_7eef0("image slot 0x%x at 0x%lx, wanted 0x%lx (game memory budget?)", menu_system_memory_size_v1003, game_memory_2,
                             0x9200400000LL);
        }
    }
    game_symbol_3 = game_symbol_9;
    menu_image_address_v1003 = game_symbol_9;
    rollback_memory_size_v1003 = menu_system_memory_size_v1003;
    *(double *)&log_printf_4 =
        log_printf_7eef0("IMAGE 0x%lx B 0x%lx slot 0x%x T 0x%lx ext 0x%lx", game_symbol_9, 0, menu_system_memory_size_v1003,
                         current_menu_control_memory_v1003_3, current_menu_code_memory_v1003_2);
    if (!game_symbol_3) {
        current_is_ps5debug_broken_v1003_2 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_7 = find_game_process_id_7f0c0(0);
        value_83 = (game_process_id_7 != game_process_pid_v1003) & (uint8)(game_process_id_7 != -2);
        value_84 = current_is_ps5debug_broken_v1003_2 | value_83;
        goto LABEL_605;
    }
    if (!game_memory_5)
        game_memory_5 = allocate_game_memory_83030(game_process_pid_v1003, 0x9200000000LL, 0x4000);
    game_memory_3 = game_memory_5;
    text_48 = " (reused)";
    if (!(uint8)current_menu_install_stage_v1003_2)
        text_48 = &byte_a816a4;
    *(double *)&log_printf_4 = log_printf_7eef0("ctrl 0x%lx%s", game_memory_5, text_48, *(double *)&log_printf_4);
    if (game_memory_3 != 0x9200000000LL) {
        current_is_ps5debug_broken_v1003_6 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_8 = find_game_process_id_7f0c0(0);
        value_88 = game_process_id_8 != game_process_pid_v1003 && game_process_id_8 != -2;
        if (current_is_ps5debug_broken_v1003_6 & 1 | value_88)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: control page did not land at 0x9200000000 (memory taken by another mod?). Restart the game.",
                *(double *)&log_printf_4);
        if (!value_88) {
            if ((current_is_ps5debug_broken_v1003_6 & 1) == 0) {
                notify_and_log_7efb0("control page did not land at 0x9200000000 (memory taken by another mod?). Restart the game.");
                value_7 = 4;
                log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 4, *(double *)&log_printf_4);
                return value_7;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    if (!is_game_code_locked_v1003 &&
        ((uint64)current_menu_control_memory_v1003_3 > 0x7F000000 ||
         hook_location_6 && (uint64)&current_menu_control_memory_v1003_3[-hook_location_6 + 2147483643] >> 32)) {
        current_is_ps5debug_broken_v1003_7 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_10 = find_game_process_id_7f0c0(0);
        value_90 = game_process_id_10 != game_process_pid_v1003 && game_process_id_10 != -2;
        if (current_is_ps5debug_broken_v1003_7 & 1 | value_90)
            *(double *)&log_printf_4 = log_printf_7eef0("the step that failed: hook memory out of reach (0x%lx). Restart the game.",
                                                        current_menu_control_memory_v1003_3);
        if (!value_90) {
            if ((current_is_ps5debug_broken_v1003_7 & 1) == 0) {
                notify_and_log_7efb0("hook memory out of reach (0x%lx). Restart the game.");
                value_7 = 5;
                log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 5, *(double *)&log_printf_4);
                return value_7;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    current_rollback_memory_size_v1003 = value_64;
    if (is_game_code_locked_v1003)
        current_rollback_memory_size_v1003 = rollback_memory_size_v1003;
    if ((uint32)set_game_memory_protection_83190(game_process_pid_v1003, game_symbol_9, current_rollback_memory_size_v1003, 7u)) {
        current_is_ps5debug_broken_v1003_5 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_6 = find_game_process_id_7f0c0(0);
        value_87 = game_process_id_6 != game_process_pid_v1003 && game_process_id_6 != -2;
        if (current_is_ps5debug_broken_v1003_5 & 1 | value_87)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: could not make the menu code executable (ps5debug PROTECT failed).", *(double *)&log_printf_4);
        if (!value_87) {
            if ((current_is_ps5debug_broken_v1003_5 & 1) == 0) {
                notify_and_log_7efb0("could not make the menu code executable (ps5debug PROTECT failed).");
                value_7 = 14;
                log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 14, *(double *)&log_printf_4);
                return value_7;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    ptr_[0].m256_f32[0] = 0.0;
    game_memory_map_4 = find_game_memory_map_80930((void *)(uint32)game_process_pid_v1003, game_symbol_9, ptr_, 0);
    if (!game_memory_map_4 || game_memory_map_4 > 0 && (LOW8(ptr_[0].m256_f32[0]) & 4) == 0) {
        current_is_ps5debug_broken_v1003_8 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_11 = find_game_process_id_7f0c0(0);
        value_91 = game_process_id_11 != game_process_pid_v1003 && game_process_id_11 != -2;
        if (current_is_ps5debug_broken_v1003_8 & 1 | value_91)
            *(double *)&log_printf_4 = log_printf_7eef0("the step that failed: menu memory is not executable (prot %d). Restart the game.",
                                                        LOW32(ptr_[0].m256_f32[0]));
        if (value_91) {
            notify_and_log_7efb0("the game was closed while the menu was loading. Start the game and send the loader in story mode.");
            value_7 = 1;
        } else if ((current_is_ps5debug_broken_v1003_8 & 1) != 0) {
            notify_and_log_7efb0("lost the connection to ps5debug. Restart ps5debug and try again.");
            value_7 = 13;
        } else {
            notify_and_log_7efb0("menu memory is not executable (prot %d). Restart the game.");
            value_7 = 14;
        }
        goto LABEL_357;
    }
    pointer_25 = calloc(1u, value_64);
    if (!pointer_25) {
        current_is_ps5debug_broken_v1003_9 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_12 = find_game_process_id_7f0c0(0);
        value_98 = game_process_id_12 != game_process_pid_v1003 && game_process_id_12 != -2;
        if (current_is_ps5debug_broken_v1003_9 & 1 | value_98)
            *(double *)&log_printf_4 = log_printf_7eef0("the step that failed: loader out of memory.", *(double *)&log_printf_4);
        if (value_98)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_9 & 1) != 0)
            goto LABEL_610;
        text_45 = "loader out of memory.";
        goto LABEL_614;
    }
    pointer_15 = (uint64 *)((char *)&data_e1bac0[8] + n);
    do {
        if (*((uint32 *)pointer_15 - 8) == 1)
            memcpy((char *)pointer_25 + *(pointer_15 - 2), (char *)data_e1bac0 + *(pointer_15 - 3), *pointer_15);
        pointer_15 += 7;
        --value_157;
    } while (value_157);
    if ((uint16)pointer_24) {
        pointer_16 = 0;
        value_160 += (int64)data_e1bac0;
        do {
            value_92 = *(uint32 *)(value_160 + ((uint64)pointer_16 << 6) + 4);
            value_93 = *(uint64 *)(value_160 + ((uint64)pointer_16 << 6) + 24);
            value_94 = *(uint64 *)(value_160 + ((uint64)pointer_16 << 6) + 32);
            if (value_92 == 19) {
                apply_packed_relocations_81d30((int64)data_e1bac0 + value_93, value_94, pointer_25, value_64, game_symbol_9);
            } else if (value_92 == 4) {
                for (mm = value_93 + value_94; value_93 < mm; *(uint64 *)((char *)pointer_25 + value_96) = value_95) {
                    value_95 = game_symbol_9 + *(uint64 *)((char *)&data_e1bac0[4] + value_93);
                    value_96 = *(uint64 *)((char *)data_e1bac0 + value_93);
                    value_93 += 24LL;
                }
            }
            pointer_16 = (Vec256 *)((char *)pointer_16 + 1);
        } while (pointer_16 != pointer_24);
    }
    LOW32(dest[0]) = 0;
    if ((uint32)next_readonly_menu_section_83440(dest, ptr_, &s1, &vector_3)) {
        value_97 = 1;
        do {
            if ((uint64)value_64 < *(uint64 *)s1.m256_f32 || *(uint64 *)vector_3.m256_f32 > (uint64)value_64 - *(uint64 *)s1.m256_f32 ||
                memcmp((char *)pointer_25 + *(uint64 *)s1.m256_f32, (char *)data_e1bac0 + *(uint64 *)ptr_[0].m256_f32,
                       *(uint64 *)vector_3.m256_f32)) {
                value_97 = 0;
            }
        } while ((uint32)next_readonly_menu_section_83440(dest, ptr_, &s1, &vector_3));
        LOW32(value_157) = value_97 == 0;
    } else {
        LOW32(value_157) = 0;
    }
    menu_text_section_83500 = find_menu_text_section_83500((uint64 *)ptr_, &s1, dest);
    LOW8(value_99) = 1;
    LOW32(n) = value_99;
    if (menu_text_section_83500 && dest[0] + *(uint64 *)s1.m256_f32 <= value_64) {
        compute_sha256_81970((int64)pointer_25 + *(uint64 *)s1.m256_f32, dest[0], &vector_3);
        LOW32(n) = 0;
    }
    if ((uint32)rebase_menu_code_offsets_83610(pointer_25, value_64, game_image_base_v1003)) {
        current_is_ps5debug_broken_v1003_10 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_13 = find_game_process_id_7f0c0(0);
        value_100 = game_process_id_13 != game_process_pid_v1003 && game_process_id_13 != -2;
        if (current_is_ps5debug_broken_v1003_10 & 1 | value_100)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: the menu image does not fit its list of addresses (rebuild the loader).", *(double *)&log_printf_4);
        if (!value_100) {
            if ((current_is_ps5debug_broken_v1003_10 & 1) == 0) {
                text_39 = "the menu image does not fit its list of addresses (rebuild the loader).";
                goto LABEL_439;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    *(uint64 *)&log_printf_4 = 0xBB67AE856A09E667LL;
    *(uint64 *)ptr_[0].m256_f32 = 0;
    ptr_[3].m256_f32[2] = 0.0;
    buffer_7[0] = 0;
    *(Vec256 *)((char *)ptr_ + 8) = block_ae98e0;
    if (!(uint8)value_157 && (uint32)next_readonly_menu_section_83440(buffer_7, &s1, dest, buffer_4)) {
        do
            update_sha256_836a0(ptr_, (int64)pointer_25 + dest[0], buffer_4[0]);
        while ((uint32)next_readonly_menu_section_83440(buffer_7, &s1, dest, buffer_4));
    }
    ((int64 (*)())finish_sha256_839d0)(ptr_, &data_4460e20, -1.56712498683446e-22);
    if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, game_symbol_9, pointer_25, value_64)) {
        free_thunk(pointer_25);
        current_is_ps5debug_broken_v1003_11 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_14 = find_game_process_id_7f0c0(0);
        value_101 = game_process_id_14 != game_process_pid_v1003 && game_process_id_14 != -2;
        if (current_is_ps5debug_broken_v1003_11 & 1 | value_101)
            *(double *)&log_printf_4 =
                log_printf_7eef0("the step that failed: writing the menu into the game failed (ps5debug). Restart the game.");
        if (!value_101) {
            if ((current_is_ps5debug_broken_v1003_11 & 1) == 0) {
                text_36 = "writing the menu into the game failed (ps5debug). Restart the game.";
                goto LABEL_611;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, current_menu_code_memory_v1003_2, &startup_data_b35de0, 0x10000);
    memset(ptr_, 0, 0x220u);
    ymmword_4460E40.m256_f32[0] = 3.6296049e12;
    *(uint64 *)ptr_[0].m256_f32 = value_152 ^ 0x324C4E454D534242LL;
    *(uint64 *)&ptr_[0].m256_f32[4] = game_image_base_v1003 + 0x400000;
    *(uint64 *)&ptr_[0].m256_f32[6] = game_symbol_7;
    LOW32(ymmword_4460E40.m256_f32[1]) = (uint8)value_158 + 2 * (uint8)value_161 + 4 * ((uint8)n ^ 1);
    *(Vec256 *)((char *)&menu_control_header_v1003 + 8) = vector_6;
    if (!(uint8)n)
        *(Vec256 *)((char *)&menu_control_header_copy_v1003 + 24) = vector_3;
    game_symbol_4 = game_symbol_9;
    byte_4460ea8 = 1;
    *(uint128 *)&ymmword_4460E60.m256_f32[2] = *(uint128 *)&buffer_3[8];
    *(uint64 *)&wide_5 = *(uint64 *)ymmword_4460E80.m256_f32;
    *(uint64 *)ptr_[15].m256_f32 = startup_long_4460ea0;
    ptr_[12] = menu_control_header_v1003;
    ptr_[14] = startup_data_4460e80;
    ptr_[13] = menu_control_header_copy_v1003;
    *(uint64 *)ptr_[1].m256_f32 = game_symbol_9;
    *(uint64 *)&ptr_[1].m256_f32[2] = value_64;
    *(uint64 *)&ptr_[1].m256_f32[4] = value_33;
    *(uint64 *)&ptr_[1].m256_f32[6] = game_image_base_v1003 + 30735344;
    *(uint64 *)ptr_[8].m256_f32 = hud_movie_object_v1003;
    value_149 = 0x9200000800LL;
    *(uint64 *)s1.m256_f32 = current_menu_code_memory_v1003_2;
    LOW32(n) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x800u, &s1, 8);
    LOW32(value_160) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0, ptr_, 544);
    *(uint64 *)s1.m256_f32 = value_33;
    LOW32(pointer_24) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)0x2CEBF0LL + game_symbol_4, &s1, 8);
    *(uint64 *)s1.m256_f32 = 0x9200000000LL;
    LOW32(value_161) =
        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)((int64 *)0x2CE8C8LL) + game_symbol_4, &s1, 8);
    *(uint64 *)s1.m256_f32 = game_image_base_v1003 + 30735344;
    LOW32(value_158) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)game_symbol_4 + 2943952, &s1, 8);
    *(uint64 *)s1.m256_f32 = nid_13;
    write_game_memory_2 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)game_symbol_4 + 2943992, &s1, 8);
    *(uint64 *)s1.m256_f32 = symbol_4;
    LOW32(value_152) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)game_symbol_4 + 2944000, &s1, 8);
    *(uint64 *)s1.m256_f32 = game_symbol_6;
    LOW32(game_symbol_7) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)game_symbol_4 + 2944008, &s1, 8);
    LOW32(game_symbol_4) =
        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)0x2CEC10LL + game_symbol_4, &wide_11, 56);
    *(uint64 *)s1.m256_f32 = 0;
    value_150 = 0x9200000830LL;
    LOW32(game_symbol_8) = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x830u, &s1, 8);
    current_menu_install_stage_v1003_2 = 0x9200000834LL;
    write_game_memory_3 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x834u, &value_156, 4);
    value_102 = n | value_160 | (uint32)pointer_24 | value_161 | value_152 | value_158 | write_game_memory_2 | write_game_memory_3 |
                game_symbol_8 | game_symbol_7 | game_symbol_4;
    if (is_game_code_locked_v1003 == 1) {
        *(uint64 *)s1.m256_f32 = current_menu_control_memory_v1003_3;
        next_hook_entry_address_v1003 = (int64)(current_menu_control_memory_v1003_3 + 512);
        value_102 |= write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x858u, &s1, 8);
    }
    value_147 = 3;
    write_game_memory_4 = write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x854u, &value_147, 4);
    value_103 = game_image_base_v1003 + 30735344;
    text_50 = (char *)pointer_25;
    wide_6 = *(uint128 *)nid_11;
    log_printf_4 = wide_11;
    nid_9 = nid_12;
    wide_7 = *(uint128 *)&nid_11[8];
    nid_10 = nid_13;
    symbol_3 = symbol_4;
    *(uint64 *)((char *)0x2CEBF0LL + (uint64)pointer_25) = value_33;
    *(int64 *)((char *)((int64 *)0x2CE8C8LL) + (uint64)text_50) = 0x9200000000LL;
    *((uint64 *)text_50 + 367994) = value_103;
    game_symbol_5 = game_symbol_6;
    *((uint64 *)text_50 + 367999) = nid_10;
    *((uint64 *)text_50 + 368000) = symbol_3;
    *((uint64 *)text_50 + 368001) = game_symbol_5;
    AT(uint128, text_50, 2944040) = wide_7;
    AT(uint128, text_50, 2944056) = nid_9;
    *(uint128 *)((char *)0x2CEC10LL + (uint64)text_50) = log_printf_4;
    *(uint128 *)((char *)0x2CEC10LL + (uint64)text_50 + 16) = wide_6;
    clock_gettime(4, &s1);
    value_104 = value_102 | write_game_memory_4;
    value_160 = *(uint64 *)s1.m256_f32;
    n = (0x431BDE82D7B634DBLL * (uint128) * (uint64 *)&s1.m256_f32[2]) >> 64;
    if (!value_104 && value_64) {
        value_105 = 0;
        value_106 = value_64;
        while (1) {
            value_107 = 0x10000;
            if (value_106 < 0x10000)
                value_107 = value_106;
            if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)game_symbol_9 + value_105,
                                               &menu_write_verify_buffer_v1003, value_107) ||
                memcmp(&menu_write_verify_buffer_v1003, (char *)pointer_25 + value_105, value_107)) {
                break;
            }
            value_105 += 0x10000;
            value_106 -= 0x10000;
            if (value_105 >= value_64)
                goto LABEL_709;
        }
        *(double *)&log_printf_4 = log_printf_7eef0("image differs in the game at +0x%x", value_105);
    LABEL_728:
        free_thunk(pointer_25);
        current_is_ps5debug_broken_v1003_13 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_16 = find_game_process_id_7f0c0(0);
        value_110 = game_process_id_16 != game_process_pid_v1003 && game_process_id_16 != -2;
        if (current_is_ps5debug_broken_v1003_13 & 1 | value_110)
            *(double *)&log_printf_4 = log_printf_7eef0(
                "the step that failed: the menu did not reach the game's memory intact (ps5debug write). Restart the game and try again.",
                *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (!value_110) {
            if ((current_is_ps5debug_broken_v1003_13 & 1) == 0) {
                text_36 = "the menu did not reach the game's memory intact (ps5debug write). Restart the game and try again.";
                goto LABEL_611;
            }
            goto LABEL_610;
        }
        goto LABEL_608;
    }
    if (value_104)
        goto LABEL_728;
LABEL_709:
    if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, 0, &menu_write_verify_buffer_v1003, 544) ||
        memcmp(&menu_write_verify_buffer_v1003, ptr_, 0x220u) ||
        (*(uint64 *)s1.m256_f32 = 0, read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_149, &s1, 8),
         *(uint64 *)s1.m256_f32 != current_menu_code_memory_v1003_2)) {
        log_line_7ede0("control block differs in the game");
        goto LABEL_728;
    }
    value_108 = n >> 18;
    free_thunk(pointer_25);
    clock_gettime(4, &s1);
    *(double *)&log_printf_4 =
        log_printf_7eef0("image and control block verified in the game (0x%x bytes, %d ms)", value_64,
                         1000 * (LOW32(s1.m256_f32[0]) - value_160) + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL - value_108);
    if ((uint32)set_up_menu_data_boxes_83f50(current_menu_code_memory_v1003_2)) {
        ++value_162;
        log_line_7ede0("warn: helper box not written: menu.log and settings stay in memory");
    }
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x840u, &vipatch_config_mask_v1003, 4);
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x84Cu, &vipatch_config_mask_v1003, 4);
    if (!is_game_code_locked_v1003)
        mark_vipatches_applying_85a80();
    *(uint64 *)s1.m256_f32 = 0;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175401080, &s1, 8);
    if (*(uint64 *)s1.m256_f32 != value_33) {
        current_is_ps5debug_broken_v1003_14 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_17 = find_game_process_id_7f0c0(0);
        value_111 = game_process_id_17 != game_process_pid_v1003 && game_process_id_17 != -2;
        if (current_is_ps5debug_broken_v1003_14 & 1 | value_111)
            *(double *)&log_printf_4 =
                log_printf_7eef0("the step that failed: another mod changed the controller hook during install. Try again.",
                                 *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_111)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_14 & 1) != 0)
            goto LABEL_610;
        text_32 = "another mod changed the controller hook during install. Try again.";
        goto LABEL_388;
    }
    if (rollback_pending_value_v1003) {
        increment_counter_file_81f90("/data/leonida/config/sysmem.applying");
        is_game_modified_v1003 = 1;
    }
    if ((uint32)write_hook_slot_85af0(game_image_base_v1003 + 175401080, value_33, game_symbol_9 + 719439)) {
        current_is_ps5debug_broken_v1003_12 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_15 = find_game_process_id_7f0c0(0);
        value_109 = game_process_id_15 != game_process_pid_v1003 && game_process_id_15 != -2;
        if (current_is_ps5debug_broken_v1003_12 & 1 | value_109)
            *(double *)&log_printf_4 =
                log_printf_7eef0("the step that failed: could not install the controller hook. Nothing changed, restart the game.",
                                 *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_109)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_12 & 1) != 0)
            goto LABEL_610;
        text_51 = "could not install the controller hook. Nothing changed, restart the game.";
    LABEL_725:
        notify_and_log_7efb0(text_51);
        value_7 = 16;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 16, *(double *)&log_printf_4);
        return value_7;
    }
    record_hook_entry_85be0(game_image_base_v1003 + 175401080, value_33, "pad_hook");
    if ((uint8)p_s1) {
        *(uint64 *)s1.m256_f32 = game_image_base_v1003 + 151369200;
        if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)0x2CEBC8LL + game_symbol_9, &s1, 8) ||
            (*(uint64 *)s1.m256_f32 = 0,
             read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175355536, &s1, 8),
             *(uint64 *)s1.m256_f32 != game_image_base_v1003 + 151369200)) {
            ++value_162;
            *(double *)&log_printf_4 = log_printf_7eef0("ImageCreator changed by another mod: menu blur off.", *(double *)&log_printf_4,
                                                        *(double *)&wide_7, *(double *)&wide_5);
        } else if ((uint32)write_hook_slot_85af0(game_image_base_v1003 + 175355536, *(int64 *)s1.m256_f32, game_symbol_9 + 713839)) {
            *(uint64 *)s1.m256_f32 = game_image_base_v1003 + 151369200;
            write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 175355536, &s1, 8);
            --installed_hook_count_v1003;
            ++value_162;
            *(double *)&log_printf_4 =
                log_printf_7eef0("blur hook failed: menu without blur.", *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        } else {
            record_hook_entry_85be0(game_image_base_v1003 + 175355536, game_image_base_v1003 + 151369200, "img_hook");
        }
    }
    *(uint64 *)s1.m256_f32 = 0;
    p_s1 = &s1;
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, game_image_base_v1003 + 174223040, &s1, 8);
    if (*(uint8 **)s1.m256_f32 != (uint8 *)((char *)&data_1d4fbf0 + game_image_base_v1003)) {
        current_is_ps5debug_broken_v1003_16 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_19 = find_game_process_id_7f0c0(0);
        value_113 = game_process_id_19 != game_process_pid_v1003 && game_process_id_19 != -2;
        if (current_is_ps5debug_broken_v1003_16 & 1 | value_113)
            *(double *)&log_printf_4 =
                log_printf_7eef0("the step that failed: another mod changed GFx OnAcquire 0x%lx during install. Nothing changed.",
                                 game_image_base_v1003 + 174223040);
        if (value_113)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_16 & 1) != 0)
            goto LABEL_610;
        notify_and_log_7efb0("another mod changed GFx OnAcquire 0x%lx during install. Nothing changed.");
    LABEL_370:
        value_7 = 11;
        log_printf_7eef0("exit %d (log: /data/leonida/logs/loader.log)", 11, *(double *)&log_printf_4);
        return value_7;
    }
    if ((uint32)write_hook_slot_85af0(game_image_base_v1003 + 174223040, *(int64 *)s1.m256_f32, game_symbol_9 + 718911)) {
        current_is_ps5debug_broken_v1003_15 = is_ps5debug_broken_v1003;
        roll_back_game_changes_82ce0();
        game_process_id_18 = find_game_process_id_7f0c0(0);
        value_112 = game_process_id_18 != game_process_pid_v1003 && game_process_id_18 != -2;
        if (current_is_ps5debug_broken_v1003_15 & 1 | value_112)
            *(double *)&log_printf_4 =
                log_printf_7eef0("the step that failed: could not install the GFx hook. Nothing changed, restart the game.",
                                 *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        if (value_112)
            goto LABEL_608;
        if ((current_is_ps5debug_broken_v1003_15 & 1) != 0)
            goto LABEL_610;
        text_51 = "could not install the GFx hook. Nothing changed, restart the game.";
        goto LABEL_725;
    }
    record_hook_entry_85be0(game_image_base_v1003 + 174223040, game_image_base_v1003 + 30735344, "acq_hook");
    hook_trampoline_address_v1003 = (int64)(current_menu_control_memory_v1003_3 + 256);
    long_4470ed8 = (int64)(current_menu_control_memory_v1003_3 + 0x4000);
    if (!hook_location_6) {
        LOW32(value_161) = 0;
        goto LABEL_774;
    }
    memset(buffer_7, 0, 5);
    read_game_memory_81670((void *)(uint32)game_process_pid_v1003, hook_location_6, buffer_7, 5);
    value_114 = *(uint32 *)((char *)buffer_7 + 1);
    *(uint64 *)((char *)dest + 5) = 0;
    LOW8(s1.m256_f32[2]) = -23;
    dest[0] = 0;
    *(uint64 *)s1.m256_f32 = 0x5F0000003915FF57LL;
    *(uint32 *)((char *)&s1.m256_f32[2] + 1) = game_image_base_v1003 - (uint32)current_menu_control_memory_v1003_3 + 4198451;
    if (LOW8(buffer_7[0]) != 0xE8 || hook_location_6 + *(uint32 *)((char *)buffer_7 + 1) + 5 != game_image_base_v1003 + 4198464) {
        ++value_162;
        text_52 = "actions disabled: script hook blocked by another mod (changed during install).";
    LABEL_770:
        LOW32(value_161) = 0;
        *(double *)&log_printf_4 = log_printf_7eef0(text_52, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        goto LABEL_774;
    }
    if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)current_menu_control_memory_v1003_3, &s1, 13) ||
        (value_115 = (uint32)current_menu_control_memory_v1003_3 + 64, value_116 = game_symbol_9 + 28854,
         buffer_4[0] = game_symbol_9 + 28854,
         (uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)current_menu_control_memory_v1003_3 + 64, buffer_4,
                                         8)) ||
        (uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (uint32)current_menu_control_memory_v1003_3, dest, 13) ||
        *(uint64 *)s1.m256_f32 ^ dest[0] | *(uint64 *)((char *)&s1.m256_f32[1] + 1) ^ *(uint64 *)((char *)dest + 5) ||
        (buffer_4[0] = 0, read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_115, buffer_4, 8),
         buffer_4[0] != value_116)) {
        ++value_162;
        text_52 = "actions disabled: could not write the script hook trampoline (ps5debug).";
        goto LABEL_770;
    }
    hook_location = hook_location_6;
    LOW8(buffer_4[0]) = -24;
    LOW32(value_161) = 0;
    *(uint32 *)((char *)buffer_4 + 1) = (uint32)current_menu_control_memory_v1003_3 - (hook_location_6 + 5);
    log_printf_7 = log_printf_7eef0("script hook: trampoline 0x%lx, site 0x%lx rel32 0x%x -> 0x%x", current_menu_control_memory_v1003_3,
                                    hook_location_6, value_114, *(uint32 *)((char *)buffer_4 + 1));
    if ((uint32)((int64 (*)())patch_game_code_85c50)(hook_location, buffer_7, buffer_4, 5, log_printf_7)) {
        ++value_162;
        *(double *)&log_printf_4 = log_printf_7eef0("actions disabled: script hook write failed at 0x%lx.", hook_location_6);
    } else {
        text_53 = " (chained)";
        if (!*text_67)
            text_53 = &byte_a816a4;
        *(double *)&log_printf_4 = log_printf_7eef0("script hook at 0x%lx -> 0x%lx%s", hook_location_6, current_menu_control_memory_v1003_3,
                                                    text_53, log_printf_7, *(double *)&wide_7, *(double *)&wide_5);
        LOW32(value_161) = 1;
    }
LABEL_774:
    if (is_game_code_locked_v1003 == 1) {
        hook_script_interpreter_2 = hook_script_interpreter_860d0(current_menu_control_memory_v1003_3, game_symbol_9);
        if (hook_script_interpreter_2) {
            ++value_162;
            log_printf_7eef0("OPTIONS WILL DO NOTHING (the menu only shows): %s.", hook_script_interpreter_2);
        } else {
            log_line_7ede0("script hook in the interpreter's table");
            LOW32(value_161) = 1;
        }
        install_data_hooks_86790(game_symbol_9);
        publish_display_mode_869e0();
        log_line_7ede0("the game's code is locked: no code hooks, no VI-Patches, no FPS sites");
        goto LABEL_881;
    }
    if (value_159 & 1 | ((uint32)value_161 == 0)) {
        *(uint64 *)s1.m256_f32 = 0;
        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE58u, &s1, 8);
        value_153 = 0;
        write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE60u, &value_153, 4);
        goto LABEL_808;
    }
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE40u, &s1, 8);
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE48u, &s1, 8);
    hook_location_2 =
        choose_hook_location_86a80("walk underwater: swim decision", game_image_base_v1003 + 153925632, (int)&startup_data_b45de0, 76);
    if (hook_location_2) {
        hook_location_3 = hook_location_2;
        LOW8(s1.m256_f32[0]) = -23;
        *(uint32 *)((char *)s1.m256_f32 + 1) = hook_location_2 - game_image_base_v1003 - 20465701;
        patch_game_code_3 = ((int64 (*)())patch_game_code_85c50)((char *)&data_1384820 + game_image_base_v1003, &startup_data_a9eb21, &s1,
                                                                 5, *(double *)&log_printf_4);
        if (patch_game_code_3 != 2 && (patch_game_code_3 & 0x80000000) == 0) {
            *(double *)&log_printf_4 = log_printf_7eef0("walk underwater hook at 0x1337550 -> 0x%lx", hook_location_3);
            hook_location_4 = choose_hook_location_86a80("walk underwater: in-water read", game_image_base_v1003 + 153925728,
                                                         (int)&startup_data_b45e30, 42);
            if (hook_location_4) {
                hook_location_5 = hook_location_4;
                LOW8(s1.m256_f32[0]) = -23;
                *(uint32 *)((char *)s1.m256_f32 + 1) = hook_location_4 - 1879048192 - game_image_base_v1003 + 1865012464;
                patch_game_code_4 = ((int64 (*)())patch_game_code_85c50)(game_image_base_v1003 + 14035723, &startup_data_a877f8, &s1, 5,
                                                                         *(double *)&log_printf_4);
                if (patch_game_code_4 != 2 && (patch_game_code_4 & 0x80000000) == 0)
                    *(double *)&log_printf_4 = log_printf_7eef0("walk underwater locomotion hook at 0x133e44b -> 0x%lx", hook_location_5);
                else
                    *(double *)&log_printf_4 =
                        log_printf_7eef0("walk underwater: in-water read 0x133e44b changed by another mod (%d).", patch_game_code_4,
                                         *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
            }
        } else {
            *(double *)&log_printf_4 =
                log_printf_7eef0("walk underwater: swim decision 0x1337550 changed by another mod (%d), hook skipped.", patch_game_code_3,
                                 *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
        }
    }
    *(uint64 *)s1.m256_f32 = 0;
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE58u, &s1, 8);
    value_153 = 0;
    text_67 = (char *)0x9200000E60LL;
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0xE60u, &value_153, 4);
    value_117 = 0;
    hook_location_6 = 0;
    LOW32(pointer_24) = 0;
    while (2) {
        pointer_17 = *(Vec256 **)((char *)&startup_pointer_a36fe0 + value_117 + 16);
        pointer_25 = *(uint8 **)((char *)&startup_pointer_a36fe0 + value_117);
        strcmp_2 = strcmp(pointer_25, "zone writer");
        if (value_117 == 192 && !strcmp_2) {
            wide_8 = *(uint128 *)&pointer_17->m256_f32[4];
            log_printf_4 = *(uint128 *)pointer_17->m256_f32;
            wide_9 = *(uint128 *)&pointer_17[1].m256_f32[4];
            wide_7 = *(uint128 *)pointer_17[1].m256_f32;
            wide_10 = *(uint128 *)((char *)&pointer_17[2].m256_f32[3] + 3);
            wide_5 = *(uint128 *)((char *)&pointer_17[1].m256_f32[7] + 3);
            pointer_17 = &s1;
            buffer_5[0] = wide_7;
            buffer_5[1] = wide_9;
            *(uint128 *)s1.m256_f32 = log_printf_4;
            *(uint128 *)&s1.m256_f32[4] = wide_8;
            *(uint128 *)((char *)&buffer_5[1] + 15) = wide_5;
            *(uint128 *)((char *)&buffer_5[2] + 15) = wide_10;
            *(uint32 *)((char *)&s1.m256_f32[2] + 2) = game_image_base_v1003 + 234848256;
            goto LABEL_795;
        }
        if (!value_117) {
            pointer_18 = (void *)data_a36fe8;
            goto LABEL_798;
        }
    LABEL_795:
        pointer_18 = *(uint8 **)((char *)&startup_pointer_a36fe0 + value_117 + 8);
        if (pointer_18 != *(uint8 **)((char *)&startup_pointer_a36fe0 + value_117 - 56))
        LABEL_798:
            hook_location_6 = choose_hook_location_86a80(pointer_25, (int64)pointer_18 + game_image_base_v1003, (int)pointer_17,
                                                         *(uint32 *)((char *)&startup_pointer_a36fe0 + value_117 + 24));
        if (hook_location_6) {
            current_game_image_base_v1003_2 = game_image_base_v1003;
            value_118 = *(int64 *)((char *)&startup_pointer_a36fe0 + value_117 + 32);
            pointer_19 = *(uint8 **)((char *)&startup_pointer_a36fe0 + value_117 + 48);
            value_119 = *(int *)((char *)&startup_pointer_a36fe0 + value_117 + 56);
            n = *(uint64 *)((char *)&startup_pointer_a36fe0 + value_117 + 40);
            value_160 = game_image_base_v1003 + value_118;
            memcpy(dest, pointer_19, value_119);
            *(uint32 *)((char *)dest + 1) += hook_location_6 - ((uint32)pointer_18 + current_game_image_base_v1003_2);
            patch_game_code_5 = ((int64 (*)())patch_game_code_85c50)(value_160, n, dest, (uint32)value_119, *(double *)&log_printf_4);
            if (patch_game_code_5 != 2 && patch_game_code_5 >= 0) {
                if (value_117 == 64) {
                    value_148 = 0x80000000;
                    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (uint32)text_67, &value_148, 4);
                }
                LOW32(pointer_24) = (uint32)pointer_24 + 1;
            } else {
                *(double *)&log_printf_4 = log_printf_7eef0("hook %s: site 0x%lx changed by another mod (%d), skipped.", (char *)pointer_25,
                                                            game_image_base_v1003 + value_118, patch_game_code_5);
            }
        }
        value_117 += 64;
        if (value_117 != 1536)
            continue;
        break;
    }
    log_printf_8 = log_printf_7eef0("menu code hooks: %d of %d in", (uint32)pointer_24, 24);
    patch_game_code_6 =
        ((int64 (*)())patch_game_code_85c50)(game_image_base_v1003 + 31205867, &startup_data_ab35f4, &startup_data_a834da, 2, log_printf_8);
    if (patch_game_code_6 >= 3)
        text_54 = "write failed";
    else
        text_54 = (char *)startup_data_b4cec0 + startup_data_b4cec0[patch_game_code_6];
    *(double *)&log_printf_4 = log_printf_7eef0("vehicle glass at size: %s", text_54);
LABEL_808:
    if ((value_159 & 2) != 0) {
        log_printf_9 = log_printf_7eef0("dbg_skip: the four FPS code sites left alone.", *(double *)&log_printf_4, *(double *)&wide_7,
                                        *(double *)&wide_5);
        goto LABEL_857;
    }
    buffer_7[0] = 0;
    value_155 = 0;
    game_memory_4 = read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)game_image_base_v1003 + 242067616, buffer_7, 4);
    LOW32(pointer_25) = 1;
    if (!game_memory_4)
        LOW32(pointer_25) =
            read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)game_image_base_v1003 + 234500176, &value_155, 4) != 0;
    value_120 = 0;
    LOW32(value_160) = 0;
    LOW32(pointer_24) = 0;
    do {
        *((uint64 *)&log_printf_4 + 1) = 0;
        memset(dest, 0, 25);
        hook_location_6 = (int64) * (&startup_pointer_a375e0 + 4 * value_120);
        LOW32(value_159) = *((uint32 *)&startup_pointer_a375e0 + 8 * value_120 + 2);
        if ((uint32)read_game_memory_81670((void *)(uint32)game_process_pid_v1003, (int)hook_location_6 + (int)game_image_base_v1003,
                                           (int64)&s1 + 8 * value_120, (uint32)value_159)) {
            *((uint32 *)buffer_4 + value_120) = -1;
            LOW32(pointer_25) = 1;
        } else {
            value_121 = 1;
            pointer_20 = dest;
            pointer_21 = &startup_pointer_a375e0 + 4 * value_120;
            if ((int)value_159 >= 2)
                value_121 = (uint32)value_159;
            value_122 = 0;
            n = (int)value_159;
            do {
                sprintf((char *)pointer_20, "%02x ", *((uint8 *)p_s1->m256_f32 + value_122++));
                pointer_20 = (uint64 *)((char *)pointer_20 + 3);
            } while (value_121 != value_122);
            text_55 = (char *)pointer_21[2];
            if (!memcmp((char *)&s1 + 8 * value_120, text_55, n)) {
                value_125 = 0;
            } else {
                value_123 = *((int *)pointer_21 + 3);
                value_124 = memcmp((char *)&s1 + 8 * value_120, pointer_21[3], value_123);
                value_125 = 2;
                if (!value_124)
                    value_125 =
                        (((uint32)memcmp((char *)&s1 + 8 * value_120 + value_123, &text_55[value_123], (int)value_159 - (int)value_123) |
                          0x200000000uLL) -
                         1) >>
                        32;
            }
            text_56 = "another mod's patch";
            *((uint32 *)buffer_4 + value_120) = value_125;
            LOW32(pointer_24) = (value_125 == 2) + (uint32)pointer_24;
            value_126 = 0;
            if (value_125 == 1)
                text_56 = "ours";
            LOW8(value_126) = value_125 == 1;
            LOW32(value_160) = value_126 + value_160;
            if (!value_125)
                text_56 = "original";
            log_printf_7eef0("60 FPS site 0x%lx: %s(%s)", game_image_base_v1003 + hook_location_6, dest, text_56, 0.0, *(double *)&wide_7,
                             *(double *)&wide_5);
        }
        p_s1 = (Vec256 *)((char *)p_s1 + 8);
        ++value_120;
    } while (value_120 != 4);
    if (buffer_7[0])
        value_127 = (uint32)((buffer_7[0] >> 1) + 1000000) / buffer_7[0];
    else
        value_127 = 0;
    LOW32(dest[0]) = value_127;
    log_printf_9 = log_printf_7eef0("60 FPS: game target %u us (%u fps), FPS_VAR %u", buffer_7[0], value_127, value_155);
    if ((uint32)pointer_24 || value_155 && !(uint32)value_160) {
        LOW8(value_156) = value_156 | 4;
        ++value_162;
        log_printf_9 = log_printf_7eef0("60 FPS mode off: another FPS patch is active (VI-Patch / HSgod?), left as it is.", log_printf_9,
                                        *(double *)&wide_7, *(double *)&wide_5);
        goto LABEL_854;
    }
    if ((uint32)pointer_25 || (uint32)(LOW32(dest[0]) - 1001) <= 0xFFFFFC17) {
        text_58 = "60 FPS mode off: sites or the game's frame target not readable";
    LABEL_853:
        log_line_7ede0(text_58);
        goto LABEL_854;
    }
    if (!value_155 &&
        (uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, (int)game_image_base_v1003 + 234500176, dest, 4))
        goto LABEL_852;
    pointer_22 = &startup_pointer_a375f8;
    value_128 = 0;
    do {
        value_129 = 1;
        if (!*((uint32 *)buffer_4 + value_128)) {
            value_130 = *(pointer_22 - 3);
            patch_game_code_7 = ((int64 (*)())patch_game_code_85c50)(value_130 + game_image_base_v1003, *(pointer_22 - 1), *pointer_22,
                                                                     *((uint32 *)pointer_22 - 3), log_printf_9);
            value_131 = game_image_base_v1003 + value_130;
            text_57 = "FAILED";
            value_129 = patch_game_code_7 == 0;
            if (!patch_game_code_7)
                text_57 = "written";
            log_printf_9 =
                log_printf_7eef0("60 FPS site 0x%lx: %s", value_131, text_57, log_printf_9, *(double *)&wide_7, *(double *)&wide_5);
        }
        if (value_128 > 2)
            break;
        ++value_128;
        pointer_22 += 4;
    } while (value_129);
    if (!value_129) {
    LABEL_852:
        ++value_162;
        text_58 = "60 FPS mode off: a site write failed";
        goto LABEL_853;
    }
    LOW8(value_156) = value_156 | 2;
    value_132 = value_155;
    if (!value_155)
        value_132 = dest[0];
    log_printf_9 = log_printf_7eef0("60 FPS mode ready (FPS_VAR %u)", value_132);
LABEL_854:
    enable_120hz_output_80d60();
    if (is_120hz_patch_applied_v1003)
        LOW8(value_156) = value_156 | 8;
    publish_display_mode_869e0();
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, current_menu_install_stage_v1003_2, &value_156, 4);
LABEL_857:
    publish_model_swap_state_86c00();
    current_vipatch_config_mask_v1003 = vipatch_config_mask_v1003;
    if ((vipatch_config_mask_v1003 & 0x800) != 0) {
        apply_vipatch_2 = apply_vipatch_86d50(0xBu, 1);
        if (apply_vipatch_2 <= 1)
            BYTE1(vipatch_applied_mask_v1003) |= 8u;
        if (apply_vipatch_2 == 1)
            BYTE1(vipatch_failed_mask_v1003) |= 8u;
        text_59 = "already there (another tool)";
        text_60 = "write FAILED";
        if (!apply_vipatch_2)
            text_59 = "applied";
        if (apply_vipatch_2 == 2)
            text_60 = "other bytes there (another weather fix?), not applied";
        if (apply_vipatch_2 < 2)
            text_60 = text_59;
        log_printf_9 = log_printf_7eef0("%s: %s", "weather fix", text_60, log_printf_9);
        current_vipatch_config_mask_v1003 = vipatch_config_mask_v1003;
    }
    if ((current_vipatch_config_mask_v1003 & 0x1000) != 0) {
        apply_vipatch_3 = apply_vipatch_86d50(0xCu, 1);
        if (apply_vipatch_3 <= 1)
            BYTE1(vipatch_applied_mask_v1003) |= 0x10u;
        if (apply_vipatch_3 == 1)
            BYTE1(vipatch_failed_mask_v1003) |= 0x10u;
        text_61 = "already there (another tool)";
        text_62 = "write FAILED";
        if (!apply_vipatch_3)
            text_61 = "applied";
        if (apply_vipatch_3 == 2)
            text_62 = "other bytes there (another weather fix?), not applied";
        if (apply_vipatch_3 < 2)
            text_62 = text_61;
        log_printf_7eef0("%s: %s", "weather fix classic", text_62, log_printf_9);
    }
LABEL_881:
    write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x844u, &vipatch_applied_mask_v1003, 4);
    value_133 = 0;
    s1.m256_f32[0] = 0.0;
    do {
        usleep(0x3E80u);
        if (menu_mailbox_address_v1003)
            serve_emote_requests_87120();
        read_game_memory_81670((void *)(uint32)game_process_pid_v1003, value_150, &s1, 4);
        if (value_133 > 0xB2)
            break;
        ++value_133;
    } while (!LOW32(s1.m256_f32[0]));
    if (is_game_modified_v1003 && LOW32(s1.m256_f32[0])) {
        remove("/data/leonida/config/sysmem.applying");
        is_game_modified_v1003 = 0;
    }
    service_menu_requests_87760();
    switch (LOW32(s1.m256_f32[0])) {
    case 0:
        text_63 = "menu log: not available (libkernel functions missing)";
        if (!*(uint32 *)buffer_6)
            text_63 = "menu log: no answer from the menu in 3 s";
        goto LABEL_897;
    case 1:
        text_63 = "menu log: /data/leonida/logs/menu.log open";
    LABEL_897:
        log_line_7ede0(text_63);
        goto LABEL_899;
    case 2:
        text_63 = "menu log: written by the helper (/data/leonida/logs/menu.log)";
        goto LABEL_897;
    }
    log_printf_7eef0("menu log: open failed 0x%x (game sandbox?): the menu keeps a memory-only log", LOW32(s1.m256_f32[0]));
LABEL_899:
    *(double *)&log_printf_4 = log_printf_7eef0("%d warnings", value_162);
    read_saved_theme_name_80c20();
    text_64 = "Menu %s loaded. Open: %s.";
    if (!(uint32)value_161)
        text_64 = "Menu %s loaded, but options do nothing (another mod took the script hook). Open: %s.";
    notify_and_log_7efb0(text_64);
    LOW32(s1.m256_f32[0]) = 1;
    if ((uint32)write_game_memory_83b50((void *)(uint32)game_process_pid_v1003, 0x83Cu, &s1, 4))
        log_line_7ede0("menu ready flag: write failed (the menu will not open)");
    if (loader_startup_descriptor_v1003 >= 0)
        close(loader_startup_descriptor_v1003);
    loader_startup_descriptor_v1003 = -1;
    is_menu_service_allowed_v1003 = 1;
    if (!is_direct_memory_access_enabled_v1003 && menu_mailbox_address_v1003 ||
        (close(ps5debug_socket_v1003), ps5debug_socket_v1003 = -1, menu_mailbox_address_v1003)) {
        log_line_7ede0("helper: running until the game closes");
        if (menu_mailbox_address_v1003)
            start_airplay_receiver_89b00();
    }
    long_4470ef0 = game_symbol_9;
    if ((uint8)value_157) {
        log_line_7ede0("note: C2 off");
        p_s1 = 0;
    } else {
        clock_gettime(4, &s1);
        p_s1 = (Vec256 *)(1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL + 30000);
    }
    value_134 = time(0);
    value_135 = 0;
    hook_location_6 = value_134;
    LOW32(value_159) = 0;
    pointer_25 = 0;
    value_157 = 0;
    n = 0;
    while (1) {
        value_136 = value_135;
        clock_gettime(4, &s1);
        service_online_requests_2 = 16;
        if (1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL < next_service_at_v1003)
            goto LABEL_922;
        if (!menu_mailbox_address_v1003 || (service_online_requests_2 = 33, !is_direct_memory_access_enabled_v1003)) {
            value_137 = 150;
            service_online_requests_2 = 250;
            if (menu_blackbox_file_v1003 < 0)
                value_137 = 250;
            if (menu_mailbox_address_v1003)
                service_online_requests_2 = value_137;
        LABEL_922:
            if (!menu_mailbox_address_v1003)
                goto LABEL_934;
        }
        service_online_requests_3 = service_online_requests_2;
        clock_gettime(4, &s1);
        service_online_requests_2 = service_online_requests_89b50(
            (void *)(1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL), AS(vec_f4, (Vec128)log_printf_4));
        if (service_online_requests_3 < service_online_requests_2)
            service_online_requests_2 = service_online_requests_3;
        if (menu_mailbox_address_v1003) {
            service_movie_playback_2 = service_movie_playback_8df00(menu_mailbox_address_v1003 - 63488);
            if (service_online_requests_2 >= service_movie_playback_2)
                service_online_requests_2 = service_movie_playback_2;
            if (menu_mailbox_address_v1003 && has_fast_mailbox_v1003) {
                clock_gettime(4, &s1);
                value_138 = 1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL;
                value_139 = fast_mailbox_last_time_v1003 - value_138;
                if (fast_mailbox_last_time_v1003 <= value_138)
                    value_139 = 1;
                if (service_online_requests_2 >= value_139)
                    service_online_requests_2 = value_139;
            }
        }
    LABEL_934:
        LOW32(s1.m256_f32[0]) = is_online_enabled_v1003 == 0 ? -1 : online_server_socket_v1003;
        LOW32(s1.m256_f32[1]) = 1;
        if (s1.m256_f32[0] < 0.0)
            usleep(1000 * service_online_requests_2);
        else
            poll(&s1, 1u, service_online_requests_2);
        value_140 = time(0) - hook_location_6;
        value_141 = (int64)&s1;
        clock_gettime(4, &s1);
        value_142 = 1000LL * *(uint64 *)s1.m256_f32 + *(uint64 *)&s1.m256_f32[2] / 0xF4240uLL;
        text_65 = (char *)value_142;
        if (is_game_closed_907e0(value_142))
            break;
        if (value_140 >= 60 && (uint32)value_159 == 0) {
            text_65 = "game alive 60 s after the load";
            log_line_7ede0("game alive 60 s after the load");
            LOW32(value_159) = 1;
        }
        clear_vipatch_crash_guard_90840();
        if (is_game_modified_v1003 - 1 < value_142) {
            text_65 = (char *)value_150;
            value_141 = (int64)&s1;
            s1.m256_f32[0] = 0.0;
            is_game_modified_v1003 = value_142 + 1000;
            if (!(uint32)read_menu_memory_908c0(value_150, &s1, 4u)) {
                if (LOW32(s1.m256_f32[0])) {
                    text_65 = "/data/leonida/config/sysmem.applying";
                    remove("/data/leonida/config/sysmem.applying");
                    is_game_modified_v1003 = 0;
                }
            }
        }
        if (menu_mailbox_address_v1003) {
            if (p_s1) {
                if (value_142 >= (uint64)p_s1) {
                    handle_menu_control_page_2 = handle_menu_control_page_908f0();
                    pointer_23 = (Vec256 *)(value_142 + 60000);
                    if (handle_menu_control_page_2)
                        pointer_23 = 0;
                    p_s1 = pointer_23;
                }
            } else {
                p_s1 = 0;
            }
            service_fast_mailbox_90c30(value_142);
            if (value_142 >= n) {
                n = value_142 + 132;
                save_menu_blackbox_90fa0();
            }
            if (value_142 >= (uint64)pointer_25) {
                pointer_25 = (void *)(value_142 + 250);
                value_157 = value_142 + 16;
                service_menu_requests_2 = service_menu_requests_87760();
                value_135 = 0;
                if (!service_menu_requests_2)
                    continue;
            LABEL_961:
                if (!value_136)
                    value_136 = value_142;
                value_144 = value_142 - value_136;
                if (value_144 < 0x2710) {
                    value_135 = value_136;
                    if (!is_direct_memory_access_enabled_v1003) {
                        value_135 = value_136;
                        if ((is_ps5debug_broken_v1003 & 1) != 0) {
                            connect_ps5debug_2 = connect_ps5debug_7f570();
                            value_135 = value_136;
                            if (connect_ps5debug_2) {
                                *(double *)&log_printf_4 =
                                    log_printf_7eef0("helper: ps5debug reconnect failed (%d ms of errors)", value_144);
                                value_135 = value_136;
                            }
                        }
                    }
                } else {
                    text_66 = "kernel";
                    if (!is_direct_memory_access_enabled_v1003)
                        text_66 = "ps5debug";
                    *(double *)&log_printf_4 =
                        log_printf_7eef0("helper: game memory not reachable for 10 s (%s), stopped. menu.log and settings saves are off.",
                                         text_66, value_143, value_135, *(double *)&log_printf_4, *(double *)&wide_7, *(double *)&wide_5);
                    stop_online_services_92460();
                    stop_media_helper_thread();
                    stop_web_fetch_thread_924a0();
                    stop_airplay_receiver_92500();
                    stop_movie_playback_92580(
                        "helper: game memory not reachable for 10 s (%s), stopped. menu.log and settings saves are off.", (int64)text_66,
                        value_145);
                    stop_header_picture_thread_92750();
                    value_135 = value_136;
                    menu_mailbox_address_v1003 = 0;
                    if (ps5debug_socket_v1003 >= 0) {
                        close(ps5debug_socket_v1003);
                        ps5debug_socket_v1003 = -1;
                        value_135 = value_136;
                    }
                }
                continue;
            }
            value_135 = value_136;
            if (value_142 < next_service_at_v1003 || is_direct_memory_access_enabled_v1003 != 0) {
                value_135 = value_136;
                if (value_142 >= value_157) {
                    serve_emote_requests_2 = serve_emote_requests_87120();
                    serve_data_file_pages_2 = serve_data_file_pages_914a0();
                    service_web_browser_2 = 0;
                    if (value_142 < next_service_at_v1003)
                        service_web_browser_2 = service_web_browser_918c0(menu_mailbox_address_v1003 - 63488);
                    value_157 = value_142 + 16;
                    value_135 = value_136;
                    if (service_web_browser_2 | serve_emote_requests_2 | serve_data_file_pages_2)
                        goto LABEL_961;
                }
            }
        } else {
            value_135 = value_136;
            if (value_140 > 59)
                goto LABEL_975;
        }
    }
    if (value_140 < 60) {
        text_65 = "game gone %d s after the load";
        value_141 = (uint32)value_140;
        *(double *)&log_printf_4 = log_printf_7eef0("game gone %d s after the load", (uint32)value_140, *(double *)&log_printf_4,
                                                    *(double *)&wide_7, *(double *)&wide_5);
    } else {
        text_65 = "helper: game closed %d min after the load";
        value_141 = (uint32)value_140 / 0x3CuLL;
        *(double *)&log_printf_4 = log_printf_7eef0("helper: game closed %d min after the load", value_141, *(double *)&log_printf_4,
                                                    *(double *)&wide_7, *(double *)&wide_5);
    }
LABEL_975:
    stop_media_helper_thread();
    stop_web_fetch_thread_924a0();
    stop_plugin_thread();
    stop_airplay_receiver_92500();
    stop_movie_playback_92580(text_65, value_141, value_146);
    stop_header_picture_thread_92750();
    stop_online_services_92460();
    if (long_447af60)
        fclose(long_447af60);
    if (risky_option_started_at_v1003 | vipatch_applying_since_v1003)
        check_third_party_mod_crash_7f670();
    stop_goodloader_927a0();
    value_7 = 0;
    log_printf_7eef0("exit 0 (%d warnings)", value_162, *(double *)&log_printf_4);
    return value_7;
}

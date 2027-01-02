// ============================================================================
//  Library Loader
//  The own runtime linker of the payload: loads ELF files and system modules
//  and looks up their symbols.
//
//  In this file:
//    Loading Libraries                            10
//    Symbols And Setup                            8
//    ELF Libraries                                7
//    System Modules                               5
//    Payload Library                              6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Loading Libraries
// ============================================================================

// Looks for a library file in the system, homebrew and library path folders.
int64 find_library_file(const char *text, uint8 *text_2, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    char value_6;
    uint8 *pointer_1;
    uint8 *pointer_2;
    char *text_1;
    char buffer_1[1024];
    char buffer_2[256];
    uint8 buffer_3[256];
    int64 buffer_4[6];

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    value_14 = 0;
    buffer_4[0] = 255;
    LOW32(value_1) = -1;
    if (text && text_2 && *text) {
        *text_2 = 0;
        if (*text == 47) {
            LOW32(value_1) = do_syscall(188, text, buffer_3, arg_2);
            if (!(uint32)value_1) {
                linker_strcpy(text_2, text);
                LOW32(value_1) = 0;
            }
        } else {
            LOW32(value_1) = 0;
            ((long (*)())linker_sprintf)(text_2, "/system/priv/lib/%s", text);
            if (do_syscall(188, text_2, buffer_3, value_2)) {
                LOW32(value_1) = 0;
                ((long (*)())linker_sprintf)(text_2, "/system/common/lib/%s", text);
                if (do_syscall(188, text_2, buffer_3, value_3)) {
                    LOW32(value_1) = 0;
                    ((long (*)())linker_sprintf)(text_2, "/system_ex/priv_ex/lib/%s", text);
                    if (do_syscall(188, text_2, buffer_3, value_4)) {
                        LOW32(value_1) = 0;
                        ((long (*)())linker_sprintf)(text_2, "/system_ex/common_ex/lib/%s", text);
                        if (do_syscall(188, text_2, buffer_3, value_5)) {
                            LOW32(value_1) = 0;
                            if (do_syscall(602, 0, buffer_2, buffer_4) ||
                                (((long (*)())linker_sprintf)(text_2, "/%s/priv/lib/%s", buffer_2, text),
                                 do_syscall(188, text_2, buffer_3, value_11)) &&
                                    (LOW32(value_1) = 0, ((long (*)())linker_sprintf)(text_2, "/%s/common/lib/%s", buffer_2, text),
                                     do_syscall(188, text_2, buffer_3, value_12)) &&
                                    (LOW32(value_1) = 0, ((long (*)())linker_sprintf)(text_2, "/%s/priv_ex/lib/%s", buffer_2, text),
                                     do_syscall(188, text_2, buffer_3, value_13)) &&
                                    (LOW32(value_1) = 0, ((long (*)())linker_sprintf)(text_2, "/%s/common_ex/lib/%s", buffer_2, text),
                                     do_syscall(188, text_2, buffer_3, value_14))) {
                                pointer_1 = (uint8 *)((long (*)())linker_getenv)("LD_LIBRARY_PATH");
                                if (pointer_1) {
                                    pointer_2 = pointer_1;
                                    value_6 = *pointer_1;
                                    if (value_6) {
                                        text_1 = pointer_2 + 1;
                                        value_1 = 0;
                                        do {
                                            text_2[value_1] = value_6;
                                            if (text_2[value_1 + 1] == 58 || !*text_1) {
                                                *(uint16 *)&text_2[value_1 + 1] = 47;
                                                ((long (*)())linker_strcat)(text_2, text);
                                                value_1 = 0;
                                                if (!do_syscall(188, text_2, buffer_3, value_7))
                                                    return (uint32)value_1;
                                            } else {
                                                ++value_1;
                                            }
                                            value_6 = *text_1++;
                                        } while (value_6);
                                    }
                                }
                                LOW32(value_1) = 0;
                                ((long (*)())linker_sprintf)(text_2, "/user/homebrew/lib/%s", text);
                                if (do_syscall(188, text_2, buffer_3, value_8)) {
                                    LOW32(value_1) = 0;
                                    if (do_syscall(326, buffer_1, 1024, value_9) ||
                                        (((long (*)())linker_sprintf)(text_2, "%s/%s", buffer_1, text),
                                         do_syscall(188, text_2, buffer_3, value_10))) {
                                        *text_2 = 0;
                                        LOW32(value_1) = -1;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return (uint32)value_1;
}

// Loads a needed library, reusing a loaded one, as an ELF file or a system sprx.
int64 load_dynamic_library(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, loaded_library, current_loaded_library, current_open_shared_library_once;
    uint64 value_3, value_4;
    uint8 buffer_1[1056];

    value_1 = arg_1;
    while (value_1) {
        value_2 = value_1;
        value_1 = AT(uint64, value_1, 1104);
        if (!value_1)
            goto LABEL_6;
    }
    value_2 = 0;
LABEL_6:
    if ((uint32)((int64 (*)())find_library_file)(arg_2, buffer_1))
        linker_strcpy(buffer_1, arg_2);
    loaded_library = find_loaded_library(value_2, buffer_1);
    if (loaded_library) {
        current_loaded_library = loaded_library;
        current_open_shared_library_once = linker_calloc(1, 1136);
        AT(uint64, current_open_shared_library_once, 1104) = arg_1;
        AT(uint64, current_open_shared_library_once, 1128) = current_loaded_library;
        *(uint64 *)current_open_shared_library_once = open_shared_library_once;
        AT(uint64, current_open_shared_library_once, 8) = inside_4100;
        AT(uint64, current_open_shared_library_once, 16) = inside_4110;
        AT(uint64, current_open_shared_library_once, 24) = inside_4130;
        AT(uint64, current_open_shared_library_once, 32) = inside_4150;
        AT(uint64, current_open_shared_library_once, 40) = close_proxy_library;
        AT(uint64, current_open_shared_library_once, 48) = free_proxy_library;
        AT(uint32, current_open_shared_library_once, 1096) = 0;
        AT(uint64, current_open_shared_library_once, 1080) = AT(uint64, current_loaded_library, 1080);
        AT(uint64, current_open_shared_library_once, 1088) = AT(uint64, current_loaded_library, 1088);
        linker_strcpy(current_open_shared_library_once + 56, current_loaded_library + 56);
        return current_open_shared_library_once;
    } else {
        value_3 = linker_strlen(".sprx");
        value_4 = linker_strlen(arg_2);
        if (value_4 < value_3 || (uint32)linker_strncmp(arg_2 + value_4 - value_3, ".sprx", value_3))
            return create_elf_library(arg_1, arg_2);
        else
            return create_sprx_library(arg_1, arg_2);
    }
}

// Searches the library tree for one with a given path.
int64 find_loaded_library(int64 arg_1, int64 arg_2) {
    int64 value_1, loaded_library;
    int64 *pointer_1;

    if (!arg_1)
        return 0;
    value_1 = arg_1;
    if ((uint32)linker_strcmp(arg_1 + 56)) {
        pointer_1 = *(int64 **)(arg_1 + 1112);
        value_1 = 0;
        if (pointer_1) {
            while (1) {
                loaded_library = find_loaded_library(*pointer_1, arg_2);
                if (loaded_library)
                    break;
                pointer_1 = (int64 *)pointer_1[1];
                if (!pointer_1)
                    return value_1;
            }
            return loaded_library;
        }
    }
    return value_1;
}

// Runs a proxy library's open method only on the first reference.
int64 open_shared_library_once(int64 arg_1) {
    int64 value_1, result;
    int value_2;

    value_1 = AT(uint64, arg_1, 1128);
    if (!value_1)
        return 0xFFFFFFFFLL;
    value_2 = AT(uint32, value_1, 1096);
    AT(uint32, value_1, 1096) = value_2 + 1;
    result = 0;
    if (!value_2)
        return (*(int64(**)(void))value_1)();
    return result;
}

// Closes the real library behind a proxy entry.
int64 close_proxy_library(int64 arg_1) {
    return close_library_reference(AT(uint64, arg_1, 1128));
}

// Thunk that frees a proxy library entry.
int64 free_proxy_library(void) {
    return ((long (*)())linker_free)();
}

// Raises a library's reference count and opens it on the first use.
int64 open_library_reference(int64 arg_1) {
    int value_1;
    int64 result;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    value_1 = AT(uint32, arg_1, 1096);
    AT(uint32, arg_1, 1096) = value_1 + 1;
    result = 0;
    if (!value_1)
        return (*(int64(**)(void))arg_1)();
    return result;
}

// Appends a dependency to a library's child list.
int64 add_library_child(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2;
    int64 *pointer_1;

    value_1 = -1;
    if (arg_1 != 0 && arg_2 != 0) {
        pointer_1 = (int64 *)linker_calloc(1, 24);
        if (pointer_1) {
            *pointer_1 = arg_2;
            if (!AT(uint64, arg_1, 1112))
                AT(uint64, arg_1, 1112) = pointer_1;
            value_2 = AT(uint64, arg_1, 1120);
            if (value_2) {
                pointer_1[2] = value_2;
                AT(uint64, value_2, 8) = pointer_1;
            }
            AT(uint64, arg_1, 1120) = pointer_1;
            return 0;
        }
    }
    return value_1;
}

// Lowers the reference count and at zero closes children and unlinks the library.
int64 close_library_reference(int64 arg_1) {
    int64 result, value_1, value_2, value_3, value_4, value_5;
    int64 *pointer_1;
    int64 *pointer_2;
    uint64 *pointer_3;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    if ((AT(uint32, arg_1, 1096))-- > 1)
        return 0;
    pointer_1 = *(int64 **)(arg_1 + 1120);
    do {
        pointer_2 = pointer_1;
        if (!pointer_1)
            break;
        value_1 = *pointer_1;
        pointer_1 = (int64 *)pointer_1[2];
        result = close_library_reference(value_1);
    } while (!(uint32)result);
    if (!pointer_2) {
        result = (*(int64(**)(int64))(arg_1 + 40))(arg_1);
        if (!(uint32)result) {
            value_2 = AT(uint64, arg_1, 1104);
            if (!value_2)
                return 0;
            pointer_3 = *(uint64 **)(value_2 + 1112);
            if (pointer_3) {
                while (*pointer_3 != arg_1) {
                    pointer_3 = (uint64 *)pointer_3[1];
                    if (!pointer_3)
                        return 0xFFFFFFFFLL;
                }
                value_3 = pointer_3[1];
                value_4 = pointer_3[2];
                if (value_4)
                    AT(uint64, value_4, 8) = value_3;
                else
                    AT(uint64, value_2, 1112) = value_3;
                value_5 = pointer_3[1];
                if (value_5)
                    AT(uint64, value_5, 16) = value_4;
                else
                    AT(uint64, value_2, 1120) = value_4;
                linker_free(pointer_3);
                return 0;
            }
            return 0xFFFFFFFFLL;
        }
    }
    return result;
}

// Calls a library's destroy method if the library exists.
int64 destroy_library(int64 arg_1) {
    int64 result;

    if (arg_1)
        return (*(int64(**)(void))(arg_1 + 48))();
    return result;
}

// ============================================================================
//  Symbols And Setup
// ============================================================================

// Calls the init method of all dependencies and then of the library itself.
int64 run_library_init(int64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    int64 result;
    int64 *pointer_1;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    pointer_1 = *(int64 **)(arg_1 + 1120);
    if (!pointer_1)
        return (*(int64(**)(int64, uint64, int64, int64))(arg_1 + 8))(arg_1, arg_2, arg_3, arg_4);
    do {
        result = run_library_init(*pointer_1, arg_2, arg_3, arg_4);
        if ((uint32)result)
            break;
        pointer_1 = (int64 *)pointer_1[2];
    } while (pointer_1);
    if (!(uint32)result)
        return (*(int64(**)(int64, uint64, int64, int64))(arg_1 + 8))(arg_1, arg_2, arg_3, arg_4);
    return result;
}

// Finds the library in a dependency tree that defines a symbol.
int64 find_symbol_provider(int64 arg_1, int64 arg_2) {
    int64 value_1, symbol_provider;
    int64 *pointer_1;

    if (arg_1 == 0 || arg_2 == 0)
        return 0;
    value_1 = arg_1;
    if (!(*(int64(**)(int64))(arg_1 + 16))(arg_1)) {
        pointer_1 = *(int64 **)(arg_1 + 1112);
        value_1 = 0;
        if (pointer_1) {
            while (1) {
                symbol_provider = find_symbol_provider(*pointer_1, arg_2);
                if (symbol_provider)
                    break;
                pointer_1 = (int64 *)pointer_1[1];
                if (!pointer_1)
                    return value_1;
            }
            return symbol_provider;
        }
    }
    return value_1;
}

// Returns the address of a symbol from a library.
int64 get_library_symbol(int64 symbol_provider, int64 arg_1) {
    if (symbol_provider == 0 || arg_1 == 0)
        return 0;
    else
        return (*(int64(**)(void))(symbol_provider + 16))();
}

// Calls the finish method of a library and then of its dependencies.
int64 run_library_fini(int64 arg_1) {
    int64 result;
    int64 *pointer_1;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    result = (*(int64(**)(int64))(arg_1 + 32))(arg_1);
    if (!(uint32)result) {
        pointer_1 = *(int64 **)(arg_1 + 1112);
        result = 0;
        if (pointer_1) {
            while (1) {
                result = run_library_fini(*pointer_1);
                if ((uint32)result)
                    break;
                pointer_1 = (int64 *)pointer_1[1];
                if (!pointer_1)
                    return 0;
            }
        }
    }
    return result;
}

// dlsym replacement that finds a symbol by handle and records an error code.
int64 lookup_symbol_dlsym(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 symbol_provider, result;

    value_1 = 78;
    if ((uint64)(arg_1 + 1) < 2 || arg_1 == -3)
        goto LABEL_7;
    if (arg_1 == -2)
        arg_1 = default_library_handle;
    symbol_provider = find_symbol_provider(arg_1, arg_2);
    value_1 = 22;
    if (!symbol_provider || (result = get_library_symbol(symbol_provider, arg_2)) == 0) {
    LABEL_7:
        dlerror_code = value_1;
        return 0;
    }
    return result;
}

// Keeps the main library object for default symbol lookups.
void set_default_library_handle(int64 arg_1) {
    default_library_handle = arg_1;
}

// Resolves calloc, free, strerror, argument and environment functions.
int64 resolve_argument_functions(void) {
    uint32 value_1;

    value_1 = -1;
    library_loader_long_3687b48 = resolve_symbol_by_name(0xFFFFFFFF, 2u, "calloc");
    if (library_loader_long_3687b48) {
        library_loader_long_3687b70 = resolve_symbol_by_name(0xFFFFFFFF, 2u, "free");
        if (library_loader_long_3687b70) {
            libc_internal_strerror = resolve_symbol_by_name(0xFFFFFFFF, 2u, "_Strerror");
            if (libc_internal_strerror) {
                program_getargc = resolve_symbol_by_name(0xFFFFFFFF, 1u, "getargc");
                if (program_getargc || (program_getargc = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "getargc")) != 0) {
                    program_getargv = resolve_symbol_by_name(0xFFFFFFFF, 1u, "getargv");
                    if (program_getargv || (program_getargv = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "getargv")) != 0) {
                        program_environ = resolve_symbol_by_name(0xFFFFFFFF, 1u, "environ");
                        if (program_environ)
                            return 0;
                        program_environ = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "environ");
                        if (program_environ)
                            return 0;
                    }
                }
            }
        }
    }
    return value_1;
}

// Returns the text of the last loader error.
int64 sys_dlerror(void) {
    if (!&data_6850)
        return 0;
    if (dlerror_code)
        return libc_internal_strerror((uint32)dlerror_code, 0);
    return 0;
}

// ============================================================================
//  ELF Libraries
// ============================================================================

// Allocates a library object for an ELF shared file and sets its methods.
int64 create_elf_library(int64 arg_1, int64 arg_2) {
    int64 current_open_elf_library;

    current_open_elf_library = elf_loader_calloc(1, 1232);
    AT(uint64, current_open_elf_library, 1104) = arg_1;
    *(uint64 *)current_open_elf_library = open_elf_library;
    AT(uint64, current_open_elf_library, 8) = inside_5020;
    AT(uint64, current_open_elf_library, 16) = find_elf_symbol;
    AT(uint64, current_open_elf_library, 24) = inside_5160;
    AT(uint64, current_open_elf_library, 32) = inside_5210;
    AT(uint64, current_open_elf_library, 40) = close_elf_library;
    AT(uint64, current_open_elf_library, 48) = destroy_elf_library;
    AT(uint32, current_open_elf_library, 1096) = 0;
    elf_loader_strcpy(current_open_elf_library + 56, arg_2);
    return current_open_elf_library;
}

// Reads an ELF shared object, maps it, relocates it and sets memory protection.
int64 open_elf_library(uint64 *pointer_1) {
    int64 result, value_1, do_syscall_4, value_2, text, value_3, text_2, value_4, text_4, value_5, value_6, value_7, value_10, text_5;
    int64 do_syscall_5;
    int do_syscall_2;
    uint32 do_syscall_3;
    uint64 value_8, value_9, value_11, value_12;
    char *text_3;
    int64 value_13; // rcx OVERLAPPED
    uint64 value_14;
    int64 value_15;
    int64 value_16;
    int64 value_17;
    int64 value_18;
    uint64 *pointer_2;
    uint32 *pointer_3;
    int64 value_19;
    int64 value_20;
    uint32 *pointer_4;
    int value_21;
    uint32 value_22;
    int64 value_23;
    uint32 value_24;
    int64 value_25;
    uint32 value_26;
    int64 value_27;
    int64 value_28;
    int64 *pointer_5;
    char *text_1;
    int64 dynamic_library;
    int64 current_dynamic_library;
    char value_29;
    int64 value_30;
    int64 value_31;
    int64 value_32;
    int64 value_33;
    uint64 value_34;
    uint64 value_35;
    int64 *pointer_6;
    int64 value_36;
    int64 value_37;
    int64 value_38;
    int64 value_39;
    uint64 *pointer_7;
    int64 value_40;
    char *text_6;
    int64 symbol_provider;
    int64 library_symbol;
    int64 symbol_provider_2;
    int64 value_41;
    int64 value_42;
    bool value_43;
    uint64 value_44;
    int64 value_45;
    int64 value_46;
    int64 value_47;
    int64 text_7;
    uint64 value_48;
    uint8 value_49;
    uint8 value_50;
    char value_51;
    int64 value_52;
    int protect_memory_range_2;
    bool value_53;
    int64 value_54;
    uint64 i;
    int64 value_55;
    uint8 buffer_1[1032];
    uint32 *pointer_8;
    int64 value_56;
    int64 value_57;
    uint64 *pointer_9;
    int64 value_58;
    uint64 value_59;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_2 = 0;
    value_4 = 0;
    text_4 = 0;
    value_5 = 0;
    result = ((int64 (*)())find_library_file)(pointer_1 + 7, buffer_1);
    if ((uint32)result)
        return result;
    do_syscall_2 = do_syscall(5, buffer_1, 0, value_1);
    do_syscall_3 = do_syscall_2;
    pointer_9 = pointer_1 + 7;
    if (do_syscall_2 >= 0) {
        do_syscall_4 = do_syscall(478, (uint32)do_syscall_2, 0, 2);
        if (do_syscall_4 < 0 || (value_2 = do_syscall_4, do_syscall(478, do_syscall_3, 0, 0) < 0)) {
            text_3 = "lseek";
        } else {
            text = elf_loader_malloc(value_2);
            if (text) {
                value_3 = text;
                if (do_syscall(3, do_syscall_3, text, value_2) == value_2) {
                    if (do_syscall(6, do_syscall_3, text_2, value_4) >= 0)
                        goto LABEL_14;
                    klog_perror("close");
                    elf_loader_free(value_3);
                    goto LABEL_13;
                }
                klog_perror("read");
                elf_loader_free(value_3);
            LABEL_11:
                value_3 = 0;
                do_syscall(6, do_syscall_3, text_4, value_5);
                goto LABEL_14;
            }
            text_3 = "malloc";
        }
        klog_perror(text_3);
        goto LABEL_11;
    }
    klog_perror("open");
LABEL_13:
    value_3 = 0;
LABEL_14:
    pointer_1[141] = value_3;
    result = 0xFFFFFFFFLL;
    if (!value_3)
        return result;
    pointer_1[142] = value_3;
    value_6 = AT(uint64, value_3, 32);
    pointer_1[143] = value_3 + value_6;
    pointer_1[144] = value_3 + AT(uint64, value_3, 40);
    if (AT(uint16, value_3, 56)) {
        value_7 = value_6 + value_3 + 40;
        value_8 = -1;
        value_9 = 0;
        value_10 = 0;
        do {
            value_11 = value_9;
            value_12 = *(uint64 *)(value_7 + value_10 - 24);
            if (value_12 < value_8)
                value_8 = *(uint64 *)(value_7 + value_10 - 24);
            value_9 = AT(uint64, value_7, value_10) + value_12;
            if (value_11 > value_9)
                value_9 = value_11;
            value_10 += 56;
        } while (56LL * AT(uint16, value_3, 56) != value_10);
        text_5 = ((value_9 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL) - (value_8 & 0xFFFFFFFFFFFFC000LL);
    } else {
        text_5 = 0x4000;
    }
    pointer_1[136] = text_5;
    if (AT(uint16, value_3, 16) != 3) {
        klog_printf("%s: Not a shared object\n", pointer_9);
        return 0xFFFFFFFFLL;
    }
    do_syscall_5 = do_syscall(477, 0, text_5, 3);
    pointer_1[135] = do_syscall_5;
    if (do_syscall_5 == -1)
        return 0xFFFFFFFFLL;
    value_13 = 0;
    if (!*(uint16 *)(pointer_1[142] + 56LL))
        goto LABEL_78;
    value_14 = 0;
    do {
        value_15 = pointer_1[143];
        value_16 = value_15 + 56 * value_14;
        if (*(uint32 *)value_16 != 2) {
            if (*(uint32 *)value_16 == 1 && AT(uint64, value_16, 40) && AT(uint64, value_16, 32))
                ((long (*)())elf_loader_memcpy)(AT(uint64, value_16, 16) + pointer_1[135], AT(uint64, value_16, 8) + pointer_1[141]);
        LABEL_66:
            value_13 = 0;
        LABEL_67:
            value_29 = 1;
            goto LABEL_68;
        }
        value_17 = pointer_1[141];
        value_18 = AT(uint64, value_16, 8);
        pointer_2 = (uint64 *)(value_17 + value_18 + 8);
        pointer_3 = 0;
        while (2) {
            value_19 = *(pointer_2 - 1);
            switch (value_19) {
            case 0LL:
                if (pointer_3) {
                    value_20 = *pointer_3;
                    if (*pointer_3) {
                        pointer_4 = &pointer_3[2 * pointer_3[2]];
                        value_21 = -pointer_3[1];
                        value_22 = 0;
                        value_23 = 0;
                        do {
                            value_24 = pointer_4[value_23 + 4];
                            if (value_24) {
                                do
                                    value_25 = value_21 + value_24++;
                                while ((pointer_4[value_20 + 4 + value_25] & 1) == 0);
                                value_26 = value_24 - 1;
                                if (value_26 <= value_22)
                                    value_26 = value_22;
                                value_22 = value_26;
                            }
                            ++value_23;
                        } while (value_23 != value_20);
                        value_27 = 24LL * (value_22 + 1);
                    } else {
                        value_27 = 24;
                    }
                    pointer_1[147] = value_27;
                }
                value_28 = AT(uint64, value_17, value_18);
                if (!value_28)
                    goto LABEL_66;
                value_59 = value_14;
                pointer_5 = (int64 *)(value_17 + value_18 + 16);
                break;
            case 1LL:
            case 3LL:
            case 4LL:
            case 7LL:
            case 8LL:
            case 9LL:
            case 10LL:
            case 11LL:
            case 12LL:
            case 13LL:
            case 14LL:
            case 15LL:
            case 16LL:
            case 17LL:
            case 18LL:
            case 19LL:
            case 20LL:
            case 21LL:
            case 22LL:
            case 24LL:
                goto LABEL_35;
            case 2LL:
                pointer_1[149] = *pointer_2;
                pointer_2 += 2;
                continue;
            case 5LL:
                pointer_1[145] = *pointer_2 + value_17 + AT(uint64, value_15, 8);
                pointer_2 += 2;
                continue;
            case 6LL:
                pointer_1[146] = *pointer_2 + value_17 + AT(uint64, value_15, 8);
                pointer_2 += 2;
                continue;
            case 23LL:
                pointer_1[148] = *pointer_2 + value_17 + AT(uint64, value_15, 8);
                pointer_2 += 2;
                continue;
            case 25LL:
                pointer_1[150] = *pointer_2 + pointer_1[135];
                pointer_2 += 2;
                continue;
            case 26LL:
                pointer_1[152] = *pointer_2 + pointer_1[135];
                pointer_2 += 2;
                continue;
            case 27LL:
                pointer_1[151] = *pointer_2;
                pointer_2 += 2;
                continue;
            case 28LL:
                pointer_1[153] = *pointer_2;
                goto LABEL_35;
            default:
                if (value_19 == 1879047925) {
                    pointer_3 = (uint32 *)(*pointer_2 + value_17 + AT(uint64, value_15, 8));
                    pointer_2 += 2;
                } else {
                LABEL_35:
                    pointer_2 += 2;
                }
                continue;
            }
            break;
        }
        while (1) {
            if (value_28 != 1)
                goto LABEL_60;
            text_1 = (char *)(*(pointer_5 - 1) + pointer_1[145]);
            dynamic_library = load_dynamic_library(pointer_1, text_1);
            value_13 = 0xFFFFFFFFLL;
            if (!dynamic_library) {
                value_29 = 0;
                value_14 = value_59;
                goto LABEL_68;
            }
            current_dynamic_library = dynamic_library;
            if ((uint32)open_library_reference(dynamic_library))
                break;
            if ((uint32)add_library_child(pointer_1, current_dynamic_library))
                goto LABEL_74;
        LABEL_60:
            value_28 = *pointer_5;
            pointer_5 += 2;
            if (!value_28) {
                value_13 = 0;
                value_14 = value_59;
                goto LABEL_67;
            }
        }
        klog_printf("%s: unable to load '%s'\n", (char *)pointer_1 + 56, text_1);
        destroy_library(current_dynamic_library);
    LABEL_74:
        value_29 = 0;
        value_14 = value_59;
        value_13 = 0xFFFFFFFFLL;
    LABEL_68:
        if (!value_29)
            break;
        ++value_14;
    } while (value_14 < *(uint16 *)(pointer_1[142] + 56LL));
LABEL_78:
    if (!(uint32)value_13 && *(uint16 *)(pointer_1[142] + 60LL)) {
        value_30 = 0;
        do {
            value_31 = pointer_1[144];
            value_57 = value_30;
            value_59 = value_30 << 6;
            value_13 = 0;
            if (*(uint32 *)(value_31 + (value_30 << 6) + 4) == 4) {
                value_32 = value_59 + value_31;
                value_13 = 0;
                if (AT(uint64, value_32, 32) >= 0x18u) {
                    value_33 = AT(uint64, value_32, 24) + pointer_1[141];
                    value_34 = 0;
                    do {
                        value_35 = *(uint64 *)(value_33 + 24 * value_34 + 8);
                        pointer_6 = (int64 *)(value_33 + 24 * value_34);
                        switch ((int)value_35) {
                        case 1:
                            pointer_8 = (uint32 *)(pointer_1[146] + 24 * HIGH32(value_35));
                            value_36 = pointer_1[135];
                            value_37 = pointer_1[145];
                            value_38 = *pointer_8;
                            value_39 = *pointer_6;
                            value_58 = 0;
                            pointer_7 = pointer_1;
                            do {
                                value_40 = (int64)pointer_7;
                                pointer_7 = (uint64 *)pointer_7[138];
                            } while (pointer_7);
                            text_6 = (char *)(value_38 + value_37);
                            value_56 = value_39 + value_36;
                            symbol_provider = find_symbol_provider(value_40, text_6);
                            if (symbol_provider &&
                                    (library_symbol = get_library_symbol(symbol_provider, text_6), (value_58 = library_symbol) != 0) ||
                                (symbol_provider_2 = find_symbol_provider(pointer_1, text_6)) != 0 &&
                                    (library_symbol = get_library_symbol(symbol_provider_2, text_6), (value_58 = library_symbol) != 0)) {
                                value_58 = pointer_6[2] + library_symbol;
                                ((long (*)())elf_loader_memcpy)(value_56, &value_58);
                            } else if ((pointer_8[1] & 0xF0) != 0x20) {
                                klog_printf("%s: unable to resolve '%s'\n", (char *)pointer_1 + 56, text_6);
                            }
                            break;
                        case 6:
                        case 7:
                            relocate_imported_symbol(pointer_1, value_33 + 24 * value_34);
                            break;
                        case 8:
                            value_41 = pointer_1[135];
                            value_42 = value_41 + *pointer_6;
                            value_58 = pointer_6[2] + value_41;
                            ((long (*)())elf_loader_memcpy)(value_42, &value_58);
                            break;
                        default:
                            klog_printf("Unsupported relocation type %x\n", *(uint64 *)(value_33 + 24 * value_57 + 8));
                            return 0xFFFFFFFFLL;
                        }
                        ++value_34;
                        *(uint128 *)(&value_13 - 1) = 0xAAAAAAAAAAAAAAABLL;
                    } while (*(uint64 *)(pointer_1[144] + value_59 + 32) / 0x18uLL > value_34);
                }
            }
            value_30 = value_57 + 1;
        } while (value_57 + 1 < (uint64) * (uint16 *)(pointer_1[142] + 60LL) && !(uint32)value_13);
    }
    value_59 = value_13;
    if (pointer_1[149] >= 0x18u) {
        value_54 = 0;
        for (i = 0; pointer_1[149] / 0x18uLL > i; ++i) {
            value_55 = pointer_1[148];
            if ((uint32) * (uint64 *)(value_55 + value_54 + 8) == 7) {
                if ((uint32)relocate_imported_symbol(pointer_1, value_54 + value_55))
                    return 0xFFFFFFFFLL;
            } else {
                klog_printf("Unsupported plt relocation type %x\n", *(uint64 *)(value_55 + value_54 + 8));
            }
            value_54 += 24;
        }
    }
    value_43 = (uint32)value_59 == 0;
    result = 0xFFFFFFFFLL;
    if (*(uint16 *)(pointer_1[142] + 56LL) && !(uint32)value_59) {
        value_44 = 1;
        value_45 = 0;
        do {
            value_46 = pointer_1[143];
            value_43 = 1;
            if (AT(uint32, value_46, value_45) == 1) {
                value_47 = *(uint64 *)(value_46 + value_45 + 40);
                if (value_47) {
                    text_7 = *(uint64 *)(value_46 + value_45 + 16) + pointer_1[135];
                    value_48 = (value_47 + 0x3FFF) & 0xFFFFFFFFFFFFC000LL;
                    value_49 = __ROL1__(*(uint8 *)(value_46 + value_45 + 4), 4);
                    value_50 = (4 * (value_49 & 0x33)) | (value_49 >> 2) & 0x33;
                    value_51 = (2 * (value_50 & 0x55)) | (value_50 >> 1) & 0x55;
                    value_52 = (uint8)value_51 >> 5;
                    if (value_51 < 0)
                        protect_memory_range_2 = protect_memory_range(0xFFFFFFFFLL, text_7, value_48, value_52);
                    else
                        protect_memory_range_2 = do_syscall(74, text_7, value_48, value_52);
                    value_53 = protect_memory_range_2 == 0;
                    result = 0xFFFFFFFFLL;
                    if (!value_53) {
                        klog_perror("mprotect");
                        result = 0xFFFFFFFFLL;
                        value_43 = 0;
                    }
                }
            }
            if (!value_43)
                break;
            value_45 += 56;
        } while (value_44++ < *(uint16 *)(pointer_1[142] + 56LL));
    }
    if (value_43) {
        elf_loader_strcpy(pointer_9, buffer_1);
        return 0;
    }
    return result;
}

// Looks a name up in a loaded ELF library's symbol table.
int64 find_elf_symbol(uint64 *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_4;
    uint64 value_3;

    if (!pointer_1[146] || !pointer_1[145] || !pointer_1[135] || pointer_1[147] < 0x18u)
        return 0;
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    while (1) {
        value_4 = pointer_1[146];
        if (*(uint64 *)(value_4 + value_2 + 16)) {
            if (!(uint32)elf_loader_strcmp(arg_1, pointer_1[145] + AT(uint32, value_4, value_2)))
                break;
        }
        ++value_3;
        value_2 += 24;
        if (value_3 >= pointer_1[147] / 0x18uLL)
            return value_1;
    }
    return *(uint64 *)(pointer_1[146] + value_2 + 8) + pointer_1[135];
}

// Unmaps an ELF library and clears its tables.
int64 close_elf_library(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, int arg_5, int arg_6) {
    int64 value_1, text;

    value_1 = AT(uint64, arg_1, 1128);
    if (value_1)
        ((void (*)(int64, int64, int64, int, int, int))elf_loader_free)(value_1, arg_2, arg_3, arg_4, arg_5, arg_6);
    text = AT(uint64, arg_1, 1080);
    if (text)
        do_syscall(73, text, AT(uint64, arg_1, 1088), *(int64 *)&arg_4);
    AT(uint128, arg_1, 1128) = 0u;
    AT(uint128, arg_1, 1144) = 0u;
    AT(uint128, arg_1, 1160) = 0u;
    AT(uint64, arg_1, 1176) = 0;
    AT(uint128, arg_1, 1080) = 0u;
    return 0;
}

// Unmaps an ELF library and frees its object.
int64 destroy_elf_library(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4, int arg_5, int arg_6) {
    int64 value_1, text, value_2;

    value_1 = AT(uint64, arg_1, 1128);
    if (value_1)
        ((void (*)(int64, int64, int64, int, int, int))elf_loader_free)(value_1, arg_2, arg_3, arg_4, arg_5, arg_6);
    text = AT(uint64, arg_1, 1080);
    if (text)
        do_syscall(73, text, AT(uint64, arg_1, 1088), *(int64 *)&arg_4);
    AT(uint128, arg_1, 1128) = 0u;
    AT(uint128, arg_1, 1144) = 0u;
    AT(uint128, arg_1, 1160) = 0u;
    AT(uint64, arg_1, 1176) = 0;
    AT(uint128, arg_1, 1080) = 0u;
    return ((long (*)())elf_loader_free)(arg_1, text, arg_3, *(uint64 *)&arg_4, *(uint64 *)&arg_5, *(uint64 *)&arg_6, value_2);
}

// Resolves the C functions needed by the ELF library loader.
int64 resolve_elf_loader_functions(void) {
    uint32 value_1;

    value_1 = -1;
    elf_loader_strcmp = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcmp");
    if (elf_loader_strcmp) {
        elf_loader_strcpy = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcpy");
        if (elf_loader_strcpy) {
            elf_loader_malloc = resolve_symbol_by_name(0xFFFFFFFF, 2u, "malloc");
            if (elf_loader_malloc) {
                elf_loader_calloc = resolve_symbol_by_name(0xFFFFFFFF, 2u, "calloc");
                if (elf_loader_calloc) {
                    elf_loader_memcpy = resolve_symbol_by_name(0xFFFFFFFF, 2u, "memcpy");
                    if (elf_loader_memcpy) {
                        elf_loader_free = resolve_symbol_by_name(0xFFFFFFFF, 2u, "free");
                        return (uint32) - (elf_loader_free == 0);
                    }
                }
            }
        }
    }
    return value_1;
}

// Finds an imported symbol in the dependencies and writes its address into place.
int64 relocate_imported_symbol(void *pointer_1, int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, symbol_provider, symbol_provider_2, result;
    uint32 *pointer_2;
    uint64 *pointer_3;
    char *text_1;
    int64 buffer_1[5];

    pointer_2 = (uint32 *)(*((uint64 *)pointer_1 + 146) + 24LL * AT(uint32, arg_1, 12));
    value_1 = *((uint64 *)pointer_1 + 135);
    value_2 = *((uint64 *)pointer_1 + 145);
    value_3 = *pointer_2;
    value_4 = *(uint64 *)arg_1;
    buffer_1[0] = 0;
    pointer_3 = pointer_1;
    do {
        value_5 = (int64)pointer_3;
        pointer_3 = (uint64 *)pointer_3[138];
    } while (pointer_3);
    text_1 = (char *)(value_3 + value_2);
    value_6 = value_4 + value_1;
    symbol_provider = find_symbol_provider(value_5, text_1);
    if (symbol_provider && (buffer_1[0] = get_library_symbol(symbol_provider, text_1)) != 0 ||
        (symbol_provider_2 = find_symbol_provider(pointer_1, text_1)) != 0 &&
            (buffer_1[0] = get_library_symbol(symbol_provider_2, text_1)) != 0) {
        elf_loader_memcpy(value_6, buffer_1, 8);
        return 0;
    } else {
        result = 0;
        if ((pointer_2[1] & 0xF0) != 0x20) {
            klog_printf("%s: unable to resolve '%s'\n", (char *)pointer_1 + 56, text_1);
            return 0xFFFFFFFFLL;
        }
    }
    return result;
}

// ============================================================================
//  System Modules
// ============================================================================

// Allocates a library object for a system sprx and sets its methods.
int64 create_sprx_library(int64 arg_1, int64 arg_2) {
    int64 current_open_sprx_library;

    current_open_sprx_library = sprx_loader_calloc(1, 1168);
    AT(uint64, current_open_sprx_library, 1104) = arg_1;
    *(uint64 *)current_open_sprx_library = open_sprx_library;
    AT(uint64, current_open_sprx_library, 8) = inside_5890;
    AT(uint64, current_open_sprx_library, 16) = inside_58a0;
    AT(uint64, current_open_sprx_library, 24) = inside_59b0;
    AT(uint64, current_open_sprx_library, 32) = inside_5a60;
    AT(uint64, current_open_sprx_library, 40) = close_sprx_library;
    AT(uint64, current_open_sprx_library, 48) = destroy_sprx_library;
    AT(uint32, current_open_sprx_library, 1096) = 0;
    sprx_loader_strcpy(current_open_sprx_library + 56, arg_2);
    return current_open_sprx_library;
}

// Loads a system module with sysmodule or kernel calls and reads its symbol tables.
int64 open_sprx_library(int64 arg_1) {
    int64 text, i, text_2, text_3, kernel_process, kernel_process_2, kernel_process_3, value_5, kernel_process_4, value_6;
    uint32 value_1;
    int value_2, value_3, value_4;
    uint8 buffer_1[1024];
    uint8 buffer_2[8];
    uint8 buffer_3[40];
    int buffer_4[11];

    buffer_4[0] = 0;
    text = arg_1 + 56;
    if (!(uint32)sprx_loader_strcmp(arg_1 + 56, "libkernel.sprx") || !(uint32)sprx_loader_strcmp(text, "libkernel_web.sprx") ||
        !(uint32)sprx_loader_strcmp(text, "libkernel_sys.sprx")) {
        value_4 = ((resolve_symbol_by_name(0xFFFFFFFF, 1u, "sceKernelDlsym") == 0) << 13) + 1;
        value_2 = 0;
    LABEL_12:
        buffer_4[0] = value_4;
        goto LABEL_13;
    }
    value_1 = -1;
    value_2 = 0;
    if ((int)find_dynlib_handle_by_name(0xFFFFFFFFLL, text, buffer_4) >= 0) {
    LABEL_13:
        value_1 = -1;
        if ((int)find_dynlib_by_handle(0xFFFFFFFFLL, buffer_4[0], buffer_2) < 0 ||
            (int)read_kernel_memory(kernel_process, text, 1024) < 0 || (int)read_kernel_memory(kernel_process_2, buffer_3, 288) < 0) {
            goto LABEL_21;
        }
        text_2 = sprx_loader_malloc(value_6);
        AT(uint64, arg_1, 1136) = text_2;
        if (text_2) {
            if ((int)read_kernel_memory(kernel_process_4, text_2, value_6) < 0)
                goto LABEL_21;
            text_3 = sprx_loader_malloc(value_5);
            AT(uint64, arg_1, 1144) = text_3;
            if (text_3) {
                if ((int)read_kernel_memory(kernel_process_3, text_3, value_5) >= 0) {
                    AT(uint32, arg_1, 1128) = buffer_4[0];
                    AT(uint32, arg_1, 1160) = value_2;
                    AT(uint64, arg_1, 1152) = value_5;
                    return 0;
                }
            LABEL_21:
                klog_puts("Unknown kernel I/O error");
                return value_1;
            }
        }
        klog_perror("malloc");
        return value_1;
    }
    if (!(uint32)((int64 (*)())find_library_file)(text, buffer_1)) {
        for (i = 1; i != 275; i += 2) {
            if (!(uint32)sprx_loader_strcmp(text, (&library_loader_pointer_a33330)[i - 1])) {
                value_3 = sce_load_system_module(LOW32((&library_loader_pointer_a33330)[i]));
                if (value_3) {
                    klog_printf("sceSysmoduleLoadModuleInternal: 0x%x\n", value_3);
                    return value_1;
                }
            }
        }
        value_4 = sce_load_start_module(buffer_1, 0, 0, 0, 0, 0);
        value_2 = 1;
        goto LABEL_12;
    }
    return value_1;
}

// Stops the system module and frees its copied tables.
int64 close_sprx_library(int64 arg_1) {
    int64 result;

    if (!AT(uint32, arg_1, 1160) || (result = ((int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))sce_stop_unload_module)(
                                         AT(uint32, arg_1, 1128), 0, 0, 0, 0, 0),
                                     !(uint32)result)) {
        if (AT(uint64, arg_1, 1136))
            ((long (*)())sprx_loader_free)();
        if (AT(uint64, arg_1, 1144))
            ((long (*)())sprx_loader_free)();
        AT(uint32, arg_1, 1128) = -1;
        AT(uint128, arg_1, 1136) = 0u;
        AT(uint64, arg_1, 1152) = 0;
        AT(uint128, arg_1, 1080) = 0u;
        AT(uint32, arg_1, 1160) = 0;
        return 0;
    }
    return result;
}

// Stops the system module, frees its tables and the object.
int64 destroy_sprx_library(int64 arg_1) {
    int64 value_1, value_2;

    if (AT(uint32, arg_1, 1160) && (uint32)((int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))sce_stop_unload_module)(
                                       AT(uint32, arg_1, 1128), 0, 0, 0, 0, 0)) {
        AT(uint32, arg_1, 1160) = 0;
    }
    value_1 = AT(uint64, arg_1, 1136);
    if (value_1)
        ((long (*)())sprx_loader_free)(value_1);
    value_2 = AT(uint64, arg_1, 1144);
    if (value_2)
        ((long (*)())sprx_loader_free)(value_2);
    AT(uint32, arg_1, 1128) = -1;
    AT(uint128, arg_1, 1136) = 0u;
    AT(uint64, arg_1, 1152) = 0;
    AT(uint128, arg_1, 1080) = 0u;
    AT(uint32, arg_1, 1160) = 0;
    return ((long (*)())sprx_loader_free)(arg_1);
}

// Resolves module load, string, memory and sysmodule functions for sprx loading. Careful: this C does not know
// where the original gets rax from; the ELF uses the exact code.
int64 resolve_sprx_loader_functions() {
    int64 value_3;
    uint32 value_1, value_2;

    value_1 = -1;
    value_2 = ((resolve_symbol_by_name(0xFFFFFFFF, 1u, "sceKernelDlsym") == 0) << 13) + 1;
    sce_load_start_module = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64, uint64))resolve_symbol_by_name(
        0xFFFFFFFF, value_2, "sceKernelLoadStartModule");
    if (sce_load_start_module) {
        sce_stop_unload_module = resolve_symbol_by_name(0xFFFFFFFF, value_2, "sceKernelStopUnloadModule");
        if (sce_stop_unload_module) {
            sprx_loader_strcpy = (int64 (*)(uint64, uint64))resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcpy");
            if (sprx_loader_strcpy) {
                sprx_loader_strcmp = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcmp");
                if (sprx_loader_strcmp) {
                    library_loader_long_3687ba0 = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strncmp");
                    if (library_loader_long_3687ba0) {
                        sprx_loader_calloc = (int64 (*)(uint64, uint64))resolve_symbol_by_name(0xFFFFFFFF, 2u, "calloc");
                        if (sprx_loader_calloc) {
                            sprx_loader_malloc = resolve_symbol_by_name(0xFFFFFFFF, 2u, "malloc");
                            if (sprx_loader_malloc) {
                                sprx_loader_free = resolve_symbol_by_name(0xFFFFFFFF, 2u, "free");
                                if (sprx_loader_free) {
                                    if (!(uint32)find_dynlib_handle_by_name(0xFFFFFFFFLL, "libSceSysmodule.sprx", (char *)&value_3 + 4) ||
                                        (HIGH32(value_3) = ((long (*)())sce_load_start_module)("/system/common/lib/libSceSysmodule.sprx", 0,
                                                                                               0, 0, 0, 0, value_3)) != 0) {
                                        sce_load_system_module =
                                            resolve_symbol_by_name(0xFFFFFFFF, HIGH32(value_3), "sceSysmoduleLoadModuleInternal");
                                        return (uint32) - (sce_load_system_module == 0);
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// ============================================================================
//  Payload Library
// ============================================================================

// Creates the library object that stands for the payload itself.
int64 create_main_library(int64 arg_1) {
    int64 current_open_main_library, text, value_1;
    uint32 do_syscall_2;

    // Never set in the original either: leftovers of the registers.
    text = 0;
    value_1 = 0;
    current_open_main_library = ((long (*)())main_library_calloc)(1, 1152);
    do_syscall_2 = do_syscall(20, 1152, text, value_1);
    *(uint64 *)current_open_main_library = open_main_library;
    AT(uint64, current_open_main_library, 8) = run_payload_constructors;
    AT(uint64, current_open_main_library, 16) = inside_6400;
    AT(uint64, current_open_main_library, 24) = inside_64c0;
    AT(uint64, current_open_main_library, 32) = close_main_library;
    AT(uint64, current_open_main_library, 40) = inside_65c0;
    AT(uint64, current_open_main_library, 48) = destroy_main_library;
    AT(uint32, current_open_main_library, 1096) = 0;
    AT(uint64, current_open_main_library, 1080) = &library_loader_data_0;
    AT(uint64, current_open_main_library, 1088) = &munmap;
    ((long (*)())main_library_strcpy)(current_open_main_library + 56, arg_1);
    do_syscall(616, do_syscall_2, current_open_main_library + 56, 1024);
    return current_open_main_library;
}

// Loads the payload's needed libraries and applies its own relocations.
int64 open_main_library(uint64 *pointer_1) {
    uint64 value_1, value_2, value_3, value_4, value_15, value_16;
    int64 value_5, value_6, value_9, value_11, value_13, value_14, dynamic_library, current_dynamic_library, current_dynamic_library_2;
    int value_7, add_library_child_2;
    uint32 value_8, value_10, value_12;
    uint64 *pointer_2;
    uint64 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint64 *pointer_6;
    uint64 *pointer_7;
    char *text_1;
    uint64 value_17; // rdx OVERLAPPED
    int64 value_18;  // rcx OVERLAPPED
    uint64 value_19;
    uint64 *pointer_8;
    uint64 *pointer_9;
    uint64 value_20;
    int64 value_21;
    uint64 value_22;
    int64 symbol_provider;
    char *text;
    uint64 value_23;
    uint64 value_24;
    int64 value_25;
    int64 buffer_1[6];

    pointer_2 = pointer_1;
    pointer_3 = (uint64 *)&data_34f8008;
    value_1 = 0;
    pointer_4 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    while (2) {
        value_5 = *(pointer_3 - 1);
        switch (value_5) {
        case 0LL:
            if (pointer_4) {
                value_6 = *pointer_4;
                if (*pointer_4) {
                    pointer_5 = &pointer_4[2 * pointer_4[2]];
                    value_7 = -pointer_4[1];
                    value_8 = 0;
                    value_9 = 0;
                    do {
                        value_10 = pointer_5[value_9 + 4];
                        if (value_10) {
                            do
                                value_11 = value_7 + value_10++;
                            while ((pointer_5[value_6 + 4 + value_11] & 1) == 0);
                            value_12 = value_10 - 1;
                            if (value_12 <= value_8)
                                value_12 = value_8;
                            value_8 = value_12;
                        }
                        ++value_9;
                    } while (value_9 != value_6);
                    value_13 = 24LL * (value_8 + 1);
                    pointer_2 = pointer_1;
                } else {
                    value_13 = 24;
                }
                pointer_2[143] = value_13;
            }
            value_23 = value_4;
            pointer_6 = &data_34f8008;
            value_24 = value_2;
            break;
        case 1LL:
        case 3LL:
        case 4LL:
        case 9LL:
        case 10LL:
        case 11LL:
        case 12LL:
        case 13LL:
        case 14LL:
        case 15LL:
        case 16LL:
        case 17LL:
        case 18LL:
        case 19LL:
        case 20LL:
        case 21LL:
        case 22LL:
            goto LABEL_3;
        case 2LL:
            value_2 = *pointer_3;
            goto LABEL_3;
        case 5LL:
            pointer_1[142] = *pointer_3 + pointer_1[135];
            pointer_3 += 2;
            continue;
        case 6LL:
            pointer_1[141] = *pointer_3 + pointer_1[135];
            pointer_3 += 2;
            continue;
        case 7LL:
            value_3 = *pointer_3 + pointer_1[135];
            pointer_3 += 2;
            continue;
        case 8LL:
            value_1 = *pointer_3;
            pointer_3 += 2;
            continue;
        case 23LL:
            value_4 = *pointer_3 + pointer_1[135];
            pointer_3 += 2;
            continue;
        default:
            if (value_5 == 1879047925) {
                pointer_4 = (uint32 *)(*pointer_3 + pointer_1[135]);
                pointer_3 += 2;
            } else {
            LABEL_3:
                pointer_3 += 2;
            }
            continue;
        }
        break;
    }
    while (1) {
        value_14 = *(pointer_6 - 1);
        if (value_14 != 1)
            break;
        value_15 = value_3;
        value_16 = value_1;
        pointer_7 = pointer_6;
        text_1 = (char *)(*pointer_6 + pointer_2[142]);
        dynamic_library = load_dynamic_library(pointer_2, text_1);
        if (!dynamic_library) {
            text = "Unable to load %s\n";
            goto LABEL_43;
        }
        current_dynamic_library = dynamic_library;
        if ((int)open_library_reference(dynamic_library) < 0) {
            klog_printf("unable to load '%s'\n", text_1);
            destroy_library(current_dynamic_library);
            return 0xFFFFFFFFLL;
        }
        current_dynamic_library_2 = current_dynamic_library;
        pointer_2 = pointer_1;
        add_library_child_2 = add_library_child(pointer_1, current_dynamic_library_2);
        value_2 = value_24;
        value_1 = value_16;
        pointer_6 = pointer_7;
        value_3 = value_15;
        if (add_library_child_2)
            return 0xFFFFFFFFLL;
    LABEL_26:
        pointer_6 += 2;
    }
    if (value_14)
        goto LABEL_26;
    value_17 = value_2;
    value_18 = 0;
    if (value_2 < 0x18)
        return 0;
    value_19 = (uint64)(*(uint128 *)&value_17 * 0LL) >> 64 >> 4;
    pointer_8 = (uint64 *)(value_23 + 8);
    while (2) {
        value_20 = *pointer_8;
        if ((uint32)*pointer_8 != 7) {
            pointer_9 = pointer_8;
            klog_printf("Unsupported plt type %x\n", value_20);
            goto LABEL_35;
        }
        value_25 = pointer_2[141];
        text_1 = (char *)(pointer_2[142] + *(uint32 *)(value_25 + 24 * HIGH32(value_20)));
        value_21 = (int64)pointer_2;
        pointer_9 = pointer_8;
        value_22 = *(pointer_8 - 1) + pointer_2[135];
        buffer_1[0] = 0;
        symbol_provider = find_symbol_provider(value_21, text_1);
        if (symbol_provider) {
            buffer_1[0] = get_library_symbol(symbol_provider, text_1);
            if (buffer_1[0]) {
                ((long (*)())main_library_memcpy)(value_22, buffer_1, 8);
                goto LABEL_41;
            }
        }
        if ((*(uint8 *)(value_25 + 24 * HIGH32(value_20) + 4) & 0xF0) == 0x20) {
        LABEL_41:
            pointer_2 = pointer_1;
        LABEL_35:
            pointer_8 = pointer_9 + 3;
            if (!--value_19)
                return 0;
            continue;
        }
        break;
    }
    text = "Unable to resolve '%s'\n";
LABEL_43:
    klog_printf(text, text_1);
    return 0xFFFFFFFFLL;
}

// Calls every constructor of the payload with the program arguments.
int64 run_payload_constructors(int64 arg_1, uint32 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    if (&library_loader_data_34f4fe0 != (uint8 *)library_loader_pointer_34f4c38) {
        value_1 = 0;
        do
            ((void (*)(uint64, int64, int64))((long *)library_loader_pointer_34f4c38)[value_1++])(arg_2, arg_3, arg_4);
        while (((&library_loader_data_34f4fe0 - (uint8 *)library_loader_pointer_34f4c38) >> 3 == 0) +
                   ((&library_loader_data_34f4fe0 - (uint8 *)library_loader_pointer_34f4c38) >> 3) !=
               value_1);
    }
    return 0;
}

// Returns success without doing anything.
int64 close_main_library(void) {
    return 0;
}

// Thunk that frees the main library object.
int64 destroy_main_library(void) {
    return ((long (*)())main_library_free)();
}

// Resolves the C functions used by the main library object.
int64 resolve_main_library_functions(void) {
    uint32 value_1;

    value_1 = -1;
    main_library_calloc = resolve_symbol_by_name(0xFFFFFFFF, 2u, "calloc");
    if (main_library_calloc) {
        main_library_memcpy = resolve_symbol_by_name(0xFFFFFFFF, 2u, "memcpy");
        if (main_library_memcpy) {
            main_library_free = resolve_symbol_by_name(0xFFFFFFFF, 2u, "free");
            if (main_library_free) {
                main_library_strcpy = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcpy");
                if (main_library_strcpy) {
                    library_loader_long_3687b90 = resolve_symbol_by_name(0xFFFFFFFF, 2u, "strcmp");
                    return (uint32) - (library_loader_long_3687b90 == 0);
                }
            }
        }
    }
    return value_1;
}

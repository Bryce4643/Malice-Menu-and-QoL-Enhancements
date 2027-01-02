// ============================================================================
//  Kernel Access
//  Kernel read and write: processes, modules, rights, page protection and
//  direct memory access.
//
//  In this file:
//    Setting Up                                   3
//    Kernel Memory                                3
//    Processes And Modules                        5
//    Process Rights                               9
//    Memory Protection                            3
//    Other Process Memory                         5
//    Writing The Game                             2
//    Built Again For Game 1.003.001               2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Setting Up
// ============================================================================

// Takes the kernel read/write pipes and sockets and picks kernel offsets for the firmware.
int64 init_kernel_access(uint64 *pointer_1) {
    int64 result, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, kernel_process, value_11, value_12,
        kernel_process_2, symbol;
    int64 text, text_2;
    int value_1, value_10;
    int *pointer_2;
    int *pointer_3;
    int64 *current_process_memory_map_offset;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    pointer_2 = (int *)pointer_1[2];
    kernel_rw_master_socket = *pointer_2;
    result = 4294967287LL;
    if (kernel_rw_master_socket < 0)
        return result;
    kernel_rw_victim_socket = pointer_2[1];
    if (kernel_rw_victim_socket < 0)
        return result;
    pointer_3 = (int *)pointer_1[1];
    kernel_rw_read_pipe = *pointer_3;
    if (kernel_rw_read_pipe < 0)
        return result;
    kernel_rw_write_pipe = pointer_3[1];
    if (kernel_rw_write_pipe < 0)
        return result;
    kernel_write_primitive_address = pointer_1[3];
    result = 4294967282LL;
    if (!kernel_write_primitive_address)
        return result;
    kernel_data_base = pointer_1[4];
    if (!kernel_data_base)
        return result;
    buffer_1[0] = 0;
    value_1 = 0;
    if (!do_syscall(649, 2, 8, buffer_1) && buffer_1[0])
        value_1 = *(uint16 *)(buffer_1[0] + 22LL) << 16;
    result = 4294967218LL;
    if (value_1 > 123797503) {
        if (value_1 > 291504127) {
            if (value_1 > 322961407) {
                if (value_1 > 337641471) {
                    if (value_1 <= 337838079) {
                        if (value_1 != 337641472 && value_1 != 337772544)
                            return result;
                    } else if (value_1 != 337838080 && value_1 != 339738624 && value_1 != 339869696) {
                        return result;
                    }
                } else {
                    if (value_1 <= 325058559) {
                        if (value_1 != 322961408 && value_1 != 323092480)
                            return result;
                        value_2 = 744;
                        value_3 = 464;
                        value_4 = 34177512;
                        value_5 = 51606800;
                        value_6 = 14258276;
                        value_7 = 42770048;
                        value_8 = -13303808;
                        goto LABEL_151;
                    }
                    if (value_1 == 325058560) {
                        value_2 = 744;
                        value_3 = 464;
                        value_4 = 34177576;
                        value_5 = 51688720;
                        value_6 = 14270564;
                        value_7 = 42770048;
                        value_8 = -13369344;
                        goto LABEL_151;
                    }
                    if (value_1 != 335544320 && value_1 != 336592896)
                        return result;
                }
                value_2 = 744;
                value_3 = 464;
                value_4 = 34244728;
                value_5 = 51754256;
                value_6 = 14303332;
                value_7 = 42835616;
                value_8 = -13500416;
                goto LABEL_151;
            }
            if (value_1 > 306184191) {
                if (value_1 <= 309329919) {
                    if (value_1 != 306184192 && value_1 != 308281344)
                        return result;
                } else if (value_1 != 309329920) {
                    if (value_1 != 318767104 && value_1 != 320864256)
                        return result;
                    value_2 = 744;
                    value_3 = 464;
                    value_4 = 34177512;
                    value_5 = 51590416;
                    value_6 = 14258276;
                    value_7 = 42753536;
                    value_8 = -13303808;
                    goto LABEL_151;
                }
                goto LABEL_138;
            }
            if (value_1 > 302120959) {
                if (value_1 != 302120960 && value_1 != 304087040)
                    return result;
                goto LABEL_138;
            }
            if (value_1 != 291504128) {
                if (value_1 != 301989888)
                    return result;
            LABEL_138:
                value_2 = 744;
                value_3 = 464;
                value_4 = 34035688;
                value_5 = 51213584;
                value_6 = 14168164;
                value_7 = 42491392;
                value_8 = -13959168;
                goto LABEL_151;
            }
        LABEL_101:
            value_2 = 744;
            value_3 = 464;
            value_4 = 34035480;
            value_5 = 51082512;
            value_6 = 14205028;
            value_7 = 42425712;
            value_8 = -13828096;
            goto LABEL_151;
        }
        if (value_1 <= 157286399) {
            if (value_1 <= 140509183) {
                if (value_1 > 136314879) {
                    if (value_1 != 136314880 && value_1 != 138412032)
                        return result;
                } else {
                    if (value_1 == 123797504)
                        goto LABEL_147;
                    if (value_1 != 0x8000000)
                        return result;
                }
            } else {
                if (value_1 > 151322623) {
                    if (value_1 != 151322624 && value_1 != 153092096 && value_1 != 155189248)
                        return result;
                    goto LABEL_99;
                }
                if (value_1 != 140509184) {
                    if (value_1 != 150994944)
                        return result;
                    value_2 = 744;
                    value_3 = 464;
                    value_4 = 32921368;
                    value_5 = 50181392;
                    value_6 = 14098532;
                    goto LABEL_100;
                }
            }
            value_2 = 744;
            value_3 = 464;
            value_4 = 33183512;
            value_5 = 51361040;
            value_6 = 11284580;
            value_7 = 42425680;
            value_8 = -13041664;
            goto LABEL_151;
        }
        if (value_1 <= 272629759) {
            if (value_1 > 268500991) {
                if (value_1 != 268500992 && value_1 != 270532608)
                    return result;
            } else {
                if (value_1 == 157286400) {
                LABEL_99:
                    value_2 = 744;
                    value_3 = 464;
                    value_4 = 32921368;
                    value_5 = 50181392;
                    value_6 = 14102628;
                LABEL_100:
                    value_7 = 41246032;
                    value_8 = -13238272;
                    goto LABEL_151;
                }
                if (value_1 != 0x10000000)
                    return result;
            }
        } else {
            if (value_1 > 285212671) {
                if (value_1 != 285212672 && value_1 != 287309824 && value_1 != 289406976)
                    return result;
                goto LABEL_101;
            }
            if (value_1 != 272629760 && value_1 != 274726912)
                return result;
        }
        value_2 = 744;
        value_3 = 464;
        value_4 = 32921368;
        value_5 = 49952016;
        value_6 = 14127204;
        value_7 = 41311600;
        value_8 = -13369344;
        goto LABEL_151;
    }
    if (value_1 > 52428799) {
        if (value_1 > 84934655) {
            if (value_1 <= 117440511) {
                if (value_1 > 100663295) {
                    if (value_1 != 100663296 && value_1 != 100794368 && value_1 != 105906176)
                        return result;
                    value_2 = 744;
                    value_3 = 464;
                    value_4 = 33265352;
                    value_5 = 108655888;
                    value_6 = 106522860;
                    value_7 = 42376480;
                    value_8 = -12976128;
                    goto LABEL_151;
                }
                if (value_1 != 84934656 && value_1 != 89128960)
                    return result;
                goto LABEL_141;
            }
            if (value_1 <= 119537663) {
                if (value_1 != 117440512 && value_1 != 117506048)
                    return result;
            } else if (value_1 != 119537664 && value_1 != 121634816 && value_1 != 123731968) {
                return result;
            }
        LABEL_147:
            value_2 = 744;
            value_3 = 464;
            value_4 = 33183512;
            value_5 = 51148048;
            value_6 = 11305060;
            value_7 = 42310992;
            value_8 = -12910592;
            goto LABEL_151;
        }
        if (value_1 > 67305471) {
            if (value_1 <= 72417279) {
                if (value_1 != 67305472 && value_1 != 72351744)
                    return result;
            } else if (value_1 != 72417280) {
                if (value_1 != 83886080 && value_1 != 84017152)
                    return result;
            LABEL_141:
                value_2 = 736;
                value_3 = 456;
                value_4 = 33134280;
                value_5 = 109393168;
                value_6 = 107243244;
                value_7 = 43113728;
                value_8 = -12845056;
                goto LABEL_151;
            }
            goto LABEL_135;
        }
        if (value_1 > 0x3FFFFFF) {
            if (value_1 != 0x4000000 && value_1 != 67239936)
                return result;
        LABEL_135:
            value_2 = 736;
            value_3 = 456;
            value_4 = 31889016;
            value_5 = 107902144;
            value_6 = 105931892;
            value_7 = 41868472;
            value_8 = -12582912;
            goto LABEL_151;
        }
        if (value_1 != 52428800 && value_1 != 52494336)
            return result;
        goto LABEL_94;
    }
    if (value_1 > 0x1FFFFFF) {
        if (value_1 <= 36700159) {
            if (value_1 > 35979263) {
                if (value_1 != 35979264 && value_1 != 36044800)
                    return result;
            } else if (value_1 != 0x2000000 && value_1 != 35651584) {
                return result;
            }
        } else if (value_1 <= 40894463) {
            if (value_1 != 36700160 && value_1 != 38797312)
                return result;
        } else if (value_1 != 40894464) {
            if (value_1 != 50331648 && value_1 != 51380224)
                return result;
        LABEL_94:
            value_2 = 736;
            value_3 = 456;
            value_4 = 31397496;
            value_5 = 108704960;
            value_6 = 105276532;
            value_7 = 41344088;
            value_8 = -12386304;
            goto LABEL_151;
        }
        value_2 = 736;
        value_3 = 456;
        value_4 = 31003768;
        value_5 = 108082368;
        value_6 = 104731252;
        value_7 = 40901672;
        value_8 = -28835840;
        goto LABEL_151;
    }
    value_5 = 106321216;
    value_6 = 103026804;
    value_8 = -28573696;
    if (value_1 > 17825791) {
        if (value_1 <= 17956863) {
            if (value_1 != 17825792 && value_1 != 17891328)
                return result;
        } else if (value_1 != 17956864 && value_1 != 18022400 && value_1 != 18087936) {
            return result;
        }
        goto LABEL_122;
    }
    value_2 = 704;
    value_3 = 448;
    value_4 = 30856312;
    value_7 = 40705016;
    if (value_1 <= 16908287) {
        if (value_1 != 0x1000000 && value_1 != 16842752)
            return result;
        goto LABEL_151;
    }
    if (value_1 != 16908288) {
        if (value_1 != 17104896)
            return result;
    LABEL_122:
        value_2 = 736;
        value_3 = 456;
        value_4 = 30856327;
        value_7 = 40705048;
    }
LABEL_151:
    kernel_access_data_3687440 = kernel_data_base + value_8;
    kernel_process_list_address = kernel_data_base + value_7;
    kernel_access_data_3687468 = kernel_data_base + value_6;
    kernel_root_vnode_address = kernel_data_base + value_5;
    kernel_access_data_3687490 = kernel_data_base + value_4;
    current_process_memory_map_offset = &process_memory_map_offset;
    process_memory_map_offset = value_3;
    kernel_page_map_address = value_2;
    kernel_access_data_3687488 = kernel_data_base + value_6 + 9;
    kernel_access_data_3687480 = kernel_data_base + value_6 + 36;
    kernel_access_data_3687478 = kernel_data_base + value_6 + 140;
    text_2 = 0;
    buffer_1[0] = 0;
    value_9 = 0;
    kernel_process = find_kernel_process(0, (int)&process_memory_map_offset, (int)&kernel_access_data_3687480);
    if (kernel_process) {
        current_process_memory_map_offset = buffer_1;
        if ((uint32)read_kernel_memory(kernel_process + 64, buffer_1, 8))
            value_9 = 0;
        else
            value_9 = buffer_1[0];
    }
    if (!value_9 || (current_process_memory_map_offset = &text_2, (uint32)read_kernel_memory(value_9 + 48, &text_2, 8)))
        value_11 = 0;
    else
        value_11 = text_2;
    kernel_access_data_3687470 = value_11;
    value_12 = 0;
    kernel_process_2 = find_kernel_process(0, (int)current_process_memory_map_offset, value_10);
    if (kernel_process_2) {
        if ((uint32)read_kernel_memory(kernel_process_2 + 512, buffer_1, 8) ||
            (uint32)read_kernel_memory(buffer_1[0] + kernel_page_map_address + 32LL, &text_2, 8) ||
            (uint32)read_kernel_memory(buffer_1[0] + kernel_page_map_address + 40LL, &text, 8)) {
            value_12 = 0;
        } else {
            value_12 = text_2 - text;
        }
    }
    result = 4294967218LL;
    kernel_direct_map_base = value_12;
    if (value_12) {
        compute_symbol_nid("__error", buffer_1);
        kernel_copy_function = resolve_nid_in_process(0xFFFFFFFFLL, 1, buffer_1);
        if (kernel_copy_function)
            return 0;
        symbol = resolve_symbol_by_name(0xFFFFFFFF, 0x2001u, "__error");
        result = 0xFFFFFFFFLL;
        kernel_copy_function = symbol;
        if (symbol)
            return 0;
    }
    return result;
}

// Reads known kernel pointers to check that a candidate data base address is right.
int64 verify_kernel_data_base(int64 arg_1, uint32 (*pointer_1)(int64, uint8 *, int64)) {
    int64 value_1, value_2, value_3, result, value_4, value_8, value_9, value_10, value_11, value_12, value_13;
    bool value_5, value_6, value_7;
    uint8 buffer_1[45];

    *(uint64 *)&buffer_1[1] = 0;
    if (pointer_1(arg_1 + 174895080, &buffer_1[1], 8))
        return 0;
    value_1 = *(uint64 *)&buffer_1[1];
    *(uint64 *)&buffer_1[1] = 0;
    if (pointer_1(arg_1 + 174895096, &buffer_1[1], 8))
        return 0;
    value_2 = *(uint64 *)&buffer_1[1];
    *(uint64 *)&buffer_1[1] = 0;
    if (pointer_1(arg_1 + 176027032, &buffer_1[1], 8))
        return 0;
    value_3 = *(uint64 *)&buffer_1[1];
    *(uint64 *)&buffer_1[1] = 0;
    if (pointer_1(arg_1 + 176027048, &buffer_1[1], 8))
        return 0;
    value_4 = *(uint64 *)&buffer_1[1];
    result = 2;
    if ((value_1 == (uint64)0x12C4030LL + arg_1) + (value_2 == (uint64)0x1B53790LL + arg_1) + (value_3 == arg_1 + 152063248) +
            (*(uint64 *)&buffer_1[1] == arg_1 + 152585472) !=
        4) {
        buffer_1[8] = 0;
        *(uint64 *)buffer_1 = value_1 == 0;
        value_5 = value_2 == 0;
        value_6 = value_3 == 0;
        value_7 = value_4 == 0;
        if (pointer_1(arg_1 + 174223032, &buffer_1[1], 8))
            return 0;
        value_8 = *(uint64 *)&buffer_1[1];
        *(uint64 *)&buffer_1[1] = 0;
        value_11 = value_8;
        if (pointer_1(arg_1 + 174223048, &buffer_1[1], 8))
            return 0;
        value_9 = *(uint64 *)&buffer_1[1];
        *(uint64 *)&buffer_1[1] = 0;
        value_12 = value_9;
        if (pointer_1(arg_1 + 175355528, &buffer_1[1], 8))
            return 0;
        value_10 = *(uint64 *)&buffer_1[1];
        *(uint64 *)&buffer_1[1] = 0;
        value_13 = value_10;
        if (pointer_1(arg_1 + 175355544, &buffer_1[1], 8))
            return 0;
        result = 3;
        if ((value_11 == (uint64)0x10A81B0LL + arg_1) + (value_12 == (uint64)0x1D4F850LL + arg_1) + (value_13 == arg_1 + 151450032) +
                (*(uint64 *)&buffer_1[1] == arg_1 + 151974064) !=
            4)
            return (uint32) - ((uint8) ~(value_5 | buffer_1[0] | (value_7 || value_6)) &
                               (value_11 != 0 && value_12 != 0 && value_13 != 0 && *(uint64 *)&buffer_1[1] != 0));
    }
    return result;
}

// Alternates two kernel offset search methods until one stops asking for a retry.
int64 find_kernel_offsets() {
    int value_1;
    int64 result;

    value_1 = 2;
    do {
        if (value_1 == 2)
            result = run_loader();
        else
            result = run_loader_78af0();
        value_1 = 5 - value_1;
    } while ((uint32)result == 64);
    return result;
}

// ============================================================================
//  Kernel Memory
// ============================================================================

// Copies user data into a kernel address through the corrupted socket and pipe pair.
int64 write_kernel_memory(int64 text, uint64 kernel_process, int64 arg_1) {
    int64 value_1, value_2, result, text_2, do_syscall_2;
    uint64 value_3;
    bool do_syscall_3;
    int128 wide_1;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1 != 0 && kernel_process != 0 && text != 0) {
        wide_1 = 0u;
        value_3 = HIGH16(kernel_write_primitive_address);
        if (!HIGH16(kernel_write_primitive_address))
            goto LABEL_3;
        text_2 = text;
        if (do_syscall(105, (uint32)kernel_rw_master_socket, 41, 46))
            return 0xFFFFFFFFLL;
        kernel_process = (uint32)kernel_rw_victim_socket;
        text = 105;
        do_syscall_2 = do_syscall(105, (uint32)kernel_rw_victim_socket, 41, 46);
        result = 0xFFFFFFFFLL;
        if (!do_syscall_2) {
            value_3 = 0x1000000000000LL;
            wide_1 = 0u;
            if ((uint64)(kernel_write_primitive_address + 12) < 0x1000000000000LL) {
            LABEL_3:
                if (kernel_copy_function)
                    *(uint32 *)((long (*)())kernel_copy_function)(text, kernel_process, arg_1, value_3, value_1, value_2, wide_1,
                                                                  *((uint64 *)&wide_1 + 1), 0) = 14;
                return 0xFFFFFFFFLL;
            }
            if (do_syscall(105, (uint32)kernel_rw_master_socket, 41, 46))
                return 0xFFFFFFFFLL;
            do_syscall_3 = do_syscall(105, (uint32)kernel_rw_victim_socket, 41, 46) == 0;
            result = 0xFFFFFFFFLL;
            if (do_syscall_3)
                return do_syscall(4, (uint32)kernel_rw_write_pipe, text_2, arg_1) >> 63;
        }
    } else {
        result = 0xFFFFFFFFLL;
        if (kernel_copy_function) {
            pointer_1 = (uint32 *)((int64 (*)(uint64, uint64, uint64, uint64))kernel_copy_function)(text, kernel_process, arg_1,
                                                                                                    kernel_copy_function);
            result = 0xFFFFFFFFLL;
            *pointer_1 = 22;
        }
    }
    return result;
}

// Copies data from a kernel address into a user buffer through the socket and pipe pair.
int64 read_kernel_memory(int64 kernel_process, int64 text, int64 arg_1) {
    int64 value_1, value_2, result, text_2, do_syscall_2;
    uint64 value_3;
    bool do_syscall_3;
    int128 wide_1;
    uint32 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1 != 0 && kernel_process != 0 && text != 0) {
        wide_1 = 0u;
        value_3 = HIGH16(kernel_write_primitive_address);
        if (!HIGH16(kernel_write_primitive_address))
            goto LABEL_3;
        text_2 = text;
        if (do_syscall(105, (uint32)kernel_rw_master_socket, 41, 46))
            return 0xFFFFFFFFLL;
        text = (uint32)kernel_rw_victim_socket;
        kernel_process = 105;
        do_syscall_2 = do_syscall(105, (uint32)kernel_rw_victim_socket, 41, 46);
        result = 0xFFFFFFFFLL;
        if (!do_syscall_2) {
            value_3 = 0x1000000000000LL;
            wide_1 = 0u;
            if ((uint64)(kernel_write_primitive_address + 12) < 0x1000000000000LL) {
            LABEL_3:
                if (kernel_copy_function)
                    *(uint32 *)((long (*)())kernel_copy_function)(kernel_process, text, arg_1, value_3, value_1, value_2, wide_1,
                                                                  *((uint64 *)&wide_1 + 1), 0) = 14;
                return 0xFFFFFFFFLL;
            }
            if (do_syscall(105, (uint32)kernel_rw_master_socket, 41, 46))
                return 0xFFFFFFFFLL;
            do_syscall_3 = do_syscall(105, (uint32)kernel_rw_victim_socket, 41, 46) == 0;
            result = 0xFFFFFFFFLL;
            if (do_syscall_3)
                return do_syscall(3, (uint32)kernel_rw_read_pipe, text_2, arg_1) >> 63;
        }
    } else {
        result = 0xFFFFFFFFLL;
        if (kernel_copy_function) {
            pointer_1 = (uint32 *)((int64 (*)(uint64, uint64, uint64, uint64))kernel_copy_function)(kernel_process, text, arg_1,
                                                                                                    kernel_copy_function);
            result = 0xFFFFFFFFLL;
            *pointer_1 = 22;
        }
    }
    return result;
}

// Probably: reads and returns one 8 byte pointer from a fixed kernel data address.
int64 read_kernel_root_vnode(void) {
    int64 text;

    text = 0;
    if ((uint32)read_kernel_memory(kernel_root_vnode_address, &text, 8))
        return 0;
    else
        return text;
}

// ============================================================================
//  Processes And Modules
// ============================================================================

// Walks the kernel process list for a pid and caches the process address.
int64 find_kernel_process(int do_syscall_2, int arg_1, int arg_2) {
    int64 value_1, value_2, i, value_4, value_6, text;
    int do_syscall_3, value_3, value_5, value_7;
    int64 buffer_1[6];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    do_syscall_3 = do_syscall_2;
    value_7 = 0;
    buffer_1[0] = 0;
    text = 0;
    if (do_syscall_2 <= 0)
        do_syscall_3 = do_syscall(20, *(int64 *)&arg_1, *(int64 *)&arg_2, value_1);
    for (i = 8; i != 1608; i += 16) {
        value_3 = *(uint32 *)((char *)&firmware_offset_table + i - 8);
        if (value_3 == do_syscall_3)
            return *(uint64 *)((char *)&firmware_offset_table + i);
    }
    if (value_3 == do_syscall_3)
        return value_2;
    if ((uint32)read_kernel_memory(kernel_process_list_address, buffer_1, 8))
        return 0;
    value_4 = buffer_1[0];
    if (buffer_1[0]) {
        value_2 = 0;
        while (!(uint32)read_kernel_memory(value_4 + 188, &value_7, 4)) {
            if (do_syscall_3 == value_7)
                goto LABEL_18;
            if ((uint32)read_kernel_memory(buffer_1[0], &text, 8))
                break;
            value_4 = text;
            buffer_1[0] = text;
            if (!text)
                goto LABEL_18;
        }
    } else {
    LABEL_18:
        value_2 = buffer_1[0];
        if (!buffer_1[0]) {
            if (kernel_copy_function)
                *(uint32 *)kernel_copy_function() = 3;
            return 0;
        }
        value_5 = 0;
        if (kernel_process_search_result < 99)
            value_5 = kernel_process_search_result + 1;
        kernel_process_search_result = value_5;
        value_6 = 16LL * value_5;
        *(uint32 *)((char *)&firmware_offset_table + value_6) = do_syscall_3;
        *(uint64 *)((char *)&firmware_offset_table + value_6 + 8) = value_2;
    }
    return value_2;
}

// Finds a loaded module of a process by handle and copies its kernel record. Careful: this C does not know where
// the original gets rax from; the ELF uses the exact code.
int64 find_dynlib_by_handle(int64 do_syscall_2, int arg_1, int64 text) {
    int64 kernel_process;
    uint32 value_1;
    int64 buffer_1[6];

    kernel_process = find_kernel_process(do_syscall_2, arg_1, text);
    value_1 = -1;
    if (kernel_process && (int)read_kernel_memory(kernel_process + 1000, buffer_1, 8) >= 0) {
        while ((int)read_kernel_memory(buffer_1[0], buffer_1, 8) >= 0) {
            if (!buffer_1[0]) {
                if (kernel_copy_function)
                    *(uint32 *)kernel_copy_function() = 22;
                return value_1;
            }
            if ((int)read_kernel_memory(buffer_1[0] + 40, text + 40, 8) < 0)
                return value_1;
            if (AT(uint64, text, 40) == arg_1)
                return (uint32)((int)read_kernel_memory(buffer_1[0], text, 384) >> 31);
        }
    }
    return value_1;
}

// Searches a process module list for a path ending with a name and returns its handle.
int64 find_dynlib_handle_by_name(int do_syscall_2, uint8 *text, uint32 *pointer_1) {
    int64 kernel_process, value_2, value_5, text_3;
    uint32 value_1;
    bool value_3;
    uint64 value_4;
    int value_6;
    uint8 *pointer_2;
    uint8 *text_2;
    uint8 buffer_1[1032];
    uint32 *pointer_3;
    int64 buffer_2[6];

    kernel_process = find_kernel_process(do_syscall_2, (int)text, (int)pointer_1);
    value_1 = -1;
    if (kernel_process) {
        if ((int)read_kernel_memory(kernel_process + 1000, buffer_2, 8) >= 0) {
            value_2 = 0;
            do
                value_3 = text[value_2++] == 0;
            while (!value_3);
            if ((int)read_kernel_memory(buffer_2[0], buffer_2, 8) >= 0) {
                pointer_3 = pointer_1;
                while (buffer_2[0]) {
                    if ((int)read_kernel_memory(buffer_2[0] + 8, &text_3, 8) < 0 || (int)read_kernel_memory(text_3, buffer_1, 1024) < 0 ||
                        (int)read_kernel_memory(buffer_2[0] + 40, &value_6, 8) < 0) {
                        return value_1;
                    }
                    value_4 = -1;
                    pointer_2 = &buffer_1[-value_2];
                    do {
                        ++pointer_2;
                        value_3 = buffer_1[++value_4] == 0;
                    } while (!value_3);
                    if (value_4 > value_2 - 1 && *(pointer_2 - 1) == 47) {
                        if (value_2 == 1) {
                        LABEL_21:
                            *pointer_3 = value_6;
                            return 0;
                        }
                        value_5 = 2 - value_2;
                        text_2 = text;
                        while (*pointer_2 == *text_2) {
                            if (*pointer_2) {
                                ++text_2;
                                ++pointer_2;
                                value_3 = value_5++ == 0;
                                if (!value_3)
                                    continue;
                            }
                            goto LABEL_21;
                        }
                    }
                    if ((int)read_kernel_memory(buffer_2[0], buffer_2, 8) < 0)
                        return value_1;
                }
                if (kernel_copy_function)
                    *(uint32 *)kernel_copy_function() = 22;
            }
        }
    }
    return value_1;
}

// Returns one field of the module record found for a process and handle.
int64 get_module_base_address(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint8 buffer_1[48];

    if ((uint32)find_dynlib_by_handle(arg_1, arg_2, buffer_1))
        return 0;
    else
        return value_1;
}

// Copies a module's symbol and string tables out of the kernel and looks up a NID.
int64 resolve_nid_in_process(int64 arg_1, int64 arg_2, int64 text) {
    int64 text_2, do_syscall_2, do_syscall_3, value_1;
    int64 value_2; // rcx OVERLAPPED
    uint8 buffer_1[48];
    int64 kernel_process;
    uint8 buffer_2[40];
    int64 kernel_process_2;
    int64 value_3;
    int64 kernel_process_3;
    int64 value_4;

    if (!(uint32)find_dynlib_by_handle(arg_1, arg_2, buffer_1) && (int)read_kernel_memory(kernel_process, buffer_2, 288) >= 0) {
        text_2 = value_3 + value_4;
        do_syscall_2 = do_syscall(477, 0, value_3 + value_4, 3);
        if (do_syscall_2 != -1) {
            do_syscall_3 = do_syscall_2;
            value_1 = value_3;
            if ((int)read_kernel_memory(kernel_process_2, do_syscall_2, value_3) >= 0 &&
                (int)read_kernel_memory(kernel_process_3, value_1 + do_syscall_3, value_4) >= 0)
                *(uint128 *)(&value_2 - 1) = (uint64)value_3;
            do_syscall(73, do_syscall_3, text_2, value_2);
        }
    }
    return 0;
}

// ============================================================================
//  Process Rights
// ============================================================================

// Reads the authority id from a process's credential structure.
int64 get_process_authid(int64 do_syscall_2) {
    int value_1, value_2;
    int64 kernel_process, text, text_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text_2 = 0;
    text = 0;
    kernel_process = find_kernel_process(do_syscall_2, value_2, value_1);
    if (!kernel_process || (uint32)read_kernel_memory(kernel_process + 64, &text, 8) || !text ||
        (uint32)read_kernel_memory(text + 88, &text_2, 8)) {
        return 0;
    } else {
        return text_2;
    }
}

// Writes the authority id into a process's credential structure.
int64 set_process_authid(int64 do_syscall_2, int64 text, int64 arg_1) {
    int64 kernel_process, text_2, text_3;

    text_2 = text;
    text_3 = 0;
    kernel_process = find_kernel_process(do_syscall_2, text, arg_1);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 64, &text_3, 8) && text_3)
        return (uint32) - ((uint32)write_kernel_memory(&text_2, text_3 + 88, 8) != 0);
    else
        return 0xFFFFFFFFLL;
}

// Reads the 16 capability bytes from a process's credential structure.
int64 get_process_capabilities(int64 do_syscall_2, int64 text, int64 arg_1) {
    int64 kernel_process, text_2;

    text_2 = 0;
    kernel_process = find_kernel_process(do_syscall_2, text, arg_1);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 64, &text_2, 8) && text_2)
        return (uint32) - ((uint32)read_kernel_memory(text_2 + 96, text, 16) != 0);
    else
        return 0xFFFFFFFFLL;
}

// Writes the 16 capability bytes into a process's credential structure.
int64 set_process_capabilities(int64 do_syscall_2, int64 text, int64 arg_1) {
    int64 kernel_process, text_2;

    text_2 = 0;
    kernel_process = find_kernel_process(do_syscall_2, text, arg_1);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 64, &text_2, 8) && text_2)
        return (uint32) - ((uint32)write_kernel_memory(text, text_2 + 96, 16) != 0);
    else
        return 0xFFFFFFFFLL;
}

// Reads 32 bytes of attributes from a process's credential structure.
int64 get_process_attributes(int64 do_syscall_2, int64 text, int64 arg_1) {
    int64 kernel_process, text_2;

    text_2 = 0;
    kernel_process = find_kernel_process(do_syscall_2, text, arg_1);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 64, &text_2, 8) && text_2)
        return (uint32) - ((uint32)read_kernel_memory(text_2 + 128, text, 32) != 0);
    else
        return 0xFFFFFFFFLL;
}

// Writes 32 bytes of attributes into a process's credential structure.
int64 set_process_attributes(int64 do_syscall_2, int64 text, int64 arg_1) {
    int64 kernel_process, text_2;

    text_2 = 0;
    kernel_process = find_kernel_process(do_syscall_2, text, arg_1);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 64, &text_2, 8) && text_2)
        return (uint32) - ((uint32)write_kernel_memory(text, text_2 + 128, 32) != 0);
    else
        return 0xFFFFFFFFLL;
}

// Probably: reads a pointer at offset 16 below the structure at process offset 72.
int64 get_process_ucred_field(int64 do_syscall_2) {
    int value_1, value_2;
    int64 kernel_process, text, text_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    text_2 = 0;
    text = 0;
    kernel_process = find_kernel_process(do_syscall_2, value_2, value_1);
    if (!kernel_process || (uint32)read_kernel_memory(kernel_process + 72, &text, 8) || !text ||
        (uint32)read_kernel_memory(text + 16, &text_2, 8)) {
        return 0;
    } else {
        return text_2;
    }
}

// Raises own credentials, makes a ptrace call, then restores them.
int64 run_ptrace_as_debugger(uint32 arg_1, int64 text, int arg_2, int arg_3) {
    int64 value_1, process_authid, value_3, value_4, do_syscall_3, value_5, value_6, value_7, current_process_authid, value_9;
    uint32 do_syscall_2, value_2, do_syscall_4;
    int value_8;
    uint8 buffer_1[16];
    uint64 buffer_2[2];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    value_4 = 0;
    value_7 = 0;
    do_syscall_2 = do_syscall(20, text, *(int64 *)&arg_2, *(int64 *)&arg_3);
    buffer_2[0] = 1;
    buffer_2[1] = arg_1;
    if (*(int *)text < 0)
        *(uint32 *)text = do_syscall_2;
    value_2 = -1;
    if (!(uint32)get_process_capabilities(do_syscall_2, buffer_1, value_1)) {
        process_authid = get_process_authid(do_syscall_2);
        if (process_authid) {
            current_process_authid = process_authid;
            if (!(uint32)set_process_authid(do_syscall_2, 0x4800000000000006LL, value_3) &&
                !(uint32)set_process_capabilities(do_syscall_2, &kernel_access_data_aba180, value_4)) {
                while (1) {
                    value_8 = 0;
                    value_9 = 0;
                    do_syscall_3 = do_syscall(573, buffer_2, text, &value_8);
                    if (do_syscall_3 == -1)
                        break;
                    value_6 = value_9;
                    AT(uint64, text, 8) += value_9;
                    AT(uint64, text, 16) += value_6;
                    value_5 = AT(uint64, text, 24);
                    AT(uint64, text, 24) = value_5 - value_6;
                    if (!value_8 || !value_6 || value_5 == value_6)
                        goto LABEL_14;
                }
                LOW32(do_syscall_3) = -1;
            LABEL_14:
                do_syscall_4 = do_syscall_3;
                if (!(uint32)set_process_authid(do_syscall_2, current_process_authid, value_5))
                    return (uint32)set_process_capabilities(do_syscall_2, buffer_1, value_7) != 0 ? -1 : do_syscall_4;
            }
        }
    }
    return value_2;
}

// Grants the own process full capabilities and attributes and clears two kernel fields.
int64 raise_own_privileges() {
    int64 text, value_1, text_2, value_2, value_3, value_4, value_5, result, text_3, set_process_attributes_2, kernel_process, text_4;
    uint32 do_syscall_2;
    int do_syscall_3, value_6;
    bool write_kernel_memory_2;
    char value_7;
    uint64 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    text = 0;
    value_1 = 0;
    text_2 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    text_3 = 0;
    value_6 = 0;
    do_syscall_2 = do_syscall(20, text_2, text, value_1);
    if ((uint32)get_process_capabilities(do_syscall_2, &text_4, value_2))
        return 0xFFFFFFFFLL;
    if ((uint32)get_process_attributes(do_syscall_2, buffer_1, value_3))
        return 0xFFFFFFFFLL;
    BYTE5(text_4) = 28;
    HIGH8(text_4) = 64;
    value_7 |= 0x40u;
    BYTE3(buffer_1[0]) |= 0x80u;
    if ((uint32)set_process_capabilities(do_syscall_2, &text_4, value_4))
        return 0xFFFFFFFFLL;
    set_process_attributes_2 = (uint32)set_process_attributes(do_syscall_2, buffer_1, value_5);
    result = 0xFFFFFFFFLL;
    if (!(uint32)set_process_attributes_2) {
        do_syscall_3 = do_syscall(20, buffer_1, text_3, set_process_attributes_2);
        kernel_process = find_kernel_process(do_syscall_3, (int)buffer_1, value_6);
        result = 0xFFFFFFFFLL;
        if (kernel_process) {
            if ((int)read_kernel_memory(kernel_process + 1000, buffer_1, 8) < 0)
                return 0xFFFFFFFFLL;
            text_4 = 0;
            write_kernel_memory_2 = (int)write_kernel_memory(&text_4, buffer_1[0] + 240LL, 8) < 0;
            result = 0xFFFFFFFFLL;
            if (!write_kernel_memory_2) {
                text_4 = -1;
                return (uint32)((int)write_kernel_memory(&text_4, buffer_1[0] + 248LL, 8) >> 31);
            }
        }
    }
    return result;
}

// ============================================================================
//  Memory Protection
// ============================================================================

// Searches a process's virtual memory tree for the entry that holds an address.
int64 find_vm_map_entry(int64 do_syscall_2, uint64 arg_1, int64 arg_2) {
    int64 kernel_process, result, value_1, kernel_process_2, text;
    uint64 value_2, value_3;
    uint64 buffer_1[5];

    kernel_process = find_kernel_process(do_syscall_2, arg_1, arg_2);
    if (kernel_process && !(uint32)read_kernel_memory(kernel_process + 512, &text, 8) &&
        !(uint32)read_kernel_memory(text + process_memory_map_offset, buffer_1, 8)) {
        value_1 = buffer_1[0];
        if (buffer_1[0]) {
            while (!(uint32)read_kernel_memory(value_1 + 32, &value_2, 8) && !(uint32)read_kernel_memory(buffer_1[0] + 40LL, &value_3, 8)) {
                if (arg_1 >= value_2) {
                    result = buffer_1[0];
                    if (arg_1 < value_3)
                        return result;
                    kernel_process_2 = buffer_1[0] + 24LL;
                } else {
                    kernel_process_2 = buffer_1[0] + 16LL;
                }
                if ((uint32)read_kernel_memory(kernel_process_2, buffer_1, 8))
                    break;
                value_1 = buffer_1[0];
                if (!buffer_1[0])
                    goto LABEL_15;
            }
        } else {
        LABEL_15:
            if (kernel_copy_function)
                *(uint32 *)kernel_copy_function() = 14;
        }
    }
    return 0;
}

// Changes the protection byte of every memory map entry in an address range.
int64 set_vm_protection(int64 arg_1, uint64 arg_2, int64 arg_3, int arg_4) {
    uint64 value_1, value_4;
    char value_2;
    uint32 value_3;
    int64 vm_map_entry;
    uint8 buffer_1[41];

    buffer_1[0] = arg_4;
    if (arg_4 < 0) {
        value_3 = -1;
        if (kernel_copy_function)
            *(uint32 *)((long (*)())kernel_copy_function)(arg_1, arg_2, arg_3) = 22;
    } else {
        vm_map_entry = find_vm_map_entry(arg_1, arg_2, arg_3);
        if (vm_map_entry) {
            value_1 = arg_2 + arg_3;
            value_2 = 1;
            value_3 = 0;
            while (vm_map_entry) {
                if ((uint32)read_kernel_memory(vm_map_entry + 32, &value_4, 8))
                    return (uint32)-1;
                if (value_4 >= value_1 || !((value_4 >= arg_2) | value_2 & 1))
                    break;
                if (!(uint32)write_kernel_memory(buffer_1, vm_map_entry + 100, 1)) {
                    value_2 = 0;
                    if (!(uint32)read_kernel_memory(vm_map_entry + 8, &vm_map_entry, 8))
                        continue;
                }
                return (uint32)-1;
            }
        } else {
            return (uint32)-1;
        }
    }
    return value_3;
}

// Thunk that changes the protection of a process memory range.
int64 protect_memory_range(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return set_vm_protection(arg_1, arg_2, arg_3, arg_4);
}

// ============================================================================
//  Other Process Memory
// ============================================================================

// Performs a debugger memory read request (operation 18) on a process.
int64 copy_into_own_process(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    uint32 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = 0;
    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    return run_ptrace_as_debugger(0x12u, buffer_1, arg_3, arg_4);
}

// Performs a debugger memory write request (operation 19) on a process.
int64 copy_into_target_process(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    uint32 buffer_1[2];

    buffer_1[0] = arg_1;
    buffer_1[1] = 0;
    value_1 = arg_3;
    value_2 = arg_2;
    value_3 = arg_4;
    return run_ptrace_as_debugger(0x13u, buffer_1, arg_3, arg_4);
}

// Walks the page tables of a process to get a physical address and the remaining size.
int64 translate_virtual_address(int do_syscall_2, uint64 arg_1, int64 *pointer_1, uint64 *pointer_2) {
    uint32 value_1;
    int64 kernel_process, value_2, text, text_2, text_3;
    uint64 i;
    int64 value_3;
    uint64 buffer_1[6];

    value_1 = -1;
    if (kernel_page_map_address) {
        kernel_process = find_kernel_process(do_syscall_2, arg_1, (int)pointer_1);
        if (kernel_process) {
            if (!(uint32)read_kernel_memory(kernel_access_data_aba058 + kernel_process, &text_2, 8) &&
                !(uint32)read_kernel_memory(text_2 + kernel_page_map_address + 32, &text, 8) &&
                !(uint32)read_kernel_memory(text_2 + kernel_page_map_address + 40, &text_3, 8)) {
                buffer_1[0] = text_3;
                for (i = 48; i > 0x14; i -= 9LL) {
                    buffer_1[0] &= 0xFFFFFFFFFF000uLL;
                    if ((uint32)read_kernel_memory(text + ((8 * (uint16)(arg_1 >> ((uint8)i - 9))) & 0xFF8 | buffer_1[0]) - text_3,
                                                   buffer_1, 8) ||
                        (buffer_1[0] & 1) == 0) {
                        break;
                    }
                    if (i == 21 || (buffer_1[0] & 0x80) != 0) {
                        LOW8(i) = i - 9;
                        value_2 = (0xFFFFFFFFFF000LL - (1LL << i) + 4096) & buffer_1[0];
                        value_3 = _bzhi_u64(arg_1, i);
                        *pointer_1 = value_2 | value_3;
                        *pointer_2 = (value_2 | _bzhi_u64(-1, i)) - (value_2 | value_3) + 1;
                        return 0;
                    }
                }
            }
        }
    }
    return value_1;
}

// Writes into another process through the direct map, page by page.
int64 write_process_memory_direct(uint32 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    uint32 value_1;
    uint64 value_2;
    int64 value_3, value_4, value_5, value_6;
    uint64 buffer_1[6];

    value_6 = arg_2;
    value_5 = arg_3;
    value_1 = 0;
    if ((uint32)copy_into_target_process(arg_1, arg_2, arg_3, arg_4) && arg_4) {
        value_2 = 0;
        value_1 = -1;
        while (!(uint32)translate_virtual_address(arg_1, value_2 + value_5, &value_4, buffer_1)) {
            value_3 = arg_4 - value_2;
            if (buffer_1[0] < arg_4 - value_2)
                value_3 = buffer_1[0];
            buffer_1[0] = value_3;
            if ((uint32)write_kernel_memory(value_6 + value_2, kernel_direct_map_base + value_4, value_3))
                break;
            value_2 += value_3;
            if (value_2 >= arg_4)
                return 0;
        }
    }
    return value_1;
}

// Reads from another process through the direct map, page by page.
int64 read_process_memory_direct(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    uint32 value_1;
    uint64 value_2;
    int64 value_3, value_4, value_5, value_6;
    uint64 buffer_1[6];

    value_5 = arg_2;
    value_6 = arg_3;
    value_1 = 0;
    if ((uint32)copy_into_own_process(arg_1, arg_2, arg_3, arg_4) && arg_4) {
        value_2 = 0;
        value_1 = -1;
        while (!(uint32)translate_virtual_address((uint32)arg_1, value_2 + value_5, &value_4, buffer_1)) {
            value_3 = arg_4 - value_2;
            if (buffer_1[0] < arg_4 - value_2)
                value_3 = buffer_1[0];
            buffer_1[0] = value_3;
            if ((uint32)read_kernel_memory(kernel_direct_map_base + value_4, value_6 + value_2, value_3))
                break;
            value_2 += value_3;
            if (value_2 >= arg_4)
                return 0;
        }
    }
    return value_1;
}

// ============================================================================
//  Writing The Game
// ============================================================================

// Writes into the game through kernel memory after checking the process is safe.
int64 write_game_memory_direct(void *pointer_1, int arg_1, int arg_2, int64 arg_3) {
    int64 value_1, result, value_5, value_6, value_7, value_8, value_10, kernel_process, value_11;
    uint64 value_2, kernel_process_2;
    uint32 value_3, value_4, value_9;
    int write_kernel_memory_2, map_game_write_range_2, value_12, value_13, value_14;
    uint8 *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 *pointer_3;

    pointer_3 = pointer_1;
    if ((uint64)pointer_1 < AT(uint64, arg_3, 8) || (pointer_2 = *(uint8 **)(arg_3 + 16), pointer_1 >= pointer_2)) {
        kernel_process = find_kernel_process(pid, arg_1, arg_2);
        value_1 = data_aba050;
        if ((uint32)read_kernel_memory(kernel_process + data_aba050 - 12, &value_12, 16) || value_14 != pid)
            return 4294967294LL;
        value_11 = *(uint64 *)&arg_1;
        if (!is_direct_write_usable) {
            result = 4294967294LL;
            if (value_13 != 1 || (value_12 & 0x2000) != 0)
                return result;
        }
        map_game_write_range_2 = map_game_write_range(pointer_3, (uint32)arg_2, arg_3);
        result = 0xFFFFFFFFLL;
        if (map_game_write_range_2)
            return result;
        pointer_2 = *(uint8 **)(arg_3 + 16);
        pointer_1 = pointer_3;
    } else {
        value_11 = *(uint64 *)&arg_1;
        value_1 = data_aba050;
    }
    value_2 = 0x8000;
    if ((uint32)arg_2 < 0x8000)
        value_2 = (uint32)arg_2;
    value_3 = (uint32)pointer_2 - (uint32)pointer_1;
    if (pointer_2 - (uint8 *)pointer_1 >= value_2)
        value_3 = value_2;
    if ((uint32)read_kernel_memory(*(uint64 *)arg_3 + value_1 - 12, &value_12, 16) || value_14 != pid)
        return 4294967294LL;
    if (is_direct_write_usable || (result = 4294967294LL, value_13 == 1) && (value_12 & 0x2000) == 0) {
        text_1 = pointer_3;
        if (pointer_2 == pointer_3) {
            return value_3;
        } else {
            value_4 = 0;
            while (1) {
                value_5 = value_4;
                value_6 = AT(uint64, arg_3, 24);
                text_2 = &text_1[value_4];
                value_7 = AT(uint64, arg_3, 8);
                if (value_6) {
                    kernel_process_2 = (uint64)&text_2[value_6 - value_7];
                } else {
                    text_3 = &text_2[-value_7];
                    result = 0xFFFFFFFFLL;
                    value_8 = *(uint64 *)(arg_3 + 8 * ((uint64)text_3 >> 12) + 40);
                    if ((value_8 & 1) == 0 || (value_8 & 0x400000000000000LL) != 0 && (is_game_code_locked & 1) != 0)
                        return result;
                    kernel_process_2 = AT(uint64, arg_3, 32) + (value_8 & 0xFFFFFFFFFF000LL | (uint16)text_2 & 0xFFF);
                }
                result = 0xFFFFFFFFLL;
                if (!kernel_process_2)
                    break;
                value_9 = 4096 - ((uint16)text_2 & 0xFFF);
                value_10 = value_3 - value_4;
                if (value_9 < (uint32)value_10)
                    value_10 = value_9;
                write_kernel_memory_2 = write_kernel_memory(value_11 + value_5, kernel_process_2, value_10);
                result = 0xFFFFFFFFLL;
                if (write_kernel_memory_2)
                    break;
                text_1 = pointer_3;
                value_4 = value_5 + value_10;
                if (value_4 >= value_3)
                    return value_3;
            }
        }
    }
    return result;
}

// Checks a write target and finds its physical pages for a direct write.
int64 map_game_write_range(void *pointer_1, int64 text, int arg_1) {
    int value_1, value_3, value_14, value_16, value_19;
    int64 current_memory_access_log_index, value_4, value_5, value_6, value_7, value_8, value_9, kernel_process,
        current_kernel_page_map_address, result, value_10, value_13, value_15, value_17;
    int64 value_21, text_2, value_23, text_3;
    uint32 value_2, value_12, value_18;
    uint64 value_11, value_20;
    Vec256 vector_1;
    bool kernel_memory;
    int64 value_22;
    int64 *current_kernel_process;
    char *text_1;
    char buffer_1[40];

    current_kernel_process = *(int64 **)&arg_1;
    value_1 = text;
    *(uint64 *)(*(uint64 *)&arg_1 + 16LL) = 0;
    text_1 = (char *)pointer_1 + (uint32)text;
    if (((uint64)pointer_1 >= 0x800004000LL || (uint64)text_1 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
        (is_game_image_low || (uint64)pointer_1 >= game_image_base + 154583040 || (uint64)text_1 <= game_image_base + 0x400000)) {
        kernel_process = find_kernel_process(pid, text, arg_1);
        *current_kernel_process = kernel_process;
        current_kernel_page_map_address = kernel_page_map_address;
        result = 0xFFFFFFFFLL;
        if (kernel_process == 0 || kernel_page_map_address == 0)
            return result;
        if ((uint32)read_kernel_memory(kernel_access_data_aba058 + kernel_process, &text_3, 8))
            return 0xFFFFFFFFLL;
        if ((uint32)read_kernel_memory(current_kernel_page_map_address + text_3 + 32, &text_2, 16))
            return 0xFFFFFFFFLL;
        *(uint64 *)buffer_1 = value_23;
        value_10 = value_23 & 0xFFFFFFFFFF000LL;
        value_11 = text_2 - value_23 + 8 * (((uint64)pointer_1 >> 39) & 0x1FF);
        current_kernel_process[4] = text_2 - value_23;
        if ((uint32)read_kernel_memory(value_10 + value_11, buffer_1, 8))
            return 0xFFFFFFFFLL;
        value_15 = *(uint64 *)buffer_1;
        result = 0xFFFFFFFFLL;
        if ((buffer_1[0] & 1) == 0)
            return result;
        value_16 = 39;
        if (buffer_1[0] >= 0) {
            if ((uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] +
                                               8 * (((uint64)pointer_1 >> 30) & 0x1FF),
                                           buffer_1, 8))
                return 0xFFFFFFFFLL;
            value_15 = *(uint64 *)buffer_1;
            result = 0xFFFFFFFFLL;
            if ((buffer_1[0] & 1) == 0)
                return result;
            value_16 = 30;
            if (buffer_1[0] >= 0) {
                if ((uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] +
                                                   8LL * (((uint32)pointer_1 >> 21) & 0x1FF),
                                               buffer_1, 8))
                    return 0xFFFFFFFFLL;
                value_15 = *(uint64 *)buffer_1;
                if ((buffer_1[0] & 1) == 0)
                    return 0xFFFFFFFFLL;
                value_16 = 21;
                if (buffer_1[0] >= 0) {
                    value_17 = ((uint32)pointer_1 >> 12) & 0x1FF;
                    value_18 = 512 - value_17;
                    value_19 = 128;
                    if (((uint32)text + ((uint16)pointer_1 & 0xFFF) + 4095) >> 12 < 512 - (int)value_17)
                        value_18 = ((uint32)text + ((uint16)pointer_1 & 0xFFF) + 4095) >> 12;
                    if (value_18 < 0x80)
                        value_19 = value_18;
                    kernel_memory =
                        (uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] + 8 * value_17,
                                                   (int64)(current_kernel_process + 5), (uint32)(8 * value_19)) == 0;
                    result = 0xFFFFFFFFLL;
                    if (!kernel_memory)
                        return result;
                    value_20 = (uint64)pointer_1 & 0xFFFFFFFFFFFFF000LL;
                    current_kernel_process[3] = 0;
                    current_kernel_process[1] = value_20;
                    current_kernel_process[2] = value_20 + (uint32)(value_19 << 12);
                    return 0;
                }
                result = 0xFFFFFFFFLL;
            }
        }
        if ((value_15 & 0x400000000000000LL) != 0 && (is_game_code_locked & 1) != 0)
            return result;
        value_21 = 1LL << value_16;
        value_22 = _bzhi_u64(pointer_1, value_16);
        current_kernel_process[3] = current_kernel_process[4] + value_22 + ((0xFFFFFFFFFF000LL - value_21 + 4096) & value_15);
        current_kernel_process[1] = (int64)pointer_1;
        current_kernel_process[2] = (int64)pointer_1 + value_21 - value_22;
        return 0;
    }
    current_memory_access_log_index = (uint32)memory_access_log_index;
    if (!memory_access_log_index)
        goto LABEL_27;
    value_2 = memory_access_log_index - 1;
    value_3 = 63;
    if ((uint32)(memory_access_log_index - 1) < 0x3F)
        value_3 = memory_access_log_index - 1;
    if ((uint32)memory_access_log_index < 4) {
        value_4 = 0;
        goto LABEL_10;
    }
    value_12 = value_3 + 1;
    value_13 = 0;
    value_4 = value_12 & 0x7C;
    vector_1.m256i_i64[0] = (int64)pointer_1;
    vector_1.m256i_i64[1] = (int64)pointer_1;
    vector_1.m256i_i64[2] = (int64)pointer_1;
    vector_1.m256i_i64[3] = (int64)pointer_1;
    do {
        value_14 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)((char *)&memory_access_address_log + value_13)));
        if (value_14)
            break;
        kernel_memory = 32LL * (value_12 >> 2) - 32 == value_13;
        value_13 += 32;
    } while (!kernel_memory);
    result = 0xFFFFFFFFLL;
    if (!(uint8)value_14) {
        if ((uint32)value_4 != value_12) {
        LABEL_10:
            value_5 = 63;
            if (value_2 < 0x3FuLL)
                value_5 = value_2;
            value_6 = 0;
            value_7 = value_5 - value_4;
            value_8 = (uint32)(8 * value_4);
            value_9 = value_7 + 1;
            while (*(void **)((char *)&memory_access_address_log + 8 * value_6 + value_8) != pointer_1) {
                if (value_9 == ++value_6)
                    goto LABEL_26;
            }
            return 0xFFFFFFFFLL;
        }
    LABEL_26:
        result = 0xFFFFFFFFLL;
        if ((uint32)memory_access_log_index <= 0x3F) {
        LABEL_27:
            ++memory_access_log_index;
            *((uint64 *)&memory_access_address_log + current_memory_access_log_index) = pointer_1;
            log_printf("guard: %s 0x%lx (%u bytes) refused, that code can only be run", "write to", pointer_1, value_1);
            return 0xFFFFFFFFLL;
        }
    }
    return result;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Writes into the game through kernel memory after checking the process is safe.
int64 write_game_memory_direct_93ce0(void *pointer_1, int64 text, int64 arg_1, int64 arg_2) {
    uint32 value_1, value_4, value_5, value_10;
    int64 value_2, result, value_6, value_7, value_8, value_9, value_11, kernel_process, value_12;
    uint64 value_3, kernel_process_2;
    int write_kernel_memory_2, map_game_write_range_2, value_13, value_14, value_15;
    uint8 *pointer_2;
    char *text_1;
    char *text_2;
    char *text_3;
    uint8 *pointer_3;

    value_1 = arg_1;
    pointer_3 = pointer_1;
    if ((uint64)pointer_1 < AT(uint64, arg_2, 8) || (pointer_2 = *(uint8 **)(arg_2 + 16), pointer_1 >= pointer_2)) {
        kernel_process = find_kernel_process(game_process_pid_v1003, text, arg_1);
        value_2 = data_aba050;
        if ((uint32)read_kernel_memory(kernel_process + data_aba050 - 12, &value_13, 16) || value_15 != game_process_pid_v1003)
            return 4294967294LL;
        value_12 = text;
        if (!is_direct_write_usable_v1003) {
            result = 4294967294LL;
            if (value_14 != 1 || (value_13 & 0x2000) != 0)
                return result;
        }
        map_game_write_range_2 = map_game_write_range_93f10(pointer_3, value_1, arg_2);
        result = 0xFFFFFFFFLL;
        if (map_game_write_range_2)
            return result;
        pointer_2 = *(uint8 **)(arg_2 + 16);
        pointer_1 = pointer_3;
    } else {
        value_12 = text;
        value_2 = data_aba050;
    }
    value_3 = 0x8000;
    if (value_1 < 0x8000)
        value_3 = value_1;
    value_4 = (uint32)pointer_2 - (uint32)pointer_1;
    if (pointer_2 - (uint8 *)pointer_1 >= value_3)
        value_4 = value_3;
    if ((uint32)read_kernel_memory(*(uint64 *)arg_2 + value_2 - 12, &value_13, 16) || value_15 != game_process_pid_v1003)
        return 4294967294LL;
    if (is_direct_write_usable_v1003 || (result = 4294967294LL, value_14 == 1) && (value_13 & 0x2000) == 0) {
        text_1 = pointer_3;
        if (pointer_2 == pointer_3) {
            return value_4;
        } else {
            value_5 = 0;
            while (1) {
                value_6 = value_5;
                value_7 = AT(uint64, arg_2, 24);
                text_2 = &text_1[value_5];
                value_8 = AT(uint64, arg_2, 8);
                if (value_7) {
                    kernel_process_2 = (uint64)&text_2[value_7 - value_8];
                } else {
                    text_3 = &text_2[-value_8];
                    result = 0xFFFFFFFFLL;
                    value_9 = *(uint64 *)(arg_2 + 8 * ((uint64)text_3 >> 12) + 40);
                    if ((value_9 & 1) == 0 || (value_9 & 0x400000000000000LL) != 0 && (is_game_code_locked_v1003 & 1) != 0)
                        return result;
                    kernel_process_2 = AT(uint64, arg_2, 32) + (value_9 & 0xFFFFFFFFFF000LL | (uint16)text_2 & 0xFFF);
                }
                result = 0xFFFFFFFFLL;
                if (!kernel_process_2)
                    break;
                value_10 = 4096 - ((uint16)text_2 & 0xFFF);
                value_11 = value_4 - value_5;
                if (value_10 < (uint32)value_11)
                    value_11 = value_10;
                write_kernel_memory_2 = write_kernel_memory(value_12 + value_6, kernel_process_2, value_11);
                result = 0xFFFFFFFFLL;
                if (write_kernel_memory_2)
                    break;
                text_1 = pointer_3;
                value_5 = value_6 + value_11;
                if (value_5 >= value_4)
                    return value_4;
            }
        }
    }
    return result;
}

// Checks a write target and finds its physical pages for a direct write.
int64 map_game_write_range_93f10(void *pointer_1, int64 text, int arg_1) {
    int value_1, value_3, value_14, value_16, value_19;
    int64 current_memory_access_log_index_v1003, value_4, value_5, value_6, value_7, value_8, value_9, kernel_process,
        current_kernel_page_map_address, result, value_10, value_13, value_15, value_17;
    int64 value_21, text_2, value_23, text_3;
    uint32 value_2, value_12, value_18;
    uint64 value_11, value_20;
    Vec256 vector_1;
    bool kernel_memory;
    int64 value_22;
    int64 *current_kernel_process;
    char *text_1;
    char buffer_1[40];

    current_kernel_process = *(int64 **)&arg_1;
    value_1 = text;
    *(uint64 *)(*(uint64 *)&arg_1 + 16LL) = 0;
    text_1 = (char *)pointer_1 + (uint32)text;
    if (((uint64)pointer_1 >= 0x800004000LL || (uint64)text_1 <= 0x800000000LL || (uint32)get_firmware_version() <= 0x13FFFFFF) &&
        (is_game_image_low_v1003 || (uint64)pointer_1 >= game_image_base_v1003 + 153927680 ||
         (uint64)text_1 <= game_image_base_v1003 + 0x400000)) {
        kernel_process = find_kernel_process(game_process_pid_v1003, text, arg_1);
        *current_kernel_process = kernel_process;
        current_kernel_page_map_address = kernel_page_map_address;
        result = 0xFFFFFFFFLL;
        if (kernel_process == 0 || kernel_page_map_address == 0)
            return result;
        if ((uint32)read_kernel_memory(kernel_access_data_aba058 + kernel_process, &text_3, 8))
            return 0xFFFFFFFFLL;
        if ((uint32)read_kernel_memory(current_kernel_page_map_address + text_3 + 32, &text_2, 16))
            return 0xFFFFFFFFLL;
        *(uint64 *)buffer_1 = value_23;
        value_10 = value_23 & 0xFFFFFFFFFF000LL;
        value_11 = text_2 - value_23 + 8 * (((uint64)pointer_1 >> 39) & 0x1FF);
        current_kernel_process[4] = text_2 - value_23;
        if ((uint32)read_kernel_memory(value_10 + value_11, buffer_1, 8))
            return 0xFFFFFFFFLL;
        value_15 = *(uint64 *)buffer_1;
        result = 0xFFFFFFFFLL;
        if ((buffer_1[0] & 1) == 0)
            return result;
        value_16 = 39;
        if (buffer_1[0] >= 0) {
            if ((uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] +
                                               8 * (((uint64)pointer_1 >> 30) & 0x1FF),
                                           buffer_1, 8))
                return 0xFFFFFFFFLL;
            value_15 = *(uint64 *)buffer_1;
            result = 0xFFFFFFFFLL;
            if ((buffer_1[0] & 1) == 0)
                return result;
            value_16 = 30;
            if (buffer_1[0] >= 0) {
                if ((uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] +
                                                   8LL * (((uint32)pointer_1 >> 21) & 0x1FF),
                                               buffer_1, 8))
                    return 0xFFFFFFFFLL;
                value_15 = *(uint64 *)buffer_1;
                if ((buffer_1[0] & 1) == 0)
                    return 0xFFFFFFFFLL;
                value_16 = 21;
                if (buffer_1[0] >= 0) {
                    value_17 = ((uint32)pointer_1 >> 12) & 0x1FF;
                    value_18 = 512 - value_17;
                    value_19 = 128;
                    if (((uint32)text + ((uint16)pointer_1 & 0xFFF) + 4095) >> 12 < 512 - (int)value_17)
                        value_18 = ((uint32)text + ((uint16)pointer_1 & 0xFFF) + 4095) >> 12;
                    if (value_18 < 0x80)
                        value_19 = value_18;
                    kernel_memory =
                        (uint32)read_kernel_memory((*(uint64 *)buffer_1 & 0xFFFFFFFFFF000LL) + current_kernel_process[4] + 8 * value_17,
                                                   (int64)(current_kernel_process + 5), (uint32)(8 * value_19)) == 0;
                    result = 0xFFFFFFFFLL;
                    if (!kernel_memory)
                        return result;
                    value_20 = (uint64)pointer_1 & 0xFFFFFFFFFFFFF000LL;
                    current_kernel_process[3] = 0;
                    current_kernel_process[1] = value_20;
                    current_kernel_process[2] = value_20 + (uint32)(value_19 << 12);
                    return 0;
                }
                result = 0xFFFFFFFFLL;
            }
        }
        if ((value_15 & 0x400000000000000LL) != 0 && (is_game_code_locked_v1003 & 1) != 0)
            return result;
        value_21 = 1LL << value_16;
        value_22 = _bzhi_u64(pointer_1, value_16);
        current_kernel_process[3] = current_kernel_process[4] + value_22 + ((0xFFFFFFFFFF000LL - value_21 + 4096) & value_15);
        current_kernel_process[1] = (int64)pointer_1;
        current_kernel_process[2] = (int64)pointer_1 + value_21 - value_22;
        return 0;
    }
    current_memory_access_log_index_v1003 = (uint32)memory_access_log_index_v1003;
    if (!memory_access_log_index_v1003)
        goto LABEL_27;
    value_2 = memory_access_log_index_v1003 - 1;
    value_3 = 63;
    if ((uint32)(memory_access_log_index_v1003 - 1) < 0x3F)
        value_3 = memory_access_log_index_v1003 - 1;
    if ((uint32)memory_access_log_index_v1003 < 4) {
        value_4 = 0;
        goto LABEL_10;
    }
    value_12 = value_3 + 1;
    value_13 = 0;
    value_4 = value_12 & 0x7C;
    vector_1.m256i_i64[0] = (int64)pointer_1;
    vector_1.m256i_i64[1] = (int64)pointer_1;
    vector_1.m256i_i64[2] = (int64)pointer_1;
    vector_1.m256i_i64[3] = (int64)pointer_1;
    do {
        value_14 = mm256_movemask_pd((Vec256)v256_pcmpeqq(vector_1, *(Vec256 *)((char *)&memory_access_address_log_v1003 + value_13)));
        if (value_14)
            break;
        kernel_memory = 32LL * (value_12 >> 2) - 32 == value_13;
        value_13 += 32;
    } while (!kernel_memory);
    result = 0xFFFFFFFFLL;
    if (!(uint8)value_14) {
        if ((uint32)value_4 != value_12) {
        LABEL_10:
            value_5 = 63;
            if (value_2 < 0x3FuLL)
                value_5 = value_2;
            value_6 = 0;
            value_7 = value_5 - value_4;
            value_8 = (uint32)(8 * value_4);
            value_9 = value_7 + 1;
            while (*(void **)((char *)&memory_access_address_log_v1003 + 8 * value_6 + value_8) != pointer_1) {
                if (value_9 == ++value_6)
                    goto LABEL_26;
            }
            return 0xFFFFFFFFLL;
        }
    LABEL_26:
        result = 0xFFFFFFFFLL;
        if ((uint32)memory_access_log_index_v1003 <= 0x3F) {
        LABEL_27:
            ++memory_access_log_index_v1003;
            *((uint64 *)&memory_access_address_log_v1003 + current_memory_access_log_index_v1003) = pointer_1;
            log_printf_7eef0("guard: %s 0x%lx (%u bytes) refused, that code can only be run", "write to", pointer_1, value_1);
            return 0xFFFFFFFFLL;
        }
    }
    return result;
}

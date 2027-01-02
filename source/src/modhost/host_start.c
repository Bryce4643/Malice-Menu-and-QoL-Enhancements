// ============================================================================
//  Host Start
//  Starts the mod host inside of the game and calls it with every picture.
//
//  In this file:
//    Host Start                                   29
// ============================================================================

#include "functions.h"

// ============================================================================
//  Host Start
// ============================================================================

extern _UNKNOWN loc_C8762;

// Probably: allocates memory, copies the image page by page and continues the host setup.
uint64 copy_host_image_pages() {
    uint64 result, value_1, value_2;

    LOW8(result) = is_stack_aligned_16();
    if ((uint8)result) {
        data_30 = 2;
        if (0xC8723LL == (uint8 *)-1LL) {
            return initialize_mod_host();
        } else {
            result = ((int64 (*)())0xA7EA9C8)((((uint64)&loc_C8762 + 1) & 0xFFFFFFFFFFFFFFC0LL) + 64, (char *)0xC8723LL + 1);
            if (result) {
                result = (result + 63) & 0xFFFFFFFFFFFFFFC0LL;
                value_1 = ((uint64)&loc_C8762 + 1) & 0xFFFFFFFFFFFFFFC0LL;
                if ((((uint64)&loc_C8762 + 1) & 0xFFFFFFFFFFFFFFC0LL) != 0) {
                    value_2 = 0;
                    do {
                        *(uint8 *)(result + value_1 - 1) = 0;
                        AT(uint8, result, value_2) = *(uint8 *)(result + value_1 - 1);
                        value_2 += 4096LL;
                    } while (value_2 < value_1);
                }
                data_30 = 3;
                host_start_data_100 = result;
            }
        }
    }
    return result;
}

extern _UNKNOWN aVhst;

// Main setup of the mod host that wires all parts and natives together.
int64 initialize_mod_host(void) {
    int64 value_1, value_4, i, value_8, value_9, value_10, value_11, result, value_12, value_13, value_14, value_15, value_16, value_17;
    int64 value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27, value_28, value_29, value_30,
        value_31;
    int64 value_32, value_33, value_34, value_35, value_36, value_37;
    uint64 value_2, value_3, value_5, value_6;
    int128 wide_1;
    int *pointer_1;
    uint64 *pointer_2;
    int *pointer_3;
    const char *text;
    const char *text_2;
    const char *text_3;
    const char *text_4;
    void (**value_7)(int *, void *, int64, uint64);
    char *text_1;
    char *text_5;
    char *text_6;
    char *text_7;

    data_30 = 3;
    value_1 = 0;
    if (&unk_111) {
        value_2 = 0;
        do
            *(uint64 *)&(&aVhst)[*(uint32 *)((char *)0xC82DDLL + 4 * value_2++ + 3)] -= 0x100000000LL;
        while (value_2 < (uint64)&unk_111);
    }
    value_3 = (uint64)&host_start_data_1bceb8;
    pointer_1 = (int *)&host_start_data_1bd390;
    pointer_2 = (uint64 *)&host_start_data_1bceb8;
    if (&host_start_data_1bceb8 != &host_start_data_1bd390) {
        value_1 = 0xFFFFFFFF00000000LL;
        value_4 = 0;
        do {
            value_5 = *pointer_2;
            if ((*pointer_2 & 1) != 0) {
                for (i = 0;; i += 2) {
                    if (((value_5 >> i) & 2) != 0) {
                        text_3 = (const char *)0xFFFFFFFF00000000LL;
                        if (!HIGH32(*(uint64 *)(value_4 + 8 * i)))
                            text_3 = "VHST\x1B";
                        *(uint64 *)(value_4 + 8 * i) += text_3;
                    }
                    value_3 = i + 1;
                    if (i == 62)
                        break;
                    if (((value_5 >> value_3) & 2) != 0) {
                        text_4 = (const char *)0xFFFFFFFF00000000LL;
                        if (!HIGH32(*(uint64 *)(value_4 + 8 * i + 8)))
                            text_4 = "VHST\x1B";
                        *(uint64 *)(value_4 + 8 * i + 8) += text_4;
                    }
                }
                value_4 += 504;
            } else {
                text = (const char *)0xFFFFFFFF00000000LL;
                if (!HIGH32(value_5))
                    text = "VHST\x1B";
                value_3 = *(uint64 *)&text[value_5];
                text_2 = (const char *)0xFFFFFFFF00000000LL;
                if (!HIGH32(value_3))
                    text_2 = "VHST\x1B";
                *(uint64 *)&text[value_5] = &text_2[value_3];
                value_4 = (int64)&text[value_5 + 8];
            }
            ++pointer_2;
        } while (pointer_2 != (uint64 *)&host_start_data_1bd390);
    }
    pointer_3 = &int_1fb000;
    if (&int_1fb000 == (int *)4771840)
        goto LABEL_39;
    value_3 = 4771840LL - (uint64)&int_1fb000;
    if ((uint64)(4771840LL - (uint64)&int_1fb000) >= 8) {
        value_3 = (uint64)&int_1fb000;
        value_1 = 4771840LL - (uint64)&int_1fb000;
        if ((uint64)(4771840LL - (uint64)&int_1fb000) < 0x20) {
            pointer_1 = 0;
            goto LABEL_33;
        }
        pointer_1 = (int *)(value_1 & 0xFFFFFFFFFFFFFFE0LL);
        pointer_3 = 0;
        do {
            *(uint128 *)((char *)&int_1fb000 + (uint64)pointer_3) = 0;
            *(uint128 *)((char *)&int_1fb000 + (uint64)pointer_3 + 16) = 0;
            pointer_3 += 8;
        } while (pointer_1 != pointer_3);
        if (pointer_1 == (int *)value_1)
            goto LABEL_39;
        if ((-(char)&int_1fb000 & 0x18) != 0) {
        LABEL_33:
            value_6 = value_1 & 0xFFFFFFFFFFFFFFF8LL;
            pointer_3 = (int *)((char *)&int_1fb000 + (value_1 & 0xFFFFFFFFFFFFFFF8LL));
            do {
                *(uint64 *)((char *)&int_1fb000 + (uint64)pointer_1) = 0;
                pointer_1 += 2;
            } while ((int *)value_6 != pointer_1);
            if (value_6 == value_1)
                goto LABEL_39;
            goto LABEL_38;
        }
        value_3 = (uint64)&int_1fb000 + (uint64)pointer_1;
        pointer_3 = (int *)((char *)&int_1fb000 + (uint64)pointer_1);
    }
    do {
    LABEL_38:
        *(uint8 *)pointer_3 = 0;
        pointer_3 = (int *)((char *)pointer_3 + 1);
    } while (pointer_3 != (int *)4771840);
LABEL_39:
    value_7 = (void (**)(int *, void *, int64, uint64))&host_start_data_1fa620;
    if (&host_start_data_1fa620 != &host_start_data_1fa6a8) {
        do
            (*value_7++)(pointer_3, pointer_1, value_1, value_3);
        while (value_7 != (void (**)(int *, void *, int64, uint64))&host_start_data_1fa6a8);
    }
    host_start_data_1b8 = (int64)long_203d40;
    host_start_data_1d0 = (int64)&data_2345c0;
    register_native_hook_pair();
    set_script_object_functions(184297496, 0);
    host_start_data_d8 = (int64)get_unpack_cache_slots();
    value_8 = 2;
    text_1 = 0;
    while ((uint32)strcmp()) {
        value_8 += 3;
        if (value_8 == 92)
            goto LABEL_46;
    }
    text_1 = (&pointer_1bd4f0)[value_8];
LABEL_46:
    *(uint64 *)&wide_1 = text_1;
    value_9 = 2;
    text_5 = 0;
    while ((uint32)strcmp()) {
        value_9 += 3;
        if (value_9 == 92)
            goto LABEL_51;
    }
    text_5 = (&pointer_1bd4f0)[value_9];
LABEL_51:
    *((uint64 *)&wide_1 + 1) = text_5;
    value_10 = 2;
    text_6 = 0;
    while ((uint32)strcmp()) {
        value_10 += 3;
        if (value_10 == 92)
            goto LABEL_56;
    }
    text_6 = (&pointer_1bd4f0)[value_10];
LABEL_56:
    value_12 = (int64)text_6;
    value_11 = 2;
    text_7 = 0;
    while ((uint32)strcmp()) {
        value_11 += 3;
        if (value_11 == 92)
            goto LABEL_61;
    }
    text_7 = (&pointer_1bd4f0)[value_11];
LABEL_61:
    value_13 = (int64)text_7;
    value_14 = 175836832;
    result = initialize_tick_watcher(&wide_1);
    if ((uint8)result) {
        set_hook_installer_functions(&host_start_data_1bd7c0, filter_native_hook_lookup);
        long_1fa268 = (int64)get_hook_table();
        host_start_data_f8 = long_1fa268;
        *(uint64 *)&wide_1 = 20555344;
        *((uint64 *)&wide_1 + 1) = 247222800;
        value_12 = 247222912;
        value_13 = 247222928;
        value_14 = 246859408;
        value_15 = 20556336;
        value_16 = 47270176;
        set_phone_game_functions(&wide_1, write_log_line);
        *(uint64 *)&wide_1 = 235781296;
        *((uint64 *)&wide_1 + 1) = 32374624;
        value_12 = 32365360;
        value_13 = 235854608;
        value_14 = 95175184;
        value_15 = 38635328;
        value_16 = 38634672;
        value_17 = 36453472;
        value_18 = 65117856;
        value_19 = 38621168;
        value_20 = 95176320;
        value_21 = 174446208;
        value_22 = 95177776;
        value_23 = 95178496;
        value_24 = 38620128;
        value_25 = 235851296;
        value_26 = 8015008;
        value_27 = 230253152;
        value_28 = 246116112;
        value_29 = 4198480;
        value_30 = 4198400;
        value_31 = 64048112;
        value_32 = 175539696;
        export_set_item_log(&wide_1, write_log_line);
        *(uint64 *)&wide_1 = 11324528;
        DWORD2(wide_1) = -132076887;
        value_12 = 11127632;
        value_13 = 8576592;
        value_14 = 235781168;
        value_15 = 4198480;
        value_16 = 4198400;
        value_17 = 138790224;
        value_18 = 51662464;
        value_19 = 218518144;
        value_20 = 235851224;
        value_21 = 245881536;
        value_22 = 218518032;
        value_23 = 230255808;
        value_24 = 247222912;
        value_25 = 246859408;
        value_26 = 13631488;
        apply_catalogue_addresses(&wide_1);
        *(uint64 *)&wide_1 = 235854608;
        *((uint64 *)&wide_1 + 1) = 13471232;
        value_12 = 246870576;
        value_13 = 118952608;
        value_14 = 46985968;
        value_15 = 72575840;
        value_16 = 204526676;
        value_17 = 204580392;
        value_18 = 243002912;
        value_19 = 246870776;
        set_game_global_pointers(&wide_1);
        *(uint64 *)&wide_1 = 235781236;
        *((uint64 *)&wide_1 + 1) = 235781248;
        value_12 = 235781264;
        value_13 = 175853344;
        value_14 = 174794160;
        value_15 = 174794352;
        value_16 = 11121568;
        value_17 = 10783952;
        value_18 = 246116112;
        value_19 = 4198480;
        value_20 = 4198400;
        set_game_object_accessors(&wide_1);
        *(uint64 *)&wide_1 = 0xCC9674C536710C5CLL;
        *((uint64 *)&wide_1 + 1) = 119140640;
        value_12 = 218518144;
        value_13 = 218518032;
        LOW32(value_14) = -965092482;
        set_native_replacement_data(&wide_1);
        *(uint64 *)&wide_1 = 218484416;
        *((uint64 *)&wide_1 + 1) = 188892488;
        value_12 = 211283176;
        value_13 = 170050944;
        LOW32(value_14) = 858;
        set_string_store_functions(&wide_1);
        wide_1 = host_start_block_16cb10;
        value_12 = 235846832;
        value_13 = 13198064;
        value_14 = 244671968;
        value_15 = 230266240;
        value_16 = 64485840;
        value_17 = 47270176;
        value_18 = 230256896;
        value_19 = 230277956;
        set_game_table_functions(&wide_1);
        *(uint64 *)&wide_1 = 208794432;
        *((uint64 *)&wide_1 + 1) = 32340960;
        copy_memory(&value_12, "` LTX", 5);
        value_13 = 208939832;
        value_14 = 230847520;
        value_15 = 245881536;
        value_16 = 183389072;
        value_17 = 183906880;
        value_18 = 244254016;
        set_game_setting_addresses(&wide_1);
        *(uint64 *)&wide_1 = 7957696;
        *((uint64 *)&wide_1 + 1) = 7959968;
        value_12 = 235846832;
        set_model_name_source(&wide_1);
        *(uint64 *)&wide_1 = 16752832;
        *((uint64 *)&wide_1 + 1) = 244612648;
        set_script_call_function(&wide_1);
        *(uint64 *)&wide_1 = 34201136;
        *((uint64 *)&wide_1 + 1) = 54190352;
        value_12 = 34200032;
        value_13 = (*(uint64 *)0xA7EA9C8);
        LOW8(value_14) = 0;
        value_15 = 41533088;
        value_16 = 23394556;
        value_17 = 54193825;
        LOW32(value_18) = 280;
        value_19 = 90505605;
        value_20 = 0x120000000D0LL;
        value_21 = 246843616;
        value_22 = 4198480;
        value_23 = 4198400;
        set_web_page_interfaces(&wide_1);
        *(uint64 *)&wide_1 = 246854144;
        *((uint64 *)&wide_1 + 1) = 4198480;
        value_12 = 4198400;
        set_texture_dictionary_functions(&wide_1, return_zero_two_args_stub);
        *(uint64 *)&wide_1 = 4659408;
        *((uint64 *)&wide_1 + 1) = 18246160;
        value_12 = 44717168;
        value_13 = 9553936;
        value_14 = 44738240;
        value_15 = 9545840;
        value_16 = 148131424;
        LOW32(value_17) = -1803413927;
        value_18 = (*(uint64 *)0xA7EA9C8);
        value_19 = 9256528;
        value_20 = 9199968;
        value_21 = 18246160;
        value_22 = 0x98E1750CF791A95FLL;
        LOW32(value_23) = 2058002272;
        value_24 = (*(uint64 *)0xA7EA9C8);
        value_25 = 148281280;
        value_26 = 245880768;
        LOW8(value_27) = 0;
        install_skeleton_update_hook(&wide_1);
        *(uint64 *)&wide_1 = 244605728;
        *((uint64 *)&wide_1 + 1) = 244605736;
        value_12 = 23392976;
        value_13 = 247222912;
        value_14 = 13631488;
        value_15 = 184297656;
        value_16 = 246859408;
        set_script_engine_layout(&wide_1);
        *(uint64 *)&wide_1 = 235849408;
        *((uint64 *)&wide_1 + 1) = 4634368;
        value_12 = 76341344;
        value_13 = 35321616;
        value_14 = 28550176;
        set_radio_functions(&wide_1);
        *(uint64 *)&wide_1 = 230847328;
        DWORD2(wide_1) = 731245150;
        value_12 = 171648896;
        LOW32(value_13) = 214;
        set_entity_pool_layout(&wide_1);
        LOW32(wide_1) = -1803413927;
        *((uint64 *)&wide_1 + 1) = 244717568;
        value_12 = 246775928;
        value_13 = 246775896;
        value_14 = 246775904;
        value_15 = 100856528;
        value_16 = 100858848;
        value_17 = 32884192;
        value_18 = 4335312;
        value_19 = 9983264;
        value_20 = 98695664;
        value_21 = 32885392;
        value_22 = 32909248;
        value_23 = 28133168;
        value_24 = 30441088;
        value_25 = 47880304;
        value_26 = 47891632;
        value_27 = 47889808;
        value_28 = 100960720;
        value_29 = 100959344;
        value_30 = 134935168;
        value_31 = 128304992;
        value_32 = 134935472;
        value_33 = 9006656;
        value_34 = 4199120;
        value_35 = 235851392;
        value_36 = 14474384;
        value_37 = 245881544;
        set_scripthook_game_functions(&wide_1);
        *(uint64 *)&wide_1 = 204573216;
        *((uint64 *)&wide_1 + 1) = 4198480;
        value_12 = 4198400;
        value_13 = 204556084;
        value_14 = 204556088;
        value_15 = 204562144;
        value_16 = 204562160;
        value_17 = 204562272;
        value_18 = 204567756;
        value_19 = 204567760;
        set_phone_screen_functions(&wide_1, write_log_line);
        *(uint64 *)&wide_1 = 22992688;
        *((uint64 *)&wide_1 + 1) = 23023376;
        set_sprite_hook_addresses(&wide_1, find_texture_by_name_id);
        data_30 = 4;
        load_mod_package_index(0, 0);
        host_start_data_158 = (int64)get_package_load_buffer();
        result = malloc(10485760);
        if (result) {
            if (!byte_2056c1) {
                free();
                read_mod_package_if_sized(host_start_long_1beac0, host_start_long_1beac8 - host_start_long_1beac0);
                set_routine_start_function(allocate_host_memory);
                host_start_data_a0 = (int64)get_file_slot_table();
                *(uint64 *)&wide_1 = 246775952;
                *((uint64 *)&wide_1 + 1) = 24495232;
                value_12 = 244669808;
                value_13 = 244671912;
                value_14 = 247215616;
                value_15 = 247215640;
                value_16 = 142701056;
                value_17 = 149811584;
                value_18 = 32117760;
                value_19 = 13436992;
                value_20 = 69169376;
                value_21 = 14970624;
                value_22 = 149801856;
                value_23 = 150704576;
                value_24 = 150875280;
                value_25 = 53759376;
                value_26 = 58066128;
                set_game_resource_functions(&wide_1);
                set_game_class_lookup(34200032);
                *(uint64 *)&wide_1 = 34200032;
                *((uint64 *)&wide_1 + 1) = 142594128;
                value_12 = 246172384;
                value_13 = 246172376;
                set_frame_present_hooks(&wide_1);
                run_loose_update_if_free();
                set_frame_callback(run_loose_update_if_free);
                data_30 = 6;
            }
        }
    }
    return result;
}

// State machine that runs the next start step of the host from the game's frame.
int64 drive_host_startup_state(void) {
    int64 result;

    result = atomic_compare_exchange(&data_30, 1, 0);
    switch (result) {
    case 0LL:
        return copy_host_image_pages();
    case 6LL:
        call_frame_callback();
        return 0;
    case 3LL:
        result = atomic_compare_exchange(&host_start_data_108, 2, 1);
        if (result == 1)
            return initialize_mod_host();
        break;
    }
    return result;
}

// Reads bit 1 of a shared launcher block, rechecking its magic now and then.
char is_online_flag_bit_one(void) {
    char value_1;

    if (host_start_byte_2056a9) {
        if ((*(uint64 *)0x9200000000) == 0x324C4E454D534242LL)
            return (*(uint64 *)0x920000081C) & 1;
    } else {
        value_1 = host_start_int_2056ac++;
        if ((value_1 & 0x3F) == 0)
            query_memory_region_import();
        host_start_byte_2056a9 = 0;
    }
    return 0;
}

// Reads the launcher flag and logs that mods rest while the player is online.
bool check_online_state_change(void) {
    uint32 value_1;
    char value_2;
    bool result;
    char *text_1;

    if (host_start_byte_2056a9) {
        value_1 = 0;
        if ((*(uint64 *)0x9200000000) == 0x324C4E454D534242LL)
            value_1 = (*(uint64 *)0x920000081C) & 2;
    } else {
        value_2 = host_start_int_2056ac++;
        if ((value_2 & 0x3F) != 0) {
            host_start_byte_2056a9 = 0;
            value_1 = 0;
        } else {
            value_1 = 0;
            query_memory_region_import();
            host_start_byte_2056a9 = 0;
        }
    }
    if (value_1 >> 1 != (uint8)host_start_byte_2056b0) {
        text_1 = aHeIsOfflineAga;
        if (value_1)
            text_1 = aHeGoesOnlineWi;
        write_log_line(text_1);
    }
    result = value_1 != 0;
    host_start_byte_2056b0 = value_1 >> 1;
    return result;
}

// Probably: forwards to a routine that returns a time or version value used by many callers.
int64 get_game_tick_time(void) {
    return read_game_frame_count();
}

// Stores a callback pointer for later use.
int64 set_extra_callback(int64 arg_1) {
    int64 result;

    host_start_long_230560 = arg_1;
    set_input_block_callback(call_extra_callback);
    return result;
}

// Calls the stored callback if one is set, else returns zero.
int64 call_extra_callback(void) {
    if (host_start_long_230560)
        return host_start_long_230560();
    else
        return 0;
}

// Probably: one-argument forwarder to a routine of the host.
int64 forward_to_query_13e30(int64 arg_1) {
    return read_mod_key_state(arg_1);
}

// Probably: one-argument forwarder to a second routine of the host.
int64 forward_to_query_13eb0(int64 arg_1) {
    return read_mod_key_toggle_state(arg_1);
}

// Probably: one-argument forwarder that returns a flag.
int64 forward_to_query_13de0(int64 arg_1) {
    int64 result;

    LOW8(result) = is_mod_key_held(arg_1);
    return result;
}

// Probably: forwards an input, a buffer and a size to a host routine.
int64 forward_three_argument_query(int64 arg_1, int64 arg_2, int64 arg_3) {
    return get_typed_character(arg_1, (uint8 *)arg_2, arg_3);
}

// Probably: one-argument forwarder to a host routine.
int64 forward_to_query_13dc0(int64 arg_1) {
    return latch_pressed_key(arg_1);
}

// Probably: forwards two arguments to a host routine without result.
int64 forward_pair_to_13c10(int64 arg_1, int64 arg_2) {
    int64 result;

    set_pad_functions(arg_1, arg_2);
    return result;
}

// Probably: forwards a value and a pointer to a host routine.
int64 forward_pair_to_13c30(int64 arg_1, int64 arg_2) {
    int64 result;

    set_pad_data_source(arg_1, (void *)arg_2);
    return result;
}

// Returns true if either of two host checks succeeds.
char check_either_of_two_states(void) {
    if (is_input_blocked_recently())
        return 1;
    else
        return is_menu_recently_open();
}

// Probably: forwards two buffers, a size and a flag to a search routine.
int64 forward_four_argument_search(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return (int64)rewrite_key_prompts_in_text((uint8 *)arg_1, (uint8 *)arg_2, arg_3, arg_4);
}

// Probably: forwards to a host routine with no arguments.
int64 forward_to_query_13d90(void) {
    return is_first_block_active();
}

// Probably: forwards to a host routine with no arguments.
int64 forward_to_query_2a930(void) {
    return read_new_button_presses();
}

// Probably: forwards to a low routine of the host.
int64 forward_to_host_query_270(void) {
    return get_native_table_count();
}

// Tells whether a text the host returns exists and is not empty.
char has_nonempty_host_text(void) {
    uint8 *finish_native_call_2;

    begin_native_call(0x720E1FEEB8C2F549LL);
    finish_native_call_2 = (uint8 *)finish_native_call();
    if (!finish_native_call_2 || !*finish_native_call_2)
        return 0;
    ((int64 (*)())update_controller_key_mapping)();
    return 1;
}

// Stores a callback pointer that is called later.
void set_frame_callback(int64 arg_1) {
    host_start_long_230568 = arg_1;
}

// Calls the stored callback if one is set.
void *call_frame_callback() {
    int64 (*result)(void);

    result = host_start_long_230568;
    if (host_start_long_230568)
        return (int64 (*)(void))((long (*)())host_start_long_230568)();
    return result;
}

// Sets up the PC function table and loads every mod file, DLL and script package.
int64 load_all_mods(void) {
    int64 whole_file_2, game_image_base, value_1, i, value_2, value_3, game_image_size;
    char pc_function_table, value_4;
    bool pc_function_image;
    int provided_functions;
    int128 wide_1, wide_2, wide_3, wide_4;
    uint8 *whole_file;
    char *text;
    const char *text_1;
    void *task_tables;
    char *text_2;
    char *file_slot_table;
    char *file_slot_table_2;
    uint64 *game_image_base_2;
    uint64 *pointer_1;

    set_package_read_callback(forward_reset_call);
    *(uint64 *)&wide_4 = 0;
    whole_file = (uint8 *)load_whole_file(aLayerRowsOffTx, &wide_4);
    whole_file_2 = (int64)whole_file;
    if (whole_file)
        whole_file_2 = wide_4;
    pc_function_table =
        load_pc_function_table(host_start_long_1e98a0, host_start_long_1e98a8 - host_start_long_1e98a0, 0, whole_file, whole_file_2);
    free();
    get_function_table_stats(&wide_1);
    text = aTableOfThePcGa_0;
    if (pc_function_table)
        text = aTableOfThePcGa;
    write_log_line_cc1cc(text, (uint32)wide_1, DWORD2(wide_1));
    pc_function_image = build_pc_function_image();
    text_1 = aNoRoomModsThat;
    if (pc_function_image)
        text_1 = aInPlace;
    write_log_line_cc1cc("functions of the PC game: %s", text_1);
    build_fake_game_header();
    if (pc_function_image && get_main_thread_block()) {
        game_image_base = get_game_image_base();
        task_tables = init_task_tables(game_image_base);
        *(uint64 *)(get_main_thread_block() + 6784) = task_tables;
    }
    *(uint64 *)&wide_1 = aGameExe;
    *((uint64 *)&wide_1 + 1) = aGameExe;
    game_image_base_2 = (uint64 *)get_game_image_base();
    game_image_size = get_game_image_size();
    wide_2 = 0;
    value_1 = 0;
    value_4 = 0;
    wide_3 = 0;
    add_loaded_module();
    *(uint64 *)&wide_1 = aVicehookDll;
    *((uint64 *)&wide_1 + 1) = aVicehookDll;
    game_image_base_2 = &host_start_data_2a3360;
    game_image_size = 1;
    *(uint64 *)&wide_2 = 0;
    *((uint64 *)&wide_2 + 1) = get_builtin_export_list_cached();
    value_4 = 0;
    wide_3 = 0;
    add_loaded_module();
    *(uint64 *)&wide_1 = aSdl3Dll;
    *((uint64 *)&wide_1 + 1) = aSdl3Dll;
    game_image_base_2 = &host_start_data_2a3372;
    game_image_size = 1;
    *(uint64 *)&wide_2 = 0;
    *((uint64 *)&wide_2 + 1) = get_sdl_export_table();
    value_4 = 0;
    wide_3 = 0;
    add_loaded_module();
    text_2 = (char *)&host_start_data_2a3361;
    do {
        *(uint64 *)&wide_1 = host_start_pointer_1e9ac0[value_1];
        *((uint64 *)&wide_1 + 1) = wide_1;
        game_image_base_2 = text_2;
        game_image_size = 1;
        wide_2 = 0;
        value_4 = 1;
        wide_3 = 0;
        add_loaded_module();
        ++value_1;
        ++text_2;
    } while (value_1 != 17);
    install_cpp_library_module();
    open_handles_for_flagged_entries();
    for (i = 0; i != 34816; i += 136) {
        file_slot_table = (char *)get_file_slot_table();
        if (!*(uint32 *)&file_slot_table[i + 116]) {
            file_slot_table_2 = file_slot_table;
            value_2 = *(uint64 *)&file_slot_table[i + 96];
            if (value_2) {
                if (has_file_extension((int64)&file_slot_table[i], aAsi) || has_file_extension((int64)&file_slot_table_2[i], aDll))
                    apply_mod_function_patches(value_2, *(uint32 *)&file_slot_table_2[i + 104]);
            }
        }
    }
    list_mod_files_in_folder(&wide_1, (int64 *)aMods, 0);
    value_3 = wide_1;
    if ((uint64)wide_1) {
        do {
            if (game_image_base_2) {
                apply_mod_function_patches(game_image_base_2[2], *((uint32 *)game_image_base_2 + 6));
                value_3 = wide_1;
            }
            list_mod_files_in_folder(&wide_4, (int64 *)aMods, value_3);
            game_image_base_2 = pointer_1;
            wide_1 = wide_4;
            value_3 = wide_4;
        } while ((uint64)wide_4);
    }
    provided_functions = count_provided_functions();
    write_log_line_cc1cc("the mods bring the first bytes of %d functions of the PC game that ours stand in for", provided_functions);
    list_mod_files_in_folder(&wide_1, (int64 *)aMods, 0);
    if ((uint64)wide_1) {
        do {
            load_mod_library((const char **)&wide_1);
            list_mod_files_in_folder(&wide_4, (int64 *)aMods, wide_1);
            game_image_base_2 = pointer_1;
            wide_1 = wide_4;
        } while ((uint64)wide_4);
    }
    return (uint32)int_2a3374;
}

// Stores the game image start and end, sets allocation functions and continues setup.
int64 set_up_game_image_addresses(int64 arg_1) {
    set_catalogue_allocator(malloc, free);
    long_2d96b8 = arg_1;
    long_2d96c0 = arg_1 + 185008128;
    memset();
    if (get_weather_watch_target())
        memcpy_import();
    return memcpy_import();
}

// Stores the mailbox address at a fixed place and schedules its polling.
int64 publish_command_mailbox(void) {
    int64 result;

    host_start_data_f0 = (int64)&host_start_int_3ed148;
    LOW8(result) = schedule_tick_callback(poll_command_mailbox_tick, 0);
    return result;
}

// Reschedules itself every tick to poll the command mailbox.
int64 poll_command_mailbox_tick(void) {
    int64 result;

    process_command_mailbox();
    LOW8(result) = schedule_tick_callback(poll_command_mailbox_tick, 0);
    return result;
}

// Writes the latest spawn request into the mailbox's ring of records.
int64 record_spawn_request(uint32 arg_1, int64 arg_2, int128 *pointer_1) {
    int64 result, value_1, value_2;
    int128 wide_1;

    result = arg_1;
    value_1 = host_start_long_3ed1e0;
    value_2 = 8 * (uint32)(uint8)host_start_long_3ed1e0;
    wide_1 = *pointer_1;
    *(uint64 *)&host_start_int_3ed148[value_2 + 40] = arg_2;
    *(uint128 *)&host_start_int_3ed148[value_2 + 42] = wide_1;
    *(uint64 *)&host_start_int_3ed148[value_2 + 46] = result;
    host_start_long_3ed1e0 = value_1 + 1;
    return result;
}

// Reads new commands from the mailbox and runs them, such as a spawn measurement.
void process_command_mailbox(void) {
    int value_1, value_2, value_7;
    int64 spawn_measurement, spawn_measurement_2, value_6, value_8, value_9, value_10, value_13;
    uint64 value_3, value_5, value_11, value_12;
    uint8 value_4;
    int64 *run_prepared_native_handler_2;
    int64 *run_prepared_native_handler_3;
    uint64 buffer_1[262];

    value_1 = host_start_int_3ed148[0];
    if (host_start_int_3ed148[0] != host_start_int_3ed14c) {
        host_start_long_3ed1d8 = 0;
        if (host_start_long_3ed158 == 1) {
            value_2 = host_start_long_3ed168;
            spawn_measurement = 0;
            if ((uint64)host_start_long_3ed168 <= 0x100) {
                value_3 = 256;
                if ((uint64)host_start_long_3ed1e0 < 0x100)
                    value_3 = host_start_long_3ed1e0;
                if ((uint32)host_start_long_3ed168 && host_start_long_3ed1e0) {
                    value_4 = host_start_long_3ed1e0 - 1;
                    LOW32(spawn_measurement) = 0;
                    value_5 = 1;
                    do {
                        if (*(uint64 *)&host_start_int_3ed148[8 * value_4 + 46] == 3) {
                            spawn_measurement_2 = (int)spawn_measurement;
                            LOW32(spawn_measurement) = spawn_measurement + 1;
                            buffer_1[spawn_measurement_2] = *(uint64 *)&host_start_int_3ed148[8 * value_4 + 40];
                        }
                        if (value_5 >= value_3)
                            break;
                        ++value_5;
                        --value_4;
                    } while ((int)spawn_measurement < value_2);
                }
                spawn_measurement = (uint8)start_spawn_measurement(buffer_1, spawn_measurement);
            }
        } else {
            if ((uint32)host_start_int_3ed154 > 0xC || !lookup_native_hash_value(host_start_long_3ed158))
                goto LABEL_33;
            value_6 = 256;
            if ((uint64)host_start_long_3ed1e0 < 0x100)
                value_6 = host_start_long_3ed1e0;
            value_7 = host_start_int_3ed150;
            if (host_start_int_3ed150) {
                if (host_start_long_3ed1e0) {
                    value_8 = 0;
                    do {
                        value_10 = 8 * value_8;
                        if (*(uint64 *)&host_start_int_3ed148[8 * value_8 + 46] == value_7 &&
                            (!host_start_long_3ed160 || *(uint64 *)&host_start_int_3ed148[value_10 + 40] == host_start_long_3ed160)) {
                            begin_native_call_context(host_start_long_3ed158);
                            add_native_call_argument(*(uint64 *)&host_start_int_3ed148[value_10 + 42]);
                            add_native_call_argument(*(uint64 *)&host_start_int_3ed148[value_10 + 44]);
                            if (host_start_int_3ed154) {
                                value_11 = 0;
                                do
                                    add_native_call_argument(*(uint64 *)&host_start_int_3ed148[2 * value_11++ + 8]);
                                while (value_11 < (uint32)host_start_int_3ed154);
                            }
                            run_prepared_native_handler_2 = (int64 *)run_prepared_native_handler();
                            value_7 = host_start_int_3ed150;
                            if (run_prepared_native_handler_2) {
                                host_start_long_3ed1c8 = *run_prepared_native_handler_2;
                                value_9 = run_prepared_native_handler_2[1];
                            } else {
                                host_start_long_3ed1c8 = 0;
                                value_9 = 0;
                            }
                            host_start_long_3ed1d0 = value_9;
                            ++host_start_long_3ed1d8;
                        }
                        ++value_8;
                    } while (value_8 != value_6);
                }
                goto LABEL_33;
            }
            begin_native_call_context(host_start_long_3ed158);
            if (host_start_int_3ed154) {
                value_12 = 0;
                do
                    add_native_call_argument(*(uint64 *)&host_start_int_3ed148[2 * value_12++ + 8]);
                while (value_12 < (uint32)host_start_int_3ed154);
            }
            run_prepared_native_handler_3 = (int64 *)run_prepared_native_handler();
            if (run_prepared_native_handler_3) {
                host_start_long_3ed1c8 = *run_prepared_native_handler_3;
                value_13 = run_prepared_native_handler_3[1];
            } else {
                host_start_long_3ed1c8 = 0;
                value_13 = 0;
            }
            host_start_long_3ed1d0 = value_13;
            spawn_measurement = host_start_long_3ed1d8 + 1;
        }
        host_start_long_3ed1d8 = spawn_measurement;
    LABEL_33:
        host_start_int_3ed14c = value_1;
    }
}

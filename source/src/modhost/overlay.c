// ============================================================================
//  Overlay
//  What is drawn over the game: text, boxes, pictures, windows.
//
//  In this file:
//    Overlay                                      296
// ============================================================================

#include "functions.h"

// ============================================================================
//  Overlay
// ============================================================================

// Stores the pointers and sizes used to fetch and draw icons.
void set_menu_icon_interfaces(int128 *pointer_1, int64 arg_1, int arg_2, int64 arg_3) {
    overlay_block_1fb008 = *pointer_1;
    *(uint64 *)&block_1fb018 = arg_1;
    DWORD2(block_1fb018) = arg_2;
    overlay_long_1fb028 = arg_3;
}

// Stores two callbacks used later by the icon picture setup.
void set_memory_provider_callbacks(int64 arg_1, int64 arg_2) {
    overlay_long_1fb030 = arg_1;
    overlay_long_1fb038 = arg_2;
}

// Probably: allocates and hooks up one of at most 16 slots for icon drawing on first use.
int64 prepare_icon_draw_slot(int64 arg_1) {
    int64 result, value_2, value_3, value_4, value_8, value_9, value_12, value_13, value_14, value_15;
    uint32 value_1, value_18;
    uint64 encode_icon_slot_bits_2, encode_icon_slot_bits_4, value_16, value_17;
    int value_5, value_6, value_7, value_11, value_19, value_20, value_21, value_22;
    int128 wide_1;
    int16 encode_icon_slot_bits_3, value_10;

    result = 0;
    if ((uint64)overlay_block_1fb008) {
        if (*((uint64 *)&overlay_block_1fb008 + 1)) {
            if (overlay_long_1fb030) {
                value_1 = overlay_int_1fb040;
                if (overlay_int_1fb040 != 16) {
                    if (!long_1fb048) {
                        value_2 = ((long (*)())overlay_long_1fb030)((char *)0x7FFFALL + 6);
                        if (!value_2)
                            return 0;
                        value_3 = value_2;
                        memset();
                        long_1fb050 = value_3 + 0x40000;
                        long_1fb048 = value_3;
                        value_1 = overlay_int_1fb040;
                    }
                    encode_icon_slot_bits_2 = encode_icon_slot_bits(value_1);
                    value_16 = encode_icon_slot_bits_2 >> 16;
                    value_17 = HIGH32(encode_icon_slot_bits_2);
                    encode_icon_slot_bits_4 = encode_icon_slot_bits_2;
                    value_15 = (uint32)encode_icon_slot_bits_2 >> 18;
                    value_20 = (uint16)encode_icon_slot_bits_2 >> 2 << 6;
                    value_21 = (uint16)encode_icon_slot_bits_2 >> 2 << 8;
                    value_22 = (uint16)encode_icon_slot_bits_2 >> 2 << 7;
                    value_4 = 0;
                    value_12 = (uint16)encode_icon_slot_bits_2 >> 2;
                    do {
                        value_14 = value_4;
                        value_19 = ((((uint8)value_4 + (uint8)value_15) & 8) << 7) | ((((uint8)value_4 + (uint8)value_15) & 4) << 6) |
                                   (16 * ((uint8)value_4 + (uint8)value_15)) & 0x30;
                        value_18 = ((uint32)(value_4 + value_15) >> 1) & 0x3FF8;
                        value_13 = arg_1;
                        value_5 = value_22;
                        value_6 = value_21;
                        value_7 = value_20;
                        value_8 = 0;
                        do {
                            memcpy_import();
                            ++value_8;
                            value_7 += 64;
                            value_6 += 256;
                            value_5 += 128;
                            arg_1 += 16;
                        } while (value_8 != 32);
                        value_4 = value_14 + 1;
                        arg_1 = value_13 + 512;
                    } while (value_14 != 31);
                    value_9 = overlay_int_1fb040 + 0x767069636F6E0000LL;
                    wide_1 = block_1fb018;
                    encode_icon_slot_bits_3 = encode_icon_slot_bits_4;
                    value_10 = value_16;
                    value_11 = value_17;
                    if ((uint8)store_icon_slot(value_9, &wide_1)) {
                        ++overlay_int_1fb040;
                        overlay_byte_1fb058 = 1;
                        return value_9;
                    }
                    return 0;
                }
            }
        }
    }
    return result;
}

// Returns true when at least one icon slot was set up.
bool has_icon_slots(void) {
    return overlay_int_1fb040 != 0;
}

// Returns 0 with no icon slots, else runs the check of the icon interface.
int64 check_icon_slots_ready(void) {
    int64 result;

    if (!overlay_int_1fb040)
        return 0;
    LOW8(result) = test_icon_interface_status();
    return result;
}

// Asks a helper about the stored interface with a callback and tests whether the answer is 2.
bool test_icon_interface_status(void) {
    return (uint32)install_hook(overlay_block_1fb008, hook_icon_picture_call) == 2;
}

// Hooked call that records icon requests by a name hash and forwards to the original.
int64 hook_icon_picture_call(int64 arg_1, uint64 arg_2, int64 arg_3, uint32 arg_4, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result, value_2, value_3, value_4, value_6, value_7, value_8, value_9, value_11, value_13;
    Vec128 si128;
    uint32 value_5, value_10;
    Vec128 vector_3, vector_4;
    uint32 value_12;
    int64 (*value_1)(int64, int64, int64, uint64, double, double);
    Vec128 buffer_1[4];

    buffer_1[0] = vector_2;
    vector_4 = vector_1;
    value_1 = (int64 (*)(int64, int64, int64, uint64, double, double))get_hook_original(overlay_block_1fb008);
    if (arg_2 >> 4 == 0x767069636F6E000LL) {
        atomic_increment((volatile int32 *)&overlay_block_1fb068);
        if (int_1fb000 == 1 && (overlay_byte_1fb060 & 1) != 0 && is_icon_slot_key(arg_2, &value_11)) {
            result = (*((int64(**)(int64, int64, uint64, int64, uint64, double, double)) & overlay_block_1fb008 + 1))(
                arg_1, value_11, value_12, arg_3, arg_4, *(double *)vector_4.m128_u64,
                *(double *)mm_cvtepi32_ps(mm_unpacklo_epi16(mm_loadl_epi64((const Vec128 *)&value_13), (Vec128)0LL)).m128_u64);
            si128 = mm_load_si128(buffer_1);
            atomic_increment((volatile int32 *)&overlay_block_1fb068 + (result == 0) + 1);
            if (result) {
            LABEL_18:
                vector_3 = vector_4;
                if (overlay_int_1fbc94) {
                    value_7 = 63;
                    if ((uint32)(overlay_int_1fbc94 - 1) < 0x3FuLL)
                        value_7 = (uint32)(overlay_int_1fbc94 - 1);
                    value_8 = 48 * value_7 + 48;
                    value_9 = 0;
                    while (*(uint64 *)((char *)&overlay_data_1fb090 + value_9) != arg_2) {
                        value_9 += 48;
                        if (value_8 == value_9) {
                            if ((uint32)overlay_int_1fbc94 > 0x3F)
                                return result;
                            goto LABEL_25;
                        }
                    }
                    return result;
                }
            LABEL_25:
                value_10 = atomic_fetch_add(&overlay_int_1fbc94, 1u);
                if (value_10 > 0x3F)
                    return result;
                value_6 = 48LL * value_10;
                *(Vec128 *)((char *)&overlay_data_1fb090 + value_6 + 28) = si128;
            LABEL_27:
                mm_storel_ps((double *)((char *)&overlay_data_1fb090 + value_6 + 20), vector_3);
                *(uint32 *)((char *)&overlay_data_1fb090 + value_6 + 16) = arg_4;
                *(uint64 *)((char *)&overlay_data_1fb090 + value_6 + 8) = result;
                *(uint64 *)((char *)&overlay_data_1fb090 + value_6) = arg_2;
                *(uint32 *)((char *)&overlay_data_1fb090 + value_6 + 44) = 1;
                return result;
            }
        } else {
            atomic_increment((uint32 *)&overlay_block_1fb068 + 2);
        }
        result = value_1(arg_1, 0x7F76BAFA77B67264LL, arg_3, arg_4, *(double *)vector_4.m128_u64, *(double *)buffer_1[0].m128i_i64);
        si128 = mm_load_si128(buffer_1);
        goto LABEL_18;
    }
    result = value_1(arg_1, arg_2, arg_3, arg_4, *(double *)vector_4.m128_u64, *(double *)mm_load_si128(buffer_1).m128i_i64);
    if (!overlay_int_1fbc94) {
    LABEL_14:
        value_5 = atomic_fetch_add(&overlay_int_1fbc94, 1u);
        if (value_5 > 0x3F)
            return result;
        value_6 = 48LL * value_5;
        *(Vec128 *)((char *)&overlay_data_1fb090 + value_6 + 28) = buffer_1[0];
        vector_3 = vector_4;
        goto LABEL_27;
    }
    value_2 = 63;
    if ((uint32)(overlay_int_1fbc94 - 1) < 0x3FuLL)
        value_2 = (uint32)(overlay_int_1fbc94 - 1);
    value_3 = 48 * value_2 + 48;
    value_4 = 0;
    while (*(uint64 *)((char *)&overlay_data_1fb090 + value_4) != arg_2) {
        value_4 += 48;
        if (value_3 == value_4) {
            if ((uint32)overlay_int_1fbc94 > 0x3F)
                return result;
            goto LABEL_14;
        }
    }
    return result;
}

// Loads the pictures of wanted menu icons, logs their size and crop, and handles missing ones.
void process_wanted_icons(int arg_1) {
    int value_1, memcmp_2, value_12;
    uint32 value_2, value_11;
    int64 value_3, value_7, value_8, game_picture_handle_2, value_10;
    char value_4, value_5;
    bool game_picture_handle;
    int64 (*value_6)(uint64, uint64, int64, uint64);
    int64 (*value_9)(void);
    char *i;
    uint64 buffer_1[28];

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    if (!overlay_int_1fb040)
        return;
    value_12 = arg_1;
    value_1 = 64;
    if ((uint32)overlay_int_1fbc94 < 0x40)
        value_1 = overlay_int_1fbc94;
    value_11 = value_1;
    if (overlay_long_1fb028) {
        value_2 = overlay_int_1fbc90;
        do {
            if (value_2 >= value_11)
                break;
            if (!overlay_data_1fb090[12 * value_2 + 11])
                break;
            value_3 = 12LL * (uint32)overlay_int_1fbc90;
            buffer_1[26] = (uint32)(int)*(float *)&overlay_data_1fb090[value_3 + 5];
            buffer_1[27] = (uint32)(int)*(float *)&overlay_data_1fb090[value_3 + 6];
            measure_text_length_import();
            ((long (*)())overlay_long_1fb028)(buffer_1, 200);
            value_2 = ++overlay_int_1fbc90;
        } while (overlay_long_1fb028);
    }
    value_4 = value_12;
    if (!(uint8)value_12) {
        value_5 = overlay_int_1fb05c++;
        if ((value_5 & 0x1F) != 0)
            goto LABEL_26;
    }
    value_6 = (int64 (*)(uint64, uint64, int64, uint64))get_texture_lookup_function();
    if (!value_6)
        goto LABEL_16;
    game_picture_handle = 0;
    if ((uint64)block_1fb018 && DWORD2(block_1fb018)) {
        value_8 = value_6(block_1fb018, DWORD2(block_1fb018), value_7, 0);
        if (value_8) {
            game_picture_handle = resolve_game_picture_handle(value_8, 0x200u) != 0;
            goto LABEL_17;
        }
    LABEL_16:
        game_picture_handle = 0;
    }
LABEL_17:
    overlay_byte_1fb060 = game_picture_handle;
    if (value_4 && int_1fb000 == 1 && game_picture_handle) {
        set_blur_page_lost(block_1fb018, DWORD2(block_1fb018), 1u);
        value_9 = (int64 (*)(void))get_texture_lookup_function();
        if (value_9) {
            game_picture_handle_2 = 0;
            if ((uint64)block_1fb018 && DWORD2(block_1fb018)) {
                value_10 = value_9();
                if (value_10) {
                    game_picture_handle_2 = resolve_game_picture_handle(value_10, 0x200u);
                    if (game_picture_handle_2 == long_1fb080)
                        goto LABEL_39;
                LABEL_30:
                    memcpy_import();
                LABEL_31:
                    memcpy_import();
                    for (i = (char *)(game_picture_handle_2 & 0xFFFFFFFFFFFFFFC0LL); (uint64)i < game_picture_handle_2 + 0x40000; i += 64) {
                        mm_clflush(i);
                        if (long_1fbc98)
                            ((long (*)())long_1fbc98)(i);
                    }
                    mm_mfence();
                    long_1fb080 = game_picture_handle_2;
                    overlay_byte_1fb058 = 0;
                    byte_1fb061 = 1;
                    ++overlay_long_1fb078;
                    return;
                }
                game_picture_handle_2 = 0;
                if (long_1fb080)
                    goto LABEL_30;
            LABEL_39:
                memcmp_2 = memcmp();
                if (!memcmp_2 && !overlay_byte_1fb058)
                    return;
                if (!memcmp_2)
                    goto LABEL_31;
                goto LABEL_30;
            }
        } else {
            game_picture_handle_2 = 0;
        }
        if (long_1fb080)
            goto LABEL_30;
        goto LABEL_39;
    }
LABEL_26:
    if (byte_1fb061 == 1)
        release_icon_picture();
}

// Copies the counters of icon requests into the caller's record.
int64 get_icon_request_stats(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 16) = overlay_long_1fb078;
    *(uint128 *)arg_1 = overlay_block_1fb068;
    return result;
}

// Releases the icon resources and resets all of their globals.
int64 shutdown_icon_drawing(void) {
    if (long_1fb048 && overlay_long_1fb038)
        overlay_long_1fb038();
    long_1fb080 = 0;
    long_1fb050 = 0;
    long_1fb048 = 0;
    overlay_block_1fb008 = 0;
    overlay_int_1fb040 = 0;
    overlay_byte_1fb060 = 0;
    byte_1fb061 = 0;
    overlay_byte_1fb058 = 0;
    overlay_int_1fb05c = 0;
    memset();
    overlay_int_1fbc90 = 0;
    overlay_int_1fbc94 = 0;
    overlay_block_1fb068 = 0;
    overlay_long_1fb078 = 0;
    int_1fb000 = 0;
    return clear_all_icon_slots();
}

// Draws the queued 2D items of the mods and logs how many were used. Careful: this C does not know where the
// original gets edx, rdx from; the ELF uses the exact code.
int64 draw_overlay_2d_list(int64 arg_1, int64 arg_2) {
    int value_1, value_2;
    int own_texture_handle_3, own_texture_handle_4, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16, value_17;
    int64 own_texture_handle, own_texture_handle_2, value_3, value_4, value_5, value_6, result, own_texture_handle_5, own_texture_handle_6,
        own_texture_handle_7, own_texture_handle_8, own_texture_handle_9, own_texture_handle_10, own_texture_handle_11;
    int64 own_texture_handle_12, own_texture_handle_13, own_texture_handle_14, own_texture_handle_15, current_frame_value,
        own_texture_handle_17;
    int128 own_texture_handle_16;
    uint32 value_18;

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    if ((uint8)create_own_game_textures() && !overlay_byte_2056c0 && !is_game_texture_overlay_active()) {
        own_texture_handle_5 = get_own_texture_handle(0);
        own_texture_handle_6 = get_own_texture_handle(1);
        own_texture_handle_7 = get_own_texture_handle(2);
        own_texture_handle_8 = get_own_texture_handle(3);
        own_texture_handle_9 = get_own_texture_handle(4);
        own_texture_handle_10 = get_own_texture_handle(5);
        own_texture_handle_11 = get_own_texture_handle(6);
        own_texture_handle_12 = get_own_texture_handle(8);
        own_texture_handle_13 = get_own_texture_handle(9);
        own_texture_handle_14 = get_own_texture_handle(10);
        own_texture_handle_15 = get_own_texture_handle(11);
        own_texture_handle = get_own_texture_handle(7);
        release_all_blur_tiles();
        fill_soft_picture_texture();
        set_blip_cover_callback(&own_texture_handle_5);
        forward_blur_setup_copy(&own_texture_handle_5);
        set_soft_picture_source(own_texture_handle, value_1);
        *(uint64 *)&own_texture_handle_16 = 41955024;
        *((uint64 *)&own_texture_handle_16 + 1) = 41984640;
        set_menu_icon_interfaces(&own_texture_handle_16, own_texture_handle_9, value_11, write_log_line);
        own_texture_handle_2 = get_own_texture_handle(12);
        set_icon_dictionary(own_texture_handle_2, value_2);
        *(uint64 *)&own_texture_handle_16 = get_own_texture_handle(13);
        own_texture_handle_17 = get_own_texture_handle(14);
        value_18 = value_3;
        ((int64 (*)())create_overlay_picture_cache)(&own_texture_handle_16, (*(uint64 *)0xA7EA9C8), value_3, value_4, value_5, value_6,
                                                    own_texture_handle_5, value_7, own_texture_handle_6, value_8, own_texture_handle_7,
                                                    value_9, own_texture_handle_8, value_10);
        overlay_byte_2056c0 = 1;
    }
    draw_overlay_frame();
    get_atlas_upload_state(&own_texture_handle_16);
    result = value_18;
    if (value_18 != overlay_int_2056b4) {
        overlay_int_2056b4 = value_18;
        own_texture_handle_3 = overlay_int_2056b8;
        if ((uint32)own_texture_handle_16 > overlay_int_2056b8)
            own_texture_handle_3 = own_texture_handle_16;
        overlay_int_2056b8 = own_texture_handle_3;
        own_texture_handle_4 = overlay_int_2056bc;
        if ((uint32)own_texture_handle_17 > overlay_int_2056bc)
            own_texture_handle_4 = own_texture_handle_17;
        overlay_int_2056bc = own_texture_handle_4;
        result = (uint32)__ROR4__(-1775253149 * value_18, 3);
        if ((uint32)result <= 0x6D3A06) {
            current_frame_value = get_current_frame_value();
            measure_text_length_import();
            result = write_log_line(&own_texture_handle_5);
            overlay_int_2056bc = 0;
            overlay_int_2056b8 = 0;
        }
    }
    return result;
}

// Allocates the picture cache once and stores the two source descriptions.
int64 create_overlay_picture_cache(int128 *pointer_1, int64 (*pointer_2)(char *)) {
    int64 result;

    if (!long_205fe0) {
        overlay_long_205fe8 = (int64)pointer_2;
        result = pointer_2((char *)0x27FFALL + 6);
        long_205fe0 = result;
        block_205ff0[0] = *pointer_1;
        overlay_block_206210 = pointer_1[1];
    }
    return result;
}

// Returns true when the picture cache memory exists.
bool has_overlay_picture_cache(void) {
    return long_205fe0 != 0;
}

// Advances the cache frame counter and resets the per-frame upload budget. Careful: this C does not know where
// the original gets xmm0_8 from; the ELF uses the exact code.
double begin_overlay_picture_frame(int64 arg_1) {
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    ++long_206430;
    long_206438 = arg_1;
    overlay_int_206440 = 48;
    return result;
}

// Finds or creates a cached picture for a key, uploads it and fills the draw record.
char draw_cached_picture(int128 *pointer_1, uint8 (*pointer_2)(uint64, int64, int64), uint32 arg_1, int64 arg_2, double amount_1) {
    int64 value_1, value_3, value_4, value_5, value_7, value_8, value_9, value_11, value_15, value_16;
    uint16 value_2;
    int value_6, value_10, value_12, value_13, value_17;
    uint32 value_14;
    char result;
    int128 wide_1, wide_2;
    int16 value_18;
    int16 *picture_cache_slot;
    int16 *picture_cache_slot_2;
    uint8 buffer_1[24];

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    if (!long_205fe0)
        return 0;
    picture_cache_slot = find_picture_cache_slot(pointer_1);
    if (!*picture_cache_slot || (value_1 = 80LL * *picture_cache_slot, long_205fe0 + value_1 == 80) ||
        int_208488 != *(char *)(value_1 + long_205fe0 - 36) && *(uint64 *)(value_1 + long_205fe0 - 24) + 4LL <= (uint64)long_206430) {
        value_2 = *((uint16 *)pointer_1 + 14);
        if (value_2) {
            if (value_2 <= 0x400u && (uint16)(*((uint16 *)pointer_1 + 15) - 1025) >= 0xFC00u &&
                ((uint8 (*)(uint64, int128 *, uint64, double))pointer_2)(arg_1, pointer_1, 0, amount_1)) {
                if (overlay_long_208480) {
                LABEL_13:
                    if (allocate_cache_picture_space(pointer_1, &value_17, value_3, value_4) &&
                        pointer_2(arg_1, pointer_1, overlay_long_208480)) {
                        picture_cache_slot_2 = find_picture_cache_slot(pointer_1);
                        LOW16(value_6) = *picture_cache_slot_2;
                        if (!*picture_cache_slot_2) {
                            value_6 = int_206470 + 1;
                            int_206470 = value_6;
                            *picture_cache_slot_2 = value_6;
                        }
                        *(uint64 *)buffer_1 = *((uint64 *)pointer_1 + 4);
                        wide_2 = pointer_1[1];
                        wide_1 = *pointer_1;
                        *(uint16 *)&buffer_1[12] = value_18;
                        *(uint32 *)&buffer_1[8] = value_17;
                        *(uint32 *)&buffer_1[14] = value_17;
                        *(uint16 *)&buffer_1[18] = value_18;
                        value_7 = long_206430;
                        value_8 = long_205fe0;
                        value_9 = 80LL * (int16)value_6;
                        *(uint128 *)(long_205fe0 + value_9 - 48) = *(uint128 *)buffer_1;
                        *(uint128 *)(value_8 + value_9 - 64) = wide_2;
                        *(uint128 *)(value_8 + value_9 - 80) = wide_1;
                        *(uint64 *)(value_8 + value_9 - 32) = *(uint64 *)&buffer_1[16];
                        *(uint64 *)(value_8 + value_9 - 24) = value_7;
                        amount_1 = 0.0;
                        *(uint128 *)(value_8 + value_9 - 16) = 0;
                        value_10 = *((uint32 *)pointer_1 + 8);
                        if ((uint32) * ((uint16 *)pointer_1 + 15) + 2 * value_10 + 3 >= 4) {
                            value_11 = value_8 + value_9 - 80;
                            value_12 = 2 * value_10;
                            value_13 = 0;
                            value_14 = 0;
                            do {
                                upload_picture_rows(value_11, value_14++,
                                                    overlay_long_208480 +
                                                        value_13 * ((value_12 + (uint32) * ((uint16 *)pointer_1 + 14) + 3) >> 2));
                                value_12 = 2 * *((uint32 *)pointer_1 + 8);
                                value_13 += 16;
                            } while (value_14 < ((uint32) * ((uint16 *)pointer_1 + 15) + value_12 + 3) >> 2);
                        }
                        mm_mfence();
                        *(uint64 *)&overlay_block_206448 = overlay_block_206448 + 1;
                    }
                    goto LABEL_21;
                }
                value_5 = ((long (*)())overlay_long_205fe8)((char *)0x10201ELL + 2);
                if (value_5) {
                    value_4 = value_5 + (-(int)value_5 & 0xF);
                    overlay_long_208480 = value_4;
                    goto LABEL_13;
                }
            }
        }
    }
LABEL_21:
    value_15 = *find_picture_cache_slot(pointer_1);
    result = 0;
    if (value_15) {
        value_16 = 80 * value_15;
        if (long_205fe0 + value_16 != 80) {
            if (int_208488 == *(char *)(value_16 + long_205fe0 - 36) ||
                *(uint64 *)(value_16 + long_205fe0 - 24) + 4LL > (uint64)long_206430) {
                fill_cached_picture_quad(long_205fe0 + value_16 - 80, arg_2, value_16, amount_1);
                return 1;
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Marks a cache entry used and computes its texture coordinates for drawing.
int64 fill_cached_picture_quad(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    int64 value_1, value_3, value_5, result, value_10;
    uint64 value_2, value_9;
    int value_4, value_8, value_11;
    uint32 value_6, value_7;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    Vec128 si128;
    uint8 buffer_1[4120];

    value_1 = arg_2;
    value_2 = long_206430;
    AT(uint64, arg_1, 56) = long_206430;
    value_3 = AT(char, arg_1, 44);
    *((uint64 *)&block_205ff0[34 * value_3 + 33] + 1) = value_2;
    if (int_208488 != (uint32)value_3 && overlay_int_206440 > 0) {
        --overlay_int_206440;
        if (allocate_cache_picture_space(arg_1, &value_11, 544 * value_3, value_2)) {
            value_10 = arg_2;
            AT(uint16, arg_1, 50) = AT(uint16, arg_1, 44);
            AT(uint32, arg_1, 46) = AT(uint32, arg_1, 40);
            AT(uint32, arg_1, 40) = value_11;
            AT(uint64, arg_1, 72) = long_206430 + 2;
            value_4 = AT(uint32, arg_1, 32);
            if ((uint32)AT(uint16, arg_1, 30) + 2 * value_4 + 3 >= 4) {
                value_7 = 0;
                do {
                    if ((uint32)AT(uint16, arg_1, 28) + 2 * value_4 + 3 >= 4) {
                        value_8 = 0;
                        value_9 = 0;
                        do {
                            memcpy_import();
                            ++value_9;
                            value_8 += 16;
                        } while (value_9 < ((uint32)AT(uint16, arg_1, 28) + 2 * AT(uint32, arg_1, 32) + 3) >> 2);
                    }
                    upload_picture_rows(arg_1, value_7++, buffer_1);
                    value_4 = AT(uint32, arg_1, 32);
                } while (value_7 < ((uint32)AT(uint16, arg_1, 30) + 2 * value_4 + 3) >> 2);
            }
            mm_mfence();
            ++*((uint64 *)&overlay_block_206448 + 1);
            value_1 = value_10;
        }
        value_2 = long_206430;
    }
    value_5 = arg_1 + 40;
    if (AT(uint64, arg_1, 72) > value_2)
        value_5 = arg_1 + 46;
    result = 34LL * AT(char, value_5, 4);
    *((uint64 *)&block_205ff0[result + 33] + 1) = value_2;
    value_6 = AT(uint32, arg_1, 32);
    if (value_6)
        vector_1 = AS(Vec128, 0);
    else
        vector_1 = (Vec128)(uint32)int_16c700;
    si128 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16be70);
    vector_2 = mm_cvtpd_ps(
        mm_sub_pd((Vec128)mm_or_si128(mm_unpacklo_epi32(mm_add_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_6), 80),
                                                                     mm_unpacklo_epi16(mm_cvtsi32_si128(*(uint32 *)value_5), (Vec128)0LL)),
                                                        (Vec128)0LL),
                                      (Vec128)si128),
                  si128));
    vector_3 = mm_add_ps(mm_cvtepi32_ps(mm_unpacklo_epi16(mm_cvtsi32_si128(AT(uint32, arg_1, 28)), (Vec128)0LL)), vector_2);
    *(uint128 *)value_1 = block_205ff0[result];
    vector_4 = mm_shuffle_ps(vector_1, vector_1, 0);
    vector_5 = mm_sub_ps(mm_movelh_ps(vector_3, vector_3), vector_4);
    vector_5.m128_u64[0] = mm_add_ps(vector_2, vector_4).m128_u64[0];
    AT(Vec128, value_1, 16) = mm_mul_ps(vector_5, (Vec128)overlay_block_16be80);
    AT(uint128, value_1, 32) = block_16b1a0;
    AT(uint32, value_1, 48) = 1065353216;
    return result * 16;
}

// Creates a cache entry for a picture of valid size if it has none.
char reserve_cached_picture(int128 *pointer_1) {
    uint16 value_1;
    uint32 value_2;
    char result;
    int64 value_3, value_4, value_5, value_7, value_8, value_9;
    int value_6, value_10;
    int128 wide_1, wide_2;
    int16 value_11;
    int16 *picture_cache_slot;
    int16 *picture_cache_slot_2;
    uint8 buffer_1[24];

    if (!long_205fe0)
        return 0;
    value_1 = *((uint16 *)pointer_1 + 14);
    if (!value_1)
        return 0;
    value_2 = value_1;
    result = 0;
    if (value_2 <= 0x400 && (uint16)(*((uint16 *)pointer_1 + 15) - 1025) >= 0xFC00u) {
        picture_cache_slot = find_picture_cache_slot(pointer_1);
        value_4 = *picture_cache_slot;
        if (*picture_cache_slot) {
            value_4 *= 80;
            value_3 = long_205fe0 + value_4 - 80;
            if (long_205fe0 + value_4 != 80) {
                value_5 = value_4 + long_205fe0;
                value_4 = (uint32) * (char *)(value_4 + long_205fe0 - 36);
                if (int_208488 == (uint32)value_4 || *(uint64 *)(value_5 - 24) + 4LL > (uint64)long_206430)
                    return 0;
            }
        }
        if (!allocate_cache_picture_space(pointer_1, &value_10, value_3, value_4)) {
            return 0;
        } else {
            picture_cache_slot_2 = find_picture_cache_slot(pointer_1);
            LOW16(value_6) = *picture_cache_slot_2;
            if (!*picture_cache_slot_2) {
                value_6 = int_206470 + 1;
                int_206470 = value_6;
                *picture_cache_slot_2 = value_6;
            }
            *(uint64 *)buffer_1 = *((uint64 *)pointer_1 + 4);
            wide_2 = pointer_1[1];
            wide_1 = *pointer_1;
            *(uint16 *)&buffer_1[12] = value_11;
            *(uint32 *)&buffer_1[8] = value_10;
            *(uint32 *)&buffer_1[14] = value_10;
            *(uint16 *)&buffer_1[18] = value_11;
            value_7 = long_206430;
            value_8 = long_205fe0;
            value_9 = 80LL * (int16)value_6;
            *(uint128 *)(long_205fe0 + value_9 - 48) = *(uint128 *)buffer_1;
            *(uint128 *)(value_8 + value_9 - 64) = wide_2;
            *(uint128 *)(value_8 + value_9 - 80) = wide_1;
            *(uint64 *)(value_8 + value_9 - 32) = *(uint64 *)&buffer_1[16];
            *(uint64 *)(value_8 + value_9 - 24) = value_7;
            *(uint64 *)(value_8 + value_9 - 16) = -1;
            *(uint64 *)(value_8 + value_9 - 8) = 0;
            return 1;
        }
    }
    return result;
}

// Extends the lifetime of a cached picture so that it is not evicted.
int16 *touch_cached_picture(int64 arg_1) {
    int64 value_1, value_2;
    int16 *result;

    mm_mfence();
    result = find_picture_cache_slot(arg_1);
    value_1 = *result;
    if (*result) {
        result = (int16 *)long_205fe0;
        value_2 = 80 * value_1;
        if (long_205fe0 + value_2 != 80) {
            result = (int16 *)(value_2 + long_205fe0);
            if (int_208488 == *(char *)(value_2 + long_205fe0 - 36) || *((uint64 *)result - 3) + 4LL > (uint64)long_206430) {
                *((uint64 *)result - 2) = long_206430 + 2;
                *(uint64 *)&overlay_block_206448 = overlay_block_206448 + 1;
            }
        }
    }
    return result;
}

// Draws a picture only if it is already in the cache. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
char draw_existing_cached_picture(int64 arg_1, int64 arg_2) {
    double amount_1;
    int64 value_1, value_2, value_3, value_4, value_5, value_6;
    char result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (!long_205fe0)
        return 0;
    value_1 = *find_picture_cache_slot(arg_1);
    result = 0;
    if (value_1) {
        value_2 = 80 * value_1;
        value_3 = long_205fe0 + value_2 - 80;
        if (long_205fe0 + value_2 != 80) {
            value_4 = value_2 + long_205fe0;
            value_5 = (uint32) * (char *)(value_2 + long_205fe0 - 36);
            value_6 = long_206430;
            if (int_208488 == (uint32)value_5 || *(uint64 *)(value_4 - 24) + 4LL > (uint64)long_206430) {
                if (*(uint64 *)(value_4 - 16) <= (uint64)long_206430) {
                    fill_cached_picture_quad(value_3, arg_2, value_5, amount_1);
                    return 2;
                } else {
                    *(uint64 *)(value_4 - 24) = long_206430;
                    *((uint64 *)&block_205ff0[34 * (int)value_5 + 33] + 1) = value_6;
                    return 1;
                }
            } else {
                return 0;
            }
        }
    }
    return result;
}

// Averages the color of a region of a source picture and returns it.
char sample_cached_picture_color(int64 *pointer_1, int64 arg_1, int arg_2, int *pointer_2, int *pointer_3, uint32 *pointer_4) {
    int64 value_1, value_8, value_13, value_25, value_28, value_35, value_40, value_41, value_42, value_43, value_44, value_45, value_46;
    int value_2, value_4, value_5, value_6, value_7, value_9, value_10, value_12, value_14, value_15, value_17, value_19, value_21,
        value_22;
    int value_23, value_26, value_27, value_29, value_30, value_31, value_47, value_48, value_49, value_56, value_57, value_58;
    char result;
    Vec128 vector_1, vector_2, vector_3;
    Vec128 vector_4, vector_5;
    uint32 value_3, value_11, value_16, value_24, value_32, value_33, value_34, value_36, value_37, value_38, value_39, value_50, value_51,
        value_52;
    uint32 value_53, value_54, value_55;
    bool value_18, value_20;
    int128 *pointer_5;
    int *pointer_6;
    int *pointer_7;
    uint32 buffer_1[16];
    uint32 *pointer_8;
    int128 *pointer_9;

    value_1 = *pointer_1;
    value_2 = *((uint32 *)pointer_1 + 2);
    if (overlay_long_206000 && (uint64)block_205ff0 == value_1 && DWORD2(block_205ff0) == value_2) {
        pointer_5 = &block_205ff0;
    } else {
        result = 0;
        if (!overlay_long_206220 || (uint64)overlay_block_206210 != value_1 || DWORD2(overlay_block_206210) != value_2)
            return result;
        pointer_5 = &overlay_block_206210;
    }
    pointer_9 = pointer_5;
    vector_1 = (Vec128) * ((uint32 *)pointer_1 + 5);
    vector_2 = (Vec128)overlay_block_16bd20;
    vector_3 = (Vec128)overlay_block_16b560;
    vector_4 =
        mm_cvttps_epi32(mm_add_ps(mm_mul_ps(mm_shuffle_ps(mm_movelh_ps((Vec128) * ((uint32 *)pointer_1 + 4), AT(Vec128, pointer_1, 3)),
                                                          AT(Vec128, pointer_1, 3), 226),
                                            (Vec128)overlay_block_16bd20),
                                  (Vec128)overlay_block_16b560));
    value_3 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_4, 85));
    value_45 = value_3;
    *pointer_2 = mm_cvtsi128_si32(vector_4) - value_3;
    vector_5 = mm_cvttps_epi32(mm_add_ps(
        mm_mul_ps(mm_shuffle_ps(mm_movelh_ps(vector_1, *(Vec128 *)((char *)pointer_1 + 28)), *(Vec128 *)((char *)pointer_1 + 28), 226),
                  vector_2),
        vector_3));
    value_4 = mm_cvtsi128_si32(vector_5);
    value_5 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_5, 85));
    value_6 = value_4 - value_5;
    *pointer_3 = value_4 - value_5;
    value_7 = *pointer_2;
    result = 0;
    if (*pointer_2 > 0 && value_6 > 0 && value_7 * value_6 <= arg_2) {
        value_8 = (uint32)(value_5 / 4);
        value_9 = value_4 - 1;
        value_10 = value_4 + 2;
        if (value_9 >= 0)
            value_10 = value_9;
        value_11 = 0xFFFFFF;
        if ((int)value_8 <= value_10 >> 2) {
            value_12 = value_5 - 1;
            value_13 = (uint32)((int)value_45 / 4);
            value_14 = value_45 - 1;
            value_44 = 0;
            value_54 = 255;
            value_52 = 255;
            value_51 = 255;
            value_53 = 0;
            value_55 = 0;
            value_57 = 0;
            value_58 = 0;
            value_15 = 0;
            value_16 = 0;
            pointer_8 = pointer_4;
            value_42 = (uint32)value_5;
            value_43 = (uint32)(value_5 - 1);
            value_50 = (int)value_45 / 4;
            value_46 = (uint32)(value_45 - 1);
            do {
                value_19 = value_14;
                value_20 = value_7 + value_14 < 0;
                value_21 = value_7 + value_14;
                value_22 = value_19 + value_7 + 3;
                if (!value_20)
                    value_22 = value_21;
                if ((int)value_13 <= value_22 >> 2) {
                    value_48 = ((value_8 & 8) << 7) | ((value_8 & 4) << 6) | (16 * (uint8)value_8) & 0x30;
                    value_49 = ((uint32)0xFFFDELL + 2) & (2 * value_8);
                    value_41 = value_8;
                    value_56 = 4 * value_8 - value_5;
                LABEL_28:
                    value_47 = value_15;
                    pointer_6 = pointer_3;
                    value_24 = value_16;
                    value_25 = arg_1;
                    pointer_7 = pointer_2;
                    decode_bc_alpha_weighted_block(*((uint64 *)pointer_9 + 2) + (((value_13 & 8) << 8) | value_48 | ((value_13 & 4) << 7) |
                                                                                 (uint8)((uint8)value_13 << 6) |
                                                                                 ((value_49 + ((uint32)value_13 >> 4)) << 12)),
                                                   (int64)buffer_1);
                    pointer_2 = pointer_7;
                    arg_1 = value_25;
                    value_16 = value_24;
                    value_15 = value_47;
                    pointer_3 = pointer_6;
                    value_26 = value_56;
                    value_40 = value_13;
                    value_27 = 4 * value_13 - value_45;
                    value_28 = 0;
                    value_29 = value_58;
                    while (1) {
                        value_30 = value_27 + (value_28 & 3);
                        if (value_30 >= 0) {
                            value_31 = value_26 + ((uint32)value_28 >> 2);
                            if (value_31 >= 0 && value_30 < *pointer_2 && value_31 < *pointer_3) {
                                value_32 = buffer_1[value_28];
                                value_33 = HIGH8(value_32);
                                *(uint8 *)(arg_1 + value_30 + value_31 * *pointer_2) = HIGH8(value_32);
                                if (value_32 >= 0x40000000) {
                                    value_34 = value_51;
                                    if (BYTE2(value_32) < value_51)
                                        value_34 = BYTE2(value_32);
                                    value_35 = value_44;
                                    if (BYTE2(value_32) > (uint32)value_44)
                                        value_35 = BYTE2(value_32);
                                    value_44 = value_35;
                                    value_51 = value_34;
                                    if ((uint32)value_35 - value_34 > 0x20)
                                        return 0;
                                    value_36 = value_52;
                                    if (BYTE1(value_32) < value_52)
                                        value_36 = BYTE1(value_32);
                                    value_37 = value_53;
                                    if (BYTE1(value_32) > value_53)
                                        value_37 = BYTE1(value_32);
                                    value_53 = value_37;
                                    value_52 = value_36;
                                    if (value_37 - value_36 > 0x20)
                                        return 0;
                                    value_38 = value_54;
                                    if ((uint8)value_32 < value_54)
                                        value_38 = (uint8)value_32;
                                    value_39 = value_55;
                                    if ((uint8)value_32 > value_55)
                                        value_39 = (uint8)value_32;
                                    value_55 = value_39;
                                    value_54 = value_38;
                                    if (value_39 - value_38 > 0x20)
                                        return 0;
                                    value_16 += value_33;
                                    value_57 += value_33 * BYTE2(value_32);
                                    value_29 += value_33 * BYTE1(value_32);
                                    value_15 += value_33 * (uint8)value_32;
                                    value_26 = value_56;
                                }
                            }
                        }
                        if (++value_28 == 16) {
                            value_58 = value_29;
                            value_7 = *pointer_2;
                            value_23 = value_46 + *pointer_2 + 3;
                            if (*pointer_2 + (int)value_46 >= 0)
                                value_23 = *pointer_2 + value_46;
                            value_13 = (uint32)(value_40 + 1);
                            if ((int)value_40 >= value_23 >> 2) {
                                value_6 = *pointer_3;
                                pointer_4 = pointer_8;
                                value_5 = value_42;
                                LOW32(value_8) = value_41;
                                value_12 = value_43;
                                value_13 = value_50;
                                break;
                            }
                            goto LABEL_28;
                        }
                    }
                }
                value_17 = value_12 + value_6 + 3;
                if (value_6 + value_12 >= 0)
                    value_17 = value_6 + value_12;
                value_18 = (int)value_8 < value_17 >> 2;
                value_8 = (uint32)(value_8 + 1);
                value_14 = value_46;
            } while (value_18);
            value_11 = 0xFFFFFF;
            if (value_16)
                value_11 = ((((value_16 >> 1) + value_57) / value_16) << 16) | ((((value_16 >> 1) + value_58) / value_16) << 8) |
                           (((value_16 >> 1) + value_15) / value_16);
        }
        *pointer_4 = value_11;
        return 1;
    }
    return result;
}

// Copies the picture cache counters into the caller's record.
int64 get_picture_cache_stats(int64 arg_1) {
    int64 result;

    result = arg_1;
    LOW32(overlay_long_206468) = int_206470;
    AT(uint128, arg_1, 16) = block_206458;
    *(uint128 *)arg_1 = overlay_block_206448;
    AT(uint64, arg_1, 32) = overlay_long_206468;
    return result;
}

// Clears all globals of the picture cache.
int64 reset_overlay_picture_cache(void) {
    int64 result;

    memset();
    result = memset();
    long_205fe0 = 0;
    overlay_long_208480 = 0;
    overlay_long_205fe8 = 0;
    long_206438 = 0;
    overlay_int_206440 = 0;
    int_208488 = 0;
    int_206470 = 0;
    long_206430 = 0;
    overlay_block_206448 = 0;
    block_206458 = 0;
    overlay_long_206468 = 0;
    return result;
}

// Hashes a picture key and returns its slot in a 4096-entry table.
int16 *find_picture_cache_slot(int64 arg_1) {
    uint32 value_1, value_2, value_3;
    int64 i;
    int value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13;

    memcpy_import();
    value_1 = 16777619 *
              ((16777619 *
                ((16777619 *
                  ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                 value_7 ^
                 ((16777619 *
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                    ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                  15))) ^
               value_8 ^
               ((16777619 *
                 ((16777619 *
                   ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                    ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) ^
                  value_7 ^
                  ((16777619 *
                    ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) ^ value_6 ^
                     ((16777619 * ((16777619 * (value_4 ^ 0x811C9DC5)) ^ value_5 ^ ((16777619 * (value_4 ^ 0x811C9DC5)) >> 15))) >> 15))) >>
                   15))) >>
                15));
    value_2 = 16777619 * ((16777619 * ((16777619 * (value_1 ^ value_9 ^ (value_1 >> 15))) ^ value_10 ^
                                       ((16777619 * (value_1 ^ value_9 ^ (value_1 >> 15))) >> 15))) ^
                          value_11 ^
                          ((16777619 * ((16777619 * (value_1 ^ value_9 ^ (value_1 >> 15))) ^ value_10 ^
                                        ((16777619 * (value_1 ^ value_9 ^ (value_1 >> 15))) >> 15))) >>
                           15));
    value_3 = (16777619 * (value_2 ^ value_12 ^ (value_2 >> 15))) ^ value_13 ^ ((16777619 * (value_2 ^ value_12 ^ (value_2 >> 15))) >> 15);
    for (i = ((uint16)(403 * value_3) ^ (uint16)((16777619 * value_3) >> 15)) & 0xFFF; data_206480[i] && (uint32)memcmp();
         i = ((uint16)i + 1) & 0xFFF) {
        ;
    }
    return &data_206480[i];
}

// Clips a line given by screen coordinates and turns it into a drawable quad.
double draw_overlay_line(uint32 arg_1, uint32 arg_2, char arg_3, float amount_1, float amount_2, float amount_3, float amount_4,
                         float amount_5, float amount_6) {
    int64 screen_size, value_4, value_6, fmaxf_3, value_10, value_11, value_12, screen_size_2;
    float amount_7, fminf_2, amount_8, amount_9, fmaxf_2, fminf_3, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        fmaxf_4;
    int value_1, value_2, value_3;
    int value_5;
    uint32 value_7, value_8, value_9, value_13, value_14;
    double result;
    char value_15;
    float buffer_1[5];

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    value_11 = 0;
    if (amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_1 && amount_2 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_2 && amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_3 &&
        amount_4 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_4 && amount_5 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_5 && amount_6 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_6 && amount_3 > 0.0 &&
        amount_4 > 0.0) {
        amount_14 = amount_6;
        fmaxf_4 = amount_5;
        amount_15 = amount_3;
        amount_11 = amount_4;
        amount_12 = amount_2;
        amount_13 = amount_1;
        screen_size = get_screen_size();
        amount_7 = (float)HIGH_INT32(screen_size);
        fminf_2 = amount_4 * (float)HIGH_INT32(screen_size);
        buffer_1[0] = amount_13 * (float)(int)screen_size;
        buffer_1[1] = amount_2 * (float)HIGH_INT32(screen_size);
        amount_8 = amount_3 * (float)(int)screen_size;
        if (!arg_3)
            amount_8 = amount_4 * (float)HIGH_INT32(screen_size);
        buffer_1[2] = amount_8;
        amount_9 = amount_4 * (float)HIGH_INT32(screen_size);
        if (!arg_3)
            amount_9 = amount_3 * (float)(int)screen_size;
        buffer_1[3] = amount_9;
        fmaxf_2 = amount_14 * amount_7;
        amount_10 = amount_14 * amount_7;
        value_13 = arg_1;
        value_14 = arg_2;
        value_15 = arg_3;
        screen_size_2 = screen_size;
        fminf_3 = AS(float, fminf(fmaxf(AS(vec_f4, fmaxf_4), AS(vec_f4, 0.0)) * amount_7,
                                  fminf(AS(vec_f4, amount_3 * (float)(int)screen_size), AS(vec_f4, fminf_2)) * *(float *)&int_16c700));
        buffer_1[4] = fminf_3;
        if ((float)(amount_14 * amount_7) > 0.0 && *(float *)&int_16c594 > fmaxf_2) {
            amount_10 = 1.0;
            fmaxf_2 = *(float *)&int_16c594;
        }
        value_1 = 0;
        if ((uint8)arg_2 - (uint8)arg_1 > 0)
            value_1 = (uint8)arg_2 - (uint8)arg_1;
        if ((uint8)arg_1 - (uint8)arg_2 > 0)
            value_1 = (uint8)arg_1 - (uint8)arg_2;
        value_2 = BYTE1(arg_2) - BYTE1(arg_1);
        if (value_1 > value_2)
            value_2 = value_1;
        if (BYTE1(arg_1) - BYTE1(arg_2) > value_1)
            value_2 = BYTE1(arg_1) - BYTE1(arg_2);
        value_3 = BYTE2(arg_1) - BYTE2(arg_2);
        value_4 = BYTE2(arg_2) - (uint32)BYTE2(arg_1);
        if (value_2 > (int)value_4)
            value_4 = (uint32)value_2;
        if (value_3 > value_2)
            value_4 = (uint32)value_3;
        value_5 = HIGH8(arg_2) - HIGH8(arg_1);
        if ((int)value_4 > value_5)
            value_5 = value_4;
        if ((int)(HIGH8(arg_1) - HIGH8(arg_2)) > (int)value_4)
            value_5 = HIGH8(arg_1) - HIGH8(arg_2);
        value_6 = (uint32)(value_5 + 3);
        if ((value_5 & 0x8000u) == 0)
            value_6 = (uint32)value_5;
        value_7 = 1;
        if (value_5 >= 4) {
            value_7 = 24;
            if ((uint32)value_5 <= 0x63) {
                value_8 = (uint32)(int16)value_6 >> 2;
                value_6 = 6;
                if ((int16)value_8 >= 7)
                    value_6 = value_8;
                value_7 = (uint16)value_6;
            }
        }
        HIGH32(fmaxf_3) = 0;
        *(float *)&fmaxf_3 = AS(float, fmaxf(AS(vec_f4, fminf_3), fmaxf(AS(vec_f4, fmaxf_2), AS(vec_f4, 0.0))));
        if (*(float *)&fmaxf_3 > 0.0 && ((value_9 = 1, fminf_3 <= 0.0) || (value_9 = 8, *(float *)&int_16c5f8 <= *(float *)&fmaxf_3) ||
                                         (value_9 = (int)(float)(*(float *)&int_16c594 + *(float *)&fmaxf_3)) != 0)) {
            amount_15 = *(float *)&fmaxf_3;
            fmaxf_4 = amount_8;
            ((void (*)())emit_clipped_line_quad)(buffer_1, value_9, value_4, value_6, 0.0);
            amount_14 = fmaxf_4 - amount_15;
            ((void (*)())emit_clipped_line_quad)(buffer_1, value_7, value_10, value_11, AS_DOUBLE((uint64)LOW32(amount_15)));
            *(uint64 *)&amount_1 = LOW32(amount_14);
            value_12 = value_9;
        } else {
            *(uint64 *)&amount_1 = fmaxf_3;
            value_12 = value_7;
        }
        ((void (*)())emit_clipped_line_quad)(buffer_1, value_12, value_4, value_6, *(double *)&amount_1);
    }
    *(float *)&result = amount_1;
    return result;
}

// Computes the corners and texture coordinates of a clipped quad.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/overlay.s.
void emit_clipped_line_quad(int64 arg_1, int arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_8, vector_9, vector_10, vector_11;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, fmaxf_2, amount_9, fminf_2, amount_10, amount_11,
        amount_12;
    float amount_13, amount_14, fmaxf_3, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23,
        amount_24, amount_25;
    float amount_26;
    char value_1;
    bool value_2;
    int value_3, value_8;
    uint32 value_4, value_5, value_6;
    Vec128 vector_7;
    int64 value_7;

    if (vector_1.m128_f32[0] < vector_2.m128_f32[0]) {
        amount_1 = AT(float, arg_1, 20);
        value_1 = 1;
        value_2 = 1;
        if (amount_1 > 0.0) {
            amount_2 = amount_1 + amount_1;
            if (amount_2 < AT(float, arg_1, 12))
                value_2 = amount_2 >= AT(float, arg_1, 8);
        }
        vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_1.m128_f32[0];
        vector_3.m128_f32[0] = (float)arg_2;
        vector_4 = mm_shuffle_ps(vector_2, vector_2, 0);
        vector_5 = mm_shuffle_ps(vector_3, vector_3, 0);
        vector_6 = mm_shuffle_ps(vector_1, vector_1, 0);
        value_3 = 0;
        amount_3 = *(float *)&int_16c700;
        vector_9 = vector_4;
        vector_10 = vector_6;
        vector_11 = vector_5;
        while (1) {
            value_8 = value_3;
            if (arg_2 > 0)
                break;
        LABEL_6:
            value_3 = value_8;
            value_1 = 0;
            LOW8(value_3) = 1;
            if (((value_2 | (uint8)value_8) & 1) != 0)
                return;
        }
        value_4 = 0;
        while (1) {
            vector_7 = mm_cvtsi32_si128(value_4++);
            vector_8 = mm_add_ps(
                mm_div_ps(mm_mul_ps(mm_cvtepi32_ps(mm_unpacklo_epi32(vector_7, mm_cvtsi32_si128(value_4))), vector_4), vector_5), vector_6);
            amount_8 = mm_shuffle_ps(vector_8, vector_8, 85).m128_f32[0];
            fmaxf_2 = (float)(vector_8.m128_f32[0] + amount_8) * amount_3;
            amount_9 = AT(float, arg_1, 16);
            fminf_2 = fminf(fmaxf_2, AT(float, arg_1, 8) - fmaxf_2);
            amount_10 = 0.0;
            if (fminf_2 < amount_9)
                amount_10 =
                    amount_9 -
                    fsqrt(fmaxf(0.0, (float)(amount_9 * amount_9) - (float)((float)(amount_9 - fminf_2) * (float)(amount_9 - fminf_2))));
            value_5 = AT(uint32, arg_1, 24);
            value_6 = AT(uint32, arg_1, 28);
            amount_11 = fmaxf_2 / AT(float, arg_1, 8);
            value_7 =
                ((int)(float)((float)((float)((float)((float)BYTE1(value_6) - (float)BYTE1(value_5)) * amount_11) + (float)BYTE1(value_5)) +
                              amount_3)
                 << 8) |
                ((int)(float)((float)((float)((float)((float)BYTE2(value_6) - (float)BYTE2(value_5)) * amount_11) + (float)BYTE2(value_5)) +
                              amount_3)
                 << 16) |
                (int)(float)((float)((float)((float)((float)(uint8)value_6 - (float)(uint8)value_5) * amount_11) + (float)(uint8)value_5) +
                             amount_3) |
                (uint32)((int)(float)((float)((float)((float)((float)HIGH8(value_6) - (float)HIGH8(value_5)) * amount_11) +
                                              (float)HIGH8(value_5)) +
                                      amount_3)
                         << 24);
            if (value_2)
                break;
            amount_12 = AT(float, arg_1, 20);
            if (amount_12 > fminf_2)
                break;
            amount_14 = 0.0;
            fmaxf_3 = fmaxf(0.0, amount_9 - amount_12);
            amount_15 = fminf_2 - amount_12;
            if (amount_15 < fmaxf_3)
                amount_14 =
                    fmaxf_3 -
                    fsqrt(fmaxf(0.0, (float)(fmaxf_3 * fmaxf_3) - (float)((float)(fmaxf_3 - amount_15) * (float)(fmaxf_3 - amount_15))));
            amount_13 = amount_12 + amount_14;
            if ((value_1 & 1) != 0) {
                if (vector_8.m128_f32[0] >= amount_8)
                    goto LABEL_11;
                goto LABEL_23;
            }
            if (vector_8.m128_f32[0] >= amount_8)
                goto LABEL_11;
            amount_21 = AT(float, arg_1, 12) - amount_13;
            amount_22 = AT(float, arg_1, 12) - amount_10;
            if (amount_21 >= amount_22)
                goto LABEL_11;
            amount_23 = (float)AT(int, arg_1, 36);
            amount_24 = (float)AT(int, arg_1, 40);
            amount_25 = *(float *)arg_1;
            amount_26 = AT(float, arg_1, 4);
            if (AT(uint8, arg_1, 32)) {
                amount_4 = (float)(amount_25 + vector_8.m128_f32[0]) / amount_23;
                amount_5 = (float)(amount_26 + amount_21) / amount_24;
                amount_6 = (float)(amount_8 - vector_8.m128_f32[0]) / amount_23;
                amount_7 = (float)(amount_22 - amount_21) / amount_24;
            } else {
                amount_4 = (float)(amount_25 + amount_21) / amount_23;
                amount_5 = (float)(amount_26 + vector_8.m128_f32[0]) / amount_24;
                amount_7 = (float)(amount_8 - vector_8.m128_f32[0]) / amount_24;
                amount_6 = (float)(amount_22 - amount_21) / amount_23;
            }
        LABEL_10:
            queue_rectangle_draw(amount_4, amount_5, amount_6, amount_7, 0.0, value_7);
            vector_4 = vector_9;
            vector_6 = vector_10;
            vector_5 = vector_11;
            amount_3 = *(float *)&int_16c700;
        LABEL_11:
            if (arg_2 == value_4)
                goto LABEL_6;
        }
        if ((value_1 & 1) == 0 || vector_8.m128_f32[0] >= amount_8)
            goto LABEL_11;
        amount_13 = AT(float, arg_1, 12) - amount_10;
    LABEL_23:
        if (amount_10 >= amount_13)
            goto LABEL_11;
        amount_16 = (float)AT(int, arg_1, 36);
        amount_17 = (float)AT(int, arg_1, 40);
        amount_18 = *(float *)arg_1;
        amount_19 = AT(float, arg_1, 4);
        if (AT(uint8, arg_1, 32)) {
            amount_4 = (float)(amount_18 + vector_8.m128_f32[0]) / amount_16;
            amount_5 = (float)(amount_19 + amount_10) / amount_17;
            amount_6 = (float)(amount_8 - vector_8.m128_f32[0]) / amount_16;
            amount_7 = (float)(amount_13 - amount_10) / amount_17;
        } else {
            amount_4 = (float)(amount_18 + amount_10) / amount_16;
            amount_5 = (float)(amount_19 + vector_8.m128_f32[0]) / amount_17;
            amount_20 = (float)(amount_8 - vector_8.m128_f32[0]) / amount_17;
            amount_6 = (float)(amount_13 - amount_10) / amount_16;
            amount_7 = amount_20;
        }
        goto LABEL_10;
    }
}
#endif

// Stores a new text style record after range checks and returns its index.
int64 add_overlay_text_style(int64 arg_1) {
    uint32 value_1, value_3;
    int64 value_2;
    char *text_1;

    value_1 = -1;
    if (arg_1) {
        memcpy_import();
        if (value_3 >= 8) {
            memcpy_import();
            value_1 = -1;
            if (*(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 && *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 &&
                *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 && *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 &&
                *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 && *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0 &&
                *(float *)&int_16c81c < 0.0 && *(float *)&int_16c820 > 0.0) {
                if (overlay_int_208510 > 0) {
                    value_2 = 0;
                    text_1 = (char *)&overlay_data_208520;
                    do {
                        if (!(uint32)memcmp())
                            return (uint32)value_2;
                        ++value_2;
                        text_1 += 64;
                    } while (value_2 < overlay_int_208510);
                    if (overlay_int_208510 == 256)
                        return value_1;
                }
                memcpy_import();
                return (uint32)overlay_int_208510++;
            }
        }
    }
    return value_1;
}

// Draws a text with a stored style, optionally replacing its color.
int64 draw_text_with_style(int64 arg_1, int arg_2, int64 arg_3, int64 arg_4, double amount_1, double amount_2, double amount_3,
                           double amount_4) {
    uint64 value_1;
    int128 wide_1, wide_2, wide_3;
    int64 result;
    uint128 buffer_1[4];

    if (arg_2 >= 0 && overlay_int_208510 > arg_2) {
        value_1 = (uint64)(uint32)arg_2 << 6;
        wide_1 = *(uint128 *)((char *)&overlay_data_208520 + value_1);
        wide_2 = *(uint128 *)((char *)&overlay_data_208520 + value_1 + 16);
        wide_3 = *(uint128 *)((char *)&overlay_data_208520 + value_1 + 32);
        buffer_1[3] = *(uint128 *)((char *)&overlay_data_208520 + value_1 + 48);
        buffer_1[2] = wide_3;
        buffer_1[1] = wide_2;
        buffer_1[0] = wide_1;
        if ((uint32)arg_3)
            DWORD1(buffer_1[0]) = arg_3 + 63;
        draw_overlay_text((uint8 *)arg_1, buffer_1, amount_1, amount_2, *(float *)&amount_3, amount_4);
    }
    return result;
}

// Lays out and draws a text line by line with shadow and outline.
double draw_overlay_text(uint8 *pointer_1, int64 arg_1, double amount_1, double amount_2, float amount_3, double amount_4) {
    int64 screen_size, value_4, value_8, value_11, value_12, screen_size_2, value_16, value_17, wrap_text_line_3, value_20, value_22;
    int value_1, value_2, value_3, wrap_text_line_2, value_6, value_14, value_15, i, value_21, value_23;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16;
    float overlay_line_height, amount_5, amount_6, fmaxf_2, amount_7, amount_8, amount_9, amount_10, overlay_line_height_2, fmaxf_3,
        amount_11, fmaxf_4, amount_12, amount_13;
    float amount_14, amount_15, overlay_line_height_3, amount_16, fminf_2, amount_17, amount_18, wrap_text_line_4, amount_19, amount_20,
        fmaxf_5, fmaxf_6, amount_21, amount_22;
    float amount_23, amount_24, fmaxf_7, fmaxf_8, fmaxf_9, fmaxf_10, fmaxf_11;
    uint32 value_5, value_9, value_18, value_19;
    bool value_7, value_13;
    uint64 value_10;
    uint64 *pointer_2;
    uint8 buffer_1[1032];

    if (!pointer_1 || !*pointer_1 || *(float *)&amount_1 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= *(float *)&amount_1 ||
        *(float *)&amount_2 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= *(float *)&amount_2 || amount_3 <= *(float *)&int_16c81c ||
        *(float *)&int_16c820 <= amount_3 || *(float *)&amount_4 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= *(float *)&amount_4) {
        return amount_1;
    }
    vector_16.m128_i32[0] = LOW32(amount_4);
    amount_24 = *(float *)&amount_1;
    amount_22 = *(float *)&amount_2;
    fmaxf_7 = amount_3;
    screen_size = get_screen_size();
    value_20 = arg_1;
    fmaxf_8 = AT(float, arg_1, 8);
    fmaxf_10 = *(float *)&int_16c680 / (float)HIGH_INT32(screen_size);
    fmaxf_11 = AS(float, fmaxf(AS(vec_f4, fmaxf_8), AS(vec_f4, fmaxf_10)));
    fmaxf_6 = fmaxf_11;
    amount_23 = (float)(int)screen_size / (float)HIGH_INT32(screen_size);
    amount_21 = amount_23;
    value_1 = AT(uint32, arg_1, 4);
    value_2 = 0;
    if (value_1 >= 64) {
        value_3 = value_1 - 63;
        value_2 = 0;
        if (is_registered_font_id(value_3))
            value_2 = value_3;
    }
    value_21 = value_2;
    vector_1.m128_f32[0] = fmaxf_7;
    vector_2 = (Vec128)LOW32(fmaxf_7);
    if (!AT(uint32, arg_1, 56))
        vector_2 = AS(Vec128, 0);
    vector_15 = mm_and_ps(mm_cmplt_ss((Vec128)0LL, vector_1), vector_2);
    wrap_text_line_2 = wrap_text_line(pointer_1, (float *)&value_20, vector_15.m128_f32[0]);
    if (fmaxf_7 <= *(float *)&int_16c598 || vector_16.m128_f32[0] <= 0.0)
        goto LABEL_24;
    vector_3 = (Vec128)LOW32(fmaxf_11);
    if (AT(uint32, arg_1, 56) == 2 && fmaxf_8 > fmaxf_10) {
        while (1) {
            fmaxf_11 = vector_3.m128_f32[0];
            overlay_line_height = AS(Vec128, get_overlay_line_height(value_2, AS(vec_f4, vector_3))).m128_f32[0];
            vector_4.m128_i32[0] = AT(uint32, arg_1, 60);
            vector_5 = mm_cmplt_ss((Vec128)0LL, vector_4);
            if ((float)((float)wrap_text_line_2 * (float)(AS_FLOAT(mm_andnot_ps(vector_5, (Vec128)(uint32)int_16c594).m128_u32[0] |
                                                                   vector_4.m128_i32[0] & vector_5.m128_i32[0]) *
                                                          overlay_line_height)) <= vector_16.m128_f32[0])
                break;
            fmaxf_11 = fmaxf_11 * *(float *)&overlay_int_16c944;
            fmaxf_9 = AS(float, fmaxf(AS(vec_f4, fmaxf_11), AS(vec_f4, fmaxf_10)));
            fmaxf_6 = fmaxf_9;
            wrap_text_line_2 = wrap_text_line(pointer_1, (float *)&value_20, vector_15.m128_f32[0]);
            if (AT(uint32, arg_1, 56) != 2) {
                vector_6 = (Vec128)LOW32(fmaxf_9);
                goto LABEL_27;
            }
            vector_6 = (Vec128)LOW32(fmaxf_9);
            vector_3 = (Vec128)LOW32(fmaxf_9);
            if (fmaxf_11 <= fmaxf_10)
                goto LABEL_27;
        }
    LABEL_24:
        vector_6 = (Vec128)LOW32(fmaxf_11);
        goto LABEL_27;
    }
    vector_6 = (Vec128)LOW32(fmaxf_11);
LABEL_27:
    fmaxf_9 = vector_6.m128_f32[0];
    *(uint64 *)&amount_1 = AS(Vec128, get_overlay_line_height(value_2, AS(vec_f4, vector_6))).m128_u64[0];
    if (wrap_text_line_2 > 0) {
        vector_7.m128_i32[0] = AT(uint32, arg_1, 60);
        vector_8 = mm_cmplt_ss((Vec128)0LL, vector_7);
        wrap_text_line_4 = (float)wrap_text_line_2 *
                           (float)(*(float *)&amount_1 * AS_FLOAT(mm_andnot_ps(vector_8, (Vec128)(uint32)int_16c594).m128_u32[0] |
                                                                  vector_7.m128_i32[0] & vector_8.m128_i32[0]));
        fmaxf_7 = AS(float, fmaxf(AS(vec_f4, fmaxf_7), AS(vec_f4, 0.0)));
        fmaxf_8 = *(float *)&int_16c594 / amount_23;
        value_4 = 0;
        value_23 = value_2;
        wrap_text_line_3 = (uint32)wrap_text_line_2;
        do {
            value_6 = AT(uint32, arg_1, 52) - 1;
            amount_6 = amount_24;
            value_7 = AT(uint32, arg_1, 52) == 1;
            value_22 = value_4;
            if (value_7 || value_6 == 1) {
                value_8 = data_20c520[2 * value_4];
                value_9 = value_2;
                value_10 = data_20c520[2 * value_4 + 1];
                value_11 = 1024;
                if (value_10 < 0x400)
                    value_11 = value_10;
                memcpy_import();
                buffer_1[value_11] = 0;
                fmaxf_2 = fmaxf_9;
                measure_overlay_text(buffer_1, value_9, fmaxf_9);
                if (!value_10 || (amount_7 = AT(float, arg_1, 44), amount_7 == 0.0)) {
                    amount_9 = amount_24;
                    value_2 = value_23;
                    value_4 = value_22;
                } else {
                    amount_8 = (float)(amount_7 * fmaxf_9) / amount_23;
                    if (value_10 == 1) {
                        value_12 = 0;
                        value_2 = value_23;
                    } else {
                        value_12 = 0;
                        value_2 = value_23;
                        do {
                            amount_17 = 0.0;
                            amount_18 = 0.0;
                            if ((AT(uint8, value_8, value_12) & 0xC0) != 0x80)
                                amount_18 = amount_8;
                            if ((*(uint8 *)(value_8 + value_12 + 1) & 0xC0) != 0x80)
                                amount_17 = amount_8;
                            fmaxf_2 = (float)(fmaxf_2 + amount_18) + amount_17;
                            value_12 += 2;
                        } while ((value_11 & 0x7FE) != value_12);
                    }
                    value_13 = (value_11 & 1) == 0;
                    amount_9 = amount_24;
                    value_4 = value_22;
                    if (!value_13) {
                        amount_10 = 0.0;
                        if ((AT(uint8, value_8, value_12) & 0xC0) != 0x80)
                            amount_10 = amount_8;
                        fmaxf_2 = fmaxf_2 + amount_10;
                    }
                }
                value_14 = AT(uint32, arg_1, 52);
                amount_6 = amount_9;
                if ((uint32)(value_14 - 1) <= 1)
                    amount_6 = (float)((float)(fmaxf_7 - fmaxf_2) * overlay_data_16d078[value_14 == 1]) + amount_9;
            }
            fmaxf_10 = amount_6;
            pointer_2 = &data_20c520[2 * value_4];
            overlay_line_height_2 = AS(Vec128, get_overlay_line_height(value_2, AS(vec_f4, (Vec128)LOW32(fmaxf_9)))).m128_f32[0];
            vector_9.m128_i32[0] = AT(uint32, arg_1, 60);
            vector_10 = mm_cmplt_ss((Vec128)0LL, vector_9);
            fmaxf_3 = (float)((float)(int)value_4 * (float)(AS_FLOAT(mm_andnot_ps(vector_10, (Vec128)(uint32)int_16c594).m128_u32[0] |
                                                                     vector_9.m128_i32[0] & vector_10.m128_i32[0]) *
                                                            overlay_line_height_2)) +
                      amount_22;
            value_15 = AT(uint32, arg_1, 40);
            fmaxf_11 = fmaxf_3;
            if ((uint8)value_15) {
                amount_11 = (float)(AT(float, arg_1, 28) * fmaxf_8) + fmaxf_10;
                fmaxf_4 = AT(float, arg_1, 32) + fmaxf_3;
                amount_12 = AT(float, arg_1, 36);
                amount_13 = (float)(amount_12 * *(float *)&int_16c700) + AT(float, arg_1, 20);
                if (amount_13 > 0.0) {
                    amount_19 = (float)((float)(amount_13 * *(float *)&overlay_int_16c9bc) * fmaxf_8) + amount_11;
                    fmaxf_5 = (float)(amount_13 * *(float *)&overlay_int_16c9bc) + fmaxf_4;
                    vector_15.m128_f32[0] = amount_11;
                    vector_14.m128_f32[0] = fmaxf_4;
                    vector_16.m128_f32[0] = amount_13;
                    draw_text_run((int64)&value_20, &data_20c520[2 * value_4],
                                  value_15 & 0xFFFFFF00 | (uint8)((uint8)value_15 / (uint8)((2 * (amount_12 > 0.0)) | 1)), amount_19,
                                  fmaxf_5);
                    vector_16.m128_f32[0] = vector_16.m128_f32[0] * *(float *)&overlay_int_16c7e8;
                    amount_20 = (float)(vector_16.m128_f32[0] * fmaxf_8) + vector_15.m128_f32[0];
                    draw_text_run(
                        (int64)&value_20, &data_20c520[2 * value_4],
                        AT(uint32, arg_1, 40) & 0xFFFFFF00 |
                            (uint8)((uint8)AT(uint32, arg_1, 40) / (uint8)((2 * (AT(float, arg_1, 36) > *(float *)&int_16c598)) | 1)),
                        amount_20, fmaxf_5);
                    vector_16.m128_f32[0] = vector_16.m128_f32[0] + vector_14.m128_f32[0];
                    draw_text_run(
                        (int64)&value_20, &data_20c520[2 * value_4],
                        AT(uint32, arg_1, 40) & 0xFFFFFF00 |
                            (uint8)((uint8)AT(uint32, arg_1, 40) / (uint8)((2 * (AT(float, arg_1, 36) > *(float *)&int_16c598)) | 1)),
                        amount_19, vector_16.m128_f32[0]);
                    draw_text_run(
                        (int64)&value_20, &data_20c520[2 * value_4],
                        AT(uint32, arg_1, 40) & 0xFFFFFF00 |
                            (uint8)((uint8)AT(uint32, arg_1, 40) / (uint8)((2 * (AT(float, arg_1, 36) > *(float *)&int_16c598)) | 1)),
                        amount_20, vector_16.m128_f32[0]);
                    fmaxf_4 = vector_14.m128_f32[0];
                    amount_11 = vector_15.m128_f32[0];
                    value_15 = AT(uint32, arg_1, 40);
                    amount_12 = AT(float, arg_1, 36);
                }
                draw_text_run(&value_20, &data_20c520[2 * value_4], value_15 & 0xFFFFFF00 | (uint8)((uint8)value_15 >> (amount_12 > 0.0)),
                              amount_11, fmaxf_4);
                fmaxf_3 = fmaxf_11;
            }
            if (AT(float, arg_1, 20) > 0.0 && AT(uint8, arg_1, 24)) {
                vector_16.m128_i32[0] = AT(uint32, arg_1, 20);
                screen_size_2 = get_screen_size();
                amount_14 = fmaxf_10;
                amount_15 = fmaxf_8;
                fmaxf_3 = fmaxf_11;
                value_16 = 4LL * ((float)(vector_16.m128_f32[0] * (float)HIGH_INT32(screen_size_2)) > *(float *)&int_16c648) + 4;
                value_17 = 0;
                do {
                    draw_text_run((int64)&value_20, pointer_2, AT(uint32, arg_1, 24),
                                  (float)((float)(overlay_data_16d3a0[2 * value_17] * AT(float, arg_1, 20)) * amount_15) + amount_14,
                                  (float)(AT(float, arg_1, 20) * overlay_data_16d3a0[2 * value_17 + 1]) + fmaxf_3);
                    amount_14 = fmaxf_10;
                    amount_15 = fmaxf_8;
                    fmaxf_3 = fmaxf_11;
                    ++value_17;
                } while (value_16 != value_17);
            }
            value_5 = AT(uint32, arg_1, 16);
            if (value_5) {
                value_2 = value_23;
                amount_5 = fmaxf_10;
                if (value_5 != AT(uint32, arg_1, 12)) {
                    overlay_line_height_3 = AS(Vec128, get_overlay_line_height(value_23, AS(vec_f4, (Vec128)LOW32(fmaxf_9)))).m128_f32[0];
                    vector_11 = (Vec128)AT(uint32, arg_1, 60);
                    vector_12 = mm_cmplt_ss((Vec128)0LL, vector_11);
                    vector_13 = mm_or_ps(mm_andnot_ps(vector_12, (Vec128)(uint32)int_16c594), mm_and_ps(vector_11, vector_12));
                    vector_13.m128_f32[0] = vector_13.m128_f32[0] * overlay_line_height_3;
                    vector_14 = vector_13;
                    amount_16 = *(float *)&int_16c6b0;
                    vector_13.m128_f32[0] = vector_13.m128_f32[0] * *(float *)&int_16c6b0;
                    vector_16 = vector_13;
                    for (i = 0; i != 4; ++i) {
                        vector_15.m128_f32[0] = (float)((float)((float)i * vector_14.m128_f32[0]) * amount_16) + fmaxf_11;
                        push_rotated_clip_shape(AS(vec_f4, *(float *)&int_16c684), AS(vec_f4, AS_DOUBLE((uint64)vector_15.m128_u32[0])),
                                                AS(vec_f4, *(float *)&int_16c910), AS(vec_f4, *(double *)vector_16.m128_u64));
                        value_18 = AT(uint32, arg_1, 12);
                        value_19 = AT(uint32, arg_1, 16);
                        fminf_2 = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594),
                                                  fmaxf(AS(vec_f4, 0.0),
                                                        AS(vec_f4, (float)((float)((float)(vector_16.m128_f32[0] * *(float *)&int_16c700) +
                                                                                   vector_15.m128_f32[0]) -
                                                                           amount_22) /
                                                                       wrap_text_line_4))));
                        amount_1 = draw_text_run(
                            (int64)&value_20, pointer_2,
                            ((int)(float)((float)((float)((float)((float)BYTE1(value_19) - (float)BYTE1(value_18)) * fminf_2) +
                                                  (float)BYTE1(value_18)) +
                                          *(float *)&int_16c700)
                             << 8) |
                                ((int)(float)((float)((float)((float)((float)BYTE2(value_19) - (float)BYTE2(value_18)) * fminf_2) +
                                                      (float)BYTE2(value_18)) +
                                              *(float *)&int_16c700)
                                 << 16) |
                                (int)(float)((float)((float)((float)((float)(uint8)value_19 - (float)(uint8)value_18) * fminf_2) +
                                                     (float)(uint8)value_18) +
                                             *(float *)&int_16c700) |
                                (uint32)((int)(float)((float)((float)((float)((float)HIGH8(value_19) - (float)HIGH8(value_18)) * fminf_2) +
                                                              (float)HIGH8(value_18)) +
                                                      *(float *)&int_16c700)
                                         << 24),
                            fmaxf_10, fmaxf_11);
                        pop_rotated_clip_shape();
                        amount_16 = *(float *)&int_16c6b0;
                    }
                    goto LABEL_31;
                }
            } else {
                value_5 = AT(uint32, arg_1, 12);
                value_2 = value_23;
                amount_5 = fmaxf_10;
            }
            amount_1 = draw_text_run(&value_20, pointer_2, value_5, amount_5, fmaxf_3);
        LABEL_31:
            value_4 = value_22 + 1;
        } while (value_22 + 1 != wrap_text_line_3);
    }
    return amount_1;
}

// Sets the number of stored text styles to zero.
void reset_overlay_text_styles(void) {
    overlay_int_208510 = 0;
}

// Draws one run of at most 1023 characters and returns the new position.
double draw_text_run(int64 arg_1, uint64 *pointer_1, uint32 arg_2, float amount_1, float fmaxf_2) {
    uint64 value_1, value_2, value_3, value_4, value_5;
    double result;
    char value_6;
    float amount_2, amount_3, amount_4, fmaxf_3, amount_5;
    int64 value_7;
    uint8 buffer_1[1040];

    fmaxf_3 = fmaxf_2;
    amount_5 = amount_1;
    value_1 = pointer_1[1];
    value_2 = 1024;
    if (value_1 < 0x400)
        value_2 = pointer_1[1];
    memcpy_import();
    buffer_1[value_2] = 0;
    if (*(float *)(*(uint64 *)arg_1 + 44LL) == 0.0)
        return queue_text_draw(buffer_1, arg_2, 0, AT(uint32, arg_1, 16), amount_5, fmaxf_3, AT(float, arg_1, 8));
    *(uint64 *)&result = LOW32(amount_5);
    if (value_1 && *(float *)&int_16c594 > amount_5) {
        value_3 = 0;
        value_4 = 0;
        do {
            amount_5 = *(float *)&result;
            value_5 = value_3 + 1;
            if (value_2 > value_3 + 1)
                value_5 = value_2;
            while (value_5 - 1 != value_4) {
                value_6 = buffer_1[++value_4];
                if ((value_6 & 0xC0) != 0x80)
                    goto LABEL_15;
            }
            value_4 = value_5;
        LABEL_15:
            value_7 = 0;
            memcpy_import();
            amount_2 = AT(float, arg_1, 8);
            measure_overlay_text(&value_7, AT(uint32, arg_1, 16), amount_2);
            amount_3 = amount_2;
            *(uint64 *)&result = LOW32(amount_5);
            if ((float)(amount_5 + amount_3) > *(float *)&int_16c598 && (uint8)value_7 != 32) {
                amount_4 = amount_3;
                queue_text_draw(&value_7, arg_2, 0, AT(uint32, arg_1, 16), amount_5, fmaxf_3, AT(float, arg_1, 8));
                amount_3 = amount_4;
                *(uint64 *)&result = LOW32(amount_5);
            }
            if (value_4 >= value_2)
                break;
            *(float *)&result =
                *(float *)&result +
                (float)(amount_3 + (float)((float)(*(float *)(*(uint64 *)arg_1 + 44LL) * AT(float, arg_1, 8)) / AT(float, arg_1, 12)));
            value_3 = value_4;
        } while (*(float *)&int_16c594 > *(float *)&result);
    }
    return result;
}

// Adds a picture with its size to the list of the mods' textures and returns its id.
int64 create_overlay_texture_entry(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    int64 result, value_2, value_3;
    int value_1;

    result = 0xFFFFFFFFLL;
    if (arg_4 <= 0xFFFF && arg_3 <= 0xFFFF && arg_4 > 0 && arg_3 > 0 && arg_1) {
        value_1 = overlay_int_20d240;
        if (overlay_int_20d240 != 4096) {
            value_2 = overlay_long_20d238;
            value_3 = 3LL * overlay_int_20d240;
            *(uint64 *)(overlay_long_20d238 + 8 * value_3) = arg_1;
            *(uint32 *)(value_2 + 8 * value_3 + 8) = arg_2;
            *(uint16 *)(value_2 + 8 * value_3 + 12) = arg_3;
            *(uint16 *)(value_2 + 8 * value_3 + 14) = arg_4;
            *(uint32 *)(value_2 + 8 * value_3 + 16) = 0;
            overlay_int_20d240 = value_1 + 1;
            return (uint32)((uint32)&data_200000 + value_1);
        }
    }
    return result;
}

// Changes the width and height of a texture entry. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
double set_texture_entry_size(int arg_1, int16 arg_2, int16 arg_3) {
    int value_1;
    int64 value_2, value_3;
    double result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    if (arg_1 >= (int)&data_200000) {
        value_1 = arg_1 - 0x200000;
        if (value_1 < overlay_int_20d240) {
            value_2 = overlay_long_20d238;
            if (overlay_long_20d238) {
                value_3 = 3LL * (uint32)value_1;
                *(uint16 *)(overlay_long_20d238 + 8 * value_3 + 12) = arg_2;
                *(uint16 *)(value_2 + 8 * value_3 + 14) = arg_3;
            }
        }
    }
    return result;
}

// Sets the size of a texture entry and bumps its change counter.
void update_texture_entry(int arg_1, int16 arg_2, int16 arg_3) {
    int value_1;
    int64 value_2, value_3;

    if (arg_1 >= (int)&data_200000) {
        value_1 = arg_1 - 0x200000;
        if (value_1 < overlay_int_20d240) {
            value_2 = overlay_long_20d238;
            if (overlay_long_20d238) {
                value_3 = 3LL * (uint32)value_1;
                *(uint16 *)(overlay_long_20d238 + 8 * value_3 + 12) = arg_2;
                *(uint16 *)(value_2 + 8 * value_3 + 14) = arg_3;
            }
        }
        if (value_1 < overlay_int_20d240) {
            if (overlay_long_20d238)
                atomic_increment((volatile int32 *)(overlay_long_20d238 + 24LL * (uint32)value_1 + 16));
        }
    }
}

// Tells whether an id belongs to the mods' texture list.
bool is_overlay_texture_id(int arg_1) {
    return arg_1 >= (int)&data_200000 && arg_1 - 0x200000 < overlay_int_20d240 && overlay_long_20d238 != 0;
}

// Returns the change counter of a texture entry.
int64 get_texture_change_count(int arg_1) {
    int64 result;
    int value_1;

    result = 0;
    if (arg_1 >= (int)&data_200000) {
        value_1 = arg_1 - 0x200000;
        if (value_1 < overlay_int_20d240) {
            if (overlay_long_20d238)
                return *(uint32 *)(overlay_long_20d238 + 24LL * (uint32)value_1 + 16);
        }
    }
    return result;
}

// Returns the width and height of a texture entry.
char get_texture_entry_size(int arg_1, uint16 *pointer_1, uint16 *pointer_2) {
    uint32 value_1;
    int64 value_2;

    if (arg_1 < (int)&data_200000)
        return 0;
    value_1 = arg_1 - 0x200000;
    if ((int)value_1 >= overlay_int_20d240)
        return 0;
    value_2 = overlay_long_20d238;
    if (!overlay_long_20d238)
        return 0;
    *pointer_1 = *(uint16 *)(overlay_long_20d238 + 24LL * value_1 + 12);
    *pointer_2 = *(uint16 *)(value_2 + 24LL * value_1 + 14);
    return 1;
}

// Fetches the pixels of a texture entry into the picture cache and fills the quad.
char prepare_overlay_texture_draw(int arg_1, Vec128 *pointer_1, uint8 arg_2, int64 arg_3, vec_f4 vector_1_in, vec_f4 vector_2_in,
                                  vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    uint32 value_1;
    char result;
    int64 value_2, value_3, value_7, value_9, value_10;
    Vec128 vector_4, vector_9, vector_10;
    Vec128 vector_5, vector_6, vector_7, vector_8;
    int value_11, value_12, value_13, value_14;
    int128 wide_1;
    int32 value_15, value_16;
    uint8 (***value_4)(uint64, Vec128 *, uint32 *);
    uint8 (**value_5)(uint64, Vec128 *, uint32 *);
    uint8 (*value_6)(uint64, Vec128 *, uint32 *);
    uint8 (*value_8)(uint64, Vec128 *, uint32 *);
    uint32 buffer_1[2];

    if (arg_1 < (int)&data_200000)
        return 0;
    value_1 = arg_1 - 0x200000;
    if (arg_1 - 0x200000 >= overlay_int_20d240)
        return 0;
    result = 0;
    if (vector_3.m128_f32[0] > 0.0 && vector_2.m128_f32[0] > 0.0) {
        value_2 = overlay_long_20d238;
        if (overlay_long_20d238) {
            value_3 = 3LL * value_1;
            value_4 = (uint8(***)(uint64, Vec128 *, uint32 *))(overlay_long_20d238 + 24LL * value_1);
            vector_10 = *pointer_1;
            value_15 = vector_2.m128_i32[0];
            value_16 = vector_3.m128_i32[0];
            if (*(float *)mm_unpackhi_pd((Vec128)vector_10, (Vec128)vector_10).m128d_f64 <= 0.0 ||
                mm_shuffle_ps(vector_10, vector_10, 255).m128_f32[0] <= 0.0) {
                vector_10.m128_u64[0] = 0;
                mm_storel_ps((double *)&vector_10.m128_u64[1],
                             mm_cvtepi32_ps(
                                 mm_unpacklo_epi16(mm_cvtsi32_si128(*(uint32 *)(overlay_long_20d238 + 24LL * value_1 + 12)), (Vec128)0LL)));
            }
            buffer_1[0] = arg_1;
            buffer_1[1] = *(uint32 *)(value_2 + 24LL * value_1 + 16);
            vector_9 = vector_10;
            vector_4 = mm_unpacklo_ps(vector_2, vector_3);
            vector_5 = (Vec128)mm_cmplt_ps(vector_4, (Vec128)block_16b8d0);
            value_11 = mm_cvtsi128_si32(vector_1);
            vector_6 = mm_packs_epi32(vector_5, vector_5);
            vector_7 = (Vec128)mm_cmplt_ps((Vec128)block_16bce0, vector_4);
            vector_8 = mm_packs_epi32(vector_7, vector_7);
            value_12 = mm_cvtsi128_si32(mm_or_si128(
                mm_and_si128(vector_6, (Vec128)overlay_block_16b770),
                mm_andnot_si128(
                    vector_6,
                    mm_or_si128(
                        mm_and_si128(vector_8, (Vec128)overlay_block_16c3e0),
                        mm_andnot_si128(vector_8, mm_shufflelo_epi16(mm_cvttps_epi32(mm_add_ps(vector_4, (Vec128)block_16c210)), 232))))));
            value_13 = 1;
            value_14 = arg_2;
            wide_1 = block_16b1a0;
            value_5 = *value_4;
            value_6 = **value_4;
            if (value_6) {
                value_7 = arg_3;
                if (!value_6(*(uint32 *)(value_2 + 24LL * value_1 + 8), &vector_10, buffer_1))
                    return 0;
                value_5 = *value_4;
                arg_3 = value_7;
            }
            value_8 = value_5[1];
            value_9 = *(uint32 *)(value_2 + 8 * value_3 + 8);
            value_10 = arg_3;
            if ((uint8)((char (*)())draw_cached_picture)(buffer_1, value_8, value_9)) {
                AT(uint128, value_10, 32) = wide_1;
                return 1;
            }
            return 0;
        }
    }
    return result;
}

// Sets the texture count to zero.
void clear_overlay_texture_list(void) {
    overlay_int_20d240 = 0;
}

// Allocates the texture list and flags a failure.
int64 allocate_overlay_texture_list(void) {
    int64 result;

    result = malloc((int64)0x18000LL);
    overlay_long_20d238 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Builds 28-byte vertices for items while blending two colors.
int64 build_gradient_quad_vertices(int64 arg_1, int64 arg_2) {
    int value_1, value_3, value_4, value_6, value_7, value_8, value_9, value_10;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19;
    char value_2;
    float fmaxf_2, amount_1, amount_2, fmaxf_3, amount_3, fmaxf_4, fmaxf_5, amount_4, amount_5, amount_6, amount_7;
    int64 result, value_5;
    int128 wide_1;
    double *pointer_1;

    value_1 = AT(uint8, arg_1, 19);
    vector_1 = mm_cvtepi32_ps(mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(AT(uint32, arg_1, 16)), (Vec128)0LL), (Vec128)0LL));
    vector_2 = mm_cvtepi32_ps(mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(AT(uint32, arg_1, 20)), (Vec128)0LL), (Vec128)0LL));
    vector_3 = mm_cmplt_ps(vector_2, vector_1);
    value_2 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_3, vector_3));
    if ((value_2 & 1) != 0)
        fmaxf_2 = vector_1.m128_f32[0] - vector_2.m128_f32[0];
    else
        fmaxf_2 = vector_2.m128_f32[0] - vector_1.m128_f32[0];
    value_3 = AT(uint8, arg_1, 23);
    LOW32(amount_1) = mm_shuffle_ps(vector_1, vector_1, 85).m128_u32[0];
    LOW32(amount_2) = mm_shuffle_ps(vector_2, vector_2, 85).m128_u32[0];
    if ((value_2 & 2) != 0)
        fmaxf_3 = amount_1 - amount_2;
    else
        fmaxf_3 = amount_2 - amount_1;
    vector_4.m128_f32[0] = (float)AT(uint8, arg_1, 18);
    vector_5 = AS(Vec128, 0);
    vector_5.m128_f32[0] = (float)AT(uint8, arg_1, 22);
    amount_3 = vector_4.m128_f32[0] - vector_5.m128_f32[0];
    vector_6 = vector_5;
    vector_6.m128_f32[0] = vector_5.m128_f32[0] - vector_4.m128_f32[0];
    vector_7 = mm_cmplt_ss(vector_5, vector_4);
    fmaxf_4 = AS(float, fmaxf(AS(vec_f4, AS_FLOAT(mm_andnot_ps(vector_7, vector_6).m128_u32[0] | LOW32(amount_3) & vector_7.m128_i32[0])),
                              fmaxf(AS(vec_f4, fmaxf_3), fmaxf(AS(vec_f4, fmaxf_2), AS(vec_f4, 0.0)))));
    vector_8 = AS(Vec128, 0);
    vector_8.m128_f32[0] = (float)value_3;
    if ((uint8)value_1 >= 0xFAu && (uint8)value_3 >= 0xFAu && fmaxf_4 > *(float *)&int_16c8a0) {
        vector_9.m128_i32[0] = int_16c898;
        fmaxf_5 = *(float *)&int_16c898;
    LABEL_19:
        value_9 = AT(uint32, arg_1, 16);
        *(uint128 *)arg_2 = *(uint128 *)arg_1;
        AT(uint32, arg_2, 16) = value_9;
        AT(uint32, arg_2, 20) = vector_9.m128_i32[0];
        AT(float, arg_2, 24) = fmaxf_5;
        value_10 = AT(uint32, arg_1, 20);
        AT(uint128, arg_2, 28) = *(uint128 *)arg_1;
        AT(uint32, arg_2, 44) = value_10;
        AT(uint32, arg_2, 48) = 0;
        AT(uint32, arg_2, 52) = vector_8.m128_i32[0];
        return 2;
    }
    vector_9 = AS(Vec128, 0);
    vector_9.m128_f32[0] = (float)value_1;
    value_4 = (int)(float)(fmaxf_4 / *(float *)&int_16c8a0);
    if (value_4 > 3) {
        fmaxf_5 = AS(
            float,
            fmaxf(AS(vec_f4,
                     (float)((float)((float)((float)(*(float *)&int_16c898 * (float)((float)(vector_9.m128_f32[0] + vector_8.m128_f32[0]) /
                                                                                     *(float *)&overlay_int_16c9a8)) /
                                             (float)(*(float *)&int_16c594 - (float)((float)(vector_9.m128_f32[0] + vector_8.m128_f32[0]) /
                                                                                     *(float *)&overlay_int_16c9a8))) +
                                     (float)((float)(*(float *)&int_16c898 * (float)((float)(vector_9.m128_f32[0] + vector_8.m128_f32[0]) /
                                                                                     *(float *)&overlay_int_16c9a8)) /
                                             (float)(*(float *)&int_16c594 - (float)((float)(vector_9.m128_f32[0] + vector_8.m128_f32[0]) /
                                                                                     *(float *)&overlay_int_16c9a8)))) -
                             vector_9.m128_f32[0]) *
                         *(float *)&overlay_int_16c8f0),
                  AS(vec_f4, 0.0)));
        goto LABEL_19;
    }
    result = (uint32)(value_4 + 1);
    if (value_4 >= 0) {
        vector_10 = AS(Vec128, 0);
        vector_10.m128_f32[0] = (float)(int)result;
        vector_8.m128_f32[0] = vector_8.m128_f32[0] - vector_9.m128_f32[0];
        vector_11 = (Vec128)(uint32)int_16c594;
        vector_11.m128_f32[0] = *(float *)&int_16c594 / (float)(int)result;
        vector_12 = mm_unpacklo_ps((Vec128)overlay_block_16b6d0, vector_10);
        wide_1 = block_16c170;
        vector_13 = mm_shuffle_ps(vector_8, vector_8, 0);
        vector_14 = mm_shuffle_ps(vector_9, vector_9, 0);
        pointer_1 = (double *)(arg_2 + 20);
        value_5 = 0;
        amount_4 = *(float *)&int_16c700;
        do {
            vector_18 = AS(Vec128, 0);
            vector_18.m128_f32[0] = (float)(int)value_5;
            vector_19 = vector_18;
            vector_19.m128_f32[0] = (float)(int)value_5 / vector_10.m128_f32[0];
            amount_6 = *(float *)arg_1;
            if (AT(uint8, arg_1, 24)) {
                vector_15 = (Vec128)AT(uint64, arg_1, 8);
                amount_5 = (float)(mm_shuffle_ps(vector_15, vector_15, 85).m128_f32[0] * vector_19.m128_f32[0]) + AT(float, arg_1, 4);
                vector_16 = vector_12;
            } else {
                amount_5 = AT(float, arg_1, 4);
                vector_15 = (Vec128)AT(uint64, arg_1, 8);
                amount_6 = amount_6 + (float)(AS_FLOAT(AT(uint64, arg_1, 8)) * vector_19.m128_f32[0]);
                *(float *)&wide_1 = (float)(int)result;
                vector_16 = (Vec128)wide_1;
            }
            amount_7 = (float)(vector_18.m128_f32[0] + amount_4) / vector_10.m128_f32[0];
            value_6 = (int)(float)((float)((float)((float)((float)AT(uint8, arg_1, 20) - (float)AT(uint8, arg_1, 16)) * amount_7) +
                                           (float)AT(uint8, arg_1, 16)) +
                                   amount_4);
            value_7 = (int)(float)((float)((float)((float)((float)AT(uint8, arg_1, 21) - (float)AT(uint8, arg_1, 17)) * amount_7) +
                                           (float)AT(uint8, arg_1, 17)) +
                                   amount_4);
            value_8 = (int)(float)((float)((float)((float)((float)AT(uint8, arg_1, 22) - (float)AT(uint8, arg_1, 18)) * amount_7) +
                                           (float)AT(uint8, arg_1, 18)) +
                                   amount_4);
            vector_17 = vector_11;
            vector_17.m128_f32[0] = vector_11.m128_f32[0] + vector_19.m128_f32[0];
            *((float *)pointer_1 - 5) = amount_6;
            *((float *)pointer_1 - 4) = amount_5;
            mm_storel_ps((double *)((char *)pointer_1 - 12), mm_div_ps(vector_15, vector_16));
            *((uint8 *)pointer_1 - 4) = value_6;
            *((uint8 *)pointer_1 - 3) = value_7;
            *((uint8 *)pointer_1 - 2) = value_8;
            *((uint8 *)pointer_1 - 1) = -1;
            mm_storel_ps(pointer_1, mm_add_ps(mm_mul_ps(mm_unpacklo_ps(vector_19, vector_17), vector_13), vector_14));
            ++value_5;
            pointer_1 = (double *)((char *)pointer_1 + 28);
        } while ((uint32)result != value_5);
    }
    return result;
}

extern _UNKNOWN inside_1a715;

// Probably: adds an entry to a stack of at most 32 before building it. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
int64 push_draw_list_transform(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3, double amount_4,
                               double amount_5, double amount_6) {
    if (overlay_int_21f5d8 >= 32)
        continue_at(inside_1a715);
    return ((int64 (*)())build_shape_mesh_entry)(arg_1, arg_2, arg_3, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6);
}

// Probably: processes a picture of at most 512 by 512 into a cached shape and pushes it.
int64 build_shape_mesh_entry(int64 arg_1, uint32 arg_2, int64 arg_3, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result, value_1, value_5, value_7, value_8, value_9, value_11, value_12, value_17, value_18, value_19, value_20, value_22,
        value_24;
    int64 value_26, value_28, value_29, value_32, value_33, value_34, value_36, value_39, value_40, value_41, value_42, value_44, value_46,
        value_48;
    int64 value_50, value_51, value_52, value_53, i, j, value_55, value_56, value_58, value_59, value_62, value_63, value_65, value_66;
    int64 value_67, value_68, value_69, value_70, value_71, value_72, value_73, value_74, value_76, value_78, value_79, value_80, value_81,
        value_82;
    uint64 value_2, value_3, value_6, value_14, value_21, value_25, value_57, value_60, value_75, value_84;
    int value_4, value_10, value_13, value_27, value_30, value_35, value_37, value_45, value_47, value_49, value_77, value_85;
    uint32 value_15, value_31, value_43, value_61;
    uint8 value_16, value_54;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_27, vector_28, vector_29,
        vector_30, vector_31;
    Vec128 vector_32, vector_33, vector_34;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;
    bool value_23, value_64;
    Vec128 vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22,
        vector_23, vector_24, vector_25;
    Vec128 vector_26;
    int value_38, value_83;
    int128 wide_1, wide_2, wide_3;
    uint32 *pointer_1;
    int *pointer_2;
    uint8 *pointer_3;
    float *pointer_4;
    float *pointer_5;
    uint8 buffer_1[56];
    int *pointer_6;

    if ((int)arg_3 <= 512 && (int)arg_2 <= 512 && arg_1 && (int)arg_2 > 0 && (int)arg_3 > 0) {
        value_1 = arg_2;
        value_2 = arg_2 * (uint64)(uint32)arg_3;
        value_75 = (uint32)arg_3;
        value_3 = ((uint64)arg_2 << 10) + (uint32)arg_3 - 0x340D631B7BDDDCDBLL;
        value_79 = arg_3;
        value_78 = arg_2;
        value_83 = arg_2;
        value_80 = arg_1;
        if (value_2 < 8) {
            value_5 = arg_1;
        } else {
            value_4 = result;
            value_5 = arg_1;
            do {
                memcpy_import();
                value_3 = (0x100000001B3LL * (wide_1 ^ value_3)) ^ ((0x100000001B3LL * ((uint64)wide_1 ^ value_3)) >> 29);
                value_5 += 8;
                value_2 -= 8LL;
            } while (value_2 > 7);
            LOW32(result) = value_4;
            value_1 = value_78;
            if (!value_2)
                goto LABEL_19;
        }
        value_6 = value_2 - 1;
        if ((value_2 & 3) != 0) {
            value_7 = 0;
            do
                value_3 = 0x100000001B3LL * (*(uint8 *)(value_5 + value_7++) ^ value_3);
            while ((value_2 & 3) != value_7);
            value_2 -= value_7;
            value_5 += value_7;
        }
        if (value_6 >= 3) {
            value_8 = 0;
            do {
                value_3 =
                    0x100000001B3LL * ((0x100000001B3LL * ((0x100000001B3LL * ((0x100000001B3LL * (value_3 ^ AT(uint8, value_5, value_8))) ^
                                                                               *(uint8 *)(value_5 + value_8 + 1))) ^
                                                           *(uint8 *)(value_5 + value_8 + 2))) ^
                                       *(uint8 *)(value_5 + value_8 + 3));
                value_8 += 4;
            } while (value_2 != value_8);
        }
    LABEL_19:
        value_9 = value_3 | 1;
        value_81 = overlay_long_21f5d0;
        pointer_1 = (uint32 *)(overlay_long_21f5d0 + 1592);
        value_10 = 1;
        value_11 = 1;
        value_12 = 2;
        value_13 = value_83;
        value_14 = value_75;
        while (1) {
            if (*((uint64 *)pointer_1 - 100) == value_9)
                goto LABEL_137;
            value_15 = *(pointer_1 - 198);
            value_85 = value_11;
            if (value_15 >= *(uint32 *)(value_81 + 792LL * value_10 + 8))
                value_85 = value_10;
            if (value_12 == 128)
                break;
            if (*((uint64 *)pointer_1 - 1) == value_9) {
                value_11 = value_12;
            LABEL_137:
                *(uint32 *)(value_81 + 792 * value_11 + 8) = ++overlay_int_21f620;
                value_61 = value_11;
                if (!(uint8)result)
                    goto LABEL_135;
                goto LABEL_138;
            }
            value_10 = value_12;
            if (*pointer_1 >= *(uint32 *)(value_81 + 792LL * value_85 + 8))
                value_10 = value_85;
            value_11 += 2;
            value_12 += 2;
            pointer_1 += 396;
        }
        value_77 = result;
        value_16 = value_85;
        value_17 = 792LL * value_85;
        value_18 = value_81;
        AT(uint64, value_81, value_17) = value_9;
        *(uint32 *)(value_18 + value_17 + 8) = ++overlay_int_21f620;
        value_19 = 792LL * value_16;
        pointer_2 = (int *)(value_18 + value_19 + 12);
        value_76 = value_13;
        vector_1.m128_f32[0] = (float)value_13;
        vector_2.m128_f32[0] = (float)(int)value_79;
        value_79 = (uint32)(value_79 + 1);
        vector_34 = mm_shuffle_ps(vector_2, vector_2, 0);
        value_65 = value_1 & 0x7FFFFFF8;
        vector_3 = mm_shuffle_ps(vector_1, vector_1, 0);
        value_20 = value_80;
        value_66 = value_80 + 4;
        value_67 = value_80 - 1;
        value_68 = value_80 + 3;
        value_69 = value_19;
        value_73 = value_18 + value_19 + 16;
        vector_4 = (Vec128)(uint32)int_16c6e4;
        vector_5 = (Vec128)block_16c1e0;
        amount_1 = *(float *)&overlay_int_16c9e0;
        pointer_6 = pointer_2;
    LABEL_29:
        *pointer_2 = 0;
        wide_3 = 0;
        wide_2 = 0;
        wide_1 = 0;
        value_70 = 0;
        vector_6 = mm_shuffle_ps(vector_4, vector_4, 0);
        value_21 = 0;
        value_74 = value_68;
        value_72 = value_67;
        value_22 = value_66;
        value_23 = 0;
        vector_7 = AS(Vec128, 0);
        vector_8 = AS(Vec128, 0);
        while (1) {
            value_82 = value_22;
            value_84 = value_21;
            value_64 = value_23;
            if (value_21 >= value_14) {
                ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
                LOW32(value_28) = 0;
                goto LABEL_81;
            }
            ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
            if ((uint32)value_13 >= 8) {
                vector_12 = AS(Vec128, 0);
                value_29 = 0;
                vector_13 = AS(Vec128, 0);
                do {
                    vector_14 = mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(*(uint32 *)(value_22 + value_29 - 4)), (Vec128)0LL),
                                                  (Vec128)0LL);
                    vector_15 =
                        mm_unpacklo_epi16(mm_unpacklo_epi8(mm_cvtsi32_si128(AT(uint32, value_22, value_29)), (Vec128)0LL), (Vec128)0LL);
                    vector_16 = vector_12;
                    vector_17 = mm_cmpgt_epi32(vector_12, vector_14);
                    vector_12 = mm_or_si128(mm_andnot_si128(vector_17, vector_14), mm_and_si128(vector_16, vector_17));
                    vector_18 = vector_13;
                    vector_19 = mm_cmpgt_epi32(vector_13, vector_15);
                    vector_13 = mm_or_si128(mm_andnot_si128(vector_19, vector_15), mm_and_si128(vector_18, vector_19));
                    value_29 += 8;
                } while (value_65 != value_29);
                vector_20 = mm_cmpgt_epi32(vector_12, vector_13);
                vector_21 = mm_or_si128(mm_andnot_si128(vector_20, vector_13), mm_and_si128(vector_12, vector_20));
                vector_22 = mm_shuffle_epi32(vector_21, 238);
                vector_23 = mm_cmpgt_epi32(vector_21, vector_22);
                vector_24 = mm_or_si128(mm_andnot_si128(vector_23, vector_22), mm_and_si128(vector_21, vector_23));
                vector_25 = mm_shuffle_epi32(vector_24, 85);
                vector_26 = mm_cmpgt_epi32(vector_24, vector_25);
                value_27 = mm_cvtsi128_si32(mm_or_si128(mm_andnot_si128(vector_26, vector_25), mm_and_si128(vector_24, vector_26)));
                value_26 = value_65;
                if (value_65 == value_1)
                    goto LABEL_44;
            } else {
                value_26 = 0;
                value_27 = 0;
            }
            value_30 = value_27;
            do {
                value_27 = AT(uint8, value_20, value_26);
                if (value_30 > value_27)
                    value_27 = value_30;
                ++value_26;
                value_30 = value_27;
            } while (value_1 != value_26);
        LABEL_44:
            LOW32(value_28) = 0;
            if ((uint32)value_27 >= 0x10) {
                amount_2 = (float)value_27;
                value_63 = value_80 + value_76 * value_84;
                *(float *)buffer_1 = (float)value_27 / *(float *)&int_16c898;
                value_31 = 98 * value_27;
                value_28 = 0;
                LOW32(value_32) = 0;
                do {
                    value_33 = (int)value_32;
                    if (*(uint8 *)(value_63 + (int)value_32)) {
                        value_34 = (int)value_32;
                        value_35 = value_32;
                        if ((int)value_32 < value_13) {
                            while (AT(uint8, value_20, value_34)) {
                                if (value_1 == ++value_34) {
                                    value_35 = value_1;
                                    goto LABEL_54;
                                }
                            }
                            value_35 = value_34;
                        }
                    LABEL_54:
                        value_71 = value_28;
                        value_36 = (int)value_32;
                        value_37 = value_32;
                        if ((int)value_32 < value_35) {
                            pointer_3 = (uint8 *)(value_20 + (int)value_32);
                            value_37 = value_32;
                            while (100 * (uint32)*pointer_3 < value_31) {
                                ++value_37;
                                ++pointer_3;
                                if (value_35 == value_37) {
                                    value_37 = value_35;
                                    break;
                                }
                            }
                            value_36 = value_37;
                        }
                        value_38 = value_35;
                        value_39 = 0;
                        value_40 = value_72;
                        value_41 = 0;
                        do {
                            value_42 = value_41;
                            if (value_35 + value_39 <= value_36) {
                                LOW32(value_32) = value_35;
                                value_1 = value_78;
                                value_13 = value_83;
                                value_28 = value_71;
                                if (value_35 < value_83)
                                    goto LABEL_80;
                                goto LABEL_81;
                            }
                            value_43 = 100 * AT(uint8, value_40, value_35);
                            ++value_41;
                            --value_40;
                            --value_39;
                        } while (value_43 < value_31);
                        amount_3 = 0.0;
                        amount_4 = 0.0;
                        if ((int)value_32 < value_37) {
                            value_32 = (int)value_32;
                            value_44 = ((uint8)value_36 - (uint8)value_32) & 3;
                            if ((((uint8)value_36 - (uint8)value_32) & 3) != 0) {
                                do {
                                    amount_4 = amount_4 + (float)((float)*(uint8 *)(value_20 + value_32++) / amount_2);
                                    --value_44;
                                } while (value_44);
                            }
                            if ((uint64)(value_33 - value_36) <= 0xFFFFFFFFFFFFFFFCLL) {
                                do {
                                    amount_4 =
                                        (float)((float)*(uint8 *)(value_20 + value_32 + 3) / amount_2) +
                                        (float)((float)((float)*(uint8 *)(value_20 + value_32 + 2) / amount_2) +
                                                (float)((float)((float)*(uint8 *)(value_20 + value_32 + 1) / amount_2) +
                                                        (float)((float)((float)AT(uint8, value_20, value_32) / amount_2) + amount_4)));
                                    value_32 += 4;
                                } while (value_36 != value_32);
                            }
                        }
                        value_45 = value_35 - value_42;
                        if (value_35 > value_35 - (int)value_42) {
                            value_46 = value_35 - value_42;
                            if ((value_42 & 3) != 0) {
                                value_47 = value_42 & 3;
                                amount_3 = 0.0;
                                do {
                                    amount_3 = amount_3 + (float)((float)*(uint8 *)(value_20 + value_46++) / amount_2);
                                    --value_47;
                                } while (value_47);
                            } else {
                                amount_3 = 0.0;
                            }
                            if ((uint32)(value_41 - 2) >= 3) {
                                value_48 = value_74 + value_46;
                                value_49 = value_35 - value_46;
                                value_50 = 0;
                                do {
                                    amount_3 = (float)((float)AT(uint8, value_48, value_50) / amount_2) +
                                               (float)((float)((float)*(uint8 *)(value_48 + value_50 - 1) / amount_2) +
                                                       (float)((float)((float)*(uint8 *)(value_48 + value_50 - 2) / amount_2) +
                                                               (float)((float)((float)*(uint8 *)(value_48 + value_50 - 3) / amount_2) +
                                                                       amount_3)));
                                    value_50 += 4;
                                } while (value_49 != (uint32)value_50);
                            }
                        }
                        *(uint32 *)&buffer_1[4] = value_71 + 1;
                        value_51 = (int)value_71;
                        *(float *)&buffer_1[8 * (int)value_71 + 8] = (float)value_37 - amount_4;
                        *(float *)&buffer_1[8 * value_51 + 12] = (float)value_45 + amount_3;
                        value_28 = *(uint32 *)&buffer_1[4];
                        LOW32(value_32) = value_38;
                        value_1 = value_78;
                        value_13 = value_83;
                        if (value_38 >= value_83)
                            break;
                    } else {
                        LOW32(value_32) = value_32 + 1;
                        if ((int)value_32 >= value_13)
                            break;
                    }
                LABEL_80:;
                } while ((int)value_28 < 6);
            }
        LABEL_81:
            vector_27 = AS(Vec128, 0);
            vector_27.m128_f32[0] = (float)(int)value_84;
            value_14 = value_75;
            if ((uint32)value_28 != DWORD1(wide_1))
                goto LABEL_92;
            if ((int)value_28 > 0) {
                value_52 = (uint32)value_28;
                value_53 = 0;
                while (1) {
                    vector_28 = mm_sub_ps((Vec128) * (uint64 *)&buffer_1[8 * value_53 + 8], (Vec128) * ((uint64 *)&wide_1 + value_53 + 1));
                    if (vector_28.m128_f32[0] > vector_4.m128_f32[0])
                        break;
                    vector_29 = mm_cmplt_ps(vector_6, mm_xor_ps(vector_28, vector_5));
                    value_54 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_29, vector_29));
                    if ((value_54 & 1) != 0 || mm_shuffle_ps(vector_28, vector_28, 85).m128_f32[0] > vector_4.m128_f32[0] || value_54 >> 1)
                        break;
                    if (value_52 == ++value_53) {
                        vector_9 = (Vec128) * (uint32 *)buffer_1;
                        pointer_2 = pointer_6;
                        if (*(float *)&int_16c6e8 <= *(float *)buffer_1 || vector_7.m128_f32[0] < *(float *)&int_16c6e8)
                            goto LABEL_31;
                        vector_27.m128_f32[0] = vector_27.m128_f32[0] + *(float *)buffer_1;
                        vector_30 = mm_div_ps(mm_unpacklo_ps(vector_27, vector_8), vector_34);
                        amount_5 = mm_shuffle_ps(vector_30, vector_30, 85).m128_f32[0];
                        for (i = 0; i != value_52; ++i) {
                            vector_33 = mm_div_ps((Vec128) * ((uint64 *)&wide_1 + i + 1), vector_3);
                            amount_8 = mm_shuffle_ps(vector_33, vector_33, 85).m128_f32[0];
                            if ((float)(amount_8 - vector_33.m128_f32[0]) > 0.0 && (float)(vector_30.m128_f32[0] - amount_5) > 0.0) {
                                value_59 = *pointer_2;
                                if (value_59 > 0) {
                                    value_60 = (uint32)value_59 + 1LL;
                                    pointer_5 = (float *)(value_73 + 16LL * (uint32)value_59);
                                    do {
                                        if (amount_1 > (float)(*(pointer_5 - 3) - vector_33.m128_f32[0]) &&
                                            amount_1 > (float)(vector_33.m128_f32[0] - *(pointer_5 - 3)) &&
                                            amount_1 > (float)(*(pointer_5 - 1) - amount_8) &&
                                            amount_1 > (float)(amount_8 - *(pointer_5 - 1)) && amount_1 > (float)(*pointer_5 - amount_5) &&
                                            amount_1 > (float)(amount_5 - *pointer_5)) {
                                            pointer_2 = pointer_6;
                                            goto LABEL_112;
                                        }
                                        --value_60;
                                        pointer_5 -= 4;
                                    } while (value_60 > 1);
                                    pointer_2 = pointer_6;
                                    if ((int)value_59 > 47)
                                        goto LABEL_132;
                                }
                                *pointer_2 = value_59 + 1;
                                value_58 = 4 * value_59;
                                pointer_2[value_58 + 2] = vector_33.m128_i32[0];
                                *(float *)&pointer_2[value_58 + 3] = amount_5;
                                *(float *)&pointer_2[value_58 + 4] = amount_8;
                                pointer_5 = (float *)&pointer_2[value_58 + 5];
                            LABEL_112:
                                *pointer_5 = vector_30.m128_f32[0];
                            }
                        }
                        value_24 = value_82;
                        value_25 = value_84;
                        goto LABEL_131;
                    }
                }
            LABEL_92:
                pointer_2 = pointer_6;
                if (SDWORD1(wide_1) > 0) {
                    vector_31 = mm_div_ps(mm_unpacklo_ps(vector_27, vector_8), vector_34);
                    amount_6 = mm_shuffle_ps(vector_31, vector_31, 85).m128_f32[0];
                    for (j = 0; j != DWORD1(wide_1); ++j) {
                        vector_32 = mm_div_ps((Vec128) * ((uint64 *)&wide_1 + j + 1), vector_3);
                        amount_7 = mm_shuffle_ps(vector_32, vector_32, 85).m128_f32[0];
                        if ((float)(amount_7 - vector_32.m128_f32[0]) > 0.0 && (float)(vector_31.m128_f32[0] - amount_6) > 0.0) {
                            value_56 = *pointer_2;
                            if (value_56 > 0) {
                                value_57 = (uint32)value_56 + 1LL;
                                pointer_4 = (float *)(value_73 + 16LL * (uint32)value_56);
                                do {
                                    if (amount_1 > (float)(*(pointer_4 - 3) - vector_32.m128_f32[0]) &&
                                        amount_1 > (float)(vector_32.m128_f32[0] - *(pointer_4 - 3)) &&
                                        amount_1 > (float)(*(pointer_4 - 1) - amount_7) &&
                                        amount_1 > (float)(amount_7 - *(pointer_4 - 1)) && amount_1 > (float)(*pointer_4 - amount_6) &&
                                        amount_1 > (float)(amount_6 - *pointer_4)) {
                                        pointer_2 = pointer_6;
                                        goto LABEL_96;
                                    }
                                    --value_57;
                                    pointer_4 -= 4;
                                } while (value_57 > 1);
                                pointer_2 = pointer_6;
                                if ((int)value_56 <= 47)
                                    goto LABEL_95;
                            LABEL_132:
                                if (!value_64) {
                                    vector_4.m128_f32[0] = vector_4.m128_f32[0] + vector_4.m128_f32[0];
                                    value_20 = value_80;
                                    goto LABEL_29;
                                }
                            LABEL_134:
                                *(uint8 *)(value_81 + value_69 + 16) = 0;
                                LOW8(result) = value_77;
                                value_61 = value_85;
                                if (!(uint8)value_77) {
                                LABEL_135:
                                    result = value_61;
                                    goto LABEL_139;
                                }
                            LABEL_138:
                                result = intersect_clip_shapes((uint8)result, (uint8)value_61);
                                goto LABEL_139;
                            }
                        LABEL_95:
                            *pointer_2 = value_56 + 1;
                            value_55 = 4 * value_56;
                            pointer_2[value_55 + 2] = vector_32.m128_i32[0];
                            *(float *)&pointer_2[value_55 + 3] = amount_6;
                            *(float *)&pointer_2[value_55 + 4] = amount_7;
                            pointer_4 = (float *)&pointer_2[value_55 + 5];
                        LABEL_96:
                            *pointer_4 = vector_31.m128_f32[0];
                        }
                    }
                }
                value_70 = *(uint64 *)&buffer_1[48];
                wide_3 = *(uint128 *)&buffer_1[32];
                wide_2 = *(uint128 *)&buffer_1[16];
                wide_1 = *(uint128 *)buffer_1;
                vector_9 = (Vec128) * (uint32 *)buffer_1;
                vector_10 = (Vec128)(uint32)int_16c594;
                vector_10.m128_f32[0] = *(float *)&int_16c594 - *(float *)buffer_1;
                vector_11 = mm_and_ps(mm_cmplt_ss(vector_7, (Vec128) * (uint32 *)buffer_1), vector_10);
                vector_11.m128_f32[0] = vector_11.m128_f32[0] + vector_27.m128_f32[0];
                vector_8 = vector_11;
                goto LABEL_31;
            }
            vector_9 = (Vec128) * (uint32 *)buffer_1;
            if ((uint32)value_28) {
                value_24 = value_82;
                value_25 = value_84;
                if (*(float *)&int_16c6e8 > *(float *)buffer_1 && vector_7.m128_f32[0] >= *(float *)&int_16c6e8) {
                LABEL_131:
                    wide_3 = 0;
                    wide_2 = 0;
                    wide_1 = 0;
                    value_70 = 0;
                }
                goto LABEL_32;
            }
        LABEL_31:
            value_24 = value_82;
            value_25 = value_84;
        LABEL_32:
            value_23 = value_25 >= value_14;
            value_22 = value_76 + value_24;
            value_20 += value_76;
            value_72 += value_76;
            value_74 += value_76;
            value_21 = value_25 + 1;
            vector_7 = vector_9;
            if (value_25 + 1 == value_79)
                goto LABEL_134;
        }
    }
LABEL_139:
    value_62 = overlay_int_21f5d8;
    aIvfb[overlay_int_21f5d8] = result;
    aIiibf[value_62] = 0;
    overlay_int_21f5d8 = value_62 + 1;
    return result;
}

// Returns the shape number on top of the 32-entry stack.
int64 get_current_clip_shape(void) {
    int value_1;

    if (!overlay_int_21f5d8)
        return 0;
    value_1 = 32;
    if (overlay_int_21f5d8 < 32)
        value_1 = overlay_int_21f5d8;
    return (uint8)aIvfb[value_1 - 1];
}

// Looks up or creates the cached combination of two clip shapes.
int64 intersect_clip_shapes(uint32 arg_1, uint32 arg_2) {
    int64 value_1, value_2, value_5, i, value_7, value_8, value_10, j, k, value_11, value_13, value_16;
    uint64 value_3, value_12;
    int value_4, value_6, clip_polygon_to_edges_2, value_14;
    char value_9, value_15;
    float amount_1, amount_2, amount_3;
    uint32 *pointer_1;
    int *pointer_2;
    float *pointer_3;
    uint128 buffer_1[48];
    uint32 buffer_2[192];

    value_1 = overlay_long_21f5d0;
    memcpy_import();
    value_2 = 792LL * arg_1;
    value_16 = value_1 + value_2;
    value_3 = (AT(uint64, value_1, value_2) << 7) ^ value_13 & 0xFFFFFFFFFFFFFFFELL;
    pointer_1 = (uint32 *)(value_1 + 1592);
    value_4 = 1;
    value_5 = 1;
    for (i = 2;; i += 2) {
        if (*((uint64 *)pointer_1 - 100) == value_3)
            goto LABEL_13;
        value_6 = value_5;
        if (*(pointer_1 - 198) >= *(uint32 *)(value_1 + 792LL * value_4 + 8))
            value_6 = value_4;
        if (i == 128)
            break;
        if (*((uint64 *)pointer_1 - 1) == value_3) {
            value_5 = i;
        LABEL_13:
            *(uint32 *)(value_1 + 792 * value_5 + 8) = ++overlay_int_21f620;
            return (uint32)value_5;
        }
        value_4 = i;
        if (*pointer_1 >= *(uint32 *)(value_1 + 792LL * value_6 + 8))
            value_4 = value_6;
        value_5 += 2;
        pointer_1 += 396;
    }
    value_7 = 792LL * value_6;
    AT(uint64, value_1, value_7) = value_3;
    *(uint32 *)(value_1 + value_7 + 8) = ++overlay_int_21f620;
    value_8 = 792LL * (uint8)value_6;
    *(uint32 *)(value_1 + value_8 + 12) = 0;
    if (value_15)
        value_9 = *(uint8 *)(value_1 + value_2 + 16);
    else
        value_9 = 0;
    *(uint8 *)(value_1 + value_8 + 16) = value_9;
    if (value_14 > 0) {
        pointer_2 = (int *)(value_1 + value_8 + 12);
        value_10 = value_8 + value_1 + 16;
        for (j = 0; j != value_14; ++j) {
            clip_polygon_to_edges_2 = clip_polygon_to_edges(value_16, (int64)&buffer_1[j], buffer_2);
            if (clip_polygon_to_edges_2 > 0) {
                for (k = 0; k != clip_polygon_to_edges_2; ++k) {
                    amount_1 = *(float *)&buffer_2[4 * k];
                    amount_2 = *(float *)&buffer_2[4 * k + 2];
                    if ((float)(amount_2 - amount_1) > 0.0) {
                        amount_3 = *(float *)&buffer_2[4 * k + 1];
                        if ((float)(*(float *)&buffer_2[4 * k + 3] - amount_3) > 0.0) {
                            value_11 = *pointer_2;
                            if (value_11 <= 0)
                                goto LABEL_21;
                            value_12 = (uint32)value_11 + 1LL;
                            pointer_3 = (float *)(value_10 + 16LL * (uint32)value_11);
                            do {
                                if (*(float *)&overlay_int_16c9e0 > (float)(*(pointer_3 - 3) - amount_1) &&
                                    *(float *)&overlay_int_16c9e0 > (float)(amount_1 - *(pointer_3 - 3)) &&
                                    *(float *)&overlay_int_16c9e0 > (float)(*(pointer_3 - 1) - amount_2) &&
                                    *(float *)&overlay_int_16c9e0 > (float)(amount_2 - *(pointer_3 - 1)) &&
                                    *(float *)&overlay_int_16c9e0 > (float)(*pointer_3 - amount_3) &&
                                    *(float *)&overlay_int_16c9e0 > (float)(amount_3 - *pointer_3)) {
                                    *pointer_3 = *(float *)&buffer_2[4 * k + 3];
                                    goto LABEL_22;
                                }
                                --value_12;
                                pointer_3 -= 4;
                            } while (value_12 > 1);
                            if ((int)value_11 <= 47) {
                            LABEL_21:
                                *pointer_2 = value_11 + 1;
                                *(uint128 *)&pointer_2[4 * value_11 + 2] = *(uint128 *)&buffer_2[4 * k];
                            }
                        }
                    }
                LABEL_22:;
                }
            }
        }
    }
    return (uint32)value_6;
}

// Removes the top stack entry when it was pushed as a plain clip.
int64 pop_clip_shape(void) {
    int64 result;

    result = overlay_int_21f5d8;
    if (overlay_int_21f5d8 >= 33LL) {
        result = (uint32)(overlay_int_21f5d8 - 1);
    LABEL_3:
        overlay_int_21f5d8 = result;
        return result;
    }
    if (overlay_int_21f5d8 && !aIiibf[overlay_int_21f5d8 - 1]) {
        result = overlay_int_21f5d8 - 1LL;
        goto LABEL_3;
    }
    return result;
}

// Pushes a clip built from four corner points, combined with the current one.
int64 push_rotated_clip_shape(vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    int value_1, value_5, value_7;
    int64 result, value_4, value_6, i, value_8, value_9, value_10;
    uint8 value_2;
    Vec128 vector_5, vector_6;
    float amount_1, amount_2;
    uint64 value_3;
    uint32 *pointer_1;
    double buffer_1[7];

    value_1 = overlay_int_21f5d8;
    if (overlay_int_21f5d8) {
        result = 32;
        if (overlay_int_21f5d8 >= 32) {
            ++overlay_int_21f5d8;
            return result;
        }
        value_2 = aIvfb[overlay_int_21f5d8 - 1];
    } else {
        value_2 = 0;
    }
    vector_5 = mm_max_ps(mm_unpacklo_ps(vector_3, vector_4), (Vec128)0LL);
    mm_storel_ps(buffer_1, vector_5);
    if (vector_1.m128_f32[0] > *(float *)&int_16c81c && *(float *)&int_16c820 > vector_1.m128_f32[0] &&
        vector_2.m128_f32[0] > *(float *)&int_16c81c && *(float *)&int_16c820 > vector_2.m128_f32[0] &&
        vector_5.m128_f32[0] > *(float *)&int_16c81c && *(float *)&int_16c820 > vector_5.m128_f32[0]) {
        amount_1 = mm_shuffle_ps(vector_5, vector_5, 85).m128_f32[0];
        if (amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_1) {
            memcpy_import();
            memcpy_import();
            amount_2 = vector_1.m128_f32[0];
            value_3 = (0x100000001B3LL *
                       ((0x100000001B3LL * (value_10 ^ 0x57984997)) ^ value_10 ^ ((0x100000001B3LL * (value_10 ^ 0x57984997uLL)) >> 29))) ^
                          ((0x100000001B3LL * ((0x100000001B3LL * (value_10 ^ 0x57984997)) ^ value_10 ^
                                               ((0x100000001B3LL * (value_10 ^ 0x57984997uLL)) >> 29))) >>
                           29) |
                      1;
            value_4 = overlay_long_21f5d0;
            pointer_1 = (uint32 *)(overlay_long_21f5d0 + 1592);
            value_5 = 1;
            value_6 = 1;
            for (i = 2;; i += 2) {
                if (*((uint64 *)pointer_1 - 100) == value_3)
                    goto LABEL_27;
                value_7 = value_6;
                if (*(pointer_1 - 198) >= *(uint32 *)(overlay_long_21f5d0 + 792LL * value_5 + 8))
                    value_7 = value_5;
                if (i == 128)
                    break;
                if (*((uint64 *)pointer_1 - 1) == value_3) {
                    value_6 = i;
                LABEL_27:
                    *(uint32 *)(overlay_long_21f5d0 + 792 * value_6 + 8) = ++overlay_int_21f620;
                    LOW8(value_7) = value_6;
                    goto LABEL_28;
                }
                value_5 = i;
                if (*pointer_1 >= *(uint32 *)(overlay_long_21f5d0 + 792LL * value_7 + 8))
                    value_5 = value_7;
                value_6 += 2;
                pointer_1 += 396;
            }
            value_8 = 792LL * value_7;
            AT(uint64, overlay_long_21f5d0, value_8) = value_3;
            *(uint32 *)(value_4 + value_8 + 8) = ++overlay_int_21f620;
            value_9 = 792LL * (uint8)value_7;
            *(uint32 *)(value_4 + value_9 + 12) = 0;
            *(uint8 *)(value_4 + value_9 + 16) = 1;
            vector_6 = mm_add_ps(mm_unpacklo_ps(vector_1, vector_2), (Vec128) * (uint64 *)&buffer_1[0]);
            if ((float)(vector_6.m128_f32[0] - amount_2) > 0.0 &&
                (float)(mm_shuffle_ps(vector_6, vector_6, 85).m128_f32[0] - vector_2.m128_f32[0]) > 0.0) {
                *(uint32 *)(value_4 + value_9 + 12) = 1;
                *(float *)(value_4 + value_9 + 20) = amount_2;
                *(uint32 *)(value_4 + value_9 + 24) = vector_2.m128_i32[0];
                mm_storel_ps((double *)(value_4 + value_9 + 28), vector_6);
            }
        LABEL_28:
            if (value_2)
                LOW8(value_7) = intersect_clip_shapes(value_2, (uint8)value_7);
            value_1 = overlay_int_21f5d8;
            value_2 = value_7;
        }
    }
    aIvfb[value_1] = value_2;
    aIiibf[value_1] = 1;
    result = (uint32)(value_1 + 1);
    overlay_int_21f5d8 = value_1 + 1;
    return result;
}

// Pops the stack back to the last entry marked as a corner clip.
int64 pop_rotated_clip_shape(void) {
    int64 result;
    char *text_1;

    result = (uint32)overlay_int_21f5d8;
    if (overlay_int_21f5d8 <= 32) {
        text_1 = &aIiibf[overlay_int_21f5d8 - 1];
        while ((int)result > 0) {
            result = (uint32)(result - 1);
            if (*text_1-- != 0)
                goto LABEL_6;
        }
    } else {
        result = (uint32)(overlay_int_21f5d8 - 1);
    LABEL_6:
        overlay_int_21f5d8 = result;
    }
    return result;
}

// Creates or finds a moved copy of a clip shape by two offsets.
int64 offset_clip_shape(uint32 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result, value_2, value_4, i, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_15;
    uint64 value_1, value_13;
    int value_3;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12;
    uint32 value_14;
    int32 value_16, value_17;
    uint32 *pointer_1;
    uint8 buffer_1[772];
    uint8 buffer_2[8];

    result = arg_1;
    if ((char)arg_1 > 0 && *(uint8 *)(overlay_long_21f5d0 + 792LL * (uint8)arg_1 + 16) &&
        (vector_1.m128_f32[0] != 0.0 || vector_2.m128_f32[0] != 0.0)) {
        vector_11 = vector_1;
        vector_12 = vector_2;
        memcpy_import();
        value_16 = vector_1.m128_i32[0];
        value_17 = vector_2.m128_i32[0];
        memcpy_import();
        value_1 = (0x100000001B3LL * (value_15 ^ value_13)) ^ ((0x100000001B3LL * (value_15 ^ value_13)) >> 29);
        value_2 = overlay_long_21f5d0;
        pointer_1 = (uint32 *)(overlay_long_21f5d0 + 1592);
        value_3 = 1;
        value_4 = 1;
        for (i = 2;; i += 2) {
            if (*((uint64 *)pointer_1 - 100) == value_1)
                goto LABEL_18;
            result = (uint32)value_4;
            if (*(pointer_1 - 198) >= *(uint32 *)(overlay_long_21f5d0 + 792LL * value_3 + 8))
                result = (uint32)value_3;
            if (i == 128)
                break;
            if (*((uint64 *)pointer_1 - 1) == value_1) {
                value_4 = i;
            LABEL_18:
                *(uint32 *)(overlay_long_21f5d0 + 792 * value_4 + 8) = ++overlay_int_21f620;
                return (uint32)value_4;
            }
            value_3 = i;
            if (*pointer_1 >= *(uint32 *)(overlay_long_21f5d0 + 792LL * (int)result + 8))
                value_3 = result;
            value_4 += 2;
            pointer_1 += 396;
        }
        value_5 = 792LL * (int)result;
        AT(uint64, overlay_long_21f5d0, value_5) = value_1;
        *(uint32 *)(value_2 + value_5 + 8) = ++overlay_int_21f620;
        value_6 = 792LL * (uint8)result;
        *(uint32 *)(value_2 + value_6 + 12) = value_14;
        *(uint8 *)(value_2 + value_6 + 16) = 1;
        if ((int)value_14 <= 0)
            return result;
        if (value_14 < 4) {
            value_7 = 0;
        LABEL_23:
            vector_9 = mm_unpacklo_ps(vector_1, vector_12);
            vector_10 = mm_movelh_ps(vector_9, vector_9);
            value_10 = value_14 - value_7;
            value_11 = 16 * value_7 + 20;
            value_12 = value_6 + value_2;
            do {
                AT(Vec128, value_12, value_11) = mm_add_ps(*(Vec128 *)&buffer_2[value_11 - 856], vector_10);
                value_11 += 16;
                --value_10;
            } while (value_10);
            return result;
        }
        value_7 = value_14 & 0x7FFFFFFC;
        vector_3 = mm_shuffle_ps(vector_1, vector_1, 0);
        vector_4 = mm_shuffle_ps(vector_12, vector_12, 0);
        value_8 = value_2 + value_6 + 20;
        value_9 = 0;
        do {
            vector_5 = mm_add_ps(
                mm_movelh_ps(mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9], (Vec128) * (uint32 *)&buffer_1[value_9 + 16]),
                             mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 32], (Vec128) * (uint32 *)&buffer_1[value_9 + 48])),
                vector_3);
            vector_6 = mm_add_ps(
                mm_movelh_ps(mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 4], (Vec128) * (uint32 *)&buffer_1[value_9 + 20]),
                             mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 36], (Vec128) * (uint32 *)&buffer_1[value_9 + 52])),
                vector_4);
            vector_7 = mm_add_ps(
                mm_movelh_ps(mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 8], (Vec128) * (uint32 *)&buffer_1[value_9 + 24]),
                             mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 40], (Vec128) * (uint32 *)&buffer_1[value_9 + 56])),
                vector_3);
            vector_8 = mm_add_ps(
                mm_movelh_ps(mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 12], (Vec128) * (uint32 *)&buffer_1[value_9 + 28]),
                             mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_1[value_9 + 44], (Vec128) * (uint32 *)&buffer_1[value_9 + 60])),
                vector_4);
            *(Vec128 *)(value_8 + value_9 + 48) =
                mm_shuffle_ps(mm_shuffle_ps(vector_6, vector_5, 51), mm_unpackhi_ps(vector_7, vector_8), 226);
            *(Vec128 *)(value_8 + value_9 + 32) =
                mm_shuffle_ps(mm_unpackhi_ps(vector_5, vector_6), (Vec128)mm_unpackhi_pd((Vec128)vector_8, (Vec128)vector_7), 36);
            *(Vec128 *)(value_8 + value_9 + 16) =
                mm_shuffle_ps(mm_shuffle_ps(vector_6, vector_5, 17), mm_unpacklo_ps(vector_7, vector_8), 226);
            AT(Vec128, value_8, value_9) = mm_shuffle_ps(mm_unpacklo_ps(vector_5, vector_6), mm_movelh_ps(vector_8, vector_7), 36);
            value_9 += 64;
        } while ((uint64)((value_14 >> 2) & 0x1FFFFFFF) << 6 != value_9);
        if (value_7 != value_14)
            goto LABEL_23;
    }
    return result;
}

// Empties the clip stack.
void reset_clip_stack(void) {
    overlay_int_21f5d8 = 0;
}

// Copies a quad unclipped for no shape, otherwise clips it to the stored shape.
int64 clip_quad_to_shape(uint8 arg_1, uint128 *pointer_1, uint128 *pointer_2) {
    int64 value_1;

    if ((char)arg_1 <= 0) {
        *pointer_2 = *pointer_1;
        return 1;
    } else {
        ++overlay_int_21f620;
        value_1 = overlay_long_21f5d0 + 792LL * arg_1;
        AT(uint32, value_1, 8) = overlay_int_21f620;
        return clip_polygon_to_edges(value_1, pointer_1, pointer_2);
    }
}

// Clips a polygon against the edges of a shape one after another.
int64 clip_polygon_to_edges(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 value_2, result, value_3;
    float amount_1, amount_2, amount_3;
    Vec128 vector_1, vector_4;
    Vec128 vector_2, vector_3, vector_5, vector_6;
    uint64 value_4;
    float *pointer_1;

    value_1 = AT(uint32, arg_1, 12);
    if (value_1 <= 0)
        return 0;
    value_2 = 0;
    amount_1 = *(float *)&overlay_int_16c9e0;
    result = 0;
    do {
        vector_1 = *(Vec128 *)(arg_1 + 16 * value_2 + 20);
        vector_2.m128_u64[1] = *(uint64 *)(arg_1 + 16 * value_2 + 28);
        vector_2.m128_u64[0] = *(uint64 *)arg_2;
        vector_3.m128_u64[1] = AT(uint64, arg_2, 8);
        *(double *)vector_3.m128_u64 = vector_1.m128d_f64[0];
        vector_4 = (Vec128)mm_cmplt_ps(vector_3, vector_2);
        vector_5 = (Vec128)mm_or_pd(mm_andn_pd(vector_4, vector_1), mm_and_pd(*(Vec128 *)arg_2, vector_4));
        vector_6 = mm_cmpnle_ps(mm_sub_ps((Vec128)mm_shuffle_epi32((Vec128)vector_5, 238), vector_5), (Vec128)0LL);
        if (mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_6, vector_6)) == 3) {
            if ((int)result <= 0)
                goto LABEL_3;
            LOW32(amount_2) = mm_shuffle_ps(vector_5, vector_5, 85).m128_u32[0];
            LOW32(amount_3) = *(uint128 *)&PUT_DOWN(mm_unpackhi_pd((Vec128)vector_5, (Vec128)vector_5));
            value_4 = (uint32)result + 1LL;
            pointer_1 = (float *)(arg_3 - 4 + 16LL * (uint32)result);
            do {
                if (amount_1 > (float)(*(pointer_1 - 3) - vector_5.m128_f32[0]) &&
                    amount_1 > (float)(vector_5.m128_f32[0] - *(pointer_1 - 3)) && amount_1 > (float)(*(pointer_1 - 1) - amount_3) &&
                    amount_1 > (float)(amount_3 - *(pointer_1 - 1)) && amount_1 > (float)(*pointer_1 - amount_2) &&
                    amount_1 > (float)(amount_2 - *pointer_1)) {
                    *(uint32 *)pointer_1 = mm_shuffle_ps(vector_5, vector_5, 255).m128_u32[0];
                    goto LABEL_4;
                }
                --value_4;
                pointer_1 -= 4;
            } while (value_4 > 1);
            if ((int)result <= 47) {
            LABEL_3:
                value_3 = (int)result;
                result = (uint32)(result + 1);
                *(Vec128 *)(arg_3 + 16 * value_3) = vector_5;
                value_1 = AT(uint32, arg_1, 12);
            }
        }
    LABEL_4:
        ++value_2;
    } while (value_2 < value_1);
    return result;
}

// Resets the stack depth and use counter of clip shapes.
int64 reset_clip_shapes(void) {
    int64 result;

    result = memset();
    overlay_int_21f5d8 = 0;
    overlay_int_21f620 = 0;
    return result;
}

// Allocates the clip shape table and flags a failure.
int64 allocate_clip_shape_cache(void) {
    int64 result;

    result = malloc((int64)0x18C00LL);
    overlay_long_21f5d0 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Probably: puts a text into a ring of four messages unless it repeats the current one.
char queue_screen_message(int64 arg_1) {
    char value_1;
    int64 value_2;

    if (!arg_1)
        goto LABEL_5;
    if (overlay_long_2268b0) {
        strncpy();
        if ((uint32)strcmp())
            goto LABEL_4;
    } else {
        if (overlay_byte_226bf8 != 1) {
            value_1 = 0;
        LABEL_11:
            value_2 = 200LL * (((uint8)overlay_long_226bf0 + value_1) & 3);
            strncpy();
            overlay_data_2268d0[value_2 + 199] = 0;
            ++overlay_long_2268b0;
            return 1;
        }
        if ((uint32)get_elapsed_milliseconds() - overlay_int_226cc8 > 0xBB7 || (strncpy(), (uint32)strcmp())) {
        LABEL_4:
            value_1 = overlay_long_2268b0;
            if ((uint64)overlay_long_2268b0 >= 4) {
            LABEL_5:
                ++overlay_long_2268c0;
                return 0;
            }
            goto LABEL_11;
        }
        overlay_int_226cc8 = get_elapsed_milliseconds();
    }
    return 1;
}

// Shows the queued message for three seconds with its background lines.
void draw_screen_message(void) {
    int64 screen_size, value_2, strlen_2;
    uint64 value_1, value_4, value_5;
    char value_3;
    float amount_1, amount_2;
    char *text_1;
    uint128 *pointer_1;
    uint128 *pointer_2;
    uint128 *pointer_3;
    uint128 buffer_1[28];

    if (overlay_byte_226bf8 != 1 || (uint32)get_elapsed_milliseconds() - overlay_int_226cc8 >= 0xBB8) {
        overlay_byte_226bf8 = 0;
        if (overlay_long_2268b0) {
            memcpy_import();
            overlay_long_226bf0 = ((uint8)overlay_long_226bf0 + 1) & 3;
            --overlay_long_2268b0;
            memcpy_import();
            overlay_byte_226bf8 = 1;
            overlay_int_226cc8 = get_elapsed_milliseconds();
            ++overlay_long_2268b8;
        }
    }
    if (overlay_byte_226bf8 == 1) {
        screen_size = get_screen_size();
        if (overlay_byte_226c00) {
            amount_2 = (float)(int)screen_size / (float)HIGH_INT32(screen_size);
            text_1 = &overlay_byte_226c00;
            pointer_1 = buffer_1;
            value_1 = 0;
            do {
                value_5 = value_1;
                pointer_2 = &buffer_1[7 * value_1];
                value_2 = 1;
                strlen_2 = 0;
                do {
                    if ((text_1[value_2] & 0xDF) == 0) {
                        memcpy_import();
                        *((uint8 *)pointer_1 + value_2) = 0;
                        if (strlen_2 &&
                            measure_builtin_text_width(pointer_2, *(float *)&overlay_int_16c758, amount_2) > *(float *)&int_16c984)
                            goto LABEL_19;
                        strlen_2 = value_2;
                        if (!text_1[value_2]) {
                            strlen_2 = value_2;
                            goto LABEL_19;
                        }
                    }
                    ++value_2;
                } while (value_2 != 112);
                if (!strlen_2) {
                    strlen_2 = 111;
                    if ((uint64)strlen() <= 0x6E)
                        strlen_2 = strlen();
                }
            LABEL_19:
                memcpy_import();
                *((uint8 *)pointer_2 + strlen_2) = 0;
                text_1 = &text_1[strlen_2 - 1];
                do
                    value_3 = *++text_1;
                while (value_3 == 32);
                value_1 = value_5 + 1;
                if (!value_3)
                    break;
                pointer_1 += 7;
            } while (value_5 <= 2);
        } else {
            LOW32(value_1) = 0;
        }
        amount_1 = (float)((float)(int)value_1 * *(float *)&int_16c94c) + *(float *)&int_16c950;
        amount_2 = *(float *)&overlay_int_16c6c0 - amount_1;
        *(float *)&value_5 = amount_1;
        queue_rectangle(-602666486, 10, *(float *)&int_16c950, *(float *)&overlay_int_16c6c0 - amount_1, *(float *)&int_16c920, amount_1,
                        0.0);
        queue_rectangle(-8902456, 11, *(float *)&int_16c950, amount_2, *(float *)&overlay_int_16c924, *(float *)&value_5, 0.0);
        if (overlay_byte_1be1b8 && (int)value_1 > 0) {
            amount_2 = amount_2 + *(float *)&int_16c7c0;
            value_4 = 1;
            pointer_3 = buffer_1;
            do {
                queue_text((int64)pointer_3, -986896, 12, 0, 0, *(float *)&int_16c94c,
                           (float)((float)((int)value_4 - 1) * *(float *)&int_16c94c) + amount_2, *(float *)&overlay_int_16c758);
                if (!overlay_byte_1be1b8)
                    break;
                pointer_3 += 7;
            } while (value_4++ < (uint32)value_1);
        }
    }
}

// Stores the flag that allows drawing messages.
void set_screen_messages_enabled(char arg_1) {
    overlay_byte_1be1b8 = arg_1;
}

// Fills a record with the current message, time left and queue length.
int64 get_screen_message_state(int64 arg_1) {
    uint32 elapsed_milliseconds, value_1;
    char *text_1;

    *(uint64 *)arg_1 = 0;
    elapsed_milliseconds = 3000;
    if (overlay_byte_226bf8 == 1)
        elapsed_milliseconds = get_elapsed_milliseconds() - overlay_int_226cc8;
    text_1 = 0;
    value_1 = 3000 - elapsed_milliseconds;
    if (elapsed_milliseconds > 0xBB8)
        value_1 = 0;
    AT(uint32, arg_1, 4) = value_1;
    *(uint8 *)arg_1 = elapsed_milliseconds < 0xBB8;
    if (elapsed_milliseconds < 0xBB8)
        text_1 = &overlay_byte_226c00;
    AT(uint64, arg_1, 8) = text_1;
    AT(uint64, arg_1, 16) = overlay_long_2268b0;
    return arg_1;
}

// Returns how many messages were shown.
int64 get_screen_message_count(void) {
    return overlay_long_2268b8;
}

// Clears the message queue and enables drawing.
int64 reset_screen_messages(void) {
    overlay_long_226bf0 = 0;
    overlay_long_2268b0 = 0;
    overlay_byte_226bf8 = 0;
    overlay_byte_226c00 = 0;
    overlay_byte_1be1b8 = 1;
    return memset();
}

// Passes a text to the message queue.
int64 export_show_screen_message(int64 arg_1) {
    int64 result;

    LOW8(result) = queue_screen_message(arg_1);
    return result;
}

// Returns the width of a text in the built-in or a registered font.
int64 measure_overlay_text(int64 arg_1, uint32 arg_2, float amount_1) {
    int64 result, screen_size, screen_size_2, value_1;
    uint32 screen_size_3;

    if (arg_1) {
        if (!arg_2)
            amount_1 = convert_height_to_text_size(amount_1);
        screen_size = get_screen_size();
        screen_size_2 = get_screen_size();
        if (arg_2) {
            value_1 = arg_1;
            screen_size_3 = screen_size_2;
            measure_font_text_width(arg_2, value_1, amount_1 * (float)HIGH_INT32(screen_size_2));
            return screen_size_3;
        } else {
            measure_builtin_text_width(arg_1, amount_1, (float)(int)screen_size / (float)HIGH_INT32(screen_size));
        }
    }
    return result;
}

// Returns the height of a text line for a font and size.
vec_f4 get_overlay_line_height(int arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    float font_line_height;
    Vec128 value_1;
    uint32 value_2;

    if (arg_1) {
        value_2 = vector_1.m128_i32[0];
        font_line_height = get_font_line_height(arg_1, *(double *)vector_1.m128_u64);
        value_1 = (Vec128)value_2;
    } else {
        vector_1.m128_f32[0] = convert_height_to_text_size(vector_1.m128_f32[0]);
        value_1 = vector_1;
        font_line_height = *(float *)&int_16c878;
    }
    value_1.m128_f32[0] = value_1.m128_f32[0] * font_line_height;
    return AS(vec_f4, value_1);
}

// Tells whether drawing is allowed for the current thread and clip.
bool can_queue_overlay_drawing(void) {
    if ((uint8)get_current_clip_shape())
        return 0;
    if (overlay_int_226d10)
        return (uint32)get_current_routine_index() != overlay_int_226d14;
    return 1;
}

// Adds a rectangle with a color to the draw list.
int64 queue_rectangle_draw(float amount_1, float amount_2, float amount_3, float amount_4, float amount_5, int64 arg_1) {
    int64 result;

    result = allocate_draw_command(arg_1);
    if (result) {
        *(uint8 *)result = 0;
        AT(float, result, 12) = amount_1;
        AT(float, result, 16) = amount_2;
        AT(float, result, 20) = amount_3;
        AT(float, result, 24) = amount_4;
        AT(float, result, 28) = amount_5;
    }
    return result;
}

// Takes the next of 2200 draw records for this thread and links it into its list.
int64 allocate_draw_command(int arg_1) {
    int current_routine_index;
    int64 value_1, value_2, value_4, value_5, value_6;
    int16 value_3;
    uint64 value_7;

    if (!(uint8)arg_1)
        return 0;
    current_routine_index = get_current_routine_index();
    if (!overlay_int_226d10 || current_routine_index != overlay_int_226d14) {
        value_6 = overlay_long_226cf0;
        value_7 = AT(uint64, overlay_long_226cf0, 325600);
        if (value_7 <= 0x897) {
            AT(uint64, overlay_long_226cf0, 325600) = value_7 + 1;
            value_2 = value_6 + 148 * value_7;
        LABEL_14:
            AT(uint8, value_2, 1) = current_routine_index;
            AT(uint32, value_2, 32) = arg_1;
            AT(uint8, value_2, 3) = get_current_clip_shape();
            return value_2;
        }
        return 0;
    }
    if ((uint32)overlay_int_226d10 > 0x20)
        return 0;
    value_1 = 3LL * (uint32)(overlay_int_226d10 - 1);
    value_2 = 0;
    if (overlay_data_226d20[6 * (overlay_int_226d10 - 1)]) {
        value_3 = overlay_short_226de2;
        if (overlay_short_226de2 != -1) {
            value_4 = overlay_long_226d08;
            value_5 = 148LL * (uint16)overlay_short_226de2;
            overlay_short_226de2 = *(uint16 *)(overlay_long_226d08 + value_5 + 4);
            *(uint16 *)(overlay_long_226d08 + value_5 + 4) = -1;
            if (*(uint16 *)&overlay_data_226d20[2 * value_1 + 2] == 0xFFFF)
                *(uint16 *)&overlay_data_226d20[2 * value_1 + 2] = value_3;
            else
                *(uint16 *)(value_4 + 148LL * *(uint16 *)&overlay_data_226d20[2 * value_1 + 4] + 4) = value_3;
            *(uint16 *)&overlay_data_226d20[2 * value_1 + 4] = value_3;
            value_2 = value_5 + value_4;
            goto LABEL_14;
        }
    }
    return value_2;
}

// Adds a text with position, size and color to the draw list.
double queue_text_draw(int64 arg_1, uint32 arg_2, int arg_3, uint32 arg_4, float amount_1, float fmaxf_2, float amount_2) {
    int64 value_1, screen_size, screen_size_2, value_3, screen_size_3, screen_size_4, font_text_width_2, builtin_text_width;
    uint64 strlen_2, strlen_3;
    char value_2;
    float height_to_text_size, font_text_width, height_to_text_size_2, fmaxf_3, amount_3, amount_4, height_to_text_size_3;
    double result;
    uint32 value_4;
    uint8 *draw_command;
    uint8 *draw_command_2;
    uint8 *draw_command_3;
    uint8 *draw_command_4;
    uint8 buffer_1[116];

    value_4 = arg_2;
    amount_4 = amount_2;
    fmaxf_3 = fmaxf_2;
    if (arg_1) {
        value_1 = arg_1;
        amount_3 = amount_1;
        strlen_2 = strlen();
        if (strlen_2 > 0x6F) {
            if ((uint32)(arg_3 - 1) > 1) {
                *(uint64 *)&amount_1 = LOW32(amount_3);
            } else {
                height_to_text_size = amount_4;
                if (!arg_4)
                    height_to_text_size = convert_height_to_text_size(amount_4);
                height_to_text_size_3 = height_to_text_size;
                screen_size = get_screen_size();
                screen_size_2 = get_screen_size();
                if (arg_4)
                    font_text_width = measure_font_text_width(arg_4, arg_1, height_to_text_size_3 * (float)HIGH_INT32(screen_size_2)) /
                                      (float)(int)screen_size_2;
                else
                    font_text_width =
                        measure_builtin_text_width(arg_1, height_to_text_size_3, (float)(int)screen_size / (float)HIGH_INT32(screen_size));
                value_3 = LOW32(amount_3);
                *(float *)&value_3 = amount_3 - (float)(font_text_width * overlay_data_16d078[arg_3 == 1]);
                *(uint64 *)&amount_1 = value_3;
            }
            if (*(float *)&int_16c594 > amount_1) {
                do {
                    strlen_3 = 111;
                    if (strlen_2 < 0x6F)
                        strlen_3 = strlen_2;
                    if (strlen_2 > 0x6F) {
                        do {
                            if ((AT(uint8, value_1, strlen_3) & 0xC0) != 0x80)
                                break;
                            if (--strlen_3 < 2)
                                break;
                        } while (strlen_3 < strlen_2);
                    }
                    amount_3 = amount_1;
                    memcpy_import();
                    buffer_1[strlen_3] = 0;
                    height_to_text_size_2 = amount_4;
                    if (!arg_4)
                        height_to_text_size_2 = convert_height_to_text_size(amount_4);
                    height_to_text_size_3 = height_to_text_size_2;
                    screen_size_3 = get_screen_size();
                    screen_size_4 = get_screen_size();
                    if (arg_4) {
                        HIGH32(font_text_width_2) = 0;
                        *(float *)&font_text_width_2 =
                            measure_font_text_width(arg_4, buffer_1, height_to_text_size_3 * (float)HIGH_INT32(screen_size_4)) /
                            (float)(int)screen_size_4;
                    } else {
                        builtin_text_width = LOW32(height_to_text_size_3);
                        *(float *)&builtin_text_width = measure_builtin_text_width(
                            buffer_1, height_to_text_size_3, (float)(int)screen_size_3 / (float)HIGH_INT32(screen_size_3));
                        font_text_width_2 = builtin_text_width;
                    }
                    *(float *)&font_text_width_2 = *(float *)&font_text_width_2 + amount_3;
                    if (*(float *)&font_text_width_2 > *(float *)&int_16c598) {
                        height_to_text_size_3 = *(float *)&font_text_width_2;
                        draw_command_3 = (uint8 *)allocate_draw_command(value_4);
                        font_text_width_2 = LOW32(height_to_text_size_3);
                        if (draw_command_3) {
                            draw_command_4 = draw_command_3;
                            *draw_command_3 = 1;
                            memcpy_import();
                            memset();
                            font_text_width_2 = LOW32(height_to_text_size_3);
                            draw_command_4[2] = 0;
                            *((uint32 *)draw_command_4 + 2) = arg_4;
                            *((float *)draw_command_4 + 3) = amount_3;
                            *((float *)draw_command_4 + 4) = fmaxf_3;
                            *((uint32 *)draw_command_4 + 5) = 0;
                            *((float *)draw_command_4 + 6) = amount_4;
                        }
                    }
                    *(uint64 *)&amount_1 = (uint32)int_16c594;
                    if (*(float *)&int_16c594 <= *(float *)&font_text_width_2)
                        break;
                    value_1 += strlen_3;
                    *(uint64 *)&amount_1 = font_text_width_2;
                    strlen_2 -= strlen_3;
                } while (strlen_2);
            }
        } else {
            draw_command = (uint8 *)allocate_draw_command(value_4);
            if (draw_command) {
                *draw_command = 1;
                draw_command_2 = draw_command;
                memcpy_import();
                value_2 = 0;
                memset();
                if ((uint32)(arg_3 - 1) < 2)
                    value_2 = arg_3;
                draw_command_2[2] = value_2;
                *((uint32 *)draw_command_2 + 2) = arg_4;
                *((float *)draw_command_2 + 3) = amount_3;
                *((float *)draw_command_2 + 4) = fmaxf_3;
                *((uint32 *)draw_command_2 + 5) = 0;
                *(uint64 *)&amount_1 = LOW32(amount_4);
                *((float *)draw_command_2 + 6) = amount_4;
            }
        }
    }
    *(float *)&result = amount_1;
    return result;
}

// Adds a picture with alpha to the draw list.
int64 queue_full_texture_draw(int arg_1, float amount_1, float amount_2, float amount_3, float amount_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;
    Vec128 vector_2;
    uint16 value_1;
    uint16 buffer_1[5];

    value_1 = 0;
    buffer_1[0] = 0;
    result = get_packed_texture_size(arg_1, &value_1, buffer_1);
    if (amount_3 > 0.0 && (uint8)result) {
        vector_2 = (Vec128)(uint32)int_16c594;
        vector_2.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_1.m128_f32[0])));
        result = allocate_draw_command(
            (int)(float)((float)(mm_andnot_ps(mm_cmplt_ss(vector_1, (Vec128)0LL), vector_2).m128_f32[0] * *(float *)&int_16c898) +
                         *(float *)&int_16c700) |
            0xFFFFFF00);
        if (result) {
            *(uint8 *)result = 2;
            AT(uint32, result, 8) = arg_1;
            AT(uint8, result, 2) = 0;
            AT(float, result, 12) = amount_1;
            AT(float, result, 16) = amount_2;
            AT(float, result, 20) = amount_3;
            AT(float, result, 24) = amount_4;
        }
    }
    return result;
}

// Adds a picture with a given color to the draw list.
int64 queue_texture_region_draw(int64 arg_1, uint32 arg_2, float amount_1, float amount_2, float amount_3, float amount_4) {
    int64 result;
    uint16 value_1;
    uint16 buffer_1[9];

    value_1 = 0;
    buffer_1[0] = 0;
    result = get_packed_texture_size(arg_1, &value_1, buffer_1);
    if (amount_3 > 0.0 && (uint8)result) {
        result = allocate_draw_command(arg_2);
        if (result) {
            *(uint8 *)result = 2;
            AT(uint32, result, 8) = arg_1;
            AT(uint8, result, 2) = 0;
            AT(float, result, 12) = amount_1;
            AT(float, result, 16) = amount_2;
            AT(float, result, 20) = amount_3;
            AT(float, result, 24) = amount_4;
        }
    }
    return result;
}

// Adds a picture with texture coordinates and alpha to the draw list.
int64 queue_texture_uv_draw(int64 arg_1, float amount_1, float amount_2, float amount_3, float amount_4, float amount_5, float amount_6,
                            float amount_7, float amount_8) {
    int64 result;
    Vec128 vector_1;
    uint16 value_1;
    float a5a;
    float *pointer_1;
    uint16 buffer_1[5];

    value_1 = 0;
    buffer_1[0] = 0;
    result = get_packed_texture_size(arg_1, &value_1, buffer_1);
    if (amount_4 > 0.0 && amount_3 > 0.0 && amount_7 > 0.0 && (uint8)result) {
        vector_1 = (Vec128)(uint32)int_16c594;
        vector_1.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, a5a)));
        result = allocate_draw_command(
            (int)(float)((float)(mm_andnot_ps(mm_cmplt_ss((Vec128)LOW32(a5a), (Vec128)0LL), vector_1).m128_f32[0] * *(float *)&int_16c898) +
                         *(float *)&int_16c700) |
            0xFFFFFF00);
        if (result) {
            *(uint8 *)result = 2;
            AT(uint32, result, 8) = arg_1;
            AT(uint8, result, 2) = 1;
            pointer_1 = (float *)result;
            result = memcpy_import();
            pointer_1[3] = amount_5;
            pointer_1[4] = amount_6;
            pointer_1[5] = amount_7;
            pointer_1[6] = amount_8;
        }
    }
    return result;
}

// Adds a picture with color and texture coordinates to the draw list.
int64 queue_colored_texture_uv_draw(int64 arg_1, uint32 arg_2, float amount_1, float amount_2, float amount_3, float amount_4,
                                    float amount_5, float amount_6, float amount_7, float amount_8, int64 arg_3) {
    int64 result;
    uint16 value_1;
    float *pointer_1;
    uint16 buffer_1[9];

    value_1 = 0;
    buffer_1[0] = 0;
    result = get_packed_texture_size(arg_1, &value_1, buffer_1);
    if (amount_4 > 0.0 && amount_3 > 0.0 && amount_7 > 0.0 && (uint8)result) {
        result = allocate_draw_command(arg_2);
        if (result) {
            *(uint8 *)result = 2;
            AT(uint32, result, 8) = arg_1;
            AT(uint8, result, 2) = 1;
            pointer_1 = (float *)result;
            result = memcpy_import();
            pointer_1[3] = amount_5;
            pointer_1[4] = amount_6;
            pointer_1[5] = amount_7;
            pointer_1[6] = amount_8;
        }
    }
    return result;
}

// Adds a picture with a packed flag and limited alpha to the draw list.
int64 queue_texture_alpha_draw(uint32 arg_1, int arg_2, float amount_1, float amount_2, float amount_3, float amount_4) {
    int64 result;
    int value_1, add_packed_texture_flag_2, add_packed_texture_flag_3;
    uint16 value_2, value_4;
    int16 value_3, value_5;
    float amount_5, amount_6;

    amount_5 = amount_4;
    amount_6 = amount_3;
    result = get_current_clip_shape();
    if (amount_4 > 0.0 && amount_6 > 0.0 && !(uint8)result) {
        value_1 = 128;
        if ((uint8)arg_2 < 0x80u)
            value_1 = (uint8)arg_2;
        if ((uint8)arg_2) {
            add_packed_texture_flag_2 = add_packed_texture_flag(arg_1);
            value_4 = 0;
            value_5 = 0;
            result = get_packed_texture_size(add_packed_texture_flag_2, &value_4, &value_5);
            if (amount_6 > 0.0) {
                if ((uint8)result) {
                    result = allocate_draw_command(arg_2 & 0xFFFFFF00 | ((uint32)(255 * value_1 + 64) >> 7));
                    if (result) {
                        *(uint8 *)result = 2;
                        AT(uint32, result, 8) = add_packed_texture_flag_2;
                        AT(uint8, result, 2) = 0;
                        AT(float, result, 12) = amount_1;
                        AT(float, result, 16) = amount_2;
                        AT(float, result, 20) = amount_6;
                        AT(float, result, 24) = amount_5;
                    }
                }
            }
            if ((uint8)arg_2 >= 0x81u) {
                add_packed_texture_flag_3 = add_packed_texture_flag(arg_1);
                value_2 = 0;
                value_3 = 0;
                result = get_packed_texture_size(add_packed_texture_flag_3, &value_2, &value_3);
                if (amount_6 > 0.0) {
                    if ((uint8)result) {
                        result = allocate_draw_command(arg_2 & 0xFFFFFF00 | ((255 * ((uint32)(uint8)arg_2 - value_1) + 64) >> 7));
                        if (result) {
                            *(uint8 *)result = 2;
                            AT(uint32, result, 8) = add_packed_texture_flag_3;
                            AT(uint8, result, 2) = 0;
                            AT(float, result, 12) = amount_1;
                            AT(float, result, 16) = amount_2;
                            AT(float, result, 20) = amount_6;
                            AT(float, result, 24) = amount_5;
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Sorts and draws all queued commands of the frame.
void submit_overlay_draw_lists(void) {
    int64 value_1, value_3, value_4, value_5, value_10, value_11, value_12, value_14, value_15, value_16, screen_size, screen_size_2,
        screen_size_3, value_20;
    int64 value_24;
    uint64 value_2, value_6, value_7, value_8, value_9, clip_quad_to_shape_3, value_21;
    bool is_routine_in_marked_yield_2;
    int elapsed_milliseconds, value_13, clip_quad_to_shape_2, value_25, value_26;
    double set_draw_clip_rectangle_2, set_draw_clip_rectangle_3, set_draw_clip_rectangle_4, amount_4;
    uint8 value_17, value_22;
    uint32 value_18;
    float font_text_width, amount_1, amount_2, font_line_height, fminf_2, fmaxf_2, fmaxf_3, amount_3, amount_5, amount_6, amount_7;
    char value_19, value_23;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    int128 wide_1;
    char *text_1;
    uint64 *pointer_1;
    char *text_2;
    uint8 *pointer_2;
    float *pointer_3;
    float buffer_1[194];
    double buffer_2[2];
    uint8 buffer_3[112];

    reset_clip_stack();
    value_1 = overlay_long_226cf8;
    if (AT(uint64, overlay_long_226cf8, 325600)) {
        text_1 = (char *)(overlay_long_226cf8 + 1);
        value_2 = 0;
        value_3 = 0;
        do {
            if (is_routine_in_marked_yield(*text_1)) {
                if (value_2 != value_3)
                    memcpy_import();
                ++value_3;
            }
            ++value_2;
            text_1 += 148;
        } while (value_2 < AT(uint64, value_1, 325600));
    } else {
        value_3 = 0;
    }
    AT(uint64, value_1, 325600) = value_3;
    value_4 = overlay_long_226cf0;
    if (AT(uint64, overlay_long_226cf0, 325600)) {
        value_5 = 0;
        value_6 = 0;
        do {
            if (AT(uint64, overlay_long_226cf8, 325600) >= 0x898u) {
                pointer_1 = (uint64 *)(value_4 + 325600);
                goto LABEL_18;
            }
            is_routine_in_marked_yield_2 = is_routine_in_marked_yield(*(char *)(value_4 + value_5 + 1));
            value_4 = overlay_long_226cf0;
            if (!is_routine_in_marked_yield_2) {
                ++AT(uint64, overlay_long_226cf8, 325600);
                memcpy_import();
            }
            ++value_6;
            value_7 = AT(uint64, value_4, 325600);
            value_5 += 148;
        } while (value_6 < value_7);
        pointer_1 = (uint64 *)(value_4 + 325600);
        if (!value_7) {
            value_8 = 0;
            goto LABEL_25;
        }
    LABEL_18:
        text_2 = (char *)(value_4 + 1);
        value_9 = 0;
        value_8 = 0;
        do {
            if (is_routine_in_marked_yield(*text_2)) {
                if (value_9 != value_8)
                    memcpy_import();
                ++value_8;
            }
            ++value_9;
            text_2 += 148;
        } while (value_9 < *pointer_1);
    } else {
        value_8 = 0;
        pointer_1 = (uint64 *)(overlay_long_226cf0 + 325600);
    }
LABEL_25:
    *pointer_1 = value_8;
    memcpy_import();
    value_10 = overlay_long_226d00;
    AT(uint64, overlay_long_226d00, 325600) = AT(uint64, overlay_long_226cf8, 325600);
    elapsed_milliseconds = get_elapsed_milliseconds();
    build_overlay_draw_batches(value_10, elapsed_milliseconds);
    value_11 = overlay_long_226d00;
    value_12 = AT(uint64, overlay_long_226d00, 325600);
    if (value_12) {
        value_13 = -1;
        while (!AT(uint64, value_11, 325600)) {
        LABEL_65:
            if (value_13 <= 30) {
                ++value_13;
                if (value_12)
                    continue;
            }
            goto LABEL_67;
        }
        value_26 = (char)value_13;
        value_14 = 0;
        value_25 = value_13;
        while (1) {
            value_15 = 148 * value_14;
            if (value_13 != *(char *)(value_11 + 148 * value_14 + 1))
                goto LABEL_32;
            set_draw_option_flag(value_26);
            value_16 = overlay_long_226d00;
            pointer_2 = (uint8 *)(overlay_long_226d00 + value_15);
            screen_size = get_screen_size();
            HIGH32(set_draw_clip_rectangle_2) = 0;
            *(float *)&set_draw_clip_rectangle_2 = (float)(int)screen_size / (float)HIGH_INT32(screen_size);
            if ((uint8)convert_draw_command(pointer_2, &amount_3, *(float *)&set_draw_clip_rectangle_2))
                break;
        LABEL_31:
            --value_12;
            value_11 = overlay_long_226d00;
            value_13 = value_25;
        LABEL_32:
            if ((uint64)++value_14 >= AT(uint64, value_11, 325600))
                goto LABEL_65;
        }
        value_17 = *(uint8 *)(value_16 + value_15 + 3);
        if (!value_17) {
            if (value_23)
                set_draw_clip_rectangle_2 = set_draw_clip_rectangle((int128 *)&vector_4);
            replay_draw_command(&amount_3, set_draw_clip_rectangle_2);
            goto LABEL_30;
        }
        if (value_23) {
            vector_5 = vector_4;
            if (LOW8(amount_3) != 1)
                goto LABEL_48;
        } else {
            vector_5 =
                mm_movelh_ps((Vec128) * (uint64 *)&amount_4, mm_add_ps((Vec128) * (uint64 *)&buffer_2[0], (Vec128) * (uint64 *)&amount_4));
            if (LOW8(amount_3) != 1)
                goto LABEL_48;
        }
        value_24 = value_12;
        amount_6 = *(float *)&amount_4;
        amount_7 = amount_5;
        value_18 = value_22;
        screen_size_2 = get_screen_size();
        screen_size_3 = get_screen_size();
        if (value_18)
            font_text_width =
                measure_font_text_width(value_18, buffer_3, amount_7 * (float)HIGH_INT32(screen_size_3)) / (float)(int)screen_size_3;
        else
            font_text_width = measure_builtin_text_width(buffer_3, amount_7, (float)(int)screen_size_2 / (float)HIGH_INT32(screen_size_2));
        vector_5.m128_f32[2] = amount_6 + font_text_width;
        amount_1 = *((float *)&amount_4 + 1);
        amount_2 = amount_5;
        font_line_height = *(float *)&int_16c878;
        value_12 = value_24;
        if (value_22) {
            amount_6 = *((float *)&amount_4 + 1);
            amount_7 = amount_5;
            font_line_height = get_font_line_height(value_22, AS_DOUBLE(int_16c878));
            amount_2 = amount_7;
            amount_1 = amount_6;
        }
        vector_5.m128_f32[3] = amount_1 + (float)(amount_2 * font_line_height);
        value_17 = *(uint8 *)(value_16 + value_15 + 3);
    LABEL_48:
        clip_quad_to_shape_2 = clip_quad_to_shape(value_17, &vector_5, buffer_1);
        value_19 = LOW8(amount_3);
        if (LOW8(amount_3) == 1) {
            wide_1 = *(uint128 *)buffer_1;
            fminf_2 = buffer_1[0];
            if (clip_quad_to_shape_2 >= 2) {
                vector_1 = (Vec128) * (uint64 *)((char *)&wide_1 + 4);
                fmaxf_2 = *((float *)&wide_1 + 3);
                value_20 = 4;
                do {
                    fmaxf_3 = fmaxf_2;
                    fminf_2 = AS(float, fminf(AS(vec_f4, buffer_1[value_20]), AS(vec_f4, fminf_2)));
                    vector_2 = (Vec128) * (uint64 *)&buffer_1[value_20 + 1];
                    vector_3 = mm_cmplt_ps(mm_shuffle_ps(mm_shuffle_ps(vector_1, vector_2, 1), vector_2, 226),
                                           mm_shuffle_ps(mm_shuffle_ps(vector_2, vector_1, 1), vector_1, 226));
                    vector_1 = mm_or_ps(mm_andnot_ps(vector_3, vector_1), mm_and_ps(vector_2, vector_3));
                    fmaxf_2 = AS(float, fmaxf(AS(vec_f4, buffer_1[value_20 + 3]), AS(vec_f4, fmaxf_3)));
                    value_20 += 4;
                } while (4LL * (uint32)clip_quad_to_shape_2 != value_20);
                mm_storel_ps((double *)((char *)&wide_1 + 4), vector_1);
                *((float *)&wide_1 + 3) = fmaxf_2;
            }
            *(float *)&wide_1 = fminf_2;
            if (!clip_quad_to_shape_2)
                goto LABEL_30;
            set_draw_clip_rectangle_3 = set_draw_clip_rectangle(&wide_1);
            replay_draw_command(&amount_3, set_draw_clip_rectangle_3);
            value_19 = LOW8(amount_3);
        }
        if (clip_quad_to_shape_2 > 0 && value_19 != 1) {
            clip_quad_to_shape_3 = (uint32)clip_quad_to_shape_2;
            value_21 = 1;
            pointer_3 = buffer_1;
            do {
                if (value_19) {
                    set_draw_clip_rectangle_4 = set_draw_clip_rectangle((int128 *)pointer_3);
                } else {
                    amount_4 = *(double *)pointer_3;
                    set_draw_clip_rectangle_4 = amount_4;
                    mm_storel_ps(buffer_2, mm_sub_ps((Vec128) * ((uint64 *)pointer_3 + 1), (Vec128) * (uint64 *)&amount_4));
                }
                replay_draw_command(&amount_3, set_draw_clip_rectangle_4);
                if (value_21 >= clip_quad_to_shape_3)
                    break;
                pointer_3 += 4;
                ++value_21;
                value_19 = LOW8(amount_3);
            } while (LOW8(amount_3) != 1);
        }
    LABEL_30:
        set_draw_clip_rectangle(0);
        goto LABEL_31;
    }
LABEL_67:
    set_draw_option_flag(127);
}

// Starts a new recorded draw list when none is open. Careful: this C does not know where the original gets rdi
// from; the ELF uses the exact code.
int64 open_draw_recording_list(void) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    result = 0xFFFFFFFFLL;
    if (!overlay_int_226d10)
        return allocate_draw_recording_list(value_1);
    return result;
}

// Takes a free list of 32 and sets up its records.
int64 allocate_draw_recording_list(int64 arg_1) {
    uint64 value_1, value_6;
    int64 value_2, value_4, result;
    bool value_3;
    int16 value_5, value_8;
    char value_7;
    uint16 *pointer_1;
    uint8 *pointer_2;

    LOW32(value_1) = arg_1;
    if (!overlay_byte_226de0) {
        pointer_1 = (uint16 *)(overlay_long_226d08 + 4);
        value_2 = 0;
        do {
            *pointer_1 = value_2 + 1;
            pointer_1[74] = value_2 + 2;
            pointer_1[148] = value_2 + 3;
            value_3 = value_2 == 380;
            value_4 = value_2 + 4;
            value_5 = value_2 + 4;
            if (value_3)
                value_5 = -1;
            pointer_1[222] = value_5;
            pointer_1 += 296;
            value_2 = value_4;
        } while (value_4 != 384);
        overlay_short_226de2 = 0;
        overlay_byte_226de0 = 1;
    }
    if ((uint32)value_1) {
        if ((uint32)value_1 > 0x20)
            return result;
    } else {
        pointer_2 = &overlay_data_226d20;
        value_1 = 0;
        do {
            value_6 = value_1;
            value_7 = *pointer_2;
            ++value_1;
            pointer_2 += 6;
        } while (value_6 <= 0x1E && value_7);
        if (value_7)
            return result;
        *(pointer_2 - 6) = 1;
        *((uint32 *)pointer_2 - 1) = -1;
    }
    if (*((uint8 *)&overlay_data_226d20 + 6 * (uint32)(value_1 - 1))) {
        value_8 = *((uint16 *)&overlay_data_226d20 + 3 * (uint32)(value_1 - 1) + 1);
        if (value_8 != -1) {
            *(uint16 *)(overlay_long_226d08 + 148LL * *((uint16 *)&overlay_data_226d20 + 3 * (uint32)(value_1 - 1) + 2) + 4) =
                overlay_short_226de2;
            overlay_short_226de2 = value_8;
        }
        *((uint16 *)&overlay_data_226d20 + 3 * (uint32)(value_1 - 1) + 2) = -1;
        *((uint16 *)&overlay_data_226d20 + 3 * (uint32)(value_1 - 1) + 1) = -1;
        overlay_int_226d10 = value_1;
        overlay_int_226d14 = get_current_routine_index();
        return (uint32)value_1;
    }
    return result;
}

// Ends the recording of a draw list.
void close_draw_recording_list(void) {
    overlay_int_226d10 = 0;
}

// Moves every command of a recorded list and its clips by two offsets.
int64 offset_recorded_draw_list(int arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int64 result, value_2, value_5;
    uint16 value_1;
    uint8 value_3;
    int value_4;
    int16 value_6, value_8;
    char value_7, value_9;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    Vec128 vector_3;
    uint8 buffer_1[28];

    result = (uint32)(arg_1 - 1);
    if ((uint32)result <= 0x1F) {
        result = 3LL * (uint32)result;
        if (*((uint8 *)&overlay_data_226d20 + 2 * result)) {
            if (overlay_int_226d10 != arg_1) {
                value_1 = *((uint16 *)&overlay_data_226d20 + result + 1);
                if (value_1 != 0xFFFF) {
                    result = overlay_long_226d08;
                    vector_3 = mm_unpacklo_ps(vector_1, vector_2);
                    do {
                        value_2 = 148LL * value_1;
                        value_8 = AT(uint16, result, value_2);
                        value_9 = *(uint8 *)(result + value_2 + 2);
                        value_3 = *(uint8 *)(result + value_2 + 3);
                        *(uint128 *)buffer_1 = *(uint128 *)(result + value_2 + 4);
                        *(uint128 *)&buffer_1[12] = *(uint128 *)(result + value_2 + 16);
                        value_4 = *(uint32 *)(result + value_2 + 32);
                        wide_2 = *(uint128 *)(result + value_2 + 52);
                        wide_3 = *(uint128 *)(result + value_2 + 68);
                        wide_4 = *(uint128 *)(result + value_2 + 84);
                        wide_5 = *(uint128 *)(result + value_2 + 100);
                        wide_6 = *(uint128 *)(result + value_2 + 116);
                        wide_7 = *(uint128 *)(result + value_2 + 132);
                        wide_1 = *(uint128 *)(result + value_2 + 36);
                        result = allocate_draw_command(value_4);
                        if (!result)
                            break;
                        value_5 = result;
                        value_6 = AT(uint16, result, 4);
                        value_7 = AT(uint8, value_5, 1);
                        AT(uint8, value_5, 2) = value_9;
                        *(uint16 *)value_5 = value_8;
                        AT(uint8, value_5, 3) = value_3;
                        AT(uint128, value_5, 4) = *(uint128 *)buffer_1;
                        AT(uint128, value_5, 16) = *(uint128 *)&buffer_1[12];
                        AT(uint32, value_5, 32) = value_4;
                        AT(uint128, value_5, 36) = wide_1;
                        AT(uint128, value_5, 52) = wide_2;
                        AT(uint128, value_5, 68) = wide_3;
                        AT(uint128, value_5, 84) = wide_4;
                        AT(uint128, value_5, 100) = wide_5;
                        AT(uint128, value_5, 116) = wide_6;
                        AT(uint128, value_5, 132) = wide_7;
                        AT(uint16, value_5, 4) = value_6;
                        AT(uint8, value_5, 1) = value_7;
                        AT(uint8, value_5, 3) =
                            offset_clip_shape(value_3, AS(vec_f4, *(double *)vector_1.m128_u64), AS(vec_f4, *(double *)vector_2.m128_u64));
                        mm_storel_ps((double *)(value_5 + 12), mm_add_ps((Vec128)AT(uint64, value_5, 12), vector_3));
                        result = overlay_long_226d08;
                        value_1 = *(uint16 *)(overlay_long_226d08 + value_2 + 4);
                    } while (value_1 != 0xFFFF);
                }
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_28aea;

// Checks a list number and frees it. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 free_draw_recording_list(int arg_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if ((uint32)(arg_1 - 1) > 0x1F || !overlay_data_226d20[6 * (arg_1 - 1)])
        continue_at(inside_28aea);
    return return_draw_list_records(arg_1, value_2, value_1, overlay_data_226d20);
}

// Returns the list's records to the free chain and marks it unused. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 return_draw_list_records(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, value_1;
    int16 value_2;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_1 = arg_4 + 2 * result;
    value_2 = AT(uint16, value_1, 2);
    if (value_2 != -1) {
        *(uint16 *)(overlay_long_226d08 + 148LL * *(uint16 *)(arg_4 + 2 * result + 4) + 4) = overlay_short_226de2;
        overlay_short_226de2 = value_2;
    }
    *(uint16 *)(arg_4 + 2 * result + 4) = -1;
    AT(uint16, value_1, 2) = -1;
    *(uint8 *)value_1 = 0;
    if (overlay_int_226d10 == arg_1)
        overlay_int_226d10 = 0;
    return result;
}

// Tells whether a recorded list number is in use.
bool is_draw_list_in_use(int arg_1) {
    uint32 value_1;

    value_1 = arg_1 - 1;
    return value_1 <= 0x1F && overlay_data_226d20[6 * value_1] != 0;
}

// Converts each command of a recorded list and passes it to a callback.
int64 for_each_draw_list_command(int arg_1, void (*pointer_1)(uint8 *, int64), int64 arg_2, float amount_1) {
    int64 result, value_1, value_2;
    float amount_2;
    uint8 buffer_1[176];

    amount_2 = amount_1;
    result = (uint32)(arg_1 - 1);
    if ((uint32)result <= 0x1F) {
        result = 3LL * (uint32)result;
        if (*((uint8 *)&overlay_data_226d20 + 2 * result)) {
            if (overlay_int_226d10 != arg_1) {
                result = *((uint16 *)&overlay_data_226d20 + result + 1);
                if ((uint16)result != 0xFFFF) {
                    value_1 = overlay_long_226d08;
                    do {
                        value_2 = 148LL * (uint16)result;
                        if ((uint8)convert_draw_command((uint8 *)(value_2 + value_1), buffer_1, amount_2))
                            pointer_1(buffer_1, arg_2);
                        value_1 = overlay_long_226d08;
                        result = *(uint16 *)(overlay_long_226d08 + value_2 + 4);
                    } while ((uint16)result != 0xFFFF);
                }
            }
        }
    }
    return result;
}

// Turns a queued command into screen quad data by its type.
int64 convert_draw_command(uint8 *pointer_1, int64 arg_1, float amount_1) {
    uint32 value_1, value_3, value_4;
    int value_2, strip_packed_texture_flag_2, value_6;
    float amount_2, height_to_text_size, font_text_width, amount_3, amount_4, amount_5, amount_6;
    bool is_overlay_texture_id_2;
    uint8 value_5;
    int64 screen_size;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint64 value_7, value_8;
    uint16 value_9;
    float *pointer_2;
    uint16 buffer_1[21];

    amount_6 = amount_1;
    memset();
    *(uint8 *)arg_1 = *pointer_1;
    AT(uint32, arg_1, 28) = swap_bytes32(*((uint32 *)pointer_1 + 8));
    AT(uint128, arg_1, 8) = AT(uint128, pointer_1, 12);
    value_2 = *pointer_1;
    LOW8(value_1) = 1;
    if (value_2 != 2) {
        if (value_2 != 1) {
            if (!*pointer_1)
                AT(uint32, arg_1, 24) = *((uint32 *)pointer_1 + 7);
            return value_1;
        }
        value_3 = 0;
        if (is_registered_font_id(*((uint32 *)pointer_1 + 2)))
            value_3 = *((uint32 *)pointer_1 + 2);
        AT(uint8, arg_1, 36) = value_3;
        amount_2 = *((float *)pointer_1 + 6);
        if (value_3) {
            pointer_2 = (float *)(arg_1 + 32);
            AT(float, arg_1, 32) = amount_2;
            if (!pointer_1[2])
                goto LABEL_27;
        } else {
            height_to_text_size = convert_height_to_text_size(amount_2);
            pointer_2 = (float *)(arg_1 + 32);
            AT(float, arg_1, 32) = height_to_text_size;
            AT(float, arg_1, 12) = AT(float, arg_1, 12) - convert_text_size_to_height(height_to_text_size);
            if (!pointer_1[2])
                goto LABEL_27;
        }
        value_1 = (uint32)pointer_1 + 36;
        amount_5 = *pointer_2;
        screen_size = get_screen_size();
        if (value_3)
            font_text_width = measure_font_text_width(value_3, (int64)(pointer_1 + 36), amount_5 * (float)HIGH_INT32(screen_size)) /
                              (float)(int)screen_size;
        else
            font_text_width = measure_builtin_text_width((int64)(pointer_1 + 36), amount_5, amount_6);
        value_6 = pointer_1[2];
        LOW8(value_1) = 1;
        if (value_6 == 2) {
            amount_3 = AT(float, arg_1, 8) - font_text_width;
            goto LABEL_26;
        }
        if (value_6 == 1) {
            amount_3 = (float)(font_text_width * *(float *)&int_16c744) + AT(float, arg_1, 8);
        LABEL_26:
            AT(float, arg_1, 8) = amount_3;
        }
    LABEL_27:
        AT(uint64, arg_1, 16) = 0;
        memcpy_import();
        return value_1;
    }
    value_9 = 0;
    buffer_1[0] = 0;
    if (!(uint8)get_packed_texture_size(*((uint32 *)pointer_1 + 2), &value_9, buffer_1))
        return 0;
    value_4 = *((uint32 *)pointer_1 + 2);
    AT(uint32, arg_1, 40) = value_4;
    strip_packed_texture_flag_2 = strip_packed_texture_flag(value_4);
    is_overlay_texture_id_2 = is_overlay_texture_id(strip_packed_texture_flag_2);
    value_5 = pointer_1[2];
    if (is_overlay_texture_id_2) {
        if (value_5 == 1) {
            memcpy_import();
            memcpy_import();
        } else {
            mm_storel_ps((double *)&value_8, mm_cvtepi32_ps(mm_insert_epi16(mm_cvtsi32_si128(value_9), buffer_1[0], 2)));
        }
        if (*((float *)pointer_1 + 6) <= 0.0) {
            amount_4 = (float)(*((float *)pointer_1 + 5) * *((float *)&value_8 + 1)) / *(float *)&value_8;
            goto LABEL_34;
        }
    } else {
        if (value_5 != 1) {
            if (*((float *)pointer_1 + 6) > 0.0)
                return value_1;
            amount_4 = (float)((float)buffer_1[0] * *((float *)pointer_1 + 5)) / (float)value_9;
        LABEL_34:
            AT(float, arg_1, 20) = amount_4 * amount_6;
            return value_1;
        }
        memcpy_import();
        vector_1 = (Vec128) * ((uint32 *)pointer_1 + 5);
        vector_2 = (Vec128) * ((uint32 *)pointer_1 + 6);
        vector_3 = (Vec128)value_8;
        if (vector_2.m128_f32[0] <= 0.0) {
            vector_2 = mm_shuffle_ps((Vec128)value_8, (Vec128)value_8, 85);
            vector_2.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] * vector_1.m128_f32[0]) / *(float *)&value_8) * amount_6;
        }
        AT(uint8, arg_1, 44) = 1;
        AT(Vec128, arg_1, 48) = mm_movelh_ps((Vec128)AT(uint64, pointer_1, 12),
                                             mm_add_ps(mm_unpacklo_ps(vector_1, vector_2), (Vec128)AT(uint64, pointer_1, 12)));
        vector_4 = mm_div_ps(mm_shuffle_ps(mm_movelh_ps(vector_2, AT(Vec128, pointer_1, 20)), AT(Vec128, pointer_1, 20), 226), vector_3);
        mm_storel_ps((double *)(arg_1 + 8), mm_sub_ps((Vec128)AT(uint64, pointer_1, 12), mm_mul_ps((Vec128)value_7, vector_4)));
        AT(float, arg_1, 16) = (float)value_9 * vector_4.m128_f32[0];
        AT(float, arg_1, 20) = mm_shuffle_ps(vector_4, vector_4, 85).m128_f32[0] * (float)buffer_1[0];
    }
    return value_1;
}

// Clears the draw list counters.
int64 reset_overlay_draw_lists(void) {
    AT(uint64, overlay_long_226cf8, 325600) = 0;
    AT(uint64, overlay_long_226cf0, 325600) = 0;
    reset_clip_shapes();
    reset_draw_batch_counter();
    overlay_int_226d10 = 0;
    overlay_byte_226de0 = 0;
    return memset();
}

// Sends one queued command to the matching game drawing routine.
int64 replay_draw_command(float *pointer_1, double amount_1) {
    int value_1;
    int64 result;

    value_1 = *(uint8 *)pointer_1;
    if (value_1 == 1) {
        LOW8(result) = queue_text((int64)(pointer_1 + 16), *((uint32 *)pointer_1 + 7), 0, *((uint8 *)pointer_1 + 36), 0, pointer_1[2],
                                  pointer_1[3], pointer_1[8]);
    } else if (value_1 == 2) {
        return queue_picture(*((uint32 *)pointer_1 + 10), *((uint32 *)pointer_1 + 7), 0, (int64)(pointer_1 + 16), pointer_1[2],
                             pointer_1[3], pointer_1[4], pointer_1[5]);
    } else {
        LOW8(result) = queue_rectangle(*((uint32 *)pointer_1 + 7), 0, pointer_1[2], pointer_1[3], pointer_1[4], pointer_1[5], pointer_1[6]);
    }
    return result;
}

// Allocates the draw command buffers and flags a failure.
int64 allocate_overlay_draw_lists(void) {
    int64 result;

    overlay_long_226cf0 = malloc((int64)0x4F7E8LL);
    if (overlay_long_226cf0)
        memset();
    else
        byte_2056c1 = 1;
    overlay_long_226cf8 = malloc((int64)0x4F7E8LL);
    if (overlay_long_226cf8)
        memset();
    else
        byte_2056c1 = 1;
    overlay_long_226d00 = malloc((int64)0x4F7E8LL);
    if (overlay_long_226d00)
        memset();
    else
        byte_2056c1 = 1;
    result = malloc(56832);
    overlay_long_226d08 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Builds vertex batches from the queued commands, grouped by texture.
uint64 build_overlay_draw_batches(int64 arg_1, int arg_2) {
    int64 value_1, value_4, i, value_5, j, value_6, value_8, value_9, value_10, value_12, value_13, value_16, value_20, value_21;
    int64 value_23, value_24, value_26, value_27, value_28, value_29, value_30, value_31, value_33, value_39, value_40, value_41, value_42,
        value_45;
    int64 value_46, value_47, value_50, value_51, value_53, value_54, value_56, value_57, value_58, value_59, value_62;
    int value_2, value_19, value_35, value_36, value_44;
    uint64 value_3, value_7, value_11, value_14, value_15, value_17, value_18, value_34, value_43, result, value_49, value_55, value_60,
        value_61;
    uint8 value_22, value_37;
    uint16 value_25, value_52;
    bool value_32, value_48;
    char value_38;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16;
    uint32 value_63, value_64;
    char *text_1;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint16 *pointer_3;
    uint8 *pointer_4;
    uint8 *pointer_5;

    value_1 = arg_1;
    value_2 = ++overlay_int_226df8;
    value_3 = AT(uint64, arg_1, 325600);
    value_4 = overlay_long_226df0;
    for (i = 0; i != 2048; i += 64) {
        *(uint128 *)(value_4 + 2 * i + 422464) = -1;
        *(uint128 *)(value_4 + 2 * i + 422480) = -1;
        *(uint128 *)(value_4 + 2 * i + 422496) = -1;
        *(uint128 *)(value_4 + 2 * i + 422512) = -1;
        *(uint128 *)(value_4 + 2 * i + 422528) = -1;
        *(uint128 *)(value_4 + 2 * i + 422544) = -1;
        *(uint128 *)(value_4 + 2 * i + 422560) = -1;
        *(uint128 *)(value_4 + 2 * i + 422576) = -1;
    }
    value_5 = 152;
    for (j = 0; j != 2296; ++j) {
        if (*(uint8 *)(value_4 + value_5 + 19)) {
            if ((uint32)(arg_2 - *(uint32 *)(value_4 + value_5 + 8)) < 0x15F) {
                value_6 = ((uint16)AT(uint64, value_4, value_5) ^ (uint16)WORD2(AT(uint64, value_4, value_5))) & 0x7FF;
                *(uint16 *)((char *)0x68240LL + 2 * j + value_4) = *(uint16 *)((char *)0x6723CLL + 2 * value_6 + value_4 + 4);
                *(uint16 *)((char *)0x6723CLL + 2 * value_6 + value_4 + 4) = j;
            } else {
                *(uint8 *)(value_4 + value_5 + 19) = 0;
            }
        }
        value_5 += 184;
    }
    value_61 = value_3;
    if (value_3) {
        text_1 = (char *)(arg_1 + 1);
        value_7 = value_3;
        do {
            if (*text_1 >= 0) {
                value_8 = *text_1 & 0xF;
                if (overlay_data_226e00[value_8] != value_2) {
                    overlay_data_226e00[value_8] = value_2;
                    ++overlay_data_226e40[value_8];
                }
            }
            text_1 += 148;
            --value_7;
        } while (value_7);
        value_9 = value_1 + 37;
        value_10 = 0;
        value_11 = 0;
        do {
            value_12 = *(uint8 *)(value_1 + 148 * value_10 + 1);
            if ((value_12 & 0x80u) != 0LL)
                goto LABEL_19;
            value_57 = value_10;
            pointer_5 = (uint8 *)value_9;
            value_13 = value_1;
            value_14 = 0x100000001B3LL * ((value_12 | (*(uint8 *)(value_1 + 148 * value_10) << 8)) ^ 0xCBF29CE484222325LL);
            value_59 = 148 * value_10;
            memcpy_import();
            memcpy_import();
            value_15 = value_14 ^ (((uint64)value_63 << 32) | value_64);
            value_1 = value_13;
            memcpy_import();
            memcpy_import();
            value_16 = value_59;
            value_17 = 0x100000001B3LL * ((0x100000001B3LL * value_15) ^ (((uint64)value_63 << 32) | value_64));
            value_18 = (0x100000001B3LL * (value_17 ^ *(uint32 *)(value_13 + value_59 + 32))) ^
                       ((0x100000001B3LL * (value_17 ^ *(uint32 *)(value_13 + value_59 + 32))) >> 29);
            value_19 = AT(uint8, value_13, value_59);
            if (value_19 == 1) {
                value_21 = 0x100000001B3LL * (*(uint8 *)(value_13 + value_59 + 2) ^ value_18);
                value_22 = *(uint8 *)(value_13 + value_59 + 36);
                if (value_22) {
                    pointer_1 = pointer_5;
                    value_3 = value_61;
                    do {
                        value_20 = 0x100000001B3LL * (value_21 ^ value_22);
                        value_22 = *pointer_1++;
                        value_21 = value_20;
                    } while (value_22);
                    goto LABEL_32;
                }
            } else {
                if (value_19 == 2) {
                    value_20 = 0x100000001B3LL * (*(uint32 *)(value_13 + value_59 + 8) ^ value_18);
                    if (*(uint8 *)(value_13 + value_59 + 2))
                        value_20 =
                            0x100000001B3LL *
                            ((0x100000001B3LL *
                              ((0x100000001B3LL *
                                ((0x100000001B3LL *
                                  ((0x100000001B3LL *
                                    ((0x100000001B3LL *
                                      ((0x100000001B3LL *
                                        ((0x100000001B3LL *
                                          ((0x100000001B3LL *
                                            ((0x100000001B3LL *
                                              ((0x100000001B3LL *
                                                ((0x100000001B3LL *
                                                  ((0x100000001B3LL *
                                                    ((0x100000001B3LL *
                                                      ((0x100000001B3LL *
                                                        ((0x100000001B3LL * (*(uint8 *)(value_13 + value_59 + 36) ^ (uint64)value_20)) ^
                                                         *(uint8 *)(value_13 + value_59 + 37))) ^
                                                       *(uint8 *)(value_13 + value_59 + 38))) ^
                                                     *(uint8 *)(value_13 + value_59 + 39))) ^
                                                   *(uint8 *)(value_13 + value_59 + 40))) ^
                                                 *(uint8 *)(value_13 + value_59 + 41))) ^
                                               *(uint8 *)(value_13 + value_59 + 42))) ^
                                             *(uint8 *)(value_13 + value_59 + 43))) ^
                                           *(uint8 *)(value_13 + value_59 + 44))) ^
                                         *(uint8 *)(value_13 + value_59 + 45))) ^
                                       *(uint8 *)(value_13 + value_59 + 46))) ^
                                     *(uint8 *)(value_13 + value_59 + 47))) ^
                                   *(uint8 *)(value_13 + value_59 + 48))) ^
                                 *(uint8 *)(value_13 + value_59 + 49))) ^
                               *(uint8 *)(value_13 + value_59 + 50))) ^
                             *(uint8 *)(value_13 + value_59 + 51));
                    goto LABEL_31;
                }
                memcpy_import();
                memcpy_import();
                value_16 = value_59;
                value_21 = 0x100000001B3LL * (value_18 ^ (((uint64)value_63 << 32) | value_64));
            }
            value_20 = value_21;
        LABEL_31:
            value_3 = value_61;
        LABEL_32:
            pointer_2 = (uint8 *)(value_13 + value_16 + 1);
            value_23 = overlay_long_226df0;
            value_24 = ((uint16)value_20 ^ WORD2(value_20)) & 0x7FF;
            value_25 = *(uint16 *)((char *)0x6723CLL + 2 * value_24 + overlay_long_226df0 + 4);
            if (value_25 == 0xFFFF) {
            LABEL_35:
                value_28 = 2296;
                if (value_11 >= 0x8F9)
                    value_28 = value_11;
                value_29 = 184 * value_11 + overlay_long_226df0 - 184;
                value_30 = value_29;
                while (value_11 <= 0x8F7) {
                    ++value_11;
                    value_30 += 184;
                    value_31 = value_29 + 184;
                    value_32 = AT(uint8, value_29, 355) == 0;
                    value_29 += 184;
                    if (value_32) {
                        pointer_4 = pointer_2;
                        memcpy_import();
                        AT(uint64, value_31, 152) = value_20;
                        AT(uint32, value_31, 160) = arg_2;
                        AT(uint32, value_31, 164) = overlay_int_226df8;
                        value_10 = value_57;
                        AT(uint16, value_31, 168) = value_57;
                        AT(uint32, value_31, 176) = overlay_data_226e40[*pointer_4 & 0xF];
                        AT(uint32, value_31, 170) = 256;
                        value_33 = overlay_long_226df0;
                        value_34 = 0xD37A6F4DE9BD37A7LL * ((value_30 - overlay_long_226df0) >> 3);
                        *(uint16 *)((char *)0x68240LL + 2 * (uint16)value_34 + overlay_long_226df0) =
                            *(uint16 *)((char *)0x6723CLL + 2 * value_24 + overlay_long_226df0 + 4);
                        *(uint16 *)((char *)0x6723CLL + 2 * value_24 + value_33 + 4) = value_34;
                        value_1 = arg_1;
                        value_3 = value_61;
                        goto LABEL_18;
                    }
                }
                value_11 = value_28;
                value_1 = arg_1;
                value_3 = value_61;
            } else {
                while (1) {
                    value_26 = value_25;
                    value_27 = 184LL * value_25;
                    if (*(uint64 *)(overlay_long_226df0 + value_27 + 152) == value_20)
                        break;
                    value_25 = *(uint16 *)((char *)0x68240LL + 2 * value_26 + overlay_long_226df0);
                    if (value_25 == 0xFFFF)
                        goto LABEL_35;
                }
                value_35 = *(uint32 *)(overlay_long_226df0 + value_27 + 164);
                value_36 = overlay_int_226df8;
                if (value_35 != overlay_int_226df8) {
                    value_10 = value_57;
                    if (value_35 + 1 == overlay_int_226df8) {
                        value_37 = *(uint8 *)(overlay_long_226df0 + value_27 + 170);
                        if (value_37 <= 3u) {
                            value_38 = value_37 + 1;
                            *(uint8 *)(overlay_long_226df0 + value_27 + 170) = value_38;
                            if (value_38 == 4)
                                *(uint8 *)(value_23 + value_27 + 172) = 0;
                        }
                    } else {
                        *(uint8 *)(overlay_long_226df0 + value_27 + 172) =
                            (uint32)(arg_2 - *(uint32 *)(overlay_long_226df0 + value_27 + 160)) < 0x15F;
                        *(uint8 *)(value_23 + value_27 + 170) = 0;
                        *(uint8 *)(value_23 + value_27 + 173) =
                            (uint32)(overlay_data_226e40[*pointer_2 & 0xF] - *(uint32 *)(value_23 + value_27 + 176)) >= 2;
                    }
                    *(uint32 *)(value_23 + value_27 + 160) = arg_2;
                    *(uint32 *)(value_23 + value_27 + 164) = value_36;
                    *(uint16 *)(value_23 + value_27 + 168) = value_57;
                    *(uint32 *)(value_23 + value_27 + 176) = overlay_data_226e40[*pointer_2 & 0xF];
                LABEL_18:
                    value_9 = (int64)pointer_5;
                    goto LABEL_19;
                }
            }
            value_9 = (int64)pointer_5;
            value_10 = value_57;
        LABEL_19:
            ++value_10;
            value_9 += 148;
        } while (value_10 != value_3);
    }
    value_39 = value_1;
    value_40 = value_1 + 36;
    value_41 = -(int64)value_3;
    value_42 = 0;
    pointer_3 = overlay_data_226e80;
    amount_1 = *(float *)&int_16c7c4;
    amount_2 = *(float *)&overlay_int_16c5a4;
    value_43 = 0;
    value_44 = arg_2;
    value_62 = -(int64)value_3;
    while (2) {
        result = overlay_long_226df0;
        value_45 = 184 * value_42;
        if (!*(uint8 *)(overlay_long_226df0 + 184 * value_42 + 171))
            goto LABEL_50;
        if (!*(uint8 *)(overlay_long_226df0 + value_45 + 172))
            goto LABEL_50;
        value_46 = overlay_long_226df0 + value_45;
        if (!*(uint8 *)(overlay_long_226df0 + value_45 + 173) && overlay_data_226e00[AT(uint8, value_46, 1) & 0xF] == overlay_int_226df8)
            goto LABEL_50;
        if (*(uint32 *)(overlay_long_226df0 + value_45 + 164) == overlay_int_226df8 ||
            (uint32)(value_44 - *(uint32 *)(overlay_long_226df0 + value_45 + 160)) > 0x15E)
            goto LABEL_50;
        if (!value_3) {
        LABEL_72:
            overlay_data_226e80[value_43] = value_42;
            if (value_43) {
                result = value_43 + 1;
                value_51 = overlay_long_226df0;
                value_52 = *(uint16 *)(overlay_long_226df0 + 184LL * (uint16)value_42 + 168);
                do {
                    value_53 = overlay_data_226e80[value_43 - 1];
                    if (*(uint16 *)(value_51 + 184 * value_53 + 168) <= value_52)
                        break;
                    value_32 = value_43 == 1;
                    overlay_data_226e80[value_43 - 1] = value_42;
                    overlay_data_226e80[value_43--] = value_53;
                } while (!value_32);
                value_43 = result;
                value_41 = value_62;
            } else {
                value_43 = 1;
            }
            goto LABEL_50;
        }
        value_60 = value_43;
        value_47 = value_46 + 36;
        value_48 = 1;
        value_49 = 1;
        value_50 = value_40;
        do {
            result = *(uint8 *)(value_50 - 36);
            if (*(uint16 *)(value_50 - 36) != *(uint16 *)value_46)
                goto LABEL_60;
            vector_1.m128_i32[0] = *(uint32 *)(value_50 - 24);
            vector_2 = (Vec128)AT(uint32, value_46, 12);
            if (vector_1.m128_f32[0] == vector_2.m128_f32[0] && *(float *)(value_50 - 20) == AT(float, value_46, 16))
                break;
            amount_3 = vector_1.m128_f32[0] - vector_2.m128_f32[0];
            vector_3 = (Vec128)AT(uint32, value_46, 12);
            vector_3.m128_f32[0] = vector_2.m128_f32[0] - vector_1.m128_f32[0];
            vector_4 = mm_cmplt_ss(vector_2, vector_1);
            if (AS_FLOAT(mm_andnot_ps(vector_4, vector_3).m128_u32[0] | LOW32(amount_3) & vector_4.m128_i32[0]) <= amount_1) {
                vector_5.m128_i32[0] = *(uint32 *)(value_50 - 20);
                vector_6 = (Vec128)AT(uint32, value_46, 16);
                amount_4 = vector_5.m128_f32[0] - vector_6.m128_f32[0];
                vector_7 = vector_6;
                vector_7.m128_f32[0] = vector_6.m128_f32[0] - vector_5.m128_f32[0];
                vector_8 = mm_cmplt_ss(vector_6, vector_5);
                if (AS_FLOAT(mm_andnot_ps(vector_8, vector_7).m128_u32[0] | LOW32(amount_4) & vector_8.m128_i32[0]) <= amount_1) {
                    vector_9.m128_i32[0] = *(uint32 *)(value_50 - 16);
                    vector_10 = (Vec128)AT(uint32, value_46, 20);
                    amount_5 = vector_9.m128_f32[0] - vector_10.m128_f32[0];
                    vector_11 = vector_10;
                    vector_11.m128_f32[0] = vector_10.m128_f32[0] - vector_9.m128_f32[0];
                    vector_12 = mm_cmplt_ss(vector_10, vector_9);
                    if (AS_FLOAT(mm_andnot_ps(vector_12, vector_11).m128_u32[0] | LOW32(amount_5) & vector_12.m128_i32[0]) <= amount_2) {
                        vector_13.m128_i32[0] = *(uint32 *)(value_50 - 12);
                        vector_14 = (Vec128)AT(uint32, value_46, 24);
                        amount_6 = vector_13.m128_f32[0] - vector_14.m128_f32[0];
                        vector_15 = vector_14;
                        vector_15.m128_f32[0] = vector_14.m128_f32[0] - vector_13.m128_f32[0];
                        vector_16 = mm_cmplt_ss(vector_14, vector_13);
                        if (AS_FLOAT(mm_andnot_ps(vector_16, vector_15).m128_u32[0] | LOW32(amount_6) & vector_16.m128_i32[0]) <=
                            amount_2) {
                            if ((uint32)result == 2) {
                                result = *(uint32 *)(value_50 - 28);
                                if ((uint32)result == AT(uint32, value_46, 8))
                                    break;
                            } else {
                                if ((uint32)result != 1)
                                    break;
                                value_58 = value_47;
                                value_56 = value_40;
                                result = strcmp();
                                value_47 = value_58;
                                amount_2 = *(float *)&overlay_int_16c5a4;
                                amount_1 = *(float *)&int_16c7c4;
                                value_41 = value_62;
                                value_40 = value_56;
                                value_3 = value_61;
                                if (!(uint32)result)
                                    break;
                            }
                        }
                    }
                }
            }
        LABEL_60:
            value_48 = value_49 < value_3;
            value_50 += 148;
            result = value_41 + value_49++ + 1;
        } while (result != 1);
        value_39 = arg_1;
        value_44 = arg_2;
        pointer_3 = overlay_data_226e80;
        value_43 = value_60;
        if (!value_48)
            goto LABEL_72;
    LABEL_50:
        if (++value_42 != 2296)
            continue;
        break;
    }
    if (value_43) {
        value_54 = value_39;
        result = AT(uint64, value_39, 325600);
        if (result <= 0x897) {
            value_55 = 1;
            do {
                AT(uint64, value_54, 325600) = result + 1;
                result = memcpy_import();
                if (value_55 >= value_43)
                    break;
                ++value_55;
                ++pointer_3;
                result = AT(uint64, value_54, 325600);
            } while (result < 0x898);
        }
    }
    return result;
}

// Sets the batch counter to zero.
int64 reset_draw_batch_counter(void) {
    memset();
    overlay_int_226df8 = 0;
    memset();
    return memset();
}

// Allocates the batch vertex buffer and flags a failure.
int64 allocate_draw_vertex_buffer(void) {
    int64 result;

    result = malloc((int64)0x69430LL);
    overlay_long_226df0 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Probably: stores a value after a stack check.
int64 set_blip_cover_callback(int64 arg_1) {
    return memcpy_import();
}

// Exported wrapper that opens a recorded draw list.
int64 export_begin_draw_list(void) {
    return open_draw_recording_list();
}

// Exported wrapper for ending a recorded draw list.
int64 export_end_draw_list(void) {
    int64 result;

    close_draw_recording_list();
    return result;
}

// Exported wrapper that moves a recorded draw list.
int64 export_offset_draw_list(int64 arg_1, double amount_1, double amount_2) {
    return offset_recorded_draw_list(arg_1, AS(vec_f4, amount_1), AS(vec_f4, amount_2));
}

// Exported wrapper that frees a recorded draw list.
int64 export_free_draw_list(int64 arg_1) {
    return free_draw_recording_list(arg_1);
}

// Selects the recorded draw list shown on the phone after checking it.
char set_phone_draw_list(int64 arg_1) {
    if ((uint32)arg_1 && !is_draw_list_in_use(arg_1))
        return 0;
    is_phone_open();
    overlay_int_22bb40 = arg_1;
    return 1;
}

// Composes the phone's recorded list and overlay into the phone's texture and logs it. Careful: this C does not
// know where the original gets edx from; the ELF uses the exact code.
char draw_onto_phone_screen(void) {
    bool compose_overlay, is_draw_list_in_use_2, install_sprite_hooks_2;
    int value_1, value_3, value_4, overlay_texture_address, value_5, overlay_texture_address_2, value_6, overlay_texture_address_3, value_7,
        overlay_texture_address_4, value_8, value_10, value_12;
    uint64 value_2, value_9, value_13, value_14;
    int64 screen_size, value_11;
    double amount_1;
    float amount_2, amount_3;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    compose_overlay = compose_overlay_into_texture();
    if (overlay_int_22bb40)
        is_draw_list_in_use_2 = is_draw_list_in_use(overlay_int_22bb40);
    else
        is_draw_list_in_use_2 = 0;
    if ((is_draw_list_in_use_2 || compose_overlay) && is_phone_open()) {
        install_sprite_hooks_2 = install_sprite_hooks() && overlay_int_1be994 == 0;
        value_10 = 0;
        value_9 = 0;
        enumerate_game_textures(match_phone_screen_texture, &value_9);
        value_1 = value_9;
        value_11 = value_9;
        LOW8(value_12) = value_10;
        value_2 = HIGH32(value_9);
        value_14 = HIGH16(value_9);
        if (long_22bb38 && ((uint32)long_22bb48 != (uint32)value_9 || !overlay_byte_22bb58)) {
            measure_text_length_import();
            ((long (*)())long_22bb38)(&value_9, 96);
            if (!overlay_byte_22bb58)
                enumerate_game_textures(log_found_texture, 0);
            overlay_byte_22bb58 = 1;
        }
        value_13 = value_2;
        int_22bb50 = value_12;
        long_22bb48 = value_11;
        value_3 = overlay_int_22bb54 + 1;
        value_4 = 0;
        if (install_sprite_hooks_2)
            value_4 = value_1;
        if (value_1)
            value_3 = 0;
        overlay_int_22bb54 = value_3;
        set_sprite_adjust_target(value_4);
        ensure_overlay_frame_prepared();
        if (install_sprite_hooks_2 && value_1 != 0 && (value_9 = value_1, !call_drawing_native(5, &value_9, 1u, 0))) {
            if (compose_overlay) {
                overlay_texture_address_3 = get_overlay_texture_address(0);
                draw_sprite_default_color(overlay_texture_address_3, value_7, 255, 255, 255, 255, 0.0, 0.0, AS_DOUBLE(int_16c594),
                                          AS_DOUBLE(int_16c700));
                call_drawing_native(4, &value_9, 0xFu, 0);
                overlay_texture_address_4 = get_overlay_texture_address(1);
                draw_sprite_default_color(overlay_texture_address_4, value_8, 255, 255, 255, 255, 0.0, AS_DOUBLE(int_16c700),
                                          AS_DOUBLE(int_16c594), AS_DOUBLE(int_16c700));
                call_drawing_native(4, &value_9, 0xFu, 0);
            }
            if (is_draw_list_in_use_2)
                for_each_draw_list_command((uint32)overlay_int_22bb40, draw_phone_quad_callback, &value_11,
                                           (float)(uint16)value_13 / (float)(uint16)value_14);
            value_9 = 0;
            LOW8(screen_size) = call_drawing_native(5, &value_9, 1u, 0);
        } else {
            LOW8(screen_size) = (uint32)overlay_int_22bb54 < 0x2E;
            if ((uint32)overlay_int_22bb54 >= 0x2E || !install_sprite_hooks_2) {
                LOW32(value_13) = overlay_int_1be998;
                amount_2 = *(float *)&overlay_int_1be99c;
                LOW32(value_14) = overlay_int_1be9a0;
                screen_size = get_screen_size();
                if (compose_overlay) {
                    *(float *)&value_14 = *(float *)&value_14 * *(float *)&int_16c700;
                    amount_3 = (float)((float)HIGH_INT32(screen_size) * *(float *)&value_14) / (float)(int)screen_size;
                    *(float *)&value_13 = *(float *)&value_13 - amount_3;
                    overlay_texture_address = get_overlay_texture_address(0);
                    draw_sprite_default_color(overlay_texture_address, value_5, 255, 255, 255, 255, AS_DOUBLE((uint64)(uint32)value_13),
                                              AS_DOUBLE((uint64)AS_UINT32((float)(0.0 * *(float *)&value_14) + amount_2)),
                                              AS_DOUBLE((uint64)LOW32(amount_3)), AS_DOUBLE((uint64)(uint32)value_14));
                    call_drawing_native(4, &value_9, 0xFu, 0);
                    overlay_texture_address_2 = get_overlay_texture_address(1);
                    *(uint64 *)&amount_1 = LOW32(amount_2);
                    *(float *)&amount_1 = amount_2 + *(float *)&value_14;
                    draw_sprite_default_color(overlay_texture_address_2, value_6, 255, 255, 255, 255, AS_DOUBLE((uint64)(uint32)value_13),
                                              amount_1, AS_DOUBLE((uint64)LOW32(amount_3)), AS_DOUBLE((uint64)(uint32)value_14));
                    LOW8(screen_size) = call_drawing_native(4, &value_9, 0xFu, 0);
                }
                if (is_draw_list_in_use_2)
                    LOW8(screen_size) =
                        for_each_draw_list_command((uint32)overlay_int_22bb40, draw_phone_command_scaled, 0, *(float *)&int_16c700);
            }
        }
    } else {
        set_sprite_adjust_target(0);
    }
    return screen_size;
}

// Forwards a quad with its texture coordinates to the draw routine.
int64 draw_phone_quad_callback(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    return draw_overlay_item(arg_1, AT(uint16, arg_2, 4) | ((uint64)AT(uint16, arg_2, 6) << 32), amount_1, amount_2);
}

// Scales one queued command to the phone screen area and draws it.
int64 draw_phone_command_scaled(int64 arg_1, double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 screen_size, value_1;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    double amount_3;
    float amount_4;
    uint8 buffer_1[8];
    double buffer_2[2];

    screen_size = get_screen_size();
    vector_4 = (Vec128)(uint32)overlay_int_1be9a0;
    vector_5 = (Vec128)(uint32)overlay_int_1be998;
    vector_1.m128_f32[0] =
        (float)((float)HIGH_INT32(screen_size) * (float)(*(float *)&int_16c700 * *(float *)&overlay_int_1be9a0)) / (float)(int)screen_size;
    vector_7 = vector_1;
    vector_6 = (Vec128)(uint32)overlay_int_1be99c;
    memcpy_import();
    vector_2 = vector_5;
    vector_2.m128_f32[0] = vector_5.m128_f32[0] - vector_1.m128_f32[0];
    amount_3 = *(double *)vector_4.m128_u64;
    vector_3 = mm_unpacklo_ps(vector_1, vector_4);
    mm_storel_ps((double *)&value_1, mm_add_ps(mm_mul_ps((Vec128)AT(uint64, arg_1, 8), vector_3), mm_unpacklo_ps(vector_2, vector_6)));
    mm_storel_ps(buffer_2, mm_mul_ps((Vec128)AT(uint64, arg_1, 16), vector_3));
    vector_2.m128_i32[1] = HIGH32(amount_3);
    amount_4 = *(float *)&amount_3 * AT(float, arg_1, 32);
    vector_2.m128_f32[0] = amount_4;
    return draw_overlay_item(buffer_1, screen_size, *(double *)vector_2.m128_u64, amount_3);
}

// Clears the phone screen functions and state.
void reset_phone_screen_state(void) {
    block_22bb28 = 0;
    block_22bb18 = 0;
    block_22bb08 = 0;
    block_22baf8 = 0;
    block_22bae8 = 0;
    overlay_int_22bb54 = 0;
    long_22bb38 = 0;
    overlay_int_22bb40 = 0;
    long_22bb48 = 0;
    LOW8(int_22bb50) = 0;
    overlay_byte_22bb58 = 0;
}

// Finds or creates a texture for a key with the given callbacks, updating its size.
int64 create_shared_overlay_texture(int arg_1, int64 arg_2, int arg_3, int arg_4, int64 (*pointer_1)(uint64, int64, uint64),
                                    void (*arg_5)(void)) {
    int64 result, value_1, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16,
        value_21;
    int64 value_23, value_25, value_26, value_28, value_31, value_32, value_33, value_35, value_37, value_38, value_39;
    int value_2, value_4, value_17, value_18, value_19, value_20, value_30, value_36, value_40;
    uint32 value_3, value_22, value_34;
    uint64 value_6, value_24, value_27, value_29;
    uint32 *pointer_2;
    uint64 *pointer_3;
    int64 *pointer_4;
    int64 *pointer_5;

    if (overlay_int_22e400 <= 0) {
        LOW32(pointer_3) = 0;
    } else {
        pointer_2 = &overlay_data_22e42c;
        pointer_3 = 0;
        while (*pointer_2 != arg_1) {
            pointer_3 = (uint64 *)((char *)pointer_3 + 1);
            pointer_2 += 8;
            if ((uint64 *)(uint32)overlay_int_22e400 == pointer_3) {
                LOW32(pointer_3) = overlay_int_22e400;
                break;
            }
        }
    }
    result = 0xFFFFFFFFLL;
    if (arg_4 <= 0x2000 && arg_3 <= 0x2000 && arg_2 && arg_3 > 0 && arg_4 > 0 && (uint32)pointer_3 != 64 &&
        (arg_1 < 0 || (uint32)pointer_3 != overlay_int_22e400)) {
        value_1 = 32LL * (uint32)pointer_3;
        pointer_4 = (int64 *)((char *)&data_22e410 + value_1);
        value_2 = arg_4;
        if (arg_3 > arg_4)
            value_2 = arg_3;
        value_3 = (uint32)(value_2 + 2047) >> 11;
        value_4 = 1;
        value_5 = 1;
        value_24 = (uint16)((uint16)arg_3 / (uint16)value_3);
        if ((uint32)value_24 >= 2)
            value_5 = (uint16)((uint16)arg_3 / (uint16)value_3);
        value_34 = (uint32)(value_2 + 2047) >> 11;
        value_27 = (uint16)((uint16)arg_4 / (uint16)value_3);
        if ((uint16)((uint16)arg_4 / (uint16)value_3) >= 2u)
            value_4 = (uint16)((uint16)arg_4 / (uint16)value_3);
        value_36 = value_4;
        value_33 = value_5;
        value_6 = (uint32)(4 * value_5 * value_4);
        value_35 = 32LL * (uint32)pointer_3;
        value_30 = value_2;
        if (value_6 > *(uint64 *)((char *)&data_22e410 + value_1 + 8)) {
            if (overlay_long_22ec10 + value_6 - *(uint64 *)((char *)&data_22e410 + value_1 + 8) > 0x2000000)
                return 0xFFFFFFFFLL;
            pointer_5 = (int64 *)((char *)&data_22e410 + value_1);
            value_7 = pointer_1(value_6, arg_2, (uint16)((uint16)arg_4 % (uint16)value_3));
            result = 0xFFFFFFFFLL;
            if (!value_7)
                return result;
            value_40 = (int)pointer_3;
            pointer_3 = (uint64 *)((char *)&data_22e410 + value_35 + 8);
            if (*pointer_5)
                arg_5();
            overlay_long_22ec10 += value_6 - *pointer_3;
            *pointer_5 = value_7;
            *pointer_3 = value_6;
            LOW32(pointer_3) = value_40;
            pointer_4 = pointer_5;
            value_2 = value_30;
        }
        if ((uint32)(value_2 - 1) > 0x7FF) {
            value_28 = *pointer_4;
            value_8 = arg_2;
            value_9 = arg_2 + 16;
            value_29 = 4 * (uint32)arg_3 * (uint64)value_34;
            value_25 = 4 * value_34;
            value_10 = 4LL * (uint32)arg_3;
            value_11 = 0;
            do {
                value_26 = value_11;
                value_23 = value_28 + 4 * value_33 * value_11;
                value_39 = value_8;
                value_12 = value_8;
                value_13 = value_9;
                value_14 = 0;
                value_32 = value_9;
                do {
                    value_31 = value_14;
                    value_15 = 0;
                    value_37 = value_12;
                    value_38 = value_13;
                    value_16 = value_13;
                    value_17 = 0;
                    value_18 = 0;
                    value_19 = 0;
                    value_20 = 0;
                    do {
                        value_21 = 0;
                        do {
                            value_22 = *(uint32 *)(value_12 + 4 * value_21);
                            value_17 += (uint8)value_22;
                            value_18 += BYTE1(value_22);
                            value_19 += BYTE2(value_22);
                            value_20 += HIGH8(value_22);
                            ++value_21;
                        } while (value_34 != value_21);
                        ++value_15;
                        value_16 += value_10;
                        value_12 += value_10;
                    } while (value_15 != value_34);
                    *(uint32 *)(value_23 + 4 * value_14++) = ((((value_34 * value_34) >> 1) + value_17) / (value_34 * value_34)) |
                                                             (((((value_34 * value_34) >> 1) + value_18) / (value_34 * value_34)) << 8) |
                                                             (((((value_34 * value_34) >> 1) + value_19) / (value_34 * value_34)) << 16) |
                                                             (((((value_34 * value_34) >> 1) + value_20) / (value_34 * value_34)) << 24);
                    value_13 = value_25 + value_38;
                    value_12 = value_25 + value_37;
                } while (value_31 + 1 < value_24);
                value_11 = value_26 + 1;
                value_9 = value_29 + value_32;
                value_8 = value_29 + value_39;
            } while (value_26 + 1 < value_27);
        } else {
            memcpy_import();
        }
        *(uint32 *)((char *)&data_22e410 + value_35 + 16) = value_33;
        *(uint32 *)((char *)&data_22e410 + value_35 + 20) = value_36;
        *(uint32 *)((char *)&data_22e410 + value_35 + 24) = value_34;
        if (arg_1 < 0) {
            result = create_overlay_texture_entry(&overlay_data_1beaa0, (int)pointer_3, arg_3, arg_4);
            *(uint32 *)((char *)&data_22e410 + value_35 + 28) = result;
            if ((int)result >= 0)
                ++overlay_int_22e400;
        } else {
            update_texture_entry(arg_1, arg_3, arg_4);
            return (uint32)arg_1;
        }
    }
    return result;
}

// Clears the shared texture list.
int64 reset_shared_textures(void) {
    int64 result;

    memset();
    result = memset();
    overlay_int_22e400 = 0;
    overlay_long_22ec10 = 0;
    return result;
}

// Works out how many pixels a drawn external texture needs.
char size_external_texture_draw(int arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    float amount_2, amount_3, amount_4;
    int16 value_1, value_2;

    if (AT(float, arg_3, 24) <= 0.0) {
        amount_2 = (float)*((int *)&data_22e410 + 8 * arg_1 + 6);
        amount_3 = AT(float, arg_2, 8) / amount_2;
        amount_4 = AT(float, arg_2, 12) / amount_2;
        if ((float)AT(uint16, arg_3, 28) > amount_3) {
            value_1 = 1;
            if ((int)amount_3 >= 2)
                value_1 = (int)amount_3;
            AT(uint16, arg_3, 28) = value_1;
        }
        if ((float)AT(uint16, arg_3, 30) > amount_4) {
            value_2 = 1;
            if ((int)amount_4 >= 2)
                value_2 = (int)amount_4;
            AT(uint16, arg_3, 30) = value_2;
        }
        AT(uint32, arg_3, 32) = 0;
    }
    return 1;
}

// Looks up a named picture and returns its width and height if both are non-zero.
bool get_texture_size_by_name(int64 arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    int packed_file_index, packed_file_index_2, value_1;

    packed_file_index = find_packed_file_index((char *)arg_1);
    if (packed_file_index < 0)
        return 0;
    packed_file_index_2 = packed_file_index;
    *pointer_1 = *(uint16 *)(get_packed_file_entry(packed_file_index) + 16);
    value_1 = *(uint16 *)(get_packed_file_entry(packed_file_index_2) + 18);
    *pointer_2 = value_1;
    return value_1 != 0 && *pointer_1 != 0;
}

// Tells whether a name is found by the picture lookup.
bool has_named_picture(int64 arg_1) {
    return (int)find_packed_file_index((char *)arg_1) >= 0;
}

// Draws a shape given by four floats in a color, with zero rounding.
int64 draw_filled_rectangle(double amount_1, double amount_2, double amount_3, double amount_4, int64 arg_1) {
    return queue_rectangle_draw(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, *(float *)&amount_4, 0.0, arg_1);
}

// Probably: draws something non-empty with an integer and three floats on the overlay.
int64 draw_text_in_box(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3) {
    int value_1;
    int64 result;

    if (arg_1) {
        value_1 = arg_3;
        strlen();
        LOW32(arg_3) = value_1;
    }
    queue_text_draw(arg_1, arg_2, arg_3, 0, *(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3);
    return result;
}

// Probably: resolves a name, translating it if needed, and passes it with a float to a drawing routine.
int64 draw_named_picture_scaled(int64 arg_1, float amount_1) {
    int64 rewrite_key_prompts;
    float amount_2;
    uint8 buffer_1[260];

    amount_2 = amount_1;
    rewrite_key_prompts = arg_1;
    if (!is_single_utf8_character((char *)arg_1) || !is_key_hint_row_selected((char *)arg_1))
        rewrite_key_prompts = (int64)rewrite_key_prompts_in_text((uint8 *)arg_1, buffer_1, 0x100u, 0);
    return measure_overlay_text(rewrite_key_prompts, 0, amount_2);
}

// Splits a packed width and height into two float outputs.
uint64 get_screen_size_floats(float *pointer_1, float *pointer_2) {
    uint64 screen_size, result;
    int screen_size_2;

    screen_size = get_screen_size();
    screen_size_2 = screen_size;
    result = HIGH32(screen_size);
    *pointer_1 = (float)screen_size_2;
    *pointer_2 = (float)(int)result;
    return result;
}

// Finds a picture by name, optionally sets a tinted area and draws it.
char draw_picture_by_name(int64 arg_1, uint32 arg_2, float amount_1, float amount_2, float amount_3, float amount_4) {
    int loadable_texture_file;

    loadable_texture_file = find_loadable_texture_file(arg_1);
    if (arg_1)
        strlen();
    if (loadable_texture_file < 0)
        return 0;
    if ((uint8)arg_2) {
        queue_texture_region_draw((uint32)loadable_texture_file, (uint8)arg_2, amount_1, amount_2, amount_3, amount_4);
        return is_packed_texture_ready(loadable_texture_file);
    } else {
        request_packed_texture(loadable_texture_file);
        return 1;
    }
}

// Looks up a named picture and copies its data if the buffer size suffices.
int64 read_picture_data_by_name(int64 arg_1, int64 arg_2, uint32 arg_3) {
    int packed_file_index;
    int64 packed_file_entry;

    packed_file_index = find_packed_file_index((char *)arg_1);
    packed_file_entry = get_packed_file_entry(packed_file_index);
    if (packed_file_entry && AT(uint32, packed_file_entry, 12) <= arg_3)
        return unpack_packed_file(packed_file_index, arg_2);
    else
        return 4294967294LL;
}

// Maps an internal state code to 1 when ready, -1 when failed, else 0.
int64 get_picture_load_state(int64 arg_1) {
    int release_unpack_slot_2;
    uint32 value_1;
    bool value_2;
    int64 result;

    release_unpack_slot_2 = release_unpack_slot(arg_1);
    value_1 = -(release_unpack_slot_2 == 3);
    value_2 = release_unpack_slot_2 == 2;
    result = 1;
    if (!value_2)
        return value_1;
    return result;
}

// Uploads picture pixels through one of two paths depending on size and id. Careful: this C does not know where
// the original gets rax, xmm0_8 from; the ELF uses the exact code.
int64 upload_picture_pixels(int64 arg_1, int64 arg_2, uint32 arg_3, uint32 arg_4) {
    int64 value_1;
    double amount_1;
    int shared_overlay_texture;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if (is_overlay_texture_id(arg_1) || (shared_overlay_texture = -1, (int)arg_1 < 0) && ((int)arg_3 > 512 || (int)arg_4 >= 257)) {
        shared_overlay_texture = ((int64 (*)())create_shared_overlay_texture)((uint32)arg_1, arg_2, arg_3, arg_4, malloc, free, value_1);
        if (shared_overlay_texture >= 0)
            return (uint32)shared_overlay_texture;
    }
    if (is_overlay_texture_id(arg_1))
        return (uint32)shared_overlay_texture;
    set_texture_create_callback(malloc);
    return create_runtime_texture(arg_1, arg_2, arg_3, arg_4, amount_1);
}

// Probably: builds a 124-entry table from packed data and hands it over with alloc and free functions.
int64 load_packed_picture_table(int64 arg_1, void (*arg_2)(void)) {
    int64 value_1;
    uint64 value_2, value_3, value_4;
    char *text_1;
    char *text_2;
    uint32 buffer_1[28];

    value_1 = arg_1 + 1548;
    text_1 = (char *)&overlay_data_230570;
    value_2 = 0;
    do {
        value_4 = value_2;
        value_3 = -4;
        text_2 = text_1;
        do {
            buffer_1[0] = *(uint32 *)(value_1 + 4 * value_3 - 1532);
            buffer_1[1] = *(uint32 *)(value_1 + 4 * value_3 - 1528);
            buffer_1[2] = *(uint32 *)(value_1 + 4 * value_3 - 1524);
            buffer_1[3] = *(uint32 *)(value_1 + 4 * value_3 - 1520);
            buffer_1[4] = *(uint32 *)(value_1 + 4 * value_3 - 1020);
            buffer_1[5] = *(uint32 *)(value_1 + 4 * value_3 - 1016);
            buffer_1[6] = *(uint32 *)(value_1 + 4 * value_3 - 1012);
            buffer_1[7] = *(uint32 *)(value_1 + 4 * value_3 - 1008);
            buffer_1[8] = *(uint32 *)(value_1 + 4 * value_3 - 508);
            buffer_1[9] = *(uint32 *)(value_1 + 4 * value_3 - 504);
            buffer_1[10] = *(uint32 *)(value_1 + 4 * value_3 - 500);
            buffer_1[11] = *(uint32 *)(value_1 + 4 * value_3 - 496);
            buffer_1[12] = *(uint32 *)(value_1 + 4 * value_3 + 4);
            buffer_1[13] = *(uint32 *)(value_1 + 4 * value_3 + 8);
            buffer_1[14] = *(uint32 *)(value_1 + 4 * value_3 + 12);
            buffer_1[15] = *(uint32 *)(value_1 + 4 * value_3 + 16);
            encode_bc_texture_block(buffer_1, (int)text_2);
            value_3 += 4LL;
            text_2 += 16;
        } while (value_3 < 0x7C);
        value_2 = value_4 + 4;
        arg_2();
        value_1 += 2048;
        text_1 += 512;
    } while (value_4 < 0x7C);
    set_memory_provider_callbacks(malloc, free);
    return prepare_icon_draw_slot(&overlay_data_230570);
}

// Probably: forwards to a low routine.
int64 forward_to_query_640(void) {
    return check_icon_slots_ready();
}

// Gives the blur part the allocate and free functions and initializes it.
int64 init_blur_with_allocator(void) {
    set_blur_allocator(malloc, free);
    return create_blur_slot();
}

// Probably: forwards one argument to the blurred window code.
int64 forward_to_blur_1126c0(int64 arg_1) {
    return (int64)retire_blur_slot(arg_1);
}

// Probably: stub with one argument that does nothing visible.
int64 ignore_blur_argument(int64 arg_1) {
    int64 result;

    touch_blur_slot(arg_1);
    return result;
}

// Forwards a window and its rectangle values to the blur routine.
int64 forward_to_blur_draw(int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5) {
    {
        set_blur_rectangle(arg_1, amount_1, amount_2, amount_3, amount_4, AS(vec_f4, amount_5));
        return 0;
    }
}

// Blurs a window area and logs its size and piece count, at most 20 times.
int64 draw_blurred_window(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int64 arg_5, int64 arg_6) {
    uint32 blurred_window;
    int64 result, value_1, value_2;
    uint8 buffer_1[96];
    uint8 buffer_2[56];

    blurred_window = update_blurred_window(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6);
    get_blur_statistics(buffer_2);
    result = blurred_window;
    if ((uint8)blurred_window) {
        if (value_2) {
            if (overlay_int_234570 <= 19) {
            LABEL_7:
                measure_text_length_import();
                ++overlay_int_234570;
                write_log_line(buffer_1);
                result = blurred_window;
            }
        } else if (value_1 != overlay_long_234578 && overlay_int_234570 < 20) {
            goto LABEL_7;
        }
    }
    overlay_long_234578 = value_1;
    return result;
}

// Probably: forwards one argument to a routine next to the blur code and returns a flag.
int64 forward_blur_flag_query(int64 arg_1) {
    int64 result;

    LOW8(result) = is_blur_slot_ready(arg_1);
    return result;
}

// Probably: passes four numbers to an overlay draw function.
int64 PC_CALL draw_rectangle_call(double amount_1, double amount_2, double amount_3, double amount_4) {
    uint32 value_1;

    return export_draw_rectangle(amount_1, amount_2, amount_3, amount_4, value_1);
}

// Draws text on the overlay.
int64 PC_CALL drawText(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    return draw_text_if_finite(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, arg_1, amount_3);
}

// Returns the width of a text.
int64 PC_CALL getTextWidth(int64 arg_1, double amount_1) {
    return draw_named_picture_scaled(arg_1, *(float *)&amount_1);
}

// Draws a picture on the overlay.
int64 PC_CALL drawImage(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    float amount_4, amount_5;

    return draw_image_if_finite(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, amount_4, amount_5, (uint32)arg_1, amount_3);
}

// Draws a line. Careful: this C does not know where the original gets xmm5_8 from; the ELF uses the exact code.
int64 PC_CALL drawLine(double amount_1, double amount_2, double amount_3, double amount_4) {
    double amount_5;
    int value_1;
    uint32 value_2;

    // Never set in the original either: leftovers of the registers.
    amount_5 = 0;
    return export_screen_query_wrapper(value_2, amount_1, amount_2, amount_3, amount_4, AS_DOUBLE(value_1), amount_5);
}

// Probably: passes a value and two numbers to another function.
int64 PC_CALL forward_three_value_draw_call(int64 arg_1, double amount_1, double amount_2) {
    return export_offset_draw_list((uint32)arg_1, amount_1, amount_2);
}

// Draws text in a chosen font.
int64 PC_CALL drawTextFont(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int64 result, forward_four_argument_search_2;
    float amount_4, fmaxf_2, amount_5;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 value_1;
    int value_2, value_3;
    uint8 buffer_1[260];

    if (value_3 < 64)
        return draw_text_if_finite(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, arg_1, amount_3);
    amount_4 = *(float *)&amount_3;
    fmaxf_2 = *(float *)&amount_2;
    amount_5 = *(float *)&amount_1;
    LOW8(result) = is_registered_font_id(value_3 - 63);
    *(uint64 *)&amount_3 = LOW32(amount_3);
    if (!(uint8)result)
        return draw_text_if_finite(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, arg_1, amount_3);
    if (arg_1 && *(float *)&amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_1 &&
        *(float *)&amount_2 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_2 &&
        *(float *)&amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_3) {
        forward_four_argument_search_2 = forward_four_argument_search(arg_1, buffer_1, 256, 0);
        queue_text_draw(forward_four_argument_search_2, value_1, value_2, value_3 - 63, amount_5, fmaxf_2, amount_4);
    }
    return result;
}

// Returns the text width in a chosen font. Careful: this C does not know where the original gets xmm1_4 from;
// the ELF uses the exact code.
char PC_CALL getTextWidthFont(int64 arg_1, int64 arg_2, int64 arg_3) {
    float amount_1, amount_2;
    uint32 value_1;
    char result;
    int64 forward_four_argument_search_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 buffer_1[268];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    if ((int)arg_3 < 64)
        return draw_named_picture_scaled(arg_1, amount_1);
    value_1 = arg_3 - 63;
    amount_2 = amount_1;
    result = is_registered_font_id(arg_3 - 63);
    if (!result)
        return draw_named_picture_scaled(arg_1, amount_1);
    if (arg_1 && amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_1) {
        forward_four_argument_search_2 = forward_four_argument_search(arg_1, buffer_1, 256, 0);
        return measure_overlay_text(forward_four_argument_search_2, value_1, amount_2);
    }
    return result;
}

// Probably: another picture drawing entry with reordered arguments.
int64 PC_CALL draw_image_variant(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    float amount_4, amount_5, amount_6;

    return draw_image_if_finite(*(float *)&amount_2, *(float *)&amount_3, amount_4, amount_5, amount_6, (uint32)arg_1,
                                AS_DOUBLE((uint64)LOW32(amount_5)));
}

// Draws part of a picture.
int64 PC_CALL drawImagePart(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    uint32 value_1;
    int64 result;
    float amount_4, amount_5, amount_6, amount_7, amount_8;

    value_1 = arg_1;
    result = check_part_draw_numbers(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, amount_4, amount_5, amount_6, amount_7,
                                     amount_8);
    if ((uint8)result)
        return queue_texture_uv_draw(value_1, *(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, amount_4, amount_5, amount_6,
                                     amount_7, amount_8);
    return result;
}

// Draws part of a distance field picture.
void PC_CALL drawImagePartSdf(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int runtime_texture_overlay_id;
    char check_part_draw_numbers_2;
    int64 value_1;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14;
    uint32 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((int)arg_1 >= 0) {
        runtime_texture_overlay_id = arg_1;
        amount_7 = *(float *)&amount_2;
        amount_8 = *(float *)&amount_1;
        check_part_draw_numbers_2 = check_part_draw_numbers(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, amount_9,
                                                            amount_10, amount_11, amount_12, amount_13);
        if (amount_14 > 0.0 && amount_13 > 0.0 && check_part_draw_numbers_2) {
            if (is_overlay_texture_id(runtime_texture_overlay_id)) {
                amount_4 = *(float *)&amount_3;
                amount_5 = amount_7;
                amount_6 = amount_8;
            } else {
                runtime_texture_overlay_id = get_runtime_texture_overlay_id(runtime_texture_overlay_id);
                amount_4 = *(float *)&amount_3;
                amount_5 = amount_7;
                amount_6 = amount_8;
                if (runtime_texture_overlay_id < 0)
                    return;
            }
            queue_colored_texture_uv_draw((uint32)runtime_texture_overlay_id, value_2, amount_6, amount_5, amount_4, amount_9, amount_10,
                                          amount_11, amount_12, amount_13, value_1);
        }
    }
}

// Draws a picture with additive blending.
int64 PC_CALL drawImageAdd(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int64 result;
    float amount_4;
    int value_1;

    if (*(float *)&amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_1 &&
        *(float *)&amount_2 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_2 &&
        *(float *)&amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_3 && amount_4 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_4) {
        return queue_texture_alpha_draw(arg_1, value_1, *(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, amount_4);
    }
    return result;
}

// Draws a colour gradient.
int64 PC_CALL drawGradient(double amount_1, double amount_2, double amount_3, double amount_4) {
    int64 result;
    uint32 value_1, value_2;
    int value_3;
    float amount_5, amount_6;

    draw_overlay_line(value_1, value_2, value_3 != 0, *(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, *(float *)&amount_4,
                      amount_5, amount_6);
    return result;
}

// Blurs an area of the screen.
int64 PC_CALL drawBlur(double amount_1, double amount_2, double amount_3, double amount_4) {
    Vec128 inserted;
    int64 result;
    float amount_5;
    uint32 value_1;

    if (*(float *)&amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_1 &&
        *(float *)&amount_2 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_2 &&
        *(float *)&amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > *(float *)&amount_3) {
        inserted = mm_insert_ps(mm_insert_ps(*(Vec128 *)&amount_4, *(Vec128 *)&amount_3, 16), (Vec128)(uint32)int_16c820, 48);
        result = (uint32)mm_movemask_ps(
            mm_cmpnlt_ps(mm_insert_ps((Vec128)overlay_block_16b7f0, *(Vec128 *)&amount_4, 48), mm_shuffle_ps(inserted, inserted, 196)));
        if (!(uint32)result) {
            if (amount_5 > 0.0) {
                result = queue_full_texture_draw(0x1FFFFFLL, amount_1, amount_2, amount_3, amount_4,
                                                 AS(vec_f4, amount_5 / *(float *)&int_16c7c0));
                *(uint64 *)&amount_1 = LOW32(amount_1);
                *(uint64 *)&amount_2 = LOW32(amount_2);
            }
            if ((uint8)value_1)
                return export_draw_rectangle(amount_1, amount_2, amount_3, amount_4, value_1);
        }
    }
    return result;
}

// Draws text with a style.
int64 PC_CALL drawTextStyled(int64 arg_1, double amount_1, double amount_2, double amount_3) {
    int value_1, value_2;

    return draw_text_with_style(arg_1, value_2, 0, arg_1, amount_1, amount_2, amount_3, AS_DOUBLE(value_1));
}

// Draws text in one of the game's fonts. Careful: this C does not know where the original gets rcx from; the ELF
// uses the exact code.
uint64 PC_CALL drawGameText(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    uint64 result;
    int64 value_1;
    int value_2, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    result = measure_text_length_limited(arg_1, 0x64u) - 1;
    if (result <= 0x63) {
        result = find_game_font_number(arg_1);
        if ((int)result > 0)
            return draw_text_with_style(arg_2, value_4, (uint32)result, value_1, AS_DOUBLE((uint64)LOW32(amount_1)),
                                        AS_DOUBLE((uint64)LOW32(amount_2)), AS_DOUBLE(value_2), AS_DOUBLE(value_3));
    }
    return result;
}

// Draws text only if the numbers are finite.
int64 draw_text_if_finite(float amount_1, float amount_2, float amount_3, int64 arg_1, double amount_4) {
    int64 result;

    if (amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_1 && amount_2 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_2 && amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_3) {
        return export_draw_texture_by_name(arg_1);
    }
    return result;
}

// Draws a picture only if all numbers are finite.
int64 draw_image_if_finite(float amount_1, float amount_2, float amount_3, float amount_4, float amount_5, int64 arg_1, double amount_6) {
    int64 result;

    if (amount_1 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_1 && amount_2 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_2 && amount_3 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_3 &&
        amount_4 > *(float *)&int_16c81c && *(float *)&int_16c820 > amount_4 && amount_5 > *(float *)&int_16c81c &&
        *(float *)&int_16c820 > amount_5) {
        return export_texture_size_wrapper(arg_1, *(double *)&amount_1, *(double *)&amount_2, *(double *)&amount_3, *(double *)&amount_4,
                                           *(double *)&amount_5);
    }
    return result;
}

// Probably: forwards to another function.
int64 forward_overlay_query(void) {
    return pop_clip_shape();
}

extern _UNKNOWN inside_71e19;

// Checks that eight numbers are finite. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 check_part_draw_numbers(float amount_1, float amount_2, float amount_3, float amount_4, float amount_5, float amount_6,
                              float amount_7, float amount_8) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    if (amount_1 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= amount_1 || amount_2 <= *(float *)&int_16c81c ||
        *(float *)&int_16c820 <= amount_2 || amount_3 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= amount_3 ||
        amount_4 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= amount_4 || amount_5 <= *(float *)&int_16c81c ||
        *(float *)&int_16c820 <= amount_5 || amount_6 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= amount_6 ||
        amount_7 <= *(float *)&int_16c81c || *(float *)&int_16c820 <= amount_7 || amount_8 <= *(float *)&int_16c81c ||
        *(float *)&int_16c820 <= amount_8) {
        continue_at(inside_71e19);
    }
    LOW8(result) = check_numbers_finite(value_3, value_4, value_1, value_2, value_5, value_6, *(double *)&amount_1, *(double *)&amount_2,
                                        *(double *)&amount_3);
    return result;
}

// Tells whether a screen message with this id exists.
char is_hud_message_present(int arg_1) {
    int64 value_1;

    value_1 = 4;
    while (!arg_1 || !*(uint32 *)((char *)&data_36f080 + value_1 - 4) || *(uint32 *)((char *)&data_36f080 + value_1) != arg_1) {
        value_1 += 40;
        if (value_1 == 964)
            return 0;
    }
    return 1;
}

// Clears the screen message with this id.
char remove_hud_message_by_id(int arg_1) {
    int64 value_1;

    value_1 = 0;
    while (!arg_1 || !*(uint32 *)((char *)&data_36f080 + value_1) || *(uint32 *)((char *)&data_36f080 + value_1 + 4) != arg_1) {
        value_1 += 40;
        if (value_1 == 960)
            return 0;
    }
    free();
    free();
    *(uint128 *)((char *)&data_36f080 + value_1 + 16) = 0;
    *(uint128 *)((char *)&data_36f080 + value_1) = 0;
    *(uint64 *)((char *)&data_36f080 + value_1 + 32) = 0;
    return 1;
}

// Stores a value in the screen message with this id.
char set_hud_message_result(int arg_1, int arg_2) {
    int64 value_1;

    value_1 = 0;
    while (!arg_1 || !*(uint32 *)((char *)&data_36f080 + value_1) || *(uint32 *)((char *)&data_36f080 + value_1 + 4) != arg_1) {
        value_1 += 40;
        if (value_1 == 960)
            return 0;
    }
    *(uint32 *)((char *)&data_36f080 + value_1 + 32) = arg_2;
    return 1;
}

// Shows a hint on screen for some seconds.
int64 PC_CALL hudHint(int64 arg_1, int64 arg_2, double amount_1) {
    if ((uint8)is_on_script_thread() && check_display_text((uint8 *)arg_2, 0xFFu, 0) &&
        (!arg_1 || !*(uint8 *)arg_1 || check_display_text((uint8 *)arg_1, 0xFFu, 0)) && *(float *)&amount_1 > 0.0 &&
        *(float *)&int_16c768 >= *(float *)&amount_1) {
        return add_hud_message(3, (uint8 *)arg_1, arg_2, (int)(float)(*(float *)&amount_1 * *(float *)&int_16c578) + 1);
    } else {
        return 0;
    }
}

// Shows a notice on screen for some seconds.
int64 PC_CALL hudNotice(int64 arg_1, int64 arg_2, double amount_1) {
    int value_1;

    value_1 = arg_1;
    if ((uint8)is_on_script_thread() && (value_1 == 11 || value_1 == 4) && check_display_text((uint8 *)arg_2, 0xFFu, 0) &&
        *(float *)&amount_1 > 0.0 && *(float *)&int_16c768 >= *(float *)&amount_1) {
        return add_hud_message((value_1 == 4) ^ 5u, 0, arg_2, (int)(float)(*(float *)&amount_1 * *(float *)&int_16c578) + 1);
    } else {
        return 0;
    }
}

// Shows a text for a number of milliseconds.
int64 show_timed_subtitle(int64 arg_1, uint32 arg_2) {
    int64 value_1;
    char check_display_text_2;

    LOW32(value_1) = 0;
    if ((uint8)is_on_script_thread()) {
        LOW32(value_1) = 0;
        check_display_text_2 = check_display_text((uint8 *)arg_1, 0xFFu, 0);
        if (arg_2 <= 0xEA60) {
            if (check_display_text_2)
                return (uint32)add_hud_message(1, 0, arg_1, arg_2) != 0;
        }
    }
    return (uint32)value_1;
}

// Puts a message into a free screen message slot.
int64 add_hud_message(int arg_1, uint8 *pointer_1, int64 arg_2, int arg_3) {
    int64 value_1, i, duplicate_text_2, duplicate_text_3, duplicate_text_4;
    uint32 value_2;
    int game_tick_time, game_tick_time_2, game_tick_time_3;
    char *text_1;
    char *text_2;

    if ((arg_1 & 0xFFFFFFFD) == 1) {
        value_1 = 0;
        while (*(uint32 *)((char *)&data_36f080 + value_1) != arg_1) {
            value_1 += 40;
            if (value_1 == 960)
                goto LABEL_7;
        }
        free();
        free();
        *(uint128 *)((char *)&data_36f080 + value_1 + 16) = 0;
        *(uint128 *)((char *)&data_36f080 + value_1) = 0;
        *(uint64 *)((char *)&data_36f080 + value_1 + 32) = 0;
    }
LABEL_7:
    text_1 = 0;
    for (i = 0; i != 960; i += 40) {
        text_2 = text_1;
        text_1 = (char *)&data_36f080 + i;
        if (text_2)
            text_1 = text_2;
        if (*(uint32 *)((char *)&data_36f080 + i))
            text_1 = text_2;
    }
    value_2 = 0;
    if (text_1) {
        duplicate_text_2 = duplicate_text(arg_2);
        if (duplicate_text_2) {
            duplicate_text_3 = duplicate_text_2;
            value_2 = int_1ebb4c++;
            game_tick_time = get_game_tick_time();
            game_tick_time_2 = game_tick_time;
            if (pointer_1 && *pointer_1) {
                game_tick_time_3 = game_tick_time;
                duplicate_text_4 = duplicate_text(pointer_1);
                game_tick_time_2 = game_tick_time_3;
            } else {
                duplicate_text_4 = 0;
            }
            *(uint32 *)text_1 = arg_1;
            *((uint32 *)text_1 + 1) = value_2;
            *((uint32 *)text_1 + 2) = game_tick_time_2;
            *((uint32 *)text_1 + 3) = arg_3;
            *((uint64 *)text_1 + 2) = duplicate_text_4;
            *((uint64 *)text_1 + 3) = duplicate_text_3;
            *((uint32 *)text_1 + 8) = -1;
        }
    }
    return value_2;
}

// Removes the subtitle message.
int64 clear_subtitle_message(void) {
    uint32 value_1;
    int64 value_2;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        value_2 = 0;
        while (*(uint32 *)((char *)&data_36f080 + value_2) != 1) {
            value_2 += 40;
            if (value_2 == 960)
                return 0;
        }
        free();
        free();
        *(uint128 *)((char *)&data_36f080 + value_2 + 16) = 0;
        *(uint128 *)((char *)&data_36f080 + value_2) = 0;
        *(uint64 *)((char *)&data_36f080 + value_2 + 32) = 0;
        return 1;
    }
    return value_1;
}

// Copies the current subtitle text.
int64 get_subtitle_text(int64 arg_1, uint32 arg_2) {
    int64 value_1;
    void *pointer_1;

    value_1 = 0;
    pointer_1 = &data_15b0c2;
    while (*(uint32 *)((char *)&data_36f080 + value_1) != 1) {
        value_1 += 40;
        if (value_1 == 960)
            return copy_text_to_buffer(pointer_1, arg_1, arg_2);
    }
    pointer_1 = *(void **)((char *)&data_36f080 + value_1 + 24);
    return copy_text_to_buffer(pointer_1, arg_1, arg_2);
}

// Removes a message of the third kind by id.
char remove_persistent_hud_message(int arg_1) {
    int64 value_1, savedregs;

    if (!arg_1)
        return 0;
    savedregs = (int64)&savedregs;
    value_1 = 0;
    while (*(uint32 *)((char *)&data_36f080 + value_1) != 3 || *(uint32 *)((char *)&data_36f080 + value_1 + 4) != arg_1) {
        value_1 += 40;
        if (value_1 == 960)
            return 0;
    }
    free();
    free();
    *(uint128 *)((char *)&data_36f080 + value_1 + 16) = 0;
    *(uint128 *)((char *)&data_36f080 + value_1) = 0;
    *(uint64 *)((char *)&data_36f080 + value_1 + 32) = 0;
    return 1;
}

// Tells whether a message of the third kind exists.
int64 is_persistent_hud_message(int arg_1) {
    int64 result, value_1;

    result = 0;
    if (arg_1) {
        value_1 = 4;
        while (*(uint32 *)((char *)&data_36f080 + value_1 - 4) != 3 || *(uint32 *)((char *)&data_36f080 + value_1) != arg_1) {
            value_1 += 40;
            if (value_1 == 964)
                return result;
        }
        return 1;
    }
    return result;
}

// Adds a timed message of the second kind and counts it.
int64 post_hud_message(int64 arg_1, uint32 arg_2) {
    uint32 add_hud_message_2;
    char check_display_text_2;

    add_hud_message_2 = 0;
    if ((uint8)is_on_script_thread()) {
        add_hud_message_2 = 0;
        check_display_text_2 = check_display_text((uint8 *)arg_1, 0x1FFu, 0);
        if (arg_2 - 1 <= 0x752F) {
            if (check_display_text_2)
                add_hud_message_2 = add_hud_message(2, 0, arg_1, arg_2);
        }
    }
    overlay_int_36ff80 -= (add_hud_message_2 == 0) - 1;
    return add_hud_message_2;
}

// Removes a message of the second kind by id.
int64 remove_posted_hud_message(uint32 arg_1) {
    return (uint8)((int64 (*)(int64, uint64))inside_7a053)(2, arg_1);
}

// Returns the counter of posted messages.
int64 get_hud_post_count(void) {
    return (uint32)overlay_int_36ff80;
}

// Does nothing. Careful: it goes on inside of another function, and this C does not show what it hands over; the
// ELF uses the exact code.
void ignore_hud_call(int64 arg_1) {
    continue_at(inside_7a053);
}

// Per frame update of script cards, their timeouts and pad blocking.
int64 update_script_hud_cards(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 result, i, value_2;
    bool value_1;
    int value_3;
    int128 wide_1, wide_2;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 buffer_1[15];

    result = get_game_tick_time();
    int_38eba4 = result;
    if (byte_38eba9 == 1)
        result = read_pad_sticks();
    if (overlay_int_38ee30) {
        pointer_1 = 0;
        for (i = 0; i != 640; i += 40) {
            if (overlay_data_38ebb0[i + 16]) {
                if ((uint32)get_game_tick_time() - *(uint32 *)&overlay_data_38ebb0[i + 8] >= *(uint32 *)&overlay_data_38ebb0[i + 12]) {
                    overlay_data_38ebb0[i + 16] = 0;
                    free();
                    free();
                    *(uint128 *)&overlay_data_38ebb0[i + 24] = 0;
                } else if (!pointer_1 || *(uint32 *)&overlay_data_38ebb0[i] > *(uint32 *)pointer_1) {
                    pointer_1 = &overlay_data_38ebb0[i];
                }
            }
        }
        result = export_is_phone_open_again();
        value_1 = (uint32)result != 0;
        if ((uint32)result) {
            if (!overlay_byte_38ee38 && pointer_1) {
                pointer_1[17] = 1;
                value_2 = *((uint32 *)pointer_1 + 1);
                if ((uint32)value_2 && (uint32)export_is_phone_open(value_2))
                    overlay_int_38ee34 = *(uint32 *)pointer_1;
                measure_text_length_import();
                export_queue_event(aPhoneCard, &value_3);
                overlay_byte_38ee38 = value_1;
            LABEL_23:
                result = return_one();
                if ((uint32)result) {
                    draw_overlay_line(0xA0C12E6u, 0xA0C12E6u, 0, *(float *)&overlay_int_16c734, *(float *)&int_16ca5c,
                                      *(float *)&overlay_int_16ca60, *(float *)&overlay_int_16c8b0, *(float *)&int_16c7c0, 0.0);
                    pointer_2 = (uint8 *)*((uint64 *)pointer_1 + 3);
                    wide_1 = 0;
                    ((int64 (*)())memset)(buffer_1, 0, 28);
                    wide_2 = 0;
                    value_3 = 64;
                    *(uint64 *)((char *)&wide_1 + 4) = 0xFFD27AFF3CAC0831LL;
                    buffer_1[5] = 2;
                    draw_overlay_text(pointer_2, (int64)&value_3, AS_DOUBLE(overlay_int_16c904), AS_DOUBLE(overlay_int_16ca64),
                                      *(float *)&int_16c78c, AS_DOUBLE(overlay_int_16c864));
                    pointer_3 = (uint8 *)*((uint64 *)pointer_1 + 4);
                    wide_1 = 0;
                    ((int64 (*)())memset)(buffer_1, 0, 28);
                    wide_2 = 0;
                    value_3 = 64;
                    *(uint64 *)((char *)&wide_1 + 4) = -3278133789LL;
                    buffer_1[5] = 2;
                    draw_overlay_text(pointer_3, (int64)&value_3, AS_DOUBLE(overlay_int_16c904), AS_DOUBLE(overlay_int_16c88c),
                                      *(float *)&int_16c78c, AS_DOUBLE(overlay_int_16c998));
                }
                return result;
            }
        } else if (overlay_int_38ee34) {
            overlay_int_38ee34 = 0;
            result = export_is_phone_open(0);
        }
        overlay_byte_38ee38 = value_1;
        if (!pointer_1)
            return result;
        goto LABEL_23;
    }
    return result;
}

// Script function that shows a card with a title and a text.
int64 PC_CALL hudTextCard(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    uint32 value_1;
    bool is_printable_card_text_2;
    int64 duplicate_text_2, duplicate_text_3, duplicate_text_4;
    int value_2, game_tick_time, value_3, value_4;
    uint8 *pointer_1;

    value_1 = 0;
    if ((uint8)is_on_script_thread()) {
        if (is_printable_card_text((uint8 *)arg_1)) {
            is_printable_card_text_2 = is_printable_card_text((uint8 *)arg_2);
            if (value_4 >= 0 && *(float *)&int_16c768 >= *(float *)&amount_2 && *(float *)&amount_2 > 0.0 && is_printable_card_text_2) {
                duplicate_text_2 = duplicate_text(arg_1);
                duplicate_text_3 = duplicate_text(arg_2);
                duplicate_text_4 = duplicate_text_3;
                if (duplicate_text_2 && duplicate_text_3) {
                    value_2 = overlay_int_38ee30 + 15;
                    if (overlay_int_38ee30 >= 0)
                        value_2 = overlay_int_38ee30;
                    pointer_1 = &overlay_data_38ebb0[40 * (overlay_int_38ee30 - (value_2 & 0xFFFFFFF0))];
                    if (pointer_1[16])
                        hide_hud_card((int64)&overlay_data_38ebb0[40 * (overlay_int_38ee30 - (value_2 & 0xFFFFFFF0))]);
                    export_is_phone_open_again();
                    value_1 = ++overlay_int_38ee30;
                    game_tick_time = get_game_tick_time();
                    value_3 = (int)(float)(*(float *)&amount_2 * *(float *)&int_16c578) + 1;
                    *(uint32 *)pointer_1 = value_1;
                    *((uint32 *)pointer_1 + 1) = value_4;
                    *((uint32 *)pointer_1 + 2) = game_tick_time;
                    *((uint32 *)pointer_1 + 3) = value_3;
                    pointer_1[16] = 1;
                    pointer_1[17] = 0;
                    *((uint64 *)pointer_1 + 3) = duplicate_text_2;
                    *((uint64 *)pointer_1 + 4) = duplicate_text_4;
                } else {
                    free();
                    free();
                }
            }
        }
    }
    return value_1;
}

// Hides a card and releases the pad block it holds.
int64 hide_hud_card(int64 arg_1) {
    int64 result;

    AT(uint8, arg_1, 16) = 0;
    free();
    free();
    AT(uint128, arg_1, 24) = 0;
    result = (uint32)overlay_int_38ee34;
    if (overlay_int_38ee34 == *(uint32 *)arg_1) {
        overlay_int_38ee34 = 0;
        return export_is_phone_open(0);
    }
    return result;
}

// Returns a status code for a card id.
int64 get_hud_card_status(int64 arg_1) {
    uint32 value_1;
    int64 value_2;

    value_1 = -1;
    if ((uint8)is_on_script_thread()) {
        value_2 = 16;
        while ((int)arg_1 <= 0 || *(uint32 *)&overlay_data_38ebb0[value_2 - 16] != (uint32)arg_1) {
            value_2 += 40;
            if (value_2 == 656)
                return value_1;
        }
        return 5 * (uint32)(overlay_data_38ebb0[value_2] == 0) + 1;
    }
    return value_1;
}

// Returns a stored byte of a card by id.
int64 get_hud_card_result(int arg_1) {
    int64 value_1;

    value_1 = 0;
    while (arg_1 <= 0 || *(uint32 *)&overlay_data_38ebb0[value_1] != arg_1) {
        value_1 += 40;
        if (value_1 == 640)
            return 0;
    }
    return overlay_data_38ebb0[value_1 + 17];
}

// Removes a card by id and releases its pad block.
int64 remove_hud_card(int64 arg_1) {
    int64 result;

    result = is_on_script_thread();
    if ((uint8)result) {
        result = 0;
        while ((int)arg_1 <= 0 || *(uint32 *)&overlay_data_38ebb0[result] != (uint32)arg_1) {
            result += 40;
            if (result == 640)
                return result;
        }
        if (overlay_data_38ebb0[result + 16]) {
            return hide_hud_card((int64)&overlay_data_38ebb0[result]);
        } else if (overlay_int_38ee34 == (uint32)arg_1) {
            overlay_int_38ee34 = 0;
            return export_is_phone_open(0);
        }
    }
    return result;
}

// Draws a box with colors and rounded or beveled parts from rectangles. Careful: this C does not know where the
// original gets eax from; the ELF uses the exact code.
int64 draw_bordered_box(float *pointer_1, uint32 *pointer_2, vec_f4 vector_1_in, double amount_1, double amount_2, double amount_3,
                        double amount_4) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, value_3, value_6;
    uint32 pack_float_color_2, pack_float_color_3;
    double amount_5, amount_6, amount_8, amount_9;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, inserted, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16;
    float amount_7, amount_10, amount_11, amount_12, amount_13;
    uint64 value_4;
    int64 value_5, savedregs;
    int32 value_7;

    value_7 = vector_1.m128_i32[0];
    pack_float_color_2 = pack_float_color(pointer_2, *(double *)vector_1.m128_u64, amount_1, amount_2, amount_3, amount_4);
    vector_1 = (Vec128)vector_1.m128_u32[0];
    savedregs = (int64)&savedregs;
    pack_float_color_3 = pack_float_color_2;
    *(uint64 *)&amount_5 = *((uint32 *)pointer_1 + 2);
    value_1 = *(uint32 *)pointer_1;
    *(uint64 *)&amount_6 = *((uint32 *)pointer_1 + 1);
    vector_2 = (Vec128) * ((uint32 *)pointer_1 + 2);
    vector_2.m128_f32[0] = vector_2.m128_f32[0] - *pointer_1;
    amount_7 = pointer_1[3];
    vector_3 = (Vec128)LOW32(amount_7);
    vector_3.m128_f32[0] = amount_7 - *(float *)&amount_6;
    vector_4 = mm_cmpunord_ss(vector_2, vector_2);
    vector_5 = mm_and_ps(vector_4, vector_3);
    vector_3.m128_f32[0] = AS(float, fminf(AS(vec_f4, amount_7 - *(float *)&amount_6), AS(vec_f4, vector_2.m128_f32[0])));
    vector_6 = mm_or_ps(mm_andnot_ps(vector_4, vector_3), vector_5);
    vector_6.m128_f32[0] = vector_6.m128_f32[0] * *(float *)&int_16c700;
    vector_7 = mm_cmpunord_ss(vector_1, vector_1);
    vector_8 = mm_and_ps(vector_7, vector_6);
    vector_6.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_6.m128_f32[0]), AS(vec_f4, vector_1.m128_f32[0])));
    vector_9 = mm_or_ps(mm_andnot_ps(vector_7, vector_6), vector_8);
    if (vector_9.m128_f32[0] < *(float *)&int_16c738)
        return draw_clipped_rect((uint64 *)pointer_1, pack_float_color_2, AS_DOUBLE((uint64)vector_1.m128_u32[0]), amount_5, amount_6);
    inserted.m128_u64[0] = (uint32)int_16c700;
    inserted.m128_f32[0] = *(float *)&int_16c700 * vector_9.m128_f32[0];
    value_2 = 4;
    if (*(float *)&int_16c5f8 > vector_9.m128_f32[0])
        value_2 = (int)(float)(*(float *)&int_16c700 * vector_9.m128_f32[0]);
    if (value_2 > 0) {
        vector_10 = vector_9;
        vector_10.m128_f32[0] = vector_9.m128_f32[0] / (float)value_2;
        vector_16 = vector_10;
        amount_10 = *(float *)&int_16c700 * vector_10.m128_f32[0];
        value_3 = 0;
        amount_11 = vector_9.m128_f32[0] * vector_9.m128_f32[0];
        vector_15 = vector_9;
        do {
            vector_11 = AS(Vec128, 0);
            vector_11.m128_f32[0] = (float)value_3 * vector_16.m128_f32[0];
            amount_8 = *(double *)vector_11.m128_u64;
            vector_9.m128_f32[0] = vector_9.m128_f32[0] -
                                   fsqrt(amount_11 - (float)((float)((float)(vector_9.m128_f32[0] - vector_11.m128_f32[0]) - amount_10) *
                                                             (float)((float)(vector_9.m128_f32[0] - vector_11.m128_f32[0]) - amount_10)));
            vector_12 = mm_add_ps(mm_insert_ps(vector_9, vector_11, 16), (Vec128) * (uint64 *)pointer_1);
            mm_storel_ps((double *)&value_4, vector_12);
            amount_12 = pointer_1[2] - vector_9.m128_f32[0];
            *(uint64 *)&amount_9 = mm_movehdup_ps(vector_12).m128_u64[0];
            *(float *)&amount_9 = *(float *)&amount_9 + vector_16.m128_f32[0];
            amount_13 = *(float *)&amount_9;
            draw_clipped_rect(&value_4, pack_float_color_3, amount_9, *(double *)vector_12.m128_u64, amount_8);
            inserted = mm_insert_ps(vector_16, vector_9, 16);
            *(float *)&value_4 = vector_9.m128_f32[0] + *pointer_1;
            vector_13 = (Vec128) * ((uint32 *)pointer_1 + 3);
            vector_13.m128_f32[0] = vector_13.m128_f32[0] - (float)((float)value_3 * vector_16.m128_f32[0]);
            vector_14 = mm_sub_ps(mm_insert_ps(vector_13, (Vec128) * ((uint32 *)pointer_1 + 2), 16), inserted);
            mm_storel_ps((double *)((char *)&value_4 + 4), vector_14);
            amount_13 = vector_13.m128_f32[0];
            draw_clipped_rect(&value_4, pack_float_color_3, *(double *)inserted.m128_u64, *(double *)vector_13.m128_u64,
                              *(double *)vector_14.m128_u64);
            vector_9 = vector_15;
            ++value_3;
        } while (value_2 != value_3);
        value_1 = *(uint32 *)pointer_1;
        *(uint64 *)&amount_6 = *((uint32 *)pointer_1 + 1);
        *(uint64 *)&amount_5 = *((uint32 *)pointer_1 + 2);
        amount_7 = pointer_1[3];
    }
    LOW32(value_4) = value_1;
    *(float *)&amount_6 = *(float *)&amount_6 + vector_9.m128_f32[0];
    HIGH32(value_4) = LOW32(amount_6);
    amount_12 = *(float *)&amount_5;
    amount_13 = amount_7 - vector_9.m128_f32[0];
    return draw_clipped_rect(&value_4, pack_float_color_3, *(double *)inserted.m128_u64, amount_5, amount_6);
}

// Packs four float color parts into one 32 bit color.
int64 pack_float_color(uint32 *pointer_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_7;
    int value_1, value_2;
    Vec128 vector_5, vector_6;

    vector_1 = (Vec128)*pointer_1;
    vector_2 = (Vec128)(uint32)int_16c594;
    vector_3 = (Vec128)(uint32)int_16c594;
    vector_3.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_1.m128_f32[0])));
    value_1 = (int)(float)((float)(mm_andnot_ps(mm_cmplt_ss(vector_1, (Vec128)0LL), vector_3).m128_f32[0] * *(float *)&int_16c898) +
                           *(float *)&int_16c700)
              << 24;
    vector_4 = mm_add_ps(mm_mul_ps(mm_and_ps(mm_cmpnlt_ps((Vec128)AT(uint64, pointer_1, 1), (Vec128)0LL),
                                             mm_min_ps((Vec128)block_16b8d0, (Vec128)AT(uint64, pointer_1, 1))),
                                   (Vec128)overlay_block_16c480),
                         (Vec128)block_16c210);
    vector_5 = mm_cvttps_epi32(vector_4);
    vector_6 =
        mm_or_si128(mm_and_si128(mm_cvttps_epi32(mm_sub_ps(vector_4, (Vec128)block_16ba40)), mm_srai_epi32(vector_5, 0x1Fu)), vector_5);
    value_2 = value_1 | mm_cvtsi128_si32(mm_slli_epi32(vector_6, 0x10u)) | mm_extract_epi32(mm_slli_epi32(vector_6, 8u), 1);
    vector_7 = (Vec128)pointer_1[3];
    vector_2.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_7.m128_f32[0])));
    return value_2 |
           (uint32)(int)(float)((float)(mm_andnot_ps(mm_cmplt_ss(vector_7, (Vec128)0LL), vector_2).m128_f32[0] * *(float *)&int_16c898) +
                                *(float *)&int_16c700);
}

// Pushes a clip rectangle, or pops one when none is given.
int64 push_clip_rect(float *pointer_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                     double amount_6) {
    double amount_7, amount_8, amount_9, amount_10;
    int64 result;

    if (pointer_1) {
        *(uint64 *)&amount_7 = *(uint32 *)pointer_1;
        *(uint64 *)&amount_8 = *((uint32 *)pointer_1 + 1);
        *(uint64 *)&amount_9 = *((uint32 *)pointer_1 + 2);
        *(float *)&amount_9 = *(float *)&amount_9 - *(float *)&amount_7;
        *(uint64 *)&amount_10 = *((uint32 *)pointer_1 + 3);
        *(float *)&amount_10 = *(float *)&amount_10 - *(float *)&amount_8;
        return push_clip_rect_bounds((int)pointer_1, amount_10, amount_7, amount_8, amount_9, amount_5, amount_6);
    } else {
        result = (uint32)int_3a63cc;
        if (int_3a63cc)
            return (uint32)--int_3a63cc;
    }
    return result;
}

extern _UNKNOWN inside_949d3;

// Pushes clip bounds if the stack has room. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 push_clip_rect_bounds(int arg_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                            double amount_6) {
    int value_1, value_2, value_3, value_4, value_5;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    if (!int_3a63cc)
        return ((int64 (*)())intersect_clip_rect)(arg_1, value_3, value_1, value_2, value_4, value_5);
    if (int_3a63cc >= 16)
        continue_at(inside_949d3);
    return ((int64 (*)())intersect_clip_rect)(arg_1, value_3, (uint32)&data_3a63e0, 16 * int_3a63cc, value_4, value_5);
}

// Intersects a rectangle with the current clip and stores it. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 intersect_clip_rect(vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, int64 arg_1,
                          int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int arg_7, int arg_8, int arg_9, int arg_10,
                          uint32 arg_11) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    int64 value_1, result;
    Vec128 vector_6, inserted, vector_7, vector_8;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    vector_6 =
        mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(vector_3, vector_2, 16), vector_4, 32), (Vec128)arg_11, 48), (Vec128)block_16bde0);
    if (!mm_movemask_ps(mm_or_ps(mm_cmpunord_ps(vector_6, (Vec128)block_16b970), mm_cmpeq_ps(vector_6, (Vec128)block_16b970)))) {
        inserted = mm_insert_ps(vector_2, vector_3, 16);
        vector_7 = mm_blendv_ps(mm_max_ps(inserted, vector_1), inserted, mm_cmpunord_ps(vector_1, vector_1));
        vector_8 = mm_add_ps(inserted, mm_max_ps(mm_insert_ps(vector_4, (Vec128)arg_11, 16), (Vec128)0LL));
        vector_5 = mm_blendv_ps(mm_min_ps(vector_8, vector_5), vector_8, mm_cmpunord_ps(vector_5, vector_5));
        vector_1 = vector_7;
    }
    data_3a63e0[value_1] = mm_movelh_ps(vector_1, vector_5);
    result = (uint32)(value_1 + 1);
    int_3a63cc = result;
    return result;
}

// Removes the last clip rectangle.
int64 pop_clip_rect(void) {
    int64 result;

    result = (uint32)int_3a63cc;
    if (int_3a63cc)
        return (uint32)--int_3a63cc;
    return result;
}

// Reads the screen size and resets font and clip stacks.
void *reset_vise_draw_context(void) {
    get_screen_size_floats((float *)&int_1ed278, (float *)&int_1ed27c);
    int_3a63c8 = 0;
    int_3a63cc = 0;
    memcpy_import();
    overlay_int_3a6348 = int_1ed278;
    overlay_int_3a634c = int_1ed27c;
    return &overlay_data_3a6338;
}

// Clips a rectangle and draws it with drawRect.
int64 draw_clipped_rect(uint64 *pointer_1, int64 pack_float_color_2, double amount_1, double amount_2, double amount_3) {
    int value_1;
    int64 value_2, result;
    Vec128 vector_1, inserted, vector_2, vector_3, vector_4, vector_5;

    if (!overlay_byte_3a63d8) {
        overlay_long_3a63d0 = (int64 (*)(float, float, float, float))find_script_api_function(aDrawrect);
        overlay_byte_3a63d8 = 1;
    }
    if (int_3a63cc) {
        value_1 = 16;
        if (int_3a63cc < 16)
            value_1 = int_3a63cc;
        value_2 = 16LL * value_1;
        vector_1 = (Vec128) * (uint64 *)((char *)&data_3a63e0 + value_2 - 16);
        inserted = (Vec128) * (uint64 *)((char *)&data_3a63e0 + value_2 - 8);
    } else {
        inserted = mm_insert_ps((Vec128)(uint32)int_1ed278, (Vec128)(uint32)int_1ed27c, 16);
        vector_1 = AS(Vec128, 0);
    }
    vector_2 = mm_blendv_ps(mm_max_ps(vector_1, (Vec128)*pointer_1), vector_1, mm_cmpunord_ps((Vec128)*pointer_1, (Vec128)*pointer_1));
    vector_3 =
        mm_blendv_ps(mm_min_ps(inserted, (Vec128)pointer_1[1]), inserted, mm_cmpunord_ps((Vec128)pointer_1[1], (Vec128)pointer_1[1]));
    vector_4 = mm_cmpnlt_ps(vector_2, vector_3);
    result = (uint32)mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_4, vector_4));
    if (!(uint32)result) {
        vector_5 = mm_sub_ps(vector_3, vector_2);
        return overlay_long_3a63d0(
            vector_2.m128_f32[0] / *(float *)&int_1ed278, mm_movehdup_ps(vector_2).m128_f32[0] / *(float *)&int_1ed27c,
            vector_5.m128_f32[0] / *(float *)&int_1ed278, mm_movehdup_ps(vector_5).m128_f32[0] / *(float *)&int_1ed27c);
    }
    return result;
}

// Builds a mask picture and starts masking with beginMask.
bool begin_rounded_mask(char *text_1, double amount_1, double amount_2, double amount_3, double amount_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_9, vector_10, vector_11, vector_12;
    Vec128 vector_7, si128, vector_8, vector_13, vector_14;
    int64 value_2, fminf_2, i;
    float amount_5, amount_6, fmaxf_2, fmaxf_3;
    char *text_2;
    void (*value_1)(char *, uint64, int64, void *, int64);
    char *text_3;
    uint128 buffer_1[65];

    text_2 = text_1;
    if (overlay_byte_3af518) {
        value_1 = (void (*)(char *, uint64, int64, void *, int64))overlay_long_3af510;
    } else {
        text_1 = aBeginmask;
        value_1 = (void (*)(char *, uint64, int64, void *, int64))find_script_api_function(aBeginmask);
        overlay_long_3af510 = (int64)value_1;
        overlay_byte_3af518 = 1;
    }
    if (value_1) {
        vector_1 = (Vec128) * (uint32 *)text_2;
        vector_2 = (Vec128) * ((uint32 *)text_2 + 2);
        vector_2.m128_f32[0] = (float)(vector_2.m128_f32[0] / *(float *)&int_1ed278) * *(float *)&int_16c54c;
        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] / *(float *)&int_1ed278) * *(float *)&int_16c54c;
        vector_3 = mm_shuffle_ps(vector_2, vector_2, 0);
        vector_4 = mm_shuffle_ps(vector_1, vector_1, 0);
        vector_5 = (Vec128)block_16bd40;
        vector_6 = (Vec128)block_16b670;
        vector_7 = (Vec128)block_16b4c0;
        value_2 = 0;
        si128 = mm_load_si128((const Vec128 *)&block_16c190);
        vector_8 = mm_load_si128((const Vec128 *)&block_16b5b0);
        do {
            buffer_1[value_2++] =
                AS(uint128,
                   mm_max_ps((Vec128)0LL, mm_sub_ps(mm_min_ps(vector_3, mm_cvtepi32_ps(mm_sub_epi32(
                                                                            (Vec128)mm_shuffle_ps(vector_6, vector_5, 136), (Vec128)-1LL))),
                                                    mm_max_ps(vector_4, mm_cvtepi32_ps(vector_7)))));
            vector_6 = (Vec128)mm_add_epi64((Vec128)vector_6, si128);
            vector_5 = (Vec128)mm_add_epi64((Vec128)vector_5, si128);
            vector_7 = mm_add_epi32(vector_7, vector_8);
        } while (value_2 != 64);
        text_3 = (char *)&overlay_data_3a6510;
        amount_5 = *(float *)&int_1ed27c;
        fminf_2 = 0;
        amount_6 = *(float *)&overlay_int_16c808;
        vector_9 = (Vec128)block_16b760;
        vector_10 = (Vec128)block_16c150;
        do {
            fmaxf_2 = (float)(int)fminf_2++;
            fmaxf_3 = AS(float, fmaxf(AS(vec_f4, (float)(*((float *)text_2 + 1) / amount_5) * amount_6), AS(vec_f4, fmaxf_2)));
            vector_11 = AS(Vec128, 0);
            vector_11.m128_f32[0] =
                AS(float, fmaxf(AS(vec_f4, 0.0),
                                fminf(AS(vec_f4, (float)(*((float *)text_2 + 3) / amount_5) * amount_6), AS(vec_f4, (float)(int)fminf_2)) -
                                    fmaxf_3));
            vector_12 = mm_shuffle_ps(vector_11, vector_11, 0);
            for (i = 0; i != 64; ++i) {
                vector_13 = mm_cvttps_epi32(mm_add_ps(mm_mul_ps(mm_mul_ps((Vec128)buffer_1[i], vector_12), vector_9), vector_10));
                vector_14 = mm_packus_epi32(vector_13, vector_13);
                *(uint32 *)&text_3[i * 4] = mm_cvtsi128_si32(mm_packus_epi16(vector_14, vector_14));
            }
            text_3 += 256;
        } while (fminf_2 != 144);
        value_1(text_1, value_1, 256, &overlay_data_3a6510, 144);
    }
    return value_1 != 0;
}

// Draws an image with drawImage inside the clip area.
int64 draw_image_clipped(char *text_1, void *pointer_1, int64 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in,
                         vec_f4 vector_4_in, vec_f4 vector_5_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6, vector_7, vector_8, vector_9, inserted, vector_10, vector_11, vector_12, vector_13, vector_14, vector_16, vector_17,
        vector_18, vector_19;
    Vec128 vector_20, vector_21;
    int value_1, value_2, value_3;
    int64 result, value_8, value_12;
    uint64 value_4, value_11;
    Vec128 vector_15;
    uint8 value_5;
    uint32 value_6;
    char value_7;
    double amount_1, amount_2, amount_3;
    int64 (*value_9)(uint64, uint64, uint64, uint64, double, double, double, double);
    int64 (*value_10)(void);

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    vector_6 = vector_3;
    vector_7 = vector_2;
    vector_8 = vector_1;
    value_1 = (int)text_1;
    if (!overlay_byte_3af768) {
        text_1 = aDrawimage;
        vector_17 = vector_3;
        vector_18 = vector_2;
        vector_19 = vector_1;
        vector_20 = vector_4;
        vector_21 = vector_5;
        value_9 = (int64 (*)(uint64, uint64, uint64, uint64, double, double, double, double))find_script_api_function(aDrawimage);
        vector_5 = vector_21;
        vector_8 = vector_1;
        vector_7 = vector_2;
        vector_6 = vector_3;
        overlay_long_3af760 = value_9;
        overlay_byte_3af768 = 1;
    }
    result = 0;
    if (value_1 >= 0) {
        vector_9 =
            mm_and_ps(mm_insert_ps(mm_insert_ps(mm_insert_ps(vector_7, vector_8, 16), vector_6, 32), vector_4, 48), (Vec128)block_16bde0);
        if (!mm_movemask_ps(mm_or_ps(mm_cmpunord_ps(vector_9, (Vec128)block_16b970), mm_cmpeq_ps(vector_9, (Vec128)block_16b970))) &&
            vector_4.m128_f32[0] > 0.0 && vector_6.m128_f32[0] > 0.0 &&
            AS_FLOAT(block_16bde0 & vector_5.m128_i32[0]) != *(float *)&int_16c7dc) {
            inserted = mm_insert_ps(vector_8, vector_7, 16);
            vector_10 = mm_insert_ps(vector_6, vector_4, 16);
            if (!overlay_byte_3af778) {
                text_1 = aEndmask;
                vector_17 = vector_6;
                vector_18 = vector_7;
                vector_19 = vector_8;
                vector_20 = vector_4;
                vector_21 = vector_5;
                value_10 = (int64 (*)(void))find_script_api_function(aEndmask);
                vector_5 = vector_21;
                vector_6 = vector_17;
                overlay_long_3af770 = value_10;
                overlay_byte_3af778 = 1;
            }
            vector_11 = mm_add_ps(vector_10, inserted);
            value_2 = int_3a63cc;
            if (int_3a63cc) {
                value_3 = 16;
                if (int_3a63cc < 16)
                    value_3 = int_3a63cc;
                arg_1 = 16LL * value_3;
                pointer_1 = &data_3a63e0;
                value_4 = *(uint64 *)((char *)&data_3a63e0 + arg_1 - 16);
                vector_12 = (Vec128) * (uint64 *)((char *)&data_3a63e0 + arg_1 - 8);
            } else {
                vector_12 = mm_insert_ps((Vec128)(uint32)int_1ed278, (Vec128)(uint32)int_1ed27c, 16);
                value_4 = 0;
            }
            value_11 = value_4;
            mm_storel_ps((double *)&value_12, vector_12);
            vector_13 =
                mm_cmpnlt_ps(mm_blendv_ps(mm_max_ps((Vec128)value_4, inserted), (Vec128)value_4, mm_cmpunord_ps(inserted, inserted)),
                             mm_blendv_ps(mm_min_ps(vector_12, vector_11), vector_12, mm_cmpunord_ps(vector_11, vector_11)));
            if (!mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_13, vector_13))) {
                if (value_2 &&
                    (vector_14 = mm_cmpnle_ps(mm_movehdup_ps((Vec128)value_4), vector_7),
                     vector_15 = (Vec128)mm_or_ps(mm_cmpnle_ps((Vec128)value_4, vector_8), vector_14),
                     vector_16 = mm_cmpnle_ps(vector_11, vector_12), value_5 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_16, vector_16)),
                     ((value_5 & 2) != 0) | (value_5 | (uint8)mm_cvtsi128_si32(vector_15)) & 1)) {
                    vector_20 = vector_4;
                    vector_19 = vector_8;
                    vector_18 = vector_7;
                    vector_17 = vector_6;
                    vector_21 = vector_5;
                    LOW8(value_6) = begin_rounded_mask((char *)&value_11, *(double *)vector_14.m128_u64, *(double *)vector_12.m128_u64,
                                                       *(double *)vector_15.m128i_i64, *(double *)vector_4.m128_u64);
                    value_7 = value_6;
                    HIGH32(amount_1) = vector_17.m128_i32[1];
                    *(float *)&amount_1 = vector_17.m128_f32[0] / *(float *)&int_1ed278;
                    HIGH32(amount_2) = vector_18.m128_i32[1];
                    *(float *)&amount_2 = vector_18.m128_f32[0] / *(float *)&int_1ed27c;
                    HIGH32(amount_3) = vector_19.m128_i32[1];
                    *(float *)&amount_3 = vector_19.m128_f32[0] / *(float *)&int_1ed278;
                    overlay_long_3af760(&value_11, value_6, value_8, (uint32)value_1, AS_DOUBLE(int_1ed278), amount_3, amount_2, amount_1);
                    if (value_7)
                        overlay_long_3af770();
                } else {
                    vector_6.m128_f32[0] = vector_6.m128_f32[0] / *(float *)&int_1ed278;
                    vector_7.m128_f32[0] = vector_7.m128_f32[0] / *(float *)&int_1ed27c;
                    vector_8.m128_f32[0] = vector_8.m128_f32[0] / *(float *)&int_1ed278;
                    overlay_long_3af760(text_1, pointer_1, arg_1, (uint32)value_1, AS_DOUBLE(int_1ed278), *(double *)vector_8.m128_u64,
                                        *(double *)vector_7.m128_u64, *(double *)vector_6.m128_u64);
                }
            }
            return 1;
        }
    }
    return result;
}

extern _UNKNOWN inside_f68f9;

// Checks for visible mod windows when a mod window is active. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 is_any_window_visible(void) {
    double amount_1, amount_2;
    int64 result;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    amount_2 = 0;
    if ((int16 *)pointer_1f9a40 == &short_3e4380)
        continue_at(inside_f68f9);
    LOW8(result) = has_drawable_window(amount_1, amount_2);
    return result;
}

// Looks for a shown window with a texture and some opacity. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
char has_drawable_window(double amount_1, double amount_2) {
    int64 value_1;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    pointer_1 = 0;
    if (!*pointer_1 || !pointer_1[1])
        return 0;
    value_1 = 0;
    while (!data_3e51d0[value_1] || !data_3e51d0[value_1 + 1] || *(int *)&data_3e51d0[value_1 + 36] < 0 ||
           *(float *)&data_3e51d0[value_1 + 40] <= 0.0) {
        value_1 += 200;
        if (value_1 == 4800)
            return 0;
    }
    return 1;
}

// Draws the mod windows and cursor and feeds them controller input.
char draw_mod_windows(uint8 *pointer_1) {
    uint64 value_1;
    int value_2, value_3, epi32, value_9, value_12, value_15, value_16, value_18, value_19, value_20, value_23, value_24, value_25,
        value_26;
    int value_33, value_34, value_38, value_39, value_40, value_41;
    int32 value_4, value_27;
    Vec128 vector_1;
    char value_5, value_6, value_22, value_28, value_29;
    Vec128 vector_2, vector_3, vector_4, inserted, vector_5, vector_6, vector_7, vector_8, vector_9;
    int64 value_7, value_10, value_13, value_14, value_17, value_30, value_32, value_36, value_37;
    bool value_8, value_11;
    uint32 value_21, value_35;
    int128 wide_1;
    int value_31;
    double amount_1, amount_2, amount_3, amount_4;
    uint32 value_42;
    uint8 *pointer_2;
    int128 *pointer_3;
    int16 *window;
    int16 *window_2;
    float buffer_1[6];
    uint8 *pointer_4;

    pointer_2 = pointer_1;
    value_1 = pointer_1[12] + 2 * (uint32)pointer_1[13];
    value_2 = pointer_1[17];
    LOW8(value_3) = value_2 != 0;
    byte_3e4378 = value_2 != 0 && pointer_1[16] == 0;
    if (pointer_1[14] || (uint32)value_1 || int_3e4370 || overlay_byte_3e64a5 == 1) {
        vector_9.m128_u64[0] = value_1;
        get_screen_size_floats(buffer_1, (float *)&value_37);
        value_4 = vector_9.m128_i32[0];
        vector_1 = mm_cvttps_epi32(mm_insert_ps((Vec128)LOW32(buffer_1[0]), (Vec128)(uint32)value_37, 16));
        value_3 = mm_movemask_pd((Vec128)mm_cvtepi32_epi64(mm_cmpgt_epi32(mm_load_si128((const Vec128 *)&block_16b300), vector_1)));
        if (!value_3) {
            value_5 = 1;
            value_6 = 1;
            if (pointer_1[14]) {
                value_6 = byte_3e64a6;
                if (!byte_3e64a6) {
                    mm_storel_ps((double *)&long_3e64a8, mm_cvtepi32_ps(mm_srli_epi32(vector_1, 1u)));
                    byte_3e64a6 = 1;
                }
                overlay_byte_3e64a5 = 1;
            }
            vector_2 = mm_cvtepi32_ps(vector_1);
            vector_8 = vector_2;
            vector_2.m128_f32[0] = vector_2.m128_f32[0] / *(float *)&int_16c8f8;
            value_42 = vector_9.m128_i32[0] + 4 * value_2;
            vector_3 = mm_mul_ps(mm_moveldup_ps(vector_2), (Vec128) * (uint64 *)pointer_1);
            value_37 = 0;
            value_38 = mm_cvtsi128_si32(vector_1);
            epi32 = mm_extract_epi32(vector_1, 1);
            value_39 = epi32;
            mm_storel_ps(&amount_4, vector_3);
            pointer_3 = &block_3e64c0;
            if (!byte_3e64b0)
                pointer_3 = (int128 *)&value_37;
            value_7 = 0;
            do {
                *((float *)&long_3e64a8 + value_7) =
                    AS(float, fmaxf(AS(vec_f4, (float)*((int *)pointer_3 + value_7)),
                                    fminf(AS(vec_f4, (float)(*((uint32 *)pointer_3 + value_7 + 2) - 1)),
                                          AS(vec_f4, *((float *)&long_3e64a8 + value_7) + *((float *)&amount_4 + value_7)))));
                value_7 = 1;
                value_8 = (value_5 & 1) == 0;
                value_5 = 0;
            } while (!value_8);
            value_9 = (int)*(float *)&long_3e64a8;
            value_10 = (uint32)(int)*((float *)&long_3e64a8 + 1);
            value_11 = 1;
            if (((int_3e64d0 == (int)*(float *)&long_3e64a8) & (uint8)value_6) != 0)
                value_11 = int_3e64d4 != (uint32)value_10;
            int_3e64d0 = (int)*(float *)&long_3e64a8;
            int_3e64d4 = (int)*((float *)&long_3e64a8 + 1);
            if (long_3e64d8) {
                window = find_window_by_handle((int16 *)long_3e64d8);
                value_4 = vector_9.m128_i32[0];
                window_2 = window;
            } else {
                window_2 = (int16 *)pointer_1f9a40;
                if ((int16 *)pointer_1f9a40 == &short_3e4380 || !AT(uint8, pointer_1f9a40, 1LL) ||
                    (value_15 = AT(uint32, pointer_1f9a40, 20LL), value_15 > value_9) ||
                    (value_16 = AT(uint32, pointer_1f9a40, 24LL), value_16 > (int)value_10) ||
                    AT(uint32, pointer_1f9a40, 28LL) + value_15 <= value_9 ||
                    AT(uint32, pointer_1f9a40, 32LL) + value_16 <= (int)value_10) {
                    value_17 = 0;
                    while (1) {
                        if (data_3e51d0[value_17]) {
                            if (data_3e51d0[value_17 + 1]) {
                                if (*(int *)&data_3e51d0[value_17 + 36] >= 0 && *(float *)&data_3e51d0[value_17 + 40] > 0.0) {
                                    value_18 = *(uint32 *)&data_3e51d0[value_17 + 20];
                                    if (value_18 <= value_9) {
                                        value_19 = *(uint32 *)&data_3e51d0[value_17 + 24];
                                        if (value_19 <= (int)value_10 && *(uint32 *)&data_3e51d0[value_17 + 28] + value_18 > value_9 &&
                                            *(uint32 *)&data_3e51d0[value_17 + 32] + value_19 > (int)value_10)
                                            break;
                                    }
                                }
                            }
                        }
                        value_17 += 200;
                        if (value_17 == 4800)
                            goto LABEL_46;
                    }
                    window_2 = (int16 *)&data_3e51d0[value_17];
                }
            }
            if (window_2 && window_2 != &short_3e4380) {
                value_41 = value_9;
                value_12 = value_9 - *((uint32 *)window_2 + 5);
                value_36 = value_10;
                value_13 = (uint16)value_12 | (uint32)(((uint32)value_10 - *((uint32 *)window_2 + 6)) << 16);
                value_40 = epi32;
                pointer_4 = pointer_1;
                if (value_11) {
                    value_14 = value_42;
                    queue_window_message(*((uint32 *)window_2 + 4), window_2, 512, value_42, value_13);
                    value_4 = vector_9.m128_i32[0];
                } else {
                    value_14 = value_42;
                }
                value_20 = ~value_4;
                value_21 = 0;
                value_22 = 1;
                value_23 = 513;
                value_24 = int_3e4370;
                do {
                    value_25 = value_4 ^ value_24;
                    if (_bittest(&value_25, value_21)) {
                        queue_window_message(*((uint32 *)window_2 + 4), window_2, _bittest(&value_20, value_21) + value_23, value_14,
                                             value_13);
                        value_4 = vector_9.m128_i32[0];
                        value_24 = int_3e4370;
                    }
                    value_21 = 1;
                    value_23 = 516;
                    value_8 = (value_22 & 1) == 0;
                    value_22 = 0;
                } while (!value_8);
                pointer_2 = pointer_4;
                value_26 = *((uint32 *)pointer_4 + 2);
                epi32 = value_40;
                if (value_26) {
                    queue_window_message(*((uint32 *)window_2 + 4), window_2, 522, value_42 + (value_26 << 16),
                                         (uint32)(uint16)value_41 | ((uint32)value_36 << 16));
                    value_4 = vector_9.m128_i32[0];
                }
            }
        LABEL_46:
            value_27 = 0;
            if (*((uint32 *)pointer_2 + 2) | value_4 & ~int_3e4370) {
                note_input_event_time();
                value_4 = vector_9.m128_i32[0];
                value_27 = vector_9.m128_i32[0] & ~int_3e4370;
            }
            int_3e4374 |= value_27;
            int_3e4370 = value_4;
            if (pointer_2[16] || pointer_2[15] && !pointer_2[14]) {
                overlay_byte_3e64a5 = 0;
                value_28 = 0;
            } else {
                value_28 = 0;
                if (overlay_byte_3e64a5 == 1 && int_3e80e0 >= 0 && !byte_3e6490) {
                    value_33 = epi32;
                    value_34 = overlay_data_1f9ea0[overlay_int_3e80e4];
                    value_28 = 1;
                    if (value_34 != int_3e649c) {
                        value_35 = overlay_int_3e80e4 ^ (value_34 >= 0);
                        if ((uint8)draw_cursor_image(value_35)) {
                            if (overlay_data_1f9ea0[value_35] == int_3e649c &&
                                !(uint8)forward_blur_flag_query(*((uint32 *)&overlay_data_1f9ea8 + value_35)))
                                overlay_int_3e80e4 = value_35;
                        } else {
                            draw_cursor_image(overlay_int_3e80e4);
                        }
                    }
                    epi32 = value_33;
                }
            }
            vector_4 = AS(Vec128, 0);
            vector_4.m128_f32[0] = (float)epi32;
            wide_1 = overlay_block_16c070;
            *(float *)&wide_1 = vector_8.m128_f32[0];
            vector_8 = (Vec128)wide_1;
            vector_9 = mm_blend_ps(vector_4, (Vec128)(*(int128 *)0x16B530LL), 14);
            value_29 = 1;
            value_30 = 0;
            do {
                if (*((int *)&overlay_data_1f9ea8 + value_30) >= 0) {
                    value_31 = overlay_data_1f9ea0[value_30];
                    if (value_31 >= 0) {
                        get_cursor_image(buffer_1, value_31, 4);
                        HIGH32(amount_1) = 0;
                        HIGH32(amount_2) = 0;
                        *(uint64 *)&amount_3 = (uint32)int_16c594;
                        if (value_30 != overlay_int_3e80e4)
                            amount_3 = 0.0;
                        inserted = mm_insert_ps((Vec128)(uint32)long_3e64a8, (Vec128)LOW32(buffer_1[2]), 16);
                        vector_5 = mm_insert_ps((Vec128)HIGH32(long_3e64a8), (Vec128)LOW32(buffer_1[3]), 16);
                        if (!value_28)
                            amount_3 = 0.0;
                        vector_6 = mm_div_ps(inserted, vector_8);
                        vector_7 = mm_div_ps(vector_5, vector_9);
                        *(float *)&amount_1 = (float)LOW_INT32(buffer_1[0]) / *(float *)&int_16c8f8;
                        *(float *)&amount_2 = (float)LOW_INT32(buffer_1[1]) / *(float *)&int_16c76c;
                        forward_to_blur_draw(*((uint32 *)&overlay_data_1f9ea8 + value_30),
                                             *(double *)mm_hsub_ps(vector_6, vector_6).m128_u64,
                                             *(double *)mm_hsub_ps(vector_7, vector_7).m128_u64, amount_1, amount_2, amount_3);
                    }
                }
                value_30 = 1;
                value_8 = (value_29 & 1) == 0;
                value_29 = 0;
            } while (!value_8);
            LOW8(value_3) = overlay_int_3e80e4;
            value_32 = *((uint32 *)&overlay_data_1f9ea8 + (uint32)overlay_int_3e80e4);
            if ((int)value_32 >= 0)
                LOW8(value_3) = ignore_blur_argument(value_32);
        }
    }
    return value_3;
}

// Creates or updates the cursor texture for the current size.
int64 draw_cursor_image(uint32 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_5;
    int value_4, blur;
    uint32 buffer_1[4];

    value_2 = arg_1;
    value_3 = *((uint32 *)&overlay_data_1f9ea8 + arg_1);
    if ((int)value_3 < 0) {
        blur = init_blur_with_allocator();
        value_3 = (uint32)blur;
        *((uint32 *)&overlay_data_1f9ea8 + value_2) = blur;
        overlay_data_1f9ea0[value_2] = -1;
        if (blur < 0)
            return 0;
        value_4 = -1;
    } else {
        value_4 = overlay_data_1f9ea0[value_2];
    }
    LOW8(value_1) = 1;
    if (value_4 != int_3e649c && !(uint8)forward_blur_flag_query(value_3)) {
        get_cursor_image(buffer_1, int_3e649c, 4);
        if ((uint8)draw_blurred_window(*((uint32 *)&overlay_data_1f9ea8 + value_2), value_5, buffer_1[0], buffer_1[1], buffer_1[0],
                                       ignore_texture_release))
            overlay_data_1f9ea0[value_2] = int_3e649c;
    }
    return value_1;
}

// Empty callback for a texture upload.
void ignore_texture_release(void) {
    ;
}

// Sends a window position, size and opacity to its texture layer. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 update_window_on_screen(int64 window, double amount_1) {
    int64 result, value_1;
    double amount_2, amount_3, amount_6, amount_7, amount_8;
    float amount_4, amount_5;
    uint64 buffer_1[2];

    result = get_screen_size_floats((float *)buffer_1, (float *)buffer_1 + 1);
    value_1 = AT(uint32, window, 36);
    if ((int)value_1 >= 0) {
        result = (uint32)(int)*(float *)buffer_1;
        if ((int)result > 0 && (int)*((float *)buffer_1 + 1) > 0) {
            amount_4 = *(float *)&int_16c594 / (float)(int)result;
            amount_5 = *(float *)&int_16c594 / (float)(int)*((float *)buffer_1 + 1);
            HIGH32(amount_6) = 0;
            *(float *)&amount_6 = (float)AT(int, window, 20) * amount_4;
            *(float *)&amount_2 = (float)AT(int, window, 24) * amount_5;
            *(float *)&amount_3 = (float)AT(int, window, 28) * amount_4;
            HIGH32(amount_7) = 0;
            *(float *)&amount_7 = (float)AT(int, window, 32) * amount_5;
            amount_8 = 0.0;
            if (AT(uint8, window, 1))
                *(uint64 *)&amount_8 = AT(uint32, window, 40);
            return forward_to_blur_draw(value_1, amount_6, amount_2, amount_3, amount_7, amount_8);
        }
    }
    return result;
}

// Uploads a new window image and position and logs timing.
int64 paint_layered_window(char *text_1, int64 *pointer_1, uint32 *pointer_2, uint32 *pointer_3, char *text_2, int *pointer_4) {
    double amount_1;
    int64 window_3, value_8;
    int value_1, value_2, value_3, value_4, blur, value_6, value_7, value_9, value_10, value_11;
    uint32 value_5;
    uint8 draw_blurred_window_2;
    int16 *window_2;
    uint32 buffer_1[11];
    int *a6a;

    window_2 = find_window_by_handle((int16 *)text_1);
    if (!window_2)
        goto LABEL_42;
    window_3 = (int64)window_2;
    if (window_2 == &short_3e4380)
        return 0;
    if (pointer_2) {
        *((uint32 *)window_2 + 5) = *pointer_2;
        *((uint32 *)window_2 + 6) = pointer_2[1];
    }
    if (pointer_3) {
        *((uint32 *)window_2 + 7) = *pointer_3;
        *((uint32 *)window_2 + 8) = pointer_3[1];
    }
    if (a6a) {
        *(float *)&amount_1 = (float)*((uint8 *)a6a + 2) / *(float *)&int_16c898;
        *((uint32 *)window_2 + 10) = LOW32(amount_1);
    }
    if (!text_2) {
        update_window_on_screen(window_2, amount_1);
        return 1;
    }
    if (pointer_4) {
        value_1 = *pointer_4;
        value_2 = pointer_4[1];
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    if (!(uint8)get_selected_bitmap_info(text_2) || value_1 < 0 || value_2 < 0 || (value_3 = AT(uint32, window_3, 28), value_3 <= 0) ||
        (value_4 = AT(uint32, window_3, 32), value_4 <= 0) || value_1 + value_3 > value_9 || value_2 + value_4 > value_10) {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    blur = AT(uint32, window_3, 36);
    if (blur < 0) {
        blur = init_blur_with_allocator();
        AT(uint32, window_3, 36) = blur;
        if (overlay_int_3e92f4 <= 11) {
            ++overlay_int_3e92f4;
            write_log_line_cc1cc("window painted: %dx%d at %d,%d", AT(uint32, window_3, 28), AT(uint32, window_3, 32),
                                 AT(uint32, window_3, 20), AT(uint32, window_3, 24));
            blur = AT(uint32, window_3, 36);
        }
        if (blur < 0) {
            *(uint32 *)(get_current_thread_block() + 7820) = 8;
            return 0;
        }
    }
    if (AT(uint8, window_3, 1)) {
        value_5 = 0;
        do {
            if (!(uint8)forward_blur_flag_query((uint32)blur))
                break;
            if (!(uint8)give_mods_frame_turn(0))
                break;
            if (!AT(uint8, window_3, 1))
                break;
        } while (value_5++ <= 4);
    }
    if (!*(uint8 *)window_3 || AT(uint32, window_3, 36) != blur) {
    LABEL_42:
        *(uint32 *)(get_current_thread_block() + 7820) = 1400;
        return 0;
    }
    draw_blurred_window_2 =
        draw_blurred_window((uint32)blur, value_8 + 4 * value_11 * (uint64)(uint32)value_2 + 4LL * (uint32)value_1,
                            AT(uint32, window_3, 28), AT(uint32, window_3, 32), value_11, (int64)yield_if_running_too_long);
    if (draw_blurred_window_2 && overlay_int_1f9eb0 > 0 && (uint8)take_input_event_age(buffer_1)) {
        --overlay_int_1f9eb0;
        value_6 = buffer_1[0];
        value_7 = ((int64 (*)(void))inside_69cdd)();
        write_log_line_cc1cc("from button to painted window: %u ms, turn of %u us", value_6, value_7);
    }
    if (*(uint8 *)window_3) {
        if (AT(uint32, window_3, 36) == blur)
            update_window_on_screen(window_3, amount_1);
    }
    *(uint32 *)(get_current_thread_block() + 7820) = 8 * (draw_blurred_window_2 ^ 1);
    return draw_blurred_window_2;
}

// Turns the queued rectangles, texts and pictures into draw calls through given functions. Careful: this C does
// not know where the original gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 render_overlay_draw_list(int64 arg_1, uint64 arg_2, int64 arg_3, int arg_4, void (**pointer_1)(int64, int64, uint64), double amount_1,
                               vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int value_1, value_10, value_13, tint_color_2, value_35, value_43, value_45, value_46, value_49, value_50, value_51, value_52, value_53,
        value_58;
    int value_59, value_69, value_96, value_98, strlen_2, value_106, value_112, strlen_3, value_119, value_121, utf8_codepoint, strlen_4,
        visible_glyphs, value_133;
    int value_136, value_140, value_141, value_142, value_145, value_146, value_147, value_152, memcmp_2, value_159, value_160, value_174,
        value_176, value_177;
    int value_178, value_184, value_189, strlen_5, visible_glyphs_3, value_193, value_195, value_207, value_214, value_216,
        gradient_quad_vertices_2, value_224, value_230, value_232;
    Vec128 si128, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27,
        vector_29, vector_37, vector_38;
    Vec128 vector_39, vector_40, vector_41, vector_42;
    uint64 value_2, value_3, i, value_5, value_6, value_11, value_12, value_14, value_15, value_16, value_17, value_19, value_20,
        hash_text_layout_key_2;
    uint64 value_21, value_22, value_23, value_29, hash_text_layout_key_3, value_31, value_66, value_67, value_68, value_86, value_87,
        value_101, value_110, value_114;
    uint64 value_118, value_124, value_125, value_128, value_129, value_130, value_131, value_153, value_169, value_170, value_171,
        value_172, value_186, value_187;
    uint64 value_190, value_192, value_221, value_227, value_235, value_239;
    int64 value_4, value_7, value_8, value_9, value_24, value_27, value_28, value_30, value_32, value_33, value_34, value_36, value_37,
        value_38;
    int64 value_39, value_40, value_41, value_42, value_54, value_55, value_56, value_57, value_60, value_61, value_62, value_63, value_64,
        value_65;
    int64 value_71, value_74, value_76, value_77, value_78, value_79, value_80, value_81, value_82, value_83, value_84, value_85, value_88,
        value_89;
    int64 value_90, value_91, value_92, value_93, value_94, value_95, value_97, value_99, value_100, value_102, value_103, value_104,
        value_105, value_107;
    int64 value_108, value_109, value_113, value_117, value_122, value_123, value_126, value_127, value_132, value_148, value_149,
        value_150, value_162, value_163;
    int64 value_164, value_165, value_166, value_167, value_168, result, value_175, value_179, value_180, value_181, value_182, value_183,
        value_185, value_188;
    int64 value_194, value_196, value_197, value_198, value_199, value_200, value_201, j, value_202, value_203, value_204, value_205,
        value_206, value_208;
    int64 value_209, value_210, value_211, value_212, value_213, gradient_quad_vertices_3, value_218, value_219, value_220, value_222,
        value_223, value_226, value_229, value_233;
    int64 value_234, value_236, value_237, value_238;
    int16 gradient_quad_vertices, value_75, value_115, visible_glyphs_2, value_134, value_191;
    uint8 value_18, value_120, value_143, value_215;
    uint32 tint_color, value_44, value_47, value_70, builtin_glyph_index, value_135, value_151, value_155, value_156, value_158, value_161,
        value_225, value_231;
    float amount_2, builtin_text_width, amount_3, fminf_2, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, fminf_3, fmaxf_2,
        fmaxf_3, fmaxf_4;
    float fmaxf_5, amount_10, amount_11, amount_12, amount_13, amount_17, amount_22, amount_23;
    int32 value_25, value_116;
    bool value_26, has_overlay_picture_cache_2, value_48, value_72;
    char value_73, draw_existing_cached_picture_2, value_111, draw_existing_cached_picture_3, draw_existing_cached_picture_4;
    Vec128 vector_28, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36;
    uint32 value_137;
    int8 value_138, value_154;
    uint16 value_139, value_144, value_157;
    int value_173;
    double amount_14, amount_15, amount_16, amount_18, amount_19, amount_20, amount_21;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 *pointer_4;
    uint16 *pointer_5;
    int64 *color_cache_slot;
    double *pointer_6;
    float *pointer_7;
    char *text_1;
    uint8 *pointer_8;
    int16 *pointer_9;
    int16 *pointer_10;
    uint8 *pointer_11;
    int16 *pointer_12;
    uint8 *pointer_13;
    uint8 *pointer_14;
    bool *pointer_15;
    int64 *color_cache_slot_2;
    uint32 *pointer_16;
    int64 *color_cache_slot_3;
    uint8 *pointer_17;
    uint16 *pointer_18;
    uint16 *pointer_19;
    int64 *pointer_20;
    uint8 *pointer_21;
    void (**value_217)(uint64, int64, uint64);
    uint8 *pointer_22;
    uint16 *pointer_23;
    float *pointer_24;
    uint8 *pointer_25;
    uint32 buffer_1[4];
    void (**value_228)(int64, int64, uint64);
    uint8 buffer_2[48];
    uint8 buffer_3[112];
    uint8 *pointer_26;
    int16 *pointer_27;
    uint8 buffer_4[43];
    uint8 *pointer_28;

    // Never set in the original either: leftovers of the registers.
    amount_18 = 0;
    amount_19 = 0;
    amount_20 = 0;
    amount_21 = 0;
    LOW32(pointer_28) = arg_4;
    ++overlay_int_3efb58;
    value_229 = arg_3;
    overlay_long_3efb60 = arg_3;
    value_228 = pointer_1;
    overlay_long_3efb68 = (int64)pointer_1;
    value_226 = arg_1;
    overlay_long_3efb70 = arg_1;
    value_1 = 2 * (overlay_int_3efb58 < (uint32)overlay_int_3efb78) + 1;
    overlay_int_3efb7c = 0;
    overlay_int_3efb80 = 0;
    overlay_int_3efb84 = 0;
    overlay_int_3efb88 = 6000 * value_1;
    overlay_int_3efb8c = value_1 << 6;
    overlay_int_3efb90 = 64;
    overlay_int_3efb98 = overlay_int_3efb94;
    overlay_int_3efb94 = 0;
    si128.m128_u64[0] = 0;
    overlay_block_3efba0 = 0;
    overlay_int_3efbb0 = 0;
    overlay_int_3efbb8 = overlay_int_3efb58;
    upload_atlas_rows_in_chunks();
    value_235 = arg_2;
    if (arg_2) {
        value_2 = arg_2;
        value_3 = 0xFFFF000000010001LL;
        for (i = 0; i < value_2; i += value_4) {
            value_7 = overlay_long_3efb70;
            pointer_2 = *(uint8 **)(overlay_long_3efb70 + 8 * i);
            vector_42 = mm_cvtpd_ps(mm_sub_pd(
                mm_or_pd((Vec128)mm_unpacklo_ps((Vec128)(uint64)overlay_long_3efb60, (Vec128)block_16c010), (Vec128)overlay_block_16be70),
                (Vec128)overlay_block_16be70));
            vector_2 = (Vec128)mm_unpacklo_pd((Vec128)vector_42, (Vec128)vector_42);
            value_8 = overlay_long_3efb50;
            value_9 = overlay_int_3efb84++;
            value_9 *= 56;
            value_239 = overlay_long_3efb50 + value_9;
            vector_4 = (Vec128) * ((uint64 *)pointer_2 + 1);
            vector_1 = mm_add_ps((Vec128) * ((uint64 *)pointer_2 + 2), vector_4);
            value_10 = (pointer_2[28] << 16) | (pointer_2[29] << 8) | pointer_2[30];
            AT(uint64, overlay_long_3efb50, value_9) = pointer_2;
            *(uint32 *)(value_8 + value_9 + 8) = 0;
            *(uint16 *)(value_8 + value_9 + 12) = 0;
            *(uint16 *)(value_8 + value_9 + 14) = i;
            *(uint64 *)(value_8 + value_9 + 16) = value_3;
            vector_41 = vector_2;
            si128 = mm_mul_ps(mm_movelh_ps(vector_4, vector_1), vector_2);
            *(Vec128 *)(value_8 + value_9 + 24) = si128;
            *(uint32 *)(value_8 + value_9 + 40) = 0;
            *(uint32 *)(value_8 + value_9 + 44) = value_10;
            *(uint64 *)(value_8 + value_9 + 48) = 0;
            if (AT(uint8, overlay_long_3efb68, 32) &&
                (value_11 = value_2,
                 value_12 = layout_emoji_glyph_run((float **)(value_7 + 8 * i), value_2 - i, overlay_long_3efb60, buffer_4,
                                                   *(double *)si128.m128_u64),
                 value_2 = value_11, value_12)) {
                value_4 = value_12;
                value_5 = value_3;
                value_6 = value_239;
                AT(uint8, value_239, 8) = 1;
                gradient_quad_vertices = build_gradient_quad_vertices(buffer_4, buffer_2);
                value_2 = value_11;
                AT(uint16, value_6, 18) = gradient_quad_vertices;
                vector_1 = mm_add_ps((Vec128) * (uint64 *)&buffer_4[8], (Vec128) * (uint64 *)buffer_4);
                si128 = mm_mul_ps(mm_movelh_ps((Vec128) * (uint64 *)buffer_4, vector_1), vector_41);
                AT(Vec128, value_6, 24) = si128;
                value_3 = value_5;
            } else {
                value_13 = *pointer_2;
                if (value_13 == 2) {
                    value_19 = value_3;
                    value_20 = value_2;
                    value_4 = 1;
                    if (is_overlay_texture_id(*((uint32 *)pointer_2 + 10))) {
                        hash_text_layout_key_2 = hash_text_layout_key(pointer_2);
                        value_21 = value_239;
                        AT(uint64, value_239, 48) = hash_text_layout_key_2;
                        tint_color = tint_color_for_picture(pointer_2, hash_text_layout_key_2);
                        if (tint_color <= 0xFFFFFF) {
                            AT(uint8, value_21, 8) = 4;
                            AT(uint32, value_21, 44) = tint_color;
                            value_2 = value_20;
                            if (i + 1 >= value_20) {
                                AT(uint32, value_21, 16) = 65537;
                                value_3 = 0xFFFF000000010001LL;
                            } else {
                                vector_11 = mm_cvtpd_ps(
                                    mm_sub_pd(mm_or_pd((Vec128)mm_unpacklo_ps((Vec128)(uint64)overlay_long_3efb60, (Vec128)block_16c010),
                                                       (Vec128)overlay_block_16be70),
                                              (Vec128)overlay_block_16be70));
                                vector_1.m128_u64[0] = AT(uint32, value_21, 28);
                                value_27 = *(uint64 *)(overlay_long_3efb70 + 8 * i);
                                si128.m128_u64[0] = AT(uint32, value_21, 24);
                                vector_12.m128_i32[0] = AT(uint32, value_21, 32);
                                value_237 = value_2 - i;
                                vector_40.m128_u64[0] = 8 * i;
                                value_28 = 1;
                                amount_23 = vector_1.m128_f32[0];
                                vector_2.m128_u64[0] = si128.m128_u64[0];
                                vector_38 = vector_11;
                                do {
                                    value_30 = *(uint64 *)(vector_40.m128_u64[0] + overlay_long_3efb70 + 8 * value_28);
                                    if (*(uint8 *)value_30 != 2)
                                        goto LABEL_55;
                                    if (AT(uint32, value_30, 40) != AT(uint32, value_27, 40))
                                        goto LABEL_55;
                                    if (AT(uint8, value_30, 31) != AT(uint8, value_27, 31))
                                        goto LABEL_55;
                                    if (AT(uint8, value_27, 44))
                                        goto LABEL_55;
                                    if (AT(uint8, value_30, 44))
                                        goto LABEL_55;
                                    vector_3 = (Vec128)AT(uint64, value_30, 8);
                                    vector_13 = mm_mul_ps(vector_3, vector_11);
                                    if (vector_13.m128_f32[0] <=
                                            (float)((float)((float)(vector_12.m128_f32[0] - vector_2.m128_f32[0]) * *(float *)&int_16c920) +
                                                    vector_2.m128_f32[0]) ||
                                        (vector_2.m128_u64[0] = AT(uint32, value_239, 36),
                                         vector_13.m128_f32[0] >
                                             (float)(vector_12.m128_f32[0] + (float)(AT(float, value_239, 36) - vector_1.m128_f32[0]))) ||
                                        (vector_14 = mm_shuffle_ps(vector_13, vector_13, 85),
                                         vector_14.m128_f32[0] >= vector_2.m128_f32[0]) ||
                                        (vector_3 = mm_mul_ps(mm_add_ps(vector_3, (Vec128)AT(uint64, value_30, 16)), vector_11),
                                         vector_2.m128_u64[0] = mm_shuffle_ps(vector_3, vector_3, 85).m128_u64[0],
                                         vector_1.m128_f32[0] >= vector_2.m128_f32[0]) ||
                                        (vector_1.m128_i32[1] = vector_3.m128_i32[1],
                                         vector_1.m128_f32[0] = vector_3.m128_f32[0] - si128.m128_f32[0],
                                         (float)(vector_3.m128_f32[0] - si128.m128_f32[0]) > *(float *)&overlay_int_16c890)) {
                                    LABEL_55:
                                        value_31 = value_239;
                                        goto LABEL_56;
                                    }
                                    vector_39 = vector_14;
                                    vector_41 = vector_13;
                                    vector_42 = vector_3;
                                    hash_text_layout_key_3 = hash_text_layout_key(value_30);
                                    tint_color_2 = tint_color_for_picture((uint8 *)value_30, hash_text_layout_key_3);
                                    value_31 = value_239;
                                    if (tint_color_2 != AT(uint32, value_239, 44))
                                        goto LABEL_56;
                                    si128.m128_u64[0] = AT(uint32, value_239, 24);
                                    vector_3 = vector_41;
                                    amount_3 = vector_41.m128_f32[0] - si128.m128_f32[0];
                                    value_32 = 100000;
                                    value_33 = 100000;
                                    if ((float)(vector_41.m128_f32[0] - si128.m128_f32[0]) > *(float *)&overlay_int_16c814 &&
                                        *(float *)&overlay_int_16c974 > amount_3)
                                        value_33 =
                                            (uint32)(int)(float)((float)(amount_3 * *(float *)&int_16c5f8) + data_16d108[amount_3 < 0.0]);
                                    fminf_2 = vector_39.m128_f32[0];
                                    amount_4 = vector_39.m128_f32[0] - amount_23;
                                    vector_11 = vector_38;
                                    vector_12 = vector_42;
                                    if ((float)(vector_39.m128_f32[0] - amount_23) > *(float *)&overlay_int_16c814 &&
                                        *(float *)&overlay_int_16c974 > amount_4)
                                        value_32 =
                                            (uint32)(int)(float)((float)(amount_4 * *(float *)&int_16c5f8) + data_16d108[amount_4 < 0.0]);
                                    value_29 =
                                        0x9E3779B97F4A7C15LL *
                                        ((0x9E3779B97F4A7C15LL *
                                          ((0x9E3779B97F4A7C15LL * (AT(uint64, value_239, 48) ^ hash_text_layout_key_3)) ^ value_33 ^
                                           ((0x9E3779B97F4A7C15LL * (AT(uint64, value_239, 48) ^ hash_text_layout_key_3)) >> 29))) ^
                                         value_32 ^
                                         ((0x9E3779B97F4A7C15LL *
                                           ((0x9E3779B97F4A7C15LL * (AT(uint64, value_239, 48) ^ hash_text_layout_key_3)) ^ value_33 ^
                                            ((0x9E3779B97F4A7C15LL * (AT(uint64, value_239, 48) ^ hash_text_layout_key_3)) >> 29))) >>
                                          29));
                                    AT(uint64, value_239, 48) = value_29 ^ (value_29 >> 29);
                                    vector_1.m128_u64[0] = AT(uint32, value_31, 28);
                                    vector_1.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_1.m128_f32[0]), AS(vec_f4, fminf_2)));
                                    AT(uint32, value_31, 28) = vector_1.m128_i32[0];
                                    mm_storel_ps((double *)(value_31 + 32), mm_max_ps((Vec128)AT(uint64, value_31, 32), vector_12));
                                    ++value_28;
                                    vector_2.m128_u64[0] = vector_3.m128_u64[0];
                                } while (value_237 != value_28);
                                LOW16(value_28) = value_237;
                            LABEL_56:
                                AT(uint16, value_31, 18) = value_28;
                                AT(uint16, value_31, 16) = value_28;
                                value_4 = (uint16)value_28;
                                value_2 = value_235;
                                value_3 = 0xFFFF000000010001LL;
                            }
                            continue;
                        }
                        value_19 = 0xFFFF000000010001LL;
                    }
                    value_2 = value_20;
                    value_3 = value_19;
                } else {
                    vector_2 = mm_shuffle_ps(vector_42, vector_42, 85);
                    if (value_13 == 1) {
                        vector_41 = vector_2;
                        compute_item_transform(buffer_2, pointer_2, *(double *)si128.m128_u64, *(double *)vector_1.m128_u64,
                                               *(double *)vector_2.m128_u64);
                        value_14 = value_239;
                        AT(uint8, value_239, 8) = 2;
                        vector_39.m128_i32[0] = *(uint32 *)&buffer_2[20];
                        *(float *)&value_237 = (float)*(int *)&buffer_2[20];
                        AT(float, value_14, 40) = *(float *)buffer_2 * (float)*(int *)&buffer_2[20];
                        value_15 = 0x9E3779B97F4A7C15LL * (pointer_2[36] ^ 0x7E88LL);
                        buffer_1[0] = *((uint32 *)pointer_2 + 8);
                        memcpy_import();
                        value_16 = value_239;
                        value_17 = (0x9E3779B97F4A7C15LL * ((value_15 >> 29) ^ value_15 ^ value_231)) ^
                                   ((0x9E3779B97F4A7C15LL * ((value_15 >> 29) ^ value_15 ^ value_231)) >> 29);
                        AT(uint64, value_239, 48) = value_17;
                        value_18 = pointer_2[64];
                        if (value_18) {
                            pointer_3 = pointer_2 + 65;
                            do {
                                value_17 =
                                    (0x9E3779B97F4A7C15LL * (value_17 ^ value_18)) ^ ((0x9E3779B97F4A7C15LL * (value_17 ^ value_18)) >> 29);
                                AT(uint64, value_16, 48) = value_17;
                                value_18 = *pointer_3++;
                            } while (value_18);
                        }
                        vector_40 = (Vec128) * (uint32 *)&buffer_2[24];
                        AT(uint32, value_16, 24) = *(uint32 *)&buffer_2[24];
                        vector_2.m128_u64[0] = vector_41.m128_u64[0];
                        vector_5 = (Vec128) * ((uint32 *)pointer_2 + 8);
                        if (pointer_2[36]) {
                            vector_5.m128_f32[0] = measure_font_text_width(pointer_2[36], (int64)(pointer_2 + 64),
                                                                           vector_5.m128_f32[0] * vector_41.m128_f32[0]);
                        } else {
                            builtin_text_width = measure_builtin_text_width((int64)(pointer_2 + 64), vector_5.m128_f32[0],
                                                                            vector_42.m128_f32[0] / vector_41.m128_f32[0]);
                            vector_5.m128_f32[0] = builtin_text_width * vector_42.m128_f32[0];
                        }
                        value_2 = value_235;
                        value_3 = 0xFFFF000000010001LL;
                        value_25 = 2 * vector_39.m128_i32[0];
                        value_26 = pointer_2[36] == 0;
                        vector_6 = AS(Vec128, 0);
                        if (pointer_2[36]) {
                            vector_6 = (Vec128)(uint32)value_237;
                            vector_6.m128_f32[0] = *(float *)&value_237 + *(float *)&buffer_2[12];
                        }
                        si128 =
                            mm_add_ps(mm_unpacklo_ps((Vec128) * (uint32 *)&buffer_2[28], vector_40), mm_unpacklo_ps(vector_6, vector_5));
                        mm_storel_ps((double *)(value_16 + 28), si128);
                        if (value_26)
                            value_25 = 0;
                        vector_1.m128_i32[1] = 0;
                        vector_1.m128_f32[0] =
                            (float)((float)(*(uint32 *)&buffer_2[16] - value_25) * *(float *)&buffer_2[4]) + si128.m128_f32[0];
                        AT(uint32, value_16, 36) = vector_1.m128_i32[0];
                        value_4 = 1;
                    } else {
                        value_22 = value_239;
                        if (*((float *)pointer_2 + 6) == *(float *)&int_16c598) {
                            AT(uint8, value_239, 8) = 3;
                            amount_2 = *((float *)pointer_2 + 4) * vector_42.m128_f32[0];
                            value_23 = 0xA86F6DA5B9CC2981LL;
                            if (amount_2 > *(float *)&overlay_int_16c814) {
                                vector_1.m128_u64[0] = (uint32)overlay_int_16c974;
                                if (*(float *)&overlay_int_16c974 > amount_2) {
                                    vector_1.m128_u64[0] = 0;
                                    value_23 =
                                        0x9E3779B97F4A7C15LL *
                                        ((uint32)(int)(float)((float)(amount_2 * *(float *)&int_16c5f8) + data_16d108[amount_2 < 0.0]) ^
                                         0x501DLL);
                                }
                            }
                            si128.m128_u64[0] = *((uint32 *)pointer_2 + 5);
                            si128.m128_f32[0] = si128.m128_f32[0] * vector_2.m128_f32[0];
                            value_24 = 100000;
                            if (si128.m128_f32[0] > *(float *)&overlay_int_16c814) {
                                vector_1.m128_u64[0] = (uint32)overlay_int_16c974;
                                if (*(float *)&overlay_int_16c974 > si128.m128_f32[0]) {
                                    vector_1.m128_u64[0] = 0;
                                    si128.m128_f32[0] =
                                        (float)(si128.m128_f32[0] * *(float *)&int_16c5f8) + data_16d108[si128.m128_f32[0] < 0.0];
                                    value_24 = (uint32)(int)si128.m128_f32[0];
                                }
                            }
                            AT(uint64, value_22, 48) = (0x9E3779B97F4A7C15LL * (value_23 ^ value_24 ^ (value_23 >> 29))) ^
                                                       ((0x9E3779B97F4A7C15LL * (value_23 ^ value_24 ^ (value_23 >> 29))) >> 29);
                        } else {
                            vector_7 = (Vec128)AT(uint64, value_239, 32);
                            vector_2 = mm_mul_ps(mm_add_ps((Vec128)AT(uint64, value_239, 24), vector_7), (Vec128)block_16c210);
                            vector_3 = mm_movelh_ps(vector_3, vector_2);
                            vector_1 = mm_sub_ps(vector_7, (Vec128)AT(uint64, value_239, 24));
                            vector_8 = mm_mul_ps(vector_1, vector_1);
                            vector_1.m128_f32[0] =
                                (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + mm_shuffle_ps(vector_8, vector_8, 85).m128_f32[0];
                            vector_9 = AS(Vec128, 0);
                            vector_9.m128_f32[0] = fsqrt(vector_1.m128_f32[0]) * *(float *)&int_16c700;
                            vector_10 = mm_shuffle_ps(vector_9, vector_9, 0);
                            vector_2.m128_u64[0] = mm_sub_ps(vector_2, vector_10).m128_u64[0];
                            si128 = mm_add_ps(vector_10, vector_3);
                            si128.m128_u64[0] = vector_2.m128_u64[0];
                            AT(Vec128, value_239, 24) = si128;
                        }
                        value_4 = 1;
                    }
                }
            }
        }
    }
    value_34 = (uint32)overlay_int_3efb84;
    value_35 = (int)pointer_28;
    if (overlay_int_3efb84 > 0) {
        value_36 = overlay_long_3efb50;
        if ((uint32)overlay_int_3efb84 < 0x10) {
            value_37 = 0;
            do {
            LABEL_64:
                *(uint16 *)(value_36 + 2 * value_37 + 124096) = value_37;
                ++value_37;
            } while (value_34 != value_37);
            goto LABEL_65;
        }
        value_37 = overlay_int_3efb84 & 0x7FFFFFF0;
        si128 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16b860);
        value_38 = 0;
        vector_1 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16b190);
        vector_2 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16bf20);
        do {
            vector_3 = (Vec128)mm_add_epi16((Vec128)si128, (Vec128)vector_1);
            *(Vec128 *)(value_36 + value_38 + 124096) = si128;
            *(Vec128 *)(value_36 + value_38 + 124112) = vector_3;
            si128 = (Vec128)mm_add_epi16((Vec128)si128, (Vec128)vector_2);
            value_38 += 32;
        } while (((2 * (uint32)value_34) & 0xFFFFFFE0) != value_38);
        if (value_37 != value_34)
            goto LABEL_64;
    }
LABEL_65:
    has_overlay_picture_cache_2 = has_overlay_picture_cache();
    value_39 = (uint32)overlay_int_3efb84;
    if (!has_overlay_picture_cache_2 || overlay_int_3efb84 >= 641)
        goto LABEL_182;
    value_40 = overlay_long_3efb50;
    if (overlay_int_3efb84 <= 0) {
        value_49 = 1;
    } else {
        value_41 = overlay_long_3efb50 + 44;
        value_42 = 0;
        si128.m128_u64[0] = (uint32)int_16c744;
        value_43 = 0;
        do {
            value_44 = 0;
            if (value_42) {
                value_44 = 0;
                value_45 = value_42;
                do {
                    value_46 = value_45--;
                    pointer_4 = (uint32 *)(value_41 + 56LL * (uint32)(value_46 - 1));
                    while (1) {
                        value_47 = *((uint16 *)pointer_4 - 16);
                        if (value_44 <= value_47) {
                            vector_1.m128_u64[0] = (uint32) * (pointer_4 - 3);
                            vector_1.m128_f32[0] = vector_1.m128_f32[0] + si128.m128_f32[0];
                            vector_2.m128_u64[0] = *(uint32 *)(value_40 + 56 * value_42 + 24);
                            if (vector_2.m128_f32[0] < vector_1.m128_f32[0]) {
                                vector_1.m128_u64[0] = *(uint32 *)(value_40 + 56 * value_42 + 32);
                                vector_1.m128_f32[0] = vector_1.m128_f32[0] + si128.m128_f32[0];
                                vector_2.m128_u64[0] = (uint32) * (pointer_4 - 5);
                                if (vector_2.m128_f32[0] < vector_1.m128_f32[0]) {
                                    vector_1.m128_u64[0] = (uint32) * (pointer_4 - 2);
                                    vector_1.m128_f32[0] = vector_1.m128_f32[0] + si128.m128_f32[0];
                                    vector_2.m128_u64[0] = *(uint32 *)(value_40 + 56 * value_42 + 28);
                                    if (vector_2.m128_f32[0] < vector_1.m128_f32[0]) {
                                        vector_1.m128_u64[0] = *(uint32 *)(value_40 + 56 * value_42 + 36);
                                        vector_1.m128_f32[0] = vector_1.m128_f32[0] + si128.m128_f32[0];
                                        vector_2.m128_u64[0] = (uint32) * (pointer_4 - 4);
                                        if (vector_2.m128_f32[0] < vector_1.m128_f32[0])
                                            break;
                                    }
                                }
                            }
                        }
                        --value_45;
                        pointer_4 -= 14;
                        if (value_46-- <= 1)
                            goto LABEL_69;
                    }
                    value_48 = *((uint8 *)pointer_4 - 36) >= 2u && *(uint8 *)(value_40 + 56 * value_42 + 8) >= 2u &&
                               *pointer_4 == *(uint32 *)(value_40 + 56 * value_42 + 44);
                    value_44 = value_47 + !value_48;
                } while (value_46 >= 2);
            }
        LABEL_69:
            *(uint16 *)(value_40 + 56 * value_42 + 12) = value_44;
            if ((int)value_44 > value_43)
                value_43 = value_44;
            ++value_42;
        } while (value_42 != value_39);
        value_49 = value_43 + 1;
    }
    value_50 = 0;
    value_51 = value_49;
    value_52 = 0;
    value_53 = value_49;
    do {
        while ((int)value_39 > 0) {
            if ((uint32)value_39 == 1) {
                value_54 = 0;
            } else {
                pointer_5 = (uint16 *)(value_40 + 68);
                value_54 = 0;
                do {
                    if (value_50 == *(pointer_5 - 28)) {
                        value_56 = value_52++;
                        *(uint16 *)(value_40 + 2 * value_56 + 124096) = value_54;
                    }
                    if (value_50 == *pointer_5) {
                        value_57 = value_52++;
                        *(uint16 *)(value_40 + 2 * value_57 + 124096) = value_54 + 1;
                    }
                    value_54 += 2;
                    pointer_5 += 56;
                } while ((value_39 & 0x7FFFFFFE) != value_54);
            }
            if ((value_39 & 1) != 0 && value_50 == *(uint16 *)(value_40 + 56 * value_54 + 12)) {
                value_55 = value_52++;
                *(uint16 *)(value_40 + 2 * value_55 + 124096) = value_54;
            }
            ++value_50;
            --value_51;
            if (value_50 == value_49) {
                value_58 = overlay_long_3efb60;
                value_59 = HIGH32(overlay_long_3efb60);
                value_60 = 0;
                amount_5 = *(float *)&overlay_int_16c814;
                amount_6 = *(float *)&overlay_int_16c974;
                amount_7 = *(float *)&int_16c5f8;
                while (1) {
                    value_61 = *(uint16 *)(value_40 + 2 * value_60 + 124096);
                    value_62 = 56 * value_61;
                    if (*(uint8 *)(value_40 + 56 * value_61 + 8) >= 2u) {
                        vector_1.m128_u64[0] = *(uint32 *)(value_40 + value_62 + 24);
                        if (vector_1.m128_f32[0] > amount_5) {
                            si128.m128_u64[0] = *(uint32 *)(value_40 + value_62 + 28);
                            if (si128.m128_f32[0] > amount_5) {
                                vector_3.m128_u64[0] = *(uint32 *)(value_40 + value_62 + 32);
                                if (amount_6 > vector_3.m128_f32[0]) {
                                    vector_2.m128_u64[0] = *(uint32 *)(value_40 + value_62 + 36);
                                    if (vector_2.m128_f32[0] > si128.m128_f32[0] && vector_3.m128_f32[0] > vector_1.m128_f32[0] &&
                                        amount_6 > vector_2.m128_f32[0]) {
                                        value_63 = *(uint64 *)(value_40 + 56 * value_61);
                                        if (!AT(uint8, value_63, 44) ||
                                            (vector_15.m128_i32[1] = 0, vector_15.m128_f32[0] = (float)value_58,
                                             (float)(AT(float, value_63, 48) * (float)value_58) <= vector_1.m128_f32[0]) &&
                                                (float)(AT(float, value_63, 52) * (float)value_59) <= si128.m128_f32[0] &&
                                                (vector_15.m128_f32[0] = vector_15.m128_f32[0] * AT(float, value_63, 56),
                                                 vector_3.m128_f32[0] <= vector_15.m128_f32[0]) &&
                                                vector_2.m128_f32[0] <= (float)((float)value_59 * AT(float, value_63, 60))) {
                                            value_64 = 100000;
                                            value_65 = 100000;
                                            if (amount_6 > vector_1.m128_f32[0]) {
                                                vector_1.m128_f32[0] =
                                                    (float)(vector_1.m128_f32[0] * amount_7) + data_16d108[vector_1.m128_f32[0] < 0.0];
                                                value_65 = (uint32)(int)vector_1.m128_f32[0];
                                            }
                                            if (amount_6 > si128.m128_f32[0]) {
                                                si128.m128_f32[0] =
                                                    (float)(si128.m128_f32[0] * amount_7) + data_16d108[si128.m128_f32[0] < 0.0];
                                                value_64 = (uint32)(int)si128.m128_f32[0];
                                            }
                                            value_66 = 0x9E3779B97F4A7C15LL * (*(uint64 *)(value_40 + value_62 + 48) ^ value_65);
                                            value_67 = 0x9E3779B97F4A7C15LL *
                                                       ((0x9E3779B97F4A7C15LL * (value_66 ^ value_64 ^ (value_66 >> 29))) ^
                                                        *(uint32 *)(value_40 + value_62 + 44) ^
                                                        ((0x9E3779B97F4A7C15LL * (value_66 ^ value_64 ^ (value_66 >> 29))) >> 29));
                                            value_68 = 0x9E3779B97F4A7C15LL * (value_67 ^ AT(uint8, value_63, 31) ^ (value_67 >> 29));
                                            color_cache_slot = find_color_cache_slot(value_68 ^ (value_68 >> 29));
                                            value_69 = 8;
                                            if (overlay_int_3efb58 < (uint32)overlay_int_3efb78)
                                                value_69 = 1;
                                            value_70 = *((uint32 *)color_cache_slot + 2) + value_69;
                                            value_71 = overlay_long_3efb50;
                                            value_58 = overlay_long_3efb60;
                                            value_59 = HIGH32(overlay_long_3efb60);
                                            if (value_70 > overlay_int_3efb58) {
                                                value_40 = overlay_long_3efb50;
                                                amount_5 = *(float *)&overlay_int_16c814;
                                                amount_6 = *(float *)&overlay_int_16c974;
                                                amount_7 = *(float *)&int_16c5f8;
                                            } else {
                                                amount_8 = *(float *)(value_40 + value_62 + 24);
                                                vector_1 = (Vec128) * (uint64 *)(value_40 + value_62 + 28);
                                                amount_9 = mm_shuffle_ps(vector_1, vector_1, 85).m128_f32[0] - amount_8;
                                                value_72 = amount_9 < *(float *)&int_16c9f0;
                                                value_26 = amount_9 == *(float *)&int_16c9f0;
                                                vector_16 = (Vec128) * (uint64 *)(value_40 + value_62 + 36);
                                                vector_16.m128_f32[0] = amount_8;
                                                vector_17 = mm_movelh_ps(vector_16, vector_1);
                                                value_73 = *(uint8 *)(value_40 + value_62 + 8) == 3 && !value_72 && !value_26;
                                                vector_15 = mm_shuffle_ps((Vec128) * (uint64 *)(value_40 + value_62 + 36),
                                                                          (Vec128) * (uint64 *)(value_40 + value_62 + 36), 81);
                                                vector_3 = mm_sub_ps(vector_17, vector_15);
                                                vector_2 = mm_add_ps(vector_17, vector_15);
                                                si128 = mm_shuffle_ps(vector_3, vector_2, 120);
                                                value_74 = overlay_int_3efb7c;
                                                value_75 = *(uint16 *)(value_40 + value_62 + 12);
                                                vector_15.m128_u64[0] = mm_shuffle_ps(vector_2, vector_2, 255).m128_u64[0];
                                                vector_2.m128_u64[0] = mm_shuffle_ps(vector_2, vector_2, 85).m128_u64[0];
                                                fminf_3 = *(float *)mm_unpackhi_pd((Vec128)vector_3, (Vec128)vector_3).m128d_f64;
                                                vector_1.m128_i32[1] = vector_2.m128_i32[1];
                                                vector_1.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] - fminf_3) *
                                                                               (float)(vector_15.m128_f32[0] - vector_3.m128_f32[0])) +
                                                                       (float)((float)(vector_2.m128_f32[0] - fminf_3) *
                                                                               (float)(vector_15.m128_f32[0] - vector_3.m128_f32[0]));
                                                amount_7 = *(float *)&int_16c5f8;
                                                if (overlay_int_3efb7c > 0) {
                                                    value_76 = overlay_long_3efb50 + 202256;
                                                    value_77 = (uint32)overlay_int_3efb7c;
                                                    do {
                                                        if (AT(uint16, value_76, 4) == value_75) {
                                                            value_35 = (int)pointer_28;
                                                            if (*(uint32 *)value_76 == *(uint32 *)(value_40 + value_62 + 44) &&
                                                                AT(uint8, value_76, 7) == value_73) {
                                                                fmaxf_2 = AS(float, fmaxf(AS(vec_f4, AT(float, value_76, 32)),
                                                                                          AS(vec_f4, vector_2.m128_f32[0])) -
                                                                                        fminf(AS(vec_f4, AT(float, value_76, 24)),
                                                                                              AS(vec_f4, fminf_3)));
                                                                if (fmaxf_2 <= *(float *)&overlay_int_16c890) {
                                                                    fmaxf_3 = AT(float, value_76, 28);
                                                                    fmaxf_4 = AT(float, value_76, 20);
                                                                    if (value_73) {
                                                                        if ((float)(fmaxf_4 - vector_3.m128_f32[0]) <=
                                                                                *(float *)&int_16c7cc &&
                                                                            (float)(vector_3.m128_f32[0] - fmaxf_4) <=
                                                                                *(float *)&int_16c7cc &&
                                                                            (float)(fmaxf_3 - vector_15.m128_f32[0]) <=
                                                                                *(float *)&int_16c7cc &&
                                                                            (float)(vector_15.m128_f32[0] - fmaxf_3) <=
                                                                                *(float *)&int_16c7cc) {
                                                                            goto LABEL_147;
                                                                        }
                                                                    } else {
                                                                        fmaxf_5 = AS(float, fmaxf(AS(vec_f4, fmaxf_3),
                                                                                                  AS(vec_f4, vector_15.m128_f32[0])) -
                                                                                                fminf(AS(vec_f4, fmaxf_4),
                                                                                                      AS(vec_f4, vector_3.m128_f32[0])));
                                                                        if (fmaxf_5 <= *(float *)&overlay_int_16c890) {
                                                                            amount_10 = (float)((float)(fmaxf_5 * fmaxf_2) +
                                                                                                (float)(fmaxf_5 * fmaxf_2)) +
                                                                                        (float)((float)(fmaxf_5 * fmaxf_2) +
                                                                                                (float)(fmaxf_5 * fmaxf_2));
                                                                            if (amount_10 <= *(float *)&overlay_int_16c62c) {
                                                                                value_35 = (int)pointer_28;
                                                                                if (amount_10 <=
                                                                                    (float)((float)((float)((float)(vector_1.m128_f32[0] +
                                                                                                                    vector_1.m128_f32[0]) +
                                                                                                            AT(float, value_76, 16)) *
                                                                                                    *(float *)&int_16c7a8) +
                                                                                            (float)((float)(AT(uint32, value_76, 12) + 1) *
                                                                                                    *(float *)&overlay_int_16c58c)))
                                                                                    goto LABEL_147;
                                                                            }
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        value_76 += 152;
                                                        --value_77;
                                                    } while (value_77);
                                                    if (overlay_int_3efb7c == 256) {
                                                        value_40 = overlay_long_3efb50;
                                                        goto LABEL_149;
                                                    }
                                                }
                                                ++overlay_int_3efb7c;
                                                value_78 = 152 * value_74;
                                                value_76 = overlay_long_3efb50 + value_78 + 202256;
                                                *(uint32 *)value_76 = *(uint32 *)(value_40 + value_62 + 44);
                                                *(uint16 *)((char *)0x31614LL + value_71 + value_78) = value_75;
                                                *(uint8 *)(value_71 + value_78 + 202262) = 0;
                                                *(uint8 *)(value_71 + value_78 + 202263) = value_73;
                                                *(uint8 *)(value_71 + value_78 + 202264) = 0;
                                                *(uint64 *)(value_71 + value_78 + 202265) = 0;
                                                *(uint32 *)(value_71 + value_78 + 202272) = 0;
                                                *(Vec128 *)(value_71 + value_78 + 202276) = si128;
                                                *(uint64 *)(value_71 + value_78 + 202292) = 0;
                                                *(uint32 *)(value_71 + value_78 + 202300) = 0;
                                                *(uint64 *)(value_71 + value_78 + 202304) = 25095;
                                                *(uint128 *)(value_71 + value_78 + 202312) = 0;
                                                *(uint128 *)(value_71 + value_78 + 202328) = 0;
                                                *(uint128 *)(value_71 + value_78 + 202344) = 0;
                                                *(uint128 *)(value_71 + value_78 + 202360) = 0;
                                                *(uint128 *)(value_71 + value_78 + 202376) = 0;
                                                *(uint128 *)(value_71 + value_78 + 202392) = 0;
                                                value_71 = overlay_long_3efb50;
                                            LABEL_147:
                                                vector_18 = AT(Vec128, value_76, 20);
                                                vector_3.m128_u64[0] = mm_cmplt_ps(vector_18, si128).m128_u64[0];
                                                vector_19 = mm_cmplt_ps(si128, vector_18);
                                                vector_19.m128_u64[0] = vector_3.m128_u64[0];
                                                vector_2 = mm_and_ps(vector_18, vector_19);
                                                vector_15 = mm_or_ps(mm_andnot_ps(vector_19, si128), vector_2);
                                                AT(Vec128, value_76, 20) = vector_15;
                                                ++AT(uint32, value_76, 12);
                                                vector_1.m128_f32[0] =
                                                    (float)(vector_1.m128_f32[0] + vector_1.m128_f32[0]) + AT(float, value_76, 16);
                                                AT(uint32, value_76, 16) = vector_1.m128_i32[0];
                                                *(uint16 *)(value_40 + value_62 + 22) =
                                                    -13797 * ((uint32)(value_76 - value_71 - 202256) >> 3);
                                                value_40 = value_71;
                                                amount_5 = *(float *)&overlay_int_16c814;
                                                amount_6 = *(float *)&overlay_int_16c974;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    if (++value_60 >= overlay_int_3efb84)
                        goto LABEL_149;
                }
            }
            value_53 = value_51;
        }
        --value_53;
    } while (value_53);
LABEL_149:
    value_79 = (uint32)overlay_int_3efb7c;
    if (overlay_int_3efb7c > 0) {
        if ((uint32)overlay_int_3efb7c >= 4) {
            value_80 = overlay_int_3efb7c & 0x7FFFFFFC;
            value_81 = 0;
            si128 = (Vec128)overlay_block_16bb30;
            vector_1 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16c520);
            vector_2 = (Vec128)block_16c150;
            do {
                vector_20 = mm_movelh_ps(mm_unpacklo_ps((Vec128) * (uint32 *)(value_40 + value_81 + 202276),
                                                        (Vec128) * (uint32 *)((char *)0x316BCLL + value_40 + value_81)),
                                         mm_unpacklo_ps((Vec128) * (uint32 *)(value_40 + value_81 + 202580),
                                                        (Vec128) * (uint32 *)(value_40 + value_81 + 202732)));
                vector_21 = mm_unpacklo_ps((Vec128) * (uint32 *)(value_40 + value_81 + 202280),
                                           (Vec128) * (uint32 *)(value_40 + value_81 + 202432));
                vector_3 = mm_mul_ps(
                    mm_cvtepi32_ps(mm_add_epi32(mm_cvttps_epi32(mm_add_ps(mm_add_ps(vector_20, vector_20), si128)), (Vec128)vector_1)),
                    vector_2);
                *(uint32 *)(value_40 + value_81 + 202292) = vector_3.m128_i32[0];
                vector_22 = mm_movelh_ps(vector_21, mm_unpacklo_ps((Vec128) * (uint32 *)(value_40 + value_81 + 202584),
                                                                   (Vec128) * (uint32 *)((char *)0x317F0LL + value_40 + value_81)));
                vector_23 = mm_mul_ps(
                    mm_cvtepi32_ps(mm_add_epi32(mm_cvttps_epi32(mm_add_ps(mm_add_ps(vector_22, vector_22), si128)), (Vec128)vector_1)),
                    vector_2);
                *(uint32 *)(value_40 + value_81 + 202296) = vector_23.m128_i32[0];
                mm_storel_ps((double *)(value_40 + value_81 + 202444),
                             mm_shuffle_ps(mm_shuffle_ps(vector_23, vector_3, 17), vector_3, 226));
                mm_storel_ps((double *)(value_40 + value_81 + 202596), mm_unpackhi_ps(vector_3, vector_23));
                vector_15 = mm_shuffle_ps(mm_shuffle_ps(vector_23, vector_3, 255), vector_3, 226);
                mm_storel_ps((double *)(value_40 + value_81 + 202748), vector_15);
                value_81 += 608;
            } while (608LL * (((uint32)value_79 >> 2) & 0x1FFFFFFF) != value_81);
            if (value_80 == value_79)
                goto LABEL_157;
        } else {
            value_80 = 0;
        }
        value_82 = value_79 - value_80;
        pointer_6 = (double *)(value_40 + 152 * value_80 + 202292);
        si128 = (Vec128)overlay_block_16b870;
        vector_1 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16b330);
        vector_2 = (Vec128)block_16c210;
        do {
            vector_3 = mm_mul_ps(mm_cvtepi32_ps(mm_add_epi32(
                                     mm_cvttps_epi32(mm_add_ps(
                                         mm_add_ps((Vec128) * ((uint64 *)pointer_6 - 2), (Vec128) * ((uint64 *)pointer_6 - 2)), si128)),
                                     (Vec128)vector_1)),
                                 vector_2);
            mm_storel_ps(pointer_6, vector_3);
            pointer_6 += 19;
            --value_82;
        } while (value_82);
    }
LABEL_157:
    value_39 = (uint32)overlay_int_3efb84;
    if (overlay_int_3efb84 > 0) {
        value_83 = 0;
        si128.m128_u64[0] = (uint32)overlay_int_16c814;
        vector_1.m128_u64[0] = (uint32)overlay_int_16c974;
        vector_2.m128_u64[0] = 0;
        vector_3.m128_u64[0] = (uint32)int_16c5f8;
        do {
            value_88 = 56LL * *(uint16 *)(value_40 + 2 * value_83 + 124096);
            value_89 = *(uint16 *)(value_40 + value_88 + 22);
            if ((value_89 & 0x8000u) == 0LL) {
                value_90 = 152 * value_89;
                amount_11 = (float)(*(float *)(value_40 + value_88 + 24) - *(float *)(value_40 + value_90 + 202292)) +
                            (float)(*(float *)(value_40 + value_88 + 24) - *(float *)(value_40 + value_90 + 202292));
                value_91 = 100000;
                value_92 = 100000;
                if (amount_11 > si128.m128_f32[0] && vector_1.m128_f32[0] > amount_11)
                    value_92 = (uint32)(int)(float)((float)(amount_11 * vector_3.m128_f32[0]) + data_16d108[amount_11 < 0.0]);
                vector_15.m128_u64[0] = *(uint32 *)(value_40 + value_88 + 28);
                vector_15.m128_f32[0] = (float)(vector_15.m128_f32[0] - *(float *)(value_40 + value_90 + 202296)) +
                                        (float)(vector_15.m128_f32[0] - *(float *)(value_40 + value_90 + 202296));
                if (vector_15.m128_f32[0] > si128.m128_f32[0] && vector_1.m128_f32[0] > vector_15.m128_f32[0]) {
                    vector_15.m128_f32[0] =
                        (float)(vector_15.m128_f32[0] * vector_3.m128_f32[0]) + data_16d108[vector_15.m128_f32[0] < 0.0];
                    value_91 = (uint32)(int)vector_15.m128_f32[0];
                }
                value_84 = value_40 + value_88;
                value_85 = *(uint64 *)(value_40 + value_90 + 202304) ^ *(uint64 *)(value_40 + value_88 + 48);
                value_86 =
                    0x9E3779B97F4A7C15LL *
                    ((0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * value_85) ^ value_92 ^ ((0x9E3779B97F4A7C15LL * value_85) >> 29))) ^
                     value_91 ^
                     ((0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * value_85) ^ value_92 ^ ((0x9E3779B97F4A7C15LL * value_85) >> 29))) >>
                      29));
                value_87 = 0x9E3779B97F4A7C15LL * (value_86 ^ *(uint8 *)(*(uint64 *)value_84 + 31LL) ^ (value_86 >> 29));
                *(uint64 *)(value_40 + value_90 + 202304) = value_87 ^ (value_87 >> 29);
            }
            ++value_83;
        } while (value_39 != value_83);
    }
    if ((int)value_79 > 0) {
        value_93 = 202352;
        value_94 = 0;
        do {
            value_95 = overlay_long_3efb50;
            value_96 = 4;
            if (!*(uint8 *)(overlay_long_3efb50 + value_93 - 89)) {
                vector_24 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_93 - 68);
                vector_24.m128_f32[0] = (float)(vector_24.m128_f32[0] - *(float *)(overlay_long_3efb50 + value_93 - 60)) +
                                        (float)(vector_24.m128_f32[0] - *(float *)(overlay_long_3efb50 + value_93 - 60));
                value_96 =
                    (vector_24.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_24)).m128_f32[0]) + (int)vector_24.m128_f32[0] + 1;
            }
            vector_25 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_93 - 64);
            vector_25.m128_f32[0] = (float)(vector_25.m128_f32[0] - *(float *)(overlay_long_3efb50 + value_93 - 56)) +
                                    (float)(vector_25.m128_f32[0] - *(float *)(overlay_long_3efb50 + value_93 - 56));
            value_97 = *(uint64 *)(overlay_long_3efb50 + value_93 - 48);
            value_98 = (int)vector_25.m128_f32[0] + (vector_25.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_25)).m128_f32[0]);
            ((int64 (*)())memset)(&buffer_2[4], 0, 36);
            *(uint32 *)buffer_2 = 0x80000000;
            if (value_96 >= 0xFFFF)
                LOW16(value_96) = -1;
            *(uint16 *)&buffer_2[28] = value_96;
            if (value_98 >= 65534)
                LOW16(value_98) = -2;
            *(uint16 *)&buffer_2[30] = value_98 + 1;
            *(uint64 *)buffer_4 = value_97;
            *(uint64 *)&buffer_4[8] = (0x9E3779B97F4A7C15LL * (value_97 ^ 1)) ^ ((0x9E3779B97F4A7C15LL * (value_97 ^ 1)) >> 29);
            memcpy_import();
            *(uint64 *)(value_95 + value_93 - 8) = *(uint64 *)&buffer_2[32];
            si128 = *(Vec128 *)buffer_2;
            vector_1.m128_u64[0] = *(uint64 *)&buffer_2[16];
            *(uint128 *)(value_95 + value_93 - 24) = *(uint128 *)&buffer_2[16];
            *(Vec128 *)(value_95 + value_93 - 40) = si128;
            if (*(int *)(value_95 + value_93 - 84) >= 2) {
                draw_existing_cached_picture_2 = draw_existing_cached_picture(value_95 + value_93 - 40, value_95 + value_93);
                if (draw_existing_cached_picture_2)
                    overlay_int_3efb94 += *(uint16 *)(value_95 + value_93 - 12) * *(uint16 *)(value_95 + value_93 - 10);
                *(uint8 *)(value_95 + value_93 - 90) = draw_existing_cached_picture_2;
            }
            ++value_94;
            value_93 += 152;
        } while (value_94 < overlay_int_3efb7c);
        LOW32(value_39) = overlay_int_3efb84;
        value_35 = (int)pointer_28;
    }
LABEL_182:
    if ((int)value_39 <= 0)
        goto LABEL_306;
    value_99 = 0;
    while (2) {
        value_103 = overlay_long_3efb50;
        value_104 = 56 * value_99;
        if (*(uint8 *)(overlay_long_3efb50 + 56 * value_99 + 10))
            goto LABEL_186;
        value_105 = *(uint16 *)(overlay_long_3efb50 + value_104 + 22);
        if ((value_105 & 0x8000u) == 0LL && *(uint8 *)(overlay_long_3efb50 + 152 * value_105 + 202262) == 2)
            goto LABEL_186;
        pointer_7 = (float *)(overlay_long_3efb50 + value_104);
        value_106 = *(uint8 *)(overlay_long_3efb50 + value_104 + 8);
        if (value_106 == 4) {
            if (*(uint16 *)(overlay_long_3efb50 + value_104 + 16) < 2u)
                goto LABEL_186;
            if (overlay_int_3efb80 == 1024)
                goto LABEL_186;
            vector_1 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_104 + 24);
            if (vector_1.m128_f32[0] <= *(float *)&overlay_int_16c814)
                goto LABEL_186;
            vector_2 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_104 + 28);
            if (vector_2.m128_f32[0] <= *(float *)&overlay_int_16c814)
                goto LABEL_186;
            si128 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_104 + 32);
            vector_3.m128_u64[0] = (uint32)overlay_int_16c974;
            if (*(float *)&overlay_int_16c974 <= si128.m128_f32[0])
                goto LABEL_186;
            vector_3 = (Vec128) * (uint32 *)(overlay_long_3efb50 + value_104 + 36);
            if (vector_3.m128_f32[0] <= vector_2.m128_f32[0])
                goto LABEL_186;
            if (si128.m128_f32[0] <= vector_1.m128_f32[0])
                goto LABEL_186;
            vector_15.m128_u64[0] = (uint32)overlay_int_16c974;
            if (*(float *)&overlay_int_16c974 <= vector_3.m128_f32[0])
                goto LABEL_186;
            value_236 = value_99;
            value_113 = overlay_int_3efb80;
            value_114 = (0x9E3779B97F4A7C15LL * (*(uint64 *)(overlay_long_3efb50 + value_104 + 48) ^ 0x11ELL)) ^
                        ((0x9E3779B97F4A7C15LL * (*(uint64 *)(overlay_long_3efb50 + value_104 + 48) ^ 0x11ELL)) >> 29);
            ((int64 (*)())memset)(&buffer_2[4], 0, 36);
            *(uint32 *)buffer_2 = 0x80000000;
            vector_26 = mm_add_ps(mm_sub_ps(mm_unpacklo_ps(si128, vector_3), mm_unpacklo_ps(vector_1, vector_2)), (Vec128)block_16b8d0);
            vector_27 = mm_add_ps(vector_26, vector_26);
            vector_28 = mm_cvttps_epi32(vector_27);
            vector_1 = (Vec128)mm_sub_epi32(vector_28, (Vec128)mm_cmplt_ps(mm_cvtepi32_ps(vector_28), vector_27));
            vector_2 = (Vec128)mm_or_si128(
                mm_xor_si128(mm_cmpgt_epi32(mm_load_si128((const Vec128 *)&overlay_block_16b2a0), (Vec128)vector_1), (Vec128)block_16b0f0),
                mm_andnot_si128(mm_cmpgt_epi32((Vec128)vector_1, (Vec128)overlay_block_16bc40), (Vec128)vector_1));
            si128 = (Vec128)mm_shufflelo_epi16((Vec128)vector_2, 232);
            *(uint32 *)&buffer_2[28] = mm_cvtsi128_si32((Vec128)si128);
            *(uint64 *)buffer_4 = value_114;
            *(uint64 *)&buffer_4[8] = (0x9E3779B97F4A7C15LL * (value_114 ^ 1)) ^ ((0x9E3779B97F4A7C15LL * (value_114 ^ 1)) >> 29);
            memcpy_import();
            draw_existing_cached_picture_3 = draw_existing_cached_picture(buffer_2, value_103 + 72 * value_113 + 128544);
            if (draw_existing_cached_picture_3) {
                overlay_int_3efb94 += *(uint16 *)&buffer_2[28] * *(uint16 *)&buffer_2[30];
                value_35 = (int)pointer_28;
                if (draw_existing_cached_picture_3 == 2) {
                    value_115 = overlay_int_3efb80++;
                    *(uint16 *)(value_103 + value_104 + 20) = value_115;
                    *(uint8 *)(value_103 + value_104 + 11) = 1;
                    *(uint16 *)(value_103 + value_104 + 18) = 1;
                }
                goto LABEL_185;
            }
            color_cache_slot_2 =
                find_color_cache_slot((0x9E3779B97F4A7C15LL * (*(uint64 *)(value_103 + value_104 + 48) ^ 0x11ELL)) ^
                                      ((0x9E3779B97F4A7C15LL * (*(uint64 *)(value_103 + value_104 + 48) ^ 0x11ELL)) >> 29));
            value_35 = (int)pointer_28;
            if (3 * (uint32)(overlay_int_3efb58 >= (uint32)overlay_int_3efb78) + *((uint32 *)color_cache_slot_2 + 2) + 1 <=
                    overlay_int_3efb58 &&
                !(uint8)overlay_block_3efbbc && overlay_int_3efb88 > 0 && overlay_int_3efb8c > 0) {
                if (overlay_int_3efb58 >= (uint32)overlay_int_3efbf0) {
                    if (*(uint16 *)&buffer_2[28] > 0x400u)
                        goto LABEL_185;
                    value_144 = *(uint16 *)&buffer_2[30];
                } else {
                    if (*(uint16 *)&buffer_2[28] > 0x400u)
                        goto LABEL_185;
                    value_144 = *(uint16 *)&buffer_2[30];
                    if (*(uint16 *)&buffer_2[28] * *(uint16 *)&buffer_2[30] >= overlay_int_3efbf8)
                        goto LABEL_185;
                }
                value_145 = value_144;
                if (value_144 <= 0x400u) {
                    value_146 = *(uint16 *)&buffer_2[28] * value_144;
                    if ((uint32) * (uint16 *)&buffer_2[28] * value_145 <= 0x704E0 && overlay_int_3efb98 + value_146 <= (int)&data_2191c0) {
                        pointer_16 = (uint32 *)(value_104 + value_103 + 24);
                        memset();
                        si128.m128_u64[0] = *pointer_16;
                        vector_2.m128_u64[0] = (uint32)int_16c744;
                        si128.m128_f32[0] = si128.m128_f32[0] + *(float *)&int_16c744;
                        vector_1.m128_u64[0] = pointer_16[1];
                        vector_1.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&int_16c744;
                        if (draw_text_item(pointer_7, 0, 0xFFu, buffer_2, si128.m128_f32[0], vector_1.m128_f32[0], AS_DOUBLE(int_16c744)))
                            queue_atlas_upload(buffer_2);
                    }
                }
            }
        LABEL_185:
            value_99 = value_236;
            goto LABEL_186;
        }
        if (value_106 != 2)
            goto LABEL_186;
        value_236 = value_99;
        value_238 = *(uint64 *)pointer_7;
        si128.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_104 + 24);
        if (si128.m128_f32[0] <= *(float *)&overlay_int_16c814 ||
            (vector_1.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_104 + 28),
             vector_1.m128_f32[0] <= *(float *)&overlay_int_16c814) ||
            (vector_2.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_104 + 32), vector_3.m128_u64[0] = (uint32)overlay_int_16c974,
             *(float *)&overlay_int_16c974 <= vector_2.m128_f32[0]) ||
            (vector_3.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_104 + 36), vector_3.m128_f32[0] <= vector_1.m128_f32[0]) ||
            vector_2.m128_f32[0] <= si128.m128_f32[0] ||
            (si128.m128_u64[0] = (uint32)overlay_int_16c974, *(float *)&overlay_int_16c974 <= vector_3.m128_f32[0])) {
            value_100 = value_238;
            value_101 = value_238 + 64;
            strlen_2 = strlen();
            value_102 = value_100;
            value_35 = (int)pointer_28;
            *(uint16 *)(value_103 + value_104 + 18) = count_visible_glyphs(value_102, value_101, strlen_2);
            goto LABEL_185;
        }
        value_107 = value_238;
        compute_item_transform(buffer_1, value_238, AS_DOUBLE(overlay_int_16c974), *(double *)vector_1.m128_u64,
                               *(double *)vector_2.m128_u64);
        value_108 = value_107;
        value_109 = AT(uint8, value_107, 36);
        value_110 = (0x9E3779B97F4A7C15LL * (value_109 ^ 0x7E87)) ^ ((0x9E3779B97F4A7C15LL * (value_109 ^ 0x7E87)) >> 29);
        if (value_109) {
            si128.m128_i32[1] = 0;
            si128.m128_f32[0] = (float)HIGH_INT32(overlay_long_3efb60) * AT(float, value_108, 32);
            *(float *)buffer_2 = si128.m128_f32[0];
            memcpy_import();
            value_108 = value_238;
            value_110 = ((0x9E3779B97F4A7C15LL * (*(uint32 *)buffer_4 ^ value_110)) >> 29) ^
                        (0x9E3779B97F4A7C15LL * (*(uint32 *)buffer_4 ^ value_110));
        }
        value_227 = value_110;
        value_111 = AT(uint8, value_108, 64);
        if (value_111) {
            text_1 = (char *)(value_108 + 65);
            value_112 = 0;
            do {
                LOW8(value_112) = ((uint8)(value_111 - 48) < 0xAu) | value_112;
                value_111 = *text_1++;
            } while (value_111);
        } else {
            value_112 = 0;
        }
        value_116 = value_238;
        pointer_8 = (uint8 *)(value_238 + 64);
        pointer_27 = (int16 *)(value_103 + value_104 + 20);
        value_117 = value_238;
        LOW8(value_116) = 1;
        vector_41.m128_i32[0] = value_116;
        amount_22 = 0.0;
        value_232 = value_112;
        pointer_26 = (uint8 *)(value_238 + 64);
        do {
            value_119 = overlay_int_3efb80;
            pointer_10 = pointer_27;
            *pointer_27 = overlay_int_3efb80;
            *((uint8 *)pointer_10 - 9) = 0;
            *(pointer_10 - 1) = 0;
            if (!*pointer_8) {
                value_143 = 0;
                goto LABEL_290;
            }
            si128.m128_u64[0] = 0;
            LOW8(value_234) = 1;
            value_120 = 0;
            pointer_11 = pointer_8;
            while (value_120 <= 7u) {
                value_121 = *pointer_27;
                if (value_121 + value_120 > 1023)
                    break;
                amount_23 = si128.m128_f32[0];
                value_233 = value_225;
                vector_39.m128_f32[0] = (float)(int)(511 - 2 * value_225);
                value_237 = overlay_long_3efb50;
                vector_38.m128_u64[0] = 9 * (value_121 + (uint64)value_120);
                vector_40.m128_u64[0] = overlay_long_3efb50 + 72 * (value_121 + (uint64)value_120) + 128536;
                *(uint64 *)buffer_2 = pointer_11;
                *(uint32 *)&buffer_2[8] = AT(uint8, value_117, 36);
                *(float *)&buffer_2[12] = (float)HIGH_INT32(overlay_long_3efb60) * AT(float, value_117, 32);
                si128.m128_u64[0] = 0;
                ((int64 (*)())memset)(&buffer_2[16], 0, 32);
                value_230 = 0;
                vector_2.m128_u64[0] = 0;
                pointer_13 = pointer_11;
                value_122 = 0;
                vector_1.m128_u64[0] = 0;
                while ((vector_41.m128_i8[0] & 1) != 0 || (uint8)(*pointer_13 - 48) < 0xAu == (uint8)(*pointer_11 - 48) < 0xAu) {
                    vector_42.m128_i32[0] = vector_1.m128_i32[0];
                    LOW32(value_239) = vector_2.m128_i32[0];
                    if (*(uint32 *)&buffer_2[8]) {
                        builtin_glyph_index = next_builtin_glyph_index((uint8 **)buffer_2);
                        *(uint32 *)&buffer_2[20] = builtin_glyph_index;
                        if (!builtin_glyph_index)
                            goto LABEL_239;
                        get_font_glyph_metrics(*(uint32 *)&buffer_2[8], builtin_glyph_index, &buffer_2[28],
                                               AS(vec_f4, *(float *)&buffer_2[12]));
                        si128.m128_u64[0] = *(uint32 *)&buffer_2[28];
                    } else {
                        utf8_codepoint = next_utf8_codepoint((uint8 **)buffer_2);
                        *(uint32 *)&buffer_2[16] = utf8_codepoint;
                        if (utf8_codepoint < 0) {
                        LABEL_239:
                            if (!**(uint8 **)buffer_2)
                                LOW32(pointer_13) = *(uint32 *)buffer_2;
                            vector_2.m128_u64[0] = (uint32)value_239;
                            break;
                        }
                        get_builtin_glyph_metrics(buffer_4, utf8_codepoint);
                        si128.m128_u64[0] = *(uint32 *)buffer_4;
                    }
                    *(uint32 *)&buffer_2[24] = si128.m128_i32[0];
                    vector_2.m128_u64[0] = (uint32)value_239;
                    si128.m128_f32[0] = si128.m128_f32[0] + *(float *)&value_239;
                    if (si128.m128_f32[0] > vector_39.m128_f32[0]) {
                        if (value_122) {
                            LOW32(pointer_13) = value_122;
                            vector_2.m128_u64[0] = vector_42.m128_u32[0];
                        }
                        break;
                    }
                    pointer_13 = *(uint8 **)buffer_2;
                    if (*(uint8 *)(*(uint64 *)buffer_2 - 1LL) == 32)
                        value_122 = *(uint64 *)buffer_2;
                    vector_1.m128_u64[0] = si128.m128_u64[0];
                    if (*(uint8 *)(*(uint64 *)buffer_2 - 1LL) != 32)
                        vector_1.m128_u64[0] = vector_42.m128_u32[0];
                    vector_2.m128_u64[0] = si128.m128_u64[0];
                }
                *(uint32 *)vector_40.m128_u64[0] = vector_2.m128_i32[0];
                strlen_4 = (uint32)pointer_13 - (uint32)pointer_11;
                value_117 = value_238;
                visible_glyphs = count_visible_glyphs(value_238, pointer_11, strlen_4);
                if (!strlen_4) {
                    if (!*pointer_11)
                        goto LABEL_219;
                    break;
                }
                visible_glyphs_2 = visible_glyphs;
                value_123 = value_237;
                value_124 = vector_38.m128_u64[0];
                *(uint8 *)(value_237 + 8 * vector_38.m128_u64[0] + 128528) = (uint8)pointer_11 - (uint8)pointer_26;
                *((uint8 *)0x1F611LL + 8 * value_124 + value_123) = strlen_4;
                si128.m128_u64[0] = LOW32(amount_23);
                *(float *)(value_123 + 8 * value_124 + 128532) = amount_23;
                *(uint8 *)(value_123 + 8 * value_124 + 128530) = 0;
                if (visible_glyphs >= 2 && ((vector_41.m128_i8[0] & 1) != 0 || (uint8)(*pointer_11 - 48) >= 0xAu)) {
                    LOW32(value_239) = visible_glyphs;
                    value_125 = value_227;
                    if (strlen_4 > 0) {
                        value_126 = strlen_4 & 3;
                        if ((uint64)(uint32)strlen_4 - 1 >= 3) {
                            value_127 = 0;
                            value_125 = value_227;
                            do {
                                value_128 = 0x9E3779B97F4A7C15LL * (value_125 ^ (uint8)pointer_11[value_127]);
                                value_129 = 0x9E3779B97F4A7C15LL * (value_128 ^ (uint8)pointer_11[value_127 + 1] ^ (value_128 >> 29));
                                value_130 = 0x9E3779B97F4A7C15LL * (value_129 ^ (uint8)pointer_11[value_127 + 2] ^ (value_129 >> 29));
                                value_131 = 0x9E3779B97F4A7C15LL * (value_130 ^ (uint8)pointer_11[value_127 + 3] ^ (value_130 >> 29));
                                value_125 = value_131 ^ (value_131 >> 29);
                                value_127 += 4;
                            } while ((uint32)strlen_4 - value_126 != value_127);
                        } else {
                            value_127 = 0;
                            value_125 = value_227;
                        }
                        if ((strlen_4 & 3) != 0) {
                            pointer_14 = &pointer_11[value_127];
                            value_132 = 0;
                            do {
                                value_125 = (0x9E3779B97F4A7C15LL * (value_125 ^ (uint8)pointer_14[value_132])) ^
                                            ((0x9E3779B97F4A7C15LL * (value_125 ^ (uint8)pointer_14[value_132])) >> 29);
                                ++value_132;
                            } while (value_126 != value_132);
                        }
                    }
                    vector_29 = (Vec128) * (uint32 *)vector_40.m128_u64[0];
                    vector_1.m128_u64[0] = mm_cvtepi32_ps(mm_cvttps_epi32(vector_29)).m128_u64[0];
                    value_133 = 4 * value_233 + 2 * ((int)vector_29.m128_f32[0] + (vector_29.m128_f32[0] > vector_1.m128_f32[0]));
                    value_134 = value_224;
                    ((int64 (*)())memset)(&buffer_4[4], 0, 36);
                    *(uint32 *)buffer_4 = 0x80000000;
                    if (value_133 >= 0xFFFF)
                        LOW16(value_133) = -1;
                    *(uint16 *)&buffer_4[28] = value_133;
                    if (value_224 >= 0xFFFF)
                        value_134 = -1;
                    *(uint16 *)&buffer_4[30] = value_134;
                    *(uint64 *)buffer_2 = value_125;
                    *(uint64 *)&buffer_2[8] = (0x9E3779B97F4A7C15LL * (value_125 ^ 1)) ^ ((0x9E3779B97F4A7C15LL * (value_125 ^ 1)) >> 29);
                    memcpy_import();
                    vector_42.m128_u64[0] = *((uint32 *)find_color_cache_slot(value_125) + 2);
                    value_135 = overlay_int_3efb58;
                    value_136 = 0;
                    vector_39.m128_i8[0] = overlay_int_3efb58 >= (uint32)overlay_int_3efb78;
                    draw_existing_cached_picture_4 = draw_existing_cached_picture(buffer_4, value_237 + 8 * vector_38.m128_u64[0] + 128544);
                    if (draw_existing_cached_picture_4)
                        overlay_int_3efb94 += *(uint16 *)&buffer_4[28] * *(uint16 *)&buffer_4[30];
                    pointer_15 = (bool *)(value_237 + 8 * vector_38.m128_u64[0] + 128530);
                    LOW8(value_136) = vector_39.m128_i8[0];
                    value_137 = vector_42.m128_i32[0] + 3 * value_136 + 1;
                    value_138 = draw_existing_cached_picture_4 == 2;
                    *pointer_15 = draw_existing_cached_picture_4 == 2;
                    amount_12 = amount_22;
                    LOW8(amount_12) = vector_41.m128_i8[0] & (value_137 <= value_135) | LOW8(amount_22) & 1;
                    amount_22 = amount_12;
                    si128.m128_u64[0] = LOW32(amount_23);
                    if (draw_existing_cached_picture_4 || value_137 > value_135 || !(vector_41.m128_i8[0] & 1 | (LOW8(amount_12) == 0)) ||
                        (uint8)overlay_block_3efbbc || overlay_int_3efb88 <= 0 || overlay_int_3efb8c <= 0)
                        goto LABEL_285;
                    if (overlay_int_3efb58 >= (uint32)overlay_int_3efbf0) {
                        if (*(uint16 *)&buffer_4[28] > 0x400u) {
                        LABEL_285:
                            LOW8(value_234) = value_138 & value_234;
                            visible_glyphs_2 = value_239;
                            if (*pointer_15)
                                visible_glyphs_2 = 1;
                            value_117 = value_238;
                            goto LABEL_222;
                        }
                        value_139 = *(uint16 *)&buffer_4[30];
                    } else {
                        if (*(uint16 *)&buffer_4[28] > 0x400u)
                            goto LABEL_285;
                        value_139 = *(uint16 *)&buffer_4[30];
                        if (*(uint16 *)&buffer_4[28] * *(uint16 *)&buffer_4[30] >= overlay_int_3efbf8)
                            goto LABEL_285;
                    }
                    value_140 = value_139;
                    if (value_139 <= 0x400u) {
                        value_141 = *(uint16 *)&buffer_4[28] * value_139;
                        if ((uint32) * (uint16 *)&buffer_4[28] * value_140 <= 0x704E0 &&
                            overlay_int_3efb98 + value_141 <= (int)&data_2191c0) {
                            vector_42.m128_i8[0] = draw_existing_cached_picture_4 == 2;
                            memset();
                            vector_1.m128_u64[0] = 0;
                            if (AT(uint8, value_238, 36))
                                vector_1.m128_u64[0] = buffer_1[3] ^ (uint64)block_16c1e0;
                            pointer_25 = buffer_4;
                            vector_2.m128_u64[0] = (uint32)int_16c738;
                            vector_3.m128_u64[0] = (uint32)int_16c594;
                            if (draw_text_glyphs(value_238, (int64)buffer_1, (uint64)pointer_11, strlen_4, 1, 0xFFu,
                                                 *(float *)&buffer_1[2] * *(float *)&int_16c5e8, vector_1.m128_f32[0],
                                                 *(float *)&int_16c738, *(float *)&int_16c594)) {
                                *(uint64 *)&buffer_2[35] = *(uint64 *)&buffer_4[32];
                                *(uint128 *)&buffer_2[19] = *(uint128 *)&buffer_4[16];
                                *(uint128 *)&buffer_2[3] = *(uint128 *)buffer_4;
                                LOW8(overlay_block_3efbbc) = 0;
                                vector_1.m128_u64[0] = *(uint64 *)&buffer_2[16];
                                vector_2.m128_u64[0] = *(uint64 *)&buffer_4[24];
                                *(int128 *)((char *)&overlay_block_3efbbc + 1) = *(uint128 *)buffer_2;
                                *(int128 *)((char *)&overlay_block_3efbcc + 1) = *(uint128 *)&buffer_2[16];
                                *(int128 *)((char *)&overlay_block_3efbcc + 12) = *(uint128 *)&buffer_2[27];
                                HIGH32(overlay_block_3efbdc) = 0;
                                overlay_int_3efbec = overlay_int_3efb58;
                                if (reserve_cached_picture((int128 *)buffer_4)) {
                                    overlay_int_3efb98 += *(uint16 *)&buffer_4[28] * *(uint16 *)&buffer_4[30];
                                    LOW8(overlay_block_3efbbc) = 2;
                                    upload_atlas_rows_in_chunks();
                                } else {
                                    overlay_int_3efbf0 = overlay_int_3efb58 + 6;
                                    overlay_int_3efbf8 = *(uint16 *)&buffer_4[28] * *(uint16 *)&buffer_4[30];
                                }
                            } else {
                                value_142 = overlay_int_3efb58 + 60;
                                *((uint32 *)find_color_cache_slot(value_125) + 2) = value_142;
                            }
                            si128.m128_u64[0] = LOW32(amount_23);
                            value_138 = vector_42.m128_i8[0];
                        }
                    }
                    goto LABEL_285;
                }
            LABEL_222:
                pointer_12 = pointer_27;
                *(pointer_27 - 1) += visible_glyphs_2;
                si128.m128_f32[0] = si128.m128_f32[0] + *(float *)vector_40.m128_u64[0];
                value_120 = *((uint8 *)pointer_12 - 9) + 1;
                *((uint8 *)pointer_12 - 9) = value_120;
                value_26 = pointer_11[strlen_4] == 0;
                pointer_11 += strlen_4;
                if (value_26)
                    goto LABEL_219;
            }
            pointer_9 = pointer_27;
            *((uint8 *)pointer_27 - 9) = 0;
            value_118 = (uint64)pointer_26;
            strlen_3 = strlen();
            *(pointer_9 - 1) = count_visible_glyphs(value_117, value_118, strlen_3);
        LABEL_219:
            value_26 = ((uint8)value_232 & ((value_234 & 1) == 0) & vector_41.m128_i8[0]) == 0;
            vector_41.m128_i32[0] = 0;
            value_35 = (int)pointer_28;
            pointer_8 = pointer_26;
        } while (!value_26);
        value_143 = *((uint8 *)pointer_27 - 9);
        value_119 = overlay_int_3efb80;
    LABEL_290:
        overlay_int_3efb80 = value_119 + value_143;
        value_99 = value_236;
    LABEL_186:
        if (++value_99 < overlay_int_3efb84)
            continue;
        break;
    }
LABEL_306:
    value_147 = overlay_int_3efb7c;
    if (overlay_int_3efb7c <= 0)
        goto LABEL_351;
    value_148 = 0;
    while (2) {
        value_149 = overlay_long_3efb50;
        value_150 = 152 * value_148;
        if (*(int *)(overlay_long_3efb50 + 152 * value_148 + 202268) < 2 || *(uint8 *)(overlay_long_3efb50 + value_150 + 202262))
            goto LABEL_310;
        color_cache_slot_3 = find_color_cache_slot(*(uint64 *)(overlay_long_3efb50 + value_150 + 202304));
        value_151 = overlay_int_3efb58;
        value_152 = 0;
        value_153 = *((uint32 *)color_cache_slot_3 + 2);
        value_154 = overlay_int_3efb58 >= (uint32)overlay_int_3efb78;
        if ((uint8)overlay_block_3efbbc != 1 ||
            (value_239 = value_153, vector_42.m128_i8[0] = overlay_int_3efb58 >= (uint32)overlay_int_3efb78, memcmp_2 = memcmp(),
             LOW32(value_153) = value_239, value_26 = memcmp_2 == 0, value_154 = vector_42.m128_i8[0], !value_26)) {
            LOW8(value_152) = value_154;
            value_155 = value_153 + 3 * value_152 + 1;
            value_35 = (int)pointer_28;
            if (value_155 > value_151 || (uint8)overlay_block_3efbbc || overlay_int_3efb88 <= 0 || overlay_int_3efb8c <= 0)
                goto LABEL_309;
            value_156 = *(uint16 *)((char *)0x31664LL + value_149 + value_150);
            if (overlay_int_3efb58 >= (uint32)overlay_int_3efbf0) {
                if (value_156 > 0x400)
                    goto LABEL_309;
                value_157 = *(uint16 *)(value_149 + value_150 + 202342);
            } else {
                if (value_156 > 0x400)
                    goto LABEL_309;
                value_157 = *(uint16 *)(value_149 + value_150 + 202342);
                if ((int)(value_156 * value_157) >= overlay_int_3efbf8)
                    goto LABEL_309;
            }
            if (value_157 > 0x400u)
                goto LABEL_309;
            value_158 = value_156 * value_157;
            if (value_158 > 0x704E0 || (int)(overlay_int_3efb98 + value_158) > (int)&data_2191c0 ||
                draw_existing_cached_picture(value_150 + value_149 + 202312, buffer_2))
                goto LABEL_309;
            *(uint64 *)&buffer_4[35] = *(uint64 *)(value_150 + value_149 + 202344);
            si128 = *(Vec128 *)(value_150 + value_149 + 202312);
            *(uint128 *)&buffer_4[19] = *(uint128 *)(value_150 + value_149 + 202328);
            *(Vec128 *)&buffer_4[3] = si128;
            LOW8(overlay_block_3efbbc) = 1;
            si128.m128_u64[0] = *(uint64 *)buffer_4;
            vector_1.m128_u64[0] = *(uint64 *)&buffer_4[16];
            vector_2.m128_u64[0] = *(uint64 *)&buffer_4[27];
            *(int128 *)((char *)&overlay_block_3efbbc + 1) = *(uint128 *)buffer_4;
            *(int128 *)((char *)&overlay_block_3efbcc + 1) = *(uint128 *)&buffer_4[16];
            *(int128 *)((char *)&overlay_block_3efbcc + 12) = *(uint128 *)&buffer_4[27];
            HIGH32(overlay_block_3efbdc) = 0;
            overlay_int_3efbec = overlay_int_3efb58;
            memset();
        }
        overlay_int_3efbec = overlay_int_3efb58;
        value_159 = overlay_int_3efb84;
        if (overlay_int_3efb84 <= 0 || (value_160 = overlay_int_3efb8c, overlay_int_3efb8c <= 0)) {
        LABEL_340:
            value_35 = (int)pointer_28;
            if ((uint8)overlay_block_3efbbc == 1 && HIGH32(overlay_block_3efbdc) == *(uint32 *)(value_150 + value_149 + 202268)) {
                *(uint64 *)&buffer_4[35] = *(uint64 *)(value_149 + value_150 + 202344);
                si128 = *(Vec128 *)(value_149 + value_150 + 202312);
                *(uint128 *)&buffer_4[19] = *(uint128 *)(value_149 + value_150 + 202328);
                *(Vec128 *)&buffer_4[3] = si128;
                LOW8(overlay_block_3efbbc) = 0;
                si128.m128_u64[0] = *(uint64 *)buffer_4;
                vector_1.m128_u64[0] = *(uint64 *)&buffer_4[16];
                vector_2.m128_u64[0] = *(uint64 *)&buffer_4[27];
                *(int128 *)((char *)&overlay_block_3efbbc + 1) = *(uint128 *)buffer_4;
                *(int128 *)((char *)&overlay_block_3efbcc + 1) = *(uint128 *)&buffer_4[16];
                *(int128 *)((char *)&overlay_block_3efbcc + 12) = *(uint128 *)&buffer_4[27];
                HIGH32(overlay_block_3efbdc) = 0;
                overlay_int_3efbec = overlay_int_3efb58;
                if (reserve_cached_picture((int128 *)(value_150 + value_149 + 202312))) {
                    overlay_int_3efb98 +=
                        *(uint16 *)((char *)0x31664LL + value_149 + value_150) * *(uint16 *)(value_149 + value_150 + 202342);
                    LOW8(overlay_block_3efbbc) = 2;
                    upload_atlas_rows_in_chunks();
                } else {
                    overlay_int_3efbf0 = overlay_int_3efb58 + 6;
                    overlay_int_3efbf8 =
                        *(uint16 *)((char *)0x31664LL + value_149 + value_150) * *(uint16 *)(value_149 + value_150 + 202342);
                }
            }
            goto LABEL_309;
        }
        vector_42.m128_u64[0] = value_150 + value_149 + 202292;
        vector_41.m128_u64[0] = value_150 + value_149 + 202312;
        value_161 = 0;
        value_162 = 62048;
        value_163 = overlay_long_3efb50;
        vector_39.m128_u64[0] = value_149;
        vector_40.m128_u64[0] = 152 * value_148;
        while (2) {
            value_164 = 56LL * *(uint16 *)(value_163 + 2 * value_162);
            if (value_148 != *(int16 *)(value_163 + value_164 + 22)) {
            LABEL_338:
                if (value_162 - 62047 >= value_159)
                    goto LABEL_340;
                ++value_162;
                if (value_160 <= 0)
                    goto LABEL_340;
                continue;
            }
            break;
        }
        if (value_161 < HIGH32(overlay_block_3efbdc)) {
            ++value_161;
            goto LABEL_338;
        }
        LOW32(value_239) = value_161 + 1;
        value_165 = value_163 + value_164;
        si128.m128_u64[0] = *(uint32 *)vector_42.m128_u64[0];
        vector_1.m128_u64[0] = *(uint32 *)(vector_42.m128_u64[0] + 4);
        value_166 = value_164;
        if (draw_text_item((float *)(value_163 + value_164), *(uint8 *)(vector_42.m128_u64[0] - 29),
                           *(uint8 *)(AT(uint64, value_163, value_164) + 31LL), vector_41.m128_i64[0], si128.m128_f32[0],
                           vector_1.m128_f32[0], *(double *)vector_2.m128_u64)) {
            ++HIGH32(overlay_block_3efbdc);
            value_163 = overlay_long_3efb50;
            value_159 = overlay_int_3efb84;
            value_160 = overlay_int_3efb8c;
            value_161 = value_239;
            value_149 = vector_39.m128_u64[0];
            value_150 = vector_40.m128_u64[0];
            goto LABEL_338;
        }
        amount_13 = *(float *)(value_163 + value_166 + 24);
        value_167 = 100000;
        value_168 = 100000;
        if (amount_13 > *(float *)&overlay_int_16c814) {
            vector_1.m128_u64[0] = (uint32)overlay_int_16c974;
            if (*(float *)&overlay_int_16c974 > amount_13) {
                vector_1.m128_u64[0] = 0;
                value_168 = (uint32)(int)(float)((float)(amount_13 * *(float *)&int_16c5f8) + data_16d108[amount_13 < 0.0]);
            }
        }
        si128.m128_u64[0] = *(uint32 *)(value_163 + value_166 + 28);
        value_35 = (int)pointer_28;
        if (si128.m128_f32[0] > *(float *)&overlay_int_16c814) {
            vector_1.m128_u64[0] = (uint32)overlay_int_16c974;
            if (*(float *)&overlay_int_16c974 > si128.m128_f32[0]) {
                vector_1.m128_u64[0] = 0;
                si128.m128_f32[0] = (float)(si128.m128_f32[0] * *(float *)&int_16c5f8) + data_16d108[si128.m128_f32[0] < 0.0];
                value_167 = (uint32)(int)si128.m128_f32[0];
            }
        }
        value_169 = 0x9E3779B97F4A7C15LL * (*(uint64 *)(value_163 + value_166 + 48) ^ value_168);
        value_170 = 0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * (value_169 ^ value_167 ^ (value_169 >> 29))) ^
                                            *(uint32 *)(value_163 + value_166 + 44) ^
                                            ((0x9E3779B97F4A7C15LL * (value_169 ^ value_167 ^ (value_169 >> 29))) >> 29));
        value_171 = 0x9E3779B97F4A7C15LL * (value_170 ^ *(uint8 *)(*(uint64 *)value_165 + 31LL) ^ (value_170 >> 29));
        *((uint32 *)find_color_cache_slot(value_171 ^ (value_171 >> 29)) + 2) = 0x7FFFFFFF;
        LOW8(overlay_block_3efbbc) = 0;
    LABEL_309:
        value_147 = overlay_int_3efb7c;
    LABEL_310:
        if (++value_148 < value_147)
            continue;
        break;
    }
LABEL_351:
    if ((uint8)overlay_block_3efbbc == 1)
        LOW8(overlay_block_3efbbc) = overlay_int_3efbec == overlay_int_3efb58;
    value_172 = overlay_long_3efb50;
    value_173 = -value_35;
    result = (uint32)overlay_int_3efb84;
    if (overlay_int_3efb84 <= 0) {
        value_178 = -1;
    } else {
        value_174 = -1;
        value_175 = 0;
        do {
            value_176 = 0;
            if (!*(uint8 *)(overlay_long_3efb50 + value_175 + 10)) {
                value_179 = *(uint16 *)(overlay_long_3efb50 + value_175 + 22);
                if ((value_179 & 0x8000u) != 0LL ||
                    (value_26 = *(uint8 *)(overlay_long_3efb50 + 152 * value_179 + 202262) == 2, value_176 = 0, !value_26))
                    value_176 = *(uint16 *)(overlay_long_3efb50 + value_175 + 18);
            }
            value_173 += value_176;
            value_177 = *(char *)(AT(uint64, overlay_long_3efb50, value_175) + 2LL);
            value_178 = value_177;
            if (value_174 > value_177)
                value_178 = value_174;
            if (value_177 == 127)
                value_178 = value_174;
            value_175 += 56;
            value_174 = value_178;
        } while (56LL * (uint32)overlay_int_3efb84 != value_175);
    }
    if (value_147 > 0) {
        value_180 = (uint32)value_147;
        if ((uint32)value_147 < 8) {
            value_181 = 0;
            goto LABEL_372;
        }
        value_181 = value_147 & 0x7FFFFFF8;
        vector_30 = mm_cvtsi32_si128(value_173);
        vector_31 = AS(Vec128, 0);
        value_182 = 0;
        vector_2 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16b3c0);
        vector_3 = (Vec128)mm_load_si128((const Vec128 *)&block_16b810);
        do {
            vector_32 = mm_cmpeq_epi8(mm_cvtsi32_si128(*(uint8 *)(overlay_long_3efb50 + value_182 + 202262) |
                                                       (*((uint8 *)0x316AELL + overlay_long_3efb50 + value_182) << 8) |
                                                       (*(uint8 *)(overlay_long_3efb50 + value_182 + 202566) << 16) |
                                                       ((uint8)((char *)0x317DELL)[overlay_long_3efb50 + value_182] << 24)),
                                      (Vec128)vector_2);
            vector_33 = mm_unpacklo_epi8(vector_32, vector_32);
            vector_15 = (Vec128)mm_and_si128(mm_unpacklo_epi16(vector_33, vector_33), (Vec128)vector_3);
            vector_30 = mm_add_epi32(vector_30, (Vec128)vector_15);
            vector_34 = mm_cmpeq_epi8(mm_cvtsi32_si128(*(uint8 *)(overlay_long_3efb50 + value_182 + 202870) |
                                                       (*(uint8 *)(overlay_long_3efb50 + value_182 + 203022) << 8) |
                                                       (*(uint8 *)(overlay_long_3efb50 + value_182 + 203174) << 16) |
                                                       (*(uint8 *)(overlay_long_3efb50 + value_182 + 203326) << 24)),
                                      (Vec128)vector_2);
            vector_35 = mm_unpacklo_epi8(vector_34, vector_34);
            vector_31 = mm_add_epi32(vector_31, mm_and_si128(mm_unpacklo_epi16(vector_35, vector_35), (Vec128)vector_3));
            value_182 += 1216;
        } while (1216LL * (((uint32)value_180 >> 3) & 0xFFFFFFF) != value_182);
        vector_36 = mm_add_epi32(vector_31, vector_30);
        si128 = (Vec128)mm_add_epi32(mm_shuffle_epi32(vector_36, 238), vector_36);
        vector_1 = (Vec128)mm_add_epi32(mm_shuffle_epi32((Vec128)si128, 85), (Vec128)si128);
        value_173 = mm_cvtsi128_si32((Vec128)vector_1);
        if (value_181 != value_180) {
        LABEL_372:
            value_183 = value_180 - value_181;
            pointer_17 = (uint8 *)(overlay_long_3efb50 + 152 * value_181 + 202262);
            do {
                value_173 += *pointer_17 == 2;
                pointer_17 += 152;
                --value_183;
            } while (value_183);
        }
    }
    if (value_173 > 0) {
        overlay_int_3efb78 = overlay_int_3efb58 + 8;
        vector_41.m128_u64[0] = overlay_long_3efb50;
        while (1) {
            result = (uint32)overlay_int_3efb84;
            if (overlay_int_3efb84 <= 0)
                break;
            value_185 = (uint32)overlay_int_3efb84;
            value_186 = value_172;
            value_187 = 0;
            do {
                if (AT(uint8, value_186, 8) == 2 && !*(uint8 *)(*(uint64 *)value_186 + 36LL) && !AT(uint8, value_186, 9) &&
                    AT(uint16, value_186, 18) >= 4u && !AT(uint8, value_186, 10)) {
                    value_188 = AT(uint16, value_186, 22);
                    if ((value_188 & 0x8000u) != 0LL || *(uint8 *)(overlay_long_3efb50 + 152 * value_188 + 202262) != 2) {
                        if (!value_187 || (si128.m128_u64[0] = *(uint32 *)(*(uint64 *)value_187 + 32LL),
                                           si128.m128_f32[0] > *(float *)(*(uint64 *)value_186 + 32LL)))
                            value_187 = value_186;
                    }
                }
                value_186 += 56LL;
                --value_185;
            } while (value_185);
            if (!value_187) {
                if (overlay_int_3efb84 == 1) {
                    result = 1;
                    break;
                }
                value_220 = 2;
                vector_3.m128_u64[0] = (uint32)int_16c6d0;
                value_221 = value_172;
                do {
                    if (!AT(uint8, value_221, 10)) {
                        value_222 = AT(uint16, value_221, 22);
                        if ((value_222 & 0x8000u) != 0LL || *(uint8 *)(overlay_long_3efb50 + 152 * value_222 + 202262) != 2) {
                            pointer_24 = *(float **)value_221;
                            if (**(uint8 **)value_221 == 1) {
                                value_223 = AT(uint64, value_221, 56);
                                if (*(uint8 *)value_223 == 1) {
                                    si128.m128_u64[0] = *((uint32 *)pointer_24 + 8);
                                    if (si128.m128_f32[0] == AT(float, value_223, 32)) {
                                        vector_1.m128_i32[1] = 0;
                                        vector_1.m128_f32[0] =
                                            (float)(int)overlay_long_3efb60 * (float)(pointer_24[2] - AT(float, value_223, 8));
                                        si128.m128_u64[0] = *((uint32 *)pointer_24 + 3);
                                        vector_2.m128_i32[1] = 0;
                                        si128.m128_f32[0] = si128.m128_f32[0] - AT(float, value_223, 12);
                                        vector_2.m128_f32[0] = (float)((float)HIGH_INT32(overlay_long_3efb60) * si128.m128_f32[0]) *
                                                               (float)((float)HIGH_INT32(overlay_long_3efb60) * si128.m128_f32[0]);
                                        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) + vector_2.m128_f32[0];
                                        if (vector_3.m128_f32[0] > vector_1.m128_f32[0]) {
                                            if (!(uint32)strcmp()) {
                                                value_173 -= AT(uint16, value_221, 18);
                                                AT(uint8, value_221, 10) = 1;
                                                ++overlay_int_3efbb0;
                                            }
                                            vector_3.m128_u64[0] = (uint32)int_16c6d0;
                                        }
                                    }
                                }
                            }
                        }
                    }
                    result = (uint32)overlay_int_3efb84;
                    value_194 = overlay_int_3efb84;
                    if (value_220 >= overlay_int_3efb84)
                        break;
                    value_221 += 56LL;
                    ++value_220;
                } while (value_173 > 0);
                goto LABEL_401;
            }
            LOW32(pointer_28) = value_173;
            value_239 = value_187;
            vector_42.m128_u64[0] = *(uint64 *)value_187;
            *(uint64 *)buffer_4 = vector_42.m128_u64[0] + 64;
            value_189 = -1;
            do
                ++value_189;
            while (find_text_tag_picture(buffer_4, (float *)buffer_2));
            value_190 = *(uint64 *)buffer_4;
            strlen_5 = strlen();
            visible_glyphs_3 = count_visible_glyphs(vector_42.m128_i64[0], value_190, strlen_5);
            value_191 = visible_glyphs_3 + value_189;
            value_192 = value_239;
            AT(uint8, value_239, 9) = 1;
            value_193 = AT(uint16, value_192, 18);
            if (visible_glyphs_3 + value_189 < value_193) {
                value_184 = (uint32)pointer_28 + visible_glyphs_3 - value_193;
                AT(uint16, value_192, 18) = value_191;
                AT(uint8, value_192, 11) = 0;
                value_173 = value_189 + value_184;
            } else {
                value_173 = (int)pointer_28;
            }
            value_172 = vector_41.m128_u64[0];
            if (value_173 <= 0) {
                result = (uint32)overlay_int_3efb84;
                break;
            }
        }
    }
    value_194 = (int)result;
LABEL_401:
    value_195 = overlay_int_3efbb0;
    if ((int)result > 0 && value_173 > 0) {
        value_196 = overlay_long_3efb50;
        pointer_18 = (uint16 *)(value_172 + 22);
        value_197 = 1;
        do {
            if (value_178 > *(char *)(*(uint64 *)(pointer_18 - 11) + 2LL) && !*((uint8 *)pointer_18 - 12)) {
                value_198 = *pointer_18;
                if (((value_198 & 0x8000u) != 0LL || *(uint8 *)(value_196 + 152 * value_198 + 202262) != 2) &&
                    *((uint8 *)pointer_18 - 14) == 2) {
                    value_173 -= *(pointer_18 - 2);
                    *((uint8 *)pointer_18 - 12) = 1;
                    overlay_int_3efbb0 = ++value_195;
                }
            }
            if (value_197 >= value_194)
                break;
            pointer_18 += 28;
            ++value_197;
        } while (value_173 > 0);
    }
    if ((int)result > 0 && value_173 > 0) {
        value_199 = overlay_long_3efb50;
        pointer_19 = (uint16 *)(value_172 + 22);
        value_200 = 1;
        do {
            if (value_178 > *(char *)(*(uint64 *)(pointer_19 - 11) + 2LL) && !*((uint8 *)pointer_19 - 12)) {
                value_201 = *pointer_19;
                if ((value_201 & 0x8000u) != 0LL || *(uint8 *)(value_199 + 152 * value_201 + 202262) != 2) {
                    value_173 -= *(pointer_19 - 2);
                    *((uint8 *)pointer_19 - 12) = 1;
                    overlay_int_3efbb0 = ++value_195;
                }
            }
            if (value_200 >= value_194)
                break;
            pointer_19 += 28;
            ++value_200;
        } while (value_173 > 0);
    }
    if ((int)result > 0) {
        *(uint64 *)&amount_14 = (uint32)int_16c684;
        *(uint64 *)&amount_15 = (uint32)int_16c6b0;
        *(uint64 *)&amount_16 = (uint32)int_16c700;
        for (j = 0; j < overlay_int_3efb84; ++j) {
            value_202 = overlay_long_3efb50;
            value_203 = 56LL * *(uint16 *)(overlay_long_3efb50 + 2 * j + 124096);
            if (!*(uint8 *)(overlay_long_3efb50 + value_203 + 10)) {
                value_204 = *(uint16 *)(overlay_long_3efb50 + value_203 + 22);
                if ((value_204 & 0x8000u) == 0LL &&
                    (value_205 = 152 * value_204, *(uint8 *)(overlay_long_3efb50 + 152 * value_204 + 202262) == 2)) {
                    if (!*(uint8 *)(overlay_long_3efb50 + value_205 + 202264)) {
                        value_206 = 152 * value_204;
                        if (*(uint8 *)(overlay_long_3efb50 + value_206 + 202263)) {
                            amount_17 = *(float *)(overlay_long_3efb50 + value_206 + 202276);
                            vector_2.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_206 + 202284);
                            vector_2.m128_f32[0] = vector_2.m128_f32[0] - amount_17;
                        } else {
                            vector_2.m128_i32[1] = 0;
                            amount_17 = *(float *)(overlay_long_3efb50 + value_206 + 202292) + *(float *)&amount_15;
                            vector_2.m128_f32[0] =
                                (float)((float)*(uint16 *)((char *)0x31664LL + overlay_long_3efb50 + value_206) + *(float *)&amount_14) *
                                *(float *)&amount_16;
                        }
                        value_219 = value_205 + overlay_long_3efb50 + 202256;
                        vector_1.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + value_206 + 202296);
                        vector_1.m128_f32[0] =
                            (float)(vector_1.m128_f32[0] + *(float *)&amount_15) / (float)HIGH_INT32(overlay_long_3efb60);
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] / (float)(int)overlay_long_3efb60;
                        vector_3.m128_i32[1] = 0;
                        vector_3.m128_f32[0] =
                            (float)((float)((float)*(uint16 *)(overlay_long_3efb50 + value_206 + 202342) + *(float *)&amount_14) *
                                    *(float *)&amount_16) /
                            (float)HIGH_INT32(overlay_long_3efb60);
                        (*(void (**)(int64, uint64, uint64, float, float, float, float))(overlay_long_3efb68 + 16))(
                            overlay_long_3efb50 + value_206 + 202352,
                            (*(uint32 *)value_219 << 16) | *(uint32 *)value_219 & 0xFF00 | (uint8)BYTE2(*(uint32 *)value_219) | 0xFF000000,
                            0, amount_17 / (float)(int)overlay_long_3efb60, vector_1.m128_f32[0], vector_2.m128_f32[0],
                            vector_3.m128_f32[0]);
                        *(uint64 *)&amount_16 = (uint32)int_16c700;
                        *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                        *(uint64 *)&amount_14 = (uint32)int_16c684;
                        AT(uint8, value_219, 8) = 1;
                        si128.m128_u64[0] =
                            mm_sub_epi32(mm_loadl_epi64((const Vec128 *)&overlay_block_3efba0), (Vec128)block_16b0f0).m128i_u64[0];
                        *(uint64 *)&overlay_block_3efba0 = si128.m128_u64[0];
                    }
                } else {
                    LOW32(overlay_block_3efba0) = *(uint16 *)(overlay_long_3efb50 + value_203 + 18) + (uint32)overlay_block_3efba0;
                    value_207 = *(uint8 *)(overlay_long_3efb50 + value_203 + 8);
                    if (value_207 == 1) {
                        layout_emoji_glyph_run((float **)(value_226 + 8LL * *(uint16 *)(overlay_long_3efb50 + value_203 + 14)),
                                               value_235 - *(uint16 *)(overlay_long_3efb50 + value_203 + 14), value_229, (int64)buffer_4,
                                               *(double *)si128.m128_u64);
                        gradient_quad_vertices_2 = build_gradient_quad_vertices(buffer_4, buffer_2);
                        value_217 = value_228;
                        if (gradient_quad_vertices_2 > 0) {
                            gradient_quad_vertices_3 = (uint32)gradient_quad_vertices_2;
                            pointer_22 = buffer_2;
                            do {
                                (*(void (**)(int64))((char *)0x8LL + (uint64)value_217))(pointer_22);
                                pointer_22 += 28;
                                --gradient_quad_vertices_3;
                            } while (gradient_quad_vertices_3);
                        }
                    } else {
                        pointer_20 = (int64 *)(value_203 + overlay_long_3efb50);
                        if (value_207 == 4) {
                            if (*(uint8 *)(overlay_long_3efb50 + value_203 + 11)) {
                                vector_1 = (Vec128) * (uint64 *)(overlay_long_3efb50 + value_203 + 24);
                                vector_37 = mm_add_ps(mm_sub_ps((Vec128) * (uint64 *)(overlay_long_3efb50 + value_203 + 32), vector_1),
                                                      (Vec128)block_16b8d0);
                                si128 = mm_add_ps(vector_37, vector_37);
                                vector_3 = (Vec128)mm_cvttps_epi32(si128);
                                vector_2 = mm_cmplt_ps(mm_cvtepi32_ps((Vec128)vector_3), si128);
                                value_215 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_2, vector_2));
                                vector_2.m128_i32[1] = 0;
                                vector_2.m128_f32[0] =
                                    (float)((value_215 & 1) + mm_cvtsi128_si32((Vec128)vector_3)) + *(float *)&int_16c684;
                                value_216 = mm_cvtsi128_si32(mm_shuffle_epi32((Vec128)vector_3, 85));
                                vector_3.m128_i32[1] = 0;
                                si128.m128_u64[0] = *(uint64 *)(overlay_long_3efb50 + value_203 + 24);
                                si128.m128_f32[0] = (float)((float)(si128.m128_f32[0] + *(float *)&int_16c744) + *(float *)&int_16c6b0) /
                                                    (float)(int)overlay_long_3efb60;
                                vector_1.m128_u64[0] = mm_shuffle_ps(vector_1, vector_1, 85).m128_u64[0];
                                vector_1.m128_f32[0] =
                                    (float)((float)(vector_1.m128_f32[0] + *(float *)&int_16c744) + *(float *)&int_16c6b0) /
                                    (float)HIGH_INT32(overlay_long_3efb60);
                                vector_2.m128_f32[0] =
                                    (float)(vector_2.m128_f32[0] * *(float *)&int_16c700) / (float)(int)overlay_long_3efb60;
                                vector_3.m128_f32[0] = (float)((float)((float)((value_215 >> 1) + value_216) + *(float *)&int_16c684) *
                                                               *(float *)&int_16c700) /
                                                       (float)HIGH_INT32(overlay_long_3efb60);
                                (*(void (**)(int64, uint64, uint64, float, float, float, float))(overlay_long_3efb68 + 16))(
                                    overlay_long_3efb50 + 72LL * *(int16 *)(overlay_long_3efb50 + value_203 + 20) + 128544,
                                    (*(uint8 *)(*pointer_20 + 31) << 24) |
                                        ((uint8) * (uint32 *)(overlay_long_3efb50 + value_203 + 44) << 16) |
                                        *(uint32 *)(overlay_long_3efb50 + value_203 + 44) & 0xFF00 |
                                        (uint32)(uint8)BYTE2(*(uint32 *)(overlay_long_3efb50 + value_203 + 44)),
                                    0, si128.m128_f32[0], vector_1.m128_f32[0], vector_2.m128_f32[0], vector_3.m128_f32[0]);
                                *(uint64 *)&amount_16 = (uint32)int_16c700;
                                *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                                *(uint64 *)&amount_14 = (uint32)int_16c684;
                                ++DWORD2(overlay_block_3efba0);
                            } else {
                                *(uint64 *)&amount_16 = (uint32)int_16c700;
                                if (*(uint16 *)(overlay_long_3efb50 + value_203 + 16)) {
                                    pointer_23 = (uint16 *)(overlay_long_3efb50 + value_203 + 16);
                                    value_218 = 0;
                                    do {
                                        (*(void (**)(uint64, int64, uint64, double, double, double, double, double, double, double, double,
                                                     double))overlay_long_3efb68)(
                                            *(uint64 *)(overlay_long_3efb70 + 8 * (value_218 + *(pointer_23 - 1))), overlay_long_3efb60, 0,
                                            *(double *)si128.m128_u64, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64,
                                            *(double *)vector_3.m128_u64, *(double *)vector_15.m128_u64, amount_14, amount_15, amount_16,
                                            *(double *)&pointer_25);
                                        *(uint64 *)&amount_16 = (uint32)int_16c700;
                                        *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                                        *(uint64 *)&amount_14 = (uint32)int_16c684;
                                        ++value_218;
                                    } while ((uint32)value_218 < *pointer_23);
                                }
                            }
                            goto LABEL_427;
                        }
                        if (value_207 == 2) {
                            value_234 = j;
                            value_208 = *pointer_20;
                            compute_item_transform(buffer_4, *pointer_20, *(double *)si128.m128_u64, *(double *)vector_1.m128_u64,
                                                   *(double *)vector_2.m128_u64);
                            if (*(uint8 *)(value_202 + value_203 + 11)) {
                                vector_42.m128_f32[0] = (float)(int)overlay_long_3efb60;
                                pointer_21 = (uint8 *)(value_202 + value_203 + 11);
                                vector_41.m128_i32[0] = *(uint32 *)&buffer_4[24];
                                vector_1.m128_u64[0] = *(uint32 *)buffer_4;
                                vector_2.m128_u64[0] = *(uint32 *)&buffer_4[4];
                                vector_38.m128_i32[0] = 2 * *(uint32 *)&buffer_4[20];
                                vector_3.m128_i32[1] = 0;
                                LOW32(value_238) = *(uint32 *)&buffer_4[28];
                                *(uint64 *)&amount_16 = (uint32)int_16c700;
                                amount_22 = *(float *)&buffer_4[12] + *(float *)&int_16c700;
                                LOW32(value_237) = *(uint32 *)&buffer_4[4];
                                vector_40.m128_f32[0] = (float)HIGH_INT32(overlay_long_3efb60);
                                vector_3.m128_f32[0] =
                                    (float)((float)((float)*(int *)&buffer_4[16] + *(float *)&int_16c684) * *(float *)&buffer_4[4]) /
                                    (float)HIGH_INT32(overlay_long_3efb60);
                                amount_23 = vector_3.m128_f32[0];
                                value_233 = value_208 + 48;
                                pointer_26 = (uint8 *)(value_208 + 64);
                                LOW32(value_239) = *(uint32 *)buffer_4;
                                *(float *)&pointer_27 = (float)(*(float *)&buffer_4[8] + *(float *)&int_16c6b0) * *(float *)buffer_4;
                                value_209 = 0;
                                pointer_28 = pointer_21;
                                do {
                                    value_211 = overlay_long_3efb50;
                                    value_212 = value_209 + AT(int16, pointer_21, 9);
                                    value_213 = 9 * value_212;
                                    si128.m128_u64[0] = *(uint32 *)(overlay_long_3efb50 + 72 * value_212 + 128532);
                                    si128.m128_f32[0] = (float)(si128.m128_f32[0] * *(float *)&value_239) + vector_41.m128_f32[0];
                                    if (*(uint8 *)(overlay_long_3efb50 + 72 * value_212 + 128530)) {
                                        vector_2 = (Vec128) * (uint32 *)(overlay_long_3efb50 + 72 * value_212 + 128536);
                                        value_214 = (vector_2.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_2)).m128_f32[0]) +
                                                    vector_38.m128_i32[0] + (int)vector_2.m128_f32[0];
                                        vector_2.m128_i32[1] = 0;
                                        *(double *)vector_1.m128_u64 = amount_16;
                                        if (AT(uint8, value_208, 36))
                                            vector_1.m128_u64[0] = LOW32(amount_22);
                                        si128.m128_f32[0] = (float)(si128.m128_f32[0] + *(float *)&pointer_27) / vector_42.m128_f32[0];
                                        vector_1.m128_f32[0] =
                                            (float)((float)(vector_1.m128_f32[0] * *(float *)&value_237) + *(float *)&value_238) /
                                            vector_40.m128_f32[0];
                                        vector_2.m128_f32[0] =
                                            (float)((float)((float)value_214 + *(float *)&int_16c744) * *(float *)&value_239) /
                                            vector_42.m128_f32[0];
                                        value_210 = value_233;
                                        if (!AT(uint8, value_208, 44))
                                            value_210 = 0;
                                        vector_3.m128_u64[0] = LOW32(amount_23);
                                        (*(void (**)(int64, uint64, int64, double, double, double, float))(overlay_long_3efb68 + 16))(
                                            overlay_long_3efb50 + 8 * value_213 + 128544, AT(uint32, value_208, 28), value_210,
                                            *(double *)si128.m128_u64, *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64,
                                            amount_23);
                                        ++DWORD2(overlay_block_3efba0);
                                    } else {
                                        vector_39.m128_i32[0] = si128.m128_i32[0];
                                        memcpy_import();
                                        memcpy_import();
                                        buffer_3[*((uint8 *)0x1F611LL + 8 * value_213 + value_211)] = 0;
                                        si128.m128_u64[0] = vector_39.m128_u32[0];
                                        si128.m128_f32[0] = vector_39.m128_f32[0] / vector_42.m128_f32[0];
                                        *(float *)&buffer_2[8] = vector_39.m128_f32[0] / vector_42.m128_f32[0];
                                        buffer_2[37] = 0;
                                        pointer_21 = pointer_28;
                                        HIGH32(overlay_block_3efba0) +=
                                            count_visible_glyphs(value_208, buffer_3, *((uint8 *)0x1F611LL + 8 * value_213 + value_211));
                                        (*(void (**)(uint8 *, int64, uint64, float, double, double, double, double, double,
                                                     double))overlay_long_3efb68)(
                                            buffer_2, overlay_long_3efb60, 0, si128.m128_f32[0], *(double *)vector_1.m128_u64,
                                            *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64, amount_20, amount_21, amount_15);
                                    }
                                    ++value_209;
                                    *(uint64 *)&amount_14 = (uint32)int_16c684;
                                    *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                                    *(uint64 *)&amount_16 = (uint32)int_16c700;
                                } while ((uint32)value_209 < *pointer_21);
                                j = value_234;
                            } else {
                                HIGH32(overlay_block_3efba0) += *(uint16 *)(value_203 + value_202 + 18);
                                (*(void (**)(int64, int64, uint64, double, double, double, double, double, double, double,
                                             double))overlay_long_3efb68)(
                                    value_208, overlay_long_3efb60, *(uint8 *)(value_202 + value_203 + 9), *(double *)si128.m128_u64,
                                    *(double *)vector_1.m128_u64, *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64, amount_18,
                                    amount_19, amount_15, amount_16);
                                *(uint64 *)&amount_14 = (uint32)int_16c684;
                                *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                                *(uint64 *)&amount_16 = (uint32)int_16c700;
                                j = value_234;
                            }
                            goto LABEL_427;
                        }
                        (*value_228)(*pointer_20, value_229, 0);
                    }
                    *(uint64 *)&amount_14 = (uint32)int_16c684;
                    *(uint64 *)&amount_15 = (uint32)int_16c6b0;
                    *(uint64 *)&amount_16 = (uint32)int_16c700;
                }
            }
        LABEL_427:
            result = overlay_int_3efb84;
        }
    }
    return result;
}

// Copies a queued atlas picture into its texture a limited number of rows per frame.
int64 upload_atlas_rows_in_chunks(void) {
    int64 result, value_3, value_5, value_8;
    uint32 value_1, value_2, value_6, value_7;
    int value_4;
    int128 wide_1;

    if ((uint8)overlay_block_3efbbc == 2) {
        value_1 = WORD1(overlay_block_3efbdc);
        result = ((uint32)WORD1(overlay_block_3efbdc) + 3) >> 2;
        value_2 = HIGH32(overlay_block_3efbdc);
        value_7 = result;
        if (HIGH32(overlay_block_3efbdc) >= (uint32)result || overlay_int_3efb88 <= 0) {
        LABEL_17:
            if (value_2 == value_7) {
                result = (int64)touch_cached_picture((int64)&overlay_block_3efbbc + 4);
                LOW8(overlay_block_3efbbc) = 0;
                ++overlay_int_3efbb4;
            }
        } else {
            value_8 = (uint16)overlay_block_3efbdc;
            value_6 = ((uint32)(uint16)overlay_block_3efbdc + 3) >> 2;
            while (1) {
                if ((uint16)value_8) {
                    value_3 = 938992;
                    value_4 = value_8;
                    value_5 = 0;
                    do {
                        wide_1 = 0;
                        if (4 * HIGH32(overlay_block_3efbdc) < value_1) {
                            memcpy_import();
                            if (4 * HIGH32(overlay_block_3efbdc) + 1 < value_1) {
                                memcpy_import();
                                if (4 * HIGH32(overlay_block_3efbdc) + 2 < value_1) {
                                    memcpy_import();
                                    if (4 * HIGH32(overlay_block_3efbdc) + 3 < value_1)
                                        memcpy_import();
                                }
                            }
                        }
                        encode_bc_alpha_block((uint8 *)&wide_1, value_3 + overlay_long_3efb50);
                        value_3 += 16;
                        value_5 += 4;
                        value_4 -= 4;
                    } while (4 * value_6 != value_5);
                    value_2 = HIGH32(overlay_block_3efbdc);
                }
                LOW8(result) = update_cached_picture_pixels((int64)&overlay_block_3efbbc + 4, value_2, overlay_long_3efb50 + 938992);
                if (!(uint8)result)
                    break;
                value_2 = HIGH32(overlay_block_3efbdc) + 1;
                HIGH32(overlay_block_3efbdc) = value_2;
                result = overlay_int_3efb88 - value_6;
                overlay_int_3efb88 -= value_6;
                if (value_2 >= value_7 || (int)result <= 0)
                    goto LABEL_17;
            }
            LOW8(overlay_block_3efbbc) = 0;
        }
    }
    return result;
}

// Copies the current atlas state block to the caller.
uint128 *get_atlas_upload_state(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    *(uint128 *)((char *)pointer_1 + 12) = *(int128 *)((char *)&overlay_block_3efba0 + 12);
    *pointer_1 = overlay_block_3efba0;
    return result;
}

// Clears the renderer's atlas, cache and frame globals.
int64 reset_overlay_renderer(void) {
    int64 result;

    result = memset();
    overlay_block_3efbbc = 0;
    overlay_block_3efbcc = 0;
    overlay_block_3efbdc = 0;
    overlay_int_3efbec = 0;
    overlay_int_3efb78 = 0;
    overlay_int_3efbf0 = 0;
    overlay_int_3efb58 = 0;
    overlay_int_3efbf4 = 0;
    overlay_int_3efbf8 = 0;
    overlay_int_3efb94 = 0;
    overlay_block_3efba0 = 0;
    *(int128 *)((char *)&overlay_block_3efba0 + 12) = 0;
    return result;
}

// Computes screen position and scale of a draw item from the screen size.
int64 compute_item_transform(int64 arg_1, int64 arg_2, double amount_1, double amount_2, double amount_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17;
    int value_1, value_3, value_5, value_6, value_7;
    float font_line_spacing, builtin_text_width;
    Vec128 vector_5;
    uint8 value_2;
    bool value_4;
    uint8 buffer_1[8];

    vector_1 = mm_cvtpd_ps(
        mm_sub_pd(mm_or_pd((Vec128)mm_unpacklo_ps((Vec128)(uint64)overlay_long_3efb60, (Vec128)0LL), (Vec128)overlay_block_16be70),
                  (Vec128)overlay_block_16be70));
    vector_2 = mm_shuffle_ps(vector_1, vector_1, 85);
    value_1 = AT(uint8, arg_2, 36);
    vector_15 = vector_1;
    if (value_1) {
        vector_3 = (Vec128)AT(uint32, arg_2, 32);
        vector_3.m128_f32[0] = vector_3.m128_f32[0] * vector_2.m128_f32[0];
        vector_16 = vector_3;
        vector_17 = vector_2;
        font_line_spacing = get_font_line_spacing(value_1, *(double *)vector_1.m128_u64);
        vector_4 = (Vec128)overlay_block_16b470;
        vector_4.m128_f32[0] = font_line_spacing;
        vector_14 = mm_mul_ps(mm_shuffle_ps(vector_16, vector_16, 0), vector_4);
        vector_5 = mm_cvttps_epi32(vector_14);
        vector_6 = mm_cmplt_ps(mm_cvtepi32_ps(vector_5), vector_14);
        value_2 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_6, vector_6));
        value_3 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_5, 85)) + (value_2 >> 1);
        vector_7 = mm_cvtepi32_ps(
            mm_unpacklo_epi32(mm_cvtsi32_si128(~value_3), mm_cvtsi32_si128(~value_3 - ((value_2 & 1u) + mm_cvtsi128_si32(vector_5)))));
        *(Vec128 *)arg_1 = mm_movelh_ps((Vec128)block_16b8d0, vector_7);
        vector_7.m128_f32[0] = get_font_line_height(AT(uint8, arg_2, 36), *(double *)vector_7.m128_u64) * vector_16.m128_f32[0];
        AT(uint32, arg_1, 16) =
            (vector_7.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_7)).m128_f32[0]) + (int)vector_7.m128_f32[0] + 2 * value_3 + 2;
        AT(uint32, arg_1, 20) = value_3 + 1;
        AT(float, arg_1, 24) = vector_15.m128_f32[0] * AT(float, arg_2, 8);
        vector_8 = vector_17;
        vector_8.m128_f32[0] =
            (float)((float)(vector_17.m128_f32[0] * AT(float, arg_2, 12)) + vector_14.m128_f32[0]) + *(float *)&int_16c700;
        AT(uint32, arg_1, 28) = mm_cvtepi32_ps(mm_cvttps_epi32(vector_8)).m128_u32[0];
    } else {
        vector_1.m128_f32[0] = vector_1.m128_f32[0] / vector_2.m128_f32[0];
        vector_17 = vector_1;
        get_builtin_glyph_metrics(buffer_1, 0);
        value_4 = AT(uint8, arg_2, 37) == 0;
        vector_16 = (Vec128)AT(uint32, arg_2, 8);
        if (!value_4) {
            builtin_text_width = measure_builtin_text_width(arg_2 + 64, AT(float, arg_2, 32), vector_17.m128_f32[0]);
            vector_9 = vector_16;
            vector_9.m128_f32[0] = vector_16.m128_f32[0] + (float)(builtin_text_width * *(float *)&int_16c744);
            vector_16 = vector_9;
        }
        vector_10 = (Vec128)AT(uint32, arg_2, 32);
        vector_10.m128_f32[0] = scale_pixel_size_to_font(vector_10.m128_f32[0], vector_17.m128_f32[0]);
        vector_11 = (Vec128)AT(uint32, arg_2, 32);
        vector_12 = (Vec128)(uint32)int_16c878;
        vector_12.m128_f32[0] = (float)(*(float *)&int_16c878 * vector_11.m128_f32[0]) / (float)value_7;
        mm_storel_ps((double *)arg_1, mm_mul_ps(mm_unpacklo_ps(vector_10, vector_12), vector_15));
        value_5 = value_6;
        AT(uint32, arg_1, 8) = AS_UINT32((float)value_6) ^ block_16c1e0;
        AT(uint32, arg_1, 12) = 0;
        AT(uint32, arg_1, 20) = value_5;
        vector_17.m128_i32[0] = AT(uint32, arg_2, 12);
        vector_13 = vector_11;
        vector_13.m128_f32[0] = convert_text_size_to_height(vector_11.m128_f32[0]) + vector_17.m128_f32[0];
        mm_storel_ps((double *)(arg_1 + 24), mm_mul_ps(mm_unpacklo_ps(vector_16, vector_13), vector_15));
    }
    return arg_1;
}

// Makes a 64-bit hash of a text item's scaled position and font for caching.
uint64 hash_text_layout_key(int64 arg_1) {
    int value_1;
    uint32 texture_change_count, value_10;
    float amount_1, amount_2;
    int64 value_2, value_3;
    uint64 value_4, value_5, value_6, value_7, value_8, value_9;

    memcpy_import();
    value_1 = AT(uint32, arg_1, 40);
    texture_change_count = get_texture_change_count(value_1);
    amount_1 = (float)(int)overlay_long_3efb60 * AT(float, arg_1, 16);
    value_2 = 100000;
    value_3 = 100000;
    if (amount_1 > *(float *)&overlay_int_16c814 && *(float *)&overlay_int_16c974 > amount_1)
        value_3 = (uint32)(int)(float)((float)(amount_1 * *(float *)&int_16c5f8) + data_16d108[amount_1 < 0.0]);
    amount_2 = (float)HIGH_INT32(overlay_long_3efb60) * AT(float, arg_1, 20);
    if (amount_2 > *(float *)&overlay_int_16c814 && *(float *)&overlay_int_16c974 > amount_2)
        value_2 = (uint32)(int)(float)((float)(amount_2 * *(float *)&int_16c5f8) + data_16d108[amount_2 < 0.0]);
    value_4 = 0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * (value_1 ^ 0x1E77LL)) ^ texture_change_count ^
                                                               ((0x9E3779B97F4A7C15LL * (value_1 ^ 0x1E77LL)) >> 29))) ^
                                      value_3 ^
                                      ((0x9E3779B97F4A7C15LL * ((0x9E3779B97F4A7C15LL * (value_1 ^ 0x1E77LL)) ^ texture_change_count ^
                                                                ((0x9E3779B97F4A7C15LL * (value_1 ^ 0x1E77LL)) >> 29))) >>
                                       29));
    value_5 = 0x9E3779B97F4A7C15LL * (value_4 ^ value_2 ^ (value_4 >> 29));
    memcpy_import();
    value_6 = 0x9E3779B97F4A7C15LL * ((value_5 >> 29) ^ value_5 ^ value_10);
    memcpy_import();
    value_7 = 0x9E3779B97F4A7C15LL * ((value_6 >> 29) ^ value_6 ^ value_10);
    memcpy_import();
    value_8 = 0x9E3779B97F4A7C15LL * ((value_7 >> 29) ^ value_7 ^ value_10);
    memcpy_import();
    value_9 = 0x9E3779B97F4A7C15LL * ((value_8 >> 29) ^ value_8 ^ value_10);
    memcpy_import();
    return (0x9E3779B97F4A7C15LL * ((value_9 >> 29) ^ value_9 ^ value_10)) ^
           ((0x9E3779B97F4A7C15LL * ((value_9 >> 29) ^ value_9 ^ value_10)) >> 29);
}

// Multiplies an item's color by the cached color of a picture.
int64 tint_color_for_picture(uint8 *pointer_1, int64 arg_1) {
    int64 result, value_1, value_3;
    char sample_cached_picture_color_2;
    int value_2, value_4, value_5, value_6;
    int64 *color_cache_slot;
    int64 buffer_1[7];
    uint32 buffer_2[7];

    color_cache_slot = find_color_cache_slot(arg_1);
    result = *((uint32 *)color_cache_slot + 4);
    if ((uint32)result != 0x1000000 || overlay_int_3efb90 <= 0) {
    LABEL_9:
        if ((uint32)result > 0xFFFFFF)
            return result;
        return ((uint16)(pointer_1[30] * (uint8)result + 127) / 0xFFu) |
               ((32897 * (uint32)(uint16)(pointer_1[29] * BYTE1(result) + 127)) >> 15) & 0x1FF00 |
               ((32897 * (uint32)(uint16)(pointer_1[28] * WORD1(result) + 127)) >> 7) & 0x1FF0000;
    }
    if (!(*(uint8(**)(uint8 *, int64, int64 *))(overlay_long_3efb68 + 24))(pointer_1, overlay_long_3efb60, buffer_1)) {
        result = *((uint32 *)color_cache_slot + 4);
        goto LABEL_9;
    }
    --overlay_int_3efb90;
    sample_cached_picture_color_2 =
        sample_cached_picture_color(buffer_1, overlay_long_3efb50 + 807920, (int)0x20000LL, &value_5, &value_6, buffer_2);
    result = 0x2000000;
    if (!sample_cached_picture_color_2)
        goto LABEL_21;
    result = buffer_2[0];
    value_1 = overlay_long_3efb50;
    value_2 = overlay_int_3efbf4;
    if (overlay_int_3efbf4) {
        if (overlay_int_3efbf4 <= 0) {
        LABEL_20:
            overlay_int_3efbf4 = value_2 + 1;
            *(uint32 *)(value_1 + 4LL * value_2 + 339472) = result;
            goto LABEL_21;
        }
    } else {
        AT(uint64, overlay_long_3efb50, 339472) = 0xFFFFFF;
        overlay_int_3efbf4 = 2;
        value_2 = 2;
    }
    value_3 = 0;
    do {
        value_4 = *(uint32 *)(value_1 + 4 * value_3 + 339472);
        if (BYTE2(value_4) - (uint32)BYTE2(result) + 4 <= 8 && (uint8)value_4 - (uint32)(uint8)result + 4 <= 8 &&
            BYTE1(value_4) - (uint32)BYTE1(result) + 4 < 9) {
            result = *(uint32 *)(value_1 + 4LL * (uint32)value_3 + 339472);
            goto LABEL_21;
        }
        ++value_3;
    } while (value_2 != value_3);
    if ((uint32)value_2 <= 0x3F)
        goto LABEL_20;
LABEL_21:
    *((uint32 *)color_cache_slot + 4) = result;
    if ((uint32)result <= 0xFFFFFF)
        return ((uint16)(pointer_1[30] * (uint8)result + 127) / 0xFFu) |
               ((32897 * (uint32)(uint16)(pointer_1[29] * BYTE1(result) + 127)) >> 15) & 0x1FF00 |
               ((32897 * (uint32)(uint16)(pointer_1[28] * WORD1(result) + 127)) >> 7) & 0x1FF0000;
    return result;
}

// Finds or claims the cache slot for a picture key, reusing old ones.
int64 *find_color_cache_slot(int64 arg_1) {
    int64 value_1, value_2, value_4;
    int value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12;
    int64 *result;

    value_1 = overlay_long_3efb50;
    value_2 = arg_1 & 0xFFF;
    result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
    value_3 = overlay_int_3efb58;
    value_4 = *result;
    if (*result != arg_1) {
        value_5 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
        if (value_5 && value_5 + 1 >= (uint32)overlay_int_3efb58) {
            value_2 = ((uint16)arg_1 + 1) & 0xFFF;
            result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
            value_4 = *result;
            if (*result == arg_1)
                goto LABEL_27;
            value_6 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
            if (value_6) {
                if (value_6 + 1 >= (uint32)overlay_int_3efb58) {
                    value_2 = ((uint16)arg_1 + 2) & 0xFFF;
                    result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                    value_4 = *result;
                    if (*result == arg_1)
                        goto LABEL_27;
                    value_7 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                    if (value_7) {
                        if (value_7 + 1 >= (uint32)overlay_int_3efb58) {
                            value_2 = ((uint16)arg_1 + 3) & 0xFFF;
                            result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                            value_4 = *result;
                            if (*result == arg_1)
                                goto LABEL_27;
                            value_8 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                            if (value_8) {
                                if (value_8 + 1 >= (uint32)overlay_int_3efb58) {
                                    value_2 = ((uint16)arg_1 + 4) & 0xFFF;
                                    result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                                    value_4 = *result;
                                    if (*result == arg_1)
                                        goto LABEL_27;
                                    value_9 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                                    if (value_9) {
                                        if (value_9 + 1 >= (uint32)overlay_int_3efb58) {
                                            value_2 = ((uint16)arg_1 + 5) & 0xFFF;
                                            result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                                            value_4 = *result;
                                            if (*result == arg_1)
                                                goto LABEL_27;
                                            value_10 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                                            if (value_10) {
                                                if (value_10 + 1 >= (uint32)overlay_int_3efb58) {
                                                    value_2 = ((uint16)arg_1 + 6) & 0xFFF;
                                                    result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                                                    value_4 = *result;
                                                    if (*result == arg_1)
                                                        goto LABEL_27;
                                                    value_11 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                                                    if (value_11) {
                                                        if (value_11 + 1 >= (uint32)overlay_int_3efb58) {
                                                            value_2 = ((uint16)arg_1 + 7) & 0xFFF;
                                                            result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                                                            value_4 = *result;
                                                            if (*result == arg_1)
                                                                goto LABEL_27;
                                                            value_12 = *(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180);
                                                            if (value_12 && value_12 + 1 >= (uint32)overlay_int_3efb58) {
                                                                value_2 = ((uint16)arg_1 + 8) & 0xFFF;
                                                                result = (int64 *)(overlay_long_3efb50 + 24 * value_2 + 241168);
                                                                value_4 = *result;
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
                }
            }
        }
        if (value_4 != arg_1) {
        LABEL_28:
            *result = arg_1;
            *((uint32 *)result + 2) = value_3;
            *((uint32 *)result + 3) = value_3;
            *((uint32 *)result + 4) = 0x1000000;
            goto LABEL_29;
        }
    }
LABEL_27:
    if (*(uint32 *)(overlay_long_3efb50 + 24 * value_2 + 241180) + 1 < (uint32)overlay_int_3efb58)
        goto LABEL_28;
LABEL_29:
    *(uint32 *)(value_1 + 24 * value_2 + 241180) = value_3;
    return result;
}

// Counts the glyphs of a text that would produce visible quads.
int64 count_visible_glyphs(int64 arg_1, uint64 arg_2, int strlen_2) {
    uint32 value_1, value_3, builtin_glyph_index, value_6;
    uint64 value_2;
    int64 value_4;
    int value_5, utf8_codepoint, value_7;
    float amount_1;
    int128 wide_1, wide_2;
    uint32 buffer_1[7];
    uint8 *pointer_1;

    pointer_1 = (uint8 *)arg_2;
    value_1 = AT(uint8, arg_1, 36);
    value_6 = value_1;
    amount_1 = (float)HIGH_INT32(overlay_long_3efb60) * AT(float, arg_1, 32);
    wide_1 = 0;
    wide_2 = 0;
    value_7 = 0;
    if (strlen_2 <= 0) {
        return 0;
    } else {
        value_2 = strlen_2 + arg_2;
        value_3 = 0;
        do {
            if (value_1) {
                builtin_glyph_index = next_builtin_glyph_index(&pointer_1);
                DWORD1(wide_1) = builtin_glyph_index;
                if (!builtin_glyph_index)
                    return value_3;
                get_font_glyph_metrics(value_6, builtin_glyph_index, (char *)&wide_1 + 12, AS(vec_f4, amount_1));
                value_5 = HIGH32(wide_1);
            } else {
                utf8_codepoint = next_utf8_codepoint(&pointer_1);
                LOW32(wide_1) = utf8_codepoint;
                if (utf8_codepoint < 0)
                    return value_3;
                get_builtin_glyph_metrics(buffer_1, utf8_codepoint);
                value_5 = buffer_1[0];
            }
            DWORD2(wide_1) = value_5;
            value_1 = value_6;
            value_4 = SDWORD2(wide_2) > 0;
            if (!value_6)
                LOW8(value_4) = (uint32)wide_1 != 0;
            value_3 += value_4;
        } while ((uint64)pointer_1 < value_2);
    }
    return value_3;
}

// Walks a string and draws each glyph from the font atlas with wrapping offsets.
char draw_text_glyphs(int64 arg_1, int64 arg_2, uint64 arg_3, int strlen_2, int arg_4, uint32 arg_5, float amount_1, float amount_2,
                      float amount_3, float amount_4) {
    float amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14;
    char result;
    uint32 value_1, builtin_glyph_index, value_5, value_10, value_11, value_12, value_17, value_18, value_20, value_21;
    uint64 value_2, value_13;
    int utf8_codepoint, value_3, value_6, value_16, value_19;
    int64 value_4;
    int64 value_7, value_8, value_9, value_14, value_15, a5a;
    Vec128 vector_1, vector_2;
    int128 utf8_codepoint_2, wide_1;
    int64 buffer_1[7];
    uint8 *pointer_1;

    value_16 = arg_4;
    amount_9 = amount_4;
    amount_13 = amount_3;
    amount_10 = amount_2;
    amount_11 = amount_1;
    pointer_1 = (uint8 *)arg_3;
    value_18 = AT(uint8, arg_1, 36);
    value_15 = arg_1;
    amount_5 = (float)HIGH_INT32(overlay_long_3efb60) * AT(float, arg_1, 32);
    value_14 = arg_2;
    amount_12 = amount_5;
    utf8_codepoint_2 = 0;
    wide_1 = 0;
    value_19 = 0;
    result = 1;
    if (strlen_2 > 0) {
        value_1 = arg_5;
        value_2 = strlen_2 + arg_3;
        amount_14 = 0.0;
        value_17 = arg_5;
        value_13 = value_2;
        while (1) {
            if (value_18) {
                builtin_glyph_index = next_builtin_glyph_index(&pointer_1);
                DWORD1(utf8_codepoint_2) = builtin_glyph_index;
                if (!builtin_glyph_index)
                    return 1;
                get_font_glyph_metrics(value_18, builtin_glyph_index, (char *)&utf8_codepoint_2 + 12, AS(vec_f4, amount_12));
                amount_7 = *((float *)&utf8_codepoint_2 + 3);
            } else {
                utf8_codepoint = next_utf8_codepoint(&pointer_1);
                LOW32(utf8_codepoint_2) = utf8_codepoint;
                if (utf8_codepoint < 0)
                    return 1;
                get_builtin_glyph_metrics(buffer_1, utf8_codepoint);
                amount_7 = *(float *)buffer_1;
            }
            *((float *)&utf8_codepoint_2 + 2) = amount_7;
            value_3 = DWORD2(wide_1);
            value_4 = SDWORD2(wide_1) > 0;
            if (!value_18)
                LOW8(value_4) = (uint32)utf8_codepoint_2 != 0;
            if (value_4) {
                if (AT(uint8, value_15, 36)) {
                    value_5 = value_1;
                    value_6 = HIGH32(wide_1);
                    if (!(uint8)((int64 (*)())draw_font_glyph)(AT(uint8, value_15, 36), DWORD1(utf8_codepoint_2),
                                                               (char *)&utf8_codepoint_2 + 12, buffer_1, amount_12) ||
                        !sample_cached_picture_color(buffer_1, overlay_long_3efb50 + 807920, (int)0x20000LL, (int *)&value_20,
                                                     (int *)&value_21, &value_10)) {
                        return 0;
                    }
                    value_7 = value_20;
                    value_8 = value_21;
                } else {
                    get_builtin_glyph_metrics(&value_10, utf8_codepoint_2);
                    value_3 = value_11;
                    value_6 = value_12;
                    value_20 = value_11;
                    value_21 = value_12;
                    value_8 = value_12;
                    value_7 = value_11;
                    if ((int)(value_11 * value_12) > 0) {
                        value_9 = 0;
                        LOW32(value_7) = value_11;
                        do {
                            *(uint8 *)(overlay_long_3efb50 + value_9 + 807920) =
                                get_builtin_font_pixel(utf8_codepoint_2, (int)value_9 % (int)value_7, (int)value_9 / (int)value_7);
                            ++value_9;
                            value_7 = value_20;
                            value_8 = value_21;
                        } while (value_9 < (int)(value_20 * value_21));
                    }
                    value_5 = value_17;
                }
                if (AT(uint8, value_15, 36)) {
                    vector_1 = AS(Vec128, 0);
                    vector_1.m128_f32[0] = (float)(int)wide_1;
                } else {
                    vector_1 = (Vec128)AT(uint32, value_14, 8);
                }
                vector_1.m128_f32[0] = (float)((float)(vector_1.m128_f32[0] + amount_14) * amount_13) + amount_11;
                vector_2 = vector_1;
                amount_8 = 0.0;
                value_2 = value_13;
                if (AT(uint8, value_15, 36))
                    amount_8 = (float)SDWORD1(wide_1);
                if ((uint8)value_16) {
                    vector_2.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&int_16c700;
                    vector_1.m128_u64[0] = mm_cvtepi32_ps(mm_cvttps_epi32(vector_2)).m128_u64[0];
                }
                amount_6 = (float)value_6 * amount_9;
                value_1 = value_5;
                ((int64 (*)())draw_clipped_glyph_quad)(value_7, value_8, value_5, AT(uint16, a5a, 28), AT(uint16, a5a, 30),
                                                       *(double *)vector_1.m128_u64, (float)(amount_8 * amount_9) + amount_10,
                                                       (float)value_3 * amount_13, amount_6);
                --overlay_int_3efb8c;
                amount_7 = *((float *)&utf8_codepoint_2 + 2);
            }
            amount_14 = amount_14 + amount_7;
            if ((uint64)pointer_1 >= value_2)
                return 1;
        }
    }
    return result;
}

// Records a new atlas picture and uploads it at once or later.
int64 queue_atlas_upload(int64 arg_1) {
    int64 result;
    uint8 buffer_1[43];

    *(uint128 *)&buffer_1[3] = *(uint128 *)arg_1;
    *(uint128 *)&buffer_1[19] = AT(uint128, arg_1, 16);
    *(uint64 *)&buffer_1[35] = AT(uint64, arg_1, 32);
    LOW8(overlay_block_3efbbc) = 0;
    *(int128 *)((char *)&overlay_block_3efbbc + 1) = *(uint128 *)buffer_1;
    *(int128 *)((char *)&overlay_block_3efbcc + 1) = *(uint128 *)&buffer_1[16];
    *(int128 *)((char *)&overlay_block_3efbcc + 12) = *(uint128 *)&buffer_1[27];
    HIGH32(overlay_block_3efbdc) = 0;
    overlay_int_3efbec = overlay_int_3efb58;
    if (reserve_cached_picture((int128 *)arg_1)) {
        overlay_int_3efb98 += AT(uint16, arg_1, 28) * AT(uint16, arg_1, 30);
        LOW8(overlay_block_3efbbc) = 2;
        return upload_atlas_rows_in_chunks();
    } else {
        overlay_int_3efbf0 = overlay_int_3efb58 + 6;
        result = AT(uint16, arg_1, 28);
        overlay_int_3efbf8 = AT(uint16, arg_1, 28) * AT(uint16, arg_1, 30);
    }
    return result;
}

// Clips one glyph rectangle against the clip area and emits its pieces.
int64 draw_clipped_glyph_quad(int arg_1, int arg_2, uint32 arg_3, int arg_4, int fminf_2, vec_f4 vector_1_in, vec_f4 vector_2_in,
                              float amount_1, float amount_2, double amount_3, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_12, vector_14, vector_15, vector_16;
    Vec128 vector_10, vector_11, vector_13;
    float amount_4, amount_5, amount_6, amount_7, amount_8;
    int64 result, value_4, value_7, value_8, value_11, value_12, value_13, value_17, value_18, value_19, value_20, value_21;
    int value_1, value_2, value_3, fmaxf_2, value_5, value_6, value_9, value_10, value_14, value_15, value_16, value_22, value_23;

    vector_4 = vector_1;
    vector_4.m128_f32[0] = vector_1.m128_f32[0] + amount_1;
    vector_3.m128_f32[0] = (float)arg_4;
    vector_5 = mm_add_ps(mm_unpacklo_ps(vector_1, vector_4), (Vec128)block_16bdd0);
    vector_6 = mm_shuffle_ps(mm_movelh_ps(vector_3, vector_5), vector_5, 226);
    vector_7 = vector_5;
    vector_7.m128_f32[0] = 0.0;
    vector_8 = mm_cmplt_ps(vector_7, vector_6);
    vector_6.m128_f32[0] = 0.0;
    vector_9 = mm_or_ps(mm_andnot_ps(vector_8, vector_6), mm_and_ps(vector_5, vector_8));
    vector_10 = mm_cvttps_epi32(vector_9);
    vector_11 = (Vec128)mm_cmplt_ps(mm_cvtepi32_ps(vector_10), vector_9);
    amount_4 = *(float *)&int_16c744;
    vector_12 = vector_2;
    vector_12.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_2.m128_f32[0] + *(float *)&int_16c744), AS(vec_f4, 0.0)));
    result = overlay_long_3efb50;
    vector_13 = mm_sub_epi32(vector_10, vector_11);
    value_1 = (int)vector_12.m128_f32[0] + (vector_12.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_12)).m128_f32[0]);
    vector_14 = vector_2;
    vector_14.m128_f32[0] =
        AS(float, fminf(AS(vec_f4, (float)(vector_2.m128_f32[0] + amount_2) + *(float *)&int_16c744), AS(vec_f4, (float)fminf_2)));
    value_2 = (int)vector_14.m128_f32[0] + (vector_14.m128_f32[0] > mm_cvtepi32_ps(mm_cvttps_epi32(vector_14)).m128_f32[0]);
    value_3 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_13, 85));
    value_21 = value_3;
    value_23 = mm_cvtsi128_si32(vector_13);
    value_22 = value_3;
    if (value_23 < value_3) {
        fmaxf_2 = arg_1 - 1;
        value_4 = value_23;
        amount_5 = *(float *)&int_16c700;
        amount_6 = *(float *)&int_16c54c;
        do {
            vector_15 = AS(Vec128, 0);
            vector_15.m128_f32[0] = AS(
                float,
                fmaxf(AS(vec_f4, 0.0),
                      fminf(AS(vec_f4, (float)fmaxf_2),
                            AS(vec_f4, (float)((float)((float)((float)((float)(int)value_4 + amount_5) - vector_1.m128_f32[0]) / amount_1) *
                                               (float)arg_1) +
                                           amount_4))));
            *(uint32 *)(result + 8 * value_4 + 339728) = (int)vector_15.m128_f32[0];
            *(uint32 *)(result + 8 * value_4 + 339732) =
                (int)(float)((float)(vector_15.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_15)).m128_f32[0]) * amount_6);
            if (arg_1 >= 2 && fmaxf_2 == (int)vector_15.m128_f32[0]) {
                *(uint32 *)(result + 8 * value_4 + 339728) = arg_1 - 2;
                *(uint32 *)(result + 8 * value_4 + 339732) = 256;
            }
            ++value_4;
        } while (value_4 < value_3);
    }
    if (value_1 < value_2) {
        value_5 = arg_3 + (arg_3 >> 7);
        value_6 = 0;
        if (arg_2 >= 2)
            value_6 = arg_1;
        value_20 = value_6;
        value_7 = value_1;
        value_19 = value_2;
        value_18 = arg_4;
        value_8 = value_1 * (int64)arg_4 + overlay_long_3efb50 + 347920;
        amount_7 = *(float *)&int_16c700;
        amount_8 = *(float *)&int_16c54c;
        do {
            value_17 = value_7;
            vector_16 = AS(Vec128, 0);
            vector_16.m128_f32[0] = AS(
                float,
                fmaxf(AS(vec_f4, 0.0),
                      fminf(AS(vec_f4, (float)(arg_2 - 1)),
                            AS(vec_f4, (float)((float)((float)((float)((float)(int)value_7 + amount_7) - vector_2.m128_f32[0]) / amount_2) *
                                               (float)arg_2) +
                                           amount_4))));
            value_9 = (int)vector_16.m128_f32[0];
            value_10 = (int)(float)((float)(vector_16.m128_f32[0] - mm_cvtepi32_ps(mm_cvttps_epi32(vector_16)).m128_f32[0]) * amount_8);
            if (arg_2 - 1 == (int)vector_16.m128_f32[0] && arg_2 >= 2) {
                value_9 = arg_2 - 2;
                value_10 = 256;
            }
            if (value_23 < value_22) {
                value_11 = result + 807920 + arg_1 * value_9;
                value_12 = value_23;
                do {
                    value_13 = *(int *)(result + 8 * value_12 + 339728);
                    value_14 = *(uint32 *)(result + 8 * value_12 + 339732);
                    value_15 = value_5 * (((256 - value_10) * ((256 - value_14) * AT(uint8, value_11, value_13) +
                                                               value_14 * *(uint8 *)(value_11 + value_13 + (arg_1 >= 2))) +
                                           value_10 * ((256 - value_14) * *(uint8 *)(value_11 + value_20 + value_13) +
                                                       value_14 * *(uint8 *)(value_11 + value_20 + value_13 + (arg_1 >= 2)))) >>
                                          16);
                    if ((uint32)value_15 >= 0x100) {
                        value_16 = AT(uint8, value_8, value_12);
                        AT(uint8, value_8, value_12) =
                            BYTE1(value_15) + value_16 +
                            ((int)(((uint64)(2139062143LL * value_16 * (value_15 >> 8)) >> 32) - value_16 * (value_15 >> 8)) < 0) +
                            ((uint32)(((uint64)(2139062143LL * value_16 * (value_15 >> 8)) >> 32) - value_16 * (value_15 >> 8)) >> 7);
                    }
                    ++value_12;
                } while (value_12 < value_21);
            }
            ++value_7;
            value_8 += value_18;
        } while (value_17 + 1 < value_19);
    }
    return result;
}

// Lays out and draws one queued text item according to its type.
char draw_text_item(float *pointer_1, char arg_1, uint32 arg_2, int64 arg_3, float amount_1, float amount_2, double amount_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_12, vector_14,
        vector_15, vector_16;
    Vec128 vector_17, vector_18, vector_19;
    int value_1, strlen_2, value_4, value_6, value_7;
    int64 value_2, value_3, value_5, value_8, value_10, value_11, value_12, value_16, value_17, value_18, value_19, value_20;
    char result;
    Vec128 vector_11, vector_13, vector_20, vector_21;
    int64 value_9;
    float amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10;
    uint32 value_13, value_14, value_15;
    float *pointer_2;
    int64 buffer_1[3];

    *(float *)&value_20 = amount_2;
    amount_10 = amount_1;
    value_1 = *((uint8 *)pointer_1 + 8);
    if (value_1 == 2) {
        compute_item_transform(buffer_1, *(uint64 *)pointer_1, *(double *)&amount_1, *(double *)&amount_2, amount_3);
        value_2 = *(uint64 *)pointer_1;
        strlen_2 = strlen();
        return draw_text_glyphs(value_2, (int64)buffer_1, value_2 + 64, strlen_2, 0, arg_2,
                                (float)(amount_4 - amount_10) + (float)(amount_4 - amount_10),
                                (float)(amount_5 - *(float *)&value_20) + (float)(amount_5 - *(float *)&value_20),
                                *(float *)buffer_1 + *(float *)buffer_1, *((float *)buffer_1 + 1) + *((float *)buffer_1 + 1));
    } else if (value_1 == 3) {
        if (arg_1) {
            vector_2 = AS(Vec128, 0);
            vector_2.m128_f32[0] = (float)AT(uint16, arg_3, 28);
            vector_3 = AS(Vec128, 0);
        } else {
            vector_3 = (Vec128) * ((uint32 *)pointer_1 + 6);
            vector_2 = (Vec128) * ((uint32 *)pointer_1 + 8);
            vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_3.m128_f32[0];
            vector_3.m128_f32[0] = (float)(vector_3.m128_f32[0] - amount_10) + (float)(vector_3.m128_f32[0] - amount_10);
            vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_2.m128_f32[0];
        }
        vector_4 = (Vec128) * ((uint32 *)pointer_1 + 9);
        vector_5 = (Vec128) * ((uint32 *)pointer_1 + 7);
        vector_5.m128_f32[0] = (float)(vector_5.m128_f32[0] - *(float *)&value_20) + (float)(vector_5.m128_f32[0] - *(float *)&value_20);
        vector_4.m128_f32[0] =
            (float)((float)(vector_4.m128_f32[0] - pointer_1[7]) + (float)(vector_4.m128_f32[0] - pointer_1[7])) + vector_5.m128_f32[0];
        vector_1.m128_f32[0] = (float)AT(uint16, arg_3, 30);
        vector_6 = mm_add_ps(mm_unpacklo_ps(vector_5, vector_4), (Vec128)block_16bdd0);
        vector_7 = mm_shuffle_ps(mm_movelh_ps(vector_1, vector_6), vector_6, 226);
        vector_8 = vector_6;
        vector_8.m128_f32[0] = 0.0;
        vector_9 = mm_cmplt_ps(vector_8, vector_7);
        vector_7.m128_f32[0] = 0.0;
        vector_10 = mm_or_ps(mm_andnot_ps(vector_9, vector_7), mm_and_ps(vector_6, vector_9));
        vector_11 = mm_cvttps_epi32(vector_10);
        vector_12 = mm_cvtepi32_ps(vector_11);
        vector_13 = mm_sub_epi32(vector_11, (Vec128)mm_cmplt_ps(vector_12, vector_10));
        value_4 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_13, 85));
        result = 1;
        if (mm_cvtsi128_si32(vector_13) < value_4) {
            value_5 = AT(uint16, arg_3, 28);
            vector_2.m128_f32[0] = vector_2.m128_f32[0] + vector_3.m128_f32[0];
            vector_14 = AS(Vec128, 0);
            vector_14.m128_f32[0] = (float)(int)value_5;
            vector_15 = mm_add_ps(mm_unpacklo_ps(vector_3, vector_2), (Vec128)block_16bdd0);
            vector_16 = mm_shuffle_ps(mm_movelh_ps(vector_14, vector_15), vector_15, 226);
            vector_17 = vector_15;
            vector_17.m128_f32[0] = 0.0;
            vector_18 = mm_cmplt_ps(vector_17, vector_16);
            vector_16.m128_f32[0] = 0.0;
            vector_19 = mm_or_ps(mm_andnot_ps(vector_18, vector_16), mm_and_ps(vector_15, vector_18));
            vector_20 = mm_cvttps_epi32(vector_19);
            vector_21 = mm_sub_epi32(vector_20, (Vec128)mm_cmplt_ps(mm_cvtepi32_ps(vector_20), vector_19));
            value_6 = mm_cvtsi128_si32(vector_21);
            value_7 = mm_cvtsi128_si32(mm_shuffle_epi32(vector_21, 85));
            value_8 = value_6;
            value_9 = mm_cvtsi128_si32(vector_11) + (uint64)(vector_10.m128_f32[0] > vector_12.m128_f32[0]);
            value_16 = value_7 - (int64)value_6;
            value_20 = value_6 + 1LL;
            value_17 = value_7 - 1LL;
            value_10 = value_5 * value_9 + overlay_long_3efb50 + 347921;
            value_18 = overlay_long_3efb50;
            value_11 = value_5 * value_9 + overlay_long_3efb50 + 347920;
            value_19 = value_6;
            do {
                if (value_6 < value_7) {
                    value_12 = value_8;
                    if ((value_16 & 1) != 0) {
                        *((uint8 *)0x54F10LL + value_18 + value_8 + value_5 * value_9) =
                            *((uint8 *)0x54F10LL + value_18 + value_8 + value_5 * value_9) + arg_2 -
                            arg_2 * *((uint8 *)0x54F10LL + value_18 + value_8 + value_5 * value_9) / 0xFF;
                        value_8 = value_19;
                        value_12 = value_20;
                    }
                    if (value_17 != value_8) {
                        do {
                            AT(uint8, value_11, value_12) =
                                AT(uint8, value_11, value_12) + arg_2 - arg_2 * AT(uint8, value_11, value_12) / 0xFF;
                            AT(uint8, value_10, value_12) =
                                AT(uint8, value_10, value_12) + arg_2 - arg_2 * AT(uint8, value_10, value_12) / 0xFF;
                            value_12 += 2;
                        } while (value_12 < value_7);
                    }
                }
                ++value_9;
                value_10 += value_5;
                value_11 += value_5;
            } while (value_9 < value_4);
            return 1;
        }
    } else {
        result = 1;
        if (*((uint16 *)pointer_1 + 8)) {
            value_3 = 0;
            while (1) {
                pointer_2 = *(float **)(overlay_long_3efb70 + 8 * (value_3 + *((uint16 *)pointer_1 + 7)));
                *(float *)&value_19 = pointer_2[2] * (float)(int)overlay_long_3efb60;
                *(float *)&value_18 = pointer_2[3] * (float)HIGH_INT32(overlay_long_3efb60);
                *(float *)&value_16 = (float)(int)overlay_long_3efb60 * pointer_2[4];
                *(float *)&value_17 = (float)HIGH_INT32(overlay_long_3efb60) * pointer_2[5];
                if (!(*(uint8(**)(float *, int64, int64 *))(overlay_long_3efb68 + 24))(pointer_2, overlay_long_3efb60, buffer_1) ||
                    !sample_cached_picture_color(buffer_1, overlay_long_3efb50 + 807920, (int)0x20000LL, (int *)&value_14, (int *)&value_15,
                                                 &value_13)) {
                    break;
                }
                ((int64 (*)())draw_clipped_glyph_quad)(
                    value_14, value_15, arg_2, AT(uint16, arg_3, 28), AT(uint16, arg_3, 30),
                    (float)((float)((float)(amount_6 * *(float *)&value_16) + *(float *)&value_19) - amount_10) +
                        (float)((float)((float)(amount_6 * *(float *)&value_16) + *(float *)&value_19) - amount_10),
                    (float)((float)((float)(amount_7 * *(float *)&value_17) + *(float *)&value_18) - *(float *)&value_20) +
                        (float)((float)((float)(amount_7 * *(float *)&value_17) + *(float *)&value_18) - *(float *)&value_20),
                    (float)(*(float *)&value_16 * amount_8) + (float)(*(float *)&value_16 * amount_8),
                    (float)(*(float *)&value_17 * amount_9) + (float)(*(float *)&value_17 * amount_9));
                --overlay_int_3efb8c;
                if ((uint32)++value_3 >= *((uint16 *)pointer_1 + 8))
                    return 1;
            }
            return 0;
        }
    }
    return result;
}

// Allocates the large renderer cache and clears it.
int64 allocate_overlay_cache(void) {
    int64 result;

    result = malloc(943088);
    overlay_long_3efb50 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Multiplies a vector by a width and height pair.
vec_f4 scale_to_screen_pixels(int64 arg_1, uint64 arg_2) {
    Vec128 si128, vector_1;

    si128 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16be70);
    vector_1 = (Vec128)mm_cvtpd_ps(mm_sub_pd((Vec128)mm_or_si128(mm_unpacklo_epi32((Vec128)arg_2, (Vec128)0LL), (Vec128)si128), si128));
    return AS(vec_f4, mm_mul_ps(AT(Vec128, arg_1, 8), (Vec128)mm_unpacklo_pd(vector_1, vector_1)));
}

// Stores the drawing callbacks and notes whether drawing is possible.
int64 set_draw_backend(int64 arg_1) {
    bool value_1;
    int64 result;
    int128 wide_1;

    if (arg_1) {
        if (AT(uint64, arg_1, 8)) {
            overlay_byte_3efc70 = 1;
        LABEL_7:
            result = AT(uint64, arg_1, 32);
            overlay_long_3efc98 = result;
            wide_1 = *(uint128 *)arg_1;
            overlay_block_3efc88 = AT(uint128, arg_1, 16);
            overlay_block_3efc78 = wide_1;
            return result;
        }
        value_1 = AT(uint64, arg_1, 16) == 0;
        overlay_byte_3efc70 = AT(uint64, arg_1, 16) != 0;
        if (!value_1)
            goto LABEL_7;
    } else {
        overlay_byte_3efc70 = 0;
    }
    return result;
}

// Stores width and height when both are nonzero.
void set_screen_size(int64 arg_1) {
    if ((uint32)arg_1) {
        if (HIGH32(arg_1))
            overlay_long_1fa1f0 = arg_1;
    }
}

// Returns the stored width and height.
int64 get_screen_size(void) {
    return overlay_long_1fa1f0;
}

// Empties the pending draw list.
int64 clear_draw_list(void) {
    int64 result;

    result = overlay_long_3efc60;
    AT(uint64, overlay_long_3efc60, 390016) = 0;
    overlay_short_3efca0 = 0;
    return result;
}

// Adds a rectangle item to the draw list if there is room.
char queue_rectangle(int arg_1, int arg_2, float amount_1, float amount_2, float amount_3, float amount_4, float amount_5) {
    char result, value_6;
    int64 value_1, value_3;
    uint64 value_2;
    int16 value_4;
    int value_5;

    result = 0;
    if (amount_3 > 0.0 && amount_4 > 0.0) {
        value_1 = overlay_long_3efc60;
        value_2 = AT(uint64, overlay_long_3efc60, 390016);
        if (value_2 < 0x8A8) {
            AT(uint64, overlay_long_3efc60, 390016) = value_2 + 1;
            value_3 = 176 * value_2;
            memset();
            value_4 = overlay_short_3efca0++;
            *(uint16 *)(value_1 + value_3 + 4) = value_4;
            *(uint8 *)(value_1 + value_3 + 44) = overlay_byte_3efca2;
            *(uint128 *)(value_1 + value_3 + 48) = overlay_block_3efcb0;
            *(uint8 *)(value_1 + value_3 + 2) = overlay_byte_1fa1f8;
            AT(uint8, value_1, value_3) = 0;
            value_5 = 127;
            if (arg_2 < 127)
                value_5 = arg_2;
            value_6 = 0x80;
            if (value_5 >= -127)
                value_6 = value_5;
            *(uint8 *)(value_1 + value_3 + 1) = value_6;
            *(float *)(value_1 + value_3 + 8) = amount_1;
            *(float *)(value_1 + value_3 + 12) = amount_2;
            *(float *)(value_1 + value_3 + 16) = amount_3;
            *(float *)(value_1 + value_3 + 20) = amount_4;
            *(float *)(value_1 + value_3 + 24) = amount_5;
            *(uint32 *)(value_1 + value_3 + 28) = arg_1;
            return 1;
        } else {
            ++*((uint64 *)&overlay_block_3efcd0 + 1);
            return 0;
        }
    }
    return result;
}

// Adds a text item with position and scale to the draw list.
char queue_text(int64 arg_1, int arg_2, int arg_3, char arg_4, char arg_5, float amount_1, float amount_2, float amount_3) {
    int64 value_1, value_3;
    uint64 value_2;
    int16 value_4;
    int value_5;
    char value_6;

    if (!arg_1)
        return 0;
    value_1 = overlay_long_3efc60;
    value_2 = AT(uint64, overlay_long_3efc60, 390016);
    if (value_2 < 0x8A8) {
        AT(uint64, overlay_long_3efc60, 390016) = value_2 + 1;
        value_3 = 176 * value_2;
        memset();
        value_4 = overlay_short_3efca0++;
        *(uint16 *)(value_1 + value_3 + 4) = value_4;
        *(uint8 *)(value_1 + value_3 + 44) = overlay_byte_3efca2;
        *(uint128 *)(value_1 + value_3 + 48) = overlay_block_3efcb0;
        *(uint8 *)(value_1 + value_3 + 2) = overlay_byte_1fa1f8;
        AT(uint8, value_1, value_3) = 1;
        value_5 = 127;
        if (arg_3 < 127)
            value_5 = arg_3;
        value_6 = 0x80;
        if (value_5 >= -127)
            value_6 = value_5;
        *(uint8 *)(value_1 + value_3 + 1) = value_6;
        *(float *)(value_1 + value_3 + 8) = amount_1;
        *(float *)(value_1 + value_3 + 12) = amount_2;
        *(uint32 *)(value_1 + value_3 + 28) = arg_2;
        *(float *)(value_1 + value_3 + 32) = amount_3;
        *(uint8 *)(value_1 + value_3 + 36) = arg_4;
        *(uint8 *)(value_1 + value_3 + 37) = arg_5;
        strncpy();
        *(uint8 *)(value_1 + value_3 + 175) = 0;
        return 1;
    } else {
        ++*((uint64 *)&overlay_block_3efcd0 + 1);
        return 0;
    }
}

// Adds a picture item with position and size to the draw list.
int64 queue_picture(int arg_1, int arg_2, int arg_3, int64 arg_4, float amount_1, float amount_2, float amount_3, float amount_4) {
    int64 value_1, value_3, value_7, value_8;
    uint64 value_2;
    int16 value_4;
    int value_5;
    char value_6;

    LOW32(value_1) = 0;
    if (arg_1 >= 0 && amount_3 > 0.0 && amount_4 > 0.0) {
        value_1 = overlay_long_3efc60;
        value_2 = AT(uint64, overlay_long_3efc60, 390016);
        if (value_2 < 0x8A8) {
            AT(uint64, overlay_long_3efc60, 390016) = value_2 + 1;
            value_3 = 176 * value_2;
            memset();
            value_4 = overlay_short_3efca0++;
            *(uint16 *)(value_1 + value_3 + 4) = value_4;
            *(uint8 *)(value_1 + value_3 + 44) = overlay_byte_3efca2;
            *(uint128 *)(value_1 + value_3 + 48) = overlay_block_3efcb0;
            *(uint8 *)(value_1 + value_3 + 2) = overlay_byte_1fa1f8;
            value_5 = 127;
            if (arg_3 < 127)
                value_5 = arg_3;
            value_6 = 0x80;
            if (value_5 >= -127)
                value_6 = value_5;
            AT(uint8, value_1, value_3) = 0;
            *(uint8 *)(value_1 + value_3 + 1) = value_6;
            *(float *)(value_1 + value_3 + 8) = amount_1;
            *(float *)(value_1 + value_3 + 12) = amount_2;
            *(float *)(value_1 + value_3 + 16) = amount_3;
            *(uint64 *)(value_1 + value_3 + 20) = LOW32(amount_4);
            *(uint32 *)(value_1 + value_3 + 28) = arg_2;
            value_7 = overlay_long_3efc60;
            value_8 = 176 * (AT(uint64, overlay_long_3efc60, 390016) - 1LL);
            AT(uint8, overlay_long_3efc60, value_8) = 2;
            *(uint32 *)(value_7 + value_8 + 40) = arg_1;
            LOW8(value_1) = 1;
            if (arg_4)
                memcpy_import();
        } else {
            ++*((uint64 *)&overlay_block_3efcd0 + 1);
            LOW32(value_1) = 0;
        }
    }
    return (uint32)value_1;
}

// Stores one byte option used when queueing.
void set_draw_option_flag(char arg_1) {
    overlay_byte_1fa1f8 = arg_1;
}

// Sets or clears the clip rectangle for queued items.
double set_draw_clip_rectangle(int128 *pointer_1) {
    int128 wide_1;
    double result;

    overlay_byte_3efca2 = pointer_1 != 0;
    if (pointer_1)
        wide_1 = *pointer_1;
    else
        wide_1 = 0;
    overlay_block_3efcb0 = wide_1;
    *(uint64 *)&result = wide_1;
    return result;
}

// Probably: splits a shape with a thickness into clipped rectangles and queues them.
char queue_outlined_shape(int arg_1, int arg_2, float amount_1, float amount_2, vec_f4 vector_1_in, vec_f4 vector_2_in,
                          vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4, vector_5;
    uint8 value_1;
    char result, value_3, value_10, value_15, value_16, value_17, value_23, value_27;
    float amount_3, amount_4, amount_5, amount_6, amount_7;
    bool value_2, value_31;
    int64 value_4, value_6, value_11, value_13, value_18, value_20, value_25, value_28;
    uint64 value_5, value_12, value_19, value_26;
    int16 value_7, value_14, value_21, value_29;
    int value_8, value_9, value_22, value_24;
    int32 value_30;

    vector_4 = mm_div_ps(mm_shuffle_ps(vector_3, vector_3, 0),
                         mm_cvtpd_ps(mm_sub_pd(mm_or_pd((Vec128)mm_unpacklo_ps((Vec128)(uint64)overlay_long_1fa1f0, (Vec128)0LL),
                                                        (Vec128)overlay_block_16be70),
                                               (Vec128)overlay_block_16be70)));
    vector_5 = mm_cmpnle_ps(mm_unpacklo_ps(vector_1, vector_2), mm_add_ps(vector_4, vector_4));
    value_1 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_5, vector_5));
    result = 0;
    if ((value_1 & 1) != 0 && vector_4.m128_f32[0] > 0.0) {
        amount_3 = mm_shuffle_ps(vector_4, vector_4, 85).m128_f32[0];
        if (amount_3 > 0.0) {
            if (value_1 >> 1) {
                value_2 = 0;
                if (vector_1.m128_f32[0] > 0.0) {
                    value_3 = 0;
                    if (amount_3 <= 0.0)
                        goto LABEL_21;
                    value_4 = overlay_long_3efc60;
                    value_5 = AT(uint64, overlay_long_3efc60, 390016);
                    value_2 = value_5 < 0x8A8;
                    if (value_5 >= 0x8A8) {
                        ++*((uint64 *)&overlay_block_3efcd0 + 1);
                    } else {
                        AT(uint64, overlay_long_3efc60, 390016) = value_5 + 1;
                        value_6 = 176 * value_5;
                        value_30 = vector_4.m128_i32[0];
                        amount_6 = amount_3;
                        memset();
                        amount_3 = amount_6;
                        vector_4.m128_i32[0] = value_30;
                        value_7 = overlay_short_3efca0++;
                        *(uint16 *)(value_4 + value_6 + 4) = value_7;
                        *(uint8 *)(value_4 + value_6 + 44) = overlay_byte_3efca2;
                        *(uint128 *)(value_4 + value_6 + 48) = overlay_block_3efcb0;
                        *(uint8 *)(value_4 + value_6 + 2) = overlay_byte_1fa1f8;
                        AT(uint8, value_4, value_6) = 0;
                        value_8 = 127;
                        value_9 = 127;
                        if (arg_2 < 127)
                            value_9 = arg_2;
                        value_10 = 0x80;
                        if (value_9 < -127)
                            LOW8(value_9) = 0x80;
                        *(uint8 *)(value_4 + value_6 + 1) = value_9;
                        *(float *)(value_4 + value_6 + 8) = amount_1;
                        *(float *)(value_4 + value_6 + 12) = amount_2;
                        *(uint32 *)(value_4 + value_6 + 16) = vector_1.m128_i32[0];
                        *(uint64 *)(value_4 + value_6 + 20) = LOW32(amount_6);
                        *(uint32 *)(value_4 + value_6 + 28) = arg_1;
                        value_11 = overlay_long_3efc60;
                        value_12 = AT(uint64, overlay_long_3efc60, 390016);
                        if (value_12 < 0x8A8) {
                            AT(uint64, overlay_long_3efc60, 390016) = value_12 + 1;
                            value_13 = 176 * value_12;
                            memset();
                            amount_3 = amount_6;
                            vector_4.m128_i32[0] = value_30;
                            value_14 = overlay_short_3efca0++;
                            *(uint16 *)(value_11 + value_13 + 4) = value_14;
                            *(uint8 *)(value_11 + value_13 + 44) = overlay_byte_3efca2;
                            *(uint128 *)(value_11 + value_13 + 48) = overlay_block_3efcb0;
                            *(uint8 *)(value_11 + value_13 + 2) = overlay_byte_1fa1f8;
                            AT(uint8, value_11, value_13) = 0;
                            if (arg_2 < 127)
                                value_8 = arg_2;
                            if (value_8 >= -127)
                                value_10 = value_8;
                            *(uint8 *)(value_11 + value_13 + 1) = value_10;
                            *(float *)(value_11 + value_13 + 8) = amount_1;
                            *(float *)(value_11 + value_13 + 12) = (float)(amount_2 + vector_2.m128_f32[0]) - amount_6;
                            *(uint32 *)(value_11 + value_13 + 16) = vector_1.m128_i32[0];
                            *(uint64 *)(value_11 + value_13 + 20) = LOW32(amount_6);
                            *(uint32 *)(value_11 + value_13 + 28) = arg_1;
                            value_2 = 1;
                            value_3 = 1;
                        LABEL_21:
                            value_15 = 0;
                            if (vector_4.m128_f32[0] <= 0.0) {
                                value_16 = 0;
                            } else {
                                amount_4 = vector_2.m128_f32[0] - (float)(amount_3 + amount_3);
                                value_16 = 0;
                                if (amount_4 > 0.0) {
                                    value_17 = value_3 & value_2;
                                    value_18 = overlay_long_3efc60;
                                    value_19 = AT(uint64, overlay_long_3efc60, 390016);
                                    if (value_19 >= 0x8A8) {
                                        ++*((uint64 *)&overlay_block_3efcd0 + 1);
                                        value_27 = 0;
                                    } else {
                                        amount_7 = amount_3 + amount_2;
                                        value_31 = value_19 < 0x8A8;
                                        AT(uint64, overlay_long_3efc60, 390016) = value_19 + 1;
                                        value_20 = 176 * value_19;
                                        amount_5 = vector_4.m128_f32[0];
                                        memset();
                                        value_21 = overlay_short_3efca0++;
                                        *(uint16 *)(value_18 + value_20 + 4) = value_21;
                                        *(uint8 *)(value_18 + value_20 + 44) = overlay_byte_3efca2;
                                        *(uint128 *)(value_18 + value_20 + 48) = overlay_block_3efcb0;
                                        *(uint8 *)(value_18 + value_20 + 2) = overlay_byte_1fa1f8;
                                        AT(uint8, value_18, value_20) = 0;
                                        value_22 = 127;
                                        if (arg_2 < 127)
                                            value_22 = arg_2;
                                        value_23 = 0x80;
                                        if (value_22 < -127)
                                            LOW8(value_22) = 0x80;
                                        value_24 = 127;
                                        *(uint8 *)(value_18 + value_20 + 1) = value_22;
                                        *(float *)(value_18 + value_20 + 8) = amount_1;
                                        *(float *)(value_18 + value_20 + 12) = amount_7;
                                        *(float *)(value_18 + value_20 + 16) = amount_5;
                                        *(uint64 *)(value_18 + value_20 + 20) = LOW32(amount_4);
                                        *(uint32 *)(value_18 + value_20 + 28) = arg_1;
                                        value_25 = overlay_long_3efc60;
                                        value_26 = AT(uint64, overlay_long_3efc60, 390016);
                                        value_27 = value_31 & value_17;
                                        if (value_26 < 0x8A8) {
                                            AT(uint64, overlay_long_3efc60, 390016) = value_26 + 1;
                                            value_28 = 176 * value_26;
                                            memset();
                                            value_29 = overlay_short_3efca0++;
                                            *(uint16 *)(value_25 + value_28 + 4) = value_29;
                                            *(uint8 *)(value_25 + value_28 + 44) = overlay_byte_3efca2;
                                            *(uint128 *)(value_25 + value_28 + 48) = overlay_block_3efcb0;
                                            *(uint8 *)(value_25 + value_28 + 2) = overlay_byte_1fa1f8;
                                            AT(uint8, value_25, value_28) = 0;
                                            if (arg_2 < 127)
                                                value_24 = arg_2;
                                            if (value_24 >= -127)
                                                value_23 = value_24;
                                            *(uint8 *)(value_25 + value_28 + 1) = value_23;
                                            *(float *)(value_25 + value_28 + 8) = (float)(amount_1 + vector_1.m128_f32[0]) - amount_5;
                                            *(float *)(value_25 + value_28 + 12) = amount_7;
                                            *(float *)(value_25 + value_28 + 16) = amount_5;
                                            *(uint64 *)(value_25 + value_28 + 20) = LOW32(amount_4);
                                            *(uint32 *)(value_25 + value_28 + 28) = arg_1;
                                            value_16 = 1;
                                            goto LABEL_37;
                                        }
                                    }
                                    ++*((uint64 *)&overlay_block_3efcd0 + 1);
                                    value_16 = 0;
                                LABEL_37:
                                    value_15 = value_27;
                                }
                            }
                            return value_16 & value_15;
                        }
                    }
                    ++*((uint64 *)&overlay_block_3efcd0 + 1);
                }
                value_3 = 0;
                goto LABEL_21;
            }
        }
    }
    return result;
}

// Swaps the draw lists and schedules drawing of the finished one.
int64 submit_draw_frame(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2;

    *(uint64 *)&overlay_block_3efcc0 = overlay_block_3efcc0 + 1;
    if (overlay_byte_3efd00 == 1)
        *(uint64 *)&overlay_block_3efcd0 = overlay_block_3efcd0 + 1;
    memcpy_import();
    value_2 = overlay_long_3efc60;
    AT(uint64, overlay_long_3efc68, 390016) = AT(uint64, overlay_long_3efc60, 390016);
    AT(uint64, value_2, 390016) = 0;
    overlay_short_3efca0 = 0;
    overlay_byte_3efd00 = 1;
    LOW8(value_1) = 1;
    if (!overlay_byte_3efd01 && !overlay_byte_3efd02) {
        if (schedule_tick_callback(draw_submitted_frame, 0)) {
            overlay_byte_3efd02 = 1;
        } else {
            *(uint64 *)&overlay_block_3efcf0 = overlay_block_3efcf0 + 1;
            return 0;
        }
    }
    return value_1;
}

// On the game's thread draws the submitted list and reschedules itself.
void draw_submitted_frame(int64 arg_1) {
    int64 value_1, value_4, value_6, frame_count, value_8, i, value_12, value_13, value_16, value_17, value_20, savedregs;
    uint64 value_2, value_3, value_9, value_10, value_11, value_18, value_19;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5;
    char value_14;
    uint16 value_15;
    void (*value_5)(int64, int64, int64);
    void (*value_7)(uint64 *, uint64, int64, int64);
    char *text_1;
    uint16 buffer_1[2225];

    overlay_byte_3efd02 = 0;
    if (overlay_byte_3efd00 != 1)
        return;
    savedregs = (int64)&savedregs;
    if (!is_tick_claimed() || (uint8)is_native_call_running()) {
        *(uint64 *)&overlay_block_3efce0 = overlay_block_3efce0 + 1;
        return;
    }
    overlay_byte_3efd00 = 0;
    value_1 = overlay_long_3efc68;
    value_2 = AT(uint64, overlay_long_3efc68, 390016);
    *((uint64 *)&overlay_block_3efcf0 + 1) = value_2;
    if (!overlay_byte_3efc70) {
        ++*((uint64 *)&overlay_block_3efce0 + 1);
        return;
    }
    if (value_2) {
        if (value_2 >= 0x10) {
            value_3 = value_2 & 0xFFFFFFFFFFFFFFF0LL;
            si128 = mm_load_si128((const Vec128 *)&overlay_block_16b860);
            value_4 = 0;
            vector_1 = mm_load_si128((const Vec128 *)&overlay_block_16b190);
            vector_2 = mm_load_si128((const Vec128 *)&overlay_block_16bf20);
            do {
                *(Vec128 *)&buffer_1[value_4 + 1] = si128;
                *(Vec128 *)&buffer_1[value_4 + 9] = mm_add_epi16(si128, vector_1);
                value_4 += 16;
                si128 = mm_add_epi16(si128, vector_2);
            } while (value_3 != value_4);
            goto LABEL_15;
        }
        value_3 = 0;
        do {
            buffer_1[value_3 + 1] = value_3;
            ++value_3;
        LABEL_15:;
        } while (value_2 != value_3);
        if (value_2 != 1) {
            for (i = 1; i != value_2; ++i) {
                value_13 = (uint16)buffer_1[i + 1];
                value_14 = *(uint8 *)(value_1 + 176 * value_13 + 1);
                value_12 = i;
                while (1) {
                    value_15 = buffer_1[value_12];
                    value_16 = 176LL * value_15;
                    if (*(char *)(value_1 + value_16 + 1) < value_14 ||
                        *(uint8 *)(value_1 + value_16 + 1) == value_14 &&
                            *(uint16 *)(value_1 + value_16 + 4) <= *(uint16 *)(value_1 + 176 * value_13 + 4))
                        break;
                    buffer_1[value_12-- + 1] = value_15;
                    if (!value_12) {
                        value_12 = 0;
                        break;
                    }
                }
                buffer_1[value_12 + 1] = value_13;
            }
        }
    }
    value_5 = (void (*)(int64, int64, int64))overlay_block_3efc78;
    if ((uint64)overlay_block_3efc78) {
        value_6 = overlay_long_1fa1f0;
        frame_count = get_frame_count();
        value_5(value_6, frame_count, overlay_long_3efc98);
    }
    value_7 = (void (*)(uint64 *, uint64, int64, int64))overlay_block_3efc88;
    value_8 = overlay_long_3efc68;
    value_9 = AT(uint64, overlay_long_3efc68, 390016);
    if (!(uint64)overlay_block_3efc88) {
        if (value_9) {
            value_11 = 0;
            do {
                (*((void (**)(int64, int64, int64))&overlay_block_3efc78 + 1))(value_8 + 176LL * (uint16)buffer_1[++value_11],
                                                                               overlay_long_1fa1f0, overlay_long_3efc98);
                value_8 = overlay_long_3efc68;
            } while (value_11 < AT(uint64, overlay_long_3efc68, 390016));
        }
        goto LABEL_42;
    }
    if (value_9) {
        if (value_9 >= 4) {
            value_10 = value_9 & 0xFFFFFFFFFFFFFFFCLL;
            value_17 = 0;
            vector_3 = mm_load_si128((const Vec128 *)&overlay_block_16c4a0);
            vector_4 = mm_shuffle_epi32((Vec128)(uint64)overlay_long_3efc68, 68);
            do {
                vector_5 = mm_add_epi64(
                    mm_mul_epu32(
                        mm_shuffle_epi32(mm_unpacklo_epi16(mm_cvtsi32_si128(*(uint32 *)&buffer_1[value_17 + 3]), (Vec128)0LL), 212),
                        vector_3),
                    vector_4);
                *(Vec128 *)&overlay_data_3efd10[value_17] = mm_add_epi64(
                    mm_mul_epu32(
                        mm_shuffle_epi32(mm_unpacklo_epi16(mm_loadl_epi64((const Vec128 *)&buffer_1[value_17 + 1]), (Vec128)0LL), 212),
                        vector_3),
                    vector_4);
                *(Vec128 *)&overlay_data_3efd10[value_17 + 2] = vector_5;
                value_17 += 4;
            } while (value_10 != value_17);
            if (value_9 == value_10)
                goto LABEL_41;
        } else {
            value_10 = 0;
        }
        value_18 = value_9 - value_10;
        text_1 = (char *)&savedregs + 2 * value_10 - 4448;
        value_19 = value_10;
        value_20 = 0;
        do {
            overlay_data_3efd10[value_20 + value_19] = value_8 + 176LL * *(uint16 *)&text_1[2 * value_20];
            ++value_20;
        } while (value_18 != value_20);
    }
LABEL_41:
    value_7(overlay_data_3efd10, value_9, overlay_long_1fa1f0, overlay_long_3efc98);
LABEL_42:
    if (*((uint64 *)&overlay_block_3efc88 + 1))
        (*((void (**)(int64))&overlay_block_3efc88 + 1))(overlay_long_3efc98);
    ++*((uint64 *)&overlay_block_3efcc0 + 1);
}

// Stores one byte that controls frame drawing.
void set_frame_redraw_flag(char arg_1) {
    overlay_byte_3efd01 = arg_1;
}

extern _UNKNOWN inside_1069e0;

// Marks the draw frame valid when the other list has items. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 mark_frame_ready(void) {
    int64 result;

    result = overlay_long_3efc68;
    if (AT(uint64, overlay_long_3efc68, 390016)) {
        overlay_byte_3efd00 = 1;
        continue_at(inside_1069e0);
    }
    return result;
}

// Copies the drawing counters to the caller.
uint128 *get_draw_statistics(uint128 *pointer_1) {
    uint128 *result;

    result = pointer_1;
    pointer_1[3] = overlay_block_3efcf0;
    pointer_1[2] = overlay_block_3efce0;
    pointer_1[1] = overlay_block_3efcd0;
    *pointer_1 = overlay_block_3efcc0;
    return result;
}

// Returns the number of items in the pending list.
int64 get_queued_item_count(void) {
    return AT(uint64, overlay_long_3efc60, 390016);
}

// Clears both draw lists, flags and the screen size default.
int64 reset_draw_queue(void) {
    AT(uint64, overlay_long_3efc60, 390016) = 0;
    AT(uint64, overlay_long_3efc68, 390016) = 0;
    overlay_byte_3efd00 = 0;
    overlay_byte_3efd02 = 0;
    overlay_byte_3efd01 = 0;
    overlay_short_3efca0 = 0;
    overlay_long_1fa1f0 = 0x43800000780LL;
    overlay_byte_3efc70 = 0;
    return memset();
}

// Allocates the two draw list buffers.
int64 allocate_draw_lists(void) {
    int64 result;

    overlay_long_3efc60 = malloc(390024);
    if (overlay_long_3efc60)
        memset();
    else
        byte_2056c1 = 1;
    result = malloc(390024);
    overlay_long_3efc68 = result;
    if (result)
        return memset();
    byte_2056c1 = 1;
    return result;
}

// Draws a polygon from its points with outline and fill pieces.
void draw_filled_polygon(float *pointer_1, int arg_1, uint32 arg_2, double amount_1, double amount_2, double amount_3) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14, vector_15;
    Vec128 vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26,
        vector_27, vector_28, vector_29;
    Vec128 vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40,
        vector_41, vector_42, vector_43;
    Vec128 vector_44, vector_45, vector_46, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_56,
        vector_57, vector_58, vector_59;
    Vec128 vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70,
        vector_71, vector_72, vector_73;
    Vec128 vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_82, vector_83, vector_84,
        vector_85, vector_86, vector_87;
    Vec128 vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_95, vector_96, vector_97, vector_98,
        vector_99, vector_100, vector_101;
    uint64 value_1, value_3, value_5, value_8, value_12, value_14, value_15, value_16, value_20;
    int64 value_2, screen_size, value_4, value_7, value_10, value_11, value_13, value_17, polygon_edge_points_2, value_18, value_19,
        value_21, savedregs;
    float amount_4, fminf_2, fmaxf_2, fminf_3, fmaxf_3, amount_5, amount_6, fminf_4, fmaxf_4, amount_7, fminf_5, fmaxf_5, amount_8,
        amount_9;
    Vec128 vector_7, vector_55;
    bool value_6;
    int value_9, polygon_edge_points;
    Vec128 vector_47;
    uint32 polygon_edge_points_3;
    int32 value_22;
    int64 *pointer_2;
    Vec128 buffer_1[32];
    Vec128 buffer_2[32];
    uint128 buffer_3[2];

    if (!pointer_1 || (uint32)(arg_1 - 65) < 0xFFFFFFC2 || *pointer_1 < *(float *)&int_16c81c || *(float *)&int_16c820 < *pointer_1)
        return;
    value_1 = (uint32)(2 * arg_1);
    value_2 = 1;
    do {
        value_3 = value_2;
        if (value_1 == value_2)
            break;
        amount_4 = pointer_1[value_2];
        if (amount_4 < *(float *)&int_16c81c)
            break;
        ++value_2;
    } while (*(float *)&int_16c820 >= amount_4);
    if (value_3 < value_1)
        return;
    savedregs = (int64)&savedregs;
    screen_size = get_screen_size();
    vector_1.m128_f32[0] = (float)HIGH_INT32(screen_size);
    vector_2.m128_f32[0] = (float)(int)screen_size;
    mm_storel_ps((double *)&value_21, (Vec128)(uint32)int_16c594);
    vector_4 = vector_2;
    vector_4.m128_f32[0] = fsqrt((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) + 0.0);
    value_22 = vector_4.m128_i32[0];
    vector_5 = vector_2;
    vector_5.m128_f32[0] = (float)(int)screen_size * (float)HIGH_INT32(screen_size);
    vector_6 = vector_5;
    vector_6.m128_f32[0] = vector_5.m128_f32[0] / vector_4.m128_f32[0];
    amount_8 = vector_5.m128_f32[0] / vector_4.m128_f32[0];
    vector_7 = (Vec128)vector_4;
    *(float *)vector_7.m128i_i32 = AS(float, fmaxf(AS(vec_f4, vector_4.m128_f32[0]), AS(vec_f4, 0.0)));
    vector_8 = mm_unpacklo_ps(vector_4, vector_6);
    vector_9 = mm_movelh_ps(vector_8, vector_8);
    vector_10 = mm_mul_ps(vector_9, (Vec128)0LL);
    vector_11 = mm_shuffle_ps((Vec128)0LL, (Vec128)mm_move_epi64(vector_7), 132);
    vector_12 = mm_cmplt_ps(vector_11, vector_10);
    vector_12.m128_u64[0] = mm_cmplt_ps(vector_10, vector_11).m128_u64[0];
    vector_13 = mm_or_ps(mm_andnot_ps(vector_12, vector_11), mm_and_ps(vector_10, vector_12));
    vector_14 = mm_cmplt_ps(vector_13, vector_9);
    vector_14.m128_u64[0] = mm_cmplt_ps(vector_9, vector_13).m128_u64[0];
    vector_15 = mm_or_ps(mm_andnot_ps(vector_14, vector_13), mm_and_ps(vector_9, vector_14));
    vector_99 = vector_15;
    if (arg_1 <= 0) {
        value_6 = 0;
        goto LABEL_27;
    }
    value_4 = (uint32)arg_1 - 1LL;
    if (arg_1 == 1) {
        value_5 = 0;
    LABEL_16:
        vector_22 = (Vec128) * (uint64 *)&pointer_1[2 * value_5];
        vector_23 = mm_mul_ps((Vec128)0LL, mm_shuffle_ps(vector_22, vector_22, 225));
        vector_24 = mm_add_ps(vector_22, vector_23);
        mm_storel_ps((double *)buffer_2[value_5 / 2].m128_u64,
                     mm_mul_ps(vector_8, mm_shuffle_ps(mm_shuffle_ps(mm_sub_ps(vector_22, vector_23), vector_24, 1), vector_24, 226)));
        goto LABEL_17;
    }
    value_5 = 0;
    do {
        vector_16 = (Vec128) * (uint64 *)&pointer_1[2 * value_5];
        vector_17 = mm_mul_ps(mm_shuffle_ps(vector_16, vector_16, 225), (Vec128)0LL);
        vector_18 = mm_add_ps(vector_16, vector_17);
        mm_storel_ps((double *)buffer_2[value_5 / 2].m128_u64,
                     mm_mul_ps(mm_shuffle_ps(mm_shuffle_ps(mm_sub_ps(vector_16, vector_17), vector_18, 1), vector_18, 226), vector_8));
        vector_19 = (Vec128) * (uint64 *)&pointer_1[2 * value_5 + 2];
        vector_20 = mm_mul_ps(mm_shuffle_ps(vector_19, vector_19, 225), (Vec128)0LL);
        vector_21 = mm_add_ps(vector_19, vector_20);
        mm_storel_ps((double *)&buffer_2[value_5 / 2].m128_u64[1],
                     mm_mul_ps(mm_shuffle_ps(mm_shuffle_ps(mm_sub_ps(vector_19, vector_20), vector_21, 1), vector_21, 226), vector_8));
        value_5 += 2LL;
    } while ((arg_1 & 0x7FFFFFFE) != value_5);
    if ((arg_1 & 1) != 0)
        goto LABEL_16;
LABEL_17:
    vector_15 = mm_shuffle_ps(*(Vec128 *)((char *)buffer_2 + 4), *(Vec128 *)((char *)buffer_2 + 4), 0);
    value_6 = arg_1 != 1;
    if (arg_1 == 1) {
        value_6 = 0;
    } else {
        if (arg_1 == 2) {
            value_7 = 1;
        } else {
            value_7 = 1;
            do {
                vector_25 = (Vec128)buffer_2[0].m128_u32[2 * value_7 + 3];
                fminf_2 = AS(float, fminf(AS(vec_f4, buffer_2[0].m128_f32[2 * value_7 + 1]), AS(vec_f4, vector_15.m128_f32[0])));
                fmaxf_2 = AS(float, fmaxf(AS(vec_f4, buffer_2[0].m128_f32[2 * value_7 + 1]),
                                          AS(vec_f4, mm_shuffle_ps(vector_15, vector_15, 85).m128_f32[0])));
                vector_26 = vector_25;
                vector_26.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_25.m128_f32[0]), AS(vec_f4, fminf_2)));
                vector_25.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_25.m128_f32[0]), AS(vec_f4, fmaxf_2)));
                vector_15 = mm_unpacklo_ps(vector_26, vector_25);
                value_8 = value_7 - (value_4 & 0xFFFFFFFFFFFFFFFELL) + 2;
                value_7 += 2;
            } while (value_8 != 1);
        }
        if ((value_4 & 1) != 0) {
            vector_27 = (Vec128)buffer_2[0].m128_u32[2 * value_7 + 1];
            vector_28 = vector_27;
            vector_28.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_27.m128_f32[0]), AS(vec_f4, vector_15.m128_f32[0])));
            vector_27.m128_f32[0] =
                AS(float, fmaxf(AS(vec_f4, vector_27.m128_f32[0]), AS(vec_f4, mm_shuffle_ps(vector_15, vector_15, 85).m128_f32[0])));
            vector_15 = mm_unpacklo_ps(vector_28, vector_27);
        }
    }
LABEL_27:
    vector_29 = mm_shuffle_ps(vector_15, vector_15, 85);
    vector_30 = AS(Vec128, 0);
    if (vector_29.m128_f32[0] > 0.0 && vector_15.m128_f32[0] < vector_1.m128_f32[0]) {
        if (vector_15.m128_f32[0] >= 0.0) {
            vector_31 = (Vec128)(uint32)int_16c700;
            vector_31.m128_f32[0] = *(float *)&int_16c700 + vector_15.m128_f32[0];
            value_9 = (JOIN64((int)(float)(*(float *)&int_16c700 + vector_15.m128_f32[0]), *(float *)&int_16c700 + vector_15.m128_f32[0]) -
                       mm_cvtepi32_ps(mm_cvttps_epi32(vector_31)).m128_u32[0]) >>
                      32;
            vector_30 = AS(Vec128, 0);
            vector_30.m128_f32[0] = (float)value_9;
        }
        vector_32 = vector_1;
        if (vector_29.m128_f32[0] <= vector_1.m128_f32[0]) {
            vector_33 = (Vec128)(uint32)int_16c700;
            vector_33.m128_f32[0] = *(float *)&int_16c700 + vector_29.m128_f32[0];
            vector_32 = AS(Vec128, 0);
            vector_32.m128_f32[0] = (float)(int)((JOIN64((int)(float)(*(float *)&int_16c700 + vector_29.m128_f32[0]),
                                                         *(float *)&int_16c700 + vector_29.m128_f32[0]) -
                                                  mm_cvtepi32_ps(mm_cvttps_epi32(vector_33)).m128_u32[0]) >>
                                                 32);
        }
        if (vector_32.m128_f32[0] > vector_30.m128_f32[0]) {
            vector_98 = vector_29;
            vector_97 = vector_15;
            amount_9 = vector_5.m128_f32[0];
            vector_101.m128_i32[0] = vector_2.m128_i32[0];
            vector_100.m128_i32[0] = vector_1.m128_i32[0];
            vector_95 = vector_30;
            vector_96 = vector_32;
            polygon_edge_points = ((int64 (*)())build_polygon_edge_points)(buffer_2, (uint32)arg_1);
            if (polygon_edge_points < 3 || !can_queue_overlay_drawing())
                goto LABEL_63;
            vector_34 = AS(Vec128, 0);
            ((int64 (*)())memset)((char *)buffer_3 + 4, 0, 28);
            fminf_3 = 0.0;
            fmaxf_3 = 0.0;
            vector_35 = AS(Vec128, 0);
            amount_5 = 0.0;
            vector_36 = AS(Vec128, 0);
            if (arg_1 > 0) {
                value_10 = 0;
                vector_37 = (Vec128)block_16c1e0;
                vector_38 = AS(Vec128, 0);
                vector_36 = AS(Vec128, 0);
                do {
                    vector_57 = (Vec128) * (uint64 *)&pointer_1[2 * value_10++];
                    value_11 = 0;
                    if (value_10 != arg_1)
                        value_11 = (uint32)(2 * value_10);
                    vector_58 = mm_sub_ps((Vec128) * (uint64 *)&pointer_1[value_11], vector_57);
                    if (vector_58.m128_f32[0] != 0.0 || mm_shuffle_ps(vector_58, vector_58, 85).m128_f32[0] != 0.0) {
                        vector_59 = (Vec128)mm_srai_epi32(
                            mm_slli_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(vector_58.m128_f32[0] < 0.0), 80), 0x1Fu), 0x1Fu);
                        vector_60 = mm_or_ps(mm_andnot_ps(vector_59, vector_58), mm_and_ps(mm_xor_ps(vector_58, vector_37), vector_59));
                        vector_61 = mm_mul_ps(vector_60, vector_60);
                        amount_6 =
                            (float)(vector_60.m128_f32[0] * vector_60.m128_f32[0]) + mm_shuffle_ps(vector_61, vector_61, 85).m128_f32[0];
                        vector_62 = AS(Vec128, 0);
                        vector_62.m128_f32[0] = fsqrt(amount_6);
                        vector_63 = mm_div_ps(vector_60, mm_shuffle_ps(vector_62, vector_62, 0));
                        vector_64 = mm_shuffle_ps(vector_63, vector_63, 85);
                        vector_3.m128_f32[0] =
                            fsqrt((float)((float)((float)(vector_63.m128_f32[0] * vector_63.m128_f32[0]) * vector_101.m128_f32[0]) *
                                          vector_101.m128_f32[0]) +
                                  (float)((float)((float)(vector_64.m128_f32[0] * vector_64.m128_f32[0]) * vector_100.m128_f32[0]) *
                                          vector_100.m128_f32[0]));
                        vector_65 = (Vec128)LOW32(amount_9);
                        vector_65.m128_f32[0] = amount_9 / vector_3.m128_f32[0];
                        vector_66 = mm_shuffle_ps(vector_63, vector_63, 0);
                        vector_67 = mm_unpacklo_ps(vector_3, vector_65);
                        vector_68 = vector_63;
                        vector_68.m128_i32[0] = vector_64.m128_i32[0] ^ vector_37.m128_i32[0];
                        value_12 = 0;
                        if (arg_1 != 1) {
                            do {
                                vector_69 = (Vec128) * (uint64 *)&pointer_1[2 * value_12];
                                vector_70 = mm_mul_ps(vector_68, vector_69);
                                mm_storel_ps((double *)buffer_1[value_12 / 2].m128_u64,
                                             mm_mul_ps(mm_add_ps(mm_mul_ps(vector_69, vector_66), mm_shuffle_ps(vector_70, vector_70, 225)),
                                                       vector_67));
                                vector_71 = (Vec128) * (uint64 *)&pointer_1[2 * value_12 + 2];
                                vector_72 = mm_mul_ps(vector_68, vector_71);
                                mm_storel_ps((double *)&buffer_1[value_12 / 2].m128_u64[1],
                                             mm_mul_ps(mm_add_ps(mm_mul_ps(vector_71, vector_66), mm_shuffle_ps(vector_72, vector_72, 225)),
                                                       vector_67));
                                value_12 += 2LL;
                            } while ((arg_1 & 0x7FFFFFFE) != value_12);
                        }
                        if ((arg_1 & 1) != 0) {
                            vector_73 = (Vec128) * (uint64 *)&pointer_1[2 * value_12];
                            vector_74 = mm_mul_ps(vector_68, vector_73);
                            mm_storel_ps(
                                (double *)buffer_1[value_12 / 2].m128_u64,
                                mm_mul_ps(mm_add_ps(mm_mul_ps(vector_73, vector_66), mm_shuffle_ps(vector_74, vector_74, 225)), vector_67));
                        }
                        vector_75 = mm_shuffle_ps(*(Vec128 *)((char *)buffer_1 + 4), *(Vec128 *)((char *)buffer_1 + 4), 0);
                        if (arg_1 != 1) {
                            value_13 = 1;
                            if (arg_1 != 2) {
                                do {
                                    vector_76 = (Vec128)buffer_1[0].m128_u32[2 * value_13 + 3];
                                    fminf_4 = AS(float, fminf(AS(vec_f4, buffer_1[0].m128_f32[2 * value_13 + 1]),
                                                              AS(vec_f4, vector_75.m128_f32[0])));
                                    fmaxf_4 = AS(float, fmaxf(AS(vec_f4, buffer_1[0].m128_f32[2 * value_13 + 1]),
                                                              AS(vec_f4, mm_shuffle_ps(vector_75, vector_75, 85).m128_f32[0])));
                                    vector_77 = vector_76;
                                    vector_77.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_76.m128_f32[0]), AS(vec_f4, fminf_4)));
                                    vector_76.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_76.m128_f32[0]), AS(vec_f4, fmaxf_4)));
                                    vector_75 = mm_unpacklo_ps(vector_77, vector_76);
                                    value_14 = value_13 - (((uint32)arg_1 - 1LL) & 0xFFFFFFFFFFFFFFFELL) + 2;
                                    value_13 += 2;
                                } while (value_14 != 1);
                            }
                            if ((((uint8)arg_1 - 1) & 1) != 0) {
                                vector_78 = (Vec128)buffer_1[0].m128_u32[2 * value_13 + 1];
                                vector_79 = vector_78;
                                vector_79.m128_f32[0] =
                                    AS(float, fminf(AS(vec_f4, vector_78.m128_f32[0]), AS(vec_f4, vector_75.m128_f32[0])));
                                vector_78.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_78.m128_f32[0]),
                                                                        AS(vec_f4, mm_shuffle_ps(vector_75, vector_75, 85).m128_f32[0])));
                                vector_75 = mm_unpacklo_ps(vector_79, vector_78);
                            }
                        }
                        amount_7 = mm_shuffle_ps(vector_75, vector_75, 85).m128_f32[0] - vector_75.m128_f32[0];
                        if (vector_34.m128_f32[0] == 0.0 || amount_5 > amount_7) {
                            vector_39 = vector_63;
                            vector_39.m128_f32[0] = vector_63.m128_f32[0] + (float)(vector_64.m128_f32[0] * 0.0);
                            vector_40 = vector_63;
                            vector_40.m128_f32[0] = vector_63.m128_f32[0] * 0.0;
                            vector_41 = vector_40;
                            vector_41.m128_f32[0] = (float)(vector_63.m128_f32[0] * 0.0) - vector_64.m128_f32[0];
                            vector_40.m128_f32[0] = (float)(vector_63.m128_f32[0] * 0.0) + vector_64.m128_f32[0];
                            vector_42 = vector_63;
                            vector_42.m128_f32[0] = vector_63.m128_f32[0] - (float)(vector_64.m128_f32[0] * 0.0);
                            vector_43 = mm_unpacklo_ps(vector_40, vector_42);
                            vector_44 = mm_unpacklo_ps(vector_39, vector_65);
                            vector_45 = mm_unpacklo_ps(vector_3, vector_41);
                            vector_46 = mm_mul_ps(mm_movelh_ps(vector_44, vector_44), mm_movelh_ps(vector_45, vector_45));
                            vector_47 = (Vec128)mm_cmplt_ps((Vec128)0LL, vector_46);
                            vector_47.m128d_f64[0] = *(double *)mm_cmplt_ps(vector_46, (Vec128)block_16c010).m128_u64;
                            vector_48 = (Vec128)mm_and_pd(vector_47, (Vec128)vector_46);
                            vector_44.m128_f32[0] = vector_3.m128_f32[0];
                            vector_49 = mm_movelh_ps(vector_44, vector_44);
                            vector_50 = mm_mul_ps(mm_movelh_ps(vector_43, vector_43), vector_49);
                            vector_51 = mm_cmplt_ps(vector_48, vector_50);
                            vector_51.m128_u64[0] = mm_cmplt_ps(vector_50, vector_48).m128_u64[0];
                            vector_52 = mm_or_ps(mm_andnot_ps(vector_51, vector_48), mm_and_ps(vector_50, vector_51));
                            vector_53 = mm_shuffle_ps(mm_add_ps(vector_64, vector_63), mm_sub_ps(vector_66, vector_63), 80);
                            vector_54 = mm_mul_ps(mm_shuffle_ps(vector_53, vector_53, 216), vector_49);
                            vector_55 = (Vec128)mm_cmplt_ps(vector_52, vector_54);
                            vector_55.m128i_i64[0] = mm_cmplt_ps(vector_54, vector_52).m128_u64[0];
                            vector_56 = (Vec128)mm_srai_epi32(mm_slli_epi32(vector_55, 0x1Fu), 0x1Fu);
                            vector_38 = mm_or_ps(mm_andnot_ps(vector_56, vector_52), mm_and_ps(vector_54, vector_56));
                            amount_5 = amount_7;
                            vector_34 = vector_67;
                            vector_36 = vector_63;
                        }
                    }
                } while (value_10 != arg_1);
                vector_35 = mm_shuffle_ps(vector_36, vector_36, 85);
                DWORD1(buffer_3[0]) = vector_35.m128_i32[0];
                mm_storel_ps((double *)buffer_3 + 1, vector_34);
                buffer_3[1] = AS(uint128, vector_38);
                LOW32(fmaxf_3) = mm_shuffle_ps(vector_38, vector_38, 85).m128_u32[0];
                LOW32(fminf_3) = mm_shuffle_ps(vector_38, vector_38, 255).m128_u32[0];
            }
            LOW32(buffer_3[0]) = vector_36.m128_i32[0];
            if (vector_34.m128_f32[0] <= 0.0 || vector_35.m128_f32[0] == 0.0 ||
                (float)((float)(vector_98.m128_f32[0] - vector_97.m128_f32[0]) * *(float *)&overlay_int_16c8f0) <= amount_5) {
            LABEL_63:
                value_16 = mm_shuffle_ps(mm_movelh_ps(vector_96, vector_95), vector_95, 226).m128_u64[0];
                pointer_2 = &value_21;
                value_17 = (uint32)arg_1;
                polygon_edge_points_2 = (uint32)polygon_edge_points;
            LABEL_64:
                fill_polygon_in_bands(buffer_2, value_17, polygon_edge_points_2, pointer_2, arg_2, AS(vec_f4, *(double *)&value_16));
                return;
            }
            if (arg_1 > 0) {
                vector_80 = mm_shuffle_ps(vector_36, vector_36, 0);
                vector_81 = mm_unpacklo_ps(mm_xor_ps((Vec128)block_16c1e0, vector_35), vector_35);
                if (arg_1 == 1) {
                    value_15 = 0;
                } else {
                    value_15 = 0;
                    do {
                        vector_82 = (Vec128) * (uint64 *)&pointer_1[2 * value_15];
                        vector_83 = mm_mul_ps(vector_81, vector_82);
                        mm_storel_ps(
                            (double *)buffer_2[value_15 / 2].m128_u64,
                            mm_mul_ps(mm_add_ps(mm_mul_ps(vector_82, vector_80), mm_shuffle_ps(vector_83, vector_83, 225)), vector_34));
                        vector_84 = (Vec128) * (uint64 *)&pointer_1[2 * value_15 + 2];
                        vector_85 = mm_mul_ps(vector_81, vector_84);
                        mm_storel_ps(
                            (double *)&buffer_2[value_15 / 2].m128_u64[1],
                            mm_mul_ps(mm_add_ps(mm_mul_ps(vector_84, vector_80), mm_shuffle_ps(vector_85, vector_85, 225)), vector_34));
                        value_15 += 2LL;
                    } while ((arg_1 & 0x7FFFFFFE) != value_15);
                }
                if ((arg_1 & 1) != 0) {
                    vector_86 = (Vec128) * (uint64 *)&pointer_1[2 * value_15];
                    vector_87 = mm_mul_ps(vector_81, vector_86);
                    mm_storel_ps(
                        (double *)buffer_2[value_15 / 2].m128_u64,
                        mm_mul_ps(vector_34, mm_add_ps(mm_mul_ps(vector_80, vector_86), mm_shuffle_ps(vector_87, vector_87, 225))));
                }
            }
            vector_88 = mm_shuffle_ps(*(Vec128 *)((char *)buffer_2 + 4), *(Vec128 *)((char *)buffer_2 + 4), 0);
            if (value_6) {
                value_18 = (uint32)arg_1 - 1LL;
                if (arg_1 == 2) {
                    value_19 = 1;
                } else {
                    value_19 = 1;
                    do {
                        vector_89 = (Vec128)buffer_2[0].m128_u32[2 * value_19 + 3];
                        fminf_5 = AS(float, fminf(AS(vec_f4, buffer_2[0].m128_f32[2 * value_19 + 1]), AS(vec_f4, vector_88.m128_f32[0])));
                        fmaxf_5 = AS(float, fmaxf(AS(vec_f4, buffer_2[0].m128_f32[2 * value_19 + 1]),
                                                  AS(vec_f4, mm_shuffle_ps(vector_88, vector_88, 85).m128_f32[0])));
                        vector_90 = vector_89;
                        vector_90.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_89.m128_f32[0]), AS(vec_f4, fminf_5)));
                        vector_89.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_89.m128_f32[0]), AS(vec_f4, fmaxf_5)));
                        vector_88 = mm_unpacklo_ps(vector_90, vector_89);
                        value_20 = value_19 - (value_18 & 0xFFFFFFFFFFFFFFFELL) + 2;
                        value_19 += 2;
                    } while (value_20 != 1);
                }
                if ((value_18 & 1) != 0) {
                    vector_91 = (Vec128)buffer_2[0].m128_u32[2 * value_19 + 1];
                    vector_92 = vector_91;
                    vector_92.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_91.m128_f32[0]), AS(vec_f4, vector_88.m128_f32[0])));
                    vector_91.m128_f32[0] = AS(
                        float, fmaxf(AS(vec_f4, vector_91.m128_f32[0]), AS(vec_f4, mm_shuffle_ps(vector_88, vector_88, 85).m128_f32[0])));
                    vector_88 = mm_unpacklo_ps(vector_92, vector_91);
                }
            }
            vector_93 = vector_88;
            vector_93.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_88.m128_f32[0]), AS(vec_f4, fmaxf_3)));
            vector_94 = mm_shuffle_ps(vector_88, vector_88, 85);
            vector_94.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_94.m128_f32[0]), AS(vec_f4, fminf_3)));
            if (vector_93.m128_f32[0] < vector_94.m128_f32[0]) {
                vector_100 = vector_94;
                vector_101 = vector_93;
                polygon_edge_points_3 = ((int64 (*)())build_polygon_edge_points)(buffer_2, (uint32)arg_1);
                value_16 = mm_unpacklo_ps(vector_101, vector_100).m128_u64[0];
                pointer_2 = (int64 *)buffer_3;
                value_17 = (uint32)arg_1;
                polygon_edge_points_2 = polygon_edge_points_3;
                goto LABEL_64;
            }
        }
    }
}

// Checks four corner points and draws the shape as polygon or rectangle.
void draw_filled_quad(uint32 arg_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in, vec_f4 vector_4_in, float amount_1,
                      double amount_2, double amount_3, vec_f4 vector_5_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    int64 screen_size;
    Vec128 si128, vector_9;
    Vec128 vector_6, vector_7, vector_8, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18,
        vector_19;
    float amount_4, amount_5, amount_6;
    uint128 buffer_1[3];

    if (vector_1.m128_f32[0] >= *(float *)&int_16c81c && *(float *)&int_16c820 >= vector_1.m128_f32[0] &&
        vector_2.m128_f32[0] >= *(float *)&int_16c81c && *(float *)&int_16c820 >= vector_2.m128_f32[0] &&
        vector_3.m128_f32[0] >= *(float *)&int_16c81c && *(float *)&int_16c820 >= vector_3.m128_f32[0] &&
        vector_4.m128_f32[0] >= *(float *)&int_16c81c && *(float *)&int_16c820 >= vector_4.m128_f32[0] &&
        amount_1 >= *(float *)&int_16c81c && *(float *)&int_16c820 >= amount_1) {
        buffer_1[2] = AS(uint128, vector_1);
        amount_6 = amount_1;
        vector_18 = vector_3;
        vector_17 = vector_2;
        vector_19 = vector_4;
        screen_size = get_screen_size();
        si128 = (Vec128)mm_load_si128((const Vec128 *)&overlay_block_16be70);
        vector_6 =
            mm_cvtpd_ps(mm_sub_pd((Vec128)mm_or_si128(mm_unpacklo_epi32((Vec128)(uint64)screen_size, (Vec128)0LL), (Vec128)si128), si128));
        vector_7 = (Vec128)mm_unpacklo_pd((Vec128)vector_6, (Vec128)vector_6);
        vector_8 = mm_mul_ps(mm_movelh_ps(mm_unpacklo_ps(vector_1, vector_17), mm_unpacklo_ps(vector_3, vector_4)), vector_7);
        vector_9 = mm_unpackhi_pd((Vec128)vector_8, (Vec128)vector_8);
        vector_10 = (Vec128)vector_9;
        vector_10.m128_f32[0] = *(float *)vector_9.m128d_f64 - vector_8.m128_f32[0];
        amount_4 = mm_shuffle_ps(vector_8, vector_8, 85).m128_f32[0];
        vector_11 = mm_shuffle_ps(vector_8, vector_8, 255);
        vector_11.m128_f32[0] = vector_11.m128_f32[0] - amount_4;
        vector_5.m128_f32[0] =
            fsqrt((float)(vector_10.m128_f32[0] * vector_10.m128_f32[0]) + (float)(vector_11.m128_f32[0] * vector_11.m128_f32[0]));
        if (vector_5.m128_f32[0] > 0.0) {
            amount_5 = mm_shuffle_ps(vector_6, vector_6, 85).m128_f32[0];
            vector_12 = (Vec128)(uint32)int_16c594;
            vector_12.m128_f32[0] =
                AS(float, fmaxf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, amount_6 * amount_5)) * *(float *)&int_16c700);
            vector_13 = mm_xor_ps((Vec128)block_16c1e0, vector_11);
            if (*(long *)&(
                    PUT_DOWN(*(float *)&int_16c700 <= fmaxf(AS(vec_f4, vector_13.m128_f32[0]), AS(vec_f4, vector_11.m128_f32[0]))))) {
                vector_14 = mm_unpacklo_ps(vector_13, vector_10);
                vector_15 = mm_mul_ps(mm_div_ps(mm_movelh_ps(vector_14, vector_14), mm_shuffle_ps(vector_5, vector_5, 0)),
                                      mm_shuffle_ps(vector_12, vector_12, 0));
                buffer_1[0] = AS(uint128, mm_div_ps(mm_add_ps(vector_8, vector_15), vector_7));
                vector_16 = mm_div_ps(mm_sub_ps(vector_8, vector_15), vector_7);
                buffer_1[1] = AS(uint128, mm_shuffle_ps(vector_16, vector_16, 78));
                ((void (*)(uint128 *, int64, uint64))inside_107e70)(buffer_1, 4, arg_1);
            } else {
                queue_rectangle_draw(
                    AS(float, fminf(AS(vec_f4, vector_8.m128_f32[0]), AS(vec_f4, *(float *)vector_9.m128d_f64)) / vector_6.m128_f32[0]),
                    (float)(amount_4 - vector_12.m128_f32[0]) / amount_5,
                    AS(float, fmaxf(AS(vec_f4, AS_FLOAT(block_16c1e0 ^ vector_10.m128_i32[0])), AS(vec_f4, vector_10.m128_f32[0])) /
                                  vector_6.m128_f32[0]),
                    (float)(vector_12.m128_f32[0] + vector_12.m128_f32[0]) / amount_5, 0.0, arg_1);
            }
        }
    }
}

// Builds the offset point list of a polygon outline.
int64 build_polygon_edge_points(int64 arg_1, int arg_2, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1;
    int64 value_2, value_4, value_5, value_6, value_8, value_10, value_11, value_12;
    int value_3, value_7, value_9, value_13;
    Vec128 vector_2, vector_3, vector_4, vector_5;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    uint32 value_14;
    uint32 buffer_1[65];
    uint32 buffer_2[65];

    amount_7 = amount_1;
    value_1 = 0;
    value_2 = (uint32)arg_2;
    value_3 = 0;
    if (arg_2 > 0) {
        vector_2 = (Vec128)(uint32)int_16c700;
        vector_2.m128_f32[0] = *(float *)&int_16c700 + vector_1.m128_f32[0];
        value_4 = 0;
        value_3 = 0;
        do {
            vector_3 = (Vec128) * (uint32 *)(arg_1 + 8 * value_4 + 4);
            value_5 = value_4 + 1;
            value_6 = 0;
            if (value_4 + 1 != value_2)
                value_6 = value_4 + 1;
            if ((mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmpnle_ps((Vec128) * (uint32 *)(arg_1 + 8 * value_6 + 4), vector_2),
                                                    mm_cmple_ps(vector_3, vector_2))) &
                 1) == 0) {
                amount_2 = (float)((float)((float)(*(float *)(arg_1 + 8 * value_6) - *(float *)(arg_1 + 8 * value_4)) *
                                           (float)(vector_2.m128_f32[0] - vector_3.m128_f32[0])) /
                                   (float)(*(float *)(arg_1 + 8 * value_6 + 4) - vector_3.m128_f32[0])) +
                           *(float *)(arg_1 + 8 * value_4);
                LOW32(value_4) = value_3;
                if (value_3 > 0) {
                    value_4 = (uint32)value_3;
                    while (1) {
                        amount_3 = *(float *)&buffer_2[value_4];
                        if (amount_3 <= amount_2)
                            break;
                        *(float *)&buffer_2[value_4-- + 1] = amount_3;
                        if ((uint64)(value_4 + 1) <= 1) {
                            LOW32(value_4) = 0;
                            break;
                        }
                    }
                }
                ++value_3;
                *(float *)&buffer_2[(int)value_4 + 1] = amount_2;
            }
            value_4 = value_5;
        } while (value_5 != value_2);
    }
    value_13 = value_3;
    vector_1.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&int_16c594;
    vector_4 = (Vec128)(uint32)int_16c700;
    vector_4.m128_f32[0] = *(float *)&int_16c700 + vector_1.m128_f32[0];
    if (amount_7 > (float)(*(float *)&int_16c700 + vector_1.m128_f32[0])) {
        value_1 = 0;
        value_7 = block_16c1e0;
        amount_4 = *(float *)&int_16c700;
        while (arg_2 <= 0) {
            buffer_2[0] = 0;
            if (value_13)
                goto LABEL_16;
        LABEL_17:
            vector_1.m128_f32[0] = vector_1.m128_f32[0] + *(float *)&int_16c594;
            vector_4 = vector_1;
            vector_4.m128_f32[0] = vector_1.m128_f32[0] + amount_4;
            if (amount_7 <= (float)(vector_1.m128_f32[0] + amount_4))
                return value_1;
        }
        value_8 = 0;
        value_9 = 0;
        do {
            vector_5 = (Vec128) * (uint32 *)(arg_1 + 8 * value_8 + 4);
            value_10 = value_8 + 1;
            value_11 = 0;
            if (value_8 + 1 != value_2)
                value_11 = value_8 + 1;
            if ((mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmpnle_ps((Vec128) * (uint32 *)(arg_1 + 8 * value_11 + 4), vector_4),
                                                    mm_cmple_ps(vector_5, vector_4))) &
                 1) == 0) {
                amount_5 = (float)((float)((float)(*(float *)(arg_1 + 8 * value_11) - *(float *)(arg_1 + 8 * value_8)) *
                                           (float)(vector_4.m128_f32[0] - vector_5.m128_f32[0])) /
                                   (float)(*(float *)(arg_1 + 8 * value_11 + 4) - vector_5.m128_f32[0])) +
                           *(float *)(arg_1 + 8 * value_8);
                LOW32(value_8) = value_9;
                if (value_9 > 0) {
                    value_8 = (uint32)value_9;
                    while (1) {
                        amount_6 = *(float *)&buffer_1[value_8];
                        if (amount_6 <= amount_5)
                            break;
                        *(float *)&buffer_1[value_8-- + 1] = amount_6;
                        if ((uint64)(value_8 + 1) <= 1) {
                            LOW32(value_8) = 0;
                            break;
                        }
                    }
                }
                ++value_9;
                *(float *)&buffer_1[(int)value_8 + 1] = amount_5;
            }
            value_8 = value_10;
        } while (value_10 != value_2);
        buffer_2[0] = value_9;
        if (value_9 == value_13) {
            if (value_9 <= 0)
                goto LABEL_17;
            value_12 = 0;
            while (*(long *)&(PUT_DOWN(
                fmaxf(AS(vec_f4, AS_FLOAT(AS_UINT32(*(float *)&buffer_1[value_12 + 1] - *(float *)&buffer_2[value_12 + 1]) ^ value_7)),
                      AS(vec_f4, *(float *)&buffer_1[value_12 + 1] - *(float *)&buffer_2[value_12 + 1])) < amount_4))) {
                if (value_9 == ++value_12)
                    goto LABEL_17;
            }
        }
    LABEL_16:
        ++value_1;
        value_14 = vector_1.m128_i32[0];
        memcpy_import();
        amount_4 = *(float *)&int_16c700;
        value_7 = block_16c1e0;
        vector_1 = (Vec128)value_14;
        goto LABEL_17;
    }
    return value_1;
}

// Cuts a polygon into horizontal bands and fills each.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/overlay.s.
int64 fill_polygon_in_bands(int64 arg_1, int arg_2, int arg_3, float *pointer_1, uint32 arg_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13,
        vector_14;
    int64 value_1, value_2, value_4, value_5, value_7, value_9, value_10, value_11;
    int value_3, value_6, value_8, value_12, value_13;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    uint32 value_14;
    uint32 buffer_1[65];
    float buffer_2[64];
    float *pointer_2;

    value_14 = arg_4;
    pointer_2 = pointer_1;
    vector_2.m128_f32[0] = (float)(arg_3 / 24 + 1);
    vector_3 = vector_1;
    vector_3.m128_f32[0] = vector_1.m128_f32[0] + vector_2.m128_f32[0];
    vector_4 = mm_shuffle_ps(vector_1, vector_1, 85);
    value_1 = (uint32)arg_2;
    if (arg_2 <= 0) {
        value_3 = 0;
    } else {
        vector_5 = mm_cmplt_ss(vector_3, vector_4);
        vector_6 = vector_4;
        vector_6.m128_f32[0] = vector_4.m128_f32[0] - vector_1.m128_f32[0];
        vector_7 = mm_or_ps(mm_andnot_ps(vector_5, vector_6), mm_and_ps(vector_5, vector_2));
        vector_7.m128_f32[0] = (float)(vector_7.m128_f32[0] * *(float *)&int_16c700) + vector_1.m128_f32[0];
        value_2 = 0;
        value_3 = 0;
        do {
            vector_8 = (Vec128) * (uint32 *)(arg_1 + 8 * value_2 + 4);
            value_4 = value_2 + 1;
            value_5 = 0;
            if (value_2 + 1 != value_1)
                value_5 = value_2 + 1;
            if ((mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmpnle_ps((Vec128) * (uint32 *)(arg_1 + 8 * value_5 + 4), vector_7),
                                                    mm_cmple_ps(vector_8, vector_7))) &
                 1) == 0) {
                amount_1 = (float)((float)((float)(*(float *)(arg_1 + 8 * value_5) - *(float *)(arg_1 + 8 * value_2)) *
                                           (float)(vector_7.m128_f32[0] - vector_8.m128_f32[0])) /
                                   (float)(*(float *)(arg_1 + 8 * value_5 + 4) - vector_8.m128_f32[0])) +
                           *(float *)(arg_1 + 8 * value_2);
                LOW32(value_2) = value_3;
                if (value_3 > 0) {
                    value_2 = (uint32)value_3;
                    while (1) {
                        amount_2 = buffer_2[value_2 - 1];
                        if (amount_2 <= amount_1)
                            break;
                        buffer_2[value_2--] = amount_2;
                        if ((uint64)(value_2 + 1) <= 1) {
                            LOW32(value_2) = 0;
                            break;
                        }
                    }
                }
                ++value_3;
                buffer_2[(int)value_2] = amount_1;
            }
            value_2 = value_4;
        } while (value_4 != value_1);
    }
    value_13 = value_3;
    if (vector_4.m128_f32[0] > vector_3.m128_f32[0]) {
        amount_3 = *(float *)&int_16c700;
        value_6 = block_16c1e0;
        vector_13 = vector_4;
        vector_14 = vector_2;
        while (1) {
            amount_4 = vector_3.m128_f32[0];
            vector_3.m128_f32[0] = vector_3.m128_f32[0] + vector_2.m128_f32[0];
            vector_10 = vector_3;
            vector_10.m128_f32[0] = (float)(fminf(vector_3.m128_f32[0], vector_4.m128_f32[0]) + amount_4) * amount_3;
            if (arg_2 <= 0) {
                value_12 = 0;
                if (!value_13)
                    goto LABEL_36;
            } else {
                value_7 = 0;
                value_8 = 0;
                do {
                    vector_11 = (Vec128) * (uint32 *)(arg_1 + 8 * value_7 + 4);
                    value_9 = value_7 + 1;
                    value_10 = value_7 + 1;
                    if (value_7 + 1 == value_1)
                        value_10 = 0;
                    if ((mm_cvtsi128_si32((Vec128)mm_xor_ps(mm_cmpnle_ps((Vec128) * (uint32 *)(arg_1 + 8 * value_10 + 4), vector_10),
                                                            mm_cmple_ps(vector_11, vector_10))) &
                         1) == 0) {
                        amount_5 = (float)((float)((float)(*(float *)(arg_1 + 8 * value_10) - *(float *)(arg_1 + 8 * value_7)) *
                                                   (float)(vector_10.m128_f32[0] - vector_11.m128_f32[0])) /
                                           (float)(*(float *)(arg_1 + 8 * value_10 + 4) - vector_11.m128_f32[0])) +
                                   *(float *)(arg_1 + 8 * value_7);
                        LOW32(value_7) = value_8;
                        if (value_8 > 0) {
                            value_7 = (uint32)value_8;
                            while (1) {
                                amount_6 = *(float *)&buffer_1[value_7];
                                if (amount_6 <= amount_5)
                                    break;
                                *(float *)&buffer_1[value_7-- + 1] = amount_6;
                                if ((uint64)(value_7 + 1) <= 1) {
                                    LOW32(value_7) = 0;
                                    break;
                                }
                            }
                        }
                        ++value_8;
                        *(float *)&buffer_1[(int)value_7 + 1] = amount_5;
                    }
                    value_7 = value_9;
                } while (value_9 != value_1);
                value_12 = value_8;
                if (value_8 == value_13) {
                    if (value_8 <= 0) {
                    LABEL_36:
                        vector_9 = vector_1;
                        goto LABEL_18;
                    }
                    value_11 = 0;
                    while (fmaxf(AS_FLOAT(AS_UINT32(*(float *)&buffer_1[value_11 + 1] - buffer_2[value_11]) ^ value_6),
                                 *(float *)&buffer_1[value_11 + 1] - buffer_2[value_11]) < amount_3) {
                        if (value_8 == ++value_11)
                            goto LABEL_36;
                    }
                }
            }
            vector_12 = vector_3;
            amount_7 = amount_4;
            emit_polygon_band(buffer_2, pointer_2, value_14, vector_1.m128_f32[0], amount_4);
            memcpy_import();
            vector_9 = (Vec128)LOW32(amount_7);
            value_6 = block_16c1e0;
            amount_3 = *(float *)&int_16c700;
            vector_3 = vector_12;
            vector_2.m128_i32[0] = vector_14.m128_i32[0];
            vector_4.m128_i32[0] = vector_13.m128_i32[0];
        LABEL_18:
            vector_1 = vector_9;
            if (vector_4.m128_f32[0] <= vector_3.m128_f32[0])
                return emit_polygon_band(buffer_2, pointer_2, value_14, vector_9.m128_f32[0], vector_4.m128_f32[0]);
        }
    }
    vector_9.m128_i32[0] = vector_1.m128_i32[0];
    return emit_polygon_band(buffer_2, pointer_2, value_14, vector_9.m128_f32[0], vector_4.m128_f32[0]);
}
#endif

// Draws the rectangles covering one horizontal band of a polygon.
int64 emit_polygon_band(int64 arg_1, float *pointer_1, uint32 arg_2, float amount_1, float amount_2) {
    int64 result, value_1;
    float amount_3, amount_4, amount_5, fmaxf_2, fminf_2, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    float amount_15, amount_16, amount_17;

    result = AT(uint32, arg_1, 256);
    if ((int)result >= 2) {
        amount_3 = amount_2 - amount_1;
        amount_4 = pointer_1[3];
        amount_14 = (float)((float)(amount_1 + amount_2) * *(float *)&int_16c700) / amount_4;
        LOW32(amount_15) = block_16c1e0 ^ LOW32(amount_14);
        value_1 = 1;
        amount_5 = *(float *)&int_16c700;
        amount_16 = amount_3 / amount_4;
        amount_17 = (float)(amount_3 / amount_4) * *(float *)&int_16c744;
        do {
            fmaxf_2 = AS(float, fmaxf(AS(vec_f4, *(float *)(arg_1 + 4 * value_1 - 4)), AS(vec_f4, pointer_1[4])));
            fminf_2 = AS(float, fminf(AS(vec_f4, *(float *)(arg_1 + 4 * value_1)), AS(vec_f4, pointer_1[6])));
            if (amount_5 <= (float)(fminf_2 - fmaxf_2)) {
                amount_6 = pointer_1[2];
                amount_7 = (float)(fminf_2 - fmaxf_2) / amount_6;
                amount_8 = (float)((float)(fmaxf_2 + fminf_2) * amount_5) / amount_6;
                amount_9 = pointer_1[1];
                amount_10 =
                    (float)(amount_7 * *(float *)&int_16c744) + (float)((float)(amount_8 * *pointer_1) + (float)(amount_9 * amount_15));
                amount_11 = (float)(amount_8 * amount_9) + (float)(amount_14 * *pointer_1);
                amount_12 =
                    (float)(AS_FLOAT(LOW32(amount_9) ^ block_16c1e0) / (float)(*pointer_1 + *(float *)&int_16c594)) /
                    (float)(fsqrt((float)((float)(AS_FLOAT(LOW32(amount_9) ^ block_16c1e0) / (float)(*pointer_1 + *(float *)&int_16c594)) *
                                          (float)(AS_FLOAT(LOW32(amount_9) ^ block_16c1e0) / (float)(*pointer_1 + *(float *)&int_16c594))) +
                                  *(float *)&int_16c594) +
                            *(float *)&int_16c594);
                amount_13 = amount_12 / (float)(fsqrt((float)(amount_12 * amount_12) + *(float *)&int_16c594) + *(float *)&int_16c594);
                queue_rectangle_draw(amount_10, amount_11 + amount_17, amount_7, amount_16,
                                     (float)((float)((float)((float)((float)((float)((float)((float)((float)(amount_13 * amount_13) /
                                                                                                     *(float *)&int_16c7d8) +
                                                                                             *(float *)&overlay_int_16ca08) *
                                                                                     (float)(amount_13 * amount_13)) +
                                                                             *(float *)&int_16c78c) *
                                                                     (float)(amount_13 * amount_13)) +
                                                             *(float *)&overlay_int_16c818) *
                                                     (float)(amount_13 * amount_13)) +
                                             *(float *)&int_16c594) *
                                         (float)(amount_13 * *(float *)&int_16c5f8),
                                     arg_2);
                amount_5 = *(float *)&int_16c700;
                result = AT(uint32, arg_1, 256);
            }
            value_1 += 2;
        } while ((int)value_1 < (int)result);
    }
    return result;
}

// Probably: when guard statistics change, redraws a small report picture.
int64 update_guard_report_picture(void) {
    int64 result, value_1, guard_context, value_8, value_13;
    uint32 value_2, value_3, value_4, value_9;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        vector_39, vector_40, vector_41;
    Vec128 vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52,
        vector_53, vector_54, vector_55;
    Vec128 vector_56, vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66,
        vector_67;
    char value_5, value_10;
    int16 value_6, value_11;
    int value_7, value_12;
    uint128 buffer_1[4];

    ++overlay_long_47a780;
    LOW8(result) = is_inside_guarded_call();
    if ((uint8)result) {
        value_1 = overlay_long_47a788;
        result = get_guard_statistics(buffer_1);
        if (value_1 != *(uint64 *)&buffer_1[0]) {
            get_guard_statistics(buffer_1);
            overlay_long_47a788 = *(uint64 *)&buffer_1[0];
            value_2 = 0;
            memset();
            si128 = mm_load_si128((const Vec128 *)&block_16b4c0);
            vector_1 = mm_load_si128((const Vec128 *)&overlay_block_16bdb0);
            vector_2 = mm_load_si128((const Vec128 *)&overlay_block_16b340);
            value_3 = 0;
            do {
                vector_33 = si128;
                if (value_3 >= 2) {
                    vector_33 = mm_load_si128((const Vec128 *)&overlay_block_16bbb0);
                    vector_34 = mm_load_si128((const Vec128 *)&overlay_block_16b6a0);
                    vector_35 = mm_load_si128((const Vec128 *)&block_16b810);
                    vector_36 = AS(Vec128, 0);
                } else {
                    vector_34 = si128;
                    vector_35 = si128;
                    vector_36 = si128;
                }
                vector_37 = vector_2;
                vector_38 = vector_2;
                vector_39 = vector_2;
                vector_40 = vector_2;
                if (value_3 >= 2) {
                    vector_37 = mm_load_si128((const Vec128 *)&overlay_block_16b6a0);
                    vector_38 = mm_load_si128((const Vec128 *)&overlay_block_16bbb0);
                    vector_39 = AS(Vec128, 0);
                    vector_40 = mm_load_si128((const Vec128 *)&block_16b810);
                }
                vector_67 = vector_40;
                vector_41 = si128;
                vector_42 = si128;
                if (value_3 >= 2) {
                    vector_41 = mm_load_si128((const Vec128 *)&overlay_block_16c1c0);
                    vector_42 = vector_1;
                }
                vector_43 = si128;
                if (value_3 >= 2)
                    vector_43 = mm_load_si128((const Vec128 *)&block_16b5b0);
                vector_44 = si128;
                vector_45 = vector_2;
                vector_46 = vector_2;
                vector_47 = vector_2;
                if (value_3 >= 2) {
                    vector_44 = mm_load_si128((const Vec128 *)&overlay_block_16c290);
                    vector_45 = vector_1;
                    vector_46 = mm_load_si128((const Vec128 *)&overlay_block_16c1c0);
                    vector_47 = vector_44;
                    vector_2 = mm_load_si128((const Vec128 *)&block_16b5b0);
                }
                if ((value_3 & 1) != 0) {
                    vector_36 = mm_xor_si128(vector_36, vector_1);
                    vector_35 = mm_xor_si128(vector_35, vector_1);
                    vector_34 = mm_xor_si128(vector_34, vector_1);
                    vector_33 = mm_xor_si128(vector_33, vector_1);
                }
                vector_48 = mm_packus_epi16(vector_34, vector_33);
                vector_49 = mm_packus_epi16(vector_36, vector_35);
                vector_50 = mm_sub_epi16(mm_slli_epi16(vector_48, 8u), vector_48);
                vector_51 = mm_sub_epi16(mm_slli_epi16(vector_49, 8u), vector_49);
                vector_52 = mm_load_si128((const Vec128 *)&overlay_block_16b2b0);
                vector_53 = mm_mulhi_epu16(vector_51, vector_52);
                vector_54 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_51, vector_53), 1u), vector_53), 2u);
                vector_55 = mm_mulhi_epu16(vector_50, vector_52);
                vector_56 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_50, vector_55), 1u), vector_55), 2u);
                vector_57 = mm_load_si128((const Vec128 *)&block_16b740);
                buffer_1[0] = AS(uint128, mm_packus_epi16(mm_and_si128(vector_54, vector_57), mm_and_si128(vector_56, vector_57)));
                if ((value_3 & 1) != 0) {
                    vector_67 = mm_xor_si128(mm_load_si128(&vector_67), vector_1);
                    vector_39 = mm_xor_si128(vector_39, vector_1);
                    vector_38 = mm_xor_si128(vector_38, vector_1);
                    vector_37 = mm_xor_si128(vector_37, vector_1);
                    vector_44 = mm_xor_si128(vector_44, vector_1);
                    vector_43 = mm_xor_si128(vector_43, vector_1);
                    vector_42 = mm_xor_si128(vector_42, vector_1);
                    vector_41 = mm_xor_si128(vector_41, vector_1);
                }
                vector_58 = vector_41;
                vector_59 = vector_43;
                vector_60 = vector_42;
                vector_61 = vector_44;
                vector_62 = vector_37;
                vector_63 = vector_39;
                vector_64 = vector_38;
                if ((value_3 & 1) != 0) {
                    vector_2 = mm_xor_si128(vector_2, vector_1);
                    vector_47 = mm_xor_si128(vector_47, vector_1);
                    vector_46 = mm_xor_si128(vector_46, vector_1);
                    vector_45 = mm_xor_si128(vector_45, vector_1);
                }
                vector_66 = mm_packus_epi16(vector_46, vector_45);
                vector_65 = mm_packus_epi16(vector_2, vector_47);
                compress_alpha_block(value_2, 492, (uint8 *)buffer_1);
                vector_3 = mm_packus_epi16(mm_load_si128(&vector_63), vector_67);
                vector_4 = mm_packus_epi16(mm_load_si128(&vector_62), vector_64);
                vector_5 = mm_sub_epi16(mm_slli_epi16(vector_4, 8u), vector_4);
                vector_6 = mm_sub_epi16(mm_slli_epi16(vector_3, 8u), vector_3);
                vector_7 = mm_load_si128((const Vec128 *)&overlay_block_16b2b0);
                vector_8 = mm_mulhi_epu16(vector_6, vector_7);
                vector_9 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_6, vector_8), 1u), vector_8), 2u);
                vector_10 = mm_mulhi_epu16(vector_5, vector_7);
                vector_11 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_5, vector_10), 1u), vector_10), 2u);
                vector_12 = mm_load_si128((const Vec128 *)&block_16b740);
                buffer_1[0] = AS(uint128, mm_packus_epi16(mm_and_si128(vector_9, vector_12), mm_and_si128(vector_11, vector_12)));
                compress_alpha_block(value_2 + 4, 492, (uint8 *)buffer_1);
                vector_13 = mm_packus_epi16(mm_load_si128(&vector_59), vector_61);
                vector_14 = mm_packus_epi16(mm_load_si128(&vector_58), vector_60);
                vector_15 = mm_sub_epi16(mm_slli_epi16(vector_14, 8u), vector_14);
                vector_16 = mm_sub_epi16(mm_slli_epi16(vector_13, 8u), vector_13);
                vector_17 = mm_load_si128((const Vec128 *)&overlay_block_16b2b0);
                vector_18 = mm_mulhi_epu16(vector_16, vector_17);
                vector_19 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_16, vector_18), 1u), vector_18), 2u);
                vector_20 = mm_mulhi_epu16(vector_15, vector_17);
                vector_21 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_15, vector_20), 1u), vector_20), 2u);
                vector_22 = mm_load_si128((const Vec128 *)&block_16b740);
                buffer_1[0] = AS(uint128, mm_packus_epi16(mm_and_si128(vector_19, vector_22), mm_and_si128(vector_21, vector_22)));
                compress_alpha_block(value_2, 496, (uint8 *)buffer_1);
                vector_23 = mm_load_si128(&vector_66);
                vector_24 = mm_sub_epi16(mm_slli_epi16(vector_23, 8u), vector_23);
                vector_25 = mm_load_si128(&vector_65);
                vector_26 = mm_sub_epi16(mm_slli_epi16(vector_25, 8u), vector_25);
                vector_27 = mm_load_si128((const Vec128 *)&overlay_block_16b2b0);
                vector_28 = mm_mulhi_epu16(vector_26, vector_27);
                vector_29 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_26, vector_28), 1u), vector_28), 2u);
                vector_30 = mm_mulhi_epu16(vector_24, vector_27);
                vector_31 = mm_srli_epi16(mm_add_epi16(mm_srli_epi16(mm_sub_epi16(vector_24, vector_30), 1u), vector_30), 2u);
                vector_32 = mm_load_si128((const Vec128 *)&block_16b740);
                buffer_1[0] = AS(uint128, mm_packus_epi16(mm_and_si128(vector_29, vector_32), mm_and_si128(vector_31, vector_32)));
                compress_alpha_block(value_2 + 4, 496, (uint8 *)buffer_1);
                ++value_3;
                value_2 += 16;
                si128 = mm_load_si128((const Vec128 *)&block_16b4c0);
                vector_1 = mm_load_si128((const Vec128 *)&overlay_block_16bdb0);
                vector_2 = mm_load_si128((const Vec128 *)&overlay_block_16b340);
            } while (value_3 != 4);
            value_4 = -4;
            value_5 = 0;
            value_6 = 0;
            value_7 = 0;
            do {
                guard_context = get_guard_context();
                value_8 = value_7 & 0x800 | value_6 & 0x200 | value_5 & 0xC0 | value_7 & 0x7FFFF000u;
                mm_clflush((const void *)(value_8 + guard_context + 230448));
                if (long_1fbc98)
                    ((long (*)())long_1fbc98)(value_8 + guard_context + 230448);
                value_4 += 4;
                value_7 += 256;
                value_6 += 128;
                value_5 += 64;
            } while (value_4 < 0x3C);
            value_9 = -4;
            value_10 = 0;
            value_11 = 0;
            value_12 = 0;
            do {
                result = get_guard_context();
                value_13 = value_12 & 0x800 | value_11 & 0x200 | value_10 & 0xC0 | value_12 & 0x7FFFF000u;
                mm_clflush((char *)0x38500LL + value_13 + result);
                if (long_1fbc98)
                    result = ((long (*)())long_1fbc98)(value_13 + result + 230656);
                value_9 += 4;
                value_12 += 256;
                value_11 += 128;
                value_10 += 64;
            } while (value_9 < 0x3C);
            mm_mfence();
        }
    }
    return result;
}

// Probably: decodes a tag in the text and returns a cached picture for it.
char find_text_tag_picture(uint64 *pointer_1, float *pointer_2) {
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int64 value_1, value_2, ii, value_7, value_9, jj, value_11, value_13, j, value_16, value_20, value_22, value_24, k;
    int64 value_25, value_29, value_32, value_33, value_34, guard_context, value_41, value_42, value_44, value_45, value_46;
    int utf8_codepoint, memcmp_2, value_3, value_4, i, value_6, value_8, value_12, value_15, value_17, utf8_codepoint_3, value_21, value_23,
        value_26;
    int value_28, m, value_30, value_37, value_38, n, value_39, value_43;
    char utf8_codepoint_2;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9;
    int value_5, value_10, value_14;
    uint64 value_18;
    bool value_19, value_27;
    uint8 builtin_font_pixel;
    uint32 value_31, value_36, value_40;
    int16 value_35;
    uint8 *pointer_3;
    char *text_1;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    float *pointer_6;
    uint8 buffer_1[48];
    float *pointer_7;
    uint64 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    char *text_7;

    pointer_7 = pointer_2;
    pointer_3 = (uint8 *)*pointer_1;
    amount_1 = 0.0;
    value_1 = 0;
    while (1) {
        *(float *)&value_46 = amount_1;
        pointer_10 = pointer_3;
        pointer_9 = pointer_3;
        utf8_codepoint = next_utf8_codepoint(&pointer_9);
        if (utf8_codepoint < 0)
            break;
        utf8_codepoint_2 = utf8_codepoint;
        get_builtin_glyph_metrics(&amount_5, utf8_codepoint);
        amount_2 = *(float *)&value_46;
        amount_3 = amount_5 + *(float *)&value_46;
        if ((float)((float)((float)(amount_5 + *(float *)&value_46) + *(float *)&int_16c7a8) + *(float *)&int_16c738) >
            *(float *)&overlay_int_16c630)
            goto LABEL_7;
        buffer_1[value_1++] = utf8_codepoint_2;
        pointer_3 = pointer_9;
        amount_1 = amount_3;
        if (value_1 == 48) {
            amount_6 = amount_3;
            pointer_10 = pointer_9;
            LOW32(value_1) = 48;
            goto LABEL_9;
        }
    }
    amount_2 = *(float *)&value_46;
LABEL_7:
    if (!(uint32)value_1)
        return 0;
    amount_6 = amount_2;
LABEL_9:
    if (!is_inside_guarded_call())
        return 0;
    pointer_8 = pointer_1;
    value_2 = 0;
    amount_4 = amount_6;
    do {
        if (*(uint32 *)((char *)&overlay_data_47a790 + value_2 + 48) == (uint32)value_1) {
            memcmp_2 = memcmp();
            amount_4 = amount_6;
            if (!memcmp_2) {
                vector_1 = (Vec128)(uint32)int_16c7a8;
                vector_1.m128_f32[0] = (float)((float)(*(float *)&int_16c7a8 + amount_6) * *(float *)&int_16c9ec) / *(float *)&int_16c658;
                text_1 = (char *)&overlay_data_47a790 + value_2;
            LABEL_121:
                *((uint64 *)text_1 + 8) = overlay_long_47a780;
                vector_3 = AS(Vec128, 0);
                vector_3.m128_f32[0] = (float)*((int *)text_1 + 13);
                vector_4 = AS(Vec128, 0);
                vector_4.m128_f32[0] = (float)(32 * *((uint32 *)text_1 + 14) + 364);
                pointer_6 = pointer_7;
                *pointer_7 = amount_4;
                vector_5 = (Vec128)(uint32)int_16c700;
                vector_5.m128_f32[0] = *(float *)&int_16c700 + vector_4.m128_f32[0];
                vector_4.m128_f32[0] = vector_4.m128_f32[0] + *(float *)&int_16c9ec;
                vector_6 = mm_unpacklo_ps(vector_1, vector_4);
                vector_7 = (Vec128)overlay_block_16bb40;
                vector_7.m128_f32[0] = vector_3.m128_f32[0];
                vector_8 = mm_mul_ps(mm_movelh_ps(mm_unpacklo_ps(vector_3, vector_5), mm_add_ps(vector_7, vector_6)), (Vec128)block_16c160);
                AT(uint64, pointer_6, 1) = overlay_long_16b4a0;
                AT(Vec128, pointer_6, 3) = vector_8;
                *pointer_8 = pointer_10;
                return 1;
            }
        }
        value_2 += 72;
    } while (value_2 != 4320);
    vector_2 = (Vec128)(uint32)int_16c7a8;
    vector_2.m128_f32[0] = (float)((float)(*(float *)&int_16c7a8 + amount_4) * *(float *)&int_16c9ec) / *(float *)&int_16c658;
    value_3 = (int)vector_2.m128_f32[0];
    value_4 = (int)vector_2.m128_f32[0] + 10;
    if ((int)vector_2.m128_f32[0] + 7 >= 0)
        value_4 = (int)vector_2.m128_f32[0] + 7;
    value_5 = value_4 & 0xFFFFFFFC;
    for (i = 0; i != 4; ++i) {
        if (value_3 <= 508) {
            value_9 = 60;
            while (1) {
                if (*(uint32 *)((char *)&overlay_data_47a790 + value_9 - 12)) {
                    if (*(uint32 *)((char *)&overlay_data_47a790 + value_9 - 4) == i) {
                        value_10 = *(uint32 *)((char *)&overlay_data_47a790 + value_9 - 8);
                        if (value_10 < value_5 && !((*(uint32 *)((char *)&overlay_data_47a790 + value_9) + value_10 < 0) ^
                                                        __OFADD__(*(uint32 *)((char *)&overlay_data_47a790 + value_9), value_10) |
                                                    (*(uint32 *)((char *)&overlay_data_47a790 + value_9) + value_10 == 0))) {
                            break;
                        }
                    }
                }
                value_9 += 72;
                if (value_9 == 4380) {
                    value_6 = 0;
                LABEL_66:
                    for (j = 0; j != 4320; j += 72) {
                        if (*(uint32 *)((char *)&overlay_data_47a790 + j + 48)) {
                            if (*(uint32 *)((char *)&overlay_data_47a790 + j + 56) == i) {
                                value_15 = *(uint32 *)((char *)&overlay_data_47a790 + j + 52);
                                if (value_15 < value_6 + value_5 && value_6 < *(uint32 *)((char *)&overlay_data_47a790 + j + 60) + value_15)
                                    *(uint32 *)((char *)&overlay_data_47a790 + j + 48) = 0;
                            }
                        }
                    }
                    value_16 = 0;
                    text_2 = 0;
                    do {
                        value_17 = *(uint32 *)((char *)&overlay_data_47a790 + value_16 + 48);
                        value_18 = *(uint64 *)((char *)&overlay_data_47a790 + value_16 + 64);
                        if (!value_17 || value_18 + 3 < overlay_long_47a780) {
                            if (!value_17) {
                                text_2 = (char *)&overlay_data_47a790 + value_16;
                                goto LABEL_85;
                            }
                            if (!text_2 || value_18 < *((uint64 *)text_2 + 8))
                                text_2 = (char *)&overlay_data_47a790 + value_16;
                        }
                        value_16 += 72;
                    } while (value_16 != 4320);
                    if (!text_2)
                        goto LABEL_83;
                LABEL_85:
                    vector_9 = vector_2;
                    *((uint32 *)text_2 + 13) = value_6;
                    *((uint32 *)text_2 + 14) = i;
                    *((uint32 *)text_2 + 15) = value_5;
                    memcpy_import();
                    *((uint32 *)text_2 + 12) = value_1;
                    value_46 = 0;
                    memset();
                    value_19 = *((uint32 *)text_2 + 12) <= 0;
                    text_7 = text_2;
                    if (!value_19) {
                        value_20 = 0;
                        value_45 = 0;
                        do {
                            value_44 = value_20;
                            utf8_codepoint_3 = (uint8)text_2[value_20];
                            get_builtin_glyph_metrics(&amount_5, utf8_codepoint_3);
                            if (utf8_codepoint_3) {
                                value_21 = value_45 + 95;
                                if ((int)value_45 + 32 >= 0)
                                    value_21 = value_45 + 32;
                                value_22 = value_21 >> 6;
                                value_23 = value_43;
                                value_24 = 384 - value_22;
                                text_3 = (char *)&overlay_data_47b880 + value_22 + 1536;
                                for (k = 0; k != 40; ++k) {
                                    if (value_23 > 0 && (int)value_45 <= 24543) {
                                        value_25 = 0;
                                        do {
                                            builtin_font_pixel = get_builtin_font_pixel(utf8_codepoint_3, value_25, k);
                                            if (builtin_font_pixel > (uint8)text_3[value_25])
                                                text_3[value_25] = builtin_font_pixel;
                                            ++value_25;
                                            value_23 = value_43;
                                        } while (value_25 < value_43 && value_25 < value_24);
                                    }
                                    text_3 += 384;
                                }
                            }
                            value_45 = (uint32)((int)(float)(amount_5 * *(float *)&int_16c540) + value_45);
                            value_20 = value_44 + 1;
                            text_2 = text_7;
                        } while (value_44 + 1 < *((int *)text_7 + 12));
                    }
                    value_26 = *((uint32 *)text_2 + 15);
                    do {
                        if (value_26 > 0) {
                            value_28 = value_46 + 364;
                            for (m = 0; m < value_26; m += 4) {
                                value_29 = 0;
                                value_30 = value_46;
                                do {
                                    value_36 = m | value_29 & 3;
                                    if (value_36 <= 0xFF) {
                                        value_31 = value_30 | ((uint32)value_29 >> 2);
                                        value_32 = (3 * value_36) >> 1;
                                        text_4 = (char *)&overlay_data_47b880 + 384 * ((3 * value_31) >> 1);
                                        value_33 = (3 * value_36 + 1) >> 1;
                                        value_34 = (3 * value_36 + 2) >> 1;
                                        text_5 = (char *)&overlay_data_47b880 + 384 * ((3 * value_31 + 1) >> 1);
                                        text_6 = (char *)&overlay_data_47b880 + 384 * ((3 * value_31 + 2) >> 1);
                                        value_35 = (uint16)((uint8)text_4[value_32] + (uint8)text_4[value_33] + (uint8)text_4[value_34] +
                                                            (uint8)text_5[value_32] + (uint8)text_5[value_33] + (uint8)text_5[value_34] +
                                                            (uint8)text_6[value_32] + (uint8)text_6[value_33] + (uint8)text_6[value_34]) /
                                                   9u;
                                    } else {
                                        LOW8(value_35) = 0;
                                    }
                                    *((uint8 *)&amount_5 + value_29++) = value_35;
                                } while (value_29 != 16);
                                compress_alpha_block((uint32)(m + *((uint32 *)text_2 + 13)),
                                                     (uint32)(value_28 + 32 * *((uint32 *)text_2 + 14)), (uint8 *)&amount_5);
                                value_26 = *((uint32 *)text_2 + 15);
                            }
                        }
                        value_27 = (uint32)value_46 < 0x1C;
                        value_46 = (uint32)(value_46 + 4);
                    } while (value_27);
                    value_37 = *((uint32 *)text_2 + 13);
                    value_44 = (uint32)(32 * *((uint32 *)text_2 + 14) + 364);
                    value_45 = 0;
                    do {
                        if (value_26 > 0) {
                            LOW32(value_46) = ((uint32)(value_45 + value_44) >> 3) & 0xFFFF8;
                            value_38 = (32 * (((uint8)value_45 + (uint8)value_44) & 0x20)) |
                                       (16 * (((uint8)value_45 + (uint8)value_44) & 0x10) + 4 * ((value_45 + value_44) & 0xC));
                            for (n = 0; n < value_26; n += 4) {
                                guard_context = get_guard_context();
                                value_39 = value_37 + n + 3;
                                if (value_37 + n >= 0)
                                    value_39 = value_37 + n;
                                value_40 = value_39 >> 2;
                                value_41 = value_38 | ((uint8)(value_40 & 4) << 7);
                                value_42 = ((value_40 & 8) << 8) | (uint32)value_41 | (uint8)((uint8)value_40 << 6) |
                                           (((uint32)value_46 + (value_40 >> 4)) << 12);
                                mm_clflush((const void *)(guard_context + value_42));
                                if (long_1fbc98)
                                    long_1fbc98(value_42 + guard_context, value_41);
                            }
                        }
                        value_27 = (uint32)value_45 < 0x1C;
                        value_45 = (uint32)(value_45 + 4);
                    } while (value_27);
                    mm_mfence();
                    ++overlay_long_47b870;
                    amount_4 = amount_6;
                    vector_1 = vector_9;
                    text_1 = text_7;
                    goto LABEL_121;
                }
            }
        }
        pointer_4 = &overlay_data_47a790;
        for (ii = 0; ii != 4320; ii += 72) {
            if (pointer_4[12]) {
                if (pointer_4[14] == i) {
                    value_6 = pointer_4[13] + pointer_4[15];
                    if (value_6 + value_5 <= 512) {
                        value_7 = 60;
                        while (1) {
                            if (*(uint32 *)((char *)&overlay_data_47a790 + value_7 - 12)) {
                                if (*(uint32 *)((char *)&overlay_data_47a790 + value_7 - 4) == i) {
                                    value_8 = *(uint32 *)((char *)&overlay_data_47a790 + value_7 - 8);
                                    if (value_8 < value_6 + value_5 &&
                                        *(uint32 *)((char *)&overlay_data_47a790 + value_7) + value_8 > value_6)
                                        break;
                                }
                            }
                            value_7 += 72;
                            if (value_7 == 4380)
                                goto LABEL_66;
                        }
                    }
                }
            }
            pointer_4 = (uint32 *)((char *)&overlay_data_47a790 + ii + 72);
        }
    }
    for (i = 0; i != 4; ++i) {
        if (value_3 <= 508) {
            value_13 = 64;
            while (1) {
                if (*(uint32 *)((char *)&overlay_data_47a790 + value_13 - 16)) {
                    if (*(uint32 *)((char *)&overlay_data_47a790 + value_13 - 8) == i) {
                        value_14 = *(uint32 *)((char *)&overlay_data_47a790 + value_13 - 12);
                        if (value_14 < value_5 &&
                            !((*(uint32 *)((char *)&overlay_data_47a790 + value_13 - 4) + value_14 < 0) ^
                                  __OFADD__(*(uint32 *)((char *)&overlay_data_47a790 + value_13 - 4), value_14) |
                              (*(uint32 *)((char *)&overlay_data_47a790 + value_13 - 4) + value_14 == 0)) &&
                            *(uint64 *)((char *)&overlay_data_47a790 + value_13) + 3LL >= (uint64)overlay_long_47a780) {
                            break;
                        }
                    }
                }
                value_13 += 72;
                value_6 = 0;
                if (value_13 == 4384)
                    goto LABEL_66;
            }
        }
        pointer_5 = &overlay_data_47a790;
        for (jj = 0; jj != 4320; jj += 72) {
            if (pointer_5[12]) {
                if (pointer_5[14] == i) {
                    value_6 = pointer_5[13] + pointer_5[15];
                    if (value_6 + value_5 <= 512) {
                        value_11 = 64;
                        while (1) {
                            if (*(uint32 *)((char *)&overlay_data_47a790 + value_11 - 16)) {
                                if (*(uint32 *)((char *)&overlay_data_47a790 + value_11 - 8) == i) {
                                    value_12 = *(uint32 *)((char *)&overlay_data_47a790 + value_11 - 12);
                                    if (value_12 < value_6 + value_5 &&
                                        *(uint32 *)((char *)&overlay_data_47a790 + value_11 - 4) + value_12 > value_6 &&
                                        *(uint64 *)((char *)&overlay_data_47a790 + value_11) + 3LL >= (uint64)overlay_long_47a780) {
                                        break;
                                    }
                                }
                            }
                            value_11 += 72;
                            if (value_11 == 4384)
                                goto LABEL_66;
                        }
                    }
                }
            }
            pointer_5 = (uint32 *)((char *)&overlay_data_47a790 + jj + 72);
        }
    }
LABEL_83:
    ++overlay_long_47b878;
    return 0;
}

// Probably: counts UTF-8 characters of a tag in limited chunks.
int64 count_tag_characters(int64 arg_1) {
    uint32 value_1;
    float amount_1, amount_2;
    int64 value_2;
    int utf8_codepoint;
    float buffer_1[7];
    uint8 *pointer_1;

    value_1 = 0;
LABEL_4:
    amount_1 = 0.0;
    value_2 = 0;
    while (1) {
        amount_2 = amount_1;
        pointer_1 = (uint8 *)arg_1;
        utf8_codepoint = next_utf8_codepoint(&pointer_1);
        if (utf8_codepoint < 0)
            break;
        get_builtin_glyph_metrics(buffer_1, utf8_codepoint);
        amount_1 = amount_2 + buffer_1[0];
        if ((float)((float)((float)(amount_2 + buffer_1[0]) + *(float *)&int_16c7a8) + *(float *)&int_16c738) >
            *(float *)&overlay_int_16c630)
            break;
        ++value_2;
        arg_1 = (int64)pointer_1;
        if (value_2 == 48) {
        LABEL_3:
            ++value_1;
            goto LABEL_4;
        }
    }
    if ((int)value_2 > 0)
        goto LABEL_3;
    return value_1;
}

// Probably: computes color or position values for a bar from two limits.
vec_f4 compute_gradient_band(int arg_1, vec_f4 vector_1_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1;
    bool value_2;
    Vec128 vector_2, vector_3;
    int128 wide_1;

    value_1 = 0;
    value_2 = vector_1.m128_f32[0] > amount_1;
    if (vector_1.m128_f32[0] > amount_1) {
        vector_2 = (Vec128)(uint32)int_16c594;
        vector_2.m128_f32[0] = *(float *)&int_16c594 - vector_1.m128_f32[0];
        vector_1 = vector_2;
    }
    vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c8a0) + *(float *)&int_16c700;
    LOW8(value_1) = value_2;
    vector_3 = AS(Vec128, 0);
    vector_3.m128_f32[0] = (float)((16 * value_1) | (32 * arg_1));
    if (arg_1) {
        vector_3.m128_f32[0] = vector_3.m128_f32[0] + *(float *)&int_16c7a8;
        return AS(vec_f4,
                  mm_mul_ps(mm_add_ps(mm_unpacklo_ps(vector_3, vector_1), (Vec128)overlay_block_16b600), (Vec128)overlay_block_16be50));
    } else {
        wide_1 = overlay_block_16c3b0;
        *(float *)&wide_1 = (float)(vector_1.m128_f32[0] + vector_3.m128_f32[0]) * *(float *)&overlay_int_16c894;
    }
    return AS(vec_f4, (Vec128)wide_1);
}

// Probably: returns a stored counter of the picture cache.
int64 get_tag_picture_counter(void) {
    return overlay_long_47b870;
}

// Clears the report picture globals.
int64 reset_guard_report_state(void) {
    int64 result;

    memset();
    result = memset();
    overlay_long_47a780 = 0;
    overlay_long_47a788 = 0;
    return result;
}

// Probably: forwards to a small memory copy routine.
int64 forward_blur_setup_copy(int64 arg_1) {
    return copy_block_for_blur(arg_1);
}

// Stores the allocate and free functions of the blur part.
int64 set_blur_allocator(int64 arg_1, int64 arg_2) {
    int64 result;

    overlay_long_480090 = arg_1;
    overlay_long_480098 = arg_2;
    store_blur_memory_functions(arg_1, arg_2);
    return result;
}

extern _UNKNOWN inside_1126b7;

// Takes one of sixteen blurred window slots unless all are used. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 create_blur_slot() {
    if (!overlay_long_480090 || overlay_byte_4800a0[0] && overlay_byte_480118 && overlay_byte_480190 && overlay_byte_480208 &&
                                    overlay_byte_480280 && overlay_byte_4802f8 && overlay_byte_480370 && overlay_byte_4803e8 &&
                                    overlay_byte_480460 && overlay_byte_4804d8 && overlay_byte_480550 && overlay_byte_4805c8 &&
                                    overlay_byte_480640 && overlay_byte_4806b8 && overlay_byte_480730 && overlay_byte_4807a8) {
        continue_at(inside_1126b7);
    }
    return init_blur_slot();
}

// Clears a new slot, marks it used and gives it a serial number. Careful: this C does not know where the
// original gets rax, rcx from; the ELF uses the exact code.
int64 init_blur_slot() {
    int64 result, value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    value_2 = 0;
    *(uint128 *)value_1 = 0;
    AT(uint128, value_1, 96) = 0;
    AT(uint128, value_1, 80) = 0;
    AT(uint128, value_1, 64) = 0;
    AT(uint128, value_1, 48) = 0;
    AT(uint128, value_1, 32) = 0;
    AT(uint128, value_1, 16) = 0;
    AT(uint64, value_1, 112) = 0;
    *(uint8 *)value_1 = 1;
    *(uint32 *)(120 * result + value_2 + 4) = ++overlay_int_480820;
    return result;
}

// Marks a slot for removal or frees it at once.
char *retire_blur_slot(uint32 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10;
    char *result;
    char *text_1;
    char *text_2;
    char *text_3;

    if (arg_1 <= 0xF) {
        value_1 = 120LL * arg_1;
        result = overlay_byte_4800a0;
        if (overlay_byte_4800a0[value_1]) {
            if (overlay_byte_4800a0[value_1 + 1]) {
                overlay_byte_4800a0[value_1 + 2] = 1;
                *(uint32 *)&overlay_byte_4800a0[value_1 + 88] = 0;
                *(uint32 *)&overlay_byte_4800a0[value_1 + 108] = 0;
            } else {
                text_1 = &overlay_byte_4800a0[value_1 + 40];
                value_2 = *(uint64 *)text_1;
                if (*(uint64 *)text_1) {
                    value_3 = 0;
                    while (value_3 < *(int *)&overlay_byte_4800a0[value_1 + 56] * (int64) * (int *)&overlay_byte_4800a0[value_1 + 60] +
                                         *(int *)&overlay_byte_4800a0[value_1 + 68]) {
                        value_4 = *(uint64 *)(value_2 + 8 * value_3);
                        if (value_4) {
                            value_5 = *(uint64 *)&overlay_byte_4800a0[value_1 + 8];
                            if (value_5 && (value_6 = (uint32)(*(uint32 *)&overlay_byte_4800a0[value_1 + 36] +
                                                               *(uint32 *)&overlay_byte_4800a0[value_1 + 24] *
                                                                   *(uint32 *)&overlay_byte_4800a0[value_1 + 28]),
                                            (int)value_6 > 0)) {
                                value_7 = 0;
                                while (*(uint64 *)(value_5 + 8 * value_7) != value_4) {
                                    if (value_6 == ++value_7)
                                        goto LABEL_7;
                                }
                            } else {
                            LABEL_7:
                                release_blur_tile(AT(uint32, value_4, 20488));
                                overlay_long_480098(value_4);
                                value_2 = *(uint64 *)text_1;
                            }
                        }
                        ++value_3;
                        if (!value_2)
                            goto LABEL_18;
                    }
                    overlay_long_480098(value_2);
                }
            LABEL_18:
                result = overlay_byte_4800a0;
                text_2 = &overlay_byte_4800a0[value_1];
                *(uint128 *)&overlay_byte_4800a0[value_1 + 56] = 0;
                *(uint128 *)text_1 = 0;
                value_8 = *(uint64 *)&overlay_byte_4800a0[value_1 + 8];
                if (value_8) {
                    text_3 = &overlay_byte_4800a0[value_1 + 24];
                    value_9 = 0;
                    while (1) {
                        result = (char *)(*(int *)text_3 * (int64) * ((int *)text_3 + 1) + *((int *)text_3 + 3));
                        if (value_9 >= (int64)result)
                            break;
                        value_10 = *(uint64 *)(value_8 + 8 * value_9);
                        if (value_10) {
                            release_blur_tile(AT(uint32, value_10, 20488));
                            result = (char *)overlay_long_480098(value_10);
                            value_8 = *((uint64 *)text_1 - 4);
                        }
                        ++value_9;
                        if (!value_8)
                            goto LABEL_25;
                    }
                    result = (char *)overlay_long_480098(value_8);
                }
            LABEL_25:
                *((uint128 *)text_2 + 6) = 0;
                *((uint128 *)text_2 + 5) = 0;
                *((uint128 *)text_2 + 4) = 0;
                *((uint128 *)text_2 + 3) = 0;
                *((uint128 *)text_2 + 2) = 0;
                *((uint128 *)text_2 + 1) = 0;
                *(uint128 *)text_2 = 0;
                *((uint64 *)text_2 + 14) = 0;
            }
        }
    }
    return result;
}

// Releases the tiles and memory of one picture grid of a slot.
int64 free_blur_pictures(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result, value_1, value_2, value_3, value_4, value_5, value_6, value_7;

    value_1 = *pointer_1;
    if (value_1) {
        value_2 = 0;
        while (1) {
            result = *((int *)pointer_1 + 4) * (int64) * ((int *)pointer_1 + 5) + *((int *)pointer_1 + 7);
            if (value_2 >= result)
                break;
            value_3 = *(uint64 *)(value_1 + 8 * value_2);
            if (value_3) {
                if (arg_1 && (result = *(uint64 *)arg_1) != 0 &&
                    (value_4 = (uint32)(AT(uint32, arg_1, 28) + AT(uint32, arg_1, 16) * AT(uint32, arg_1, 20)), (int)value_4 > 0)) {
                    value_5 = 0;
                    while (*(uint64 *)(result + 8 * value_5) != value_3) {
                        if (value_4 == ++value_5)
                            goto LABEL_13;
                    }
                } else {
                LABEL_13:
                    if (arg_2 && (result = *(uint64 *)arg_2) != 0 &&
                        (value_6 = (uint32)(AT(uint32, arg_2, 28) + AT(uint32, arg_2, 16) * AT(uint32, arg_2, 20)), (int)value_6 > 0)) {
                        value_7 = 0;
                        while (*(uint64 *)(result + 8 * value_7) != value_3) {
                            if (value_6 == ++value_7)
                                goto LABEL_3;
                        }
                    } else {
                    LABEL_3:
                        release_blur_tile(AT(uint32, value_3, 20488));
                        result = overlay_long_480098(value_3);
                        value_1 = *pointer_1;
                    }
                }
            }
            ++value_2;
            if (!value_1)
                goto LABEL_21;
        }
        result = overlay_long_480098(value_1);
    }
LABEL_21:
    *((uint128 *)pointer_1 + 1) = 0;
    *(uint128 *)pointer_1 = 0;
    return result;
}

// Gives a used slot a new serial number.
void touch_blur_slot(uint32 arg_1) {
    int64 value_1;

    if (arg_1 <= 0xF) {
        value_1 = 120LL * arg_1;
        if (overlay_byte_4800a0[value_1])
            *(uint32 *)&overlay_byte_4800a0[value_1 + 4] = ++overlay_int_480820;
    }
}

// Stores a slot's screen rectangle and opacity.
void set_blur_rectangle(uint32 arg_1, float amount_1, float amount_2, float amount_3, float amount_4, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1;
    Vec128 vector_2;
    uint32 value_2;

    if (arg_1 <= 0xF) {
        value_1 = 120LL * arg_1;
        if (overlay_byte_4800a0[value_1]) {
            if (!overlay_byte_4800a0[value_1 + 2]) {
                vector_2 = (Vec128)(uint32)int_16c594;
                vector_2.m128_f32[0] = AS(float, fminf(AS(vec_f4, *(float *)&int_16c594), AS(vec_f4, vector_1.m128_f32[0])));
                value_2 = mm_andnot_ps(mm_cmplt_ss(vector_1, (Vec128)0LL), vector_2).m128_u32[0];
                *(float *)&overlay_byte_4800a0[value_1 + 92] = amount_1;
                *(float *)&overlay_byte_4800a0[value_1 + 96] = amount_2;
                *(float *)&overlay_byte_4800a0[value_1 + 100] = amount_3;
                *(float *)&overlay_byte_4800a0[value_1 + 104] = amount_4;
                *(uint32 *)&overlay_byte_4800a0[value_1 + 108] = value_2;
                if (*(uint64 *)&overlay_byte_4800a0[value_1 + 40]) {
                    *(uint32 *)&overlay_byte_4800a0[value_1 + 88] = value_2;
                } else {
                    *(uint32 *)&overlay_byte_4800a0[value_1 + 88] = *(uint32 *)&overlay_byte_4800a0[value_1 + 108];
                    *(uint128 *)&overlay_byte_4800a0[value_1 + 72] = *(uint128 *)&overlay_byte_4800a0[value_1 + 92];
                }
            }
        }
    }
}

// Downscales and blurs the area behind a window into tiles for a slot.
char update_blurred_window(uint32 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, void (*arg_6)(void)) {
    char result, value_50, value_53, value_103, value_106;
    int64 value_1, value_2, value_3, i, value_4, value_7, value_11, value_13, value_14, value_15, value_17, value_18, value_19, value_20;
    int64 value_21, value_22, value_23, value_24, value_26, value_27, value_30, value_31, value_33, value_34, value_42, value_44, value_47,
        value_48;
    int64 value_49, value_55, value_59, value_62, value_63, value_64, value_66, value_67, value_68, value_74, value_75, value_77, value_80,
        value_81;
    int64 value_84, value_92, value_94, value_95, value_99, value_101, value_102, value_107, value_109, value_111, value_113, value_115,
        render_blur_tile_2, value_120;
    int64 value_121, value_123, value_124, value_125, value_126, value_127, value_128, value_129, value_130, value_131, value_132,
        value_133, value_134, value_140;
    int64 value_141, value_142, value_143, value_144, value_148, value_149, value_150, value_151, value_152, average_pixel_region_4,
        value_153, value_154, value_155, value_157;
    int64 value_161, value_164, value_165, value_166;
    int value_5, value_6, value_8, value_9, value_10, missing_blur_pages, value_35, value_36, value_37, value_38, value_39, value_40,
        value_41, value_45;
    int value_51, value_52, value_54, value_56, value_57, value_58, value_61, value_69, value_70, value_71, value_72, value_73, value_82,
        value_83;
    int value_91, value_93, value_98, value_104, value_108, value_110, value_112, value_114, free_blur_tiles, value_117, value_118,
        value_119, value_135, value_136;
    int value_137, value_138, value_139, value_145, value_146, value_147, value_158, value_159, value_162, value_163, value_167, value_168;
    int value_12;
    uint8 value_16;
    bool value_25, value_60, value_96, value_97, value_100, value_105;
    uint64 value_28, value_29, value_65, value_76, value_78, value_79, value_85, value_86, value_87, value_88, value_89, value_90,
        value_122;
    uint32 value_32, value_43, value_46, average_pixel_region_2, average_pixel_region_3, value_160;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int128 wide_1, wide_2, wide_3;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    uint8 *pointer_1;
    char *text_7;
    char *text_8;
    uint8 *pointer_2;
    void (*value_116)(void);
    int64 *pointer_3;
    uint64 buffer_1[414];
    char *text_9;
    void (*value_156)(void);
    int64 *pointer_4;
    char *text_10;
    char *text_11;
    char *text_12;

    value_167 = arg_4;
    value_168 = arg_3;
    value_155 = arg_2;
    if (arg_1 > 0xF)
        return 0;
    value_156 = arg_6;
    value_160 = arg_1;
    if (!overlay_byte_4800a0[120 * arg_1])
        return 0;
    value_157 = 120LL * arg_1;
    result = 0;
    if (arg_5 >= value_168 && value_167 > 0 && value_168 > 0) {
        if (value_155) {
            value_1 = value_157;
            if (!overlay_byte_4800a0[value_157 + 1]) {
                text_1 = &overlay_byte_4800a0[value_157];
                value_134 = value_155;
                value_135 = value_168;
                value_136 = value_167;
                value_137 = arg_5;
                text_11 = &overlay_byte_4800a0[value_157 + 1];
                *text_11 = 1;
                pointer_4 = (int64 *)&overlay_byte_4800a0[value_1 + 40];
                value_2 = *pointer_4;
                text_10 = &overlay_byte_4800a0[value_1 + 8];
                value_3 = 0;
                for (i = 0; i != 1920; i += 240) {
                    text_2 = &overlay_byte_4800a0[i];
                    if (&overlay_byte_4800a0[i] != text_1 && overlay_byte_4800a0[i])
                        value_3 = (uint32)(*(uint32 *)&text_2[32 * (*(uint64 *)&overlay_byte_4800a0[i + 40] != 0) + 32] + value_3);
                    if (text_2 + 120 != text_1 && text_2[120])
                        value_3 = (uint32)(*(uint32 *)&overlay_byte_4800a0[32 * (uint32)(*(uint64 *)&overlay_byte_4800a0[i + 160] != 0) +
                                                                           152 + i] +
                                           value_3);
                }
                value_143 = value_3;
                text_3 = (char *)pointer_4;
                if (!value_2)
                    text_3 = text_10;
                text_9 = text_3;
                *(uint64 *)&overlay_block_480868 = 0;
                text_12 = (char *)value_168;
                value_148 = value_167;
                value_129 = value_155 + 16;
                value_149 = 4LL * arg_5;
                value_132 = value_155 + 4;
                value_131 = arg_5;
                value_128 = 8LL * arg_5;
                value_4 = 0;
            LABEL_21:
                value_130 = value_4;
                value_5 = *(uint32 *)((char *)&overlay_data_1bcb80 + value_4);
                value_6 = value_168 * value_5 + 14;
                if (value_168 * value_5 + 7 >= 0)
                    value_6 = value_168 * value_5 + 7;
                value_7 = (uint32)(value_6 >> 3);
                value_138 = value_7;
                value_146 = value_5;
                value_8 = value_167 * value_5;
                value_9 = value_8 + 7;
                value_10 = value_8 + 14;
                if (value_9 >= 0)
                    value_10 = value_9;
                value_11 = (uint32)(value_10 >> 3);
                value_139 = value_11;
                value_12 = ((uint32)(((uint64)(-2113396605LL * ((int)value_7 + 125)) >> 32) + value_7 + 125) >> 31) +
                           ((int)(((uint64)(-2113396605LL * ((int)value_7 + 125)) >> 32) + value_7 + 125) >> 6);
                *(uint64 *)&wide_2 = 0;
                value_164 = value_7;
                *((uint64 *)&wide_2 + 1) = JOIN64(value_11, value_7);
                value_165 = value_11;
                LOW32(wide_3) = value_12;
                DWORD1(wide_3) = ((uint32)(((uint64)(-2113396605LL * ((int)value_11 + 125)) >> 32) + value_11 + 125) >> 31) +
                                 ((int)(((uint64)(-2113396605LL * ((int)value_11 + 125)) >> 32) + value_11 + 125) >> 6);
                *((uint64 *)&wide_3 + 1) = 0;
                value_166 = DWORD1(wide_3);
                value_13 = 0;
                value_161 = (uint32)(value_12 * DWORD1(wide_3));
                value_154 = (uint32)value_12;
                if (value_12 * DWORD1(wide_3) > 0) {
                    value_14 = (int)value_165;
                    value_152 = (uint32)(value_12 * DWORD1(wide_3));
                    average_pixel_region_4 = (int)value_164;
                    value_13 = 0;
                    value_15 = 0;
                    do {
                        value_17 = value_148 * 126LL * ((int)value_15 / value_12);
                        if ((value_14 | (uint64)value_17) >> 32)
                            value_18 = value_17 / value_14;
                        else
                            LOW32(value_18) = (uint32)value_17 / (uint32)value_165;
                        value_19 = value_148 * (126LL * ((int)value_15 / value_12) + 126);
                        value_153 = value_13;
                        if ((value_14 | (uint64)value_19) >> 32)
                            value_19 /= value_14;
                        else
                            LOW32(value_19) = (uint32)value_19 / (uint32)value_165;
                        value_16 = 0;
                        if ((int)value_18 < value_167 && (int)value_18 <= (int)value_19) {
                            value_20 = 126LL * (uint32)((int)value_15 % value_12);
                            value_21 = (uint64)text_12 * (value_20 + 126);
                            if ((average_pixel_region_4 | (uint64)value_21) >> 32)
                                value_22 = value_21 / average_pixel_region_4;
                            else
                                LOW32(value_22) = (uint32)value_21 / (uint32)value_164;
                            value_23 = (uint64)text_12 * value_20;
                            if ((average_pixel_region_4 | (uint64)value_23) >> 32)
                                value_24 = value_23 / average_pixel_region_4;
                            else
                                LOW32(value_24) = (uint32)value_23 / (uint32)value_164;
                            value_25 = (int)value_24 <= (int)value_22 && (int)value_24 < value_168;
                            value_26 = (int)value_24;
                            value_27 = (int)value_22;
                            value_18 = (int)value_18;
                            text_4 = &text_12[~(int64)(int)value_24];
                            value_22 = (int)value_22;
                            if (value_26 > (int)value_22)
                                value_22 = value_26;
                            text_5 = (char *)(value_22 - value_26);
                            if (text_4 < text_5)
                                text_5 = text_4;
                            value_28 = (uint64)(text_5 + 1);
                            value_29 = value_28 & 0xFFFFFFFFFFFFFFF8LL;
                            value_30 = value_129 + (int)value_18 * value_149 + 4 * value_26;
                            value_31 = value_155 + (int)value_18 * value_149;
                            while (1) {
                                if (value_25) {
                                    value_32 = 0;
                                    value_33 = value_26;
                                    if (value_28 < 8)
                                        goto LABEL_190;
                                    vector_1 = AS(Vec128, 0);
                                    value_34 = 0;
                                    vector_2 = AS(Vec128, 0);
                                    do {
                                        vector_1 = mm_or_si128(vector_1, mm_loadu_si128((const Vec128 *)(value_30 + 4 * value_34 - 16)));
                                        vector_2 = mm_or_si128(vector_2, mm_loadu_si128((const Vec128 *)(value_30 + 4 * value_34)));
                                        value_34 += 8;
                                    } while (value_29 != value_34);
                                    vector_3 = mm_or_si128(vector_2, vector_1);
                                    vector_4 = mm_or_si128(mm_shuffle_epi32(vector_3, 238), vector_3);
                                    value_32 = mm_cvtsi128_si32(mm_or_si128(mm_shuffle_epi32(vector_4, 85), vector_4));
                                    value_33 = value_26 + (value_28 & 0xFFFFFFFFFFFFFFF8LL);
                                    if (value_28 != value_29) {
                                    LABEL_190:
                                        do {
                                            value_32 |= *(uint32 *)(value_31 + 4 * value_33);
                                            if (value_33 >= value_27)
                                                break;
                                            ++value_33;
                                        } while (value_33 < (int64)text_12);
                                    }
                                    if (value_32 > 0xFFFFFF)
                                        break;
                                }
                                value_16 = 0;
                                if (value_18 < (int)value_19) {
                                    ++value_18;
                                    value_30 += value_149;
                                    value_31 += value_149;
                                    if (value_18 < value_148)
                                        continue;
                                }
                                goto LABEL_28;
                            }
                            value_16 = 1;
                        }
                    LABEL_28:
                        *((uint8 *)&buffer_1[338] + value_15) = value_16;
                        value_13 = value_16 + (uint32)value_153;
                        ++value_15;
                        value_12 = value_154;
                    } while (value_15 != value_152);
                    DWORD2(wide_3) = value_16 + (uint32)value_153;
                }
                if ((int)value_13 + (int)value_143 > 56)
                    start_blur_pool();
                missing_blur_pages = load_missing_blur_pages();
                value_35 = value_161;
                if ((int)value_161 > 600)
                    goto LABEL_20;
                value_36 = missing_blur_pages - value_143;
                value_37 = (missing_blur_pages - (int)value_143) / 6;
                value_38 = value_166 + 6;
                if ((int)value_166 + 3 >= 0)
                    value_38 = value_166 + 3;
                value_39 = value_38 >> 2;
                value_40 = value_12 + 6;
                if (value_12 + 3 >= 0)
                    value_40 = value_12 + 3;
                value_41 = value_40 >> 2;
                value_42 = (uint32)(value_41 * value_39);
                value_144 = value_42;
                if (value_37 <= (int)value_42)
                    value_37 = value_42;
                value_43 = value_36 / 2;
                if (value_37 >= value_36 / 2)
                    value_37 = value_36 / 2;
                value_44 = (uint32)(value_36 - value_37);
                if ((int)(5 * value_43) >= 3 * (int)value_13)
                    value_44 = value_43;
                if (*(uint64 *)text_9 && *((uint32 *)text_9 + 2) == (uint32)value_164) {
                    value_45 = value_165;
                    LOW8(value_45) = *((uint32 *)text_9 + 3) == (uint32)value_165;
                    value_163 = value_45;
                } else {
                    value_163 = 0;
                }
                value_147 = value_41;
                if ((int)value_13 <= (int)value_44) {
                LABEL_137:
                    *((uint64 *)&overlay_block_480858 + 1) += value_146 != 8;
                    *text_11 = 0;
                    text_7 = &overlay_byte_4800a0[value_157 + 2];
                    if (!*text_7) {
                        value_94 = ((long (*)())overlay_long_480090)(8LL * (value_35 + (int)value_144), overlay_byte_4800a0);
                        *(uint64 *)&wide_2 = value_94;
                        if (value_94) {
                            value_95 = value_94;
                            value_96 = 0;
                            memset();
                            *text_11 = 1;
                            text_8 = (char *)pointer_4;
                            if (!*pointer_4)
                                text_8 = text_10;
                            value_97 = *(uint64 *)text_8 == 0;
                            text_12 = text_7;
                            if (value_97) {
                                value_98 = value_161;
                            } else {
                                value_98 = value_161;
                                value_96 = *((uint32 *)text_8 + 2) == (uint32)value_164 && *((uint32 *)text_8 + 3) == (uint32)value_165;
                            }
                            value_99 = value_98;
                            value_100 = 1;
                            value_101 = 0;
                            while (value_101 < value_99) {
                                value_103 = *((uint8 *)&buffer_1[338] + value_101);
                                if (value_103) {
                                    value_104 = 0;
                                    value_105 = value_103 == 2;
                                    if (value_96)
                                        value_102 = *(uint64 *)(*(uint64 *)text_8 + 8 * value_101);
                                    else
                                        value_102 = 0;
                                    LOW8(value_104) = value_105;
                                    *(uint64 *)(value_95 + 8 * value_101) =
                                        render_blur_tile(&value_134, (int)value_101 % (int)value_154, (int)value_101 / (int)value_154,
                                                         value_104 + 1, value_102, value_156);
                                    value_95 = wide_2;
                                    value_100 = *(uint64 *)(wide_2 + 8 * value_101) != 0;
                                    value_98 = value_161;
                                }
                                ++value_101;
                                if (!value_100) {
                                    *text_11 = 0;
                                    ++*((uint64 *)&overlay_block_480868 + 1);
                                    pointer_2 = text_12;
                                    goto LABEL_185;
                                }
                            }
                            if (*(uint64 *)text_10) {
                                if (value_98 <= 0) {
                                    value_108 = 0;
                                } else {
                                    value_106 = value_98;
                                    if (value_98 == 1) {
                                        value_107 = 0;
                                        value_108 = 0;
                                    } else {
                                        value_111 = value_98 & 0x7FFFFFFE;
                                        value_107 = 0;
                                        value_108 = 0;
                                        do {
                                            value_113 = *(uint64 *)(value_95 + 8 * value_107);
                                            if (value_113)
                                                value_114 = AT(uint32, value_113, 20488) >> 31;
                                            else
                                                LOW8(value_114) = 0;
                                            value_115 = *(uint64 *)(value_95 + 8 * value_107 + 8);
                                            if (value_115)
                                                value_112 = AT(uint32, value_115, 20488) >> 31;
                                            else
                                                LOW8(value_112) = 0;
                                            value_108 += (uint8)value_112 + (uint8)value_114;
                                            value_107 += 2;
                                        } while (value_111 != value_107);
                                    }
                                    if ((value_106 & 1) != 0) {
                                        value_109 = *(uint64 *)(value_95 + 8 * value_107);
                                        if (value_109)
                                            value_110 = AT(uint32, value_109, 20488) >> 31;
                                        else
                                            value_110 = 0;
                                        value_108 += value_110;
                                    }
                                }
                                free_blur_tiles = count_free_blur_tiles(0);
                                value_116 = value_156;
                                value_117 = value_144;
                                value_118 = value_147;
                                if (value_108 > free_blur_tiles) {
                                    HIGH32(wide_3) = value_144;
                                    if ((int)value_144 > 0) {
                                        value_119 = 0;
                                        do {
                                            render_blur_tile_2 = render_blur_tile(&value_134, 4 * (value_119 % value_118),
                                                                                  4 * (value_119 / value_118), 4u, 0, value_116);
                                            *(uint64 *)(value_95 + 8LL * (value_119 + (int)value_161)) = render_blur_tile_2;
                                            ++value_119;
                                        } while (value_117 != value_119);
                                    }
                                }
                            }
                            *text_11 = 0;
                            pointer_2 = text_12;
                            if (!*text_12) {
                                pointer_3 = pointer_4;
                                free_blur_pictures(pointer_4, text_10, &wide_2);
                                wide_1 = wide_2;
                                *((uint128 *)pointer_3 + 1) = wide_3;
                                *(uint128 *)pointer_3 = wide_1;
                                *(uint32 *)&overlay_byte_4800a0[value_157 + 112] = 0;
                                return 1;
                            }
                        LABEL_185:
                            free_blur_pictures((int64 *)&wide_2, text_10, pointer_4);
                            if (!*pointer_2)
                                return 0;
                            *pointer_2 = 0;
                        LABEL_147:
                            retire_blur_slot(value_160);
                        } else {
                            ++*((uint64 *)&overlay_block_480868 + 1);
                        }
                        return 0;
                    }
                LABEL_146:
                    *text_7 = 0;
                    goto LABEL_147;
                }
                value_162 = (int)(value_12 + ((uint32)(value_12 + 1) >> 31) + 1) >> 1;
                value_46 = value_162 * ((int)(value_166 + ((uint32)(value_166 + 1) >> 31) + 1) >> 1);
                if (value_46 - 1 > 0x12B)
                    goto LABEL_20;
                value_47 = value_46;
                value_159 = value_12 - 1;
                value_166 = (uint32)(value_166 - 1);
                value_48 = 0;
                LOW32(value_49) = 0;
                while (1) {
                    value_51 = 2 * ((int)value_48 % value_162 + value_12 * ((int)value_48 / value_162));
                    value_52 = value_51 / value_12;
                    value_53 = *((uint8 *)&buffer_1[338] + value_51);
                    if (value_51 % value_12 >= value_159) {
                        if (value_52 < (int)value_166)
                            value_53 += *((uint8 *)&buffer_1[338] + value_12 + value_51);
                    } else {
                        value_53 += *((uint8 *)&buffer_1[338] + value_51 + 1);
                        if (value_52 < (int)value_166) {
                            value_54 = value_12 + value_51;
                            value_53 += *((uint8 *)&buffer_1[338] + value_54);
                            value_50 = *((uint8 *)&buffer_1[338] + value_54 + 1);
                            goto LABEL_81;
                        }
                    }
                    value_50 = 0;
                LABEL_81:
                    *((uint8 *)&buffer_1[300] + value_48) = value_50 + value_53;
                    value_49 = (value_50 + value_53 != 0) + (uint32)value_49;
                    if (value_47 == ++value_48) {
                        text_6 = overlay_byte_4800a0;
                        if ((int)value_49 <= (int)value_44) {
                            value_133 = value_44;
                            value_120 = (int)value_164;
                            value_55 = 0;
                            value_153 = value_13;
                            value_151 = value_47;
                            do {
                                value_150 = value_55;
                                value_56 = (int)value_55 % value_162;
                                value_57 = (int)value_55 / value_162;
                                if (value_156)
                                    ((void (*)(int64, char *))value_156)(value_49, text_6);
                                value_58 = 2 * (value_12 * value_57 + value_56);
                                value_59 = value_150;
                                value_60 = *((uint8 *)&buffer_1[300] + value_150) < 2u;
                                value_145 = value_58;
                                if (value_60) {
                                    value_79 = 0;
                                    value_77 = value_151;
                                } else {
                                    value_61 = 126 * (value_58 / value_12);
                                    value_158 = value_61 | 1;
                                    if ((value_61 | 1) >= (int)value_165) {
                                        value_66 = 0;
                                        value_78 = 0;
                                        value_77 = value_151;
                                    } else {
                                        value_124 = (uint32)(126 * (value_58 % value_12));
                                        value_62 = (int)value_124;
                                        value_63 = value_61;
                                        value_64 = (int)value_124 + 249;
                                        value_127 = value_61 + 249;
                                        value_141 = value_132 + value_131 * (4LL * value_61 + 4) + 4LL * (int)value_124;
                                        value_142 = value_132 + value_61 * value_149 + 4LL * (int)value_124;
                                        value_65 = 1;
                                        value_66 = 0;
                                        value_67 = 0;
                                        value_125 = (int)value_124;
                                        value_126 = value_64;
                                        do {
                                            value_140 = value_63;
                                            value_68 = 0;
                                            do {
                                                if (value_62 + value_68 + 1 >= value_120)
                                                    break;
                                                if ((uint32)value_164 == value_168) {
                                                    LOW32(value_152) = *(uint32 *)(value_142 + 4 * value_68 - 4);
                                                    average_pixel_region_4 = *(uint32 *)(value_142 + 4 * value_68);
                                                    average_pixel_region_2 = *(uint32 *)(value_141 + 4 * value_68 - 4);
                                                    average_pixel_region_3 = *(uint32 *)(value_141 + 4 * value_68);
                                                } else {
                                                    value_69 = value_124;
                                                    value_70 = value_124 + value_68;
                                                    value_121 = value_66;
                                                    value_71 = value_140;
                                                    value_122 = value_65;
                                                    value_123 = value_67;
                                                    LOW32(value_152) =
                                                        average_pixel_region(&value_134, (int)value_124 + (int)value_68, value_140);
                                                    value_72 = value_69 + value_68 + 1;
                                                    average_pixel_region_4 = average_pixel_region(&value_134, value_72, value_71);
                                                    value_73 = value_158;
                                                    average_pixel_region_2 = average_pixel_region(&value_134, value_70, value_158);
                                                    average_pixel_region_3 = average_pixel_region(&value_134, value_72, value_73);
                                                    value_67 = value_123;
                                                    value_64 = value_126;
                                                    value_65 = value_122;
                                                    value_62 = value_125;
                                                    value_66 = value_121;
                                                }
                                                text_6 = (char *)BYTE1(average_pixel_region_2);
                                                value_49 = (BYTE1(average_pixel_region_4) - BYTE1(average_pixel_region_2)) *
                                                           (BYTE1(average_pixel_region_4) - (uint32)BYTE1(average_pixel_region_2));
                                                value_74 = (BYTE1(value_152) - BYTE1(average_pixel_region_3)) *
                                                               (BYTE1(value_152) - BYTE1(average_pixel_region_3)) +
                                                           (BYTE3(value_152) - HIGH8(average_pixel_region_3)) *
                                                               (BYTE3(value_152) - HIGH8(average_pixel_region_3)) +
                                                           (uint32)value_49 +
                                                           (BYTE3(average_pixel_region_4) - HIGH8(average_pixel_region_2)) *
                                                               (BYTE3(average_pixel_region_4) - HIGH8(average_pixel_region_2));
                                                value_66 += value_74;
                                                value_67 += (uint32)value_74 < 0x28;
                                                ++value_65;
                                                value_75 = value_62 + value_68 + 2;
                                                value_68 += 2;
                                            } while (value_75 - 2 < value_64);
                                            if (value_140 >= value_127)
                                                break;
                                            value_63 = value_140 + 2;
                                            value_141 += value_128;
                                            value_142 += value_128;
                                            value_158 = (value_140 + 2) | 1;
                                        } while (value_158 < (int)value_165);
                                        value_76 = 32 * value_67;
                                        value_77 = value_151;
                                        if ((value_65 | value_76) >> 32)
                                            value_78 = value_76 / value_65;
                                        else
                                            value_78 = (uint32)value_76 / (uint32)value_65;
                                        value_12 = value_154;
                                        LOW32(value_13) = value_153;
                                    }
                                    value_79 = (value_78 * value_66 * value_78 * value_78) >> 10;
                                    value_59 = value_150;
                                }
                                buffer_1[value_59] = value_79;
                                if ((uint8)value_163) {
                                    value_80 = *(uint64 *)(*(uint64 *)text_9 + 8LL * value_145);
                                    value_59 = value_150;
                                    if (value_80) {
                                        if (AT(uint32, value_80, 20492) == 2)
                                            buffer_1[value_150] = value_79 >> 1;
                                    }
                                }
                                value_55 = value_59 + 1;
                            } while (value_55 != value_77);
                            value_81 = overlay_block_480868;
                            value_82 = value_133;
                            while (1) {
                                value_83 = -1;
                                value_84 = 0;
                                do {
                                    value_85 = *((uint8 *)&buffer_1[300] + value_84);
                                    if (value_85 >= 2) {
                                        if (value_83 < 0)
                                            goto LABEL_118;
                                        value_86 = buffer_1[value_84];
                                        value_87 = (uint32)(value_85 - 1);
                                        if (HIGH32(value_86))
                                            value_88 = buffer_1[value_84] / value_87;
                                        else
                                            value_88 = (uint32)value_86 / (uint32)value_87;
                                        value_89 = buffer_1[value_83];
                                        value_90 = (uint32) * ((uint8 *)&buffer_1[300] + (uint32)value_83) - 1;
                                        if (HIGH32(value_89)) {
                                            if (value_88 < value_89 / value_90)
                                                goto LABEL_118;
                                        } else if (value_88 < (uint32)value_89 / (uint32)value_90) {
                                        LABEL_118:
                                            value_83 = value_84;
                                        }
                                    }
                                    ++value_84;
                                } while (value_77 != value_84);
                                if (value_83 < 0) {
                                    DWORD2(wide_3) = value_13;
                                    break;
                                }
                                value_91 = 2 * (value_83 % value_162 + value_12 * (value_83 / value_162));
                                value_92 = value_91;
                                if (value_91 % value_12 >= value_159) {
                                    if (2 * (value_83 % value_162 + value_12 * (value_83 / value_162)) / value_12 < (int)value_166) {
                                        pointer_1 = (char *)&buffer_1[338] + value_12 + value_91;
                                    LABEL_115:
                                        *pointer_1 = 0;
                                    }
                                } else {
                                    *((uint8 *)&buffer_1[338] + value_91 + 1) = 0;
                                    if (value_91 / value_12 < (int)value_166) {
                                        value_93 = value_12 + value_91;
                                        *((uint8 *)&buffer_1[338] + value_93) = 0;
                                        pointer_1 = (char *)&buffer_1[338] + value_93 + 1;
                                        goto LABEL_115;
                                    }
                                }
                                *((uint8 *)&buffer_1[338] + value_92) = 2;
                                LOW32(value_13) = value_13 - *((uint8 *)&buffer_1[300] + (uint32)value_83) + 1;
                                *((uint8 *)&buffer_1[300] + (uint32)value_83) = 0;
                                *(uint64 *)&overlay_block_480868 = ++value_81;
                                if ((int)value_13 <= value_82) {
                                    DWORD2(wide_3) = value_13;
                                    value_35 = value_161;
                                    goto LABEL_137;
                                }
                            }
                        }
                    LABEL_20:
                        value_4 = value_130 + 4;
                        if (value_130 == 24) {
                            *text_11 = 0;
                            if (!overlay_byte_4800a0[value_157 + 2])
                                return 0;
                            text_7 = &overlay_byte_4800a0[value_157 + 2];
                            goto LABEL_146;
                        }
                        goto LABEL_21;
                    }
                }
            }
        }
    }
    return result;
}

// Fills one tile with blurred pixels, reusing the previous one where possible.
int64 render_blur_tile(uint32 *pointer_1, int arg_1, int arg_2, uint32 arg_3, int64 arg_4, void (*arg_5)(void)) {
    int64 value_2, value_3, value_4, value_9, value_12, value_13, value_14, value_15, value_16, value_19, value_20, value_21, value_22,
        value_23;
    int64 value_26, value_27, value_28, value_29, value_30, value_35, value_36, value_37, value_42, value_43, value_44, value_50, value_51,
        value_52;
    int64 value_53, value_54, value_55, value_56, value_57, value_58, value_63, value_64, value_65, value_66, value_68, value_69, value_70,
        value_71;
    int64 value_72;
    int value_5, value_7, value_8, value_11, value_17, value_41, value_46, value_47, value_48, value_49, value_59, value_60, value_61,
        value_62;
    int value_73;
    bool value_6;
    uint32 value_10, value_18, average_pixel_region_3, value_45, average_pixel_region_4, average_pixel_region_5, average_pixel_region_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, si128;
    uint64 value_24, value_25, value_38, value_39, value_40;
    uint128 wide_1;
    int32 value_31, value_32, value_33, value_34, average_pixel_region_2;
    int128 wide_2;
    void (*value_1)(void);
    int64 *pointer_2;
    int64 *pointer_3;
    int64 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    void (*value_67)(void);
    int64 *pointer_7;

    value_1 = arg_5;
    value_2 = arg_3;
    pointer_7 = (int64 *)pointer_1;
    value_3 = 0;
    if (arg_4 && AT(uint32, arg_4, 20492) == arg_3)
        value_3 = arg_4;
    if (arg_5)
        arg_5();
    value_57 = (uint32)(126 * arg_1);
    value_4 = (uint32)(126 * arg_2);
    value_5 = *((uint32 *)pointer_7 + 5);
    value_6 = value_5 == *((uint32 *)pointer_7 + 2);
    value_58 = value_3;
    value_67 = value_1;
    value_54 = value_2;
    value_68 = value_4;
    if (!value_6) {
        LOW8(value_5) = value_3 != 0;
        value_73 = value_5;
        value_23 = 0;
        goto LABEL_43;
    }
    value_7 = value_4 - value_2;
    value_8 = *((uint32 *)pointer_7 + 3);
    if (((uint32)value_2 << 7) + (int)value_4 - (int)value_2 < value_8)
        value_8 = ((uint32)value_2 << 7) + value_4 - value_2;
    value_9 = 0;
    if (value_7 <= 0)
        value_7 = 0;
    wide_2 = overlay_block_186790;
    si128 = mm_load_si128((const Vec128 *)&overlay_block_186780);
    if (value_7 >= value_8) {
        value_24 = 0xFDF50F87C800A667LL;
        LOW32(arg_5) = -313160499;
        wide_1 = JOIN128(4, 3);
        goto LABEL_39;
    }
    value_10 = value_57 - value_2;
    if ((int)value_57 - (int)value_2 > 0)
        value_9 = value_10;
    value_11 = value_10 + ((uint32)value_2 << 7);
    if (value_11 >= value_5)
        value_11 = value_5;
    value_12 = (uint32)(value_11 - value_9);
    value_13 = (uint32)value_7;
    value_14 = (uint32)value_8;
    vector_1 = mm_load_si128((const Vec128 *)&overlay_block_16be60);
    vector_2 = mm_load_si128((const Vec128 *)&overlay_block_16c120);
    vector_3 = AS(Vec128, 0);
    pointer_2 = pointer_7;
    LOW32(arg_5) = -313160499;
    value_63 = value_9;
    value_64 = (uint32)value_8;
    do {
        value_15 = *pointer_2 + 4 * value_13 * *((int *)pointer_2 + 4) + 4 * value_9;
        if ((int)value_12 < 8) {
            value_17 = value_12;
            if ((int)value_12 <= 0)
                goto LABEL_17;
        } else {
            vector_4 = si128;
            vector_5 = (Vec128)wide_2;
            value_16 = value_12;
            value_17 = value_12;
            do {
                vector_18 = vector_4;
                vector_19 = vector_5;
                value_18 = value_17;
                memcpy_import();
                vector_2 = mm_load_si128((const Vec128 *)&overlay_block_16c120);
                vector_1 = mm_load_si128((const Vec128 *)&overlay_block_16be60);
                vector_6 = mm_xor_si128(mm_load_si128(&vector_18), vector_16);
                vector_7 = mm_add_epi64(
                    mm_mul_epu32(vector_6, vector_2),
                    mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_6, 0x20u), vector_2), mm_mul_epu32(vector_6, vector_1)),
                                  0x20u));
                vector_4 = mm_xor_si128(mm_srli_epi64(vector_7, 0x20u), vector_7);
                vector_8 = mm_xor_si128(mm_load_si128(&vector_19), vector_17);
                vector_9 = mm_add_epi64(
                    mm_mul_epu32(vector_8, vector_2),
                    mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_8, 0x20u), vector_2), mm_mul_epu32(vector_8, vector_1)),
                                  0x20u));
                vector_5 = mm_xor_si128(mm_srli_epi64(vector_9, 0x20u), vector_9);
                value_17 = value_18 - 8;
                value_15 += 32;
            } while (value_18 > 0xF);
            si128 = vector_4;
            wide_2 = (int128)AS(long, vector_5);
            pointer_2 = pointer_7;
            LOW32(arg_5) = -313160499;
            value_9 = value_63;
            value_12 = value_16;
            value_14 = value_64;
            vector_3 = AS(Vec128, 0);
            if (value_17 <= 0)
                goto LABEL_17;
        }
        value_19 = (uint32)value_17;
        if ((uint32)value_17 < 4) {
            value_20 = 0;
        } else {
            value_20 = 0;
            if ((uint64)(value_19 - 5) >= 0xFFFFFFFFFFFFFFFCLL) {
                value_20 = value_19 & 4;
                vector_10 = mm_load_si128(&si128);
                vector_11 = mm_load_si128((const Vec128 *)&wide_2);
                value_21 = 0;
                do {
                    vector_12 =
                        mm_xor_si128(mm_unpacklo_epi32(mm_loadl_epi64((const Vec128 *)(value_15 + 4 * value_21)), vector_3), vector_10);
                    vector_13 =
                        mm_xor_si128(mm_unpacklo_epi32(mm_loadl_epi64((const Vec128 *)(value_15 + 4 * value_21 + 8)), vector_3), vector_11);
                    vector_14 = mm_add_epi64(mm_mul_epu32(vector_12, vector_2),
                                             mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_12, 0x20u), vector_2),
                                                                        mm_mul_epu32(vector_12, vector_1)),
                                                           0x20u));
                    vector_15 = mm_add_epi64(mm_mul_epu32(vector_13, vector_2),
                                             mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_13, 0x20u), vector_2),
                                                                        mm_mul_epu32(vector_13, vector_1)),
                                                           0x20u));
                    vector_10 = mm_xor_si128(mm_srli_epi64(vector_14, 0x20u), vector_14);
                    vector_11 = mm_xor_si128(mm_srli_epi64(vector_15, 0x20u), vector_15);
                    value_21 += 4;
                } while (value_20 != value_21);
                si128 = vector_10;
                wide_2 = (int128)AS(long, vector_11);
                if (value_20 == value_19)
                    goto LABEL_17;
            }
        }
        value_22 = value_20;
        if ((value_19 & 1) != 0) {
            si128.m128i_i64[0] = (0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ *(uint32 *)(value_15 + 4 * value_20))) ^
                                 ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ *(uint32 *)(value_15 + 4 * value_20))) >> 32);
            value_22 = value_20 | 1;
        }
        if (value_20 != value_19 - 1) {
            do {
                si128.m128i_i64[value_22 & 3] =
                    (0xFF51AFD7ED558CCDLL * (si128.m128i_i64[value_22 & 3] ^ *(uint32 *)(value_15 + 4 * value_22))) ^
                    ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[value_22 & 3] ^ *(uint32 *)(value_15 + 4 * value_22))) >> 32);
                si128.m128i_i64[((uint8)value_22 + 1) & 3] =
                    (0xFF51AFD7ED558CCDLL * (si128.m128i_i64[((uint8)value_22 + 1) & 3] ^ *(uint32 *)(value_15 + 4 * value_22 + 4))) ^
                    ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[((uint8)value_22 + 1) & 3] ^ *(uint32 *)(value_15 + 4 * value_22 + 4))) >>
                     32);
                value_22 += 2;
            } while (value_19 != value_22);
        }
    LABEL_17:
        ++value_13;
    } while (value_13 != value_14);
    wide_1 = wide_2;
    value_24 = 0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ si128.m128i_i64[1]);
    value_3 = value_58;
    value_1 = value_67;
    LOW32(value_2) = value_54;
    LOW32(value_4) = value_68;
LABEL_39:
    value_25 = 0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (value_24 ^ wide_1 ^ HIGH32(value_24))) ^ *((uint64 *)&wide_1 + 1) ^
                                       ((0xFF51AFD7ED558CCDLL * (value_24 ^ (uint64)wide_1 ^ HIGH32(value_24))) >> 32));
    value_23 = value_25 ^ HIGH32(value_25) | 1;
    if (!value_3) {
        value_73 = 0;
        goto LABEL_43;
    }
    LOW8(value_25) = 1;
    value_73 = value_25;
    if (AT(uint64, value_3, 0x4000) != value_23) {
    LABEL_43:
        value_53 = value_23;
        value_56 = (uint32)(4 * value_2);
        value_55 = (uint32)value_2 >> 1;
        LOW32(value_63) = (uint32)value_2 >> 2;
        value_26 = 0;
        value_27 = value_3;
        pointer_3 = pointer_7;
        while (1) {
            value_52 = value_27;
            if (value_1 && (value_26 & 0x7F) == 0)
                value_1();
            value_31 = value_57 + value_2 * (4 * (value_26 & 0x1F) - 1);
            value_32 = value_4 + value_2 * ((((uint32)value_26 >> 3) & 0x7C) - 1);
            vector_19.m128i_i64[0] = (uint32)value_32;
            value_66 = value_26;
            if ((value_31 | value_32) >= 0 && (value_33 = *((uint32 *)pointer_3 + 5), value_33 == *((uint32 *)pointer_3 + 2)) &&
                value_31 + (int)value_56 <= value_33) {
                value_34 = *((uint32 *)pointer_3 + 3);
                LOW8(arg_5) = value_32 + (int)value_56 <= value_34;
                value_35 = *((int *)pointer_3 + 4);
                value_65 = *pointer_3 + 4 * value_35 * value_32 + 4LL * value_31;
                if ((uint32)value_2 == 1) {
                    if (value_32 + (int)value_56 <= value_34) {
                        value_36 = value_65;
                        memcpy_import();
                        memcpy_import();
                        memcpy_import();
                        value_37 = value_36 + 12LL * *((int *)pointer_3 + 4);
                        memcpy_import();
                        goto LABEL_59;
                    }
                LABEL_57:
                    value_38 = 0;
                    do {
                        value_37 = value_31 + (uint32)(value_38 & 3);
                        average_pixel_region_2 = average_pixel_region(pointer_3, value_37, value_32 + ((uint32)value_38 >> 2));
                        value_32 = vector_19.m128i_i32[0];
                        si128.m128i_i32[value_38] = average_pixel_region_2;
                    } while (value_38++ <= 0xE);
                    goto LABEL_59;
                }
            } else {
                if ((uint32)value_2 == 1)
                    goto LABEL_57;
                value_35 = *((int *)pointer_3 + 4);
                LOW32(arg_5) = 0;
                value_65 = *pointer_3 + 4 * value_35 * value_32 + 4LL * value_31;
            }
            value_51 = value_55 * value_35;
            value_61 = value_31 + value_55;
            value_62 = value_32 + value_55;
            value_44 = 0;
            vector_18.m128i_i64[0] = (uint32)value_57 + (uint32)value_2 * (4 * (value_26 & 0x1F) - 1);
            value_50 = value_35;
            value_60 = (int)arg_5;
            do {
                value_48 = value_63 + value_2 * (value_44 & 3);
                value_49 = value_63 + value_2 * ((uint32)value_44 >> 2);
                if ((uint8)arg_5) {
                    pointer_5 = (uint32 *)(value_65 + 4 * value_35 * value_49 + 4LL * value_48);
                    value_45 = *pointer_5;
                    average_pixel_region_4 = pointer_5[value_55];
                    pointer_6 = &pointer_5[value_51];
                    average_pixel_region_5 = *pointer_6;
                    average_pixel_region_6 = pointer_6[value_55];
                } else {
                    value_59 = value_48 + value_31;
                    value_64 = value_44;
                    average_pixel_region_3 = average_pixel_region(pointer_3, value_48 + value_31, value_49 + value_32);
                    pointer_4 = pointer_3;
                    value_45 = average_pixel_region_3;
                    value_46 = value_61 + value_48;
                    average_pixel_region_4 = average_pixel_region(pointer_4, value_46, value_49 + value_32);
                    value_47 = value_62 + value_49;
                    average_pixel_region_5 = average_pixel_region(pointer_4, value_59, value_47);
                    average_pixel_region_6 = average_pixel_region(pointer_7, value_46, value_47);
                    value_44 = value_64;
                    LOW32(arg_5) = value_60;
                    value_35 = value_50;
                    value_32 = vector_19.m128i_i32[0];
                }
                value_37 = (average_pixel_region_4 & 0xFF00FF) + (value_45 & 0xFF00FF) + (average_pixel_region_5 & 0xFF00FF);
                si128.m128i_i32[value_44++] =
                    (((uint32)0x20002LL + (uint32)value_37 + (average_pixel_region_6 & 0xFF00FF)) >> 2) & 0xFF00FF |
                    (((((value_45 >> 8) & 0xFF00FF) + ((average_pixel_region_5 >> 8) & 0xFF00FF) +
                       ((average_pixel_region_4 >> 8) & 0xFF00FF) + ((average_pixel_region_6 >> 8) & 0xFF00FF))
                      << 6) +
                     8388736) &
                        0xFF00FF00;
                LOW32(value_2) = value_54;
                pointer_3 = pointer_7;
                value_31 = vector_18.m128i_i32[0];
            } while (value_44 != 16);
        LABEL_59:
            value_39 =
                0xFF51AFD7ED558CCDLL *
                ((0xFF51AFD7ED558CCDLL *
                  ((0xFF51AFD7ED558CCDLL *
                    ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                              ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) ^
                     wide_2 ^
                     ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                               ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) >>
                      32))) ^
                   *((uint64 *)&wide_2 + 1) ^
                   ((0xFF51AFD7ED558CCDLL *
                     ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                               ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) ^
                      (uint64)wide_2 ^
                      ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                                ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) >>
                       32))) >>
                    32))) ^
                 value_69 ^
                 ((0xFF51AFD7ED558CCDLL *
                   ((0xFF51AFD7ED558CCDLL *
                     ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                               ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) ^
                      (uint64)wide_2 ^
                      ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                                ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) >>
                       32))) ^
                    *((uint64 *)&wide_2 + 1) ^
                    ((0xFF51AFD7ED558CCDLL *
                      ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                                ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) ^
                       (uint64)wide_2 ^
                       ((0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) ^ si128.m128i_i64[1] ^
                                                 ((0xFF51AFD7ED558CCDLL * (si128.m128i_i64[0] ^ 0x9E3779B97F4A7C15LL)) >> 32))) >>
                        32))) >>
                     32))) >>
                  32));
            value_40 = 0xFF51AFD7ED558CCDLL * ((0xFF51AFD7ED558CCDLL * (value_39 ^ value_70 ^ HIGH32(value_39))) ^ value_71 ^
                                               ((0xFF51AFD7ED558CCDLL * (value_39 ^ value_70 ^ HIGH32(value_39))) >> 32));
            value_41 = (-313160499 * (value_40 ^ value_72 ^ HIGH32(value_40))) ^
                           ((0xFF51AFD7ED558CCDLL * (value_40 ^ value_72 ^ HIGH32(value_40))) >> 32) |
                       1;
            value_27 = value_52;
            if (value_52 && *(uint32 *)(value_52 + 4 * value_66 + 16392) == value_41) {
                value_1 = value_67;
                LOW32(value_4) = value_68;
                value_29 = value_66;
            } else {
                value_1 = value_67;
                LOW32(value_4) = value_68;
                if (value_52 == value_58) {
                    value_42 = ((long (*)())overlay_long_480090)(20496, value_37);
                    if (!value_42)
                        return 0;
                    value_43 = value_42;
                    if ((uint8)value_73)
                        memcpy_import();
                    else
                        memset();
                    AT(uint32, value_43, 20488) = -1;
                    AT(uint32, value_43, 20492) = value_2;
                    value_27 = value_43;
                }
                value_28 = value_66;
                *(uint32 *)(value_27 + 4 * value_66 + 16392) = value_41;
                value_29 = value_28;
                value_30 = value_27;
                encode_bc_texture_block(&si128, value_27 + 16 * value_28);
                value_27 = value_30;
                ++*((uint64 *)&overlay_block_480828 + 1);
                pointer_3 = pointer_7;
            }
            value_26 = value_29 + 1;
            if (value_26 == 1024) {
                AT(uint64, value_27, 0x4000) = value_53;
                return value_27;
            }
        }
    }
    *(uint64 *)&overlay_block_480828 = overlay_block_480828 + 1;
    return value_3;
}

// Tells whether a slot has a finished picture to show.
bool is_blur_slot_ready(uint32 arg_1) {
    int64 value_1;
    bool result;

    result = arg_1 <= 0xF && (value_1 = 120LL * arg_1, overlay_byte_4800a0[value_1]) && *(uint64 *)&overlay_byte_4800a0[value_1 + 40] != 0;
    return result;
}

// Each frame draws all blurred window slots and retires old pictures. Careful: this C does not know where the
// original gets edx from; the ELF uses the exact code.
char draw_blurred_windows(void (*pointer_1)(int64, uint64, uint64, float, float, float, double, double, double)) {
    int64 value_1, value_2, i, j, value_3, value_4, value_5, value_7, k, value_8, value_9, value_10, value_11, value_13;
    int64 m, value_14, value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, kk, value_23, ii, value_25;
    int64 value_26, value_27, value_29, value_30, value_31, value_34, value_39, value_40, value_47, value_48, blur_tile_picture, value_52,
        value_55, n;
    int64 jj, value_58, value_59, value_60, value_61, value_62, value_63;
    int value_6, value_12, value_24, value_28, value_32, value_33, value_35, value_36, value_37, value_41, value_42, value_43, value_44,
        value_45;
    int value_46, value_54, value_56, blur_page_size, value_57, blur_tile, blur_tile_2, blur_tile_3, blur_tile_4, value_65, value_66,
        value_67, value_68;
    char blur_tiles, blur_tiles_2;
    bool value_38;
    float amount_1, amount_2, amount_3, amount_6, amount_7;
    uint32 value_49, value_51;
    Vec128 vector_1, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;
    int value_50, value_53;
    Vec128 si128, vector_2, vector_3, vector_4, vector_12;
    double amount_4, amount_5;
    int128 wide_1;
    int128 *pointer_2;
    char *text_1;
    char *text_2;
    float *pointer_3;
    void (*value_64)(int64, uint64, uint64, float, float, float, double, double, double);
    float *pointer_4;
    char *text_3;

    // Never set in the original either: leftovers of the registers.
    value_51 = 0;
    value_64 = pointer_1;
    LOW8(value_1) = is_game_texture_overlay_active();
    if ((uint8)value_1)
        return value_1;
    value_2 = 0;
    while ((!overlay_byte_4800a0[value_2] ||
            !*(uint32 *)&overlay_byte_4800a0[value_2 + 32] && !*(uint32 *)&overlay_byte_4800a0[value_2 + 64]) &&
           (!overlay_byte_4800a0[value_2 + 120] ||
            !*(uint32 *)&overlay_byte_4800a0[value_2 + 152] && !*(uint32 *)&overlay_byte_4800a0[value_2 + 184])) {
        value_2 += 240;
        if (value_2 == 1920) {
        LABEL_17:
            overlay_int_480880 = 0;
            goto LABEL_67;
        }
    }
    for (i = 108; i != 2028; i += 120) {
        if (overlay_byte_4800a0[i - 108] && (*(uint32 *)&overlay_byte_4800a0[i - 76] || *(uint32 *)&overlay_byte_4800a0[i - 44]) &&
            (*(float *)&overlay_byte_4800a0[i - 20] > 0.0 || *(float *)&overlay_byte_4800a0[i] > 0.0)) {
            goto LABEL_17;
        }
    }
    LOW32(value_1) = overlay_int_480880 + 1;
    overlay_int_480880 = value_1;
    if ((uint32)value_1 == 60) {
        for (j = 0; j != 1920; j += 120) {
            value_3 = *(uint64 *)&overlay_byte_4800a0[j + 8];
            if (value_3) {
                value_4 = (uint32)(*(uint32 *)&overlay_byte_4800a0[j + 36] +
                                   *(uint32 *)&overlay_byte_4800a0[j + 24] * *(uint32 *)&overlay_byte_4800a0[j + 28]);
                if ((int)value_4 > 0) {
                    if ((uint64)(value_4 - 1) >= 3) {
                        value_5 = 0;
                        do {
                            value_15 = *(uint64 *)(value_3 + 8 * value_5);
                            if (value_15)
                                AT(uint32, value_15, 20488) = -1;
                            value_16 = *(uint64 *)(value_3 + 8 * value_5 + 8);
                            if (value_16)
                                AT(uint32, value_16, 20488) = -1;
                            value_17 = *(uint64 *)(value_3 + 8 * value_5 + 16);
                            if (value_17)
                                AT(uint32, value_17, 20488) = -1;
                            value_18 = *(uint64 *)(value_3 + 8 * value_5 + 24);
                            if (value_18)
                                AT(uint32, value_18, 20488) = -1;
                            value_5 += 4;
                        } while ((value_4 & 0x7FFFFFFC) != value_5);
                    } else {
                        value_5 = 0;
                    }
                    value_6 = value_4 & 3;
                    if (value_6) {
                        value_7 = value_3 + 8 * value_5;
                        for (k = 0; k != value_6; ++k) {
                            value_8 = *(uint64 *)(value_7 + 8 * k);
                            if (value_8)
                                AT(uint32, value_8, 20488) = -1;
                        }
                    }
                }
            }
            value_9 = *(uint64 *)&overlay_byte_4800a0[j + 40];
            if (value_9) {
                value_10 = (uint32)(*(uint32 *)&overlay_byte_4800a0[j + 68] +
                                    *(uint32 *)&overlay_byte_4800a0[j + 56] * *(uint32 *)&overlay_byte_4800a0[j + 60]);
                if ((int)value_10 > 0) {
                    if ((uint64)(value_10 - 1) >= 3) {
                        value_11 = 0;
                        do {
                            value_19 = *(uint64 *)(value_9 + 8 * value_11);
                            if (value_19)
                                AT(uint32, value_19, 20488) = -1;
                            value_20 = *(uint64 *)(value_9 + 8 * value_11 + 8);
                            if (value_20)
                                AT(uint32, value_20, 20488) = -1;
                            value_21 = *(uint64 *)(value_9 + 8 * value_11 + 16);
                            if (value_21)
                                AT(uint32, value_21, 20488) = -1;
                            value_22 = *(uint64 *)(value_9 + 8 * value_11 + 24);
                            if (value_22)
                                AT(uint32, value_22, 20488) = -1;
                            value_11 += 4;
                        } while ((value_10 & 0x7FFFFFFC) != value_11);
                    } else {
                        value_11 = 0;
                    }
                    value_12 = value_10 & 3;
                    if (value_12) {
                        value_13 = value_9 + 8 * value_11;
                        for (m = 0; m != value_12; ++m) {
                            value_14 = *(uint64 *)(value_13 + 8 * m);
                            if (value_14)
                                AT(uint32, value_14, 20488) = -1;
                        }
                    }
                }
            }
        }
        unload_blur_pages();
        LOW32(value_1) = overlay_int_480880;
    }
    if ((int)value_1 < 60) {
    LABEL_67:
        value_23 = 0;
        while ((!overlay_byte_4800a0[value_23] ||
                !*(uint32 *)&overlay_byte_4800a0[value_23 + 32] && !*(uint32 *)&overlay_byte_4800a0[value_23 + 64]) &&
               (!overlay_byte_4800a0[value_23 + 120] ||
                !*(uint32 *)&overlay_byte_4800a0[value_23 + 152] && !*(uint32 *)&overlay_byte_4800a0[value_23 + 184])) {
            value_23 += 240;
            if (value_23 == 1920) {
                LOW8(value_1) = overlay_int_480884;
                if (overlay_int_480884 <= 59) {
                    LOW32(value_1) = overlay_int_480884 + 1;
                    overlay_int_480884 = value_1;
                    if ((uint32)value_1 == 60)
                        LOW8(value_1) = unload_blur_pages();
                }
                for (n = 0; n != 1920; n += 120) {
                    if (overlay_byte_4800a0[n] && *(uint64 *)&overlay_byte_4800a0[n + 40] && !overlay_byte_4800a0[n + 1])
                        LOW8(value_1) = advance_blur_slot_picture((int64)&overlay_byte_4800a0[n]);
                }
                return value_1;
            }
        }
        overlay_int_480884 = 0;
        LOW8(value_1) = prepare_blur_tile_pool(&value_67);
        if (!(uint8)value_1)
            return value_1;
        value_24 = value_67;
        if (value_67) {
            *(uint64 *)&overlay_block_480858 = overlay_block_480858 + 1;
            for (ii = 0; ii != 1920; ii += 120) {
                value_25 = *(uint64 *)&overlay_byte_4800a0[ii + 8];
                if (value_25) {
                    value_26 = 0;
                    do {
                        if (value_26 >= *(int *)&overlay_byte_4800a0[ii + 24] * (int64) * (int *)&overlay_byte_4800a0[ii + 28] +
                                            *(int *)&overlay_byte_4800a0[ii + 36])
                            break;
                        value_27 = *(uint64 *)(value_25 + 8 * value_26);
                        if (value_27) {
                            value_28 = AT(uint32, value_27, 20488);
                            if (value_28 >= 0) {
                                if (_bittest(&value_24, get_blur_tile_page(value_28)))
                                    write_blur_tile_pixels(AT(uint32, value_27, 20488), value_27);
                            }
                        }
                        ++value_26;
                        value_25 = *(uint64 *)&overlay_byte_4800a0[ii + 8];
                    } while (value_25);
                }
                value_29 = *(uint64 *)&overlay_byte_4800a0[ii + 40];
                if (value_29) {
                    value_30 = 0;
                    do {
                        if (value_30 >= *(int *)&overlay_byte_4800a0[ii + 56] * (int64) * (int *)&overlay_byte_4800a0[ii + 60] +
                                            *(int *)&overlay_byte_4800a0[ii + 68])
                            break;
                        value_31 = *(uint64 *)(value_29 + 8 * value_30);
                        if (value_31) {
                            value_32 = AT(uint32, value_31, 20488);
                            if (value_32 >= 0) {
                                if (_bittest(&value_24, get_blur_tile_page(value_32)))
                                    write_blur_tile_pixels(AT(uint32, value_31, 20488), value_31);
                            }
                        }
                        ++value_30;
                        value_29 = *(uint64 *)&overlay_byte_4800a0[ii + 40];
                    } while (value_29);
                }
            }
        }
        if (!overlay_byte_4800a1 && !overlay_long_4800c8 && !overlay_byte_480119 && !overlay_long_480140 && !overlay_byte_480191 &&
            !overlay_long_4801b8 && !overlay_byte_480209 && !overlay_long_480230 && !overlay_byte_480281 && !overlay_long_4802a8 &&
            !overlay_byte_4802f9 && !overlay_long_480320 && !overlay_byte_480371 && !overlay_long_480398 && !overlay_byte_4803e9 &&
            !overlay_long_480410 && !overlay_byte_480461 && !overlay_long_480488 && !overlay_byte_4804d9 && !overlay_long_480500 &&
            !overlay_byte_480551 && !overlay_long_480578 && !overlay_byte_4805c9 && !overlay_long_4805f0 && !overlay_byte_480641 &&
            !overlay_long_480668 && !overlay_byte_4806b9 && !overlay_long_4806e0 && !overlay_byte_480731 && !overlay_long_480758 &&
            !overlay_byte_4807a9 && !overlay_long_4807d0 &&
            overlay_int_4807c8 + overlay_int_4800c0 + overlay_int_480138 + overlay_int_4801b0 + overlay_int_480228 + overlay_int_4802a0 +
                    overlay_int_480318 + overlay_int_480390 + overlay_int_480408 + overlay_int_480480 + overlay_int_4804f8 +
                    overlay_int_480570 + overlay_int_4805e8 + overlay_int_480660 + overlay_int_480750 + overlay_int_4806d8 <=
                56) {
            for (jj = 0; jj != 1920; jj += 120) {
                value_58 = *(uint64 *)&overlay_byte_4800a0[jj + 8];
                if (value_58) {
                    value_59 = 0;
                    do {
                        if (value_59 >= *(int *)&overlay_byte_4800a0[jj + 24] * (int64) * (int *)&overlay_byte_4800a0[jj + 28] +
                                            *(int *)&overlay_byte_4800a0[jj + 36])
                            break;
                        value_60 = *(uint64 *)(value_58 + 8 * value_59);
                        if (value_60) {
                            if (AT(int, value_60, 20488) >= 112) {
                                blur_tile = claim_blur_tile(1);
                                if (blur_tile >= 0) {
                                    if ((uint32)blur_tile > 0x6F) {
                                        release_blur_tile(blur_tile);
                                    } else {
                                        blur_tile_2 = blur_tile;
                                        write_blur_tile_pixels(blur_tile, value_60);
                                        release_blur_tile(AT(uint32, value_60, 20488));
                                        AT(uint32, value_60, 20488) = blur_tile_2;
                                    }
                                }
                            }
                        }
                        ++value_59;
                        value_58 = *(uint64 *)&overlay_byte_4800a0[jj + 8];
                    } while (value_58);
                }
                value_61 = *(uint64 *)&overlay_byte_4800a0[jj + 40];
                if (value_61) {
                    value_62 = 0;
                    do {
                        if (value_62 >= *(int *)&overlay_byte_4800a0[jj + 56] * (int64) * (int *)&overlay_byte_4800a0[jj + 60] +
                                            *(int *)&overlay_byte_4800a0[jj + 68])
                            break;
                        value_63 = *(uint64 *)(value_61 + 8 * value_62);
                        if (value_63) {
                            if (AT(int, value_63, 20488) >= 112) {
                                blur_tile_4 = claim_blur_tile(1);
                                if (blur_tile_4 >= 0) {
                                    if ((uint32)blur_tile_4 < 0x70) {
                                        blur_tile_3 = blur_tile_4;
                                        write_blur_tile_pixels(blur_tile_4, value_63);
                                        release_blur_tile(AT(uint32, value_63, 20488));
                                        AT(uint32, value_63, 20488) = blur_tile_3;
                                    } else {
                                        release_blur_tile(blur_tile_4);
                                    }
                                }
                            }
                        }
                        ++value_62;
                        value_61 = *(uint64 *)&overlay_byte_4800a0[jj + 40];
                    } while (value_61);
                }
            }
        }
        wide_1 = 0;
        value_33 = -1;
        value_1 = 0;
        while (1) {
            do {
                if (overlay_byte_4800a0[120 * value_1] && !*((uint8 *)&wide_1 + value_1) &&
                    (value_33 < 0 ||
                     *(uint32 *)&overlay_byte_4800a0[120 * value_1 + 4] < *(uint32 *)&overlay_byte_4800a0[120 * value_33 + 4]))
                    value_33 = value_1;
                ++value_1;
            } while (value_1 != 16);
            if (value_33 < 0)
                return value_1;
            *((uint8 *)&wide_1 + (uint32)value_33) = 1;
            value_34 = 120LL * (uint32)value_33;
            if (*(uint64 *)&overlay_byte_4800a0[value_34 + 40]) {
                if (!overlay_byte_4800a0[value_34 + 1]) {
                    value_35 = *(uint32 *)&overlay_byte_4800a0[value_34 + 56] * *(uint32 *)&overlay_byte_4800a0[value_34 + 60];
                    if ((uint8)allocate_blur_tiles((int64 *)&overlay_byte_4800a0[value_34 + 40], 0, value_35))
                        goto LABEL_144;
                    value_36 = *(uint32 *)&overlay_byte_4800a0[value_34 + 68];
                    if (value_36) {
                        blur_tiles = allocate_blur_tiles((int64 *)&overlay_byte_4800a0[value_34 + 40], value_35,
                                                         value_36 + *(uint32 *)&overlay_byte_4800a0[value_34 + 56] *
                                                                        *(uint32 *)&overlay_byte_4800a0[value_34 + 60]);
                        pointer_2 = &overlay_block_480848;
                        if (blur_tiles)
                            break;
                    }
                    value_37 = *(uint32 *)&overlay_byte_4800a0[value_34 + 112];
                    *(uint32 *)&overlay_byte_4800a0[value_34 + 112] = value_37 + 1;
                    pointer_2 = (int128 *)((char *)&overlay_block_480848 + 8);
                    if (value_37 >= 11)
                        break;
                }
            }
        LABEL_145:
            text_1 = &overlay_byte_4800a0[value_34 + 8];
            value_38 = *(uint64 *)text_1 == 0;
            text_3 = text_1;
            if (!value_38) {
                value_39 = *(int *)&overlay_byte_4800a0[value_34 + 24];
                value_40 = value_39 * *(int *)&overlay_byte_4800a0[value_34 + 28];
                blur_tiles_2 = allocate_blur_tiles((int64 *)&overlay_byte_4800a0[value_34 + 8], 0,
                                                   (int)value_39 * *(uint32 *)&overlay_byte_4800a0[value_34 + 28]);
                text_1 = text_3;
                if (blur_tiles_2) {
                    text_2 = &overlay_byte_4800a0[value_34 + 24];
                    value_41 = *(uint32 *)text_2;
                    value_42 = *(uint32 *)&overlay_byte_4800a0[value_34 + 28];
                    value_43 = *(uint32 *)&overlay_byte_4800a0[value_34 + 36];
                    if ((int)value_40 < value_43 + *(uint32 *)text_2 * value_42) {
                        do {
                            value_48 = *(uint64 *)(*(uint64 *)text_1 + 8 * value_40);
                            if (value_48) {
                                release_blur_tile(AT(uint32, value_48, 20488));
                                overlay_long_480098(value_48);
                                text_1 = text_3;
                                *(uint64 *)(*(uint64 *)text_3 + 8 * value_40) = 0;
                                value_41 = *(uint32 *)text_2;
                                value_42 = *(uint32 *)&overlay_byte_4800a0[value_34 + 28];
                                value_43 = *(uint32 *)&overlay_byte_4800a0[value_34 + 36];
                            }
                            ++value_40;
                        } while (value_40 < value_43 + value_42 * value_41);
                    }
                    *(uint32 *)&overlay_byte_4800a0[value_34 + 36] = 0;
                }
            }
            value_1 = 0;
            value_33 = -1;
            value_68 = (int)(float)((float)(*(float *)&overlay_byte_4800a0[value_34 + 88] * *(float *)&int_16c898) + *(float *)&int_16c700);
            if ((uint8)value_68) {
                value_1 = 0;
                if (*(uint64 *)text_1) {
                    value_44 = *(uint32 *)&overlay_byte_4800a0[value_34 + 24];
                    value_45 = *(uint32 *)&overlay_byte_4800a0[value_34 + 28];
                    value_46 = value_44 * value_45;
                    value_1 = 0;
                    if (value_44 * value_45 > 0) {
                        pointer_4 = (float *)&overlay_byte_4800a0[value_34 + 72];
                        amount_1 = (float)*(int *)&overlay_byte_4800a0[value_34 + 20];
                        amount_6 = *(float *)&overlay_byte_4800a0[value_34 + 80] / (float)*(int *)&overlay_byte_4800a0[value_34 + 16];
                        amount_7 = *(float *)&overlay_byte_4800a0[value_34 + 84] / amount_1;
                        value_47 = 0;
                        do {
                            value_52 = *(uint64 *)(*(uint64 *)text_1 + 8 * value_47);
                            if (value_52) {
                                value_53 = (int)value_47 / value_44;
                                value_54 = AT(uint32, value_52, 20488);
                                value_55 = *(uint64 *)(*(uint64 *)text_1 + 8 * value_47);
                                if (value_54 >= 0)
                                    goto LABEL_163;
                                if (*((uint32 *)pointer_4 - 9)) {
                                    value_57 = value_44 + 6;
                                    if (value_44 + 3 >= 0)
                                        value_57 = value_44 + 3;
                                    value_55 = *(uint64 *)(*(uint64 *)text_1 + 8LL * (int)(value_53 / 4 * (value_57 >> 2) + value_46 +
                                                                                           ((uint32)((int)value_47 % value_44) >> 2)));
                                    if (value_55) {
                                        value_54 = AT(uint32, value_55, 20488);
                                        if (value_54 >= 0) {
                                        LABEL_163:
                                            vector_12.m128i_i32[0] = (int)value_47 % value_44;
                                            value_56 = AT(uint32, value_52, 20492);
                                            vector_9 = AS(Vec128, 0);
                                            vector_9.m128_f32[0] = (float)AT(int, value_55, 20492);
                                            vector_10 = vector_9;
                                            vector_11 = (Vec128) * ((uint64 *)pointer_4 - 7);
                                            get_blur_tile_position(value_54, &value_65, &value_66);
                                            blur_page_size = get_blur_page_size(AT(uint32, value_55, 20488));
                                            vector_1 = AS(Vec128, 0);
                                            vector_1.m128_f32[0] = (float)(value_65 + 1);
                                            if (value_55 == value_52) {
                                                amount_3 = 0.0;
                                                value_49 = vector_12.m128i_i32[0];
                                            } else {
                                                value_49 = vector_12.m128i_i32[0];
                                                amount_2 = (float)AT(int, value_55, 20492);
                                                vector_1.m128_f32[0] =
                                                    vector_1.m128_f32[0] + (float)((float)(126 * (vector_12.m128i_i8[0] & 3)) / amount_2);
                                                value_50 = value_53 + 3;
                                                if (value_53 >= 0)
                                                    value_50 = value_53;
                                                amount_3 = (float)(int)(126 * (value_53 - (value_50 & 0xFFFFFFFC))) / amount_2;
                                            }
                                            si128 = mm_load_si128((const Vec128 *)&overlay_block_16c530);
                                            vector_12 = mm_unpacklo_epi32(
                                                mm_shuffle_epi32(mm_mul_epu32(mm_cvtsi32_si128(value_49), si128), 232),
                                                mm_shuffle_epi32(mm_mul_epu32(mm_shuffle_epi32(mm_cvtsi32_si128(value_53), 0), si128),
                                                                 232));
                                            vector_2 = mm_sub_epi32(mm_load_si128((const Vec128 *)&vector_11), vector_12);
                                            vector_3 = mm_shuffle_epi32(mm_cvtsi32_si128(126 * value_56), 80);
                                            vector_4 = mm_cmpgt_epi32(vector_3, vector_2);
                                            vector_11 = mm_cvtepi32_ps(
                                                mm_or_si128(mm_andnot_si128(vector_4, vector_3), mm_and_si128(vector_2, vector_4)));
                                            vector_5 = AS(Vec128, 0);
                                            vector_5.m128_f32[0] = (float)blur_page_size;
                                            vector_6 = AS(Vec128, 0);
                                            vector_6.m128_f32[0] = (float)(value_66 + 1) + amount_3;
                                            vector_7 = mm_unpacklo_ps(vector_1, vector_6);
                                            vector_8 = mm_shuffle_ps(vector_5, vector_5, 0);
                                            *(uint64 *)&amount_5 = mm_div_ps(vector_7, vector_8).m128_u64[0];
                                            vector_10 =
                                                mm_div_ps(mm_add_ps(mm_div_ps(vector_11, mm_shuffle_ps(vector_10, vector_10, 0)), vector_7),
                                                          vector_8);
                                            blur_tile_picture = get_blur_tile_picture(AT(uint32, value_55, 20488));
                                            pointer_3 = pointer_4;
                                            *(uint64 *)&amount_4 = mm_shuffle_ps(vector_11, vector_11, 85).m128_u64[0];
                                            *(float *)&amount_4 = *(float *)&amount_4 * amount_7;
                                            value_64(blur_tile_picture, value_51, (uint8)value_68,
                                                     (float)(mm_cvtepi32_ps(vector_12).m128_f32[0] * amount_6) + *pointer_4,
                                                     (float)(mm_cvtepi32_ps(mm_shuffle_epi32(vector_12, 85)).m128_f32[0] * amount_7) +
                                                         pointer_4[1],
                                                     amount_6 * vector_11.m128_f32[0], amount_4, amount_5, *(double *)vector_10.m128_u64);
                                            value_44 = *((uint32 *)pointer_3 - 12);
                                            value_45 = *((uint32 *)pointer_3 - 11);
                                            text_1 = text_3;
                                        }
                                    }
                                }
                            }
                            ++value_47;
                            value_46 = value_45 * value_44;
                        } while (value_47 < value_45 * value_44);
                        value_1 = 0;
                        value_33 = -1;
                    }
                }
            }
        }
        ++*(uint64 *)pointer_2;
    LABEL_144:
        advance_blur_slot_picture((int64)&overlay_byte_4800a0[value_34]);
        goto LABEL_145;
    }
    for (kk = 0; kk != 1920; kk += 120) {
        if (overlay_byte_4800a0[kk] && *(uint64 *)&overlay_byte_4800a0[kk + 40] && !overlay_byte_4800a0[kk + 1])
            LOW8(value_1) = advance_blur_slot_picture((int64)&overlay_byte_4800a0[kk]);
    }
    return value_1;
}

// Drops the tiles of every slot and unloads the tile pages.
int64 release_all_blur_tiles() {
    int64 i, value_1, value_2, value_3, value_5, j, value_6, value_7, value_8, value_9, value_11, k, value_12, value_13;
    int64 value_14, value_15, value_16, value_17, value_18, value_19, value_20;
    int value_4, value_10;

    for (i = 0; i != 1920; i += 120) {
        value_1 = *(uint64 *)&overlay_byte_4800a0[i + 8];
        if (value_1) {
            value_2 = (uint32)(*(uint32 *)&overlay_byte_4800a0[i + 36] +
                               *(uint32 *)&overlay_byte_4800a0[i + 24] * *(uint32 *)&overlay_byte_4800a0[i + 28]);
            if ((int)value_2 > 0) {
                if ((uint64)(value_2 - 1) >= 3) {
                    value_3 = 0;
                    do {
                        value_13 = *(uint64 *)(value_1 + 8 * value_3);
                        if (value_13)
                            AT(uint32, value_13, 20488) = -1;
                        value_14 = *(uint64 *)(value_1 + 8 * value_3 + 8);
                        if (value_14)
                            AT(uint32, value_14, 20488) = -1;
                        value_15 = *(uint64 *)(value_1 + 8 * value_3 + 16);
                        if (value_15)
                            AT(uint32, value_15, 20488) = -1;
                        value_16 = *(uint64 *)(value_1 + 8 * value_3 + 24);
                        if (value_16)
                            AT(uint32, value_16, 20488) = -1;
                        value_3 += 4;
                    } while ((value_2 & 0x7FFFFFFC) != value_3);
                } else {
                    value_3 = 0;
                }
                value_4 = value_2 & 3;
                if (value_4) {
                    value_5 = value_1 + 8 * value_3;
                    for (j = 0; j != value_4; ++j) {
                        value_6 = *(uint64 *)(value_5 + 8 * j);
                        if (value_6)
                            AT(uint32, value_6, 20488) = -1;
                    }
                }
            }
        }
        value_7 = *(uint64 *)&overlay_byte_4800a0[i + 40];
        if (value_7) {
            value_8 = (uint32)(*(uint32 *)&overlay_byte_4800a0[i + 68] +
                               *(uint32 *)&overlay_byte_4800a0[i + 56] * *(uint32 *)&overlay_byte_4800a0[i + 60]);
            if ((int)value_8 > 0) {
                if ((uint64)(value_8 - 1) >= 3) {
                    value_9 = 0;
                    do {
                        value_17 = *(uint64 *)(value_7 + 8 * value_9);
                        if (value_17)
                            AT(uint32, value_17, 20488) = -1;
                        value_18 = *(uint64 *)(value_7 + 8 * value_9 + 8);
                        if (value_18)
                            AT(uint32, value_18, 20488) = -1;
                        value_19 = *(uint64 *)(value_7 + 8 * value_9 + 16);
                        if (value_19)
                            AT(uint32, value_19, 20488) = -1;
                        value_20 = *(uint64 *)(value_7 + 8 * value_9 + 24);
                        if (value_20)
                            AT(uint32, value_20, 20488) = -1;
                        value_9 += 4;
                    } while ((value_8 & 0x7FFFFFFC) != value_9);
                } else {
                    value_9 = 0;
                }
                value_10 = value_8 & 3;
                if (value_10) {
                    value_11 = value_7 + 8 * value_9;
                    for (k = 0; k != value_10; ++k) {
                        value_12 = *(uint64 *)(value_11 + 8 * k);
                        if (value_12)
                            AT(uint32, value_12, 20488) = -1;
                    }
                }
            }
        }
    }
    return unload_blur_pages();
}

// Makes the new picture of a slot current and frees the old one.
int64 advance_blur_slot_picture(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, result;
    int128 wide_1;

    value_1 = arg_1 + 8;
    value_2 = arg_1 + 40;
    value_3 = AT(uint64, arg_1, 8);
    if (value_3) {
        value_4 = 0;
        while (value_4 < AT(int, arg_1, 24) * (int64)AT(int, arg_1, 28) + AT(int, arg_1, 36)) {
            value_5 = *(uint64 *)(value_3 + 8 * value_4);
            if (value_5) {
                if (*(uint64 *)value_2 &&
                    (value_6 = (uint32)(AT(uint32, arg_1, 68) + AT(uint32, arg_1, 56) * AT(uint32, arg_1, 60)), (int)value_6 > 0)) {
                    value_7 = 0;
                    while (*(uint64 *)(*(uint64 *)value_2 + 8 * value_7) != value_5) {
                        if (value_6 == ++value_7)
                            goto LABEL_3;
                    }
                } else {
                LABEL_3:
                    release_blur_tile(AT(uint32, value_5, 20488));
                    overlay_long_480098(value_5);
                    value_3 = *(uint64 *)value_1;
                }
            }
            ++value_4;
            if (!value_3)
                goto LABEL_14;
        }
        overlay_long_480098(value_3);
    }
LABEL_14:
    wide_1 = *(uint128 *)value_2;
    AT(uint128, value_1, 16) = AT(uint128, value_2, 16);
    *(uint128 *)value_1 = wide_1;
    *(uint128 *)value_2 = 0;
    AT(uint128, value_2, 16) = 0;
    result = AT(uint32, arg_1, 108);
    AT(uint32, arg_1, 88) = result;
    AT(uint128, arg_1, 72) = AT(uint128, arg_1, 92);
    AT(uint32, arg_1, 112) = 0;
    ++*((uint64 *)&overlay_block_480838 + 1);
    return result;
}

// Marks a tile page as unavailable or back and drops its tiles.
int64 set_blur_page_lost(int64 arg_1, int64 arg_2, uint8 arg_3) {
    int value_1, value_5, value_11;
    int64 result, i, value_2, value_3, value_4, value_6, j, value_7, value_8, value_9, value_10, value_12, k, value_13;
    int64 value_14, value_15, value_16, value_17, value_18, value_19, value_20, value_21;

    value_1 = arg_2;
    LOW8(result) = get_blur_page_lost_flag(arg_1, arg_2, arg_3);
    if ((uint8)result != arg_3) {
        if (arg_3) {
            for (i = 0; i != 1920; i += 120) {
                value_2 = *(uint64 *)&overlay_byte_4800a0[i + 8];
                if (value_2) {
                    value_3 = (uint32)(*(uint32 *)&overlay_byte_4800a0[i + 36] +
                                       *(uint32 *)&overlay_byte_4800a0[i + 24] * *(uint32 *)&overlay_byte_4800a0[i + 28]);
                    if ((int)value_3 > 0) {
                        if ((uint64)(value_3 - 1) >= 3) {
                            value_4 = 0;
                            do {
                                value_14 = *(uint64 *)(value_2 + 8 * value_4);
                                if (value_14)
                                    AT(uint32, value_14, 20488) = -1;
                                value_15 = *(uint64 *)(value_2 + 8 * value_4 + 8);
                                if (value_15)
                                    AT(uint32, value_15, 20488) = -1;
                                value_16 = *(uint64 *)(value_2 + 8 * value_4 + 16);
                                if (value_16)
                                    AT(uint32, value_16, 20488) = -1;
                                value_17 = *(uint64 *)(value_2 + 8 * value_4 + 24);
                                if (value_17)
                                    AT(uint32, value_17, 20488) = -1;
                                value_4 += 4;
                            } while ((value_3 & 0x7FFFFFFC) != value_4);
                        } else {
                            value_4 = 0;
                        }
                        value_5 = value_3 & 3;
                        if (value_5) {
                            value_6 = value_2 + 8 * value_4;
                            for (j = 0; j != value_5; ++j) {
                                value_7 = *(uint64 *)(value_6 + 8 * j);
                                if (value_7)
                                    AT(uint32, value_7, 20488) = -1;
                            }
                        }
                    }
                }
                value_8 = *(uint64 *)&overlay_byte_4800a0[i + 40];
                if (value_8) {
                    value_9 = (uint32)(*(uint32 *)&overlay_byte_4800a0[i + 68] +
                                       *(uint32 *)&overlay_byte_4800a0[i + 56] * *(uint32 *)&overlay_byte_4800a0[i + 60]);
                    if ((int)value_9 > 0) {
                        if ((uint64)(value_9 - 1) >= 3) {
                            value_10 = 0;
                            do {
                                value_18 = *(uint64 *)(value_8 + 8 * value_10);
                                if (value_18)
                                    AT(uint32, value_18, 20488) = -1;
                                value_19 = *(uint64 *)(value_8 + 8 * value_10 + 8);
                                if (value_19)
                                    AT(uint32, value_19, 20488) = -1;
                                value_20 = *(uint64 *)(value_8 + 8 * value_10 + 16);
                                if (value_20)
                                    AT(uint32, value_20, 20488) = -1;
                                value_21 = *(uint64 *)(value_8 + 8 * value_10 + 24);
                                if (value_21)
                                    AT(uint32, value_21, 20488) = -1;
                                value_10 += 4;
                            } while ((value_9 & 0x7FFFFFFC) != value_10);
                        } else {
                            value_10 = 0;
                        }
                        value_11 = value_9 & 3;
                        if (value_11) {
                            value_12 = value_8 + 8 * value_10;
                            for (k = 0; k != value_11; ++k) {
                                value_13 = *(uint64 *)(value_12 + 8 * k);
                                if (value_13)
                                    AT(uint32, value_13, 20488) = -1;
                            }
                        }
                    }
                }
            }
            unload_blur_pages();
        }
        store_blur_page_lost_flag(arg_1, value_1, arg_3);
    }
    return result;
}

// Copies the blur counters to the caller.
int64 get_blur_statistics(int64 arg_1) {
    LOW32(overlay_long_480878) = count_used_blur_tiles();
    *(uint128 *)arg_1 = overlay_block_480828;
    AT(uint128, arg_1, 16) = overlay_block_480838;
    AT(uint128, arg_1, 32) = overlay_block_480848;
    AT(uint128, arg_1, 48) = overlay_block_480858;
    AT(uint128, arg_1, 64) = overlay_block_480868;
    AT(uint64, arg_1, 80) = overlay_long_480878;
    return arg_1;
}

// Clears all slots and counters of the blur part.
int64 reset_blur_state(void) {
    int64 result;

    overlay_byte_4800a1 = 0;
    retire_blur_slot(0);
    overlay_byte_480119 = 0;
    retire_blur_slot(1u);
    overlay_byte_480191 = 0;
    retire_blur_slot(2u);
    overlay_byte_480209 = 0;
    retire_blur_slot(3u);
    overlay_byte_480281 = 0;
    retire_blur_slot(4u);
    overlay_byte_4802f9 = 0;
    retire_blur_slot(5u);
    overlay_byte_480371 = 0;
    retire_blur_slot(6u);
    overlay_byte_4803e9 = 0;
    retire_blur_slot(7u);
    overlay_byte_480461 = 0;
    retire_blur_slot(8u);
    overlay_byte_4804d9 = 0;
    retire_blur_slot(9u);
    overlay_byte_480551 = 0;
    retire_blur_slot(0xAu);
    overlay_byte_4805c9 = 0;
    retire_blur_slot(0xBu);
    overlay_byte_480641 = 0;
    retire_blur_slot(0xCu);
    overlay_byte_4806b9 = 0;
    retire_blur_slot(0xDu);
    overlay_byte_480731 = 0;
    retire_blur_slot(0xEu);
    overlay_byte_4807a9 = 0;
    retire_blur_slot(0xFu);
    result = release_blur_pages();
    overlay_block_480868 = 0;
    overlay_block_480858 = 0;
    overlay_block_480848 = 0;
    overlay_block_480838 = 0;
    overlay_block_480828 = 0;
    overlay_long_480878 = 0;
    overlay_int_480820 = 0;
    overlay_int_480880 = 0;
    overlay_int_480884 = 0;
    return result;
}

// Averages the four color channels over a clamped block of pixels.
int64 average_pixel_region(int64 *pointer_1, int arg_1, int arg_2) {
    int64 value_1, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_17,
        value_18;
    int64 value_19, value_20, value_21, value_23, value_24, value_30, value_31, value_32, value_34;
    int value_2, value_4, value_15, value_16;
    uint64 value_22;
    uint32 value_25, value_26, value_27, value_28, value_29, value_33;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11;

    value_1 = *((int *)pointer_1 + 5);
    value_2 = value_1 - 1;
    if ((int)value_1 > arg_1)
        value_2 = arg_1;
    if (arg_1 < 0)
        value_2 = 0;
    value_3 = *((int *)pointer_1 + 6);
    value_4 = value_3 - 1;
    if ((int)value_3 > arg_2)
        value_4 = arg_2;
    if (arg_2 < 0)
        value_4 = 0;
    value_5 = *((int *)pointer_1 + 2);
    if ((uint32)value_1 == (uint32)value_5)
        return *(uint32 *)(*pointer_1 + 4 * value_4 * (int64) * ((int *)pointer_1 + 4) + 4LL * value_2);
    value_6 = value_2;
    value_7 = value_5 * value_2;
    if ((value_1 | (uint64)value_7) >> 32)
        value_8 = value_7 / value_1;
    else
        LOW32(value_8) = (uint32)value_7 / (uint32)value_1;
    value_9 = value_5 * (value_6 + 1);
    if ((value_1 | (uint64)value_9) >> 32)
        value_9 /= value_1;
    else
        LOW32(value_9) = (uint32)value_9 / (uint32)value_1;
    value_10 = value_4;
    value_11 = value_4 * (int64) * ((int *)pointer_1 + 3);
    if ((value_3 | (uint64)value_11) >> 32)
        value_12 = value_11 / value_3;
    else
        LOW32(value_12) = (uint32)value_11 / (uint32)value_3;
    value_13 = *((int *)pointer_1 + 3) * (value_10 + 1);
    if ((value_3 | (uint64)value_13) >> 32)
        value_14 = value_13 / value_3;
    else
        LOW32(value_14) = (uint32)value_13 / (uint32)value_3;
    value_15 = value_12 + 1;
    if ((int)value_14 > (int)value_12)
        value_15 = value_14;
    value_16 = value_8 + 1;
    if ((int)value_9 > (int)value_8)
        value_16 = value_9;
    value_17 = *pointer_1;
    value_18 = *((int *)pointer_1 + 4);
    value_19 = value_16;
    value_12 = (int)value_12;
    *(&value_34 - 9) = value_15;
    value_20 = (int)value_8 + 1LL;
    if (value_20 <= value_16)
        value_20 = value_16;
    value_21 = value_20 - (int)value_8;
    *(&value_34 - 6) = value_21;
    value_22 = value_21 & 0xFFFFFFFFFFFFFFFCLL;
    *(&value_34 - 7) = (int)value_8 + value_22;
    *(&value_34 - 8) = (int)value_8;
    value_23 = value_17 + 4LL * (int)value_8 + 4 * (int)value_12 * value_18;
    *(&value_34 - 10) = 4 * value_18;
    value_24 = value_17 + 4 * (int)value_12 * value_18;
    value_25 = 0;
    si128 = mm_load_si128((const Vec128 *)&block_16c1d0);
    value_26 = 0;
    value_27 = 0;
    value_28 = 0;
    value_29 = 0;
    do {
        if ((uint64) * (&value_34 - 6) < 4) {
            value_31 = *(&value_34 - 8);
            do {
            LABEL_36:
                value_33 = *(uint32 *)(value_24 + 4 * value_31);
                value_25 += (uint8)value_33;
                value_26 += BYTE1(value_33);
                value_27 += BYTE2(value_33);
                value_28 += HIGH8(value_33);
                ++value_31;
                ++value_29;
            } while (value_31 < value_19);
            goto LABEL_30;
        }
        vector_1 = mm_cvtsi32_si128(value_25);
        vector_2 = mm_cvtsi32_si128(value_26);
        vector_3 = mm_cvtsi32_si128(value_27);
        vector_4 = mm_cvtsi32_si128(value_28);
        vector_5 = mm_cvtsi32_si128(value_29);
        value_32 = 0;
        do {
            vector_5 = mm_sub_epi32(vector_5, (Vec128)-1LL);
            vector_6 = mm_loadu_si128((const Vec128 *)(value_23 + 4 * value_32));
            vector_1 = mm_add_epi32(vector_1, mm_and_si128(vector_6, si128));
            vector_2 = mm_add_epi32(vector_2, mm_and_si128(mm_srli_epi32(vector_6, 8u), si128));
            vector_3 = mm_add_epi32(vector_3, mm_and_si128(mm_srli_epi32(vector_6, 0x10u), si128));
            vector_4 = mm_add_epi32(vector_4, mm_srli_epi32(vector_6, 0x18u));
            value_32 += 4;
        } while (value_22 != value_32);
        vector_7 = mm_add_epi32(mm_shuffle_epi32(vector_1, 238), vector_1);
        value_25 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_7, 85), vector_7));
        vector_8 = mm_add_epi32(mm_shuffle_epi32(vector_2, 238), vector_2);
        value_26 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_8, 85), vector_8));
        vector_9 = mm_add_epi32(mm_shuffle_epi32(vector_3, 238), vector_3);
        value_27 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_9, 85), vector_9));
        vector_10 = mm_add_epi32(mm_shuffle_epi32(vector_4, 238), vector_4);
        value_28 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_10, 85), vector_10));
        vector_11 = mm_add_epi32(mm_shuffle_epi32(vector_5, 238), vector_5);
        value_29 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_11, 85), vector_11));
        value_31 = *(&value_34 - 7);
        if (*(&value_34 - 6) != value_22)
            goto LABEL_36;
    LABEL_30:
        ++value_12;
        value_30 = *(&value_34 - 10);
        value_23 += value_30;
        value_24 += value_30;
    } while (value_12 < *(&value_34 - 9));
    return (((value_29 >> 1) + value_25) / value_29) | ((((value_29 >> 1) + value_26) / value_29) << 8) |
           ((((value_29 >> 1) + value_27) / value_29) << 16) | ((((value_29 >> 1) + value_28) / value_29) << 24);
}

// Allocates and fills tiles for a range of a picture.
int64 allocate_blur_tiles(int64 *pointer_1, int arg_1, int arg_2) {
    int value_1, value_7, value_9, value_11, value_14, blur_tile;
    int64 value_2, value_3, value_4, value_5, value_6, value_10, value_12, value_15, value_16;
    uint64 value_8;
    bool value_13;

    if (arg_2 <= arg_1) {
        LOW8(value_1) = (int)count_free_blur_tiles(1) >= 0;
    } else {
        value_2 = *pointer_1;
        value_3 = arg_1;
        value_4 = arg_2;
        value_5 = arg_2 - value_3;
        if (value_4 - 1 == value_3) {
            value_1 = 0;
        } else {
            value_8 = value_5 & 0xFFFFFFFFFFFFFFFELL;
            value_1 = 0;
            do {
                value_10 = *(uint64 *)(value_2 + 8 * value_3);
                if (value_10)
                    value_11 = AT(uint32, value_10, 20488) >> 31;
                else
                    LOW8(value_11) = 0;
                value_12 = *(uint64 *)(value_2 + 8 * value_3 + 8);
                if (value_12)
                    value_9 = AT(uint32, value_12, 20488) >> 31;
                else
                    LOW8(value_9) = 0;
                value_1 += (uint8)value_9 + (uint8)value_11;
                value_3 += 2;
                value_8 -= 2LL;
            } while (value_8);
        }
        if ((value_5 & 1) != 0) {
            value_6 = *(uint64 *)(value_2 + 8 * value_3);
            if (value_6)
                value_7 = AT(uint32, value_6, 20488) >> 31;
            else
                value_7 = 0;
            value_1 += value_7;
        }
        LOW8(value_1) = value_1 <= (int)count_free_blur_tiles(1);
        if ((uint8)value_1) {
            value_13 = arg_2 <= arg_1;
            value_14 = arg_2 - arg_1;
            if (!value_13) {
                value_15 = arg_1;
                do {
                    value_16 = *(uint64 *)(*pointer_1 + 8 * value_15);
                    if (value_16 && AT(int, value_16, 20488) < 0) {
                        blur_tile = claim_blur_tile(1);
                        AT(uint32, value_16, 20488) = blur_tile;
                        write_blur_tile_pixels(blur_tile, value_16);
                        *(uint64 *)&overlay_block_480838 = overlay_block_480838 + 1;
                    }
                    ++value_15;
                    --value_14;
                } while (value_14);
            }
        }
    }
    return (uint32)value_1;
}

// Probably: thin wrapper around a memory copy.
int64 copy_block_for_blur(int64 arg_1) {
    return memcpy_import();
}

// Saves the two memory function pointers.
void store_blur_memory_functions(int64 arg_1, int64 arg_2) {
    overlay_long_480940 = arg_1;
    overlay_long_480948 = arg_2;
}

// Counts used tiles and loads or unloads tile pages as needed.
int64 prepare_blur_tile_pool(uint32 *pointer_1) {
    uint32 value_1;
    int64 i, j, value_5, value_6, value_8, value_10, value_12, value_14, value_17, value_18, value_19, value_21, game_picture_handle,
        value_22;
    bool value_2, value_3, value_4, value_24;
    int value_15, value_23, value_25;
    char blur_page, value_16, blur_page_2;
    uint64 value_26;
    char *text_1;
    int64 (*value_7)(void);
    int64 (*value_9)(void);
    int64 (*value_11)(void);
    int64 (*value_13)(void);
    char *text_2;
    int64 (*value_20)(void);
    char *text_3;

    *pointer_1 = 0;
    ++overlay_long_480950;
    if (overlay_byte_480958) {
        if (overlay_byte_480a70 != 1)
            goto LABEL_67;
    LABEL_3:
        value_1 = 0;
        for (i = 112; i != 6000; i += 128)
            value_1 += overlay_data_480a80[i - 112] + overlay_data_480a80[i - 96] + overlay_data_480a80[i - 80] +
                       overlay_data_480a80[i - 64] + overlay_data_480a80[i - 48] + overlay_data_480a80[i - 32] +
                       overlay_data_480a80[i - 16] + overlay_data_480a80[i];
        value_2 = 1;
        if (!overlay_long_480998 && !overlay_long_4809a0 && !overlay_long_4809a8)
            value_2 = overlay_long_4809b0 != 0;
        value_3 = value_1 >= 0x39;
        for (j = 0; j != 4096; j += 64) {
            value_4 = value_3;
            value_3 = 1;
            if (!value_4 && !overlay_data_480a80[j + 1792] && !overlay_data_480a80[j + 1808] && !overlay_data_480a80[j + 1824])
                value_3 = overlay_data_480a80[j + 1840] != 0;
        }
        if (overlay_byte_480a71 != 0 || value_2) {
            value_5 = overlay_long_480950;
            if (!value_3) {
                value_6 = overlay_long_480a78;
                goto LABEL_53;
            }
        } else {
            blur_page = load_blur_page(7);
            value_16 = blur_page | load_blur_page(8);
            blur_page_2 = load_blur_page(9);
            overlay_byte_480a71 = (value_16 | blur_page_2 | load_blur_page(10)) ^ 1;
            value_5 = overlay_long_480950;
        }
        overlay_long_480a78 = value_5;
        value_6 = value_5;
    LABEL_53:
        if ((uint64)(value_5 - value_6) >= 0x3C) {
            flush_or_drop_blur_page(7);
            if (overlay_long_4821c8 && overlay_long_480948)
                overlay_long_480948();
            overlay_long_4821c8 = 0;
            flush_or_drop_blur_page(8);
            if (overlay_long_4821d0 && overlay_long_480948)
                overlay_long_480948();
            overlay_long_4821d0 = 0;
            flush_or_drop_blur_page(9);
            if (overlay_long_4821d8 && overlay_long_480948)
                overlay_long_480948();
            overlay_long_4821d8 = 0;
            flush_or_drop_blur_page(10);
            if (overlay_long_4821e0 && overlay_long_480948)
                overlay_long_480948();
            overlay_long_4821e0 = 0;
            overlay_byte_480a71 = 0;
            overlay_byte_480a70 = 0;
        }
        goto LABEL_67;
    }
    if (overlay_byte_482180[0])
        goto LABEL_17;
    value_7 = (int64 (*)(void))get_texture_lookup_function();
    if (!value_7)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!overlay_long_480890[0] || !overlay_int_480898)
        return (uint32)text_1;
    value_8 = value_7();
    if (!value_8)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!resolve_game_picture_handle(value_8, 0x200u) || overlay_byte_482181)
        return (uint32)text_1;
    value_9 = (int64 (*)(void))get_texture_lookup_function();
    if (!value_9)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!overlay_long_4808a0 || !overlay_int_4808a8)
        return (uint32)text_1;
    value_10 = value_9();
    if (!value_10)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!resolve_game_picture_handle(value_10, 0x200u) || overlay_byte_482182)
        return (uint32)text_1;
    value_11 = (int64 (*)(void))get_texture_lookup_function();
    if (!value_11)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!overlay_long_4808b0 || !overlay_int_4808b8)
        return (uint32)text_1;
    value_12 = value_11();
    if (!value_12)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!resolve_game_picture_handle(value_12, 0x200u) || overlay_byte_482183)
        return (uint32)text_1;
    value_13 = (int64 (*)(void))get_texture_lookup_function();
    if (!value_13)
        goto LABEL_17;
    LOW32(text_1) = 0;
    if (!overlay_long_4808c0 || !overlay_int_4808c8)
        return (uint32)text_1;
    value_14 = value_13();
    if (!value_14) {
    LABEL_17:
        LOW32(text_1) = 0;
        return (uint32)text_1;
    }
    LOW32(text_1) = 0;
    if (!resolve_game_picture_handle(value_14, 0x200u) || !load_blur_page(0))
        return (uint32)text_1;
    value_15 = 1;
    if (!load_blur_page(1) || (value_15 = 2, !load_blur_page(2)) || (value_15 = 3, !load_blur_page(3))) {
        value_25 = value_15 - 1;
        LOW32(text_1) = 0;
        do
            flush_or_drop_blur_page(value_25);
        while (value_25-- != 0);
        return (uint32)text_1;
    }
    load_blur_page(4);
    load_blur_page(5);
    load_blur_page(6);
    overlay_byte_480958 = 1;
    if (overlay_byte_480a70 == 1)
        goto LABEL_3;
LABEL_67:
    value_17 = -1;
    text_2 = (char *)&overlay_data_4809c0;
    value_18 = 0;
    text_1 = (char *)&overlay_data_480960;
    do {
        value_19 = value_17++;
        if (*(uint64 *)&text_1[value_18 * 4]) {
            if (overlay_byte_482180[value_19 + 1])
                goto LABEL_17;
            value_26 = value_17;
            value_20 = (int64 (*)(void))get_texture_lookup_function();
            if (!value_20)
                goto LABEL_17;
            text_3 = text_1;
            LOW32(text_1) = 0;
            if (!overlay_long_480890[value_18] || !LOW32(overlay_long_480890[value_18 + 1]))
                return (uint32)text_1;
            value_21 = value_20();
            if (!value_21)
                goto LABEL_17;
            game_picture_handle = resolve_game_picture_handle(value_21, ((uint8)(value_26 >= 7) << 9) + 512);
            if (!game_picture_handle)
                goto LABEL_17;
            text_1 = text_3;
            if (*(uint64 *)&text_3[value_18 * 4] != game_picture_handle ||
                (value_22 = game_picture_handle, value_23 = memcmp(), game_picture_handle = value_22, text_1 = text_3,
                 value_24 = value_23 == 0, value_17 = value_26, !value_24)) {
                *(uint64 *)&text_1[value_18 * 4] = game_picture_handle;
                memcpy_import();
                memcpy_import();
                *pointer_1 |= 1 << (value_19 + 1);
                value_17 = value_26;
            }
        }
        text_2 += 16;
        value_18 += 2;
    } while (value_17 != 10);
    LOW8(text_1) = 1;
    return (uint32)text_1;
}

// Finds the pictures for each tile page and clears them for use.
int64 load_missing_blur_pages() {
    uint64 value_1;
    uint32 value_2;
    int value_3, value_9;
    int64 value_5, value_6, value_7, value_8, game_picture_handle;
    int *pointer_1;
    int64 (*value_4)(int64, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_1 = 0;
    pointer_1 = &overlay_int_480898;
    value_2 = 0;
    do {
        value_3 = 0;
        if (!overlay_byte_482180[value_1]) {
            value_4 = (int64 (*)(int64, int64, int64, uint64))get_texture_lookup_function();
            value_3 = 0;
            if (value_4) {
                value_6 = *((uint64 *)pointer_1 - 1);
                if (value_6) {
                    value_7 = (uint32)*pointer_1;
                    if ((uint32)value_7) {
                        value_8 = value_4(value_6, value_7, value_5, 0);
                        value_3 = 0;
                        if (value_8) {
                            value_9 = 64;
                            if (value_1 < 7)
                                value_9 = 16;
                            game_picture_handle = resolve_game_picture_handle(value_8, ((uint8)(value_1 >= 7) << 9) + 512);
                            value_3 = 0;
                            if (game_picture_handle)
                                value_3 = value_9;
                        }
                    }
                }
            }
        }
        value_2 += value_3;
        ++value_1;
        pointer_1 += 4;
    } while (value_1 < 4 * (uint64)((uint8)overlay_byte_480a70 & (overlay_byte_480a71 == 0)) + 7);
    return value_2;
}

// Marks the tile pool as wanted and notes the frame.
int64 start_blur_pool(void) {
    int64 result;

    if (!overlay_byte_480a70) {
        overlay_byte_480a70 = 1;
        result = overlay_long_480950;
        overlay_long_480a78 = overlay_long_480950;
    }
    return result;
}

// Counts tiles that are free and old enough to reuse.
int64 count_free_blur_tiles(char arg_1) {
    int64 value_1, result, value_6;
    int value_2, value_4;
    bool value_3, value_5;

    value_1 = 8;
    value_2 = 0;
    LOW32(result) = 0;
    do {
        if (overlay_data_480a80[value_1 - 8]) {
            value_3 = 0;
        } else {
            if (value_2 > 111)
                value_4 = ((uint32)(value_2 - 112) >> 6) + 7;
            else
                value_4 = value_2 / 16;
            value_5 = overlay_data_480960[value_4] == 0;
            value_3 = overlay_data_480960[value_4] != 0;
            if (!value_5 && arg_1) {
                value_6 = *(uint64 *)&overlay_data_480a80[value_1];
                if (value_6)
                    value_3 = (uint64)(overlay_long_480950 - value_6) >= 4;
                else
                    value_3 = 1;
            }
        }
        result = value_3 + (uint32)result;
        value_1 += 16;
        ++value_2;
    } while (value_1 != 5896);
    return result;
}

// Takes the first usable free tile and returns its number.
uint64 claim_blur_tile(char arg_1) {
    uint64 result;
    int64 value_1, value_2, value_3;
    uint8 *pointer_1;

    pointer_1 = overlay_data_480a80;
    for (result = 0; result != 368; ++result) {
        if (!*pointer_1) {
            value_1 = ((uint32)(result - 112) >> 6) + 7;
            if (result < 0x70)
                value_1 = (uint32)result >> 4;
            value_2 = overlay_data_480960[value_1];
            if (value_2 && arg_1) {
                value_3 = *((uint64 *)pointer_1 + 1);
                if (!value_3 || (uint64)(overlay_long_480950 - value_3) > 3) {
                LABEL_11:
                    *pointer_1 = 1;
                    return result;
                }
            } else if (value_2) {
                goto LABEL_11;
            }
        }
        pointer_1 += 16;
    }
    return 0xFFFFFFFFLL;
}

// Marks a tile free and notes the frame.
int64 release_blur_tile(uint32 blur_tile) {
    int64 result, value_1;

    if ((blur_tile & 0x80000000) == 0) {
        result = overlay_long_480950;
        value_1 = 16LL * blur_tile;
        overlay_data_480a80[value_1] = 0;
        *(uint64 *)&overlay_data_480a80[value_1 + 8] = result;
    }
    return result;
}

// Sums the used flags of all tiles.
int64 count_used_blur_tiles(void) {
    int64 result, i;

    LOW32(result) = 0;
    for (i = 112; i != 6000; i += 128)
        result = (uint32)result + overlay_data_480a80[i - 112] + overlay_data_480a80[i - 96] + overlay_data_480a80[i - 80] +
                 overlay_data_480a80[i - 64] + overlay_data_480a80[i - 48] + overlay_data_480a80[i - 32] + overlay_data_480a80[i - 16] +
                 (uint32)overlay_data_480a80[i];
    return result;
}

// Computes the pixel position of a tile within its page.
int64 get_blur_tile_position(int arg_1, uint32 *pointer_1, uint32 *pointer_2) {
    int value_1, value_2, value_3;
    int64 result;

    if (arg_1 > 111)
        value_1 = ((uint32)(arg_1 - 112) >> 6) + 7;
    else
        value_1 = arg_1 / 16;
    value_2 = (value_1 << 6) - 336;
    if (value_1 < 8)
        value_2 = 16 * value_1;
    value_3 = 4 * (value_1 >= 7) + 4;
    *pointer_1 = ((arg_1 - value_2) % value_3) << 7;
    result = (uint32)(((arg_1 - value_2) / value_3) << 7);
    *pointer_2 = result;
    return result;
}

// Returns 512 or 1024 depending on the tile number.
int64 get_blur_page_size(int arg_1) {
    return ((uint8)(arg_1 >= 112) << 9) + 512;
}

// Returns the page number of a tile.
int64 get_blur_tile_page(int arg_1) {
    if (arg_1 > 111)
        return ((uint32)(arg_1 - 112) >> 6) + 7;
    else
        return (uint32)(arg_1 / 16);
}

// Returns the picture handle of the page holding a tile.
int64 get_blur_tile_picture(int arg_1) {
    int value_1;

    if (arg_1 > 111)
        value_1 = ((uint32)(arg_1 - 112) >> 6) + 7;
    else
        value_1 = arg_1 / 16;
    return overlay_long_480890[2 * value_1];
}

// Copies a tile's pixels with borders into its page and flushes them.
int64 write_blur_tile_pixels(int blur_tile, int64 arg_1) {
    int value_1, value_2, value_3, value_4, value_6, value_7, value_9, value_13, value_17, value_20, value_24, value_26, value_29;
    int64 value_5, value_8, value_10, value_11, value_18, value_19, result, value_21, value_22, value_23;
    uint32 value_12, value_14, value_25, value_28;
    int16 value_15, value_16;
    char value_27;

    if (blur_tile > 111)
        value_1 = ((uint32)(blur_tile - 112) >> 6) + 7;
    else
        value_1 = blur_tile / 16;
    value_2 = (value_1 << 6) - 336;
    if (value_1 < 8)
        value_2 = 16 * value_1;
    value_3 = 4 * (value_1 >= 7) + 4;
    if (blur_tile > 111)
        value_4 = ((uint32)(blur_tile - 112) >> 6) + 7;
    else
        value_4 = blur_tile / 16;
    value_24 = value_4;
    value_29 = 32 * ((blur_tile - value_2) % value_3);
    value_26 = 32 * ((blur_tile - value_2) / value_3);
    value_27 = (value_4 >= 7) + 3;
    value_5 = 0;
    value_23 = value_4;
    do {
        value_22 = value_5;
        value_21 = arg_1;
        value_6 = 0;
        value_7 = 0;
        value_8 = 0;
        value_9 = value_29;
        do {
            value_10 = arg_1;
            memcpy_import();
            value_11 = value_23;
            ++value_9;
            value_8 += 64;
            value_7 += 256;
            value_6 += 128;
            arg_1 += 16;
        } while (value_8 != 2048);
        ++value_5;
        arg_1 = value_21 + 512;
    } while (value_22 != 31);
    value_12 = 0;
    do {
        value_25 = value_12;
        value_13 = ((value_12 & 4) << 6) | ((value_12 & 8) << 7);
        value_28 = (value_12 + value_26) >> 4 << value_27;
        value_14 = value_29;
        value_15 = 0;
        value_16 = 0;
        value_17 = 0;
        do {
            value_18 = overlay_data_480960[value_11];
            value_19 = value_15 & 0x800 | value_13 | value_16 & 0x200 | value_17 & 0xC0 | ((value_28 + (value_14 >> 4)) << 12);
            mm_clflush((const void *)(value_18 + value_19));
            if (long_1fbc98) {
                long_1fbc98(value_19 + value_18, value_10);
                value_11 = value_23;
            }
            value_17 += 64;
            value_16 += 128;
            value_15 += 256;
            ++value_14;
        } while (value_17 != 2048);
        value_12 = value_25 + 4;
    } while (value_25 < 0x1C);
    mm_mfence();
    result = (uint32)(16 * value_24);
    value_20 = (value_24 << 6) - 336;
    if (value_24 < 8)
        value_20 = 16 * value_24;
    if (value_20 == blur_tile)
        return memcpy_import();
    return result;
}

// Frees all loaded page memory and resets the pool.
int64 unload_blur_pages(void) {
    void (*value_1)(void);

    flush_or_drop_blur_page(0);
    flush_or_drop_blur_page(1);
    flush_or_drop_blur_page(2);
    flush_or_drop_blur_page(3);
    flush_or_drop_blur_page(4);
    flush_or_drop_blur_page(5);
    flush_or_drop_blur_page(6);
    flush_or_drop_blur_page(7);
    flush_or_drop_blur_page(8);
    flush_or_drop_blur_page(9);
    flush_or_drop_blur_page(10);
    value_1 = (void (*)(void))overlay_long_480948;
    if (overlay_long_4821c8 && overlay_long_480948) {
        overlay_long_480948();
        value_1 = (void (*)(void))overlay_long_480948;
    }
    overlay_long_4821c8 = 0;
    if (overlay_long_4821d0 && value_1) {
        value_1();
        value_1 = (void (*)(void))overlay_long_480948;
    }
    overlay_long_4821d0 = 0;
    if (overlay_long_4821d8 && value_1) {
        value_1();
        value_1 = (void (*)(void))overlay_long_480948;
    }
    overlay_long_4821d8 = 0;
    if (overlay_long_4821e0 && value_1)
        value_1();
    overlay_long_4821e0 = 0;
    overlay_byte_480a71 = 0;
    overlay_byte_480958 = 0;
    return memset();
}

// Flushes a page's pixels to the graphics memory or forgets the page.
void flush_or_drop_blur_page(int arg_1) {
    int64 value_1, game_picture_handle, value_2, value_4, value_6, value_7;
    bool value_3;
    char *text_1;
    char *text_2;
    char *i;
    int64 (*value_5)(int64);

    value_1 = arg_1;
    if (!overlay_data_480960[arg_1])
        goto LABEL_19;
    if (overlay_byte_482180[arg_1] || (value_5 = (int64 (*)(int64))get_texture_lookup_function()) == 0) {
    LABEL_3:
        game_picture_handle = 0;
        goto LABEL_4;
    }
    value_6 = 2LL * arg_1;
    game_picture_handle = 0;
    if (overlay_long_480890[value_6] && LOW32(overlay_long_480890[value_6 + 1])) {
        value_7 = value_5(overlay_long_480890[2 * value_1]);
        if (value_7) {
            game_picture_handle = resolve_game_picture_handle(value_7, ((uint8)(arg_1 >= 7) << 9) + 512);
            goto LABEL_4;
        }
        goto LABEL_3;
    }
LABEL_4:
    if (game_picture_handle == overlay_data_480960[value_1] && !(uint32)memcmp()) {
        value_2 = overlay_data_482190[value_1];
        value_3 = arg_1 < 7;
        text_1 = (char *)0x100000LL;
        if (value_3)
            text_1 = (uint8 *)(0x3FFFFLL + 1);
        memcpy_import();
        value_4 = overlay_data_480960[value_1];
        text_2 = &text_1[value_4];
        for (i = (char *)(value_4 & 0xFFFFFFFFFFFFFFC0LL); i < text_2; i += 64) {
            mm_clflush(i);
            if (long_1fbc98)
                long_1fbc98(i, value_2);
        }
        mm_mfence();
    }
LABEL_19:
    overlay_data_480960[value_1] = 0;
}

// Sets the lost flag of the page matching a picture handle.
void store_blur_page_lost_flag(int64 arg_1, int arg_2, char arg_3) {
    if (overlay_long_480890 == arg_1 && overlay_int_480898 == arg_2)
        overlay_byte_482180[0] = arg_3;
    if (overlay_long_4808a0 == arg_1 && overlay_int_4808a8 == arg_2)
        overlay_byte_482181 = arg_3;
    if (overlay_long_4808b0 == arg_1 && overlay_int_4808b8 == arg_2)
        overlay_byte_482182 = arg_3;
    if (overlay_long_4808c0 == arg_1 && overlay_int_4808c8 == arg_2)
        overlay_byte_482183 = arg_3;
    if (overlay_long_4808d0 == arg_1 && overlay_int_4808d8 == arg_2)
        overlay_byte_482184 = arg_3;
    if (overlay_long_4808e0 == arg_1 && overlay_int_4808e8 == arg_2)
        overlay_byte_482185 = arg_3;
    if (overlay_long_4808f0 == arg_1 && overlay_int_4808f8 == arg_2)
        overlay_byte_482186 = arg_3;
    if (overlay_long_480900 == arg_1 && overlay_int_480908 == arg_2)
        overlay_byte_482187 = arg_3;
    if (overlay_long_480910 == arg_1 && overlay_int_480918 == arg_2)
        overlay_byte_482188 = arg_3;
    if (overlay_long_480920 == arg_1 && overlay_int_480928 == arg_2)
        overlay_byte_482189 = arg_3;
    if (overlay_long_480930 == arg_1 && overlay_int_480938 == arg_2)
        overlay_byte_48218a = arg_3;
}

// Returns the lost flag of the page matching a picture handle.
char get_blur_page_lost_flag(int64 arg_1, int arg_2, bool arg_3) {
    int64 value_1;
    char value_2;

    if (overlay_long_480890 == arg_1 && overlay_int_480898 == arg_2) {
        value_1 = 0;
    LABEL_24:
        arg_3 = overlay_byte_482180[value_1] != 0;
        value_2 = 1;
        return arg_3 & value_2;
    }
    if (overlay_long_4808a0 == arg_1) {
        value_1 = 1;
        if (overlay_int_4808a8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_4808b0 == arg_1) {
        value_1 = 2;
        if (overlay_int_4808b8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_4808c0 == arg_1) {
        value_1 = 3;
        if (overlay_int_4808c8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_4808d0 == arg_1) {
        value_1 = 4;
        if (overlay_int_4808d8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_4808e0 == arg_1) {
        value_1 = 5;
        if (overlay_int_4808e8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_4808f0 == arg_1) {
        value_1 = 6;
        if (overlay_int_4808f8 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_480900 == arg_1) {
        value_1 = 7;
        if (overlay_int_480908 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_480910 == arg_1) {
        value_1 = 8;
        if (overlay_int_480918 == arg_2)
            goto LABEL_24;
    }
    if (overlay_long_480920 == arg_1) {
        value_1 = 9;
        if (overlay_int_480928 == arg_2)
            goto LABEL_24;
    }
    value_2 = 0;
    if (overlay_long_480930 == arg_1) {
        value_1 = 10;
        if (overlay_int_480938 == arg_2)
            goto LABEL_24;
    }
    return arg_3 & value_2;
}

// Frees page memory blocks and clears the pool state.
int64 release_blur_pages(void) {
    int64 value_1, value_3;
    void (*value_2)(int64, uint64);

    value_1 = 0;
    memset();
    value_2 = (void (*)(int64, uint64))overlay_long_480948;
    do {
        value_3 = *(uint64 *)((char *)&overlay_data_482190 + value_1);
        if (value_3 && value_2) {
            value_2(value_3, 0);
            value_2 = (void (*)(int64, uint64))overlay_long_480948;
        }
        *(uint64 *)((char *)&overlay_data_482190 + value_1) = 0;
        *(uint64 *)((char *)&overlay_data_480960 + value_1) = 0;
        value_1 += 8;
    } while (value_1 != 88);
    overlay_byte_480a71 = 0;
    overlay_byte_480a70 = 0;
    overlay_byte_480958 = 0;
    overlay_long_480a78 = 0;
    overlay_long_480950 = 0;
    return memset();
}

// Looks up a page picture in the game and stores its pixel address.
char load_blur_page(int64 arg_1) {
    int64 value_1, texture_lookup_function, value_4, value_5, value_6, game_picture_handle, game_picture_handle_2, value_8;
    char result;
    int value_2;
    bool value_7;
    int64 (*value_3)(int64);
    void *pointer_1;

    value_1 = (int)arg_1;
    if (overlay_byte_482180[(int)arg_1])
        return 0;
    value_2 = arg_1;
    texture_lookup_function = get_texture_lookup_function();
    if (!texture_lookup_function)
        return 0;
    value_3 = (int64 (*)(int64))texture_lookup_function;
    value_4 = 2LL * (int)arg_1;
    value_5 = overlay_long_480890[value_4];
    result = 0;
    if (value_5 && LOW32(overlay_long_480890[value_4 + 1])) {
        value_6 = value_3(value_5);
        if (value_6) {
            game_picture_handle = resolve_game_picture_handle(value_6, ((uint8)(value_2 >= 7) << 9) + 512);
            if (game_picture_handle) {
                if (overlay_data_482190[value_1])
                    goto LABEL_10;
                if (overlay_long_480940) {
                    value_7 = value_2 < 7;
                    pointer_1 = 0x100000LL;
                    if (value_7)
                        pointer_1 = 0x3FFFFLL + 1;
                    game_picture_handle_2 = game_picture_handle;
                    value_8 = overlay_long_480940(pointer_1);
                    game_picture_handle = game_picture_handle_2;
                    overlay_data_482190[value_1] = value_8;
                    if (value_8) {
                    LABEL_10:
                        overlay_data_480960[value_1] = game_picture_handle;
                        memcpy_import();
                        memcpy_import();
                        return 1;
                    }
                }
            }
        }
        return 0;
    }
    return result;
}

// Packs which drawing functions of the game are usable into one value.
uint64 read_overlay_capabilities(void) {
    bool is_drawing_native_usable_2, is_drawing_native_usable_4, is_drawing_native_usable_5;
    int64 is_drawing_native_usable_3;

    is_drawing_native_usable_2 = 0;
    if (overlay_long_4846f0 && overlay_int_4846f8)
        is_drawing_native_usable_2 = is_drawing_native_usable(4u);
    if (long_484710)
        is_drawing_native_usable_3 = (uint8)is_drawing_native_usable(4u) << 8;
    else
        is_drawing_native_usable_3 = 0;
    is_drawing_native_usable_4 = is_drawing_native_usable(0);
    is_drawing_native_usable_5 = is_drawing_native_usable(1u);
    return ((uint64)is_drawing_native_usable(2u) << 40) | ((uint64)is_drawing_native_usable_5 << 32) |
           ((uint8)is_drawing_native_usable_4 << 24) | is_drawing_native_usable_3 | is_drawing_native_usable_2;
}

// Writes the two overlay entry points into a structure.
int64 fill_overlay_backend_table(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint128, arg_1, 8) = 0;
    AT(uint128, arg_1, 24) = 0;
    *(uint64 *)arg_1 = prepare_overlay_frame;
    AT(uint64, arg_1, 16) = render_overlay_with_backend;
    return result;
}

// Computes the frame's draw budget, updates report and picture uploads.
int64 prepare_overlay_frame(void) {
    int64 result;
    int value_1, value_2;

    overlay_byte_4846e0 = 1;
    result = 2600;
    if (!overlay_byte_484724) {
        value_1 = 400 - get_current_frame_value();
        value_2 = 360;
        if (value_1 < 360)
            value_2 = value_1;
        result = 0;
        if (value_2 > 0)
            result = (uint32)value_2;
    }
    overlay_int_4846e4 = result;
    if (overlay_byte_4846e1 != 1 || !overlay_byte_4846e8) {
        overlay_byte_4846e1 = 1;
        result = (int64)advance_camera_read_frame();
        if (long_484710) {
            LOW8(result) = is_drawing_native_usable(4u);
            if ((uint8)result) {
                guard_call_with_fault_catch(long_484710, overlay_long_484718, (uint32)overlay_int_484720);
                result = update_guard_report_picture();
            }
            if (long_484710) {
                LOW8(result) = is_drawing_native_usable(4u);
                if ((uint8)result) {
                    handle_texture_upload_call((uint32 *)long_484710, (uint32 *)overlay_long_484700, (uint32)overlay_int_484708);
                    begin_overlay_picture_frame(long_484710);
                }
            }
        }
    }
    return result;
}

// Draws the list through the backend's four drawing functions.
int64 render_overlay_with_backend(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    bool is_drawing_native_usable_2, is_drawing_native_usable_3, is_drawing_native_usable_4;
    int64 value_2;
    uint64 buffer_1[4];

    value_1 = overlay_int_4846e4;
    buffer_1[0] = draw_overlay_item_clipped;
    buffer_1[1] = draw_rectangle_item;
    buffer_1[2] = draw_sprite_item_clipped;
    buffer_1[3] = draw_picture_item;
    is_drawing_native_usable_2 = 0;
    if (overlay_long_4846f0 && overlay_int_4846f8) {
        value_2 = arg_3;
        is_drawing_native_usable_3 = is_drawing_native_usable(4u);
        is_drawing_native_usable_2 = 0;
        if (!is_drawing_native_usable_3) {
        LABEL_8:
            arg_3 = value_2;
            goto LABEL_9;
        }
        arg_3 = value_2;
        if (long_484710) {
            is_drawing_native_usable_2 = is_drawing_native_usable(4u) && is_inside_guarded_call();
            goto LABEL_8;
        }
    }
LABEL_9:
    is_drawing_native_usable_4 = is_drawing_native_usable_2;
    return ((int64 (*)())render_overlay_draw_list)(arg_1, arg_2, arg_3, value_1, buffer_1);
}

// Copies the overlay counters to the caller.
int64 get_overlay_statistics(int64 arg_1) {
    int64 result;

    result = arg_1;
    AT(uint64, arg_1, 32) = overlay_long_4846d8;
    AT(uint128, arg_1, 16) = overlay_block_4846c8;
    *(uint128 *)arg_1 = overlay_block_4846b8;
    return result;
}

// Asks the game for resolution and aspect ratio and updates the screen size.
int64 read_game_screen_shape(void) {
    uint64 overlay_capabilities, value_2;
    int64 result, value_1;
    int128 buffer_1[8];
    uint32 buffer_2[6];

    overlay_capabilities = read_overlay_capabilities();
    result = get_screen_size();
    value_1 = result;
    if ((overlay_capabilities & 0x100000000LL) != 0) {
        buffer_2[0] = 0;
        buffer_2[1] = 0;
        *(uint64 *)&buffer_1[0] = buffer_2;
        *((uint64 *)&buffer_1[0] + 1) = &buffer_2[1];
        LOW8(result) = call_drawing_native(1, buffer_1, 2u, 0);
        if (!(uint8)result) {
            result = buffer_2[0];
            if ((int)buffer_2[0] > 0 && (int)buffer_2[1] > 0 && buffer_2[0] <= 0x4000 && buffer_2[1] <= 0x4000) {
                value_2 = *(uint64 *)buffer_2;
                goto LABEL_13;
            }
        }
    }
    if ((overlay_capabilities & 0x1000000) != 0) {
        LOW8(result) = call_drawing_native(0, 0, 0, buffer_1);
        if (!(uint8)result) {
            buffer_2[0] = buffer_1[0];
            result = memcpy_import();
            if (*(float *)&buffer_2[1] > *(float *)&int_16c700 && *(float *)&int_16c888 > *(float *)&buffer_2[1]) {
                value_2 = value_1 & 0xFFFFFFFF00000000LL |
                          (uint32)(int)(float)((float)((float)HIGH_INT32(value_1) * *(float *)&buffer_2[1]) + *(float *)&int_16c700);
            LABEL_13:
                set_screen_size(value_2);
            }
        }
    }
    return result;
}

// Prepares the frame if not done yet.
int64 ensure_overlay_frame_prepared(void) {
    int64 result;

    if (!overlay_byte_4846e0) {
        get_screen_size();
        get_frame_count();
        return prepare_overlay_frame();
    }
    return result;
}

// Draws one item without extra clipping.
int64 draw_overlay_item(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    return draw_overlay_item_clipped((float *)arg_1, arg_2, 0, amount_1, amount_2);
}

// Draws one queued item by type with its clip rectangle.
int64 draw_overlay_item_clipped(float *pointer_1, int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    int64 result, value_2, value_5;
    int value_1;
    Vec128 vector_1, vector_2, vector_3;
    uint32 builtin_glyph_index, value_4, value_6;
    float amount_3, amount_4, amount_5, font_line_spacing, amount_6, size_to_font, amount_7, amount_10, amount_11, amount_12, amount_13,
        amount_14, amount_15, amount_18;
    float amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, font_line_spacing_2, size_to_font_2, amount_26;
    char value_3, text_tag_picture, draw_builtin_glyph_2;
    double amount_8, amount_9, amount_16, amount_17;
    Vec128 vector_4;
    float *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    pointer_2 = 0;
    if (*((uint8 *)pointer_1 + 44))
        pointer_2 = pointer_1 + 12;
    overlay_long_484728 = (int64)pointer_2;
    result = *(uint8 *)pointer_1;
    if ((uint32)result == 2) {
        LOW8(result) = is_drawing_native_usable(4u);
        if ((uint8)result) {
            result = draw_picture_item(pointer_1, arg_1, &value_5, amount_1);
            if ((uint8)result) {
                result = draw_clipped_sprite(
                    value_5, value_6,
                    *((uint8 *)pointer_1 + 28) |
                        ((int)(float)((float)((float)*((uint8 *)pointer_1 + 31) * amount_14) + *(float *)&int_16c700) << 24) |
                        (*((uint8 *)pointer_1 + 30) << 16) | (*((uint8 *)pointer_1 + 29) << 8),
                    (float)(amount_10 * pointer_1[4]) + pointer_1[2], (float)(amount_11 * pointer_1[5]) + pointer_1[3],
                    pointer_1[4] * amount_12, pointer_1[5] * amount_13, AS(vec_f4, amount_8), AS(vec_f4, amount_9), 0.0);
                if ((uint8)result)
                    *(uint64 *)&overlay_block_4846c8 = overlay_block_4846c8 + 1;
            }
        }
    } else {
        if (*(uint8 *)pointer_1) {
            value_1 = *((uint8 *)pointer_1 + 36);
            if (*((uint8 *)pointer_1 + 36)) {
                *(float *)&amount_1 = (float)HIGH_INT32(arg_1);
                size_to_font_2 = pointer_1[8] * (float)HIGH_INT32(arg_1);
                vector_1 = (Vec128) * ((uint32 *)pointer_1 + 3);
                amount_19 = (float)HIGH_INT32(arg_1);
                vector_1.m128_f32[0] = vector_1.m128_f32[0] * (float)HIGH_INT32(arg_1);
                vector_3 = vector_1;
                font_line_spacing_2 = get_font_line_spacing(value_1, amount_1);
                amount_26 = pointer_1[2];
                pointer_3 = (uint8 *)(pointer_1 + 16);
                result = next_builtin_glyph_index(&pointer_3);
                if ((uint32)result) {
                    builtin_glyph_index = result;
                    vector_2 = vector_3;
                    vector_2.m128_f32[0] =
                        (float)(vector_3.m128_f32[0] + (float)(font_line_spacing_2 * size_to_font_2)) + *(float *)&int_16c700;
                    LOW32(amount_7) = mm_cvtepi32_ps(mm_cvttps_epi32(vector_2)).m128_u32[0];
                    vector_3.m128_f32[0] = (float)(int)arg_1;
                    amount_26 = amount_26 * (float)(int)arg_1;
                    do {
                        HIGH32(vector_4.m128d_f64[0]) = 0;
                        if ((uint8)get_font_glyph_metrics(*((uint8 *)pointer_1 + 36), builtin_glyph_index, &amount_20,
                                                          AS(vec_f4, size_to_font_2))) {
                            amount_3 = (float)LOW_INT32(amount_21) + amount_26;
                            if (vector_3.m128_f32[0] > amount_3) {
                                amount_24 = (float)LOW_INT32(amount_23);
                                if ((float)(amount_3 + (float)LOW_INT32(amount_23)) > *(float *)&int_16c598) {
                                    amount_18 = (float)LOW_INT32(amount_22);
                                    amount_25 = (float)LOW_INT32(vector_4.m128d_f64[0]);
                                    value_2 = *((uint8 *)pointer_1 + 36);
                                    font_line_spacing_2 = (float)LOW_INT32(amount_21) + amount_26;
                                    if ((uint8)((int64 (*)())draw_font_glyph)(value_2, builtin_glyph_index, &amount_20, &value_5,
                                                                              size_to_font_2))
                                        draw_clipped_sprite(value_5, value_6, *((uint32 *)pointer_1 + 7),
                                                            font_line_spacing_2 / vector_3.m128_f32[0],
                                                            (float)(amount_18 + amount_7) / amount_19, amount_24 / vector_3.m128_f32[0],
                                                            amount_25 / amount_19, AS(vec_f4, amount_8), AS(vec_f4, amount_9), 0.0);
                                }
                            }
                        }
                        amount_26 = amount_26 + amount_20;
                        result = next_builtin_glyph_index(&pointer_3);
                        builtin_glyph_index = result;
                    } while ((uint32)result);
                }
            } else {
                if (!long_484710 || (value_3 = arg_2, LOW8(result) = is_drawing_native_usable(4u), !(uint8)result) ||
                    (LOW8(result) = is_inside_guarded_call(), !(uint8)result)) {
                    ++overlay_long_4846d8;
                    goto LABEL_45;
                }
                amount_24 = (float)(int)arg_1;
                amount_25 = (float)HIGH_INT32(arg_1);
                font_line_spacing_2 = pointer_1[8];
                vector_3.m128_f32[0] = (float)(int)arg_1 / (float)HIGH_INT32(arg_1);
                size_to_font_2 = scale_pixel_size_to_font(font_line_spacing_2, vector_3.m128_f32[0]);
                amount_4 = pointer_1[2];
                if (*((uint8 *)pointer_1 + 37)) {
                    amount_5 = pointer_1[8];
                    amount_26 = pointer_1[2];
                    amount_4 = amount_26 + (float)(measure_builtin_text_width((int64)(pointer_1 + 16), amount_5, vector_3.m128_f32[0]) *
                                                   *(float *)&int_16c744);
                }
                amount_26 = amount_4;
                pointer_4 = pointer_1 + 16;
                if (value_3 && find_text_tag_picture(&pointer_4, (float *)&pointer_3)) {
                    font_line_spacing = font_line_spacing_2 * *(float *)&int_16c878;
                    font_line_spacing_2 = font_line_spacing_2 * *(float *)&int_16c878;
                    do {
                        draw_clipped_sprite(
                            overlay_long_484718, (uint32)overlay_int_484720, *((uint32 *)pointer_1 + 7),
                            amount_26 - (float)(*((float *)&pointer_3 + 1) * size_to_font_2),
                            (float)(amount_15 * font_line_spacing) + pointer_1[3],
                            (float)((float)(*((float *)&pointer_3 + 1) + *((float *)&pointer_3 + 1)) + *(float *)&pointer_3) *
                                size_to_font_2,
                            (float)(*(float *)&int_16c594 - (float)(amount_15 + amount_15)) * font_line_spacing, AS(vec_f4, amount_16),
                            AS(vec_f4, amount_17), 0.0);
                        amount_26 = amount_26 + (float)(*(float *)&pointer_3 * size_to_font_2);
                        text_tag_picture = find_text_tag_picture(&pointer_4, (float *)&pointer_3);
                        font_line_spacing = font_line_spacing_2;
                    } while (text_tag_picture);
                }
                result = next_utf8_codepoint(&pointer_4);
                if ((int)result >= 0) {
                    value_4 = result;
                    do {
                        size_to_font = pointer_1[8];
                        compute_glyph_quad(value_4, &amount_20, AS(vec_f4, size_to_font), vector_3.m128_f32[0]);
                        amount_6 = amount_26;
                        if (value_4 && *(float *)&int_16c594 > (float)(amount_20 + amount_26) &&
                            (float)((float)(amount_20 + amount_26) + amount_21) > *(float *)&int_16c598) {
                            size_to_font_2 = size_to_font;
                            if (is_atlas_glyph_index(value_4)) {
                                draw_clipped_sprite(overlay_long_484718, (uint32)overlay_int_484720, *((uint32 *)pointer_1 + 7),
                                                    amount_20 + amount_26, pointer_1[3] + amount_22, amount_21, amount_23,
                                                    AS(vec_f4, vector_4.m128d_f64[0]),
                                                    AS(vec_f4, mm_unpackhi_pd(vector_4, vector_4).m128d_f64[0]), 0.0);
                                amount_6 = amount_26;
                                size_to_font = size_to_font_2;
                            } else {
                                draw_builtin_glyph_2 = draw_builtin_glyph(
                                    value_4, (int)(float)((float)(amount_21 * amount_24) + *(float *)&int_16c700),
                                    (int)(float)((float)(amount_23 * amount_25) + *(float *)&int_16c700), (int64)&value_5);
                                amount_6 = amount_26;
                                size_to_font = size_to_font_2;
                                if (draw_builtin_glyph_2) {
                                    draw_clipped_sprite(value_5, value_6, *((uint32 *)pointer_1 + 7), amount_20 + amount_26,
                                                        pointer_1[3] + amount_22, amount_21, amount_23, AS(vec_f4, amount_8),
                                                        AS(vec_f4, amount_9), 0.0);
                                    size_to_font = size_to_font_2;
                                    amount_6 = amount_26;
                                }
                            }
                        }
                        amount_26 = amount_6 + size_to_font;
                        result = next_utf8_codepoint(&pointer_4);
                        value_4 = result;
                    } while ((int)result >= 0);
                }
            }
            ++*((uint64 *)&overlay_block_4846b8 + 1);
            goto LABEL_45;
        }
        if (overlay_long_4846f0 && overlay_int_4846f8 && is_drawing_native_usable(4u) &&
            (uint8)draw_clipped_sprite(overlay_long_4846f0, (uint32)overlay_int_4846f8, *((uint32 *)pointer_1 + 7), pointer_1[2],
                                       pointer_1[3], pointer_1[4], pointer_1[5], AS(vec_f4, 0.0), AS(vec_f4, *(double *)&block_16b8d0),
                                       AS_DOUBLE((uint64) * ((uint32 *)pointer_1 + 6)))) {
            result = (int64)&overlay_block_4846b8;
            *(uint64 *)&overlay_block_4846b8 = overlay_block_4846b8 + 1;
        } else {
            result = (int64)&overlay_block_4846c8 + 8;
            ++*((uint64 *)&overlay_block_4846c8 + 1);
        }
    }
LABEL_45:
    overlay_long_484728 = 0;
    return result;
}

// Starts a draw batch, sets the budget and draws the overlay.
int64 draw_overlay_frame(void) {
    bool is_phone_open_2;
    int value_1, value_2, value_3;
    int64 result;

    overlay_byte_4846e1 = 0;
    if (has_icon_slots()) {
        is_phone_open_2 = is_phone_open();
        process_wanted_icons(is_phone_open_2);
    }
    if (flush_overlay_batch()) {
        value_1 = 400 - get_current_frame_value();
        value_2 = 360;
        if (value_1 < 360)
            value_2 = value_1;
        value_3 = 0;
        if (value_2 > 0)
            value_3 = value_2;
        overlay_int_4846e4 = value_3;
    }
    LOW8(result) = draw_onto_phone_screen();
    return result;
}

// Submits the queued draw calls through the hooked draw function.
char flush_overlay_batch(void) {
    int64 value_1, value_5;
    int value_2, value_3, value_4;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_5 = 0;
    overlay_byte_4846e0 = 0;
    if (overlay_byte_4846e9)
        return 0;
    overlay_byte_484724 = is_game_draw_call_hooked();
    if (!overlay_byte_484724 || (begin_draw_queue(), value_2 = 2600, !overlay_byte_484724)) {
        value_3 = 400 - get_current_frame_value();
        value_4 = 360;
        if (value_3 < 360)
            value_4 = value_3;
        value_2 = 0;
        if (value_4 > 0)
            value_2 = value_4;
    }
    overlay_int_4846e4 = value_2;
    mark_frame_ready();
    draw_blurred_windows(draw_queued_glyph_sprite);
    if (!overlay_byte_484724)
        return 0;
    finish_draw_queue(draw_queued_glyph_sprite, value_1, value_5);
    overlay_byte_484724 = 0;
    return 1;
}

// Stores the queue function and clears a flag.
int64 set_draw_queue_function(int64 arg_1) {
    overlay_byte_4846e1 = 0;
    return close_draw_queue_if_idle(arg_1);
}

// Stores whether drawing happens from the tick.
void set_tick_drawing_mode(char arg_1) {
    overlay_byte_4846e8 = arg_1;
}

// Stores whether overlay drawing is paused.
void set_overlay_paused(char arg_1) {
    overlay_byte_4846e9 = arg_1;
}

// Submits the draw frame from the tick when enabled. Careful: this C does not know where the original gets rdi
// from; the ELF uses the exact code.
void submit_overlay_tick(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (overlay_byte_4846ea == 1 && overlay_byte_4846e8) {
        submit_overlay_draw_lists();
        draw_screen_message();
        submit_draw_frame(value_1, value_2, value_3);
        if (is_game_draw_call_hooked())
            flush_overlay_batch();
    }
}

// Stores a picture dictionary pointer and count.
void set_font_dictionary(int64 arg_1, int arg_2) {
    overlay_long_4846f0 = arg_1;
    overlay_int_4846f8 = arg_2;
}

// Stores a second picture dictionary pointer and count.
void set_icon_dictionary(int64 arg_1, int arg_2) {
    overlay_long_484700 = arg_1;
    overlay_int_484708 = arg_2;
}

// Returns the first picture dictionary pointer.
int64 get_font_dictionary(void) {
    return overlay_long_4846f0;
}

// Stores the texture functions and notes whether drawing is possible.
int64 set_overlay_texture_functions(int64 arg_1, int arg_2, int64 arg_3) {
    bool is_drawing_native_usable_2;
    int64 result;
    char is_drawing_native_usable_3;
    int128 buffer_1[2];

    overlay_long_484718 = arg_1;
    overlay_int_484720 = arg_2;
    long_484710 = arg_3;
    get_menu_style(buffer_1);
    if (long_484710)
        is_drawing_native_usable_2 = is_drawing_native_usable(4u);
    else
        is_drawing_native_usable_2 = 0;
    is_drawing_native_usable_3 = is_drawing_native_usable_2;
    set_menu_style(buffer_1);
    set_screen_messages_enabled(is_drawing_native_usable_3);
    return result;
}

// Sets the backend, records capabilities and starts the drawing tick.
int64 init_overlay_drawing(uint64 *pointer_1) {
    uint32 overlay_capabilities;
    int64 value_1;
    int value_2;
    char value_3;
    int128 wide_1;
    uint64 *pointer_2;
    int128 buffer_1[2];
    uint64 buffer_2[3];

    ignore_overlay_setup_step();
    resolve_drawing_natives();
    overlay_capabilities = read_overlay_capabilities();
    buffer_2[1] = 0;
    wide_1 = 0;
    buffer_2[0] = prepare_overlay_frame;
    buffer_2[2] = render_overlay_with_backend;
    pointer_2 = buffer_2;
    if (pointer_1)
        pointer_2 = pointer_1;
    set_draw_backend(pointer_2);
    get_menu_style(buffer_1);
    value_1 = value_3 != 0;
    value_2 = (overlay_capabilities >> 8) & 1;
    if (!pointer_1)
        LOW8(value_1) = value_2;
    value_3 = value_1;
    set_menu_style(buffer_1);
    set_screen_messages_enabled(value_3);
    LOW8(pointer_1) = 1;
    if (!overlay_byte_4846ea) {
        LOW32(pointer_1) = 0;
        if (schedule_tick_callback(run_overlay_tick, 0)) {
            overlay_byte_4846ea = 1;
            LOW8(pointer_1) = 1;
        }
    }
    return (uint32)pointer_1;
}

extern _UNKNOWN inside_11c37c;

// Runs the overlay tick only while started. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 run_overlay_tick(void) {
    if (overlay_byte_4846ea != 1)
        continue_at(inside_11c37c);
    return reschedule_overlay_tick();
}

// Schedules the overlay tick again or marks it stopped.
int64 reschedule_overlay_tick(void) {
    int64 result;

    update_overlay_on_tick();
    LOW8(result) = schedule_tick_callback(run_overlay_tick, 0);
    if (!(uint8)result)
        overlay_byte_4846ea = 0;
    return result;
}

// Clears the overlay tick running flag.
void stop_overlay_tick(void) {
    overlay_byte_4846ea = 0;
}

// Returns the overlay tick running flag.
int64 is_overlay_tick_running(void) {
    return (uint8)overlay_byte_4846ea;
}

// On each tick builds the overlay and submits the draw frame. Careful: this C does not know where the original
// gets rdi from; the ELF uses the exact code.
int64 update_overlay_on_tick(void) {
    int64 value_1, value_2, result, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    clear_draw_list();
    if ((uint8)get_new_frame_flag())
        ignore_currently_held_buttons();
    update_controller_actions();
    LOW8(result) = update_and_draw_mod_menu();
    if (!overlay_byte_4846e8) {
        submit_overlay_draw_lists();
        draw_screen_message();
        return submit_draw_frame(value_1, value_2, value_3);
    }
    return result;
}

// Clears the overlay's stored functions and flags.
int64 reset_overlay_globals(void) {
    overlay_byte_4846e9 = 0;
    overlay_byte_4846e1 = 0;
    overlay_byte_484724 = 0;
    overlay_byte_4846e8 = 0;
    overlay_byte_4846ea = 0;
    clear_game_draw_hook_data();
    memset();
    overlay_long_4846f0 = 0;
    overlay_int_4846f8 = 0;
    overlay_long_484718 = 0;
    overlay_int_484720 = 0;
    overlay_long_484700 = 0;
    overlay_int_484708 = 0;
    long_484710 = 0;
    reset_guard_state();
    reset_guard_report_state();
    reset_overlay_renderer();
    reset_packed_texture_slots();
    reset_pad_read_hook();
    reset_overlay_picture_cache();
    clear_overlay_texture_list();
    reset_font_list();
    reset_shared_textures();
    reset_draw_queue();
    reset_controller_state();
    reset_mod_menu();
    reset_screen_messages();
    reset_overlay_draw_lists();
    reset_phone_screen_state();
    reset_overlay_texture_session();
    reset_blur_state();
    return reset_native_interface();
}

// Draws a rectangle with optional border and gradient through sprites.
int64 draw_rectangle_item(float *pointer_1, uint8 arg_1, double amount_1, double amount_2, double amount_3, double amount_4,
                          double amount_5, double amount_6, double amount_7, double amount_8) {
    float fmaxf_2, fmaxf_3;
    double amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, gradient_band, amount_15, amount_16;
    int value_1, value_2;
    int64 value_3, value_4, value_6, result;
    uint32 value_5, value_7;

    fmaxf_2 = pointer_1[5];
    *(uint64 *)&amount_9 = *((uint32 *)pointer_1 + 6);
    fmaxf_3 = AS(float, fmaxf(AS(vec_f4, fmaxf_2), AS(vec_f4, *(float *)&amount_9)));
    if (fmaxf_3 > 0.0) {
        value_1 = (int)(float)(*(float *)&int_16c700 + fmaxf_3);
        value_2 = *((uint16 *)pointer_1 + 8) | (*((uint8 *)pointer_1 + 18) << 16);
        *(uint64 *)&amount_10 = *(uint32 *)pointer_1;
        *(uint64 *)&amount_11 = *((uint32 *)pointer_1 + 1);
        *(uint64 *)&amount_12 = *((uint32 *)pointer_1 + 2);
        *(uint64 *)&amount_13 = *((uint32 *)pointer_1 + 3);
        if (fmaxf_2 < *(float *)&int_16c898 || *(float *)&amount_9 < *(float *)&int_16c898) {
            value_6 = overlay_long_484718;
            value_7 = overlay_int_484720;
            *(float *)&amount_9 = *(float *)&amount_9 / fmaxf_3;
            gradient_band = AS(double, compute_gradient_band(arg_1, AS(vec_f4, fmaxf_2 / fmaxf_3), *(float *)&amount_9));
            amount_14 = amount_9;
            value_5 = ((uint8)value_1 << 24) | value_2 & 0xFFFFFF;
            value_3 = value_6;
            value_4 = value_7;
            *(uint64 *)&amount_15 = LOW32(amount_10);
            *(uint64 *)&amount_16 = LOW32(amount_11);
            *(uint64 *)&amount_12 = LOW32(amount_12);
            *(uint64 *)&amount_13 = LOW32(amount_13);
        } else {
            value_3 = overlay_long_4846f0;
            value_4 = (uint32)overlay_int_4846f8;
            value_5 = ((uint8)value_1 << 24) | value_2 & 0xFFFFFF;
            amount_14 = *(double *)&block_16b8d0;
            gradient_band = 0.0;
            amount_15 = amount_10;
            amount_16 = amount_11;
        }
        return draw_clipped_sprite(value_3, value_4, value_5, amount_15, amount_16, amount_12, amount_13, AS(vec_f4, gradient_band),
                                   AS(vec_f4, amount_14), 0.0);
    }
    return result;
}

// Draws a sprite with a temporary clip rectangle.
int64 draw_sprite_item_clipped(int64 arg_1, uint32 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3, double amount_4,
                               double amount_5, double amount_6) {
    int64 result;

    overlay_long_484728 = arg_3;
    result = draw_clipped_sprite(*(uint64 *)arg_1, AT(uint32, arg_1, 8), arg_2, amount_1, amount_2, amount_3, amount_4,
                                 AS(vec_f4, AT(double, arg_1, 16)), AS(vec_f4, AT(double, arg_1, 24)), 0.0);
    overlay_long_484728 = 0;
    return result;
}

// Draws a picture item through the matching picture source.
int64 draw_picture_item(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1) {
    uint32 value_1, strip_packed_texture_flag_2;
    float amount_2;
    uint8 buffer_1[16];

    value_1 = AT(uint32, arg_1, 40);
    if (value_1 == (uint32)0x1FFFFFLL)
        return ((char (*)())read_camera_view_vectors)(arg_3, arg_2, AT(float, arg_1, 8), AT(float, arg_1, 12), AT(float, arg_1, 16),
                                                      AT(float, arg_1, 20));
    strip_packed_texture_flag_2 = strip_packed_texture_flag(value_1);
    if (!is_overlay_texture_id(strip_packed_texture_flag_2))
        return ((char (*)())fill_packed_texture_quad)(AT(uint32, arg_1, 40), arg_3, amount_1);
    memcpy_import();
    return prepare_overlay_texture_draw(strip_packed_texture_flag_2, buffer_1, strip_packed_texture_flag_2 != AT(uint32, arg_1, 40), arg_3,
                                        AS(vec_f4, amount_2), AS(vec_f4, (float)(int)arg_2 * AT(float, arg_1, 16)),
                                        AS(vec_f4, (float)HIGH_INT32(arg_2) * AT(float, arg_1, 20)));
}

// Clips a sprite to the rectangle and calls the game's sprite function.
int64 draw_clipped_sprite(int64 arg_1, uint32 arg_2, int arg_3, float fmaxf_2, float fmaxf_3, float amount_1, float amount_2,
                          vec_f4 vector_1_in, vec_f4 vector_2_in, float amount_3) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    float amount_4, fminf_2, amount_5, fmaxf_4, fminf_3, fmaxf_5, amount_6, amount_7;
    Vec128 vector_3, vector_4;
    char call_drawing_native_2;
    uint8 *pointer_1;
    uint8 buffer_1[120];

    amount_4 = fmaxf_2;
    vector_4 = mm_movelh_ps(vector_1, vector_2);
    if (overlay_int_4846e4 <= 0) {
        LOW32(pointer_1) = 0;
        return (uint32)pointer_1;
    }
    if (overlay_long_484728) {
        fmaxf_2 = AS(float, fmaxf(AS(vec_f4, fmaxf_2), AS(vec_f4, *(float *)overlay_long_484728)));
        fminf_2 = AS(float, fminf(AS(vec_f4, amount_4 + amount_1), AS(vec_f4, AT(float, overlay_long_484728, 8))));
        LOW8(pointer_1) = 1;
        if (fmaxf_2 >= fminf_2)
            return (uint32)pointer_1;
        amount_5 = (float)(vector_2.m128_f32[0] - vector_1.m128_f32[0]) / amount_1;
        vector_4.m128_f32[0] = (float)((float)(fmaxf_2 - amount_4) * amount_5) + vector_1.m128_f32[0];
        vector_4.m128_f32[2] = (float)((float)(fminf_2 - amount_4) * amount_5) + vector_1.m128_f32[0];
        fmaxf_4 = AS(float, fmaxf(AS(vec_f4, fmaxf_3), AS(vec_f4, AT(float, overlay_long_484728, 4))));
        fminf_3 = AS(float, fminf(AS(vec_f4, fmaxf_3 + amount_2), AS(vec_f4, AT(float, overlay_long_484728, 12))));
        if (fmaxf_4 >= fminf_3)
            return (uint32)pointer_1;
        fmaxf_5 = fmaxf_4;
        vector_3 = mm_sub_ps(vector_2, vector_1);
        amount_6 = mm_shuffle_ps(vector_1, vector_1, 85).m128_f32[0];
        vector_3.m128_f32[0] = mm_shuffle_ps(vector_3, vector_3, 85).m128_f32[0] / amount_2;
        vector_4.m128_f32[1] = (float)((float)(fmaxf_4 - fmaxf_3) * vector_3.m128_f32[0]) + amount_6;
        amount_7 = fminf_3 - fmaxf_3;
        fmaxf_3 = fmaxf_5;
        vector_4.m128_f32[3] = (float)(amount_7 * vector_3.m128_f32[0]) + amount_6;
        amount_1 = fminf_2 - fmaxf_2;
        amount_2 = fminf_3 - fmaxf_5;
    }
    pointer_1 = buffer_1;
    fill_sprite_arguments(arg_1, arg_2, vector_4.m128_f32, (uint8)arg_3, BYTE1(arg_3), BYTE2(arg_3), fmaxf_2, fmaxf_3, amount_1, amount_2,
                          amount_3);
    call_drawing_native_2 = call_drawing_native(4, buffer_1, 0xFu, 0);
    LOW8(pointer_1) = call_drawing_native_2 == 0;
    if (!call_drawing_native_2) {
        --overlay_int_4846e4;
        if (overlay_byte_484724)
            record_draw_queue_start();
    }
    return (uint32)pointer_1;
}

// Draws a white sprite with given alpha when sprite drawing is usable.
int64 draw_queued_glyph_sprite(int64 arg_1, uint32 arg_2, uint8 arg_3, float amount_1, float amount_2, float amount_3, float amount_4,
                               double amount_5, double amount_6) {
    if (is_drawing_native_usable(4u))
        return draw_clipped_sprite(arg_1, arg_2, (arg_3 << 24) | 0xFFFFFFu, amount_1, amount_2, amount_3, amount_4, AS(vec_f4, amount_5),
                                   AS(vec_f4, amount_6), 0.0);
    else
        return 0;
}

// Packs an icon slot number into bit fields of a draw value.
int64 encode_icon_slot_bits(uint32 arg_1) {
    int64 value_1, value_2, value_3;

    value_1 = (uint8)(arg_1 & 3) << 7;
    value_2 = (uint8)(arg_1 & 0xC) << 21;
    if (arg_1 >= 0x10) {
        value_2 = 0;
        value_1 = 0;
    }
    value_3 = 0x80008000000000LL;
    if (arg_1 >= 0x10)
        value_3 = 0;
    return value_1 | value_2 | value_3;
}

// Writes an icon's data into its slot with a version counter.
int64 store_icon_slot(int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2;
    uint64 *icon_slot;

    value_1 = 0;
    if (arg_1) {
        if (*(uint64 *)arg_2) {
            if (AT(uint32, arg_2, 8)) {
                icon_slot = find_icon_slot(arg_1);
                if (icon_slot || (value_1 = 0, (icon_slot = find_icon_slot(0)) != 0)) {
                    value_2 = (*(uint32 *)icon_slot)++;
                    icon_slot[1] = arg_1;
                    icon_slot[2] = *(uint64 *)arg_2;
                    *((uint32 *)icon_slot + 1) = AT(uint32, arg_2, 8);
                    icon_slot[3] = AT(uint64, arg_2, 16);
                    *(uint32 *)icon_slot = value_2 + 2;
                    LOW8(value_1) = 1;
                }
            }
        }
    }
    return value_1;
}

// Finds the slot belonging to a key among thirty-two.
void *find_icon_slot(int64 arg_1) {
    void *result;

    if (overlay_long_488348 == arg_1)
        return &overlay_data_488340;
    if (overlay_long_488368 == arg_1)
        return &overlay_data_488360;
    if (overlay_long_488388 == arg_1)
        return &overlay_data_488380;
    if (overlay_long_4883a8 == arg_1)
        return &overlay_data_4883a0;
    if (overlay_long_4883c8 == arg_1)
        return &overlay_data_4883c0;
    if (overlay_long_4883e8 == arg_1)
        return &overlay_data_4883e0;
    if (overlay_long_488408 == arg_1)
        return &overlay_data_488400;
    if (overlay_long_488428 == arg_1)
        return &overlay_data_488420;
    if (overlay_long_488448 == arg_1)
        return &overlay_data_488440;
    if (overlay_long_488468 == arg_1)
        return &overlay_data_488460;
    if (overlay_long_488488 == arg_1)
        return &overlay_data_488480;
    if (overlay_long_4884a8 == arg_1)
        return &overlay_data_4884a0;
    if (overlay_long_4884c8 == arg_1)
        return &overlay_data_4884c0;
    if (overlay_long_4884e8 == arg_1)
        return &overlay_data_4884e0;
    if (overlay_long_488508 == arg_1)
        return &overlay_data_488500;
    if (overlay_long_488528 == arg_1)
        return &overlay_data_488520;
    if (overlay_long_488548 == arg_1)
        return &overlay_data_488540;
    if (overlay_long_488568 == arg_1)
        return &overlay_data_488560;
    if (overlay_long_488588 == arg_1)
        return &overlay_data_488580;
    if (overlay_long_4885a8 == arg_1)
        return &overlay_data_4885a0;
    if (overlay_long_4885c8 == arg_1)
        return &overlay_data_4885c0;
    if (overlay_long_4885e8 == arg_1)
        return &overlay_data_4885e0;
    if (overlay_long_488608 == arg_1)
        return &overlay_data_488600;
    if (overlay_long_488628 == arg_1)
        return &overlay_data_488620;
    if (overlay_long_488648 == arg_1)
        return &overlay_data_488640;
    if (overlay_long_488668 == arg_1)
        return &overlay_data_488660;
    if (overlay_long_488688 == arg_1)
        return &overlay_data_488680;
    if (overlay_long_4886a8 == arg_1)
        return &overlay_data_4886a0;
    if (overlay_long_4886c8 == arg_1)
        return &overlay_data_4886c0;
    if (overlay_long_4886e8 == arg_1)
        return &overlay_data_4886e0;
    if (overlay_long_488708 == arg_1)
        return &overlay_data_488700;
    result = 0;
    if (overlay_long_488728 == arg_1)
        return &overlay_data_488720;
    return result;
}

// Tells whether a key is present in the slot table.
char is_icon_slot_key(int64 arg_1, int64 arg_2) {
    int64 value_1, value_5;
    int value_2, value_4;
    char value_3;
    char *text_1;

    if (!arg_1)
        return 0;
    text_1 = (char *)&overlay_data_488360;
    value_1 = 1024;
    while (1) {
        value_2 = *((uint32 *)text_1 - 8);
        if ((value_2 & 1) == 0 && *((uint64 *)text_1 - 3) == arg_1)
            break;
        value_2 = *(uint32 *)text_1;
        if ((*(uint32 *)text_1 & 1) == 0 && *((uint64 *)text_1 + 1) == arg_1)
            goto LABEL_12;
        text_1 += 64;
        value_1 -= 64;
        if (!value_1) {
            value_3 = 0;
            return value_2 & value_3;
        }
    }
    text_1 -= 32;
LABEL_12:
    value_4 = *((uint32 *)text_1 + 1);
    value_5 = *((uint64 *)text_1 + 3);
    if (*(uint32 *)text_1 == value_2) {
        *(uint64 *)arg_2 = *((uint64 *)text_1 + 2);
        AT(uint32, arg_2, 8) = value_4;
        AT(uint64, arg_2, 16) = value_5;
        value_3 = 1;
        LOW8(value_2) = 1;
    } else {
        value_3 = 1;
        LOW8(value_2) = 0;
    }
    return value_2 & value_3;
}

// Empties the slot of a key.
char clear_icon_slot(int64 arg_1) {
    int value_1;
    uint64 *icon_slot;

    icon_slot = find_icon_slot(arg_1);
    if (!icon_slot)
        return 0;
    value_1 = (*(uint32 *)icon_slot)++;
    icon_slot[1] = 0;
    icon_slot[2] = 0;
    *((uint32 *)icon_slot + 1) = 0;
    icon_slot[3] = 0;
    *(uint32 *)icon_slot = value_1 + 2;
    return 1;
}

// Empties every used icon slot.
int64 clear_all_icon_slots(void) {
    int64 result;
    int value_1;

    for (result = 0; result != 1024; result += 32) {
        if (*(uint64 *)((char *)&overlay_data_488340 + result + 8)) {
            value_1 = *(uint32 *)((char *)&overlay_data_488340 + result);
            *(uint32 *)((char *)&overlay_data_488340 + result) = value_1 + 1;
            *(uint64 *)((char *)&overlay_data_488340 + result + 8) = 0;
            *(uint64 *)((char *)&overlay_data_488340 + result + 16) = 0;
            *(uint32 *)((char *)&overlay_data_488340 + result + 4) = 0;
            *(uint64 *)((char *)&overlay_data_488340 + result + 24) = 0;
            *(uint32 *)((char *)&overlay_data_488340 + result) = value_1 + 2;
        }
    }
    return result;
}

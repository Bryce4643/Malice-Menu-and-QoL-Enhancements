// ============================================================================
//  Windows Graphics
//  GDI and GDI+: drawing into pictures.
//
//  In this file:
//    Windows Graphics                             129
// ============================================================================

#include "functions.h"

// ============================================================================
//  Windows Graphics
// ============================================================================

// Refuses the present hook because there is no Direct3D 12.
int64 presentRegister(void) {
    log_unsupported_picture_call(aPresentregiste, (int)aThereIsNoDirec);
    return 0;
}

// Returns zero.
int64 return_zero_fourth(void) {
    return 0;
}

// Returns zero.
int64 return_zero_fifth(void) {
    return 0;
}

// Logs that the game's image is already known.
int64 gameImageSet(void) {
    log_unsupported_picture_call(aGameimageset, (int)aTheGameSImageI);
    return 0;
}

// ANSI CreateFont entry.
int64 PC_CALL CreateFontA(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_font_ansi_to_wide)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Converts the face name and calls CreateFontW.
int64 create_font_ansi_to_wide(uint32 arg_1, uint32 arg_2, uint32 arg_3, uint32 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_2;
    uint32 value_3, value_4, value_5;
    uint64 value_6;
    int64 (*value_1)(uint8 *, uint64, uint64, uint64, uint64, uint64);
    uint8 buffer_1[520];
    uint8 *pointer_1;

    value_4 = arg_4;
    value_3 = arg_2;
    value_5 = arg_1;
    if (windows_graphics_byte_3bf838 == 1) {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint64, uint64, uint64))windows_graphics_long_3bf830;
    } else {
        value_1 = (int64 (*)(uint8 *, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aCreatefontw);
        windows_graphics_long_3bf830 = (int64)value_1;
        windows_graphics_byte_3bf838 = 1;
    }
    convert_ansi_argument(buffer_1, value_6);
    value_2 = value_1(buffer_1, value_6, value_3, value_5, arg_3, value_4);
    if (pointer_1 != buffer_1 && (uint64)pointer_1 >= 0x10000)
        free();
    return value_2;
}

// Returns the table of exported drawing functions.
char **get_gdi_export_table(void) {
    return &windows_graphics_pointer_1f2be0;
}

extern _UNKNOWN inside_c0309;

// Returns the state of a device context handle, or null. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 get_device_context_data(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_c0309);
    return (int64)check_device_context_object((uint32 *)arg_1);
}

// Checks a device context's type mark and returns its data part.
uint32 *check_device_context_object(uint32 *translate_image_address_2) {
    bool is_memory_readable_2;
    uint32 *pointer_1;
    uint32 *result;

    is_memory_readable_2 = is_memory_readable(translate_image_address_2, 40);
    pointer_1 = 0;
    if (is_memory_readable_2 && *translate_image_address_2 == 1448100931)
        pointer_1 = translate_image_address_2;
    result = pointer_1 + 4;
    if (!pointer_1)
        return 0;
    return result;
}

extern _UNKNOWN inside_c0341;

// Returns a font object if the handle is one. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 get_font_object(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_c0341);
    return (int64)check_font_type_mark((uint32 *)arg_1);
}

// Checks readability and type mark of a font object.
uint32 *check_font_type_mark(uint32 *translate_image_address_2) {
    uint32 *result;

    if (!is_memory_readable(translate_image_address_2, 16))
        return 0;
    result = 0;
    if (*translate_image_address_2 == 1448101460)
        return translate_image_address_2;
    return result;
}

// Gets the pixels and size of the bitmap selected in a device context.
int64 get_selected_bitmap_info(int64 arg_1) {
    int64 value_1, result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!arg_1)
        return 0;
    LOW8(result) = copy_selected_bitmap_info(arg_1, value_1);
    return result;
}

// Copies the selected bitmap's description out of a device context.
char copy_selected_bitmap_info(int64 translate_image_address_2, int64 arg_1) {
    int64 value_1, value_2;

    if (!is_memory_readable(translate_image_address_2, 40))
        return 0;
    if (*(uint32 *)translate_image_address_2 != 1448100931)
        return 0;
    value_1 = AT(uint64, translate_image_address_2, 8);
    if (!AT(uint64, value_1, 8))
        return 0;
    value_2 = value_1 + 8;
    AT(uint64, arg_1, 16) = AT(uint64, value_2, 16);
    *(uint128 *)arg_1 = *(uint128 *)value_2;
    return 1;
}

// Allocates a device context with the default bitmap and font.
int64 create_compatible_dc(void) {
    uint64 malloc_2;
    void *default_font_object;

    malloc_2 = malloc(40);
    if (malloc_2) {
        default_font_object = get_default_font_object();
        *(uint32 *)malloc_2 = 1448100931;
        AT(uint64, malloc_2, 8) = aMbpv;
        AT(uint64, malloc_2, 16) = default_font_object;
        AT(uint64, malloc_2, 24) = 0xFFFFFF00000000LL;
        AT(uint32, malloc_2, 32) = 0;
        AT(uint8, malloc_2, 36) = 1;
    }
    return malloc_2;
}

// Deletes a device context and releases its selected bitmap.
int64 delete_device_context(int64 translate_image_address_2) {
    uint32 value_1;
    char *text_1;

    value_1 = 0;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 40) &&
        *(uint32 *)translate_image_address_2 == 1448100931) {
        text_1 = *(char **)(translate_image_address_2 + 8);
        if (text_1 != aMbpv)
            release_selected_bitmap(text_1);
        free();
        return 1;
    }
    return value_1;
}

// Unselects a bitmap and frees it if deletion was pending.
int64 release_selected_bitmap(int64 arg_1) {
    int64 result;

    AT(uint8, arg_1, 32) = 0;
    if (AT(uint8, arg_1, 33))
        return free_bitmap_object(arg_1);
    skip_bitmap_release();
    return result;
}

// Frees a bitmap object.
int64 free_bitmap_object(int64 arg_1) {
    free();
    return free();
}

// Empty routine called when releasing a bitmap.
void skip_bitmap_release(void) {
    ;
}

// SelectObject: puts a bitmap into a device context and returns the old one.
char *select_bitmap_object(uint32 *translate_image_address_2, char *translate_image_address_3) {
    uint32 *pointer_1;
    char *text_1;
    char *result;

    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 40)) {
        pointer_1 = 0;
        if (*translate_image_address_2 == 1448100931)
            pointer_1 = translate_image_address_2;
    } else {
        pointer_1 = 0;
    }
    if (!translate_image_address_3)
        return 0;
    text_1 = 0;
    if (is_memory_readable(translate_image_address_3, 40) && *(uint32 *)translate_image_address_3 == 1448100429)
        text_1 = translate_image_address_3;
    if (!pointer_1)
        return 0;
    if (is_memory_readable(translate_image_address_3, 16) && *(uint32 *)translate_image_address_3 == 1448101460) {
        result = (char *)*((uint64 *)pointer_1 + 2);
        *((uint64 *)pointer_1 + 2) = translate_image_address_3;
        return result;
    }
    if (!text_1)
        return 0;
    result = (char *)*((uint64 *)pointer_1 + 1);
    if (result != aMbpv)
        result[32] = 0;
    *((uint64 *)pointer_1 + 1) = text_1;
    text_1[32] = text_1 != aMbpv;
    return result;
}

// DeleteObject for bitmaps and fonts, deferring a selected bitmap.
int64 delete_gdi_object(char *translate_image_address_2) {
    int64 value_1;
    char *text_1;

    if (!translate_image_address_2) {
        text_1 = 0;
        return text_1 != 0;
    }
    text_1 = 0;
    if (is_memory_readable(translate_image_address_2, 40) && *(uint32 *)translate_image_address_2 == 1448100429)
        text_1 = translate_image_address_2;
    if (is_memory_readable(translate_image_address_2, 16) && *(uint32 *)translate_image_address_2 == 1448101460) {
        LOW32(value_1) = 1;
        if (get_default_font_object() != translate_image_address_2)
            free();
        return (uint32)value_1;
    }
    if (!text_1 || text_1 == aMbpv)
        return text_1 != 0;
    text_1[33] = 1;
    LOW32(value_1) = 1;
    if (!text_1[32])
        release_selected_bitmap(text_1);
    return (uint32)value_1;
}

// Creates a 32-bit bitmap in memory and returns its pixel pointer. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 create_dib_section(int64 arg_1, int64 arg_2, int arg_3, int64 *pointer_1, int arg_4, int arg_5) {
    int64 value_3, calloc_2, value_5;
    int value_1, value_4;
    uint32 value_2;
    uint64 malloc_2;

    if (!arg_2) {
        if (pointer_1)
            *pointer_1 = 0;
        goto LABEL_18;
    }
    value_1 = AT(uint32, arg_2, 8);
    value_2 = -value_1;
    if (value_1 > 0)
        value_2 = AT(uint32, arg_2, 8);
    if (!pointer_1 || (*pointer_1 = 0, AT(uint16, arg_2, 14) != 32) || (value_3 = AT(uint32, arg_2, 4), (int)value_3 <= 0) || !value_1 ||
        (uint32)value_3 > 0x2000 || value_2 >= 0x2001) {
    LABEL_18:
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
    if (AT(int, arg_2, 8) > 0 && !windows_graphics_byte_3d82c9) {
        windows_graphics_byte_3d82c9 = 1;
        write_log_line_cc1cc(aBottomUpBitmap, arg_2, arg_3, value_3, arg_4, arg_5, value_5);
    }
    malloc_2 = malloc(40);
    value_4 = AT(uint32, arg_2, 4);
    calloc_2 = calloc(value_4 * (uint64)value_2, 4u);
    if (!malloc_2 || !calloc_2) {
        write_log_line_cc1cc("no memory for a window of %dx%d", value_4, value_2);
        free();
        free();
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
        return 0;
    }
    *(uint32 *)malloc_2 = 1448100429;
    AT(uint64, malloc_2, 8) = calloc_2;
    AT(uint32, malloc_2, 16) = value_4;
    AT(uint32, malloc_2, 20) = value_2;
    AT(uint32, malloc_2, 24) = value_4;
    AT(uint16, malloc_2, 32) = 0;
    *pointer_1 = calloc_2;
    return malloc_2;
}

// Returns true without doing anything.
int64 report_gdi_success(void) {
    return 1;
}

// Returns the table of exported GDI text functions.
char ***get_gdi_text_export_table(void) {
    return &windows_graphics_pointer_1f2c78;
}

// Returns the built-in default font object.
void *get_default_font_object(void) {
    return &data_1f2c88;
}

// Table entry that forwards CreateFontW to the common trampoline.
int64 PC_CALL CreateFontW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())create_font_from_face)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards ExtTextOutW to the common trampoline.
int64 PC_CALL ExtTextOutW(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())draw_ext_text_wide)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Makes a font object with pixel size, weight and family guessed from the face name.
int64 create_font_from_face(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    uint64 malloc_2;
    float amount_1;
    int16 value_1, value_3;
    bool value_2;
    char wide_name_contains_2, wide_name_contains_3;
    int value_4;
    uint16 *pointer_1;

    malloc_2 = malloc(16);
    if (malloc_2) {
        if (arg_1 < 0) {
            amount_1 = (float)-arg_1;
        } else if (arg_1) {
            amount_1 = (float)arg_1 / *(float *)&int_16c5f0;
        } else {
            amount_1 = *(float *)&windows_graphics_int_16ca04;
        }
        value_1 = 700;
        if (arg_5 <= 649 && !(uint8)wide_name_contains(pointer_1) && !(uint8)wide_name_contains(pointer_1)) {
            value_1 = 600;
            if (arg_5 <= 549) {
                value_1 = 400;
                if ((uint8)wide_name_contains(pointer_1))
                    value_1 = 600;
            }
        }
        value_3 = value_1;
        value_2 = arg_6 != 0;
        wide_name_contains_2 = 1;
        wide_name_contains_3 = 1;
        if (!(uint8)wide_name_contains(pointer_1) && !(uint8)wide_name_contains(pointer_1))
            wide_name_contains_3 = wide_name_contains(pointer_1);
        if (!(uint8)wide_name_contains(pointer_1) && !(uint8)wide_name_contains(pointer_1))
            wide_name_contains_2 = wide_name_contains(pointer_1);
        *(uint32 *)malloc_2 = 1448101460;
        AT(float, malloc_2, 4) = amount_1;
        AT(uint16, malloc_2, 8) = value_3;
        AT(uint8, malloc_2, 10) = value_2;
        AT(uint8, malloc_2, 11) = wide_name_contains_3;
        AT(uint8, malloc_2, 12) = wide_name_contains_2;
        AT(uint8, malloc_2, 13) = value_4 == 3;
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 8;
    }
    return malloc_2;
}

// Creates a font from a wide LOGFONT structure.
int64 create_font_indirect_wide(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 i;
    int16 value_1, value_2;
    uint128 buffer_1[4];

    if (arg_1) {
        ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
        value_2 = 0;
        for (i = 0; i != 32; ++i) {
            value_1 = *(uint16 *)(arg_1 + 2 * i + 28);
            if (!value_1)
                break;
            *((uint16 *)buffer_1 + i) = value_1;
        }
        return create_font_from_face(*(uint32 *)arg_1, arg_2, (int)buffer_1, AT(uint8, arg_1, 26), AT(uint32, arg_1, 16),
                                     AT(uint8, arg_1, 20));
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Creates a font from a narrow LOGFONT structure.
int64 create_font_indirect_ansi(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 i;
    int16 value_1;
    uint128 buffer_1[4];

    if (arg_1) {
        ((int64 (*)())memset)(buffer_1, 0, sizeof(buffer_1));
        value_1 = 0;
        for (i = 0; i != 32; ++i) {
            if (!*(uint8 *)(arg_1 + i + 28))
                break;
            *((uint16 *)buffer_1 + i) = *(char *)(arg_1 + i + 28);
        }
        return create_font_from_face(*(uint32 *)arg_1, arg_2, (int)buffer_1, AT(uint8, arg_1, 26), AT(uint32, arg_1, 16),
                                     AT(uint8, arg_1, 20));
    } else {
        *(uint32 *)(get_current_thread_block() + 7820) = 87;
        return 0;
    }
}

// Returns the default font for stock font ids, else nothing.
void *get_stock_object(int arg_1) {
    void *result;

    result = &data_1f2c88;
    if (arg_1 == 15)
        result = 0;
    if ((uint32)(arg_1 - 10) >= 8)
        return 0;
    return result;
}

// Places a wide text line by alignment and draws it into the selected bitmap.
int64 draw_text_line_wide(int64 arg_1, int arg_2, int arg_3, int64 arg_4, uint32 arg_5) {
    double text_width, text_width_2, amount_1;
    char drawing_target;
    int64 result;
    float amount_2;
    int value_1, value_2;
    Vec128 vector_1, vector_2;
    int64 *pointer_1;
    uint32 *pointer_2;
    uint64 buffer_1[2];
    char buffer_2[8];
    int64 *pointer_3;
    uint32 *pointer_4;

    drawing_target = get_drawing_target(arg_1, (int64 *)&pointer_3, buffer_2);
    result = 0;
    if (drawing_target && (arg_4 || !arg_5)) {
        pointer_1 = pointer_3;
        if (*pointer_3 && get_font_object(*pointer_3))
            pointer_2 = (uint32 *)*pointer_1;
        else
            pointer_2 = (uint32 *)&data_1f2c88;
        pointer_4 = pointer_2;
        *(float *)&text_width = measure_text_width(arg_4, arg_5, pointer_2, text_width);
        text_width_2 = text_width;
        HIGH32(amount_1) = 0;
        if ((~*((uint8 *)pointer_1 + 16) & 6) != 0) {
            amount_2 = 0.0;
            if ((pointer_1[2] & 2) == 0)
                goto LABEL_12;
        } else {
            *(float *)&text_width_2 = *(float *)&text_width_2 * *(float *)&int_16c700;
        }
        amount_2 = *(float *)&text_width_2;
    LABEL_12:
        value_1 = pointer_1[2] & 0x18;
        if (value_1 == 8) {
            vector_2 = (Vec128)pointer_4[1];
            vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c5f0;
            *(uint64 *)&text_width_2 = mm_round_ss(vector_2, vector_2, 10).m128_u64[0];
        } else {
            value_2 = 0;
            if (value_1 != 24) {
            LABEL_17:
                buffer_1[0] = 0;
                *(float *)&amount_1 = (float)arg_2 - amount_2;
                ((void (*)(char *, int64 *, uint64, int64, uint64, uint64 *, double, double))draw_text_into_bitmap)(
                    buffer_2, pointer_1, (uint32)(arg_3 - value_2), arg_4, arg_5, buffer_1, amount_1, text_width_2);
                return 1;
            }
            vector_1 = (Vec128)pointer_4[1];
            vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c6f4) + *(float *)&int_16c700;
            *(uint64 *)&text_width_2 = mm_round_ss(vector_1, vector_1, 9).m128_u64[0];
        }
        value_2 = (int)*(float *)&text_width_2;
        goto LABEL_17;
    }
    return result;
}

// Gets a device context's data and optionally its bitmap.
char get_drawing_target(int64 arg_1, int64 *pointer_1, int64 arg_2) {
    int64 device_context_data;

    ensure_font_weights_loaded();
    device_context_data = get_device_context_data(arg_1);
    *pointer_1 = device_context_data;
    if (!device_context_data)
        return 0;
    if (arg_2)
        return get_selected_bitmap_info(arg_1);
    return 1;
}

// Converts narrow text to wide and draws it.
int64 draw_text_out_ansi(int64 arg_1, uint32 arg_2, uint32 arg_3, int64 arg_4, uint32 utf8_to_utf16) {
    int64 value_1, malloc_3;
    uint64 malloc_2;
    uint32 utf8_to_utf16_2, draw_text_line_wide_2;

    value_1 = 1;
    if ((int)utf8_to_utf16 > 0)
        value_1 = utf8_to_utf16;
    malloc_2 = malloc(2 * value_1);
    malloc_3 = malloc_2;
    if (malloc_2) {
        if ((int)utf8_to_utf16 <= 0)
            utf8_to_utf16_2 = 0;
        else
            utf8_to_utf16_2 = convert_utf8_to_utf16(65001, 0, arg_4, utf8_to_utf16, malloc_2, utf8_to_utf16);
        draw_text_line_wide_2 = draw_text_line_wide(arg_1, arg_2, arg_3, malloc_3, utf8_to_utf16_2);
    } else {
        draw_text_line_wide_2 = 0;
    }
    free();
    return draw_text_line_wide_2;
}

// ExtTextOutW argument shuffle into the wide text drawing routine.
int64 draw_ext_text_wide(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint32 a5a;

    return draw_text_line_wide(arg_1, arg_2, arg_3, arg_6, a5a);
}

// Returns width and height of a wide string.
int64 get_text_extent_wide(int64 arg_1, int64 arg_2, int arg_3, double *pointer_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 result;
    Vec128 vector_2;
    int64 *device_context_data;
    uint32 *pointer_2;

    ensure_font_weights_loaded();
    device_context_data = (int64 *)get_device_context_data(arg_1);
    result = 0;
    if (pointer_1 && device_context_data && (arg_2 || !arg_3)) {
        if (*device_context_data && get_font_object(*device_context_data))
            pointer_2 = (uint32 *)*device_context_data;
        else
            pointer_2 = (uint32 *)&data_1f2c88;
        vector_1.m128_f32[0] = measure_text_width(arg_2, arg_3, pointer_2, *(double *)vector_1.m128_u64);
        vector_2 = (Vec128)pointer_2[1];
        vector_2.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&int_16c5f0;
        mm_storel_ps(pointer_1, (Vec128)mm_cvttps_epi32(mm_round_ps(mm_insert_ps(vector_1, vector_2, 16), 10)));
        return 1;
    }
    return result;
}

// Returns width and height of a narrow string.
int64 get_text_extent_ansi(int64 arg_1, int64 arg_2, uint32 utf8_to_utf16, int64 arg_3) {
    int64 value_1, utf8_to_utf16_2;
    uint64 malloc_2, malloc_3;
    uint32 text_extent_wide;

    value_1 = 1;
    if ((int)utf8_to_utf16 > 0)
        value_1 = utf8_to_utf16;
    malloc_2 = malloc(2 * value_1);
    malloc_3 = malloc_2;
    if (malloc_2) {
        if ((int)utf8_to_utf16 <= 0)
            utf8_to_utf16_2 = 0;
        else
            utf8_to_utf16_2 = (uint32)convert_utf8_to_utf16(65001, 0, arg_2, utf8_to_utf16, malloc_2, utf8_to_utf16);
        text_extent_wide = ((int64 (*)())get_text_extent_wide)(arg_1, malloc_3, utf8_to_utf16_2, arg_3);
    } else {
        text_extent_wide = 0;
    }
    free();
    return text_extent_wide;
}

// DrawTextW: wraps, aligns and draws or measures text in a rectangle.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/windows_graphics.s.
int64 draw_formatted_text_wide(int64 arg_1, uint16 *pointer_1, int arg_2, const Vec128 *pointer_2, int arg_3) {
    uint32 value_1, value_19;
    char drawing_target;
    int value_2, value_3, value_5, value_9, value_11, value_12, value_13, value_14, value_15, value_23, value_24, value_33, value_34;
    int16 value_4, value_6, value_10;
    uint64 malloc_2, value_8, value_17, value_25, i, value_28, value_29, value_30, malloc_3;
    int64 value_7, value_16, value_18, value_21, value_26, value_27, value_32;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    float glyph_advance, amount_2, fmaxf_2;
    int32 value_20, value_22;
    double amount_1;
    int128 wide_1;
    uint32 value_31;
    int128 *pointer_3;
    uint16 *pointer_4;
    uint8 *pointer_5;
    uint8 *pointer_6;
    float *pointer_7;
    uint64 buffer_1[88];
    uint32 buffer_2[190];
    int64 *pointer_8;
    void **pointer_9;
    uint8 *pointer_10;
    const Vec128 *pointer_11;

    pointer_3 = &wide_1;
    wide_1 = 0;
    value_27 = 0;
    value_1 = 0;
    value_34 = arg_3;
    if ((arg_3 & 0x400) != 0)
        pointer_3 = 0;
    drawing_target = get_drawing_target(arg_1, (int64 *)&pointer_8, pointer_3);
    pointer_11 = pointer_2;
    if (pointer_2 && pointer_1 && drawing_target) {
        if (arg_2 < 0) {
            arg_2 = -1;
            pointer_4 = pointer_1;
            do
                ++arg_2;
            while (*pointer_4++ != 0);
        }
        malloc_3 = malloc(4096);
        if (malloc_3) {
            value_2 = 0;
            if (arg_2) {
                value_3 = 0;
                value_4 = value_34;
                malloc_2 = malloc_3;
                do {
                    value_5 = (uint16)pointer_1[value_3];
                    if (value_5 != 13) {
                        if (value_5 != 38 || (value_4 & 0x800) != 0 || (++value_3, value_3 < arg_2)) {
                            value_6 = 32;
                            if (pointer_1[value_3] != 10)
                                value_6 = pointer_1[value_3];
                            if ((value_4 & 0x20) == 0)
                                value_6 = pointer_1[value_3];
                            value_7 = value_2++;
                            *(uint16 *)(malloc_2 + 2 * value_7) = value_6;
                        }
                    }
                    ++value_3;
                } while (value_3 < arg_2 && value_2 < 2048);
            }
            pointer_9 = (void **)pointer_8;
            if (*pointer_8 && get_font_object(*pointer_8))
                pointer_5 = *pointer_9;
            else
                pointer_5 = &data_1f2c88;
            pointer_10 = pointer_5;
            init_text_rasterizer(buffer_1, pointer_5, 0.0);
            amount_2 = (float)(pointer_11->m128i_i32[2] - pointer_11->m128i_i32[0]);
            if (value_2 <= 0) {
                value_19 = 0;
                fmaxf_2 = 0.0;
                value_10 = value_34;
                pointer_6 = pointer_10;
            } else {
                value_8 = 0;
                fmaxf_2 = 0.0;
                value_9 = 0;
                value_10 = value_34;
                pointer_6 = pointer_10;
                do {
                    value_28 = value_8;
                    value_11 = -1;
                    vector_1 = 0;
                    vector_2.m128_i32[0] = 0;
                    value_33 = value_9;
                    value_12 = value_9;
                    do {
                        value_13 = value_12;
                        value_14 = *(uint16 *)(malloc_3 + 2LL * value_12);
                        if (value_14 == 10)
                            break;
                        ++value_12;
                        value_31 = vector_2.m128_i32[0];
                        LOW32(value_32) = vector_1.m128_i32[0];
                        if ((uint32)(value_14 - 55296) <= 0x3FF && value_12 < value_2) {
                            value_15 = *(uint16 *)(malloc_3 + 2LL * value_12);
                            if ((*(uint16 *)(malloc_3 + 2LL * value_12) & 0xFC00) == 0xDC00) {
                                value_12 = value_13 + 2;
                                value_14 = ((value_14 - 55296) << 10) + value_15 + 9216;
                            }
                        }
                        glyph_advance = measure_glyph_advance(value_14, buffer_1);
                        value_16 = 0;
                        pointer_6 = pointer_10;
                        vector_2 = (Vec128)(uint32)value_32;
                        if (value_14 == 32)
                            value_11 = value_13;
                        else
                            vector_2 = (Vec128)value_31;
                        LOW8(value_16) = pointer_10[12] == 0;
                        vector_1.m128_f32[0] = (float)(glyph_advance * data_16d2d0[value_16]) + *(float *)&value_32;
                        value_10 = value_34;
                        if ((value_34 & 0x10) != 0 && vector_1.m128_f32[0] > amount_2 && value_13 > value_33 && value_14 != 32) {
                            value_12 = value_11 + 1;
                            if (value_11 > value_33) {
                                value_13 = value_11;
                            } else {
                                value_12 = value_13;
                                vector_2 = (Vec128)(uint32)value_32;
                            }
                            vector_1 = vector_2;
                            break;
                        }
                        value_13 = value_12;
                    } while (value_12 < value_2);
                    value_17 = value_28;
                    value_18 = 3 * value_28;
                    *((uint32 *)&buffer_1[87] + value_18) = value_33;
                    *((uint32 *)&buffer_1[87] + value_18 + 1) = value_13;
                    buffer_2[value_18] = vector_1.m128_i32[0];
                    if (value_12 >= value_2)
                        value_9 = value_12;
                    else
                        value_9 = value_12 + (*(uint16 *)(malloc_3 + 2LL * value_12) == 10);
                    value_19 = value_17 + 1;
                    vector_3 = mm_cmpunord_ss((Vec128)LOW32(fmaxf_2), (Vec128)LOW32(fmaxf_2));
                    value_20 = vector_3.m128_i32[0] & vector_1.m128_i32[0];
                    vector_1.m128_f32[0] = fmaxf(vector_1.m128_f32[0], fmaxf_2);
                    LOW32(fmaxf_2) = mm_andnot_ps(vector_3, vector_1).m128_u32[0] | value_20;
                    if (value_9 >= value_2)
                        break;
                    value_8 = value_17 + 1;
                } while (value_17 < 0x3F);
            }
            vector_4 = (Vec128) * ((uint32 *)pointer_6 + 1);
            vector_4.m128_f32[0] = vector_4.m128_f32[0] * *(float *)&int_16c5f0;
            value_21 = value_19 * (int)mm_round_ss(vector_4, vector_4, 10).m128_f32[0];
            if ((value_10 & 0x400) != 0)
                pointer_11->m128i_i64[1] =
                    mm_add_epi32(mm_insert_epi32(mm_cvtsi32_si128((int)mm_round_ss((Vec128)0LL, (Vec128)LOW32(fmaxf_2), 10).m128_f32[0]),
                                                 value_21, 1),
                                 mm_loadl_epi64(pointer_11))
                        .m128i_u64[0];
            if ((~(uint8)value_10 & 0x24) != 0) {
                if ((~(uint8)value_10 & 0x28) != 0)
                    value_22 = pointer_11->m128i_i32[1];
                else
                    value_22 = pointer_11->m128i_i32[3] - value_21;
            } else {
                value_22 = (pointer_11->m128i_i32[3] + pointer_11->m128i_i32[1] - (int)value_21) / 2;
            }
            value_32 = value_21;
            value_29 = 0;
            value_30 = *((uint64 *)&wide_1 + 1);
            if ((value_10 & 0x100) == 0) {
                value_23 = pointer_11->m128i_i32[2];
                value_24 = pointer_11->m128i_i32[3];
                if (SDWORD2(wide_1) < value_23)
                    value_23 = DWORD2(wide_1);
                if (HIGH_INT32(wide_1) < value_24)
                    value_24 = HIGH32(wide_1);
                value_29 = mm_max_epi32((Vec128)0LL, mm_loadl_epi64(pointer_11)).m128i_u64[0];
                value_30 = JOIN64(value_24, value_23);
            }
            if ((value_10 & 0x400) == 0 && value_19) {
                value_25 = value_19;
                pointer_7 = (float *)buffer_2;
                for (i = 0; i < value_25; ++i) {
                    HIGH32(amount_1) = 0;
                    *(float *)&amount_1 = (float)pointer_11->m128i_i32[0];
                    if ((value_10 & 1) != 0) {
                        *(float *)&amount_1 = *(float *)&amount_1 + (float)((float)(amount_2 - *pointer_7) * *(float *)&int_16c700);
                    } else if ((value_10 & 2) != 0) {
                        *(float *)&amount_1 = (float)(*(float *)&amount_1 + amount_2) - *pointer_7;
                    }
                    vector_5 = (Vec128) * ((uint32 *)pointer_6 + 1);
                    vector_5.m128_f32[0] = vector_5.m128_f32[0] * *(float *)&int_16c5f0;
                    vector_5.m128_u64[0] = mm_round_ss(vector_5, vector_5, 10).m128_u64[0];
                    draw_text_into_bitmap(&wide_1, pointer_9, (uint32)(value_22 + i * (int)vector_5.m128_f32[0]),
                                          malloc_3 + 2LL * *((int *)pointer_7 - 2),
                                          (uint32)(*((uint32 *)pointer_7 - 1) - *((uint32 *)pointer_7 - 2)), &value_29, amount_1,
                                          *(double *)vector_5.m128_u64, value_26, buffer_1[0]);
                    pointer_6 = pointer_10;
                    pointer_7 += 3;
                    LOW8(value_10) = value_34;
                }
            }
            free();
            destroy_text_rasterizer(buffer_1);
            return (uint32)value_32;
        }
    }
    return value_1;
}
#endif

// DrawTextA: converts to wide and calls the wide version.
int64 draw_formatted_text_ansi(int64 arg_1, int64 arg_2, int arg_3, int64 arg_4, uint32 arg_5) {
    int strlen_2;
    uint64 malloc_2, malloc_3;
    int64 utf8_to_utf16;
    uint32 draw_formatted_text_wide_2;

    if (arg_2) {
        strlen_2 = arg_3;
        if (arg_3 < 0)
            strlen_2 = strlen();
        malloc_2 = malloc(2LL * strlen_2 + 2);
        malloc_3 = malloc_2;
        if (malloc_2) {
            if (strlen_2)
                utf8_to_utf16 = (uint32)convert_utf8_to_utf16(65001, 0, arg_2, strlen_2, malloc_2, strlen_2);
            else
                utf8_to_utf16 = 0;
            draw_formatted_text_wide_2 = draw_formatted_text_wide(arg_1, malloc_3, utf8_to_utf16, arg_4, arg_5);
        } else {
            draw_formatted_text_wide_2 = 0;
        }
        free();
    } else {
        return 0;
    }
    return draw_formatted_text_wide_2;
}

// Fills the wide text metrics of the selected font. Careful: this C does not know where the original gets xmm0_8
// from; the ELF uses the exact code.
int64 get_text_metrics_wide(int64 arg_1, int64 arg_2) {
    double amount_1;
    int64 result;
    Vec128 vector_1, vector_2, vector_3, vector_5, vector_6;
    int value_1, value_2, value_3, value_4, value_5, value_8;
    Vec128 vector_4, inserted, vector_7;
    char value_6, value_7;
    int64 *device_context_data;
    uint32 *pointer_1;
    uint8 buffer_1[696];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    ensure_font_weights_loaded();
    device_context_data = (int64 *)get_device_context_data(arg_1);
    result = 0;
    if (arg_2 && device_context_data) {
        if (*device_context_data && get_font_object(*device_context_data))
            pointer_1 = (uint32 *)*device_context_data;
        else
            pointer_1 = (uint32 *)&data_1f2c88;
        init_text_rasterizer(buffer_1, pointer_1, amount_1);
        vector_1 = (Vec128)pointer_1[1];
        vector_2 = (Vec128)(uint32)int_16c5f0;
        vector_2.m128_f32[0] = *(float *)&int_16c5f0 * vector_1.m128_f32[0];
        value_1 = (int)mm_round_ss(vector_2, vector_2, 10).m128_f32[0];
        value_2 = (int)vector_1.m128_f32[0];
        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c6f4) + *(float *)&int_16c700;
        vector_3 = mm_round_ss(vector_1, vector_1, 9);
        value_8 = (int)vector_3.m128_f32[0];
        value_3 = value_1 - (int)vector_3.m128_f32[0];
        value_4 = value_1 - value_2;
        vector_3.m128_f32[0] = measure_glyph_advance(120, buffer_1);
        vector_6 = vector_3;
        vector_4 = mm_cvtsi32_si128(pointer_1[3]);
        vector_7 = vector_4;
        *(float *)vector_4.m128i_i32 = measure_glyph_advance(87, buffer_1);
        value_5 = *((uint16 *)pointer_1 + 4);
        value_6 = *((uint8 *)pointer_1 + 10);
        value_7 = *((uint8 *)pointer_1 + 11) ^ 1;
        inserted = mm_insert_epi8(mm_load_si128(&vector_7), *((uint8 *)pointer_1 + 12), 1);
        *(uint32 *)arg_2 = value_1;
        AT(uint32, arg_2, 4) = value_8;
        AT(uint32, arg_2, 8) = value_3;
        AT(uint32, arg_2, 12) = value_4;
        vector_5 = mm_blendv_ps((Vec128)windows_graphics_block_16b840, (Vec128)block_16b8d0,
                                (Vec128)mm_cvtepi8_epi32(mm_cmpeq_epi8((Vec128)0LL, inserted)));
        AT(uint32, arg_2, 16) = 0;
        mm_storel_ps((double *)(arg_2 + 20),
                     (Vec128)mm_cvttps_epi32(mm_round_ps(mm_mul_ps(mm_insert_ps(vector_6, (Vec128)vector_4, 16), vector_5), 10)));
        AT(uint32, arg_2, 28) = value_5;
        AT(uint64, arg_2, 32) = 0x6000000000LL;
        AT(uint32, arg_2, 40) = 96;
        AT(uint64, arg_2, 44) = 0x20003F00FF0020LL;
        AT(uint8, arg_2, 52) = value_6;
        AT(uint16, arg_2, 53) = 0;
        AT(uint8, arg_2, 55) = value_7;
        AT(uint8, arg_2, 56) = 0;
        destroy_text_rasterizer(buffer_1);
        return 1;
    }
    return result;
}

// Fills the narrow text metrics of the selected font. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 get_text_metrics_ansi(int64 arg_1, int64 arg_2) {
    double amount_1;
    int64 result;
    Vec128 vector_1, vector_2, vector_3, vector_5, vector_6;
    int value_1, value_2, value_3, value_4, value_5, value_8;
    Vec128 vector_4, inserted, vector_7;
    char value_6, value_7;
    int64 *device_context_data;
    uint32 *pointer_1;
    uint8 buffer_1[696];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    ensure_font_weights_loaded();
    device_context_data = (int64 *)get_device_context_data(arg_1);
    result = 0;
    if (arg_2 && device_context_data) {
        if (*device_context_data && get_font_object(*device_context_data))
            pointer_1 = (uint32 *)*device_context_data;
        else
            pointer_1 = (uint32 *)&data_1f2c88;
        init_text_rasterizer(buffer_1, pointer_1, amount_1);
        vector_1 = (Vec128)pointer_1[1];
        vector_2 = (Vec128)(uint32)int_16c5f0;
        vector_2.m128_f32[0] = *(float *)&int_16c5f0 * vector_1.m128_f32[0];
        value_1 = (int)mm_round_ss(vector_2, vector_2, 10).m128_f32[0];
        value_2 = (int)vector_1.m128_f32[0];
        vector_1.m128_f32[0] = (float)(vector_1.m128_f32[0] * *(float *)&int_16c6f4) + *(float *)&int_16c700;
        vector_3 = mm_round_ss(vector_1, vector_1, 9);
        value_8 = (int)vector_3.m128_f32[0];
        value_3 = value_1 - (int)vector_3.m128_f32[0];
        value_4 = value_1 - value_2;
        vector_3.m128_f32[0] = measure_glyph_advance(120, buffer_1);
        vector_6 = vector_3;
        vector_4 = mm_cvtsi32_si128(pointer_1[3]);
        vector_7 = vector_4;
        *(float *)vector_4.m128i_i32 = measure_glyph_advance(87, buffer_1);
        value_5 = *((uint16 *)pointer_1 + 4);
        value_6 = *((uint8 *)pointer_1 + 10);
        inserted = mm_insert_epi8(mm_load_si128(&vector_7), *((uint8 *)pointer_1 + 12), 1);
        value_7 = *((uint8 *)pointer_1 + 11) ^ 1;
        *(uint32 *)arg_2 = value_1;
        AT(uint32, arg_2, 4) = value_8;
        AT(uint32, arg_2, 8) = value_3;
        vector_5 = mm_blendv_ps((Vec128)windows_graphics_block_16b840, (Vec128)block_16b8d0,
                                (Vec128)mm_cvtepi8_epi32(mm_cmpeq_epi8((Vec128)0LL, inserted)));
        AT(uint32, arg_2, 12) = value_4;
        AT(uint32, arg_2, 16) = 0;
        mm_storel_ps((double *)(arg_2 + 20),
                     (Vec128)mm_cvttps_epi32(mm_round_ps(mm_mul_ps(mm_insert_ps(vector_6, (Vec128)vector_4, 16), vector_5), 10)));
        AT(uint32, arg_2, 28) = value_5;
        AT(uint64, arg_2, 32) = 0x6000000000LL;
        AT(uint64, arg_2, 40) = 0x203FFF2000000060LL;
        AT(uint8, arg_2, 48) = value_6;
        AT(uint16, arg_2, 49) = 0;
        AT(uint8, arg_2, 51) = value_7;
        AT(uint8, arg_2, 52) = 0;
        destroy_text_rasterizer(buffer_1);
        return 1;
    }
    return result;
}

// Sets the text color and returns the old one.
int64 set_text_color(int64 arg_1, int arg_2) {
    int64 device_context_data, device_context_data_2, result;

    device_context_data = get_device_context_data(arg_1);
    if (!device_context_data)
        return 0xFFFFFFFFLL;
    device_context_data_2 = device_context_data;
    result = AT(uint32, device_context_data, 8);
    AT(uint32, device_context_data_2, 8) = arg_2;
    return result;
}

// Returns the text color of a device context.
int64 get_text_color(int64 arg_1) {
    int64 device_context_data;

    device_context_data = get_device_context_data(arg_1);
    if (device_context_data)
        return AT(uint32, device_context_data, 8);
    else
        return 0xFFFFFFFFLL;
}

// Sets the background color and returns the old one.
int64 set_background_color(int64 arg_1, int arg_2) {
    int64 device_context_data, device_context_data_2, result;

    device_context_data = get_device_context_data(arg_1);
    if (!device_context_data)
        return 0xFFFFFFFFLL;
    device_context_data_2 = device_context_data;
    result = AT(uint32, device_context_data, 12);
    AT(uint32, device_context_data_2, 12) = arg_2;
    return result;
}

// Returns the background color of a device context.
int64 get_background_color(int64 arg_1) {
    int64 device_context_data;

    device_context_data = get_device_context_data(arg_1);
    if (device_context_data)
        return AT(uint32, device_context_data, 12);
    else
        return 0xFFFFFFFFLL;
}

// Sets the text alignment and returns the old one.
int64 set_text_alignment(int64 arg_1, int arg_2) {
    int64 device_context_data, device_context_data_2, result;

    device_context_data = get_device_context_data(arg_1);
    if (!device_context_data)
        return 0xFFFFFFFFLL;
    device_context_data_2 = device_context_data;
    result = AT(uint32, device_context_data, 16);
    AT(uint32, device_context_data_2, 16) = arg_2;
    return result;
}

// Returns the text alignment of a device context.
int64 get_text_alignment(int64 arg_1) {
    int64 device_context_data;

    device_context_data = get_device_context_data(arg_1);
    if (device_context_data)
        return AT(uint32, device_context_data, 16);
    else
        return 0xFFFFFFFFLL;
}

// Sets transparent or opaque background and returns the old mode.
int64 set_background_mode(int64 arg_1, int arg_2) {
    int64 device_context_data;
    uint32 value_1;

    device_context_data = get_device_context_data(arg_1);
    if (device_context_data) {
        value_1 = 2 - (AT(uint8, device_context_data, 20) == 0);
        *(uint8 *)(get_device_context_data(arg_1) + 20) = arg_2 != 1;
    } else {
        return 0;
    }
    return value_1;
}

// Returns the background mode.
int64 get_background_mode(int64 arg_1) {
    int64 device_context_data;

    device_context_data = get_device_context_data(arg_1);
    if (device_context_data)
        return 2 - (uint32)(AT(uint8, device_context_data, 20) == 0);
    else
        return 0;
}

// Stub that returns zero.
int64 return_zero_graphics_stub(void) {
    return 0;
}

// Checks that the first four bytes of an object can be read.
int64 is_gdiplus_object_readable(int64 translate_image_address_2) {
    int64 result;

    LOW8(result) = is_memory_readable(translate_image_address_2, 4);
    return result;
}

// Multiplies the color channels of a pixel by its alpha.
int64 premultiply_color_by_alpha(uint32 arg_1) {
    return (((((HIGH8(arg_1) * (arg_1 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) + HIGH8(arg_1) * (arg_1 & 0xFF00FF) + 8388736) >> 8) &
               0xFF00FF |
           arg_1 & 0xFF000000 | (HIGH8(arg_1) * BYTE1(arg_1) + (uint8)((uint16)(HIGH8(arg_1) * BYTE1(arg_1) + 128) >> 8) + 128) & 0xFF00;
}

// Rasterizes outlines with anti-aliasing and blends the color into a target.
char fill_path_with_coverage(int64 arg_1, uint32 *pointer_1, int arg_2, int arg_3, int64 arg_4, int arg_5, int arg_6, int arg_7) {
    int value_1, value_2, value_3, value_4, value_7, value_9, value_10, value_19, value_20, value_27, value_28, value_29, value_31,
        value_32;
    int value_34, value_35, value_40, value_41, value_51, value_52, value_65, value_77, value_78;
    uint32 value_5, value_24, value_25, value_26, value_30, value_37, value_38, value_39, value_48, value_49, value_50, value_74;
    int64 value_6, value_11, value_13, value_14, value_15, value_17, value_18, value_21, value_22, value_23, value_33, value_36, value_42,
        value_43;
    int64 value_44, value_45, value_46, value_53, value_54, value_57, value_58, value_59, value_60, value_61, value_62, value_63, value_66,
        value_67;
    int64 value_68, value_69, value_70, value_71, value_72, value_73, value_75, value_76;
    int value_8;
    bool value_12;
    Vec128 vector_1, vector_2, vector_3, vector_4, si128, vector_5, vector_6, vector_7, vector_8;
    uint64 value_47, value_55, value_56, value_64;
    char *text_1;
    void (*value_16)(uint64, uint64, int64, uint64, uint32 *);
    uint8 *pointer_2;
    uint32 buffer_1[258];
    uint32 *pointer_3;

    value_65 = arg_5;
    value_76 = arg_4;
    value_1 = *pointer_1 + arg_2;
    value_2 = arg_6;
    value_3 = pointer_1[1] + arg_3;
    if (value_1 > arg_6)
        value_2 = value_1;
    value_4 = value_1 + pointer_1[2];
    if (value_4 >= arg_7)
        value_4 = arg_7;
    value_5 = 0;
    if (value_3 > 0)
        value_5 = value_3;
    pointer_3 = pointer_1;
    LOW32(text_1) = value_3 + pointer_1[3];
    if ((int)text_1 >= AT(uint32, arg_1, 20))
        LOW32(text_1) = AT(uint32, arg_1, 20);
    value_6 = arg_1;
    if (value_2 <= 0)
        value_2 = 0;
    if (value_4 >= AT(uint32, arg_1, 16))
        value_4 = AT(uint32, arg_1, 16);
    if (AT(uint8, arg_1, 60)) {
        value_7 = AT(uint32, arg_1, 64);
        value_8 = AT(uint32, value_6, 68);
        if (value_2 <= value_7)
            value_2 = value_7;
        value_9 = AT(uint32, value_6, 72) + value_7;
        if (value_4 >= value_9)
            value_4 = value_9;
        if ((int)value_5 <= value_8)
            value_5 = AT(uint32, value_6, 68);
        value_10 = AT(uint32, value_6, 76) + value_8;
        if ((int)text_1 >= value_10)
            LOW32(text_1) = value_10;
    }
    value_74 = value_2;
    if (value_4 > value_2 && (int)value_5 < (int)text_1) {
        value_58 = (int)(value_74 - value_1);
        value_55 = (uint32)value_4;
        value_11 = value_5;
        value_56 = (uint32)text_1;
        value_63 = -(int64)value_1;
        value_59 = value_3;
        value_72 = value_5 - (int64)value_3;
        value_57 = ~(int64)value_1;
        value_73 = 4LL * value_5;
        value_64 = value_74;
        value_60 = 4LL * value_74;
        value_77 = value_4;
        value_75 = value_6;
        value_78 = value_4 - value_2;
        while (1) {
            if ((value_11 & 7) == 0 && (uint8)value_65) {
                yield_if_running_too_long();
                value_6 = value_75;
            }
            value_66 = (int)pointer_3[2];
            value_67 = *((uint64 *)pointer_3 + 2);
            value_12 = AT(uint8, value_6, 60) == 0;
            value_71 = value_11;
            value_13 = value_12 ? 0LL : AT(uint64, value_6, 80) + (value_11 - AT(int, value_6, 68)) * AT(int, value_6, 72);
            value_14 = AT(uint64, value_6, 8);
            value_15 = AT(int, value_6, 24);
            value_16 = *(void (**)(uint64, uint64, int64, uint64, uint32 *))(value_76 + 24);
            value_61 = value_14;
            value_62 = value_15;
            if (value_16) {
                value_17 = value_66 * value_72 + value_67 + value_63;
                value_70 = value_67 + value_57 + value_66 * value_72;
                value_53 = value_13 - 1;
                value_54 = value_14 + value_15 * value_73;
                LOW32(value_18) = value_74;
                do {
                    value_19 = value_4;
                    LOW32(value_69) = value_18 + 256;
                    if ((int)value_18 + 256 < value_4)
                        value_19 = value_18 + 256;
                    LOW32(value_68) = value_19;
                    if (value_4 > (int)value_18) {
                        value_18 = (int)value_18;
                        while (!AT(uint8, value_17, value_18) || value_13 && !*(uint8 *)(value_13 - AT(int, value_75, 64) + value_18)) {
                            if (++value_18 >= value_19)
                                goto LABEL_60;
                        }
                    }
                    value_20 = value_68;
                    if ((int)value_68 > (int)value_18) {
                        value_20 = value_69;
                        if (value_77 < (int)value_69)
                            value_20 = value_77;
                        value_21 = value_20;
                        while (!AT(uint8, value_70, value_21) || value_13 && !*(uint8 *)(value_53 - AT(int, value_75, 64) + value_21)) {
                            --value_21;
                            --value_20;
                            if (value_21 <= (int)value_18)
                                goto LABEL_51;
                        }
                        value_16(AT(uint64, value_76, 16), (uint32)value_18, value_71, (uint32)(value_20 - value_18), buffer_1);
                    }
                LABEL_51:
                    if ((int)value_18 < value_20) {
                        value_22 = value_54 + 4LL * (int)value_18;
                        value_23 = 0;
                        do {
                            value_24 = *(uint8 *)(value_17 + (int)value_18 + value_23);
                            if (value_13)
                                value_24 =
                                    (uint16)(value_24 * *(uint8 *)((int)value_18 + value_13 - AT(int, value_75, 64) + value_23) + 127) /
                                    0xFFu;
                            value_25 = buffer_1[value_23];
                            if (value_24 != 255)
                                value_25 = (((((value_24 * (value_25 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                             value_24 * (value_25 & 0xFF00FF) + 8388736) >>
                                            8) &
                                               0xFF00FF |
                                           ((((value_24 * ((value_25 >> 8) & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                            value_24 * ((value_25 >> 8) & 0xFF00FF) + 8388736) &
                                               0xFF00FF00;
                            if (value_25 <= 0xFEFFFFFF) {
                                value_26 = ~value_25 >> 24;
                                value_27 = value_26 * (*(uint32 *)(value_22 + 4 * value_23) & 0xFF00FF);
                                value_28 = value_26 * ((*(uint32 *)(value_22 + 4 * value_23) >> 8) & 0xFF00FF);
                                value_25 += ((((((uint32)(value_27 + 8388736) >> 8) & 0xFF00FF) + value_27 + 8388736) >> 8) & 0xFF00FF) +
                                            (((((uint32)(value_28 + 8388736) >> 8) & 0xFF00FF) + value_28 + 8388736) & 0xFF00FF00);
                            }
                            *(uint32 *)(value_22 + 4 * value_23++) = value_25;
                        } while (value_20 - (int64)(int)value_18 != value_23);
                    }
                LABEL_60:
                    value_16 = *(void (**)(uint64, uint64, int64, uint64, uint32 *))(value_76 + 24);
                    LOW8(text_1) = value_16 != 0;
                    value_4 = value_77;
                    if ((int)value_69 >= value_77)
                        break;
                    LOW32(value_18) = value_68;
                } while (value_16);
                if (value_16)
                    goto LABEL_100;
            } else {
                value_16 = 0;
            }
            LOW8(text_1) = value_76;
            value_29 = value_78;
            if (!AT(uint64, value_76, 8)) {
                text_1 = (char *)(value_13 + (int)value_74 - (int64)AT(int, value_75, 64));
                if (!value_13)
                    text_1 = 0;
                if (value_78 > 0)
                    break;
            }
        LABEL_100:
            value_6 = value_75;
            if (!value_16) {
                value_45 = value_73 * value_62 + value_61;
                value_46 = value_63 + value_67 + value_72 * value_66;
                value_47 = value_64;
                do {
                    text_1 = *(char **)(value_76 + 8);
                    if (!text_1 || value_47 >= value_55)
                        break;
                    value_48 = AT(uint8, value_46, value_47);
                    if (value_13)
                        value_48 = (uint16)(value_48 * *(uint8 *)(value_13 - AT(int, value_6, 64) + value_47) + 127) / 0xFFu;
                    if (value_48) {
                        value_49 = ((int64 (*)(uint64, uint64, int64))text_1)(AT(uint64, value_76, 16), (uint32)value_47, value_71);
                        if (value_48 != 255)
                            value_49 = (((((value_48 * (value_49 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                         value_48 * (value_49 & 0xFF00FF) + 8388736) >>
                                        8) &
                                           0xFF00FF |
                                       ((((value_48 * ((value_49 >> 8) & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                        value_48 * ((value_49 >> 8) & 0xFF00FF) + 8388736) &
                                           0xFF00FF00;
                        if (value_49 <= 0xFEFFFFFF) {
                            value_50 = ~value_49 >> 24;
                            value_51 = value_50 * (*(uint32 *)(value_45 + 4 * value_47) & 0xFF00FF);
                            value_52 = value_50 * ((*(uint32 *)(value_45 + 4 * value_47) >> 8) & 0xFF00FF);
                            value_49 += ((((((uint32)(value_51 + 8388736) >> 8) & 0xFF00FF) + value_51 + 8388736) >> 8) & 0xFF00FF) +
                                        (((((uint32)(value_52 + 8388736) >> 8) & 0xFF00FF) + value_52 + 8388736) & 0xFF00FF00);
                        }
                        value_4 = value_77;
                        value_6 = value_75;
                        *(uint32 *)(value_45 + 4 * value_47) = value_49;
                        text_1 = *(char **)(value_76 + 24);
                    } else {
                        text_1 = 0;
                        value_4 = value_77;
                    }
                    ++value_47;
                } while (!text_1);
            }
            value_11 = value_71 + 1;
            ++value_72;
            value_73 += 4;
            if (value_71 + 1 >= value_56)
                return (char)text_1;
        }
        value_68 = value_58 + value_67 + value_66 * (value_71 - value_59);
        value_70 = value_61 + 4 * value_62 * value_71 + 4 * value_64;
        value_30 = *(uint32 *)value_76;
        value_31 = *(uint32 *)value_76 & 0xFF00FF;
        value_32 = (*(uint32 *)value_76 >> 8) & 0xFF00FF;
        vector_1 = mm_shuffle_epi32(mm_cvtsi32_si128(*(uint32 *)value_76), 0);
        vector_2 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128((uint32) ~*(uint32 *)value_76 >> 24), 0), 0);
        value_33 = value_60 + value_61 + value_62 * value_73;
        value_69 = value_67 + value_58 + value_66 * value_72;
        value_34 = 0;
        while (1) {
            value_35 = value_34 + 8;
            if (value_34 + 8 > value_29)
                break;
            if (text_1)
                value_42 = *(uint64 *)&text_1[value_34];
            else
                value_42 = -1;
            value_43 = AT(uint64, value_68, value_34);
            if (value_43 && value_42) {
                if (value_43 != -1 || value_42 != -1)
                    break;
                value_44 = value_70;
                if (value_30 < 0xFF000000) {
                    vector_3 = mm_loadu_si128((const Vec128 *)(value_70 + 4LL * value_34));
                    vector_4 = mm_loadu_si128((const Vec128 *)(value_70 + 4LL * value_34 + 16));
                    si128 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b850);
                    vector_5 = mm_add_epi16(mm_mullo_epi16(mm_cvtepu8_epi16(vector_3), vector_2), si128);
                    vector_6 = mm_add_epi16(mm_mullo_epi16(mm_unpackhi_epi8(vector_3, (Vec128)0LL), vector_2), si128);
                    *(Vec128 *)(value_70 + 4LL * value_34) =
                        mm_add_epi32(mm_packus_epi16(mm_srli_epi16(mm_add_epi16(mm_srli_epi16(vector_5, 8u), vector_5), 8u),
                                                     mm_srli_epi16(mm_add_epi16(mm_srli_epi16(vector_6, 8u), vector_6), 8u)),
                                     vector_1);
                    vector_7 = mm_add_epi16(mm_mullo_epi16(mm_cvtepu8_epi16(vector_4), vector_2), si128);
                    vector_8 = mm_add_epi16(mm_mullo_epi16(mm_unpackhi_epi8(vector_4, (Vec128)0LL), vector_2), si128);
                    *(Vec128 *)(value_44 + 4LL * value_34 + 16) =
                        mm_add_epi32(mm_packus_epi16(mm_srli_epi16(mm_add_epi16(mm_srli_epi16(vector_7, 8u), vector_7), 8u),
                                                     mm_srli_epi16(mm_add_epi16(mm_srli_epi16(vector_8, 8u), vector_8), 8u)),
                                     vector_1);
                } else {
                    *(Vec128 *)(value_70 + 4LL * value_34) = vector_1;
                    *(Vec128 *)(value_44 + 4LL * value_34 + 16) = vector_1;
                }
            }
        LABEL_71:
            value_29 = value_78;
        LABEL_72:
            value_34 = value_35;
            if (value_35 >= value_29) {
                LOW8(text_1) = value_76;
                value_16 = *(void (**)(uint64, uint64, int64, uint64, uint32 *))(value_76 + 24);
                value_4 = value_77;
                goto LABEL_100;
            }
        }
        value_29 = value_78;
        if (value_34 < value_78) {
            if (value_35 >= value_78)
                value_35 = value_78;
            value_36 = value_34;
            pointer_2 = (uint8 *)(value_69 + value_34);
            while (1) {
                if (text_1) {
                    value_37 = (uint16)((uint8)text_1[value_36] * (uint8)*pointer_2 + 127) / 0xFFu;
                    if (value_37)
                        goto LABEL_84;
                } else {
                    value_37 = (uint8)*pointer_2;
                    if (*pointer_2) {
                    LABEL_84:
                        value_38 = value_30;
                        if (value_37 != 255)
                            value_38 =
                                ((value_31 * value_37 + (((value_31 * value_37 + 8388736) >> 8) & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF |
                                ((((value_32 * value_37 + 8388736) >> 8) & 0xFF00FF) + value_32 * value_37 + 8388736) & 0xFF00FF00;
                        if (value_38 <= 0xFEFFFFFF) {
                            value_39 = ~value_38 >> 24;
                            value_40 = value_39 * (*(uint32 *)(value_33 + 4 * value_36) & 0xFF00FF);
                            value_41 = value_39 * ((*(uint32 *)(value_33 + 4 * value_36) >> 8) & 0xFF00FF);
                            value_38 += (((value_40 + (((uint32)(value_40 + 8388736) >> 8) & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                        ((value_41 + (((uint32)(value_41 + 8388736) >> 8) & 0xFF00FF) + 8388736) & 0xFF00FF00);
                        }
                        *(uint32 *)(value_33 + 4 * value_36) = value_38;
                    }
                }
                ++value_36;
                ++pointer_2;
                if (value_36 >= value_35) {
                    value_35 = value_36;
                    goto LABEL_71;
                }
            }
        }
        value_35 = value_34;
        goto LABEL_72;
    }
    return (char)text_1;
}

// Prepares edge lists from points and fills them.
int64 fill_outlines_in_target(int64 arg_1, int64 *pointer_1, int arg_2, char arg_3) {
    int64 result, value_1;
    int128 wide_1, wide_2;

    wide_2 = 0;
    wide_1 = 0;
    value_1 = 0;
    result = *pointer_1;
    if (*pointer_1 != pointer_1[1]) {
        result = rasterize_path((uint32)pointer_1, 0, 0, AT(uint32, arg_1, 16), AT(uint32, arg_1, 20), (uint32)&wide_1, arg_3);
        if (DWORD2(wide_1))
            result = fill_path_with_coverage(arg_1, (uint32)&wide_1, 0, 0, arg_2, 1, 0, 0x100000);
    }
    if ((uint64)wide_2) {
        *((uint64 *)&wide_2 + 1) = wide_2;
        return operator_delete();
    }
    return result;
}

// Returns the table of exported GDI+ functions.
char ***get_gdiplus_export_table(void) {
    return &windows_graphics_pointer_1f2e10;
}

// Adds an elliptic arc to a path as points.
int64 PC_CALL GdipAddPathArc(int64 translate_image_address_2, double amount_1, double amount_2, double amount_3) {
    uint32 value_1, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_5, vector_6, vector_7, vector_8;
    Vec128 vector_4;
    int value_2, value_3, value_4, value_5;
    double amount_4;
    int64 value_6, value_7, value_8;
    float amount_5, amount_6, amount_7, fmaxf_2;

    vector_6 = *(Vec128 *)&amount_1;
    value_1 = 2;
    if (translate_image_address_2) {
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514115) {
            vector_1.m128_f32[0] = fmaxf_2;
            vector_2 = (Vec128)(uint32)windows_graphics_int_16c6d8;
            vector_2.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, *(float *)&windows_graphics_int_16c6d8), AS(vec_f4, fmaxf_2)));
            vector_3 = mm_cmplt_ss((Vec128)(uint32)windows_graphics_int_16c86c, vector_1);
            vector_3.m128_i32[0] = vector_3.m128_i32[0] & windows_graphics_int_16c86c | mm_andnot_ps(vector_3, vector_2).m128_u32[0];
            vector_8 = mm_mul_ps(mm_insert_ps(*(Vec128 *)&amount_3, (Vec128)value_9, 16), (Vec128)block_16c210);
            vector_4 = (Vec128)mm_and_ps(vector_8, (Vec128)block_16bde0);
            amount_5 = vector_3.m128_f32[0];
            value_2 = (int)(float)((float)(AS_FLOAT(block_16bde0 & vector_3.m128_i32[0]) *
                                           fsqrt(*(float *)mm_shuffle_epi32(vector_4, 245).m128i_i32 + *(float *)vector_4.m128i_i32)) /
                                   *(float *)&windows_graphics_int_16c790);
            value_1 = 0;
            if (value_2 >= -2) {
                value_3 = 94;
                if (value_2 < 94)
                    value_3 = value_2;
                amount_6 = (float)(value_3 + 2);
                vector_7 = mm_add_ps(mm_insert_ps(vector_6, (Vec128)LOW32(amount_2), 16), vector_8);
                value_4 = value_3 + 3;
                value_5 = 0;
                do {
                    vector_5 = AS(Vec128, 0);
                    vector_5.m128_f32[0] =
                        (float)((float)((float)((float)value_5 * amount_5) / amount_6) + amount_7) * *(float *)&windows_graphics_int_16ca3c;
                    import_thunk_math_1e0();
                    import_thunk_math_268();
                    *(uint64 *)&amount_4 =
                        mm_add_ps(mm_mul_ps(mm_insert_ps(vector_5, (Vec128)vector_5.m128_u32[0], 16), vector_8), vector_7).m128_u64[0];
                    value_6 = AT(uint64, translate_image_address_2, 8);
                    value_7 = AT(uint64, translate_image_address_2, 16);
                    if (value_6 == value_7 ||
                        (value_8 = AT(uint64, translate_image_address_2, 40), AT(uint64, translate_image_address_2, 32) != value_8) &&
                            (value_7 - value_6) >> 3 == *(uint32 *)(value_8 - 4))
                        path_move_to(translate_image_address_2 + 8, amount_4);
                    else
                        push_path_point((double **)(translate_image_address_2 + 8), amount_4);
                    ++value_5;
                } while (value_4 != value_5);
                return 0;
            }
        }
    }
    return value_1;
}

// Adds a Bezier curve to a path.
int64 PC_CALL GdipAddPathBezier(int64 translate_image_address_2, double amount_1, double amount_2, double amount_3) {
    uint32 value_1, value_5, value_6, value_7, value_8, value_9;
    double amount_4;
    int64 value_2, value_3, value_4;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514115) {
        *(uint64 *)&amount_4 = mm_insert_ps(*(Vec128 *)&amount_1, (Vec128)LOW32(amount_2), 16).m128_u64[0];
        value_2 = AT(uint64, translate_image_address_2, 8);
        value_3 = AT(uint64, translate_image_address_2, 16);
        if (value_2 == value_3 ||
            (value_4 = AT(uint64, translate_image_address_2, 40), AT(uint64, translate_image_address_2, 32) != value_4) &&
                (value_3 - value_2) >> 3 == *(uint32 *)(value_4 - 4))
            path_move_to(translate_image_address_2 + 8, amount_4);
        else
            push_path_point((double **)(translate_image_address_2 + 8), amount_4);
        add_cubic_curve(translate_image_address_2 + 8,
                        AS(vec_f4, *(double *)mm_insert_ps(*(Vec128 *)&amount_3, (Vec128)value_5, 16).m128_u64),
                        AS(vec_f4, *(double *)mm_insert_ps((Vec128)value_6, (Vec128)value_7, 16).m128_u64),
                        AS(vec_f4, *(double *)mm_insert_ps((Vec128)value_8, (Vec128)value_9, 16).m128_u64));
        return 0;
    }
    return value_1;
}

// Adds a line segment to a path.
int64 PC_CALL GdipAddPathLine(int64 translate_image_address_2, double amount_1, double amount_2, double amount_3) {
    uint32 value_1, value_5;
    double amount_4;
    int64 value_2, value_3, value_4;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514115) {
        *(uint64 *)&amount_4 = mm_insert_ps(*(Vec128 *)&amount_1, (Vec128)LOW32(amount_2), 16).m128_u64[0];
        value_2 = AT(uint64, translate_image_address_2, 8);
        value_3 = AT(uint64, translate_image_address_2, 16);
        if (value_2 == value_3 ||
            (value_4 = AT(uint64, translate_image_address_2, 40), AT(uint64, translate_image_address_2, 32) != value_4) &&
                (value_3 - value_2) >> 3 == *(uint32 *)(value_4 - 4))
            path_move_to(translate_image_address_2 + 8, amount_4);
        else
            push_path_point((double **)(translate_image_address_2 + 8), amount_4);
        push_path_point((double **)(translate_image_address_2 + 8),
                        *(double *)mm_insert_ps(*(Vec128 *)&amount_3, (Vec128)value_5, 16).m128_u64);
        return 0;
    }
    return value_1;
}

// Creates a pen with color and width. Careful: this C does not know where the original gets xmm1_4 from; the ELF
// uses the exact code.
int64 PC_CALL GdipCreatePen1(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int value_1;
    uint32 *operator_new_2;

    value_1 = arg_1;
    operator_new_2 = (uint32 *)operator_new(12);
    operator_new_2[1] = value_1;
    if (arg_4) {
        *operator_new_2 = 1447514116;
        *(uint64 *)arg_4 = operator_new_2;
        return 0;
    } else {
        operator_delete();
        return 2;
    }
}

// Applies a translation to the drawing transform. Careful: this C does not know where the original gets xmm1_4,
// xmm2_4 from; the ELF uses the exact code.
int64 PC_CALL GdipTranslateWorldTransform(int64 translate_image_address_2, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_2, value_3, value_4;
    uint32 value_1;
    Vec128 vector_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    Vec128 *pointer_1;
    uint64 *pointer_2;
    int128 *pointer_3;

    wide_1 = block_16c4f0;
    value_1 = 2;
    if (translate_image_address_2) {
        value_2 = arg_3;
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514113) {
            pointer_1 = (Vec128 *)(translate_image_address_2 + 32);
            if (value_2) {
                pointer_2 = (uint64 *)&wide_1;
                pointer_3 = (int128 *)pointer_1;
            } else {
                pointer_3 = &wide_1;
                pointer_2 = (uint64 *)pointer_1;
            }
            multiply_affine_transforms(&vector_1, pointer_2, pointer_3);
            *pointer_1 = vector_1;
            return 0;
        }
    }
    return value_1;
}

// Applies a scale to the drawing transform. Careful: this C does not know where the original gets xmm1_4, xmm2_4
// from; the ELF uses the exact code.
int64 PC_CALL GdipScaleWorldTransform(int64 translate_image_address_2, int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_2, value_4, value_6;
    uint32 value_1;
    int64 value_3, value_5, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int *pointer_1;
    int *pointer_2;

    value_5 = 0;
    value_7 = 0;
    value_1 = 2;
    if (translate_image_address_2) {
        value_2 = arg_3;
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514113) {
            value_3 = translate_image_address_2 + 32;
            if (value_2) {
                pointer_1 = &value_4;
                pointer_2 = (int *)value_3;
            } else {
                pointer_2 = &value_4;
                pointer_1 = (int *)value_3;
            }
            multiply_affine_transforms(&wide_1, pointer_1, pointer_2);
            *(uint128 *)value_3 = wide_1;
            return 0;
        }
    }
    return value_1;
}

// Applies a rotation to the drawing transform. Careful: this C does not know where the original gets xmm1_4
// from; the ELF uses the exact code.
int64 PC_CALL GdipRotateWorldTransform(int64 translate_image_address_2, int64 arg_1, int64 arg_2) {
    float amount_1, amount_2, amount_3, amount_4;
    int value_1;
    uint32 value_2;
    Vec128 vector_1;
    int64 value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    Vec128 *pointer_1;
    uint64 *pointer_2;
    Vec128 *pointer_3;
    uint32 buffer_1[4];

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = arg_2;
    amount_2 = (float)(amount_1 * *(float *)&int_16c96c) / *(float *)&int_16c8c0;
    amount_4 = amount_2;
    import_thunk_math_1e0();
    amount_3 = amount_2;
    import_thunk_math_268();
    *(float *)buffer_1 = amount_2;
    *(float *)&buffer_1[1] = amount_2;
    buffer_1[2] = LOW32(amount_2) ^ block_16c1e0;
    *(float *)&buffer_1[3] = amount_2;
    value_3 = 0;
    value_2 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514113) {
        pointer_1 = (Vec128 *)(translate_image_address_2 + 32);
        if (value_1) {
            pointer_2 = (uint64 *)buffer_1;
            pointer_3 = pointer_1;
        } else {
            pointer_3 = (Vec128 *)buffer_1;
            pointer_2 = (uint64 *)pointer_1;
        }
        multiply_affine_transforms(&vector_1, pointer_2, pointer_3);
        *pointer_1 = vector_1;
        return 0;
    }
    return value_2;
}

// Fills a transformed rectangle with a brush.
int64 PC_CALL GdipFillRectangle(int64 translate_image_address_2, int64 translate_image_address_3, double amount_1, double amount_2) {
    uint32 value_1, value_3;
    int value_2, value_6, value_7;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18;
    int64 value_4, value_5, value_8, value_9, value_10, value_11;
    float amount_3, amount_4, amount_5, amount_6;
    uint32 *pointer_1;
    uint64 buffer_1[3];
    uint32 buffer_2[10];

    amount_4 = *(float *)&amount_2;
    amount_3 = *(float *)&amount_1;
    if (translate_image_address_2) {
        pointer_1 = 0;
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514113)
            pointer_1 = (uint32 *)translate_image_address_2;
    } else {
        pointer_1 = 0;
    }
    value_1 = 2;
    if (translate_image_address_3 && is_memory_readable(translate_image_address_3, 4) && pointer_1 &&
        *(uint32 *)translate_image_address_3 == 1447514117) {
        *(float *)buffer_2 = amount_3;
        *(float *)&buffer_2[1] = amount_4;
        *(float *)&buffer_2[2] = amount_5 + amount_3;
        *(float *)&buffer_2[3] = amount_4;
        *(float *)&buffer_2[4] = amount_5 + amount_3;
        *(float *)&buffer_2[5] = amount_6 + amount_4;
        *(float *)&buffer_2[6] = amount_3;
        *(float *)&buffer_2[7] = amount_6 + amount_4;
        wide_5 = 0;
        wide_4 = 0;
        wide_3 = 0;
        wide_2 = 0;
        value_5 = 0;
        append_oriented_polygon(&wide_2, buffer_2, 4u);
        wide_6 = block_16c4f0;
        value_6 = pointer_1[14];
        value_7 = value_6;
        multiply_affine_transforms(buffer_1, &wide_6, pointer_1 + 8);
        transform_path_points((int64 *)&wide_6, (int64 **)&wide_2, buffer_1);
        value_2 = HIGH8(AT(uint32, translate_image_address_3, 4));
        value_3 = (((((value_2 * (AT(uint32, translate_image_address_3, 4) & 0xFF00FFu) + 8388736) >> 8) & 0xFF00FF) +
                    value_2 * (AT(uint32, translate_image_address_3, 4) & 0xFF00FF) + 8388736) >>
                   8) &
                      0xFF00FF |
                  ((uint16)value_2 * (uint8)BYTE1(AT(uint32, translate_image_address_3, 4)) +
                   (uint8)((uint16)(value_2 * (uint8)BYTE1(AT(uint32, translate_image_address_3, 4)) + 128) >> 8) + 128) &
                      0xFF00 |
                  AT(uint32, translate_image_address_3, 4) & 0xFF000000;
        wide_1 = 0;
        value_4 = 0;
        wide_8 = 0;
        wide_7 = 0;
        value_11 = 0;
        if ((uint64)wide_6 != *((uint64 *)&wide_6 + 1)) {
            rasterize_path((uint32)&wide_6, 0, 0, pointer_1[4], pointer_1[5], (uint32)&wide_7, 0);
            if (DWORD2(wide_7))
                fill_path_with_coverage((uint32)pointer_1, (uint32)&wide_7, 0, 0, (uint32)&value_3, 1, 0, 0x100000);
        }
        if ((uint64)wide_8) {
            *((uint64 *)&wide_8 + 1) = wide_8;
            operator_delete();
        }
        if (value_10)
            operator_delete();
        if (value_8) {
            value_9 = value_8;
            operator_delete();
        }
        if ((uint64)wide_6) {
            *((uint64 *)&wide_6 + 1) = wide_6;
            operator_delete();
        }
        if ((uint64)wide_5)
            operator_delete();
        if (*((uint64 *)&wide_3 + 1)) {
            *(uint64 *)&wide_4 = *((uint64 *)&wide_3 + 1);
            operator_delete();
        }
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
            operator_delete();
        }
        return 0;
    }
    return value_1;
}

// Draws a line with a pen.
int64 PC_CALL GdipDrawLine(int64 translate_image_address_2, int64 translate_image_address_3, double amount_1, double amount_2) {
    uint32 value_1, value_3, value_8, value_9;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    float amount_3, amount_4, amount_5;
    int value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17;
    int64 value_4, value_5, value_6, value_7;
    uint32 *pointer_1;
    uint128 buffer_1[2];

    vector_10 = *(Vec128 *)&amount_2;
    vector_9 = *(Vec128 *)&amount_1;
    if (translate_image_address_2) {
        pointer_1 = 0;
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514113)
            pointer_1 = (uint32 *)translate_image_address_2;
    } else {
        pointer_1 = 0;
    }
    value_1 = 2;
    if (translate_image_address_3 && is_memory_readable(translate_image_address_3, 4) && pointer_1 &&
        *(uint32 *)translate_image_address_3 == 1447514116) {
        wide_4 = block_16c4f0;
        LOW32(wide_5) = pointer_1[14];
        DWORD1(wide_5) = wide_5;
        multiply_affine_transforms(&vector_8, (uint64 *)&wide_4, (int64)(pointer_1 + 8));
        vector_1 = mm_add_ps(
            mm_add_ps(
                mm_mul_ps(mm_shuffle_ps(vector_9, (Vec128)value_8, 0), (Vec128)mm_loaddup_pd((const double *)vector_8.m128_u64)),
                mm_mul_ps(mm_shuffle_ps(vector_10, (Vec128)value_9, 0), (Vec128)mm_loaddup_pd((const double *)&vector_8.m128_u64[1]))),
            (Vec128)mm_loaddup_pd((const double *)&value_6));
        vector_2 = (Vec128)mm_unpackhi_pd((Vec128)vector_1, (Vec128)vector_1);
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] - vector_1.m128_f32[0];
        vector_4 = mm_movehdup_ps(mm_sub_ps(vector_2, vector_1));
        amount_3 = fsqrt((float)(vector_3.m128_f32[0] * vector_3.m128_f32[0]) + (float)(vector_4.m128_f32[0] * vector_4.m128_f32[0]));
        if (*(float *)&int_16c9ac <= amount_3) {
            amount_5 = AT(float, translate_image_address_3, 8);
            vector_5 = (Vec128)LOW32(amount_5);
            vector_9 = vector_1;
            vector_10 = vector_3;
            vector_7 = vector_4;
            amount_4 = amount_3;
            vector_5.m128_f32[0] = get_transform_scale(vector_8.m128_f32);
            vector_5.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, (float)(vector_5.m128_f32[0] * amount_5) * *(float *)&int_16c700),
                                                   AS(vec_f4, *(float *)&int_16c700)) /
                                                 amount_4);
            vector_6 = mm_mul_ps(
                mm_shuffle_ps(vector_5, vector_5, 0),
                (Vec128)mm_movedup_pd((Vec128)mm_insert_ps(mm_xor_ps(vector_7, (Vec128)block_16c1e0), (Vec128)vector_10.m128_u32[0], 28)));
            buffer_1[0] = AS(uint128, mm_add_ps(vector_9, vector_6));
            buffer_1[1] = AS(uint128, mm_sub_ps(mm_shuffle_ps(vector_9, vector_9, 78), vector_6));
            wide_7 = 0;
            wide_6 = 0;
            wide_5 = 0;
            wide_4 = 0;
            value_7 = 0;
            append_oriented_polygon(&wide_4, buffer_1, 4u);
            value_2 = HIGH8(AT(uint32, translate_image_address_3, 4));
            value_3 = (((((value_2 * (AT(uint32, translate_image_address_3, 4) & 0xFF00FFu) + 8388736) >> 8) & 0xFF00FF) +
                        value_2 * (AT(uint32, translate_image_address_3, 4) & 0xFF00FF) + 8388736) >>
                       8) &
                          0xFF00FF |
                      ((uint16)value_2 * (uint8)BYTE1(AT(uint32, translate_image_address_3, 4)) +
                       (uint8)((uint16)(value_2 * (uint8)BYTE1(AT(uint32, translate_image_address_3, 4)) + 128) >> 8) + 128) &
                          0xFF00 |
                      AT(uint32, translate_image_address_3, 4) & 0xFF000000;
            wide_1 = 0;
            value_4 = 0;
            wide_3 = 0;
            wide_2 = 0;
            value_5 = 0;
            if ((uint64)wide_4 != *((uint64 *)&wide_4 + 1)) {
                rasterize_path((uint32)&wide_4, 0, 0, pointer_1[4], pointer_1[5], (uint32)&wide_2, 0);
                if (DWORD2(wide_2))
                    fill_path_with_coverage((uint32)pointer_1, (uint32)&wide_2, 0, 0, (uint32)&value_3, 1, 0, 0x100000);
            }
            if ((uint64)wide_3) {
                *((uint64 *)&wide_3 + 1) = wide_3;
                operator_delete();
            }
            if ((uint64)wide_7)
                operator_delete();
            if (*((uint64 *)&wide_5 + 1)) {
                *(uint64 *)&wide_6 = *((uint64 *)&wide_5 + 1);
                operator_delete();
            }
            if ((uint64)wide_4) {
                *((uint64 *)&wide_4 + 1) = wide_4;
                operator_delete();
            }
        }
        return 0;
    }
    return value_1;
}

// Draws a whole image into a rectangle.
int64 PC_CALL GdipDrawImageRect(int64 arg_1, int64 translate_image_address_2, double amount_1, double amount_2) {
    float amount_3, amount_4;

    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514114)
        return draw_image_transformed(arg_1, translate_image_address_2, AS(vec_f4, *(float *)&amount_1), AS(vec_f4, *(float *)&amount_2),
                                      AS(vec_f4, amount_3), AS(vec_f4, amount_4), AS(vec_f4, 0.0), AS(vec_f4, 0.0),
                                      AS(vec_f4, (float)AT(int, translate_image_address_2, 16)),
                                      AS(vec_f4, (float)AT(int, translate_image_address_2, 20)));
    else
        return 2;
}

// Draws part of an image into a rectangle.
int64 PC_CALL GdipDrawImageRectRect(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8;

    return draw_image_transformed(arg_1, arg_2, AS(vec_f4, amount_1), AS(vec_f4, amount_2), AS(vec_f4, amount_3), AS(vec_f4, amount_4),
                                  AS(vec_f4, amount_5), AS(vec_f4, amount_6), AS(vec_f4, amount_7), AS(vec_f4, amount_8));
}

// GdiplusStartup: returns a token of 1.
int64 start_gdiplus(uint64 *pointer_1) {
    if (!pointer_1)
        return 2;
    *pointer_1 = 1;
    return 0;
}

// GdiplusShutdown: does nothing.
void shutdown_gdiplus(void) {
    ;
}

// Allocates an empty path object with its fill mode.
int64 create_graphics_path(int arg_1, int64 *pointer_1) {
    int64 operator_new_2;

    operator_new_2 = operator_new(88);
    AT(uint128, operator_new_2, 8) = 0;
    AT(uint128, operator_new_2, 24) = 0;
    AT(uint128, operator_new_2, 40) = 0;
    AT(uint128, operator_new_2, 56) = 0;
    AT(uint64, operator_new_2, 72) = 0;
    AT(uint8, operator_new_2, 80) = arg_1 == 0;
    if (pointer_1) {
        *(uint32 *)operator_new_2 = 1447514115;
        *pointer_1 = operator_new_2;
        return 0;
    } else {
        operator_delete();
        return 2;
    }
}

// Frees a path object and its arrays.
int64 delete_graphics_path(int64 translate_image_address_2) {
    uint32 value_1;
    int64 value_2, value_3;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514115) {
        *(uint32 *)translate_image_address_2 = 0;
        if (AT(uint64, translate_image_address_2, 56))
            operator_delete();
        value_2 = AT(uint64, translate_image_address_2, 32);
        if (value_2) {
            AT(uint64, translate_image_address_2, 40) = value_2;
            operator_delete();
        }
        value_3 = AT(uint64, translate_image_address_2, 8);
        if (value_3) {
            AT(uint64, translate_image_address_2, 16) = value_3;
            operator_delete();
        }
        operator_delete();
        return 0;
    }
    return value_1;
}

// Probably: closes the current figure of a path.
int64 close_path_figure(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514115) {
        close_path_contour((int64 *)translate_image_address_2 + 1);
        return 0;
    }
    return value_1;
}

// Allocates a one-color brush.
int64 create_solid_brush(int arg_1, uint64 *pointer_1) {
    uint32 *operator_new_2;

    operator_new_2 = (uint32 *)operator_new(8);
    operator_new_2[1] = arg_1;
    if (pointer_1) {
        *operator_new_2 = 1447514117;
        *pointer_1 = operator_new_2;
        return 0;
    } else {
        operator_delete();
        return 2;
    }
}

// Deletes a brush object.
int64 delete_brush(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514117) {
        operator_delete();
        return 0;
    }
    return value_1;
}

// Deletes a pen object.
int64 delete_pen(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514116) {
        operator_delete();
        return 0;
    }
    return value_1;
}

// Makes a drawing context that paints on an image.
int64 create_graphics_from_image(int64 translate_image_address_2, int64 *pointer_1) {
    uint32 value_1;
    int64 operator_new_2;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514114 && AT(uint64, translate_image_address_2, 8)) {
        operator_new_2 = operator_new(104);
        AT(uint128, operator_new_2, 32) = block_16c4f0;
        AT(uint64, operator_new_2, 48) = 0;
        AT(uint32, operator_new_2, 56) = 1056964608;
        AT(uint8, operator_new_2, 60) = 0;
        AT(uint128, operator_new_2, 64) = 0;
        AT(uint128, operator_new_2, 80) = 0;
        AT(uint64, operator_new_2, 96) = 0;
        AT(uint128, operator_new_2, 8) = AT(uint128, translate_image_address_2, 8);
        AT(uint64, operator_new_2, 24) = AT(uint64, translate_image_address_2, 24);
        if (pointer_1) {
            *(uint32 *)operator_new_2 = 1447514113;
            *pointer_1 = operator_new_2;
            return 0;
        } else {
            operator_delete();
        }
    }
    return value_1;
}

// Makes a drawing context that paints on a device context's bitmap.
int64 create_graphics_from_dc(int64 arg_1, int64 *pointer_1) {
    char selected_bitmap_info;
    int64 result, operator_new_2;

    selected_bitmap_info = get_selected_bitmap_info(arg_1);
    result = 2;
    if (selected_bitmap_info) {
        operator_new_2 = operator_new(104);
        AT(uint128, operator_new_2, 32) = block_16c4f0;
        AT(uint64, operator_new_2, 48) = 0;
        AT(uint32, operator_new_2, 56) = 1056964608;
        AT(uint8, operator_new_2, 60) = 0;
        AT(uint128, operator_new_2, 64) = 0;
        AT(uint128, operator_new_2, 80) = 0;
        AT(uint64, operator_new_2, 96) = 0;
        if (pointer_1) {
            *(uint32 *)operator_new_2 = 1447514113;
            *pointer_1 = operator_new_2;
            return 0;
        } else {
            operator_delete();
            return 2;
        }
    }
    return result;
}

// Frees a drawing context.
int64 delete_graphics_context(int64 translate_image_address_2) {
    uint32 value_1;
    int64 value_2;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514113) {
        *(uint32 *)translate_image_address_2 = 0;
        value_2 = AT(uint64, translate_image_address_2, 80);
        if (value_2) {
            AT(uint64, translate_image_address_2, 88) = value_2;
            operator_delete();
        }
        operator_delete();
        return 0;
    }
    return value_1;
}

// Sets the drawing offset to zero or half a pixel.
int64 set_pixel_offset_mode(uint32 *translate_image_address_2, int arg_1) {
    uint32 value_1;
    int value_2;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514113) {
        value_2 = 0;
        if (((arg_1 - 2) & 0xFFFFFFFD) != 0)
            value_2 = int_16c700;
        translate_image_address_2[14] = value_2;
        return 0;
    }
    return value_1;
}

// Accepts a GDI+ quality setting and does nothing.
int64 accept_quality_setting(void) {
    return 0;
}

// Succeeds if the handle is a valid drawing context.
int64 check_graphics_context(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4))
        return 2 * (uint32)(*translate_image_address_2 != 1447514113);
    return value_1;
}

// Sets the drawing transform back to identity.
int64 reset_world_transform(int64 translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514113) {
        AT(uint128, translate_image_address_2, 32) = block_16c4f0;
        AT(uint64, translate_image_address_2, 48) = 0;
        return 0;
    }
    return value_1;
}

// Removes all clipping from a drawing context.
int64 reset_clip_region(int64 translate_image_address_2) {
    uint32 value_1;
    int128 wide_1;
    int64 value_2;
    uint128 *pointer_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514113) {
        AT(uint8, translate_image_address_2, 60) = 0;
        pointer_1 = (uint128 *)(translate_image_address_2 + 80);
        wide_1 = 0;
        AT(uint128, translate_image_address_2, 64) = 0;
        value_2 = AT(uint64, translate_image_address_2, 80);
        if (value_2) {
            AT(uint64, translate_image_address_2, 88) = value_2;
            operator_delete();
            wide_1 = 0;
        }
        *pointer_1 = wide_1;
        AT(uint64, translate_image_address_2, 96) = 0;
        return 0;
    }
    return value_1;
}

// Sets the clip region from a path, treating other combine modes as intersect.
int64 set_clip_path(uint32 *translate_image_address_2, int64 translate_image_address_3, uint32 arg_1) {
    uint32 value_1;
    int value_2, value_3, value_8, value_10, value_13, value_14;
    int64 value_4, value_5, value_6, value_9, value_11, value_12, value_15, value_16, value_17, value_18;
    int16 value_7;
    int128 wide_1, wide_2, wide_3;
    uint32 *pointer_1;
    uint8 *pointer_2;
    uint64 buffer_1[3];

    if (translate_image_address_2) {
        pointer_1 = 0;
        if (is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514113)
            pointer_1 = translate_image_address_2;
    } else {
        pointer_1 = 0;
    }
    value_1 = 2;
    if (translate_image_address_3 && is_memory_readable(translate_image_address_3, 4) && pointer_1 &&
        *(uint32 *)translate_image_address_3 == 1447514115) {
        if (arg_1 >= 2 && !windows_graphics_byte_3d82ca) {
            windows_graphics_byte_3d82ca = 1;
            write_log_line_cc1cc("GDI+: clip combined in another way (%d): treated as an intersection", arg_1);
        }
        wide_3 = 0;
        wide_2 = 0;
        value_18 = 0;
        if (AT(uint64, translate_image_address_3, 8) != AT(uint64, translate_image_address_3, 16)) {
            wide_1 = block_16c4f0;
            value_13 = pointer_1[14];
            value_14 = value_13;
            multiply_affine_transforms(buffer_1, &wide_1, pointer_1 + 8);
            transform_path_points((int64 *)&wide_1, (int64 **)(translate_image_address_3 + 8), buffer_1);
            rasterize_path((uint32)&wide_1, 0, 0, pointer_1[4], pointer_1[5], (uint32)&wide_2, AT(uint8, translate_image_address_3, 80));
            if (value_17)
                operator_delete();
            if (value_15) {
                value_16 = value_15;
                operator_delete();
            }
            if ((uint64)wide_1) {
                *((uint64 *)&wide_1 + 1) = wide_1;
                operator_delete();
            }
        }
        if (arg_1) {
            if (*((uint8 *)pointer_1 + 60)) {
                value_2 = HIGH32(wide_2);
                if (HIGH_INT32(wide_2) > 0) {
                    value_3 = DWORD2(wide_2);
                    value_4 = 0;
                    while (value_3 <= 0) {
                    LABEL_26:
                        if (++value_4 >= value_2)
                            goto LABEL_38;
                    }
                    value_5 = 0;
                    while (1) {
                        value_8 = value_5 + wide_2 - pointer_1[16];
                        value_9 = value_3;
                        if (value_8 < 0)
                            break;
                        value_10 = value_4 + DWORD1(wide_2) - pointer_1[17];
                        if (value_10 < 0)
                            break;
                        value_11 = (uint32)pointer_1[18];
                        value_6 = wide_3;
                        if (value_8 >= (int)value_11)
                            goto LABEL_30;
                        pointer_2 = (uint8 *)(value_5 + value_4 * value_9 + wide_3);
                        if (value_10 < pointer_1[19]) {
                            value_7 = (uint16)((uint8)*pointer_2 *
                                                   *(uint8 *)((uint32)value_8 + *((uint64 *)pointer_1 + 10) + (uint32)value_10 * value_11) +
                                               127) /
                                      0xFFu;
                            goto LABEL_32;
                        }
                    LABEL_31:
                        LOW8(value_7) = 0;
                    LABEL_32:
                        *pointer_2 = value_7;
                        ++value_5;
                        value_3 = DWORD2(wide_2);
                        if (value_5 >= SDWORD2(wide_2)) {
                            value_2 = HIGH32(wide_2);
                            goto LABEL_26;
                        }
                    }
                    value_6 = wide_3;
                LABEL_30:
                    pointer_2 = (uint8 *)(value_5 + value_4 * value_9 + value_6);
                    goto LABEL_31;
                }
            }
        }
    LABEL_38:
        *((uint8 *)pointer_1 + 60) = 1;
        *((uint128 *)pointer_1 + 4) = wide_2;
        value_12 = *((uint64 *)pointer_1 + 10);
        if (value_12) {
            *((uint64 *)pointer_1 + 11) = value_12;
            operator_delete();
        }
        *((uint128 *)pointer_1 + 5) = wide_3;
        *((uint64 *)pointer_1 + 12) = value_18;
        return 0;
    }
    return value_1;
}

// Probably: GDI+ path fill, decompiled together with a vector length error throw. Careful: this C does not know
// where the original gets rbx, rdx from; the ELF uses the exact code.
int64 fill_graphics_path(int64 arg_1, uint32 *translate_image_address_2) {
    int64 value_5, value_8, value_9, value_10, value_11, savedregs;
    uint64 translate_image_address_3;
    uint32 value_1, value_4;
    int value_2, value_6, value_7;
    char value_3;
    int128 wide_1, wide_2, wide_3, wide_4;
    char *text_1;
    uint32 *pointer_1;
    uint64 buffer_1[3];
    int64 *pointer_2;

    throw_length_error(aVector);
    pointer_2 = &savedregs;
    if (aVector) {
        text_1 = 0;
        if (is_memory_readable(aVector, 4) && *(uint32 *)aVector == 1447514113)
            text_1 = aVector;
        if (translate_image_address_2)
            goto LABEL_6;
    LABEL_11:
        pointer_1 = 0;
        goto LABEL_12;
    }
    text_1 = 0;
    if (!translate_image_address_2)
        goto LABEL_11;
LABEL_6:
    pointer_1 = 0;
    if (is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514117)
        pointer_1 = translate_image_address_2;
LABEL_12:
    value_1 = 2;
    if (translate_image_address_3 && is_memory_readable(translate_image_address_3, 4) && text_1 && pointer_1 &&
        *(uint32 *)translate_image_address_3 == 1447514115) {
        wide_2 = block_16c4f0;
        value_6 = *((uint32 *)text_1 + 14);
        value_7 = value_6;
        multiply_affine_transforms(buffer_1, &wide_2, text_1 + 32);
        transform_path_points((int64 *)&wide_2, (int64 **)(translate_image_address_3 + 8), buffer_1);
        value_2 = HIGH8(pointer_1[1]);
        value_4 =
            (((((value_2 * (pointer_1[1] & 0xFF00FFu) + 8388736) >> 8) & 0xFF00FF) + value_2 * (pointer_1[1] & 0xFF00FF) + 8388736) >> 8) &
                0xFF00FF |
            ((uint16)value_2 * (uint8)BYTE1(pointer_1[1]) + (uint8)((uint16)(value_2 * (uint8)BYTE1(pointer_1[1]) + 128) >> 8) + 128) &
                0xFF00 |
            pointer_1[1] & 0xFF000000;
        wide_1 = 0;
        value_5 = 0;
        value_3 = AT(uint8, translate_image_address_3, 80);
        wide_4 = 0;
        wide_3 = 0;
        value_11 = 0;
        if ((uint64)wide_2 != *((uint64 *)&wide_2 + 1)) {
            rasterize_path((uint32)&wide_2, 0, 0, *((uint32 *)text_1 + 4), *((uint32 *)text_1 + 5), (uint32)&wide_3, value_3);
            if (DWORD2(wide_3))
                fill_path_with_coverage((uint32)text_1, (uint32)&wide_3, 0, 0, (uint32)&value_4, 1, 0, 0x100000);
        }
        if ((uint64)wide_4) {
            *((uint64 *)&wide_4 + 1) = wide_4;
            operator_delete();
        }
        if (value_10)
            operator_delete();
        if (value_8) {
            value_9 = value_8;
            operator_delete();
        }
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
            operator_delete();
        }
        return 0;
    }
    return value_1;
}

// Fills the whole drawing target with one color.
int64 clear_graphics_surface(int64 translate_image_address_2, uint32 arg_1) {
    uint32 value_1;
    int64 value_2, value_4, i, value_5, value_6;
    int value_3;

    value_1 = 2;
    if (translate_image_address_2) {
        value_2 = translate_image_address_2;
        if (is_memory_readable(translate_image_address_2, 4) && *(uint32 *)translate_image_address_2 == 1447514113) {
            value_3 = AT(uint32, translate_image_address_2, 20);
            if (value_3 > 0) {
                LOW32(translate_image_address_2) = AT(uint32, translate_image_address_2, 16);
                value_4 = 0;
                for (i = 0; i < value_3; ++i) {
                    if ((int)translate_image_address_2 > 0) {
                        value_5 = AT(uint64, value_2, 8);
                        value_6 = 0;
                        do {
                            *(uint32 *)(value_5 + value_4 * AT(int, value_2, 24) + 4 * value_6++) =
                                (((((HIGH8(arg_1) * (arg_1 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) + HIGH8(arg_1) * (arg_1 & 0xFF00FF) +
                                  8388736) >>
                                 8) &
                                    0xFF00FF |
                                (HIGH8(arg_1) * BYTE1(arg_1) + (uint8)((uint16)(HIGH8(arg_1) * BYTE1(arg_1) + 128) >> 8) + 128) & 0xFF00 |
                                arg_1 & 0xFF000000;
                            translate_image_address_2 = AT(int, value_2, 16);
                        } while (value_6 < translate_image_address_2);
                        value_3 = AT(uint32, value_2, 20);
                    }
                    value_4 += 4;
                }
            }
            return 0;
        }
    }
    return value_1;
}

// Strokes the outline of a path with a pen.
int64 draw_graphics_path(uint32 *translate_image_address_2, float *translate_image_address_3, int64 translate_image_address_4) {
    uint32 value_1, value_3;
    float transform_scale, fmaxf_2;
    int value_2;
    Vec128 vector_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    int64 value_4, value_5, value_6, value_7;
    uint32 *pointer_1;
    float *pointer_2;

    if (translate_image_address_2) {
        pointer_1 = 0;
        if (is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514113)
            pointer_1 = translate_image_address_2;
        if (translate_image_address_3)
            goto LABEL_6;
    LABEL_11:
        pointer_2 = 0;
        goto LABEL_12;
    }
    pointer_1 = 0;
    if (!translate_image_address_3)
        goto LABEL_11;
LABEL_6:
    pointer_2 = 0;
    if (is_memory_readable(translate_image_address_3, 4) && *(uint32 *)translate_image_address_3 == 1447514116)
        pointer_2 = translate_image_address_3;
LABEL_12:
    value_1 = 2;
    if (translate_image_address_4 && is_memory_readable(translate_image_address_4, 4) && pointer_1 && pointer_2 &&
        *(uint32 *)translate_image_address_4 == 1447514115) {
        wide_4 = block_16c4f0;
        LOW32(wide_5) = pointer_1[14];
        DWORD1(wide_5) = wide_5;
        multiply_affine_transforms(&vector_1, (uint64 *)&wide_4, (int64)(pointer_1 + 8));
        fmaxf_2 = pointer_2[2];
        transform_scale = get_transform_scale(vector_1.m128_f32);
        fmaxf_2 =
            AS(float, fmaxf(AS(vec_f4, (float)(fmaxf_2 * transform_scale) * *(float *)&int_16c700), AS(vec_f4, *(float *)&int_16c700)));
        wide_7 = 0;
        wide_6 = 0;
        wide_5 = 0;
        wide_4 = 0;
        value_7 = 0;
        transform_path_points((int64 *)&wide_2, (int64 **)(translate_image_address_4 + 8), (uint64 *)&vector_1);
        stroke_path_outline(&wide_2, &wide_4, fmaxf_2, fmaxf_2);
        if (value_6)
            operator_delete();
        if (*((uint64 *)&wide_3 + 1)) {
            value_5 = *((uint64 *)&wide_3 + 1);
            operator_delete();
        }
        if ((uint64)wide_2) {
            *((uint64 *)&wide_2 + 1) = wide_2;
            operator_delete();
        }
        value_2 = HIGH8(*((uint32 *)pointer_2 + 1));
        value_3 = (((((value_2 * ((uint32)pointer_2[1] & 0xFF00FFu) + 8388736) >> 8) & 0xFF00FF) +
                    value_2 * ((uint32)pointer_2[1] & 0xFF00FF) + 8388736) >>
                   8) &
                      0xFF00FF |
                  ((uint16)value_2 * (uint8)BYTE1(*((uint32 *)pointer_2 + 1)) +
                   (uint8)((uint16)(value_2 * (uint8)BYTE1(*((uint32 *)pointer_2 + 1)) + 128) >> 8) + 128) &
                      0xFF00 |
                  (uint32)pointer_2[1] & 0xFF000000;
        wide_1 = 0;
        value_4 = 0;
        wide_3 = 0;
        wide_2 = 0;
        value_5 = 0;
        if ((uint64)wide_4 != *((uint64 *)&wide_4 + 1)) {
            rasterize_path((uint32)&wide_4, 0, 0, pointer_1[4], pointer_1[5], (uint32)&wide_2, 0);
            if (DWORD2(wide_2))
                fill_path_with_coverage((uint32)pointer_1, (uint32)&wide_2, 0, 0, (uint32)&value_3, 1, 0, 0x100000);
        }
        if ((uint64)wide_3) {
            *((uint64 *)&wide_3 + 1) = wide_3;
            operator_delete();
        }
        if ((uint64)wide_7)
            operator_delete();
        if (*((uint64 *)&wide_5 + 1)) {
            *(uint64 *)&wide_6 = *((uint64 *)&wide_5 + 1);
            operator_delete();
        }
        if ((uint64)wide_4) {
            *((uint64 *)&wide_4 + 1) = wide_4;
            operator_delete();
        }
        return 0;
    }
    return value_1;
}

// Creates an image of a given size and format, from caller pixels or new ones.
int64 create_bitmap_from_pixels(uint32 arg_1, uint32 arg_2, int arg_3, int arg_4, int64 arg_5, int64 *pointer_1) {
    int64 operator_new_2, value_1, operator_new_3, calloc_2;
    uint32 value_2;

    if ((int)arg_1 <= 0 || (int)arg_2 <= 0 || arg_4 != 139273 && arg_4 != (uint32)0x26200ALL && arg_4 != (uint32)0xE200BLL ||
        arg_5 && ((int)(4 * arg_1) > arg_3 || (arg_3 & 3) != 0)) {
        write_log_line_cc1cc("GDI+: bitmap of %dx%d, format %x, no room here", arg_1, arg_2, arg_4);
        return 2;
    }
    operator_new_2 = operator_new(64);
    value_1 = arg_5;
    operator_new_3 = operator_new_2;
    AT(uint8, operator_new_2, 33) = arg_4 == (uint32)0x26200ALL;
    AT(uint128, operator_new_2, 40) = 0;
    AT(uint64, operator_new_2, 56) = 0;
    calloc_2 = arg_5;
    AT(uint8, operator_new_3, 32) = arg_5 == 0;
    if (!arg_5) {
        calloc_2 = calloc(arg_1 * (uint64)arg_2, 4u);
        value_1 = 0;
    }
    value_2 = arg_1;
    if (value_1)
        value_2 = arg_3 / 4;
    AT(uint64, operator_new_3, 8) = calloc_2;
    AT(uint32, operator_new_3, 16) = arg_1;
    AT(uint32, operator_new_3, 20) = arg_2;
    AT(uint32, operator_new_3, 24) = value_2;
    if (calloc_2) {
        if (pointer_1) {
            *(uint32 *)operator_new_3 = 1447514114;
            *pointer_1 = operator_new_3;
            return 0;
        }
        if (!value_1)
            free();
        operator_delete();
        return 2;
    }
    operator_delete();
    return 3;
}

// Reads a picture file and decodes it into an image object.
int64 load_image_from_file(int64 malloc_2, int64 *pointer_1) {
    uint32 value_1, value_4;
    int64 c_file_stream, c_file_stream_2, operator_new_2, value_2, value_5, value_7;
    int64 tell_c_stream_2;
    uint64 value_3, from_c_stream;
    bool value_6;
    uint8 *pointer_2;
    char buffer_1[264];
    uint8 *pointer_3;

    value_1 = 10;
    if (!malloc_2)
        return value_1;
    if (!(uint8)translate_windows_path(malloc_2, buffer_1, 0x104u))
        return value_1;
    c_file_stream = open_c_file_stream(buffer_1, aRb_0);
    if (!c_file_stream)
        return value_1;
    c_file_stream_2 = c_file_stream;
    operator_new_2 = operator_new(64);
    value_7 = operator_new_2 + 8;
    AT(uint16, operator_new_2, 32) = 0;
    pointer_2 = (uint8 *)(operator_new_2 + 40);
    AT(uint128, operator_new_2, 40) = 0;
    AT(uint64, operator_new_2, 56) = 0;
    AT(uint128, operator_new_2, 8) = 0;
    AT(uint32, operator_new_2, 24) = 0;
    seek_c_stream(c_file_stream_2, 0, 2);
    tell_c_stream_2 = tell_c_stream(c_file_stream_2);
    seek_c_stream(c_file_stream_2, 0, 0);
    if (tell_c_stream_2 <= 0) {
        close_c_stream_if_set(c_file_stream_2);
    } else {
        pointer_3 = (uint8 *)(operator_new_2 + 40);
        basic_string_resize((uint64 *)(operator_new_2 + 40), tell_c_stream_2, 0);
        value_2 = operator_new_2 + 41;
        value_3 = AT(uint8, operator_new_2, 40) >> 1;
        if ((AT(uint8, operator_new_2, 40) & 1) != 0) {
            value_2 = AT(uint64, operator_new_2, 56);
            value_3 = AT(uint64, operator_new_2, 48);
        }
        from_c_stream = read_from_c_stream(value_2, 1u, value_3, c_file_stream_2);
        value_4 = AT(uint8, operator_new_2, 40);
        if ((value_4 & 1) != 0)
            value_5 = AT(uint64, operator_new_2, 48);
        else
            value_5 = value_4 >> 1;
        close_c_stream_if_set(c_file_stream_2);
        value_6 = from_c_stream == value_5;
        pointer_2 = pointer_3;
        if (value_6 && stbi_info_from_memory(pointer_3, operator_new_2 + 16, operator_new_2 + 20)) {
            if (pointer_1) {
                *(uint32 *)operator_new_2 = 1447514114;
                *pointer_1 = operator_new_2;
                return 0;
            } else {
                if (AT(uint8, operator_new_2, 32))
                    free();
                if ((*pointer_2 & 1) != 0)
                    operator_delete();
                operator_delete();
                return 2;
            }
        }
    }
    write_log_line_cc1cc("GDI+: cannot read the picture %s", buffer_1);
    if (AT(uint8, operator_new_2, 32))
        free();
    if ((*pointer_2 & 1) != 0)
        operator_delete();
    operator_delete();
    return 3;
}

// Frees an image and its pixels.
int64 dispose_image(int64 translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) &&
        *(uint32 *)translate_image_address_2 == 1447514114) {
        *(uint32 *)translate_image_address_2 = 0;
        if (AT(uint8, translate_image_address_2, 32))
            free();
        if ((AT(uint8, translate_image_address_2, 40) & 1) != 0)
            operator_delete();
        operator_delete();
        return 0;
    }
    return value_1;
}

// Returns the width of an image.
int64 get_image_width(uint32 *translate_image_address_2, uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && pointer_1 &&
        *translate_image_address_2 == 1447514114) {
        *pointer_1 = translate_image_address_2[4];
        return 0;
    }
    return value_1;
}

// Returns the height of an image.
int64 get_image_height(uint32 *translate_image_address_2, uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && pointer_1 &&
        *translate_image_address_2 == 1447514114) {
        *pointer_1 = translate_image_address_2[5];
        return 0;
    }
    return value_1;
}

// Allocates an image attributes object.
int64 create_image_attributes(uint64 *pointer_1) {
    uint32 *operator_new_2;

    operator_new_2 = (uint32 *)operator_new(4);
    if (pointer_1) {
        *operator_new_2 = 1447514121;
        *pointer_1 = operator_new_2;
        return 0;
    } else {
        operator_delete();
        return 2;
    }
}

// Accepts disposal of an image attributes object.
int64 dispose_image_attributes(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514121) {
        operator_delete();
        return 0;
    }
    return value_1;
}

// Accepts a setting on image attributes after checking the handle.
int64 set_image_attribute(uint32 *translate_image_address_2) {
    uint32 value_1;

    value_1 = 2;
    if (translate_image_address_2 && is_memory_readable(translate_image_address_2, 4))
        return 2 * (uint32)(*translate_image_address_2 != 1447514121);
    return value_1;
}

// Draws an image rectangle through the transform with clipping.
int64 draw_image_transformed(int *translate_image_address_2, uint64 translate_image_address_3, vec_f4 vector_1_in, vec_f4 vector_2_in,
                             vec_f4 vector_3_in, vec_f4 vector_4_in, vec_f4 vector_5_in, vec_f4 vector_6_in, vec_f4 vector_7_in,
                             vec_f4 vector_8_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5 = {.f4 = vector_5_in};
    Vec128 vector_6 = {.f4 = vector_6_in};
    Vec128 vector_7 = {.f4 = vector_7_in};
    Vec128 vector_8 = {.f4 = vector_8_in};
    uint32 value_1, value_10, value_26;
    int64 value_2, value_3, value_5, value_6, value_11, stbi_load, value_13, value_14, value_15, value_16, value_17, value_18, value_21,
        value_24;
    int64 value_34, value_35, value_36, value_37, value_41, value_42, value_43, value_44, stbi_load_2;
    uint64 value_4, value_19, value_20, value_22, value_23, value_25, value_30, value_31, value_32, value_33;
    Vec128 inserted, vector_9, vector_10, vector_11, vector_12, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19,
        vector_20, vector_21;
    Vec128 vector_22, vector_23, vector_24, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_43;
    Vec128 vector_44, vector_45;
    float amount_1, amount_2;
    int value_7, value_8, value_9, value_12, value_27, value_28, value_38, value_40;
    Vec128 si128, vector_25, vector_26, vector_27, vector_28, vector_29, vector_30, vector_31, vector_42;
    double amount_3;
    char value_39;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    int *pointer_1;
    Vec128 *pointer_2;
    int64 (*current_scale_image_row_filtered)();
    uint32 *pointer_3;
    uint128 buffer_1[2];
    int64 (*value_29)();
    Vec128 *pointer_4;
    int64 (*current_scale_image_row_filtered_2)();
    int *pointer_5;
    Vec128 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    value_6 = 0;
    vector_39 = vector_8;
    vector_44 = vector_7;
    vector_41 = vector_6;
    vector_40 = vector_5;
    vector_38 = vector_4;
    vector_45 = vector_3;
    vector_37 = vector_2;
    vector_36 = vector_1;
    if (translate_image_address_2) {
        pointer_1 = 0;
        if (is_memory_readable(translate_image_address_2, 4) && *translate_image_address_2 == 1447514113)
            pointer_1 = translate_image_address_2;
    } else {
        pointer_1 = 0;
    }
    value_1 = 2;
    if (translate_image_address_3 && is_memory_readable(translate_image_address_3, 4)) {
        value_4 = 0;
        if (*(uint32 *)translate_image_address_3 == 1447514114)
            value_4 = translate_image_address_3;
        if (pointer_1) {
            if (*(uint32 *)translate_image_address_3 == 1447514114) {
                value_1 = 0;
                if (vector_45.m128_f32[0] != 0.0 && vector_38.m128_f32[0] != 0.0 && vector_44.m128_f32[0] > 0.0 &&
                    vector_39.m128_f32[0] > 0.0) {
                    pointer_2 = (Vec128 *)(translate_image_address_3 + 8);
                    if (AT(uint64, translate_image_address_3, 8))
                        goto LABEL_18;
                    value_10 = AT(uint8, translate_image_address_3, 40);
                    value_11 = (value_10 & 1) != 0 ? AT(uint64, translate_image_address_3, 48) : value_10 >> 1;
                    value_1 = 3;
                    if (value_11) {
                        value_34 = AT(uint64, translate_image_address_3, 56);
                        vector_42 = mm_loadu_si128((const Vec128 *)(translate_image_address_3 + 40));
                        AT(uint128, translate_image_address_3, 40) = 0;
                        AT(uint64, translate_image_address_3, 56) = 0;
                        LOW32(wide_4) = 0;
                        LOW32(wide_8) = 0;
                        stbi_load = stbi_load_from_memory(&vector_42, &wide_4, &wide_8, yield_if_running_too_long);
                        stbi_load_2 = stbi_load;
                        if (stbi_load) {
                            value_12 = wide_8;
                            if ((int)wide_8 > 0) {
                                pointer_6 = (Vec128 *)(translate_image_address_3 + 8);
                                value_33 = value_4;
                                pointer_5 = pointer_1;
                                value_42 = ~stbi_load;
                                value_43 = stbi_load + 4;
                                value_13 = 4;
                                value_14 = 0;
                                si128 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b230);
                                vector_25 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b850);
                                vector_26 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b140);
                                vector_27 = mm_load_si128((const Vec128 *)&block_16ba20);
                                value_15 = 0;
                                value_16 = 0;
                                do {
                                    if ((value_16 & 7) == 0) {
                                        yield_if_running_too_long();
                                        vector_27 = mm_load_si128((const Vec128 *)&block_16ba20);
                                        vector_26 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b140);
                                        vector_25 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b850);
                                        si128 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b230);
                                        stbi_load = stbi_load_2;
                                    }
                                    value_17 = (int)wide_4;
                                    if ((int)wide_4 > 0) {
                                        value_18 = stbi_load + 4 * (int)wide_4 * value_16;
                                        value_19 = stbi_load + (int)wide_4 * (4 * value_16 + 4);
                                        if (value_43 + (int)wide_4 * 4 * value_16 > value_19)
                                            value_19 = value_43 + (int)wide_4 * 4 * value_16;
                                        value_20 = value_19 + value_42 + (int)wide_4 * -4 * value_16;
                                        pointer_3 = (uint32 *)(stbi_load + 4 * (int)wide_4 * value_16);
                                        if (value_20 < 0xC)
                                            goto LABEL_47;
                                        value_21 = (value_20 >> 2) + 1;
                                        pointer_3 = (uint32 *)(value_18 + 4 * (value_21 & 0xFFFFFFFFFFFFFFFCLL));
                                        value_3 = stbi_load + (int)wide_4 * value_15;
                                        value_22 = stbi_load + (int)wide_4 * value_13;
                                        if (value_43 + (int)wide_4 * value_15 > value_22)
                                            value_22 = value_43 + (int)wide_4 * value_15;
                                        value_23 = (((value_22 + value_42 + (int)wide_4 * value_14) >> 2) + 1) & 0xFFFFFFFFFFFFFFFCLL;
                                        value_24 = 0;
                                        do {
                                            vector_28 = mm_loadu_si128((const Vec128 *)(value_3 + 4 * value_24));
                                            vector_29 = mm_srli_epi32(vector_28, 0x18u);
                                            vector_30 =
                                                mm_add_epi32(mm_mullo_epi32(mm_shuffle_epi8(vector_28, si128), vector_29), vector_25);
                                            vector_31 = mm_add_epi32(mm_mullo_epi32(mm_srli_epi16(vector_28, 8u), vector_29), vector_25);
                                            *(Vec128 *)(value_3 + 4 * value_24) = mm_or_si128(
                                                mm_or_si128(mm_and_si128(vector_28, vector_27),
                                                            mm_srli_epi16(mm_add_epi32(mm_srli_epi16(vector_30, 8u), vector_30), 8u)),
                                                mm_and_si128(mm_add_epi32(mm_srli_epi16(vector_31, 8u), vector_31), vector_26));
                                            value_24 += 4;
                                        } while (value_23 != value_24);
                                        if (value_21 != (value_21 & 0xFFFFFFFFFFFFFFFCLL)) {
                                        LABEL_47:
                                            value_25 = value_18 + 4 * value_17;
                                            do {
                                                value_26 = HIGH8(*pointer_3);
                                                value_27 = value_26 * (__ROL4__(*pointer_3, 16) & 0xFF00FF);
                                                value_3 = ((uint32)(value_27 + 8388736) >> 8) & 0xFF00FF;
                                                *pointer_3 = ((uint32)(value_3 + value_27 + 8388736) >> 8) & 0xFF00FF |
                                                             ((uint16)value_26 * (uint8)BYTE1(*pointer_3) +
                                                              (uint8)((uint16)(value_26 * (uint8)BYTE1(*pointer_3) + 128) >> 8) + 128) &
                                                                 0xFF00 |
                                                             *pointer_3 & 0xFF000000;
                                                ++pointer_3;
                                            } while ((uint64)pointer_3 < value_25);
                                        }
                                    }
                                    ++value_16;
                                    value_12 = wide_8;
                                    value_15 += 4;
                                    value_13 += 4;
                                    value_14 -= 4;
                                } while (value_16 < (int)wide_8);
                                pointer_1 = pointer_5;
                                value_4 = value_33;
                                pointer_2 = pointer_6;
                                value_1 = 3;
                            }
                            value_2 = (uint32)wide_4;
                            pointer_2->m128i_i64[0] = stbi_load;
                            AT(uint32, value_4, 16) = value_2;
                            AT(uint32, value_4, 20) = value_12;
                            AT(uint32, value_4, 24) = value_2;
                            AT(uint8, value_4, 32) = 1;
                        } else {
                            write_log_line_cc1cc("GDI+: picture broken or out of memory (%dx%d)", AT(uint32, translate_image_address_3, 16),
                                                 AT(uint32, translate_image_address_3, 20));
                            stbi_load = stbi_load_2;
                        }
                        if ((vector_42.m128i_i8[0] & 1) != 0) {
                            operator_delete();
                            stbi_load = stbi_load_2;
                        }
                        if (stbi_load) {
                        LABEL_18:
                            vector_42 = (Vec128)block_16c4f0;
                            LOW32(value_34) = pointer_1[14];
                            HIGH32(value_34) = value_34;
                            ((Vec128 * (*)()) multiply_affine_transforms)(&wide_4, &vector_42, pointer_1 + 8, value_2, value_3);
                            *(float *)vector_42.m128i_i32 = vector_45.m128_f32[0] / vector_44.m128_f32[0];
                            *(int64 *)((char *)vector_42.m128i_i64 + 4) = 0;
                            inserted = mm_insert_ps(vector_45, vector_38, 16);
                            *(float *)&vector_42.m128i_i32[3] = vector_38.m128_f32[0] / vector_39.m128_f32[0];
                            vector_45 = mm_insert_ps(vector_40, (Vec128)vector_41.m128_u32[0], 16);
                            vector_44 = mm_insert_ps(vector_44, vector_39, 16);
                            mm_storel_ps((double *)&value_34, mm_sub_ps(mm_insert_ps(vector_36, (Vec128)vector_37.m128_u32[0], 16),
                                                                        mm_div_ps(mm_mul_ps(inserted, vector_45), vector_44)));
                            ((Vec128 * (*)()) multiply_affine_transforms)(&value_30, &wide_4, &vector_42, value_5, value_6);
                            vector_9 = (Vec128)value_30;
                            vector_10 = (Vec128)value_31;
                            vector_11 = mm_movehdup_ps((Vec128)value_30);
                            vector_12 = mm_movehdup_ps((Vec128)value_31);
                            vector_12.m128_f32[0] =
                                (float)(vector_12.m128_f32[0] * *(float *)&value_30) - (float)(*(float *)&value_31 * vector_11.m128_f32[0]);
                            LOW32(amount_1) = block_16bde0 & vector_12.m128_i32[0];
                            if (*(float *)&windows_graphics_int_16ca68 <= AS_FLOAT(block_16bde0 & vector_12.m128_i32[0])) {
                                value_34 = pointer_2[1].m128i_i64[0];
                                vector_42 = *pointer_2;
                                vector_43 = mm_div_ps(mm_insert_ps(mm_insert_ps(mm_shuffle_ps((Vec128)value_31, (Vec128)value_30, 37),
                                                                                mm_xor_ps(vector_11, (Vec128)block_16c1e0), 16),
                                                                   mm_xor_ps((Vec128)block_16c1e0, (Vec128)value_31), 32),
                                                      mm_shuffle_ps(vector_12, vector_12, 0));
                                vector_13 = (Vec128)value_32;
                                vector_14 = mm_blend_ps((Vec128)value_30, (Vec128)value_31, 2);
                                mm_storel_ps((double *)&value_35,
                                             mm_div_ps(mm_sub_ps(mm_mul_ps(mm_blend_ps((Vec128)value_31, (Vec128)value_30, 2),
                                                                           mm_shuffle_ps(vector_13, vector_13, 225)),
                                                                 mm_mul_ps(mm_shuffle_ps(vector_14, vector_14, 225), (Vec128)value_32)),
                                                       mm_moveldup_ps(vector_12)));
                                vector_15 = mm_add_ps(vector_44, vector_45);
                                value_38 = 1;
                                value_39 = AT(uint8, value_4, 33);
                                vector_16 = mm_and_ps(mm_round_ps(vector_45, 9), mm_cmplt_ps((Vec128)0LL, vector_45));
                                wide_3 = 0;
                                wide_2 = 0;
                                wide_1 = 0;
                                value_40 = 0;
                                mm_storel_ps((double *)&value_36, vector_16);
                                vector_17 = mm_cvtepi32_ps((Vec128)AT(uint64, value_4, 16));
                                vector_18 = mm_blendv_ps(vector_17, mm_round_ps(vector_15, 10), mm_cmplt_ps(vector_15, vector_17));
                                mm_storel_ps((double *)&value_37, vector_18);
                                vector_19 = mm_cmpnle_ps(vector_18, vector_16);
                                if (mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_19, vector_19)) == 3) {
                                    amount_2 = fsqrt(amount_1);
                                    vector_20 = (Vec128)(uint32)int_16c594;
                                    vector_20.m128_f32[0] = *(float *)&int_16c594 / amount_2;
                                    value_7 = (int)mm_round_ss((Vec128)0LL, vector_20, 10).m128_f32[0];
                                    value_8 = 8;
                                    if ((float)(*(float *)&int_16c594 / amount_2) < *(float *)&int_16c5f8)
                                        value_8 = value_7;
                                    value_9 = 1;
                                    if (*(float *)&windows_graphics_int_16ca6c < vector_20.m128_f32[0])
                                        value_9 = value_8;
                                    value_38 = value_9;
                                    vector_21 = mm_mul_ps(mm_moveldup_ps(vector_41), vector_10);
                                    vector_22 = mm_mul_ps(mm_moveldup_ps(vector_40), vector_9);
                                    vector_23 = mm_mul_ps(mm_moveldup_ps(vector_15), vector_9);
                                    buffer_1[0] = AS(uint128, mm_movelh_ps(mm_add_ps(mm_add_ps(vector_22, vector_21), vector_13),
                                                                           mm_add_ps(mm_add_ps(vector_21, vector_23), vector_13)));
                                    vector_24 = mm_mul_ps(mm_movehdup_ps(vector_15), vector_10);
                                    buffer_1[1] = AS(uint128, mm_movelh_ps(mm_add_ps(mm_add_ps(vector_23, vector_24), vector_13),
                                                                           mm_add_ps(mm_add_ps(vector_24, vector_22), vector_13)));
                                    wide_7 = 0;
                                    wide_6 = 0;
                                    wide_5 = 0;
                                    wide_4 = 0;
                                    value_41 = 0;
                                    append_oriented_polygon(&wide_4, buffer_1, 4u);
                                    current_scale_image_row_filtered = 0;
                                    if (*((float *)&value_30 + 1) == 0.0 && *(float *)&value_31 == 0.0) {
                                        if (AT(uint8, value_4, 33)) {
                                            current_scale_image_row_filtered = 0;
                                        } else {
                                            wide_8 = 0;
                                            get_path_bounds((uint64 **)&wide_4, &wide_8);
                                            vector_13.m128_f32[0] = (float)pointer_1[4];
                                            vector_35 = (Vec128)(uint32)wide_8;
                                            vector_32 = vector_13;
                                            vector_32.m128_f32[0] =
                                                AS(float, fminf(AS(vec_f4, vector_13.m128_f32[0]), AS(vec_f4, *(float *)&wide_8)));
                                            vector_33 = AS(Vec128, 0);
                                            vector_34 = mm_andnot_ps(mm_cmplt_ss((Vec128)(uint32)wide_8, (Vec128)0LL), vector_32);
                                            vector_35.m128_f32[0] = *(float *)&wide_8 + *((float *)&wide_8 + 2);
                                            if ((float)(*(float *)&wide_8 + *((float *)&wide_8 + 2)) >= 0.0) {
                                                vector_33 = vector_13;
                                                if (vector_35.m128_f32[0] <= vector_13.m128_f32[0])
                                                    vector_33 = vector_35;
                                            }
                                            *(uint64 *)&amount_3 = mm_round_ss((Vec128)0LL, vector_33, 10).m128_u64[0];
                                            draw_image_rows(&vector_42, (int)mm_round_ss((Vec128)0LL, vector_34, 9).m128_f32[0],
                                                            (int)*(float *)&amount_3 + 1, amount_3, *(double *)vector_34.m128_u64,
                                                            *(double *)vector_33.m128_u64, *(double *)vector_13.m128_u64,
                                                            *(double *)vector_32.m128_u64);
                                            current_scale_image_row_filtered = scale_image_row_filtered;
                                        }
                                    }
                                    value_28 = 0;
                                    value_29 = inside_c6bb0;
                                    pointer_4 = &vector_42;
                                    current_scale_image_row_filtered_2 = current_scale_image_row_filtered;
                                    wide_9 = 0;
                                    wide_8 = 0;
                                    value_44 = 0;
                                    if ((uint64)wide_4 != *((uint64 *)&wide_4 + 1)) {
                                        rasterize_path((uint32)&wide_4, 0, 0, pointer_1[4], pointer_1[5], (uint32)&wide_8, 0);
                                        if (DWORD2(wide_8))
                                            fill_path_with_coverage((uint32)pointer_1, (uint32)&wide_8, 0, 0, (uint32)&value_28, 1, 0,
                                                                    0x100000);
                                    }
                                    if ((uint64)wide_9) {
                                        *((uint64 *)&wide_9 + 1) = wide_9;
                                        operator_delete();
                                    }
                                    if ((uint64)wide_7)
                                        operator_delete();
                                    if (*((uint64 *)&wide_5 + 1)) {
                                        *(uint64 *)&wide_6 = *((uint64 *)&wide_5 + 1);
                                        operator_delete();
                                    }
                                    if ((uint64)wide_4) {
                                        *((uint64 *)&wide_4 + 1) = wide_4;
                                        operator_delete();
                                    }
                                    if (*((uint64 *)&wide_2 + 1)) {
                                        *(uint64 *)&wide_3 = *((uint64 *)&wide_2 + 1);
                                        operator_delete();
                                    }
                                }
                                if ((uint64)wide_1) {
                                    *((uint64 *)&wide_1 + 1) = wide_1;
                                    operator_delete();
                                }
                            }
                            return 0;
                        }
                    }
                }
            }
        }
    }
    return value_1;
}

// Draws a band of rows of a scaled image into the target.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/windows_graphics.s.
void draw_image_rows(uint64 *pointer_1, int arg_1, int arg_2, double amount_1, double amount_2, double amount_3, double amount_4,
                     double amount_5) {
    int value_1, value_3, value_4, i, value_5, value_12, value_18, value_29, value_30, value_41, value_42, value_58, value_59;
    int64 value_2, value_7, value_8, value_9, operator_new_2, value_14, value_15, value_16, value_17, value_20, value_21, value_22,
        operator_new_3, value_25;
    int64 value_26, value_27, value_28, value_31, value_32, value_33, value_34, operator_new_4, value_37, value_38, value_39, value_40,
        value_44, value_45;
    int64 value_48, operator_new_5, value_50, value_52, value_54, value_55, value_57;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    uint64 value_6, value_10, value_11, value_13, value_19, value_23, value_24, value_35, value_36, value_43, value_46, value_47, value_49,
        value_53;
    int128 wide_1, wide_2, wide_3, wide_4;
    int16 value_51;
    int32 value_56;
    float amount_6, amount_7;
    uint64 *pointer_2;
    int *pointer_3;
    int *pointer_4;
    int *pointer_5;
    int *pointer_6;
    int *pointer_7;
    int *pointer_8;
    int *pointer_9;
    int *pointer_10;
    int *pointer_11;
    int *pointer_12;
    int *pointer_13;
    int *pointer_14;
    char *text_1;
    char *text_2;
    uint16 *pointer_15;
    char *text_3;
    char **pointer_16;
    int **pointer_17;

    *((uint32 *)pointer_1 + 30) = arg_1;
    if (arg_1 < arg_2) {
        value_1 = arg_1;
        pointer_2 = pointer_1;
        pointer_17 = (int **)(pointer_1 + 9);
        pointer_16 = (char **)(pointer_1 + 12);
        do {
            value_4 = *((uint32 *)pointer_2 + 16);
            amount_6 = (float)value_1;
            value_58 = value_1;
            if (value_4 < 2)
                goto LABEL_38;
            pointer_3 = (int *)pointer_2[10];
            for (i = 0; i < value_4; ++i) {
                vector_1 = 0;
                vector_1.m128_f32[0] = (float)((float)((float)((float)((float)i + *(float *)&int_16c700) / (float)value_4) + amount_6) *
                                               *((float *)pointer_2 + 6)) +
                                       *((float *)pointer_2 + 10);
                vector_2.m128_i32[0] = *((uint32 *)pointer_2 + 12);
                vector_3 = (Vec128) * ((uint32 *)pointer_2 + 14);
                vector_3.m128_f32[0] = fminf(vector_3.m128_f32[0] + *(float *)&int_16c684, vector_1.m128_f32[0]);
                vector_4 = mm_cmplt_ss(vector_1, vector_2);
                value_5 = (int)AS_FLOAT(vector_4.m128_i32[0] & vector_2.m128_i32[0] | mm_andnot_ps(vector_4, vector_3).m128_u32[0]);
                value_6 = pointer_2[11];
                if ((uint64)pointer_3 < value_6) {
                    *pointer_3++ = value_5;
                    goto LABEL_27;
                }
                value_59 = i;
                pointer_4 = *pointer_17;
                value_7 = (char *)pointer_3 - (char *)*pointer_17;
                value_8 = value_7 >> 2;
                if ((uint64)((value_7 >> 2) + 1) > 0x3FFFFFFFFFFFFFFFLL)
                    goto LABEL_107;
                value_9 = value_6 - (uint64)pointer_4;
                value_10 = value_9 >> 1;
                if (value_9 >> 1 <= (uint64)(value_8 + 1))
                    value_10 = value_8 + 1;
                if ((uint64)value_9 >= 0x7FFFFFFFFFFFFFFCLL)
                    value_10 = 0x3FFFFFFFFFFFFFFFLL;
                if (value_10) {
                    if (value_10 > 0x3FFFFFFFFFFFFFFFLL)
                        goto LABEL_108;
                    operator_new_2 = operator_new(4 * value_10);
                } else {
                    operator_new_2 = 0;
                }
                pointer_5 = (int *)(operator_new_2 + 4 * value_8);
                *pointer_5 = value_5;
                if (pointer_3 == pointer_4) {
                    i = value_59;
                    goto LABEL_25;
                }
                value_11 = (char *)pointer_3 - (char *)pointer_4 - 4;
                if (value_11 < 0xEC ||
                    (value_13 = ((char *)(pointer_3 - 1) - (char *)pointer_4) & 0xFFFFFFFFFFFFFFFCLL,
                     operator_new_2 + value_7 - 4 - value_13 > operator_new_2 + value_7 - 4) ||
                    (int *)((char *)pointer_3 - value_13 - 4) > pointer_3 - 1 || (uint64)pointer_3 - operator_new_2 - value_7 < 0x20) {
                    pointer_6 = pointer_3;
                    i = value_59;
                    do {
                    LABEL_22:
                        value_12 = *--pointer_6;
                        *--pointer_5 = value_12;
                    } while (pointer_6 != pointer_4);
                    goto LABEL_25;
                }
                value_14 = (value_11 >> 2) + 1;
                value_15 = 4 * (value_14 & 0x7FFFFFFFFFFFFFF8LL);
                pointer_5 = (int *)((char *)pointer_5 - value_15);
                pointer_6 = &pointer_3[value_15 / 0xFFFFFFFFFFFFFFFCLL];
                value_16 = operator_new_2 + 4 * value_8 - 16;
                value_17 = 0;
                i = value_59;
                do {
                    wide_1 = *(uint128 *)&pointer_3[value_17 - 8];
                    *(uint128 *)(value_16 + 4 * value_17) = *(uint128 *)&pointer_3[value_17 - 4];
                    *(uint128 *)(value_16 + 4 * value_17 - 16) = wide_1;
                    value_17 -= 8;
                } while (-(int64)(value_14 & 0xFFFFFFFFFFFFFFF8LL) != value_17);
                if (value_14 != (value_14 & 0x7FFFFFFFFFFFFFF8LL))
                    goto LABEL_22;
            LABEL_25:
                pointer_3 = (int *)(operator_new_2 + 4 * value_8 + 4);
                pointer_2 = pointer_1;
                pointer_1[9] = pointer_5;
                pointer_1[10] = pointer_3;
                pointer_1[11] = operator_new_2 + 4 * value_10;
                if (pointer_4)
                    operator_delete();
            LABEL_27:
                pointer_2[10] = pointer_3;
                value_4 = *((uint32 *)pointer_2 + 16);
                if (value_4 < 2)
                    break;
            }
            value_3 = value_58;
            if (value_4 <= 1) {
            LABEL_38:
                vector_5 = (Vec128)LOW32(amount_6);
                amount_7 =
                    (float)((float)((float)(amount_6 + *(float *)&int_16c700) * *((float *)pointer_2 + 6)) + *((float *)pointer_2 + 10)) +
                    *(float *)&int_16c744;
                vector_5.m128_f32[0] = amount_7;
                vector_6 = mm_round_ss((Vec128)0LL, vector_5, 9);
                vector_7.m128_i32[0] = *((uint32 *)pointer_2 + 12);
                vector_8 = (Vec128) * ((uint32 *)pointer_2 + 14);
                vector_8.m128_f32[0] = vector_8.m128_f32[0] + *(float *)&int_16c684;
                vector_9 = vector_8;
                vector_9.m128_f32[0] = fminf(vector_8.m128_f32[0], vector_6.m128_f32[0]);
                vector_10 = mm_cmplt_ss(vector_6, vector_7);
                value_18 = (int)AS_FLOAT(vector_10.m128_i32[0] & vector_7.m128_i32[0] | mm_andnot_ps(vector_10, vector_9).m128_u32[0]);
                pointer_7 = (int *)pointer_2[10];
                value_19 = pointer_2[11];
                if ((uint64)pointer_7 < value_19) {
                    *pointer_7 = value_18;
                    pointer_8 = pointer_7 + 1;
                    goto LABEL_60;
                }
                pointer_9 = *pointer_17;
                value_20 = (char *)pointer_7 - (char *)*pointer_17;
                value_21 = value_20 >> 2;
                if ((uint64)((value_20 >> 2) + 1) > 0x3FFFFFFFFFFFFFFFLL)
                    goto LABEL_107;
                value_22 = value_19 - (uint64)pointer_9;
                value_23 = value_22 >> 1;
                if (value_22 >> 1 <= (uint64)(value_21 + 1))
                    value_23 = value_21 + 1;
                if ((uint64)value_22 >= 0x7FFFFFFFFFFFFFFCLL)
                    value_23 = 0x3FFFFFFFFFFFFFFFLL;
                if (value_23) {
                    vector_13 = vector_8;
                    value_56 = vector_7.m128_i32[0];
                    if (value_23 <= 0x3FFFFFFFFFFFFFFFLL) {
                        operator_new_3 = operator_new(4 * value_23);
                        vector_6 = (Vec128)vector_6.m128_u32[0];
                        vector_7.m128_i32[0] = value_56;
                        vector_8 = vector_13;
                        goto LABEL_49;
                    }
                LABEL_108:
                    throw_bad_array_new_length();
                LABEL_109:
                    throw_font_vector_error();
                    JUMPOUT(0xC6BA4);
                }
                operator_new_3 = 0;
            LABEL_49:
                pointer_10 = (int *)(operator_new_3 + 4 * value_21);
                *pointer_10 = value_18;
                if (pointer_7 != pointer_9) {
                    value_24 = (char *)pointer_7 - (char *)pointer_9 - 4;
                    if (value_24 < 0x1C) {
                        pointer_11 = pointer_7;
                        goto LABEL_57;
                    }
                    if ((uint64)pointer_7 - operator_new_3 - value_20 < 0x20) {
                        pointer_11 = pointer_7;
                        goto LABEL_57;
                    }
                    value_25 = (value_24 >> 2) + 1;
                    value_26 = 4 * (value_25 & 0x7FFFFFFFFFFFFFF8LL);
                    pointer_10 = (int *)((char *)pointer_10 - value_26);
                    pointer_11 = &pointer_7[value_26 / 0xFFFFFFFFFFFFFFFCLL];
                    value_27 = operator_new_3 + 4 * value_21 - 16;
                    value_28 = 0;
                    do {
                        wide_2 = *(uint128 *)&pointer_7[value_28 - 8];
                        *(uint128 *)(value_27 + 4 * value_28) = *(uint128 *)&pointer_7[value_28 - 4];
                        *(uint128 *)(value_27 + 4 * value_28 - 16) = wide_2;
                        value_28 -= 8;
                    } while (-(int64)(value_25 & 0xFFFFFFFFFFFFFFF8LL) != value_28);
                    if (value_25 != (value_25 & 0x7FFFFFFFFFFFFFF8LL)) {
                        do {
                        LABEL_57:
                            value_29 = *--pointer_11;
                            *--pointer_10 = value_29;
                        } while (pointer_11 != pointer_9);
                    }
                }
                value_19 = operator_new_3 + 4 * value_23;
                pointer_8 = (int *)(operator_new_3 + 4 * value_21 + 4);
                pointer_2 = pointer_1;
                pointer_1[9] = pointer_10;
                pointer_1[10] = pointer_8;
                pointer_1[11] = value_19;
                if (pointer_9) {
                    operator_delete();
                    vector_6 = (Vec128)vector_6.m128_u32[0];
                    vector_7.m128_i32[0] = *((uint32 *)pointer_1 + 12);
                    value_19 = pointer_1[11];
                    vector_8 = (Vec128) * ((uint32 *)pointer_1 + 14);
                    vector_8.m128_f32[0] = vector_8.m128_f32[0] + *(float *)&int_16c684;
                }
            LABEL_60:
                pointer_2[10] = pointer_8;
                vector_11 = vector_6;
                vector_11.m128_f32[0] = vector_6.m128_f32[0] + *(float *)&int_16c594;
                vector_8.m128_f32[0] = fminf(vector_8.m128_f32[0], vector_6.m128_f32[0] + *(float *)&int_16c594);
                vector_12 = mm_cmplt_ss(vector_11, vector_7);
                value_30 = (int)AS_FLOAT(vector_12.m128_i32[0] & vector_7.m128_i32[0] | mm_andnot_ps(vector_12, vector_8).m128_u32[0]);
                if ((uint64)pointer_8 < value_19) {
                    *pointer_8 = value_30;
                    value_31 = (int64)(pointer_8 + 1);
                    goto LABEL_82;
                }
                pointer_12 = *pointer_17;
                value_32 = (char *)pointer_8 - (char *)*pointer_17;
                value_33 = value_32 >> 2;
                if ((uint64)((value_32 >> 2) + 1) > 0x3FFFFFFFFFFFFFFFLL) {
                LABEL_107:
                    throw_font_index_vector_error();
                    goto LABEL_108;
                }
                value_34 = value_19 - (uint64)pointer_12;
                value_35 = value_34 >> 1;
                if (value_34 >> 1 <= (uint64)(value_33 + 1))
                    value_35 = value_33 + 1;
                if ((uint64)value_34 >= 0x7FFFFFFFFFFFFFFCLL)
                    value_35 = 0x3FFFFFFFFFFFFFFFLL;
                if (value_35) {
                    if (value_35 > 0x3FFFFFFFFFFFFFFFLL)
                        goto LABEL_108;
                    operator_new_4 = operator_new(4 * value_35);
                } else {
                    operator_new_4 = 0;
                }
                pointer_13 = (int *)(operator_new_4 + 4 * value_33);
                *pointer_13 = value_30;
                if (pointer_8 != pointer_12) {
                    value_36 = (char *)pointer_8 - (char *)pointer_12 - 4;
                    if (value_36 < 0x1C) {
                        pointer_14 = pointer_8;
                        goto LABEL_79;
                    }
                    if ((uint64)pointer_8 - operator_new_4 - value_32 < 0x20) {
                        pointer_14 = pointer_8;
                        goto LABEL_79;
                    }
                    value_37 = (value_36 >> 2) + 1;
                    value_38 = 4 * (value_37 & 0x7FFFFFFFFFFFFFF8LL);
                    pointer_13 = (int *)((char *)pointer_13 - value_38);
                    pointer_14 = &pointer_8[value_38 / 0xFFFFFFFFFFFFFFFCLL];
                    value_39 = operator_new_4 + 4 * value_33 - 16;
                    value_40 = 0;
                    do {
                        wide_3 = *(uint128 *)&pointer_8[value_40 - 8];
                        *(uint128 *)(value_39 + 4 * value_40) = *(uint128 *)&pointer_8[value_40 - 4];
                        *(uint128 *)(value_39 + 4 * value_40 - 16) = wide_3;
                        value_40 -= 8;
                    } while (-(int64)(value_37 & 0xFFFFFFFFFFFFFFF8LL) != value_40);
                    if (value_37 != (value_37 & 0x7FFFFFFFFFFFFFF8LL)) {
                        do {
                        LABEL_79:
                            value_41 = *--pointer_14;
                            *--pointer_13 = value_41;
                        } while (pointer_14 != pointer_12);
                    }
                }
                value_31 = operator_new_4 + 4 * value_33 + 4;
                pointer_2 = pointer_1;
                pointer_1[9] = pointer_13;
                pointer_1[10] = value_31;
                pointer_1[11] = operator_new_4 + 4 * value_35;
                if (pointer_12)
                    operator_delete();
            LABEL_82:
                value_42 = (int)(float)((float)((float)(amount_7 - vector_6.m128_f32[0]) * *(float *)&int_16c54c) + *(float *)&int_16c700);
                pointer_2[10] = value_31;
                text_1 = (char *)pointer_2[13];
                value_43 = pointer_2[14];
                if ((uint64)text_1 < value_43) {
                    *(uint16 *)text_1 = value_42;
                    value_2 = (int64)(text_1 + 2);
                    value_3 = value_58;
                } else {
                    text_2 = *pointer_16;
                    value_44 = text_1 - *pointer_16;
                    value_45 = value_44 >> 1;
                    if (value_44 >> 1 <= -2)
                        goto LABEL_109;
                    value_46 = value_45 + 1;
                    value_47 = value_43 - (uint64)text_2;
                    if (value_47 > value_45 + 1)
                        value_46 = value_47;
                    value_48 = 0x7FFFFFFFFFFFFFFFLL;
                    if (value_47 < 0x7FFFFFFFFFFFFFFELL)
                        value_48 = value_46;
                    value_57 = value_48;
                    if (value_48) {
                        if (value_48 < 0)
                            goto LABEL_108;
                        operator_new_5 = operator_new(2 * value_48);
                    } else {
                        operator_new_5 = 0;
                    }
                    pointer_15 = (uint16 *)(operator_new_5 + 2 * value_45);
                    *pointer_15 = value_42;
                    if (text_1 == text_2) {
                        value_3 = value_58;
                        value_50 = value_48;
                    } else {
                        value_49 = text_1 - text_2 - 2;
                        value_50 = value_57;
                        if (value_49 < 0x1E || (uint64)&text_1[-operator_new_5 - value_44] < 0x20) {
                            text_3 = text_1;
                            value_3 = value_58;
                            goto LABEL_96;
                        }
                        value_52 = (value_49 >> 1) + 1;
                        value_53 = 2 * (value_52 & 0xFFFFFFFFFFFFFFF0LL);
                        pointer_15 = (uint16 *)((char *)pointer_15 - value_53);
                        text_3 = &text_1[-value_53];
                        value_54 = operator_new_5 + 2 * value_45 - 16;
                        value_55 = 0;
                        value_3 = value_58;
                        do {
                            wide_4 = *(uint128 *)&text_1[2 * value_55 - 32];
                            *(uint128 *)(value_54 + 2 * value_55) = *(uint128 *)&text_1[2 * value_55 - 16];
                            *(uint128 *)(value_54 + 2 * value_55 - 16) = wide_4;
                            value_55 -= 16;
                        } while (-(int64)(value_52 & 0xFFFFFFFFFFFFFFF0LL) != value_55);
                        if (value_52 != (value_52 & 0xFFFFFFFFFFFFFFF0LL)) {
                            do {
                            LABEL_96:
                                value_51 = *((uint16 *)text_3 - 1);
                                text_3 -= 2;
                                *--pointer_15 = value_51;
                            } while (text_3 != text_2);
                        }
                    }
                    value_2 = operator_new_5 + 2 * value_45 + 2;
                    pointer_2 = pointer_1;
                    pointer_1[12] = pointer_15;
                    pointer_1[13] = value_2;
                    pointer_1[14] = operator_new_5 + 2 * value_50;
                    if (text_2)
                        operator_delete();
                }
                pointer_2[13] = value_2;
            }
            value_1 = value_3 + 1;
        } while (value_1 != arg_2);
    }
}
#endif

// Averages several source samples into one destination pixel.
int64 sample_image_supersampled(int64 *pointer_1, int arg_1, double amount_1, double amount_2, double amount_3, vec_f4 vector_1_in,
                                vec_f4 vector_2_in, double amount_4, vec_f4 vector_3_in, int64 arg_2, int64 arg_3, int64 arg_4,
                                uint32 arg_5) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_10, vector_11, vector_12, vector_15, vector_16, vector_17, vector_18,
        inserted, vector_29;
    Vec128 vector_30, vector_31, vector_32, vector_33, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41,
        vector_42, vector_47, vector_48;
    Vec128 vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57, vector_58, vector_59,
        vector_60, vector_62, vector_63;
    Vec128 vector_65, vector_66, vector_67, vector_68, vector_70, vector_71, vector_72;
    int64 value_1;
    uint64 value_2;
    char value_3, epi8, value_12;
    uint32 value_4, value_5, value_6, value_7, value_10, value_13, value_14;
    int value_8, value_9, value_11, value_15, value_16;
    Vec128 vector_9, vector_13, vector_14, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, si128,
        vector_27, vector_28;
    Vec128 vector_34, vector_43, vector_44, vector_45, vector_46, vector_61, vector_64, vector_69;
    float amount_5, fminf_2, fminf_3;

    *(float *)vector_1.m128i_i32 = (float)(int)arg_5;
    vector_2.m128_f32[0] = (float)arg_1;
    vector_4 = (Vec128)(uint64)pointer_1[3];
    vector_5 = (Vec128)(uint64)pointer_1[5];
    vector_6 = (Vec128)(uint64)pointer_1[6];
    vector_7 = mm_add_ps((Vec128)(uint64)pointer_1[7], (Vec128)block_16b2f0);
    vector_52 = mm_shuffle_ps(vector_7, vector_7, 0);
    vector_72 = mm_shuffle_ps(vector_7, vector_7, 85);
    value_1 = *pointer_1;
    value_2 = *((int *)pointer_1 + 4);
    value_3 = *((uint8 *)pointer_1 + 68);
    value_16 = arg_5 & 0x7FFFFFFC;
    vector_53 = mm_shuffle_ps(vector_4, vector_4, 0);
    vector_54 = mm_shuffle_ps(vector_4, vector_4, 85);
    vector_56 = mm_shuffle_ps((Vec128)vector_1, (Vec128)vector_1, 0);
    vector_57 = mm_shuffle_ps(vector_2, vector_2, 0);
    vector_58 = mm_shuffle_ps(vector_5, vector_5, 0);
    vector_59 = mm_shuffle_ps(vector_5, vector_5, 85);
    vector_60 = mm_shuffle_ps(vector_6, vector_6, 85);
    vector_61 = mm_shuffle_epi32((Vec128)value_2, 68);
    value_4 = 0;
    vector_55 = (Vec128)mm_slli_epi32(mm_shuffle_epi32(mm_cvtsi32_si128(value_3 == 0), 0), 0x1Fu);
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    vector_8 = (Vec128)(uint64)pointer_1[4];
    vector_9 = (Vec128)mm_movehdup_ps(vector_6);
    vector_10 = mm_movehdup_ps(vector_7);
    amount_5 = *(float *)&int_16c700;
    vector_63 = vector_3;
    vector_64 = vector_1;
    vector_65 = vector_2;
    vector_66 = vector_4;
    vector_67 = vector_5;
    vector_71 = vector_7;
    vector_68 = vector_8;
    vector_69 = vector_9;
    vector_70 = vector_10;
    do {
        vector_11 = AS(Vec128, 0);
        vector_11.m128_f32[0] = (float)((float)((float)value_8 + amount_5) / *(float *)vector_1.m128i_i32) + vector_3.m128_f32[0];
        vector_12 = mm_mul_ps(mm_moveldup_ps(vector_11), vector_8);
        value_15 = value_8;
        if (arg_5 < 4) {
            value_9 = 0;
            do {
            LABEL_18:
                vector_47 = AS(Vec128, 0);
                vector_47.m128_f32[0] = (float)((float)((float)value_9 + amount_5) / *(float *)vector_1.m128i_i32) + vector_2.m128_f32[0];
                vector_48 = mm_add_ps(mm_add_ps(mm_mul_ps(mm_moveldup_ps(vector_47), vector_4), vector_12), vector_5);
                vector_49 = mm_cmplt_ps(vector_48, vector_6);
                value_12 = mm_movemask_pd((Vec128)mm_unpacklo_ps(vector_49, vector_49));
                fminf_2 = vector_6.m128_f32[0];
                if ((value_12 & 1) == 0)
                    fminf_2 = AS(float, fminf(AS(vec_f4, vector_7.m128_f32[0]), AS(vec_f4, vector_48.m128_f32[0])));
                fminf_3 = *(float *)vector_9.m128i_i32;
                if ((value_12 & 2) == 0)
                    fminf_3 = AS(float, fminf(AS(vec_f4, vector_10.m128_f32[0]), AS(vec_f4, mm_movehdup_ps(vector_48).m128_f32[0])));
                value_13 = *(uint32 *)(value_1 + 4 * value_2 * (int)fminf_3 + 4LL * (int)fminf_2);
                if (value_3)
                    value_13 = (((((HIGH8(value_13) * (value_13 & 0xFF00FF) + 8388736) >> 8) & 0xFF00FF) +
                                 HIGH8(value_13) * (value_13 & 0xFF00FF) + 8388736) >>
                                8) &
                                   0xFF00FF |
                               (HIGH8(value_13) * BYTE1(value_13) + (uint8)((uint16)(HIGH8(value_13) * BYTE1(value_13) + 128) >> 8) + 128) &
                                   0xFF00 |
                               value_13 & 0xFF000000;
                value_4 += (uint8)value_13;
                value_5 += BYTE1(value_13);
                value_6 += BYTE2(value_13);
                value_7 += HIGH8(value_13);
                ++value_9;
            } while (arg_5 != value_9);
            goto LABEL_2;
        }
        vector_13 = mm_cvtsi32_si128(value_4);
        vector_14 = mm_cvtsi32_si128(value_5);
        vector_9 = mm_cvtsi32_si128(value_6);
        vector_1 = mm_cvtsi32_si128(value_7);
        vector_50 = mm_shuffle_ps(vector_12, vector_12, 0);
        vector_62 = vector_12;
        vector_51 = mm_shuffle_ps(vector_12, vector_12, 85);
        value_10 = 0;
        do {
            vector_30 = mm_add_ps(
                mm_div_ps(mm_add_ps(mm_cvtepi32_ps(mm_insert_epi32(
                                        mm_insert_epi32(mm_insert_epi32(mm_cvtsi32_si128(value_10), value_10 + 1, 1), value_10 + 2, 2),
                                        value_10 + 3, 3)),
                                    (Vec128)block_16c150),
                          vector_56),
                vector_57);
            vector_31 = mm_add_ps(mm_mul_ps(vector_53, vector_30), vector_50);
            vector_32 = mm_add_ps(mm_shuffle_ps(vector_31, vector_31, 27), vector_58);
            vector_33 = mm_shuffle_ps(vector_32, vector_32, 255);
            vector_34 = (Vec128)mm_cmplt_ps(vector_52, vector_32);
            vector_35 = vector_7;
            if ((mm_extract_epi8(vector_34, 12) & 1) == 0)
                vector_35 = vector_33;
            vector_36 = (Vec128)mm_unpackhi_pd((Vec128)vector_32, (Vec128)vector_32);
            vector_37 = vector_7;
            if ((mm_extract_epi8(vector_34, 8) & 1) == 0)
                vector_37 = vector_36;
            vector_38 = mm_movehdup_ps(vector_32);
            if ((mm_extract_epi8(vector_34, 4) & 1) == 0)
                vector_7 = vector_38;
            vector_39 = mm_add_ps(mm_mul_ps(vector_30, vector_54), vector_51);
            vector_40 = mm_add_ps(mm_shuffle_ps(vector_39, vector_39, 27), vector_59);
            vector_41 = mm_cmplt_ps(vector_72, vector_40);
            epi8 = mm_extract_epi8(vector_34, 0);
            vector_42 = vector_71;
            if ((epi8 & 1) == 0)
                vector_42 = vector_32;
            vector_15 = mm_cmplt_ss(vector_33, vector_6);
            vector_16 = mm_cmplt_ss(vector_36, vector_6);
            vector_17 = mm_cmplt_ss(vector_38, vector_6);
            vector_18 = mm_cmplt_ss(vector_32, vector_6);
            value_11 = (int)AS_FLOAT(vector_17.m128_i32[0] & vector_6.m128_i32[0] | mm_andnot_ps(vector_17, vector_7).m128_u32[0]);
            vector_19 =
                mm_cvttps_epi32(mm_blendv_ps(mm_blendv_ps(vector_40, vector_72, vector_41), vector_60, mm_cmplt_ps(vector_40, vector_60)));
            vector_20 = mm_cvtepi32_epi64(vector_19);
            vector_21 = mm_load_si128(&vector_61);
            vector_22 = mm_srli_epi64(vector_21, 0x20u);
            vector_23 = mm_cvtepi32_epi64(mm_shuffle_epi32(vector_19, 238));
            vector_24 = mm_add_epi64(
                mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_20, 0x20u), vector_21), mm_mul_epu32(vector_22, vector_20)),
                              0x20u),
                mm_mul_epu32(vector_21, vector_20));
            vector_25 = mm_add_epi64(
                mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_23, 0x20u), vector_21), mm_mul_epu32(vector_22, vector_23)),
                              0x20u),
                mm_mul_epu32(vector_21, vector_23));
            inserted = (Vec128)mm_insert_epi32(
                mm_insert_epi32(
                    mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)(value_1 + 4 * mm_extract_epi64(vector_25, 1) +
                                                                 4LL * (int)AS_FLOAT(vector_15.m128_i32[0] & vector_6.m128_i32[0] |
                                                                                     mm_andnot_ps(vector_15, vector_35).m128_u32[0]))),
                                    *(uint32 *)(value_1 + 4 * vector_25.m128i_i64[0] +
                                                4LL * (int)AS_FLOAT(vector_16.m128_i32[0] & vector_6.m128_i32[0] |
                                                                    mm_andnot_ps(vector_16, vector_37).m128_u32[0])),
                                    1),
                    *(uint32 *)(value_1 + 4 * mm_extract_epi64(vector_24, 1) + 4LL * value_11), 2),
                *(uint32 *)(value_1 + 4 * vector_24.m128i_i64[0] +
                            4LL * (int)AS_FLOAT(vector_18.m128_i32[0] & vector_6.m128_i32[0] |
                                                mm_andnot_ps(vector_18, vector_42).m128_u32[0])),
                3);
            vector_26 = mm_srli_epi32((Vec128)inserted, 0x18u);
            si128 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b850);
            vector_27 = mm_add_epi32(mm_mullo_epi32(mm_and_si128((Vec128)inserted, (Vec128)block_16b740), vector_26), si128);
            vector_28 = mm_add_epi32(mm_mullo_epi32(mm_srli_epi16((Vec128)inserted, 8u), vector_26), si128);
            vector_29 =
                mm_blendv_ps((Vec128)mm_or_si128(mm_or_si128(mm_and_si128((Vec128)inserted, (Vec128)block_16ba20),
                                                             mm_srli_epi16(mm_add_epi32(mm_srli_epi16(vector_27, 8u), vector_27), 8u)),
                                                 mm_and_si128(mm_add_epi32(mm_srli_epi16(vector_28, 8u), vector_28),
                                                              (Vec128)windows_graphics_block_16b140)),
                             inserted, vector_55);
            vector_13 = mm_add_epi32(vector_13, (Vec128)mm_and_ps(vector_29, (Vec128)block_16c1d0));
            vector_14 = mm_add_epi32(vector_14, mm_shuffle_epi8((Vec128)vector_29, (Vec128)windows_graphics_block_16c280));
            vector_9 = mm_add_epi32(vector_9, mm_shuffle_epi8((Vec128)vector_29, (Vec128)windows_graphics_block_16c2f0));
            vector_1 = mm_add_epi32(vector_1, mm_srli_epi32((Vec128)vector_29, 0x18u));
            value_10 += 4;
            vector_7 = vector_71;
        } while (value_10 != value_16);
        vector_43 = mm_add_epi32(mm_shuffle_epi32(vector_13, 238), vector_13);
        value_4 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_43, 85), vector_43));
        vector_44 = mm_add_epi32(mm_shuffle_epi32(vector_14, 238), vector_14);
        value_5 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_44, 85), vector_44));
        vector_45 = mm_add_epi32(mm_shuffle_epi32(vector_9, 238), vector_9);
        value_6 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_45, 85), vector_45));
        vector_46 = mm_add_epi32(mm_shuffle_epi32(vector_1, 238), vector_1);
        value_7 = mm_cvtsi128_si32(mm_add_epi32(mm_shuffle_epi32(vector_46, 85), vector_46));
        value_9 = value_16;
        vector_3.m128_i32[0] = vector_63.m128_i32[0];
        vector_1.m128i_i32[0] = vector_64.m128i_i32[0];
        vector_2.m128_i32[0] = vector_65.m128_i32[0];
        vector_4 = vector_66;
        vector_5 = vector_67;
        vector_8 = vector_68;
        vector_9.m128i_i32[0] = vector_69.m128i_i32[0];
        vector_10.m128_i32[0] = vector_70.m128_i32[0];
        amount_5 = *(float *)&int_16c700;
        vector_12 = vector_62;
        if (arg_5 != value_16)
            goto LABEL_18;
    LABEL_2:
        value_8 = value_15 + 1;
    } while (value_15 + 1 != arg_5);
    value_14 = arg_5 * arg_5;
    return (((value_14 >> 1) + value_4) / value_14) | ((((value_14 >> 1) + value_5) / value_14) << 8) |
           ((((value_14 >> 1) + value_6) / value_14) << 16) | ((((value_14 >> 1) + value_7) / value_14) << 24);
}

// Produces one row of a scaled image by blending source pixels.
void scale_image_row_filtered(float *pointer_1, int arg_1, int arg_2, int arg_3, int64 arg_4, vec_f4 vector_1_in, vec_f4 vector_2_in,
                              vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, value_4, value_5, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, value_16,
        value_17;
    int64 value_18, value_19, value_21, value_22, value_23, value_24;
    Vec128 vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_13, vector_16, vector_18,
        vector_20, vector_21;
    Vec128 vector_22, vector_27, vector_28, vector_29, vector_30, vector_31, vector_32, vector_39, vector_40, vector_41;
    uint64 value_2, value_3, value_20;
    Vec128 vector_14, vector_15, vector_17, vector_19, vector_23, vector_24, vector_25, vector_26, vector_33, si128, vector_34, vector_35,
        inserted, vector_36;
    Vec128 vector_37, vector_38;
    float amount_1, amount_2, amount_3, amount_4, amount_5;
    uint32 value_6;
    int *pointer_2;
    uint64 buffer_1[8];

    value_1 = *((uint32 *)pointer_1 + 16);
    if ((int)value_1 < 2) {
        if (arg_3 > 0) {
            vector_1.m128_f32[0] =
                (float)((float)((float)((float)arg_2 + *(float *)&int_16c700) * pointer_1[9]) + pointer_1[11]) + *(float *)&int_16c744;
            vector_27 = mm_round_ss(vector_3, vector_1, 9);
            vector_28.m128_f32[0] = pointer_1[13];
            vector_29 = (Vec128) * ((uint32 *)pointer_1 + 15);
            vector_29.m128_f32[0] = vector_29.m128_f32[0] + *(float *)&int_16c684;
            vector_30 = vector_29;
            vector_30.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_29.m128_f32[0]), AS(vec_f4, vector_27.m128_f32[0])));
            vector_31 = mm_cmplt_ss(vector_27, vector_28);
            value_14 = *((int *)pointer_1 + 4);
            value_15 = *(uint64 *)pointer_1 +
                       4 * value_14 *
                           (int)AS_FLOAT(vector_31.m128_i32[0] & vector_28.m128_i32[0] | mm_andnot_ps(vector_31, vector_30).m128_u32[0]);
            amount_5 = vector_1.m128_f32[0] - vector_27.m128_f32[0];
            vector_27.m128_f32[0] = vector_27.m128_f32[0] + *(float *)&int_16c594;
            vector_29.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_29.m128_f32[0]), AS(vec_f4, vector_27.m128_f32[0])));
            vector_32 = mm_cmplt_ss(vector_27, vector_28);
            value_16 = *(uint64 *)pointer_1 +
                       4 * value_14 *
                           (int)AS_FLOAT(vector_32.m128_i32[0] & vector_28.m128_i32[0] | mm_andnot_ps(vector_32, vector_29).m128_u32[0]);
            vector_33 = mm_shuffle_epi32(
                mm_shufflelo_epi16(mm_cvtsi32_si128((int)(float)((float)(amount_5 * *(float *)&int_16c54c) + *(float *)&int_16c700)), 0),
                0);
            value_17 = arg_1 - *((uint32 *)pointer_1 + 30);
            value_18 = *((uint64 *)pointer_1 + 12) + 2 * value_17;
            value_19 = *((uint64 *)pointer_1 + 9) + 8 * value_17;
            value_20 = 0;
            si128 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b850);
            vector_34 = mm_load_si128((const Vec128 *)&windows_graphics_block_16b240);
            do {
                pointer_2 = (int *)(value_19 + 8 * value_20);
                vector_35 = mm_unpacklo_epi64(
                    mm_shufflelo_epi16(mm_cvtsi32_si128(*(uint16 *)(value_18 + 2 * value_20)), 0),
                    mm_shufflelo_epi16(mm_cvtsi32_si128(*(uint16 *)(value_18 + 2 * value_20 + 2LL * (value_20 + 1 < (uint32)arg_3))), 0));
                value_21 = *pointer_2;
                value_22 = pointer_2[2 * (value_20 + 1 < (uint32)arg_3)];
                inserted = mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)(value_15 + 4 * value_21)), *(uint32 *)(value_15 + 4 * value_22), 1);
                value_23 = pointer_2[1];
                value_24 = pointer_2[2 * (value_20 + 1 < (uint32)arg_3) + 1];
                vector_36 = mm_add_epi16(
                    mm_add_epi16(mm_unpacklo_epi8((Vec128)0LL, inserted), si128),
                    mm_mullo_epi16(mm_sub_epi16(mm_cvtepu8_epi16(mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)(value_15 + 4 * value_23)),
                                                                                 *(uint32 *)(value_15 + 4 * value_24), 1)),
                                                mm_cvtepu8_epi16(inserted)),
                                   vector_35));
                vector_37 =
                    mm_insert_epi32(mm_cvtsi32_si128(*(uint32 *)(value_16 + 4 * value_21)), *(uint32 *)(value_16 + 4 * value_22), 1);
                vector_38 = mm_packus_epi16(
                    mm_srli_epi16(
                        mm_add_epi16(
                            mm_add_epi16(mm_and_si128(vector_36, vector_34), si128),
                            mm_mullo_epi16(
                                mm_sub_epi16(
                                    mm_srli_epi16(
                                        mm_add_epi16(mm_add_epi16(mm_unpacklo_epi8((Vec128)0LL, vector_37), si128),
                                                     mm_mullo_epi16(mm_sub_epi16(mm_cvtepu8_epi16(mm_insert_epi32(
                                                                                     mm_cvtsi32_si128(*(uint32 *)(value_16 + 4 * value_23)),
                                                                                     *(uint32 *)(value_16 + 4 * value_24), 1)),
                                                                                 mm_cvtepu8_epi16(vector_37)),
                                                                    vector_35)),
                                        8u),
                                    mm_srli_epi16(vector_36, 8u)),
                                vector_33)),
                        8u),
                    (Vec128)0LL);
                if (value_20 + 1 >= (uint32)arg_3)
                    *(uint32 *)(arg_4 + 4 * value_20) = mm_cvtsi128_si32(vector_38);
                else
                    *(uint64 *)(arg_4 + 4 * value_20) = vector_38.m128i_i64[0];
                value_20 += 2LL;
            } while (value_20 < (uint32)arg_3);
        }
    } else {
        vector_4 = (Vec128) * ((uint32 *)pointer_1 + 9);
        vector_2.m128_f32[0] = (float)arg_2;
        vector_3.m128_f32[0] = (float)(int)value_1;
        vector_5 = (Vec128) * ((uint32 *)pointer_1 + 11);
        value_2 = *(uint64 *)pointer_1;
        vector_6 = (Vec128) * ((uint32 *)pointer_1 + 15);
        vector_6.m128_f32[0] = vector_6.m128_f32[0] + *(float *)&int_16c684;
        vector_7 = (Vec128) * ((uint32 *)pointer_1 + 13);
        value_3 = *((int *)pointer_1 + 4);
        value_4 = value_1 & 0x7FFFFFFE;
        vector_41 = vector_3;
        vector_8 = mm_moveldup_ps(vector_3);
        vector_40 = vector_2;
        vector_9 = mm_moveldup_ps(vector_2);
        vector_39 = vector_4;
        vector_10 = mm_moveldup_ps(vector_4);
        vector_11 = mm_moveldup_ps(vector_5);
        vector_12 = mm_moveldup_ps(vector_7);
        vector_13 = mm_moveldup_ps(vector_6);
        vector_14 = mm_shuffle_epi32((Vec128)value_3, 68);
        vector_15 = (Vec128)block_16b7d0;
        value_5 = 0;
        vector_16 = (Vec128)block_16c210;
        vector_17 = mm_load_si128((const Vec128 *)&block_16b210);
        do {
            vector_18 = mm_add_ps(
                mm_mul_ps(mm_add_ps(mm_div_ps(mm_add_ps(mm_cvtepi32_ps(vector_15), vector_16), vector_8), vector_9), vector_10), vector_11);
            vector_19 = mm_cvtepi32_epi64(
                mm_cvttps_epi32(mm_blendv_ps(mm_min_ps(vector_13, vector_18), vector_12, mm_cmplt_ps(vector_18, vector_12))));
            *(Vec128 *)&buffer_1[value_5] = mm_add_epi64(
                mm_shuffle_epi32((Vec128)value_2, 68),
                mm_slli_epi64(mm_add_epi64(mm_slli_epi64(mm_add_epi64(mm_mul_epu32(mm_srli_epi64(vector_19, 0x20u), vector_14),
                                                                      mm_mul_epu32(mm_srli_epi64(vector_14, 0x20u), vector_19)),
                                                         0x20u),
                                           mm_mul_epu32(vector_14, vector_19)),
                              2u));
            vector_15 = mm_add_epi32(vector_15, vector_17);
            value_5 += 2;
        } while (2LL * (((uint32)value_1 >> 1) & 0x3FFFFFFF) != value_5);
        amount_1 = vector_39.m128_f32[0];
        amount_2 = vector_40.m128_f32[0];
        amount_3 = vector_41.m128_f32[0];
        if (value_4 != value_1) {
            amount_4 = *(float *)&int_16c700;
            do {
                vector_20 = AS(Vec128, 0);
                vector_20.m128_f32[0] =
                    (float)((float)((float)((float)((float)(int)value_4 + amount_4) / amount_3) + amount_2) * amount_1) +
                    vector_5.m128_f32[0];
                vector_21 = vector_6;
                vector_21.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_6.m128_f32[0]), AS(vec_f4, vector_20.m128_f32[0])));
                vector_22 = mm_cmplt_ss(vector_20, vector_7);
                buffer_1[value_4++] = value_2 + 4 * value_3 *
                                                    (int)AS_FLOAT(vector_22.m128_i32[0] & vector_7.m128_i32[0] |
                                                                  mm_andnot_ps(vector_22, vector_21).m128_u32[0]);
            } while (value_1 != value_4);
        }
        value_6 = value_1 * value_1;
        if (arg_3 > 0) {
            vector_23 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128(value_6 >> 1), 0), 0);
            vector_24 = mm_shuffle_epi32(mm_shufflelo_epi16(mm_cvtsi32_si128((value_6 + 0xFFFF) / value_6), 0), 0);
            value_7 = *((uint64 *)pointer_1 + 9) + 4 * value_1 * (arg_1 - (int64) * ((int *)pointer_1 + 30));
            value_8 = 0;
            do {
                vector_26 = vector_23;
                if ((int)value_1 > 0) {
                    value_9 = 0;
                    vector_26 = vector_23;
                    do {
                        value_10 = buffer_1[value_9];
                        value_11 = 0;
                        if ((uint32)value_1 >= 4) {
                            do {
                                vector_26 = mm_add_epi16(
                                    mm_cvtepu8_epi16(mm_cvtsi32_si128(*(uint32 *)(value_10 + 4LL * *(int *)(value_7 + 4 * value_11 + 12)))),
                                    mm_add_epi16(mm_add_epi16(mm_cvtepu8_epi16(mm_cvtsi32_si128(
                                                                  *(uint32 *)(value_10 + 4LL * *(int *)(value_7 + 4 * value_11 + 8)))),
                                                              mm_cvtepu8_epi16(mm_cvtsi32_si128(
                                                                  *(uint32 *)(value_10 + 4LL * *(int *)(value_7 + 4 * value_11 + 4))))),
                                                 mm_add_epi16(mm_cvtepu8_epi16(mm_cvtsi32_si128(
                                                                  *(uint32 *)(value_10 + 4LL * *(int *)(value_7 + 4 * value_11)))),
                                                              vector_26)));
                                value_11 += 4;
                            } while ((value_1 & 0x7FFFFFFC) != value_11);
                        }
                        if ((value_1 & 3) != 0) {
                            value_12 = value_7 + 4 * value_11;
                            value_13 = 0;
                            do
                                vector_26 = mm_add_epi16(
                                    vector_26,
                                    mm_cvtepu8_epi16(mm_cvtsi32_si128(*(uint32 *)(value_10 + 4LL * *(int *)(value_12 + 4 * value_13++)))));
                            while ((value_1 & 3) != value_13);
                        }
                        ++value_9;
                    } while (value_9 != (uint32)value_1);
                }
                vector_25 = mm_mulhi_epu16(vector_26, vector_24);
                *(uint32 *)(arg_4 + 4 * value_8++) = mm_cvtsi128_si32(mm_packus_epi16(vector_25, vector_25));
                value_1 = *((int *)pointer_1 + 16);
                value_7 += 4 * value_1;
            } while (value_8 != arg_3);
        }
    }
}

// Returns the table of exported GDI+ text functions.
char ***get_gdiplus_text_export_table(void) {
    return &windows_graphics_pointer_1f30c0;
}

// Creates a GDI+ font from a family, size and style. Careful: this C does not know where the original gets
// xmm1_4 from; the ELF uses the exact code.
int64 PC_CALL GdipCreateFont(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    float amount_1, amount_2;
    uint32 value_1;
    int value_2;
    char value_3;
    int64 operator_new_2;
    int16 value_4;
    int64 *operator_new_3;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    value_1 = 2;
    if (arg_1) {
        value_2 = arg_4;
        value_3 = arg_3;
        if ((uint8)is_gdiplus_object_readable(arg_1)) {
            if (amount_1 > 0.0 && *(uint32 *)arg_1 == 1447514119) {
                operator_new_2 = operator_new(712);
                AT(uint32, operator_new_2, 8) = 0;
                AT(uint64, operator_new_2, 16) = 0;
                AT(uint32, operator_new_2, 23) = 0;
                AT(uint8, operator_new_2, 27) = -1;
                AT(uint64, operator_new_2, 32) = long_16b980;
                AT(uint8, operator_new_2, 40) = 0;
                AT(uint16, operator_new_2, 42) = 400;
                AT(uint32, operator_new_2, 44) = 0;
                AT(uint8, operator_new_2, 48) = 0;
                AT(uint32, operator_new_2, 49) = 2;
                AT(uint8, operator_new_2, 53) = 1;
                AT(uint64, operator_new_2, 64) = 0;
                AT(uint8, operator_new_2, 72) = 0;
                AT(uint64, operator_new_2, 76) = 0;
                AT(uint8, operator_new_2, 84) = 0;
                AT(uint8, operator_new_2, 96) = 0;
                AT(uint64, operator_new_2, 88) = 0;
                AT(uint8, operator_new_2, 108) = 0;
                AT(uint64, operator_new_2, 100) = 0;
                AT(uint8, operator_new_2, 120) = 0;
                AT(uint64, operator_new_2, 112) = 0;
                AT(uint64, operator_new_2, 124) = 0;
                AT(uint8, operator_new_2, 132) = 0;
                AT(uint16, operator_new_2, 136) = 0;
                AT(uint8, operator_new_2, 138) = 0;
                AT(uint64, operator_new_2, 140) = 0;
                AT(uint32, operator_new_2, 54) = 0;
                AT(uint32, operator_new_2, 57) = 0;
                AT(uint8, operator_new_2, 148) = 1;
                AT(uint64, operator_new_2, 152) = 0;
                AT(uint8, operator_new_2, 160) = 1;
                AT(uint64, operator_new_2, 164) = 0;
                AT(uint8, operator_new_2, 172) = 1;
                AT(uint64, operator_new_2, 176) = 0;
                AT(uint8, operator_new_2, 184) = 1;
                AT(uint64, operator_new_2, 188) = 0;
                AT(uint8, operator_new_2, 196) = 1;
                AT(uint64, operator_new_2, 200) = 0;
                AT(uint8, operator_new_2, 208) = 1;
                AT(uint64, operator_new_2, 212) = 0;
                AT(uint8, operator_new_2, 220) = 1;
                AT(uint64, operator_new_2, 224) = 0;
                AT(uint8, operator_new_2, 232) = 1;
                AT(uint8, operator_new_2, 244) = 0;
                AT(uint64, operator_new_2, 236) = 0;
                AT(uint8, operator_new_2, 256) = 0;
                AT(uint64, operator_new_2, 248) = 0;
                AT(uint8, operator_new_2, 268) = 0;
                AT(uint64, operator_new_2, 260) = 0;
                AT(uint8, operator_new_2, 280) = 0;
                AT(uint64, operator_new_2, 272) = 0;
                AT(uint128, operator_new_2, 284) = block_16b830;
                AT(uint128, operator_new_2, 300) = 0;
                AT(uint64, operator_new_2, 316) = 0x101010100000000LL;
                AT(uint64, operator_new_2, 324) = 0;
                AT(uint8, operator_new_2, 332) = 1;
                AT(uint64, operator_new_2, 336) = 0;
                AT(uint8, operator_new_2, 344) = 1;
                AT(uint64, operator_new_2, 348) = 0;
                AT(uint8, operator_new_2, 356) = 1;
                AT(uint64, operator_new_2, 360) = 0;
                AT(uint8, operator_new_2, 368) = 1;
                AT(uint128, operator_new_2, 372) = 0;
                AT(uint128, operator_new_2, 424) = 0;
                AT(uint128, operator_new_2, 408) = 0;
                AT(uint128, operator_new_2, 392) = 0;
                AT(uint32, operator_new_2, 440) = 1065353216;
                AT(uint8, operator_new_2, 452) = 0;
                AT(uint64, operator_new_2, 444) = 0;
                AT(uint8, operator_new_2, 488) = 0;
                AT(uint128, operator_new_2, 472) = 0;
                AT(uint128, operator_new_2, 456) = 0;
                AT(uint64, operator_new_2, 492) = block_16c170;
                AT(uint64, operator_new_2, 500) = 0;
                AT(uint8, operator_new_2, 508) = 0;
                AT(uint8, operator_new_2, 512) = 0;
                AT(uint64, operator_new_2, 516) = 0;
                AT(uint64, operator_new_2, 576) = 0;
                AT(uint128, operator_new_2, 560) = 0;
                AT(uint128, operator_new_2, 544) = 0;
                AT(uint128, operator_new_2, 528) = 0;
                AT(uint128, operator_new_2, 584) = block_16bba0;
                AT(uint32, operator_new_2, 600) = 0;
                AT(uint8, operator_new_2, 604) = 0;
                AT(uint32, operator_new_2, 608) = 0;
                AT(uint8, operator_new_2, 612) = 0;
                AT(uint8, operator_new_2, 624) = 0;
                AT(uint64, operator_new_2, 616) = 0;
                AT(uint128, operator_new_2, 641) = 0;
                AT(uint128, operator_new_2, 632) = 0;
                AT(uint64, operator_new_2, 695) = 0;
                AT(uint128, operator_new_2, 680) = 0;
                AT(uint128, operator_new_2, 664) = 0;
                if (value_2 == 3)
                    amount_2 = (float)(amount_1 * *(float *)&windows_graphics_int_16c970) / *(float *)&int_16c710;
                else
                    amount_2 = amount_1;
                AT(float, operator_new_2, 28) = amount_2;
                value_4 = 700;
                if ((value_3 & 1) == 0)
                    value_4 = AT(uint16, arg_1, 4);
                AT(uint16, operator_new_2, 42) = value_4;
                AT(uint8, operator_new_2, 45) = (value_3 & 2) != 0;
                AT(uint8, operator_new_2, 46) = AT(uint8, arg_1, 7);
                AT(uint8, operator_new_2, 44) = AT(uint8, arg_1, 8);
                AT(uint32, operator_new_2, 704) = data_16d2d0[AT(uint8, arg_1, 6) == 0];
                if (operator_new_3) {
                    *(uint32 *)operator_new_2 = 1447514118;
                    *operator_new_3 = operator_new_2;
                    return 0;
                } else {
                    destroy_text_rasterizer(operator_new_2 + 8);
                    operator_delete();
                }
            }
        }
    }
    return value_1;
}

// Allocates a string format with default settings.
int64 PC_CALL GdipCreateStringFormat(int64 arg_1, int64 arg_2, int64 arg_3) {
    int value_1;
    int64 operator_new_2;

    value_1 = arg_1;
    operator_new_2 = operator_new(20);
    AT(uint64, operator_new_2, 4) = 0;
    AT(uint32, operator_new_2, 16) = 1;
    AT(uint32, operator_new_2, 12) = value_1;
    if (arg_3) {
        *(uint32 *)operator_new_2 = 1447514120;
        *(uint64 *)arg_3 = operator_new_2;
        return 0;
    } else {
        operator_delete();
        return 2;
    }
}

// Table entry that forwards GdipDrawString to the common trampoline.
int64 PC_CALL GdipDrawString(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())layout_and_draw_string)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards GdipMeasureString to the common trampoline.
int64 GdipMeasureString(int arg_1, int arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    return call_function_with_windows_args(*(int64 *)&arg_4, *(int64 *)&arg_3, *(int64 *)&arg_5, *(int64 *)&arg_6);
}

// Makes a font family, guessing weight and kind from words in the name.
int64 create_font_family_from_name(int64 arg_1, int64 arg_2, int64 *pointer_1) {
    uint32 value_1;
    int64 operator_new_2;
    int16 value_2;
    char family_name_contains_2, family_name_contains_3, family_name_contains_4, family_name_contains_5;

    value_1 = 2;
    if (!arg_1)
        return value_1;
    if (!pointer_1)
        return value_1;
    *pointer_1 = 0;
    value_1 = 14;
    if ((uint8)family_name_contains((uint16 *)arg_1) || (uint8)family_name_contains((uint16 *)arg_1) ||
        (uint8)family_name_contains((uint16 *)arg_1) || (uint8)family_name_contains((uint16 *)arg_1)) {
        return value_1;
    }
    ensure_font_weights_loaded();
    operator_new_2 = operator_new(12);
    value_2 = 600;
    if (!(uint8)family_name_contains((uint16 *)arg_1) && !(uint8)family_name_contains((uint16 *)arg_1)) {
        value_2 = 700;
        if (!(uint8)family_name_contains((uint16 *)arg_1)) {
            value_2 = 400;
            if ((uint8)family_name_contains((uint16 *)arg_1))
                value_2 = 700;
        }
    }
    AT(uint16, operator_new_2, 4) = value_2;
    if ((uint8)family_name_contains((uint16 *)arg_1) || (uint8)family_name_contains((uint16 *)arg_1) ||
        (uint8)family_name_contains((uint16 *)arg_1) || (uint8)family_name_contains((uint16 *)arg_1)) {
        AT(uint8, operator_new_2, 8) = 1;
    } else {
        family_name_contains_4 = family_name_contains((uint16 *)arg_1);
        AT(uint8, operator_new_2, 8) = family_name_contains_4;
        if (!family_name_contains_4) {
            family_name_contains_5 = family_name_contains((uint16 *)arg_1);
            family_name_contains_2 = 1;
            if (!family_name_contains_5)
                family_name_contains_2 = family_name_contains((uint16 *)arg_1);
            goto LABEL_18;
        }
    }
    AT(uint16, operator_new_2, 4) = 700;
    family_name_contains_2 = 1;
LABEL_18:
    AT(uint8, operator_new_2, 6) = family_name_contains_2;
    family_name_contains_3 = 1;
    if (!(uint8)family_name_contains((uint16 *)arg_1) && !(uint8)family_name_contains((uint16 *)arg_1))
        family_name_contains_3 = family_name_contains((uint16 *)arg_1);
    AT(uint8, operator_new_2, 7) = family_name_contains_3;
    *(uint32 *)operator_new_2 = 1447514119;
    *pointer_1 = operator_new_2;
    return 0;
}

// Accepts deletion of a font family object.
int64 delete_font_family(uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514119) {
        operator_delete();
        return 0;
    }
    return value_1;
}

// Deletes a font and its glyph rendering state.
int64 delete_gdiplus_font(uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514118) {
        *pointer_1 = 0;
        destroy_text_rasterizer((int64)(pointer_1 + 2));
        operator_delete();
        return 0;
    }
    return value_1;
}

// Accepts deletion of a string format.
int64 delete_string_format(uint32 *pointer_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514120) {
        operator_delete();
        return 0;
    }
    return value_1;
}

// Sets the horizontal alignment of a string format.
int64 set_string_alignment(uint32 *pointer_1, int arg_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514120) {
        pointer_1[1] = arg_1;
        return 0;
    }
    return value_1;
}

// Sets the vertical alignment of a string format.
int64 set_line_alignment(uint32 *pointer_1, int arg_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514120) {
        pointer_1[2] = arg_1;
        return 0;
    }
    return value_1;
}

// Sets the flags of a string format.
int64 set_string_format_flags(uint32 *pointer_1, int arg_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514120) {
        pointer_1[3] = arg_1;
        return 0;
    }
    return value_1;
}

// Sets the trimming mode of a string format.
int64 set_string_trimming(uint32 *pointer_1, int arg_1) {
    uint32 value_1;

    value_1 = 2;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514120) {
        pointer_1[4] = arg_1;
        return 0;
    }
    return value_1;
}

// Core of drawing and measuring a string: wraps, aligns and renders it.
int64 layout_and_draw_string(uint32 *pointer_1, uint64 arg_1, int arg_2, float *pointer_2, int64 arg_3, uint32 *pointer_3) {
    int64 result, value_1, value_7, value_10, value_11, font, value_18, value_23, value_24, value_26, wrap_string_2, value_30, value_32,
        value_34;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17;
    float amount_1, glyph_advance, amount_2, amount_3, glyph_advance_2, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    int value_2, value_3, value_4, value_5, wrap_string, value_8, value_9, value_12, value_13, value_14, value_16, value_17, value_19,
        value_22;
    int premultiply_color, value_25, value_27, value_33;
    int32 value_6, value_28, value_29;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint32 value_15;
    char value_20;
    uint64 value_21, value_31;
    uint32 *pointer_4;
    float *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    uint8 *pointer_8;
    uint16 *pointer_9;
    int *pointer_10;
    uint32 buffer_1[2];
    char buffer_2[800];
    uint16 *pointer_11;
    int *pointer_12;
    float *pointer_13;
    uint8 *pointer_14;
    uint32 *pointer_15;
    uint32 *pointer_16;
    uint32 *a5a;

    value_34 = arg_3;
    vector_17.m128_u64[0] = arg_1;
    if (pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1)) {
        pointer_4 = 0;
        if (*pointer_1 == 1447514113)
            pointer_4 = pointer_1;
    } else {
        pointer_4 = 0;
    }
    pointer_16 = pointer_4;
    if (pointer_2 && (uint8)is_gdiplus_object_readable(pointer_2)) {
        pointer_5 = 0;
        if (*(uint32 *)pointer_2 == 1447514118)
            pointer_5 = pointer_2;
    } else {
        pointer_5 = 0;
    }
    if (a5a && (uint8)is_gdiplus_object_readable(a5a)) {
        pointer_6 = 0;
        if (*a5a == 1447514117)
            pointer_6 = a5a;
    } else {
        pointer_6 = 0;
    }
    if (pointer_3 && (uint8)is_gdiplus_object_readable(pointer_3)) {
        pointer_7 = 0;
        if (*pointer_3 == 1447514120)
            pointer_7 = pointer_3;
    } else {
        pointer_7 = 0;
    }
    result = 2;
    if (value_34 && vector_17.m128_u64[0] && pointer_16 && pointer_5 && pointer_6) {
        pointer_15 = pointer_6;
        pointer_8 = &windows_graphics_data_1bc040;
        if (pointer_7)
            pointer_8 = pointer_7;
        pointer_14 = pointer_8;
        if (arg_2 < 0) {
            arg_2 = -1;
            pointer_9 = (uint16 *)vector_17.m128_u64[0];
            do
                ++arg_2;
            while (*pointer_9++ != 0);
        }
        value_21 = vector_17.m128_u64[0];
        value_22 = arg_2;
        set_layout_line_text(buffer_2, &value_21);
        value_1 = (int64)(pointer_5 + 2);
        vector_1 = (Vec128) * ((uint32 *)pointer_5 + 7);
        vector_1.m128_f32[0] = vector_1.m128_f32[0] * *(float *)&windows_graphics_int_16c80c;
        vector_2 = (Vec128)AT(uint32, value_34, 8);
        vector_14 = vector_1;
        vector_3 = vector_2;
        vector_3.m128_f32[0] = vector_2.m128_f32[0] - (float)(vector_1.m128_f32[0] + vector_1.m128_f32[0]);
        vector_15 = mm_andnot_ps(mm_cmpge_ss((Vec128)0LL, vector_2), vector_3);
        if (arg_2 <= 3) {
            if (value_20) {
                amount_1 = 0.0;
                if (vector_2.m128_f32[0] > 0.0) {
                    value_2 = value_19;
                    if (value_19 >= 7 && *pointer_11 == 84 && pointer_11[5] == 43) {
                        value_3 = 0;
                        do {
                            value_4 = value_3 + 1;
                            value_5 = (uint16)pointer_11[value_3];
                            vector_17.m128_f32[0] = amount_1;
                            if ((uint32)(value_5 - 55296) <= 0x3FF && value_4 < value_2 && (pointer_11[value_4] & 0xFC00) == 0xDC00) {
                                value_5 = ((value_5 - 55296) << 10) + (uint16)pointer_11[value_4] + 9216;
                                value_4 = value_3 + 2;
                            }
                            glyph_advance = measure_glyph_advance(value_5, (int64)(pointer_5 + 2));
                            amount_1 = vector_17.m128_f32[0] + (float)(glyph_advance * pointer_5[176]);
                            value_2 = value_19;
                            value_3 = value_4;
                        } while (value_4 < value_19);
                        vector_2 = (Vec128)AT(uint32, value_34, 8);
                        if (amount_1 > vector_15.m128_f32[0] && (float)(pointer_5[7] * *(float *)&int_16c5ec) > vector_2.m128_f32[0]) {
                            get_glyph_cache();
                            buffer_1[0] = premultiply_color_by_alpha(pointer_15[1]);
                            wide_4 = 0;
                            value_18 = 0;
                            draw_string_line(pointer_16, (int64 *)&pointer_11, pointer_5, value_34, buffer_1);
                            return 0;
                        }
                    }
                }
            }
        }
        if ((mm_cvtsi128_si32((Vec128)mm_and_ps(mm_cmplt_ps((Vec128)0LL, vector_2), mm_cmple_ps(vector_15, (Vec128)0LL))) & 1) != 0)
            value_6 = int_16c7c0;
        else
            value_6 = vector_15.m128_i32[0];
        value_7 = (int64)pointer_14;
        wrap_string = wrap_string_into_lines(&pointer_11, pointer_5, pointer_14, buffer_1, *(float *)&value_6);
        amount_9 = pointer_5[7];
        wide_1 = AT(uint32, value_34, 12);
        amount_7 = *(float *)&int_16c5f0 * amount_9;
        *(float *)&wide_1 = *(float *)&wide_1 - (float)((float)wrap_string * (float)(*(float *)&int_16c5f0 * amount_9));
        value_8 = AT(uint32, value_7, 8);
        wide_2 = wide_1;
        if (value_8 != 2)
            wide_2 = 0;
        if (value_8 == 1) {
            *(float *)&wide_1 = *(float *)&wide_1 * *(float *)&int_16c700;
            wide_2 = wide_1;
        }
        *(float *)&wide_2 = *(float *)&wide_2 + AT(float, value_34, 4);
        wide_10 = wide_2;
        wide_6 = block_16c4f0;
        LOW32(wide_7) = pointer_16[14];
        DWORD1(wide_7) = wide_7;
        multiply_affine_transforms(&vector_16, (uint64 *)&wide_6, (int64)(pointer_16 + 8));
        value_30 = 0;
        if (vector_16.m128_f32[1] == *(float *)&int_16c598 && vector_16.m128_f32[2] == 0.0) {
            value_9 = 0;
            value_10 = value_34;
            if (vector_16.m128_f32[0] > 0.0)
                LOW8(value_9) = vector_16.m128_f32[3] > 0.0;
        } else {
            value_9 = 0;
            value_10 = value_34;
        }
        value_33 = value_9;
        premultiply_color = premultiply_color_by_alpha(pointer_15[1]);
        wide_5 = 0;
        value_23 = 0;
        value_31 = (uint64)0x100000LL;
        if ((uint8)value_33) {
            vector_4 = (Vec128)AT(uint32, value_10, 8);
            if (vector_4.m128_f32[0] > 0.0 && (pointer_14[13] & 0x40) == 0) {
                vector_5 = (Vec128)vector_16.m128_u32[0];
                vector_4.m128_f32[0] = (float)(vector_4.m128_f32[0] + *(float *)value_10) * vector_16.m128_f32[0];
                vector_5.m128_f32[0] =
                    (float)((float)(vector_16.m128_f32[0] * *(float *)value_10) + (float)(0.0 * vector_16.m128_f32[2])) + amount_8;
                value_30 = (uint32)(int)mm_round_ss((Vec128)0LL, vector_5, 9).m128_f32[0];
                vector_4.m128_f32[0] = (float)(vector_4.m128_f32[0] + (float)(0.0 * vector_16.m128_f32[2])) + amount_8;
                value_31 = (uint32)(int)mm_round_ss(vector_4, vector_4, 10).m128_f32[0];
            }
        }
        get_glyph_cache();
        wide_3 = wide_10;
        if (wrap_string > 0) {
            amount_9 = amount_9 * *(float *)&int_16c6f4;
            wrap_string_2 = (uint32)wrap_string;
            value_11 = 0;
            pointer_13 = pointer_5;
            while (1) {
                if (value_11) {
                    amount_2 = AT(float, value_10, 12);
                    if (amount_2 > *(float *)&int_16c598 && *(float *)&wide_3 >= (float)(amount_2 + AT(float, value_10, 4)))
                        return 0;
                }
                value_32 = value_11;
                value_12 = *((uint32 *)pointer_14 + 1);
                vector_6 = vector_14;
                if (value_12)
                    vector_6 = AS(Vec128, 0);
                vector_7 = (Vec128)AT(uint32, value_10, 8);
                vector_8 = mm_cmplt_ss((Vec128)0LL, vector_7);
                vector_9 = mm_or_ps(mm_and_ps(vector_8, vector_14), mm_andnot_ps(vector_8, vector_6));
                if (value_12 == 2)
                    break;
                if (value_12 == 1) {
                    vector_7.m128_f32[0] = (float)(vector_7.m128_f32[0] - *((float *)&wide_4 + 4 * value_32)) * *(float *)&int_16c700;
                LABEL_77:
                    vector_9 = vector_7;
                }
                vector_9.m128_f32[0] = vector_9.m128_f32[0] + *(float *)value_10;
                vector_17 = vector_9;
                pointer_10 = &buffer_1[4 * value_32];
                value_13 = *pointer_10;
                vector_15.m128_f32[0] = amount_9 + *(float *)&wide_3;
                wide_10 = wide_3;
                pointer_12 = pointer_10;
                while (value_13 < pointer_10[1]) {
                    value_14 = value_13 + 1;
                    value_15 = (uint16)pointer_11[value_13];
                    vector_10 = vector_17;
                    if (value_15 - 55296 <= 0x3FF && value_14 < value_19) {
                        value_16 = (uint16)pointer_11[value_14];
                        if ((value_16 & 0xFC00) == 0xDC00) {
                            value_17 = value_13 + 2;
                            value_15 = ((value_15 - 55296) << 10) + value_16 + 9216;
                        LABEL_87:
                            value_14 = value_17;
                        }
                    }
                    if ((uint8)value_33) {
                        amount_4 = vector_16.m128_f32[1];
                        amount_3 = vector_16.m128_f32[0] * pointer_5[176];
                        amount_6 = vector_16.m128_f32[3];
                        *(float *)&pointer_15 = (float)((float)(vector_16.m128_f32[0] * vector_10.m128_f32[0]) +
                                                        (float)(vector_16.m128_f32[2] * vector_15.m128_f32[0])) +
                                                amount_8;
                        vector_17 = vector_10;
                        font = ((int64 * (*)()) get_font_for_weight)(value_15, value_1, amount_3, vector_16.m128_f32[3]);
                        if (font) {
                            vector_11 = (Vec128)LOW32(amount_5);
                            vector_11.m128_f32[0] = (float)(amount_5 + (float)((float)(amount_4 * vector_17.m128_f32[0]) +
                                                                               (float)(amount_6 * vector_15.m128_f32[0]))) +
                                                    *(float *)&int_16c700;
                            fill_path_with_coverage(
                                (uint32)pointer_16, font, (int)mm_round_ss((Vec128)0LL, (Vec128)(uint32)pointer_15, 9).m128_f32[0],
                                (int)mm_round_ss((Vec128)0LL, vector_11, 9).m128_f32[0], (uint32)&premultiply_color, 0, value_30, value_31);
                        }
                    } else {
                        wide_9 = 0;
                        wide_8 = 0;
                        wide_7 = 0;
                        wide_6 = 0;
                        value_24 = 0;
                        value_25 = *((uint32 *)pointer_5 + 176);
                        value_26 = 0;
                        value_27 = 1065353216;
                        value_28 = vector_10.m128_i32[0];
                        value_29 = vector_15.m128_i32[0];
                        multiply_affine_transforms(&vector_13, (uint64 *)&vector_16, &value_25);
                        draw_glyph(value_15, value_1, &vector_13, &wide_6);
                        fill_outlines_in_target(pointer_16, (int64 *)&wide_6, (int)&premultiply_color, 0);
                        if ((uint64)wide_9)
                            operator_delete();
                        if (*((uint64 *)&wide_7 + 1)) {
                            *(uint64 *)&wide_8 = *((uint64 *)&wide_7 + 1);
                            operator_delete();
                        }
                        pointer_5 = pointer_13;
                        if ((uint64)wide_6) {
                            *((uint64 *)&wide_6 + 1) = wide_6;
                            operator_delete();
                        }
                        pointer_10 = pointer_12;
                    }
                    glyph_advance_2 = measure_glyph_advance(value_15, value_1);
                    vector_12 = vector_17;
                    vector_12.m128_f32[0] = vector_17.m128_f32[0] + (float)(glyph_advance_2 * pointer_5[176]);
                    vector_17 = vector_12;
                    yield_if_running_too_long();
                    value_13 = value_14;
                    wide_3 = wide_10;
                }
                vector_10 = vector_17;
                if (value_13 == pointer_10[1] && *((uint8 *)pointer_10 + 12)) {
                    value_17 = value_13 + 1;
                    value_15 = 8230;
                    goto LABEL_87;
                }
                value_11 = value_32 + 1;
                *(float *)&wide_3 = *(float *)&wide_3 + amount_7;
                value_10 = value_34;
                if (value_32 + 1 == wrap_string_2)
                    return 0;
            }
            vector_7.m128_f32[0] = (float)(vector_7.m128_f32[0] - *((float *)&wide_4 + 4 * value_32)) - vector_9.m128_f32[0];
            goto LABEL_77;
        }
        return 0;
    }
    return result;
}

extern _UNKNOWN inside_c90ca;

// Probably: stores a text piece in the string layout state and checks it for a special form. Careful: it goes on
// inside of another function, and this C does not show what it hands over; the ELF uses the exact code.
int64 set_layout_line_text(int64 arg_1, int64 arg_2) {
    AT(uint128, arg_1, 800) = *(uint128 *)arg_2;
    AT(uint8, arg_1, 816) = 0;
    if (AT(int, arg_2, 8) <= 0)
        continue_at(inside_c90ca);
    return (int64)detect_button_prompt_text(arg_1, (int64 *)arg_2);
}

// Probably: recognizes short texts of capital letters and arrows and marks them in the layout state.
char *detect_button_prompt_text(int64 arg_1, int64 *pointer_1) {
    uint64 value_1;
    int value_2;
    bool value_3;
    int64 value_4, value_7, value_9, value_11, value_14, value_15;
    uint32 value_5, value_6, value_8;
    char value_10;
    int16 value_12, value_13;
    char *result;
    char *text_1;
    uint8 buffer_1[1200];
    uint8 buffer_2[624];

    value_1 = 1;
    do {
        value_2 = *(uint16 *)(*pointer_1 + 2 * value_1 - 2);
        value_3 = (uint16)(value_2 - 65) < 0x1Au || (value_2 & 0xFFFFFFFC) == 8592;
        if (value_3)
            break;
    } while (value_1++ < (uint64)result);
    if ((int)result < 201 && value_3) {
        value_4 = *pointer_1;
        text_1 = 0;
        value_5 = 0;
        while (1) {
            value_6 = *(uint16 *)(value_4 + 2LL * (uint64)text_1);
            if (!(uint16)value_6 || (value_6 & 0xF800) == 0xD800)
                break;
            value_7 = value_5;
            if ((uint16)value_6 > 0x7Fu) {
                value_9 = value_5 + 1LL;
                if ((uint16)value_6 > 0x7FFu) {
                    buffer_2[value_5] = ((uint16)value_6 >> 12) | 0xE0;
                    value_5 += 2;
                    buffer_2[value_9] = ((uint16)value_6 >> 6) & 0x3F | 0x80;
                    LOW8(value_6) = value_6 & 0x3F | 0x80;
                    value_8 = 3;
                } else {
                    buffer_2[value_5] = (value_6 >> 6) | 0xC0;
                    LOW8(value_6) = value_6 & 0x3F | 0x80;
                    value_8 = 2;
                    ++value_5;
                }
            } else {
                value_8 = 1;
            }
            buffer_2[value_5] = value_6;
            ++text_1;
            value_5 = value_7 + value_8;
            if (result == text_1) {
                buffer_2[value_7 + value_8] = 0;
                result = (char *)forward_four_argument_search(buffer_2, buffer_1, 1200, 1);
                if (result != buffer_2) {
                    value_10 = *result;
                    value_11 = 0;
                    if (*result) {
                        while (value_11 != 400) {
                            value_12 = (uint8)value_10;
                            if (value_10 < 0) {
                                if ((uint8)value_10 > 0xDFu) {
                                    value_14 = 2;
                                    value_13 = ((uint8)value_10 << 12) | ((result[1] & 0x3F) << 6);
                                } else {
                                    value_13 = (value_10 & 0x1F) << 6;
                                    value_14 = 1;
                                }
                                value_12 = result[value_14] & 0x3F | value_13;
                            }
                            value_15 = 3LL - ((uint8)value_10 < 0xE0u);
                            if (value_10 >= 0)
                                value_15 = 1;
                            *(uint16 *)(arg_1 + 2 * value_11) = value_12;
                            value_10 = result[value_15];
                            result += value_15;
                            ++value_11;
                            if (!value_10)
                                goto LABEL_25;
                        }
                    } else {
                    LABEL_25:
                        AT(uint64, arg_1, 800) = arg_1;
                        AT(uint32, arg_1, 808) = value_11;
                        AT(uint8, arg_1, 816) = 1;
                    }
                }
                return result;
            }
        }
    }
    return result;
}

// Draws one laid-out line of a GDI+ string through the transform.
void draw_string_line(int64 arg_1, int64 *pointer_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21;
    int64 value_1, value_3, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_18,
        value_19;
    int64 value_20, value_22, value_26, value_27, value_28, value_29;
    int value_2, i, value_23;
    uint64 value_4;
    float glyph_advance, amount_1, amount_2, amount_3, amount_4, amount_5;
    uint32 value_15;
    uint8 value_16;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13;
    int16 value_17, value_30;
    int32 value_21, value_24, value_25;
    uint8 buffer_1[24];
    uint32 buffer_2[10];
    uint8 buffer_3[24];

    // Never set in the original either: leftovers of the registers.
    value_12 = 0;
    value_13 = 0;
    value_27 = arg_4;
    value_26 = arg_2;
    value_28 = arg_1;
    vector_1 = (Vec128)AT(uint32, arg_3, 8);
    vector_2 = (Vec128)AT(uint32, arg_3, 12);
    vector_3 = mm_cmplt_ss((Vec128)0LL, vector_2);
    vector_4 = mm_or_ps(mm_andnot_ps(vector_3, vector_1), mm_and_ps(vector_3, vector_2));
    vector_5 = mm_cmpunord_ss(vector_1, vector_1);
    vector_6 = mm_and_ps(vector_5, vector_4);
    vector_4.m128_f32[0] = AS(float, fminf(AS(vec_f4, vector_4.m128_f32[0]), AS(vec_f4, vector_1.m128_f32[0])));
    vector_7 = mm_or_ps(mm_andnot_ps(vector_5, vector_4), vector_6);
    vector_1.m128_f32[0] = (float)((float)(vector_1.m128_f32[0] - vector_7.m128_f32[0]) * *(float *)&int_16c700) + *(float *)arg_3;
    vector_20 = vector_1;
    if (vector_2.m128_f32[0] <= 0.0)
        vector_2 = vector_7;
    amount_4 = vector_7.m128_f32[0];
    vector_2.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] - vector_7.m128_f32[0]) * *(float *)&int_16c700) + AT(float, arg_3, 4);
    vector_17 = vector_2;
    wide_1 = block_16c4f0;
    value_1 = value_28;
    amount_2 = AT(float, value_28, 56);
    amount_3 = amount_2;
    vector_21 = vector_7;
    ((Vec128 * (*)()) multiply_affine_transforms)(buffer_3, &wide_1, value_28 + 32, arg_3, arg_4);
    vector_8 = vector_21;
    vector_8.m128_f32[0] = vector_21.m128_f32[0] * *(float *)&int_16c7ac;
    vector_21 = vector_8;
    value_18 = 0;
    wide_5 = 0;
    wide_4 = 0;
    wide_3 = 0;
    wide_2 = 0;
    vector_9 = vector_8;
    vector_9.m128_f32[0] = vector_8.m128_f32[0] + vector_8.m128_f32[0];
    vector_19 = vector_9;
    vector_18.m128_f32[0] = *(float *)&int_16ca00 * vector_8.m128_f32[0];
    ((int64 (*)())add_transformed_rectangle)(&wide_2, buffer_3,
                                             (float)(*(float *)&int_16c888 * vector_8.m128_f32[0]) + vector_20.m128_f32[0],
                                             (float)(vector_8.m128_f32[0] + vector_8.m128_f32[0]) + vector_17.m128_f32[0],
                                             *(float *)&windows_graphics_int_16c5f4 * vector_8.m128_f32[0]);
    amount_5 = *(float *)&int_16c5f8 * vector_21.m128_f32[0];
    ((int64 (*)())add_transformed_rectangle)(&wide_2, buffer_3,
                                             (float)(*(float *)&int_16c8a0 * vector_21.m128_f32[0]) + vector_20.m128_f32[0],
                                             (float)(*(float *)&int_16c7a8 * vector_21.m128_f32[0]) + vector_17.m128_f32[0],
                                             *(float *)&windows_graphics_int_16c8c4 * vector_21.m128_f32[0]);
    fill_outlines_in_target(value_1, (int64 *)&wide_2, value_27, 1);
    value_19 = 0;
    wide_9 = 0;
    wide_8 = 0;
    wide_7 = 0;
    wide_6 = 0;
    ((int64 (*)())add_transformed_rectangle)(
        &wide_6, buffer_3, vector_18.m128_f32[0] + vector_20.m128_f32[0],
        (float)(*(float *)&windows_graphics_int_16ca70 * vector_21.m128_f32[0]) + vector_17.m128_f32[0], amount_5);
    vector_18.m128_f32[0] = (float)(*(float *)&int_16c550 * vector_21.m128_f32[0]) + vector_20.m128_f32[0];
    amount_5 = *(float *)&int_16c648 * vector_21.m128_f32[0];
    ((int64 (*)())add_transformed_rectangle)(&wide_6, buffer_3, vector_18.m128_f32[0],
                                             (float)(*(float *)&int_16c550 * vector_21.m128_f32[0]) + vector_17.m128_f32[0],
                                             vector_19.m128_f32[0]);
    ((int64 (*)())add_transformed_rectangle)(
        &wide_6, buffer_3, vector_18.m128_f32[0],
        (float)(*(float *)&windows_graphics_int_16c9b4 * vector_21.m128_f32[0]) + vector_17.m128_f32[0], vector_19.m128_f32[0]);
    value_29 = 0;
    value_30 = 0;
    value_2 = *((uint32 *)pointer_1 + 2);
    if (value_2 >= 7) {
        value_3 = *pointer_1;
        value_4 = (uint32)(value_2 - 7);
        value_5 = 8;
        if (value_4 < 8)
            value_5 = value_4;
        value_6 = value_5 + 1;
        value_7 = 0;
        do {
            *((uint8 *)&value_29 + value_7) = *(uint8 *)(value_3 + 2 * value_7 + 12);
            ++value_7;
        } while (value_6 != value_7);
    }
    if (value_29 == 0x736E6F6974704FLL) {
        amount_1 = vector_21.m128_f32[0];
        vector_20.m128_f32[0] = (float)(*(float *)&int_16c7d8 * vector_21.m128_f32[0]) + vector_20.m128_f32[0];
        vector_18.m128_f32[0] = *(float *)&windows_graphics_int_16c55c * vector_21.m128_f32[0];
        for (i = 0; i != 3; ++i) {
            ((int64 (*)())add_transformed_rectangle)(
                &wide_6, buffer_3, vector_20.m128_f32[0],
                (float)((float)((float)((float)i * *(float *)&int_16ca14) + *(float *)&windows_graphics_int_16c6dc) * amount_1) +
                    vector_17.m128_f32[0],
                vector_18.m128_f32[0]);
            amount_1 = vector_21.m128_f32[0];
        }
        fill_outlines_in_target(value_28, (int64 *)&wide_6, value_27, 0);
    } else {
        value_8 = 0;
        fill_outlines_in_target(value_28, (int64 *)&wide_6, value_27, 0);
        LOW32(value_9) = 0;
        do {
            if (!(uint32)strcmp()) {
                value_10 = (int)value_9;
                LOW32(value_9) = value_9 + 1;
                buffer_2[value_10] = (&windows_graphics_pointer_1f3190)[value_8 + 1];
            }
            value_8 += 2;
        } while (value_8 != 8);
        if (!(uint32)value_9) {
            value_16 = value_29;
            value_9 = 0;
            while (value_16) {
                buffer_2[value_9] = value_16;
                value_16 = *((uint8 *)&value_29 + ++value_9);
            }
        }
        copy_text_rasterizer(&wide_1, value_26 + 8);
        amount_3 = *(float *)&windows_graphics_int_16ca40 * vector_21.m128_f32[0];
        value_17 = 700;
        if ((int)value_9 > 0) {
            vector_10.m128_i32[0] = 0;
            value_11 = 0;
            do {
                vector_19.m128_i32[0] = vector_10.m128_i32[0];
                glyph_advance = measure_glyph_advance(buffer_2[value_11], &wide_1);
                vector_10.m128_f32[0] = vector_19.m128_f32[0] + glyph_advance;
                ++value_11;
            } while ((uint32)value_9 != value_11);
            vector_11 = vector_21;
            vector_12 = vector_20;
            vector_13 = (Vec128)(uint32)int_16c824;
            vector_13.m128_f32[0] = *(float *)&int_16c824 * vector_21.m128_f32[0];
            vector_14 = vector_13;
            vector_14.m128_f32[0] = (float)(*(float *)&int_16c824 * vector_21.m128_f32[0]) / vector_10.m128_f32[0];
            vector_15 = mm_cmplt_ss(vector_13, vector_10);
            vector_16 = mm_or_ps(mm_andnot_ps(vector_15, (Vec128)(uint32)int_16c594), mm_and_ps(vector_14, vector_15));
            vector_12.m128_f32[0] =
                vector_20.m128_f32[0] +
                (float)((float)(amount_4 - (float)(vector_10.m128_f32[0] * vector_16.m128_f32[0])) * *(float *)&int_16c700);
            vector_11.m128_f32[0] = (float)(vector_21.m128_f32[0] * *(float *)&windows_graphics_int_16c794) + vector_17.m128_f32[0];
            value_14 = 0;
            vector_21 = vector_11;
            vector_18 = vector_16;
            do {
                wide_13 = 0;
                wide_12 = 0;
                wide_11 = 0;
                wide_10 = 0;
                value_20 = 0;
                value_15 = buffer_2[value_14];
                value_21 = vector_16.m128_i32[0];
                value_22 = 0;
                value_23 = 1065353216;
                vector_20 = vector_12;
                value_24 = vector_12.m128_i32[0];
                value_25 = vector_11.m128_i32[0];
                ((Vec128 * (*)()) multiply_affine_transforms)(buffer_1, buffer_3, &value_21, value_12, value_13);
                draw_glyph(value_15, &wide_1, buffer_1, &wide_10);
                fill_outlines_in_target(value_28, (int64 *)&wide_10, value_27, 0);
                vector_19.m128_i32[0] = measure_glyph_advance(value_15, &wide_1);
                if ((uint64)wide_13)
                    operator_delete();
                if (*((uint64 *)&wide_11 + 1)) {
                    *(uint64 *)&wide_12 = *((uint64 *)&wide_11 + 1);
                    operator_delete();
                }
                if ((uint64)wide_10) {
                    *((uint64 *)&wide_10 + 1) = wide_10;
                    operator_delete();
                }
                vector_16.m128_i32[0] = vector_18.m128_i32[0];
                vector_12 = vector_20;
                vector_12.m128_f32[0] = vector_20.m128_f32[0] + (float)(vector_19.m128_f32[0] * vector_18.m128_f32[0]);
                ++value_14;
                vector_11.m128_i32[0] = vector_21.m128_i32[0];
            } while ((uint32)value_9 != value_14);
        }
        destroy_text_rasterizer(&wide_1);
    }
    if ((uint64)wide_9)
        operator_delete();
    if (*((uint64 *)&wide_7 + 1)) {
        *(uint64 *)&wide_8 = *((uint64 *)&wide_7 + 1);
        operator_delete();
    }
    if ((uint64)wide_6) {
        *((uint64 *)&wide_6 + 1) = wide_6;
        operator_delete();
    }
    if ((uint64)wide_5)
        operator_delete();
    if (*((uint64 *)&wide_3 + 1)) {
        *(uint64 *)&wide_4 = *((uint64 *)&wide_3 + 1);
        operator_delete();
    }
    if ((uint64)wide_2) {
        *((uint64 *)&wide_2 + 1) = wide_2;
        operator_delete();
    }
}

// Breaks a string into at most 64 lines that fit a width.
uint64 wrap_string_into_lines(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, float amount_1) {
    int value_1, value_4, value_5, utf16_code_point, utf16_code_point_2, value_9, value_10, value_15, value_19, value_21, value_23,
        value_24;
    int64 value_2, value_6, value_7, value_12, value_13, value_16, value_18, value_22, value_25;
    uint64 value_3, value_8, result, value_20;
    float glyph_advance, amount_2, glyph_advance_2, amount_3, amount_4, amount_5, amount_6, glyph_advance_3;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    char value_11;
    uint32 value_14;
    int32 value_17;
    bool value_26;
    uint16 *pointer_1;

    value_1 = AT(uint32, arg_1, 8);
    if (value_1 <= 0)
        return 0;
    value_2 = arg_1;
    value_17 = AT(uint32, arg_3, 12);
    value_19 = AT(uint32, arg_3, 16);
    value_16 = arg_2 + 8;
    amount_4 = *(float *)&int_16c7c0 + amount_1;
    value_3 = 0;
    value_25 = 0;
    value_22 = arg_4;
    value_26 = (value_17 & 0x1000) == 0 && amount_1 > 0.0;
    do {
        value_20 = value_3;
        value_21 = value_25;
        glyph_advance = 0.0;
        if (value_19 >= 3) {
            glyph_advance = measure_glyph_advance(8230, value_16) * AT(float, arg_2, 704);
            value_1 = AT(uint32, value_2, 8);
        }
        value_4 = value_25;
        if ((int)value_25 >= value_1) {
            amount_2 = 0.0;
            value_11 = 0;
            value_5 = value_25;
            value_9 = value_25;
            value_8 = value_20;
            goto LABEL_27;
        }
        glyph_advance_3 = glyph_advance;
        value_18 = 0xFFFFFFFFLL;
        amount_2 = 0.0;
        value_5 = value_25;
        value_24 = value_25;
        vector_1 = AS(Vec128, 0);
        vector_5 = AS(Vec128, 0);
        amount_6 = 0.0;
        value_23 = value_25;
        while (1) {
            if (*(uint16 *)(*(uint64 *)value_2 + 2LL * value_5) == 10) {
                value_11 = 0;
                goto LABEL_26;
            }
            amount_5 = amount_2;
            value_6 = value_2;
            utf16_code_point = read_next_utf16_code_point((int64 *)value_2, &value_21);
            if (utf16_code_point != 13)
                break;
            value_5 = value_21;
            amount_2 = amount_5;
            vector_1 = (Vec128)LOW32(amount_5);
        LABEL_22:
            if (value_5 >= value_1) {
                value_11 = 0;
                amount_2 = vector_1.m128_f32[0];
            LABEL_26:
                arg_4 = value_22;
                value_8 = value_20;
                value_4 = value_25;
                value_9 = value_23;
                goto LABEL_27;
            }
        }
        utf16_code_point_2 = utf16_code_point;
        glyph_advance_2 = measure_glyph_advance(utf16_code_point, value_16);
        amount_2 = amount_5;
        amount_3 = amount_5;
        value_7 = value_18;
        if (utf16_code_point_2 == 32)
            value_7 = (uint32)value_5;
        value_18 = value_7;
        if (utf16_code_point_2 != 32)
            amount_3 = amount_6;
        vector_2.m128_f32[0] = amount_1;
        vector_1.m128_f32[0] = (float)(glyph_advance_2 * AT(float, arg_2, 704)) + amount_5;
        value_8 = value_20;
        value_9 = value_23;
        if (amount_1 <= *(float *)&int_16c598 || vector_1.m128_f32[0] <= amount_4 || value_19 <= 2 && _bittest(&value_17, 0xCu) ||
            utf16_code_point_2 == 32) {
            value_5 = value_21;
            vector_3 = (Vec128)LOW32(glyph_advance_3);
            vector_3.m128_f32[0] = glyph_advance_3 + vector_1.m128_f32[0];
            vector_4 = mm_cmpgt_ss(vector_3, vector_2);
            vector_5 = mm_or_ps(mm_and_ps(vector_5, vector_4), mm_andnot_ps(vector_4, vector_1));
            value_10 = value_24;
            if (amount_1 >= (float)(glyph_advance_3 + vector_1.m128_f32[0]))
                value_10 = value_21;
            value_24 = value_10;
            value_2 = value_6;
            value_1 = AT(uint32, value_6, 8);
            value_23 = value_21;
            amount_2 = vector_1.m128_f32[0];
            amount_6 = amount_3;
            goto LABEL_22;
        }
        value_4 = value_25;
        if (value_26 && (int)value_18 > (int)value_25) {
            value_5 = value_18 + 1;
            value_11 = 0;
            value_9 = value_18;
            amount_2 = amount_3;
            arg_4 = value_22;
            value_2 = value_6;
        } else {
            value_2 = value_6;
            if (value_23 > (int)value_25 && value_26) {
                value_11 = 0;
            } else {
                value_15 = AT(uint32, value_6, 8);
                value_11 = 1;
                if (value_5 < value_15) {
                    pointer_1 = (uint16 *)(*(uint64 *)value_6 + 2LL * value_5);
                    while (*pointer_1 != 10) {
                        ++value_5;
                        ++pointer_1;
                        if (value_15 == value_5) {
                            value_5 = AT(uint32, value_6, 8);
                            break;
                        }
                    }
                }
                value_9 = value_24;
                amount_2 = glyph_advance_3 + vector_5.m128_f32[0];
            }
            arg_4 = value_22;
            value_4 = value_25;
        }
    LABEL_27:
        value_12 = 16 * value_8;
        AT(uint32, arg_4, value_12) = value_4;
        *(uint32 *)(arg_4 + value_12 + 4) = value_9;
        *(float *)(arg_4 + value_12 + 8) = amount_2;
        *(uint8 *)(arg_4 + value_12 + 12) = value_11;
        value_1 = AT(uint32, value_2, 8);
        if (value_5 < value_1 && *(uint16 *)(*(uint64 *)value_2 + 2LL * value_5) == 10) {
            value_13 = (uint32)(value_5 + 1);
        } else {
            value_14 = value_25 + 1;
            if (value_5 > (int)value_25)
                value_14 = value_5;
            value_13 = value_14;
        }
        result = value_20 + 1;
        value_25 = value_13;
        if ((int)value_13 >= value_1)
            break;
        value_3 = value_20 + 1;
    } while (value_20 < 0x3F);
    return result;
}

// Appends a rectangle, run through the matrix, to a point list as a closed figure.
int64 add_transformed_rectangle(double **pointer_1, uint64 *pointer_2, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in,
                                vec_f4 vector_4_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    Vec128 vector_4 = {.f4 = vector_4_in};
    Vec128 vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;

    vector_8 = mm_moveldup_ps(vector_2);
    vector_7 = mm_moveldup_ps(vector_1);
    path_move_to(pointer_1,
                 *(double *)mm_add_ps(mm_add_ps(mm_mul_ps((Vec128)*pointer_2, vector_7), mm_mul_ps((Vec128)pointer_2[1], vector_8)),
                                      (Vec128)pointer_2[2])
                      .m128_u64);
    vector_5 = vector_3;
    vector_5.m128_f32[0] = vector_3.m128_f32[0] + vector_1.m128_f32[0];
    vector_10 = mm_moveldup_ps(vector_5);
    push_path_point(pointer_1,
                    *(double *)mm_add_ps(mm_add_ps(mm_mul_ps((Vec128)*pointer_2, vector_10), mm_mul_ps((Vec128)pointer_2[1], vector_8)),
                                         (Vec128)pointer_2[2])
                         .m128_u64);
    vector_6 = vector_4;
    vector_6.m128_f32[0] = vector_4.m128_f32[0] + vector_2.m128_f32[0];
    vector_9 = mm_moveldup_ps(vector_6);
    push_path_point(pointer_1,
                    *(double *)mm_add_ps(mm_add_ps(mm_mul_ps((Vec128)*pointer_2, vector_10), mm_mul_ps((Vec128)pointer_2[1], vector_9)),
                                         (Vec128)pointer_2[2])
                         .m128_u64);
    push_path_point(pointer_1,
                    *(double *)mm_add_ps(mm_add_ps(mm_mul_ps((Vec128)*pointer_2, vector_7), mm_mul_ps((Vec128)pointer_2[1], vector_9)),
                                         (Vec128)pointer_2[2])
                         .m128_u64);
    return close_path_contour((int64 *)pointer_1);
}

// Probably: array allocator decompiled together with code that lays out and measures a string. Careful: this C
// does not know where the original gets edx, r12, r13, r8, r9, rax from; the ELF uses the exact code.
int64 measure_gdiplus_string(uint32 *pointer_1, uint64 arg_1) {
    int64 result, value_1, value_3, value_7, value_14, value_15, value_16, savedregs;
    int value_2, value_5, wrap_string, value_8, value_9, value_10, value_12;
    bool value_4, value_6;
    float amount_1, fmaxf_2, fmaxf_3, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    Vec128 vector_1, vector_2, vector_3, vector_4;
    uint64 value_11;
    char value_13;
    uint32 *pointer_2;
    uint16 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;
    uint16 *pointer_7;
    float *pointer_8;
    uint32 buffer_1[256];
    char buffer_2[800];
    char buffer_3[8];
    float *pointer_9;
    int64 *pointer_10;
    float *pointer_11;
    int *pointer_12;
    int *wrap_string_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 < 0x1555555555555556LL)
        return operator_new(12 * arg_1);
    throw_bad_array_new_length();
    pointer_10 = &savedregs;
    pointer_3 = (uint16 *)arg_1;
    if (value_1 && (pointer_4 = (uint32 *)value_1, (uint8)is_gdiplus_object_readable(value_1))) {
        value_3 = 0;
        if (*pointer_4 == 1447514118)
            value_3 = (int64)pointer_4;
    } else {
        value_3 = 0;
    }
    value_15 = value_3;
    if (pointer_2 && (uint8)is_gdiplus_object_readable(pointer_2)) {
        pointer_5 = 0;
        if (*pointer_2 == 1447514120)
            pointer_5 = pointer_2;
    } else {
        pointer_5 = 0;
    }
    value_4 = pointer_1 && (uint8)is_gdiplus_object_readable(pointer_1) && *pointer_1 == 1447514113;
    result = 2;
    if (pointer_11 && pointer_9 && value_15 && value_4) {
        pointer_6 = &windows_graphics_data_1bc040;
        if (pointer_5)
            pointer_6 = pointer_5;
        value_5 = value_2;
        if (value_2 < 0) {
            value_5 = -1;
            pointer_7 = (uint16 *)arg_1;
            do {
                ++value_5;
                value_6 = *pointer_7++ == 0;
            } while (!value_6);
        }
        value_11 = arg_1;
        buffer_1[0] = value_5;
        set_layout_line_text(buffer_2, &value_11);
        pointer_8 = pointer_9;
        amount_1 = pointer_9[2];
        fmaxf_2 = 0.0;
        if (amount_1 > 0.0)
            fmaxf_2 =
                AS(float, fmaxf(AS(vec_f4, amount_1 - (float)((float)(AT(float, value_15, 28) * *(float *)&windows_graphics_int_16c80c) +
                                                              (float)(AT(float, value_15, 28) * *(float *)&windows_graphics_int_16c80c))),
                                AS(vec_f4, *(float *)&int_16c7c0)));
        *((float *)&value_14 + 1) = (float)(AT(float, value_15, 28) * *(float *)&windows_graphics_int_16c80c) +
                                    (float)(AT(float, value_15, 28) * *(float *)&windows_graphics_int_16c80c);
        wrap_string = wrap_string_into_lines(buffer_3, value_15, pointer_6, &value_11, fmaxf_2);
        vector_1.m128_i32[0] = 0;
        if (wrap_string > 0) {
            fmaxf_3 = 0.0;
            value_7 = 0;
            vector_1 = AS(Vec128, 0);
            do {
                vector_2 = (Vec128)(uint32)buffer_1[value_7];
                vector_3 = mm_cmpunord_ss(vector_1, vector_1);
                vector_4 = mm_and_ps(vector_3, vector_2);
                vector_2.m128_f32[0] = AS(float, fmaxf(AS(vec_f4, vector_2.m128_f32[0]), AS(vec_f4, fmaxf_3)));
                vector_1 = mm_or_ps(mm_andnot_ps(vector_3, vector_2), vector_4);
                value_7 += 4;
                fmaxf_3 = vector_1.m128_f32[0];
            } while (4LL * (uint32)wrap_string != value_7);
        }
        amount_2 = 0.0;
        amount_3 = 0.0;
        if (wrap_string)
            amount_3 = *((float *)&value_14 + 1) + vector_1.m128_f32[0];
        value_8 = pointer_6[1];
        if (value_8 == 1) {
            amount_2 = (float)(pointer_8[2] - amount_3) * *(float *)&int_16c700;
        } else if (value_8 == 2) {
            amount_2 = pointer_8[2] - amount_3;
        }
        amount_4 = *pointer_8 + amount_2;
        amount_5 = (float)(AT(float, value_15, 28) * *(float *)&int_16c5f0) * (float)wrap_string;
        amount_6 = pointer_8[1];
        value_9 = pointer_6[2];
        if (value_9 == 2) {
            amount_7 = pointer_8[3] - amount_5;
        } else {
            amount_7 = 0.0;
            if (value_9 == 1)
                amount_7 = (float)(pointer_8[3] - amount_5) * *(float *)&int_16c700;
        }
        *pointer_11 = amount_4;
        pointer_11[1] = amount_6 + amount_7;
        pointer_11[2] = amount_3;
        pointer_11[3] = amount_5;
        if (pointer_12) {
            if (wrap_string)
                value_10 = buffer_1[4 * wrap_string - 5];
            else
                value_10 = 0;
            if (value_2 < 0) {
                value_2 = -1;
                do {
                    ++value_2;
                    value_6 = *pointer_3++ == 0;
                } while (!value_6);
            }
            if (value_13) {
                if (value_10 >= value_12) {
                    value_10 = value_2;
                } else if (value_10 >= value_2) {
                    value_10 = value_2;
                }
            }
            *pointer_12 = value_10;
        }
        if (wrap_string_2)
            *wrap_string_2 = wrap_string;
        return 0;
    }
    return result;
}

// Probably: returns a table of exported functions, likely the Direct3D stubs.
char ***get_direct3d_export_table(void) {
    return &windows_graphics_pointer_1f40f0;
}

// Table entry that forwards D3D11CreateDevice to the common trampoline.
int64 PC_CALL D3D11CreateDevice(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())fail_d3d11_create_device)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards device and swap chain creation to the common trampoline.
int64 PC_CALL D3D11CreateDeviceAndSwapChain(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                            int64 arg_8) {
    return ((int64 (*)())fail_d3d11_create_with_swap_chain)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Table entry that forwards D3DCompile to the common trampoline.
int64 PC_CALL D3DCompile(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())fail_direct3d_compile_call)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Clears the device outputs and returns not implemented.
int64 fail_d3d11_create_device(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 *a6a;
    uint32 *pointer_1;
    uint64 *pointer_2;

    if (a6a)
        *a6a = 0;
    if (pointer_2)
        *pointer_2 = 0;
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

// Clears all device and swap chain outputs and returns not implemented.
int64 fail_d3d11_create_with_swap_chain(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 *pointer_1;
    uint64 *pointer_2;
    uint32 *pointer_3;
    uint64 *pointer_4;

    if (pointer_1)
        *pointer_1 = 0;
    if (pointer_2)
        *pointer_2 = 0;
    if (pointer_4)
        *pointer_4 = 0;
    if (pointer_3)
        *pointer_3 = 0;
    return 2147500033LL;
}

// Clears the output in the fourth argument and returns not implemented.
int64 fail_direct3d_call_fourth_output(int64 arg_1, int64 arg_2, int64 arg_3, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

// Clears the output in the second argument and returns not implemented.
int64 fail_direct3d_factory_call(int64 arg_1, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

// Clears outputs in the third and fourth arguments and returns not implemented.
int64 fail_direct3d_two_outputs(int64 arg_1, int64 arg_2, uint64 *pointer_1, uint64 *pointer_2) {
    if (pointer_1)
        *pointer_1 = 0;
    if (pointer_2)
        *pointer_2 = 0;
    return 2147500033LL;
}

// Clears two outputs passed on the stack and returns not implemented.
int64 fail_direct3d_compile_call(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    uint64 *pointer_1;
    uint64 *pointer_2;

    if (pointer_1)
        *pointer_1 = 0;
    if (pointer_2)
        *pointer_2 = 0;
    return 2147500033LL;
}

// Clears the output in the third argument and returns not implemented.
int64 fail_direct3d_call_third_output(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

// Clears the output in the fifth argument and returns not implemented.
int64 fail_direct3d_call_fifth_output(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, uint64 *pointer_1) {
    if (pointer_1)
        *pointer_1 = 0;
    return 2147500033LL;
}

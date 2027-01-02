// ============================================================================
//  C Runtime
//  The C runtime of Windows: printf, files, text and numbers.
//
//  In this file:
//    C Runtime                                    918
// ============================================================================

#include "functions.h"

// ============================================================================
//  C Runtime
// ============================================================================

// Probably: passes one argument on to a library routine.
int64 forward_to_c_library_call(int64 arg_1) {
    return allocate_guarded_mod_stack(arg_1);
}

// libc++ string construction from a buffer of a given length.
int64 basic_string_init(uint64 *pointer_1, int64 arg_1, uint64 arg_2) {
    int64 value_1;

    if (arg_2 > 0x16) {
        if (arg_2 >= 0xFFFFFFFFFFFFFFF8LL) {
            basic_string_append(pointer_1, arg_1);
            __debugbreak();
        }
        value_1 = 26;
        if ((arg_2 | 7) != 0x17)
            value_1 = (arg_2 | 7) + 1;
        pointer_1[2] = operator_new(value_1);
        *pointer_1 = value_1 | 1;
        pointer_1[1] = arg_2;
    } else {
        *(uint8 *)pointer_1 = 2 * arg_2;
    }
    return memmove();
}

// libc++ string construction from part of another string.
int64 basic_string_init_substring(uint64 *pointer_1, uint8 *pointer_2, uint64 arg_1, uint64 arg_2) {
    uint32 value_1;
    uint64 value_2, value_4;
    bool value_3;
    int64 result, value_5, operator_new_3;
    char *operator_new_2;

    value_1 = *pointer_2;
    if ((value_1 & 1) != 0)
        value_2 = *((uint64 *)pointer_2 + 1);
    else
        value_2 = value_1 >> 1;
    value_3 = value_2 < arg_1;
    value_4 = value_2 - arg_1;
    if (value_3) {
        throw_string_out_of_range();
    } else {
        if (value_4 < arg_2)
            arg_2 = value_4;
        if (arg_2 < 0xFFFFFFFFFFFFFFF8LL) {
            if (arg_2 >= 0x17) {
                value_5 = 26;
                if ((arg_2 | 7) != 0x17)
                    value_5 = (arg_2 | 7) + 1;
                operator_new_3 = operator_new(value_5);
                pointer_1[2] = operator_new_3;
                *pointer_1 = value_5 | 1;
                pointer_1[1] = arg_2;
                operator_new_2 = (char *)operator_new_3;
            } else {
                result = (uint32)(2 * arg_2);
                *(uint8 *)pointer_1 = 2 * arg_2;
                operator_new_2 = (char *)pointer_1 + 1;
                if (!arg_2)
                    goto LABEL_15;
            }
            result = memmove();
        LABEL_15:
            operator_new_2[arg_2] = 0;
            return result;
        }
    }
    basic_string_append(pointer_1, pointer_2);
    return throw_string_out_of_range();
}

// libc++ assignment of one string to another.
uint8 *basic_string_copy_assign(uint8 *pointer_1, uint8 *pointer_2) {
    uint32 value_1;
    uint64 value_2, value_3, value_4, value_5, value_6;
    int64 value_7, savedregs;

    if (pointer_1 == pointer_2)
        return pointer_1;
    value_1 = *pointer_2;
    if ((*pointer_1 & 1) != 0) {
        value_2 = value_1 >> 1;
        if ((value_1 & 1) != 0)
            value_2 = *((uint64 *)pointer_2 + 1);
        savedregs = (int64)&savedregs;
        value_5 = value_2;
        value_6 = *(uint64 *)pointer_1 & 0xFFFFFFFFFFFFFFFELL;
        if (value_6 <= value_2) {
            string_grow_and_replace(pointer_1, value_6 - 1, value_2 - value_6 + 1, *((uint64 *)pointer_1 + 1), 0,
                                    *((uint64 *)pointer_1 + 1));
        } else {
            value_7 = *((uint64 *)pointer_1 + 2);
            *((uint64 *)pointer_1 + 1) = value_2;
            if (value_2)
                memmove();
            AT(uint8, value_7, value_5) = 0;
        }
        return pointer_1;
    } else {
        if ((value_1 & 1) == 0) {
            *((uint64 *)pointer_1 + 2) = *((uint64 *)pointer_2 + 2);
            *(uint128 *)pointer_1 = *(uint128 *)pointer_2;
            return pointer_1;
        }
        value_3 = *((uint64 *)pointer_2 + 1);
        savedregs = (int64)&savedregs;
        value_4 = value_3;
        if (value_3 > 0x16) {
            string_grow_and_replace(pointer_1, 0x16u, value_3 - 22, *pointer_1 >> 1, 0, *pointer_1 >> 1);
        } else {
            *pointer_1 = 2 * value_3;
            if (value_3)
                memmove();
            pointer_1[value_4 + 1] = 0;
        }
        return pointer_1;
    }
}

// libc++ resize of a string with a fill character.
char *basic_string_resize(uint64 *pointer_1, uint64 arg_1, uint8 arg_2) {
    uint32 value_1;
    uint64 value_2, value_3, value_5, value_8;
    int64 value_4, value_7, savedregs;
    char value_6;
    char *result;
    char *text_1;

    value_1 = *(uint8 *)pointer_1;
    if ((value_1 & 1) != 0)
        value_2 = pointer_1[1];
    else
        value_2 = value_1 >> 1;
    if (arg_1 > value_2) {
        savedregs = (int64)&savedregs;
        if (arg_1 != value_2) {
            value_3 = arg_1 - value_2;
            value_4 = *pointer_1;
            value_5 = 22;
            if ((*(uint8 *)pointer_1 & 1) != 0)
                value_5 = (*pointer_1 & 0xFFFFFFFFFFFFFFFELL) - 1;
            value_6 = value_4 & 1;
            if ((value_4 & 1) != 0)
                value_7 = pointer_1[1];
            else
                value_7 = (uint8)value_4 >> 1;
            if (value_5 - value_7 < value_3) {
                string_insert_buffer(pointer_1, value_5, value_7 + value_3 - value_5, value_7, value_7, 0);
                pointer_1[1] = value_7;
                value_6 = *(uint8 *)pointer_1 & 1;
            }
            if (value_6)
                text_1 = (char *)pointer_1[2];
            else
                text_1 = (char *)pointer_1 + 1;
            memset();
            value_8 = value_3 + value_7;
            if ((*(uint8 *)pointer_1 & 1) != 0)
                pointer_1[1] = value_8;
            else
                *(uint8 *)pointer_1 = 2 * value_8;
            text_1[value_8] = 0;
        }
        return (char *)pointer_1;
    } else {
        if ((value_1 & 1) != 0) {
            result = (char *)pointer_1[2];
            pointer_1[1] = arg_1;
        } else {
            *(uint8 *)pointer_1 = 2 * arg_1;
            result = (char *)pointer_1 + 1;
        }
        result[arg_1] = 0;
    }
    return result;
}

// libc++ append to a string, growing it when needed. Careful: this C does not know where the original gets rdx
// from; the ELF uses the exact code.
char *basic_string_append(int64 arg_1, int64 arg_2) {
    uint64 value_1, value_2, value_3, value_5;
    int64 value_4;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    throw_length_error(aBasicString);
    value_2 = value_1;
    value_3 = 22;
    if ((aBasicString[0] & 1) != 0) {
        value_3 = (*(uint64 *)aBasicString & 0xFFFFFFFFFFFFFFFELL) - 1;
        value_4 = *(uint64 *)&aBasicString[8];
    } else {
        value_4 = (uint8)aBasicString[0] >> 1;
    }
    if (value_3 - value_4 >= value_1) {
        if (value_1) {
            if ((aBasicString[0] & 1) != 0)
                text_1 = *(char **)&aEtpf[3];
            else
                text_1 = &aBasicString[1];
            memmove();
            value_5 = value_2 + value_4;
            if ((aBasicString[0] & 1) != 0)
                *(uint64 *)&aBasicString[8] = value_5;
            else
                aBasicString[0] = 2 * value_5;
            text_1[value_5] = 0;
        }
    } else {
        string_grow_and_replace(aBasicString, value_3, value_4 + value_1 - value_3, value_4, value_4, 0);
    }
    return aBasicString;
}

// Probably: import thunk used by the host's allocator.
int64 call_libc_memalign_slot(void) {
    return ((int64 (*)())0xA7EA9C8)();
}

// Import thunk used everywhere to release memory.
int64 free(void) {
    return ((int64 (*)())0xA7EA410)();
}

// Import thunk that copies a block of memory.
int64 memcpy_import(void) {
    return ((int64 (*)())0xA7EA9D8)();
}

// Import thunk used when string parts are moved in place.
int64 memmove(void) {
    return ((int64 (*)())0xA7EB2A0)();
}

// Import thunk that fills memory.
int64 memset(void) {
    return ((int64 (*)())0xA7EA9D0)();
}

// Import thunk that compares two memory blocks.
int64 memcmp(void) {
    return ((int64 (*)())0xA7EA810)();
}

// Probably: import thunk likely formatting text into a buffer.
int64 snprintf(void) {
    return ((int64 (*)())0xA7EA070)();
}

// Import thunk that measures a C string.
int64 strlen(void) {
    return ((int64 (*)())0xA7EA078)();
}

// Import thunk that compares two strings.
int64 strcmp(void) {
    return ((int64 (*)())0xA7EA068)();
}

// Import thunk that compares the start of two strings.
int64 strncmp(void) {
    return ((int64 (*)())0xA7EA0C0)();
}

// Probably: import thunk of a C string routine.
int64 strncpy(void) {
    return ((int64 (*)())0xA7EA1B0)();
}

// Probably: import thunk of a C string routine used to copy names.
int64 copy_string_bounded_import(void) {
    return ((int64 (*)())0xA7EA170)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_2e8(void) {
    return ((int64 (*)())0xA7EA2E8)();
}

// Import thunk that finds a character in a string.
int64 strchr(void) {
    return ((int64 (*)())0xA7EA090)();
}

// Import thunk that finds the last occurrence of a character.
int64 strrchr(void) {
    return ((int64 (*)())0xA7EA108)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_1b8(void) {
    return ((int64 (*)())0xA7EA1B8)();
}

// Probably: import thunk likely searching for a substring.
int64 strstr(void) {
    return ((int64 (*)())0xA7EA118)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_1a8(void) {
    return ((int64 (*)())0xA7EA1A8)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_600(void) {
    return ((int64 (*)())0xA7EA600)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_5f8(void) {
    return ((int64 (*)())0xA7EA5F8)();
}

// Probably: import thunk whose result is used as a text length.
int64 measure_text_length_import(void) {
    return ((int64 (*)())0xA7EA358)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_0e0(void) {
    return ((int64 (*)())0xA7EA0E0)();
}

// Probably: import thunk of a C library routine.
int64 import_thunk_libc_178(void) {
    return ((int64 (*)())0xA7EA178)();
}

// Probably: import thunk used while sorting or reading picture tables.
int64 import_thunk_libc_0a0(void) {
    return ((int64 (*)())0xA7EA0A0)();
}

// Probably: import thunk likely formatting log texts.
int64 snprintf_import(void) {
    return ((int64 (*)())0xA7EB160)();
}

// Probably: import thunk likely comparing names without case.
int64 strcasecmp(void) {
    return ((int64 (*)())0xA7EA110)();
}

// Probably: import thunk of a string comparison routine.
int64 strncasecmp(void) {
    return ((int64 (*)())0xA7EA088)();
}

// Import thunk that returns where the error number is stored.
int64 get_errno_location(void) {
    return ((int64 (*)())0xA7EA5F0)();
}

// Counts how many leading characters of a string are in a given set.
int64 count_leading_delimiter_chars(char *text_1, int64 arg_1) {
    int64 value_1, value_2;

    if (!*text_1)
        return 0;
    value_1 = 0;
    do {
        if (strchr())
            break;
        value_2 = (uint8)text_1[++value_1];
    } while ((uint8)value_2);
    return value_1;
}

// Returns the first character of a string that is in a given set, or null.
int64 find_first_delimiter_char(int64 arg_1, int64 arg_2) {
    int64 leading_delimiter_chars, value_1, value_3;
    bool value_2;

    leading_delimiter_chars = count_leading_delimiter_chars((char *)arg_1, arg_2);
    value_1 = 0;
    value_2 = AT(uint8, arg_1, leading_delimiter_chars) == 0;
    value_3 = arg_1 + leading_delimiter_chars;
    if (!value_2)
        return value_3;
    return value_1;
}

// Ends the program without return.
void __noreturn call_abort(void) {
    abort_game();
}

// Allocates a count times size block with overflow check and zeroes it.
int64 calloc(uint64 arg_1, uint64 arg_2) {
    if ((!arg_2 || is_mul_ok(arg_1, arg_2)) && malloc(arg_1 * arg_2))
        return memset();
    else
        return 0;
}

// Opens a mod file as a C stream for reading, writing or appending, loading its contents.
uint64 open_c_file_stream(int64 arg_1, char *text_1) {
    int value_1, value_6, value_7, value_8, value_10;
    int64 strchr_2, whole_file, value_3, value_4, value_9, strchr_3;
    char value_2, value_5;
    bool file_info, value_11;
    uint64 written_file_2, malloc_2, malloc_3;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7;
    void *written_file;
    char buffer_1[16];
    uint32 buffer_2[2];

    value_1 = (int)text_1;
    strchr_2 = strchr();
    value_2 = *text_1;
    value_11 = *text_1 == 97;
    file_info = 0;
    strchr_3 = strchr_2;
    if (!strchr_2 && value_2 == 114)
        file_info = find_file_info(arg_1, buffer_1) && value_6 >= 0;
    if (value_2 == 119 || file_info)
        written_file = find_written_file(arg_1);
    else
        written_file = (void *)open_file_for_writing(arg_1);
    written_file_2 = (uint64)written_file;
    value_9 = 0;
    if (file_info)
        whole_file = load_whole_file(arg_1, &value_9);
    else
        whole_file = 0;
    if (whole_file | written_file_2) {
    LABEL_21:
        value_1 = 0;
        goto LABEL_22;
    }
    if (strchr_3 || *text_1 != 114 || !get_texture_size_by_name(arg_1, &value_7, &value_8)) {
        if (*text_1 == 114) {
        LABEL_23:
            *(uint32 *)get_errno_location() = 2;
            return 0;
        }
        goto LABEL_21;
    }
    memcpy_import();
    si128 = mm_load_si128((const Vec128 *)&block_16b4c0);
    value_3 = 0;
    vector_1 = mm_load_si128((const Vec128 *)&c_runtime_block_16bc00);
    vector_2 = mm_load_si128((const Vec128 *)&c_runtime_block_16b8b0);
    vector_3 = mm_load_si128((const Vec128 *)&block_16b5b0);
    do {
        vector_4 = mm_cvtsi32_si128(*(int *)((char *)&value_7 + value_3 * 4));
        vector_5 = mm_shuffle_epi32(vector_4, 0);
        vector_6 = mm_and_si128(mm_slli_epi32(mm_xor_si128(si128, (Vec128)-1LL), 3u), vector_1);
        vector_7 = mm_shuffle_epi32(vector_6, 238);
        buffer_2[value_3++] =
            mm_cvtsi128_si32(mm_shuffle_epi8(mm_blend_epi16(mm_blend_epi16(mm_srl_epi32(vector_5, mm_shufflelo_epi16(vector_7, 84)),
                                                                           mm_srl_epi32(vector_4, mm_shufflelo_epi16(vector_6, 84)), 15),
                                                            mm_blend_epi16(mm_srl_epi32(vector_5, mm_shufflelo_epi16(vector_7, 254)),
                                                                           mm_srl_epi32(vector_5, mm_shufflelo_epi16(vector_6, 254)), 15),
                                                            204),
                                             vector_2));
        si128 = mm_add_epi32(si128, vector_3);
    } while (value_3 != 2);
    memcpy_import();
    LOW8(value_1) = 1;
LABEL_22:
    if ((uint64)strlen() >= 0x60)
        goto LABEL_23;
    value_10 = value_1;
    malloc_2 = malloc(144);
    if (!malloc_2)
        goto LABEL_35;
    malloc_3 = malloc_2;
    memset();
    copy_string_bounded_import();
    if (whole_file) {
        AT(uint64, malloc_3, 104) = whole_file;
        AT(uint64, malloc_3, 96) = whole_file;
        value_4 = value_9;
        AT(uint64, malloc_3, 112) = value_9;
        AT(uint64, malloc_3, 120) = value_4 + 1;
    }
    value_5 = strchr_3 != 0 || value_2 == 119 || value_2 == 97;
    AT(uint8, malloc_3, 136) = value_5;
    AT(uint8, malloc_3, 137) = value_11;
    AT(uint8, malloc_3, 140) = value_2 == 119 || written_file_2 == 0 && value_2 == 97;
    if (value_2 != 119 && written_file_2) {
        AT(uint64, malloc_3, 96) = AT(uint64, written_file_2, 96);
        AT(uint64, malloc_3, 112) = AT(uint32, written_file_2, 104);
    }
    if ((uint8)value_10) {
        if ((uint8)grow_stream_buffer((uint64 *)malloc_3, 0x21u)) {
            memcpy_import();
            AT(uint64, malloc_3, 112) = 33;
            value_5 = AT(uint8, malloc_3, 136);
            goto LABEL_33;
        }
    LABEL_35:
        free();
        return 0;
    }
LABEL_33:
    if (value_5 && !(uint8)grow_stream_buffer((uint64 *)malloc_3, AT(uint64, malloc_3, 112) + 1LL))
        goto LABEL_35;
    return malloc_3;
}

// Enlarges a C stream's buffer to hold at least the wanted size.
int64 grow_stream_buffer(uint64 *malloc_2, uint64 arg_1) {
    uint32 value_1;
    uint64 malloc_3, malloc_4;

    LOW8(value_1) = 1;
    if (malloc_2[15] < arg_1) {
        malloc_3 = malloc(2 * arg_1 + 256);
        if (malloc_3) {
            malloc_4 = malloc_3;
            if (malloc_2[14])
                memcpy_import();
            free();
            malloc_2[13] = malloc_4;
            malloc_2[12] = malloc_4;
            malloc_2[15] = 2 * arg_1 + 256;
        } else {
            return 0;
        }
    }
    return value_1;
}

// Reads whole items from a C stream and notes end of file.
uint64 read_from_c_stream(int64 arg_1, uint64 arg_2, uint64 arg_3, int64 c_file_stream) {
    uint64 value_1, value_2, value_3, value_5, value_6, value_7, value_8;
    bool value_4;

    value_1 = 0;
    if (arg_3 && arg_2 && c_file_stream) {
        value_2 = AT(uint64, c_file_stream, 112);
        value_3 = AT(uint64, c_file_stream, 128);
        value_4 = value_2 < value_3;
        value_5 = value_2 - value_3;
        if (value_4)
            value_5 = 0;
        value_6 = value_5 / arg_2;
        value_1 = arg_3;
        if (value_5 / arg_2 < arg_3)
            value_1 = value_5 / arg_2;
        if (value_5 >= arg_2) {
            value_7 = value_1 * arg_2;
            value_8 = value_6;
            memcpy_import();
            value_6 = value_8;
            value_3 = AT(uint64, c_file_stream, 128);
        } else {
            value_7 = value_1 * arg_2;
        }
        if (value_6 < arg_3)
            value_7 = value_5;
        AT(uint64, c_file_stream, 128) = value_3 + value_7;
        AT(uint8, c_file_stream, 139) = value_6 < arg_3 || AT(uint8, c_file_stream, 139) != 0;
    }
    return value_1;
}

// Writes a changed stream buffer back to the file and records errors.
int64 flush_c_stream(int64 arg_1) {
    uint32 value_1;
    int value_2;

    value_1 = 0;
    if (arg_1) {
        value_2 = AT(char, arg_1, 138);
        if (AT(uint8, arg_1, 140)) {
            if ((uint8)value_2 || !write_virtual_file(arg_1, AT(uint64, arg_1, 96), AT(uint64, arg_1, 112))) {
                AT(uint8, arg_1, 138) = 1;
                return (uint32)-1;
            } else {
                AT(uint8, arg_1, 140) = 0;
            }
        } else {
            return (uint32)-value_2;
        }
    }
    return value_1;
}

// Closes a C stream, returning -1 for a null pointer.
int64 close_c_stream_if_set(int64 c_file_stream) {
    if (c_file_stream)
        return close_c_stream(c_file_stream);
    else
        return 0xFFFFFFFFLL;
}

// Flushes a C stream and releases it.
int64 close_c_stream(int64 arg_1) {
    uint32 flush_c_stream_2;

    flush_c_stream_2 = flush_c_stream(arg_1);
    free();
    free();
    return flush_c_stream_2;
}

// Moves a C stream's position from start, current position or end.
int64 seek_c_stream(int64 c_file_stream, int64 arg_1, int arg_2) {
    int64 value_1, value_2;
    int64 *pointer_1;

    if (arg_2 == 1) {
        pointer_1 = (int64 *)(c_file_stream + 128);
        goto LABEL_5;
    }
    if (arg_2 == 2) {
        pointer_1 = (int64 *)(c_file_stream + 112);
    LABEL_5:
        value_1 = *pointer_1;
        goto LABEL_7;
    }
    value_1 = 0;
LABEL_7:
    value_2 = arg_1 + value_1;
    if (value_2 < 0)
        return fail_with_invalid_argument();
    AT(uint64, c_file_stream, 128) = value_2;
    AT(uint8, c_file_stream, 139) = 0;
    return 0;
}

// Sets the error number to invalid argument and returns -1.
int64 fail_with_invalid_argument(void) {
    *(uint32 *)get_errno_location() = 22;
    return 0xFFFFFFFFLL;
}

// Returns a C stream's current position.
int64 tell_c_stream(int64 c_file_stream) {
    return AT(uint64, c_file_stream, 128);
}

// Logs that the game will close and aborts.
void __noreturn abort_game(void) {
    fail_out_of_memory(aAbortTheGameWi);
}

// Probably: one-argument forwarder to an imported C library routine.
int64 forward_to_libc_1a8(int64 arg_1) {
    return import_thunk_libc_1a8();
}

// Returns the lowercase form of an ASCII capital letter.
int64 to_lower_ascii(uint32 arg_1) {
    int64 result;

    result = arg_1 + 32;
    if (arg_1 - 65 >= 0x1A)
        return arg_1;
    return result;
}

// Copies bytes, going backwards when the areas overlap.
uint8 *memcpy(int64 arg_1, int64 arg_2, uint8 *pointer_1, uint8 *pointer_2, uint64 arg_3) {
    uint64 value_1, value_2;
    uint8 *result;
    uint8 *pointer_3;
    uint8 *pointer_4;

    result = pointer_2;
    value_1 = pointer_2 - pointer_1;
    value_2 = arg_3;
    if (value_1 < arg_3) {
        pointer_3 = &pointer_2[arg_3 - 1];
        pointer_4 = &pointer_1[arg_3 - 1];
        while (value_2) {
            *pointer_3-- = *pointer_4--;
            --value_2;
        }
    } else {
        copy_memory(pointer_2, pointer_1, arg_3);
    }
    return result;
}

// Reads one wide character from the console. Careful: this C does not know where the original gets rdi from; the
// ELF uses the exact code.
int64 PC_CALL _getwch() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return read_console_character(value_1);
}

// Pushes one wide character back for the next console read.
int16 _ungetwch(int64 arg_1, int64 arg_2, int64 arg_3, uint16 arg_4) {
    int16 result;

    result = -1;
    if (arg_4 != 0xFFFF && c_runtime_int_1ee650 < 0) {
        c_runtime_int_1ee650 = arg_4;
        return arg_4;
    }
    return result;
}

// Writes one wide character to the console.
int64 PC_CALL _putwch(int64 arg_1) {
    uint32 value_1;
    int16 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = arg_1;
    value_2 = arg_1;
    write_wide_console_text(&value_2, 1);
    return value_1;
}

// Returns the pushed back character or reads one from standard input.
int64 read_console_character(int64 arg_1) {
    int64 value_1, value_4;
    uint32 value_2;
    int64 (*value_3)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_4 = 0;
    value_2 = c_runtime_int_1ee650;
    if (c_runtime_int_1ee650 < 0) {
        value_3 = (int64 (*)(char *, int64, int64, int64))find_builtin_windows_function(aGetstdhandle);
        value_2 = -1;
        if (value_3(aGetstdhandle, value_1, value_4, 4294967286LL))
            wait_without_console_input(0xFFFFFFFF);
    } else {
        c_runtime_int_1ee650 = -1;
    }
    return value_2;
}

// Pushes one byte back for the next console read.
int64 _ungetch(int arg_1) {
    int64 result;

    result = 0xFFFFFFFFLL;
    if (arg_1 >= 0 && c_runtime_int_1ee650 < 0) {
        result = (uint8)arg_1;
        c_runtime_int_1ee650 = (uint8)arg_1;
    }
    return result;
}

// Tells whether a pushed back character is waiting.
int64 _kbhit(void) {
    return c_runtime_int_1ee650 >= 0;
}

// Writes one byte to the console.
int64 _putch(uint8 arg_1) {
    uint8 malloc_2[9];

    malloc_2[0] = arg_1;
    write_console_bytes("HST\x1B", malloc_2, 1);
    return arg_1;
}

extern _UNKNOWN inside_a7115;

// Writes wide text to the console if the length is not zero. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 write_wide_console_text(int64 arg_1, int64 arg_2) {
    if (!arg_2)
        continue_at(inside_a7115);
    return write_wide_console_in_chunks(arg_1, arg_2);
}

// Converts wide text in pieces of 80 characters and writes them to the console.
int64 write_wide_console_in_chunks(int64 arg_1, uint64 arg_2) {
    uint64 value_1, value_2, utf16_to_utf8;
    int64 value_3, result;
    uint8 malloc_2[304];

    value_1 = 0;
    do {
        value_2 = 80;
        if (arg_2 - value_1 < 0x50)
            value_2 = arg_2 - value_1;
        value_3 = arg_1 + 2 * value_1;
        if (arg_2 - value_1 >= 2)
            value_2 -= (*(uint16 *)(value_3 + 2 * value_2 - 2) & 0xFC00) == 55296;
        utf16_to_utf8 = convert_utf16_to_utf8_a7116(value_3, value_2, malloc_2, 0x100u);
        LOW8(result) = write_console_bytes("HST\x1B", malloc_2, utf16_to_utf8);
        value_1 += value_2;
    } while (value_1 < arg_2);
    return result;
}

// Writes a narrow string to the console.
int64 _cputs(int64 malloc_2) {
    int64 value_1;

    if (malloc_2) {
        value_1 = -1;
        while (*(uint8 *)(malloc_2 + value_1++ + 1) != 0)
            ;
        write_console_bytes("HST\x1B", malloc_2, value_1);
        return 0;
    } else {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
}

// Writes a wide string to the console.
int64 _cputws(int64 arg_1) {
    int64 value_1;

    if (arg_1) {
        value_1 = -1;
        while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
            ;
        write_wide_console_text(arg_1, value_1);
        return 0;
    } else {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
}

// Reads a line from the console into a buffer, here returning nothing.
int64 _cgets(int64 arg_1) {
    if (arg_1 && *(char *)arg_1 > 0) {
        read_console_character(arg_1);
        AT(uint16, arg_1, 1) = 0;
    } else {
        set_errno_value(22);
    }
    return 0;
}

// Reads a wide line from the console, here returning nothing.
int64 _cgetws(int64 arg_1) {
    if (arg_1 && *(uint16 *)arg_1) {
        read_console_character(arg_1);
        AT(uint32, arg_1, 2) = 0;
    } else {
        set_errno_value(22);
    }
    return 0;
}

// Checks the arguments of a secure console line read.
int64 _cgets_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 && arg_2 && arg_3)
        return return_empty_console_line((uint8 *)arg_1, arg_2, (uint64 *)arg_3);
    else
        return set_errno_value(22);
}

// Returns an empty narrow console line.
int64 return_empty_console_line(uint8 *pointer_1, int64 arg_1, uint64 *pointer_2) {
    *pointer_1 = 0;
    *pointer_2 = 0;
    read_console_character(pointer_1);
    return 0;
}

// Checks the arguments of a secure wide console line read.
int64 _cgetws_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 && arg_2 && arg_3)
        return return_empty_wide_console_line((uint16 *)arg_1, arg_2, (uint64 *)arg_3);
    else
        return set_errno_value(22);
}

// Returns an empty wide console line.
int64 return_empty_wide_console_line(uint16 *pointer_1, int64 arg_1, uint64 *pointer_2) {
    *pointer_1 = 0;
    *pointer_2 = 0;
    read_console_character(pointer_1);
    return 0;
}

// Reads one character from the console. Careful: this C does not know where the original gets rdi from; the ELF
// uses the exact code.
int64 _getch(void) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return read_console_character(value_1);
}

// Formats narrow text and writes it to the console.
int64 _cprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 malloc_2, malloc_3;
    uint64 value_1, utf16_to_utf8;
    uint8 malloc_4[256];
    uint8 *pointer_1;

    if (!arg_2) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    pointer_1 = malloc_4;
    value_1 = 256;
    utf16_to_utf8 = 0;
    format_printf_narrow(&pointer_1, (uint8 *)arg_2, (double *)arg_4, arg_1);
    if (utf16_to_utf8 > value_1) {
        malloc_2 = malloc_a8935(utf16_to_utf8);
        if (malloc_2) {
            malloc_3 = malloc_2;
            pointer_1 = (uint8 *)malloc_2;
            value_1 = utf16_to_utf8;
            utf16_to_utf8 = 0;
            format_printf_narrow(&pointer_1, (uint8 *)arg_2, (double *)arg_4, arg_1);
            write_console_bytes("HST\x1B", malloc_3, utf16_to_utf8);
            free_a8957(malloc_3);
            return (uint32)utf16_to_utf8;
        }
        return 0xFFFFFFFFLL;
    }
    write_console_bytes("HST\x1B", malloc_4, utf16_to_utf8);
    return (uint32)utf16_to_utf8;
}

// Formats wide text and writes it to the console.
int64 _cwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 malloc_2, malloc_3;
    uint64 value_1, value_2;
    uint8 buffer_1[512];
    uint8 *pointer_1;

    if (!arg_2) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    pointer_1 = buffer_1;
    value_1 = 256;
    value_2 = 0;
    format_printf_wide(&pointer_1, (uint16 *)arg_2, (double *)arg_4, arg_1);
    if (value_2 > value_1) {
        malloc_2 = malloc_a8935(2 * value_2);
        if (malloc_2) {
            malloc_3 = malloc_2;
            pointer_1 = (uint8 *)malloc_2;
            value_1 = value_2;
            value_2 = 0;
            format_printf_wide(&pointer_1, (uint16 *)arg_2, (double *)arg_4, arg_1);
            write_wide_console_text(malloc_3, value_2);
            free_a8957(malloc_3);
            return (uint32)value_2;
        }
        return 0xFFFFFFFFLL;
    }
    write_wide_console_text(buffer_1, value_2);
    return (uint32)value_2;
}

// Stores an error number for the thread and calls the handler for invalid arguments.
int64 set_errno_value(int64 arg_1) {
    c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = arg_1;
    if ((uint32)arg_1 == 22)
        call_invalid_parameter_handler(0, 0, 0, 0, 0);
    return (uint32)arg_1;
}

// Returns the pointer to the thread's C runtime data, which starts with errno.
char *_errno(void) {
    return (char *)&c_runtime_data_3c00c0 + 592 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
}

// Calls the thread or global invalid parameter handler without recursion.
char call_invalid_parameter_handler(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5) {
    int64 *pointer_1;
    void (*value_1)(int64, int64, int64, int64, int64, uint64);

    if (*(uint64 *)&c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 44])
        pointer_1 = (int64 *)&c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 44];
    else
        pointer_1 = &c_runtime_long_3c00b8;
    value_1 = (void (*)(int64, int64, int64, int64, int64, uint64))*pointer_1;
    if (!*pointer_1 || LOW8(c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 46]))
        return 0;
    LOW8(c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 46]) = 1;
    value_1(arg_1, arg_2, arg_2, arg_1, arg_3, arg_4);
    LOW8(c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 46]) = 0;
    return 1;
}

// Probably: passes straight to a low level runtime routine.
int64 forward_to_memory_routine(int64 arg_1) {
    return memset();
}

// Finds a C runtime function by stripping or rebuilding variants of its name.
int64 resolve_runtime_name_variant(int64 arg_1) {
    int64 strlen_2, result, value_1, strlen_3;
    char value_2;
    int value_3;
    uint16 value_4;
    uint8 *strrchr_2;
    char *text_1;
    char ***math_export_table;
    char ***math_export_table_2;
    int *pointer_1;
    char ***math_export_table_3;
    char ***complex_export_table;
    uint8 buffer_1[143];

    strlen_2 = strlen();
    if ((uint64)(strlen_2 - 120) < 0xFFFFFFFFFFFFFF8CLL)
        return 0;
    strlen_3 = strlen_2;
    copy_string_bounded_import();
    strrchr_2 = (uint8 *)strrchr();
    if (strrchr_2 && (uint8)value_3 == 95) {
        if ((!(uint32)strcmp() || !(uint32)strcmp()) && !import_thunk_libc_1b8() && !import_thunk_libc_1b8()) {
            *strrchr_2 = 0;
            result = find_builtin_windows_function(&value_3);
            if (result)
                return result;
            text_1 = (char *)&value_3 + 1;
            return find_builtin_windows_function(text_1);
        }
    } else if ((uint8)value_3 == 63) {
        value_1 = 1;
        while (1) {
            strlen();
            if (!(uint32)strncmp())
                break;
            value_1 += 2;
            if (value_1 == 19)
                goto LABEL_15;
        }
        text_1 = c_runtime_pointer_1ee910[value_1];
        return find_builtin_windows_function(text_1);
    }
LABEL_15:
    if (value_3 == 1935830367) {
        measure_text_length_import();
        math_export_table = get_math_export_table();
        result = find_name_in_export_table(math_export_table, buffer_1);
        if (result)
            return result;
        math_export_table_2 = get_math_export_table();
        pointer_1 = (int *)&value_2;
        goto LABEL_18;
    }
    if (!(value_3 ^ 0x6D73695F | value_4 ^ 0x6262) || !(value_3 ^ 0x6D73695F | value_4 ^ 0x6362)) {
        measure_text_length_import();
        math_export_table_3 = get_math_export_table();
        pointer_1 = (int *)&value_2;
        return find_name_in_export_table(math_export_table_3, pointer_1);
    }
    if (*((uint8 *)&value_3 + strlen_3 - 1) != 108)
        return 0;
    buffer_1[strlen_3 + 142] = 0;
    complex_export_table = get_complex_export_table();
    result = find_name_in_export_table(complex_export_table, &value_3);
    if (!result) {
        math_export_table_2 = get_string_export_table();
        pointer_1 = &value_3;
    LABEL_18:
        math_export_table_3 = math_export_table_2;
        return find_name_in_export_table(math_export_table_3, pointer_1);
    }
    return result;
}

// Translates the Windows error into errno and returns minus one.
int64 set_errno_from_last_error() {
    int value_1, value_2;

    value_1 = *(uint32 *)(get_current_thread_block() + 7820);
    HIGH32(c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)]) = value_1;
    value_2 = 2;
    if (value_1 > 17) {
        if (value_1 > 144) {
            if (value_1 == 145) {
                value_2 = 41;
                goto LABEL_14;
            }
            if (value_1 != 183)
                goto LABEL_7;
        } else {
            if (value_1 == 18)
                goto LABEL_14;
            if (value_1 != 80) {
            LABEL_7:
                value_2 = 22;
                goto LABEL_14;
            }
        }
        value_2 = 17;
        goto LABEL_14;
    }
    switch (value_1) {
    case 2:
    case 3:
        break;
    case 5:
        value_2 = 13;
        break;
    case 6:
        value_2 = 9;
        break;
    case 8:
        value_2 = 12;
        break;
    default:
        goto LABEL_7;
    }
LABEL_14:
    LOW32(c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)]) = value_2;
    return 0xFFFFFFFFLL;
}

// Allocates memory with 16 byte alignment.
int64 malloc_a8935(int64 utf16_to_utf8) {
    return _aligned_offset_malloc_core(utf16_to_utf8, 0x10u, 0);
}

// Resizes a block with 16 byte alignment.
int64 realloc(int64 arg_1, int64 arg_2) {
    return _aligned_offset_realloc_core(arg_1, arg_2, 16, 0);
}

// Frees a block if the pointer is not null.
int64 free_a8957(int64 malloc_2) {
    int64 result;

    if (malloc_2)
        return free();
    return result;
}

// Probably: routine that returns zero.
int64 return_zero_heap_status(void) {
    snprintf_import();
    return 0;
}

// Runs the time formatter into a limited buffer and reports overflow.
int64 format_time_into_buffer(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, result, value_3;
    bool value_2;
    char value_4;
    int64 buffer_1[2];

    if (!arg_1 || !arg_2 || !arg_3 || !arg_4) {
        set_errno_value(22);
        return 0;
    }
    buffer_1[0] = arg_1;
    buffer_1[1] = arg_2 - 1;
    value_1 = 0;
    value_3 = 0;
    value_4 = 1;
    expand_time_format(buffer_1, (uint8 *)arg_3, (int *)arg_4);
    value_2 = value_4 == 0;
    result = value_3;
    if (value_4)
        value_1 = value_3;
    AT(uint8, arg_1, value_1) = 0;
    if (value_2) {
        c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 34;
        return 0;
    }
    return result;
}

extern _UNKNOWN arg_1;

// Expands strftime format specifiers from a time record.
char expand_time_format(int64 *pointer_1, uint8 *pointer_2, int *pointer_3) {
    int value_1, value_5;
    uint64 value_2, value_6, value_9, value_13, value_17, value_21, value_23, value_26, value_30, value_32, value_36, value_40, value_44,
        value_48;
    uint64 value_50, value_53, value_55, value_58, value_60, value_62, value_66, value_70, value_74, value_78, value_80, value_83, value_87,
        value_91;
    uint64 value_95, value_99, value_103, value_107, value_111, value_115;
    int64 value_3, value_4, value_8, value_10, value_12, value_14, value_16, value_18, j, value_22, value_24, i, value_27, value_29;
    int64 value_31, value_33, value_35, value_37, value_39, value_41, value_43, value_45, value_47, value_49, value_52, value_54, value_57,
        value_59;
    int64 value_61, value_63, value_65, value_67, value_69, value_71, value_73, value_75, value_77, value_79, value_82, value_84, value_86,
        value_88;
    int64 value_90, value_92, value_94, value_96, value_98, value_100, value_102, value_104, value_106, value_108, value_110, value_112,
        value_114, value_116;
    char value_7, value_11, value_15, value_20, value_25, value_28, value_34, value_38, value_42, value_46, value_51, value_56, value_64,
        value_68;
    char value_72, value_76, value_81, value_85, value_89, value_93, value_97, value_101, value_105, value_109, value_113, value_117;
    bool value_19;
    uint8 *pointer_4;
    uint8 *pointer_5;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    uint8 buffer_1[40];

    while (1) {
        value_1 = *pointer_2;
        if (value_1 == 37) {
            LOW8(value_1) = pointer_2[1];
            pointer_4 = &pointer_2[((uint8)value_1 == 35) + 1];
            value_4 = (*pointer_4 == 69) | (uint8)(*pointer_4 == 79);
            value_5 = pointer_4[value_4];
            pointer_5 = &pointer_4[value_4];
            switch (value_5) {
            case '%':
                value_60 = pointer_1[2];
                if (value_60 >= pointer_1[1])
                    goto LABEL_164;
                value_61 = *pointer_1;
                pointer_1[2] = value_60 + 1;
                AT(uint8, value_61, value_60) = 37;
                goto LABEL_9;
            case 'A':
                value_55 = (uint32)pointer_3[6];
                if (value_55 > 6)
                    goto LABEL_164;
                text_6 = c_runtime_pointer_1ee9b0[value_55];
                value_56 = *text_6;
                if (*text_6) {
                    value_57 = -98;
                    do {
                        value_58 = pointer_1[2];
                        if (value_58 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_59 = *pointer_1;
                            pointer_1[2] = value_58 + 1;
                            AT(uint8, value_59, value_58) = value_56;
                        }
                        value_56 = text_6[value_57 + 99];
                        if (!value_56)
                            break;
                        value_19 = value_57++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'B':
                value_50 = (uint32)pointer_3[4];
                if (value_50 > 0xB)
                    goto LABEL_164;
                text_5 = c_runtime_pointer_1ee9f0[value_50];
                value_51 = *text_5;
                if (*text_5) {
                    value_52 = -98;
                    do {
                        value_53 = pointer_1[2];
                        if (value_53 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_54 = *pointer_1;
                            pointer_1[2] = value_53 + 1;
                            AT(uint8, value_54, value_53) = value_51;
                        }
                        value_51 = text_5[value_52 + 99];
                        if (!value_51)
                            break;
                        value_19 = value_52++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'C':
                measure_text_length_import();
                value_68 = value_117;
                if (value_117) {
                    value_69 = -23;
                    do {
                        value_70 = pointer_1[2];
                        if (value_70 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_71 = *pointer_1;
                            pointer_1[2] = value_70 + 1;
                            AT(uint8, value_71, value_70) = value_68;
                        }
                        value_68 = buffer_1[value_69];
                        if (!value_68)
                            break;
                        value_19 = value_69++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'D':
                text_1 = aMDY;
                goto LABEL_199;
            case 'F':
                text_1 = aYMD;
                goto LABEL_199;
            case 'G':
                measure_text_length_import();
                value_46 = value_117;
                if (value_117) {
                    value_47 = -23;
                    do {
                        value_48 = pointer_1[2];
                        if (value_48 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_49 = *pointer_1;
                            pointer_1[2] = value_48 + 1;
                            AT(uint8, value_49, value_48) = value_46;
                        }
                        value_46 = buffer_1[value_47];
                        if (!value_46)
                            break;
                        value_19 = value_47++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'H':
                measure_text_length_import();
                value_85 = value_117;
                if (value_117) {
                    value_86 = -23;
                    do {
                        value_87 = pointer_1[2];
                        if (value_87 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_88 = *pointer_1;
                            pointer_1[2] = value_87 + 1;
                            AT(uint8, value_88, value_87) = value_85;
                        }
                        value_85 = buffer_1[value_86];
                        if (!value_85)
                            break;
                        value_19 = value_86++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'I':
                measure_text_length_import();
                value_34 = value_117;
                if (value_117) {
                    value_35 = -23;
                    do {
                        value_36 = pointer_1[2];
                        if (value_36 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_37 = *pointer_1;
                            pointer_1[2] = value_36 + 1;
                            AT(uint8, value_37, value_36) = value_34;
                        }
                        value_34 = buffer_1[value_35];
                        if (!value_34)
                            break;
                        value_19 = value_35++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'M':
                measure_text_length_import();
                value_72 = value_117;
                if (value_117) {
                    value_73 = -23;
                    do {
                        value_74 = pointer_1[2];
                        if (value_74 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_75 = *pointer_1;
                            pointer_1[2] = value_74 + 1;
                            AT(uint8, value_75, value_74) = value_72;
                        }
                        value_72 = buffer_1[value_73];
                        if (!value_72)
                            break;
                        value_19 = value_73++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'R':
                text_1 = aHM;
                goto LABEL_199;
            case 'S':
                measure_text_length_import();
                value_42 = value_117;
                if (value_117) {
                    value_43 = -23;
                    do {
                        value_44 = pointer_1[2];
                        if (value_44 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_45 = *pointer_1;
                            pointer_1[2] = value_44 + 1;
                            AT(uint8, value_45, value_44) = value_42;
                        }
                        value_42 = buffer_1[value_43];
                        if (!value_42)
                            break;
                        value_19 = value_43++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'T':
            case 'X':
                text_1 = aHMS;
                goto LABEL_199;
            case 'U':
                measure_text_length_import();
                value_89 = value_117;
                if (value_117) {
                    value_90 = -23;
                    do {
                        value_91 = pointer_1[2];
                        if (value_91 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_92 = *pointer_1;
                            pointer_1[2] = value_91 + 1;
                            AT(uint8, value_92, value_91) = value_89;
                        }
                        value_89 = buffer_1[value_90];
                        if (!value_89)
                            break;
                        value_19 = value_90++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'V':
                measure_text_length_import();
                value_76 = value_117;
                if (value_117) {
                    value_77 = -23;
                    do {
                        value_78 = pointer_1[2];
                        if (value_78 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_79 = *pointer_1;
                            pointer_1[2] = value_78 + 1;
                            AT(uint8, value_79, value_78) = value_76;
                        }
                        value_76 = buffer_1[value_77];
                        if (!value_76)
                            break;
                        value_19 = value_77++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'W':
                measure_text_length_import();
                value_97 = value_117;
                if (value_117) {
                    value_98 = -23;
                    do {
                        value_99 = pointer_1[2];
                        if (value_99 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_100 = *pointer_1;
                            pointer_1[2] = value_99 + 1;
                            AT(uint8, value_100, value_99) = value_97;
                        }
                        value_97 = buffer_1[value_98];
                        if (!value_97)
                            break;
                        value_19 = value_98++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'Y':
                measure_text_length_import();
                value_64 = value_117;
                if (value_117) {
                    value_65 = -23;
                    do {
                        value_66 = pointer_1[2];
                        if (value_66 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_67 = *pointer_1;
                            pointer_1[2] = value_66 + 1;
                            AT(uint8, value_67, value_66) = value_64;
                        }
                        value_64 = buffer_1[value_65];
                        if (!value_64)
                            break;
                        value_19 = value_65++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'Z':
                value_25 = 85;
                for (i = 1; i != 4; ++i) {
                    value_26 = pointer_1[2];
                    if (value_26 >= pointer_1[1]) {
                        *((uint8 *)pointer_1 + 24) = 0;
                    } else {
                        value_27 = *pointer_1;
                        pointer_1[2] = value_26 + 1;
                        AT(uint8, value_27, value_26) = value_25;
                    }
                    value_25 = aUtc[i];
                }
                goto LABEL_9;
            case 'a':
                value_80 = (uint32)pointer_3[6];
                if (value_80 > 6)
                    goto LABEL_164;
                text_7 = c_runtime_pointer_1ee9b0[value_80];
                value_81 = *text_7;
                if (*text_7) {
                    value_82 = 0;
                    do {
                        value_83 = pointer_1[2];
                        if (value_83 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_84 = *pointer_1;
                            pointer_1[2] = value_83 + 1;
                            AT(uint8, value_84, value_83) = value_81;
                        }
                        value_81 = text_7[value_82 + 1];
                        if (!value_81)
                            break;
                        value_19 = value_82++ == 2;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'b':
            case 'h':
                value_6 = (uint32)pointer_3[4];
                if (value_6 > 0xB)
                    goto LABEL_164;
                text_2 = c_runtime_pointer_1ee9f0[value_6];
                value_7 = *text_2;
                if (*text_2) {
                    value_8 = 0;
                    do {
                        value_9 = pointer_1[2];
                        if (value_9 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_10 = *pointer_1;
                            pointer_1[2] = value_9 + 1;
                            AT(uint8, value_10, value_9) = value_7;
                        }
                        value_7 = text_2[value_8 + 1];
                        if (!value_7)
                            break;
                        value_19 = value_8++ == 2;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'c':
                value_19 = (uint8)value_1 == 35;
                text_4 = aABDYHMS;
                text_1 = aABEHMSY;
                goto LABEL_152;
            case 'd':
                measure_text_length_import();
                value_93 = value_117;
                if (value_117) {
                    value_94 = -23;
                    do {
                        value_95 = pointer_1[2];
                        if (value_95 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_96 = *pointer_1;
                            pointer_1[2] = value_95 + 1;
                            AT(uint8, value_96, value_95) = value_93;
                        }
                        value_93 = buffer_1[value_94];
                        if (!value_93)
                            break;
                        value_19 = value_94++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'e':
                if (pointer_3[3] <= 9) {
                    value_23 = pointer_1[2];
                    if (value_23 >= pointer_1[1]) {
                        *((uint8 *)pointer_1 + 24) = 0;
                    } else {
                        value_24 = *pointer_1;
                        pointer_1[2] = value_23 + 1;
                        AT(uint8, value_24, value_23) = 32;
                    }
                }
                measure_text_length_import();
                value_113 = value_117;
                if (value_117) {
                    value_114 = -23;
                    do {
                        value_115 = pointer_1[2];
                        if (value_115 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_116 = *pointer_1;
                            pointer_1[2] = value_115 + 1;
                            AT(uint8, value_116, value_115) = value_113;
                        }
                        value_113 = buffer_1[value_114];
                        if (!value_113)
                            break;
                        value_19 = value_114++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'g':
                measure_text_length_import();
                value_28 = value_117;
                if (value_117) {
                    value_29 = -23;
                    do {
                        value_30 = pointer_1[2];
                        if (value_30 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_31 = *pointer_1;
                            pointer_1[2] = value_30 + 1;
                            AT(uint8, value_31, value_30) = value_28;
                        }
                        value_28 = buffer_1[value_29];
                        if (!value_28)
                            break;
                        value_19 = value_29++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'j':
                measure_text_length_import();
                value_38 = value_117;
                if (value_117) {
                    value_39 = -23;
                    do {
                        value_40 = pointer_1[2];
                        if (value_40 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_41 = *pointer_1;
                            pointer_1[2] = value_40 + 1;
                            AT(uint8, value_41, value_40) = value_38;
                        }
                        value_38 = buffer_1[value_39];
                        if (!value_38)
                            break;
                        value_19 = value_39++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'm':
                measure_text_length_import();
                value_101 = value_117;
                if (value_117) {
                    value_102 = -23;
                    do {
                        value_103 = pointer_1[2];
                        if (value_103 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_104 = *pointer_1;
                            pointer_1[2] = value_103 + 1;
                            AT(uint8, value_104, value_103) = value_101;
                        }
                        value_101 = buffer_1[value_102];
                        if (!value_101)
                            break;
                        value_19 = value_102++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'n':
                value_32 = pointer_1[2];
                if (value_32 >= pointer_1[1])
                    goto LABEL_164;
                value_33 = *pointer_1;
                pointer_1[2] = value_32 + 1;
                AT(uint8, value_33, value_32) = 10;
                goto LABEL_9;
            case 'p':
                text_3 = aPm;
                if (pointer_3[2] < 12)
                    text_3 = aAm;
                value_15 = *text_3;
                if (*text_3) {
                    value_16 = 0;
                    do {
                        value_17 = pointer_1[2];
                        if (value_17 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_18 = *pointer_1;
                            pointer_1[2] = value_17 + 1;
                            AT(uint8, value_18, value_17) = value_15;
                        }
                        value_15 = text_3[value_16 + 1];
                        if (!value_15)
                            break;
                        value_19 = value_16++ == 1;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'r':
                text_1 = aIMSP;
                goto LABEL_199;
            case 't':
                value_62 = pointer_1[2];
                if (value_62 >= pointer_1[1]) {
                LABEL_164:
                    *((uint8 *)pointer_1 + 24) = 0;
                } else {
                    value_63 = *pointer_1;
                    pointer_1[2] = value_62 + 1;
                    AT(uint8, value_63, value_62) = 9;
                }
                goto LABEL_9;
            case 'u':
                measure_text_length_import();
                value_109 = value_117;
                if (value_117) {
                    value_110 = -23;
                    do {
                        value_111 = pointer_1[2];
                        if (value_111 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_112 = *pointer_1;
                            pointer_1[2] = value_111 + 1;
                            AT(uint8, value_112, value_111) = value_109;
                        }
                        value_109 = buffer_1[value_110];
                        if (!value_109)
                            break;
                        value_19 = value_110++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'w':
                measure_text_length_import();
                value_105 = value_117;
                if (value_117) {
                    value_106 = -23;
                    do {
                        value_107 = pointer_1[2];
                        if (value_107 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_108 = *pointer_1;
                            pointer_1[2] = value_107 + 1;
                            AT(uint8, value_108, value_107) = value_105;
                        }
                        value_105 = buffer_1[value_106];
                        if (!value_105)
                            break;
                        value_19 = value_106++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'x':
                value_19 = (uint8)value_1 == 35;
                text_4 = aABDY;
                text_1 = aMDY;
            LABEL_152:
                if (value_19)
                    text_1 = text_4;
            LABEL_199:
                expand_time_format(pointer_1, (uint8 *)text_1, pointer_3);
                goto LABEL_9;
            case 'y':
                measure_text_length_import();
                value_11 = value_117;
                if (value_117) {
                    value_12 = -23;
                    do {
                        value_13 = pointer_1[2];
                        if (value_13 >= pointer_1[1]) {
                            *((uint8 *)pointer_1 + 24) = 0;
                        } else {
                            value_14 = *pointer_1;
                            pointer_1[2] = value_13 + 1;
                            AT(uint8, value_14, value_13) = value_11;
                        }
                        value_11 = buffer_1[value_12];
                        if (!value_11)
                            break;
                        value_19 = value_12++ == 0;
                    } while (!value_19);
                }
                goto LABEL_9;
            case 'z':
                value_20 = 43;
                for (j = 1; j != 6; ++j) {
                    value_21 = pointer_1[2];
                    if (value_21 >= pointer_1[1]) {
                        *((uint8 *)pointer_1 + 24) = 0;
                    } else {
                        value_22 = *pointer_1;
                        pointer_1[2] = value_21 + 1;
                        AT(uint8, value_22, value_21) = value_20;
                    }
                    value_20 = (&arg_1)[j];
                }
                goto LABEL_9;
            default:
                *((uint8 *)pointer_1 + 24) = 0;
                return value_1;
            }
        }
        if (!*pointer_2)
            return value_1;
        value_2 = pointer_1[2];
        if (value_2 >= pointer_1[1]) {
            *((uint8 *)pointer_1 + 24) = 0;
        } else {
            value_3 = *pointer_1;
            pointer_1[2] = value_2 + 1;
            AT(uint8, value_3, value_2) = value_1;
        }
        pointer_5 = pointer_2;
    LABEL_9:
        pointer_2 = pointer_5 + 1;
    }
}

// Returns a table of names used by the function lookup.
char ***get_crt_print_export_table(void) {
    return &c_runtime_pointer_1ee9a0;
}

// Probably: returns one pointer field from the thread's runtime data.
int64 get_thread_crt_pointer(int64 arg_1) {
    return c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 22];
}

// Allocates an aligned block with a size header and calls the new handler on failure.
int64 _aligned_offset_malloc_core(uint64 arg_1, uint64 arg_2, int64 arg_3) {
    uint64 value_1, value_2, value_3, malloc_2;
    int64 value_4, value_5;

    if (((arg_2 - 1) & arg_2) != 0) {
        set_errno_value(22);
    } else {
        value_1 = arg_1;
        value_2 = 16;
        if (arg_2 >= 0x11)
            value_2 = arg_2;
        value_5 = value_2 + arg_3 + 16;
        value_3 = arg_1 + value_2 + arg_3 + 16;
        while (1) {
            if (~value_5 >= value_1) {
                arg_1 = value_3;
                malloc_2 = malloc(value_3);
            } else {
                malloc_2 = 0;
            }
            if (malloc_2 || !c_runtime_int_3c4ac0)
                break;
            if (!c_runtime_long_3c4ac8 || !(uint32)((long (*)())c_runtime_long_3c4ac8)(arg_1, arg_2, arg_3, value_1))
                goto LABEL_16;
        }
        if (malloc_2) {
            value_4 = ((malloc_2 + value_5 - 1) & -(int64)value_2) - arg_3;
            *(uint64 *)(value_4 - 16) = value_1;
            *(uint64 *)(value_4 - 8) = malloc_2;
            return value_4;
        }
    LABEL_16:
        c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 12;
    }
    return 0;
}

// Calls the installed new handler if there is one. Careful: this C does not know where the original gets rdi
// from; the ELF uses the exact code.
int64 call_new_handler(void) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    return c_runtime_long_3c4ac8 && invoke_new_handler_function(value_2, value_3, value_1);
}

// Calls a handler and reports whether it returned non-zero.
int64 invoke_new_handler_function(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 (*value_1)(int64, int64, int64, int64);

    return value_1(arg_1, arg_2, arg_3, arg_1) != 0;
}

// Allocates, moves or frees an aligned block to resize it.
int64 _aligned_offset_realloc_core(int64 arg_1, uint64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    if (!arg_1)
        return _aligned_offset_malloc_core(arg_2, arg_3, arg_4);
    if (!arg_2) {
        free();
        return 0;
    }
    value_1 = _aligned_offset_malloc_core(arg_2, arg_3, arg_4);
    if (!value_1)
        return 0;
    value_2 = value_1;
    memcpy_import();
    free();
    return value_2;
}

// Calls every initializer in a function table.
void *_initterm(int64 (**pointer_1)(int64 (**)(void), uint64), uint64 arg_1) {
    int64 (*result)(int64 (**)(void), uint64);

    do {
        result = *pointer_1;
        if (*pointer_1)
            result = (int64 (*)(int64 (**)(void), uint64))result((int64(**)(void))pointer_1, arg_1);
        ++pointer_1;
    } while ((uint64)pointer_1 < arg_1);
    return result;
}

// Calls initializers until one returns an error.
int64 _initterm_e(int64 (**arg_1)(void), uint64 arg_2) {
    uint32 value_1, value_2;

    value_1 = 0;
    while ((uint64)arg_1 < arg_2) {
        if (*arg_1) {
            value_2 = (*arg_1)();
            if (value_2)
                return value_2;
        }
        ++arg_1;
    }
    return value_1;
}

// Clears an empty exit function table.
int64 _initialize_onexit_table(int64 arg_1) {
    int64 result;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    result = 0;
    if (*(uint64 *)arg_1 == AT(uint64, arg_1, 16)) {
        *(uint128 *)arg_1 = 0;
        AT(uint64, arg_1, 16) = 0;
    }
    return result;
}

// Appends a function to an exit table, growing it with realloc.
int64 _register_onexit_function(int64 *pointer_1, int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_5;
    int64 *pointer_2;
    char *text_1;
    int64 (*value_4)(char *, int64, int64, int64);

    value_1 = -1;
    if (pointer_1) {
        pointer_2 = (int64 *)pointer_1[1];
        if (pointer_2 != (int64 *)pointer_1[2]) {
        LABEL_7:
            pointer_1[1] = (int64)(pointer_2 + 1);
            *pointer_2 = arg_1;
            return 0;
        }
        value_2 = ((int64)pointer_2 - *pointer_1) >> 2;
        text_1 = (char *)pointer_2 - *pointer_1;
        value_3 = 32;
        if (text_1)
            value_3 = value_2;
        value_4 = (int64 (*)(char *, int64, int64, int64))find_builtin_windows_function(aRealloc);
        value_5 = value_4(aRealloc, arg_1, 8 * value_3, *pointer_1);
        if (value_5) {
            pointer_2 = (int64 *)&text_1[value_5];
            *pointer_1 = value_5;
            pointer_1[2] = value_5 + 8 * value_3;
            goto LABEL_7;
        }
    }
    return value_1;
}

extern _UNKNOWN inside_aa3db;

// Runs an exit function table if one is given. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 _execute_onexit_table(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_aa3db);
    return run_exit_functions_backwards((int64 *)arg_1);
}

// Calls the registered exit functions in reverse order and frees the table.
int64 run_exit_functions_backwards(int64 *pointer_1) {
    int64 value_1, value_2, value_3;
    void (*value_4)(void);

    value_1 = *pointer_1;
    value_2 = pointer_1[1];
    if (value_2 == *pointer_1) {
        value_1 = pointer_1[1];
    } else {
        do {
            value_3 = value_2 - 8;
            pointer_1[1] = value_2 - 8;
            value_4 = *(void (**)(void))(value_2 - 8);
            if (value_4) {
                value_4();
                value_1 = *pointer_1;
                value_3 = pointer_1[1];
            }
            value_2 = value_3;
        } while (value_3 != value_1);
    }
    if (value_1)
        free();
    *(uint128 *)pointer_1 = 0;
    pointer_1[2] = 0;
    return 0;
}

// Registers a function to run at exit.
int64 atexit(int64 arg_1) {
    return _register_onexit_function(c_runtime_data_3c4ad8, arg_1);
}

// Registers a function to run at quick exit.
int64 at_quick_exit(int64 arg_1) {
    return _register_onexit_function(c_runtime_data_3c4af0, arg_1);
}

// Registers an exit function and returns it on success.
int64 _onexit(int64 arg_1) {
    int value_1;
    int64 value_2;

    value_1 = _register_onexit_function(c_runtime_data_3c4ad8, arg_1);
    value_2 = 0;
    if (!value_1)
        return arg_1;
    return value_2;
}

// Appends a function to a module's own exit table.
int64 __dllonexit(int64 arg_1, int64 *pointer_1, uint64 *pointer_2) {
    int64 value_1, value_2, value_4, value_6;
    int64 (*value_3)(char *, int64 *, int64, int64);
    int64 (*value_5)(char *, int64 *, int64, int64);
    int64 *pointer_3;

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    value_1 = arg_1;
    value_2 = *pointer_2 - *pointer_1;
    value_3 = (int64 (*)(char *, int64 *, int64, int64))find_builtin_windows_function(aMsize);
    if ((value_2 >> 3) + 1 <= (uint64)value_3(aMsize, pointer_1, value_4, *pointer_1) >> 3) {
        pointer_3 = (int64 *)*pointer_2;
    } else {
        value_5 = (int64 (*)(char *, int64 *, int64, int64))find_builtin_windows_function(aRealloc);
        value_6 = value_5(aRealloc, pointer_1, value_2 + 256, *pointer_1);
        if (!value_6)
            return 0;
        *pointer_1 = value_6;
        pointer_3 = (int64 *)(value_6 + value_2);
    }
    *pointer_2 = pointer_3 + 1;
    *pointer_3 = arg_1;
    return value_1;
}

// Probably: startup routine that returns zero.
int64 return_zero_at_startup(void) {
    return 0;
}

// Runs the exit functions without ending the process.
int64 _cexit(void) {
    return _execute_onexit_table(&c_runtime_data_3c4ad8);
}

// Probably: returns the constant 2.
int64 return_application_type(void) {
    return 2;
}

// Runs the exit functions and ends the process.
int64 exit(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    _execute_onexit_table(&c_runtime_data_3c4ad8);
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aExitprocess);
    return value_1(aExitprocess, arg_2, value_2, arg_1);
}

// Ends the process at once.
int64 _exit(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aExitprocess);
    return value_1(aExitprocess, arg_2, value_2, arg_1);
}

// Runs the quick exit functions and ends the process.
int64 quick_exit(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    _execute_onexit_table(&c_runtime_data_3c4af0);
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aExitprocess);
    return value_1(aExitprocess, arg_2, value_2, arg_1);
}

// Raises the abort signal and stops the mod.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/c_runtime.s.
void __noreturn abort(void) {
    if ((uint64)c_runtime_long_3c4b40 >= 2)
        raise(&byte_11[5]);
    stop_game_for_mod_failure((int)aAbort);
}
#endif

// Calls the handler of a signal or ends the process.
int64 raise(char *text_1) {
    int64 value_1, value_3, value_8;
    uint32 value_2, value_5;
    bool value_4;
    char *text_2;
    void (*value_6)(char *, bool, int64, uint64);
    void (*value_7)(char *, bool, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    value_2 = (uint32)text_1;
    text_2 = (char *)&c_runtime_data_3c4b10;
    value_3 = 0;
    while (1) {
        LOW8(value_1) = (uint32)text_1 == 6;
        value_4 = value_3 == 6;
        if (value_3 == 6 && (uint32)text_1 == 6)
            break;
        value_1 = c_runtime_data_1bba14[value_3];
        if ((uint32)value_1 == (uint32)text_1)
            break;
        ++value_3;
        text_2 += 8;
        if (value_3 == 7) {
            set_errno_value(22);
            return (uint32)-1;
        }
    }
    value_6 = *(void (**)(char *, bool, int64, uint64))text_2;
    value_5 = 0;
    if (*(uint64 *)text_2 != 1) {
        if (!value_6) {
            text_1 = aExitprocess;
            value_7 = (void (*)(char *, bool, int64, int64))find_builtin_windows_function(aExitprocess);
            value_7(aExitprocess, value_4, value_8, 3);
        }
        *(uint64 *)text_2 = 0;
        value_6(text_1, value_4, value_1, value_2);
    }
    return value_5;
}

// Calls the invalid parameter handler or logs the wrong argument.
int64 _invalid_parameter_noinfo(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 result;

    LOW8(result) = call_invalid_parameter_handler(0, 0, 0, 0, 0);
    if (!(uint8)result)
        return write_log_line_cc1cc(aAWrongArgument);
    return result;
}

// Passes the details to the invalid parameter handler or logs them.
int64 _invalid_parameter(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 result;

    LOW8(result) = call_invalid_parameter_handler(arg_1, arg_2, arg_3, arg_4, arg_5);
    if (!(uint8)result)
        return write_log_line_cc1cc(aAWrongArgument);
    return result;
}

// Reports a wrong argument and does not return.
void __noreturn _invalid_parameter_noinfo_noreturn(void) {
    call_invalid_parameter_handler(0, 0, 0, 0, 0);
    stop_game_for_mod_failure((int)aAWrongArgument);
}

// Installs the global invalid parameter handler.
int64 _set_invalid_parameter_handler(int64 arg_1) {
    int64 result;

    result = c_runtime_long_3c00b8;
    c_runtime_long_3c00b8 = arg_1;
    return result;
}

// Returns the global invalid parameter handler.
int64 _get_invalid_parameter_handler(void) {
    return c_runtime_long_3c00b8;
}

// Installs the thread's invalid parameter handler.
int64 _set_thread_local_invalid_parameter_handler(int64 arg_1) {
    int64 value_1;

    value_1 = *(uint64 *)&c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 44];
    *(uint64 *)&c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 44] = arg_1;
    return value_1;
}

// Logs a failed assert and stops.
void __noreturn _assert(int64 environment_value, int64 environment_value_2, int arg_1) {
    uint64 strlen_2, strlen_3;
    bool value_1;
    char malloc_2[208];
    char malloc_3[336];

    if (!environment_value)
        environment_value = environment_value_2;
    strlen_2 = -1;
    do
        value_1 = *(uint8 *)(environment_value + strlen_2++ + 1) == 0;
    while (!value_1);
    copy_utf8_text_bounded(environment_value, strlen_2, malloc_3, 0x12Cu);
    strlen_3 = -1;
    do
        value_1 = *(uint8 *)(environment_value_2 + strlen_3++ + 1) == 0;
    while (!value_1);
    copy_utf8_text_bounded(environment_value_2, strlen_3, malloc_2, 0xC8u);
    write_log_line_cc1cc("assert: %s (%s:%u)", malloc_3, malloc_2, arg_1);
    stop_game_for_mod_failure((int)aAFailedAssert);
}

// Logs a failed assert given as wide text and stops.
void __noreturn _wassert(int64 arg_1, int64 arg_2, int arg_3) {
    uint64 value_1, value_3;
    bool value_2;
    char malloc_2[208];
    char malloc_3[336];

    if (!arg_1)
        arg_1 = arg_2;
    value_1 = -1;
    do
        value_2 = *(uint16 *)(arg_1 + 2 * value_1++ + 2) == 0;
    while (!value_2);
    convert_utf16_to_utf8_a7116(arg_1, value_1, malloc_3, 0x12Cu);
    value_3 = -1;
    do
        value_2 = *(uint16 *)(arg_2 + 2 * value_3++ + 2) == 0;
    while (!value_2);
    convert_utf16_to_utf8_a7116(arg_2, value_3, malloc_2, 0xC8u);
    write_log_line_cc1cc("assert: %s (%s:%u)", malloc_3, malloc_2, arg_3);
    stop_game_for_mod_failure((int)aAFailedAssert);
}

// Installs a handler for one of seven signals.
int64 signal(int arg_1, int64 arg_2) {
    int64 value_1, result;
    int64 *pointer_1;

    pointer_1 = (int64 *)&c_runtime_data_3c4b10;
    value_1 = 0;
    while ((value_1 != 6 || arg_1 != 6) && c_runtime_data_1bba14[value_1] != arg_1) {
        ++value_1;
        ++pointer_1;
        if (value_1 == 7)
            goto LABEL_7;
    }
    if ((uint64)(arg_2 - 3) <= 1) {
    LABEL_7:
        set_errno_value(22);
        return -1;
    }
    result = *pointer_1;
    if (arg_2 != 2)
        *pointer_1 = arg_2;
    return result;
}

// Changes the abort flags under a mask and returns the old ones.
int64 _set_abort_behavior(int arg_1, int arg_2) {
    int64 result;

    result = (uint32)c_runtime_int_1efac8;
    c_runtime_int_1efac8 ^= arg_2 & (c_runtime_int_1efac8 ^ arg_1);
    return result;
}

// Probably: returns the start of the thread's runtime data.
char *get_thread_errno_record(int64 arg_1) {
    return (char *)&c_runtime_data_3c00c0 + 592 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
}

// Returns the pointer to the thread's OS error number.
char *__doserrno(void) {
    return (char *)&c_runtime_data_3c00c0 + 592 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 4;
}

// Checks the pointer and reads errno.
int64 _get_errno(int64 arg_1) {
    if (arg_1)
        return store_errno_value((uint32 *)arg_1);
    else
        return 22;
}

// Writes errno to the given place.
int64 store_errno_value(uint32 *pointer_1) {
    *pointer_1 = c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)];
    return 0;
}

// Sets errno.
int64 _set_errno(int64 arg_1) {
    c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = arg_1;
    return 0;
}

// Checks the pointer and reads the OS error number.
int64 _get_doserrno(int64 arg_1) {
    if (arg_1)
        return store_doserrno_value((uint32 *)arg_1);
    else
        return 22;
}

// Writes the OS error number to the given place.
int64 store_doserrno_value(uint32 *pointer_1) {
    *pointer_1 = c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1];
    return 0;
}

// Sets the OS error number.
int64 _set_doserrno(int64 arg_1) {
    c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 1] = arg_1;
    return 0;
}

// Returns the text for an error number.
char *strerror(uint32 arg_1) {
    int64 value_1;

    value_1 = 15;
    if (arg_1 < 0x2B)
        value_1 = arg_1;
    return c_runtime_pointer_1ef970[value_1];
}

// Returns the wide text for an error number.
void *_wcserror(uint32 arg_1) {
    int64 value_1;
    uint64 strlen_2;
    char *text_1;

    value_1 = 15;
    if (arg_1 < 0x2B)
        value_1 = arg_1;
    text_1 = c_runtime_pointer_1ef970[value_1];
    strlen_2 = strlen();
    convert_utf8_to_utf16_a81b7(text_1, strlen_2, &c_runtime_data_3c4b60, 0x40u);
    return &c_runtime_data_3c4b60;
}

// Copies the text of an error number into a buffer.
int64 strerror_s(int64 malloc_2, int64 arg_1, uint32 arg_2) {
    int64 value_1;
    uint64 strlen_2;
    uint32 value_2;
    char *environment_value;

    if (malloc_2 && arg_1) {
        value_1 = 15;
        if (arg_2 < 0x2B)
            value_1 = arg_2;
        environment_value = c_runtime_pointer_1ef970[value_1];
        strlen_2 = strlen();
        copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, arg_1);
        return 0;
    } else {
        value_2 = 22;
        set_errno_value(22);
    }
    return value_2;
}

// Copies the wide text of an error number into a buffer.
int64 _wcserror_s(int64 malloc_2, int64 arg_1, uint32 arg_2) {
    int64 value_1;
    uint64 strlen_2;
    uint32 value_2;
    char *text_1;

    if (malloc_2 && arg_1) {
        value_1 = 15;
        if (arg_2 < 0x2B)
            value_1 = arg_2;
        text_1 = c_runtime_pointer_1ef970[value_1];
        strlen_2 = strlen();
        convert_utf8_to_utf16_a81b7(text_1, strlen_2, malloc_2, arg_1);
        return 0;
    } else {
        value_2 = 22;
        set_errno_value(22);
    }
    return value_2;
}

// Prints a prefix and the text of errno to standard error.
int64 perror(uint8 *environment_value, int64 arg_1, int64 arg_2) {
    uint64 strlen_2;
    int text_length_import;
    int64 result, value_1;
    uint8 malloc_2[208];
    uint128 malloc_3[7];

    get_current_thread_block();
    ((int64 (*)())memset)(malloc_3, 0, sizeof(malloc_3));
    value_1 = 0;
    if (environment_value && *environment_value) {
        strlen_2 = -1;
        while (environment_value[++strlen_2] != 0)
            ;
        copy_utf8_text_bounded(environment_value, strlen_2, malloc_3, 0x78u);
    }
    text_length_import = measure_text_length_import();
    LOW8(result) = write_console_bytes("ST\x1B", malloc_2, text_length_import);
    return result;
}

// Prints a wide prefix and the text of errno to standard error.
int64 _wperror(const char *text_1) {
    uint64 value_1;
    int text_length_import;
    int64 result, value_2;
    uint8 malloc_2[208];
    uint128 malloc_3[7];

    get_current_thread_block();
    ((int64 (*)())memset)(malloc_3, 0, sizeof(malloc_3));
    value_2 = 0;
    if (text_1 && *(uint16 *)text_1) {
        value_1 = -1;
        while (*(uint16 *)&text_1[2 * value_1++ + 2] != 0)
            ;
        convert_utf16_to_utf8_a7116(text_1, value_1, malloc_3, 0x78u);
    }
    text_length_import = measure_text_length_import();
    LOW8(result) = write_console_bytes("ST\x1B", malloc_2, text_length_import);
    return result;
}

// Returns a prefixed error message in a static buffer.
void *_strerror(int64 arg_1) {
    _strerror_s(c_runtime_data_3c4be0, 200, (uint8 *)arg_1);
    return c_runtime_data_3c4be0;
}

// Builds a prefixed error message in a buffer.
int64 _strerror_s(uint8 *malloc_2, int64 arg_1, uint8 *environment_value) {
    uint64 strlen_2;
    uint32 value_1;
    int text_length_import;
    int64 value_2;
    uint8 environment_value_2[208];
    uint128 malloc_3[7];

    if (malloc_2 && arg_1) {
        ((int64 (*)())memset)(malloc_3, 0, sizeof(malloc_3));
        value_2 = 0;
        if (environment_value && *environment_value) {
            strlen_2 = -1;
            while (environment_value[++strlen_2] != 0)
                ;
            copy_utf8_text_bounded(environment_value, strlen_2, malloc_3, 0x78u);
        }
        get_current_thread_block();
        value_1 = 0;
        text_length_import = measure_text_length_import();
        copy_utf8_text_bounded(environment_value_2, text_length_import, malloc_2, arg_1);
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Returns a prefixed wide error message in a static buffer.
void *__wcserror(int64 arg_1) {
    __wcserror_s(c_runtime_data_3c4cb0, 200, (uint16 *)arg_1);
    return c_runtime_data_3c4cb0;
}

// Builds a prefixed wide error message in a buffer.
int64 __wcserror_s(uint16 *malloc_2, int64 arg_1, uint16 *pointer_1) {
    uint64 value_1;
    uint32 value_2;
    int text_length_import;
    int64 value_3;
    uint8 buffer_1[208];
    uint128 malloc_3[7];

    if (malloc_2 && arg_1) {
        ((int64 (*)())memset)(malloc_3, 0, sizeof(malloc_3));
        value_3 = 0;
        if (pointer_1 && *pointer_1) {
            value_1 = -1;
            while (pointer_1[++value_1] != 0)
                ;
            convert_utf16_to_utf8_a7116(pointer_1, value_1, malloc_3, 0x78u);
        }
        get_current_thread_block();
        value_2 = 0;
        text_length_import = measure_text_length_import();
        convert_utf8_to_utf16_a81b7(buffer_1, text_length_import, malloc_2, arg_1);
    } else {
        value_2 = 22;
        set_errno_value(22);
    }
    return value_2;
}

// Returns the table of error texts.
char **__sys_errlist(void) {
    return c_runtime_pointer_1ef970;
}

// Returns the pointer to the number of error texts.
void *__sys_nerr(void) {
    return &c_runtime_data_1ef960;
}

// Probably: returns a pointer at offset 160 of the thread's runtime data.
char *get_thread_data_slot_a(void) {
    return (char *)&c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 20];
}

// Probably: returns a pointer at offset 168 of the thread's runtime data.
char *get_thread_data_slot_b(void) {
    return (char *)&c_runtime_data_3c00c0 + 592 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 168;
}

// Allocates a zeroed array with an overflow check.
int64 calloc_ab241(uint64 arg_1, uint64 arg_2) {
    int64 value_1, value_2, value_3;

    if (is_mul_ok(arg_2, arg_1)) {
        value_1 = 0;
        value_2 = _aligned_offset_malloc_core(arg_2 * arg_1, 0x10u, 0);
        if (value_2) {
            value_3 = value_2;
            memset();
            return value_3;
        }
    } else {
        *(uint32 *)&c_runtime_data_3c00c0[296 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 12;
        return 0;
    }
    return value_1;
}

// Resizes a block with 16 byte alignment.
int64 _realloc_base(int64 arg_1, int64 arg_2) {
    return _aligned_offset_realloc_core(arg_1, arg_2, 16, 0);
}

// Resizes an array and zeroes the new part.
int64 _recalloc(int64 arg_1, uint64 arg_2, uint64 arg_3) {
    int64 value_1, savedregs;
    uint64 value_2, value_3;

    savedregs = (int64)&savedregs;
    if (is_mul_ok(arg_3, arg_2)) {
        value_2 = arg_3 * arg_2;
        if (arg_1)
            value_3 = *(uint64 *)(arg_1 - 16);
        else
            value_3 = 0;
        value_1 = _aligned_offset_realloc_core(arg_1, arg_3 * arg_2, 16, 0);
        if (value_1 && value_2 > value_3)
            memset();
    } else {
        c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 12;
        return 0;
    }
    return value_1;
}

// Returns the size of a block.
int64 _msize(int64 arg_1) {
    if (arg_1)
        return *(uint64 *)(arg_1 - 16);
    else
        return -1;
}

// Returns the block if it is already large enough.
int64 _expand(int64 arg_1, uint64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1) {
        if (*(uint64 *)(arg_1 - 16) >= arg_2)
            return arg_1;
    }
    return result;
}

// Allocates an aligned block.
int64 _aligned_malloc(int64 arg_1, int64 arg_2) {
    return _aligned_offset_malloc_core(arg_1, arg_2, 0);
}

// Resizes an aligned block.
int64 _aligned_realloc(int64 arg_1, int64 arg_2, int64 arg_3) {
    return _aligned_offset_realloc_core(arg_1, arg_2, arg_3, 0);
}

extern _UNKNOWN inside_ab2dc;

// Frees an aligned block. Careful: it goes on inside of another function, and this C does not show what it hands
// over; the ELF uses the exact code.
void _aligned_free(void) {
    continue_at(inside_ab2dc);
}

// Allocates an aligned block with an offset.
int64 _aligned_offset_malloc(int64 arg_1, int64 arg_2, int64 arg_3) {
    return _aligned_offset_malloc_core(arg_1, arg_2, arg_3);
}

// Resizes an aligned block with an offset.
int64 _aligned_offset_realloc(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return _aligned_offset_realloc_core(arg_1, arg_2, arg_3, arg_4);
}

extern _UNKNOWN inside_ab2dc;

// Probably: second small routine like the aligned free. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
void _aligned_free_alias(void) {
    continue_at(inside_ab2dc);
}

// Reports that the heap is fine.
int64 _heapchk(void) {
    return 4294967294LL;
}

// Reports the end of the heap.
int64 _heapwalk(void) {
    return 4294967291LL;
}

// Probably: heap routine that returns 1.
int64 _heapmin(void) {
    return 1;
}

// Returns the process heap.
int64 _get_heap_handle(void) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetprocessheap);
    return value_1();
}

// Sets the new mode and returns the old one.
int64 _set_new_mode(uint32 arg_1) {
    int64 result;

    if (arg_1 > 1)
        return refuse_bad_new_mode();
    result = (uint32)c_runtime_int_3c4ac0;
    c_runtime_int_3c4ac0 = arg_1;
    return result;
}

// Returns minus one for a wrong new mode.
int64 refuse_bad_new_mode(void) {
    set_errno_value(22);
    return 0xFFFFFFFFLL;
}

// Returns the new mode.
int64 _query_new_mode(void) {
    return (uint32)c_runtime_int_3c4ac0;
}

// Installs the new handler.
int64 _set_new_handler(int64 arg_1) {
    int64 result;

    result = c_runtime_long_3c4ac8;
    c_runtime_long_3c4ac8 = arg_1;
    return result;
}

// Returns the new handler.
int64 _query_new_handler(void) {
    return c_runtime_long_3c4ac8;
}

// Creates a thread with CreateThread and sets errno on failure.
int64 _beginthreadex(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 value_2;
    int64 (*value_1)(char *, int64, uint64, int64, int64, int64);

    value_1 = (int64 (*)(char *, int64, uint64, int64, int64, int64))find_builtin_windows_function(aCreatethread);
    value_2 = value_1(aCreatethread, arg_2, (uint32)arg_2, arg_1, arg_3, arg_4);
    if (!value_2)
        LOW32(c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)]) = 11;
    return value_2;
}

// Starts a thread through a wrapper that receives function and argument.
int64 _beginthread(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2;
    uint64 *pointer_1;
    uint64 *pointer_2;

    pointer_1 = (uint64 *)_aligned_offset_malloc_core(0x18u, 0x10u, 0);
    value_1 = -1;
    if (pointer_1) {
        pointer_2 = pointer_1;
        *pointer_1 = arg_1;
        pointer_1[1] = arg_3;
        pointer_1[2] = 0;
        value_2 = _beginthreadex(0, arg_2, run_beginthread_entry, pointer_1, 0, 0);
        if (value_2) {
            pointer_2[2] = value_2;
            return value_2;
        } else {
            free();
        }
    }
    return value_1;
}

// Closes the thread handle and calls the thread function.
int64 PC_CALL run_beginthread_entry(int64 arg_1) {
    int64 value_1, value_3, value_4, value_6, value_7;
    void (*value_2)(char *, int64, int64, int64);
    void (*value_5)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_6 = 0;
    value_7 = 0;
    value_2 = *(void (**)(char *, int64, int64, int64))arg_1;
    value_3 = AT(uint64, arg_1, 8);
    value_4 = AT(uint64, arg_1, 16);
    free();
    value_5 = (void (*)(char *, int64, int64, int64))find_builtin_windows_function(aClosehandle);
    value_5(aClosehandle, value_1, value_6, value_4);
    value_2(aClosehandle, value_1, value_7, value_3);
    return 0;
}

// Ends the thread with an exit code.
int64 _endthreadex(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aExitthread);
    return value_1(aExitthread, arg_2, value_2, arg_1);
}

// Ends the thread with code zero.
int64 _endthread(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aExitthread);
    return value_1(aExitthread, arg_2, value_2, 0);
}

// Sleeps for the given time.
int64 _sleep(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aSleep);
    return value_1(aSleep, arg_2, value_2, arg_1);
}

// Sets the thread's random seed.
int64 srand(int64 arg_1) {
    int64 result;

    result = 592LL * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
    *(uint32 *)((char *)&c_runtime_data_3c00c0 + result + 156) = arg_1 - 1;
    return result;
}

// Returns the next pseudo random number.
int64 rand(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 =
        (uint32)(214013 * *(uint32 *)&c_runtime_data_3c00c0[296 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 78]);
    *(uint32 *)&c_runtime_data_3c00c0[296 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 78] =
        (uint32)&data_29e2bf + value_1;
    return ((uint32)((uint32)&data_29e2c0 + value_1) >> 16) & 0x7FFF;
}

// Fills a value with system random bytes through ProcessPrng.
int64 rand_s(char *text_1, int64 arg_1) {
    uint32 value_1;
    char *text_2;

    text_2 = text_1;
    if (!c_runtime_byte_3c4e48) {
        text_1 = aProcessprng;
        c_runtime_long_3c4e40 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aProcessprng);
        c_runtime_byte_3c4e48 = 1;
    }
    if (text_2) {
        c_runtime_long_3c4e40(text_1, arg_1, 4, text_2);
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Returns the pointer to argc.
int *__p___argc(void) {
    return &c_runtime_int_1ef910;
}

// Returns the pointer to argv.
char ***__p___argv(void) {
    return &c_runtime_pointer_1ef918;
}

// Returns the pointer to the wide argv.
int16 **__p___wargv(void) {
    return &c_runtime_pointer_1ef920;
}

// Returns the pointer to the environment array.
char **__p__environ(void) {
    return &c_runtime_pointer_1ef928;
}

// Returns the pointer to the wide environment array.
int16 **__p__wenviron(void) {
    return &c_runtime_pointer_1ef930;
}

// Probably: returns the pointer to a runtime mode variable.
void *__p__commode(void) {
    return &c_runtime_data_3c4ad0;
}

// Returns the text game.exe as the narrow command line.
char *_get_narrow_winmain_command_line(void) {
    return aGameExe_0;
}

// Returns the text game.exe as the wide command line.
int16 *_get_wide_winmain_command_line(void) {
    return aGameExe_1;
}

// Returns argc, argv and the narrow environment.
int64 __getmainargs(uint32 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    int64 (*value_1)(void);

    *pointer_1 = c_runtime_int_1ef910;
    *pointer_2 = c_runtime_pointer_1efb00;
    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetInitialNarr);
    *pointer_3 = value_1();
    return 0;
}

// Returns argc, argv and the wide environment.
int64 __wgetmainargs(uint32 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    int64 (*value_1)(void);

    *pointer_1 = c_runtime_int_1ef910;
    *pointer_2 = &c_runtime_pointer_1efb10;
    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetInitialWide);
    *pointer_3 = value_1();
    return 0;
}

// Probably: writes null through the output pointer and returns zero.
int64 return_cleared_pointer_value(int64 *pointer_1) {
    int64 result;

    snprintf_import();
    result = 0;
    if (pointer_1)
        *pointer_1 = 0;
    return result;
}

// Probably: writes zero through the output pointer and returns zero.
int64 return_cleared_integer_value(uint32 *pointer_1) {
    int64 result;

    snprintf_import();
    result = 0;
    if (pointer_1)
        *pointer_1 = 0;
    return result;
}

// Returns the time since the first call.
int64 clock(void) {
    if (!c_runtime_byte_3c4e50) {
        c_runtime_int_3c4e4c = get_mod_tick_count();
        c_runtime_byte_3c4e50 = 1;
    }
    return (uint32)get_mod_tick_count() - c_runtime_int_3c4e4c;
}

// Returns the difference of two times as a double.
double difftime(int arg_1, int arg_2) {
    return (double)(arg_1 - arg_2);
}

// Returns the difference of two 32-bit times as a double.
double _difftime32(int arg_1, int arg_2) {
    return (double)(arg_1 - arg_2);
}

// Converts a 64-bit time into a time record.
int64 _gmtime64_s(int64 arg_1, uint64 *pointer_1, int64 arg_2) {
    int128 wide_1;
    uint32 value_1;
    uint128 buffer_1[2];

    if (arg_1 && pointer_1) {
        convert_seconds_to_calendar((uint32 *)buffer_1, *pointer_1, arg_2);
        wide_1 = buffer_1[0];
        AT(uint128, arg_1, 16) = buffer_1[1];
        *(uint128 *)arg_1 = wide_1;
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Splits seconds since 1970 into date and time fields.
uint32 *convert_seconds_to_calendar(uint32 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_2, value_4, value_7, value_10, value_22;
    uint32 value_3, value_9, value_13, value_18;
    int value_5, value_6, value_8, value_11, value_12, value_14, value_15, value_19, value_20, value_21;
    uint8 value_16;
    uint64 value_17;
    bool value_23;

    value_1 = arg_1 / 86400;
    value_2 = arg_1 % 86400;
    value_3 = value_2 + 86400;
    if ((int)value_2 >= 0)
        value_3 = value_2;
    value_4 = value_2 >> 31;
    value_22 = value_4 + value_1;
    value_5 = value_4 + value_1 + 573372;
    if (value_4 + value_1 >= -719468)
        value_5 = value_4 + value_1 + 719468;
    value_6 = value_5 / 146097;
    value_7 = -146097 * (value_5 / 146097) + (int)value_4 + (int)value_1 + 719468;
    value_8 = value_7 + ((uint32)(((uint64)(1282606671 * value_7) >> 32) - value_7) >> 31) +
              ((int)(((uint64)(1282606671 * value_7) >> 32) - value_7) >> 10) + (int)value_7 / 36524;
    value_9 =
        ((uint32)(((uint64)(441679365 * value_7) >> 32) - value_7) >> 31) + ((int)(((uint64)(441679365 * value_7) >> 32) - value_7) >> 17);
    value_10 = (int)(value_8 + value_9);
    value_11 = ((uint32)(((uint64)(1282606671 * value_10) >> 32) - value_10) >> 31) +
               ((int)(((uint64)(1282606671 * value_10) >> 32) - value_10) >> 10) + value_7 + (int)value_10 / 36500;
    value_12 = value_11 - 365 * ((int)value_10 / 365);
    value_13 = (uint32)(((uint64)(-701792041LL * (5 * value_12 + 2)) >> 32) + 5 * value_12 + 2) >> 31;
    value_14 = (int)(((uint64)(-701792041LL * (5 * value_12 + 2)) >> 32) + 5 * value_12 + 2) >> 7;
    value_23 = value_8 + value_9 + 364 < 0x2D9;
    *pointer_1 = value_3 % 0x3C;
    pointer_1[1] = (uint16)(value_3 / 0x3C) % 0x3Cu;
    pointer_1[2] = value_3 / 0xE10;
    value_15 = (int)value_10 / 365 + 400 * value_6;
    value_16 = ((((int)value_10 / 365) & 3) == 0) & (__ROR4__(-1030792151 * ((int)value_10 / 365) + 85899344, 2) >= 0x28F5C29u) | value_23;
    value_17 = value_22 - 7 * ((value_4 + value_1 + 4) / 7) + 4;
    value_18 = value_22 - 7 * ((value_4 + value_1 + 4) / 7) + 11;
    if (value_17 < 0xFFFFFFFFFFFFFFF9LL)
        value_18 = value_17;
    pointer_1[3] = value_12 + (int)(153 * (value_14 + value_13) + 2) / -5 + 1;
    value_19 = value_14 + value_13 - 10;
    value_20 = 0;
    if (value_12 < 306)
        value_19 = value_14 + value_13 + 2;
    pointer_1[4] = value_19;
    LOW8(value_20) = value_12 >= 306;
    pointer_1[5] = value_20 + value_15 - 1900;
    value_21 = -365 * ((int)value_10 / 365) + value_11 - 306;
    if (value_12 < 306)
        value_21 = value_16 + value_12 + 59;
    pointer_1[6] = value_18;
    pointer_1[7] = value_21;
    pointer_1[8] = 0;
    return pointer_1;
}

// Converts a 32-bit time into a time record.
int64 _gmtime32_s(int64 arg_1, int *pointer_1, int64 arg_2) {
    int128 wide_1;
    uint32 value_1;
    uint128 buffer_1[2];

    if (arg_1 && pointer_1) {
        convert_seconds_to_calendar((uint32 *)buffer_1, *pointer_1, arg_2);
        wide_1 = buffer_1[0];
        AT(uint128, arg_1, 16) = buffer_1[1];
        *(uint128 *)arg_1 = wide_1;
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Returns a time record for a 64-bit time pointer.
int64 _gmtime64(int64 arg_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1)
        return (int64)fill_thread_time_record64((uint64 *)arg_1, value_2, value_1);
    else
        return 0;
}

// Converts a 64-bit time into the thread's time record.
char *fill_thread_time_record64(uint64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    int128 wide_1;
    uint128 buffer_1[2];

    convert_seconds_to_calendar((uint32 *)buffer_1, *pointer_1, arg_2);
    value_1 = 592LL * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
    wide_1 = buffer_1[1];
    *(uint128 *)((char *)&c_runtime_data_3c00c0 + value_1 + 24) = buffer_1[0];
    *(uint128 *)((char *)&c_runtime_data_3c00c0 + value_1 + 40) = wide_1;
    return (char *)&c_runtime_data_3c00c0 + 592 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 24;
}

// Returns a time record for a 32-bit time pointer.
int64 _gmtime32(int64 arg_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (arg_1)
        return (int64)fill_thread_time_record32((int *)arg_1, value_2, value_1);
    else
        return 0;
}

// Converts a 32-bit time into the thread's time record.
uint32 *fill_thread_time_record32(int *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    int128 wide_1;
    uint128 buffer_1[2];

    convert_seconds_to_calendar((uint32 *)buffer_1, *pointer_1, arg_2);
    value_1 = 148LL * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F);
    wide_1 = buffer_1[1];
    *(uint128 *)&c_runtime_data_3c00c0[value_1 + 6] = buffer_1[0];
    *(uint128 *)&c_runtime_data_3c00c0[value_1 + 10] = wide_1;
    return &c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 6];
}

// Turns a time record into seconds and normalizes its fields.
uint64 _mktime64(int *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int value_1, value_3, value_4;
    int64 value_2, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, savedregs;
    uint64 value_13;
    int128 wide_1;
    uint128 buffer_1[2];

    savedregs = (int64)&savedregs;
    value_1 = pointer_1[4];
    value_2 = value_1 / 12 + (int64)pointer_1[5];
    value_3 = value_1 % 12;
    value_4 = value_3 + 12;
    if (value_3 >= 0)
        value_4 = value_3;
    value_5 = value_2 + (value_3 >> 31) - (value_4 < 2);
    value_6 = value_5 + 1501;
    if (value_5 + 1900 >= 0)
        value_6 = value_5 + 1900;
    value_7 = value_6 / 400;
    value_8 = -400 * (value_6 / 400);
    value_9 = value_8 + value_5 + 1900;
    value_10 = 146097 * value_7;
    value_11 = value_8 + value_5 + 1903;
    if (value_9 >= 0)
        value_11 = value_9;
    value_12 = 3600LL * pointer_1[2] + 60LL * pointer_1[1];
    value_13 =
        86400 * (((uint64)(((uint128)(0x5C28F5C28F5C28F5LL * (int128)value_9) >> 64) - value_9) >> 63) +
                 ((int64)(((uint128)(0x5C28F5C28F5C28F5LL * (int128)value_9) >> 64) - value_9) >> 6) + (value_11 >> 2) + 365 * value_9 +
                 ((13108 * (uint32)(uint16)(153 * (value_4 - 12 * ((value_4 + 10) / 0xCu) + 10) + 2)) >> 16) + value_10 + pointer_1[3]) +
        value_12 + *pointer_1 - 0xE7926B380LL;
    convert_seconds_to_calendar((uint32 *)buffer_1, value_13, value_12);
    wide_1 = buffer_1[0];
    *((uint128 *)pointer_1 + 1) = buffer_1[1];
    *(uint128 *)pointer_1 = wide_1;
    return value_13;
}

extern _UNKNOWN inside_abe3f;

// Probably: small routine that leads into the time record conversion. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
void _mktime32(void) {
    continue_at(inside_abe3f);
}

// Formats a time with a wide format by way of UTF-8.
uint64 wcsftime(uint16 *malloc_2, uint64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, result, format_time;
    uint8 buffer_1[512];
    uint8 malloc_3[288];

    if (!malloc_2)
        goto LABEL_7;
    if (!arg_1)
        goto LABEL_7;
    if (!arg_2)
        goto LABEL_7;
    value_1 = -1;
    while (*(uint16 *)(arg_2 + 2 * value_1++ + 2) != 0)
        ;
    if (convert_utf16_to_utf8_a7116(arg_2, value_1, malloc_3, 0x100u) >= 0x100) {
    LABEL_7:
        set_errno_value(22);
        return 0;
    }
    format_time = format_time_into_buffer(buffer_1, 512, malloc_3, arg_3);
    result = convert_utf8_to_utf16_a81b7(buffer_1, format_time, malloc_2, arg_1);
    if (result >= arg_1) {
        *malloc_2 = 0;
        c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 34;
        return 0;
    }
    return result;
}

// Formats a time record as a date line in the thread's buffer.
char *asctime(const char *text_1) {
    int64 current_thread_block;

    current_thread_block = get_current_thread_block();
    if ((uint32)strftime(aABDHMSY, &c_runtime_data_3c00c0[148 * ((AT(uint32, current_thread_block, 7816) >> 2) & 0x1F) + 15], 0x20u,
                         text_1))
        return 0;
    else
        return (char *)&c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 15];
}

// Formats a time record as a date line into a given buffer.
int64 asctime_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    return strftime(aABDHMSY, (uint8 *)arg_1, arg_2, arg_3);
}

// Formats a time record into a narrow buffer.
int64 strftime(int64 arg_1, uint8 *malloc_2, uint64 arg_2, int64 arg_3) {
    uint64 format_time;
    uint32 value_1;
    uint8 environment_value[96];

    if (malloc_2 && arg_2 && arg_3) {
        format_time = format_time_into_buffer(environment_value, 64, arg_1, arg_3);
        value_1 = 0;
        if (copy_utf8_text_bounded(environment_value, format_time, malloc_2, arg_2) >= arg_2) {
            *malloc_2 = 0;
            LOW32(c_runtime_data_3c00c0[74 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)]) = 34;
            return 34;
        }
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Formats a time record as a wide date line in the thread's buffer.
char *_wasctime(const char *text_1) {
    int64 current_thread_block;

    current_thread_block = get_current_thread_block();
    if ((uint32)format_time_wide(aABDHMSY, &c_runtime_data_3c00c0[296 * ((AT(uint32, current_thread_block, 7816) >> 2) & 0x1F) + 46], 0x20u,
                                 text_1))
        return 0;
    else
        return (char *)&c_runtime_data_3c00c0[296 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F) + 46];
}

// Formats a time record as a wide date line into a given buffer.
int64 _wasctime_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    return format_time_wide(aABDHMSY, (uint16 *)arg_1, arg_2, arg_3);
}

// Formats a time record into a wide buffer.
int64 format_time_wide(const char *text_1, uint16 *malloc_2, uint64 arg_1, int64 arg_2) {
    uint64 format_time;
    uint32 value_1;
    uint8 buffer_1[96];

    if (malloc_2 && arg_1 && arg_2) {
        format_time = format_time_into_buffer(buffer_1, 64, text_1, arg_2);
        value_1 = 0;
        if (convert_utf8_to_utf16_a81b7(buffer_1, format_time, malloc_2, arg_1) >= arg_1) {
            *malloc_2 = 0;
            c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 34;
            return 34;
        }
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Checks the pointer and returns the date line of a time.
int64 _ctime64(int64 arg_1) {
    if (arg_1)
        return ctime_text_from_time64(arg_1);
    else
        return 0;
}

// Converts a 64-bit time and formats it as a date line.
int64 ctime_text_from_time64(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)_gmtime64(arg_1);
    return (int64)asctime(text_1);
}

// Checks the pointer and returns the date line of a 32-bit time.
int64 _ctime32(int64 arg_1) {
    if (arg_1)
        return ctime_text_from_time32(arg_1);
    else
        return 0;
}

// Converts a 32-bit time and formats it as a date line.
int64 ctime_text_from_time32(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)_gmtime32(arg_1);
    return (int64)asctime(text_1);
}

// Checks the pointer and returns the wide date line of a time.
int64 _wctime64(int64 arg_1) {
    if (arg_1)
        return wctime_text_from_time64(arg_1);
    else
        return 0;
}

// Converts a 64-bit time and formats it as a wide date line.
int64 wctime_text_from_time64(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)_gmtime64(arg_1);
    return (int64)_wasctime(text_1);
}

// Checks the pointer and returns the wide date line of a 32-bit time.
int64 _wctime32(int64 arg_1) {
    if (arg_1)
        return wctime_text_from_time32(arg_1);
    else
        return 0;
}

// Converts a 32-bit time and formats it as a wide date line.
int64 wctime_text_from_time32(int64 arg_1) {
    const char *text_1;

    text_1 = (const char *)_gmtime32(arg_1);
    return (int64)_wasctime(text_1);
}

// Checks the time pointer of a secure date line call.
int64 _ctime64_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_3)
        return format_ctime64_into_buffer(arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Writes the date line of a 64-bit time into a buffer.
int64 format_ctime64_into_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = _gmtime64(arg_3);
    return strftime(aABDHMSY, (uint8 *)arg_1, arg_2, value_1);
}

// Checks the 32-bit time pointer of a secure date line call.
int64 _ctime32_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_3)
        return format_ctime32_into_buffer(arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Writes the date line of a 32-bit time into a buffer.
int64 format_ctime32_into_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = _gmtime32(arg_3);
    return strftime(aABDHMSY, (uint8 *)arg_1, arg_2, value_1);
}

// Checks the time pointer of a secure wide date line call.
int64 _wctime64_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_3)
        return format_wctime64_into_buffer(arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Writes the wide date line of a 64-bit time into a buffer.
int64 format_wctime64_into_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = _gmtime64(arg_3);
    return format_time_wide(aABDHMSY, (uint16 *)arg_1, arg_2, value_1);
}

// Checks the 32-bit time pointer of a secure wide date line call.
int64 _wctime32_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_3)
        return format_wctime32_into_buffer(arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Writes the wide date line of a 32-bit time into a buffer.
int64 format_wctime32_into_buffer(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = _gmtime32(arg_3);
    return format_time_wide(aABDHMSY, (uint16 *)arg_1, arg_2, value_1);
}

// Writes the date as month/day/year into a buffer.
int64 _strdate_s(int64 arg_1, int64 arg_2) {
    uint32 buffer_1[16];

    *(uint128 *)buffer_1 = 0;
    snprintf_import();
    convert_seconds_to_calendar(buffer_1, 0, (int64)((uint128)(0x431BDE82D7B634DBLL * (int128)0LL) >> 64) >> 18);
    return strftime(aMDY, (uint8 *)arg_1, arg_2, buffer_1);
}

// Writes the date as wide month/day/year text.
int64 _wstrdate_s(int64 arg_1, int64 arg_2) {
    uint32 buffer_1[16];

    *(uint128 *)buffer_1 = 0;
    snprintf_import();
    convert_seconds_to_calendar(buffer_1, 0, (int64)((uint128)(0x431BDE82D7B634DBLL * (int128)0LL) >> 64) >> 18);
    return format_time_wide(aMDY, (uint16 *)arg_1, arg_2, buffer_1);
}

// Writes the time of day into a buffer.
int64 _strtime_s(int64 arg_1, int64 arg_2) {
    uint32 buffer_1[16];

    *(uint128 *)buffer_1 = 0;
    snprintf_import();
    convert_seconds_to_calendar(buffer_1, 0, (int64)((uint128)(0x431BDE82D7B634DBLL * (int128)0LL) >> 64) >> 18);
    return strftime(aHMS, (uint8 *)arg_1, arg_2, buffer_1);
}

// Writes the time of day as wide text.
int64 _wstrtime_s(int64 arg_1, int64 arg_2) {
    uint32 buffer_1[16];

    *(uint128 *)buffer_1 = 0;
    snprintf_import();
    convert_seconds_to_calendar(buffer_1, 0, (int64)((uint128)(0x431BDE82D7B634DBLL * (int128)0LL) >> 64) >> 18);
    return format_time_wide(aHMS, (uint16 *)arg_1, arg_2, buffer_1);
}

// Writes the date into the caller's buffer and returns it.
int64 _strdate(int64 arg_1) {
    _strdate_s(arg_1, 9);
    return arg_1;
}

// Writes the wide date into the caller's buffer and returns it.
int64 _wstrdate(int64 arg_1) {
    _wstrdate_s(arg_1, 9);
    return arg_1;
}

// Writes the time of day into the caller's buffer and returns it.
int64 _strtime(int64 arg_1) {
    _strtime_s(arg_1, 9);
    return arg_1;
}

// Writes the wide time of day into the caller's buffer and returns it.
int64 _wstrtime(int64 arg_1) {
    _wstrtime_s(arg_1, 9);
    return arg_1;
}

// Fills a 64-bit time with milliseconds record.
int64 _ftime64_s(int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    snprintf_import();
    if (arg_1) {
        *(uint64 *)arg_1 = 0;
        AT(uint16, arg_1, 8) = -1000 * (((uint64)((uint128)(0x20C49BA5E353F7CFLL * (int128)0LL) >> 64) >> 63) +
                                        ((uint32)((uint128)(0x20C49BA5E353F7CFLL * (int128)0LL) >> 64) >> 7));
        AT(uint32, arg_1, 10) = 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Fills a 32-bit time with milliseconds record.
int64 _ftime32_s(int64 arg_1) {
    uint32 value_1;

    value_1 = 0;
    snprintf_import();
    if (arg_1) {
        *(uint32 *)arg_1 = 0;
        AT(uint16, arg_1, 4) = -1000 * (((uint64)((uint128)(0x20C49BA5E353F7CFLL * (int128)0LL) >> 64) >> 63) +
                                        ((uint32)((uint128)(0x20C49BA5E353F7CFLL * (int128)0LL) >> 64) >> 7));
        AT(uint32, arg_1, 6) = 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Fills a 64-bit seconds and nanoseconds record for UTC.
int64 _timespec64_get(int64 arg_1, int arg_2) {
    uint32 value_1;

    value_1 = 0;
    snprintf_import();
    if (arg_1 && arg_2 == 1) {
        *(uint64 *)arg_1 = 0;
        AT(uint32, arg_1, 8) = 0;
        return 1;
    }
    return value_1;
}

// Fills a 32-bit seconds and nanoseconds record for UTC.
int64 _timespec32_get(int *pointer_1, int arg_1) {
    uint32 value_1;

    value_1 = 0;
    snprintf_import();
    if (pointer_1 && arg_1 == 1) {
        *pointer_1 = 0;
        pointer_1[1] = 0;
        return 1;
    }
    return value_1;
}

// Probably: fills a time record from a converted time value.
int64 _localtime64_s(int64 arg_1) {
    int128 wide_1;
    uint128 buffer_1[2];

    buffer_1[0] = 0;
    snprintf_import();
    convert_seconds_to_calendar((uint32 *)buffer_1, 0, (int64)((uint128)(0x431BDE82D7B634DBLL * (int128)0LL) >> 64) >> 18);
    wide_1 = buffer_1[0];
    AT(uint128, arg_1, 16) = buffer_1[1];
    *(uint128 *)arg_1 = wide_1;
    return 0;
}

// Refuses to set the clock with the privilege error.
int64 _stime(void) {
    return 1314;
}

// Copies a time zone name into a buffer and reports the needed size.
int64 _get_tzname(uint64 *pointer_1, uint32 *pointer_2, uint64 arg_1, uint32 arg_2) {
    uint32 value_1;

    if (pointer_1 && (pointer_2 || !arg_1) && arg_2 <= 1 && (arg_1 != 0 || pointer_2 == 0)) {
        value_1 = 0;
        *pointer_1 = 4;
        if (pointer_2) {
            if (arg_1 > 3) {
                *pointer_2 = c_runtime_int_1efb20;
            } else {
                c_runtime_data_3c00c0[148 * ((*(uint32 *)(get_current_thread_block() + 7816) >> 2) & 0x1F)] = 34;
                return 34;
            }
        }
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Returns the pair of time zone names.
int **__tzname(void) {
    return c_runtime_pointer_1ef940;
}

// Probably: returns the pointer to a time zone variable.
void *__p_time_zone_value(void) {
    return &c_runtime_data_3c4ad4;
}

// Builds one string with the short and long weekday names.
int64 _Getdays(void) {
    int i, value_2;
    int64 malloc_2, value_1;
    int128 wide_1, wide_2, strlen_2;
    uint8 environment_value[208];
    int64 buffer_1[2];

    strlen_2 = c_runtime_block_186850;
    buffer_1[0] = (int64)environment_value;
    buffer_1[1] = 200;
    wide_2 = 0;
    wide_1 = 0;
    value_2 = 0;
    for (i = 0; i != 7; ++i) {
        DWORD2(wide_2) = i;
        LOW32(wide_2) = i;
        expand_time_format(buffer_1, (uint8 *)aAA, (int *)&wide_1);
    }
    malloc_2 = _aligned_offset_malloc_core(strlen_2 + 1, 0x10u, 0);
    value_1 = malloc_2;
    if (malloc_2)
        copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, strlen_2 + 1);
    return value_1;
}

// Builds one string with the short and long month names.
int64 _Getmonths(void) {
    int i, value_2;
    int64 malloc_2, value_1;
    int128 wide_1, wide_2, strlen_2;
    uint8 environment_value[208];
    int64 buffer_1[2];

    strlen_2 = c_runtime_block_186850;
    buffer_1[0] = (int64)environment_value;
    buffer_1[1] = 200;
    wide_2 = 0;
    wide_1 = 0;
    value_2 = 0;
    for (i = 0; i != 12; ++i) {
        DWORD2(wide_2) = i;
        LOW32(wide_2) = i;
        expand_time_format(buffer_1, (uint8 *)aBB, (int *)&wide_1);
    }
    malloc_2 = _aligned_offset_malloc_core(strlen_2 + 1, 0x10u, 0);
    value_1 = malloc_2;
    if (malloc_2)
        copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, strlen_2 + 1);
    return value_1;
}

// Builds the wide string of weekday names.
int64 _W_Getdays(void) {
    int i, value_2;
    int64 malloc_2, value_1;
    int128 wide_1, wide_2, strlen_2;
    uint8 buffer_1[208];
    int64 buffer_2[2];

    strlen_2 = c_runtime_block_186850;
    buffer_2[0] = (int64)buffer_1;
    buffer_2[1] = 200;
    wide_2 = 0;
    wide_1 = 0;
    value_2 = 0;
    for (i = 0; i != 7; ++i) {
        DWORD2(wide_2) = i;
        LOW32(wide_2) = i;
        expand_time_format(buffer_2, (uint8 *)aAA, (int *)&wide_1);
    }
    malloc_2 = _aligned_offset_malloc_core(2 * strlen_2 + 2, 0x10u, 0);
    value_1 = malloc_2;
    if (malloc_2)
        convert_utf8_to_utf16_a81b7(buffer_1, strlen_2, malloc_2, strlen_2 + 1);
    return value_1;
}

// Builds the wide string of month names.
int64 _W_Getmonths(void) {
    int i, value_2;
    int64 malloc_2, value_1;
    int128 wide_1, wide_2, strlen_2;
    uint8 buffer_1[208];
    int64 buffer_2[2];

    strlen_2 = c_runtime_block_186850;
    buffer_2[0] = (int64)buffer_1;
    buffer_2[1] = 200;
    wide_2 = 0;
    wide_1 = 0;
    value_2 = 0;
    for (i = 0; i != 12; ++i) {
        DWORD2(wide_2) = i;
        LOW32(wide_2) = i;
        expand_time_format(buffer_2, (uint8 *)aBB, (int *)&wide_1);
    }
    malloc_2 = _aligned_offset_malloc_core(2 * strlen_2 + 2, 0x10u, 0);
    value_1 = malloc_2;
    if (malloc_2)
        convert_utf8_to_utf16_a81b7(buffer_1, strlen_2, malloc_2, strlen_2 + 1);
    return value_1;
}

// Allocates a record of time names.
int64 _Gettnames(void) {
    int64 value_1;

    value_1 = _aligned_offset_malloc_core(0x320u, 0x10u, 0);
    if (value_1)
        memset();
    return value_1;
}

// Writes zero through the pointer.
int64 _get_daylight(uint32 *pointer_1) {
    uint32 value_1;

    if (pointer_1) {
        *pointer_1 = 0;
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Builds the number and money format record of the current locale.
int64 *localeconv(void) {
    int64 value_1;
    char *text_1;
    char *text_2;
    void *pointer_1;
    void *pointer_2;
    int16 *pointer_3;
    char *text_3;
    int16 *pointer_4;
    char *text_4;
    char *text_5;
    char *text_6;
    void *pointer_5;
    int16 *pointer_6;
    int16 *pointer_7;
    char *text_7;

    text_1 = text_15d5d4;
    text_2 = text_15d5d4;
    if (c_runtime_short_1efbf0 == 67)
        text_2 = (char *)&data_15b0c2;
    pointer_1 = &c_runtime_data_15862a;
    pointer_2 = &c_runtime_data_15862a;
    if (c_runtime_short_1efbf0 == 67)
        pointer_2 = &data_15b0c2;
    pointer_3 = c_runtime_text_1a0648;
    text_3 = text_15b13b;
    c_runtime_long_3c4e58 = (int64)text_15b13b;
    c_runtime_long_3c4e60 = (int64)text_2;
    pointer_4 = c_runtime_text_1a0648;
    if (c_runtime_short_1efbf0 == 67)
        pointer_4 = (int16 *)&data_1a055e;
    c_runtime_long_3c4e68 = (int64)pointer_2;
    text_4 = aUsd;
    if (c_runtime_short_1efbc0 == 67)
        text_4 = (char *)&data_15b0c2;
    c_runtime_long_3c4e70 = (int64)text_4;
    text_5 = text_15f2bf;
    if (c_runtime_short_1efbc0 == 67)
        text_5 = (char *)&data_15b0c2;
    c_runtime_long_3c4e78 = (int64)text_5;
    if (c_runtime_short_1efbc0 == 67) {
        text_3 = (char *)&data_15b0c2;
        text_1 = (char *)&data_15b0c2;
    }
    c_runtime_long_3c4e80 = (int64)text_3;
    c_runtime_long_3c4e88 = (int64)text_1;
    if (c_runtime_short_1efbc0 == 67)
        pointer_1 = &data_15b0c2;
    c_runtime_long_3c4e90 = (int64)pointer_1;
    text_6 = text_165f38;
    if (c_runtime_short_1efbc0 == 67)
        text_6 = (char *)&data_15b0c2;
    c_runtime_long_3c4e98 = (int64)&data_15b0c2;
    c_runtime_long_3c4ea0 = (int64)text_6;
    pointer_5 = &c_runtime_data_1a0610;
    c_runtime_long_3c4eb0 = (int64)&c_runtime_data_1a0610;
    c_runtime_long_3c4eb8 = (int64)pointer_4;
    pointer_6 = aUsd_0;
    if (c_runtime_short_1efbc0 == 67)
        pointer_6 = (int16 *)&data_1a055e;
    c_runtime_long_3c4ec0 = (int64)pointer_6;
    pointer_7 = c_runtime_text_1a0538;
    if (c_runtime_short_1efbc0 == 67)
        pointer_7 = (int16 *)&data_1a055e;
    c_runtime_long_3c4ec8 = (int64)pointer_7;
    if (c_runtime_short_1efbc0 == 67) {
        pointer_5 = &data_1a055e;
        pointer_3 = (int16 *)&data_1a055e;
    }
    c_runtime_long_3c4ed0 = (int64)pointer_5;
    text_7 = c_runtime_text_1a05ce;
    if (c_runtime_short_1efbc0 == 67)
        text_7 = (char *)&data_1a055e;
    c_runtime_long_3c4ed8 = (int64)pointer_3;
    c_runtime_long_3c4ee0 = (int64)&data_1a055e;
    value_1 = 0x100010202LL;
    if (c_runtime_short_1efbc0 == 67)
        value_1 = 0x7F7F7F7F7F7F7F7FLL;
    c_runtime_long_3c4ee8 = (int64)text_7;
    c_runtime_long_3c4ea8 = value_1;
    return &c_runtime_long_3c4e58;
}

// Sets or queries the locale of one category or all of them.
int64 setlocale(uint32 arg_1, int64 malloc_2) {
    int64 value_1, value_4, value_5, strchr_2, leading_delimiter_chars;
    int value_2, value_3;
    uint64 strlen_2;
    bool strcmp_2;
    uint32 value_6;
    uint16 *pointer_1;
    char *malloc_3;
    char *text_1;
    char *text_2;
    uint128 buffer_1[18];
    char malloc_4[52];

    if (arg_1 >= 6) {
        set_errno_value(22);
        return 0;
    }
    if (malloc_2) {
        memcpy_import();
        value_2 = arg_1;
        value_6 = arg_1;
        if (arg_1 || (value_2 = 5, (uint32)strncmp())) {
            value_3 = (arg_1 == 0) + arg_1 - 1;
            pointer_1 = &buffer_1[3 * (arg_1 == 0) + 3 * arg_1];
            value_1 = 0;
            while (parse_locale_name((char *)malloc_2, pointer_1)) {
                ++value_3;
                pointer_1 += 24;
                if (value_2 <= value_3)
                    goto LABEL_10;
            }
            return value_1;
        }
        value_1 = 0;
        value_5 = 0;
        while (1) {
            strchr_2 = strchr();
            if (!strchr_2)
                break;
            leading_delimiter_chars = count_leading_delimiter_chars((char *)(strchr_2 + 1), text_15e3f3);
            if ((uint64)(leading_delimiter_chars - 48) <= 0xFFFFFFFFFFFFFFD0LL)
                break;
            memcpy_import();
            malloc_4[leading_delimiter_chars] = 0;
            if (!parse_locale_name(malloc_4, &buffer_1[value_5 + 3]))
                return value_1;
            value_5 += 3;
            if (value_5 == 15) {
            LABEL_10:
                memcpy_import();
                value_4 = 1;
                malloc_3 = (char *)&c_runtime_data_3c4f50;
                text_1 = (char *)&c_runtime_data_1efb60;
                do {
                    strlen_2 = strlen();
                    convert_utf8_to_utf16_a81b7(text_1, strlen_2, malloc_3, 0x30u);
                    strcmp_2 = (uint32)strcmp() == 0;
                    text_2 = malloc_3;
                    if (strcmp_2)
                        text_2 = 0;
                    c_runtime_data_3c5130[value_4++] = text_2;
                    malloc_3 += 96;
                    text_1 += 48;
                } while (value_4 != 6);
                return (int64)build_locale_name_string(value_6);
            }
        }
        return 0;
    }
    return (int64)build_locale_name_string(arg_1);
}

// Returns a category's locale name or joins all categories into one string.
char *build_locale_name_string(uint32 arg_1) {
    bool value_2;
    int64 value_3, value_4, value_5;
    int strcmp_2;
    char *value_1;
    char *text_1;
    char *text_2;

    if (arg_1)
        return (char *)&c_runtime_data_1efb30 + 48 * arg_1;
    value_2 = 1;
    value_3 = 2;
    text_1 = (char *)&c_runtime_data_1efb60;
    do {
        while (!value_2) {
            ++value_3;
            value_2 = 0;
            if (value_3 == 6)
                goto LABEL_10;
        }
        strcmp_2 = strcmp();
        value_2 = strcmp_2 == 0;
        ++value_3;
    } while (value_3 != 6);
    if (!strcmp_2)
        return (char *)&c_runtime_data_1efb60;
LABEL_10:
    value_4 = 1;
    text_2 = (char *)&c_runtime_data_1bba38;
    value_1 = (char *)&c_runtime_data_3c5160;
    value_5 = 0;
    do {
        value_5 += (int)measure_text_length_import();
        ++value_4;
        text_2 += 4;
        text_1 += 48;
    } while (value_4 != 6);
    return value_1;
}

// Recognizes a locale name and picks the C or UTF-8 code page.
bool parse_locale_name(char *malloc_2, uint16 *pointer_1) {
    int64 strchr_2, strchr_3, strlen_2, i;
    bool result, value_1;

    strchr_2 = strchr();
    strchr_3 = strchr_2;
    if (strchr_2)
        strlen_2 = strchr_2 - (uint64)malloc_2;
    else
        strlen_2 = strlen();
    if (!(uint32)strcmp() || !(uint32)strcmp()) {
        *pointer_1 = 67;
        return 1;
    }
    if (strchr_3 && (uint32)strstr() && (uint32)strstr() && (uint32)strstr() && (uint32)strstr() && (uint32)strstr() && (uint32)strcmp()) {
        return 0;
    }
    result = strlen_2 == 0;
    for (i = 0; i != 56; i += 8) {
        while (1) {
            value_1 = !result;
            result = 1;
            if (!value_1)
                goto LABEL_17;
            if (strlen() == strlen_2)
                break;
            i += 8;
            result = 0;
            if (i == 56)
                return result;
        }
        result = (uint32)strcasecmp() == 0;
    LABEL_17:;
    }
    if (!result || (uint64)strlen() > 0x2F)
        return 0;
    if (strlen_2) {
        if (strlen_2 != 21)
            strcasecmp();
    }
    copy_string_bounded_import();
    return 1;
}

// Wide form of setlocale.
void *_wsetlocale(uint32 arg_1, int64 arg_2) {
    uint64 value_1, strlen_2;
    int64 setlocale_2, setlocale_3;
    uint8 *pointer_1;
    void *value_2;
    uint8 malloc_2[320];

    if (arg_2) {
        value_1 = -1;
        while (*(uint16 *)(arg_2 + 2 * value_1++ + 2) != 0)
            ;
        pointer_1 = malloc_2;
        convert_utf16_to_utf8_a7116(arg_2, value_1, malloc_2, 0x12Cu);
    } else {
        pointer_1 = 0;
    }
    setlocale_2 = setlocale(arg_1, pointer_1);
    if (!setlocale_2)
        return 0;
    setlocale_3 = setlocale_2;
    strlen_2 = strlen();
    value_2 = &c_runtime_data_3c5290;
    convert_utf8_to_utf16_a81b7(setlocale_3, strlen_2, &c_runtime_data_3c5290, 0x12Cu);
    return value_2;
}

// Sets the per thread locale switch and returns the old value.
int64 _configthreadlocale(int arg_1) {
    int64 result;

    result = (uint32)c_runtime_int_1efc88;
    if ((uint32)(arg_1 - 1) > 1)
        return arg_1 != 0 ? -1 : (uint32)c_runtime_int_1efc88;
    c_runtime_int_1efc88 = arg_1;
    return result;
}

extern _UNKNOWN inside_ad543;

// Checks the name and creates a locale object. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 _create_locale(int64 arg_1, int64 arg_2) {
    int64 value_1;

    if (!arg_2)
        continue_at(inside_ad543);
    value_1 = -1;
    while (*(uint8 *)(arg_2 + value_1++ + 1) != 0)
        ;
    return (int64)make_locale_from_name(arg_1, arg_2);
}

// Returns the shared locale object if the narrow name is valid. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
void *make_locale_from_name(int64 arg_1, int64 environment_value) {
    uint64 strlen_2;
    bool locale_name;
    void *result;
    char malloc_2[112];
    uint16 buffer_1[24];

    // Never set in the original either: leftovers of the registers.
    strlen_2 = 0;
    if (copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, 0x64u) > 0x63)
        return 0;
    locale_name = parse_locale_name(malloc_2, buffer_1);
    result = 0;
    if (locale_name)
        return &c_runtime_data_3c54f0;
    return result;
}

extern _UNKNOWN inside_ad5b4;

// Checks the wide name and creates a locale object. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 _wcreate_locale(int64 arg_1, int64 arg_2) {
    int64 value_1;

    if (!arg_2)
        continue_at(inside_ad5b4);
    value_1 = -1;
    while (*(uint16 *)(arg_2 + 2 * value_1++ + 2) != 0)
        ;
    return (int64)make_locale_from_wide_name(arg_1, arg_2);
}

// Returns the shared locale object if the wide name is valid. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
void *make_locale_from_wide_name(int64 arg_1, int64 arg_2) {
    uint64 value_1;
    bool locale_name;
    void *result;
    char malloc_2[112];
    uint16 buffer_1[24];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (convert_utf16_to_utf8_a7116(arg_2, value_1, malloc_2, 0x64u) > 0x63)
        return 0;
    locale_name = parse_locale_name(malloc_2, buffer_1);
    result = 0;
    if (locale_name)
        return &c_runtime_data_3c54f0;
    return result;
}

// Returns the shared locale object.
void *_get_current_locale(void) {
    return &c_runtime_data_3c54f0;
}

// Returns the longest character length of the locale.
int64 ___mb_cur_max_func(void) {
    return (uint32)c_runtime_int_1ef938;
}

// Returns the code page 65001.
int64 ___lc_codepage_func(void) {
    return 65001;
}

// Returns zero as the collate code page.
int64 ___lc_collate_cp_func(void) {
    return 0;
}

// Accepts default and UTF-8 code pages only.
int64 _setmbcp(int arg_1) {
    int64 result;

    result = 0;
    if ((uint32)(arg_1 + 4) >= 5 && arg_1 != 65001)
        return refuse_bad_code_page();
    return result;
}

// Returns minus one for another code page.
int64 refuse_bad_code_page(void) {
    set_errno_value(22);
    return 0xFFFFFFFFLL;
}

// Probably: returns the pointer to a runtime table.
void *get_locale_table_pointer(void) {
    return &c_runtime_data_3c5130;
}

// Returns the pointer to the narrow program path.
char **__p__pgmptr(void) {
    ensure_program_path_built();
    return &c_runtime_pointer_1ef950;
}

// Builds the program path once.
int64 ensure_program_path_built(void) {
    int64 result;

    if (!c_runtime_byte_3c5500)
        return build_program_path();
    return result;
}

// Joins the GoodLoader folder and game.exe and makes the wide copy.
int64 build_program_path(void) {
    uint64 strlen_2;

    measure_text_length_import();
    strlen_2 = strlen();
    return convert_utf8_to_utf16_a81b7(&c_runtime_byte_3c5500, strlen_2, &c_runtime_data_3c5550, 0x50u);
}

// Returns the pointer to the wide program path.
uint8 **__p__wpgmptr(void) {
    ensure_program_path_built();
    return &c_runtime_pointer_1ef958;
}

// Writes the narrow program path to the output.
int64 _get_pgmptr(uint64 *pointer_1) {
    uint32 value_1;

    if (pointer_1) {
        ensure_program_path_built();
        *pointer_1 = c_runtime_pointer_1ef950;
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Writes the wide program path to the output.
int64 _get_wpgmptr(uint64 *pointer_1) {
    uint32 value_1;

    if (pointer_1) {
        ensure_program_path_built();
        *pointer_1 = c_runtime_pointer_1ef958;
        return 0;
    } else {
        value_1 = 22;
        set_errno_value(22);
    }
    return value_1;
}

// Switches the %n output on or off and returns the old state.
int64 _set_printf_count_output(int arg_1) {
    int64 result;

    result = (uint8)c_runtime_byte_3c00b0;
    c_runtime_byte_3c00b0 = arg_1 != 0;
    return result;
}

// Returns whether %n output is on.
int64 _get_printf_count_output(void) {
    return (uint8)c_runtime_byte_3c00b0;
}

// Calls Beep.
int64 _beep(uint32 arg_1, int64 arg_2) {
    int64 (*value_1)(char *, int64, uint64, uint64);

    value_1 = (int64 (*)(char *, int64, uint64, uint64))find_builtin_windows_function(aBeep);
    return value_1(aBeep, arg_2, (uint32)arg_2, arg_1);
}

// Calls SetErrorMode.
int64 _seterrormode(uint32 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aSeterrormode);
    return value_1(aSeterrormode, arg_2, value_2, arg_1);
}

// Loads a library with LoadLibraryA.
int64 _loaddll(int64 arg_1, int64 arg_2) {
    int64 value_2;
    int64 (*value_1)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (int64 (*)(char *, int64, int64, int64))find_builtin_windows_function(aLoadlibrarya);
    return value_1(aLoadlibrarya, arg_2, value_2, arg_1);
}

// Frees a library and returns whether it failed.
int64 _unloaddll(int64 arg_1, int64 arg_2) {
    int64 value_2;
    uint32 (*value_1)(char *, int64, int64, int64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_1 = (uint32 (*)(char *, int64, int64, int64))find_builtin_windows_function(aFreelibrary);
    return value_1(aFreelibrary, arg_2, value_2, arg_1) == 0;
}

// Looks up a function by name or number with GetProcAddress.
int64 _getdllprocaddr(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 (*value_1)(char *, int64, int64, int64);

    value_1 = (int64 (*)(char *, int64, int64, int64))find_builtin_windows_function(aGetprocaddress);
    if (arg_2)
        arg_3 = arg_2;
    return value_1(aGetprocaddress, arg_2, arg_3, arg_1);
}

// Returns a table of names used by the function lookup.
char ***get_multibyte_export_table(void) {
    return &c_runtime_pointer_1efc90;
}

// Converts one wide character to bytes.
int64 PC_CALL wcrtomb(int64 arg_1, int64 arg_2, int64 arg_3) {
    return c16rtomb((uint8 *)arg_1, arg_2, (uint64 *)arg_3);
}

// Converts one wide character into a sized buffer.
int64 PC_CALL wcrtomb_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 c16rtomb_2;
    uint32 value_1;
    char value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    char *text_1;
    uint64 *pointer_1;

    text_1 = &value_2;
    if (!arg_2)
        text_1 = 0;
    c16rtomb_2 = c16rtomb(text_1, arg_4, pointer_1);
    if (arg_1)
        *(uint64 *)arg_1 = c16rtomb_2;
    if (c16rtomb_2 == -1) {
        return *(uint32 *)_errno();
    } else {
        value_1 = 0;
        if (arg_2) {
            if (c16rtomb_2 <= arg_3) {
                memcpy_import();
            } else {
                if (arg_3)
                    *(uint8 *)arg_2 = 0;
                return (uint32)set_errno_value(34);
            }
        }
    }
    return value_1;
}

// Returns minus one for a control byte.
int64 _mbbtype(int64 arg_1, int64 arg_2, int64 arg_3, uint8 arg_4) {
    return (uint32) - (arg_4 < 0x20u || arg_4 == 127);
}

// Looks up the mask of a character class name.
int64 PC_CALL wctype(int64 arg_1) {
    int64 value_1;

    value_1 = 1;
    while ((uint32)strcmp()) {
        value_1 += 2;
        if (value_1 == 25)
            return 0;
    }
    return LOW16((&c_runtime_pointer_1f0230)[value_1]);
}

// Looks up a character mapping by name.
int16 PC_CALL wctrans(int64 arg_1) {
    if ((uint32)strcmp())
        return (uint32)strcmp() == 0;
    else
        return 2;
}

// Applies towlower or towupper by mapping number. Careful: this C does not know where the original gets xmm0_8,
// xmm1_8, xmm2_8, xmm3_8, xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 PC_CALL towctrans(int64 arg_1, int64 arg_2) {
    int64 value_1;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6;
    int16 value_2;
    uint32 value_3;
    char *text_1;
    int64 (*value_4)(char *, int64, int64, uint64, double, double, double, double, double, double);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    amount_1 = 0;
    amount_2 = 0;
    amount_3 = 0;
    amount_4 = 0;
    amount_5 = 0;
    amount_6 = 0;
    value_2 = arg_2;
    value_3 = arg_1;
    if (!c_runtime_byte_3c5838) {
        text_1 = aTowlower;
        c_runtime_long_3c5830 = find_builtin_windows_function(aTowlower);
        c_runtime_byte_3c5838 = 1;
    }
    if (c_runtime_byte_3c5848 == 1) {
        value_4 = (int64 (*)(char *, int64, int64, uint64, double, double, double, double, double, double))c_runtime_long_3c5840;
    } else {
        text_1 = aTowupper;
        value_4 = (int64 (*)(char *, int64, int64, uint64, double, double, double, double, double, double))find_builtin_windows_function(
            aTowupper);
        c_runtime_long_3c5840 = (int64)value_4;
        c_runtime_byte_3c5848 = 1;
    }
    if (value_2 != 1)
        value_4 = (int64 (*)(char *, int64, int64, uint64, double, double, double, double, double, double))c_runtime_long_3c5830;
    return value_4(text_1, value_1, arg_2, value_3, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6);
}

// Tests for an ASCII wide character.
int64 iswascii(int64 arg_1, int64 arg_2, int64 arg_3, uint16 arg_4) {
    return arg_4 < 0x80u;
}

// Tests for a wide identifier character.
int64 PC_CALL __iswcsym(int64 arg_1) {
    int64 value_1, value_2;
    uint32 value_3;
    char *text_1;
    uint32 (*value_4)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = arg_1;
    if (c_runtime_byte_3c5858 == 1) {
        value_4 = (uint32 (*)(char *, int64, int64, uint64))c_runtime_long_3c5850;
    } else {
        text_1 = aIswctype;
        value_4 = (uint32 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aIswctype);
        c_runtime_long_3c5850 = (int64)value_4;
        c_runtime_byte_3c5858 = 1;
    }
    LOW16(value_1) = 263;
    return (value_4(text_1, value_2, value_1, value_3) != 0) | (uint8)((uint16)value_3 == 95);
}

// Tests for a wide character that may start an identifier.
int64 PC_CALL __iswcsymf(int64 arg_1) {
    int64 value_1, value_2;
    uint32 value_3;
    char *text_1;
    uint32 (*value_4)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_2 = 0;
    value_3 = arg_1;
    if (c_runtime_byte_3c5868 == 1) {
        value_4 = (uint32 (*)(char *, int64, int64, uint64))c_runtime_long_3c5860;
    } else {
        text_1 = aIswctype;
        value_4 = (uint32 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aIswctype);
        c_runtime_long_3c5860 = (int64)value_4;
        c_runtime_byte_3c5868 = 1;
    }
    LOW16(value_1) = 259;
    return (value_4(text_1, value_2, value_1, value_3) != 0) | (uint8)((uint16)value_3 == 95);
}

// Converts a number to digits in the thread's buffer.
int64 PC_CALL _ecvt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    int64 value_2;
    char *text_1;

    value_1 = arg_2;
    text_1 = _errno();
    value_2 = 0;
    if (!(uint32)((int64 (*)())convert_number_to_digits)(text_1 + 185, 400, value_1, arg_3, arg_4, 0))
        return (int64)(_errno() + 185);
    return value_2;
}

// Converts a number to fixed digits in the thread's buffer.
int64 PC_CALL _fcvt(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint32 value_1;
    char *text_1;

    value_1 = arg_2;
    text_1 = _errno();
    if ((uint32)((int64 (*)())convert_number_to_digits)(text_1 + 185, 400, value_1, arg_3, arg_4, 1))
        return 0;
    else
        return (int64)(_errno() + 185);
}

// Formats a number with given precision into a buffer. Careful: this C does not know where the original gets
// xmm0_8 from; the ELF uses the exact code.
int64 PC_CALL _gcvt(int64 arg_1, int64 arg_2, int64 arg_3) {
    double amount_1;
    int format_general_number_2;
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    format_general_number_2 = format_general_number((uint8 *)arg_3, 0x190u, arg_2, amount_1);
    value_1 = 0;
    if (!format_general_number_2)
        return arg_3;
    return value_1;
}

// Converts a number to digits into a sized buffer.
int64 PC_CALL _ecvt_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    return ((int64 (*)())convert_number_to_digits)(arg_1, arg_2, (uint32)arg_4, value_1, value_2, 0);
}

// Converts a number to fixed digits into a sized buffer.
int64 PC_CALL _fcvt_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    return ((int64 (*)())convert_number_to_digits)(arg_1, arg_2, (uint32)arg_4, value_1, value_2, 1);
}

// Formats a number into a sized buffer. Careful: this C does not know where the original gets xmm2_8 from; the
// ELF uses the exact code.
int64 PC_CALL _gcvt_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double amount_1;

    // Never set in the original either: leftovers of the registers.
    amount_1 = 0;
    return format_general_number((uint8 *)arg_1, arg_2, (uint32)arg_4, amount_1);
}

// Converts one UTF-8 character to UTF-16, returning surrogates over two calls.
uint64 mbrtowc(uint16 *pointer_1, int64 arg_1, int64 arg_2, uint32 *pointer_2) {
    uint64 result;
    uint32 value_1;
    uint32 *pointer_3;
    uint32 buffer_1[5];

    pointer_3 = (uint32 *)&c_runtime_data_3c5800;
    if (pointer_2)
        pointer_3 = pointer_2;
    if (arg_1) {
        if (*((uint16 *)pointer_3 + 3) == 0xFFFF) {
            if (pointer_1)
                *pointer_1 = *(uint16 *)pointer_3;
            *(uint64 *)pointer_3 = 0;
            return -3;
        } else {
            result = decode_utf8_restartable(buffer_1, (uint8 *)arg_1, arg_2, pointer_3);
            if (result <= 0xFFFFFFFFFFFFFFFDLL) {
                value_1 = buffer_1[0];
                if (buffer_1[0] >= (uint32)0x10000LL) {
                    *pointer_3 = buffer_1[0] & 0x3FF | 0xDC00;
                    pointer_3[1] = -65536;
                    value_1 = (value_1 >> 10) + 55232;
                }
                if (pointer_1)
                    *pointer_1 = value_1;
                if (!value_1)
                    return 0;
            }
        }
    } else {
        *(uint64 *)pointer_3 = 0;
        return 0;
    }
    return result;
}

// Converts one UTF-8 character to a code point. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
uint64 mbrtoc32(uint32 *pointer_1, int64 arg_1, int64 arg_2, uint64 *pointer_2) {
    int64 value_1;
    bool value_2;
    uint64 result;
    uint32 value_3;
    uint32 *pointer_3;
    uint32 buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    buffer_1[0] = HIGH32(value_1);
    value_2 = pointer_2 == 0;
    pointer_3 = (uint32 *)&c_runtime_data_3c5808;
    if (!value_2)
        pointer_3 = (uint32 *)pointer_2;
    if (arg_1) {
        result = decode_utf8_restartable(buffer_1, (uint8 *)arg_1, arg_2, pointer_3);
        if (result <= 0xFFFFFFFFFFFFFFFDLL) {
            value_3 = buffer_1[0];
            if (pointer_1)
                *pointer_1 = buffer_1[0];
            if (!value_3)
                return 0;
        }
    } else {
        *(uint64 *)pointer_3 = 0;
        return 0;
    }
    return result;
}

// Returns the byte length of the next character.
int64 mbrlen(int64 arg_1, int64 arg_2, void *pointer_1) {
    uint32 *pointer_2;

    pointer_2 = (uint32 *)&c_runtime_data_3c5810;
    if (pointer_1)
        pointer_2 = (uint32 *)pointer_1;
    return mbrtowc(0, arg_1, arg_2, pointer_2);
}

// Converts one UTF-16 unit to UTF-8, joining surrogate pairs.
int64 c16rtomb(uint8 *pointer_1, uint16 arg_1, uint64 *pointer_2) {
    bool value_1;
    uint32 value_2, value_5;
    int value_3;
    int64 value_4, result;
    uint64 value_6;
    Vec128 vector_1, vector_2, vector_3, si128, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        vector_39, vector_40, vector_41;
    Vec128 vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52,
        vector_53, vector_54, vector_55;
    Vec128 vector_56, vector_57;
    uint64 *pointer_3;

    value_1 = pointer_2 == 0;
    pointer_3 = &c_runtime_data_3c5818;
    if (!value_1)
        pointer_3 = pointer_2;
    if (pointer_1) {
        value_2 = arg_1;
        value_3 = arg_1 & 0xFC00;
        value_4 = *(uint32 *)pointer_3;
        if ((value_3 == 56320) != ((uint32)value_4 == 0)) {
            if (value_3 == 55296) {
                *(uint32 *)pointer_3 = value_2;
                return 0;
            } else {
                value_5 = value_2 + ((uint32)value_4 << 10) - 56613888;
                if (value_3 != 56320)
                    value_5 = value_2;
                if (pointer_3)
                    *pointer_3 = 0;
                result = 1;
                if (value_5 > (uint32)0x10FFFFLL || ((uint32)&data_1ff800 & value_5) == 0xD800) {
                    return return_encoding_error();
                } else if (value_5 > 0x7F) {
                    value_6 = 1;
                    if (value_5 >= 0x800)
                        value_6 = ((value_5 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                    *pointer_1 = (0x7F80u >> value_6) | (value_5 >> (6 * value_6));
                    vector_1 = mm_shuffle_epi32(mm_cvtsi32_si128(value_6), 0);
                    vector_2 = mm_xor_si128(mm_shuffle_epi32((Vec128)(value_6 - 1), 68), (Vec128)block_16c1e0);
                    vector_3 = mm_shuffle_epi32(vector_2, 160);
                    si128 = mm_load_si128((const Vec128 *)&c_runtime_block_16bcb0);
                    vector_4 = mm_shuffle_epi32(vector_2, 245);
                    vector_5 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(si128, 245), vector_4),
                                            mm_cmpgt_epi32(mm_shuffle_epi32(si128, 160), vector_3));
                    vector_6 = mm_xor_si128(mm_shufflelo_epi16(vector_5, 232), (Vec128)-1LL);
                    vector_7 = mm_packs_epi32(vector_6, vector_6);
                    vector_8 = mm_add_epi32(mm_load_si128((const Vec128 *)&c_runtime_block_16bcc0), vector_1);
                    if ((mm_cvtsi128_si32(vector_7) & 1) != 0)
                        pointer_1[1] = (value_5 >> (6 * mm_cvtsi128_si32(vector_8))) & 0x3F | 0x80;
                    vector_9 = mm_xor_si128(mm_packs_epi32(vector_5, vector_5), (Vec128)-1LL);
                    vector_10 = mm_packs_epi32(vector_9, vector_9);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_10, vector_10), 1) & 1) != 0)
                        pointer_1[2] = (value_5 >> (6 * mm_extract_epi32(vector_8, 1))) & 0x3F | 0x80;
                    vector_11 = mm_load_si128((const Vec128 *)&c_runtime_block_16bd70);
                    vector_12 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_11, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_11, 160), vector_3));
                    vector_13 = mm_xor_si128(mm_packs_epi32(vector_7, vector_12), (Vec128)-1LL);
                    vector_14 = mm_packs_epi32(vector_13, vector_13);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_14, vector_14), 2) & 1) != 0)
                        pointer_1[3] = (value_5 >> (6 * mm_extract_epi32(vector_8, 2))) & 0x3F | 0x80;
                    vector_15 = mm_xor_si128(mm_shufflehi_epi16(vector_12, 132), (Vec128)-1LL);
                    vector_16 = mm_packs_epi32(vector_15, vector_15);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_16, vector_16), 3) & 1) != 0)
                        pointer_1[4] = (value_5 >> (6 * mm_extract_epi32(vector_8, 3))) & 0x3F | 0x80;
                    vector_17 = mm_add_epi32(mm_load_si128((const Vec128 *)&c_runtime_block_16b5e0), vector_1);
                    vector_18 = mm_load_si128((const Vec128 *)&c_runtime_block_16c2c0);
                    vector_19 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_18, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_18, 160), vector_3));
                    vector_20 = mm_xor_si128(mm_shufflelo_epi16(vector_19, 232), (Vec128)-1LL);
                    vector_21 = mm_packs_epi32(vector_20, vector_20);
                    vector_22 = mm_packs_epi16(vector_21, vector_21);
                    if ((mm_extract_epi8(vector_22, 4) & 1) != 0)
                        pointer_1[5] = (value_5 >> (6 * mm_cvtsi128_si32(vector_17))) & 0x3F | 0x80;
                    vector_23 = mm_xor_si128(mm_packs_epi32(vector_19, vector_19), (Vec128)-1LL);
                    vector_24 = mm_packs_epi32(vector_23, vector_23);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_24, vector_24), 5) & 1) != 0)
                        pointer_1[6] = (value_5 >> (6 * mm_extract_epi32(vector_17, 1))) & 0x3F | 0x80;
                    vector_25 = mm_load_si128((const Vec128 *)&c_runtime_block_16bef0);
                    vector_26 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_25, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_25, 160), vector_3));
                    vector_27 = mm_xor_si128(mm_packs_epi32(vector_22, vector_26), (Vec128)-1LL);
                    vector_28 = mm_packs_epi32(vector_27, vector_27);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_28, vector_28), 6) & 1) != 0)
                        pointer_1[7] = (value_5 >> (6 * mm_extract_epi32(vector_17, 2))) & 0x3F | 0x80;
                    vector_29 = mm_xor_si128(mm_shufflehi_epi16(vector_26, 132), (Vec128)-1LL);
                    vector_30 = mm_packs_epi32(vector_29, vector_29);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_30, vector_30), 7) & 1) != 0)
                        pointer_1[8] = (value_5 >> (6 * mm_extract_epi32(vector_17, 3))) & 0x3F | 0x80;
                    vector_31 = mm_add_epi32(mm_load_si128((const Vec128 *)&c_runtime_block_16c0c0), vector_1);
                    vector_32 = mm_load_si128((const Vec128 *)&c_runtime_block_16b500);
                    vector_33 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_32, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_32, 160), vector_3));
                    vector_34 = mm_xor_si128(mm_shufflelo_epi16(vector_33, 232), (Vec128)-1LL);
                    vector_35 = mm_packs_epi32(vector_34, vector_34);
                    vector_36 = mm_packs_epi16(vector_35, vector_35);
                    if ((mm_extract_epi8(vector_36, 8) & 1) != 0)
                        pointer_1[9] = (value_5 >> (6 * mm_cvtsi128_si32(vector_31))) & 0x3F | 0x80;
                    vector_37 = mm_xor_si128(mm_packs_epi32(vector_33, vector_33), (Vec128)-1LL);
                    vector_38 = mm_packs_epi32(vector_37, vector_37);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_38, vector_38), 9) & 1) != 0)
                        pointer_1[10] = (value_5 >> (6 * mm_extract_epi32(vector_31, 1))) & 0x3F | 0x80;
                    vector_39 = mm_load_si128((const Vec128 *)&c_runtime_block_16bd00);
                    vector_40 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_39, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_39, 160), vector_3));
                    vector_41 = mm_xor_si128(mm_packs_epi32(vector_36, vector_40), (Vec128)-1LL);
                    vector_42 = mm_packs_epi32(vector_41, vector_41);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_42, vector_42), 10) & 1) != 0)
                        pointer_1[11] = (value_5 >> (6 * mm_extract_epi32(vector_31, 2))) & 0x3F | 0x80;
                    vector_43 = mm_xor_si128(mm_shufflehi_epi16(vector_40, 132), (Vec128)-1LL);
                    vector_44 = mm_packs_epi32(vector_43, vector_43);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_44, vector_44), 11) & 1) != 0)
                        pointer_1[12] = (value_5 >> (6 * mm_extract_epi32(vector_31, 3))) & 0x3F | 0x80;
                    vector_45 = mm_add_epi32(vector_1, (Vec128)c_runtime_block_16b800);
                    vector_46 = mm_load_si128((const Vec128 *)&c_runtime_block_16b440);
                    vector_47 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_46, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_46, 160), vector_3));
                    vector_48 = mm_xor_si128(mm_shufflelo_epi16(vector_47, 232), (Vec128)-1LL);
                    vector_49 = mm_packs_epi32(vector_48, vector_48);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_49, vector_49), 12) & 1) != 0)
                        pointer_1[13] = (value_5 >> (6 * mm_cvtsi128_si32(vector_45))) & 0x3F | 0x80;
                    vector_50 = mm_xor_si128(mm_packs_epi32(vector_47, vector_47), (Vec128)-1LL);
                    vector_51 = mm_packs_epi32(vector_50, vector_50);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_51, vector_51), 13) & 1) != 0)
                        pointer_1[14] = (value_5 >> (6 * mm_extract_epi32(vector_45, 1))) & 0x3F | 0x80;
                    vector_52 = mm_load_si128((const Vec128 *)&c_runtime_block_16be30);
                    vector_53 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_52, 245), vector_4),
                                             mm_cmpgt_epi32(mm_shuffle_epi32(vector_52, 160), vector_3));
                    vector_54 = mm_xor_si128(mm_packs_epi32(vector_52, vector_53), (Vec128)-1LL);
                    vector_55 = mm_packs_epi32(vector_54, vector_54);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_55, vector_55), 14) & 1) != 0)
                        pointer_1[15] = (value_5 >> (6 * mm_extract_epi32(vector_45, 2))) & 0x3F | 0x80;
                    vector_56 = mm_xor_si128(mm_shufflehi_epi16(vector_53, 132), (Vec128)-1LL);
                    vector_57 = mm_packs_epi32(vector_56, vector_56);
                    if ((mm_extract_epi8(mm_packs_epi16(vector_57, vector_57), 15) & 1) != 0)
                        pointer_1[16] = (value_5 >> (6 * mm_extract_epi32(vector_45, 3))) & 0x3F | 0x80;
                    do_nothing_after_encoding();
                } else {
                    *pointer_1 = value_5;
                }
            }
        } else {
            return fail_incomplete_surrogate(pointer_1, value_4, pointer_3);
        }
    } else {
        *pointer_3 = 0;
        return 1;
    }
    return result;
}

// Clears the state and returns the conversion error.
int64 fail_incomplete_surrogate(int64 arg_1, int64 arg_2, uint64 *pointer_1) {
    *pointer_1 = 0;
    set_errno_value(42);
    return -1;
}

// Returns minus one.
int64 return_encoding_error(void) {
    set_errno_value(42);
    return -1;
}

// Probably: empty routine called while encoding.
void do_nothing_after_encoding(void) {
    ;
}

// Converts a multibyte string to wide text with restartable state.
uint64 mbsrtowcs(int64 arg_1, int64 *pointer_1, uint64 arg_2, void *pointer_2) {
    int64 value_1;
    uint64 value_2, mbrtowc_2;
    uint32 *pointer_3;
    uint16 buffer_1[21];

    pointer_3 = (uint32 *)&c_runtime_data_3c5820;
    if (pointer_2)
        pointer_3 = (uint32 *)pointer_2;
    value_1 = *pointer_1;
    if (!arg_1 || arg_2) {
        value_2 = 0;
        while (1) {
            mbrtowc_2 = mbrtowc(buffer_1, value_1, 4, pointer_3);
            if (mbrtowc_2 >= 0xFFFFFFFFFFFFFFFELL) {
                value_2 = -1;
                if (arg_1)
                    goto LABEL_20;
                return value_2;
            }
            if (arg_1)
                *(uint16 *)(arg_1 + 2 * value_2) = buffer_1[0];
            if (mbrtowc_2 != -3) {
                if (!mbrtowc_2) {
                    if (!arg_1)
                        return value_2;
                    value_1 = 0;
                    goto LABEL_20;
                }
                value_1 += mbrtowc_2;
            }
            ++value_2;
            if (arg_1 && value_2 >= arg_2)
                goto LABEL_20;
        }
    }
    value_2 = 0;
LABEL_20:
    *pointer_1 = value_1;
    return value_2;
}

// Converts a wide string to multibyte text with restartable state.
int64 wcsrtombs(int64 arg_1, uint16 **pointer_1, uint64 arg_2, int64 *pointer_2) {
    int64 value_1, value_2, value_3, c16rtomb_4, c16rtomb_5;
    uint64 c16rtomb_2, c16rtomb_3;
    uint16 value_4;
    int64 *pointer_3;
    uint16 *pointer_4;
    uint8 buffer_1[44];

    pointer_3 = (int64 *)&c_runtime_data_3c5828;
    if (pointer_2)
        pointer_3 = pointer_2;
    pointer_4 = *pointer_1;
    value_1 = *pointer_3;
    c16rtomb_2 = c16rtomb(buffer_1, **pointer_1, pointer_3);
    if (c16rtomb_2 == -1) {
        value_3 = arg_1;
    } else {
        value_2 = arg_1;
        if (arg_1 && c16rtomb_2 > arg_2) {
            c16rtomb_3 = 0;
        LABEL_16:
            *pointer_3 = value_1;
            c16rtomb_4 = c16rtomb_3;
            goto LABEL_19;
        }
        c16rtomb_4 = 0;
        while (1) {
            c16rtomb_3 = c16rtomb_2;
            if (value_2) {
                memcpy_import();
                if (!*pointer_4) {
                    pointer_4 = 0;
                    goto LABEL_19;
                }
            } else if (!*pointer_4) {
                return c16rtomb_4;
            }
            value_1 = *pointer_3;
            value_4 = pointer_4[1];
            ++pointer_4;
            c16rtomb_5 = c16rtomb(buffer_1, value_4, pointer_3);
            if (c16rtomb_5 == -1)
                break;
            c16rtomb_2 = c16rtomb_3 + c16rtomb_5;
            c16rtomb_4 = c16rtomb_3;
            value_2 = arg_1;
            if (arg_1) {
                c16rtomb_4 = c16rtomb_3;
                if (c16rtomb_2 > arg_2)
                    goto LABEL_16;
            }
        }
        value_3 = arg_1;
    }
    c16rtomb_4 = -1;
    if (value_3)
    LABEL_19:
        *pointer_1 = pointer_4;
    return c16rtomb_4;
}

// Converts to wide text with a sized buffer and checks.
int64 mbsrtowcs_s(uint64 *pointer_1, uint16 *pointer_2, uint64 arg_1, uint64 *pointer_3, uint64 arg_2, int64 *pointer_4) {
    uint64 value_1, mbsrtowcs_2, value_4;
    int64 value_2, value_3, value_6;
    uint32 value_5;
    int64 buffer_1[6];

    value_1 = arg_1;
    if (pointer_1)
        *pointer_1 = 0;
    if (!pointer_3 || !*pointer_3 || (pointer_2 == 0) == (arg_1 != 0))
        return set_errno_value(22);
    buffer_1[0] = *pointer_3;
    if (pointer_4)
        value_2 = *pointer_4;
    else
        value_2 = 0;
    value_6 = value_2;
    if (!pointer_2) {
        value_5 = 0;
        mbsrtowcs_2 = mbsrtowcs(0, buffer_1, 0, &value_6);
        if (mbsrtowcs_2 != -1)
            goto LABEL_25;
        return *(uint32 *)_errno();
    }
    if (arg_2 < arg_1)
        arg_1 = arg_2;
    mbsrtowcs_2 = mbsrtowcs(pointer_2, buffer_1, arg_1, pointer_4);
    if (mbsrtowcs_2 == -1) {
        *pointer_2 = 0;
        return *(uint32 *)_errno();
    }
    value_3 = buffer_1[0];
    if (mbsrtowcs_2 != value_1 || !buffer_1[0]) {
        value_5 = 0;
        pointer_2[mbsrtowcs_2] = 0;
        *pointer_3 = value_3;
    LABEL_25:
        if (pointer_1)
            *pointer_1 = mbsrtowcs_2 + 1;
        return value_5;
    }
    value_4 = 0;
    if (arg_2 == -1)
        value_4 = value_1 - 1;
    pointer_2[value_4] = 0;
    if (arg_2 != -1)
        return set_errno_value(34);
    *pointer_3 = value_3;
    value_5 = 80;
    if (pointer_1)
        *pointer_1 = value_1;
    return value_5;
}

// Converts to multibyte text with a sized buffer and checks.
int64 wcsrtombs_s(uint64 *pointer_1, uint8 *pointer_2, uint64 arg_1, uint64 *pointer_3, uint64 arg_2, int64 *pointer_4) {
    uint64 value_1, value_3;
    int64 value_2, wcsrtombs_2, value_5;
    uint32 value_4;
    uint16 *pointer_5;
    uint16 *buffer_1[6];

    value_1 = arg_1;
    if (pointer_1)
        *pointer_1 = 0;
    if (!pointer_3 || !*pointer_3 || (pointer_2 == 0) == (arg_1 != 0))
        return set_errno_value(22);
    buffer_1[0] = *(uint16 **)pointer_3;
    if (pointer_4)
        value_2 = *pointer_4;
    else
        value_2 = 0;
    value_5 = value_2;
    if (!pointer_2) {
        value_4 = 0;
        wcsrtombs_2 = wcsrtombs(0, buffer_1, 0, &value_5);
        if (wcsrtombs_2 != -1)
            goto LABEL_25;
        return *(uint32 *)_errno();
    }
    if (arg_2 < arg_1)
        arg_1 = arg_2;
    wcsrtombs_2 = wcsrtombs(pointer_2, buffer_1, arg_1, pointer_4);
    if (wcsrtombs_2 == -1) {
        *pointer_2 = 0;
        return *(uint32 *)_errno();
    }
    pointer_5 = buffer_1[0];
    if (wcsrtombs_2 != value_1 || !buffer_1[0]) {
        value_4 = 0;
        pointer_2[wcsrtombs_2] = 0;
        *pointer_3 = pointer_5;
    LABEL_25:
        if (pointer_1)
            *pointer_1 = wcsrtombs_2 + 1;
        return value_4;
    }
    value_3 = 0;
    if (arg_2 == -1)
        value_3 = value_1 - 1;
    pointer_2[value_3] = 0;
    if (arg_2 != -1)
        return set_errno_value(34);
    *pointer_3 = pointer_5;
    value_4 = 80;
    if (pointer_1)
        *pointer_1 = value_1;
    return value_4;
}

// Returns the next byte position.
int64 _mbsinc(int64 arg_1) {
    return arg_1 + 1;
}

// Returns the previous byte position or null.
uint64 _mbsdec(uint64 arg_1, uint64 arg_2) {
    uint64 result;

    result = 0;
    if (arg_2 > arg_1)
        return arg_2 - 1;
    return result;
}

// Returns the byte at the pointer.
int64 _mbsnextc(uint8 *pointer_1) {
    return *pointer_1;
}

// Advances up to a count of bytes without passing the end.
int64 _mbsninc(int64 arg_1, int64 arg_2) {
    int64 value_1;

    if (!arg_1)
        return 0;
    value_1 = 0;
    if (arg_2) {
        while (AT(uint8, arg_1, value_1)) {
            if (arg_2 == ++value_1) {
                value_1 = arg_2;
                return value_1 + arg_1;
            }
        }
    }
    return value_1 + arg_1;
}

// Counts bytes up to a limit.
int64 _mbsnbcnt(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1 && arg_2) {
        result = 0;
        while (AT(uint8, arg_1, result)) {
            if (arg_2 == ++result)
                return arg_2;
        }
    }
    return result;
}

// Counts wide characters up to a limit.
int64 _wcsncnt(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1 && arg_2) {
        result = 0;
        while (*(uint16 *)(arg_1 + 2 * result)) {
            if (arg_2 == ++result)
                return arg_2;
        }
    }
    return result;
}

// Counts UTF-8 characters within a byte limit.
int64 _mbstrnlen(int64 environment_value, uint64 arg_1) {
    int64 value_1;
    uint64 strlen_2;
    uint64 buffer_1[5];

    buffer_1[0] = 0;
    value_1 = 0;
    if (environment_value && arg_1) {
        strlen_2 = 0;
        while (AT(uint8, environment_value, strlen_2)) {
            if (arg_1 == ++strlen_2) {
                strlen_2 = arg_1;
                goto LABEL_8;
            }
        }
        if (!strlen_2)
            return 0;
    LABEL_8:
        value_1 = 0;
        do {
            decode_utf8_character(environment_value, strlen_2, (int64 *)buffer_1);
            ++value_1;
        } while (buffer_1[0] < strlen_2);
    }
    return value_1;
}

// Returns the first character not in the set.
uint8 *_mbsspnp(uint8 *pointer_1, int64 arg_1) {
    uint8 *value_1;

    if (!*pointer_1)
        return 0;
    value_1 = pointer_1;
    while (strchr()) {
        if (!*++value_1)
            return 0;
    }
    return value_1;
}

// Copies one byte character.
char _mbccpy(char *text_1, char *text_2) {
    char result;

    result = *text_2;
    *text_1 = *text_2;
    return result;
}

// Copies one byte character with checks.
int64 _mbccpy_s(uint8 *pointer_1, int64 arg_1, uint32 *pointer_2, uint8 *pointer_3) {
    if (!pointer_1 || !arg_1 || !pointer_3)
        return set_errno_value(22);
    *pointer_1 = *pointer_3;
    if (pointer_2)
        *pointer_2 = 1;
    return 0;
}

// Returns whether the byte at a position is a control byte.
int64 _mbsbtype(int64 arg_1, uint64 arg_2) {
    int64 result;
    uint64 value_1;

    result = 0xFFFFFFFFLL;
    if (arg_2 != -1) {
        value_1 = 0;
        while (AT(uint8, arg_1, value_1)) {
            if (arg_2 + 1 == ++value_1) {
                value_1 = arg_2 + 1;
                break;
            }
        }
        if (value_1 > arg_2)
            return (uint32) - (AT(uint8, arg_1, arg_2) < 0x20u || AT(uint8, arg_1, arg_2) == 127);
    }
    return result;
}

// Lowers an ASCII letter.
int64 _mbctolower(uint32 arg_1) {
    int64 result;

    result = arg_1 + 32;
    if (arg_1 - 65 >= 0x1A)
        return arg_1;
    return result;
}

// Uppers an ASCII letter.
int64 _mbctoupper(uint32 arg_1) {
    int64 result;

    result = arg_1 - 32;
    if (arg_1 - 97 >= 0x1A)
        return arg_1;
    return result;
}

// Returns the character unchanged.
int64 _mbctohira(uint32 arg_1) {
    return arg_1;
}

// Reports that a byte is never a lead byte.
int64 _ismbblead(void) {
    return 0;
}

// Returns the pointer to the byte type table.
uint8 **__p__mbctype(void) {
    return &c_runtime_pointer_1f0220;
}

// Returns the pointer to the byte case table.
uint8 **__p__mbcasemap(void) {
    return &c_runtime_pointer_1f0228;
}

// Keeps the low seven bits.
int64 __toascii(char arg_1) {
    return arg_1 & 0x7F;
}

// Tests for an identifier character.
int64 __iscsym(int arg_1) {
    return ((arg_1 | 0x20u) - 97 < 0x1A) | (uint8)(arg_1 == 95 || (uint32)(arg_1 - 48) < 0xA);
}

// Tests for a character that may start an identifier.
int64 __iscsymf(int arg_1) {
    return ((arg_1 | 0x20u) - 97 < 0x1A) | (uint8)(arg_1 == 95);
}

// Produces digit string, exponent and sign for the ecvt and fcvt family.
int64 convert_number_to_digits(uint8 *pointer_1, uint64 arg_1, int arg_2, int *pointer_2, int *pointer_3, char arg_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    char value_1, value_9, value_10;
    uint32 value_2;
    uint64 value_3, value_5, value_7, value_8, value_11;
    double amount_1, amount_2;
    int64 strchr_3;
    int value_4, forward_to_libc_1a8_2, value_6, value_12;
    Vec128 vector_2;
    char *strchr_2;
    char *text_1;
    uint8 buffer_1[400];

    if (!pointer_1 || !arg_1 || !pointer_2 || !pointer_3)
        return set_errno_value(22);
    *pointer_1 = 0;
    *pointer_2 = 0;
    *pointer_3 = mm_movemask_pd(vector_1) & 1;
    vector_2 = vector_1;
    value_12 = arg_2;
    measure_text_length_import();
    value_1 = value_9;
    if ((uint8)(value_9 - 58) > 0xF5u) {
        value_11 = arg_1;
        strchr_2 = (char *)strchr();
        if (&value_9 == strchr_2) {
            value_3 = 0;
            amount_1 = vector_2.m128d_f64[0];
        } else {
            text_1 = &value_10;
            value_3 = 0;
            amount_1 = vector_2.m128d_f64[0];
            do {
                if (value_1 == 46) {
                    if (arg_3)
                        *pointer_2 = value_3;
                } else {
                    buffer_1[value_3++] = value_1;
                }
                if (text_1 == strchr_2)
                    break;
                value_1 = *text_1++;
            } while (value_1);
        }
        if (arg_3) {
            strchr_3 = strchr();
            value_4 = value_12;
            if (!strchr_3)
                *pointer_2 = value_3;
            forward_to_libc_1a8_2 = 0;
            amount_2 = vector_2.m128d_f64[0];
            if (value_3) {
                value_5 = 0;
                while (buffer_1[value_5] == 48) {
                    value_6 = *pointer_2;
                    if (amount_2 == 0.0 && value_5 >= value_6)
                        break;
                    ++value_5;
                    *pointer_2 = value_6 - 1;
                    if (value_3 == value_5) {
                        value_5 = value_3;
                        break;
                    }
                }
            } else {
                value_5 = 0;
            }
            value_7 = value_3;
            if (amount_2 != 0.0)
                goto LABEL_38;
        } else {
            value_4 = value_12;
            if (amount_1 == 0.0)
                forward_to_libc_1a8_2 = 0;
            else
                forward_to_libc_1a8_2 = forward_to_libc_1a8((int64)(strchr_2 + 1)) + 1;
            value_7 = 0;
            value_5 = 0;
        }
        *pointer_2 = forward_to_libc_1a8_2;
    LABEL_38:
        if (value_4 <= 0)
            value_3 = value_7;
        value_8 = value_3 - value_5;
        if (value_8 >= value_11) {
            return (uint32)set_errno_value(34);
        } else {
            memcpy_import();
            pointer_1[value_8] = 0;
            return 0;
        }
    }
    *pointer_2 = 1;
    value_2 = 0;
    if ((int)measure_text_length_import() >= (int)arg_1)
        return set_errno_value(34);
    return value_2;
}

// Formats a number in general form, keeping a decimal point.
int64 format_general_number(uint8 *pointer_1, uint64 arg_1, int64 arg_2, double amount_1) {
    int text_length_import;
    int64 strchr_2, strchr_3, value_1;
    uint16 buffer_1[224];

    if (!pointer_1 || !arg_1)
        return set_errno_value(22);
    text_length_import = measure_text_length_import();
    if (find_first_delimiter_char(buffer_1, aEn)) {
        strchr_2 = strchr();
        if (strchr_2) {
            strchr_3 = strchr_2;
            forward_to_libc_1a8(strchr_2 + 1);
            snprintf();
            text_length_import = strchr_3 - (uint64)buffer_1 + measure_text_length_import();
        }
    } else {
        value_1 = text_length_import++;
        *(uint16 *)((char *)buffer_1 + value_1) = 46;
    }
    if (text_length_import >= arg_1) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Parses a double with strtod and reports overflow or underflow.
int64 _atodbl(double *pointer_1, int64 arg_1) {
    int value_1, value_2;
    double amount_1;
    int64 result;
    double *pointer_2;

    pointer_2 = pointer_1;
    if (!c_runtime_byte_3c5878) {
        pointer_1 = (double *)aStrtod;
        c_runtime_long_3c5870 = (double (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aStrtod);
        c_runtime_byte_3c5878 = 1;
    }
    value_1 = *(uint32 *)_errno();
    *(uint32 *)_errno() = 0;
    amount_1 = c_runtime_long_3c5870(pointer_1, arg_1, 0, arg_1);
    value_2 = *(uint32 *)_errno();
    *(uint32 *)_errno() = value_1;
    *pointer_2 = amount_1;
    result = (uint32)(AS_DOUBLE(*(uint64 *)&amount_1 & block_16b0e0) < *(double *)&long_16d0d0) + 3;
    if (value_2 != 34)
        return 0;
    return result;
}

// Parses a float with strtod and reports range errors.
int64 _atoflt(float *pointer_1, int64 arg_1) {
    int value_1, value_2;
    float amount_1;
    int64 result;
    double amount_2;
    float *pointer_2;

    pointer_2 = pointer_1;
    if (!c_runtime_byte_3c5888) {
        pointer_1 = (float *)aStrtod;
        c_runtime_long_3c5880 = (double (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aStrtod);
        c_runtime_byte_3c5888 = 1;
    }
    value_1 = *(uint32 *)_errno();
    *(uint32 *)_errno() = 0;
    amount_2 = c_runtime_long_3c5880(pointer_1, arg_1, 0, arg_1);
    value_2 = *(uint32 *)_errno();
    *(uint32 *)_errno() = value_1;
    amount_1 = amount_2;
    *pointer_2 = amount_1;
    result = 4 * (uint32)(value_2 == 34);
    if (AS_FLOAT(LOW32(amount_1) & block_16bde0) >= *(float *)&int_16c7dc)
        result = 3;
    if (AS_DOUBLE(*(uint64 *)&amount_2 & block_16b0e0) >= *(double *)&long_16d0d0)
        return 3;
    return result;
}

// Parses a long double with strtod and reports range errors.
int64 _atoldbl(long double *pointer_1, int64 arg_1) {
    int value_2, value_3;
    double amount_1;
    bool value_4;
    int64 result;
    long double *value_1;

    value_1 = pointer_1;
    if (!c_runtime_byte_3c5898) {
        pointer_1 = (long double *)aStrtod;
        c_runtime_long_3c5890 = (double (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aStrtod);
        c_runtime_byte_3c5898 = 1;
    }
    value_2 = *(uint32 *)_errno();
    *(uint32 *)_errno() = 0;
    amount_1 = c_runtime_long_3c5890(pointer_1, arg_1, 0, arg_1);
    value_3 = *(uint32 *)_errno();
    *(uint32 *)_errno() = value_2;
    value_4 = AS_DOUBLE(*(uint64 *)&amount_1 & block_16b0e0) < *(double *)&long_16d0d0;
    *value_1 = amount_1;
    result = (uint32)value_4 + 3;
    if (value_3 != 34)
        return 0;
    return result;
}

// Copies bytes up to and including a given byte.
int64 _memccpy(int64 arg_1, int64 arg_2, char arg_3, int arg_4) {
    int64 result, value_1;
    char value_2;

    if (!arg_4)
        return 0;
    result = 0;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_2, value_1);
        AT(uint8, arg_1, value_1) = value_2;
        if (value_2 == arg_3)
            break;
        if (arg_4 == (uint32)++value_1)
            return result;
    }
    return arg_1 + value_1 + 1;
}

// Swaps each pair of bytes while copying.
void _swab(int64 arg_1, int64 arg_2, int arg_3) {
    uint32 value_1;
    int64 value_2;

    if (arg_3 >= 2) {
        value_1 = arg_3 + 2;
        value_2 = 0;
        do {
            AT(uint16, arg_2, value_2) = __ROL2__(AT(uint16, arg_1, value_2), 8);
            value_2 += 2;
            value_1 -= 2;
        } while (value_1 > 3);
    }
}

extern _UNKNOWN inside_af9ef;

// Checks sizes before copying a block. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 memcpy_s(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    if (!arg_4)
        continue_at(inside_af9ef);
    if (!arg_1 || !arg_3)
        return set_errno_value(22);
    if (arg_4 <= arg_2)
        return copy_checked_memory(arg_1, arg_2, arg_3, arg_4);
    return set_errno_value(34);
}

// Copies the block and returns success.
int64 copy_checked_memory(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    memmove();
    return 0;
}

// Sets up to a count of characters of a string.
int64 _strnset(int64 arg_1, char arg_2, int64 arg_3) {
    int64 result, i;

    result = arg_1;
    if (arg_3) {
        for (i = 0; i != arg_3; ++i) {
            if (!AT(uint8, arg_1, i))
                break;
            AT(uint8, arg_1, i) = arg_2;
        }
    }
    return result;
}

// Sets up to a count of characters of a wide string.
int64 _wcsnset(int64 arg_1, int16 arg_2, int64 arg_3) {
    int64 result, i;

    result = arg_1;
    if (arg_3) {
        for (i = 0; i != arg_3; ++i) {
            if (!*(uint16 *)(arg_1 + 2 * i))
                break;
            *(uint16 *)(arg_1 + 2 * i) = arg_2;
        }
    }
    return result;
}

// Fills a terminated string with one byte after checking it.
int64 _strset_s(int64 arg_1, uint64 arg_2, char arg_3) {
    uint64 value_1;
    int64 value_2;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (AT(uint8, arg_1, value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_2)
        return set_errno_value(22);
    value_2 = 0;
    do {
        if (!AT(uint8, arg_1, value_2))
            break;
        *(uint8 *)(arg_1 + value_2++) = arg_3;
    } while (arg_2 != value_2);
    return 0;
}

// Fills a terminated wide string with one character after checking it.
int64 _wcsset_s(int64 arg_1, uint64 arg_2, int16 arg_3) {
    uint64 value_1;
    int64 value_2;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (*(uint16 *)(arg_1 + 2 * value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_2)
        return set_errno_value(22);
    value_2 = 0;
    do {
        if (!*(uint16 *)(arg_1 + 2 * value_2))
            break;
        *(uint16 *)(arg_1 + 2 * value_2++) = arg_3;
    } while (arg_2 != value_2);
    return 0;
}

// Sets a limited number of characters with checks.
int64 _strnset_s(int64 arg_1, uint64 arg_2, char arg_3, int64 arg_4) {
    uint64 value_1;
    int64 i;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (AT(uint8, arg_1, value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_2)
        return set_errno_value(22);
    if (arg_4) {
        for (i = 0; i != arg_4; ++i) {
            if (!AT(uint8, arg_1, i))
                break;
            AT(uint8, arg_1, i) = arg_3;
        }
    }
    return 0;
}

// Sets a limited number of wide characters with checks.
int64 _wcsnset_s(int64 arg_1, uint64 arg_2, int16 arg_3, int64 arg_4) {
    uint64 value_1;
    int64 i;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (*(uint16 *)(arg_1 + 2 * value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_2)
        return set_errno_value(22);
    if (arg_4) {
        for (i = 0; i != arg_4; ++i) {
            if (!*(uint16 *)(arg_1 + 2 * i))
                break;
            *(uint16 *)(arg_1 + 2 * i) = arg_3;
        }
    }
    return 0;
}

// Searches an array item by item.
int64 _lfind(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = 0;
    value_1 = 0;
    return linear_search_array(arg_1, arg_2, (int *)arg_3, arg_4, buffer_1, 0);
}

// Linear search that can append the key when it is missing.
int64 linear_search_array(int64 arg_1, int64 arg_2, int *pointer_1, int64 arg_3, int64 arg_4, char arg_5) {
    int64 value_1;
    int value_3;
    uint32 (*value_2)(int64, int64, int64, int64);

    if (!arg_1 || !pointer_1 || !arg_3 || !*(uint64 *)arg_4) {
        set_errno_value(22);
        return 0;
    }
    if (!*pointer_1) {
        value_3 = 1;
    LABEL_17:
        if (arg_5) {
            *pointer_1 = value_3;
            memcpy_import();
            return arg_2;
        }
        return 0;
    }
    value_1 = 0;
    while (1) {
        value_2 = *(uint32(**)(int64, int64, int64, int64))arg_4;
        if (!(AT(uint8, arg_4, 16)
                  ? ((int64 (*)(int64, int64, int64, uint64, int64))value_2)(value_1, arg_1, arg_1, AT(uint64, arg_4, 8), arg_2)
                  : value_2(value_1, arg_1, arg_2, arg_1)))
            return arg_2;
        value_1 = (uint32)(value_1 + 1);
        arg_2 += arg_3;
        if ((uint32)value_1 >= *pointer_1) {
            value_3 = *pointer_1 + 1;
            goto LABEL_17;
        }
    }
}

// Searches an array and appends the key when missing.
int64 _lsearch(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, int64 arg_5) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = 0;
    value_1 = 0;
    return linear_search_array(arg_1, arg_2, (int *)arg_3, arg_4, buffer_1, 1);
}

// Linear search with a context argument.
int64 _lfind_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = arg_6;
    value_1 = 1;
    return linear_search_array(arg_1, arg_2, (int *)arg_3, arg_4, buffer_1, 0);
}

// Linear search with context that appends the key when missing.
int64 _lsearch_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = arg_6;
    value_1 = 1;
    return linear_search_array(arg_1, arg_2, (int *)arg_3, arg_4, buffer_1, 1);
}

// Returns a table of names used by the function lookup.
char ***get_string_export_table(void) {
    return &c_runtime_pointer_1f02f0;
}

// Tests for a wide letter.
int64 PC_CALL iswalpha(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 259);
}

// Tests for a wide upper case letter.
int64 PC_CALL iswupper(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 1);
}

// Tests for a wide lower case letter.
int64 PC_CALL iswlower(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 2);
}

// Tests for a wide digit.
int64 PC_CALL iswdigit(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 4);
}

// Tests for a wide hex digit.
int64 PC_CALL iswxdigit(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 128);
}

// Tests for wide white space.
int64 PC_CALL iswspace(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 8);
}

// Tests for wide punctuation.
int64 PC_CALL iswpunct(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 16);
}

// Tests for a wide letter or digit.
int64 PC_CALL iswalnum(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 263);
}

// Tests for a printable wide character.
int64 PC_CALL iswprint(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 343);
}

// Tests for a visible wide character.
int64 PC_CALL iswgraph(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 279);
}

// Tests for a wide control character.
int64 PC_CALL iswcntrl(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 32);
}

// Tests for a wide blank.
int64 PC_CALL iswblank(int64 arg_1) {
    return classify_wide_character((uint16)arg_1, 64);
}

// Tests a wide character against a class mask.
int64 PC_CALL iswctype(int64 arg_1, int64 arg_2) {
    return classify_wide_character((uint16)arg_1, arg_2);
}

// Lowers a wide character.
int64 towlower(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 result;

    result = arg_4;
    if ((uint32)(uint16)arg_4 - 65 < 0x1A || (uint16)arg_4 != 215 && (uint32)(uint16)arg_4 - 192 <= 0x1E)
        return arg_4 + 32;
    return result;
}

// Uppers a wide character.
int64 towupper(int64 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4) {
    int64 result;

    result = arg_4;
    if ((uint32)(uint16)arg_4 - 97 < 0x1A || (uint16)arg_4 != 247 && (uint32)(uint16)arg_4 - 224 <= 0x1E)
        return arg_4 - 32;
    return result;
}

// Converts one wide character to bytes.
int64 PC_CALL wctomb(int64 arg_1, int64 arg_2) {
    uint32 utf16_to_utf8;
    int16 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 malloc_2[8];

    if (arg_1) {
        value_1 = arg_2;
        utf16_to_utf8 = convert_utf16_to_utf8_a7116(&value_1, 1u, malloc_2, 8u);
        memcpy_import();
    } else {
        return 0;
    }
    return utf16_to_utf8;
}

// Converts one wide character into a sized buffer.
int64 PC_CALL wctomb_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    uint64 utf16_to_utf8;
    int utf16_to_utf8_2;
    uint32 value_1;
    int16 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 malloc_2[8];

    value_2 = arg_4;
    utf16_to_utf8 = convert_utf16_to_utf8_a7116(&value_2, 1u, malloc_2, 8u);
    if (arg_1) {
        utf16_to_utf8_2 = 0;
        if (arg_2)
            utf16_to_utf8_2 = utf16_to_utf8;
        *(uint32 *)arg_1 = utf16_to_utf8_2;
    }
    if (arg_2 && utf16_to_utf8 > arg_3) {
        return (uint32)set_errno_value(34);
    } else {
        value_1 = 0;
        if (arg_2)
            memcpy_import();
    }
    return value_1;
}

// Returns the single byte form or minus one.
int64 wctob(int64 arg_1, int64 arg_2, int64 arg_3, uint16 arg_4) {
    int64 result;

    result = 0xFFFFFFFFLL;
    if (arg_4 <= 0x7Fu)
        return arg_4;
    return result;
}

// Splits a path into parts in sized buffers.
int64 PC_CALL _splitpath_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())split_narrow_path)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Wide form of _splitpath_s.
int64 PC_CALL _wsplitpath_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7, int64 arg_8) {
    return ((int64 (*)())split_wide_path)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Probably: passes to a shared memory routine.
int64 memcmp_b6d60(void) {
    return snprintf();
}

// Compares bytes ignoring case.
int64 _memicmp(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, result;
    int value_2, value_3, value_4, value_5;

    if (!arg_3)
        return 0;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_1, value_1);
        value_3 = value_2 + 32;
        if ((uint32)(value_2 - 65) >= 0x1A)
            value_3 = AT(uint8, arg_1, value_1);
        value_4 = AT(uint8, arg_2, value_1);
        value_5 = value_4 + 32;
        if ((uint32)(value_4 - 65) >= 0x1A)
            value_5 = AT(uint8, arg_2, value_1);
        result = (uint32)(value_3 - value_5);
        if ((uint32)result)
            break;
        if (arg_3 == ++value_1)
            return 0;
    }
    return result;
}

// Checks sizes before moving a block.
int64 memmove_s(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    uint32 value_1;

    if (!arg_4)
        return 0;
    if (!arg_1)
        return set_errno_value(22);
    if (arg_3) {
        value_1 = 34;
        if (arg_4 <= arg_2) {
            memcpy_import();
            return 0;
        }
    } else {
        value_1 = 22;
    }
    memset();
    return set_errno_value(value_1);
}

// Checks sizes before moving wide characters.
int64 wmemmove_s(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    uint32 value_1;

    if (!arg_4)
        return 0;
    if (!arg_1)
        return set_errno_value(22);
    if (arg_3) {
        value_1 = 34;
        if (arg_4 <= arg_2) {
            memcpy_import();
            return 0;
        }
    } else {
        value_1 = 22;
    }
    memset();
    return set_errno_value(value_1);
}

extern _UNKNOWN inside_b6ea0;

// Checks sizes before copying wide characters. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 wmemcpy_s(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4) {
    if (!arg_4)
        continue_at(inside_b6ea0);
    if (!arg_1 || !arg_3)
        return set_errno_value(22);
    if (arg_4 <= arg_2)
        return copy_checked_wide_memory(arg_1, arg_2, arg_3, arg_4);
    return set_errno_value(34);
}

// Copies the wide block and returns success.
int64 copy_checked_wide_memory(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    memmove();
    return 0;
}

// Length of a string.
int64 strlen_b6ea3(int64 arg_1) {
    int64 result;

    result = -1;
    while (*(uint8 *)(arg_1 + result++ + 1) != 0)
        ;
    return result;
}

// Length of a wide string.
int64 wcslen(int64 arg_1) {
    int64 result;

    result = -1;
    while (*(uint16 *)(arg_1 + 2 * result++ + 2) != 0)
        ;
    return result;
}

// String length with a limit.
int64 strnlen(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1 && arg_2) {
        result = 0;
        while (AT(uint8, arg_1, result)) {
            if (arg_2 == ++result)
                return arg_2;
        }
    }
    return result;
}

// Wide string length with a limit.
int64 wcsnlen(int64 arg_1, int64 arg_2) {
    int64 result;

    result = 0;
    if (arg_1 && arg_2) {
        result = 0;
        while (*(uint16 *)(arg_1 + 2 * result)) {
            if (arg_2 == ++result)
                return arg_2;
        }
    }
    return result;
}

// Compares two strings.
int64 strcmp_b6f1f(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2;
    uint8 value_3;

    value_1 = 1;
    while (1) {
        value_2 = *(uint8 *)(arg_1 + value_1 - 1);
        value_3 = *(uint8 *)(arg_2 + value_1 - 1);
        if (!*(uint8 *)(arg_1 + value_1 - 1) || (uint8)value_2 != value_3)
            break;
        if (!++value_1)
            return 0;
    }
    return value_2 - (uint32)value_3;
}

// Compares strings up to a count.
int64 strncmp_b6f49(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int value_2;
    uint8 value_3;

    if (!arg_3)
        return 0;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_1, value_1);
        value_3 = AT(uint8, arg_2, value_1);
        if (!AT(uint8, arg_1, value_1) || (uint8)value_2 != value_3)
            break;
        if (arg_3 == ++value_1)
            return 0;
    }
    return value_2 - (uint32)value_3;
}

// Compares two wide strings.
int64 wcscmp(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2;
    uint16 value_3;

    value_1 = 0;
    while (1) {
        value_2 = *(uint16 *)(arg_1 + 2 * value_1);
        value_3 = *(uint16 *)(arg_2 + 2 * value_1);
        if (!*(uint16 *)(arg_1 + 2 * value_1) || (uint16)value_2 != value_3)
            break;
        if (++value_1 == -1)
            return 0;
    }
    return value_2 - (uint32)value_3;
}

// Compares wide strings up to a count.
int64 wcsncmp(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int value_2;
    uint16 value_3;

    if (!arg_3)
        return 0;
    value_1 = 0;
    while (1) {
        value_2 = *(uint16 *)(arg_1 + 2 * value_1);
        value_3 = *(uint16 *)(arg_2 + 2 * value_1);
        if (!*(uint16 *)(arg_1 + 2 * value_1) || (uint16)value_2 != value_3)
            break;
        if (arg_3 == ++value_1)
            return 0;
    }
    return value_2 - (uint32)value_3;
}

// Compares strings ignoring case.
int64 _stricmp(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int value_2, value_3, value_4, value_5;

    value_1 = 1;
    while (1) {
        value_2 = *(uint8 *)(arg_1 + value_1 - 1);
        value_3 = value_2 + 32;
        if ((uint32)(value_2 - 65) >= 0x1A)
            value_3 = *(uint8 *)(arg_1 + value_1 - 1);
        value_4 = *(uint8 *)(arg_2 + value_1 - 1);
        value_5 = value_4 + 32;
        if ((uint32)(value_4 - 65) >= 0x1A)
            value_5 = *(uint8 *)(arg_2 + value_1 - 1);
        if (!*(uint8 *)(arg_1 + value_1 - 1) || value_3 != value_5)
            break;
        if (!++value_1)
            return 0;
    }
    return (uint32)(value_3 - value_5);
}

// Compares strings ignoring case up to a count.
int64 _strnicmp(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    int value_2, value_3, value_4, value_5;

    if (!arg_3)
        return 0;
    value_1 = 0;
    while (1) {
        value_2 = AT(uint8, arg_1, value_1);
        value_3 = value_2 + 32;
        if ((uint32)(value_2 - 65) >= 0x1A)
            value_3 = AT(uint8, arg_1, value_1);
        value_4 = AT(uint8, arg_2, value_1);
        value_5 = value_4 + 32;
        if ((uint32)(value_4 - 65) >= 0x1A)
            value_5 = AT(uint8, arg_2, value_1);
        if (!AT(uint8, arg_1, value_1) || value_3 != value_5)
            break;
        if (arg_3 == ++value_1)
            return 0;
    }
    return (uint32)(value_3 - value_5);
}

// Compares wide strings ignoring case.
int64 _wcsicmp(int64 arg_1, int64 arg_2) {
    int64 value_1, savedregs;
    int value_2, value_3, value_4, value_5;

    savedregs = (int64)&savedregs;
    value_1 = 0;
    while (1) {
        value_2 = *(uint16 *)(arg_1 + 2 * value_1);
        if ((uint32)(value_2 - 65) < 0x1A || (value_3 = *(uint16 *)(arg_1 + 2 * value_1), value_2 != 215) &&
                                                 (value_3 = *(uint16 *)(arg_1 + 2 * value_1), (uint32)(value_2 - 192) <= 0x1E)) {
            value_3 = value_2 + 32;
        }
        value_4 = *(uint16 *)(arg_2 + 2 * value_1);
        if ((uint32)(value_4 - 65) < 0x1A || (value_5 = *(uint16 *)(arg_2 + 2 * value_1), value_4 != 215) &&
                                                 (value_5 = *(uint16 *)(arg_2 + 2 * value_1), (uint32)(value_4 - 192) <= 0x1E)) {
            value_5 = value_4 + 32;
        }
        if (!*(uint16 *)(arg_1 + 2 * value_1) || value_3 != value_5)
            break;
        if (++value_1 == -1)
            return 0;
    }
    if ((uint32)(value_2 - 65) < 0x1A || value_2 != 215 && (uint32)(value_2 - 192) <= 0x1E)
        value_2 += 32;
    if ((uint32)(value_4 - 65) < 0x1A || value_4 != 215 && (uint32)(value_4 - 192) <= 0x1E)
        value_4 += 32;
    return (uint32)(value_2 - value_4);
}

// Copies a string.
int64 strcpy(int64 arg_1, int64 text) {
    int64 value_1;

    value_1 = 0;
    while (*(uint8 *)(text + value_1++) != 0)
        ;
    return memmove();
}

// Copies a wide string.
int64 wcscpy(int64 arg_1, int64 arg_2) {
    int64 value_1;
    bool value_2;

    value_1 = 0;
    do {
        value_2 = AT(uint16, arg_2, value_1) == 0;
        value_1 += 2;
    } while (!value_2);
    return memmove();
}

// Copies up to a count and pads with zeros.
int64 strncpy_b7169(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = 0;
    if (arg_3) {
        do {
            if (!AT(uint8, arg_2, value_1))
                break;
            ++value_1;
        } while (arg_3 != value_1);
    }
    memmove();
    memset();
    return arg_1;
}

// Wide form of strncpy.
int64 wcsncpy(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    value_1 = 0;
    if (arg_3) {
        do {
            if (!*(uint16 *)(arg_2 + 2 * value_1))
                break;
            ++value_1;
        } while (arg_3 != value_1);
    }
    memmove();
    memset();
    return arg_1;
}

// Appends a string.
uint8 *strcat(uint8 *pointer_1, int64 arg_1) {
    bool value_2;
    int64 value_3;
    uint8 *value_1;

    value_1 = pointer_1;
    do
        value_2 = *pointer_1++ == 0;
    while (!value_2);
    value_3 = 0;
    do
        value_2 = *(uint8 *)(arg_1 + value_3++) == 0;
    while (!value_2);
    memmove();
    return value_1;
}

// Appends a wide string.
uint16 *wcscat(uint16 *pointer_1, int64 arg_1) {
    bool value_2;
    int64 value_3;
    uint16 *value_1;

    value_1 = pointer_1;
    do
        value_2 = *pointer_1++ == 0;
    while (!value_2);
    value_3 = 0;
    do {
        value_2 = AT(uint16, arg_1, value_3) == 0;
        value_3 += 2;
    } while (!value_2);
    memmove();
    return value_1;
}

// Appends up to a count.
uint8 *strncat(uint8 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint8 *pointer_2;

    pointer_2 = pointer_1;
    while (*pointer_2++ != 0)
        ;
    value_1 = 0;
    if (arg_2) {
        while (AT(uint8, arg_1, value_1)) {
            if (arg_2 == ++value_1) {
                value_1 = arg_2;
                break;
            }
        }
    }
    memmove();
    pointer_2[value_1 - 1] = 0;
    return pointer_1;
}

// Appends up to a count of wide characters.
int64 wcsncat(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1, value_3;
    bool value_2;

    value_1 = arg_1 - 2;
    do {
        value_2 = AT(uint16, value_1, 2) == 0;
        value_1 += 2;
    } while (!value_2);
    value_3 = 0;
    if (arg_3) {
        while (*(uint16 *)(arg_2 + 2 * value_3)) {
            if (arg_3 == ++value_3) {
                value_3 = arg_3;
                break;
            }
        }
    }
    memmove();
    *(uint16 *)(value_1 + 2 * value_3) = 0;
    return arg_1;
}

// Copies the sort form if it fits and returns its length.
uint64 strxfrm(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1;
    bool value_2;
    int64 value_3;

    value_1 = -1;
    do
        value_2 = *(uint8 *)(arg_2 + value_1++ + 1) == 0;
    while (!value_2);
    if (value_1 < arg_3) {
        value_3 = 0;
        do
            value_2 = *(uint8 *)(arg_2 + value_3++) == 0;
        while (!value_2);
        memmove();
    }
    return value_1;
}

// Wide form of strxfrm.
uint64 wcsxfrm(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1;
    bool value_2;
    int64 value_3;

    value_1 = -1;
    do
        value_2 = *(uint16 *)(arg_2 + 2 * value_1++ + 2) == 0;
    while (!value_2);
    if (value_1 < arg_3) {
        value_3 = 0;
        do {
            value_2 = AT(uint16, arg_2, value_3) == 0;
            value_3 += 2;
        } while (!value_2);
        memmove();
    }
    return value_1;
}

// Copies a string with size checks.
int64 strcpy_s(uint8 *pointer_1, uint64 arg_1, int64 arg_2) {
    uint64 value_1, value_3;
    int64 value_2, savedregs;

    savedregs = (int64)&savedregs;
    if (!pointer_1 || !arg_1)
        goto LABEL_11;
    if (!arg_2) {
        *pointer_1 = 0;
    LABEL_11:
        value_2 = 22;
        return set_errno_value(value_2);
    }
    value_1 = 0;
    while (AT(uint8, arg_2, value_1)) {
        if (++value_1 == -2) {
            value_1 = -2;
            break;
        }
    }
    if (value_1 >= arg_1) {
        *pointer_1 = 0;
        value_2 = 34;
        return set_errno_value(value_2);
    }
    value_3 = value_1;
    memmove();
    pointer_1[value_3] = 0;
    return 0;
}

// Copies a wide string with size checks.
int64 wcscpy_s(uint16 *pointer_1, uint64 arg_1, int64 arg_2) {
    uint64 value_1, value_3;
    int64 value_2, savedregs;

    savedregs = (int64)&savedregs;
    if (!pointer_1 || !arg_1)
        goto LABEL_11;
    if (!arg_2) {
        *pointer_1 = 0;
    LABEL_11:
        value_2 = 22;
        return set_errno_value(value_2);
    }
    value_1 = 0;
    while (*(uint16 *)(arg_2 + 2 * value_1)) {
        if (++value_1 == -2) {
            value_1 = -2;
            break;
        }
    }
    if (value_1 >= arg_1) {
        *pointer_1 = 0;
        value_2 = 34;
        return set_errno_value(value_2);
    }
    value_3 = value_1;
    memmove();
    pointer_1[value_3] = 0;
    return 0;
}

// Appends a string with size checks.
int64 strcat_s(uint8 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, savedregs;
    uint64 value_2, value_4;
    uint8 *pointer_2;

    savedregs = (int64)&savedregs;
    if (pointer_1 && arg_1) {
        value_1 = 0;
        while (pointer_1[value_1]) {
            if (++value_1 == arg_1)
                goto LABEL_15;
        }
        if (!arg_2 || value_1 == arg_1) {
        LABEL_15:
            *pointer_1 = 0;
            goto LABEL_16;
        }
        value_2 = 0;
        while (AT(uint8, arg_2, value_2)) {
            if (++value_2 == -2) {
                value_2 = -2;
                break;
            }
        }
        if (value_2 >= arg_1 - value_1) {
            *pointer_1 = 0;
            value_3 = 34;
            return set_errno_value(value_3);
        }
        pointer_2 = &pointer_1[value_1];
        value_4 = value_2;
        memmove();
        pointer_2[value_4] = 0;
        return 0;
    } else {
    LABEL_16:
        value_3 = 22;
        return set_errno_value(value_3);
    }
}

// Appends a wide string with size checks.
int64 wcscat_s(uint16 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 value_1, value_3, savedregs;
    uint64 value_2, value_4;
    uint16 *pointer_2;

    savedregs = (int64)&savedregs;
    if (pointer_1 && arg_1) {
        value_1 = 0;
        while (pointer_1[value_1]) {
            if (++value_1 == arg_1)
                goto LABEL_15;
        }
        if (!arg_2 || value_1 == arg_1) {
        LABEL_15:
            *pointer_1 = 0;
            goto LABEL_16;
        }
        value_2 = 0;
        while (*(uint16 *)(arg_2 + 2 * value_2)) {
            if (++value_2 == -2) {
                value_2 = -2;
                break;
            }
        }
        if (value_2 >= arg_1 - value_1) {
            *pointer_1 = 0;
            value_3 = 34;
            return set_errno_value(value_3);
        }
        pointer_2 = &pointer_1[value_1];
        value_4 = value_2;
        memmove();
        pointer_2[value_4] = 0;
        return 0;
    } else {
    LABEL_16:
        value_3 = 22;
        return set_errno_value(value_3);
    }
}

extern _UNKNOWN inside_b76d3;

// Finds a character in a string. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
int64 strchr_b76b1(uint8 *pointer_1, char arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (*pointer_1 == arg_1)
        continue_at(inside_b76d3);
    return scan_for_character(pointer_1, arg_1, value_1, *pointer_1);
}

// Loop part of strchr.
int64 scan_for_character(int64 arg_1, char arg_2, int64 arg_3, char arg_4) {
    int64 result;

    while (arg_4) {
        arg_4 = *(uint8 *)++result;
        if (arg_4 == arg_2)
            return result;
    }
    return 0;
}

extern _UNKNOWN inside_b76fa;

// Finds a wide character. Careful: it goes on inside of another function, and this C does not show what it hands
// over; the ELF uses the exact code.
int64 wcschr(uint16 *pointer_1, int16 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (*pointer_1 == arg_1)
        continue_at(inside_b76fa);
    return scan_for_wide_character(pointer_1, arg_1, value_1, *pointer_1);
}

// Loop part of wcschr.
int64 scan_for_wide_character(int64 arg_1, int16 arg_2, int64 arg_3, int16 arg_4) {
    int64 result;

    while (arg_4) {
        arg_4 = AT(uint16, result, 2);
        result += 2;
        if (arg_4 == arg_2)
            return result;
    }
    return 0;
}

// Finds the last occurrence of a character.
uint8 *strrchr_b76fb(uint8 *pointer_1, char arg_1) {
    char value_1;
    uint8 *result;

    result = 0;
    do {
        value_1 = *pointer_1;
        if (*pointer_1 == arg_1)
            result = pointer_1;
        ++pointer_1;
    } while (value_1);
    return result;
}

// Finds the last occurrence of a wide character.
uint16 *wcsrchr(uint16 *pointer_1, int16 arg_1) {
    int16 value_1;
    uint16 *result;

    result = 0;
    do {
        value_1 = *pointer_1;
        if (*pointer_1 == arg_1)
            result = pointer_1;
        ++pointer_1;
    } while (value_1);
    return result;
}

// Finds a string inside another.
uint8 *strstr_b772e(uint8 *pointer_1, int64 arg_1) {
    int64 value_1, value_5;
    bool value_2, value_4;
    char value_3, value_6, value_7;
    uint8 *result;
    uint8 *pointer_2;

    result = pointer_1;
    value_1 = 0;
    do
        value_2 = *(uint8 *)(arg_1 + value_1++) == 0;
    while (!value_2);
    value_3 = *pointer_1;
    value_4 = *pointer_1 != 0;
    if (value_1 == 1 || !value_3) {
        pointer_2 = result;
    LABEL_14:
        result = 0;
        if (value_4)
            result = pointer_2;
        if (value_1 == 1)
            return pointer_2;
    } else {
        while (1) {
            value_5 = 1;
            while (1) {
                value_6 = result[value_5 - 1];
                value_7 = *(uint8 *)(arg_1 + value_5 - 1);
                if (!value_6 || value_6 != value_7)
                    break;
                if (value_1 == ++value_5)
                    return result;
            }
            if (value_6 == value_7)
                break;
            pointer_2 = result + 1;
            value_2 = *++result == 0;
            if (value_2) {
                value_4 = 0;
                goto LABEL_14;
            }
        }
    }
    return result;
}

// Finds a wide string inside another.
uint16 *wcsstr(uint16 *pointer_1, int64 arg_1) {
    int64 value_1, value_5;
    bool value_2, value_4;
    int16 value_3, value_6, value_7;
    uint16 *result;
    uint16 *pointer_2;

    result = pointer_1;
    value_1 = 0;
    do
        value_2 = *(uint16 *)(arg_1 + 2 * value_1++) == 0;
    while (!value_2);
    value_3 = *pointer_1;
    value_4 = *pointer_1 != 0;
    if (value_1 == 1 || !value_3) {
        pointer_2 = result;
    LABEL_14:
        result = 0;
        if (value_4)
            result = pointer_2;
        if (value_1 == 1)
            return pointer_2;
    } else {
        while (1) {
            value_5 = 1;
            while (1) {
                value_6 = result[value_5 - 1];
                value_7 = *(uint16 *)(arg_1 + 2 * value_5 - 2);
                if (!value_6 || value_6 != value_7)
                    break;
                if (value_1 == ++value_5)
                    return result;
            }
            if (value_6 == value_7)
                break;
            pointer_2 = result + 1;
            value_2 = result[1] == 0;
            ++result;
            if (value_2) {
                value_4 = 0;
                goto LABEL_14;
            }
        }
    }
    return result;
}

extern _UNKNOWN inside_b7859;

// Finds the first character from a set. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 strpbrk(uint8 *pointer_1) {
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    text_1 = 0;
    if (!*pointer_1)
        continue_at(inside_b7859);
    return scan_for_set_character(pointer_1, text_1);
}

// Loop part of strpbrk.
int64 scan_for_set_character(int64 arg_1, char *text_1) {
    char value_1, value_2, value_4;
    int64 value_3, result, value_6;
    bool value_5;
    char *text_2;
    char *text_3;

    value_2 = *text_1;
    text_2 = text_1 + 1;
    value_3 = 0;
    do {
        if (value_2 == value_1)
            break;
        text_3 = text_2;
        value_4 = value_2;
        while (value_4) {
            value_4 = *text_3++;
            if (value_4 == value_1)
                goto LABEL_8;
        }
        value_1 = *(uint8 *)(arg_1 + value_3++ + 1);
    } while (value_1);
LABEL_8:
    result = 0;
    value_5 = AT(uint8, arg_1, value_3) == 0;
    value_6 = arg_1 + value_3;
    if (!value_5)
        return value_6;
    return result;
}

// Length of the leading run of characters from a set.
int64 strspn(uint8 *pointer_1) {
    int64 value_1;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_1 = 0;
    if (*pointer_1)
        return count_leading_set_characters(pointer_1, text_1, value_1, *pointer_1);
    else
        return 0;
}

// Loop part of strspn.
int64 count_leading_set_characters(int64 arg_1, char *text_1, int64 arg_2, char arg_3) {
    char value_1, value_2;
    int64 result;
    char *text_2;
    char *text_3;

    value_1 = *text_1;
    text_2 = text_1 + 1;
    result = 0;
    do {
        if (value_1 == arg_3)
            break;
        text_3 = text_2;
        value_2 = value_1;
        while (value_2) {
            value_2 = *text_3++;
            if (value_2 == arg_3)
                return result;
        }
        arg_3 = *(uint8 *)(arg_1 + result++ + 1);
    } while (arg_3);
    return result;
}

// Finds the first wide character from a set.
uint16 *wcspbrk(int64 arg_1, int16 *pointer_1, int64 arg_2, int16 arg_3) {
    int16 value_1, value_3;
    int64 value_2;
    int16 *pointer_2;
    int16 *pointer_3;
    uint16 *pointer_4;
    uint16 *result;

    value_1 = *pointer_1;
    pointer_2 = pointer_1 + 1;
    value_2 = 0;
    do {
        if (value_1 == arg_3)
            break;
        pointer_3 = pointer_2;
        value_3 = value_1;
        while (value_3) {
            value_3 = *pointer_3++;
            if (value_3 == arg_3)
                goto LABEL_8;
        }
        arg_3 = *(uint16 *)(arg_1 + 2 * value_2++ + 2);
    } while (arg_3);
LABEL_8:
    pointer_4 = (uint16 *)(arg_1 + 2 * value_2);
    result = 0;
    if (*pointer_4)
        return pointer_4;
    return result;
}

// Wide form of strspn.
int64 wcsspn(uint16 *pointer_1) {
    int64 value_1;
    int16 *pointer_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    pointer_2 = 0;
    if (*pointer_1)
        return count_leading_wide_set_characters(pointer_1, pointer_2, value_1, *pointer_1);
    else
        return 0;
}

// Loop part of wcsspn.
int64 count_leading_wide_set_characters(int64 arg_1, int16 *pointer_1, int64 arg_2, int16 arg_3) {
    int16 value_1, value_2;
    int64 result;
    int16 *pointer_2;
    int16 *pointer_3;

    value_1 = *pointer_1;
    pointer_2 = pointer_1 + 1;
    result = 0;
    do {
        if (value_1 == arg_3)
            break;
        pointer_3 = pointer_2;
        value_2 = value_1;
        while (value_2) {
            value_2 = *pointer_3++;
            if (value_2 == arg_3)
                return result;
        }
        arg_3 = *(uint16 *)(arg_1 + 2 * result++ + 2);
    } while (arg_3);
    return result;
}

// Length of the leading run without characters from a set.
int64 strcspn(int64 arg_1, char *text_1, int64 arg_2, char arg_3) {
    char value_1, value_2;
    int64 result;
    char *text_2;
    char *text_3;

    value_1 = *text_1;
    text_2 = text_1 + 1;
    result = 0;
    while (value_1 == arg_3) {
    LABEL_6:
        arg_3 = *(uint8 *)(arg_1 + result++ + 1);
        if (!arg_3)
            return result;
    }
    text_3 = text_2;
    value_2 = value_1;
    while (value_2) {
        value_2 = *text_3++;
        if (value_2 == arg_3)
            goto LABEL_6;
    }
    return result;
}

// Wide form of strcspn.
int64 wcscspn(int64 arg_1, int16 *pointer_1, int64 arg_2, int16 arg_3) {
    int16 value_1, value_2;
    int64 result;
    int16 *pointer_2;
    int16 *pointer_3;

    value_1 = *pointer_1;
    pointer_2 = pointer_1 + 1;
    result = 0;
    while (value_1 == arg_3) {
    LABEL_6:
        arg_3 = *(uint16 *)(arg_1 + 2 * result++ + 2);
        if (!arg_3)
            return result;
    }
    pointer_3 = pointer_2;
    value_2 = value_1;
    while (value_2) {
        value_2 = *pointer_3++;
        if (value_2 == arg_3)
            goto LABEL_6;
    }
    return result;
}

// Splits a string into tokens, keeping the position per thread.
char *strtok(char *text_1, char *text_2) {
    char value_1, value_3, value_5;
    int64 value_2, value_4, savedregs;
    char **pointer_1;
    char *text_3;
    char *text_4;
    char *result;
    char *text_5;
    char *text_6;
    char *text_7;

    pointer_1 = (char **)(_errno() + 8);
    text_3 = text_1;
    if (!text_1) {
        text_3 = *pointer_1;
        if (!*pointer_1)
            return 0;
    }
    savedregs = (int64)&savedregs;
    value_1 = *text_3;
    if (*text_3) {
        value_2 = 0;
        while (*text_2 == value_1) {
        LABEL_9:
            value_1 = text_3[++value_2];
            if (!value_1)
                goto LABEL_20;
        }
        text_4 = text_2 + 1;
        value_3 = *text_2;
        while (value_3) {
            value_3 = *text_4++;
            if (value_3 == value_1)
                goto LABEL_9;
        }
        result = &text_3[value_2];
        value_4 = 0;
        do {
            if (*text_2 == value_1)
                break;
            text_5 = text_2 + 1;
            value_5 = *text_2;
            while (value_5) {
                value_5 = *text_5++;
                if (value_5 == value_1)
                    goto LABEL_18;
            }
            value_1 = result[++value_4];
        } while (value_1);
    LABEL_18:
        text_6 = result;
    } else {
        value_2 = 0;
    LABEL_20:
        text_6 = &text_3[value_2];
        result = 0;
        value_4 = 0;
    }
    text_7 = &text_6[value_4];
    if (text_6[value_4])
        *text_7++ = 0;
    *pointer_1 = text_7;
    return result;
}

// Splits a wide string into tokens.
int16 *wcstok(int16 *pointer_1, int16 *pointer_2, int16 **pointer_3) {
    int16 value_1, value_3, value_5;
    int64 value_2, value_4, savedregs;
    int16 *pointer_4;
    int16 *result;
    int16 *pointer_5;
    int16 *pointer_6;
    int16 *pointer_7;

    if (!pointer_3)
        pointer_3 = (int16 **)(_errno() + 16);
    if (!pointer_1) {
        pointer_1 = *pointer_3;
        if (!*pointer_3)
            return 0;
    }
    savedregs = (int64)&savedregs;
    value_1 = *pointer_1;
    if (*pointer_1) {
        value_2 = 0;
        while (*pointer_2 == value_1) {
        LABEL_11:
            value_1 = pointer_1[++value_2];
            if (!value_1)
                goto LABEL_22;
        }
        pointer_4 = pointer_2 + 1;
        value_3 = *pointer_2;
        while (value_3) {
            value_3 = *pointer_4++;
            if (value_3 == value_1)
                goto LABEL_11;
        }
        result = &pointer_1[value_2];
        value_4 = 0;
        do {
            if (*pointer_2 == value_1)
                break;
            pointer_5 = pointer_2 + 1;
            value_5 = *pointer_2;
            while (value_5) {
                value_5 = *pointer_5++;
                if (value_5 == value_1)
                    goto LABEL_20;
            }
            value_1 = result[++value_4];
        } while (value_1);
    LABEL_20:
        pointer_6 = result;
    } else {
        value_2 = 0;
    LABEL_22:
        pointer_6 = &pointer_1[value_2];
        result = 0;
        value_4 = 0;
    }
    pointer_7 = &pointer_6[value_4];
    if (*pointer_7)
        *pointer_7++ = 0;
    *pointer_3 = pointer_7;
    return result;
}

// Duplicates a string.
int64 _strdup(int64 arg_1) {
    int64 utf16_to_utf8, malloc_2, malloc_3;

    if (!arg_1)
        return 0;
    utf16_to_utf8 = 0;
    while (*(uint8 *)(arg_1 + utf16_to_utf8++) != 0)
        ;
    malloc_2 = malloc_a8935(utf16_to_utf8);
    if (!malloc_2)
        return 0;
    malloc_3 = malloc_2;
    memcpy_import();
    return malloc_3;
}

// Duplicates a wide string.
int64 _wcsdup(int64 arg_1) {
    int64 utf16_to_utf8, malloc_2, malloc_3;
    bool value_1;

    if (!arg_1)
        return 0;
    utf16_to_utf8 = 0;
    do {
        value_1 = AT(uint16, arg_1, utf16_to_utf8) == 0;
        utf16_to_utf8 += 2;
    } while (!value_1);
    malloc_2 = malloc_a8935(utf16_to_utf8);
    if (!malloc_2)
        return 0;
    malloc_3 = malloc_2;
    memcpy_import();
    return malloc_3;
}

extern _UNKNOWN inside_b7c56;

// Lowers a string in place. Careful: it goes on inside of another function, and this C does not show what it
// hands over; the ELF uses the exact code.
int64 _strlwr(uint8 *pointer_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!*pointer_1)
        continue_at(inside_b7c56);
    return lower_string_loop(pointer_1, value_1, *pointer_1);
}

// Loop part of _strlwr. Careful: this C does not know where the original gets rax from; the ELF uses the exact
// code.
int64 lower_string_loop(int64 arg_1, int64 arg_2, uint8 arg_3) {
    int64 result;
    uint8 value_1;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (uint8 *)(result + 1);
    do {
        value_1 = arg_3 + 32;
        if ((uint32)arg_3 - 65 >= 0x1A)
            value_1 = arg_3;
        *(pointer_1 - 1) = value_1;
        arg_3 = *pointer_1++;
    } while (arg_3);
    return result;
}

extern _UNKNOWN inside_b7c9c;

// Lowers a wide string in place. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
int64 _wcslwr(uint16 *pointer_1) {
    int64 value_1, value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!*pointer_1)
        continue_at(inside_b7c9c);
    return lower_wide_string_loop(pointer_1, value_2, value_1, *pointer_1);
}

// Loop part of _wcslwr. Careful: this C does not know where the original gets rax from; the ELF uses the exact
// code.
int64 lower_wide_string_loop(int64 arg_1, int64 arg_2, int64 arg_3, uint16 arg_4) {
    int64 result;
    uint16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (uint16 *)(result + 2);
    do {
        if ((uint32)arg_4 - 65 < 0x1A || arg_4 != 215 && (uint32)arg_4 - 192 <= 0x1E)
            arg_4 += 32;
        *(pointer_1 - 1) = arg_4;
        arg_4 = *pointer_1++;
    } while (arg_4);
    return result;
}

extern _UNKNOWN inside_b7ccf;

// Uppers a string in place. Careful: it goes on inside of another function, and this C does not show what it
// hands over; the ELF uses the exact code.
int64 _strupr(uint8 *pointer_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!*pointer_1)
        continue_at(inside_b7ccf);
    return upper_string_loop(pointer_1, value_1, *pointer_1);
}

// Loop part of _strupr. Careful: this C does not know where the original gets rax from; the ELF uses the exact
// code.
int64 upper_string_loop(int64 arg_1, int64 arg_2, uint8 arg_3) {
    int64 result;
    uint8 value_1;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (uint8 *)(result + 1);
    do {
        value_1 = arg_3 - 32;
        if ((uint32)arg_3 - 97 >= 0x1A)
            value_1 = arg_3;
        *(pointer_1 - 1) = value_1;
        arg_3 = *pointer_1++;
    } while (arg_3);
    return result;
}

// Uppers a wide string in place.
uint16 *_wcsupr(uint16 *pointer_1) {
    uint16 value_1;
    uint16 *result;
    uint16 *pointer_2;

    result = pointer_1;
    value_1 = *pointer_1;
    if (*pointer_1) {
        pointer_2 = pointer_1 + 1;
        do {
            if ((uint32)value_1 - 97 < 0x1A || value_1 != 247 && (uint32)value_1 - 224 <= 0x1E)
                value_1 -= 32;
            *(pointer_2 - 1) = value_1;
            value_1 = *pointer_2++;
        } while (value_1);
    }
    return result;
}

extern _UNKNOWN inside_b7d63;

// Lowers a string after checking its buffer. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 _strlwr_s(uint8 *pointer_1, uint64 arg_1) {
    uint64 value_1;

    if (!pointer_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_1) {
        while (pointer_1[value_1]) {
            if (arg_1 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_1)
        return set_errno_value(22);
    if (!*pointer_1)
        continue_at(inside_b7d63);
    return lower_checked_string_loop(pointer_1);
}

// Loop part of _strlwr_s.
int64 lower_checked_string_loop(int64 arg_1) {
    uint8 value_1, value_2;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(arg_1 + 1);
    do {
        value_2 = value_1 + 32;
        if ((uint32)value_1 - 65 >= 0x1A)
            value_2 = value_1;
        *(pointer_1 - 1) = value_2;
        value_1 = *pointer_1++;
    } while (value_1);
    return 0;
}

// Lowers a wide string after checking its buffer.
int64 _wcslwr_s(int64 arg_1, uint64 arg_2) {
    uint64 value_1;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (*(uint16 *)(arg_1 + 2 * value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 < arg_2)
        return finish_wide_lowering(arg_1);
    else
        return set_errno_value(22);
}

// Runs the wide lowering and returns success.
int64 finish_wide_lowering(int64 arg_1) {
    _wcslwr((uint16 *)arg_1);
    return 0;
}

extern _UNKNOWN inside_b7df6;

// Uppers a string after checking its buffer. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 _strupr_s(uint8 *pointer_1, uint64 arg_1) {
    uint64 value_1;

    if (!pointer_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_1) {
        while (pointer_1[value_1]) {
            if (arg_1 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 >= arg_1)
        return set_errno_value(22);
    if (!*pointer_1)
        continue_at(inside_b7df6);
    return upper_checked_string_loop(pointer_1);
}

// Loop part of _strupr_s.
int64 upper_checked_string_loop(int64 arg_1) {
    uint8 value_1, value_2;
    uint8 *pointer_1;

    pointer_1 = (uint8 *)(arg_1 + 1);
    do {
        value_2 = value_1 - 32;
        if ((uint32)value_1 - 97 >= 0x1A)
            value_2 = value_1;
        *(pointer_1 - 1) = value_2;
        value_1 = *pointer_1++;
    } while (value_1);
    return 0;
}

// Uppers a wide string after checking its buffer.
int64 _wcsupr_s(int64 arg_1, uint64 arg_2) {
    uint64 value_1;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = 0;
    if (arg_2) {
        while (*(uint16 *)(arg_1 + 2 * value_1)) {
            if (arg_2 == ++value_1)
                return set_errno_value(22);
        }
    }
    if (value_1 < arg_2)
        return finish_wide_uppering(arg_1);
    else
        return set_errno_value(22);
}

// Runs the wide uppering and returns success.
int64 finish_wide_uppering(int64 arg_1) {
    _wcsupr((uint16 *)arg_1);
    return 0;
}

// Reverses a string in place.
int64 _strrev(int64 arg_1) {
    int64 result, value_3;
    uint64 value_1, value_2;
    char value_4;

    result = arg_1;
    value_1 = -1;
    while (*(uint8 *)(arg_1 + value_1++ + 1) != 0)
        ;
    if (value_1 >= 2) {
        value_2 = value_1 - 1;
        value_3 = 1;
        do {
            value_4 = *(uint8 *)(arg_1 + value_3 - 1);
            *(uint8 *)(arg_1 + value_3 - 1) = AT(uint8, arg_1, value_2);
            AT(uint8, arg_1, value_2) = value_4;
        } while (++value_3 < value_2--);
    }
    return result;
}

// Reverses a wide string in place.
int64 _wcsrev(int64 arg_1) {
    int64 result, value_3;
    uint64 value_1, value_2;
    int16 value_4;

    result = arg_1;
    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    if (value_1 >= 2) {
        value_2 = value_1 - 1;
        value_3 = 1;
        do {
            value_4 = *(uint16 *)(arg_1 + 2 * value_3 - 2);
            *(uint16 *)(arg_1 + 2 * value_3 - 2) = *(uint16 *)(arg_1 + 2 * value_2);
            *(uint16 *)(arg_1 + 2 * value_2) = value_4;
        } while (++value_3 < value_2--);
    }
    return result;
}

extern _UNKNOWN inside_b7eef;

// Fills a string with one character. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 _strset(uint8 *pointer_1) {
    char value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!*pointer_1)
        continue_at(inside_b7eef);
    return fill_string_loop(pointer_1, value_1);
}

// Loop part of _strset. Careful: this C does not know where the original gets rax from; the ELF uses the exact
// code.
int64 fill_string_loop(int64 arg_1, char arg_2) {
    int64 result;
    uint8 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (uint8 *)(result + 1);
    do
        *(pointer_1 - 1) = arg_2;
    while (*pointer_1++ != 0);
    return result;
}

extern _UNKNOWN inside_b7f10;

// Fills a wide string with one character. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 _wcsset(uint16 *pointer_1) {
    int16 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!*pointer_1)
        continue_at(inside_b7f10);
    return fill_wide_string_loop(pointer_1, value_1);
}

// Loop part of _wcsset. Careful: this C does not know where the original gets rax from; the ELF uses the exact
// code.
int64 fill_wide_string_loop(int64 arg_1, int16 arg_2) {
    int64 result;
    uint16 *pointer_1;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    pointer_1 = (uint16 *)(result + 2);
    do
        *(pointer_1 - 1) = arg_2;
    while (*pointer_1++ != 0);
    return result;
}

// Tests for a letter.
int64 isalpha(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x103;
    return result;
}

// Tests a character against a class mask.
int64 _isctype(int arg_1, int16 arg_2) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return (uint16)(arg_2 & c_runtime_data_1bbae0[value_1]);
    return result;
}

// Tests for an upper case letter.
int64 isupper(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 1;
    return result;
}

// Tests for a lower case letter.
int64 islower(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 2;
    return result;
}

// Tests for a digit.
int64 isdigit(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 4;
    return result;
}

// Tests for a hex digit.
int64 isxdigit(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x80;
    return result;
}

// Tests for white space.
int64 isspace(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 8;
    return result;
}

// Tests for punctuation.
int64 ispunct(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x10;
    return result;
}

// Tests for a letter or digit.
int64 isalnum(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x107;
    return result;
}

// Tests for a printable character.
int64 isprint(int arg_1) {
    int64 result;
    uint32 value_1;

    result = 0;
    if (arg_1 != 9) {
        value_1 = arg_1 + 1;
        if (value_1 <= 0x100)
            return c_runtime_data_1bbae0[value_1] & 0x157;
    }
    return result;
}

// Tests for a visible character.
int64 isgraph(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x117;
    return result;
}

// Tests for a control character.
int64 iscntrl(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x20;
    return result;
}

// Tests for a blank.
int64 isblank(int arg_1) {
    uint32 value_1;
    int64 result;

    value_1 = arg_1 + 1;
    result = 0;
    if (value_1 <= 0x100)
        return c_runtime_data_1bbae0[value_1] & 0x40;
    return result;
}

// Tests for an ASCII value.
int64 isascii(uint32 arg_1) {
    return arg_1 < 0x80;
}

// Returns class bits of a wide character, covering ASCII and Latin-1.
int64 classify_wide_character(int arg_1, int16 arg_2) {
    char value_1;
    int value_2, value_3, value_4, value_5;

    value_1 = arg_2;
    if (arg_1 == 12288 || arg_1 == 160)
        return arg_2 & 0x48;
    if ((uint16)arg_1 <= 0xBFu)
        return (uint16)(c_runtime_data_1bbae0[arg_1 + 1] & arg_2);
    value_2 = arg_2 & 0x100;
    if ((uint32)(arg_1 - 65) >= 0x1A && ((uint16)arg_1 == 215 || (uint32)(arg_1 - 223) < 0xFFFFFFE1)) {
        if ((uint32)(arg_1 - 97) >= 0x1A) {
            if ((uint16)arg_1 == 247) {
                value_4 = arg_1;
            LABEL_14:
                value_5 = value_1 & 2;
                value_3 = 0;
                if (value_4 != arg_1)
                    value_3 = value_5;
                return value_2 | (uint32)value_3;
            }
            value_4 = arg_1;
            if ((uint32)(arg_1 - 224) > 0x1E)
                goto LABEL_14;
        }
        value_4 = arg_1 - 32;
        goto LABEL_14;
    }
    value_3 = arg_2 & 1;
    return value_2 | (uint32)value_3;
}

// Lowers an ASCII letter.
int64 tolower(uint32 arg_1) {
    int64 result;

    result = arg_1 + 32;
    if (arg_1 - 65 >= 0x1A)
        return arg_1;
    return result;
}

// Uppers an ASCII letter.
int64 toupper(uint32 arg_1) {
    int64 result;

    result = arg_1 - 32;
    if (arg_1 - 97 >= 0x1A)
        return arg_1;
    return result;
}

// Returns the character class table.
void *__pctype_func(void) {
    return c_runtime_pointer_1f1cc0;
}

// Converts a multibyte string to wide text. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
uint64 mbstowcs(int64 arg_1, int64 environment_value, uint64 arg_2) {
    uint64 value_1, strlen_2, value_2;
    bool value_3;
    uint32 decode_utf8_character_2;
    uint64 buffer_1[6];

    if (!environment_value)
        return -1;
    value_1 = arg_2;
    strlen_2 = -1;
    while (*(uint8 *)(environment_value + strlen_2++ + 1) != 0)
        ;
    if (arg_1) {
        buffer_1[0] = 0;
        value_2 = 0;
        value_3 = arg_2 != 0;
        if (arg_2 && strlen_2) {
            value_2 = 0;
            do {
                decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, (int64 *)buffer_1);
                if (decode_utf8_character_2 >= (uint32)0x10000LL) {
                    *(uint16 *)(arg_1 + 2 * value_2++) = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                    LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
                }
                if (value_2 < value_1)
                    *(uint16 *)(arg_1 + 2 * value_2) = decode_utf8_character_2;
                value_3 = ++value_2 < value_1;
            } while (value_2 < value_1 && buffer_1[0] < strlen_2);
        }
        if (value_3)
            *(uint16 *)(arg_1 + 2 * value_2) = 0;
        if (value_2 < value_1)
            return value_2;
        return value_1;
    }
    return convert_utf8_to_utf16_a81b7(environment_value, strlen_2, 0, 0);
}

// Converts a wide string to multibyte text. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
uint64 wcstombs(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, value_2, value_4;
    bool value_3;
    uint32 decode_utf16_character_2;
    int value_5;
    char value_6;
    uint64 buffer_1[6];

    if (!arg_2)
        return -1;
    value_1 = arg_3;
    value_2 = -1;
    while (*(uint16 *)(arg_2 + 2 * value_2++ + 2) != 0)
        ;
    if (arg_1) {
        buffer_1[0] = 0;
        value_3 = arg_3 != 0;
        value_4 = 0;
        if (value_2 && arg_3) {
            value_4 = 0;
            do {
                decode_utf16_character_2 = decode_utf16_character(arg_2, value_2, (int64 *)buffer_1);
                if (decode_utf16_character_2 > 0x7F) {
                    value_5 = ((decode_utf16_character_2 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                    if (decode_utf16_character_2 < 0x800)
                        value_5 = 1;
                    *(uint8 *)(arg_1 + value_4++) = (0x7F80u >> value_5) | (decode_utf16_character_2 >> (6 * value_5));
                    value_6 = 6 * value_5 - 6;
                    do {
                        if (value_4 < value_1)
                            AT(uint8, arg_1, value_4) = (decode_utf16_character_2 >> value_6) & 0x3F | 0x80;
                        --value_5;
                        ++value_4;
                        value_6 -= 6;
                    } while (value_5);
                } else {
                    *(uint8 *)(arg_1 + value_4++) = decode_utf16_character_2;
                }
                value_3 = value_4 < value_1;
            } while (buffer_1[0] < value_2 && value_4 < value_1);
        }
        if (value_3)
            AT(uint8, arg_1, value_4) = 0;
        if (value_4 < value_1)
            return value_4;
        return value_1;
    }
    return convert_utf16_to_utf8_a7116(arg_2, value_2, 0, 0);
}

// Converts to wide text with size checks.
int64 mbstowcs_s(uint64 *pointer_1, uint16 *malloc_2, uint64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 strlen_2, utf8_to_utf16, value_2, utf8_to_utf16_2;
    int64 value_1, value_3, value_4;

    if (pointer_1)
        *pointer_1 = 0;
    if (!arg_2 || malloc_2 && !arg_1)
        return set_errno_value(22);
    if (arg_3 == -1) {
        value_1 = -1;
        do
            strlen_2 = value_1 + 1;
        while (*(uint8 *)(arg_2 + value_1++ + 1) != 0);
    } else {
        strlen_2 = 0;
        if (arg_3) {
            while (AT(uint8, arg_2, strlen_2)) {
                if (arg_3 == ++strlen_2) {
                    strlen_2 = arg_3;
                    break;
                }
            }
        }
    }
    value_4 = 0;
    utf8_to_utf16 = convert_utf8_to_utf16_a81b7(arg_2, strlen_2, 0, 0);
    if (pointer_1)
        *pointer_1 = utf8_to_utf16 + 1;
    if (malloc_2) {
        if (arg_3 != -1 && utf8_to_utf16 >= arg_1) {
            *malloc_2 = 0;
            return set_errno_value(34);
        }
        value_2 = utf8_to_utf16 + 1;
        if (utf8_to_utf16 >= arg_1)
            value_2 = arg_1;
        utf8_to_utf16_2 = utf8_to_utf16;
        convert_utf8_to_utf16_a81b7(arg_2, strlen_2, malloc_2, value_2);
        if (pointer_1 && utf8_to_utf16_2 >= arg_1)
            *pointer_1 = arg_1;
        value_3 = 80;
        if (utf8_to_utf16_2 < arg_1)
            return 0;
        return value_3;
    }
    return value_4;
}

// Converts to multibyte text with size checks.
int64 wcstombs_s(uint64 *pointer_1, uint8 *malloc_2, uint64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 value_1, utf16_to_utf8, value_2;
    int64 value_3, value_4;

    if (pointer_1)
        *pointer_1 = 0;
    if (!arg_2 || malloc_2 && !arg_1)
        return set_errno_value(22);
    value_1 = -1;
    while (*(uint16 *)(arg_2 + 2 * value_1++ + 2) != 0)
        ;
    value_4 = 0;
    utf16_to_utf8 = convert_utf16_to_utf8_a7116(arg_2, value_1, 0, 0);
    if (utf16_to_utf8 >= arg_3)
        utf16_to_utf8 = arg_3;
    if (pointer_1)
        *pointer_1 = utf16_to_utf8 + 1;
    if (malloc_2) {
        if (arg_3 != -1 && utf16_to_utf8 >= arg_1) {
            *malloc_2 = 0;
            return set_errno_value(34);
        }
        value_2 = utf16_to_utf8 + 1;
        if (utf16_to_utf8 >= arg_1)
            value_2 = arg_1;
        convert_utf16_to_utf8_a7116(arg_2, value_1, malloc_2, value_2);
        if (pointer_1 && utf16_to_utf8 >= arg_1)
            *pointer_1 = arg_1;
        value_3 = 80;
        if (utf16_to_utf8 < arg_1)
            return 0;
        return value_3;
    }
    return value_4;
}

// Converts one multibyte character to a wide character.
int64 mbtowc(int16 *pointer_1, uint8 *environment_value, uint64 arg_1) {
    int64 result, strlen_2, savedregs;
    uint64 value_1;
    uint32 decode_utf8_character_2;
    int16 decode_utf8_character_3;
    int64 buffer_1[3];

    result = 0;
    if (environment_value && arg_1) {
        savedregs = (int64)&savedregs;
        buffer_1[0] = 0;
        value_1 = 4;
        if (arg_1 < 4)
            value_1 = arg_1;
        strlen_2 = 0;
        while (environment_value[strlen_2]) {
            if (value_1 == ++strlen_2) {
                strlen_2 = value_1;
                break;
            }
        }
        decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, buffer_1);
        if (!*environment_value)
            buffer_1[0] = 0;
        if (pointer_1) {
            decode_utf8_character_3 = -3;
            if (decode_utf8_character_2 < (uint32)0x10000LL)
                decode_utf8_character_3 = decode_utf8_character_2;
            *pointer_1 = decode_utf8_character_3;
        }
        return buffer_1[0];
    }
    return result;
}

extern _UNKNOWN inside_b8619;

// Probably: small wrapper beside mbtowc, probably the character length. Careful: it goes on inside of another
// function, and this C does not show what it hands over; the ELF uses the exact code.
void mblen(int64 arg_1, int64 arg_2) {
    continue_at(inside_b8619);
}

// Counts the UTF-16 length of a multibyte string.
int64 _mbstrlen(int64 arg_1) {
    uint64 strlen_2;

    strlen_2 = -1;
    while (*(uint8 *)(arg_1 + strlen_2++ + 1) != 0)
        ;
    return convert_utf8_to_utf16_a81b7(arg_1, strlen_2, 0, 0);
}

// Widens an ASCII byte or returns the error value.
int64 btowc(uint32 arg_1) {
    int64 result;

    result = 0xFFFF;
    if (arg_1 <= 0x7F)
        return arg_1;
    return result;
}

// Splits a path with the standard buffer sizes.
int64 _splitpath(int arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5) {
    return split_narrow_path(*(uint8 **)&arg_1, *(int64 *)&arg_2, 3u, *(int64 *)&arg_3, 0x100u, *(int64 *)&arg_4);
}

// Splits a path into drive, folder, name and extension.
int64 split_narrow_path(uint8 *pointer_1, int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5) {
    uint64 value_1, value_2, value_12, value_13, a5a, value_18;
    uint32 value_3;
    char value_4, value_10, value_17;
    int64 value_5, value_6, value_7, value_8, value_9, value_11, value_14, value_15, a6a;
    bool value_16;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *i;
    uint8 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;

    if (!pointer_1)
        return set_errno_value(22);
    pointer_2 = pointer_1;
    if (*pointer_1)
        pointer_2 = &pointer_1[2 * (pointer_1[1] == 58)];
    value_1 = value_18;
    value_2 = a5a;
    pointer_3 = 0;
    pointer_4 = pointer_2;
    for (i = pointer_2;; ++i) {
        value_3 = (uint8)*i;
        if (value_3 > 0x2E) {
            if (value_3 == 47 || value_3 == 92) {
                pointer_4 = i + 1;
                pointer_3 = 0;
            }
            continue;
        }
        if (value_3 == 46) {
            pointer_3 = i;
            continue;
        }
        if (!*i)
            break;
    }
    pointer_5 = pointer_4 - 1;
    pointer_6 = pointer_4 - 1;
    do
        ++pointer_6;
    while (*++pointer_5 != 0);
    if (pointer_3)
        pointer_5 = pointer_3;
    value_4 = 1;
    if (arg_1 && arg_2) {
        value_5 = 0;
        value_16 = pointer_2 - pointer_1 < arg_2;
        if (pointer_2 - pointer_1 < arg_2)
            value_5 = pointer_2 - pointer_1;
        value_14 = arg_5;
        pointer_7 = pointer_2;
        value_6 = arg_3;
        memcpy_import();
        value_4 = value_16;
        value_2 = a5a;
        arg_3 = value_6;
        pointer_2 = pointer_7;
        arg_5 = value_14;
        AT(uint8, arg_1, value_5) = 0;
        value_1 = value_18;
    }
    if (arg_3 && arg_4) {
        value_7 = 0;
        if (pointer_4 - pointer_2 >= arg_4)
            value_4 = 0;
        value_17 = value_4;
        if (pointer_4 - pointer_2 < arg_4)
            value_7 = pointer_4 - pointer_2;
        value_8 = arg_5;
        value_15 = arg_3;
        memcpy_import();
        value_2 = a5a;
        arg_5 = value_8;
        AT(uint8, value_15, value_7) = 0;
        value_1 = value_18;
    } else {
        value_17 = value_4;
    }
    if (arg_5 && value_2) {
        value_9 = 0;
        value_10 = value_17;
        if (pointer_5 - pointer_4 >= value_2)
            value_10 = 0;
        value_17 = value_10;
        if (pointer_5 - pointer_4 < value_2)
            value_9 = pointer_5 - pointer_4;
        value_11 = arg_5;
        memcpy_import();
        AT(uint8, value_11, value_9) = 0;
    }
    if (!a6a || !value_1) {
        if (!value_17)
            return set_errno_value(34);
        return 0;
    }
    value_12 = pointer_6 - pointer_5;
    value_13 = 0;
    if (value_12 < value_1)
        value_13 = value_12;
    memcpy_import();
    AT(uint8, a6a, value_13) = 0;
    if (value_12 < value_1 && value_17)
        return 0;
    return set_errno_value(34);
}

// Wide form of _splitpath.
int64 _wsplitpath(int arg_1, int arg_2, int arg_3, int arg_4, int64 arg_5) {
    return split_wide_path(*(uint16 **)&arg_1, *(int64 *)&arg_2, 3u, *(int64 *)&arg_3, 0x100u, *(int64 *)&arg_4);
}

// Splits a wide path into its parts.
int64 split_wide_path(uint16 *pointer_1, int64 arg_1, uint64 arg_2, int64 arg_3, uint64 arg_4, int64 arg_5) {
    uint64 value_1, value_7, value_10, value_14, value_15, a5a, value_20;
    uint32 value_2;
    bool value_3, value_18;
    char value_4, value_12, value_19;
    int64 value_5, value_6, value_8, value_9, value_11, value_13, value_16, value_17, a6a;
    uint16 *pointer_2;
    uint16 *pointer_3;
    uint16 *pointer_4;
    uint16 *i;
    uint16 *pointer_5;
    uint16 *pointer_6;
    uint16 *pointer_7;

    if (!pointer_1)
        return set_errno_value(22);
    pointer_2 = pointer_1;
    if (*pointer_1)
        pointer_2 = &pointer_1[2 * (pointer_1[1] == 58)];
    value_1 = a5a;
    pointer_3 = 0;
    pointer_4 = pointer_2;
    for (i = pointer_2;; ++i) {
        value_2 = (uint16)*i;
        if (value_2 > 0x2E) {
            if (value_2 == 47 || value_2 == 92) {
                pointer_4 = i + 1;
                pointer_3 = 0;
            }
            continue;
        }
        if (value_2 == 46) {
            pointer_3 = i;
            continue;
        }
        if (!*i)
            break;
    }
    pointer_5 = pointer_4 - 1;
    pointer_6 = pointer_4 - 1;
    do {
        ++pointer_6;
        value_3 = pointer_5[1] == 0;
        ++pointer_5;
    } while (!value_3);
    if (pointer_3)
        pointer_5 = pointer_3;
    value_4 = 1;
    if (arg_1 && arg_2) {
        value_5 = 0;
        value_18 = pointer_2 - pointer_1 < arg_2;
        if (pointer_2 - pointer_1 < arg_2)
            value_5 = pointer_2 - pointer_1;
        value_16 = arg_5;
        pointer_7 = pointer_2;
        value_6 = arg_3;
        memcpy_import();
        value_4 = value_18;
        value_1 = a5a;
        arg_3 = value_6;
        pointer_2 = pointer_7;
        arg_5 = value_16;
        *(uint16 *)(arg_1 + 2 * value_5) = 0;
    }
    if (arg_3 && arg_4) {
        value_7 = pointer_4 - pointer_2;
        value_8 = 0;
        if (value_7 >= arg_4)
            value_4 = 0;
        value_19 = value_4;
        if (value_7 < arg_4)
            value_8 = pointer_4 - pointer_2;
        value_9 = arg_5;
        value_17 = arg_3;
        memcpy_import();
        value_1 = a5a;
        arg_5 = value_9;
        *(uint16 *)(value_17 + 2 * value_8) = 0;
    } else {
        value_19 = value_4;
    }
    if (arg_5 && value_1) {
        value_10 = pointer_5 - pointer_4;
        value_11 = 0;
        value_12 = value_19;
        if (value_10 >= value_1)
            value_12 = 0;
        value_19 = value_12;
        if (value_10 < value_1)
            value_11 = pointer_5 - pointer_4;
        value_13 = arg_5;
        memcpy_import();
        *(uint16 *)(value_13 + 2 * value_11) = 0;
    }
    if (!a6a || !value_20) {
        if (!value_19)
            return set_errno_value(34);
        return 0;
    }
    value_14 = pointer_6 - pointer_5;
    value_15 = 0;
    if (value_14 < value_20)
        value_15 = value_14;
    memcpy_import();
    *(uint16 *)(a6a + 2 * value_15) = 0;
    if (value_14 < value_20 && value_19)
        return 0;
    return set_errno_value(34);
}

// Builds a path from drive, folder, name and extension.
int64 _makepath_s(char *text_1, char *text_2, char *text_3, char *text_4, uint8 *pointer_1) {
    uint64 value_1;
    char value_2, value_4;
    bool value_3;
    int value_5;
    int64 savedregs;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    uint8 *pointer_2;

    text_5 = text_3;
    if (!text_1)
        return set_errno_value(22);
    if (text_2 && *text_2) {
        *text_1 = *text_2;
        value_1 = 2;
        text_1[1] = 58;
    } else {
        value_1 = 0;
    }
    savedregs = (int64)&savedregs;
    if (text_3) {
        value_2 = *text_3;
        if (*text_3) {
            text_6 = text_3 + 1;
            do {
                if (value_1 < 0x104)
                    text_1[value_1] = value_2;
                ++value_1;
                value_2 = *text_6++;
            } while (value_2);
            if (*text_5) {
                text_7 = text_5;
                do
                    value_3 = *text_7++ == 0;
                while (!value_3);
                if (*(text_7 - 2) != 92) {
                    do
                        value_3 = *text_5++ == 0;
                    while (!value_3);
                    if (*(text_5 - 2) != 47) {
                        if (value_1 < 0x104)
                            text_1[value_1] = 92;
                        ++value_1;
                    }
                }
            }
        }
    }
    if (text_4) {
        value_4 = *text_4;
        if (*text_4) {
            text_8 = text_4 + 1;
            do {
                if (value_1 < 0x104)
                    text_1[value_1] = value_4;
                ++value_1;
                value_4 = *text_8++;
            } while (value_4);
        }
    }
    if (pointer_1) {
        value_5 = (uint8)*pointer_1;
        if (*pointer_1 && value_5 != 46) {
            if (value_1 < 0x104) {
                text_1[value_1] = 46;
                LOW8(value_5) = *pointer_1;
            }
            ++value_1;
        }
        if ((uint8)value_5) {
            pointer_2 = pointer_1 + 1;
            do {
                if (value_1 < 0x104)
                    text_1[value_1] = value_5;
                ++value_1;
                LOW8(value_5) = *pointer_2++;
            } while ((uint8)value_5);
        }
    }
    if (value_1 >= 0x104) {
        *text_1 = 0;
        return set_errno_value(34);
    } else {
        text_1[value_1] = 0;
        return 0;
    }
}

// Builds a wide path from its parts.
int64 _wmakepath_s(uint16 *pointer_1, uint16 *pointer_2, uint16 *pointer_3, int16 *pointer_4, uint16 *pointer_5) {
    uint64 value_1;
    int16 value_2, value_4;
    bool value_3;
    int value_5;
    int64 savedregs;
    uint16 *pointer_6;
    int16 *pointer_7;
    uint16 *pointer_8;
    int16 *pointer_9;
    uint16 *pointer_10;

    pointer_6 = pointer_3;
    if (!pointer_1)
        return set_errno_value(22);
    if (pointer_2 && *pointer_2) {
        *pointer_1 = *pointer_2;
        value_1 = 2;
        pointer_1[1] = 58;
    } else {
        value_1 = 0;
    }
    savedregs = (int64)&savedregs;
    if (pointer_3) {
        value_2 = *pointer_3;
        if (*pointer_3) {
            pointer_7 = pointer_3 + 1;
            do {
                if (value_1 < 0x104)
                    pointer_1[value_1] = value_2;
                ++value_1;
                value_2 = *pointer_7++;
            } while (value_2);
            if (*pointer_6) {
                pointer_8 = pointer_6;
                do
                    value_3 = *pointer_8++ == 0;
                while (!value_3);
                if (*(pointer_8 - 2) != 92) {
                    do
                        value_3 = *pointer_6++ == 0;
                    while (!value_3);
                    if (*(pointer_6 - 2) != 47) {
                        if (value_1 < 0x104)
                            pointer_1[value_1] = 92;
                        ++value_1;
                    }
                }
            }
        }
    }
    if (pointer_4) {
        value_4 = *pointer_4;
        if (*pointer_4) {
            pointer_9 = pointer_4 + 1;
            do {
                if (value_1 < 0x104)
                    pointer_1[value_1] = value_4;
                ++value_1;
                value_4 = *pointer_9++;
            } while (value_4);
        }
    }
    if (pointer_5) {
        value_5 = (uint16)*pointer_5;
        if (*pointer_5 && value_5 != 46) {
            if (value_1 < 0x104) {
                pointer_1[value_1] = 46;
                LOW16(value_5) = *pointer_5;
            }
            ++value_1;
        }
        if ((uint16)value_5) {
            pointer_10 = pointer_5 + 1;
            do {
                if (value_1 < 0x104)
                    pointer_1[value_1] = value_5;
                ++value_1;
                LOW16(value_5) = *pointer_10++;
            } while ((uint16)value_5);
        }
    }
    if (value_1 >= 0x104) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        pointer_1[value_1] = 0;
        return 0;
    }
}

// Sorts an array.
int64 qsort(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_4;
    buffer_1[1] = 0;
    value_1 = 0;
    return heap_sort_array(arg_1, arg_2, arg_3, buffer_1);
}

// Sorts an array with a heap sort.
int64 heap_sort_array(int64 arg_1, uint64 arg_2, int64 arg_3, uint64 *pointer_1) {
    int64 result, value_5;
    uint64 value_1, value_2, value_3, value_4;
    char value_6;

    if (!arg_1 || !arg_3 || !*pointer_1)
        return set_errno_value(22);
    value_1 = arg_2;
    if (arg_2 >= 2) {
        value_2 = (arg_2 >> 1) - 1;
        do
            sift_heap_item_down(arg_1, value_2, arg_2, arg_3, pointer_1);
        while (value_2-- != 0);
        value_3 = arg_3 * (arg_2 - 1);
        do {
            --value_1;
            value_4 = arg_1 + value_3;
            value_5 = 0;
            do {
                value_6 = AT(uint8, arg_1, value_5);
                AT(uint8, arg_1, value_5) = AT(uint8, value_4, value_5);
                *(uint8 *)(value_4 + value_5++) = value_6;
            } while (arg_3 != value_5);
            sift_heap_item_down(arg_1, 0, value_1, arg_3, pointer_1);
            value_3 -= arg_3;
        } while (value_1 > 1);
    }
    return result;
}

// Moves one heap item down to its place.
void sift_heap_item_down(int64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5) {
    uint64 value_1, value_3, value_6, value_7;
    int64 value_2, value_8, value_11;
    int value_5, value_10;
    char value_12;
    int64 (*value_4)(int64, uint64, int64, uint64);
    int64 (*value_9)(int64, uint64, int64, uint64);

    value_1 = 2 * arg_2 + 1;
    if (value_1 < arg_3) {
        value_2 = 2 * arg_2;
        do {
            value_3 = value_2 + 2;
            if (value_3 < arg_3) {
                value_4 = *(int64(**)(int64, uint64, int64, uint64))arg_5;
                value_5 = AT(uint8, arg_5, 16) ? ((int64 (*)(int64, uint64, uint64, uint64, uint64))value_4)(
                                                     arg_1, arg_2, arg_1 + arg_4 * value_1, AT(uint64, arg_5, 8), arg_1 + arg_4 * value_3)
                                               : value_4(arg_1, arg_2, arg_1 + arg_4 * value_3, arg_1 + arg_4 * value_1);
                if (value_5 < 0)
                    value_1 = value_3;
            }
            value_6 = value_1;
            value_7 = arg_1 + arg_4 * arg_2;
            value_8 = arg_1 + arg_4 * value_1;
            value_9 = *(int64(**)(int64, uint64, int64, uint64))arg_5;
            if (AT(uint8, arg_5, 16))
                value_10 =
                    ((int64 (*)(int64, uint64, uint64, uint64, int64))value_9)(arg_1, value_7, value_7, AT(uint64, arg_5, 8), value_8);
            else
                value_10 = value_9(arg_1, value_7, value_8, value_7);
            if (value_10 >= 0)
                break;
            if (arg_4) {
                value_11 = 0;
                do {
                    value_12 = AT(uint8, value_7, value_11);
                    AT(uint8, value_7, value_11) = AT(uint8, value_8, value_11);
                    *(uint8 *)(value_8 + value_11++) = value_12;
                } while (arg_4 != value_11);
            }
            value_2 = 2 * value_6;
            value_1 = 2 * value_6 + 1;
            arg_2 = value_6;
        } while (value_1 < arg_3);
    }
}

// Sorts an array with a context argument.
int64 qsort_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_4;
    buffer_1[1] = arg_5;
    value_1 = 1;
    return heap_sort_array(arg_1, arg_2, arg_3, buffer_1);
}

// Binary search in a sorted array.
int64 bsearch(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = 0;
    value_1 = 0;
    return binary_search_array(arg_1, arg_2, arg_3, arg_4, buffer_1);
}

// Shared binary search loop.
int64 binary_search_array(int64 arg_1, int64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5) {
    uint64 value_1, value_6;
    int64 value_2, value_5;
    int value_4;
    bool value_7;
    int64 (*value_3)(int64, int64, uint64, int64);

    if (!arg_3)
        return 0;
    value_1 = arg_3;
    while (1) {
        value_2 = arg_2 + arg_4 * (value_1 >> 1);
        value_3 = *(int64(**)(int64, int64, uint64, int64))arg_5;
        value_4 = AT(uint8, arg_5, 16) ? ((int64 (*)(int64, int64, int64, uint64, uint64))value_3)(
                                             arg_1, arg_2, arg_1, AT(uint64, arg_5, 8), arg_2 + arg_4 * (value_1 >> 1))
                                       : value_3(arg_1, arg_2, arg_2 + arg_4 * (value_1 >> 1), arg_1);
        if (!value_4)
            break;
        value_5 = arg_4 + value_2;
        if (value_4 > 0)
            arg_2 = value_5;
        value_6 = value_1 - (value_4 > 0);
        value_7 = value_6 <= 1;
        value_1 = value_6 >> 1;
        if (value_7)
            return 0;
    }
    return value_2;
}

// Binary search with a context argument.
int64 bsearch_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    char value_1;
    uint64 buffer_1[2];

    buffer_1[0] = arg_5;
    buffer_1[1] = arg_6;
    value_1 = 1;
    return binary_search_array(arg_1, arg_2, arg_3, arg_4, buffer_1);
}

// Returns the pointer to the narrow environment variable.
int64 *get_environ_variable_pointer(void) {
    get_environment_array();
    return &long_3d7a20;
}

// Returns the pointer to the wide environment variable.
int64 *get_wenviron_variable_pointer(void) {
    get_environment_array();
    return &long_3d7a30;
}

// Returns the narrow environment array.
int64 get_narrow_environment(void) {
    return get_environment_array();
}

// Returns the wide environment array.
int64 get_wide_environment(void) {
    get_environment_array();
    return long_3d7a30;
}

// Returns a variable's value.
int64 getenv(int64 malloc_2) {
    return find_environment_value(malloc_2);
}

// Returns a variable's wide value.
int64 _wgetenv(uint16 *pointer_1) {
    int64 value_1, strlen_2, value_2;
    uint16 *pointer_2;
    uint8 *malloc_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    pointer_2 = pointer_1;
    copy_wide_argument_to_utf8(buffer_1, pointer_1);
    if (find_environment_value(malloc_3)) {
        value_1 = long_3d7a30;
        malloc_2 = malloc_3;
        strlen_2 = strlen();
        value_2 = *(uint64 *)(value_1 + 8LL * (int)find_environment_index(malloc_2, strlen_2));
        do
            value_2 += 2;
        while (*pointer_2++ != 0);
    } else {
        value_2 = 0;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return value_2;
}

// Copies a variable's value with size checks.
int64 getenv_s(uint64 *pointer_1, uint8 *malloc_2, uint64 arg_1, int64 arg_2) {
    int64 environment_value, environment_value_2;
    uint64 strlen_2, utf8_text_bounded, strlen_3;
    uint32 set_errno_value_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    if (!pointer_1 || (malloc_2 == 0) == (arg_1 != 0))
        return set_errno_value(22);
    copy_narrow_argument_to_utf8(buffer_1, arg_2);
    environment_value = find_environment_value(malloc_3);
    environment_value_2 = environment_value;
    if (malloc_2)
        *malloc_2 = 0;
    if (environment_value) {
        strlen_2 = strlen();
        set_errno_value_2 = 0;
        utf8_text_bounded = copy_utf8_text_bounded(environment_value_2, strlen_2, 0, 0) + 1;
        *pointer_1 = utf8_text_bounded;
        if (arg_1) {
            if (utf8_text_bounded <= arg_1) {
                strlen_3 = strlen();
                copy_utf8_text_bounded(environment_value_2, strlen_3, malloc_2, arg_1);
            } else {
                set_errno_value_2 = set_errno_value(34);
            }
        }
    } else {
        *pointer_1 = 0;
        set_errno_value_2 = 0;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return set_errno_value_2;
}

// Wide form of getenv_s.
int64 _wgetenv_s(uint64 *pointer_1, uint16 *malloc_2, uint64 arg_1, int64 arg_2) {
    int64 environment_value, environment_value_2;
    uint64 strlen_2, utf8_to_utf16, strlen_3;
    uint32 set_errno_value_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    if (!pointer_1 || (malloc_2 == 0) == (arg_1 != 0))
        return set_errno_value(22);
    copy_wide_argument_to_utf8(buffer_1, arg_2);
    environment_value = find_environment_value(malloc_3);
    environment_value_2 = environment_value;
    if (malloc_2)
        *malloc_2 = 0;
    if (environment_value) {
        strlen_2 = strlen();
        set_errno_value_2 = 0;
        utf8_to_utf16 = convert_utf8_to_utf16_a81b7(environment_value_2, strlen_2, 0, 0) + 1;
        *pointer_1 = utf8_to_utf16;
        if (arg_1) {
            if (utf8_to_utf16 <= arg_1) {
                strlen_3 = strlen();
                convert_utf8_to_utf16_a81b7(environment_value_2, strlen_3, malloc_2, arg_1);
            } else {
                set_errno_value_2 = set_errno_value(34);
            }
        }
    } else {
        *pointer_1 = 0;
        set_errno_value_2 = 0;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return set_errno_value_2;
}

extern _UNKNOWN inside_baf7d;

// Checks the arguments of an environment value copy. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
int64 _dupenv_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_1 || !arg_3)
        continue_at(inside_baf7d);
    return duplicate_environment_value((int64 *)arg_1, (int64 *)arg_2, arg_3);
}

// Returns an allocated copy of a variable's value.
int64 duplicate_environment_value(int64 *pointer_1, int64 *pointer_2, int64 arg_1) {
    int64 environment_value, malloc_2, malloc_3;
    uint64 strlen_2, utf8_text_bounded, strlen_3;
    uint32 value_1;
    uint8 buffer_1[600];
    uint8 *malloc_4;

    copy_narrow_argument_to_utf8(buffer_1, arg_1);
    environment_value = find_environment_value(malloc_4);
    if (environment_value) {
        strlen_2 = strlen();
        utf8_text_bounded = copy_utf8_text_bounded(environment_value, strlen_2, 0, 0) + 1;
    } else {
        utf8_text_bounded = 0;
    }
    if (pointer_2)
        *pointer_2 = utf8_text_bounded;
    value_1 = 0;
    *pointer_1 = 0;
    if (environment_value) {
        malloc_2 = malloc_a8935(utf8_text_bounded);
        *pointer_1 = malloc_2;
        if (malloc_2) {
            malloc_3 = malloc_2;
            strlen_3 = strlen();
            copy_utf8_text_bounded(environment_value, strlen_3, malloc_3, utf8_text_bounded);
        } else {
            value_1 = 12;
        }
    }
    if (malloc_4 != buffer_1)
        free_a8957(malloc_4);
    return value_1;
}

extern _UNKNOWN inside_bb069;

// Checks the arguments of a wide environment value copy. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
int64 _wdupenv_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (!arg_1 || !arg_3)
        continue_at(inside_bb069);
    return duplicate_wide_environment_value((int64 *)arg_1, (int64 *)arg_2, arg_3);
}

// Returns an allocated copy of a variable's wide value.
int64 duplicate_wide_environment_value(int64 *pointer_1, int64 *pointer_2, int64 arg_1) {
    int64 environment_value, malloc_2, malloc_3;
    uint64 strlen_2, utf8_to_utf16, strlen_3;
    uint32 value_1;
    uint8 buffer_1[600];
    uint8 *malloc_4;

    copy_wide_argument_to_utf8(buffer_1, arg_1);
    environment_value = find_environment_value(malloc_4);
    if (environment_value) {
        strlen_2 = strlen();
        utf8_to_utf16 = convert_utf8_to_utf16_a81b7(environment_value, strlen_2, 0, 0) + 1;
    } else {
        utf8_to_utf16 = 0;
    }
    if (pointer_2)
        *pointer_2 = utf8_to_utf16;
    value_1 = 0;
    *pointer_1 = 0;
    if (environment_value) {
        malloc_2 = malloc_a8935(2 * utf8_to_utf16);
        *pointer_1 = malloc_2;
        if (malloc_2) {
            malloc_3 = malloc_2;
            strlen_3 = strlen();
            convert_utf8_to_utf16_a81b7(environment_value, strlen_3, malloc_3, utf8_to_utf16);
        } else {
            value_1 = 12;
        }
    }
    if (malloc_4 != buffer_1)
        free_a8957(malloc_4);
    return value_1;
}

// Sets a variable from a name=value string.
int64 _putenv(int64 arg_1) {
    uint32 value_1;
    int64 malloc_2;
    uint8 *strchr_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    copy_narrow_argument_to_utf8(buffer_1, arg_1);
    if (!malloc_3)
        goto LABEL_7;
    if (!*malloc_3)
        goto LABEL_7;
    strchr_2 = (uint8 *)strchr();
    if (!strchr_2)
        goto LABEL_7;
    *strchr_2 = 0;
    value_1 = 0;
    malloc_2 = 0;
    if (strchr_2[1])
        malloc_2 = (int64)(strchr_2 + 1);
    if (!(uint8)set_environment_value(malloc_3, malloc_2)) {
    LABEL_7:
        set_errno_value(22);
        value_1 = -1;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return value_1;
}

// Wide form of _putenv.
int64 _wputenv(int64 arg_1) {
    uint32 value_1;
    int64 malloc_2;
    uint8 *strchr_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;

    copy_wide_argument_to_utf8(buffer_1, arg_1);
    if (!malloc_3)
        goto LABEL_7;
    if (!*malloc_3)
        goto LABEL_7;
    strchr_2 = (uint8 *)strchr();
    if (!strchr_2)
        goto LABEL_7;
    *strchr_2 = 0;
    value_1 = 0;
    malloc_2 = 0;
    if (strchr_2[1])
        malloc_2 = (int64)(strchr_2 + 1);
    if (!(uint8)set_environment_value(malloc_3, malloc_2)) {
    LABEL_7:
        set_errno_value(22);
        value_1 = -1;
    }
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return value_1;
}

// Sets a variable from name and value.
int64 _putenv_s(int64 arg_1, int64 arg_2) {
    uint32 set_errno_value_2;
    uint8 *malloc_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;
    uint8 buffer_2[600];
    uint8 *malloc_4;

    copy_narrow_argument_to_utf8(buffer_1, arg_1);
    copy_narrow_argument_to_utf8(buffer_2, arg_2);
    if (!malloc_3 || !malloc_4)
        goto LABEL_6;
    set_errno_value_2 = 0;
    malloc_2 = 0;
    if (*malloc_4)
        malloc_2 = malloc_4;
    if (!(uint8)set_environment_value(malloc_3, malloc_2))
    LABEL_6:
        set_errno_value_2 = set_errno_value(22);
    if (malloc_4 != buffer_2)
        free_a8957(malloc_4);
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return set_errno_value_2;
}

// Wide form of _putenv_s.
int64 _wputenv_s(int64 arg_1, int64 arg_2) {
    uint32 set_errno_value_2;
    uint8 *malloc_2;
    uint8 buffer_1[600];
    uint8 *malloc_3;
    uint8 buffer_2[600];
    uint8 *malloc_4;

    copy_wide_argument_to_utf8(buffer_1, arg_1);
    copy_wide_argument_to_utf8(buffer_2, arg_2);
    if (!malloc_3 || !malloc_4)
        goto LABEL_6;
    set_errno_value_2 = 0;
    malloc_2 = 0;
    if (*malloc_4)
        malloc_2 = malloc_4;
    if (!(uint8)set_environment_value(malloc_3, malloc_2))
    LABEL_6:
        set_errno_value_2 = set_errno_value(22);
    if (malloc_4 != buffer_2)
        free_a8957(malloc_4);
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    return set_errno_value_2;
}

// Searches for a file along the folders of a variable.
int64 _searchenv_s(int64 arg_1, int64 arg_2, uint8 *pointer_1) {
    int64 environment_value, strchr_2, strchr_3, value_1, environment_value_2, value_3, savedregs;
    uint64 strlen_2, strlen_3, value_4, value_5;
    bool value_2;
    uint32 set_errno_value_2;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 malloc_2[1040];
    uint8 buffer_1[600];
    uint8 *malloc_3;
    uint8 environment_value_3[528];
    uint8 buffer_2[600];
    uint8 *malloc_4;
    char buffer_3[96];
    uint8 *environment_value_4;
    uint8 *malloc_5;

    savedregs = (int64)&savedregs;
    if (!arg_1 || !arg_2 || !pointer_1)
        return set_errno_value(22);
    value_5 = 260;
    copy_narrow_argument_to_utf8(buffer_2, arg_1);
    copy_narrow_argument_to_utf8(buffer_1, arg_2);
    environment_value = find_environment_value(malloc_3);
    *pointer_1 = 0;
    if (malloc_4) {
        malloc_5 = pointer_1;
        pointer_2 = &data_15b0c2;
        while (1) {
            environment_value_4 = (uint8 *)environment_value;
            strchr_2 = strchr();
            strchr_3 = strchr_2;
            value_1 = strchr_2 ? strchr_2 - (uint64)pointer_2 : strlen();
            if ((uint64)(value_1 + strlen() + 1) <= 0x207) {
                memcpy_import();
                environment_value_3[value_1] = 92;
                copy_string_bounded_import();
                strlen_2 = strlen();
                convert_utf8_to_utf16_a81b7(environment_value_3, strlen_2, malloc_2, 0x208u);
                if ((uint8)resolve_windows_path(malloc_2, buffer_3)) {
                    if ((uint32)get_host_path_attributes(buffer_3) != -1)
                        break;
                }
            }
            environment_value_2 = 0;
            if (*pointer_2)
                environment_value_2 = (int64)environment_value_4;
            value_2 = environment_value_4 == 0 || *pointer_2 != 0;
            pointer_2 = (uint8 *)(strchr_3 + 1);
            if (!strchr_3)
                pointer_2 = 0;
            if (!value_2)
                pointer_2 = environment_value_4;
            environment_value = environment_value_2;
            if (value_2) {
                environment_value = environment_value_2;
                if (!strchr_3) {
                    value_3 = 2;
                LABEL_21:
                    set_errno_value_2 = set_errno_value(value_3);
                    goto LABEL_25;
                }
            }
        }
        strlen_3 = strlen();
        pointer_3 = malloc_5;
        value_4 = value_5;
        set_errno_value_2 = 0;
        if (copy_utf8_text_bounded(environment_value_3, strlen_3, malloc_5, value_5) >= value_4) {
            *pointer_3 = 0;
            value_3 = 34;
            goto LABEL_21;
        }
    } else {
        set_errno_value_2 = set_errno_value(22);
    }
LABEL_25:
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    if (malloc_4 != buffer_2)
        free_a8957(malloc_4);
    return set_errno_value_2;
}

// Wide form of _searchenv_s.
int64 _wsearchenv_s(int64 arg_1, int64 arg_2, uint16 *pointer_1) {
    int64 environment_value, strchr_2, strchr_3, value_1, environment_value_2, value_3, savedregs;
    uint64 strlen_2, strlen_3, value_4, value_5;
    bool value_2;
    uint32 set_errno_value_2;
    uint8 *pointer_2;
    uint16 *pointer_3;
    uint8 malloc_2[1040];
    uint8 buffer_1[600];
    uint8 *malloc_3;
    uint8 buffer_2[528];
    uint8 buffer_3[600];
    uint8 *malloc_4;
    char buffer_4[96];
    uint8 *environment_value_3;
    uint16 *malloc_5;

    savedregs = (int64)&savedregs;
    if (!arg_1 || !arg_2 || !pointer_1)
        return set_errno_value(22);
    value_5 = 260;
    copy_wide_argument_to_utf8(buffer_3, arg_1);
    copy_wide_argument_to_utf8(buffer_1, arg_2);
    environment_value = find_environment_value(malloc_3);
    *pointer_1 = 0;
    if (malloc_4) {
        malloc_5 = pointer_1;
        pointer_2 = &data_15b0c2;
        while (1) {
            environment_value_3 = (uint8 *)environment_value;
            strchr_2 = strchr();
            strchr_3 = strchr_2;
            value_1 = strchr_2 ? strchr_2 - (uint64)pointer_2 : strlen();
            if ((uint64)(value_1 + strlen() + 1) <= 0x207) {
                memcpy_import();
                buffer_2[value_1] = 92;
                copy_string_bounded_import();
                strlen_2 = strlen();
                convert_utf8_to_utf16_a81b7(buffer_2, strlen_2, malloc_2, 0x208u);
                if ((uint8)resolve_windows_path(malloc_2, buffer_4)) {
                    if ((uint32)get_host_path_attributes(buffer_4) != -1)
                        break;
                }
            }
            environment_value_2 = 0;
            if (*pointer_2)
                environment_value_2 = (int64)environment_value_3;
            value_2 = environment_value_3 == 0 || *pointer_2 != 0;
            pointer_2 = (uint8 *)(strchr_3 + 1);
            if (!strchr_3)
                pointer_2 = 0;
            if (!value_2)
                pointer_2 = environment_value_3;
            environment_value = environment_value_2;
            if (value_2) {
                environment_value = environment_value_2;
                if (!strchr_3) {
                    value_3 = 2;
                LABEL_21:
                    set_errno_value_2 = set_errno_value(value_3);
                    goto LABEL_25;
                }
            }
        }
        strlen_3 = strlen();
        pointer_3 = malloc_5;
        value_4 = value_5;
        set_errno_value_2 = 0;
        if (convert_utf8_to_utf16_a81b7(buffer_2, strlen_3, malloc_5, value_5) >= value_4) {
            *pointer_3 = 0;
            value_3 = 34;
            goto LABEL_21;
        }
    } else {
        set_errno_value_2 = set_errno_value(22);
    }
LABEL_25:
    if (malloc_3 != buffer_1)
        free_a8957(malloc_3);
    if (malloc_4 != buffer_3)
        free_a8957(malloc_4);
    return set_errno_value_2;
}

// Returns the table of exported C runtime functions.
char ***get_c_runtime_export_table(void) {
    return &c_runtime_pointer_1f5070;
}

// Formats narrow text into a caller buffer.
int64 PC_CALL sprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _sprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL vsprintf(int64 arg_1, int64 arg_2, int64 arg_3) {
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, arg_3);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, arg_4);
}

// Formats wide text into a caller buffer.
int64 PC_CALL swprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _swprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL vswprintf(int64 arg_1, int64 arg_2, int64 arg_3) {
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, arg_3);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vswprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, 0x3FFFFFFFFFFFFFFFuLL, arg_2, arg_4);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL vsnprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, arg_4);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsnprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _snwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _snwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vsnwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, arg_4);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vsnwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3, value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL sprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_2,
                                             (uint8 *)arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _sprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_2,
                                             (uint8 *)arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL vsprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_2,
                                             (uint8 *)arg_3, arg_4);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_2,
                                             (uint8 *)arg_3, value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL swprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_2, arg_3,
                                           &value_1);
}

// Formats wide text into a caller buffer.
uint64 PC_CALL _swprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_2, arg_3,
                                           &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL vswprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_2, arg_3, arg_4);
}

// Formats wide text into a caller buffer.
uint64 PC_CALL _vswprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_2, arg_3,
                                           value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf_c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                             (uint8 *)arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf_c_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                             (uint8 *)arg_3, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsnprintf_c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                             (uint8 *)arg_3, arg_4);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsnprintf_c_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                             (uint8 *)arg_3, value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _swprintf_c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                           arg_3, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _swprintf_c_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    char value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                           arg_3, &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vswprintf_c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                           arg_3, arg_4);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vswprintf_c_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, 0xFFFFFFFFFFFFFFFFLL,
                                           arg_3, value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    char value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_3,
                                             (uint8 *)arg_4, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _snprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    char value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_3,
                                             (uint8 *)arg_4, &value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsnprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_3,
                                             (uint8 *)arg_4, value_1);
}

// Formats narrow text into a caller buffer.
int64 PC_CALL _vsnprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    return format_into_checked_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint8 *)arg_1, arg_2, arg_3,
                                             (uint8 *)arg_4, value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _snwprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    char value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_3, arg_4,
                                           &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _snwprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    char value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_3, arg_4,
                                           &value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vsnwprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_3, arg_4,
                                           value_1);
}

// Formats wide text into a caller buffer.
int64 PC_CALL _vsnwprintf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    return format_into_checked_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, (uint16 *)arg_1, arg_2, arg_3, arg_4,
                                           value_1);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _scprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, &value_1);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _scprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, &value_1);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _vscprintf(int64 arg_1, int64 arg_2) {
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, arg_2);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _vscprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    return format_into_narrow_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, arg_3);
}

// Prints wide formatted text to the console.
int64 PC_CALL _scwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, &value_1);
}

// Prints wide formatted text to the console.
int64 PC_CALL _scwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, &value_1);
}

// Prints wide formatted text to the console.
int64 PC_CALL _vscwprintf(int64 arg_1, int64 arg_2) {
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, arg_2);
}

// Prints wide formatted text to the console.
int64 PC_CALL _vscwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    return format_into_wide_buffer((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, 0, arg_1, arg_3);
}

// Writes narrow formatted text to standard output.
int64 PC_CALL printf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_4;
    char *text_1;

    value_2 = arg_2;
    value_3 = arg_3;
    value_4 = arg_4;
    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream(value_1, text_1, arg_1, &value_2);
}

// Writes narrow formatted text to standard output.
int64 PC_CALL _printf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_2 = arg_3;
    value_3 = arg_4;
    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream(value_1, text_1, arg_1, &value_2);
}

// Writes narrow formatted text to standard output.
int64 PC_CALL vprintf(int64 arg_1, int64 arg_2) {
    int64 value_1;
    char *text_1;

    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream(value_1, text_1, arg_1, arg_2);
}

// Writes narrow formatted text to standard output.
int64 PC_CALL _vprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    char *text_1;

    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream(value_1, text_1, arg_1, arg_3);
}

// Writes wide formatted text to standard output.
int64 PC_CALL wprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_4;
    char *text_1;

    value_2 = arg_2;
    value_3 = arg_3;
    value_4 = arg_4;
    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream_wide(value_1, text_1, arg_1, &value_2);
}

// Writes wide formatted text to standard output.
int64 PC_CALL _wprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_2 = arg_3;
    value_3 = arg_4;
    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream_wide(value_1, text_1, arg_1, &value_2);
}

// Writes wide formatted text to standard output.
int64 PC_CALL vwprintf(int64 arg_1, int64 arg_2) {
    int64 value_1;
    char *text_1;

    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream_wide(value_1, text_1, arg_1, arg_2);
}

// Writes wide formatted text to standard output.
int64 PC_CALL _vwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;
    char *text_1;

    value_1 = (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL;
    text_1 = __acrt_iob_func(1u);
    return print_formatted_to_stream_wide(value_1, text_1, arg_1, arg_3);
}

// Writes narrow formatted text to a file.
int64 PC_CALL fprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return print_formatted_to_stream((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, &value_1);
}

// Writes narrow formatted text to a file.
int64 PC_CALL _fprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return print_formatted_to_stream((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, &value_1);
}

// Writes narrow formatted text to a file.
int64 PC_CALL vfprintf(int64 arg_1, int64 arg_2, int64 arg_3) {
    return print_formatted_to_stream((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3);
}

// Writes narrow formatted text to a file.
int64 PC_CALL _vfprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return print_formatted_to_stream((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_4);
}

// Writes wide formatted text to a file.
int64 PC_CALL fwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return print_formatted_to_stream_wide((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, &value_1);
}

// Writes wide formatted text to a file.
int64 PC_CALL _fwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return print_formatted_to_stream_wide((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, &value_1);
}

// Writes wide formatted text to a file.
int64 PC_CALL vfwprintf(int64 arg_1, int64 arg_2, int64 arg_3) {
    return print_formatted_to_stream_wide((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_3);
}

// Writes wide formatted text to a file.
int64 PC_CALL _vfwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return print_formatted_to_stream_wide((16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, arg_1, arg_2, arg_4);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _cprintf_d6c24(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    return print_console_narrow((char *)arg_1, &value_1);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _cprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return print_console_narrow((char *)arg_1, &value_1);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _vcprintf(int64 arg_1, int64 arg_2) {
    return print_console_narrow((char *)arg_1, arg_2);
}

// Prints narrow formatted text to the console.
int64 PC_CALL _vcprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    return print_console_narrow((char *)arg_1, arg_3);
}

// Prints wide formatted text to the console.
int64 PC_CALL _cwprintf_d6e9c(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    return print_console_wide((char *)arg_1, &value_1);
}

// Prints wide formatted text to the console.
int64 PC_CALL _cwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return print_console_wide((char *)arg_1, &value_1);
}

// Prints wide formatted text to the console.
int64 PC_CALL _vcwprintf(int64 arg_1, int64 arg_2) {
    return print_console_wide((char *)arg_1, arg_2);
}

// Prints wide formatted text to the console.
int64 PC_CALL _vcwprintf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    return print_console_wide((char *)arg_1, arg_3);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL sscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    double *pointer_1;

    pointer_1 = (double *)arg_3;
    value_1 = arg_4;
    return scan_formatted_input_narrow(2, arg_1, (uint64 *)0x3FFFFFFFFFFFFFFFLL, (uint8 *)arg_2, &pointer_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _sscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double *pointer_1;

    pointer_1 = (double *)arg_4;
    return scan_formatted_input_narrow(2, arg_1, (uint64 *)0x3FFFFFFFFFFFFFFFLL, (uint8 *)arg_2, &pointer_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL swscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_input_wide(2, arg_1, (char *)0x3FFFFFFFFFFFFFFFLL, (int16 *)arg_2, (uint32 *)&value_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _swscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_input_wide(2, arg_1, (char *)0x3FFFFFFFFFFFFFFFLL, (int16 *)arg_2, (uint32 *)&value_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL sscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;
    double *pointer_1;

    pointer_1 = (double *)arg_3;
    value_1 = arg_4;
    return scan_formatted_input_narrow(3, arg_1, (uint64 *)0x3FFFFFFFFFFFFFFFLL, (uint8 *)arg_2, &pointer_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _sscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double *pointer_1;

    pointer_1 = (double *)arg_4;
    return scan_formatted_input_narrow(3, arg_1, (uint64 *)0x3FFFFFFFFFFFFFFFLL, (uint8 *)arg_2, &pointer_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL swscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_input_wide(3, arg_1, (char *)0x3FFFFFFFFFFFFFFFLL, (int16 *)arg_2, (uint32 *)&value_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _swscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_input_wide(3, arg_1, (char *)0x3FFFFFFFFFFFFFFFLL, (int16 *)arg_2, (uint32 *)&value_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _snscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double *pointer_1;

    pointer_1 = (double *)arg_4;
    return scan_formatted_input_narrow(2, arg_1, (uint64 *)arg_2, (uint8 *)arg_3, &pointer_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _snscanf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    double *pointer_1;

    return scan_formatted_input_narrow(2, arg_1, (uint64 *)arg_2, (uint8 *)arg_3, &pointer_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _snwscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_input_wide(2, arg_1, (char *)arg_2, (int16 *)arg_3, (uint32 *)&value_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _snwscanf_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;

    return scan_formatted_input_wide(2, arg_1, (char *)arg_2, (int16 *)arg_3, &value_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _snscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    double *pointer_1;

    pointer_1 = (double *)arg_4;
    return scan_formatted_input_narrow(3, arg_1, (uint64 *)arg_2, (uint8 *)arg_3, &pointer_1, 0);
}

// Reads values from a narrow string by a format, through the common scanner.
int64 PC_CALL _snscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    double *pointer_1;

    return scan_formatted_input_narrow(3, arg_1, (uint64 *)arg_2, (uint8 *)arg_3, &pointer_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _snwscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_input_wide(3, arg_1, (char *)arg_2, (int16 *)arg_3, (uint32 *)&value_1, 0);
}

// Reads values from a wide string by a format, through the common scanner.
int64 PC_CALL _snwscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;

    return scan_formatted_input_wide(3, arg_1, (char *)arg_2, (int16 *)arg_3, &value_1, 0);
}

// Reads formatted values from a file with a narrow format.
int64 PC_CALL fscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_from_stream(2, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a narrow format.
int64 PC_CALL _fscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_from_stream(2, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a wide format.
int64 PC_CALL fwscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_from_stream_wide(2, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a wide format.
int64 PC_CALL _fwscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_from_stream_wide(2, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a narrow format.
int64 PC_CALL fscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_from_stream(3, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a narrow format.
int64 PC_CALL _fscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_from_stream(3, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a wide format.
int64 PC_CALL fwscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;

    value_1 = arg_3;
    value_2 = arg_4;
    return scan_formatted_from_stream_wide(3, arg_1, arg_2, &value_1);
}

// Reads formatted values from a file with a wide format.
int64 PC_CALL _fwscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1;

    value_1 = arg_4;
    return scan_formatted_from_stream_wide(3, arg_1, arg_2, &value_1);
}

// Reads formatted values from standard input with a narrow format.
int64 PC_CALL scanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream(2, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a narrow format.
int64 PC_CALL _scanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    char *text_1;

    value_1 = arg_3;
    value_2 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream(2, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a wide format.
int64 PC_CALL wscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream_wide(2, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a wide format.
int64 PC_CALL _wscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    char *text_1;

    value_1 = arg_3;
    value_2 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream_wide(2, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a narrow format.
int64 PC_CALL scanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream(3, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a narrow format.
int64 PC_CALL _scanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    char *text_1;

    value_1 = arg_3;
    value_2 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream(3, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a wide format.
int64 PC_CALL wscanf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3;
    char *text_1;

    value_1 = arg_2;
    value_2 = arg_3;
    value_3 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream_wide(3, text_1, arg_1, &value_1);
}

// Reads formatted values from standard input with a wide format.
int64 PC_CALL _wscanf_s_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2;
    char *text_1;

    value_1 = arg_3;
    value_2 = arg_4;
    text_1 = __acrt_iob_func(0);
    return scan_formatted_from_stream_wide(3, text_1, arg_1, &value_1);
}

// Console narrow scan: looks up _getch and returns what it gives.
int64 PC_CALL _cscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetch);
    return value_1();
}

// Console narrow scan: looks up _getch and returns what it gives.
int64 PC_CALL _cscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetch);
    return value_1();
}

// Console wide scan: looks up _getch and returns what it gives.
int64 PC_CALL _cwscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetch);
    return value_1();
}

// Console wide scan: looks up _getch and returns what it gives.
int64 PC_CALL _cwscanf_l(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetch);
    return value_1();
}

// Sends narrow console formatting to the common console print function.
int64 print_console_narrow(char *text_1, int64 arg_1) {
    char *text_2;
    int64 (*value_1)(char *, int64, char *, int64, uint64, int64);

    text_2 = text_1;
    if (c_runtime_byte_3e1b20 == 1) {
        value_1 = (int64 (*)(char *, int64, char *, int64, uint64, int64))c_runtime_long_3e1b18;
    } else {
        text_1 = aConioCommonVcp;
        value_1 = (int64 (*)(char *, int64, char *, int64, uint64, int64))find_builtin_windows_function(aConioCommonVcp);
        c_runtime_long_3e1b18 = (int64)value_1;
        c_runtime_byte_3e1b20 = 1;
    }
    return value_1(text_1, arg_1, text_2, (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, arg_1);
}

// Sends wide console formatting to the common console print function.
int64 print_console_wide(char *text_1, int64 arg_1) {
    char *text_2;
    int64 (*value_1)(char *, int64, char *, int64, uint64, int64);

    text_2 = text_1;
    if (c_runtime_byte_3e1b30 == 1) {
        value_1 = (int64 (*)(char *, int64, char *, int64, uint64, int64))c_runtime_long_3e1b28;
    } else {
        text_1 = aConioCommonVcw;
        value_1 = (int64 (*)(char *, int64, char *, int64, uint64, int64))find_builtin_windows_function(aConioCommonVcw);
        c_runtime_long_3e1b28 = (int64)value_1;
        c_runtime_byte_3e1b30 = 1;
    }
    return value_1(text_1, arg_1, text_2, (16 * (uint32)(c_runtime_long_3e1b10 == 0)) | 4LL, 0, arg_1);
}

// Stub that returns zero.
int64 return_zero_runtime_stub(void) {
    return 0;
}

// Logs a runtime error number from the mod and closes the game.
void __noreturn exit_on_runtime_error(int arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    write_log_line_cc1cc("the mod stops itself (runtime error R60%02d): the game will close", arg_1);
    BUG();
}

// Turns the count output format on or off and returns the old value.
int64 set_printf_count_output(char arg_1) {
    int64 result;

    result = (uint32)c_runtime_long_3e1b10;
    c_runtime_long_3e1b10 = arg_1 & 1;
    return result;
}

// Returns whether the count output format is on.
int64 get_printf_count_output(void) {
    return (uint32)c_runtime_long_3e1b10;
}

// Returns the environment pointer, or an invalid argument error for null.
int64 get_environ_checked(int64 arg_1) {
    if (arg_1)
        return get_environ_pointer((uint64 *)arg_1);
    else
        return set_errno_value(22);
}

// Stores the current narrow environment pointer.
int64 get_environ_pointer(uint64 *pointer_1) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aPEnviron);
    *pointer_1 = *(uint64 *)value_1();
    return 0;
}

// Returns the wide environment pointer, or an invalid argument error for null.
int64 get_wenviron_checked(int64 arg_1) {
    if (arg_1)
        return get_wenviron_pointer((uint64 *)arg_1);
    else
        return set_errno_value(22);
}

// Stores the current wide environment pointer.
int64 get_wenviron_pointer(uint64 *pointer_1) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aPWenviron);
    *pointer_1 = *(uint64 *)value_1();
    return 0;
}

// Probably: writes a fixed version value to the caller.
int64 get_windows_platform_value(uint32 *pointer_1) {
    if (!pointer_1)
        return set_errno_value(22);
    *pointer_1 = c_runtime_int_1f5e6c;
    return 0;
}

// Probably: writes a second fixed version value to the caller.
int64 get_windows_major_version(uint32 *pointer_1) {
    if (!pointer_1)
        return set_errno_value(22);
    *pointer_1 = c_runtime_int_1f5e68;
    return 0;
}

// Probably: writes a third fixed version value to the caller.
int64 get_windows_minor_version(uint32 *pointer_1) {
    if (!pointer_1)
        return set_errno_value(22);
    *pointer_1 = c_runtime_int_1f5e64;
    return 0;
}

// Probably: writes a stored runtime number to the caller.
int64 get_stored_runtime_value(uint32 *pointer_1) {
    if (!pointer_1)
        return set_errno_value(22);
    *pointer_1 = c_runtime_int_3e1af0;
    return 0;
}

// Stub that returns one.
int64 return_true_runtime_stub(void) {
    return 1;
}

// Stub that returns -1.
int64 return_minus_one_runtime_stub(void) {
    return 0xFFFFFFFFLL;
}

// Probably: returns the address of a fixed runtime variable.
void *get_runtime_static_pointer(void) {
    return &c_runtime_data_3e1b00;
}

// Refuses to run a narrow command line and returns -1.
int64 PC_CALL refuse_system_command(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_1, (const char *)arg_1, retaddr);
    return 0xFFFFFFFFLL;
}

// Refuses to run a wide command line and returns -1.
int64 PC_CALL refuse_system_command_wide(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start_wide(arg_1, arg_1, retaddr);
    return 0xFFFFFFFFLL;
}

// Refuses to run a piped command and logs it.
int64 PC_CALL _popen(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_1, (const char *)arg_1, retaddr);
    return 0;
}

// Refuses to run a wide piped command and logs it.
int64 PC_CALL _wpopen(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start_wide(arg_1, arg_1, retaddr);
    return 0;
}

// Refuses to start a program and returns -1.
int64 PC_CALL _spawnl(int64 arg_1, int64 arg_2) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_2, (const char *)arg_2, retaddr);
    return -1;
}

// Refuses to start a program and returns -1.
int64 PC_CALL _wspawnl(int64 arg_1, int64 arg_2) {
    int64 retaddr;

    log_refused_program_start_wide(arg_2, arg_2, retaddr);
    return -1;
}

// Refuses to replace the process with a program.
int64 PC_CALL _execl(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start((const char *)arg_1, (const char *)arg_1, retaddr);
    return -1;
}

// Refuses to replace the process with a wide-named program.
int64 PC_CALL _wexecl(int64 arg_1) {
    int64 retaddr;

    log_refused_program_start_wide(arg_1, arg_1, retaddr);
    return -1;
}

// Formats a printf format string into a narrow output buffer.
void format_printf_narrow(uint64 *pointer_1, uint8 *pointer_2, double *pointer_3, int64 arg_1) {
    int value_1, value_5, width, width_2, width_3, width_4, length_modifier_narrow, value_10, text_length_import, width_6, value_27,
        length_modifier_narrow_2, width_7, value_30;
    int width_8, width_9, length_modifier_narrow_3, value_34, text_length_import_2;
    int64 value_2, i, value_12, j, value_21, value_25, value_26, value_29, value_33;
    char value_3, value_4, value_6, value_7, value_9, value_14, value_15, value_17, value_18, value_28, value_32;
    uint32 value_8, value_24;
    uint64 width_5, value_11, value_13, value_16, value_19, value_20, value_22;
    BOOL value_23;
    int16 value_31;
    uint8 *pointer_4;
    uint64 *pointer_5;
    uint8 *pointer_6;
    uint8 *pointer_7;
    char **pointer_8;
    char *text_1;
    uint8 *pointer_9;
    uint8 *pointer_10;
    uint32 *pointer_11;
    uint8 *pointer_12;
    uint32 *pointer_13;
    uint32 *pointer_14;
    uint8 *pointer_15;
    double *pointer_16;
    uint8 *pointer_17;
    uint64 *pointer_18;
    uint8 *pointer_19;
    uint32 *pointer_20;
    uint32 *pointer_21;
    double *pointer_22;
    uint16 *pointer_23;
    uint8 *pointer_24;
    uint8 *pointer_25;
    uint8 *pointer_26;
    uint64 *pointer_27;
    char *text_2;
    uint64 *pointer_28;
    uint8 *pointer_29;
    uint8 *pointer_30;
    double *pointer_31;
    char buffer_1[5];
    double *pointer_32;
    uint64 *pointer_33;
    uint8 *buffer_2[6];

    value_29 = arg_1;
    pointer_4 = pointer_2;
    pointer_5 = pointer_1;
    buffer_2[0] = pointer_2;
    pointer_31 = pointer_3;
    pointer_32 = pointer_3;
    pointer_33 = pointer_1;
    while (2) {
        while (1) {
            pointer_6 = pointer_4;
            value_1 = *pointer_4;
            if (value_1 == 37)
                break;
            if (!*pointer_4)
                return;
            value_2 = 0;
            while ((uint8)value_1 && (uint8)value_1 != 37)
                LOW8(value_1) = pointer_4[++value_2];
            pointer_4 += value_2;
            buffer_2[0] = &pointer_6[value_2];
            if (value_2) {
                value_11 = pointer_5[2];
                for (i = 0; i != value_2; ++i) {
                    if (value_11 < pointer_5[1]) {
                        *(uint8 *)(*pointer_5 + value_11) = pointer_6[i];
                        value_11 = pointer_5[2];
                    }
                    pointer_5[2] = ++value_11;
                }
            }
        }
        pointer_30 = pointer_4;
        buffer_2[0] = pointer_4 + 1;
        read_positional_index_narrow((char **)buffer_2, pointer_31, &pointer_32);
        value_3 = 0;
        pointer_7 = buffer_2[0];
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        while (1) {
            value_8 = *pointer_7;
            if (value_8 <= 0x2A)
                break;
            switch (value_8) {
            case '0':
                value_7 = 1;
                break;
            case '-':
                value_3 = 1;
                break;
            case '+':
                value_4 = 1;
                break;
            default:
                goto LABEL_21;
            }
        LABEL_20:
            ++pointer_7;
        }
        if (value_8 == 32) {
            LOW8(value_5) = 1;
            goto LABEL_20;
        }
        if (value_8 == 35) {
            value_6 = 1;
            goto LABEL_20;
        }
    LABEL_21:
        value_30 = value_5;
        buffer_2[0] = pointer_7;
        width = read_width_or_precision_narrow((char **)buffer_2, pointer_31, (uint32 **)&pointer_32);
        width_2 = -1;
        if (*buffer_2[0] == 46) {
            ++buffer_2[0];
            width_3 = width;
            width_2 = read_width_or_precision_narrow((char **)buffer_2, pointer_31, (uint32 **)&pointer_32);
            width = width_3;
        }
        width_7 = width_2;
        width_4 = -width;
        if (width > 0)
            width_4 = width;
        if (width < 0)
            value_3 = 1;
        length_modifier_narrow = read_length_modifier_narrow(buffer_2);
        buffer_1[0] = value_3;
        buffer_1[1] = value_4;
        value_9 = value_30;
        buffer_1[2] = value_30;
        buffer_1[3] = value_6;
        buffer_1[4] = value_7;
        value_31 = 0;
        value_32 = 0;
        width_8 = width_4;
        width_9 = width_7;
        length_modifier_narrow_3 = length_modifier_narrow;
        value_10 = *buffer_2[0];
        if (*buffer_2[0]) {
            pointer_4 = ++buffer_2[0];
            if (value_10 > 82) {
                switch (value_10) {
                case 'S':
                case 's':
                    pointer_8 = (char **)pointer_32++;
                    text_1 = *pointer_8;
                    if (length_modifier_narrow == 2 ||
                        length_modifier_narrow != 3 && length_modifier_narrow != 5 && (uint8)value_10 != 83) {
                        pointer_5 = pointer_33;
                        pointer_27 = pointer_33;
                        goto LABEL_124;
                    }
                    pointer_5 = pointer_33;
                    if (!text_1) {
                        pointer_29 = pointer_4;
                        write_string_argument_narrow(pointer_33, aNull_0, buffer_1);
                        pointer_4 = pointer_29;
                        continue;
                    }
                    if (width_7 < 0) {
                        pointer_9 = pointer_4;
                        value_25 = -1;
                        do
                            width_5 = value_25 + 1;
                        while (*(uint16 *)&text_1[2 * value_25++ + 2] != 0);
                    } else if (width_7) {
                        width_5 = 0;
                        while (*(uint16 *)&text_1[2 * width_5]) {
                            if (width_7 == ++width_5) {
                                pointer_9 = pointer_4;
                                width_5 = (uint32)width_7;
                                goto LABEL_140;
                            }
                        }
                        pointer_9 = pointer_4;
                    } else {
                        pointer_9 = pointer_4;
                        width_5 = 0;
                    }
                    goto LABEL_140;
                case 'X':
                case 'x':
                    pointer_14 = (uint32 *)pointer_32++;
                    pointer_15 = pointer_4;
                    if (length_modifier_narrow == 1) {
                        value_15 = 56;
                    } else {
                        value_15 = 0;
                        if (length_modifier_narrow != 4)
                            value_15 = (16 * (length_modifier_narrow == 2)) | 0x20;
                    }
                    pointer_5 = pointer_33;
                    value_22 = *(uint64 *)pointer_14 << value_15 >> value_15;
                    value_23 = (uint8)value_10 == 88;
                    pointer_28 = pointer_33;
                    text_2 = (char *)&data_15b0c2;
                    value_24 = 16;
                    goto LABEL_134;
                case 'Z':
                    pointer_22 = pointer_32++;
                    pointer_23 = *(uint16 **)pointer_22;
                    if (pointer_23 && (text_1 = (char *)*((uint64 *)pointer_23 + 1)) != 0) {
                        pointer_9 = pointer_4;
                        pointer_5 = pointer_33;
                        if (length_modifier_narrow == 5 || length_modifier_narrow == 3) {
                            width_5 = *pointer_23 >> 1;
                        LABEL_140:
                            write_wide_argument_to_narrow(pointer_5, text_1, width_5, buffer_1);
                            pointer_4 = pointer_9;
                        } else {
                            write_padded_text_narrow(pointer_33, text_1, *pointer_23, buffer_1);
                            pointer_4 = pointer_9;
                        }
                    } else {
                        pointer_5 = pointer_33;
                        pointer_27 = pointer_33;
                        text_1 = 0;
                    LABEL_124:
                        pointer_19 = pointer_4;
                        write_string_argument_narrow(pointer_27, text_1, buffer_1);
                    LABEL_125:
                        pointer_4 = pointer_19;
                    }
                    break;
                case 'a':
                case 'e':
                case 'f':
                case 'g':
                    goto LABEL_57;
                case 'c':
                    goto LABEL_51;
                case 'd':
                case 'i':
                    pointer_13 = (uint32 *)pointer_32++;
                    if (length_modifier_narrow == 1) {
                        value_14 = 56;
                    } else {
                        value_14 = 0;
                        if (length_modifier_narrow != 4)
                            value_14 = (16 * (length_modifier_narrow == 2)) | 0x20;
                    }
                    pointer_5 = pointer_33;
                    pointer_15 = pointer_4;
                    value_21 = (int64)(*(uint64 *)pointer_13 << value_14) >> value_14;
                    value_22 = -value_21;
                    if (value_21 > 0)
                        value_22 = (int64)(*(uint64 *)pointer_13 << value_14) >> value_14;
                    text_2 = text_165f38;
                    if (value_21 >= 0) {
                        text_2 = text_158c61;
                        if (!value_4) {
                            text_2 = text_1583d9;
                            if (!(uint8)value_30)
                                text_2 = (char *)&data_15b0c2;
                        }
                    }
                    pointer_28 = pointer_33;
                    goto LABEL_130;
                case 'n':
                    pointer_16 = pointer_32;
                    pointer_5 = pointer_33;
                    if (c_runtime_byte_3c00b0 && *(uint64 *)pointer_32) {
                        value_26 = pointer_33[2];
                        pointer_17 = pointer_4;
                        memcpy_import();
                        pointer_4 = pointer_17;
                    }
                    pointer_32 = pointer_16 + 1;
                    continue;
                case 'o':
                    pointer_21 = (uint32 *)pointer_32++;
                    pointer_15 = pointer_4;
                    if (length_modifier_narrow == 1) {
                        value_18 = 56;
                    } else {
                        value_18 = 0;
                        if (length_modifier_narrow != 4)
                            value_18 = (16 * (length_modifier_narrow == 2)) | 0x20;
                    }
                    pointer_5 = pointer_33;
                    value_22 = *(uint64 *)pointer_21 << value_18 >> value_18;
                    pointer_28 = pointer_33;
                    text_2 = (char *)&data_15b0c2;
                    value_24 = 8;
                    goto LABEL_133;
                case 'p':
                    pointer_18 = (uint64 *)pointer_32++;
                    value_16 = *pointer_18;
                    LOW8(value_26) = value_3;
                    *(uint32 *)((char *)&value_26 + 1) = 0;
                    width_6 = width_4;
                    value_27 = 16;
                    length_modifier_narrow_2 = length_modifier_narrow;
                    pointer_5 = pointer_33;
                    pointer_19 = pointer_4;
                    format_integer_narrow(pointer_33, value_16, (char *)&data_15b0c2, 0x10u, 1, (char *)&value_26);
                    goto LABEL_125;
                case 'u':
                    pointer_20 = (uint32 *)pointer_32++;
                    pointer_15 = pointer_4;
                    if (length_modifier_narrow == 1) {
                        value_17 = 56;
                    } else {
                        value_17 = 0;
                        if (length_modifier_narrow != 4)
                            value_17 = (16 * (length_modifier_narrow == 2)) | 0x20;
                    }
                    pointer_5 = pointer_33;
                    value_22 = *(uint64 *)pointer_20 << value_17 >> value_17;
                    pointer_28 = pointer_33;
                    text_2 = (char *)&data_15b0c2;
                LABEL_130:
                    value_24 = 10;
                LABEL_133:
                    value_23 = 0;
                LABEL_134:
                    format_integer_narrow(pointer_28, value_22, text_2, value_24, value_23, buffer_1);
                    pointer_4 = pointer_15;
                    continue;
                default:
                    goto LABEL_104;
                }
                continue;
            }
            if (value_10 > 68) {
                if ((uint32)(value_10 - 69) >= 3)
                    goto LABEL_104;
            } else {
                if (value_10 == 37) {
                    pointer_5 = pointer_33;
                    value_19 = pointer_33[2];
                    if (value_19 < pointer_33[1]) {
                        *(uint8 *)(*pointer_33 + value_19) = 37;
                        value_19 = pointer_5[2];
                    }
                    pointer_5[2] = value_19 + 1;
                    continue;
                }
                if (value_10 != 65) {
                    if (value_10 == 67) {
                    LABEL_51:
                        pointer_10 = pointer_4;
                        pointer_11 = (uint32 *)pointer_32++;
                        LOW16(value_33) = *(uint64 *)pointer_11;
                        LOW8(text_length_import_2) = value_33;
                        LOW8(value_26) = value_3;
                        *(uint32 *)((char *)&value_26 + 1) = 0;
                        width_6 = width_4;
                        value_27 = -1;
                        length_modifier_narrow_2 = length_modifier_narrow;
                        if (length_modifier_narrow != 2 &&
                            (length_modifier_narrow == 3 || length_modifier_narrow == 5 || (uint8)value_10 == 67)) {
                            pointer_5 = pointer_33;
                            write_wide_argument_to_narrow(pointer_33, &value_33, 1u, &value_26);
                        } else {
                            pointer_5 = pointer_33;
                            write_padded_text_narrow(pointer_33, &text_length_import_2, 1, &value_26);
                        }
                        pointer_4 = pointer_10;
                        continue;
                    }
                LABEL_104:
                    pointer_24 = pointer_30;
                    pointer_25 = (uint8 *)(pointer_4 - pointer_30);
                    if (pointer_4 == pointer_30) {
                        pointer_4 = pointer_30;
                        pointer_5 = pointer_33;
                    } else {
                        pointer_5 = pointer_33;
                        value_20 = pointer_33[2];
                        pointer_26 = 0;
                        do {
                            if (value_20 < pointer_5[1]) {
                                *(uint8 *)(*pointer_5 + value_20) = pointer_26[(uint64)pointer_24];
                                value_20 = pointer_5[2];
                            }
                            ++pointer_26;
                            pointer_5[2] = ++value_20;
                        } while (pointer_25 != pointer_26);
                    }
                    continue;
                }
            }
        LABEL_57:
            ++pointer_32;
            value_34 = 0;
            value_33 = 37;
            if (value_3) {
                BYTE1(value_33) = 45;
                value_12 = 2;
            } else {
                value_12 = 1;
            }
            if (value_4)
                *((uint8 *)&value_33 + value_12++) = 43;
            if (value_9)
                *((uint8 *)&value_33 + value_12++) = 32;
            if (value_6)
                *((uint8 *)&value_33 + value_12++) = 35;
            pointer_12 = pointer_4;
            if (value_7)
                *((uint8 *)&value_33 + value_12++) = 48;
            pointer_5 = pointer_33;
            *((uint8 *)&value_33 + value_12 + 2) = 42;
            *(uint16 *)((char *)&value_33 + value_12) = 11818;
            *((uint8 *)&value_33 + value_12 + 3) = value_10;
            *((uint8 *)&value_33 + value_12 + 4) = 0;
            text_length_import = measure_text_length_import();
            text_length_import_2 = text_length_import;
            pointer_4 = pointer_12;
            if (text_length_import >= 0) {
                if ((uint32)text_length_import >= 0x31F) {
                    text_length_import_2 = 798;
                    value_28 = 0;
                    text_length_import = 798;
                }
                if ((value_29 & 0x10) != 0 && (value_10 & 0xDF) != 0x41) {
                    apply_alternate_float_form(&value_26, &text_length_import_2, buffer_1);
                    pointer_4 = pointer_12;
                    text_length_import = text_length_import_2;
                }
                if (text_length_import) {
                    value_13 = pointer_5[2];
                    for (j = 0; j != text_length_import; ++j) {
                        if (value_13 < pointer_5[1]) {
                            *(uint8 *)(*pointer_5 + value_13) = *((uint8 *)&value_26 + j);
                            value_13 = pointer_5[2];
                        }
                        pointer_5[2] = ++value_13;
                    }
                }
            }
            continue;
        }
        break;
    }
}

// Writes an integer with flags, width and precision into narrow output.
int64 format_integer_narrow(uint64 *pointer_1, uint64 arg_1, char *text_1, uint32 arg_2, int arg_3, char *text_2) {
    char value_1, value_6, value_9, value_19;
    int value_2, strlen_2, value_7, value_8, value_10, value_11;
    int64 value_3, result, value_14, value_17;
    uint64 value_4, value_12, value_13, value_15, value_16, value_18;
    bool value_5;
    int16 value_20;
    char *current_a0123456789abcd_0;
    uint8 buffer_1[37];

    value_1 = *text_1;
    value_19 = *text_1;
    value_20 = 0;
    value_2 = *((uint32 *)text_2 + 3);
    current_a0123456789abcd_0 = a0123456789abcd;
    if (arg_3)
        current_a0123456789abcd_0 = a0123456789abcd_0;
    if (arg_1 || value_2) {
        value_3 = 0;
        value_4 = arg_1;
        do {
            buffer_1[value_3++] = current_a0123456789abcd_0[value_4 % arg_2];
            value_5 = value_4 < arg_2;
            value_4 /= arg_2;
        } while (!value_5);
    } else {
        LOW32(value_3) = 0;
    }
    value_6 = text_2[3];
    if (arg_1 && arg_2 == 16 && value_6) {
        value_19 = 48;
        LOW8(value_20) = (32 * (arg_3 ^ 1)) | 0x58;
        value_1 = 48;
    } else if (arg_1 && arg_2 == 8 && value_6 && value_2 <= (int)value_3) {
        buffer_1[(uint32)value_3] = 48;
        LOW32(value_3) = value_3 + 1;
    }
    strlen_2 = strlen();
    value_7 = value_2 - value_3;
    if (value_2 <= (int)value_3)
        value_7 = 0;
    value_8 = value_3 + strlen_2;
    value_9 = *text_2;
    value_10 = *((uint32 *)text_2 + 2);
    if (!text_2[4] || value_9 || value_2 >= 0) {
        result = (uint32)(value_7 + value_8);
        value_11 = value_10 - result;
        if (value_9)
            goto LABEL_31;
    } else {
        if (value_10 > value_8)
            value_7 = value_10 - value_8;
        result = (uint32)(value_7 + value_8);
        value_11 = value_10 - result;
    }
    if (value_11 > 0) {
        value_12 = pointer_1[2];
        result = (uint32)value_11 + 1LL;
        do {
            if (value_12 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_12) = 32;
                value_12 = pointer_1[2];
            }
            pointer_1[2] = ++value_12;
            --result;
        } while (result > 1);
    }
LABEL_31:
    if (value_1) {
        value_13 = pointer_1[2];
        result = (int64)&value_20;
        do {
            if (value_13 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_13) = value_1;
                value_13 = pointer_1[2];
            }
            pointer_1[2] = ++value_13;
            value_1 = *(uint8 *)result++;
        } while (value_1);
    }
    if (value_7 > 0) {
        value_14 = (uint32)value_7;
        value_15 = pointer_1[2];
        result = value_14 + 1;
        do {
            if (value_15 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_15) = 48;
                value_15 = pointer_1[2];
            }
            pointer_1[2] = ++value_15;
            --result;
        } while (result > 1);
    }
    if ((uint32)value_3) {
        value_16 = pointer_1[2];
        result = (int)value_3 - 1LL;
        do {
            if (value_16 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_16) = buffer_1[result];
                value_16 = pointer_1[2];
            }
            pointer_1[2] = ++value_16;
        } while ((uint32)result-- != 0);
    }
    if (*text_2 && value_11 > 0) {
        value_17 = (uint32)value_11;
        value_18 = pointer_1[2];
        result = value_17 + 1;
        do {
            if (value_18 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_18) = 32;
                value_18 = pointer_1[2];
            }
            pointer_1[2] = ++value_18;
            --result;
        } while (result > 1);
    }
    return result;
}

// Writes a wide string argument as narrow text with padding.
uint64 write_wide_argument_to_narrow(uint64 *pointer_1, int64 arg_1, uint64 arg_2, uint64 arg_3) {
    uint64 result, value_1, value_2, value_3, value_4, value_5, value_12, value_14, value_15, value_17, value_19, value_20;
    uint32 value_6, value_16, value_21;
    int64 value_7, value_9, value_10, value_13, value_23;
    bool value_8;
    char value_11, value_22;
    int value_18;

    result = arg_3;
    value_1 = AT(uint32, arg_3, 12);
    value_2 = 0;
    value_3 = 0;
    do {
        value_4 = value_3;
        value_5 = value_2;
        if (value_3 >= arg_2)
            break;
        ++value_3;
        value_6 = *(uint16 *)(arg_1 + 2 * value_4);
        if (value_4 + 1 != arg_2 && value_6 - 56320 >= 0xFFFFFC00) {
            if ((*(uint16 *)(arg_1 + 2 * value_4 + 2) & 0xFC00) == 0xDC00) {
                value_3 = value_4 + 2;
                value_6 = *(uint16 *)(arg_1 + 2 * value_4 + 2) + (value_6 << 10) - 56613888;
            }
        LABEL_9:
            value_7 = 2LL - (value_6 < (uint32)0x10000LL);
            value_8 = value_6 < 0x800;
            value_9 = 0;
            if (!value_8)
                value_9 = value_7;
            value_2 = value_5 + value_9 + 2;
            continue;
        }
        if ((uint16)value_6 > 0x7Fu)
            goto LABEL_9;
        value_2 = value_5 + 1;
    } while ((value_1 & 0x80000000) != 0LL || value_2 <= value_1);
    value_10 = AT(int, result, 8) - value_5;
    if (!*(uint8 *)result && value_10 > 0) {
        value_11 = (16 * AT(uint8, result, 4)) | 0x20;
        value_12 = pointer_1[2];
        value_13 = value_10 + 1;
        do {
            if (value_12 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_12) = value_11;
                value_12 = pointer_1[2];
            }
            pointer_1[2] = ++value_12;
            --value_13;
        } while (value_13 > 1);
    }
    if (value_4) {
        value_14 = 0;
        do {
            value_15 = value_14 + 1;
            value_16 = *(uint16 *)(arg_1 + 2 * value_14);
            if (value_14 + 1 == value_4 || value_16 - 56320 < 0xFFFFFC00) {
                if ((uint16)value_16 <= 0x7Fu) {
                    value_17 = pointer_1[2];
                    if (value_17 < pointer_1[1]) {
                        *(uint8 *)(*pointer_1 + value_17) = value_16;
                        value_17 = pointer_1[2];
                    }
                    pointer_1[2] = value_17 + 1;
                    goto LABEL_38;
                }
            } else if ((*(uint16 *)(arg_1 + 2 * value_14 + 2) & 0xFC00) == 0xDC00) {
                value_16 = *(uint16 *)(arg_1 + 2 * value_14 + 2) + (value_16 << 10) - 56613888;
                value_15 = value_14 + 2;
            }
            value_18 = ((value_16 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
            if (value_16 < 0x800)
                value_18 = 1;
            value_19 = pointer_1[2];
            if (value_19 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_19) = (0x7F80u >> value_18) | (value_16 >> (6 * value_18));
                value_19 = pointer_1[2];
            }
            value_20 = value_19 + 1;
            pointer_1[2] = value_20;
            value_21 = value_18 + 1;
            value_22 = 6 * value_18 - 6;
            do {
                if (value_20 < pointer_1[1]) {
                    *(uint8 *)(*pointer_1 + value_20) = (value_16 >> value_22) & 0x3F | 0x80;
                    value_20 = pointer_1[2];
                }
                pointer_1[2] = ++value_20;
                --value_21;
                value_22 -= 6;
            } while (value_21 > 1);
        LABEL_38:
            value_14 = value_15;
        } while (value_15 < value_4);
    }
    if (*(uint8 *)result && value_10 > 0) {
        result = pointer_1[2];
        value_23 = value_10 + 1;
        do {
            if (result < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + result) = 32;
                result = pointer_1[2];
            }
            pointer_1[2] = ++result;
            --value_23;
        } while (value_23 > 1);
    }
    return result;
}

// Copies narrow text into the output with width padding.
int64 write_padded_text_narrow(uint64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result, value_3, i;
    char value_1;
    uint64 value_2, value_4, value_5;

    result = AT(int, arg_3, 8) - arg_2;
    if (!*(uint8 *)arg_3 && result > 0) {
        value_1 = (16 * AT(uint8, arg_3, 4)) | 0x20;
        value_2 = pointer_1[2];
        value_3 = result + 1;
        do {
            if (value_2 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_2) = value_1;
                value_2 = pointer_1[2];
            }
            pointer_1[2] = ++value_2;
            --value_3;
        } while (value_3 > 1);
    }
    if (arg_2) {
        value_4 = pointer_1[2];
        for (i = 0; i != arg_2; ++i) {
            if (value_4 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_4) = AT(uint8, arg_1, i);
                value_4 = pointer_1[2];
            }
            pointer_1[2] = ++value_4;
        }
    }
    if (*(uint8 *)arg_3 && result > 0) {
        value_5 = pointer_1[2];
        ++result;
        do {
            if (value_5 < pointer_1[1]) {
                *(uint8 *)(*pointer_1 + value_5) = 32;
                value_5 = pointer_1[2];
            }
            pointer_1[2] = ++value_5;
            --result;
        } while (result > 1);
    }
    return result;
}

// Writes a narrow string argument, using a null marker and precision.
int64 write_string_argument_narrow(int64 arg_1, char *text_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    char *text_2;

    do {
        text_2 = text_1;
        text_1 = aNull_0;
    } while (!text_2);
    value_1 = AT(uint32, arg_2, 12);
    if ((int)value_1 < 0) {
        value_3 = -1;
        do
            value_2 = value_3 + 1;
        while (text_2[++value_3] != 0);
    } else {
        value_2 = 0;
        if (AT(uint32, arg_2, 12)) {
            while (text_2[value_2]) {
                if (value_1 == ++value_2) {
                    value_2 = AT(uint32, arg_2, 12);
                    return write_padded_text_narrow((uint64 *)arg_1, text_2, value_2, arg_2);
                }
            }
        }
    }
    return write_padded_text_narrow((uint64 *)arg_1, text_2, value_2, arg_2);
}

// Formats a wide printf format string into a wide output buffer.
void format_printf_wide(uint64 *pointer_1, uint16 *pointer_2, double *pointer_3, int64 arg_1) {
    int value_1, value_5, width, width_2, width_3, width_4, length_modifier_wide, value_10, width_5, text_length_import, width_7, value_35,
        length_modifier_wide_2, width_8;
    int value_37, width_9, width_10, length_modifier_wide_3, value_42, text_length_import_2;
    int64 value_2, width_6, value_11, value_13, value_14, value_15, value_16, value_23, value_25, value_26, value_27, value_28, value_33,
        value_34;
    int64 value_38, value_41;
    char value_3, value_4, value_6, value_7, value_9, value_17, value_18, value_20, value_21, value_36, value_40;
    uint32 value_8, value_32;
    uint64 value_12, value_19, value_22, value_24, value_29, value_30;
    BOOL value_31;
    int16 value_39;
    int64 *pointer_4;
    uint16 *pointer_5;
    uint16 *pointer_6;
    char **pointer_7;
    char *text_1;
    uint16 *pointer_8;
    uint16 *pointer_9;
    uint32 *pointer_10;
    uint32 *pointer_11;
    uint32 *pointer_12;
    double *pointer_13;
    uint16 *pointer_14;
    uint64 *pointer_15;
    uint16 *pointer_16;
    uint32 *pointer_17;
    uint32 *pointer_18;
    double *pointer_19;
    uint16 *pointer_20;
    uint16 *pointer_21;
    int64 *pointer_22;
    uint16 *pointer_23;
    char *text_2;
    int64 *pointer_24;
    uint16 *pointer_25;
    double *pointer_26;
    char buffer_1[5];
    double *pointer_27;
    int64 *pointer_28;
    uint16 *buffer_2[6];

    value_38 = arg_1;
    pointer_4 = pointer_1;
    pointer_26 = pointer_3;
    pointer_27 = pointer_3;
    pointer_28 = pointer_1;
    while (2) {
        while (1) {
            value_1 = (uint16)*pointer_2;
            if (value_1 == 37)
                break;
            if (!*pointer_2)
                return;
            value_2 = 0;
            while ((uint16)value_1 && (uint16)value_1 != 37)
                LOW16(value_1) = pointer_2[++value_2];
            pointer_9 = &pointer_2[value_2];
            buffer_2[0] = &pointer_2[value_2];
            if (value_2 * 2) {
                value_11 = (value_2 * 2) >> 1;
                value_12 = pointer_4[1];
                value_13 = pointer_4[2];
                value_14 = *pointer_4 + 2 * value_13;
                value_15 = 0;
                do {
                    if (value_13 + value_15 < value_12)
                        *(uint16 *)(value_14 + 2 * value_15) = pointer_2[value_15];
                    ++value_15;
                } while (value_11 != value_15);
                pointer_4[2] = value_15 + value_13;
                pointer_2 = pointer_9;
            }
        }
        pointer_25 = pointer_2;
        buffer_2[0] = pointer_2 + 1;
        read_positional_index_wide(buffer_2, pointer_26, &pointer_27);
        value_3 = 0;
        pointer_5 = buffer_2[0];
        value_4 = 0;
        value_5 = 0;
        value_6 = 0;
        value_7 = 0;
        while (1) {
            value_8 = *pointer_5;
            if (value_8 <= 0x2A)
                break;
            switch (value_8) {
            case '0':
                value_7 = 1;
                break;
            case '-':
                value_3 = 1;
                break;
            case '+':
                value_4 = 1;
                break;
            default:
                goto LABEL_21;
            }
        LABEL_20:
            ++pointer_5;
        }
        if (value_8 == 32) {
            LOW8(value_5) = 1;
            goto LABEL_20;
        }
        if (value_8 == 35) {
            value_6 = 1;
            goto LABEL_20;
        }
    LABEL_21:
        value_37 = value_5;
        buffer_2[0] = pointer_5;
        width = read_width_or_precision_wide(buffer_2, pointer_26, (uint32 **)&pointer_27);
        width_2 = -1;
        if (*buffer_2[0] == 46) {
            ++buffer_2[0];
            width_3 = width;
            width_2 = read_width_or_precision_wide(buffer_2, pointer_26, (uint32 **)&pointer_27);
            width = width_3;
        }
        width_8 = width_2;
        width_4 = -width;
        if (width > 0)
            width_4 = width;
        if (width < 0)
            value_3 = 1;
        length_modifier_wide = read_length_modifier_wide(buffer_2);
        buffer_1[0] = value_3;
        buffer_1[1] = value_4;
        value_9 = value_37;
        buffer_1[2] = value_37;
        buffer_1[3] = value_6;
        buffer_1[4] = value_7;
        value_39 = 0;
        value_40 = 0;
        width_9 = width_4;
        width_10 = width_8;
        length_modifier_wide_3 = length_modifier_wide;
        value_10 = *buffer_2[0];
        if (*buffer_2[0]) {
            width_5 = width_4;
            pointer_6 = ++buffer_2[0];
            if (value_10 > 82) {
                switch (value_10) {
                case 'S':
                case 's':
                    pointer_7 = (char **)pointer_27++;
                    text_1 = *pointer_7;
                    if (length_modifier_wide == 2 ||
                        length_modifier_wide != 3 && length_modifier_wide != 5 && (uint8)(value_38 & 4) >> 2 == (value_10 == 83)) {
                        pointer_4 = pointer_28;
                        pointer_22 = pointer_28;
                        goto LABEL_118;
                    }
                    pointer_4 = pointer_28;
                    if (!text_1) {
                        pointer_8 = pointer_6;
                        write_string_argument_wide(pointer_28, aNull_0, buffer_1);
                        break;
                    }
                    if (width_8 < 0) {
                        pointer_8 = pointer_6;
                        value_33 = -1;
                        do
                            width_6 = value_33 + 1;
                        while (*(uint16 *)&text_1[2 * value_33++ + 2] != 0);
                    } else if (width_8) {
                        width_6 = 0;
                        while (*(uint16 *)&text_1[2 * width_6]) {
                            if (width_8 == ++width_6) {
                                pointer_8 = pointer_6;
                                width_6 = (uint32)width_8;
                                goto LABEL_133;
                            }
                        }
                        pointer_8 = pointer_6;
                    } else {
                        pointer_8 = pointer_6;
                        width_6 = 0;
                    }
                    goto LABEL_133;
                case 'X':
                case 'x':
                    pointer_12 = (uint32 *)pointer_27++;
                    pointer_8 = pointer_6;
                    if (length_modifier_wide == 1) {
                        value_18 = 56;
                    } else {
                        value_18 = 0;
                        if (length_modifier_wide != 4)
                            value_18 = (16 * (length_modifier_wide == 2)) | 0x20;
                    }
                    pointer_4 = pointer_28;
                    value_30 = *(uint64 *)pointer_12 << value_18 >> value_18;
                    value_31 = value_10 == 88;
                    pointer_24 = pointer_28;
                    value_32 = 16;
                    goto LABEL_127;
                case 'Z':
                    pointer_19 = pointer_27++;
                    pointer_20 = *(uint16 **)pointer_19;
                    if (!pointer_20 || (text_1 = (char *)*((uint64 *)pointer_20 + 1)) == 0) {
                        pointer_4 = pointer_28;
                        pointer_22 = pointer_28;
                        text_1 = 0;
                    LABEL_118:
                        pointer_16 = pointer_6;
                        write_string_argument_wide(pointer_22, text_1, buffer_1);
                    LABEL_119:
                        pointer_6 = pointer_16;
                        goto LABEL_135;
                    }
                    pointer_8 = pointer_6;
                    pointer_4 = pointer_28;
                    if (length_modifier_wide == 5 || length_modifier_wide == 3) {
                        width_6 = *pointer_20 >> 1;
                    LABEL_133:
                        write_padded_text_wide(pointer_4, text_1, width_6, buffer_1);
                    } else {
                        write_utf8_argument_to_wide(pointer_28, text_1, *pointer_20, buffer_1);
                    }
                    break;
                case 'a':
                case 'e':
                case 'f':
                case 'g':
                    goto LABEL_57;
                case 'c':
                    goto LABEL_51;
                case 'd':
                case 'i':
                    pointer_11 = (uint32 *)pointer_27++;
                    if (length_modifier_wide == 1) {
                        value_17 = 56;
                    } else {
                        value_17 = 0;
                        if (length_modifier_wide != 4)
                            value_17 = (16 * (length_modifier_wide == 2)) | 0x20;
                    }
                    pointer_4 = pointer_28;
                    pointer_23 = pointer_6;
                    value_28 = (int64)(*(uint64 *)pointer_11 << value_17) >> value_17;
                    value_29 = -value_28;
                    if (value_28 > 0)
                        value_29 = (int64)(*(uint64 *)pointer_11 << value_17) >> value_17;
                    text_2 = text_165f38;
                    if (value_28 >= 0) {
                        text_2 = text_158c61;
                        if (!value_4) {
                            text_2 = text_1583d9;
                            if (!(uint8)value_37)
                                text_2 = (char *)&data_15b0c2;
                        }
                    }
                    format_integer_wide(pointer_28, value_29, (uint8 *)text_2, 0xAu, 0, buffer_1);
                    pointer_6 = pointer_23;
                    goto LABEL_135;
                case 'n':
                    pointer_13 = pointer_27;
                    pointer_4 = pointer_28;
                    if (c_runtime_byte_3c00b0 && *(uint64 *)pointer_27) {
                        value_34 = pointer_28[2];
                        pointer_14 = pointer_6;
                        memcpy_import();
                        pointer_6 = pointer_14;
                    }
                    pointer_27 = pointer_13 + 1;
                    goto LABEL_135;
                case 'o':
                    pointer_18 = (uint32 *)pointer_27++;
                    pointer_8 = pointer_6;
                    if (length_modifier_wide == 1) {
                        value_21 = 56;
                    } else {
                        value_21 = 0;
                        if (length_modifier_wide != 4)
                            value_21 = (16 * (length_modifier_wide == 2)) | 0x20;
                    }
                    pointer_4 = pointer_28;
                    value_30 = *(uint64 *)pointer_18 << value_21 >> value_21;
                    pointer_24 = pointer_28;
                    value_32 = 8;
                    goto LABEL_126;
                case 'p':
                    pointer_15 = (uint64 *)pointer_27++;
                    value_19 = *pointer_15;
                    LOW8(value_34) = value_3;
                    *(uint32 *)((char *)&value_34 + 1) = 0;
                    width_7 = width_4;
                    value_35 = 16;
                    length_modifier_wide_2 = length_modifier_wide;
                    pointer_4 = pointer_28;
                    pointer_16 = pointer_6;
                    format_integer_wide(pointer_28, value_19, (uint8 *)&data_15b0c2, 0x10u, 1, (char *)&value_34);
                    goto LABEL_119;
                case 'u':
                    pointer_17 = (uint32 *)pointer_27++;
                    pointer_8 = pointer_6;
                    if (length_modifier_wide == 1) {
                        value_20 = 56;
                    } else {
                        value_20 = 0;
                        if (length_modifier_wide != 4)
                            value_20 = (16 * (length_modifier_wide == 2)) | 0x20;
                    }
                    pointer_4 = pointer_28;
                    value_30 = *(uint64 *)pointer_17 << value_20 >> value_20;
                    pointer_24 = pointer_28;
                    value_32 = 10;
                LABEL_126:
                    value_31 = 0;
                LABEL_127:
                    format_integer_wide(pointer_24, value_30, (uint8 *)&data_15b0c2, value_32, value_31, buffer_1);
                    break;
                default:
                    goto LABEL_99;
                }
            LABEL_134:
                pointer_6 = pointer_8;
            LABEL_135:
                pointer_2 = pointer_6;
                continue;
            }
            if (value_10 > 68) {
                if ((uint32)(value_10 - 69) >= 3) {
                LABEL_99:
                    pointer_21 = pointer_25;
                    if (pointer_6 == pointer_25) {
                        pointer_6 = pointer_25;
                        pointer_4 = pointer_28;
                    } else {
                        value_23 = pointer_6 - pointer_25;
                        pointer_4 = pointer_28;
                        value_24 = pointer_28[1];
                        value_25 = pointer_28[2];
                        value_26 = *pointer_28 + 2 * value_25;
                        value_27 = 0;
                        do {
                            if (value_25 + value_27 < value_24)
                                *(uint16 *)(value_26 + 2 * value_27) = pointer_21[value_27];
                            ++value_27;
                        } while (value_23 != value_27);
                        pointer_4[2] = value_27 + value_25;
                    }
                    goto LABEL_135;
                }
            } else {
                if (value_10 == 37) {
                    pointer_4 = pointer_28;
                    value_22 = pointer_28[2];
                    if (value_22 < pointer_28[1])
                        *(uint16 *)(*pointer_28 + 2 * value_22) = 37;
                    pointer_4[2] = value_22 + 1;
                    goto LABEL_135;
                }
                if (value_10 != 65) {
                    if (value_10 == 67) {
                    LABEL_51:
                        pointer_8 = pointer_6;
                        pointer_10 = (uint32 *)pointer_27++;
                        LOW16(value_41) = *(uint64 *)pointer_10;
                        LOW8(text_length_import_2) = value_41;
                        LOW8(value_34) = value_3;
                        *(uint32 *)((char *)&value_34 + 1) = 0;
                        width_7 = width_5;
                        value_35 = -1;
                        length_modifier_wide_2 = length_modifier_wide;
                        if (length_modifier_wide == 2 ||
                            length_modifier_wide != 3 && length_modifier_wide != 5 && (uint8)(value_38 & 4) >> 2 == (value_10 == 67)) {
                            pointer_4 = pointer_28;
                            write_utf8_argument_to_wide(pointer_28, &text_length_import_2, 1u, &value_34);
                        } else {
                            pointer_4 = pointer_28;
                            write_padded_text_wide(pointer_28, &value_41, 1, (char *)&value_34);
                        }
                        goto LABEL_134;
                    }
                    goto LABEL_99;
                }
            }
        LABEL_57:
            ++pointer_27;
            value_42 = 0;
            value_41 = 37;
            if (value_3) {
                BYTE1(value_41) = 45;
                value_16 = 2;
            } else {
                value_16 = 1;
            }
            if (value_4)
                *((uint8 *)&value_41 + value_16++) = 43;
            if (value_9)
                *((uint8 *)&value_41 + value_16++) = 32;
            if (value_6)
                *((uint8 *)&value_41 + value_16++) = 35;
            pointer_8 = pointer_6;
            if (value_7)
                *((uint8 *)&value_41 + value_16++) = 48;
            pointer_4 = pointer_28;
            *((uint8 *)&value_41 + value_16 + 2) = 42;
            *(uint16 *)((char *)&value_41 + value_16) = 11818;
            *((uint8 *)&value_41 + value_16 + 3) = value_10;
            *((uint8 *)&value_41 + value_16 + 4) = 0;
            text_length_import = measure_text_length_import();
            text_length_import_2 = text_length_import;
            if (text_length_import >= 0) {
                if ((uint32)text_length_import >= 0x31F) {
                    text_length_import_2 = 798;
                    value_36 = 0;
                    text_length_import = 798;
                }
                if ((value_38 & 0x10) != 0 && (value_10 & 0xDF) != 0x41) {
                    apply_alternate_float_form(&value_34, &text_length_import_2, buffer_1);
                    text_length_import = text_length_import_2;
                }
                append_utf8_as_wide(pointer_4, &value_34, text_length_import);
            }
            goto LABEL_134;
        }
        break;
    }
}

// Writes an integer with flags, width and precision into wide output.
int64 format_integer_wide(int64 *pointer_1, uint64 arg_1, uint8 *pointer_2, uint32 arg_2, int arg_3, char *text_1) {
    uint8 value_1, value_28;
    int value_2, strlen_2, value_7, value_8, value_10, value_11;
    int64 value_3, result, value_12, value_17, value_18, value_23, value_24, value_25;
    uint64 value_4, value_13, value_14, value_15, value_16, value_19, value_20, value_21, value_22, value_26, value_27;
    bool value_5;
    char value_6, value_9;
    int16 value_29;
    char *current_a0123456789abcd_0;
    uint8 *pointer_3;
    uint8 buffer_1[37];

    value_1 = *pointer_2;
    value_28 = *pointer_2;
    value_29 = 0;
    value_2 = *((uint32 *)text_1 + 3);
    current_a0123456789abcd_0 = a0123456789abcd;
    if (arg_3)
        current_a0123456789abcd_0 = a0123456789abcd_0;
    if (arg_1 || value_2) {
        value_3 = 0;
        value_4 = arg_1;
        do {
            buffer_1[value_3++] = current_a0123456789abcd_0[value_4 % arg_2];
            value_5 = value_4 < arg_2;
            value_4 /= arg_2;
        } while (!value_5);
    } else {
        LOW32(value_3) = 0;
    }
    value_6 = text_1[3];
    if (arg_1 && arg_2 == 16 && value_6) {
        value_28 = 48;
        LOW8(value_29) = (32 * (arg_3 ^ 1)) | 0x58;
        value_1 = 48;
    } else if (arg_1 && arg_2 == 8 && value_6 && value_2 <= (int)value_3) {
        buffer_1[(uint32)value_3] = 48;
        LOW32(value_3) = value_3 + 1;
    }
    strlen_2 = strlen();
    value_7 = value_2 - value_3;
    if (value_2 <= (int)value_3)
        value_7 = 0;
    value_8 = value_3 + strlen_2;
    value_9 = *text_1;
    value_10 = *((uint32 *)text_1 + 2);
    if (!text_1[4] || value_9 || value_2 >= 0) {
        result = (uint32)(value_7 + value_8);
        value_11 = value_10 - result;
        if (value_9)
            goto LABEL_32;
    } else {
        if (value_10 > value_8)
            value_7 = value_10 - value_8;
        result = (uint32)(value_7 + value_8);
        value_11 = value_10 - result;
    }
    if (value_11 > 0) {
        value_12 = *pointer_1;
        value_13 = pointer_1[1];
        value_14 = pointer_1[2];
        result = (uint32)value_11 + 1LL;
        do {
            if (value_14 < value_13)
                *(uint16 *)(value_12 + 2 * value_14) = 32;
            ++value_14;
            --result;
        } while (result > 1);
        pointer_1[2] = value_14;
    }
LABEL_32:
    if (value_1) {
        result = *pointer_1;
        value_15 = pointer_1[1];
        value_16 = pointer_1[2];
        pointer_3 = (uint8 *)&value_29;
        do {
            if (value_16 < value_15)
                *(uint16 *)(result + 2 * value_16) = value_1;
            ++value_16;
            value_1 = *pointer_3++;
        } while (value_1);
        pointer_1[2] = value_16;
    }
    if (value_7 > 0) {
        value_17 = (uint32)value_7;
        value_18 = *pointer_1;
        value_19 = pointer_1[1];
        value_20 = pointer_1[2];
        result = value_17 + 1;
        do {
            if (value_20 < value_19)
                *(uint16 *)(value_18 + 2 * value_20) = 48;
            ++value_20;
            --result;
        } while (result > 1);
        pointer_1[2] = value_20;
    }
    if ((uint32)value_3) {
        result = *pointer_1;
        value_21 = pointer_1[1];
        value_22 = pointer_1[2];
        value_23 = (int)value_3 - 1LL;
        do {
            if (value_22 < value_21)
                *(uint16 *)(result + 2 * value_22) = (uint8)buffer_1[value_23];
            ++value_22;
        } while ((uint32)value_23-- != 0);
        pointer_1[2] = value_22;
    }
    if (value_9 && value_11 > 0) {
        value_24 = (uint32)value_11;
        value_25 = *pointer_1;
        value_26 = pointer_1[1];
        value_27 = pointer_1[2];
        result = value_24 + 1;
        do {
            if (value_27 < value_26)
                *(uint16 *)(value_25 + 2 * value_27) = 32;
            ++value_27;
            --result;
        } while (result > 1);
        pointer_1[2] = value_27;
    }
    return result;
}

// Copies text into wide output with width padding.
int64 write_padded_text_wide(int64 *pointer_1, int64 arg_1, int64 arg_2, char *text_1) {
    int64 result, value_3, value_6, value_8, value_9, i, value_10;
    char value_1;
    int16 value_2;
    uint64 value_4, value_5, value_7, value_11, value_12;

    result = *((int *)text_1 + 2) - arg_2;
    value_1 = *text_1;
    if (!*text_1 && result > 0) {
        value_2 = (16 * (uint8)text_1[4]) | 0x20;
        value_3 = *pointer_1;
        value_4 = pointer_1[1];
        value_5 = pointer_1[2];
        value_6 = result + 1;
        do {
            if (value_5 < value_4)
                *(uint16 *)(value_3 + 2 * value_5) = value_2;
            ++value_5;
            --value_6;
        } while (value_6 > 1);
        pointer_1[2] = value_5;
    }
    if (arg_2) {
        value_7 = pointer_1[1];
        value_8 = pointer_1[2];
        value_9 = *pointer_1 + 2 * value_8;
        for (i = 0; i != arg_2; ++i) {
            if (value_8 + i < value_7)
                *(uint16 *)(value_9 + 2 * i) = *(uint16 *)(arg_1 + 2 * i);
        }
        pointer_1[2] = i + value_8;
    }
    if (value_1 && result > 0) {
        value_10 = *pointer_1;
        value_11 = pointer_1[1];
        value_12 = pointer_1[2];
        ++result;
        do {
            if (value_12 < value_11)
                *(uint16 *)(value_10 + 2 * value_12) = 32;
            ++value_12;
            --result;
        } while (result > 1);
        pointer_1[2] = value_12;
    }
    return result;
}

// Writes a UTF-8 string as wide text with precision and padding.
int64 write_utf8_argument_to_wide(int64 *pointer_1, int64 environment_value, uint64 strlen_2, int64 arg_1) {
    uint64 value_1, value_2, value_3, value_4, value_8, value_9, value_11, value_12;
    int64 value_5, value_7, value_10, result, value_13;
    int16 value_6;
    int64 buffer_1[6];

    buffer_1[0] = 0;
    if (strlen_2 && ((value_1 = AT(uint32, arg_1, 12),
                      value_2 = 1 - (((uint32)decode_utf8_character(environment_value, strlen_2, buffer_1) < (uint32)0x10000LL) - 1LL),
                      (value_1 & 0x80000000) != 0LL) ||
                     value_2 <= value_1)) {
        do {
            value_3 = value_2;
            value_4 = buffer_1[0];
            if (buffer_1[0] >= strlen_2)
                break;
            value_2 = value_2 - (((uint32)decode_utf8_character(environment_value, strlen_2, buffer_1) < (uint32)0x10000LL) - 1LL) + 1;
        } while ((value_1 & 0x80000000) != 0LL || value_2 <= value_1);
    } else {
        value_3 = 0;
        value_4 = 0;
    }
    value_5 = AT(int, arg_1, 8) - value_3;
    if (!*(uint8 *)arg_1 && value_5 > 0) {
        value_6 = (16 * AT(uint8, arg_1, 4)) | 0x20;
        value_7 = *pointer_1;
        value_8 = pointer_1[1];
        value_9 = pointer_1[2];
        value_10 = value_5 + 1;
        do {
            if (value_9 < value_8)
                *(uint16 *)(value_7 + 2 * value_9) = value_6;
            ++value_9;
            --value_10;
        } while (value_10 > 1);
        pointer_1[2] = value_9;
    }
    append_utf8_as_wide(pointer_1, environment_value, value_4);
    if (*(uint8 *)arg_1 && value_5 > 0) {
        result = *pointer_1;
        value_11 = pointer_1[1];
        value_12 = pointer_1[2];
        value_13 = value_5 + 1;
        do {
            if (value_12 < value_11)
                *(uint16 *)(result + 2 * value_12) = 32;
            ++value_12;
            --value_13;
        } while (value_13 > 1);
        pointer_1[2] = value_12;
    }
    return result;
}

// Writes a narrow string argument into wide output, with a null marker.
int64 write_string_argument_wide(int64 arg_1, char *text_1, int64 arg_2) {
    int64 value_1, value_3;
    uint64 value_2;
    char *text_2;

    do {
        text_2 = text_1;
        text_1 = aNull_0;
    } while (!text_2);
    value_1 = AT(uint32, arg_2, 12);
    if ((int)value_1 < 0) {
        value_3 = -1;
        do
            value_2 = value_3 + 1;
        while (text_2[++value_3] != 0);
    } else {
        value_2 = 0;
        if (AT(uint32, arg_2, 12)) {
            while (text_2[value_2]) {
                if (value_1 == ++value_2) {
                    value_2 = AT(uint32, arg_2, 12);
                    return write_utf8_argument_to_wide((int64 *)arg_1, text_2, value_2, arg_2);
                }
            }
        }
    }
    return write_utf8_argument_to_wide((int64 *)arg_1, text_2, value_2, arg_2);
}

// Runs the narrow formatter on a sized buffer and terminates it.
int64 format_into_narrow_buffer(int64 arg_1, int64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5) {
    int64 result, value_2;
    uint64 value_1, value_3;
    uint64 buffer_1[2];

    if (arg_4 && (arg_2 || !arg_3)) {
        buffer_1[0] = arg_2;
        buffer_1[1] = arg_3;
        value_3 = 0;
        format_printf_narrow(buffer_1, (uint8 *)arg_4, (double *)arg_5, arg_1);
        value_1 = value_3;
        result = 0xFFFFFFFFLL;
        if (value_3 <= 0x7FFFFFFF) {
            if (arg_2) {
                if (value_3 >= arg_3) {
                    value_2 = arg_1 & 2;
                    if ((arg_1 & 2) != 0 && arg_3) {
                        *(uint8 *)(arg_2 + arg_3 - 1) = 0;
                        value_2 = 1;
                    }
                } else {
                    AT(uint8, arg_2, value_3) = 0;
                    value_2 = arg_1 & 2;
                }
                if (value_1 <= arg_3)
                    result = (uint32)value_1;
                if (value_2)
                    return (uint32)value_1;
            } else {
                return (uint32)value_3;
            }
        }
    } else {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Runs the wide formatter on a sized buffer and terminates it.
int64 format_into_wide_buffer(int64 arg_1, int64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5) {
    int64 result, value_2;
    uint64 value_1, value_3;
    uint64 buffer_1[2];

    if (arg_4 && (arg_2 || !arg_3)) {
        buffer_1[0] = arg_2;
        buffer_1[1] = arg_3;
        value_3 = 0;
        format_printf_wide(buffer_1, (uint16 *)arg_4, (double *)arg_5, arg_1);
        value_1 = value_3;
        result = 0xFFFFFFFFLL;
        if (value_3 <= 0x7FFFFFFF) {
            if (arg_2) {
                if (value_3 >= arg_3) {
                    value_2 = arg_1 & 2;
                    if ((arg_1 & 2) != 0 && arg_3) {
                        *(uint16 *)(arg_2 + 2 * arg_3 - 2) = 0;
                        value_2 = 1;
                    }
                } else {
                    *(uint16 *)(arg_2 + 2 * value_3) = 0;
                    value_2 = arg_1 & 2;
                }
                if (value_1 <= arg_3)
                    result = (uint32)value_1;
                if (value_2)
                    return (uint32)value_1;
            } else {
                return (uint32)value_3;
            }
        }
    } else {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    return result;
}

// Formats with a count limit and reports range errors, narrow.
uint64 format_into_checked_narrow_buffer(int64 arg_1, uint8 *pointer_1, uint64 arg_2, uint64 arg_3, uint8 *pointer_2, int64 arg_4) {
    uint64 result, value_2, value_3;
    int64 value_1;
    uint64 buffer_1[2];

    if (arg_2 && pointer_1 && pointer_2) {
        buffer_1[0] = pointer_1;
        buffer_1[1] = arg_2;
        value_3 = 0;
        format_printf_narrow(buffer_1, pointer_2, (double *)arg_4, arg_1);
        result = value_3;
        if (value_3 < arg_2 && value_3 <= arg_3) {
            pointer_1[value_3] = 0;
            return result;
        }
        if (arg_3 == -1 || arg_3 < arg_2) {
            value_2 = arg_2 - 1;
            if (arg_3 < arg_2)
                value_2 = arg_3;
            pointer_1[value_2] = 0;
            return 0xFFFFFFFFLL;
        }
        *pointer_1 = 0;
        value_1 = 34;
    } else {
        value_1 = 22;
    }
    set_errno_value(value_1);
    return 0xFFFFFFFFLL;
}

// Formats with a count limit and reports range errors, wide.
uint64 format_into_checked_wide_buffer(int64 arg_1, uint16 *pointer_1, uint64 arg_2, uint64 arg_3, int64 arg_4, int64 arg_5) {
    uint64 result, value_2, value_3;
    int64 value_1;
    uint64 buffer_1[2];

    if (arg_2 && pointer_1 && arg_4) {
        buffer_1[0] = pointer_1;
        buffer_1[1] = arg_2;
        value_3 = 0;
        format_printf_wide(buffer_1, (uint16 *)arg_4, (double *)arg_5, arg_1);
        result = value_3;
        if (value_3 < arg_2 && value_3 <= arg_3) {
            pointer_1[value_3] = 0;
            return result;
        }
        if (arg_3 == -1 || arg_3 < arg_2) {
            value_2 = arg_2 - 1;
            if (arg_3 < arg_2)
                value_2 = arg_3;
            pointer_1[value_2] = 0;
            return 0xFFFFFFFFLL;
        }
        *pointer_1 = 0;
        value_1 = 34;
    } else {
        value_1 = 22;
    }
    set_errno_value(value_1);
    return 0xFFFFFFFFLL;
}

// Reads values from narrow text by a scanf format.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/c_runtime.s.
int64 scan_formatted_input_narrow(int64 arg_1, int64 arg_2, uint64 *pointer_1, uint8 *pointer_2, double **pointer_3, uint64 *pointer_4) {
    double amount_1;
    int64 environment_value, value_9, value_10, value_14, value_18, value_30, value_32, value_33, value_36, value_37, value_38, value_48,
        value_50, value_53;
    uint32 value_1, value_3, value_11, value_16, value_21, decode_utf8_character_2, value_40, value_43, value_45, value_56;
    char value_2, value_7, value_15, value_25;
    int value_4, value_6, length_modifier_narrow, length_modifier_narrow_2, value_12, value_19, value_20, value_22,
        length_modifier_narrow_3, value_28, value_31, value_39, value_54, length_modifier_narrow_4;
    uint8 value_5, value_34;
    int64 value_8, value_27, value_51;
    bool value_13, value_17, value_26, value_35, value_42, value_44, value_47, value_57, value_58;
    uint64 value_23, value_24, value_29, scan_integer_narrow_2, scan_integer_narrow_3, value_46, value_49, value_52, value_55;
    int16 value_41;
    uint8 *pointer_5;
    uint64 *strlen_2;
    int64 *pointer_6;
    uint64 *pointer_7;
    uint8 *pointer_8;
    uint8 *pointer_9;
    uint8 *pointer_10;
    double *pointer_11;
    char *text_1;
    uint8 *pointer_12;
    uint8 *i;
    uint64 *pointer_13;
    uint8 *pointer_14;
    uint64 buffer_1[16];
    uint16 buffer_2[4];
    uint64 *pointer_15;
    uint64 *pointer_16;
    uint8 *pointer_17;
    uint64 *pointer_18;
    uint8 *pointer_19;
    uint8 *pointer_20;
    uint8 *pointer_21;
    double **pointer_22;
    double *pointer_23;
    uint64 *pointer_24;

    // Never set in the original either: leftovers of the registers.
    value_41 = 0;
    pointer_21 = pointer_2;
    if (!arg_2 || (pointer_5 = pointer_2) == 0) {
        set_errno_value(22);
        return (uint32)-1;
    }
    strlen_2 = pointer_1;
    environment_value = arg_2;
    pointer_6 = &value_50;
    value_50 = arg_2;
    pointer_15 = pointer_1;
    pointer_16 = 0;
    pointer_7 = 0;
    LOW8(pointer_6) = 1;
    value_54 = (int)pointer_6;
    value_1 = 0;
    while (1) {
        while (1) {
            while (1) {
                value_2 = *pointer_5;
                value_3 = *pointer_5;
                if (value_3 <= 0x1F) {
                    if (value_3 - 9 < 5)
                        goto LABEL_6;
                    if (!*pointer_5)
                        goto LABEL_164;
                LABEL_23:
                    pointer_8 = pointer_5;
                LABEL_24:
                    if (pointer_7 >= strlen_2) {
                        value_42 = 1;
                    } else {
                        value_7 = *((uint8 *)pointer_7 + environment_value);
                        if (value_7 && value_7 == value_2) {
                            pointer_7 = (uint64 *)((char *)pointer_7 + 1);
                            pointer_5 = pointer_8;
                            goto LABEL_28;
                        }
                        pointer_21 = pointer_8;
                        pointer_16 = pointer_7;
                        value_42 = *((uint8 *)pointer_7 + environment_value) == 0;
                    }
                LABEL_155:
                    if (pointer_4)
                        *pointer_4 = pointer_7;
                    value_43 = -1;
                    if ((value_54 & 1) == 0)
                        value_43 = value_1;
                    if (value_42)
                        return value_43;
                    return value_1;
                }
                if (value_3 == 37)
                    break;
                if (value_3 != 32)
                    goto LABEL_23;
            LABEL_6:
                if (pointer_7 < strlen_2) {
                    while (1) {
                        value_4 = *((uint8 *)pointer_7 + environment_value);
                        if ((uint32)(value_4 - 9) >= 5 && value_4 != 32)
                            break;
                        pointer_7 = (uint64 *)((char *)pointer_7 + 1);
                        if (strlen_2 == pointer_7) {
                            pointer_7 = strlen_2;
                            break;
                        }
                    }
                }
            LABEL_28:
                ++pointer_5;
            }
            pointer_8 = pointer_5 + 1;
            value_5 = pointer_5[1];
            if (value_5 == 37) {
                value_2 = 37;
                if (pointer_7 < strlen_2) {
                    while (1) {
                        value_6 = *((uint8 *)pointer_7 + environment_value);
                        if ((uint32)(value_6 - 9) >= 5 && value_6 != 32)
                            break;
                        pointer_7 = (uint64 *)((char *)pointer_7 + 1);
                        if (strlen_2 == pointer_7) {
                            value_42 = 1;
                            pointer_7 = strlen_2;
                            goto LABEL_155;
                        }
                    }
                }
                goto LABEL_24;
            }
            pointer_16 = pointer_7;
            value_8 = value_5 == 42;
            pointer_21 = &pointer_8[value_8];
            LOW8(value_9) = pointer_8[value_8];
            value_56 = value_1;
            pointer_24 = pointer_4;
            pointer_22 = pointer_3;
            value_53 = arg_1;
            if ((uint8)(value_9 - 48) > 9u) {
                value_10 = 0;
            } else {
                pointer_9 = &pointer_5[value_8 + 2];
                value_10 = 0;
                do {
                    value_10 = (uint8)(value_9 - 48) + 10 * value_10;
                    pointer_21 = pointer_9;
                    value_9 = *pointer_9++;
                } while ((uint8)(value_9 - 48) < 0xAu);
            }
            pointer_19 = (uint8 *)value_10;
            length_modifier_narrow = read_length_modifier_narrow(&pointer_21);
            pointer_10 = (uint8 *)*pointer_21;
            value_1 = value_56;
            pointer_4 = pointer_24;
            pointer_3 = pointer_22;
            arg_1 = value_53;
            if (!*pointer_21) {
            LABEL_164:
                if (pointer_4)
                    *pointer_4 = pointer_7;
                return value_1;
            }
            length_modifier_narrow_2 = length_modifier_narrow;
            pointer_5 = ++pointer_21;
            if (value_5 == 42) {
                pointer_23 = 0;
            } else {
                pointer_23 = *pointer_22;
                pointer_3 = pointer_22 + 1;
            }
            value_11 = __ROL4__((uint32)pointer_10 - 67, 29);
            if (value_11 <= 6 && (value_12 = 93, _bittest(&value_12, value_11))) {
                value_13 = pointer_23 != 0;
                value_14 = -1;
                value_15 = 1;
                if ((value_53 & 1) != 0 && pointer_23) {
                    value_14 = *(uint32 *)pointer_3++;
                    value_13 = 1;
                    value_15 = 1;
                }
            } else {
                value_13 = pointer_23 != 0;
                value_14 = -1;
                value_15 = 0;
            }
            if ((uint32)pointer_10 != 110)
                break;
            if (value_13) {
                buffer_1[0] = pointer_7;
                pointer_22 = pointer_3;
                value_16 = value_56;
                memcpy_import();
                value_1 = value_16;
                pointer_4 = pointer_24;
                pointer_3 = pointer_22;
                arg_1 = value_53;
            }
        }
        LOW32(value_55) = length_modifier_narrow_2;
        pointer_20 = pointer_10;
        if ((uint32)pointer_10 == 67 || (uint32)pointer_10 == 99) {
            LOW8(length_modifier_narrow_2) = (uint32)pointer_10 == 67;
            length_modifier_narrow_4 = length_modifier_narrow_2;
            value_17 = (uint32)pointer_10 == 67 || (uint32)pointer_10 == 99;
            value_57 = (uint32)pointer_10 == 91;
        } else {
            LOW8(length_modifier_narrow_2) = (uint32)pointer_10 == 67;
            length_modifier_narrow_4 = length_modifier_narrow_2;
            value_17 = (uint32)pointer_10 == 67 || (uint32)pointer_10 == 99;
            value_57 = (uint32)pointer_10 == 91;
            if ((uint32)pointer_10 != 91) {
                if (pointer_7 < strlen_2) {
                    while (1) {
                        value_22 = *((uint8 *)pointer_7 + environment_value);
                        if ((uint32)(value_22 - 9) >= 5 && value_22 != 32)
                            break;
                        pointer_7 = (uint64 *)((char *)pointer_7 + 1);
                        if (strlen_2 == pointer_7) {
                            pointer_7 = strlen_2;
                            break;
                        }
                    }
                    LOW32(pointer_10) = (uint32)pointer_20;
                }
                pointer_16 = pointer_7;
            }
        }
        if (pointer_7 >= strlen_2 || !*((uint8 *)pointer_7 + environment_value)) {
            if (pointer_24)
                *pointer_24 = pointer_7;
            value_44 = (value_54 & 1) == 0;
            value_45 = -1;
            goto LABEL_179;
        }
        value_48 = value_17;
        value_18 = value_17 ? 1uLL : -1;
        if (pointer_19)
            value_18 = (int64)pointer_19;
        value_52 = value_18;
        pointer_22 = pointer_3;
        value_58 = value_13;
        if (value_15)
            break;
        value_20 = (int)pointer_10;
        if (snprintf()) {
            if (value_20 == 105) {
                value_21 = 0;
            } else if (value_20 == 111) {
                value_21 = 8;
            } else {
                value_21 = 16;
                if (value_20 == 117)
                    value_21 = 10;
                if (value_20 == 100)
                    value_21 = 10;
            }
            scan_integer_narrow_2 = scan_integer_narrow(&value_50, value_21, value_52);
            if ((value_41 & 1) == 0) {
                if (pointer_24)
                    *pointer_24 = pointer_16;
                return value_56;
            }
            value_1 = value_56;
            pointer_4 = pointer_24;
            pointer_3 = pointer_22;
            arg_1 = value_53;
            if (value_58) {
                scan_integer_narrow_3 = -(int64)scan_integer_narrow_2;
                if ((value_41 & 0x100) == 0)
                    scan_integer_narrow_3 = scan_integer_narrow_2;
                buffer_1[0] = scan_integer_narrow_3;
                memcpy_import();
                value_1 = value_56;
                pointer_4 = pointer_24;
                pointer_3 = pointer_22;
                arg_1 = value_53;
            }
        LABEL_150:
            value_26 = value_58;
            goto LABEL_151;
        }
        if (!snprintf())
            goto LABEL_185;
        text_1 = (char *)pointer_7 + environment_value;
        value_23 = value_52;
        if (value_52 >= 0x7F)
            value_23 = 127;
        value_24 = 0;
        do {
            if ((uint64 *)((char *)pointer_7 + value_24) >= strlen_2)
                break;
            if ((uint8)text_1[value_24] < 0x21u)
                break;
            value_25 = text_1[value_24];
            if ((uint8)value_25 > 0x7Eu)
                break;
            *((uint8 *)buffer_1 + value_24++) = value_25;
        } while (value_24 < value_23);
        *((uint8 *)buffer_1 + value_24) = 0;
        import_thunk_libc_600();
        if (pointer_18 == buffer_1) {
        LABEL_185:
            if (pointer_24)
                *pointer_24 = pointer_7;
            return value_56;
        }
        pointer_16 = (uint64 *)((char *)pointer_18 + (char *)pointer_7 - (char *)buffer_1);
        value_26 = value_58;
        value_1 = value_56;
        pointer_4 = pointer_24;
        pointer_3 = pointer_22;
        arg_1 = value_53;
        if (value_58) {
            if ((uint32)value_55 == 6 || (uint32)value_55 == 3) {
                *pointer_23 = amount_1;
            } else {
                *(float *)&amount_1 = amount_1;
                *(uint32 *)pointer_23 = LOW32(amount_1);
            }
        }
    LABEL_151:
        value_1 += value_26;
        pointer_7 = pointer_16;
        environment_value = value_50;
        strlen_2 = pointer_15;
        value_54 = 0;
    }
    value_49 = value_14;
    value_19 = value_55;
    if ((uint32)value_55 == 2) {
        length_modifier_narrow_4 = 0;
        pointer_11 = pointer_23;
    } else {
        pointer_11 = pointer_23;
        if ((uint32)value_55 == 3 || (uint32)value_55 == 5) {
            LOW8(value_19) = 1;
            length_modifier_narrow_4 = value_19;
        } else {
            length_modifier_narrow_3 = length_modifier_narrow_4;
            LOW8(length_modifier_narrow_3) = ((uint32)pointer_10 == 83) | length_modifier_narrow_4;
            length_modifier_narrow_4 = length_modifier_narrow_3;
        }
    }
    if (value_57) {
        pointer_12 = &pointer_5[*pointer_5 == 94];
        value_51 = *pointer_5 == 94;
        value_27 = *pointer_12 == 93;
        pointer_17 = pointer_12;
        for (i = &pointer_12[value_27];; ++i) {
            value_28 = *i;
            if (!*i || value_28 == 93)
                break;
        }
        pointer_5 = &i[-((uint8)value_28 == 0) + 1];
    } else {
        value_51 = 0;
        pointer_17 = pointer_5;
        i = pointer_5;
    }
    pointer_21 = pointer_5;
    value_48 = -value_48;
    value_29 = 0;
    value_30 = 0;
    pointer_19 = i;
    while (1) {
        if (pointer_7 >= strlen_2 || (value_31 = *((uint8 *)pointer_7 + environment_value), !*((uint8 *)pointer_7 + environment_value))) {
            pointer_13 = pointer_7;
        LABEL_131:
            if (!value_29 || (value_40 = (uint32)pointer_10 | 0x20, value_40 == 99) && value_29 < value_52) {
                value_46 = value_29;
                value_47 = 1;
                if (pointer_13 < strlen_2)
                    value_47 = *((uint8 *)pointer_13 + environment_value) == 0;
                if (pointer_4)
                    *pointer_4 = pointer_13;
                value_45 = value_46 == 0 ? -1 : value_1;
                if ((value_54 & 1) == 0)
                    value_45 = value_1;
                value_44 = !value_47;
            LABEL_179:
                if (!value_44)
                    return value_45;
                return value_1;
            }
            if (value_58 && value_40 != 99) {
                if ((uint8)length_modifier_narrow_4)
                    *((uint16 *)pointer_11 + value_30) = 0;
                else
                    *((uint8 *)pointer_11 + value_30) = 0;
            }
            goto LABEL_150;
        }
        value_55 = value_29;
        if (((uint32)pointer_10 | 0x20) == 0x63)
            goto LABEL_96;
        if (!value_57) {
            if (value_31 != 32 && (uint32)(value_31 - 14) <= 0xFFFFFFFA)
                goto LABEL_96;
            goto LABEL_129;
        }
        if (pointer_17 >= i) {
        LABEL_110:
            if (value_51)
                goto LABEL_96;
        LABEL_129:
            pointer_13 = pointer_7;
            value_29 = value_55;
            goto LABEL_131;
        }
        pointer_14 = pointer_17;
        while (1) {
            pointer_10 = pointer_14 + 2;
            if (pointer_14 + 2 >= i)
                break;
            value_34 = *pointer_14;
            if (pointer_14[1] != 45)
                goto LABEL_108;
            pointer_14 += 2;
            value_35 = value_31 - (uint32)value_34 <= *pointer_10 - (uint32)value_34;
            pointer_11 = pointer_23;
            LOW32(pointer_10) = (uint32)pointer_20;
            if (value_35)
                goto LABEL_128;
        LABEL_109:
            ++pointer_14;
            i = pointer_19;
            if (pointer_14 >= pointer_19)
                goto LABEL_110;
        }
        value_34 = *pointer_14;
    LABEL_108:
        LOW32(pointer_10) = (uint32)pointer_20;
        if (value_34 != (uint8)value_31)
            goto LABEL_109;
    LABEL_128:
        if (value_51)
            goto LABEL_129;
    LABEL_96:
        LOW32(buffer_1[0]) = value_31;
        if ((uint8)length_modifier_narrow_4) {
            pointer_18 = pointer_7;
            decode_utf8_character_2 = decode_utf8_character(environment_value, strlen_2, (int64 *)&pointer_18);
            if (decode_utf8_character_2 < (uint32)0x10000LL) {
                value_32 = 0;
            } else {
                buffer_2[0] = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
                value_32 = 1;
            }
            buffer_2[value_32] = decode_utf8_character_2;
            value_33 = (uint32)(value_32 + 1);
            value_36 = 0;
            value_1 = value_56;
            pointer_4 = pointer_24;
            pointer_3 = pointer_22;
            arg_1 = value_53;
            pointer_11 = pointer_23;
            do {
                *((uint32 *)buffer_1 + value_36) = (uint16)buffer_2[value_36];
                ++value_36;
            } while (value_33 != value_36);
            pointer_13 = pointer_18;
        } else {
            pointer_13 = (uint64 *)((char *)pointer_7 + 1);
            LOW32(value_33) = 1;
        }
        pointer_16 = pointer_13;
        if (value_58)
            break;
    LABEL_123:
        value_29 = (uint64)pointer_13 + value_55 - (uint64)pointer_7;
        pointer_7 = pointer_13;
        LOW32(pointer_10) = (uint32)pointer_20;
        i = pointer_19;
        if (value_29 >= value_52)
            goto LABEL_131;
    }
    if ((uint64)(uint32)value_33 + value_30 + value_48 < value_49) {
        value_37 = (uint32)(4 * value_33);
        value_38 = 0;
        do {
            value_39 = *(uint32 *)((char *)buffer_1 + value_38);
            if ((uint8)length_modifier_narrow_4)
                *((uint16 *)pointer_11 + value_30) = value_39;
            else
                *((uint8 *)pointer_11 + value_30) = value_39;
            value_38 += 4;
            ++value_30;
        } while (value_37 != value_38);
        goto LABEL_123;
    }
    if (value_49) {
        if ((uint8)length_modifier_narrow_4)
            *(uint16 *)pointer_11 = 0;
        else
            *(uint8 *)pointer_11 = 0;
    }
    if (pointer_4)
        *pointer_4 = pointer_13;
    return value_1;
}
#endif

// Reads the size modifier of a narrow format specifier.
int64 read_length_modifier_narrow(uint8 **pointer_1) {
    uint32 value_1;
    int64 result;
    int value_2;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    result = 0;
    if (value_1 > 0x6B) {
        if (**pointer_1 > 0x76u) {
            if (value_1 == 119) {
                pointer_3 = pointer_2 + 1;
                result = 5;
                goto LABEL_27;
            }
            if (value_1 != 122)
                return result;
        } else {
            if (value_1 == 108) {
                *pointer_1 = pointer_2 + 1;
                result = 3;
                if (pointer_2[1] != 108)
                    return result;
                pointer_3 = pointer_2 + 2;
                goto LABEL_16;
            }
            if (value_1 != 116)
                return result;
        }
    LABEL_15:
        pointer_3 = pointer_2 + 1;
    LABEL_16:
        result = 4;
        goto LABEL_27;
    }
    if (**pointer_1 > 0x67u) {
        if (value_1 == 104) {
            *pointer_1 = pointer_2 + 1;
            result = 2;
            if (pointer_2[1] != 104)
                return result;
            pointer_3 = pointer_2 + 2;
            result = 1;
            goto LABEL_27;
        }
        if (value_1 != 106)
            return result;
        goto LABEL_15;
    }
    if (value_1 == 73) {
        pointer_4 = pointer_2 + 1;
        value_2 = pointer_2[1];
        if (value_2 == 51) {
            if (pointer_2[2] == 50)
                pointer_4 = pointer_2 + 3;
            result = 4 * (uint32)(pointer_2[2] != 50);
        } else {
            result = 4;
            if (value_2 == 54 && pointer_2[2] == 52)
                pointer_4 = pointer_2 + 3;
        }
        goto LABEL_28;
    }
    if (value_1 != 76)
        return result;
    pointer_3 = pointer_2 + 1;
    result = 6;
LABEL_27:
    pointer_4 = pointer_3;
LABEL_28:
    *pointer_1 = pointer_4;
    return result;
}

// Reads an integer field from narrow input.
uint64 scan_integer_narrow(int64 *pointer_1, uint32 arg_1, uint64 arg_2) {
    int64 value_1;
    uint64 value_2, value_3, result, value_15;
    int value_4, value_5, value_6, value_8, value_10, value_12, value_14;
    uint32 value_7, value_11, value_13;
    char value_9;
    bool value_16;
    void *pointer_2;

    value_1 = *pointer_1;
    value_2 = pointer_1[2];
    value_3 = value_2 + arg_2;
    if (pointer_1[1] - value_2 <= arg_2)
        value_3 = pointer_1[1];
    if (value_2 >= value_3)
        goto LABEL_7;
    value_4 = AT(uint8, value_1, value_2);
    if (value_4 == 45) {
        value_5 = 256;
        goto LABEL_9;
    }
    if (value_4 != 43) {
    LABEL_7:
        value_5 = 0;
        goto LABEL_10;
    }
    value_5 = 0;
LABEL_9:
    ++value_2;
LABEL_10:
    if ((arg_1 & 0xFFFFFFEF) != 0)
        goto LABEL_29;
    if (value_3 <= value_2) {
        if (!arg_1)
            arg_1 = 10;
        goto LABEL_29;
    }
    if (AT(uint8, value_1, value_2) == 48 && value_3 - value_2 >= 3 && (*(uint8 *)(value_1 + value_2 + 1) & 0xDF) == 0x58) {
        value_6 = *(char *)(value_1 + value_2 + 2);
        if ((uint8)(*(uint8 *)(value_1 + value_2 + 2) - 48) <= 9u) {
            value_7 = value_6 - 48;
            goto LABEL_22;
        }
        value_8 = value_6 | 0x20;
        if ((uint32)(value_8 - 97) <= 0x19) {
            value_7 = value_8 - 87;
        LABEL_22:
            if (value_7 <= 0xF) {
                value_2 += 2LL;
                arg_1 = 16;
                goto LABEL_29;
            }
        }
    }
    if (!arg_1) {
        arg_1 = 10;
        if (value_3 > value_2) {
            value_9 = AT(uint8, value_1, value_2);
            if (value_9)
                arg_1 = 2 * (value_9 != 48) + 8;
            else
                arg_1 = 10;
        }
    }
LABEL_29:
    if (value_2 >= value_3) {
        result = 0;
    } else {
        result = 0;
        while (1) {
            value_10 = AT(uint8, value_1, value_2);
            if (!AT(uint8, value_1, value_2))
                break;
            value_11 = value_10 - 48;
            if ((uint32)(value_10 - 48) >= 0xA) {
                value_12 = value_10 | 0x20;
                value_13 = value_12 - 97;
                value_14 = value_12 - 87;
                if (value_13 >= 0x1A)
                    value_14 = 99;
                value_11 = value_14;
            }
            if (value_11 >= arg_1)
                break;
            pointer_2 = 0x10000LL;
            if ((value_5 & 0x10000) == 0) {
                value_15 = result;
                result *= arg_1;
                if (is_mul_ok(arg_1, value_15)) {
                    value_16 = __CFADD__(value_11, result);
                    result += value_11;
                    LOW32(pointer_2) = value_16 << 16;
                }
            }
            ++value_2;
            value_5 = (uint32)pointer_2 + (value_5 & 0xFF00FF00) + 1;
            if (value_2 >= value_3) {
                value_2 = value_3;
                break;
            }
        }
    }
    if ((value_5 & 1) != 0)
        pointer_1[2] = value_2;
    return result;
}

// Reads values from wide text by a scanf format.
#ifdef TO_READ // Not accepted by the compiler yet; the ELF has it from exact/modhost/c_runtime.s.
int64 scan_formatted_input_wide(int64 arg_1, int64 arg_2, char *text_1, int16 *pointer_1, uint32 *pointer_2, char **pointer_3) {
    int64 value_1, value_10, value_11, value_21, value_27, value_35, value_43, value_44, value_45, value_52, value_53, value_58, value_59;
    Vec128 si128, vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38,
        vector_39, vector_40, vector_41;
    Vec128 vector_42, vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52,
        vector_53, vector_54, vector_55;
    Vec128 vector_56, vector_57, vector_58, vector_59, vector_60, vector_61, vector_62, vector_63, vector_64, vector_65;
    uint32 value_2, value_4, value_12, value_17, value_24, value_31, value_36, value_37, value_51, value_68;
    int16 value_3, value_8, value_48;
    int value_5, value_7, length_modifier_wide, value_13, value_18, value_20, value_22, value_23, value_25, value_26, value_33, value_38,
        value_39, value_46;
    int value_47, value_57;
    uint16 value_6, value_9, value_30, value_40;
    uint8 value_14;
    bool value_15, value_19, value_41, value_49, value_50, value_69;
    char value_16, value_60, value_61, value_62, value_63, value_64, value_65, value_66, value_67;
    uint64 value_28, value_29, value_34, value_42, scan_integer_wide_2, scan_integer_wide_3, value_55, value_56;
    int64 value_32, value_54;
    uint16 *pointer_4;
    char *text_2;
    int64 *pointer_5;
    char *text_3;
    uint16 *pointer_6;
    uint16 **pointer_7;
    uint16 *pointer_8;
    uint16 *pointer_9;
    uint16 *pointer_10;
    uint16 *i;
    char *text_4;
    uint16 *pointer_11;
    uint16 *pointer_12;
    char **pointer_13;
    uint64 buffer_1[17];
    char *text_5;
    char *text_6;
    uint64 *pointer_14;
    uint32 *pointer_15;
    uint16 *pointer_16;
    uint16 *pointer_17;
    char **pointer_18;
    uint64 *pointer_19;

    // Never set in the original either: leftovers of the registers.
    value_48 = 0;
    if (!arg_2 || (pointer_4 = (uint16 *)pointer_1) == 0) {
        set_errno_value(22);
        return (uint32)-1;
    }
    text_2 = text_1;
    value_1 = arg_2;
    pointer_5 = &value_53;
    value_53 = arg_2;
    text_5 = text_1;
    text_3 = 0;
    LOW8(pointer_5) = 1;
    LOW32(pointer_14) = (uint32)pointer_5;
    si128 = mm_load_si128((const Vec128 *)&c_runtime_block_16bcb0);
    vector_1 = mm_shuffle_epi32(si128, 160);
    vector_2 = mm_shuffle_epi32(si128, 245);
    value_2 = 0;
    while (1) {
        while (1) {
        LABEL_4:
            value_3 = *pointer_4;
            value_4 = *pointer_4;
            if (value_4 <= 0x1F) {
                if (value_4 - 9 < 5)
                    goto LABEL_6;
                if (!*pointer_4)
                    goto LABEL_204;
            LABEL_23:
                if (text_3 >= text_2) {
                    value_49 = 1;
                } else {
                    value_8 = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
                    if (value_8 && value_8 == value_3) {
                        ++text_3;
                        goto LABEL_27;
                    }
                    value_49 = value_8 == 0;
                }
            LABEL_194:
                if (pointer_3)
                    *pointer_3 = text_3;
                value_50 = ((uint8)pointer_14 & 1) == 0;
                value_51 = -1;
            LABEL_197:
                if (value_50)
                    value_51 = value_2;
                if (value_49)
                    return value_51;
                return value_2;
            }
            if (value_4 == 37)
                break;
            if (value_4 != 32)
                goto LABEL_23;
        LABEL_6:
            if (text_3 < text_2) {
                while (1) {
                    value_5 = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
                    if ((uint32)(value_5 - 9) >= 5 && value_5 != 32)
                        break;
                    if (text_2 == ++text_3) {
                        text_3 = text_2;
                        break;
                    }
                }
            }
        LABEL_27:
            ++pointer_4;
        }
        value_6 = pointer_4[1];
        ++pointer_4;
        if (value_6 == 37) {
            value_3 = 37;
            if (text_3 < text_2) {
                while (1) {
                    value_7 = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
                    if ((uint32)(value_7 - 9) >= 5 && value_7 != 32)
                        break;
                    if (text_2 == ++text_3) {
                        value_49 = 1;
                        text_3 = text_2;
                        goto LABEL_194;
                    }
                }
            }
            goto LABEL_23;
        }
        text_6 = text_3;
        pointer_6 = &pointer_4[value_6 == 42];
        value_9 = *pointer_6;
        value_68 = value_2;
        pointer_18 = pointer_3;
        pointer_15 = pointer_2;
        value_59 = arg_1;
        vector_64 = vector_1;
        vector_65 = vector_2;
        if ((uint16)(value_9 - 48) > 9u) {
            value_10 = 0;
        } else {
            value_10 = 0;
            do {
                value_10 = (value_9 & 0xF) + 10 * value_10;
                value_9 = pointer_6[1];
                ++pointer_6;
            } while ((uint16)(value_9 - 48) < 0xAu);
        }
        value_56 = value_10;
        pointer_17 = pointer_6;
        length_modifier_wide = read_length_modifier_wide(&pointer_17);
        pointer_7 = &pointer_17;
        LOW32(pointer_16) = length_modifier_wide;
        value_11 = *pointer_17;
        value_2 = value_68;
        pointer_3 = pointer_18;
        pointer_2 = pointer_15;
        arg_1 = value_59;
        vector_3 = mm_load_si128((const Vec128 *)&block_16c1e0);
        vector_1 = mm_load_si128(&vector_64);
        vector_2 = mm_load_si128(&vector_65);
        vector_4 = mm_load_si128((const Vec128 *)&c_runtime_block_16b800);
        vector_5 = mm_load_si128((const Vec128 *)&c_runtime_block_16c0c0);
        vector_6 = mm_load_si128((const Vec128 *)&c_runtime_block_16b5e0);
        vector_7 = mm_load_si128((const Vec128 *)&c_runtime_block_16bcc0);
        vector_8 = mm_load_si128((const Vec128 *)&c_runtime_block_16bd70);
        vector_9 = mm_load_si128((const Vec128 *)&c_runtime_block_16c2c0);
        if (!*pointer_17) {
        LABEL_204:
            if (pointer_3)
                *pointer_3 = text_3;
            return value_2;
        }
        pointer_4 = ++pointer_17;
        if (value_6 == 42) {
            pointer_8 = 0;
        } else {
            pointer_8 = *(uint16 **)pointer_15;
            pointer_2 = pointer_15 + 2;
        }
        value_12 = __ROL4__(value_11 - 67, 29);
        value_58 = value_11;
        if (value_12 <= 6 && (value_13 = 93, value_14 = _bittest(&value_13, value_12), LOW32(value_11) = value_58, value_14)) {
            value_15 = pointer_8 != 0;
            value_55 = -1;
            value_16 = 1;
            if ((value_59 & 1) != 0 && pointer_8) {
                value_55 = *pointer_2;
                pointer_2 += 2;
                value_15 = 1;
                value_16 = 1;
            }
        } else {
            value_15 = pointer_8 != 0;
            value_55 = -1;
            value_16 = 0;
        }
        if ((uint32)value_11 != 110)
            break;
        if (value_15) {
            buffer_1[0] = text_3;
            pointer_15 = pointer_2;
            value_17 = value_68;
            memcpy_import();
            value_2 = value_17;
            pointer_3 = pointer_18;
            pointer_2 = pointer_15;
            arg_1 = value_59;
            vector_1 = mm_load_si128(&vector_64);
            vector_2 = mm_load_si128(&vector_65);
        }
    }
    value_69 = value_15;
    if ((uint32)value_11 == 67 || (uint32)value_11 == 99) {
        value_18 = value_11;
        LOW8(pointer_7) = (uint32)value_11 == 67;
        value_57 = (int)pointer_7;
        value_19 = (uint32)value_11 == 67 || (uint32)value_11 == 99;
        value_67 = value_18 == 91;
    } else {
        value_25 = value_11;
        LOW8(pointer_7) = (uint32)value_11 == 67;
        value_57 = (int)pointer_7;
        value_19 = (uint32)value_11 == 67 || (uint32)value_11 == 99;
        value_67 = value_25 == 91;
        if (value_25 != 91) {
            if (text_3 < text_2) {
                while (1) {
                    value_26 = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
                    if ((uint32)(value_26 - 9) >= 5 && value_26 != 32)
                        break;
                    if (text_2 == ++text_3) {
                        text_3 = text_2;
                        break;
                    }
                }
                value_15 = value_69;
            }
            value_20 = (int)pointer_16;
            text_6 = text_3;
            goto LABEL_50;
        }
    }
    value_20 = (int)pointer_16;
LABEL_50:
    if (text_3 >= text_2 || !*(uint16 *)(value_1 + 2LL * (uint64)text_3)) {
        if (pointer_18)
            *pointer_18 = text_3;
        if (((uint8)pointer_14 & 1) != 0)
            return (uint32)-1;
        return value_2;
    }
    value_52 = value_19;
    value_21 = value_19 ? 1uLL : -1;
    LOW32(pointer_9) = value_56;
    if (value_56)
        value_21 = value_56;
    value_56 = value_21;
    pointer_15 = pointer_2;
    if (!value_16) {
        pointer_14 = pointer_8;
        value_23 = value_58;
        if (snprintf()) {
            if (value_23 == 105) {
                value_24 = 0;
            } else if (value_23 == 111) {
                value_24 = 8;
            } else {
                value_24 = 16;
                if (value_23 == 117)
                    value_24 = 10;
                if (value_23 == 100)
                    value_24 = 10;
            }
            scan_integer_wide_2 = scan_integer_wide(&value_53, value_24, value_56);
            if ((value_48 & 1) != 0) {
                value_31 = value_68;
                pointer_3 = pointer_18;
                pointer_2 = pointer_15;
                arg_1 = value_59;
                vector_1 = mm_load_si128(&vector_64);
                vector_2 = mm_load_si128(&vector_65);
                if (value_69) {
                    scan_integer_wide_3 = -(int64)scan_integer_wide_2;
                    if ((value_48 & 0x100) == 0)
                        scan_integer_wide_3 = scan_integer_wide_2;
                    buffer_1[0] = scan_integer_wide_3;
                    value_15 = value_69;
                    memcpy_import();
                    value_31 = value_68;
                    pointer_3 = pointer_18;
                    pointer_2 = pointer_15;
                    arg_1 = value_59;
                    vector_1 = mm_load_si128(&vector_64);
                    vector_2 = mm_load_si128(&vector_65);
                } else {
                    value_15 = 0;
                }
                goto LABEL_190;
            }
            if (pointer_18)
                *pointer_18 = text_6;
        } else {
            if (snprintf()) {
                value_27 = value_1 + 2LL * (uint64)text_3;
                value_28 = value_56;
                if (value_56 >= 0x7F)
                    value_28 = 127;
                value_29 = 0;
                do {
                    if (&text_3[value_29] >= text_2)
                        break;
                    if (*(uint16 *)(value_27 + 2 * value_29) < 0x21u)
                        break;
                    value_30 = *(uint16 *)(value_27 + 2 * value_29);
                    if (value_30 > 0x7Eu)
                        break;
                    *((uint8 *)buffer_1 + value_29++) = value_30;
                } while (value_29 < value_28);
                *((uint8 *)buffer_1 + value_29) = 0;
                import_thunk_libc_600();
                if (pointer_19 != buffer_1) {
                    text_6 = (char *)pointer_19 + text_3 - (char *)buffer_1;
                    value_15 = value_69;
                    value_31 = value_68;
                    pointer_3 = pointer_18;
                    pointer_2 = pointer_15;
                    arg_1 = value_59;
                    vector_1 = mm_load_si128(&vector_64);
                    vector_2 = mm_load_si128(&vector_65);
                    if (value_69) {
                        if ((uint32)pointer_16 == 6 || (uint32)pointer_16 == 3) {
                            *pointer_14 = si128.m128i_i64[0];
                        } else {
                            *(float *)si128.m128i_i32 = *(double *)si128.m128i_i64;
                            *(uint32 *)pointer_14 = si128.m128i_i32[0];
                        }
                    }
                    goto LABEL_190;
                }
            }
            if (pointer_18)
                *pointer_18 = text_3;
        }
        return value_68;
    }
    value_22 = value_58;
    if (value_20 == 2) {
        LOW32(pointer_9) = 0;
    } else if (value_20 == 3 || value_20 == 5) {
        LOW8(pointer_9) = 1;
    } else {
        LOW32(pointer_9) = value_57;
        value_22 = value_58;
        LOW8(pointer_9) = ((uint8)(value_59 & 2) >> 1) ^ (((uint32)value_58 == 83) | value_57);
    }
    if (value_67) {
        value_54 = *pointer_4 == 94;
        pointer_10 = &pointer_4[value_54];
        value_32 = *pointer_10 == 93;
        pointer_16 = pointer_10;
        for (i = &pointer_10[value_32];; ++i) {
            value_33 = *i;
            if (!*i || value_33 == 93)
                break;
        }
        pointer_4 = &i[(uint16)value_33 != 0];
        value_22 = value_58;
    } else {
        value_54 = 0;
        pointer_16 = pointer_4;
        i = pointer_4;
    }
    pointer_17 = pointer_4;
    value_52 = -value_52;
    value_34 = 0;
    value_35 = 0;
    value_57 = (int)pointer_9;
    while (1) {
        if (text_3 >= text_2)
            goto LABEL_168;
        value_36 = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
        if (!*(uint16 *)(value_1 + 2LL * (uint64)text_3))
            goto LABEL_168;
        if ((value_22 | 0x20) == 0x63)
            goto LABEL_96;
        if (!value_67) {
            if (value_36 != 32 && value_36 - 14 <= 0xFFFFFFFA)
                goto LABEL_96;
            goto LABEL_168;
        }
        if (pointer_16 >= i) {
        LABEL_114:
            if (value_54)
                goto LABEL_96;
        LABEL_168:
            text_4 = text_3;
        LABEL_169:
            text_6 = text_4;
            if (!value_34 || (value_47 = value_22 | 0x20, value_47 == 99) && value_34 < value_56) {
                value_49 = 1;
                if (text_4 < text_2)
                    value_49 = *(uint16 *)(value_1 + 2LL * (uint64)text_4) == 0;
                if (pointer_18)
                    *pointer_18 = text_4;
                value_2 = value_68;
                value_51 = value_34 == 0 ? -1 : value_68;
                value_50 = ((uint8)pointer_14 & 1) == 0;
                goto LABEL_197;
            }
            if (value_15 && value_47 != 99) {
                if ((uint8)pointer_9)
                    pointer_8[value_35] = 0;
                else
                    *((uint8 *)pointer_8 + value_35) = 0;
            }
            value_31 = value_68;
            pointer_3 = pointer_18;
            pointer_2 = pointer_15;
            arg_1 = value_59;
        LABEL_190:
            value_2 = value_15 + value_31;
            text_3 = text_6;
            value_1 = value_53;
            text_2 = text_5;
            LOW32(pointer_14) = 0;
            goto LABEL_4;
        }
        pointer_11 = pointer_16;
        while (1) {
            pointer_12 = pointer_11 + 2;
            if (pointer_11 + 2 >= i)
                break;
            value_40 = *pointer_11;
            if (pointer_11[1] != 45)
                goto LABEL_112;
            pointer_11 += 2;
            value_41 = value_36 - value_40 <= *pointer_12 - (uint32)value_40;
            value_15 = value_69;
            value_22 = value_58;
            if (value_41)
                goto LABEL_167;
        LABEL_113:
            if (++pointer_11 >= i)
                goto LABEL_114;
        }
        value_40 = *pointer_11;
    LABEL_112:
        value_22 = value_58;
        if (value_40 != (uint16)value_36)
            goto LABEL_113;
    LABEL_167:
        if (value_54)
            goto LABEL_168;
    LABEL_96:
        text_4 = text_3 + 1;
        LOW32(buffer_1[0]) = *(uint16 *)(value_1 + 2LL * (uint64)text_3);
        value_37 = 1;
        if (!(uint8)pointer_9) {
            if (text_4 == text_2 || value_36 - 56320 < 0xFFFFFC00) {
                pointer_9 = pointer_8;
                if ((uint16)value_36 > 0x7Fu)
                    goto LABEL_118;
                LOW8(pointer_19) = value_36;
                value_37 = 1;
            } else {
                pointer_9 = pointer_8;
                value_38 = *(uint16 *)(value_1 + 2LL * (uint64)text_3 + 2) & 0xFC00;
                if (value_38 == 56320)
                    text_4 = text_3 + 2;
                value_39 = (value_36 << 10) + *(uint16 *)(value_1 + 2LL * (uint64)text_3 + 2) - 56613888;
                if (value_38 != 56320)
                    value_39 = value_36;
                value_36 = value_39;
            LABEL_118:
                value_42 = ((value_36 | 0x300000000LL) - (uint64)0x10000LL) >> 32;
                if (value_36 < 0x800)
                    value_42 = 1;
                LOW8(pointer_19) = (0x7F80u >> value_42) | (value_36 >> (6 * value_42));
                vector_10 = mm_xor_si128(mm_shuffle_epi32((Vec128)(value_42 - 1), 68), vector_3);
                vector_11 = mm_shuffle_epi32(mm_cvtsi32_si128(value_42), 0);
                vector_12 = mm_shuffle_epi32(vector_10, 160);
                vector_13 = mm_shuffle_epi32(vector_10, 245);
                vector_14 = mm_and_si128(mm_cmpeq_epi32(vector_2, vector_13), mm_cmpgt_epi32(vector_1, vector_12));
                vector_15 = mm_xor_si128(mm_shufflelo_epi16(vector_14, 232), (Vec128)-1LL);
                vector_16 = mm_add_epi32(vector_11, vector_7);
                if ((mm_cvtsi128_si32(mm_packs_epi32(vector_15, vector_15)) & 1) != 0)
                    BYTE1(pointer_19) = (value_36 >> (6 * mm_cvtsi128_si32(vector_16))) & 0x3F | 0x80;
                vector_17 = mm_xor_si128(mm_packs_epi32(vector_14, vector_14), (Vec128)-1LL);
                vector_18 = mm_packs_epi32(vector_17, vector_17);
                value_15 = value_69;
                if ((mm_extract_epi8(mm_packs_epi16(vector_18, vector_18), 1) & 1) != 0)
                    BYTE2(pointer_19) = (value_36 >> (6 * mm_extract_epi32(vector_16, 1))) & 0x3F | 0x80;
                vector_19 = mm_cmpgt_epi32(mm_shuffle_epi32(vector_8, 160), vector_12);
                vector_20 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_8, 245), vector_13), vector_19);
                vector_21 = mm_xor_si128(mm_packs_epi32(vector_19, vector_20), (Vec128)-1LL);
                vector_22 = mm_packs_epi32(vector_21, vector_21);
                if ((mm_extract_epi8(mm_packs_epi16(vector_22, vector_22), 2) & 1) != 0)
                    BYTE3(pointer_19) = (value_36 >> (6 * mm_extract_epi32(vector_16, 2))) & 0x3F | 0x80;
                vector_23 = mm_xor_si128(mm_shufflehi_epi16(vector_20, 132), (Vec128)-1LL);
                vector_24 = mm_packs_epi32(vector_23, vector_23);
                if ((mm_extract_epi8(mm_packs_epi16(vector_24, vector_24), 3) & 1) != 0)
                    BYTE4(pointer_19) = (value_36 >> (6 * mm_extract_epi32(vector_16, 3))) & 0x3F | 0x80;
                vector_25 = mm_add_epi32(vector_11, vector_6);
                vector_26 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_9, 245), vector_13),
                                         mm_cmpgt_epi32(mm_shuffle_epi32(vector_9, 160), vector_12));
                vector_27 = mm_xor_si128(mm_shufflelo_epi16(vector_26, 232), (Vec128)-1LL);
                vector_28 = mm_packs_epi32(vector_27, vector_27);
                if ((mm_extract_epi8(mm_packs_epi16(vector_28, vector_28), 4) & 1) != 0)
                    BYTE5(pointer_19) = (value_36 >> (6 * mm_cvtsi128_si32(vector_25))) & 0x3F | 0x80;
                vector_29 = mm_xor_si128(mm_packs_epi32(vector_26, vector_26), (Vec128)-1LL);
                vector_30 = mm_packs_epi32(vector_29, vector_29);
                if ((mm_extract_epi8(mm_packs_epi16(vector_30, vector_30), 5) & 1) != 0)
                    BYTE6(pointer_19) = (value_36 >> (6 * mm_extract_epi32(vector_25, 1))) & 0x3F | 0x80;
                vector_31 = mm_load_si128((const Vec128 *)&c_runtime_block_16bef0);
                vector_32 = mm_cmpgt_epi32(mm_shuffle_epi32(vector_31, 160), vector_12);
                vector_33 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_31, 245), vector_13), vector_32);
                vector_34 = mm_xor_si128(mm_packs_epi32(vector_32, vector_33), (Vec128)-1LL);
                vector_35 = mm_packs_epi32(vector_34, vector_34);
                if ((mm_extract_epi8(mm_packs_epi16(vector_35, vector_35), 6) & 1) != 0)
                    HIGH8(pointer_19) = (value_36 >> (6 * mm_extract_epi32(vector_25, 2))) & 0x3F | 0x80;
                vector_36 = mm_xor_si128(mm_shufflehi_epi16(vector_33, 132), (Vec128)-1LL);
                vector_37 = mm_packs_epi32(vector_36, vector_36);
                if ((mm_extract_epi8(mm_packs_epi16(vector_37, vector_37), 7) & 1) != 0)
                    value_60 = (value_36 >> (6 * mm_extract_epi32(vector_25, 3))) & 0x3F | 0x80;
                vector_38 = mm_add_epi32(vector_11, vector_5);
                vector_39 = mm_load_si128((const Vec128 *)&c_runtime_block_16b500);
                vector_40 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_39, 245), vector_13),
                                         mm_cmpgt_epi32(mm_shuffle_epi32(vector_39, 160), vector_12));
                vector_41 = mm_xor_si128(mm_shufflelo_epi16(vector_40, 232), (Vec128)-1LL);
                vector_42 = mm_packs_epi32(vector_41, vector_41);
                if ((mm_extract_epi8(mm_packs_epi16(vector_42, vector_42), 8) & 1) != 0)
                    value_61 = (value_36 >> (6 * mm_cvtsi128_si32(vector_38))) & 0x3F | 0x80;
                vector_43 = mm_xor_si128(mm_packs_epi32(vector_40, vector_40), (Vec128)-1LL);
                vector_44 = mm_packs_epi32(vector_43, vector_43);
                if ((mm_extract_epi8(mm_packs_epi16(vector_44, vector_44), 9) & 1) != 0)
                    value_62 = (value_36 >> (6 * mm_extract_epi32(vector_38, 1))) & 0x3F | 0x80;
                vector_45 = mm_load_si128((const Vec128 *)&c_runtime_block_16bd00);
                vector_46 = mm_cmpgt_epi32(mm_shuffle_epi32(vector_45, 160), vector_12);
                vector_47 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_45, 245), vector_13), vector_46);
                vector_48 = mm_xor_si128(mm_packs_epi32(vector_46, vector_47), (Vec128)-1LL);
                vector_49 = mm_packs_epi32(vector_48, vector_48);
                if ((mm_extract_epi8(mm_packs_epi16(vector_49, vector_49), 10) & 1) != 0)
                    value_63 = (value_36 >> (6 * mm_extract_epi32(vector_38, 2))) & 0x3F | 0x80;
                vector_50 = mm_xor_si128(mm_shufflehi_epi16(vector_47, 132), (Vec128)-1LL);
                vector_51 = mm_packs_epi32(vector_50, vector_50);
                vector_52 = mm_load_si128((const Vec128 *)&c_runtime_block_16b440);
                if ((mm_extract_epi8(mm_packs_epi16(vector_51, vector_51), 11) & 1) != 0)
                    value_64 = (value_36 >> (6 * mm_extract_epi32(vector_38, 3))) & 0x3F | 0x80;
                si128 = mm_add_epi32(vector_11, vector_4);
                vector_53 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_52, 245), vector_13),
                                         mm_cmpgt_epi32(mm_shuffle_epi32(vector_52, 160), vector_12));
                vector_54 = mm_xor_si128(mm_shufflelo_epi16(vector_53, 232), (Vec128)-1LL);
                vector_55 = mm_packs_epi32(vector_54, vector_54);
                if ((mm_extract_epi8(mm_packs_epi16(vector_55, vector_55), 12) & 1) != 0)
                    value_65 = (value_36 >> (6 * mm_cvtsi128_si32(si128))) & 0x3F | 0x80;
                vector_56 = mm_xor_si128(mm_packs_epi32(vector_53, vector_53), (Vec128)-1LL);
                vector_57 = mm_packs_epi32(vector_56, vector_56);
                vector_58 = mm_load_si128((const Vec128 *)&c_runtime_block_16be30);
                if ((mm_extract_epi8(mm_packs_epi16(vector_57, vector_57), 13) & 1) != 0)
                    value_66 = (value_36 >> (6 * mm_extract_epi32(si128, 1))) & 0x3F | 0x80;
                vector_59 = mm_and_si128(mm_cmpeq_epi32(mm_shuffle_epi32(vector_58, 245), vector_13),
                                         mm_cmpgt_epi32(mm_shuffle_epi32(vector_58, 160), vector_12));
                vector_60 = mm_xor_si128(mm_packs_epi32(vector_13, vector_59), (Vec128)-1LL);
                vector_61 = mm_packs_epi32(vector_60, vector_60);
                if ((mm_extract_epi8(mm_packs_epi16(vector_61, vector_61), 14) & 1) != 0)
                    value_67 = (value_36 >> (6 * mm_extract_epi32(si128, 2))) & 0x3F | 0x80;
                value_37 = value_42 + 1;
                vector_62 = mm_xor_si128(mm_shufflehi_epi16(vector_59, 132), (Vec128)-1LL);
                vector_63 = mm_packs_epi32(vector_62, vector_62);
                if ((mm_extract_epi8(mm_packs_epi16(vector_63, vector_63), 15) & 1) != 0)
                    LOW8(value_68) = (value_36 >> (6 * mm_extract_epi32(si128, 3))) & 0x3F | 0x80;
            }
            value_43 = 0;
            do {
                *((uint32 *)buffer_1 + value_43) = *((uint8 *)&pointer_19 + value_43);
                ++value_43;
            } while (value_37 != value_43);
            pointer_8 = pointer_9;
            LOW8(pointer_9) = value_57;
        }
        if (value_15)
            break;
    LABEL_162:
        value_34 = (uint64)&text_4[value_34 - (uint64)text_3];
        text_3 = text_4;
        value_22 = value_58;
        if (value_34 >= value_56)
            goto LABEL_169;
    }
    if ((uint64)value_37 + value_35 + value_52 < value_55) {
        value_44 = 4LL * value_37;
        value_45 = 0;
        do {
            value_46 = *(uint32 *)((char *)buffer_1 + value_45);
            if ((uint8)pointer_9)
                pointer_8[value_35] = value_46;
            else
                *((uint8 *)pointer_8 + value_35) = value_46;
            value_45 += 4;
            ++value_35;
        } while (value_44 != value_45);
        goto LABEL_162;
    }
    value_2 = value_68;
    pointer_13 = pointer_18;
    if (value_55) {
        if ((uint8)pointer_9)
            *pointer_8 = 0;
        else
            *(uint8 *)pointer_8 = 0;
    }
    if (pointer_13)
        *pointer_13 = text_4;
    return value_2;
}
#endif

// Reads the size modifier of a wide format specifier.
int64 read_length_modifier_wide(uint16 **pointer_1) {
    uint32 value_1;
    int64 result;
    int value_2;
    uint16 *pointer_2;
    uint16 *pointer_3;
    uint16 *pointer_4;

    pointer_2 = *pointer_1;
    value_1 = **pointer_1;
    result = 0;
    if (value_1 > 0x6B) {
        if (**pointer_1 > 0x76u) {
            if (value_1 == 119) {
                pointer_3 = pointer_2 + 1;
                result = 5;
                goto LABEL_27;
            }
            if (value_1 != 122)
                return result;
        } else {
            if (value_1 == 108) {
                *pointer_1 = pointer_2 + 1;
                result = 3;
                if (pointer_2[1] != 108)
                    return result;
                pointer_3 = pointer_2 + 2;
                goto LABEL_16;
            }
            if (value_1 != 116)
                return result;
        }
    LABEL_15:
        pointer_3 = pointer_2 + 1;
    LABEL_16:
        result = 4;
        goto LABEL_27;
    }
    if (**pointer_1 > 0x67u) {
        if (value_1 == 104) {
            *pointer_1 = pointer_2 + 1;
            result = 2;
            if (pointer_2[1] != 104)
                return result;
            pointer_3 = pointer_2 + 2;
            result = 1;
            goto LABEL_27;
        }
        if (value_1 != 106)
            return result;
        goto LABEL_15;
    }
    if (value_1 == 73) {
        pointer_4 = pointer_2 + 1;
        value_2 = pointer_2[1];
        if (value_2 == 51) {
            if (pointer_2[2] == 50)
                pointer_4 = pointer_2 + 3;
            result = 4 * (uint32)(pointer_2[2] != 50);
        } else {
            result = 4;
            if (value_2 == 54 && pointer_2[2] == 52)
                pointer_4 = pointer_2 + 3;
        }
        goto LABEL_28;
    }
    if (value_1 != 76)
        return result;
    pointer_3 = pointer_2 + 1;
    result = 6;
LABEL_27:
    pointer_4 = pointer_3;
LABEL_28:
    *pointer_1 = pointer_4;
    return result;
}

// Reads an integer field from wide input.
uint64 scan_integer_wide(int64 *pointer_1, uint32 arg_1, uint64 arg_2) {
    int64 value_1;
    uint64 value_2, value_3, result, value_15;
    int value_4, value_5, value_6, value_8, value_10, value_12, value_14;
    uint32 value_7, value_11, value_13;
    int16 value_9;
    bool value_16;
    void *pointer_2;

    value_1 = *pointer_1;
    value_2 = pointer_1[2];
    value_3 = value_2 + arg_2;
    if (pointer_1[1] - value_2 <= arg_2)
        value_3 = pointer_1[1];
    if (value_2 >= value_3)
        goto LABEL_7;
    value_4 = *(uint16 *)(value_1 + 2 * value_2);
    if (value_4 == 45) {
        value_5 = 256;
        goto LABEL_9;
    }
    if (value_4 != 43) {
    LABEL_7:
        value_5 = 0;
        goto LABEL_10;
    }
    value_5 = 0;
LABEL_9:
    ++value_2;
LABEL_10:
    if ((arg_1 & 0xFFFFFFEF) != 0)
        goto LABEL_28;
    if (value_3 <= value_2) {
        if (!arg_1)
            arg_1 = 10;
        goto LABEL_28;
    }
    if (*(uint16 *)(value_1 + 2 * value_2) == 48 && value_3 - value_2 >= 3 && (*(uint16 *)(value_1 + 2 * value_2 + 2) & 0xFFDF) == 0x58) {
        value_6 = *(uint16 *)(value_1 + 2 * value_2 + 4);
        value_7 = value_6 - 48;
        if ((uint16)(value_6 - 48) <= 9u)
            goto LABEL_21;
        value_8 = value_6 | 0x20;
        if ((uint32)(value_8 - 97) <= 0x19) {
            value_7 = value_8 - 87;
        LABEL_21:
            if (value_7 <= 0xF) {
                value_2 += 2LL;
                arg_1 = 16;
                goto LABEL_28;
            }
        }
    }
    if (!arg_1) {
        arg_1 = 10;
        if (value_3 > value_2) {
            value_9 = *(uint16 *)(value_1 + 2 * value_2);
            if (value_9)
                arg_1 = 2 * (value_9 != 48) + 8;
            else
                arg_1 = 10;
        }
    }
LABEL_28:
    if (value_2 >= value_3) {
        result = 0;
    } else {
        result = 0;
        while (1) {
            value_10 = *(uint16 *)(value_1 + 2 * value_2);
            if (!*(uint16 *)(value_1 + 2 * value_2))
                break;
            value_11 = value_10 - 48;
            if ((uint32)(value_10 - 48) >= 0xA) {
                value_12 = value_10 | 0x20;
                value_13 = value_12 - 97;
                value_14 = value_12 - 87;
                if (value_13 >= 0x1A)
                    value_14 = 99;
                value_11 = value_14;
            }
            if (value_11 >= arg_1)
                break;
            pointer_2 = 0x10000LL;
            if ((value_5 & 0x10000) == 0) {
                value_15 = result;
                result *= arg_1;
                if (is_mul_ok(arg_1, value_15)) {
                    value_16 = __CFADD__(value_11, result);
                    result += value_11;
                    LOW32(pointer_2) = value_16 << 16;
                }
            }
            ++value_2;
            value_5 = (uint32)pointer_2 + (value_5 & 0xFF00FF00) + 1;
            if (value_2 >= value_3) {
                value_2 = value_3;
                break;
            }
        }
    }
    if ((value_5 & 1) != 0)
        pointer_1[2] = value_2;
    return result;
}

// Returns the table of formatting functions.
char ***get_format_export_table(void) {
    return &c_runtime_pointer_1f7a50;
}

// Forwards to the shared narrow formatting routine.
int64 PC_CALL __stdio_common_vsnprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                         int64 arg_8) {
    return ((int64 (*)())format_narrow_with_count_limit)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Forwards to the shared wide formatting routine.
int64 PC_CALL __stdio_common_vsnwprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6, int64 arg_7,
                                          int64 arg_8) {
    return ((int64 (*)())format_wide_with_count_limit)(arg_1, arg_2, arg_3, arg_4, arg_5, arg_6, arg_7, arg_8);
}

// Formats narrow text into a buffer, ignoring the locale.
int64 __stdio_common_vsprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return format_into_narrow_buffer(arg_1, arg_2, arg_3, arg_4, arg_6);
}

// Formats wide text into a buffer, ignoring the locale.
int64 __stdio_common_vswprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return format_into_wide_buffer(arg_1, arg_2, arg_3, arg_4, arg_6);
}

// Checked narrow formatting into a sized buffer.
int64 __stdio_common_vsprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return format_into_checked_narrow_buffer(arg_1, (uint8 *)arg_2, arg_3, arg_3, (uint8 *)arg_4, arg_6);
}

// Checked wide formatting into a sized buffer.
int64 __stdio_common_vswprintf_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return format_into_checked_wide_buffer(arg_1, (uint16 *)arg_2, arg_3, arg_3, arg_4, arg_6);
}

// Checked narrow formatting with a maximum count.
int64 format_narrow_with_count_limit(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 a5a;

    return format_into_checked_narrow_buffer(arg_1, (uint8 *)arg_2, arg_3, arg_4, (uint8 *)arg_5, a5a);
}

// Checked wide formatting with a maximum count.
int64 format_wide_with_count_limit(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    int64 a5a;

    return format_into_checked_wide_buffer(arg_1, (uint16 *)arg_2, arg_3, arg_4, arg_5, a5a);
}

// Scans values from narrow text.
int64 __stdio_common_vsscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return scan_formatted_input_narrow(arg_1, arg_2, (uint64 *)arg_3, (uint8 *)arg_4, (double **)arg_6, 0);
}

// Scans values from wide text.
int64 __stdio_common_vswscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5, int64 arg_6) {
    return scan_formatted_input_wide(arg_1, arg_2, (char *)arg_3, (int16 *)arg_4, (uint32 *)arg_6, 0);
}

// Converts narrow text in a base to a signed 32 bit number. Careful: this C does not know where the original
// gets edx from; the ELF uses the exact code.
int64 strtol(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5, value_6, value_8;
    int value_2, value_4;
    uint32 value_3, value_7;
    uint64 scan_integer_narrow_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, arg_1, value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_8 = value_1;
        scan_integer_narrow_2 = scan_integer_narrow(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = (value_8 & -(int64)(value_4 & 1)) + arg_1;
        value_5 = value_4 & 0x100;
        value_6 = (uint16)(value_4 & 0x100) >> 8;
        if ((value_4 & 0x10000) != 0 || scan_integer_narrow_2 > value_6 + 0x7FFFFFFF) {
            set_errno_value(34);
            value_7 = value_6 ^ 0x80000001;
            value_3 = 0x7FFFFFFF;
            if (value_5)
                return value_7;
        } else {
            value_3 = -(int)scan_integer_narrow_2;
            if ((value_4 & 0x100) == 0)
                return (uint32)scan_integer_narrow_2;
        }
    }
    return value_3;
}

// Converts wide text in a base to a signed 32 bit number. Careful: this C does not know where the original gets
// edx from; the ELF uses the exact code.
int64 wcstol(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5, value_6, value_8;
    int value_2, value_4;
    uint32 value_3, value_7;
    uint64 scan_integer_wide_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = *(uint16 *)(arg_1 + 2 * value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_8 = value_1;
        scan_integer_wide_2 = scan_integer_wide(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = arg_1 + 2 * (value_8 & -(int64)(value_4 & 1));
        value_5 = value_4 & 0x100;
        value_6 = (uint16)(value_4 & 0x100) >> 8;
        if ((value_4 & 0x10000) != 0 || scan_integer_wide_2 > value_6 + 0x7FFFFFFF) {
            set_errno_value(34);
            value_7 = value_6 ^ 0x80000001;
            value_3 = 0x7FFFFFFF;
            if (value_5)
                return value_7;
        } else {
            value_3 = -(int)scan_integer_wide_2;
            if ((value_4 & 0x100) == 0)
                return (uint32)scan_integer_wide_2;
        }
    }
    return value_3;
}

// Converts narrow text to an unsigned 32 bit number. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 strtoul(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5;
    int value_2, value_4;
    uint32 value_3;
    uint64 scan_integer_narrow_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, arg_1, value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_5 = value_1;
        scan_integer_narrow_2 = scan_integer_narrow(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = (value_5 & -(int64)(value_4 & 1)) + arg_1;
        if ((value_4 & 0x10000) != 0 || HIGH32(scan_integer_narrow_2)) {
            set_errno_value(34);
            return (uint32)-1;
        } else {
            value_3 = -(int)scan_integer_narrow_2;
            if ((value_4 & 0x100) == 0)
                return (uint32)scan_integer_narrow_2;
        }
    }
    return value_3;
}

// Converts wide text to an unsigned 32 bit number. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 wcstoul(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5;
    int value_2, value_4;
    uint32 value_3;
    uint64 scan_integer_wide_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = *(uint16 *)(arg_1 + 2 * value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_5 = value_1;
        scan_integer_wide_2 = scan_integer_wide(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = arg_1 + 2 * (value_5 & -(int64)(value_4 & 1));
        if ((value_4 & 0x10000) != 0 || HIGH32(scan_integer_wide_2)) {
            set_errno_value(34);
            return (uint32)-1;
        } else {
            value_3 = -(int)scan_integer_wide_2;
            if ((value_4 & 0x100) == 0)
                return (uint32)scan_integer_wide_2;
        }
    }
    return value_3;
}

// Converts narrow text to a signed 64 bit number. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
uint64 strtoll(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5, value_6, value_7;
    int value_2, value_4;
    uint64 value_3, scan_integer_narrow_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, arg_1, value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_7 = value_1;
        scan_integer_narrow_2 = scan_integer_narrow(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = (value_7 & -(int64)(value_4 & 1)) + arg_1;
        value_5 = value_4 & 0x100;
        value_6 = (uint16)(value_4 & 0x100) >> 8;
        if ((value_4 & 0x10000) != 0 || scan_integer_narrow_2 > value_6 + 0x7FFFFFFFFFFFFFFFLL) {
            set_errno_value(34);
            value_3 = -value_6 - 0x7FFFFFFFFFFFFFFFLL;
            if (!value_5)
                return 0x7FFFFFFFFFFFFFFFLL;
        } else {
            value_3 = -(int64)scan_integer_narrow_2;
            if ((value_4 & 0x100) == 0)
                return scan_integer_narrow_2;
        }
    }
    return value_3;
}

// Converts wide text to a signed 64 bit number. Careful: this C does not know where the original gets edx from;
// the ELF uses the exact code.
uint64 wcstoll(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_5, value_6, value_7;
    int value_2, value_4;
    uint64 value_3, scan_integer_wide_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = *(uint16 *)(arg_1 + 2 * value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_7 = value_1;
        scan_integer_wide_2 = scan_integer_wide(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = arg_1 + 2 * (value_7 & -(int64)(value_4 & 1));
        value_5 = value_4 & 0x100;
        value_6 = (uint16)(value_4 & 0x100) >> 8;
        if ((value_4 & 0x10000) != 0 || scan_integer_wide_2 > value_6 + 0x7FFFFFFFFFFFFFFFLL) {
            set_errno_value(34);
            value_3 = -value_6 - 0x7FFFFFFFFFFFFFFFLL;
            if (!value_5)
                return 0x7FFFFFFFFFFFFFFFLL;
        } else {
            value_3 = -(int64)scan_integer_wide_2;
            if ((value_4 & 0x100) == 0)
                return scan_integer_wide_2;
        }
    }
    return value_3;
}

// Converts narrow text to an unsigned 64 bit number. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 strtoull(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_3, value_5;
    int value_2, value_4;
    uint64 scan_integer_narrow_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = AT(uint8, arg_1, value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_5 = value_1;
        scan_integer_narrow_2 = scan_integer_narrow(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = (value_5 & -(int64)(value_4 & 1)) + arg_1;
        if ((value_4 & 0x10000) != 0) {
            set_errno_value(34);
            return -1;
        } else {
            value_3 = -(int64)scan_integer_narrow_2;
            if ((value_4 & 0x100) == 0)
                return scan_integer_narrow_2;
        }
    }
    return value_3;
}

// Converts wide text to an unsigned 64 bit number. Careful: this C does not know where the original gets edx
// from; the ELF uses the exact code.
int64 wcstoull(int64 arg_1, uint64 *pointer_1, int arg_2) {
    int64 value_1, value_3, value_5;
    int value_2, value_4;
    uint64 scan_integer_wide_2;
    int64 buffer_1[2];

    // Never set in the original either: leftovers of the registers.
    value_4 = 0;
    if (arg_2 > 36 || arg_2 == 1 || !arg_1 || arg_2 < 0) {
        set_errno_value(22);
        return 0;
    } else {
        buffer_1[0] = arg_1;
        buffer_1[1] = -1;
        value_1 = 0;
        while (1) {
            value_2 = *(uint16 *)(arg_1 + 2 * value_1);
            if ((uint32)(value_2 - 9) >= 5 && value_2 != 32)
                break;
            if (++value_1 == -1) {
                value_1 = -1;
                break;
            }
        }
        value_5 = value_1;
        scan_integer_wide_2 = scan_integer_wide(buffer_1, arg_2, 0xFFFFFFFFFFFFFFFFLL);
        if (pointer_1)
            *pointer_1 = arg_1 + 2 * (value_5 & -(int64)(value_4 & 1));
        if ((value_4 & 0x10000) != 0) {
            set_errno_value(34);
            return -1;
        } else {
            value_3 = -(int64)scan_integer_wide_2;
            if ((value_4 & 0x100) == 0)
                return scan_integer_wide_2;
        }
    }
    return value_3;
}

// Converts narrow decimal text to an int.
int64 atoi(int64 arg_1) {
    return strtol(arg_1, 0, 10);
}

// Converts wide decimal text to an int.
int64 _wtoi(int64 arg_1) {
    return wcstol(arg_1, 0, 10);
}

// Converts narrow decimal text to a 64 bit number.
int64 _atoi64(int64 arg_1) {
    return strtoll(arg_1, 0, 10);
}

// Converts wide decimal text to a 64 bit number.
int64 _wtoi64(int64 arg_1) {
    return wcstoll(arg_1, 0, 10);
}

// Reads a floating point number from narrow text.
vec_f4 parse_floating_number(uint8 *pointer_1, vec_f4 result_in) {
    Vec128 result = {.f4 = result_in};
    int64 value_1, value_4, value_8, savedregs;
    uint64 value_2;
    uint32 value_3, value_6;
    bool i, value_7;
    int value_5;
    uint8 *pointer_2;

    import_thunk_libc_600();
    savedregs = (int64)&savedregs;
    value_1 = 0x280100003E00LL;
    while (1) {
        value_2 = *pointer_1;
        if (value_2 > 0x30)
            goto LABEL_9;
        if (!_bittest64(&value_1, value_2))
            break;
        ++pointer_1;
    }
    if (value_2 != 48) {
    LABEL_9:
        value_3 = 10;
        value_4 = 0;
        goto LABEL_10;
    }
    value_3 = 10;
    if ((pointer_1[1] & 0xDF) == 0x58)
        value_3 = 16;
    value_4 = 2 * (uint32)((pointer_1[1] & 0xDF) == 88);
LABEL_10:
    pointer_2 = &pointer_1[value_4];
    for (i = 0;; i = value_7) {
        value_5 = (char)*pointer_2;
        if (value_5 != 46) {
            if ((uint8)(value_5 - 48) > 9u) {
                value_6 = (value_5 | 0x20) - 87;
                if ((value_5 | 0x20u) - 97 >= 0x1A)
                    value_6 = 99;
            } else {
                value_6 = value_5 - 48;
            }
            if (value_6 >= value_3)
                break;
        }
        value_7 = 1;
        if (!i)
            value_7 = (((uint8)value_5 - 46) & 0xFD) != 0;
        ++pointer_2;
    }
    if (i && ((result.m128i_i64[0] & 0x7FFFFFFFFFFFFFFFLL) == 0x7FF0000000000000LL || (result.m128i_i64[0] & 0x7FFFFFFFFFFFFFFFLL) == 0)) {
        value_8 = result.m128i_i64[0];
        set_errno_value(34);
        return AS(vec_f4, mm_loadl_epi64((const Vec128 *)&value_8));
    }
    return AS(vec_f4, result);
}

// Narrows wide text, parses a floating number and returns the end. Careful: this C does not know where the
// original gets xmm0_8 from; the ELF uses the exact code.
double wcstod(int16 *pointer_1, uint64 *pointer_2, int64 arg_1) {
    double value_5;
    int16 value_1;
    int64 value_2, value_3, value_4, savedregs;
    uint8 buffer_1[1208];

    savedregs = (int64)&savedregs;
    value_1 = *pointer_1;
    if ((uint16)(*pointer_1 - 1) > 0x7Eu) {
        value_3 = 0;
    } else {
        value_2 = 0;
        while (value_2 != 1199) {
            value_3 = value_2 + 1;
            buffer_1[value_2] = value_1;
            value_1 = pointer_1[++value_2];
            if ((uint16)(value_1 - 1) >= 0x7Fu)
                goto LABEL_8;
        }
        value_3 = 1199;
    }
LABEL_8:
    buffer_1[value_3] = 0;
    import_thunk_libc_600();
    ((void (*)(uint8 *, int64 *))inside_e72e8)(buffer_1, &value_4);
    if (pointer_2)
        *pointer_2 = &pointer_1[value_4 - (uint64)buffer_1];
    return value_5;
}

// Probably: parses text and returns a float. Careful: this C does not know where the original gets xmm0_4 from;
// the ELF uses the exact code.
float parse_text_to_float(int64 arg_1) {
    float result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    import_thunk_libc_5f8();
    ((void (*)(int64, double))inside_e72e8)(arg_1, result);
    return result;
}

// Probably: parses a number as float and checks its range.
vec_f4 wcstof(double amount_1, double amount_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_3;

    amount_3 = ((double (*)(double, double, double))inside_e73df)(amount_1, amount_2, *(double *)vector_1.m128_u64);
    vector_1.m128_f32[0] = amount_3;
    if (AS_FLOAT(block_16bde0 & vector_1.m128_i32[0]) >= *(float *)&int_16c7dc || amount_3 != 0.0 && vector_1.m128_f32[0] == 0.0)
        set_errno_value(34);
    return AS(vec_f4, vector_1);
}

// Probably: small wrapper around the number parser. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void parse_text_to_double(int64 arg_1) {
    import_thunk_libc_600();
    continue_at(inside_e72e8);
}

// Probably: small wrapper around the wide number parser. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void parse_wide_text_to_double(void) {
    continue_at(inside_e73df);
}

// Writes a signed 32 bit number in any base as narrow text.
uint8 *convert_int_to_narrow_digits(uint32 arg_1, uint8 *pointer_1, uint32 arg_2) {
    bool value_1, value_4;
    uint64 value_2;
    int64 value_3, value_5, value_6;
    uint8 *pointer_2;
    uint8 buffer_1[81];

    value_1 = arg_2 == 10 && (arg_1 & 0x80000000) != 0;
    value_2 = arg_1;
    if (value_1)
        value_2 = -(int64)(int)arg_1;
    value_3 = 0;
    do {
        buffer_1[++value_3] = a0123456789abcd_1[value_2 % arg_2];
        value_4 = value_2 < arg_2;
        value_2 /= arg_2;
    } while (!value_4);
    if (value_1) {
        value_5 = (uint32)value_3;
        LOW32(value_3) = value_3 + 1;
        buffer_1[value_5 + 1] = 45;
    }
    value_6 = (int)value_3;
    pointer_2 = pointer_1;
    do
        *pointer_2++ = buffer_1[value_6--];
    while (value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes a signed 32 bit number in any base as wide text.
uint16 *convert_int_to_wide_digits(uint32 arg_1, uint16 *pointer_1, uint32 arg_2) {
    bool value_1, value_4;
    uint64 value_2;
    int64 value_3, value_5, value_6;
    uint16 *pointer_2;
    uint8 buffer_1[81];

    value_1 = arg_2 == 10 && (arg_1 & 0x80000000) != 0;
    value_2 = arg_1;
    if (value_1)
        value_2 = -(int64)(int)arg_1;
    value_3 = 0;
    do {
        buffer_1[++value_3] = a0123456789abcd_1[value_2 % arg_2];
        value_4 = value_2 < arg_2;
        value_2 /= arg_2;
    } while (!value_4);
    if (value_1) {
        value_5 = (uint32)value_3;
        LOW32(value_3) = value_3 + 1;
        buffer_1[value_5 + 1] = 45;
    }
    value_6 = (int)value_3;
    pointer_2 = pointer_1;
    do
        *pointer_2++ = (char)buffer_1[value_6--];
    while (value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes an unsigned 32 bit number as narrow text.
uint8 *_ultoa(uint32 arg_1, uint8 *pointer_1, uint32 arg_2) {
    uint64 value_1;
    int64 value_2, value_4, value_5;
    bool value_3, value_6;
    uint8 *pointer_2;
    uint8 buffer_1[80];

    value_1 = arg_1;
    value_2 = 0;
    do {
        buffer_1[value_2++] = a0123456789abcd_1[value_1 % arg_2];
        value_3 = value_1 < arg_2;
        value_1 /= arg_2;
    } while (!value_3);
    value_4 = (int)value_2 - 1LL;
    pointer_2 = pointer_1;
    value_5 = value_4;
    do {
        *pointer_2++ = buffer_1[value_4];
        --value_5;
        value_6 = (uint32)value_4 == 0;
        value_4 = value_5;
    } while (!value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes an unsigned 32 bit number as wide text.
uint16 *_ultow(uint32 arg_1, uint16 *pointer_1, uint32 arg_2) {
    uint64 value_1;
    int64 value_2, value_4, value_5;
    bool value_3, value_6;
    uint16 *pointer_2;
    uint8 buffer_1[80];

    value_1 = arg_1;
    value_2 = 0;
    do {
        buffer_1[value_2++] = a0123456789abcd_1[value_1 % arg_2];
        value_3 = value_1 < arg_2;
        value_1 /= arg_2;
    } while (!value_3);
    value_4 = (int)value_2 - 1LL;
    pointer_2 = pointer_1;
    value_5 = value_4;
    do {
        *pointer_2++ = (char)buffer_1[value_4];
        --value_5;
        value_6 = (uint32)value_4 == 0;
        value_4 = value_5;
    } while (!value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes a signed 64 bit number as narrow text.
uint8 *convert_int64_to_narrow_digits(int64 arg_1, uint8 *pointer_1, uint32 arg_2) {
    bool value_1, value_4;
    uint64 value_2;
    int64 value_3, value_5, value_6;
    uint8 *pointer_2;
    uint8 buffer_1[81];

    value_1 = arg_2 == 10 && arg_1 < 0;
    value_2 = -arg_1;
    if (!value_1)
        value_2 = arg_1;
    value_3 = 0;
    do {
        buffer_1[++value_3] = a0123456789abcd_1[value_2 % arg_2];
        value_4 = value_2 < arg_2;
        value_2 /= arg_2;
    } while (!value_4);
    if (value_1) {
        value_5 = (uint32)value_3;
        LOW32(value_3) = value_3 + 1;
        buffer_1[value_5 + 1] = 45;
    }
    value_6 = (int)value_3;
    pointer_2 = pointer_1;
    do
        *pointer_2++ = buffer_1[value_6--];
    while (value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes a signed 64 bit number as wide text.
uint16 *convert_int64_to_wide_digits(int64 arg_1, uint16 *pointer_1, uint32 arg_2) {
    bool value_1, value_4;
    uint64 value_2;
    int64 value_3, value_5, value_6;
    uint16 *pointer_2;
    uint8 buffer_1[81];

    value_1 = arg_2 == 10 && arg_1 < 0;
    value_2 = -arg_1;
    if (!value_1)
        value_2 = arg_1;
    value_3 = 0;
    do {
        buffer_1[++value_3] = a0123456789abcd_1[value_2 % arg_2];
        value_4 = value_2 < arg_2;
        value_2 /= arg_2;
    } while (!value_4);
    if (value_1) {
        value_5 = (uint32)value_3;
        LOW32(value_3) = value_3 + 1;
        buffer_1[value_5 + 1] = 45;
    }
    value_6 = (int)value_3;
    pointer_2 = pointer_1;
    do
        *pointer_2++ = (char)buffer_1[value_6--];
    while (value_6);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes an unsigned 64 bit number as narrow text.
uint8 *_ui64toa(uint64 arg_1, uint8 *pointer_1, uint32 arg_2) {
    int64 value_1, value_3, value_4;
    bool value_2, value_5;
    uint8 *pointer_2;
    uint8 buffer_1[80];

    value_1 = 0;
    do {
        buffer_1[value_1++] = a0123456789abcd_1[arg_1 % arg_2];
        value_2 = arg_1 < arg_2;
        arg_1 /= arg_2;
    } while (!value_2);
    value_3 = (int)value_1 - 1LL;
    pointer_2 = pointer_1;
    value_4 = value_3;
    do {
        *pointer_2++ = buffer_1[value_3];
        --value_4;
        value_5 = (uint32)value_3 == 0;
        value_3 = value_4;
    } while (!value_5);
    *pointer_2 = 0;
    return pointer_1;
}

// Writes an unsigned 64 bit number as wide text.
uint16 *_ui64tow(uint64 arg_1, uint16 *pointer_1, uint32 arg_2) {
    int64 value_1, value_3, value_4;
    bool value_2, value_5;
    uint16 *pointer_2;
    uint8 buffer_1[80];

    value_1 = 0;
    do {
        buffer_1[value_1++] = a0123456789abcd_1[arg_1 % arg_2];
        value_2 = arg_1 < arg_2;
        arg_1 /= arg_2;
    } while (!value_2);
    value_3 = (int)value_1 - 1LL;
    pointer_2 = pointer_1;
    value_4 = value_3;
    do {
        *pointer_2++ = (char)buffer_1[value_3];
        --value_4;
        value_5 = (uint32)value_3 == 0;
        value_3 = value_4;
    } while (!value_5);
    *pointer_2 = 0;
    return pointer_1;
}

// Checked conversion of an int to narrow text.
int64 _itoa_s(int64 arg_1, uint8 *pointer_1, uint64 arg_2, uint32 arg_3) {
    int64 value_1;
    uint8 buffer_1[96];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    convert_int_to_narrow_digits(arg_1, buffer_1, arg_3);
    value_1 = 0;
    while (buffer_1[value_1++] != 0)
        ;
    if (value_1 - 1 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of an int to wide text.
int64 _itow_s(int64 arg_1, uint16 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1, value_2;
    uint16 buffer_1[80];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    convert_int_to_wide_digits(arg_1, buffer_1, arg_3);
    value_1 = 0;
    do
        value_2 = value_1++;
    while (buffer_1[value_2]);
    if (value_2 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of an unsigned int to narrow text.
int64 _ultoa_s(uint64 arg_1, uint8 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1;
    int64 value_2, value_3, value_5, value_6, savedregs;
    bool value_4;
    char *text_1;
    uint8 buffer_1[160];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    arg_1 = (uint32)arg_1;
    value_1 = arg_3;
    value_2 = 0;
    do {
        value_3 = value_2++;
        buffer_1[value_3] = a0123456789abcd_1[arg_1 % value_1];
        value_4 = arg_1 < value_1;
        arg_1 /= value_1;
    } while (!value_4);
    text_1 = (char *)&savedregs + (int)value_2 - 161;
    value_5 = -1;
    do
        buffer_1[value_5++ + 81] = *text_1--;
    while (value_3 != value_5);
    buffer_1[value_5 + 81] = 0;
    value_6 = 0;
    while (buffer_1[value_6++ + 80] != 0)
        ;
    if (value_6 - 1 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of an unsigned int to wide text.
int64 _ultow_s(uint64 arg_1, uint16 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1, value_7, value_8;
    int64 value_2, value_4, value_5;
    bool value_3, value_6;
    uint16 *pointer_2;
    uint16 buffer_1[112];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    arg_1 = (uint32)arg_1;
    value_1 = arg_3;
    value_2 = 0;
    do {
        *((uint8 *)&buffer_1[72] + value_2++) = a0123456789abcd_1[arg_1 % value_1];
        value_3 = arg_1 < value_1;
        arg_1 /= value_1;
    } while (!value_3);
    value_4 = (int)value_2 - 1LL;
    pointer_2 = buffer_1;
    value_5 = value_4;
    do {
        *pointer_2++ = *((char *)&buffer_1[72] + value_4);
        --value_5;
        value_6 = (uint32)value_4 == 0;
        value_4 = value_5;
    } while (!value_6);
    *pointer_2 = 0;
    value_7 = 0;
    do
        value_8 = value_7++;
    while (buffer_1[value_8]);
    if (value_8 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of a 64 bit number to narrow text.
int64 _i64toa_s(int64 arg_1, uint8 *pointer_1, uint64 arg_2, uint32 arg_3) {
    int64 value_1;
    uint8 buffer_1[96];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    convert_int64_to_narrow_digits(arg_1, buffer_1, arg_3);
    value_1 = 0;
    while (buffer_1[value_1++] != 0)
        ;
    if (value_1 - 1 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of a 64 bit number to wide text.
int64 _i64tow_s(int64 arg_1, uint16 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1, value_2;
    uint16 buffer_1[80];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    convert_int64_to_wide_digits(arg_1, buffer_1, arg_3);
    value_1 = 0;
    do
        value_2 = value_1++;
    while (buffer_1[value_2]);
    if (value_2 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of an unsigned 64 bit number to narrow text.
int64 _ui64toa_s(uint64 arg_1, uint8 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1;
    int64 value_2, value_3, value_5, value_6, savedregs;
    bool value_4;
    char *text_1;
    uint8 buffer_1[160];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    value_1 = arg_3;
    value_2 = 0;
    do {
        value_3 = value_2++;
        buffer_1[value_3] = a0123456789abcd_1[arg_1 % value_1];
        value_4 = arg_1 < value_1;
        arg_1 /= value_1;
    } while (!value_4);
    text_1 = (char *)&savedregs + (int)value_2 - 161;
    value_5 = -1;
    do
        buffer_1[value_5++ + 81] = *text_1--;
    while (value_3 != value_5);
    buffer_1[value_5 + 81] = 0;
    value_6 = 0;
    while (buffer_1[value_6++ + 80] != 0)
        ;
    if (value_6 - 1 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Checked conversion of an unsigned 64 bit number to wide text.
int64 _ui64tow_s(uint64 arg_1, uint16 *pointer_1, uint64 arg_2, uint32 arg_3) {
    uint64 value_1, value_7, value_8;
    int64 value_2, value_4, value_5;
    bool value_3, value_6;
    uint16 *pointer_2;
    uint16 buffer_1[112];

    if (!pointer_1 || !arg_2 || arg_3 - 37 <= 0xFFFFFFDC)
        return set_errno_value(22);
    value_1 = arg_3;
    value_2 = 0;
    do {
        *((uint8 *)&buffer_1[72] + value_2++) = a0123456789abcd_1[arg_1 % value_1];
        value_3 = arg_1 < value_1;
        arg_1 /= value_1;
    } while (!value_3);
    value_4 = (int)value_2 - 1LL;
    pointer_2 = buffer_1;
    value_5 = value_4;
    do {
        *pointer_2++ = *((char *)&buffer_1[72] + value_4);
        --value_5;
        value_6 = (uint32)value_4 == 0;
        value_4 = value_5;
    } while (!value_6);
    *pointer_2 = 0;
    value_7 = 0;
    do
        value_8 = value_7++;
    while (buffer_1[value_8]);
    if (value_8 >= arg_2) {
        *pointer_1 = 0;
        return set_errno_value(34);
    } else {
        memcpy_import();
        return 0;
    }
}

// Reads an argument position followed by a dollar sign, narrow.
char read_positional_index_narrow(char **pointer_1, int64 arg_1, uint64 *pointer_2) {
    char value_1, result;
    uint32 value_2;
    char *text_1;

    value_1 = **pointer_1;
    value_2 = 0;
    if (value_1 < 48)
        return value_2 & (value_1 == 36);
    text_1 = *pointer_1 + 1;
    do {
        if ((uint8)value_1 > 0x39u || value_2 > 0x63) {
            LOW8(value_2) = value_2 != 0;
            return value_2 & (value_1 == 36);
        }
        value_2 = (uint8)(value_1 - 48) + 10 * value_2;
        value_1 = *text_1++;
    } while (value_1 > 47);
    result = 0;
    if (value_2) {
        if (value_1 == 36) {
            *pointer_1 = text_1;
            *pointer_2 = arg_1 + 8LL * value_2 - 8;
            return 1;
        }
    }
    return result;
}

// Reads a width or precision given as digits or a star, narrow. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 read_width_or_precision_narrow(char **pointer_1, int64 arg_1, uint32 **pointer_2) {
    char value_1;
    int64 result;
    int value_2;
    char *text_1;
    uint32 *pointer_3;
    char *text_2;
    uint32 *pointer_4;

    text_1 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1 == 42) {
        pointer_4 = 0;
        *pointer_1 = text_1 + 1;
        if (read_positional_index_narrow(pointer_1, arg_1, &pointer_4)) {
            pointer_3 = pointer_4;
        } else {
            pointer_3 = *pointer_2;
            *pointer_2 += 2;
        }
        return *pointer_3;
    } else {
        result = 0;
        if ((uint8)(value_1 - 48) <= 9u) {
            text_2 = text_1 + 1;
            value_2 = 0;
            do {
                result = (uint32)(uint8)(value_1 - 48) + 10 * value_2;
                if (value_2 >= 100000)
                    result = (uint32)value_2;
                *pointer_1 = text_2;
                value_1 = *text_2++;
                value_2 = result;
            } while ((uint8)(value_1 - 48) < 0xAu);
        }
    }
    return result;
}

// Probably: adjusts the digits of a formatted floating number.
int64 apply_alternate_float_form(uint8 *pointer_1, int *text_length_import, int64 arg_1) {
    int64 result;
    int value_1, value_2, value_3, value_4, value_5;
    char *i;

    for (i = pointer_1 + 2;; ++i) {
        result = (uint8) * (i - 2);
        if (!*(i - 2))
            return result;
        if ((uint32)result == 69 || (uint32)result == 101)
            break;
    }
    value_1 = *i;
    if ((uint8)(*i - 48) > 9u) {
        result = value_1 | 0x20u;
        if ((uint32)(result - 97) > 0x19)
            return result;
        result = (uint32)(result - 87);
    } else {
        result = (uint32)(value_1 - 48);
    }
    if ((uint32)result <= 9) {
        value_2 = i[1];
        if ((uint8)(i[1] - 48) > 9u) {
            result = value_2 | 0x20u;
            if ((uint32)(result - 97) > 0x19)
                return result;
            result = (uint32)(result - 87);
        } else {
            result = (uint32)(value_2 - 48);
        }
        if ((uint32)result <= 9) {
            value_3 = i[2];
            if ((uint8)(i[2] - 48) > 9u) {
                value_4 = value_3 | 0x20;
                if ((uint32)(value_4 - 97) > 0x19) {
                LABEL_21:
                    strlen();
                    memmove();
                    *i = 48;
                    value_5 = *text_length_import;
                    result = (*text_length_import)++;
                    if (value_5 == AT(uint32, arg_1, 8)) {
                        if (*pointer_1 == 32) {
                            *text_length_import = value_5;
                            return memmove();
                        } else if (pointer_1[value_5] == 32) {
                            *text_length_import = value_5;
                            pointer_1[value_5] = 0;
                        }
                    }
                    return result;
                }
                result = (uint32)(value_4 - 87);
            } else {
                result = (uint32)(value_3 - 48);
            }
            if ((uint32)result < 0xA)
                return result;
            goto LABEL_21;
        }
    }
    return result;
}

// Reads an argument position followed by a dollar sign, wide.
char read_positional_index_wide(uint16 **pointer_1, int64 arg_1, uint64 *pointer_2) {
    uint16 value_1;
    uint32 value_2;
    char result;
    uint16 *pointer_3;

    value_1 = **pointer_1;
    value_2 = 0;
    if (value_1 < 0x30u)
        return value_2 & (value_1 == 36);
    pointer_3 = *pointer_1 + 1;
    do {
        if (value_1 > 0x39u || value_2 > 0x63) {
            LOW8(value_2) = value_2 != 0;
            return value_2 & (value_1 == 36);
        }
        value_2 = value_1 + 10 * value_2 - 48;
        value_1 = *pointer_3++;
    } while (value_1 > 0x2Fu);
    result = 0;
    if (value_2) {
        if (value_1 == 36) {
            *pointer_1 = pointer_3;
            *pointer_2 = arg_1 + 8LL * value_2 - 8;
            return 1;
        }
    }
    return result;
}

// Reads a width or precision given as digits or a star, wide. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 read_width_or_precision_wide(uint16 **pointer_1, int64 arg_1, uint32 **pointer_2) {
    uint16 value_1;
    int64 result;
    int value_2;
    uint16 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;

    pointer_3 = *pointer_1;
    value_1 = **pointer_1;
    if (value_1 == 42) {
        pointer_5 = 0;
        *pointer_1 = pointer_3 + 1;
        if (read_positional_index_wide(pointer_1, arg_1, &pointer_5)) {
            pointer_4 = pointer_5;
        } else {
            pointer_4 = *pointer_2;
            *pointer_2 += 2;
        }
        return *pointer_4;
    } else {
        result = 0;
        if ((uint16)(value_1 - 48) <= 9u) {
            LOW32(result) = 0;
            do {
                value_2 = result;
                result = (uint32)value_1 + 10 * (uint32)result - 48;
                if (value_2 >= 100000)
                    result = (uint32)value_2;
                value_1 = pointer_3[1];
                ++pointer_3;
            } while ((uint16)(value_1 - 48) < 0xAu);
            *pointer_1 = pointer_3;
        }
    }
    return result;
}

// Formats narrow text and writes it to a stream.
int64 print_formatted_to_stream(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 malloc_2, malloc_3, result;
    char write_bytes_to_stream_2, write_bytes_to_stream_3;
    uint64 value_1, utf16_to_utf8;
    uint8 malloc_4[512];
    uint8 *pointer_1;

    if (!arg_2 || !arg_3) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    pointer_1 = malloc_4;
    value_1 = 512;
    utf16_to_utf8 = 0;
    format_printf_narrow(&pointer_1, (uint8 *)arg_3, (double *)arg_4, arg_1);
    if (utf16_to_utf8 <= value_1) {
        write_bytes_to_stream_3 = write_bytes_to_stream(arg_2, malloc_4, utf16_to_utf8);
        result = 0xFFFFFFFFLL;
        if (!write_bytes_to_stream_3)
            return result;
        return (uint32)utf16_to_utf8;
    }
    malloc_2 = malloc_a8935(utf16_to_utf8);
    if (!malloc_2)
        return 0xFFFFFFFFLL;
    malloc_3 = malloc_2;
    pointer_1 = (uint8 *)malloc_2;
    value_1 = utf16_to_utf8;
    utf16_to_utf8 = 0;
    format_printf_narrow(&pointer_1, (uint8 *)arg_3, (double *)arg_4, arg_1);
    write_bytes_to_stream_2 = write_bytes_to_stream(arg_2, malloc_3, utf16_to_utf8);
    free_a8957(malloc_3);
    result = 0xFFFFFFFFLL;
    if (write_bytes_to_stream_2)
        return (uint32)utf16_to_utf8;
    return result;
}

// Writes bytes to a stream and marks it on error.
char write_bytes_to_stream(int64 arg_1, int64 malloc_2, int64 utf16_to_utf8) {
    char write_to_descriptor_2, result;
    int64 value_1;

    if (!arg_1) {
        set_errno_value(22);
        return 0;
    }
    if (AT(uint64, arg_1, 40))
        discard_stream_read_buffer(arg_1);
    write_to_descriptor_2 = write_to_descriptor(AT(uint32, arg_1, 28), malloc_2, utf16_to_utf8);
    result = 1;
    if (!write_to_descriptor_2) {
        value_1 = AT(uint64, arg_1, 40);
        if (value_1)
            AT(uint8, value_1, 51) = 1;
        return 0;
    }
    return result;
}

// Formats wide text and writes it to a stream.
int64 print_formatted_to_stream_wide(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 malloc_2, malloc_3, result;
    char text_to_stream, text_to_stream_2;
    uint64 value_1, value_2;
    uint8 buffer_1[1024];
    uint8 *pointer_1;

    if (!arg_2 || !arg_3) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    pointer_1 = buffer_1;
    value_1 = 512;
    value_2 = 0;
    format_printf_wide(&pointer_1, (uint16 *)arg_3, (double *)arg_4, arg_1);
    if (value_2 <= value_1) {
        text_to_stream_2 = write_wide_text_to_stream(arg_2, buffer_1, value_2);
        result = 0xFFFFFFFFLL;
        if (!text_to_stream_2)
            return result;
        return (uint32)value_2;
    }
    malloc_2 = malloc_a8935(2 * value_2);
    if (!malloc_2)
        return 0xFFFFFFFFLL;
    malloc_3 = malloc_2;
    pointer_1 = (uint8 *)malloc_2;
    value_1 = value_2;
    value_2 = 0;
    format_printf_wide(&pointer_1, (uint16 *)arg_3, (double *)arg_4, arg_1);
    text_to_stream = write_wide_text_to_stream(arg_2, malloc_3, value_2);
    free_a8957(malloc_3);
    result = 0xFFFFFFFFLL;
    if (text_to_stream)
        return (uint32)value_2;
    return result;
}

// Converts wide text to narrow and writes it to a stream.
int64 write_wide_text_to_stream(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 utf16_to_utf8, value_3;
    int64 utf16_to_utf8_2, malloc_2, malloc_3, value_5;
    uint32 value_1, value_2, value_4;
    uint8 malloc_4[512];

    utf16_to_utf8 = convert_utf16_to_utf8_a7116(arg_2, arg_3, malloc_4, 0x200u);
    utf16_to_utf8_2 = utf16_to_utf8;
    if (utf16_to_utf8 > 0x1FF) {
        value_5 = arg_1;
        value_3 = utf16_to_utf8 + 1;
        malloc_2 = malloc_a8935(utf16_to_utf8 + 1);
        if (malloc_2) {
            malloc_3 = malloc_2;
            convert_utf16_to_utf8_a7116(arg_2, arg_3, malloc_2, value_3);
            LOW8(value_4) = write_bytes_to_stream(value_5, malloc_3, utf16_to_utf8_2);
            value_2 = value_4;
            free_a8957(malloc_3);
        } else {
            return 0;
        }
    } else {
        LOW8(value_1) = write_bytes_to_stream(arg_1, malloc_4, utf16_to_utf8);
        return value_1;
    }
    return value_2;
}

// Reads a chunk of a stream and scans values by a narrow format.
int64 scan_formatted_from_stream(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 malloc_2, result, stream_position;
    uint64 value_1, value_2, i, bytes_2;
    uint32 scan_formatted_input_narrow_2;
    uint64 *bytes;
    uint64 buffer_1[6];

    if (!arg_2) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    if (!AT(uint64, arg_2, 40)) {
        read_bytes_from_stream(arg_2, 0, 0);
        return 0xFFFFFFFFLL;
    }
    stream_position = get_stream_position(arg_2);
    malloc_2 = malloc_a8935(12290);
    result = 0xFFFFFFFFLL;
    if (malloc_2) {
        value_1 = 4096;
        while (1) {
            bytes = (uint64 *)read_bytes_from_stream(arg_2, malloc_2, value_1);
            buffer_1[0] = 0;
            scan_formatted_input_narrow_2 = scan_formatted_input_narrow(arg_1, malloc_2, bytes, (uint8 *)arg_3, (double **)arg_4, buffer_1);
            value_2 = buffer_1[0];
            seek_stream(arg_2, stream_position, 0);
            if (bytes != (uint64 *)value_1 || value_2 + 64 <= (uint64)bytes)
                break;
            free_a8957(malloc_2);
            value_1 *= 4LL;
            malloc_2 = malloc_a8935(3 * value_1 + 2);
            if (!malloc_2)
                return 0xFFFFFFFFLL;
        }
        for (i = buffer_1[0]; buffer_1[0]; buffer_1[0] -= bytes_2) {
            if (i >= value_1)
                i = value_1;
            bytes_2 = read_bytes_from_stream(arg_2, malloc_2, i);
            if (!bytes_2)
                break;
            i = buffer_1[0] - bytes_2;
        }
        free_a8957(malloc_2);
        return scan_formatted_input_narrow_2;
    }
    return result;
}

// Reads bytes through the stream buffer, handling text mode.
uint64 read_bytes_from_stream(int64 arg_1, int64 malloc_2, uint64 arg_2) {
    int64 value_1, value_2, value_5, from_handle, value_7;
    int value_3, value_10;
    uint64 value_4, value_11;
    char value_6, value_8;
    uint32 value_9;
    char *text_1;
    int64 *pointer_1;

    if (!arg_1)
        return 0;
    value_1 = AT(uint64, arg_1, 40);
    if (!value_1) {
        value_4 = 0;
        if ((uint8 *)arg_1 != &c_runtime_data_1f7e40 || !c_runtime_byte_3e3089)
            return value_4;
        wait_without_console_input(0xFFFFFFFF);
        return 0;
    }
    value_2 = AT(int, arg_1, 28);
    value_3 = AT(uint32, value_1, 28);
    value_4 = 0;
    if (value_3 && arg_2) {
        value_4 = 0;
        do {
            value_5 = (uint32)(value_3 - 1);
            AT(uint32, value_1, 28) = value_5;
            *(uint8 *)(malloc_2 + value_4++) = *(uint8 *)(value_1 + value_5 + 32);
            value_3 = AT(uint32, value_1, 28);
        } while (value_3 && value_4 < arg_2);
    }
    if (value_4 < arg_2) {
        pointer_1 = &c_runtime_long_3e2880[2 * value_2];
        text_1 = (char *)(pointer_1 + 1);
        do {
            value_6 = *text_1;
            if (AT(uint32, value_1, 20) == AT(uint32, value_1, 24)) {
                if (!value_6 && !*((uint8 *)pointer_1 + 9) && arg_2 - value_4 >= 0x1000) {
                    from_handle = read_from_handle((char *)*pointer_1, malloc_2 + value_4, arg_2 - value_4);
                    if (from_handle <= 0) {
                        *(uint8 *)(value_1 + 51LL - (from_handle == 0)) = 1;
                        return value_4;
                    }
                    value_4 += from_handle;
                    continue;
                }
                if (!fill_stream_read_buffer(value_1, pointer_1)) {
                    AT(uint8, value_1, 50) = AT(uint8, value_1, 51) ^ 1;
                    return value_4;
                }
                value_6 = *text_1;
            }
            if (!value_6) {
                value_10 = AT(uint32, value_1, 20);
                value_11 = arg_2 - value_4;
                if (arg_2 - value_4 >= (uint32)(AT(uint32, value_1, 24) - value_10))
                    value_11 = (uint32)(AT(uint32, value_1, 24) - value_10);
                memcpy_import();
                value_4 += value_11;
                AT(uint32, value_1, 20) += value_11;
                continue;
            }
            value_7 = AT(uint32, value_1, 20);
            value_8 = *(uint8 *)(value_1 + value_7 + 52);
            if (value_8 == 26) {
                AT(uint8, value_1, 50) = 1;
                return value_4;
            }
            value_9 = value_7 + 1;
            AT(uint32, value_1, 20) = value_9;
            if (value_8 != 13)
                goto LABEL_25;
            if (value_9 == AT(uint32, value_1, 24)) {
                if (!fill_stream_read_buffer(value_1, pointer_1))
                    goto LABEL_25;
                value_9 = AT(uint32, value_1, 20);
            }
            if (*(uint8 *)(value_1 + value_9 + 52) != 10)
            LABEL_25:
                *(uint8 *)(malloc_2 + value_4++) = value_8;
        } while (value_4 < arg_2);
    }
    return value_4;
}

// Returns the logical file position of a stream.
int64 get_stream_position(int64 arg_1) {
    int64 value_1, set_handle_file_position_2, set_handle_file_position_3;
    uint64 value_2;
    uint32 *pointer_1;

    value_1 = -1;
    if (AT(uint64, arg_1, 40)) {
        set_handle_file_position_2 = set_handle_file_position((char *)c_runtime_long_3e2880[2 * AT(int, arg_1, 28)], 0, 1u);
        if (set_handle_file_position_2 >= 0) {
            set_handle_file_position_3 = set_handle_file_position_2;
            pointer_1 = *(uint32 **)(arg_1 + 40);
            if (BYTE1(c_runtime_long_3e2880[2 * AT(int, arg_1, 28) + 1]))
                value_2 = 2 * (convert_utf8_to_utf16_a81b7((int64)pointer_1 + pointer_1[5] + 52, pointer_1[6] - pointer_1[5], 0, 0) +
                               pointer_1[7]);
            else
                value_2 = pointer_1[6] - pointer_1[5] + (uint64)pointer_1[7];
            return set_handle_file_position_3 - value_2;
        }
    }
    return value_1;
}

// Moves a stream position and clears its end mark.
int64 seek_stream(int64 arg_1, int64 stream_position, uint32 arg_2) {
    if (arg_1 && AT(uint64, arg_1, 40)) {
        discard_stream_read_buffer(arg_1);
        if (set_handle_file_position((char *)c_runtime_long_3e2880[2 * AT(int, arg_1, 28)], stream_position, arg_2) >= 0) {
            *(uint8 *)(AT(uint64, arg_1, 40) + 50LL) = 0;
            return 0;
        }
    } else {
        set_errno_value(22);
    }
    return 0xFFFFFFFFLL;
}

// Reads a chunk of a stream and scans values by a wide format.
int64 scan_formatted_from_stream_wide(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, malloc_2, result, stream_position;
    uint64 value_2, bytes, bytes_2;
    uint32 scan_formatted_input_wide_2;
    char *utf8_to_utf16;
    char *utf16_to_utf8;
    char *i;
    char *utf16_to_utf8_2;

    if (!arg_2) {
        set_errno_value(22);
        return 0xFFFFFFFFLL;
    }
    value_1 = arg_2;
    if (!AT(uint64, arg_2, 40)) {
        read_bytes_from_stream(arg_2, 0, 0);
        return 0xFFFFFFFFLL;
    }
    stream_position = get_stream_position(arg_2);
    malloc_2 = malloc_a8935(12290);
    result = 0xFFFFFFFFLL;
    if (malloc_2) {
        value_2 = 4096;
        while (1) {
            bytes_2 = read_bytes_from_stream(value_1, malloc_2, value_2);
            utf16_to_utf8_2 = 0;
            utf8_to_utf16 = (char *)convert_utf8_to_utf16_a81b7(malloc_2, bytes_2, malloc_2 + value_2, value_2 | 1);
            scan_formatted_input_wide_2 =
                scan_formatted_input_wide(arg_1, malloc_2 + value_2, utf8_to_utf16, (int16 *)arg_3, (uint32 *)arg_4, &utf16_to_utf8_2);
            utf16_to_utf8 = utf16_to_utf8_2;
            value_1 = arg_2;
            utf16_to_utf8_2 = (char *)convert_utf16_to_utf8_a7116(malloc_2 + value_2, utf16_to_utf8_2, 0, 0);
            seek_stream(arg_2, stream_position, 0);
            if (bytes_2 != value_2 || utf16_to_utf8 + 64 <= utf8_to_utf16)
                break;
            free_a8957(malloc_2);
            value_2 *= 4LL;
            malloc_2 = malloc_a8935(3 * value_2 + 2);
            if (!malloc_2)
                return 0xFFFFFFFFLL;
        }
        for (i = utf16_to_utf8_2; utf16_to_utf8_2; utf16_to_utf8_2 -= bytes) {
            if ((uint64)i >= value_2)
                i = (char *)value_2;
            bytes = read_bytes_from_stream(arg_2, malloc_2, i);
            if (!bytes)
                break;
            i = &utf16_to_utf8_2[-bytes];
        }
        free_a8957(malloc_2);
        return scan_formatted_input_wide_2;
    }
    return result;
}

// Returns one of the three standard streams.
char *__acrt_iob_func(uint32 arg_1) {
    char *result;

    result = 0;
    if (arg_1 < 3)
        return (char *)&c_runtime_data_1f7e40 + 48 * arg_1;
    return result;
}

// Returns the table of stream functions.
char ***get_stream_export_table(void) {
    return &c_runtime_pointer_1f7ed0;
}

// Moves the file position of a handle and returns it.
int64 set_handle_file_position(char *text_1, int64 stream_position, uint32 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, int64, char *, int64 *, uint64);
    int64 buffer_1[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3088 == 1) {
        value_1 = (uint32 (*)(char *, int64, int64, char *, int64 *, uint64))c_runtime_long_3e3080;
    } else {
        text_1 = aSetfilepointer;
        value_1 = (uint32 (*)(char *, int64, int64, char *, int64 *, uint64))find_builtin_windows_function(aSetfilepointer);
        c_runtime_long_3e3080 = (int64)value_1;
        c_runtime_byte_3e3088 = 1;
    }
    if (value_1(text_1, stream_position, stream_position, text_2, buffer_1, arg_1))
        return buffer_1[0];
    else
        return (int)set_errno_from_last_error();
}

// Seeks back to the logical position and empties the read buffer.
int64 discard_stream_read_buffer(int64 arg_1) {
    int64 value_1, result, stream_position;
    char *text_1;

    value_1 = AT(uint64, arg_1, 40);
    result = AT(uint32, value_1, 24);
    if (AT(uint64, value_1, 24) != AT(uint32, value_1, 20)) {
        text_1 = (char *)c_runtime_long_3e2880[2 * AT(int, arg_1, 28)];
        stream_position = get_stream_position(arg_1);
        result = set_handle_file_position(text_1, stream_position, 0);
    }
    AT(uint32, value_1, 28) = 0;
    AT(uint64, value_1, 20) = 0;
    AT(uint16, value_1, 48) = 0;
    return result;
}

// Reads from a file handle and returns count or error.
int64 read_from_handle(char *text_1, int64 arg_1, uint64 arg_2) {
    uint64 value_2;
    char *text_2;
    uint32 (*value_1)(char *, int64, int64, char *, uint64);

    text_2 = text_1;
    if (c_runtime_byte_3e3098 == 1) {
        value_1 = (uint32 (*)(char *, int64, int64, char *, uint64))c_runtime_long_3e3090;
    } else {
        text_1 = aReadfile;
        value_1 = (uint32 (*)(char *, int64, int64, char *, uint64))find_builtin_windows_function(aReadfile);
        c_runtime_long_3e3090 = (int64)value_1;
        c_runtime_byte_3e3098 = 1;
    }
    value_2 = 0x7FFFFFFF;
    if (arg_2 < 0x7FFFFFFF)
        value_2 = arg_2;
    if (value_1(text_1, arg_1, arg_1, text_2, value_2))
        return 0;
    else
        return (int)set_errno_from_last_error();
}

// Refills the read buffer of a stream and notes errors.
bool fill_stream_read_buffer(int64 arg_1, int64 *pointer_1) {
    uint64 value_1, from_handle, value_2, value_3;
    int64 from_handle_2;
    int from_handle_3;
    char *text_1;
    uint8 *pointer_2;
    uint8 buffer_1[2080];

    text_1 = (char *)*pointer_1;
    if (*((uint8 *)pointer_1 + 9)) {
        pointer_2 = buffer_1;
        value_1 = 2048;
    } else {
        pointer_2 = (uint8 *)(arg_1 + 52);
        value_1 = 4096;
    }
    from_handle = read_from_handle(text_1, pointer_2, value_1);
    from_handle_2 = from_handle;
    if ((int64)from_handle >= 2 && *((uint8 *)pointer_1 + 9)) {
        value_2 = 1;
        if (from_handle >= 4) {
            value_3 = from_handle >> 1;
            if ((*(uint16 *)&buffer_1[2 * (from_handle >> 1) - 2] & 0xFC00) == 0xD800) {
                --value_3;
                set_handle_file_position((char *)*pointer_1, -2, 1u);
            }
            value_2 = value_3;
        }
        from_handle_2 = convert_utf16_to_utf8_a7116(buffer_1, value_2, arg_1 + 52, 0x1000u);
    }
    AT(uint32, arg_1, 20) = 0;
    from_handle_3 = 0;
    if (from_handle_2 > 0)
        from_handle_3 = from_handle_2;
    AT(uint32, arg_1, 24) = from_handle_3;
    if (from_handle_2 < 0)
        AT(uint8, arg_1, 51) = 1;
    return from_handle_2 > 0;
}

// Writes data to a file descriptor, handling console and text mode.
int64 write_to_descriptor(int64 text, int64 malloc_2, uint64 strlen_2) {
    int value_1;
    uint64 value_2, value_5, value_6, value_7, value_9, value_10, value_11, value_12;
    int64 value_3, value_4;
    uint32 decode_utf8_character_2;
    char value_8;
    char *text_1;
    int64 *pointer_1;
    uint32 buffer_1[132];
    char **pointer_2;

    if ((uint32)text > 2) {
        if ((uint32)text > 0x7F || (value_3 = (uint32)text, (text_1 = (char *)c_runtime_long_3e2880[2 * (uint32)text]) == 0)) {
            set_errno_value(9);
            LOW32(value_2) = 0;
            goto LABEL_37;
        }
    } else {
        value_3 = (uint32)text;
        text_1 = (char *)c_runtime_long_3e2880[2 * (uint32)text];
        if (!text_1) {
            LOW8(value_2) = 1;
            if ((uint32)text)
                write_console_bytes((char *)text, malloc_2, strlen_2);
            goto LABEL_37;
        }
    }
    value_4 = 2 * value_3;
    pointer_2 = (char **)&c_runtime_long_3e2880[value_4];
    if (BYTE1(c_runtime_long_3e2880[value_4 + 1])) {
        value_12 = 0;
        pointer_1 = &c_runtime_long_3e2880[value_4 + 1];
        while (1) {
            LOW8(value_2) = value_12 >= strlen_2;
            if (value_12 >= strlen_2)
                goto LABEL_37;
            value_11 = value_2;
            value_5 = 0;
            do {
                decode_utf8_character_2 = decode_utf8_character(malloc_2, strlen_2, (int64 *)&value_12);
                if (decode_utf8_character_2 != 10) {
                    if (decode_utf8_character_2 >= (uint32)0x10000LL) {
                        *((uint16 *)buffer_1 + value_5++) = ((decode_utf8_character_2 + 67043328) >> 10) - 10240;
                        LOW16(decode_utf8_character_2) = decode_utf8_character_2 & 0x3FF | 0xDC00;
                    }
                    goto LABEL_17;
                }
                if (!*(uint8 *)pointer_1) {
                    LOW16(decode_utf8_character_2) = 10;
                LABEL_17:
                    *((uint16 *)buffer_1 + value_5++) = decode_utf8_character_2;
                    continue;
                }
                *(uint32 *)((char *)buffer_1 + 2 * value_5) = 655373;
                value_5 += 2LL;
            } while (value_12 < strlen_2 && value_5 < 0x100);
            value_2 = 2 * value_5;
            if (!(uint8)write_to_handle(*pointer_2, buffer_1, value_2)) {
                LOW32(value_2) = value_11;
                goto LABEL_37;
            }
        }
    }
    if (!LOW8(c_runtime_long_3e2880[value_4 + 1]))
        return write_to_handle(text_1, malloc_2, strlen_2);
    if (strlen_2) {
        value_6 = 1;
        value_1 = 0;
        value_7 = 0;
        do {
            value_8 = *(uint8 *)(malloc_2 + value_6 - 1);
            if (value_8 == 10)
                *((uint8 *)buffer_1 + value_7++) = 13;
            value_9 = value_7 + 1;
            *((uint8 *)buffer_1 + value_7) = value_8;
            if (value_6 >= strlen_2 || value_7 + 3 >= 0x201) {
                if (!(uint8)write_to_handle(*pointer_2, buffer_1, value_9))
                    break;
                value_9 = 0;
            }
            LOW8(value_1) = value_6 >= strlen_2;
            value_10 = value_6 - strlen_2 + 1;
            ++value_6;
            value_7 = value_9;
        } while (value_10 != 1);
    } else {
        LOW8(value_1) = 1;
    }
    LOW32(value_2) = value_1;
LABEL_37:
    LOW8(value_2) = value_2 & 1;
    return (uint32)value_2;
}

// Writes a block to a file handle and reports success.
int64 write_to_handle(char *text_1, int64 arg_1, uint64 arg_2) {
    int64 value_1;
    char *text_2;
    uint8 buffer_1[28];

    value_1 = arg_1;
    text_2 = text_1;
    if (!c_runtime_byte_3e30a8) {
        text_1 = aWritefile;
        c_runtime_long_3e30a0 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aWritefile);
        c_runtime_byte_3e30a8 = 1;
    }
    LOW8(arg_1) = 1;
    if (arg_2 && (arg_2 > 0x7FFFFFFF || !(uint32)c_runtime_long_3e30a0(text_1, arg_1, value_1, text_2, (uint32)arg_2, buffer_1))) {
        set_errno_from_last_error();
        LOW32(arg_1) = 0;
    }
    return (uint32)arg_1;
}

// Reads a wide character from standard input.
int64 PC_CALL getwchar() {
    return fgetwc(&c_runtime_data_1f7e40);
}

// Writes a wide character to standard output.
int64 PC_CALL putwchar(int64 arg_1) {
    int64 result;

    LOW16(result) = fputwc(arg_1, &c_runtime_data_1f7e70);
    return result;
}

// Reads a wide character from a stream.
int64 PC_CALL getwc(int64 arg_1) {
    return fgetwc(arg_1);
}

// Returns characters that scanning did not use to the stream.
void PC_CALL push_back_unscanned_text(int64 arg_1, int64 arg_2) {
    int16 value_1, value_5, value_6;
    int64 value_2;
    int value_3, ungetc_2;
    uint64 value_4, utf16_to_utf8, utf16_to_utf8_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    uint8 malloc_2[5];

    if (arg_2) {
        value_1 = arg_1;
        value_2 = AT(uint64, arg_2, 40);
        if (value_2) {
            value_3 = value_1 & 0xFC00;
            if (value_3 == 56320) {
                AT(uint16, value_2, 48) = value_1;
            } else {
                value_5 = value_1;
                value_6 = AT(uint16, value_2, 48);
                value_4 = 1;
                if ((uint16)value_3 == 55296)
                    value_4 = 2LL - (value_6 == 0);
                AT(uint16, value_2, 48) = 0;
                utf16_to_utf8 = convert_utf16_to_utf8_a7116(&value_5, value_4, malloc_2, 5u);
                utf16_to_utf8_2 = utf16_to_utf8;
                do {
                    if (utf16_to_utf8_2-- == 0)
                        break;
                    ungetc_2 = ungetc((uint8)malloc_2[utf16_to_utf8 - 1], arg_2);
                    utf16_to_utf8 = utf16_to_utf8_2;
                } while (ungetc_2 >= 0);
            }
        }
    }
}

// Writes a wide character to a stream.
int64 PC_CALL putwc(int64 arg_1, int64 arg_2) {
    int64 result;

    LOW16(result) = fputwc(arg_1, arg_2);
    return result;
}

// Opens a narrow path with a mode as a stream.
char *open_stream_narrow(int64 arg_1, int64 arg_2) {
    uint64 strlen_2;
    int console_stream_number;
    uint32 value_1;
    char *result;
    uint16 malloc_2[520];
    uint8 buffer_1[32];
    uint32 buffer_2[3];

    malloc_2[0] = 0;
    if (arg_1) {
        strlen_2 = -1;
        while (*(uint8 *)(arg_1 + strlen_2++ + 1) != 0)
            ;
        convert_utf8_to_utf16_a81b7(arg_1, strlen_2, malloc_2, 0x208u);
    }
    copy_open_mode_narrow(buffer_1, arg_2);
    console_stream_number = get_console_stream_number(malloc_2);
    if (console_stream_number >= 0)
        return (char *)&c_runtime_data_1f7e40 + 48 * (uint32)console_stream_number;
    if (open_descriptor_with_mode(malloc_2, buffer_1, (int *)buffer_2)) {
        value_1 = buffer_2[0];
        result = (char *)create_stream_for_descriptor(buffer_2[0]);
        if (result)
            return result;
        close_descriptor((char *)value_1);
    }
    return 0;
}

extern _UNKNOWN inside_e9bfb;

// Clears and copies a narrow open mode string. Careful: it goes on inside of another function, and this C does
// not show what it hands over; the ELF uses the exact code.
int64 copy_open_mode_narrow(uint8 *pointer_1, int64 arg_1) {
    *pointer_1 = 0;
    if (!arg_1)
        continue_at(inside_e9bfb);
    return convert_narrow_open_mode(pointer_1, arg_1);
}

// Converts the open mode to wide and skips leading spaces.
int64 convert_narrow_open_mode(uint8 *malloc_2, int64 environment_value) {
    uint64 strlen_2;
    int64 result;

    strlen_2 = -1;
    while (*(uint8 *)(environment_value + strlen_2++ + 1) != 0)
        ;
    for (result = copy_utf8_text_bounded(environment_value, strlen_2, malloc_2, 0x20u); *malloc_2 == 32; result = memmove())
        ;
    return result;
}

// Maps CONIN$, CONOUT$, CONERR$ and NUL names to standard stream numbers.
int64 get_console_stream_number(int64 malloc_2) {
    uint32 value_1;

    value_1 = 0;
    if (!equals_name_ignoring_case(malloc_2, aConin) && !equals_name_ignoring_case(malloc_2, aNul)) {
        value_1 = 1;
        if (!equals_name_ignoring_case(malloc_2, aConout))
            return equals_name_ignoring_case(malloc_2, aConerr) ? 2 : -1;
    }
    return value_1;
}

// Parses the open mode and encoding and opens the file descriptor.
char open_descriptor_with_mode(int64 malloc_2, int64 arg_1, int *pointer_1) {
    int64 import_thunk_libc_1b8_2;

    count_leading_delimiter_chars((char *)arg_1, text_15d5d4);
    strncpy();
    import_thunk_libc_1b8_2 = import_thunk_libc_1b8();
    strchr();
    strchr();
    if (!strchr() && !import_thunk_libc_1b8_2)
        strchr();
    set_errno_value(22);
    return 0;
}

// Allocates a stream and its buffer for a descriptor.
uint128 *create_stream_for_descriptor(int arg_1) {
    int64 malloc_3, malloc_4;
    uint128 *malloc_2;

    malloc_2 = (uint128 *)malloc_a8935(48);
    if (!malloc_2)
        return 0;
    malloc_3 = (int64)malloc_2;
    malloc_2[2] = 0;
    malloc_2[1] = 0;
    *malloc_2 = 0;
    malloc_4 = malloc_a8935(4152);
    if (!malloc_4) {
        free_a8957(malloc_3);
        return 0;
    }
    AT(uint128, malloc_4, 32) = 0;
    AT(uint128, malloc_4, 16) = 0;
    AT(uint32, malloc_4, 48) = 0;
    AT(uint64, malloc_4, 8) = malloc_3;
    *(uint64 *)malloc_4 = c_runtime_long_3e30d0;
    c_runtime_long_3e30d0 = malloc_4;
    AT(uint32, malloc_3, 28) = arg_1;
    AT(uint64, malloc_3, 40) = malloc_4;
    return (uint128 *)malloc_3;
}

// Closes a file descriptor and frees its table slot.
int64 close_descriptor(char *text_1) {
    int64 value_1, value_2, value_3;
    int64 *pointer_1;
    int64 *pointer_2;
    void (*value_4)(char *, int64, int64 *, int64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if ((uint32)text_1 <= 2) {
        value_2 = (uint32)text_1;
        pointer_1 = c_runtime_long_3e2880;
        value_3 = c_runtime_long_3e2880[2 * (uint32)text_1];
        if (!value_3)
            return (uint32)((uint32)text_1 < 3) - 1;
    } else if ((uint32)text_1 > 0x7F ||
               (value_2 = (uint32)text_1, pointer_1 = c_runtime_long_3e2880, (value_3 = c_runtime_long_3e2880[2 * (uint32)text_1]) == 0)) {
        set_errno_value(9);
        return (uint32)((uint32)text_1 < 3) - 1;
    }
    pointer_2 = &c_runtime_long_3e2880[2 * value_2];
    if (c_runtime_byte_3e30c8 == 1) {
        value_4 = (void (*)(char *, int64, int64 *, int64))c_runtime_long_3e30c0;
    } else {
        text_1 = aClosehandle;
        value_4 = (void (*)(char *, int64, int64 *, int64))find_builtin_windows_function(aClosehandle);
        c_runtime_long_3e30c0 = (int64)value_4;
        c_runtime_byte_3e30c8 = 1;
    }
    value_4(text_1, value_1, pointer_1, value_3);
    *pointer_2 = 0;
    *((uint16 *)pointer_2 + 4) = 0;
    return 0;
}

// Creates or opens a file and returns zero on failure.
int64 open_file_handle(char *malloc_2, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    char *malloc_3;
    int64 (*value_1)(char *, int64, uint64, char *, int64, uint64);

    malloc_3 = malloc_2;
    if (c_runtime_byte_3e30b8 == 1) {
        value_1 = (int64 (*)(char *, int64, uint64, char *, int64, uint64))c_runtime_long_3e30b0;
    } else {
        malloc_2 = aCreatefilew_0;
        value_1 = (int64 (*)(char *, int64, uint64, char *, int64, uint64))find_builtin_windows_function(aCreatefilew_0);
        c_runtime_long_3e30b0 = (int64)value_1;
        c_runtime_byte_3e30b8 = 1;
    }
    result = value_1(malloc_2, arg_1, (uint32)arg_1, malloc_3, 3, 0);
    if (result == -1) {
        set_errno_from_last_error();
        return 0;
    }
    return result;
}

// Stores a handle in a free descriptor slot.
int64 assign_descriptor_to_handle(int64 file_handle, int64 arg_1) {
    int64 result, value_1;

    result = 3;
    value_1 = 0;
    while (c_runtime_long_3e2880[value_1 + 6]) {
        result = (uint32)(result + 1);
        value_1 += 2;
        if (value_1 == 250)
            return report_descriptor_table_full();
    }
    c_runtime_long_3e2880[value_1 + 6] = file_handle;
    LOW8(c_runtime_long_3e2880[value_1 + 7]) = arg_1;
    BYTE1(c_runtime_long_3e2880[value_1 + 7]) = 0;
    return result;
}

// Returns minus one when no descriptor slot is free.
int64 report_descriptor_table_full(void) {
    set_errno_value(24);
    return 0xFFFFFFFFLL;
}

// Opens a wide path with a mode as a stream.
char *open_stream_wide(int64 arg_1, int64 arg_2) {
    int64 value_1;
    int console_stream_number;
    uint32 value_2;
    char *result;
    uint16 malloc_2[520];
    uint8 buffer_1[32];
    uint32 buffer_2[3];

    malloc_2[0] = 0;
    if (arg_1) {
        value_1 = -1;
        while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
            ;
        ((void (*)(int64, int64, uint16 *, int64))inside_a80b3)(arg_1, value_1, malloc_2, 520);
    }
    copy_open_mode_wide(buffer_1, arg_2);
    console_stream_number = get_console_stream_number(malloc_2);
    if (console_stream_number >= 0)
        return (char *)&c_runtime_data_1f7e40 + 48 * (uint32)console_stream_number;
    if (open_descriptor_with_mode(malloc_2, buffer_1, (int *)buffer_2)) {
        value_2 = buffer_2[0];
        result = (char *)create_stream_for_descriptor(buffer_2[0]);
        if (result)
            return result;
        close_descriptor((char *)value_2);
    }
    return 0;
}

extern _UNKNOWN inside_ea348;

// Clears and copies a wide open mode string. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 copy_open_mode_wide(uint8 *pointer_1, int64 arg_1) {
    *pointer_1 = 0;
    if (!arg_1)
        continue_at(inside_ea348);
    return convert_wide_open_mode(pointer_1, arg_1);
}

// Converts the wide mode and skips leading spaces.
int64 convert_wide_open_mode(uint8 *malloc_2, int64 arg_1) {
    uint64 value_1;
    int64 result;

    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    for (result = convert_utf16_to_utf8_a7116(arg_1, value_1, malloc_2, 0x20u); *malloc_2 == 32; result = memmove())
        ;
    return result;
}

// Forwards to the narrow stream opener.
int64 fopen(int64 arg_1, int64 arg_2) {
    return (int64)open_stream_narrow(arg_1, arg_2);
}

// Forwards to the wide stream opener.
int64 _wfopen(int64 arg_1, int64 arg_2) {
    return (int64)open_stream_wide(arg_1, arg_2);
}

// Checks the arguments of a narrow checked open.
int64 fopen_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 && arg_2 && arg_3)
        return store_opened_stream_narrow((int64 *)arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Opens a narrow path, stores the stream and returns the error.
int64 store_opened_stream_narrow(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result;
    char *stream_narrow;

    stream_narrow = open_stream_narrow(arg_1, arg_2);
    *pointer_1 = (int64)stream_narrow;
    result = 0;
    if (!stream_narrow)
        return *(uint32 *)_errno();
    return result;
}

// Checks the arguments of a wide checked open.
int64 _wfopen_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (arg_1 && arg_2 && arg_3)
        return store_opened_stream_wide((int64 *)arg_1, arg_2, arg_3);
    else
        return set_errno_value(22);
}

// Opens a wide path, stores the stream and returns the error.
int64 store_opened_stream_wide(int64 *pointer_1, int64 arg_1, int64 arg_2) {
    int64 result;
    char *stream_wide;

    stream_wide = open_stream_wide(arg_1, arg_2);
    *pointer_1 = (int64)stream_wide;
    result = 0;
    if (!stream_wide)
        return *(uint32 *)_errno();
    return result;
}

// Closes a stream and reopens it on a narrow path.
uint64 freopen(int64 arg_1, int64 arg_2, uint64 arg_3) {
    uint64 strlen_2;
    int console_stream_number, value_1, value_2;
    bool equals_name_ignoring_case_2;
    int64 malloc_2;
    uint16 malloc_3[520];
    uint8 buffer_1[32];
    int buffer_2[11];

    malloc_3[0] = 0;
    if (arg_1) {
        strlen_2 = -1;
        while (*(uint8 *)(arg_1 + strlen_2++ + 1) != 0)
            ;
        convert_utf8_to_utf16_a81b7(arg_1, strlen_2, malloc_3, 0x208u);
    }
    if (!arg_3) {
        set_errno_value(22);
        return 0;
    }
    close_stream_if_open(arg_3);
    console_stream_number = get_console_stream_number(malloc_3);
    if (arg_3 >= (uint64)&c_runtime_data_1f7e40 && arg_3 < (uint64)&c_runtime_pointer_1f7ed0) {
        equals_name_ignoring_case_2 = equals_name_ignoring_case(malloc_3, aNul);
        value_1 = 0;
        if (!equals_name_ignoring_case_2)
            value_1 = -1431655765 * ((arg_3 - (uint64)&c_runtime_data_1f7e40) >> 4);
        AT(uint32, arg_3, 28) = value_1;
    }
    if ((uint8 *)arg_3 == &c_runtime_data_1f7e40)
        c_runtime_byte_3e3089 = equals_name_ignoring_case(malloc_3, aConin);
    if (console_stream_number < 0) {
        copy_open_mode_narrow(buffer_1, arg_2);
        if (open_descriptor_with_mode(malloc_3, buffer_1, buffer_2)) {
            value_2 = buffer_2[0];
            malloc_2 = malloc_a8935(4152);
            if (malloc_2) {
                AT(uint128, malloc_2, 32) = 0;
                AT(uint128, malloc_2, 16) = 0;
                AT(uint32, malloc_2, 48) = 0;
                AT(uint64, malloc_2, 8) = arg_3;
                *(uint64 *)malloc_2 = c_runtime_long_3e30d0;
                c_runtime_long_3e30d0 = malloc_2;
                AT(uint32, arg_3, 28) = value_2;
                AT(uint64, arg_3, 40) = malloc_2;
                return arg_3;
            }
        }
        return 0;
    }
    return arg_3;
}

extern _UNKNOWN inside_ea59a;

// Closes the stream when it has a buffer. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
int64 close_stream_if_open(int64 arg_1) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!AT(uint64, arg_1, 40))
        continue_at(inside_ea59a);
    return close_stream(arg_1, value_1);
}

// Closes the descriptor and frees the stream buffer.
int64 close_stream(int64 arg_1, int64 arg_2) {
    int64 result;
    int64 *pointer_1;
    int64 *pointer_2;

    discard_stream_read_buffer(arg_1);
    close_descriptor((char *)AT(uint32, arg_1, 28));
    pointer_1 = &c_runtime_long_3e30d0;
    while (1) {
        pointer_2 = pointer_1;
        pointer_1 = (int64 *)*pointer_1;
        if (!pointer_1)
            break;
        if (pointer_1 == *(int64 **)(arg_1 + 40)) {
            *pointer_2 = *pointer_1;
            break;
        }
    }
    result = free_a8957(AT(uint64, arg_1, 40));
    AT(uint64, arg_1, 40) = 0;
    return result;
}

// Closes a stream and reopens it on a wide path.
uint64 _wfreopen(int64 arg_1, int64 arg_2, uint64 arg_3) {
    int64 value_1, malloc_2;
    int console_stream_number, value_2, value_3;
    bool equals_name_ignoring_case_2;
    uint16 malloc_3[520];
    uint8 buffer_1[32];
    int buffer_2[11];

    malloc_3[0] = 0;
    if (arg_1) {
        value_1 = -1;
        while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
            ;
        ((void (*)(int64, int64, uint16 *, int64))inside_a80b3)(arg_1, value_1, malloc_3, 520);
    }
    if (!arg_3) {
        set_errno_value(22);
        return 0;
    }
    close_stream_if_open(arg_3);
    console_stream_number = get_console_stream_number(malloc_3);
    if (arg_3 >= (uint64)&c_runtime_data_1f7e40 && arg_3 < (uint64)&c_runtime_pointer_1f7ed0) {
        equals_name_ignoring_case_2 = equals_name_ignoring_case(malloc_3, aNul);
        value_2 = 0;
        if (!equals_name_ignoring_case_2)
            value_2 = -1431655765 * ((arg_3 - (uint64)&c_runtime_data_1f7e40) >> 4);
        AT(uint32, arg_3, 28) = value_2;
    }
    if ((uint8 *)arg_3 == &c_runtime_data_1f7e40)
        c_runtime_byte_3e3089 = equals_name_ignoring_case(malloc_3, aConin);
    if (console_stream_number < 0) {
        copy_open_mode_wide(buffer_1, arg_2);
        if (open_descriptor_with_mode(malloc_3, buffer_1, buffer_2)) {
            value_3 = buffer_2[0];
            malloc_2 = malloc_a8935(4152);
            if (malloc_2) {
                AT(uint128, malloc_2, 32) = 0;
                AT(uint128, malloc_2, 16) = 0;
                AT(uint32, malloc_2, 48) = 0;
                AT(uint64, malloc_2, 8) = arg_3;
                *(uint64 *)malloc_2 = c_runtime_long_3e30d0;
                c_runtime_long_3e30d0 = malloc_2;
                AT(uint32, arg_3, 28) = value_3;
                AT(uint64, arg_3, 40) = malloc_2;
                return arg_3;
            }
        }
        return 0;
    }
    return arg_3;
}

// Checks the output pointer of a narrow checked reopen.
int64 freopen_s(int64 arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (arg_1)
        return store_reopened_stream_narrow((int64 *)arg_1, value_3, value_1, value_2);
    else
        return set_errno_value(22);
}

// Reopens, stores the stream and returns the error.
int64 store_reopened_stream_narrow(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 freopen_2;
    int64 result;

    freopen_2 = freopen(arg_1, arg_2, arg_3);
    *pointer_1 = freopen_2;
    result = 0;
    if (!freopen_2)
        return *(uint32 *)_errno();
    return result;
}

// Checks the output pointer of a wide checked reopen.
int64 _wfreopen_s(int64 arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = 0;
    if (arg_1)
        return store_reopened_stream_wide((int64 *)arg_1, value_3, value_1, value_2);
    else
        return set_errno_value(22);
}

// Reopens with a wide path and returns the error.
int64 store_reopened_stream_wide(int64 *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1;
    int64 result;

    value_1 = _wfreopen(arg_1, arg_2, arg_3);
    *pointer_1 = value_1;
    result = 0;
    if (!value_1)
        return *(uint32 *)_errno();
    return result;
}

// Makes a stream for a descriptor with a narrow mode.
char *_fdopen(uint32 arg_1, int64 arg_2) {
    int64 value_1;
    uint8 buffer_1[64];

    if (arg_1 <= 2)
        return (char *)&c_runtime_data_1f7e40 + 48 * arg_1;
    if (arg_1 <= 0x7F && (value_1 = 2LL * arg_1, c_runtime_long_3e2880[value_1])) {
        copy_open_mode_narrow(buffer_1, arg_2);
        if (strchr())
            LOW8(c_runtime_long_3e2880[value_1 + 1]) = 0;
        return (char *)create_stream_for_descriptor(arg_1);
    } else {
        set_errno_value(9);
        return 0;
    }
}

// Makes a stream for a descriptor with a wide mode.
char *_wfdopen(uint32 arg_1, int64 arg_2) {
    int64 value_1;
    uint8 buffer_1[64];

    if (arg_1 <= 2)
        return (char *)&c_runtime_data_1f7e40 + 48 * arg_1;
    if (arg_1 <= 0x7F && (value_1 = 2LL * arg_1, c_runtime_long_3e2880[value_1])) {
        copy_open_mode_wide(buffer_1, arg_2);
        if (strchr())
            LOW8(c_runtime_long_3e2880[value_1 + 1]) = 0;
        return (char *)create_stream_for_descriptor(arg_1);
    } else {
        set_errno_value(9);
        return 0;
    }
}

// Closes a stream and frees it unless it is a standard one.
int64 fclose(uint64 malloc_2) {
    uint32 value_1;

    if (malloc_2) {
        close_stream_if_open(malloc_2);
        value_1 = 0;
        if (malloc_2 < (uint64)&c_runtime_data_1f7e40 || malloc_2 >= (uint64)&c_runtime_pointer_1f7ed0)
            free_a8957(malloc_2);
    } else {
        set_errno_value(22);
        return (uint32)-1;
    }
    return value_1;
}

// Closes all non standard streams and counts them.
int64 _fcloseall(void) {
    uint32 value_1;
    uint64 value_2;
    int64 savedregs;
    uint64 *pointer_1;
    uint64 *pointer_2;

    savedregs = (int64)&savedregs;
    pointer_1 = (uint64 *)c_runtime_long_3e30d0;
    if (c_runtime_long_3e30d0) {
        value_1 = 0;
        do {
            pointer_2 = pointer_1;
            pointer_1 = (uint64 *)*pointer_1;
            value_2 = pointer_2[1];
            if (value_2 < (uint64)&c_runtime_data_1f7e40 || value_2 >= (uint64)&c_runtime_pointer_1f7ed0) {
                fclose(value_2);
                ++value_1;
            }
        } while (pointer_1);
    } else {
        return 0;
    }
    return value_1;
}

// Reads items from a stream.
uint64 fread(int64 malloc_2, uint64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 result;

    result = 0;
    if (arg_1) {
        if (arg_2)
            return read_bytes_from_stream(arg_3, malloc_2, arg_1 * arg_2) / arg_1;
    }
    return result;
}

extern _UNKNOWN inside_ea9b1;

// Checks the item count and forwards the checked read. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 fread_s(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1;
    int64 value_2;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_3)
        continue_at(inside_ea9b1);
    return read_items_with_limit(arg_1, arg_2, arg_3, value_1, value_2);
}

// Reads items only if they fit in the buffer.
uint64 read_items_with_limit(int64 malloc_2, uint64 arg_1, uint64 arg_2, uint64 arg_3, int64 arg_4) {
    if (arg_1 / arg_2 >= arg_3) {
        if (arg_3)
            return read_bytes_from_stream(arg_4, malloc_2, arg_2 * arg_3) / arg_2;
    } else {
        set_errno_value(34);
    }
    return 0;
}

// Writes items to a stream.
int64 fwrite(int64 malloc_2, int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;
    char write_bytes_to_stream_2;

    result = 0;
    if (arg_1 && arg_2) {
        write_bytes_to_stream_2 = write_bytes_to_stream(arg_3, malloc_2, arg_2 * arg_1);
        result = 0;
        if (write_bytes_to_stream_2)
            return arg_2;
    }
    return result;
}

// Reads one byte from a stream. Careful: this C does not know where the original gets rax from; the ELF uses the
// exact code.
int64 fgetc(int64 arg_1) {
    int64 value_1;
    uint64 bytes;
    uint8 malloc_2[9];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    malloc_2[0] = HIGH8(value_1);
    bytes = read_bytes_from_stream(arg_1, malloc_2, 1u);
    return malloc_2[0] | (uint32) - (bytes == 0);
}

// Pushes one character back onto a stream.
int64 ungetc(int arg_1, int64 arg_2) {
    int64 result, value_1, value_2, value_4;
    int value_3;

    result = 0xFFFFFFFFLL;
    if (arg_1 >= 0) {
        if (arg_2) {
            value_1 = AT(uint64, arg_2, 40);
            if (value_1) {
                value_2 = AT(uint32, value_1, 28);
                if (value_2 != 16) {
                    if (!(uint32)value_2 && (value_3 = AT(uint32, value_1, 20)) != 0 &&
                        (value_4 = (uint32)(value_3 - 1), (char)arg_1 == *(char *)(value_1 + value_4 + 52))) {
                        if (arg_1 == 10 && value_3 != 1) {
                            if (LOW8(c_runtime_long_3e2880[2 * AT(int, arg_2, 28) + 1]))
                                LOW32(value_4) = value_3 + ~(*(uint8 *)(value_1 + (uint32)(value_3 - 2) + 52) == 13);
                        }
                        AT(uint32, value_1, 20) = value_4;
                    } else {
                        AT(uint32, value_1, 28) = value_2 + 1;
                        *(uint8 *)(value_1 + value_2 + 32) = arg_1;
                    }
                    AT(uint8, value_1, 50) = 0;
                    return (uint8)arg_1;
                }
            }
        }
    }
    return result;
}

// Writes one character to a stream.
int64 fputc(char arg_1, int64 arg_2) {
    bool write_bytes_to_stream_2;
    int64 result;
    uint8 malloc_2[9];

    malloc_2[0] = arg_1;
    write_bytes_to_stream_2 = write_bytes_to_stream(arg_2, malloc_2, 1) == 0;
    result = 0xFFFFFFFFLL;
    if (!write_bytes_to_stream_2)
        return malloc_2[0];
    return result;
}

// Writes one character to standard output.
int64 putchar(char arg_1) {
    bool write_bytes_to_stream_2;
    int64 result;
    uint8 malloc_2[9];

    malloc_2[0] = arg_1;
    write_bytes_to_stream_2 = write_bytes_to_stream(&c_runtime_data_1f7e70, malloc_2, 1) == 0;
    result = 0xFFFFFFFFLL;
    if (!write_bytes_to_stream_2)
        return malloc_2[0];
    return result;
}

// Reads one character from standard input. Careful: this C does not know where the original gets rax from; the
// ELF uses the exact code.
int64 getchar() {
    int64 value_1;
    uint64 bytes;
    uint8 malloc_2[9];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    malloc_2[0] = HIGH8(value_1);
    bytes = read_bytes_from_stream(&c_runtime_data_1f7e40, malloc_2, 1u);
    return malloc_2[0] | (uint32) - (bytes == 0);
}

// Reads one wide character by decoding UTF-8 from a stream.
int64 fgetwc(int64 arg_1) {
    int64 value_1, result, value_3;
    uint64 value_2, bytes;
    char environment_value;
    uint8 malloc_2[3];
    uint8 malloc_3[17];

    if (arg_1 && (value_1 = AT(uint64, arg_1, 40)) != 0 && (result = AT(uint16, value_1, 48), (uint16)result)) {
        AT(uint16, value_1, 48) = 0;
    } else if (read_bytes_from_stream(arg_1, malloc_3, 1u)) {
        environment_value = malloc_3[0];
        value_2 = 3;
        if (malloc_3[0] <= 0xEFu) {
            value_2 = 2;
            if (malloc_3[0] <= 0xDFu)
                value_2 = malloc_3[0] >= 0xC2u;
        }
        value_3 = 0;
        bytes = read_bytes_from_stream(arg_1, malloc_2, value_2);
        result = decode_utf8_character(&environment_value, bytes + 1, &value_3);
        if ((uint32)result >= (uint32)0x10000LL) {
            *(uint16 *)(AT(uint64, arg_1, 40) + 48LL) = result & 0x3FF | 0xDC00;
            return ((uint32)result >> 10) - 10304;
        }
    } else {
        return 0xFFFF;
    }
    return result;
}

// Writes one wide character, joining surrogate pairs. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int16 fputwc(uint16 arg_1, int64 arg_2) {
    int64 value_1, value_5, savedregs;
    int value_2, value_3, value_6;
    uint16 value_4;
    char text_to_stream;
    int16 result;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_6 = HIGH32(value_1);
    if (arg_2) {
        value_2 = AT(uint32, arg_2, 32);
        LOW16(value_6) = value_2;
        HIGH16(value_6) = arg_1;
        value_3 = arg_1 & 0xFC00;
        value_4 = 0;
        if (value_3 == 55296)
            value_4 = arg_1;
        AT(uint32, arg_2, 32) = value_4;
        if (value_3 == 55296)
            return arg_1;
        value_5 = (value_2 == 0) | (uint8)((uint16)value_3 != 56320);
        text_to_stream = write_wide_text_to_stream(arg_2, (int64)&savedregs + 2 * value_5 - 12, 2 - value_5);
        result = -1;
        if (text_to_stream)
            return arg_1;
    } else {
        set_errno_value(22);
        return -1;
    }
    return result;
}

// Reads a line from standard input into a sized buffer. Careful: this C does not know where the original gets
// rax from; the ELF uses the exact code.
uint8 *gets_s(uint8 *pointer_1) {
    int64 value_1, value_4, value_5, savedregs;
    char value_3;
    uint64 bytes;
    uint8 *value_2;
    uint8 malloc_2[41];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    savedregs = (int64)&savedregs;
    malloc_2[0] = HIGH8(value_1);
    if (!pointer_1) {
        value_5 = 22;
    LABEL_7:
        set_errno_value(value_5);
        return 0;
    }
    value_2 = pointer_1;
    if (!read_bytes_from_stream(&c_runtime_data_1f7e40, malloc_2, 1u)) {
        *pointer_1 = 0;
        return 0;
    }
    value_3 = malloc_2[0];
    if (malloc_2[0] != 10) {
        value_4 = 0;
        while (value_4 != 2147483646) {
            pointer_1[value_4++] = value_3;
            bytes = read_bytes_from_stream(&c_runtime_data_1f7e40, malloc_2, 1u);
            value_3 = malloc_2[0];
            if (!bytes || malloc_2[0] == 10 && bytes != 0)
                goto LABEL_5;
        }
        *pointer_1 = 0;
        value_5 = 34;
        goto LABEL_7;
    }
    value_4 = 0;
LABEL_5:
    pointer_1[value_4] = 0;
    return value_2;
}

// Reads a wide line from standard input into a sized buffer.
uint16 *_getws_s(uint16 *pointer_1, int64 arg_1, int64 arg_2) {
    int16 fgetwc_2;
    int64 i, value_1, savedregs;
    uint16 *pointer_2;

    savedregs = (int64)&savedregs;
    if (pointer_1) {
        pointer_2 = pointer_1;
        fgetwc_2 = fgetwc(&c_runtime_data_1f7e40);
        if (fgetwc_2 == -1) {
            *pointer_1 = 0;
            return 0;
        }
        for (i = 0;; ++i) {
            if (fgetwc_2 == -1 || fgetwc_2 == 10) {
                pointer_1[i] = 0;
                return pointer_2;
            }
            if (i == 2147483646)
                break;
            pointer_1[i] = fgetwc_2;
            fgetwc_2 = fgetwc(&c_runtime_data_1f7e40);
        }
        *pointer_1 = 0;
        value_1 = 34;
    } else {
        value_1 = 22;
    }
    set_errno_value(value_1);
    return 0;
}

// Reads a 32 bit value from a stream.
int64 _getw(int64 arg_1) {
    uint64 bytes;
    int64 result;
    uint32 malloc_2;

    bytes = read_bytes_from_stream(arg_1, &malloc_2, 4u);
    result = 0xFFFFFFFFLL;
    if (bytes == 4)
        return malloc_2;
    return result;
}

// Writes a 32 bit value to a stream.
int64 _putw(uint32 arg_1, int64 arg_2) {
    char write_bytes_to_stream_2;
    int64 result;
    uint32 malloc_2;

    malloc_2 = arg_1;
    write_bytes_to_stream_2 = write_bytes_to_stream(arg_2, &malloc_2, 4);
    result = 0xFFFFFFFFLL;
    if (write_bytes_to_stream_2)
        return malloc_2;
    return result;
}

// Reads a line from a stream. Careful: this C does not know where the original gets rax from; the ELF uses the
// exact code.
int64 fgets(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2, value_3;
    char value_4;
    uint64 value_5;
    uint8 malloc_2[41];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    malloc_2[0] = HIGH8(value_1);
    if ((int)arg_2 < 2)
        return 0;
    value_2 = arg_1;
    value_3 = 0;
    do {
        if (!read_bytes_from_stream(arg_3, malloc_2, 1u))
            break;
        value_4 = malloc_2[0];
        AT(uint8, arg_1, value_3) = malloc_2[0];
        value_5 = value_3 + 2;
        ++value_3;
        if (value_5 >= arg_2)
            break;
    } while (value_4 != 10);
    if (!(uint32)value_3)
        return 0;
    *(uint8 *)(arg_1 + (uint32)value_3) = 0;
    return value_2;
}

// Reads a wide line from a stream.
int64 fgetws(int64 arg_1, uint32 arg_2, int64 arg_3) {
    int64 value_1, value_2;
    int16 fgetwc_2;
    uint64 value_3;

    if ((int)arg_2 < 2)
        return 0;
    value_1 = arg_1;
    value_2 = 0;
    do {
        fgetwc_2 = fgetwc(arg_3);
        if (fgetwc_2 == -1)
            break;
        *(uint16 *)(arg_1 + 2 * value_2) = fgetwc_2;
        value_3 = value_2 + 2;
        ++value_2;
        if (value_3 >= arg_2)
            break;
    } while (fgetwc_2 != 10);
    if (!(uint32)value_2)
        return 0;
    *(uint16 *)(arg_1 + 2LL * (uint32)value_2) = 0;
    return value_1;
}

// Writes a narrow string to a stream.
int64 fputs(int64 arg_1, int64 arg_2) {
    int64 value_1;

    value_1 = -1;
    while (*(uint8 *)(arg_1 + value_1++ + 1) != 0)
        ;
    return write_string_and_get_status(arg_1, arg_1, value_1);
}

// Writes bytes and returns zero or minus one. Careful: this C does not know where the original gets rax from;
// the ELF uses the exact code.
int64 write_string_and_get_status(int64 arg_1, int64 malloc_2, int64 utf16_to_utf8) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return (uint32)(uint8)write_bytes_to_stream(value_1, malloc_2, utf16_to_utf8) - 1;
}

// Writes a wide string to a stream.
int64 fputws(int64 arg_1, int64 arg_2) {
    int64 value_1;

    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    return write_wide_string_and_get_status(arg_1, arg_1, value_1);
}

// Writes wide text and returns zero or minus one. Careful: this C does not know where the original gets rax
// from; the ELF uses the exact code.
int64 write_wide_string_and_get_status(int64 arg_1, int64 arg_2, int64 arg_3) {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return (uint32)(uint8)write_wide_text_to_stream(value_1, arg_2, arg_3) - 1;
}

// Writes a string and a newline to standard output.
int64 puts(int64 malloc_2) {
    int64 utf16_to_utf8, result;
    char write_bytes_to_stream_2, malloc_3;

    malloc_3 = 10;
    utf16_to_utf8 = -1;
    while (*(uint8 *)(malloc_2 + utf16_to_utf8++ + 1) != 0)
        ;
    write_bytes_to_stream_2 = write_bytes_to_stream(&c_runtime_data_1f7e70, malloc_2, utf16_to_utf8);
    result = 0xFFFFFFFFLL;
    if (write_bytes_to_stream_2)
        return (uint32)(uint8)write_bytes_to_stream(&c_runtime_data_1f7e70, &malloc_3, 1) - 1;
    return result;
}

// Writes a wide string and a newline to standard output.
int64 _putws(int64 arg_1) {
    int64 value_1, result;
    char text_to_stream;
    int16 value_2;

    value_2 = 10;
    value_1 = -1;
    while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
        ;
    text_to_stream = write_wide_text_to_stream(&c_runtime_data_1f7e70, arg_1, value_1);
    result = 0xFFFFFFFFLL;
    if (text_to_stream)
        return (uint32)(uint8)write_wide_text_to_stream(&c_runtime_data_1f7e70, &value_2, 1) - 1;
    return result;
}

// Flushes one stream or all standard streams.
int64 fflush(char *text_1) {
    int64 value_1;
    char *text_2;

    value_1 = -2;
    text_2 = (char *)&c_runtime_data_1f7e70;
    do {
        if (!text_1 || text_2 == text_1)
            flush_console_line_to_log(value_1 + 3);
        text_2 += 48;
        ++value_1;
    } while (value_1);
    return 0;
}

// Flushes all streams and returns their count.
int64 _flushall(void) {
    uint32 value_1;
    int64 value_2;
    uint64 *pointer_1;

    pointer_1 = (uint64 *)c_runtime_long_3e30d0;
    value_1 = 3;
    if (c_runtime_long_3e30d0) {
        do {
            value_1 += pointer_1[1] < (uint64)&c_runtime_data_1f7e40 || pointer_1[1] >= (uint64)&c_runtime_pointer_1f7ed0;
            pointer_1 = (uint64 *)*pointer_1;
        } while (pointer_1);
    }
    value_2 = -2;
    do
        flush_console_line_to_log(value_2++ + 3);
    while (value_2);
    return value_1;
}

// Forwards a 32 bit seek on a stream.
int64 fseek(int64 arg_1, int stream_position, int64 arg_2) {
    return seek_stream(arg_1, stream_position, arg_2);
}

// Returns minus one for no stream, else the position.
int64 ftell(int64 arg_1) {
    if (arg_1)
        return get_position_as_long(arg_1);
    else
        return 0xFFFFFFFFLL;
}

// Returns the position if it fits in 32 bits.
int64 get_position_as_long(int64 arg_1) {
    int64 stream_position, result;
    uint32 stream_position_2;
    bool value_1;

    stream_position = get_stream_position(arg_1);
    stream_position_2 = stream_position;
    value_1 = stream_position <= 0x7FFFFFFF;
    result = 0xFFFFFFFFLL;
    if (value_1)
        return stream_position_2;
    return result;
}

// Returns the 64 bit stream position.
int64 _ftelli64(int64 arg_1) {
    if (arg_1)
        return get_stream_position(arg_1);
    else
        return -1;
}

// Stores the stream position.
int64 fgetpos(int64 arg_1, int64 *pointer_1) {
    int64 stream_position;

    if (arg_1)
        stream_position = get_stream_position(arg_1);
    else
        stream_position = -1;
    *pointer_1 = stream_position;
    return stream_position >> 63;
}

// Seeks to a stored position.
int64 fsetpos(int64 arg_1, uint64 *pointer_1) {
    return seek_stream(arg_1, *pointer_1, 0);
}

// Seeks to the start and clears stream flags.
int64 rewind(int64 arg_1) {
    int64 result;

    result = seek_stream(arg_1, 0, 0);
    if (arg_1) {
        result = AT(uint64, arg_1, 40);
        if (result)
            AT(uint16, result, 50) = 0;
    }
    return result;
}

extern _UNKNOWN inside_eb1dd;

// Clears the flags of a valid stream. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 clearerr(int64 arg_1) {
    if (!arg_1 || !AT(uint64, arg_1, 40))
        continue_at(inside_eb1dd);
    return clear_stream_flags();
}

// Zeroes the end and error marks. Careful: this C does not know where the original gets rax from; the ELF uses
// the exact code.
int64 clear_stream_flags() {
    int64 result;

    // Never set in the original either: leftovers of the registers.
    result = 0;
    AT(uint16, result, 50) = 0;
    return result;
}

extern _UNKNOWN inside_eb1fa;
extern _UNKNOWN inside_eb1fe;

// Tests a stream for end of file. Careful: it goes on inside of another function, and this C does not show what
// it hands over; the ELF uses the exact code.
int64 feof(int64 arg_1) {
    if (!arg_1)
        continue_at(inside_eb1fa);
    if (!AT(uint64, arg_1, 40))
        continue_at(inside_eb1fe);
    return read_stream_end_mark();
}

// Returns the end of file mark. Careful: this C does not know where the original gets rax from; the ELF uses the
// exact code.
int64 read_stream_end_mark() {
    int64 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return AT(uint8, value_1, 50) != 0;
}

extern _UNKNOWN inside_eb222;

// Tests a stream for errors. Careful: it goes on inside of another function, and this C does not show what it
// hands over; the ELF uses the exact code.
int64 ferror(int64 arg_1) {
    int64 value_1, value_2, value_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    if (!arg_1 || (value_3 = AT(uint64, arg_1, 40)) == 0)
        continue_at(inside_eb222);
    return read_stream_error_mark(arg_1, value_2, value_1, value_3);
}

// Returns the error mark byte.
int64 read_stream_error_mark(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    return AT(uint8, arg_4, 51);
}

// Checked clearing of stream flags.
int64 clearerr_s(int64 arg_1) {
    int64 value_1;

    if (!arg_1)
        return set_errno_value(22);
    value_1 = AT(uint64, arg_1, 40);
    if (value_1)
        AT(uint16, value_1, 50) = 0;
    return 0;
}

// Probably: ignores the request and returns success.
int64 setvbuf(void) {
    return 0;
}

// Returns the descriptor of a stream.
int64 _fileno(int64 arg_1) {
    if (arg_1)
        return AT(uint32, arg_1, 28);
    else
        return 0xFFFFFFFFLL;
}

// Returns addresses of fields inside a stream.
int64 _get_stream_buffer_pointers(int64 arg_1, uint64 *pointer_1, uint64 *pointer_2, uint64 *pointer_3) {
    if (!arg_1)
        return set_errno_value(22);
    if (pointer_1)
        *pointer_1 = arg_1 + 16;
    if (pointer_2)
        *pointer_2 = arg_1;
    if (pointer_3)
        *pointer_3 = arg_1 + 8;
    return 0;
}

// Creates a temporary stream that is removed on close.
int64 tmpfile(void) {
    int64 result;
    char buffer_1[528];

    if (!make_temporary_file_path(buffer_1))
        return 0;
    result = (int64)open_stream_wide(buffer_1, aW_0);
    if (!result)
        return 0;
    *(uint8 *)(AT(uint64, result, 40) + 16LL) = 1;
    return result;
}

// Builds a new file name in the temporary folder.
bool make_temporary_file_path(char *text_1) {
    int64 value_1;
    char *text_2;
    uint8 buffer_1[528];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_2 = text_1;
    if (!c_runtime_byte_3e30e0) {
        text_1 = aGettemppathw;
        c_runtime_long_3e30d8 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGettemppathw);
        c_runtime_byte_3e30e0 = 1;
    }
    if (!c_runtime_byte_3e30f0) {
        text_1 = aGettempfilenam;
        c_runtime_long_3e30e8 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGettempfilenam);
        c_runtime_byte_3e30f0 = 1;
    }
    return (uint32)c_runtime_long_3e30d8(text_1, value_1, buffer_1, 260) &&
           (uint32)c_runtime_long_3e30e8(text_1, value_1, aS_1, buffer_1, 0, text_2) != 0;
}

// Checks the output pointer of a checked temporary file.
int64 tmpfile_s(int64 arg_1) {
    if (arg_1)
        return store_temporary_stream((int64 *)arg_1);
    else
        return set_errno_value(22);
}

// Stores a new temporary stream and returns the error.
int64 store_temporary_stream(int64 *pointer_1) {
    int64 tmpfile_2, result;

    tmpfile_2 = tmpfile();
    *pointer_1 = tmpfile_2;
    result = 0;
    if (!tmpfile_2)
        return *(uint32 *)_errno();
    return result;
}

extern _UNKNOWN inside_ea8eb;

// Probably: small wrapper that closes the open streams. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
void _rmtmp(void) {
    continue_at(inside_ea8eb);
}

// Returns a temporary file name, narrow.
void *tmpnam(void *pointer_1) {
    int tmpnam_s_2;
    uint8 *pointer_2;
    void *value_1;

    pointer_2 = &c_runtime_data_3e3100;
    if (pointer_1)
        pointer_2 = pointer_1;
    tmpnam_s_2 = tmpnam_s(pointer_2, 0x104u);
    value_1 = 0;
    if (!tmpnam_s_2)
        return pointer_2;
    return value_1;
}

// Writes a temporary file name into a sized narrow buffer.
int64 tmpnam_s(uint8 *malloc_2, uint64 arg_1) {
    int64 value_1, result, value_3;
    uint64 value_2, utf16_to_utf8;
    char buffer_1[544];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!c_runtime_byte_3e3210) {
        c_runtime_long_3e3208 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aDeletefilew_0);
        c_runtime_byte_3e3210 = 1;
    }
    if (!malloc_2 || !arg_1)
        return set_errno_value(22);
    if (!make_temporary_file_path(buffer_1)) {
        *malloc_2 = 0;
        value_3 = 2;
        return set_errno_value(value_3);
    }
    c_runtime_long_3e3208(buffer_1, arg_1, value_1, buffer_1);
    value_2 = -1;
    while (*(uint16 *)&buffer_1[2 * value_2++ + 2] != 0)
        ;
    utf16_to_utf8 = convert_utf16_to_utf8_a7116(buffer_1, value_2, malloc_2, arg_1);
    result = 0;
    if (utf16_to_utf8 >= arg_1) {
        *malloc_2 = 0;
        value_3 = 34;
        return set_errno_value(value_3);
    }
    return result;
}

// Returns a temporary file name, wide.
void *_wtmpnam(void *pointer_1) {
    int value_1;
    uint16 *pointer_2;
    void *value_2;

    pointer_2 = &c_runtime_data_3e3220;
    if (pointer_1)
        pointer_2 = pointer_1;
    value_1 = _wtmpnam_s(pointer_2, 0x104u);
    value_2 = 0;
    if (!value_1)
        return pointer_2;
    return value_2;
}

// Writes a temporary file name into a sized wide buffer.
int64 _wtmpnam_s(uint16 *pointer_1, uint64 arg_1) {
    int64 value_1, value_2, result, value_4;
    uint64 value_3;
    char buffer_1[544];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (!c_runtime_byte_3e3430) {
        c_runtime_long_3e3428 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aDeletefilew_0);
        c_runtime_byte_3e3430 = 1;
    }
    if (!pointer_1 || !arg_1)
        return set_errno_value(22);
    if (!make_temporary_file_path(buffer_1)) {
        *pointer_1 = 0;
        value_4 = 2;
        return set_errno_value(value_4);
    }
    c_runtime_long_3e3428(buffer_1, arg_1, value_1, buffer_1);
    value_2 = -1;
    while (*(uint16 *)&buffer_1[2 * value_2++ + 2] != 0)
        ;
    value_3 = ((int64 (*)(char *, int64, uint16 *, uint64))inside_a80b3)(buffer_1, value_2, pointer_1, arg_1);
    result = 0;
    if (value_3 >= arg_1) {
        *pointer_1 = 0;
        value_4 = 34;
        return set_errno_value(value_4);
    }
    return result;
}

// Makes an unused temporary name from a folder and prefix.
int64 _tempnam(char *text_1, uint8 *pointer_1) {
    uint64 strlen_2, strlen_3, text_length_import, value_6, utf16_to_utf8, value_7;
    bool value_1;
    int64 value_2, value_3, value_5, malloc_3, malloc_4, savedregs;
    int value_4;
    char *text_2;
    uint8 *pointer_2;
    char *malloc_2;
    uint16 malloc_5[520];
    uint16 buffer_1[544];

    // Never set in the original either: leftovers of the registers.
    value_5 = 0;
    text_2 = text_1;
    if (!c_runtime_byte_3e3440) {
        text_1 = aGettemppathw;
        c_runtime_long_3e3438 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGettemppathw);
        c_runtime_byte_3e3440 = 1;
    }
    if (!c_runtime_byte_3e3450) {
        text_1 = aGetfileattribu;
        c_runtime_long_3e3448 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu);
        c_runtime_byte_3e3450 = 1;
    }
    if (!(uint32)c_runtime_long_3e3438(text_1, pointer_1, buffer_1, 260)) {
        malloc_5[0] = 0;
        if (text_2) {
            strlen_2 = -1;
            do
                value_1 = text_2[++strlen_2] == 0;
            while (!value_1);
            convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_5, 0x208u);
        }
        memcpy_import();
    }
    value_2 = -1;
    do
        value_1 = buffer_1[++value_2] == 0;
    while (!value_1);
    if (value_2) {
        if (malloc_5[value_2 + 519] != 92)
            buffer_1[value_2++] = 92;
    } else {
        value_2 = 0;
    }
    pointer_2 = &data_1a055e;
    if (pointer_1) {
        pointer_2 = pointer_1;
        value_3 = -1;
        do {
            strlen_3 = value_3 + 1;
            value_1 = pointer_1[++value_3] == 0;
        } while (!value_1);
    } else {
        strlen_3 = 0;
    }
    malloc_2 = (char *)&savedregs + 2 * value_2 +
               2 * convert_utf8_to_utf16_a81b7(pointer_2, strlen_3, (int64)&savedregs + 2 * value_2 - 1088, 0x20u) - 1088;
    value_4 = 10000;
    while (1) {
        ++c_runtime_int_3e3454;
        text_length_import = (int)measure_text_length_import();
        convert_utf8_to_utf16_a81b7(malloc_5, text_length_import, malloc_2, 0x10u);
        if ((uint32)c_runtime_long_3e3448(malloc_5, text_length_import, value_5, buffer_1) == -1)
            break;
        if (!--value_4)
            return 0;
    }
    value_6 = -1;
    do
        value_1 = buffer_1[++value_6] == 0;
    while (!value_1);
    utf16_to_utf8 = convert_utf16_to_utf8_a7116(buffer_1, value_6, 0, 0) + 1;
    malloc_4 = malloc_a8935(utf16_to_utf8);
    malloc_3 = malloc_4;
    if (malloc_4) {
        value_7 = -1;
        do
            value_1 = buffer_1[++value_7] == 0;
        while (!value_1);
        convert_utf16_to_utf8_a7116(buffer_1, value_7, malloc_4, utf16_to_utf8);
    }
    return malloc_3;
}

// Wide form of making an unused temporary name.
int64 _wtempnam(char *text_1, uint16 *pointer_1) {
    int64 value_1, value_3, value_4, value_5, value_7, malloc_3, value_8, value_9, malloc_4, value_10, value_11, savedregs;
    bool value_2;
    int value_6;
    uint64 text_length_import;
    char *text_2;
    uint16 *pointer_2;
    char *malloc_2;
    uint16 buffer_1[520];
    uint16 buffer_2[544];

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    text_2 = text_1;
    if (!c_runtime_byte_3e3460) {
        text_1 = aGettemppathw;
        c_runtime_long_3e3458 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGettemppathw);
        c_runtime_byte_3e3460 = 1;
    }
    if (!c_runtime_byte_3e3470) {
        text_1 = aGetfileattribu;
        c_runtime_long_3e3468 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetfileattribu);
        c_runtime_byte_3e3470 = 1;
    }
    if (!(uint32)c_runtime_long_3e3458(text_1, pointer_1, buffer_2, 260)) {
        buffer_1[0] = 0;
        if (text_2) {
            value_1 = -1;
            do
                value_2 = *(uint16 *)&text_2[2 * value_1++ + 2] == 0;
            while (!value_2);
            ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_1, buffer_1, 520);
        }
        memcpy_import();
    }
    value_3 = -1;
    do
        value_2 = buffer_2[++value_3] == 0;
    while (!value_2);
    if (value_3) {
        if (buffer_1[value_3 + 519] != 92)
            buffer_2[value_3++] = 92;
    } else {
        value_3 = 0;
    }
    pointer_2 = &data_1a055e;
    if (pointer_1) {
        pointer_2 = pointer_1;
        value_4 = -1;
        do {
            value_5 = value_4 + 1;
            value_2 = pointer_1[++value_4] == 0;
        } while (!value_2);
    } else {
        value_5 = 0;
    }
    malloc_2 =
        (char *)&savedregs + 2 * value_3 +
        2 * ((int64 (*)(uint16 *, int64, char *, int64))inside_a80b3)(pointer_2, value_5, (char *)&savedregs + 2 * value_3 - 1088, 32) -
        1088;
    value_6 = 10000;
    while (1) {
        ++c_runtime_int_3e3474;
        text_length_import = (int)measure_text_length_import();
        convert_utf8_to_utf16_a81b7(buffer_1, text_length_import, malloc_2, 0x10u);
        if ((uint32)c_runtime_long_3e3468(buffer_1, text_length_import, value_7, buffer_2) == -1)
            break;
        if (!--value_6)
            return 0;
    }
    value_8 = -1;
    do
        value_2 = buffer_2[++value_8] == 0;
    while (!value_2);
    value_9 = ((int64 (*)(uint16 *, int64, uint64, uint64))inside_a80b3)(buffer_2, value_8, 0, 0);
    malloc_4 = malloc_a8935(2 * value_9 + 2);
    malloc_3 = malloc_4;
    if (malloc_4) {
        value_10 = value_9 + 1;
        value_11 = -1;
        do
            value_2 = buffer_2[++value_11] == 0;
        while (!value_2);
        ((void (*)(uint16 *, int64, int64, int64))inside_a80b3)(buffer_2, value_11, malloc_4, value_10);
    }
    return malloc_3;
}

// Fills a narrow name template and returns it.
int64 _mktemp(int64 arg_1) {
    int value_1;
    int64 value_2;

    value_1 = _mktemp_s((uint8 *)arg_1, 0x104u);
    value_2 = 0;
    if (!value_1)
        return arg_1;
    return value_2;
}

// Fills a narrow template using the thread id until no file exists.
int64 _mktemp_s(uint8 *pointer_1, uint64 arg_1) {
    uint64 value_1, value_2, value_5, strlen_2;
    uint32 value_4;
    char value_6;
    int64 value_8;
    int64 (*value_3)(void);
    uint32 (*value_7)(uint8 *, uint64, int64, uint16 *);
    uint16 malloc_2[540];

    // Never set in the original either: leftovers of the registers.
    value_8 = 0;
    if (!c_runtime_byte_3e3480) {
        c_runtime_long_3e3478 = find_builtin_windows_function(aGetfileattribu);
        c_runtime_byte_3e3480 = 1;
    }
    if (!pointer_1 || !arg_1)
        return set_errno_value(22);
    value_1 = 0;
    while (pointer_1[value_1]) {
        if (arg_1 == ++value_1)
            return set_errno_value(22);
    }
    if (value_1 >= arg_1 || value_1 <= 5)
        return set_errno_value(22);
    value_2 = value_1 - 6;
    do {
        if (pointer_1[value_2] != 88) {
            *pointer_1 = 0;
            return set_errno_value(22);
        }
        ++value_2;
    } while (value_2 < value_1);
    value_3 = (int64 (*)(void))find_builtin_windows_function(aGetcurrentthre);
    value_4 = value_3();
    value_5 = value_1;
    do {
        pointer_1[--value_5] = (value_4 % 0xA) | 0x30;
        value_4 /= 0xAu;
    } while (value_5 > value_1 - 5);
    value_6 = 97;
    while (1) {
        pointer_1[value_1 - 6] = value_6;
        value_7 = (uint32 (*)(uint8 *, uint64, int64, uint16 *))c_runtime_long_3e3478;
        malloc_2[0] = 0;
        strlen_2 = -1;
        while (pointer_1[++strlen_2] != 0)
            ;
        convert_utf8_to_utf16_a81b7(pointer_1, strlen_2, malloc_2, 0x208u);
        if (value_7(pointer_1, strlen_2, value_8, malloc_2) == -1)
            break;
        if (++value_6 == 123) {
            *pointer_1 = 0;
            return set_errno_value(17);
        }
    }
    return 0;
}

// Fills a wide name template and returns it.
int64 _wmktemp(int64 arg_1) {
    int value_1;
    int64 value_2;

    value_1 = _wmktemp_s((uint16 *)arg_1, 0x104u);
    value_2 = 0;
    if (!value_1)
        return arg_1;
    return value_2;
}

// Fills a wide template using the thread id until no file exists.
int64 _wmktemp_s(uint16 *pointer_1, uint64 arg_1) {
    uint64 value_1, value_2, value_5;
    uint32 value_4;
    int16 value_6;
    int64 value_8, value_9;
    int64 (*value_3)(void);
    uint32 (*value_7)(uint16 *, int64, int64, uint16 *);
    uint16 buffer_1[540];

    // Never set in the original either: leftovers of the registers.
    value_9 = 0;
    if (!c_runtime_byte_3e3490) {
        c_runtime_long_3e3488 = find_builtin_windows_function(aGetfileattribu);
        c_runtime_byte_3e3490 = 1;
    }
    if (!pointer_1 || !arg_1)
        return set_errno_value(22);
    value_1 = 0;
    while (pointer_1[value_1]) {
        if (arg_1 == ++value_1)
            return set_errno_value(22);
    }
    if (value_1 >= arg_1 || value_1 <= 5)
        return set_errno_value(22);
    value_2 = value_1 - 6;
    do {
        if (pointer_1[value_2] != 88) {
            *pointer_1 = 0;
            return set_errno_value(22);
        }
        ++value_2;
    } while (value_2 < value_1);
    value_3 = (int64 (*)(void))find_builtin_windows_function(aGetcurrentthre);
    value_4 = value_3();
    value_5 = value_1;
    do {
        pointer_1[--value_5] = (value_4 % 0xA) | 0x30;
        value_4 /= 0xAu;
    } while (value_5 > value_1 - 5);
    value_6 = 97;
    while (1) {
        pointer_1[value_1 - 6] = value_6;
        value_7 = (uint32 (*)(uint16 *, int64, int64, uint16 *))c_runtime_long_3e3488;
        buffer_1[0] = 0;
        value_8 = -1;
        while (pointer_1[++value_8] != 0)
            ;
        ((void (*)(uint16 *, int64, uint16 *, int64))inside_a80b3)(pointer_1, value_8, buffer_1, 520);
        if (value_7(pointer_1, value_8, value_9, buffer_1) == -1)
            break;
        if (++value_6 == 123) {
            *pointer_1 = 0;
            return set_errno_value(17);
        }
    }
    return 0;
}

// Returns a stream limit of 512.
int64 _getmaxstdio(void) {
    return 512;
}

extern _UNKNOWN inside_ebda8;

// Accepts a stream limit within range. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 _setmaxstdio(int arg_1) {
    if ((uint32)(arg_1 - 3) < 0x1FFE)
        continue_at(inside_ebda8);
    return report_bad_stream_limit();
}

// Returns minus one.
int64 report_bad_stream_limit(void) {
    set_errno_value(22);
    return 0xFFFFFFFFLL;
}

// Prints narrow formatted text to a stream.
int64 __stdio_common_vfprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return print_formatted_to_stream(arg_1, arg_2, arg_3, arg_5);
}

// Prints wide formatted text to a stream.
int64 __stdio_common_vfwprintf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return print_formatted_to_stream_wide(arg_1, arg_2, arg_3, arg_5);
}

// Scans a stream by a narrow format.
int64 __stdio_common_vfscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return scan_formatted_from_stream(arg_1, arg_2, arg_3, arg_5);
}

// Scans a stream by a wide format.
int64 __stdio_common_vfwscanf(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    return scan_formatted_from_stream_wide(arg_1, arg_2, arg_3, arg_5);
}

// Opens a narrow path with open flags and returns a descriptor.
int64 open_descriptor_narrow(int64 arg_1, uint32 arg_2) {
    uint64 strlen_2;
    int console_stream_number;
    int64 value_1, value_4, file_handle, file_handle_2, value_5, value_6;
    uint32 value_2, value_3;
    char *file_handle_3;
    void (*value_7)(char *, int64, int64, int64);
    char malloc_2[1064];

    // Never set in the original either: leftovers of the registers.
    value_6 = 0;
    *(uint16 *)malloc_2 = 0;
    if (arg_1) {
        strlen_2 = -1;
        while (*(uint8 *)(arg_1 + strlen_2++ + 1) != 0)
            ;
        convert_utf8_to_utf16_a81b7(arg_1, strlen_2, malloc_2, 0x208u);
    }
    console_stream_number = get_console_stream_number(malloc_2);
    if (console_stream_number < 0) {
        if ((arg_2 & 0x100) != 0) {
            value_1 = 1;
            if ((arg_2 & 0x400) == 0)
                value_1 = 2 * (uint32)((arg_2 & 0x200) == 0) + 2;
        } else {
            value_1 = ((arg_2 >> 8) & 2) + 3;
        }
        value_2 = 4;
        if ((arg_2 & 8) == 0)
            value_2 = 0x40000000;
        value_3 = arg_2 & 3;
        value_4 = value_2 | 0x80000000;
        if (value_3 != 2)
            value_4 = 0x80000000LL;
        if (value_3 == 1)
            value_4 = value_2;
        file_handle = open_file_handle(malloc_2, value_4, value_1, 0);
        if (file_handle) {
            file_handle_2 = file_handle;
            value_5 = ((arg_2 & 0x4000) != 0) | (uint8)(((arg_2 | c_runtime_data_3e30ac) & 0x8000u) == 0);
            file_handle_3 = (char *)file_handle;
            console_stream_number = assign_descriptor_to_handle(file_handle, value_5);
            if (console_stream_number < 0) {
                if (c_runtime_byte_3e30c8 == 1) {
                    value_7 = (void (*)(char *, int64, int64, int64))c_runtime_long_3e30c0;
                } else {
                    file_handle_3 = aClosehandle;
                    value_7 = (void (*)(char *, int64, int64, int64))find_builtin_windows_function(aClosehandle);
                    c_runtime_long_3e30c0 = (int64)value_7;
                    c_runtime_byte_3e30c8 = 1;
                }
                value_7(file_handle_3, value_5, value_6, file_handle_2);
            }
        } else {
            return (uint32)-1;
        }
    }
    return (uint32)console_stream_number;
}

// Opens a wide path with open flags and returns a descriptor.
int64 open_descriptor_wide(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, value_5, file_handle, file_handle_2, value_6, value_7;
    int console_stream_number;
    uint32 value_3, value_4;
    char *file_handle_3;
    void (*value_8)(char *, int64, int64, int64);
    char malloc_2[1064];

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    *(uint16 *)malloc_2 = 0;
    if (arg_1) {
        value_1 = -1;
        while (*(uint16 *)(arg_1 + 2 * value_1++ + 2) != 0)
            ;
        ((void (*)(int64, int64, char *, int64))inside_a80b3)(arg_1, value_1, malloc_2, 520);
    }
    console_stream_number = get_console_stream_number(malloc_2);
    if (console_stream_number < 0) {
        if ((arg_2 & 0x100) != 0) {
            value_2 = 1;
            if ((arg_2 & 0x400) == 0)
                value_2 = 2 * (uint32)((arg_2 & 0x200) == 0) + 2;
        } else {
            value_2 = ((arg_2 >> 8) & 2) + 3;
        }
        value_3 = 4;
        if ((arg_2 & 8) == 0)
            value_3 = 0x40000000;
        value_4 = arg_2 & 3;
        value_5 = value_3 | 0x80000000;
        if (value_4 != 2)
            value_5 = 0x80000000LL;
        if (value_4 == 1)
            value_5 = value_3;
        file_handle = open_file_handle(malloc_2, value_5, value_2, 0);
        if (file_handle) {
            file_handle_2 = file_handle;
            value_6 = ((arg_2 & 0x4000) != 0) | (uint8)(((arg_2 | c_runtime_data_3e30ac) & 0x8000u) == 0);
            file_handle_3 = (char *)file_handle;
            console_stream_number = assign_descriptor_to_handle(file_handle, value_6);
            if (console_stream_number < 0) {
                if (c_runtime_byte_3e30c8 == 1) {
                    value_8 = (void (*)(char *, int64, int64, int64))c_runtime_long_3e30c0;
                } else {
                    file_handle_3 = aClosehandle;
                    value_8 = (void (*)(char *, int64, int64, int64))find_builtin_windows_function(aClosehandle);
                    c_runtime_long_3e30c0 = (int64)value_8;
                    c_runtime_byte_3e30c8 = 1;
                }
                value_8(file_handle_3, value_6, value_7, file_handle_2);
            }
        } else {
            return (uint32)-1;
        }
    }
    return (uint32)console_stream_number;
}

// Forwards to the narrow descriptor opener.
int64 _open(int64 arg_1, int64 arg_2) {
    return open_descriptor_narrow(arg_1, arg_2);
}

// Forwards to the wide descriptor opener.
int64 _wopen(int64 arg_1, int64 arg_2) {
    return open_descriptor_wide(arg_1, arg_2);
}

// Checked narrow open that stores the descriptor.
int64 _open_s(int *pointer_1, int64 arg_1, uint32 arg_2) {
    int descriptor_narrow;
    int64 result;

    descriptor_narrow = open_descriptor_narrow(arg_1, arg_2);
    *pointer_1 = descriptor_narrow;
    result = 0;
    if (descriptor_narrow < 0)
        return *(uint32 *)_errno();
    return result;
}

// Checked wide open that stores the descriptor.
int64 _wopen_s(int *pointer_1, int64 arg_1, uint32 arg_2) {
    int descriptor_wide;
    int64 result;

    descriptor_wide = open_descriptor_wide(arg_1, arg_2);
    *pointer_1 = descriptor_wide;
    result = 0;
    if (descriptor_wide < 0)
        return *(uint32 *)_errno();
    return result;
}

// Reads from a descriptor and converts line ends in text mode.
int64 _read(uint32 arg_1, int64 arg_2, uint32 arg_3) {
    int64 value_1, value_2, from_handle, from_handle_2, value_3, from_handle_3, value_7;
    char value_4, value_5, value_6;
    char *text_1;
    char **pointer_1;
    uint8 buffer_1[41];

    if (arg_1 || (LOW32(value_1) = 0, c_runtime_long_3e2880[0])) {
        if (arg_1 <= 0x7F && (value_2 = 2LL * arg_1, (text_1 = (char *)c_runtime_long_3e2880[value_2]) != 0)) {
            from_handle = read_from_handle(text_1, arg_2, arg_3);
            from_handle_2 = from_handle;
            if (from_handle <= 0) {
                LOW32(value_1) = from_handle;
            } else {
                LOW32(value_1) = from_handle;
                if (LOW8(c_runtime_long_3e2880[value_2 + 1])) {
                    pointer_1 = (char **)&c_runtime_long_3e2880[value_2];
                    value_3 = 1;
                    value_1 = 0;
                    do {
                        value_4 = *(uint8 *)(arg_2 + value_3 - 1);
                        if (value_4 == 26)
                            break;
                        if (value_3 >= from_handle_2)
                            value_5 = 0;
                        else
                            value_5 = AT(uint8, arg_2, value_3);
                        buffer_1[0] = value_5;
                        if (value_3 == from_handle_2 && value_4 == 13) {
                            from_handle_3 = read_from_handle(*pointer_1, buffer_1, 1u);
                            value_5 = buffer_1[0];
                            if (from_handle_3 == 1) {
                                if (buffer_1[0] == 10) {
                                    AT(uint8, arg_2, value_1) = 10;
                                    LOW32(value_1) = value_1 + 1;
                                    return (uint32)value_1;
                                }
                                set_handle_file_position(*pointer_1, -1, 1u);
                                value_5 = buffer_1[0];
                            }
                        }
                        value_6 = *(uint8 *)(arg_2 + value_3 - 1);
                        if (value_6 != 13 || value_5 != 10)
                            *(uint8 *)(arg_2 + value_1++) = value_6;
                        value_7 = value_3 - from_handle_2 + 1;
                        ++value_3;
                    } while (value_7 != 1);
                }
            }
        } else {
            set_errno_value(9);
            LOW32(value_1) = -1;
        }
    }
    return (uint32)value_1;
}

// Writes to a descriptor and returns the count.
int64 _write(int64 arg_1, int64 arg_2, uint32 arg_3) {
    bool write_to_descriptor_2;
    int64 result;

    write_to_descriptor_2 = (uint8)write_to_descriptor(arg_1, arg_2, arg_3) == 0;
    result = 0xFFFFFFFFLL;
    if (!write_to_descriptor_2)
        return arg_3;
    return result;
}

// Moves the position of a descriptor.
int64 seek_descriptor(uint32 arg_1, int64 stream_position) {
    uint32 value_1;
    int64 savedregs;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    if (arg_1 <= 0x7F) {
        text_1 = (char *)c_runtime_long_3e2880[2 * arg_1];
        if (text_1)
            return set_handle_file_position(text_1, (int)stream_position, value_1);
    }
    savedregs = (int64)&savedregs;
    set_errno_value(9);
    return -1;
}

extern _UNKNOWN inside_ec24c;

// Small wrapper that seeks a descriptor. Careful: it goes on inside of another function, and this C does not
// show what it hands over; the ELF uses the exact code.
void _lseek(void) {
    continue_at(inside_ec24c);
}

extern _UNKNOWN inside_ec24c;

// Small wrapper that seeks a descriptor with 64 bits. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void _lseeki64(void) {
    continue_at(inside_ec24c);
}

// Tests whether the position is at the file length.
int64 _eof(int64 arg_1) {
    int64 value_1;

    value_1 = ((int64 (*)(int64, uint64, int64))c_runtime_data_ec24c)(arg_1, 0, 1);
    return value_1 >= _filelengthi64((char *)(uint32)arg_1);
}

// Returns the size of an open file.
int64 _filelengthi64(char *text_1) {
    uint32 value_1;
    int value_2;
    uint64 buffer_1[2];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e34a0) {
        text_1 = aGetfilesizeex;
        c_runtime_long_3e3498 = (int64 (*)(uint64, uint64, uint64))find_builtin_windows_function(aGetfilesizeex);
        c_runtime_byte_3e34a0 = 1;
    }
    if (value_1 <= 0x7F && c_runtime_long_3e2880[2 * value_1]) {
        value_2 = c_runtime_long_3e3498(text_1, buffer_1, buffer_1);
        return buffer_1[0] | -(int64)(value_2 == 0);
    } else {
        set_errno_value(9);
        return -1;
    }
}

// Forwards to the file size query.
int64 _filelength(int64 arg_1) {
    return _filelengthi64((char *)arg_1);
}

// Changes a file size and returns zero or minus one.
int64 _chsize(int64 arg_1, int arg_2) {
    return (uint32) - ((uint32)_chsize_s(arg_1, arg_2) != 0);
}

// Sets the end of a file at a new length and restores the position.
int64 _chsize_s(int arg_1, int64 arg_2) {
    int64 value_1, value_2, value_3;
    uint32 value_4;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    if (!c_runtime_byte_3e34b0) {
        c_runtime_long_3e34a8 = (int64 (*)(uint64, uint64, uint64, uint64))find_builtin_windows_function(aSetendoffile);
        c_runtime_byte_3e34b0 = 1;
    }
    value_1 = ((int64 (*)(uint64, uint64, int64))c_runtime_data_ec24c)((uint32)arg_1, 0, 1);
    if (value_1 < 0)
        return *(uint32 *)_errno();
    value_2 = value_1;
    if (((int64 (*)(uint64, int64, uint64))c_runtime_data_ec24c)((uint32)arg_1, arg_2, 0) < 0)
        return *(uint32 *)_errno();
    if (!(uint32)c_runtime_long_3e34a8((uint32)arg_1, arg_2, value_3, c_runtime_long_3e2880[2 * arg_1])) {
        set_errno_from_last_error();
        ((void (*)(uint64, int64, uint64))c_runtime_data_ec24c)((uint32)arg_1, value_2, 0);
        return *(uint32 *)_errno();
    }
    value_4 = 0;
    ((void (*)(uint64, int64, uint64))c_runtime_data_ec24c)((uint32)arg_1, value_2, 0);
    return value_4;
}

// Flushes a descriptor to disk.
int64 _commit(uint32 arg_1) {
    if (!c_runtime_byte_3e34c0) {
        c_runtime_long_3e34b8 = (int64 (*)(void))find_builtin_windows_function(aFlushfilebuffe);
        c_runtime_byte_3e34c0 = 1;
    }
    if (arg_1 <= 0x7F && c_runtime_long_3e2880[2 * arg_1])
        return (uint32) - ((uint32)c_runtime_long_3e34b8() == 0);
    set_errno_value(9);
    return 0xFFFFFFFFLL;
}

// Reports whether a descriptor is a character device.
int64 _isatty(uint32 arg_1) {
    uint64 value_1;
    int64 result;

    if (!c_runtime_byte_3e34d0) {
        c_runtime_long_3e34c8 = (int64 (*)(void))find_builtin_windows_function(aGetfiletype);
        c_runtime_byte_3e34d0 = 1;
    }
    value_1 = _get_osfhandle((char *)arg_1);
    result = 0;
    if (value_1 <= 0xFFFFFFFFFFFFFFFDLL)
        return (uint8)((uint32)c_runtime_long_3e34c8() == 2) << 6;
    return result;
}

// Returns the system handle of a descriptor.
int64 _get_osfhandle(char *text_1) {
    int64 value_1, value_2, result, value_5;
    int value_3;
    int64 (*value_4)(char *, int64, int64, uint64);

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    value_3 = (int)text_1;
    if ((uint32)text_1 > 2) {
        if ((uint32)text_1 > 0x7F || (result = c_runtime_long_3e2880[2 * (uint32)text_1]) == 0) {
            set_errno_value(9);
            return -1;
        }
    } else {
        result = c_runtime_long_3e2880[2 * (uint32)text_1];
        if (!result) {
            if (c_runtime_byte_3e34e0 == 1) {
                value_4 = (int64 (*)(char *, int64, int64, uint64))c_runtime_long_3e34d8;
            } else {
                text_1 = aGetstdhandle;
                value_4 = (int64 (*)(char *, int64, int64, uint64))find_builtin_windows_function(aGetstdhandle);
                c_runtime_long_3e34d8 = (int64)value_4;
                c_runtime_byte_3e34e0 = 1;
            }
            value_5 = value_4(text_1, value_2, value_1, (uint32)(-10 - value_3));
            result = -2;
            if (value_5)
                return value_5;
        }
    }
    return result;
}

// Locks or unlocks bytes from the current position.
int64 _locking(int arg_1, int arg_2, uint32 arg_3) {
    uint32 value_1;
    int64 value_2, value_3;
    int64 *pointer_1;

    if (!c_runtime_byte_3e34f0) {
        c_runtime_long_3e34e8 = find_builtin_windows_function(aLockfile);
        c_runtime_byte_3e34f0 = 1;
    }
    if (!c_runtime_byte_3e3500) {
        c_runtime_long_3e34f8 = find_builtin_windows_function(aUnlockfile);
        c_runtime_byte_3e3500 = 1;
    }
    value_1 = 0;
    value_2 = ((int64 (*)(uint64, uint64, int64))c_runtime_data_ec24c)((uint32)arg_1, 0, 1);
    if (value_2 < 0)
        return (uint32)-1;
    pointer_1 = &c_runtime_long_3e34f8;
    if (arg_2)
        pointer_1 = &c_runtime_long_3e34e8;
    if (!((uint32 (*)(uint64, int64 *, uint64, int64, uint64, uint64))*pointer_1)(
            (uint32)arg_1, pointer_1, (uint32)value_2, c_runtime_long_3e2880[2 * arg_1], HIGH32(value_2), arg_3)) {
        value_3 = 13;
        if ((arg_2 & 0xFFFFFFFD) == 1)
            value_3 = 36;
        set_errno_value(value_3);
        return (uint32)-1;
    }
    return value_1;
}

// Creates a pipe and returns two descriptors.
int64 _pipe(char *text_1, int64 arg_1, int16 arg_2) {
    uint32 value_1;
    int64 file_handle;
    char *assign_descriptor_to_handle_2;
    int64 buffer_1[5];

    assign_descriptor_to_handle_2 = text_1;
    if (!c_runtime_byte_3e3510) {
        text_1 = aCreatepipe;
        c_runtime_long_3e3508 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aCreatepipe);
        c_runtime_byte_3e3510 = 1;
    }
    if (assign_descriptor_to_handle_2) {
        value_1 = 0;
        if ((uint32)c_runtime_long_3e3508(text_1, arg_1, buffer_1, &file_handle, 0, (uint32)arg_1)) {
            *(uint32 *)assign_descriptor_to_handle_2 = assign_descriptor_to_handle(file_handle, arg_2 >= 0);
            *((uint32 *)assign_descriptor_to_handle_2 + 1) = assign_descriptor_to_handle(buffer_1[0], arg_2 >= 0);
        } else {
            return (uint32)set_errno_from_last_error();
        }
    } else {
        set_errno_value(22);
        return (uint32)-1;
    }
    return value_1;
}

// Creates a narrow named file for reading and writing.
int64 _creat(int64 arg_1) {
    return open_descriptor_narrow(arg_1, ((c_runtime_data_3e30ac >> 1) & 0x4000u) + 17154);
}

// Creates a wide named file for reading and writing.
int64 _wcreat(int64 arg_1) {
    return open_descriptor_wide(arg_1, ((c_runtime_data_3e30ac >> 1) & 0x4000u) + 17154);
}

// Checked shared open with a narrow path.
int64 _sopen_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int *pointer_1) {
    int descriptor_narrow;
    int64 result;

    descriptor_narrow = open_descriptor_narrow(arg_1, arg_2);
    *pointer_1 = descriptor_narrow;
    result = 0;
    if (descriptor_narrow < 0)
        return *(uint32 *)_errno();
    return result;
}

// Checked shared open with a wide path.
int64 _wsopen_s(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int *pointer_1) {
    int descriptor_wide;
    int64 result;

    descriptor_wide = open_descriptor_wide(arg_1, arg_2);
    *pointer_1 = descriptor_wide;
    result = 0;
    if (descriptor_wide < 0)
        return *(uint32 *)_errno();
    return result;
}

// Switches text or binary mode of a descriptor.
int64 _setmode(uint32 arg_1, int arg_2) {
    int64 value_1, result, value_2, value_3;
    bool *pointer_1;

    if ((arg_2 & 0x7C000) == 0) {
        value_2 = 22;
    LABEL_12:
        set_errno_value(value_2);
        return 0xFFFFFFFFLL;
    }
    if (arg_1 <= 2) {
        value_1 = arg_1;
        if (!c_runtime_long_3e2880[2 * arg_1])
            return 0x4000;
        goto LABEL_8;
    }
    if (arg_1 > 0x7F || (value_1 = arg_1, !c_runtime_long_3e2880[2 * arg_1])) {
        value_2 = 9;
        goto LABEL_12;
    }
LABEL_8:
    value_3 = 2 * value_1;
    pointer_1 = (bool *)&c_runtime_long_3e2880[value_3 + 1] + 1;
    result = (int64)0x20000LL;
    if (!*pointer_1)
        result = ((uint8)(LOW8(c_runtime_long_3e2880[value_3 + 1]) == 0) << 14) + 0x4000;
    LOW8(c_runtime_long_3e2880[value_3 + 1]) = (arg_2 & 0x8000u) == 0;
    *pointer_1 = (arg_2 & 0x30000) != 0;
    return result;
}

// Stores the default file mode.
int64 _set_fmode(int arg_1) {
    c_runtime_data_3e30ac = arg_1;
    return 0;
}

// Returns the default file mode.
int64 _get_fmode(uint32 *pointer_1) {
    *pointer_1 = c_runtime_data_3e30ac;
    return 0;
}

// Returns the address of the default file mode.
void *__p__fmode(void) {
    return &c_runtime_data_3e30ac;
}

// Gives an existing handle a descriptor.
int64 _open_osfhandle(int64 file_handle, uint32 arg_1) {
    return assign_descriptor_to_handle(file_handle, (arg_1 >> 14) & 1);
}

// Duplicates a descriptor.
int64 _dup(char *text_1) {
    uint32 value_1;
    int64 value_2, value_3, file_handle;

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e3520) {
        text_1 = aDuplicatehandl;
        c_runtime_long_3e3518 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aDuplicatehandl);
        c_runtime_byte_3e3520 = 1;
    }
    if (value_1 >= 3) {
        if (value_1 <= 0x7F && (value_2 = 2LL * value_1, (value_3 = c_runtime_long_3e2880[value_2]) != 0)) {
            if ((uint32)c_runtime_long_3e3518(text_1, value_2 * 8, value_3, 0, 0, &file_handle))
                return (uint32)assign_descriptor_to_handle(file_handle, LOW8(c_runtime_long_3e2880[value_2 + 1]));
        } else {
            set_errno_value(9);
        }
        return (uint32)-1;
    }
    return value_1;
}

// Duplicates a descriptor onto a chosen number.
int64 _dup2(char *text_1, uint32 arg_1) {
    uint32 value_1, value_2;
    int64 value_3, value_4, value_5, value_6;
    char value_7, value_8;
    int64 *pointer_1;
    int64 buffer_1[6];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e3530) {
        text_1 = aDuplicatehandl;
        c_runtime_long_3e3528 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aDuplicatehandl);
        c_runtime_byte_3e3530 = 1;
    }
    if (arg_1 >= 0x80)
        goto LABEL_4;
    value_2 = 0;
    if (value_1 == arg_1)
        return value_2;
    if (value_1 > 2) {
        if (value_1 > 0x7F || (value_3 = value_1, (value_4 = c_runtime_long_3e2880[2 * value_1]) == 0)) {
        LABEL_4:
            set_errno_value(9);
            return (uint32)-1;
        }
    } else {
        value_3 = value_1;
        value_4 = c_runtime_long_3e2880[2 * value_1];
        if (!value_4) {
            close_descriptor((char *)arg_1);
            return value_2;
        }
    }
    if (!(uint32)c_runtime_long_3e3528(text_1, value_3, value_4, 0, 0, buffer_1))
        return (uint32)-1;
    value_5 = buffer_1[0];
    value_6 = 2 * value_3;
    value_7 = c_runtime_long_3e2880[value_6 + 1];
    value_8 = BYTE1(c_runtime_long_3e2880[value_6 + 1]);
    pointer_1 = &c_runtime_long_3e2880[2 * arg_1];
    if (*pointer_1)
        close_descriptor((char *)arg_1);
    *pointer_1 = value_5;
    *((uint8 *)pointer_1 + 8) = value_7;
    *((uint8 *)pointer_1 + 9) = value_8;
    return 0;
}

// Fills 64 bit file status for a narrow path.
int64 _stat64(char *text_1, int64 arg_1) {
    uint64 strlen_2, value_4, value_5, value_6;
    uint32 value_2, value_7, value_8;
    int16 value_3;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 malloc_2[520];
    uint8 buffer_1[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3540 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3538;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3538 = (int64)value_1;
        c_runtime_byte_3e3540 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = 0;
    if (value_1(text_1, 0, 0, malloc_2, buffer_1)) {
        AT(uint128, arg_1, 4) = 0;
        AT(uint32, arg_1, 20) = 0;
        value_3 = 16895;
        if ((buffer_1[0] & 0x10) == 0)
            value_3 = -32330;
        AT(uint16, arg_1, 6) = value_3;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = ((uint64)value_7 << 32) | value_8;
        AT(uint64, arg_1, 32) = value_5 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 40) = value_6 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 48) = value_4 / 0x989680 - 0x2B6109100LL;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_2;
}

// Fills 64 bit file status for a wide path.
int64 _wstat64(char *text_1, int64 arg_1) {
    int64 value_2;
    uint32 value_3, value_8, value_9;
    int16 value_4;
    uint64 value_5, value_6, value_7;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 buffer_1[520];
    uint8 buffer_2[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3550 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3548;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3548 = (int64)value_1;
        c_runtime_byte_3e3550 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_3 = 0;
    if (value_1(text_1, 0, 0, buffer_1, buffer_2)) {
        AT(uint128, arg_1, 4) = 0;
        AT(uint32, arg_1, 20) = 0;
        value_4 = 16895;
        if ((buffer_2[0] & 0x10) == 0)
            value_4 = -32330;
        AT(uint16, arg_1, 6) = value_4;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = ((uint64)value_8 << 32) | value_9;
        AT(uint64, arg_1, 32) = value_6 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 40) = value_7 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 48) = value_5 / 0x989680 - 0x2B6109100LL;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_3;
}

// File status with 64 bit times and 32 bit size, narrow.
int64 _stat64i32(char *text_1, int64 arg_1) {
    uint64 strlen_2, value_4, value_5, value_6;
    uint32 value_2;
    int16 value_3;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 malloc_2[520];
    uint8 buffer_1[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3560 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3558;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3558 = (int64)value_1;
        c_runtime_byte_3e3560 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = 0;
    if (value_1(text_1, 0, 0, malloc_2, buffer_1)) {
        AT(uint32, arg_1, 12) = 0;
        AT(uint64, arg_1, 4) = 0;
        value_3 = 16895;
        if ((buffer_1[0] & 0x10) == 0)
            value_3 = -32330;
        AT(uint16, arg_1, 6) = value_3;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = value_5 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 32) = value_6 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 40) = value_4 / 0x989680 - 0x2B6109100LL;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_2;
}

// File status with 64 bit times and 32 bit size, wide.
int64 _wstat64i32(char *text_1, int64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int16 value_4;
    uint64 value_5, value_6, value_7;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 buffer_1[520];
    uint8 buffer_2[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3570 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3568;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3568 = (int64)value_1;
        c_runtime_byte_3e3570 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_3 = 0;
    if (value_1(text_1, 0, 0, buffer_1, buffer_2)) {
        AT(uint32, arg_1, 12) = 0;
        AT(uint64, arg_1, 4) = 0;
        value_4 = 16895;
        if ((buffer_2[0] & 0x10) == 0)
            value_4 = -32330;
        AT(uint16, arg_1, 6) = value_4;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = value_6 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 32) = value_7 / 0x989680 - 0x2B6109100LL;
        AT(uint64, arg_1, 40) = value_5 / 0x989680 - 0x2B6109100LL;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_3;
}

// File status with 32 bit times and size, narrow.
int64 _stat32(char *text_1, int64 arg_1) {
    uint64 strlen_2, value_4, value_5, value_6;
    uint32 value_2;
    int16 value_3;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 malloc_2[520];
    uint8 buffer_1[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3580 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3578;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3578 = (int64)value_1;
        c_runtime_byte_3e3580 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = 0;
    if (value_1(text_1, 0, 0, malloc_2, buffer_1)) {
        AT(uint32, arg_1, 12) = 0;
        AT(uint64, arg_1, 4) = 0;
        value_3 = 16895;
        if ((buffer_1[0] & 0x10) == 0)
            value_3 = -32330;
        AT(uint16, arg_1, 6) = value_3;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint32, arg_1, 24) = value_5 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 28) = value_6 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 32) = value_4 / 0x989680 + 1240428288;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_2;
}

// File status with 32 bit times and size, wide.
int64 _wstat32(char *text_1, int64 arg_1) {
    int64 value_2;
    uint32 value_3;
    int16 value_4;
    uint64 value_5, value_6, value_7;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 buffer_1[520];
    uint8 buffer_2[4];

    text_2 = text_1;
    if (c_runtime_byte_3e3590 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3588;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3588 = (int64)value_1;
        c_runtime_byte_3e3590 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_3 = 0;
    if (value_1(text_1, 0, 0, buffer_1, buffer_2)) {
        AT(uint32, arg_1, 12) = 0;
        AT(uint64, arg_1, 4) = 0;
        value_4 = 16895;
        if ((buffer_2[0] & 0x10) == 0)
            value_4 = -32330;
        AT(uint16, arg_1, 6) = value_4;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint32, arg_1, 24) = value_6 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 28) = value_7 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 32) = value_5 / 0x989680 + 1240428288;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_3;
}

// File status with 32 bit times and 64 bit size, narrow.
int64 _stat32i64(char *text_1, int64 arg_1) {
    uint64 strlen_2, value_4, value_5, value_6;
    uint32 value_2, value_7, value_8;
    int16 value_3;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 malloc_2[520];
    uint8 buffer_1[4];

    text_2 = text_1;
    if (c_runtime_byte_3e35a0 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e3598;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e3598 = (int64)value_1;
        c_runtime_byte_3e35a0 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = 0;
    if (value_1(text_1, 0, 0, malloc_2, buffer_1)) {
        AT(uint128, arg_1, 32) = 0;
        AT(uint128, arg_1, 20) = 0;
        AT(uint128, arg_1, 4) = 0;
        value_3 = 16895;
        if ((buffer_1[0] & 0x10) == 0)
            value_3 = -32330;
        AT(uint16, arg_1, 6) = value_3;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = ((uint64)value_7 << 32) | value_8;
        AT(uint32, arg_1, 32) = value_5 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 36) = value_6 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 40) = value_4 / 0x989680 + 1240428288;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_2;
}

// File status with 32 bit times and 64 bit size, wide.
int64 _wstat32i64(char *text_1, int64 arg_1) {
    int64 value_2;
    uint32 value_3, value_8, value_9;
    int16 value_4;
    uint64 value_5, value_6, value_7;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *, uint8 *);
    uint16 buffer_1[520];
    uint8 buffer_2[4];

    text_2 = text_1;
    if (c_runtime_byte_3e35b0 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))c_runtime_long_3e35a8;
    } else {
        text_1 = aGetfileattribu_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *, uint8 *))find_builtin_windows_function(aGetfileattribu_1);
        c_runtime_long_3e35a8 = (int64)value_1;
        c_runtime_byte_3e35b0 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_3 = 0;
    if (value_1(text_1, 0, 0, buffer_1, buffer_2)) {
        AT(uint128, arg_1, 32) = 0;
        AT(uint128, arg_1, 20) = 0;
        AT(uint128, arg_1, 4) = 0;
        value_4 = 16895;
        if ((buffer_2[0] & 0x10) == 0)
            value_4 = -32330;
        AT(uint16, arg_1, 6) = value_4;
        AT(uint16, arg_1, 8) = 1;
        AT(uint32, arg_1, 16) = 2;
        *(uint32 *)arg_1 = 2;
        AT(uint64, arg_1, 24) = ((uint64)value_8 << 32) | value_9;
        AT(uint32, arg_1, 32) = value_6 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 36) = value_7 / 0x989680 + 1240428288;
        AT(uint32, arg_1, 40) = value_5 / 0x989680 + 1240428288;
    } else {
        return (uint32)set_errno_from_last_error();
    }
    return value_3;
}

// Fills 64 bit file status for a descriptor.
int64 _fstat64(char *text_1, int64 arg_1) {
    uint32 value_1, value_6, value_7;
    int16 value_2;
    uint64 value_3, value_4, value_5;
    uint8 buffer_1[4];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e35c0) {
        text_1 = aGetfileinforma;
        c_runtime_long_3e35b8 = (int64 (*)(uint64, uint64, uint64))find_builtin_windows_function(aGetfileinforma);
        c_runtime_byte_3e35c0 = 1;
    }
    if (value_1 <= 0x7F && c_runtime_long_3e2880[2 * value_1]) {
        if ((uint32)c_runtime_long_3e35b8(text_1, arg_1, buffer_1)) {
            AT(uint128, arg_1, 4) = 0;
            AT(uint32, arg_1, 20) = 0;
            value_2 = 16895;
            if ((buffer_1[0] & 0x10) == 0)
                value_2 = -32330;
            AT(uint16, arg_1, 6) = value_2;
            AT(uint16, arg_1, 8) = 1;
            AT(uint32, arg_1, 16) = 2;
            *(uint32 *)arg_1 = 2;
            AT(uint64, arg_1, 24) = ((uint64)value_6 << 32) | value_7;
            AT(uint64, arg_1, 32) = value_4 / 0x989680 - 0x2B6109100LL;
            AT(uint64, arg_1, 40) = value_5 / 0x989680 - 0x2B6109100LL;
            AT(uint64, arg_1, 48) = value_3 / 0x989680 - 0x2B6109100LL;
            return 0;
        } else {
            return set_errno_from_last_error();
        }
    } else {
        set_errno_value(9);
        return 0xFFFFFFFFLL;
    }
}

// Descriptor status with 64 bit times and 32 bit size.
int64 _fstat64i32(char *text_1, int64 arg_1) {
    uint32 value_1;
    int16 value_2;
    uint64 value_3, value_4, value_5;
    uint8 buffer_1[4];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e35d0) {
        text_1 = aGetfileinforma;
        c_runtime_long_3e35c8 = (int64 (*)(uint64, uint64, uint64))find_builtin_windows_function(aGetfileinforma);
        c_runtime_byte_3e35d0 = 1;
    }
    if (value_1 <= 0x7F && c_runtime_long_3e2880[2 * value_1]) {
        if ((uint32)c_runtime_long_3e35c8(text_1, arg_1, buffer_1)) {
            AT(uint32, arg_1, 12) = 0;
            AT(uint64, arg_1, 4) = 0;
            value_2 = 16895;
            if ((buffer_1[0] & 0x10) == 0)
                value_2 = -32330;
            AT(uint16, arg_1, 6) = value_2;
            AT(uint16, arg_1, 8) = 1;
            AT(uint32, arg_1, 16) = 2;
            *(uint32 *)arg_1 = 2;
            AT(uint64, arg_1, 24) = value_4 / 0x989680 - 0x2B6109100LL;
            AT(uint64, arg_1, 32) = value_5 / 0x989680 - 0x2B6109100LL;
            AT(uint64, arg_1, 40) = value_3 / 0x989680 - 0x2B6109100LL;
            return 0;
        } else {
            return set_errno_from_last_error();
        }
    } else {
        set_errno_value(9);
        return 0xFFFFFFFFLL;
    }
}

// Descriptor status with 32 bit times and size.
int64 _fstat32(char *text_1, int64 arg_1) {
    uint32 value_1;
    int16 value_2;
    uint64 value_3, value_4, value_5;
    uint8 buffer_1[4];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e35e0) {
        text_1 = aGetfileinforma;
        c_runtime_long_3e35d8 = (int64 (*)(uint64, uint64, uint64))find_builtin_windows_function(aGetfileinforma);
        c_runtime_byte_3e35e0 = 1;
    }
    if (value_1 <= 0x7F && c_runtime_long_3e2880[2 * value_1]) {
        if ((uint32)c_runtime_long_3e35d8(text_1, arg_1, buffer_1)) {
            AT(uint32, arg_1, 12) = 0;
            AT(uint64, arg_1, 4) = 0;
            value_2 = 16895;
            if ((buffer_1[0] & 0x10) == 0)
                value_2 = -32330;
            AT(uint16, arg_1, 6) = value_2;
            AT(uint16, arg_1, 8) = 1;
            AT(uint32, arg_1, 16) = 2;
            *(uint32 *)arg_1 = 2;
            AT(uint32, arg_1, 24) = value_4 / 0x989680 + 1240428288;
            AT(uint32, arg_1, 28) = value_5 / 0x989680 + 1240428288;
            AT(uint32, arg_1, 32) = value_3 / 0x989680 + 1240428288;
            return 0;
        } else {
            return set_errno_from_last_error();
        }
    } else {
        set_errno_value(9);
        return 0xFFFFFFFFLL;
    }
}

// Descriptor status with 32 bit times and 64 bit size.
int64 _fstat32i64(char *text_1, int64 arg_1) {
    uint32 value_1, value_6, value_7;
    int16 value_2;
    uint64 value_3, value_4, value_5;
    uint8 buffer_1[4];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e35f0) {
        text_1 = aGetfileinforma;
        c_runtime_long_3e35e8 = (int64 (*)(uint64, uint64, uint64))find_builtin_windows_function(aGetfileinforma);
        c_runtime_byte_3e35f0 = 1;
    }
    if (value_1 <= 0x7F && c_runtime_long_3e2880[2 * value_1]) {
        if ((uint32)c_runtime_long_3e35e8(text_1, arg_1, buffer_1)) {
            AT(uint128, arg_1, 32) = 0;
            AT(uint128, arg_1, 20) = 0;
            AT(uint128, arg_1, 4) = 0;
            value_2 = 16895;
            if ((buffer_1[0] & 0x10) == 0)
                value_2 = -32330;
            AT(uint16, arg_1, 6) = value_2;
            AT(uint16, arg_1, 8) = 1;
            AT(uint32, arg_1, 16) = 2;
            *(uint32 *)arg_1 = 2;
            AT(uint64, arg_1, 24) = ((uint64)value_6 << 32) | value_7;
            AT(uint32, arg_1, 32) = value_4 / 0x989680 + 1240428288;
            AT(uint32, arg_1, 36) = value_5 / 0x989680 + 1240428288;
            AT(uint32, arg_1, 40) = value_3 / 0x989680 + 1240428288;
            return 0;
        } else {
            return set_errno_from_last_error();
        }
    } else {
        set_errno_value(9);
        return 0xFFFFFFFFLL;
    }
}

// Checks that a narrow path exists.
int64 _access(char *text_1) {
    int64 value_1, result;
    uint64 strlen_2;
    int value_3;
    char *text_2;
    int64 (*value_2)(char *, uint64, int64, uint16 *);
    uint16 malloc_2[528];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_2 = text_1;
    if (c_runtime_byte_3e3600 == 1) {
        value_2 = (int64 (*)(char *, uint64, int64, uint16 *))c_runtime_long_3e35f8;
    } else {
        text_1 = aGetfileattribu;
        value_2 = (int64 (*)(char *, uint64, int64, uint16 *))find_builtin_windows_function(aGetfileattribu);
        c_runtime_long_3e35f8 = (int64)value_2;
        c_runtime_byte_3e3600 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_3 = value_2(text_1, strlen_2, value_1, malloc_2);
    result = 0;
    if (value_3 == -1)
        return set_errno_from_last_error();
    return result;
}

// Checks that a wide path exists.
int64 _waccess(char *text_1) {
    int64 value_1, value_2, result;
    int value_4;
    char *text_2;
    int64 (*value_3)(char *, int64, int64, uint16 *);
    uint16 buffer_1[528];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    text_2 = text_1;
    if (c_runtime_byte_3e3610 == 1) {
        value_3 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3608;
    } else {
        text_1 = aGetfileattribu;
        value_3 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aGetfileattribu);
        c_runtime_long_3e3608 = (int64)value_3;
        c_runtime_byte_3e3610 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_4 = value_3(text_1, value_2, value_1, buffer_1);
    result = 0;
    if (value_4 == -1)
        return set_errno_from_last_error();
    return result;
}

// Narrow existence check returning the error code.
int64 _access_s(int64 arg_1) {
    if ((uint32)_access((char *)arg_1))
        return *(uint32 *)_errno();
    else
        return 0;
}

// Wide existence check returning the error code.
int64 _waccess_s(int64 arg_1) {
    if ((uint32)_waccess((char *)arg_1))
        return *(uint32 *)_errno();
    else
        return 0;
}

// Deletes a file given by a narrow path.
int64 remove(char *text_1, int64 strlen_2, int64 arg_1) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 malloc_2[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3620 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3618;
    } else {
        text_1 = aDeletefilew_0;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aDeletefilew_0);
        c_runtime_long_3e3618 = (int64)value_1;
        c_runtime_byte_3e3620 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, arg_1, malloc_2);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Deletes a file given by a wide path.
int64 _wremove(char *text_1, int64 arg_1, int64 arg_2) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 buffer_1[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3630 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3628;
    } else {
        text_1 = aDeletefilew_0;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aDeletefilew_0);
        c_runtime_long_3e3628 = (int64)value_1;
        c_runtime_byte_3e3630 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_2 = value_1(text_1, arg_1, arg_2, buffer_1);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Moves a file, narrow paths.
int64 rename(char *text_1, int64 strlen_2) {
    bool value_2;
    int value_3;
    int64 result;
    char *text_2;
    char *text_3;
    int64 (*value_1)(char *, int64, uint16 *, uint16 *, int64);
    uint16 malloc_2[520];
    uint16 malloc_3[532];

    text_2 = (char *)strlen_2;
    text_3 = text_1;
    if (c_runtime_byte_3e3640 == 1) {
        value_1 = (int64 (*)(char *, int64, uint16 *, uint16 *, int64))c_runtime_long_3e3638;
    } else {
        text_1 = aMovefileexw_0;
        value_1 = (int64 (*)(char *, int64, uint16 *, uint16 *, int64))find_builtin_windows_function(aMovefileexw_0);
        c_runtime_long_3e3638 = (int64)value_1;
        c_runtime_byte_3e3640 = 1;
    }
    malloc_2[0] = 0;
    if (text_3) {
        strlen_2 = -1;
        do
            value_2 = text_3[++strlen_2] == 0;
        while (!value_2);
        text_1 = text_3;
        convert_utf8_to_utf16_a81b7(text_3, strlen_2, malloc_2, 0x208u);
    }
    malloc_3[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        do
            value_2 = text_2[++strlen_2] == 0;
        while (!value_2);
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_3, 0x208u);
    }
    value_3 = value_1(text_1, strlen_2, malloc_3, malloc_2, 2);
    result = 0;
    if (!value_3)
        return set_errno_from_last_error();
    return result;
}

// Moves a file, wide paths.
int64 _wrename(char *text_1, int64 arg_1) {
    bool value_2;
    int value_3;
    int64 result;
    char *text_2;
    char *text_3;
    int64 (*value_1)(char *, int64, uint16 *, uint16 *, int64);
    uint16 buffer_1[520];
    uint16 buffer_2[532];

    text_2 = (char *)arg_1;
    text_3 = text_1;
    if (c_runtime_byte_3e3650 == 1) {
        value_1 = (int64 (*)(char *, int64, uint16 *, uint16 *, int64))c_runtime_long_3e3648;
    } else {
        text_1 = aMovefileexw_0;
        value_1 = (int64 (*)(char *, int64, uint16 *, uint16 *, int64))find_builtin_windows_function(aMovefileexw_0);
        c_runtime_long_3e3648 = (int64)value_1;
        c_runtime_byte_3e3650 = 1;
    }
    buffer_1[0] = 0;
    if (text_3) {
        arg_1 = -1;
        do
            value_2 = *(uint16 *)&text_3[2 * arg_1++ + 2] == 0;
        while (!value_2);
        text_1 = text_3;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_3, arg_1, buffer_1, 520);
    }
    buffer_2[0] = 0;
    if (text_2) {
        arg_1 = -1;
        do
            value_2 = *(uint16 *)&text_2[2 * arg_1++ + 2] == 0;
        while (!value_2);
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_2, 520);
    }
    value_3 = value_1(text_1, arg_1, buffer_2, buffer_1, 2);
    result = 0;
    if (!value_3)
        return set_errno_from_last_error();
    return result;
}

// Creates a folder, narrow path.
int64 _mkdir(char *text_1) {
    uint64 strlen_2;
    uint32 value_2;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *);
    uint16 malloc_2[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3660 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *))c_runtime_long_3e3658;
    } else {
        text_1 = aCreatedirector_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *))find_builtin_windows_function(aCreatedirector_1);
        c_runtime_long_3e3658 = (int64)value_1;
        c_runtime_byte_3e3660 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = 0;
    if (!value_1(text_1, 0, 0, malloc_2))
        return (uint32)set_errno_from_last_error();
    return value_2;
}

// Creates a folder, wide path.
int64 _wmkdir(char *text_1) {
    int64 value_2;
    uint32 value_3;
    char *text_2;
    uint32 (*value_1)(char *, uint64, uint64, uint16 *);
    uint16 buffer_1[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3670 == 1) {
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *))c_runtime_long_3e3668;
    } else {
        text_1 = aCreatedirector_1;
        value_1 = (uint32 (*)(char *, uint64, uint64, uint16 *))find_builtin_windows_function(aCreatedirector_1);
        c_runtime_long_3e3668 = (int64)value_1;
        c_runtime_byte_3e3670 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        value_2 = -1;
        while (*(uint16 *)&text_2[2 * value_2++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, value_2, buffer_1, 520);
    }
    value_3 = 0;
    if (!value_1(text_1, 0, 0, buffer_1))
        return (uint32)set_errno_from_last_error();
    return value_3;
}

// Removes a folder, narrow path.
int64 _rmdir(char *text_1, int64 strlen_2, int64 arg_1) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 malloc_2[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3680 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3678;
    } else {
        text_1 = aRemovedirector_0;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aRemovedirector_0);
        c_runtime_long_3e3678 = (int64)value_1;
        c_runtime_byte_3e3680 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, arg_1, malloc_2);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Removes a folder, wide path.
int64 _wrmdir(char *text_1, int64 arg_1, int64 arg_2) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 buffer_1[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3690 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3688;
    } else {
        text_1 = aRemovedirector_0;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aRemovedirector_0);
        c_runtime_long_3e3688 = (int64)value_1;
        c_runtime_byte_3e3690 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_2 = value_1(text_1, arg_1, arg_2, buffer_1);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Returns the current folder as narrow text.
int64 _getcwd(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 value_3;
    uint64 value_4;
    uint32 (*value_2)(uint8 *, int64, uint8 *, int64);
    uint8 buffer_1[544];

    value_1 = arg_2;
    if (c_runtime_byte_3e36a0 == 1) {
        value_2 = (uint32 (*)(uint8 *, int64, uint8 *, int64))c_runtime_long_3e3698;
    } else {
        value_2 = (uint32 (*)(uint8 *, int64, uint8 *, int64))find_builtin_windows_function(aGetcurrentdire);
        c_runtime_long_3e3698 = (int64)value_2;
        c_runtime_byte_3e36a0 = 1;
    }
    value_3 = value_2(buffer_1, arg_2, buffer_1, 260);
    value_4 = 0;
    if (value_1 > 0)
        value_4 = (uint32)value_1;
    return return_path_as_narrow(buffer_1, value_3, arg_1, value_4);
}

// Converts a wide path into the given or a new narrow buffer.
int64 return_path_as_narrow(int64 arg_1, int64 arg_2, int64 malloc_2, uint64 utf16_to_utf8) {
    uint64 utf16_to_utf8_2, value_1;

    utf16_to_utf8_2 = convert_utf16_to_utf8_a7116(arg_1, arg_2, 0, 0);
    value_1 = utf16_to_utf8_2 + 1;
    if (malloc_2 && value_1 > utf16_to_utf8) {
        set_errno_value(34);
    } else {
        if (malloc_2)
            goto LABEL_9;
        if (value_1 > utf16_to_utf8)
            utf16_to_utf8 = utf16_to_utf8_2 + 1;
        malloc_2 = malloc_a8935(utf16_to_utf8);
        if (malloc_2) {
        LABEL_9:
            convert_utf16_to_utf8_a7116(arg_1, arg_2, malloc_2, value_1);
            return malloc_2;
        }
    }
    return 0;
}

// Returns the current folder as wide text.
int64 _wgetcwd(int64 arg_1, int64 arg_2) {
    int value_1;
    int64 value_3;
    uint64 value_4;
    uint32 (*value_2)(uint8 *, int64, uint8 *, int64);
    uint8 buffer_1[544];

    value_1 = arg_2;
    if (c_runtime_byte_3e36b0 == 1) {
        value_2 = (uint32 (*)(uint8 *, int64, uint8 *, int64))c_runtime_long_3e36a8;
    } else {
        value_2 = (uint32 (*)(uint8 *, int64, uint8 *, int64))find_builtin_windows_function(aGetcurrentdire);
        c_runtime_long_3e36a8 = (int64)value_2;
        c_runtime_byte_3e36b0 = 1;
    }
    value_3 = value_2(buffer_1, arg_2, buffer_1, 260);
    value_4 = 0;
    if (value_1 > 0)
        value_4 = (uint32)value_1;
    return return_path_as_wide(buffer_1, value_3, arg_1, value_4);
}

// Copies a wide path into the given or a new buffer.
int64 return_path_as_wide(int64 arg_1, int64 arg_2, int64 arg_3, uint64 arg_4) {
    int64 value_1;
    uint64 value_2;

    value_1 = ((int64 (*)(int64, int64, uint64, uint64))inside_a80b3)(arg_1, arg_2, 0, 0);
    value_2 = value_1 + 1;
    if (arg_3 && value_2 > arg_4) {
        set_errno_value(34);
    } else {
        if (arg_3)
            goto LABEL_9;
        if (value_2 > arg_4)
            arg_4 = value_1 + 1;
        arg_3 = malloc_a8935(2 * arg_4);
        if (arg_3) {
        LABEL_9:
            ((void (*)(int64, int64, int64, uint64))inside_a80b3)(arg_1, arg_2, arg_3, value_2);
            return arg_3;
        }
    }
    return 0;
}

// Changes the current folder, narrow path.
int64 _chdir(char *text_1, int64 strlen_2, int64 arg_1) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 malloc_2[528];

    text_2 = text_1;
    if (c_runtime_byte_3e36c0 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e36b8;
    } else {
        text_1 = aSetcurrentdire;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aSetcurrentdire);
        c_runtime_long_3e36b8 = (int64)value_1;
        c_runtime_byte_3e36c0 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, arg_1, malloc_2);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Changes the current folder, wide path.
int64 _wchdir(char *text_1, int64 arg_1, int64 arg_2) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 buffer_1[528];

    text_2 = text_1;
    if (c_runtime_byte_3e36d0 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e36c8;
    } else {
        text_1 = aSetcurrentdire;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aSetcurrentdire);
        c_runtime_long_3e36c8 = (int64)value_1;
        c_runtime_byte_3e36d0 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_2 = value_1(text_1, arg_1, arg_2, buffer_1);
    result = 0;
    if (!value_2)
        return set_errno_from_last_error();
    return result;
}

// Returns the full form of a narrow path.
int64 _fullpath(char *text_1, int64 strlen_2, int64 arg_1) {
    uint32 value_2;
    char *text_2;
    char *text_3;
    int64 (*value_1)(char *, int64, int64, uint16 *, uint8 *, uint64);
    uint8 buffer_1[1040];
    uint16 malloc_2[536];

    text_2 = (char *)strlen_2;
    text_3 = text_1;
    if (c_runtime_byte_3e36e0 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *, uint8 *, uint64))c_runtime_long_3e36d8;
    } else {
        text_1 = aGetfullpathnam;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *, uint8 *, uint64))find_builtin_windows_function(aGetfullpathnam);
        c_runtime_long_3e36d8 = (int64)value_1;
        c_runtime_byte_3e36e0 = 1;
    }
    malloc_2[0] = 0;
    if (strlen_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, 520, malloc_2, buffer_1, 0);
    if (value_2)
        return return_path_as_narrow(buffer_1, value_2, text_3, arg_1);
    set_errno_from_last_error();
    return 0;
}

// Returns the full form of a wide path.
int64 _wfullpath(char *text_1, int64 arg_1, uint64 arg_2) {
    uint32 value_2;
    char *text_2;
    char *text_3;
    int64 (*value_1)(char *, int64, int64, uint16 *, uint8 *, uint64);
    uint8 buffer_1[1040];
    uint16 buffer_2[536];

    text_2 = (char *)arg_1;
    text_3 = text_1;
    if (c_runtime_byte_3e36f0 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *, uint8 *, uint64))c_runtime_long_3e36e8;
    } else {
        text_1 = aGetfullpathnam;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *, uint8 *, uint64))find_builtin_windows_function(aGetfullpathnam);
        c_runtime_long_3e36e8 = (int64)value_1;
        c_runtime_byte_3e36f0 = 1;
    }
    buffer_2[0] = 0;
    if (arg_1) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_2, 520);
    }
    value_2 = value_1(text_1, arg_1, 520, buffer_2, buffer_1, 0);
    if (value_2)
        return return_path_as_wide(buffer_1, value_2, text_3, arg_2);
    set_errno_from_last_error();
    return 0;
}

// Starts a narrow file search with 64 bit times and size.
int64 _findfirst64(char *text_1, int64 strlen_2) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 malloc_2[520];
    uint8 buffer_1[616];

    value_1 = strlen_2;
    text_2 = text_1;
    if (c_runtime_byte_3e3700 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e36f8;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e36f8 = (int64)value_2;
        c_runtime_byte_3e3700 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_3 = value_2(text_1, strlen_2, buffer_1, malloc_2);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_find_data_64(buffer_1, value_1);
    return value_4;
}

// Converts a found file into the 64 bit narrow record.
int64 fill_find_data_64(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint64 value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint64, arg_2, 32) = ((uint64)AT(uint32, arg_1, 28) << 32) | AT(uint32, arg_1, 32);
    AT(uint64, arg_2, 8) = AT(uint64, arg_1, 4) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 16) = AT(uint64, arg_1, 12) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 24) = AT(uint64, arg_1, 20) / 0x989680uLL - 0x2B6109100LL;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    return convert_utf16_to_utf8_a7116(value_1, value_2, arg_2 + 40, 0x104u);
}

// Starts a wide file search with 64 bit times and size.
int64 _wfindfirst64(char *text_1, int64 arg_1) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 buffer_1[520];
    uint8 buffer_2[616];

    value_1 = arg_1;
    text_2 = text_1;
    if (c_runtime_byte_3e3710 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3708;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3708 = (int64)value_2;
        c_runtime_byte_3e3710 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_3 = value_2(text_1, arg_1, buffer_2, buffer_1);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_wide_find_data_64(buffer_2, value_1);
    return value_4;
}

// Converts a found file into the 64 bit wide record. Careful: it goes on inside of another function, and this C
// does not show what it hands over; the ELF uses the exact code.
void fill_wide_find_data_64(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint64, arg_2, 32) = ((uint64)AT(uint32, arg_1, 28) << 32) | AT(uint32, arg_1, 32);
    AT(uint64, arg_2, 8) = AT(uint64, arg_1, 4) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 16) = AT(uint64, arg_1, 12) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 24) = AT(uint64, arg_1, 20) / 0x989680uLL - 0x2B6109100LL;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    continue_at(inside_a80b3);
}

// Starts a narrow search with 64 bit times and 32 bit size.
int64 _findfirst64i32(char *text_1, int64 strlen_2) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 malloc_2[520];
    uint8 buffer_1[616];

    value_1 = strlen_2;
    text_2 = text_1;
    if (c_runtime_byte_3e3720 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3718;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3718 = (int64)value_2;
        c_runtime_byte_3e3720 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_3 = value_2(text_1, strlen_2, buffer_1, malloc_2);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_find_data_64i32(buffer_1, value_1);
    return value_4;
}

// Fills the narrow record with 64 bit times and 32 bit size.
int64 fill_find_data_64i32(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint64 value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint32, arg_2, 32) = AT(uint32, arg_1, 32);
    AT(uint64, arg_2, 8) = AT(uint64, arg_1, 4) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 16) = AT(uint64, arg_1, 12) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 24) = AT(uint64, arg_1, 20) / 0x989680uLL - 0x2B6109100LL;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    return convert_utf16_to_utf8_a7116(value_1, value_2, arg_2 + 36, 0x104u);
}

// Starts a wide search with 64 bit times and 32 bit size.
int64 _wfindfirst64i32(char *text_1, int64 arg_1) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 buffer_1[520];
    uint8 buffer_2[616];

    value_1 = arg_1;
    text_2 = text_1;
    if (c_runtime_byte_3e3730 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3728;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3728 = (int64)value_2;
        c_runtime_byte_3e3730 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_3 = value_2(text_1, arg_1, buffer_2, buffer_1);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_wide_find_data_64i32(buffer_2, value_1);
    return value_4;
}

// Fills the wide record with 64 bit times and 32 bit size. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void fill_wide_find_data_64i32(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint32, arg_2, 32) = AT(uint32, arg_1, 32);
    AT(uint64, arg_2, 8) = AT(uint64, arg_1, 4) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 16) = AT(uint64, arg_1, 12) / 0x989680uLL - 0x2B6109100LL;
    AT(uint64, arg_2, 24) = AT(uint64, arg_1, 20) / 0x989680uLL - 0x2B6109100LL;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    continue_at(inside_a80b3);
}

// Starts a narrow search with 32 bit times and size.
int64 _findfirst32(char *text_1, int64 strlen_2) {
    int64 value_2, value_3;
    uint32 *pointer_1;
    char *text_2;
    int64 (*value_1)(char *, int64, uint8 *, uint16 *);
    uint16 malloc_2[520];
    uint8 buffer_1[616];

    pointer_1 = (uint32 *)strlen_2;
    text_2 = text_1;
    if (c_runtime_byte_3e3740 == 1) {
        value_1 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3738;
    } else {
        text_1 = aFindfirstfilew;
        value_1 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3738 = (int64)value_1;
        c_runtime_byte_3e3740 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, buffer_1, malloc_2);
    if (value_2 == -1)
        return (int)set_errno_from_last_error();
    value_3 = value_2;
    fill_find_data_32(buffer_1, pointer_1);
    return value_3;
}

// Fills the 32 bit narrow find record.
int64 fill_find_data_32(int64 arg_1, uint32 *pointer_1) {
    int64 value_1;
    uint64 value_2;

    *pointer_1 = *(uint32 *)arg_1;
    pointer_1[4] = AT(uint32, arg_1, 32);
    pointer_1[1] = AT(uint64, arg_1, 4) / 0x989680uLL + 1240428288;
    pointer_1[2] = AT(uint64, arg_1, 12) / 0x989680uLL + 1240428288;
    pointer_1[3] = AT(uint64, arg_1, 20) / 0x989680uLL + 1240428288;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    return convert_utf16_to_utf8_a7116(value_1, value_2, (int64)(pointer_1 + 5), 0x104u);
}

// Starts a wide search with 32 bit times and size.
int64 _wfindfirst32(char *text_1, int64 arg_1) {
    int64 value_2, value_3;
    uint32 *pointer_1;
    char *text_2;
    int64 (*value_1)(char *, int64, uint8 *, uint16 *);
    uint16 buffer_1[520];
    uint8 buffer_2[616];

    pointer_1 = (uint32 *)arg_1;
    text_2 = text_1;
    if (c_runtime_byte_3e3750 == 1) {
        value_1 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3748;
    } else {
        text_1 = aFindfirstfilew;
        value_1 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3748 = (int64)value_1;
        c_runtime_byte_3e3750 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_2 = value_1(text_1, arg_1, buffer_2, buffer_1);
    if (value_2 == -1)
        return (int)set_errno_from_last_error();
    value_3 = value_2;
    fill_wide_find_data_32(buffer_2, pointer_1);
    return value_3;
}

// Fills the 32 bit wide find record. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
void fill_wide_find_data_32(int64 arg_1, uint32 *pointer_1) {
    int64 value_1, value_2;

    *pointer_1 = *(uint32 *)arg_1;
    pointer_1[4] = AT(uint32, arg_1, 32);
    pointer_1[1] = AT(uint64, arg_1, 4) / 0x989680uLL + 1240428288;
    pointer_1[2] = AT(uint64, arg_1, 12) / 0x989680uLL + 1240428288;
    pointer_1[3] = AT(uint64, arg_1, 20) / 0x989680uLL + 1240428288;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    continue_at(inside_a80b3);
}

// Starts a narrow search with 32 bit times and 64 bit size.
int64 _findfirst32i64(char *text_1, int64 strlen_2) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 malloc_2[520];
    uint8 buffer_1[616];

    value_1 = strlen_2;
    text_2 = text_1;
    if (c_runtime_byte_3e3760 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3758;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3758 = (int64)value_2;
        c_runtime_byte_3e3760 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_3 = value_2(text_1, strlen_2, buffer_1, malloc_2);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_find_data_32i64(buffer_1, value_1);
    return value_4;
}

// Fills the narrow record with 32 bit times and 64 bit size.
int64 fill_find_data_32i64(int64 arg_1, int64 arg_2) {
    int64 value_1;
    uint64 value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint64, arg_2, 16) = ((uint64)AT(uint32, arg_1, 28) << 32) | AT(uint32, arg_1, 32);
    AT(uint32, arg_2, 4) = AT(uint64, arg_1, 4) / 0x989680uLL + 1240428288;
    AT(uint32, arg_2, 8) = AT(uint64, arg_1, 12) / 0x989680uLL + 1240428288;
    AT(uint32, arg_2, 12) = AT(uint64, arg_1, 20) / 0x989680uLL + 1240428288;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    return convert_utf16_to_utf8_a7116(value_1, value_2, arg_2 + 24, 0x104u);
}

// Starts a wide search with 32 bit times and 64 bit size.
int64 _wfindfirst32i64(char *text_1, int64 arg_1) {
    int64 value_1, value_3, value_4;
    char *text_2;
    int64 (*value_2)(char *, int64, uint8 *, uint16 *);
    uint16 buffer_1[520];
    uint8 buffer_2[616];

    value_1 = arg_1;
    text_2 = text_1;
    if (c_runtime_byte_3e3770 == 1) {
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))c_runtime_long_3e3768;
    } else {
        text_1 = aFindfirstfilew;
        value_2 = (int64 (*)(char *, int64, uint8 *, uint16 *))find_builtin_windows_function(aFindfirstfilew);
        c_runtime_long_3e3768 = (int64)value_2;
        c_runtime_byte_3e3770 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_3 = value_2(text_1, arg_1, buffer_2, buffer_1);
    if (value_3 == -1)
        return (int)set_errno_from_last_error();
    value_4 = value_3;
    fill_wide_find_data_32i64(buffer_2, value_1);
    return value_4;
}

// Fills the wide record with 32 bit times and 64 bit size. Careful: it goes on inside of another function, and
// this C does not show what it hands over; the ELF uses the exact code.
void fill_wide_find_data_32i64(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;

    *(uint32 *)arg_2 = *(uint32 *)arg_1;
    AT(uint64, arg_2, 16) = ((uint64)AT(uint32, arg_1, 28) << 32) | AT(uint32, arg_1, 32);
    AT(uint32, arg_2, 4) = AT(uint64, arg_1, 4) / 0x989680uLL + 1240428288;
    AT(uint32, arg_2, 8) = AT(uint64, arg_1, 12) / 0x989680uLL + 1240428288;
    AT(uint32, arg_2, 12) = AT(uint64, arg_1, 20) / 0x989680uLL + 1240428288;
    value_1 = arg_1 + 44;
    value_2 = -1;
    while (*(uint16 *)(value_1 + 2 * value_2++ + 2) != 0)
        ;
    continue_at(inside_a80b3);
}

// Gets the next narrow 64 bit find result.
int64 _findnext64(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e3780 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e3778;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e3778 = (int64)value_1;
        c_runtime_byte_3e3780 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_find_data_64(buffer_1, arg_1);
    return 0;
}

// Gets the next wide 64 bit find result.
int64 _wfindnext64(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e3790 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e3788;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e3788 = (int64)value_1;
        c_runtime_byte_3e3790 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_wide_find_data_64(buffer_1, arg_1);
    return 0;
}

// Gets the next narrow 64i32 find result.
int64 _findnext64i32(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37a0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e3798;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e3798 = (int64)value_1;
        c_runtime_byte_3e37a0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_find_data_64i32(buffer_1, arg_1);
    return 0;
}

// Gets the next wide 64i32 find result.
int64 _wfindnext64i32(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37b0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e37a8;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e37a8 = (int64)value_1;
        c_runtime_byte_3e37b0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_wide_find_data_64i32(buffer_1, arg_1);
    return 0;
}

// Gets the next narrow 32 bit find result.
int64 _findnext32(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37c0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e37b8;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e37b8 = (int64)value_1;
        c_runtime_byte_3e37c0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_find_data_32(buffer_1, (uint32 *)arg_1);
    return 0;
}

// Gets the next wide 32 bit find result.
int64 _wfindnext32(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37d0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e37c8;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e37c8 = (int64)value_1;
        c_runtime_byte_3e37d0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_wide_find_data_32(buffer_1, (uint32 *)arg_1);
    return 0;
}

// Gets the next narrow 32i64 find result.
int64 _findnext32i64(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37e0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e37d8;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e37d8 = (int64)value_1;
        c_runtime_byte_3e37e0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_find_data_32i64(buffer_1, arg_1);
    return 0;
}

// Gets the next wide 32i64 find result.
int64 _wfindnext32i64(char *text_1, int64 arg_1) {
    char *text_2;
    uint32 (*value_1)(char *, int64, uint8 *, char *);
    uint8 buffer_1[608];

    text_2 = text_1;
    if (c_runtime_byte_3e37f0 == 1) {
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))c_runtime_long_3e37e8;
    } else {
        text_1 = aFindnextfilew;
        value_1 = (uint32 (*)(char *, int64, uint8 *, char *))find_builtin_windows_function(aFindnextfilew);
        c_runtime_long_3e37e8 = (int64)value_1;
        c_runtime_byte_3e37f0 = 1;
    }
    if (!value_1(text_1, arg_1, buffer_1, text_2))
        return set_errno_from_last_error();
    fill_wide_find_data_32i64(buffer_1, arg_1);
    return 0;
}

// Returns the array of standard streams.
void *__iob_func(void) {
    return &c_runtime_data_1f7e40;
}

// Closes a file search.
int64 _findclose(char *text_1, int64 arg_1, int64 arg_2) {
    char *text_2;
    uint32 (*value_1)(char *, int64, int64, char *);

    text_2 = text_1;
    if (c_runtime_byte_3e3800 == 1) {
        value_1 = (uint32 (*)(char *, int64, int64, char *))c_runtime_long_3e37f8;
    } else {
        text_1 = aFindclose;
        value_1 = (uint32 (*)(char *, int64, int64, char *))find_builtin_windows_function(aFindclose);
        c_runtime_long_3e37f8 = (int64)value_1;
        c_runtime_byte_3e3800 = 1;
    }
    if (value_1(text_1, arg_1, arg_2, text_2))
        return 0;
    else
        return set_errno_from_last_error();
}

// Opens a narrow path and sets its file times.
int64 _utime64(int64 arg_1, int64 arg_2) {
    int descriptor_narrow;
    uint32 descriptor_narrow_2, set_file_times;

    descriptor_narrow = open_descriptor_narrow(arg_1, 2u);
    if (descriptor_narrow < 0)
        return 0xFFFFFFFFLL;
    descriptor_narrow_2 = descriptor_narrow;
    set_file_times = set_file_times_from_64bit((char *)(uint32)descriptor_narrow, arg_2);
    close_descriptor((char *)descriptor_narrow_2);
    return set_file_times;
}

// Probably: sets the times of a descriptor, apparently from 64 bit values.
int64 set_file_times_from_64bit(char *text_1, int64 arg_1) {
    uint32 value_1, value_3;
    int64 value_2, return_zero_heap_status_2;
    int64 *pointer_1;
    uint64 buffer_1[3];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e3810) {
        text_1 = aSetfiletime;
        c_runtime_long_3e3808 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aSetfiletime);
        c_runtime_byte_3e3810 = 1;
    }
    if (value_1 <= 0x7F && (value_2 = 2LL * value_1, c_runtime_long_3e2880[value_2])) {
        pointer_1 = &c_runtime_long_3e2880[value_2];
    } else {
        text_1 = (uint8 *)(0x8LL + 1);
        set_errno_value(9);
        pointer_1 = 0;
    }
    if (arg_1)
        return_zero_heap_status_2 = AT(uint64, arg_1, 8);
    else
        return_zero_heap_status_2 = return_zero_heap_status() / 1000000;
    buffer_1[0] = 10000000 * return_zero_heap_status_2 + 116444736000000000LL;
    if (pointer_1) {
        value_3 = 0;
        if (!(uint32)c_runtime_long_3e3808(text_1, 0, 0, *pointer_1, buffer_1, buffer_1))
            return (uint32)set_errno_from_last_error();
    } else {
        return (uint32)-1;
    }
    return value_3;
}

// Opens a wide path and sets its file times.
int64 _wutime64(int64 arg_1, int64 arg_2) {
    int descriptor_wide;
    uint32 descriptor_wide_2, set_file_times;

    descriptor_wide = open_descriptor_wide(arg_1, 2u);
    if (descriptor_wide < 0)
        return 0xFFFFFFFFLL;
    descriptor_wide_2 = descriptor_wide;
    set_file_times = set_file_times_from_64bit((char *)(uint32)descriptor_wide, arg_2);
    close_descriptor((char *)descriptor_wide_2);
    return set_file_times;
}

// Probably: opens a narrow path and sets times from the second time layout.
int64 _utime32(int64 arg_1, int64 arg_2) {
    int descriptor_narrow;
    uint32 descriptor_narrow_2, set_file_times;

    descriptor_narrow = open_descriptor_narrow(arg_1, 2u);
    if (descriptor_narrow < 0)
        return 0xFFFFFFFFLL;
    descriptor_narrow_2 = descriptor_narrow;
    set_file_times = set_file_times_from_32bit((char *)(uint32)descriptor_narrow, arg_2);
    close_descriptor((char *)descriptor_narrow_2);
    return set_file_times;
}

// Probably: sets the times of a descriptor, apparently from 32 bit values.
int64 set_file_times_from_32bit(char *text_1, int64 arg_1) {
    uint32 value_1, value_3;
    int64 value_2, return_zero_heap_status_2;
    int64 *pointer_1;
    uint64 buffer_1[3];

    value_1 = (uint32)text_1;
    if (!c_runtime_byte_3e3820) {
        text_1 = aSetfiletime;
        c_runtime_long_3e3818 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aSetfiletime);
        c_runtime_byte_3e3820 = 1;
    }
    if (value_1 <= 0x7F && (value_2 = 2LL * value_1, c_runtime_long_3e2880[value_2])) {
        pointer_1 = &c_runtime_long_3e2880[value_2];
    } else {
        text_1 = (uint8 *)(0x8LL + 1);
        set_errno_value(9);
        pointer_1 = 0;
    }
    if (arg_1)
        return_zero_heap_status_2 = AT(int, arg_1, 4);
    else
        return_zero_heap_status_2 = return_zero_heap_status() / 1000000;
    buffer_1[0] = 10000000 * return_zero_heap_status_2 + 116444736000000000LL;
    if (pointer_1) {
        value_3 = 0;
        if (!(uint32)c_runtime_long_3e3818(text_1, 0, 0, *pointer_1, buffer_1, buffer_1))
            return (uint32)set_errno_from_last_error();
    } else {
        return (uint32)-1;
    }
    return value_3;
}

// Probably: opens a wide path and sets times from the second time layout.
int64 _wutime32(int64 arg_1, int64 arg_2) {
    int descriptor_wide;
    uint32 descriptor_wide_2, set_file_times;

    descriptor_wide = open_descriptor_wide(arg_1, 2u);
    if (descriptor_wide < 0)
        return 0xFFFFFFFFLL;
    descriptor_wide_2 = descriptor_wide;
    set_file_times = set_file_times_from_32bit((char *)(uint32)descriptor_wide, arg_2);
    close_descriptor((char *)descriptor_wide_2);
    return set_file_times;
}

// Checks that a narrow path exists and reports success.
int64 _chmod(char *text_1, int64 strlen_2, int64 arg_1) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 malloc_2[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3830 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3828;
    } else {
        text_1 = aGetfileattribu;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aGetfileattribu);
        c_runtime_long_3e3828 = (int64)value_1;
        c_runtime_byte_3e3830 = 1;
    }
    malloc_2[0] = 0;
    if (text_2) {
        strlen_2 = -1;
        while (text_2[++strlen_2] != 0)
            ;
        text_1 = text_2;
        convert_utf8_to_utf16_a81b7(text_2, strlen_2, malloc_2, 0x208u);
    }
    value_2 = value_1(text_1, strlen_2, arg_1, malloc_2);
    result = 0;
    if (value_2 == -1)
        return set_errno_from_last_error();
    return result;
}

// Checks that a wide path exists and reports success.
int64 _wchmod(char *text_1, int64 arg_1, int64 arg_2) {
    int value_2;
    int64 result;
    char *text_2;
    int64 (*value_1)(char *, int64, int64, uint16 *);
    uint16 buffer_1[528];

    text_2 = text_1;
    if (c_runtime_byte_3e3840 == 1) {
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))c_runtime_long_3e3838;
    } else {
        text_1 = aGetfileattribu;
        value_1 = (int64 (*)(char *, int64, int64, uint16 *))find_builtin_windows_function(aGetfileattribu);
        c_runtime_long_3e3838 = (int64)value_1;
        c_runtime_byte_3e3840 = 1;
    }
    buffer_1[0] = 0;
    if (text_2) {
        arg_1 = -1;
        while (*(uint16 *)&text_2[2 * arg_1++ + 2] != 0)
            ;
        text_1 = text_2;
        ((void (*)(char *, int64, uint16 *, int64))inside_a80b3)(text_2, arg_1, buffer_1, 520);
    }
    value_2 = value_1(text_1, arg_1, arg_2, buffer_1);
    result = 0;
    if (value_2 == -1)
        return set_errno_from_last_error();
    return result;
}

// Swaps the stored permission mask.
int64 _umask(int arg_1) {
    int64 result;

    result = (uint32)c_runtime_int_3e3844;
    c_runtime_int_3e3844 = arg_1;
    return result;
}

// Checked swap of the permission mask.
int64 _umask_s(int arg_1, int *pointer_1) {
    int value_1;

    if (!pointer_1)
        return set_errno_value(22);
    value_1 = c_runtime_int_3e3844;
    c_runtime_int_3e3844 = arg_1;
    *pointer_1 = value_1;
    return 0;
}

extern _UNKNOWN inside_ef6b9;

// Accepts only the current drive or C. Careful: it goes on inside of another function, and this C does not show
// what it hands over; the ELF uses the exact code.
int64 _chdrive(int arg_1) {
    if (!arg_1 || arg_1 == 3)
        continue_at(inside_ef6b9);
    return report_unknown_drive();
}

// Returns minus one.
int64 report_unknown_drive(void) {
    set_errno_value(13);
    return 0xFFFFFFFFLL;
}

// Returns drive number three, C.
int64 _getdrive(void) {
    return 3;
}

// Returns the bit mask with only drive C.
int64 _getdrives(void) {
    return 4;
}

// Returns free space figures for drive C.
int64 _getdiskfree(char *text_1, int64 arg_1) {
    int value_1;
    int64 result;

    value_1 = (int)text_1;
    if (!c_runtime_byte_3e3850) {
        text_1 = aGetdiskfreespa_1;
        c_runtime_long_3e3848 = (int64 (*)(uint64, uint64, uint64, uint64, uint64, uint64))find_builtin_windows_function(aGetdiskfreespa_1);
        c_runtime_byte_3e3850 = 1;
    }
    if (!arg_1)
        return set_errno_value(22);
    if (value_1 == 3 || (result = 15, !value_1)) {
        c_runtime_long_3e3848(text_1, arg_1, arg_1 + 8, aC_1, arg_1 + 12, arg_1 + 4);
        return 0;
    }
    return result;
}

// Returns the current folder of drive C, narrow.
int64 _getdcwd(int64 arg_1, int64 arg_2, int64 arg_3) {
    if ((uint32)arg_1 && (uint32)arg_1 != 3)
        return report_no_folder_narrow();
    else
        return _getcwd(arg_2, (uint32)arg_3);
}

// Returns null for another drive.
int64 report_no_folder_narrow(void) {
    set_errno_value(13);
    return 0;
}

// Returns the current folder of drive C, wide.
int64 _wgetdcwd(int64 arg_1, int64 arg_2, int64 arg_3) {
    if ((uint32)arg_1 && (uint32)arg_1 != 3)
        return report_no_folder_wide();
    else
        return _wgetcwd(arg_2, (uint32)arg_3);
}

// Returns null for another drive.
int64 report_no_folder_wide(void) {
    set_errno_value(13);
    return 0;
}

// Returns the id of this thread.
int64 __threadid(void) {
    return *(uint32 *)(get_current_thread_block() + 7816);
}

// Returns the current thread handle.
int64 __threadhandle(void) {
    int64 (*value_1)(void);

    value_1 = (int64 (*)(void))find_builtin_windows_function(aGetcurrentthre_0);
    return value_1();
}

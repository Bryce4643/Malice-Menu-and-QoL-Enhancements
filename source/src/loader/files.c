// ============================================================================
//  Files
//  Creates the data folders, reads and writes files safely, keeps attempt
//  counters and lists music folders.
//
//  In this file:
//    Data Folders                                 2
//    Reading And Writing                          4
//    Attempt Counters                             2
//    Safe Names                                   3
//    Music Folders                                4
//    Built Again For Game 1.003.001               8
// ============================================================================

#include "functions.h"

// ============================================================================
//  Data Folders
// ============================================================================

// Moves an old data file to its new place, keeping both if the new one exists.
int64 move_file_to_folder(char *old, char *text, char *s) {
    int value_1, value_2, value_3, value_6, value_7;
    int64 result, value_4, value_5;
    uint32 value_8;
    char *text_2;
    char *text_1;
    char *text_3;
    uint64 buffer_1[30];
    char sa[256];
    uint64 buf[22];

    text_2 = text;
    text_1 = old;
    sa[0] = 0;
    value_1 = lstat(old, buf);
    result = 0;
    if (value_1 || LOW_INT16(buf[1]) > -28673) {
    LABEL_22:
        *s = 0;
        if ((int)result >= 0)
            return result;
        goto LABEL_23;
    }
    if (!lstat(text, &buffer_1[15])) {
        buf[15] = old;
        buf[16] = s;
        snprintf(sa, 0x100u, "%s.old", text);
        if (!lstat(sa, buffer_1) || *__error() != 2) {
            value_3 = 2;
            while (1) {
                snprintf(sa, 0x100u, "%s.old%d", text, value_3);
                if (lstat(sa, buffer_1)) {
                    if (*__error() == 2)
                        break;
                }
                if (++value_3 == 100) {
                    text_2 = text;
                    text_1 = (char *)buf[15];
                    s = (char *)buf[16];
                    result = 4294967279LL;
                    goto LABEL_22;
                }
            }
        }
        value_4 = buf[7];
        value_5 = buffer_1[22];
        if (buf[5] > buf[7])
            value_4 = buf[5];
        if (buffer_1[20] > buffer_1[22])
            value_5 = buffer_1[20];
        if (value_4 <= value_5) {
            text_1 = (char *)buf[15];
            text_2 = text;
            if (!rename((char *)buf[15], sa)) {
                s = (char *)buf[16];
                *(uint8 *)buf[16] = 0;
                goto LABEL_35;
            }
        } else {
            text_2 = text;
            value_6 = rename(text, sa);
            text_1 = (char *)buf[15];
            if (!value_6) {
                if (!rename((char *)buf[15], text)) {
                    s = (char *)buf[16];
                    *(uint8 *)buf[16] = 0;
                    goto LABEL_37;
                }
                value_7 = *__error();
                rename(sa, text);
                value_2 = value_7;
                goto LABEL_27;
            }
        }
        value_2 = *__error();
    LABEL_27:
        s = (char *)buf[16];
        goto LABEL_28;
    }
    if (*__error() == 2 && !rename(old, text)) {
        *s = 0;
    LABEL_31:
        snprintf(s, 0x2BCu, "folders: moved %s -> %s", text_1, text_2);
        return 1;
    }
    value_2 = *__error();
LABEL_28:
    *s = 0;
    switch (value_2) {
    case -3:
    LABEL_35:
        snprintf(s, 0x2BCu, "folders: %s is the newer one and stays in use; %s kept as %s", text_2, text_1, sa);
        return 3;
    case -2:
    LABEL_37:
        snprintf(s, 0x2BCu, "folders: moved %s -> %s (the newer one); the file that was there is kept as %s", text_1, text_2, sa);
        return 2;
    case -1:
        goto LABEL_31;
    }
    result = (uint32)-value_2;
    if ((int)result < 0) {
    LABEL_23:
        text_3 = s;
        value_8 = result;
        snprintf(text_3, 0x2BCu, "folders: %s NOT moved to %s (errno %d): it stays there and is not read", text_1, text_2, -(int)result);
        return value_8;
    }
    return result;
}

// Creates all of Leonida's folders under /data.
int create_data_folders(void) {
    mkdir("/data/leonida", 0x1FFu);
    mkdir("/data/leonida/config", 0x1FFu);
    mkdir("/data/leonida/lang", 0x1FFu);
    mkdir("/data/leonida/logs", 0x1FFu);
    mkdir("/data/leonida/data", 0x1FFu);
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    mkdir("/data/leonida/images", 0x1FFu);
    mkdir("/data/leonida/replays", 0x1FFu);
    mkdir("/data/leonida/plugins", 0x1FFu);
    mkdir("/data/leonida/plugins/lua4u", 0x1FFu);
    mkdir("/data/leonida/handling", 0x1FFu);
    mkdir("/data/leonida/run", 0x1FFu);
    mkdir("/data/leonida/mods", 0x1FFu);
    mkdir("/data/leonida/mods/thirdparty", 0x1FFu);
    mkdir("/data/leonida/mods/thirdparty/asi", 0x1FFu);
    return mkdir("/data/leonida/mods/thirdparty/dll", 0x1FFu);
}

// ============================================================================
//  Reading And Writing
// ============================================================================

// Writes a file through a temporary copy and renames it into place.
int64 write_file_atomically(char *text, void *buf, int arg_1) {
    int value_1, value_2, value_4, value_5;
    int64 value_3;
    char s[144];

    snprintf(s, 0x60u, "%s.tmp", text);
    value_1 = open(s, 1537, 438);
    if (value_1 < 0) {
        if (*__error() != 2)
            return (uint32) - *__error();
        create_data_folders();
        value_1 = open(s, 1537, 438);
        if (value_1 < 0)
            return (uint32) - *__error();
    }
    value_2 = value_1;
    value_3 = write(value_1, buf, arg_1);
    value_4 = fsync(value_2);
    value_5 = close(value_2);
    if (value_3 == arg_1 && !(value_4 | value_5)) {
        if (!rename(s, text))
            return 0;
        return (uint32) - *__error();
    }
    remove(s);
    return 4294967291LL;
}

// Reads a file of at most 64 KB and terminates it.
int64 read_xml_file(const char *text_1, void *pointer_1, uint64 *pointer_2) {
    int value_1;
    int64 result;
    uint32 *pointer_3;
    uint32 *pointer_4;

    pointer_3 = fopen(text_1, "rb");
    *pointer_2 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    *pointer_2 = fread(pointer_1, 1u, 0x10001u, pointer_3);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    result = 4294967291LL;
    if (!value_1) {
        result = 4294967269LL;
        if (*pointer_2 <= 0x10000) {
            result = 0;
            *((uint8 *)pointer_1 + *pointer_2) = 0;
        }
    }
    return result;
}

// Reads a file up to a size limit and terminates it.
int64 read_text_file_limited(const char *text_1, void *pointer_1, uint64 *pointer_2, uint64 arg_1) {
    int value_1;
    int64 result;
    uint32 *pointer_3;
    uint32 *pointer_4;

    pointer_3 = fopen(text_1, "rb");
    *pointer_2 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    *pointer_2 = fread(pointer_1, 1u, arg_1 + 1, pointer_3);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    result = 4294967291LL;
    if (!value_1) {
        result = 4294967269LL;
        if (*pointer_2 <= arg_1) {
            result = 0;
            *((uint8 *)pointer_1 + *pointer_2) = 0;
        }
    }
    return result;
}

// Reads a whole file into memory if it is within a size limit.
uint8 *read_small_file(const char *text_1, int64 arg_1, int64 *pointer_1) {
    int64 value_2;
    void *pointer_2;
    void *pointer_3;
    uint8 *value_1;
    uint8 *malloc_thunk_2;
    int64 *pointer_4;

    pointer_2 = fopen(text_1, "rb");
    if (!pointer_2)
        return 0;
    pointer_3 = pointer_2;
    value_1 = 0;
    if (!fseek(pointer_2, 0, 2)) {
        pointer_4 = pointer_1;
        value_2 = ftell(pointer_3);
        value_1 = 0;
        if (value_2 <= 0 || value_2 > arg_1 || fseek(pointer_3, 0, 0))
            goto LABEL_5;
        malloc_thunk_2 = (uint8 *)malloc_thunk(value_2 + 1);
        if (malloc_thunk_2) {
            value_1 = malloc_thunk_2;
            if (fread(malloc_thunk_2, 1u, value_2, pointer_3) == value_2) {
                value_1[value_2] = 0;
                *pointer_4 = value_2;
                goto LABEL_8;
            }
        } else {
            value_1 = 0;
        }
    LABEL_5:
        if (value_2 > arg_1)
            write_airplay_logf("player: %s over %ld KB: ignored", (char)pointer_4);
        free_thunk(value_1);
        value_1 = 0;
    }
LABEL_8:
    fclose(pointer_3);
    return value_1;
}

// ============================================================================
//  Attempt Counters
// ============================================================================

// Reads a small attempt counter from a file, limited to 99.
int64 read_counter_file(const char *text_1) {
    int64 result;
    int value_1;
    void *pointer_1;
    void *pointer_2;

    pointer_1 = fopen(text_1, "r");
    value_1 = 0;
    if (!pointer_1)
        return 0;
    pointer_2 = pointer_1;
    if (fscanf(pointer_1, "%d", &value_1) != 1 || value_1 <= 0)
        value_1 = 1;
    fclose(pointer_2);
    result = 99;
    if (value_1 < 99)
        return (uint32)value_1;
    return result;
}

// Adds one to the counter kept in a file and saves it.
int64 increment_counter_file(char *text) {
    int value_1, value_2, value_3;
    void *pointer_1;
    void *pointer_2;
    char s[8];

    pointer_1 = fopen(text, "r");
    value_3 = 0;
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (fscanf(pointer_1, "%d", &value_3) != 1 || value_3 <= 0)
            value_3 = 1;
        fclose(pointer_2);
        value_1 = 99;
        if (value_3 < 99)
            value_1 = value_3;
        value_2 = value_1 + 1;
    } else {
        value_2 = 1;
    }
    snprintf(s, 8u, "%d\n", value_2);
    return ((int64 (*)())write_file_atomically)(text, s);
}

// ============================================================================
//  Safe Names
// ============================================================================

// Turns a display name into a safe file name with a fallback.
uint8 *make_safe_file_name(uint8 *pointer_1, uint8 *pointer_2, int64 text) {
    uint8 value_1;
    int64 value_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *result;

    value_1 = *pointer_2;
    pointer_3 = pointer_1;
    if (*pointer_2) {
        pointer_4 = pointer_2 + 1;
        value_2 = 0;
        pointer_3 = pointer_1;
        while (1) {
            if ((value_1 | 0x20u) - 97 < 0x1A)
                goto LABEL_4;
            if ((value_1 & 0xC0) != 0x80) {
                if ((uint8)(value_1 - 48) < 0xAu || value_1 == 95 || value_1 == 45)
                    goto LABEL_4;
                if (value_1 != 32) {
                    value_1 = 95;
                    if (value_2 && *(pointer_3 - 1) == 95)
                        goto LABEL_6;
                LABEL_4:
                    ++value_2;
                    *pointer_3 = value_1;
                    goto LABEL_6;
                }
                if (value_2) {
                    value_1 = 32;
                    if (*(pointer_3 - 1) != 32)
                        goto LABEL_4;
                } else {
                    value_2 = 0;
                }
            }
        LABEL_6:
            value_1 = *pointer_4;
            pointer_3 = &pointer_1[value_2];
            if (*pointer_4) {
                ++pointer_4;
                if (value_2 < 40)
                    continue;
            }
            goto LABEL_21;
        }
    }
    do {
    LABEL_21:
        result = pointer_3;
        if (pointer_3 <= pointer_1)
            break;
        --pointer_3;
    } while (*(result - 1) == 32);
    if (result == pointer_1)
        result = (uint8 *)stpcpy(pointer_1, text);
    *result = 0;
    return result;
}

// Checks for a safe .mp3 or .flac file name.
int64 is_station_song_name(const char *text, int arg_1) {
    uint64 value_1, value_2;
    char value_3, value_5;
    uint32 value_4;
    bool strcasecmp_2;
    char *text_1;

    value_1 = strlen(text);
    value_2 = value_1;
    value_3 = 0;
    if (value_1 >= 5) {
        if (!strcasecmp(&text[value_1 - 4], ".mp3")) {
            value_3 = 1;
        } else {
            value_3 = 0;
            value_4 = 0;
            if (value_2 != 5 && arg_1 == 2) {
                strcasecmp_2 = strcasecmp(&text[value_2 - 5], ".flac") == 0;
                value_5 = *text;
                value_3 = strcasecmp_2;
                if (*text == 46)
                    return value_4;
            LABEL_12:
                value_4 = 0;
                if (value_2 > 0x7F || !value_3)
                    return value_4;
                goto LABEL_14;
            }
        }
    }
    value_5 = *text;
    if (*text == 46)
        return 0;
    if (arg_1 != 1)
        goto LABEL_12;
    value_4 = 0;
    if (value_2 > 0x3F)
        return value_4;
LABEL_14:
    if (value_5) {
        text_1 = text + 1;
        value_4 = 0;
        while ((uint8)value_5 >= 0x20u && !memchr("\"/\\:*?<>|", value_5, 0xAu)) {
            value_5 = *text_1++;
            if (!value_5)
                return 1;
        }
    } else {
        return 1;
    }
    return value_4;
}

// Checks a song or folder name for length and forbidden characters.
int64 is_safe_song_name(const char *text, int arg_1) {
    char value_1;
    uint32 value_2;
    char *text_1;

    value_1 = *text;
    value_2 = 0;
    if (*text != 46 && strlen(text) < (uint64)((uint8)(arg_1 == 0) << 6) + 64 && (arg_1 || (uint32)get_song_file_type(text))) {
        if (value_1) {
            text_1 = text + 1;
            while ((uint8)value_1 >= 0x20u && !memchr("\"/\\:*?<>|", value_1, 0xAu)) {
                value_1 = *text_1++;
                if (!value_1)
                    return 1;
            }
        } else {
            return 1;
        }
    }
    return value_2;
}

// ============================================================================
//  Music Folders
// ============================================================================

// Lists and sorts song files or folders of a directory.
int64 list_song_entries(const char *text_1, const char *text_2, int arg_1, int64 malloc_thunk_2, int arg_2, int arg_3) {
    int value_1, value_5;
    int64 value_2, malloc_thunk_3;
    int value_3;
    char value_4;
    void *pointer_1;
    void *pointer_2;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    void *pointer_3;

    pointer_1 = opendir(text_1);
    if (pointer_1) {
        malloc_thunk_3 = malloc_thunk_2;
        pointer_2 = pointer_1;
        value_1 = arg_2;
        value_5 = arg_2;
        if (arg_2 < arg_3) {
            value_1 = arg_2;
            pointer_3 = pointer_1;
            do {
                text_3 = (char *)readdir(pointer_2);
                if (!text_3)
                    break;
                text_4 = text_3;
                if ((arg_1 == 0) != (text_3[6] == 4)) {
                    value_3 = arg_3;
                    value_4 = text_3[8];
                    if (value_4 != 46) {
                        text_6 = text_3 + 8;
                        if (strlen(text_3 + 8) < (uint64)((uint8)(arg_1 == 0) << 6) + 64 &&
                            (arg_1 || (uint32)get_song_file_type(text_4 + 8))) {
                            if (value_4) {
                                text_5 = text_4 + 9;
                                while ((uint8)value_4 >= 0x20u && !memchr("\"/\\:*?<>|", value_4, 0xAu)) {
                                    value_4 = *text_5++;
                                    if (!value_4)
                                        goto LABEL_4;
                                }
                            } else {
                            LABEL_4:
                                value_2 = value_1++;
                                snprintf((char *)(malloc_thunk_3 + 192 * value_2), 0xC0u, "%s%s", text_2, text_6);
                            }
                        }
                    }
                    arg_3 = value_3;
                    pointer_2 = pointer_3;
                }
            } while (value_1 < arg_3);
        }
        closedir(pointer_2);
        qsort((void *)(192LL * value_5 + malloc_thunk_3), value_1 - value_5, 0xC0u, compare_song_names);
        return (uint32)value_1;
    }
    return (uint32)arg_2;
}

// Thunk to strcmp used to sort songs.
int compare_song_names(const char *a, const char *b) {
    return strcmp(a, b);
}

// Collects the songs of a folder and its subfolders.
int64 list_station_songs(const char *text_1, int64 malloc_thunk_2, uint32 arg_1) {
    int list_song_entries_2;
    uint32 list_song_entries_3, list_song_entries_5;
    uint64 value_1, list_song_entries_4;
    int64 malloc_thunk_4;
    char *malloc_thunk_3;
    char s[512];
    char buffer_1[80];
    char *text_2;
    void *ptr_;

    malloc_thunk_3 = (char *)malloc_thunk(0xC000u);
    malloc_thunk_4 = malloc_thunk_2;
    list_song_entries_2 = list_song_entries(text_1, &byte_a816a4, 0, malloc_thunk_2, 0, arg_1);
    ptr_ = malloc_thunk_3;
    if (malloc_thunk_3) {
        list_song_entries_3 = list_song_entries(text_1, &byte_a816a4, 1, malloc_thunk_3, 0, 256);
        if ((int)list_song_entries_3 > 0 && list_song_entries_2 < (int)arg_1) {
            value_1 = 1;
            text_2 = text_1;
            list_song_entries_4 = list_song_entries_3;
            do {
                list_song_entries_5 = list_song_entries_2;
                snprintf(s, 0x200u, "%s/%s", text_2, malloc_thunk_3);
                snprintf(buffer_1, 0x50u, "%s/", malloc_thunk_3);
                list_song_entries_2 = list_song_entries(s, buffer_1, 0, malloc_thunk_4, list_song_entries_5, arg_1);
                if (value_1 >= list_song_entries_4)
                    break;
                malloc_thunk_3 += 192;
                ++value_1;
            } while (list_song_entries_2 < (int)arg_1);
        }
    }
    free_thunk(ptr_);
    return (uint32)list_song_entries_2;
}

// Picks the best jpg or png cover file in a folder.
int64 find_cover_image_file(const char *text_1, int arg_1, char *text_2, char *text_3, uint64 arg_2) {
    uint64 value_1, value_4, value_6, maxlen;
    uint32 value_2;
    int64 value_3;
    int value_5, value_7, value_8, value_9;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8;
    void *pointer_1;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text;
    char *s2;
    char *text_11;
    char *s;
    uint8 n[12];

    value_8 = arg_1;
    pointer_1 = opendir(text_1);
    memset(&vector_8, 0, sizeof(vector_8));
    memset(&vector_7, 0, sizeof(vector_7));
    memset(&vector_6, 0, sizeof(vector_6));
    memset(&vector_5, 0, sizeof(vector_5));
    memset(&vector_4, 0, sizeof(vector_4));
    memset(&vector_3, 0, sizeof(vector_3));
    memset(&vector_2, 0, sizeof(vector_2));
    memset(&vector_1, 0, sizeof(vector_1));
    text_4 = strrchr(text_2, 46);
    if (text_4)
        value_1 = text_4 - text_2;
    else
        value_1 = strlen(text_2);
    *(uint64 *)n = value_1;
    if (!pointer_1)
        return 0;
    text_11 = text_1;
    value_2 = 0;
    s2 = text_2;
    s = text_3;
    value_7 = (value_8 == 0) + 2;
    text_5 = (char *)readdir(pointer_1);
    if (!text_5) {
        closedir(pointer_1);
        return value_2;
    }
    maxlen = arg_2;
    text_6 = text_5;
    value_9 = 3;
    do {
        text_7 = text_6 + 8;
        text_8 = strrchr(text_6 + 8, 46);
        if (text_6[6] == 4)
            goto LABEL_8;
        text_9 = text_8;
        if (text_8 == 0 || *text_7 == 46 || strlen(text_6 + 8) > 0xFF ||
            strcasecmp(text_9, ".jpg") && strcasecmp(text_9, ".jpeg") && strcasecmp(text_9, ".png"))
            goto LABEL_8;
        value_3 = text_9 - text_7;
        if (!value_8)
            goto LABEL_21;
        if (value_3 == 6) {
            value_4 = 6;
            text_10 = text_6 + 8;
            text = "folder";
        } else {
            if (value_3 != 5)
                goto LABEL_21;
            value_4 = 5;
            text_10 = text_6 + 8;
            text = "cover";
        }
        if (strncasecmp(text_10, text, value_4)) {
        LABEL_21:
            if (value_3 == *(uint64 *)n && !strncasecmp(text_7, s2, *(uint64 *)n))
                value_5 = 1;
            else
                value_5 = value_7;
            goto LABEL_24;
        }
        value_5 = 0;
    LABEL_24:
        if (value_5 < value_9 || value_5 == value_9 && value_5 != 3 && (int)strcmp(text_7, &vector_1) < 0) {
            strcpy((char *)&vector_1, text_7);
            value_9 = value_5;
        }
    LABEL_8:
        text_6 = (char *)readdir(pointer_1);
    } while (text_6);
    closedir(pointer_1);
    if (value_9 > 2)
        return 0;
    value_6 = maxlen;
    return value_6 > snprintf(s, maxlen, "%s/%s", text_11, (char *)&vector_1);
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

// Reads a small attempt counter from a file, limited to 99.
int64 read_counter_file_81e20(const char *text_1) {
    int64 result;
    int value_1;
    void *pointer_1;
    void *pointer_2;

    pointer_1 = fopen(text_1, "r");
    value_1 = 0;
    if (!pointer_1)
        return 0;
    pointer_2 = pointer_1;
    if (fscanf(pointer_1, "%d", &value_1) != 1 || value_1 <= 0)
        value_1 = 1;
    fclose(pointer_2);
    result = 99;
    if (value_1 < 99)
        return (uint32)value_1;
    return result;
}

// Adds one to the counter kept in a file and saves it.
int64 increment_counter_file_81f90(char *text) {
    int value_1, value_2, value_3;
    void *pointer_1;
    void *pointer_2;
    char s[8];

    pointer_1 = fopen(text, "r");
    value_3 = 0;
    if (pointer_1) {
        pointer_2 = pointer_1;
        if (fscanf(pointer_1, "%d", &value_3) != 1 || value_3 <= 0)
            value_3 = 1;
        fclose(pointer_2);
        value_1 = 99;
        if (value_3 < 99)
            value_1 = value_3;
        value_2 = value_1 + 1;
    } else {
        value_2 = 1;
    }
    snprintf(s, 8u, "%d\n", value_2);
    return ((int64 (*)())write_file_atomically_93410)(text, s);
}

// Moves an old data file to its new place, keeping both if the new one exists.
int64 move_file_to_folder_92a00(char *old, char *text, char *s) {
    int value_1, value_2, value_3, value_6, value_7;
    int64 result, value_4, value_5;
    uint32 value_8;
    char *text_2;
    char *text_1;
    char *text_3;
    uint64 buffer_1[30];
    char sa[256];
    uint64 buf[22];

    text_2 = text;
    text_1 = old;
    sa[0] = 0;
    value_1 = lstat(old, buf);
    result = 0;
    if (value_1 || LOW_INT16(buf[1]) > -28673) {
    LABEL_22:
        *s = 0;
        if ((int)result >= 0)
            return result;
        goto LABEL_23;
    }
    if (!lstat(text, &buffer_1[15])) {
        buf[15] = old;
        buf[16] = s;
        snprintf(sa, 0x100u, "%s.old", text);
        if (!lstat(sa, buffer_1) || *__error() != 2) {
            value_3 = 2;
            while (1) {
                snprintf(sa, 0x100u, "%s.old%d", text, value_3);
                if (lstat(sa, buffer_1)) {
                    if (*__error() == 2)
                        break;
                }
                if (++value_3 == 100) {
                    text_2 = text;
                    text_1 = (char *)buf[15];
                    s = (char *)buf[16];
                    result = 4294967279LL;
                    goto LABEL_22;
                }
            }
        }
        value_4 = buf[7];
        value_5 = buffer_1[22];
        if (buf[5] > buf[7])
            value_4 = buf[5];
        if (buffer_1[20] > buffer_1[22])
            value_5 = buffer_1[20];
        if (value_4 <= value_5) {
            text_1 = (char *)buf[15];
            text_2 = text;
            if (!rename((char *)buf[15], sa)) {
                s = (char *)buf[16];
                *(uint8 *)buf[16] = 0;
                goto LABEL_35;
            }
        } else {
            text_2 = text;
            value_6 = rename(text, sa);
            text_1 = (char *)buf[15];
            if (!value_6) {
                if (!rename((char *)buf[15], text)) {
                    s = (char *)buf[16];
                    *(uint8 *)buf[16] = 0;
                    goto LABEL_37;
                }
                value_7 = *__error();
                rename(sa, text);
                value_2 = value_7;
                goto LABEL_27;
            }
        }
        value_2 = *__error();
    LABEL_27:
        s = (char *)buf[16];
        goto LABEL_28;
    }
    if (*__error() == 2 && !rename(old, text)) {
        *s = 0;
    LABEL_31:
        snprintf(s, 0x2BCu, "folders: moved %s -> %s", text_1, text_2);
        return 1;
    }
    value_2 = *__error();
LABEL_28:
    *s = 0;
    switch (value_2) {
    case -3:
    LABEL_35:
        snprintf(s, 0x2BCu, "folders: %s is the newer one and stays in use; %s kept as %s", text_2, text_1, sa);
        return 3;
    case -2:
    LABEL_37:
        snprintf(s, 0x2BCu, "folders: moved %s -> %s (the newer one); the file that was there is kept as %s", text_1, text_2, sa);
        return 2;
    case -1:
        goto LABEL_31;
    }
    result = (uint32)-value_2;
    if ((int)result < 0) {
    LABEL_23:
        text_3 = s;
        value_8 = result;
        snprintf(text_3, 0x2BCu, "folders: %s NOT moved to %s (errno %d): it stays there and is not read", text_1, text_2, -(int)result);
        return value_8;
    }
    return result;
}

// Creates all of Leonida's folders under /data.
int create_data_folders_92cf0(void) {
    mkdir("/data/leonida", 0x1FFu);
    mkdir("/data/leonida/config", 0x1FFu);
    mkdir("/data/leonida/lang", 0x1FFu);
    mkdir("/data/leonida/logs", 0x1FFu);
    mkdir("/data/leonida/data", 0x1FFu);
    mkdir("/data/leonida/xml", 0x1FFu);
    mkdir("/data/leonida/xml/teleports", 0x1FFu);
    mkdir("/data/leonida/images", 0x1FFu);
    mkdir("/data/leonida/replays", 0x1FFu);
    mkdir("/data/leonida/plugins", 0x1FFu);
    mkdir("/data/leonida/plugins/lua4u", 0x1FFu);
    mkdir("/data/leonida/handling", 0x1FFu);
    mkdir("/data/leonida/run", 0x1FFu);
    mkdir("/data/leonida/mods", 0x1FFu);
    mkdir("/data/leonida/mods/thirdparty", 0x1FFu);
    mkdir("/data/leonida/mods/thirdparty/asi", 0x1FFu);
    return mkdir("/data/leonida/mods/thirdparty/dll", 0x1FFu);
}

// Writes a file through a temporary copy and renames it into place.
int64 write_file_atomically_93410(char *text, void *buf, int arg_1) {
    int value_1, value_2, value_4, value_5;
    int64 value_3;
    char s[144];

    snprintf(s, 0x60u, "%s.tmp", text);
    value_1 = open(s, 1537, 438);
    if (value_1 < 0) {
        if (*__error() != 2)
            return (uint32) - *__error();
        create_data_folders_92cf0();
        value_1 = open(s, 1537, 438);
        if (value_1 < 0)
            return (uint32) - *__error();
    }
    value_2 = value_1;
    value_3 = write(value_1, buf, arg_1);
    value_4 = fsync(value_2);
    value_5 = close(value_2);
    if (value_3 == arg_1 && !(value_4 | value_5)) {
        if (!rename(s, text))
            return 0;
        return (uint32) - *__error();
    }
    remove(s);
    return 4294967291LL;
}

// Reads a file of at most 64 KB and terminates it.
int64 read_xml_file_a66d0(const char *text_1, void *pointer_1, uint64 *pointer_2) {
    int value_1;
    int64 result;
    uint32 *pointer_3;
    uint32 *pointer_4;

    pointer_3 = fopen(text_1, "rb");
    *pointer_2 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    *pointer_2 = fread(pointer_1, 1u, 0x10001u, pointer_3);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    result = 4294967291LL;
    if (!value_1) {
        result = 4294967269LL;
        if (*pointer_2 <= 0x10000) {
            result = 0;
            *((uint8 *)pointer_1 + *pointer_2) = 0;
        }
    }
    return result;
}

// Turns a display name into a safe file name with a fallback.
uint8 *make_safe_file_name_a7700(uint8 *pointer_1, uint8 *pointer_2, int64 text) {
    uint8 value_1;
    int64 value_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint8 *result;

    value_1 = *pointer_2;
    pointer_3 = pointer_1;
    if (*pointer_2) {
        pointer_4 = pointer_2 + 1;
        value_2 = 0;
        pointer_3 = pointer_1;
        while (1) {
            if ((value_1 | 0x20u) - 97 < 0x1A)
                goto LABEL_4;
            if ((value_1 & 0xC0) != 0x80) {
                if ((uint8)(value_1 - 48) < 0xAu || value_1 == 95 || value_1 == 45)
                    goto LABEL_4;
                if (value_1 != 32) {
                    value_1 = 95;
                    if (value_2 && *(pointer_3 - 1) == 95)
                        goto LABEL_6;
                LABEL_4:
                    ++value_2;
                    *pointer_3 = value_1;
                    goto LABEL_6;
                }
                if (value_2) {
                    value_1 = 32;
                    if (*(pointer_3 - 1) != 32)
                        goto LABEL_4;
                } else {
                    value_2 = 0;
                }
            }
        LABEL_6:
            value_1 = *pointer_4;
            pointer_3 = &pointer_1[value_2];
            if (*pointer_4) {
                ++pointer_4;
                if (value_2 < 40)
                    continue;
            }
            goto LABEL_21;
        }
    }
    do {
    LABEL_21:
        result = pointer_3;
        if (pointer_3 <= pointer_1)
            break;
        --pointer_3;
    } while (*(result - 1) == 32);
    if (result == pointer_1)
        result = (uint8 *)stpcpy(pointer_1, text);
    *result = 0;
    return result;
}

// Reads a file up to a size limit and terminates it.
int64 read_text_file_limited_a9090(const char *text_1, void *pointer_1, uint64 *pointer_2, uint64 arg_1) {
    int value_1;
    int64 result;
    uint32 *pointer_3;
    uint32 *pointer_4;

    pointer_3 = fopen(text_1, "rb");
    *pointer_2 = 0;
    if (!pointer_3)
        return (uint32) - *__error();
    pointer_4 = pointer_3;
    *pointer_2 = fread(pointer_1, 1u, arg_1 + 1, pointer_3);
    if (__isthreaded)
        value_1 = ferror(pointer_4);
    else
        value_1 = (pointer_4[4] >> 6) & 1;
    fclose(pointer_4);
    result = 4294967291LL;
    if (!value_1) {
        result = 4294967269LL;
        if (*pointer_2 <= arg_1) {
            result = 0;
            *((uint8 *)pointer_1 + *pointer_2) = 0;
        }
    }
    return result;
}

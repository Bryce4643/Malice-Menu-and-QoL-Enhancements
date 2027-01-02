// ============================================================================
//  Fitness
//  Character fitness levels and stat values.
//
//  In this file:
//    Fitness Levels                               3
//    Stat Values                                  6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Fitness Levels
// ============================================================================

// Probes and caches the highest level of a character's stat.
int64 get_stat_max_level(uint32 arg_1, int arg_2) {
    int64 result, value_1, value_2, i, value_4;
    uint32 value_3;
    char value_5;
    uint64 buffer_1[4];
    uint64 buffer_2[4];
    int64 *pointer_1;

    result = *((uint32 *)&stat_record_table[2 * arg_1 + 5] + arg_2);
    if (!(uint32)result) {
        value_4 = arg_2;
        value_1 = *((uint32 *)&data_2440e0 + arg_1);
        value_2 = fitness_data_2408b4[arg_2];
        pointer_1 = &stat_record_table[2 * arg_1 + 5];
        for (i = 1;; ++i) {
            if (i == 8) {
                value_3 = 8;
                goto LABEL_9;
            }
            buffer_2[0] = value_1;
            buffer_2[1] = value_2;
            buffer_2[2] = i;
            value_5 = 0;
            buffer_2[3] = &value_5;
            memset(buffer_1, 0, sizeof(buffer_1));
            call_native_guarded(NATIVE_GET_PLAYER_FITNESS_LEVEL_ENTRY, buffer_2, 4u, buffer_1);
            if (!value_5 || !buffer_1[0])
                break;
        }
        value_3 = i;
    LABEL_9:
        result = (uint32)((uint32)value_4 == 0) + 4;
        if (JOIN64(value_3, value_4) < 0x400000001LL)
            result = value_3;
        *((uint32 *)pointer_1 + value_4) = result;
    }
    return result;
}

// Writes a character's stat level, updates the game and notifies.
int64 set_fitness_level(uint32 arg_1, int arg_2, int64 arg_3, int arg_4, int arg_5) {
    int value_1, value_3, value_4, stat_max_level, value_6, value_7, value_10, value_11, value_12;
    int64 value_2, text_2, value_8, value_9;
    bool value_5;
    uint32 value_13;
    uint8 *text;
    uint8 buffer_1[32];

    value_1 = arg_2;
    value_11 = arg_5;
    value_13 = arg_1;
    value_2 = data_2406f4[arg_2];
    value_3 = AT(uint32, arg_3, value_2);
    AT(uint32, arg_3, value_2) = arg_4;
    value_10 = value_3;
    if (arg_2 <= 1) {
        *(uint64 *)(arg_3 + value_2 + 4) = 0;
        if (!arg_2) {
            value_12 = 0;
            value_4 = 4;
            if ((arg_4 & ~(arg_4 >> 31)) < 4)
                value_4 = arg_4 & ~(arg_4 >> 31);
            stat_max_level = get_stat_max_level(value_13, 0);
            if (AT(uint32, arg_3, 4) <= 0x10u) {
                value_5 = arg_4 < stat_max_level - 1;
                value_6 = 0;
                if (value_5)
                    value_6 = AT(uint32, arg_3, 4) & 3;
                AT(uint32, arg_3, 4) = value_6 + 4 * value_4;
            }
            text_2 = *((uint32 *)&data_244908 + arg_1);
            value_8 = 29;
            value_9 = (uint8)aPzdPdd[5 * arg_1 + value_4];
            call_native_guarded(NATIVE_SET_CHARACTER_STAT_VALUE, &text_2, 3u, buffer_1);
            value_1 = value_12;
        }
    }
    text_2 = *((uint32 *)&data_2443b8 + arg_1);
    value_8 = fitness_data_241e80[arg_2];
    value_9 = arg_4;
    call_native_guarded(NATIVE_STAT_HUMAN_ATTRIBUTE_CHANGED, &text_2, 3u, buffer_1);
    value_7 = value_10;
    if (value_11) {
        if (arg_4 > value_10) {
            text = translate_text(fitness_pointer_224a90[arg_2]);
            if (text)
                set_game_text_translated(text);
        }
    }
    return write_log_line("fitness: char %d row %d level %d -> %d", value_13, value_1, value_7, arg_4);
}

// Sets the progress within a fitness level as a percentage.
int64 set_fitness_level_progress(int64 arg_1, int arg_2, int64 arg_3, int arg_4) {
    int64 value_1, result;
    int stat_curve_value, value_2, value_5;
    uint32 value_3, value_4, value_6;

    value_1 = data_2406f4[arg_2];
    stat_curve_value = get_stat_curve_value(arg_1, arg_2, AT(uint32, arg_3, value_1), 2u);
    result = (uint32)(stat_curve_value - 100001);
    if ((uint32)result >= 0xFFFE7960) {
        value_2 = arg_4 & ~(arg_4 >> 31);
        if (value_2 >= 100)
            value_2 = 100;
        if (arg_2 > 1) {
            value_6 = value_2 * stat_curve_value / 0x64u;
            AT(uint32, arg_3, 48) = value_6;
            return (int64)collapse_stat_history(arg_1, arg_3, 0x68u, value_6);
        } else {
            value_3 = stat_curve_value * 3 * value_2 / 0x64u;
            value_4 = (uint16)(3 * value_2) / 0x64u;
            *(uint32 *)(arg_3 + value_1 + 8) = value_4;
            value_5 = value_3 - value_4 * stat_curve_value;
            *(uint32 *)(arg_3 + value_1 + 4) = value_5;
            return (int64)collapse_stat_history(arg_1, arg_3, 8 * (uint32)(arg_2 != 0) + 88, value_5);
        }
    }
    return result;
}

// ============================================================================
//  Stat Values
// ============================================================================

// Probably: sends per character rows of hashed values through two natives.
uint32 *apply_character_stat_rows(uint32 arg_1, int arg_2, int arg_3) {
    int64 value_1, text, value_6, value_7;
    int value_2, value_3, value_4, value_5;
    uint32 *result;
    uint8 buffer_1[32];
    uint64 buffer_2[2];
    uint32 buffer_3[16];

    value_1 = arg_3;
    text = *((uint32 *)&data_244908 + arg_1);
    value_6 = arg_2;
    value_7 = arg_3;
    call_native_guarded(NATIVE_SET_CHARACTER_STAT_VALUE, &text, 3u, buffer_1);
    value_6 = arg_2 + 30;
    call_native_guarded(NATIVE_SET_CHARACTER_STAT_VALUE, &text, 3u, buffer_1);
    result = fitness_data_240c20;
    value_2 = 0;
    value_3 = fitness_data_240c20[arg_2];
    value_4 = data_2443b8[arg_1];
    while (value_2 != 2) {
        value_5 = -2014045372;
        if (!value_2)
            value_5 = -518474626;
        buffer_3[0] = value_5;
        buffer_3[1] = value_3;
        buffer_3[2] = value_4;
        buffer_3[3] = -1;
        buffer_2[0] = buffer_3;
        buffer_2[1] = value_1;
        result = (uint32 *)call_native_guarded(NATIVE_STAT_ID_SET_INT, buffer_2, 2u, buffer_1);
        ++value_2;
    }
    return result;
}

// Replaces the value of entries matching either of two keys in a pair list.
int64 replace_keyed_stat_value(int64 arg_1, int arg_2, int arg_3, int arg_4) {
    int64 value_1, result;
    uint32 value_2, value_4;
    int value_3, value_5;
    int *pointer_1;

    value_1 = AT(uint64, arg_1, 104);
    result = 0;
    if (value_1 - stat_history_base >= (uint64)stat_history_size ||
        AT(uint64, value_1, 8) - stat_history_base >= (uint64)stat_history_size) {
        value_4 = 0;
        pointer_1 = 0;
    } else {
        value_2 = AT(uint32, value_1, 16);
        pointer_1 = (int *)(AT(uint64, value_1, 8) + 40LL);
        value_3 = 32;
        if (value_2 < 0x20)
            value_3 = AT(uint32, value_1, 16);
        value_4 = 0;
        if (value_2 < 0x1001)
            value_4 = value_3;
    }
    while (pointer_1 && (uint32)result < value_4) {
        value_5 = pointer_1[1];
        if ((value_5 == arg_2 || value_5 == arg_3) && *pointer_1 != arg_4)
            *pointer_1 = arg_4;
        result = (uint32)(result + 1);
        pointer_1 += 2;
    }
    return result;
}

// Sets a stat's progress value to a percentage within its level.
int64 set_stat_progress_percent(int64 arg_1, uint32 arg_2, int64 arg_3, int arg_4) {
    int stat_curve_value, value_1;
    int64 result;
    uint32 *pointer_1;

    stat_curve_value = get_stat_curve_value(arg_1, 0, *(uint32 *)(arg_3 + data_2406f4[arg_2]), 3u);
    result = (uint32)(stat_curve_value - 1);
    if ((uint32)result <= 0x3E7) {
        result = (int64)find_or_add_stat_pair(arg_1, arg_3, *((uint8 *)&data_265827 + arg_2), 1);
        if (result) {
            pointer_1 = (uint32 *)result;
            value_1 = arg_4 & ~(arg_4 >> 31);
            if (value_1 >= 100)
                value_1 = 100;
            result = *(uint32 *)(stat_record_table[(uint32)arg_1] + 96) + 3600 * stat_curve_value * value_1 / 0x64u;
            *pointer_1 = result;
        }
    }
    return result;
}

// Asks the game for a level's curve data and returns one value from it.
int64 get_stat_curve_value(uint32 arg_1, int arg_2, int arg_3, uint32 arg_4) {
    int64 value_1, value_3;
    uint32 value_2;
    char value_4;
    uint64 buffer_1[4];
    int64 buffer_2[4];

    value_1 = *((uint32 *)&data_2440e0 + arg_1);
    value_4 = 0;
    buffer_1[0] = value_1;
    buffer_1[1] = fitness_data_2408b4[arg_2];
    buffer_1[2] = arg_3;
    buffer_1[3] = &value_4;
    memset(buffer_2, 0, sizeof(buffer_2));
    call_native_guarded(NATIVE_GET_PLAYER_FITNESS_LEVEL_ENTRY, buffer_1, 4u, buffer_2);
    value_2 = 0;
    if (value_4) {
        value_3 = buffer_2[0];
        if ((uint32)is_valid_pointer(buffer_2[0]))
            return *(uint32 *)(value_3 + 4LL * arg_4);
    }
    return value_2;
}

// Finds the value of a key in a stat list, optionally appending it.
uint32 *find_or_add_stat_pair(int arg_1, int64 arg_2, int arg_3, int arg_4) {
    int64 value_1, value_2, value_3, value_5, value_7;
    uint32 value_4, value_6;
    uint32 *result;

    value_1 = AT(uint64, arg_2, 104);
    if (value_1 - stat_history_base >= (uint64)stat_history_size)
        return 0;
    value_2 = AT(uint64, value_1, 8);
    if (value_2 - stat_history_base >= (uint64)stat_history_size)
        return 0;
    value_3 = AT(uint32, value_1, 16);
    value_4 = AT(uint32, value_2, 8);
    if ((uint32)value_3 > value_4 || value_4 >= 0x41)
        return 0;
    value_5 = value_2 + 40;
    value_6 = -2;
    value_7 = 0;
    while (value_3 != value_7) {
        value_6 += 2;
        if (*(uint32 *)(value_2 + 8 * value_7++ + 44) == arg_3)
            return (uint32 *)(value_5 + 4LL * value_6);
    }
    result = 0;
    if (arg_4) {
        if ((uint32)value_3 < value_4) {
            result = (uint32 *)(value_5 + 4LL * (uint32)(2 * value_3));
            *result = *(uint32 *)(stat_record_table[arg_1] + 96);
            result[1] = arg_3;
            AT(uint32, value_1, 16) = value_3 + 1;
        }
    }
    return result;
}

// Reduces a stat list to a single newest value.
uint32 *collapse_stat_history(int arg_1, int64 arg_2, uint32 arg_3, int arg_4) {
    int64 value_1, i;
    uint32 value_2, value_3;
    uint32 *result;

    value_1 = *(uint64 *)(arg_2 + arg_3 - 8);
    result = (uint32 *)(value_1 - stat_history_base);
    if (value_1 - stat_history_base < (uint64)stat_history_size) {
        result = *(uint32 **)(value_1 + 8);
        if ((uint64)result - stat_history_base < stat_history_size) {
            value_2 = AT(uint32, value_1, 16);
            value_3 = result[2];
            if (value_2 <= value_3 && value_3 < 0x1001) {
                if (value_2) {
                    for (i = 0; value_2 - 1 != i; ++i)
                        result[2 * i + 11] = 0;
                    result[2 * value_2 + 9] = arg_4 & ~(arg_4 >> 31);
                } else if (arg_4 > 0 && value_3) {
                    result[10] = *(uint32 *)(stat_record_table[arg_1] + 96);
                    result[11] = arg_4;
                    AT(uint32, value_1, 16) = 1;
                }
            }
        }
    }
    return result;
}

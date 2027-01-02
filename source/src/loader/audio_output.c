// ============================================================================
//  Audio Output
//  Resamples sound and writes it into the audio rings of the menu and the
//  game, including the AirPlay output.
//
//  In this file:
//    Resampling                                   2
//    Audio Queues                                 3
//    Game Audio Rings                             2
//    AirPlay Output                               2
//    Built Again For Game 1.003.001               1
// ============================================================================

#include "functions.h"

// ============================================================================
//  Resampling
// ============================================================================

// Builds the windowed filter table for converting one sample rate to another.
int64 init_resampler(uint32 *pointer_1, int arg_1, uint32 arg_2) {
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    double amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28;
    double amount_29;
    uint32 value_1, value_2, value_3, value_4, value_5, value_9;
    int64 result, value_8, value_10;
    uint64 value_6, value_7;
    Vec256 vector_1;
    Vec128 vector_2;
    Vec256 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    uint32 *pointer_2;

    amount_1 = 1.0;
    value_1 = arg_1;
    value_2 = 1;
    amount_29 = 1.0;
    do {
        amount_1 = amount_1 * (16.0 / (double)(int)(value_2 * value_2));
        amount_29 = amount_29 + amount_1;
        if (value_2 > 0x3E)
            break;
        ++value_2;
    } while (amount_1 > amount_29 * 1.0e-14);
    memset(pointer_1 + 3, 0, 0x8208u);
    if (arg_1 <= 0 || (int)arg_2 <= 0) {
        arg_2 = 1;
        value_1 = 1;
    }
    value_3 = value_1;
    value_4 = arg_2;
    do {
        value_5 = value_4;
        value_4 = value_3 % value_4;
        value_3 = value_5;
    } while (value_4);
    *pointer_1 = arg_2 / value_5;
    pointer_1[1] = value_1 / value_5;
    result = 256;
    if (arg_2 / value_5 < 0x100)
        result = arg_2 / value_5;
    pointer_1[2] = result;
    if (arg_2 >= value_1)
        amount_2 = 0.95;
    else
        amount_2 = (double)(int)arg_2 / (double)(int)value_1 * 0.475 + (double)(int)arg_2 / (double)(int)value_1 * 0.475;
    if (value_5 <= arg_2) {
        pointer_2 = pointer_1 + 133;
        result = (uint32)result;
        value_6 = 0;
        amount_28 = (double)(int)result;
        do {
            value_8 = 0;
            amount_3 = 0.0;
            vector_2 = v_subpd((Vec128)v_punpckldq((Vec128)value_6, (Vec128)(*(int128 *)0xAB6350LL)), (Vec128)block_ab58e0);
            amount_4 = (v_shufpd(vector_2, vector_2, 1).m128d_f64[0] + vector_2.m128d_f64[0]) / amount_28;
            do {
                amount_8 = amount_4 + (double)(15 - (int)value_8);
                amount_5 = 0.0;
                if (fabs(amount_8 * 0.0625) < 1.0) {
                    value_9 = 1;
                    amount_9 = 1.0;
                    amount_10 = 1.0;
                    do {
                        amount_9 = (1.0 - amount_8 * 0.0625 * (amount_8 * 0.0625)) * 16.0 / (double)(int)(value_9 * value_9) * amount_9;
                        amount_10 = amount_10 + amount_9;
                        if (value_9 > 0x3E)
                            break;
                        ++value_9;
                    } while (amount_9 > 1.0e-14 * amount_10);
                    amount_5 = amount_10 / amount_29;
                }
                amount_6 = amount_2;
                if (amount_8 != 0.0) {
                    value_10 = (int64)(amount_8 * amount_2);
                    amount_11 = amount_8 * amount_2 - (double)value_10;
                    if (amount_11 <= 0.5) {
                        if (amount_11 < -0.5)
                            amount_11 = -1.0 - amount_11;
                    } else {
                        amount_11 = 1.0 - amount_11;
                    }
                    amount_12 = 3.141592653589793 * amount_11;
                    amount_13 = amount_12 * AS_DOUBLE(*(uint64 *)&amount_12 ^ 0x8000000000000000LL);
                    amount_14 = amount_13 / 6.0 * amount_12;
                    amount_15 = amount_14 + amount_12;
                    amount_16 = amount_13 / 20.0 * amount_14;
                    amount_17 = amount_16 + amount_15;
                    amount_18 = amount_13 / 42.0 * amount_16;
                    amount_19 = amount_18 + amount_17;
                    amount_20 = amount_13 / 72.0 * amount_18;
                    amount_21 = amount_20 + amount_19;
                    amount_22 = amount_13 / 110.0 * amount_20;
                    amount_23 = amount_22 + amount_21;
                    amount_24 = amount_13 / 156.0 * amount_22;
                    amount_25 = amount_24 + amount_23;
                    amount_26 = amount_13 / 210.0 * amount_24;
                    amount_27 = amount_13 / 420.0 * (amount_13 / 342.0 * (amount_13 / 272.0 * amount_26)) +
                                amount_13 / 342.0 * (amount_13 / 272.0 * amount_26) + amount_13 / 272.0 * amount_26 + amount_26 +
                                amount_25 + amount_13 / 420.0 * (amount_13 / 342.0 * (amount_13 / 272.0 * amount_26)) * (amount_13 / 506.0);
                    if ((value_10 & 1) != 0)
                        *(uint64 *)&amount_27 ^= 0x8000000000000000LL;
                    amount_6 = amount_27 / (amount_8 * 3.141592653589793);
                }
                amount_7 = amount_5 * amount_6;
                amount_3 = amount_3 + amount_7;
                *(double *)&vector_3.m256_f32[2 * value_8++] = amount_7;
            } while (value_8 != 32);
            vector_1.m256d_f64[0] = amount_3;
            vector_1.m256d_f64[1] = amount_3;
            vector_1.m256d_f64[2] = amount_3;
            vector_1.m256d_f64[3] = amount_3;
            value_7 = value_6++;
            value_7 <<= 7;
            *(Vec128 *)((char *)pointer_2 + value_7) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_3, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 16) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_4, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 32) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_5, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 48) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_6, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 64) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_7, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 80) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_8, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 96) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_9, vector_1));
            *(Vec128 *)((char *)pointer_2 + value_7 + 112) = v256_cvtpd2ps((Vec256)v256_divpd((Vec256)vector_10, vector_1));
        } while (value_6 < (uint32)result);
    }
    return result;
}

// Converts sound to the output rate with the filter table.
int64 resample_audio(int *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    Vec128 vector_1, vector_2, vector_3, vector_4;
    int64 value_1, value_2, value_5, value_8, value_9, value_10, value_11, value_12, value_13, value_16, value_17;
    int value_3, value_4, value_6, value_7, value_14, value_15;
    float amount_1, amount_2, amount_3;
    int *pointer_2;
    int *pointer_3;

    if ((int)arg_2 <= 0)
        return 0;
    vector_1.m128_i32[0] = 1056964608;
    vector_1.m128_i32[1] = 1056964608;
    vector_1.m128_i32[2] = 1056964608;
    vector_1.m128_i32[3] = 1056964608;
    vector_2.m128_i32[0] = -1090519040;
    vector_2.m128_i32[1] = -1090519040;
    vector_2.m128_i32[2] = -1090519040;
    vector_2.m128_i32[3] = -1090519040;
    value_1 = *pointer_1;
    LOW32(value_2) = pointer_1[3];
    value_3 = pointer_1[4];
    arg_2 = (uint32)arg_2;
    value_4 = 0;
    value_5 = 0;
    value_17 = (uint32)arg_2;
    do {
        *(float *)&value_6 = (float)*(int16 *)(arg_1 + 4 * value_5);
        pointer_1[value_3 + 37] = value_6;
        pointer_1[value_3 + 5] = value_6;
        *(float *)&value_7 = (float)*(int16 *)(arg_1 + 4 * value_5 + 2);
        pointer_1[value_3 + 101] = value_7;
        pointer_1[value_3 + 69] = value_7;
        value_3 = ((uint8)value_3 + 1) & 0x1F;
        if ((int)value_2 < (int)value_1) {
            value_8 = pointer_1[1];
            value_2 = (int)value_2;
            pointer_2 = &pointer_1[value_3 + 69];
            do {
                if (value_4 < arg_4) {
                    value_9 = pointer_1[2];
                    LOW32(value_10) = value_2;
                    if ((uint32)value_9 != (uint32)value_1) {
                        value_11 = value_2 * value_9;
                        if ((value_1 | (uint64)value_11) >> 32)
                            value_10 = value_11 / value_1;
                        else
                            LOW32(value_10) = (uint32)value_11 / (uint32)value_1;
                    }
                    value_12 = (int)value_10;
                    vector_3 = AS(Vec128, 0u);
                    value_13 = 0;
                    vector_4 = AS(Vec128, 0u);
                    pointer_3 = &pointer_1[32 * value_12 + 133];
                    do {
                        amount_1 = *(float *)&pointer_3[value_13];
                        vector_4.m128_f32[0] = (float)(amount_1 * *(float *)&pointer_2[value_13 - 64]) + vector_4.m128_f32[0];
                        vector_3.m128_f32[0] = (float)(amount_1 * *(float *)&pointer_2[value_13++]) + vector_3.m128_f32[0];
                    } while (value_13 != 32);
                    LOW16(value_14) = 0x7FFF;
                    LOW16(value_15) = 0x7FFF;
                    amount_2 = vector_4.m128_f32[0] + v_blendvps(vector_2, vector_1, v_cmpless((Vec128)0LL, vector_4)).m128_f32[0];
                    if (amount_2 <= 32767.0) {
                        LOW16(value_15) = 0x8000;
                        if (amount_2 >= -32768.0)
                            value_15 = (int)amount_2;
                    }
                    value_16 = 2 * value_4;
                    amount_3 = vector_3.m128_f32[0] + v_blendvps(vector_2, vector_1, v_cmpless((Vec128)0LL, vector_3)).m128_f32[0];
                    *(uint16 *)(arg_3 + 2 * value_16) = value_15;
                    if (amount_3 <= 32767.0) {
                        LOW16(value_14) = 0x8000;
                        if (amount_3 >= -32768.0)
                            value_14 = (int)amount_3;
                    }
                    ++value_4;
                    *(uint16 *)(arg_3 + 2 * value_16 + 2) = value_14;
                }
                value_2 += value_8;
            } while (value_2 < value_1);
            arg_2 = value_17;
        }
        LOW32(value_2) = value_2 - value_1;
        ++value_5;
    } while (value_5 != arg_2);
    pointer_1[4] = value_3;
    pointer_1[3] = value_2;
    return (uint32)value_4;
}

// ============================================================================
//  Audio Queues
// ============================================================================

// Returns how many samples still fit in the audio ring.
int64 get_audio_queue_space(int64 arg_1) {
    return (uint32)(AT(uint32, arg_1, 74104) - AT(uint32, arg_1, 74108) + 0x10000);
}

// Copies decoded sound into the audio ring until all is placed.
int64 write_audio_queue(void *pointer_1, uint32 arg_1, int64 arg_2) {
    int64 result;
    uint32 value_1, value_2, value_4;
    int value_3;
    char *text_1;

    result = 0;
    if ((uint32)arg_2) {
        value_1 = arg_2;
        text_1 = *(char **)&arg_1;
        while (1) {
            value_3 = *((uint32 *)pointer_1 + 18527);
            value_4 = *((uint32 *)pointer_1 + 18526) - value_3 + 0x10000;
            if (value_1 < value_4)
                value_4 = value_1;
            if (*((uint32 *)pointer_1 + 4))
                break;
            if (*((uint32 *)pointer_1 + 18526) - *((uint32 *)pointer_1 + 18527) == -65536) {
                usleep(0xBB8u);
            } else {
                value_2 = 0x10000 - (uint16)value_3;
                if (value_4 < value_2)
                    value_2 = value_4;
                memcpy((void *)(*((uint64 *)pointer_1 + 9262) + 4 * (uint32)(uint16)value_3), text_1, 4 * value_2);
                *((uint32 *)pointer_1 + 18527) += value_2;
                text_1 += 4 * value_2;
                value_1 -= value_2;
                if (!value_1)
                    return 0;
            }
        }
        return 0xFFFFFFFFLL;
    }
    return result;
}

extern Vec256 ymmword_35E714C;

// Copies sound samples into the menu's audio ring in pages.
int64 write_menu_audio(char *text, uint32 arg_1, int arg_2) {
    uint32 value_1, value_4, value_5, value_6, value_8, value_10;
    int64 result, value_7;
    int value_2, value_3, value_9, value_11;
    char *text_1;

    value_1 = 4 * arg_1;
    if (value_1) {
        result = LOW32(ymmword_35E714C.m256_f32[7]);
        value_2 = arg_2 - 1;
        value_9 = arg_2;
        value_11 = arg_2 - 1;
        while (1) {
            value_3 = 4096;
            text_1 = text;
            value_10 = value_1;
            value_4 = arg_2 - (value_2 & result);
            if (value_1 < value_4)
                value_4 = value_1;
            if (value_4 < 0x1000)
                value_3 = value_4;
            if (text)
                value_3 = value_4;
            else
                text = (char *)&audio_output_data_b06220;
            if (!tv_channel_mark_address)
                break;
            value_5 = (value_2 & result) + 147456;
            if (value_5 < 0x1000 || value_5 + value_3 > 0x130000 || __CFADD__(value_5, value_3))
                break;
            if (value_3) {
                value_6 = value_3;
                value_7 = value_5 + tv_channel_mark_address;
                do {
                    value_8 = 4096 - (value_7 & 0xFFF);
                    if (value_8 >= value_6)
                        value_8 = value_6;
                    if (is_direct_memory_access_enabled) {
                        result = copy_game_memory_direct(value_7, text, value_8, 1);
                        if ((uint32)result)
                            return result;
                    } else {
                        result = write_game_memory((void *)pid, value_7, text, value_8);
                        if ((uint32)result)
                            return result;
                    }
                    value_7 += value_8;
                    text += value_8;
                    value_6 -= value_8;
                } while (value_6);
                *(float *)&result = ymmword_35E714C.m256_f32[7];
            }
            text = text_1;
            arg_2 = value_9;
            value_2 = value_11;
            result = (uint32)(value_3 + result);
            LOW32(ymmword_35E714C.m256_f32[7]) = result;
            if (text_1)
                text = &text_1[value_3 & 0xFFFFFFFE];
            value_1 -= value_3;
            if (value_10 == value_3)
                goto LABEL_27;
        }
    } else {
    LABEL_27:
        result = arg_1;
        tv_audio_samples_written += arg_1;
    }
    return result;
}

// ============================================================================
//  Game Audio Rings
// ============================================================================

// Writes sound bytes to the audio ring in game memory and advances its position.
int write_game_audio_ring(int64 arg_1, uint32 arg_2) {
    int64 current_game_audio_ring_address, current_game_audio_data_address, value_3;
    uint32 current_game_audio_ring_size, value_2, value_4;
    int current_game_audio_write_position, value_1, value_5;
    uint8 tp[20];
    uint32 buffer_1[2];

    pthread_mutex_lock(&data_5305d48);
    current_game_audio_ring_address = game_audio_ring_address;
    current_game_audio_data_address = game_audio_data_address;
    current_game_audio_ring_size = game_audio_ring_size;
    if (game_audio_ring_address != 0 && game_audio_data_address != 0 && arg_2 <= game_audio_ring_size &&
        !(uint32)game_memory_read_function(game_audio_ring_address + 96, buffer_1, 12, 0) && buffer_1[1]) {
        current_game_audio_write_position = game_audio_write_position;
        value_1 = buffer_1[0];
        if (value_5 != audio_ring_generation || game_audio_write_position - buffer_1[0] > current_game_audio_ring_size) {
            write_airplay_logf("ring: start at readPos %u (gen %u, was writePos %u)");
            value_1 = buffer_1[0];
            current_game_audio_write_position = buffer_1[0];
            audio_ring_generation = value_5;
            game_audio_write_position = buffer_1[0];
        }
        if (current_game_audio_write_position + arg_2 - value_1 <= current_game_audio_ring_size) {
            value_2 = arg_2;
            value_3 = (current_game_audio_ring_size - 1) & current_game_audio_write_position;
            value_4 = current_game_audio_ring_size - value_3;
            if (value_4 < arg_2)
                value_2 = value_4;
            if ((uint32)game_memory_read_function(current_game_audio_data_address + value_3, arg_1, value_2, 1) ||
                value_4 < arg_2 &&
                    (uint32)game_memory_read_function(current_game_audio_data_address, value_2 + arg_1, arg_2 - value_2, 1)) {
                clock_gettime(4, tp);
                if (1000LL * *(uint64 *)tp + *(uint64 *)&tp[8] / 0xF4240uLL - audio_output_long_53d21f0 >= 0x1389) {
                    clock_gettime(4, tp);
                    audio_output_long_53d21f0 = 1000LL * *(uint64 *)tp + *(uint64 *)&tp[8] / 0xF4240uLL;
                    write_airplay_logf("ring: write to 0x%lx failed");
                }
            } else {
                game_audio_write_position += arg_2;
                game_memory_read_function(current_game_audio_ring_address + 52, &game_audio_write_position, 4, 1);
            }
        } else {
            atomic_add(&int_53d21ec, arg_2 >> 2);
        }
    }
    return pthread_mutex_unlock(&data_5305d48);
}

// Appends sound to a station's ring in game memory when there is room.
char write_station_audio_ring(int64 arg_1, int64 arg_2, uint32 *pointer_1, int *pointer_2, int64 arg_3, uint32 arg_4) {
    int64 value_1, value_2, value_7, value_11;
    int value_3, value_4, value_9, value_10;
    uint32 value_5, value_6, value_8;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 buffer_1[2];
    uint32 *pointer_5;

    value_2 = AT(uint64, arg_2, 88);
    value_1 = AT(uint32, arg_2, 84);
    value_11 = arg_3;
    LOW8(value_2) = value_2 == 0 || (uint32)(value_1 - 1048577) < 0xFFF00FFF || ((uint32)value_1 & ((uint32)value_1 - 1)) != 0 ||
                    (uint64)(value_1 + value_2) >> 40 != 0;
    if (!(uint8)value_2) {
        value_3 = *pointer_1;
        value_4 = *pointer_2;
        pointer_5 = pointer_1;
        LOW32(value_2) = game_memory_read_function(arg_1 + 96, buffer_1, 24, 0);
        if (!(uint32)value_2) {
            LOW8(value_2) = value_10;
            AT(uint32, arg_2, 116) = value_10;
            if (buffer_1[1]) {
                LOW8(value_2) =
                    value_9 == value_4 && value_3 - buffer_1[0] < 0 && value_3 - buffer_1[0] <= (uint32)value_1 || arg_4 > (uint32)value_1;
                if (!(uint8)value_2) {
                    LOW32(value_2) = game_memory_read_function(arg_1 + 96, buffer_1, 12, 0);
                    pointer_3 = pointer_5;
                    if (!(uint32)value_2) {
                        LOW32(value_2) = buffer_1[0];
                        if (value_9 != *pointer_2 || (value_5 = *pointer_5, *pointer_5 - buffer_1[0] > (uint32)value_1)) {
                            value_5 = buffer_1[0];
                            *pointer_2 = value_9;
                            *pointer_3 = value_2;
                        }
                        if (value_5 + arg_4 - (uint32)value_2 <= (uint32)value_1) {
                            value_6 = arg_4;
                            value_7 = ((uint32)value_1 - 1) & value_5;
                            value_8 = value_1 - value_7;
                            if (value_8 < arg_4)
                                value_6 = value_8;
                            LOW32(value_2) = game_memory_read_function(AT(uint64, arg_2, 88) + value_7, value_11, value_6, 1);
                            pointer_4 = pointer_5;
                            if (!(uint32)value_2) {
                                if (value_8 >= arg_4 || (LOW32(value_2) = game_memory_read_function(AT(uint64, arg_2, 88),
                                                                                                    value_6 + value_11, arg_4 - value_6, 1),
                                                         pointer_4 = pointer_5, !(uint32)value_2)) {
                                    *pointer_4 += arg_4;
                                    LOW8(value_2) = game_memory_read_function(arg_1 + 52, pointer_4, 4, 1);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return value_2;
}

// ============================================================================
//  AirPlay Output
// ============================================================================

extern Vec256 ymmword_5305D70;
extern Vec256 ymmword_5305DB0;
extern Vec256 ymmword_5305D90;

// Measures incoming sound's loudness and puts it into the jitter buffer.
int push_airplay_samples(int64 arg_1, int arg_2) {
    Vec128 vector_1, vector_2, current_airplay_gain, vector_3, vector_4;
    uint32 value_1, resample_audio_2, value_17, value_23;
    int result, value_6, value_7, resample_audio_3, value_16;
    bool value_2;
    int64 value_3, value_4, value_5, value_8, value_9, value_10, value_11, value_12, value_13, value_14, value_15, tp, value_18, value_19;
    int64 value_21, value_22;
    float amount_1, amount_2, amount_3;
    uint64 tp_8, value_20;

    value_1 = arg_2;
    clock_gettime(4, &tp);
    result = 1000 * tp;
    atomic_exchange(&airplay_last_audio_at, 1000 * tp + tp_8 / 0xF4240);
    if (arg_2 > 0) {
        vector_1 = (Vec128)0x3F800000u;
        while (1) {
            value_3 = 1024;
            amount_1 = 0.0;
            if (value_1 < 0x400)
                value_3 = value_1;
            value_4 = 0;
            value_5 = (uint32)(2 * value_3);
            do {
                value_6 = *(int16 *)(arg_1 + 2 * value_4++);
                amount_1 = (float)((float)value_6 * (float)value_6) + amount_1;
            } while (value_5 != value_4);
            vector_2.m128_f32[0] = (float)(int)value_3;
            amount_2 = amount_1 / (float)((float)(int)value_5 * 1073741800.0);
            if (amount_2 > 0.001)
                *(float *)&airplay_level_slow =
                    (float)((float)((float)(amount_2 - *(float *)&airplay_level_slow) * vector_2.m128_f32[0]) * 0.0000045351476) +
                    *(float *)&airplay_level_slow;
            *(float *)&value_7 =
                (float)((float)((float)(amount_2 - *(float *)&airplay_level_fast) * vector_2.m128_f32[0]) * 0.000075585791) +
                *(float *)&airplay_level_fast;
            current_airplay_gain = (Vec128)(uint32)airplay_gain;
            amount_3 = *(float *)&value_7 * (float)(current_airplay_gain.m128_f32[0] * current_airplay_gain.m128_f32[0]);
            airplay_level_fast = value_7;
            if (amount_3 <= 0.064000003) {
                if ((float)((float)(*(float *)&airplay_gain * *(float *)&airplay_gain) * *(float *)&airplay_level_slow) <= 0.032000002) {
                    if (amount_3 < 0.032000002) {
                        vector_2.m128_f32[0] = (float)(vector_2.m128_f32[0] * 0.0000026) + vector_1.m128_f32[0];
                        current_airplay_gain = vector_2;
                        current_airplay_gain.m128_f32[0] = vector_2.m128_f32[0] * *(float *)&airplay_gain;
                    }
                } else {
                    current_airplay_gain.m128_f32[0] =
                        *(float *)&airplay_gain / (float)((float)(vector_2.m128_f32[0] * 0.0000026) + vector_1.m128_f32[0]);
                }
            } else {
                current_airplay_gain.m128_f32[0] =
                    *(float *)&airplay_gain / (float)((float)(vector_2.m128_f32[0] * 0.000026) + vector_1.m128_f32[0]);
            }
            vector_3 = (Vec128)0x40800000u;
            vector_4.m128_i32[0] = 1065353216;
            vector_4.m128_i32[1] = 1065353216;
            vector_4.m128_i32[2] = 1065353216;
            vector_4.m128_i32[3] = 1065353216;
            value_18 = value_3;
            vector_3.m128_i32[0] = minf(4.0, current_airplay_gain.m128_f32[0]);
            airplay_gain = v_blendvps(vector_3, vector_4, v_cmpltss(current_airplay_gain, vector_1)).m128_u32[0];
            resample_audio_2 = resample_audio(data_53a7e10, arg_1, value_3, &audio_output_data_53a5e10, 2048);
            atomic_add(&airplay_frames_received, resample_audio_2);
            resample_audio_3 = resample_audio_2;
            pthread_mutex_lock(&data_5305d50);
            if (resample_audio_3 > 0) {
                value_23 = value_1;
                value_8 = *(uint64 *)&ymmword_5305D90.m256_f32[6];
                value_9 = *(uint64 *)&ymmword_5305DB0.m256_f32[6];
                value_10 = *(uint64 *)&ymmword_5305D70.m256_f32[2];
                value_11 = *(uint64 *)ymmword_5305D70.m256_f32;
                value_12 = *(uint64 *)ymmword_5305D90.m256_f32;
                value_13 = LOW_INT32(ymmword_5305D70.m256_f32[6]);
                value_14 = 0;
                value_22 = *(uint64 *)ymmword_5305DB0.m256_f32;
                value_19 = data_5305d58;
                value_20 = data_5305d60;
                value_21 = data_5305d60 - 1;
                do {
                    value_12 += value_13;
                    if (value_12 >= 1000000) {
                        ++value_8;
                        value_12 -= 1000000;
                        *(uint64 *)&ymmword_5305D90.m256_f32[6] = value_8;
                    } else {
                        if (value_11 - value_10 >= value_20) {
                            ++value_10;
                            ++value_9;
                            *(uint64 *)&ymmword_5305D70.m256_f32[2] = value_10;
                            *(uint64 *)&ymmword_5305DB0.m256_f32[6] = value_9;
                        }
                        value_15 = value_11 + 1;
                        value_16 = *(uint32 *)((char *)&audio_output_data_53a5e10 + value_14);
                        *(uint64 *)ymmword_5305D70.m256_f32 = value_11 + 1;
                        *(uint32 *)(value_19 + 4LL * ((uint32)value_21 & (uint32)value_11)) = value_16;
                        if (value_12 > -1000000) {
                            ++value_11;
                        } else {
                            *(uint64 *)ymmword_5305DB0.m256_f32 = ++value_22;
                            if (value_15 - value_10 >= value_20) {
                                ++value_10;
                                ++value_9;
                                *(uint64 *)&ymmword_5305D70.m256_f32[2] = value_10;
                                *(uint64 *)&ymmword_5305DB0.m256_f32[6] = value_9;
                            }
                            value_11 += 2;
                            value_12 += 1000000;
                            *(uint64 *)ymmword_5305D70.m256_f32 = value_11;
                            *(uint32 *)(value_19 + 4LL * ((uint32)value_21 & (uint32)value_15)) = value_16;
                        }
                    }
                    value_14 += 4;
                } while (4LL * (uint32)resample_audio_3 != value_14);
                value_1 = value_23;
                *(uint64 *)ymmword_5305D90.m256_f32 = value_12;
            }
            value_17 = LOW32(ymmword_5305D70.m256_f32[0]) - LOW32(ymmword_5305D70.m256_f32[2]);
            if (LOW32(ymmword_5305D70.m256_f32[4]))
                goto LABEL_32;
            if (data_5305d64 + audio_output_data_5305d6c <= value_17)
                break;
        LABEL_3:
            result = pthread_mutex_unlock(&data_5305d50);
            vector_1 = (Vec128)0x3F800000u;
            value_2 = (int)value_1 <= (int)value_18;
            value_1 -= value_18;
            arg_1 += 2 * value_5;
            if (value_2)
                return result;
        }
        LOW32(ymmword_5305D70.m256_f32[4]) = 1;
        *(double *)&ymmword_5305D90.m256_f32[2] = (double)data_5305d64;
        *(uint64 *)&ymmword_5305D90.m256_f32[4] = 0;
    LABEL_32:
        if (data_5305d64 + audio_output_data_5305d68 < value_17) {
            *(uint64 *)&ymmword_5305D70.m256_f32[2] = *(uint64 *)ymmword_5305D70.m256_f32 - data_5305d64;
            ++*(uint64 *)&ymmword_5305DB0.m256_f32[2];
            *(double *)&ymmword_5305D90.m256_f32[2] = (double)data_5305d64;
            *(uint64 *)&ymmword_5305D90.m256_f32[4] = 0;
        }
        goto LABEL_3;
    }
    return result;
}

extern Vec256 ymmword_5305DB0;
extern Vec256 ymmword_5305D90;
extern Vec256 ymmword_5305D70;

// Thread that levels buffered sound, corrects drift and writes it to the game. Careful: this C does not know
// where the original gets ymm1 from; the ELF uses the exact code.
// LEOSTRIP: removed (custom radio: AirPlay sound out).
void *airplay_output_thread() {
    return (void *)0;
}

// ============================================================================
//  Built Again For Game 1.003.001
// ============================================================================

extern Vec256 ymmword_367A4FC;

// Copies sound samples in page sized pieces into the ring in game memory.
int64 write_tv_audio_to_game(char *text, uint32 arg_1, int arg_2) {
    uint32 value_1, value_4, value_5, value_6, value_8, value_10;
    int64 result, value_7;
    int value_2, value_3, value_9, value_11;
    char *text_1;

    value_1 = 4 * arg_1;
    if (value_1) {
        result = LOW32(ymmword_367A4FC.m256_f32[7]);
        value_2 = arg_2 - 1;
        value_9 = arg_2;
        value_11 = arg_2 - 1;
        while (1) {
            value_3 = 4096;
            text_1 = text;
            value_10 = value_1;
            value_4 = arg_2 - (value_2 & result);
            if (value_1 < value_4)
                value_4 = value_1;
            if (value_4 < 0x1000)
                value_3 = value_4;
            if (text)
                value_3 = value_4;
            else
                text = (char *)&audio_output_data_b4bec0;
            if (!tv_channel_mark_address_v1003)
                break;
            value_5 = (value_2 & result) + 147456;
            if (value_5 < 0x1000 || value_5 + value_3 > 0x130000 || __CFADD__(value_5, value_3))
                break;
            if (value_3) {
                value_6 = value_3;
                value_7 = value_5 + tv_channel_mark_address_v1003;
                do {
                    value_8 = 4096 - (value_7 & 0xFFF);
                    if (value_8 >= value_6)
                        value_8 = value_6;
                    if (is_direct_memory_access_enabled_v1003) {
                        result = copy_game_memory_direct_944a0((void *)value_7, (uint32)text, value_8, 1);
                        if ((uint32)result)
                            return result;
                    } else {
                        result = write_game_memory_83b50((void *)game_process_pid_v1003, value_7, text, value_8);
                        if ((uint32)result)
                            return result;
                    }
                    value_7 += value_8;
                    text += value_8;
                    value_6 -= value_8;
                } while (value_6);
                *(float *)&result = ymmword_367A4FC.m256_f32[7];
            }
            text = text_1;
            arg_2 = value_9;
            value_2 = value_11;
            result = (uint32)(value_3 + result);
            LOW32(ymmword_367A4FC.m256_f32[7]) = result;
            if (text_1)
                text = &text_1[value_3 & 0xFFFFFFFE];
            value_1 -= value_3;
            if (value_10 == value_3)
                goto LABEL_27;
        }
    } else {
    LABEL_27:
        result = arg_1;
        tv_audio_samples_written_v1003 += arg_1;
    }
    return result;
}

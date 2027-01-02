// ============================================================================
//  Time Effects
//  The game clock, day length and slow motion.
//
//  In this file:
//    Game Clock                                   5
//    Time Speed                                   2
// ============================================================================

#include "functions.h"

// ============================================================================
//  Game Clock
// ============================================================================

// Probably: returns a game value clamped, keeping a saved default.
int64 get_clamped_day_length(void) {
    int64 result;

    result = 33333;
    if ((uint32)((*(uint64 *)GAME_E7BE220) - 100001) >= 0xFFFE88FF) {
        if ((*(uint64 *)GAME_E7BE220) > 0x8234u) {
            return (*(uint64 *)GAME_E7BE220);
        } else {
            result = (*(uint64 *)GAME_E7BE220);
            if ((uint32)day_length_setting > (*(uint64 *)GAME_E7BE220)) {
                result = 33333;
                if ((uint32)day_length_setting < 0x8235)
                    return (uint32)day_length_setting;
            }
        }
    }
    return result;
}

// Computes the shared time of day from a start time and rate.
int64 get_synced_clock_minutes(int64 monotonic_time_us, double *pointer_1) {
    Vec128 vector_1;

    if (!AT(uint8, online_sync_data, 32))
        return 0;
    vector_1 =
        v_subpd((Vec128)v_punpckldq((Vec128)(uint64)(monotonic_time_us - AT(uint64, online_sync_data, 8)), (Vec128)(*(int128 *)0x241070LL)),
                (Vec128)block_240b70);
    *pointer_1 =
        AS(double, wrap_minutes_of_day(AS(vec_f4, v_haddpd(vector_1, vector_1).m128d_f64[0] / 1000000.0 / AT(double, online_sync_data, 24) +
                                                      (double)*(uint16 *)online_sync_data)));
    return 1;
}

// Wraps a value into 0 to 1440 minutes.
vec_f4 wrap_minutes_of_day(vec_f4 _XMM0_in) {
    Vec128 _XMM0 = {.f4 = _XMM0_in};
    int128 wide_1;
    Vec128 vector_1, vector_2;

    vector_1.m128d_f64[1] = *((double *)&wide_1 + 1);
    vector_1.m128d_f64[0] = (double)(int64)(*(double *)_XMM0.m128_u64 / 1440.0) * -1440.0 + *(double *)_XMM0.m128_u64;
    vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
    vector_2.m128d_f64[0] = vector_1.m128d_f64[0] + 1440.0;
    return AS(vec_f4, v_blendvpd(vector_1, vector_2, v_cmpltsd(vector_1, (Vec128)0)));
}

// Sets the in-game hour, minute and second.
void set_game_clock(int arg_1, int arg_2, int arg_3) {
    uint64 buffer_1[4];
    uint8 buffer_2[72];

    if (!is_game_clock_overridden && !(uint32)take_button_press(1)) {
        buffer_1[0] = arg_1;
        buffer_1[1] = arg_2;
        buffer_1[2] = arg_3;
        buffer_1[3] = 0;
        memset(buffer_2, 0, 32);
        call_native_guarded(NATIVE_SET_CLOCK_TIME, buffer_1, 4u, buffer_2);
    }
}

// Adds seconds to the in-game clock.
int64 add_game_clock_time(uint32 arg_1) {
    uint64 buffer_1[4];

    buffer_1[0] = arg_1 / 0xE10;
    buffer_1[1] = arg_1 / 0x3C % 0x3C;
    buffer_1[2] = arg_1 % 0x3C;
    return call_native_no_result_buffer(NATIVE_ADD_TO_CLOCK_TIME, buffer_1, 3);
}

// ============================================================================
//  Time Speed
// ============================================================================

// Sets the time scale for the dive and restores it afterwards.
int64 set_dive_slow_motion(int arg_1) {
    int value_1, value_2;
    int64 result;
    float amount_1;

    if (!arg_1) {
        if (!dive_time_scale_divisor)
            return result;
        goto LABEL_12;
    }
    value_1 = arg_1;
    result = take_button_press(8);
    value_2 = 0;
    if (!(uint32)result)
        value_2 = arg_1;
    if (value_2 != dive_time_scale_divisor) {
        if (value_2) {
        LABEL_11:
            amount_1 = 1.0 / (float)arg_1;
        LABEL_13:
            result = call_native_with_arguments(NATIVE_SET_TIME_SCALE, 1u, LOW32(amount_1), 0, 0, 0);
            dive_time_scale_divisor = value_1;
            return result;
        }
    LABEL_12:
        value_1 = 0;
        amount_1 = data_240c30[slow_motion_level & 3];
        goto LABEL_13;
    }
    if (value_2) {
        result = menu_frame_counter / 0x1Eu;
        if (!(menu_frame_counter % 0x1Eu))
            goto LABEL_11;
    }
    return result;
}

extern Vec256 ymmword_2EAA68;

// Clears the remembered time scale when something else has changed the game's value.
void forget_forced_time_scale(void) {
    if (*(float *)&forced_time_scale != 0.0 &&
        ((*(uint64 *)GAME_AFAB484) != *(float *)&forced_time_scale ||
         dive_time_scale_divisor && (float)(1.0 / (float)dive_time_scale_divisor) == (*(uint64 *)GAME_AFAB484) ||
         LOW32(ymmword_2EAA68.m256_f32[1]) &&
             (float)((float)LOW32(ymmword_2EAA68.m256_f32[1]) * 0.0099999998) == (*(uint64 *)GAME_AFAB484) ||
         (uint32)set_rain_level(AS(vec_f4, 1.0)) && (*(uint64 *)GAME_AFAB484) != *(float *)&forced_time_scale)) {
        forced_time_scale = 0;
    }
}

// ============================================================================
//  Plugin Api
//  The functions that Luau plugin scripts can call.
//
//  In this file:
//    Script Setup                                 8
//    Game State                                   6
//    Game Actions                                 9
//    Screen And Menu                              5
//    Callbacks And Storage                        6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Script Setup
// ============================================================================

// Removes unsafe Luau globals and registers the menu's script functions.
int64 setup_plugin_environment(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_8, value_9, value_10, value_11, value_12, value_13, value_14;
    int64 value_15, value_16, value_17, value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_26, value_27,
        value_28;
    int64 value_29, value_30;
    int value_31;
    char *text;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    value_4 = 0;
    value_5 = 0;
    value_6 = 0;
    value_7 = 0;
    value_8 = 0;
    value_9 = 0;
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    value_14 = 0;
    value_15 = 0;
    value_16 = 0;
    value_17 = 0;
    value_18 = 0;
    value_19 = 0;
    value_20 = 0;
    value_21 = 0;
    value_22 = 0;
    value_23 = 0;
    value_24 = 0;
    value_25 = 0;
    value_26 = 0;
    value_2 = *(uint64 *)sub_896F90(arg_1);
    sub_89DEA0(arg_1);
    ((long (*)())library_894420)(arg_1, value_1, value_3, value_4, value_5);
    library_895980(arg_1, 4294957294LL, "os");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_6, value_7, value_8);
    library_895980(arg_1, 4294957294LL, "debug");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_9, value_10, value_11);
    library_895980(arg_1, 4294957294LL, "coroutine");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_12, value_13, value_14);
    library_895980(arg_1, 4294957294LL, "pcall");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_15, value_16, value_17);
    library_895980(arg_1, 4294957294LL, "xpcall");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_18, value_19, value_20);
    library_895980(arg_1, 4294957294LL, "getfenv");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_21, value_22, value_23);
    library_895980(arg_1, 4294957294LL, "setfenv");
    ((long (*)())library_894420)(arg_1, 4294957294LL, value_24, value_25, value_26);
    library_895980(arg_1, 4294957294LL, "newproxy");
    value_27 = AT(uint64, value_2, 8);
    if (AT(uint32, value_27, 524)) {
        text = "print";
        library_894b10(arg_1, lua_print, "print", 0, 0);
    } else {
        sub_8948F0(arg_1, value_27);
        library_895980(arg_1, 4294957294LL, "SCRIPT_NAME");
        library_894b10(arg_1, lua_require, "require", 0, 0);
        library_895980(arg_1, 4294957294LL, "require");
        library_894b10(arg_1, lua_print, "log", 0, 0);
        library_895980(arg_1, 4294957294LL, "log");
        library_894b10(arg_1, lua_print, "print", 0, 0);
        library_895980(arg_1, 4294957294LL, "print");
        library_894b10(arg_1, lua_toast, "toast", 0, 0);
        library_895980(arg_1, 4294957294LL, "toast");
        library_894b10(arg_1, lua_wait, "wait", 0, 0);
        library_895980(arg_1, 4294957294LL, "wait");
        library_894b10(arg_1, lua_wait, "WAIT", 0, 0);
        library_895980(arg_1, 4294957294LL, "WAIT");
        library_894b10(arg_1, lua_now, "now", 0, 0);
        library_895980(arg_1, 4294957294LL, "now");
        library_894b10(arg_1, lua_get_player_position, "player_pos", 0, 0);
        library_895980(arg_1, 4294957294LL, "player_pos");
        library_894b10(arg_1, lua_get_player_ped, "player_health", 0, 0);
        library_895980(arg_1, 4294957294LL, "player_health");
        library_894b10(arg_1, lua_get_player_heading, "player_speed", 0, 0);
        library_895980(arg_1, 4294957294LL, "player_speed");
        library_894b10(arg_1, lua_get_player_vehicle, "clock_hour", 0, 0);
        library_895980(arg_1, 4294957294LL, "clock_hour");
        library_895430(arg_1, 0, 0);
        library_894b10(arg_1, lua_add_tick_handler, "on_tick", 0, 0);
        library_895980(arg_1, 4294967294LL, "on_tick");
        library_894b10(arg_1, lua_wait, "wait", 0, 0);
        library_895980(arg_1, 4294967294LL, "wait");
        library_894b10(arg_1, lua_print, "log", 0, 0);
        library_895980(arg_1, 4294967294LL, "log");
        library_895430(arg_1, 0, 0);
        library_894b10(arg_1, lua_return_false, "available", 0, 0);
        library_895980(arg_1, 4294967294LL, "available");
        sub_895530(arg_1, 0xFFFFFFFFLL, 1);
        library_895980(arg_1, 4294967294LL, "native");
        text = "vise";
    }
    library_895980(arg_1, 4294957294LL, text);
    sub_89DF70(arg_1);
    value_28 = sub_893560(arg_1);
    library_896e80(arg_1, 0xFFFFFFFFLL);
    sub_89E0E0(value_28);
    value_29 = AT(uint64, value_2, 8);
    if (AT(uint32, value_29, 524)) {
        library_894b10(value_28, lua_get_game_snapshot, "sdk_frame", 0, 0);
        library_895980(value_28, 4294957294LL, "sdk_frame");
        library_894b10(value_28, lua_draw_hud, "sdk_draw", 0, 0);
        library_895980(value_28, 4294957294LL, "sdk_draw");
        library_894b10(value_28, lua_set_stop_callback, "sdk_on_stop", 0, 0);
        library_895980(value_28, 4294957294LL, "sdk_on_stop");
        value_30 = AT(uint64, value_2, 8);
        if (AT(uint32, value_30, 524) == 2) {
            if (AT(uint64, value_30, 25024)) {
                library_894b10(value_28, lua_access_plugin_store, "sdk_store", 0, 0);
                library_895980(value_28, 4294957294LL, "sdk_store");
                library_894b10(value_28, lua_get_json_string_size, "sdk_string_size", 0, 0);
                library_895980(value_28, 4294957294LL, "sdk_string_size");
            }
            library_894b10(value_28, lua_request_game_action, "sdk_submit", 0, 0);
            library_895980(value_28, 4294957294LL, "sdk_submit");
            library_894b10(value_28, lua_poll_action, "sdk_poll", 0, 0);
            library_895980(value_28, 4294957294LL, "sdk_poll");
            library_894b10(value_28, lua_release_action, "sdk_cancel", 0, 0);
            library_895980(value_28, 4294957294LL, "sdk_cancel");
            library_894b10(value_28, lua_cancel_action, "sdk_release", 0, 0);
            library_895980(value_28, 4294957294LL, "sdk_release");
            value_31 = *(uint32 *)(AT(uint64, value_2, 8) + 24860LL);
            if ((value_31 & 0x10000) != 0) {
                library_894b10(value_28, lua_control_input_focus, "sdk_focus", 0, 0);
                library_895980(value_28, 4294957294LL, "sdk_focus");
                value_31 = *(uint32 *)(AT(uint64, value_2, 8) + 24860LL);
            }
            if ((value_31 & 0x1000) != 0) {
                library_894b10(value_28, lua_manage_map_marker, "sdk_map", 0, 0);
                library_895980(value_28, 4294957294LL, "sdk_map");
            }
        }
        library_894b10(value_28, lua_wait, "wait", 0, 0);
        library_895980(value_28, 4294957294LL, "wait");
        library_894b10(value_28, lua_now, "now", 0, 0);
        library_895980(value_28, 4294957294LL, "now");
        value_29 = AT(uint64, value_2, 8);
    }
    AT(uint64, value_2, 16) = value_28;
    AT(uint32, value_2, 232) = 1;
    if ((uint32)sub_8C0B40(value_28, value_29, AT(uint64, value_2, 288), AT(uint64, value_2, 280), 0)) {
        sub_8932E0(value_28, arg_1, 1);
        sub_8931B0(arg_1);
    }
    return 0;
}

// Script print that writes to the plugin log.
int64 lua_print(int64 arg_1) {
    int64 value_1;
    void *pointer_1;

    pointer_1 = *(void **)(*(uint64 *)((long (*)())sub_896F90)() + 8LL);
    value_1 = sub_898450(arg_1, 1, 0);
    log_plugin_message(pointer_1, value_1);
    return 0;
}

// Script require that only serves the @gta6/game and @gta6/ui modules.
int64 lua_require(int64 arg_1) {
    int64 value_1, value_2, value_3, value_5;
    bool value_4;
    int value_6;

    value_1 = *(uint64 *)((long (*)())sub_896F90)();
    value_2 = sub_8973D0(arg_1, 1, &value_5);
    if (value_5 == 10) {
        if (!(*(uint64 *)value_2 ^ 0x61672F3661746740LL | AT(uint16, value_2, 8) ^ 0x656DLL)) {
            value_3 = AT(uint32, value_1, 312);
            if ((uint32)value_3) {
            LABEL_12:
                sub_895300(arg_1, 4294957296LL, value_3);
                return 1;
            }
            value_6 = 0;
            goto LABEL_9;
        }
    LABEL_14:
        sub_897110(arg_1, "only @gta6/game and @gta6/ui are available");
    }
    if (value_5 != 8 || *(uint64 *)value_2 != 0x69752F3661746740LL)
        goto LABEL_14;
    if (AT(uint32, value_1, 312)) {
    LABEL_11:
        value_3 = AT(uint32, value_1, 320);
        goto LABEL_12;
    }
    LOW8(value_2) = 1;
    value_6 = value_2;
LABEL_9:
    if ((uint32)sub_8C0B40(arg_1, "@gta6/game", AT(uint64, value_1, 296), AT(uint64, value_1, 304), 0))
        sub_8931B0(arg_1);
    library_895430(arg_1, 0, 0);
    library_894b10(arg_1, lua_query_game_value, "read", 0, 0);
    library_895980(arg_1, 4294967294LL, "read");
    library_894b10(arg_1, lua_apply_game_effect, "write", 0, 0);
    library_895980(arg_1, 4294967294LL, "write");
    library_894b10(arg_1, lua_block_control, "bind", 0, 0);
    library_895980(arg_1, 4294967294LL, "bind");
    library_894b10(arg_1, lua_notify, "log", 0, 0);
    library_895980(arg_1, 4294967294LL, "log");
    library_894b10(arg_1, lua_request_world_action, "request", 0, 0);
    library_895980(arg_1, 4294967294LL, "request");
    library_894b10(arg_1, lua_get_request_result, "result", 0, 0);
    library_895980(arg_1, 4294967294LL, "result");
    library_894b10(arg_1, lua_raise_script_error, "cancel", 0, 0);
    library_895980(arg_1, 4294967294LL, "cancel");
    library_894b10(arg_1, lua_set_menu_action, "widget", 0, 0);
    library_895980(arg_1, 4294967294LL, "widget");
    library_894b10(arg_1, lua_set_menu_text, "text", 0, 0);
    library_895980(arg_1, 4294967294LL, "text");
    library_894590(arg_1, 1);
    library_895980(arg_1, 4294967294LL, "detonate");
    library_894590(arg_1, 2);
    library_895980(arg_1, 4294967294LL, "headlight");
    library_894590(arg_1, 4);
    library_895980(arg_1, 4294967294LL, "tap");
    library_894590(arg_1, 8);
    library_895980(arg_1, 4294967294LL, "hold");
    library_894590(arg_1, 16);
    library_895980(arg_1, 4294967294LL, "ability");
    library_894590(arg_1, 32);
    library_895980(arg_1, 4294967294LL, "spawn");
    library_894590(arg_1, 64);
    library_895980(arg_1, 4294967294LL, "waypoint");
    sub_895D20(arg_1, 1, 3);
    AT(uint32, value_1, 320) = library_896e80(arg_1, 0xFFFFFFFFLL);
    library_8936a0(arg_1, 4294967294LL);
    AT(uint32, value_1, 316) = library_896e80(arg_1, 0xFFFFFFFFLL);
    library_8936a0(arg_1, 4294967294LL);
    AT(uint32, value_1, 312) = library_896e80(arg_1, 0xFFFFFFFFLL);
    value_4 = (uint8)value_6 == 0;
    *(uint32 *)(AT(uint64, value_1, 8) + 520LL) = 1;
    if (!value_4)
        goto LABEL_11;
    return 1;
}

// Script function that shows a message on screen.
int64 lua_toast(int64 arg_1) {
    int64 value_1;
    void *pointer_1;

    pointer_1 = *(void **)(*(uint64 *)((long (*)())sub_896F90)() + 8LL);
    value_1 = sub_8973D0(arg_1, 1, 0);
    show_plugin_toast(pointer_1, value_1);
    return 0;
}

// Suspends a script for the given milliseconds.
int64 lua_wait(int64 arg_1) {
    int64 value_1, value_2;
    double amount_1;
    char *text;

    value_1 = sub_896F90(arg_1);
    value_2 = *(uint64 *)value_1;
    if (*(uint32 *)(*(uint64 *)(*(uint64 *)value_1 + 8LL) + 524LL) && arg_1 == *(uint64 *)value_2) {
        text = "wait not allowed during stop";
    LABEL_8:
        sub_897110(arg_1, text);
    }
    amount_1 = library_897560(arg_1, 1, 0.0);
    if (amount_1 < 0.0 || amount_1 > 86400000.0) {
        text = "wait expects 0..86400000 ms";
        goto LABEL_8;
    }
    *(uint64 *)(value_2 + 24LL * AT(uint32, value_2, 236) + 32) =
        *(uint64 *)(AT(uint64, value_2, 8) + 416LL) +
        ((int64)amount_1 | ((int64)amount_1 >> 63) & (int64)(amount_1 - 9.223372036854776e18));
    return library_89a170(arg_1, 0);
}

// Returns the script clock in seconds.
int64 lua_now(int64 arg_1) {
    Vec128 vector_1;

    vector_1 = v_subpd(
        (Vec128)v_unpcklps((Vec128) * (uint64 *)(*(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL) + 416LL), (Vec128)(*(int128 *)0xAB6350LL)),
        (Vec128)block_ab58e0);
    library_8944d0(arg_1, v_shufpd(vector_1, vector_1, 1).m128d_f64[0] + vector_1.m128d_f64[0]);
    return 1;
}

// Shows a script message as toast or logs it.
int64 lua_notify(int64 arg_1) {
    int64 value_1;
    uint32 *pointer_1;

    pointer_1 = *(uint32 **)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_1 = sub_8973D0(arg_1, 1, 0);
    if (pointer_1[128] || (uint32)library_893fc0(arg_1, 2))
        show_plugin_toast(pointer_1, value_1);
    log_plugin_message(pointer_1, value_1);
    return 0;
}

// Logs and shows a message, then raises a Luau error.
void __noreturn lua_raise_script_error(int64 arg_1) {
    int64 value_1;
    void *pointer_1;

    pointer_1 = *(void **)(get_current_plugin_vm() + 8);
    value_1 = sub_8973D0(arg_1, 1, 0);
    log_plugin_message(pointer_1, value_1);
    show_plugin_toast(pointer_1, value_1);
    sub_894D70(arg_1, &data_5305d18, 0);
    sub_8931B0(arg_1);
}

// ============================================================================
//  Game State
// ============================================================================

// Returns the player's three coordinates when the snapshot is valid.
int64 lua_get_player_position(int64 arg_1) {
    int64 value_1;

    value_1 = *(uint64 *)(*(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL) + 432LL);
    if (!AT(uint32, value_1, 56))
        return 0;
    library_8944d0(arg_1, AT(float, value_1, 32));
    library_8944d0(arg_1, AT(float, value_1, 36));
    library_8944d0(arg_1, AT(float, value_1, 40));
    return 3;
}

// Probably: returns an integer of the player snapshot, probably the ped handle.
int64 lua_get_player_ped(int64 arg_1) {
    int64 value_1;

    value_1 = *(uint64 *)(*(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL) + 432LL);
    if (!AT(uint32, value_1, 56))
        return 0;
    library_894590(arg_1, AT(uint32, value_1, 48));
    return 1;
}

// Probably: returns a float of the player snapshot, probably the heading.
int64 lua_get_player_heading(int64 arg_1) {
    int64 value_1;

    value_1 = *(uint64 *)(*(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL) + 432LL);
    if (!AT(uint32, value_1, 56))
        return 0;
    library_8944d0(arg_1, AT(float, value_1, 44));
    return 1;
}

// Probably: returns a second integer of the player snapshot, probably the vehicle.
int64 lua_get_player_vehicle(int64 arg_1) {
    int64 value_1;

    value_1 = *(uint64 *)(*(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL) + 432LL);
    if (!AT(uint32, value_1, 56))
        return 0;
    library_894590(arg_1, AT(uint32, value_1, 52));
    return 1;
}

// Builds a table of time, controls, player, vehicle and waypoint state for a script.
int64 lua_get_game_snapshot(int64 arg_1) {
    int64 value_1, value_2, value_5;
    uint32 value_3, value_9;
    int value_4, value_10, value_12;
    Vec128 vector_1, vector_2;
    double amount_1;
    char value_6, value_11;
    float amount_2;
    int64 value_7;
    int16 value_8;
    uint32 *pointer_1;
    uint32 *pointer_2;
    uint32 *pointer_3;
    uint32 *pointer_4;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_2 = AT(uint64, value_1, 432);
    pointer_1 = *(uint32 **)(value_1 + 440);
    if ((uint32)sub_893B40(arg_1, 1) != 3 || (value_3 = 0, library_893de0(arg_1, 1, 0) != (double)AT(uint32, value_2, 4))) {
        value_12 = sub_893690(arg_1);
        if (AT(uint32, value_1, 524) == 2 && (int)sub_893690(arg_1) >= 2 && (uint32)library_893fc0(arg_1, 2)) {
            value_4 = AT(uint32, value_1, 24860);
            if ((value_4 & 0x4080) != 0)
                AT(uint8, value_1, 460) |= 1u;
            if ((value_4 & 0x4000) != 0)
                AT(uint8, value_1, 460) |= 2u;
        }
        pointer_4 = pointer_1;
        memset((void *)(value_1 + 528), 0, 0x5E9Cu);
        library_895430(arg_1, 0, 0);
        library_8944d0(arg_1, (double)AT(uint32, value_2, 4));
        library_895980(arg_1, 4294967294LL, "sequence");
        vector_1 = v_subpd((Vec128)v_unpcklps((Vec128)AT(uint64, value_1, 25032), (Vec128)(*(int128 *)0xAB6350LL)), (Vec128)block_ab58e0);
        library_8944d0(arg_1, v_shufpd(vector_1, vector_1, 1).m128d_f64[0] + vector_1.m128d_f64[0]);
        library_895980(arg_1, 4294967294LL, "generation");
        vector_2 = v_subpd((Vec128)v_unpcklps((Vec128)AT(uint64, value_1, 416), (Vec128)(*(int128 *)0xAB6350LL)), (Vec128)block_ab58e0);
        library_8944d0(arg_1, v_shufpd(vector_2, vector_2, 1).m128d_f64[0] + vector_2.m128d_f64[0]);
        library_895980(arg_1, 4294967294LL, "time");
        if (!value_12 && AT(uint32, value_1, 524) == 2) {
            library_894cb0(arg_1, AT(uint64, value_1, 448) != 0);
            library_895980(arg_1, 4294967294LL, "controls");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "analog");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "paths");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "rider");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "advanceClock");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "textures");
            library_894cb0(arg_1, 1);
            library_895980(arg_1, 4294967294LL, "sprites");
            library_895430(arg_1, 0, 0);
            library_895430(arg_1, 0, 0);
            sub_8947F0(arg_1, "k", 1);
            library_895980(arg_1, 4294967294LL, "__mode");
            sub_895BA0(arg_1, 4294967294LL);
            library_895980(arg_1, 4294967294LL, "weakHandles");
        }
        if (AT(uint32, value_2, 56) && (AT(uint32, value_1, 524) != 2 || pointer_1[19])) {
            library_8944d0(arg_1, (double)pointer_1[1]);
            library_895980(arg_1, 4294967294LL, "ped");
            library_8944d0(arg_1, (double)pointer_1[16]);
            library_895980(arg_1, 4294967294LL, "vehicle");
            library_8944d0(arg_1, AT(float, value_2, 44));
            library_895980(arg_1, 4294967294LL, "speed");
            library_8944d0(arg_1, AT(float, value_2, 32));
            library_895980(arg_1, 4294967294LL, "x");
            library_8944d0(arg_1, AT(float, value_2, 36));
            library_895980(arg_1, 4294967294LL, "y");
            library_8944d0(arg_1, AT(float, value_2, 40));
            library_895980(arg_1, 4294967294LL, "z");
            value_5 = AT(uint64, value_1, 448);
            if (value_5 && AT(uint64, value_5, 8) != value_1 && AT(uint64, value_5, 8) != 0) {
                amount_1 = 2147483648.0;
                pointer_2 = pointer_1;
                value_6 = 1;
            } else {
                pointer_2 = pointer_1;
                value_6 = 0;
                amount_1 = (double)pointer_4[17];
            }
            library_8944d0(arg_1, amount_1);
            library_895980(arg_1, 4294967294LL, "buttons");
            if (AT(uint32, value_1, 524) == 2 && !((uint8)value_6 | ((AT(uint8, value_1, 24860) & 0x40) == 0)) &&
                (pointer_2[17] & 0x80000000) == 0) {
                library_8944d0(arg_1, (double)(*((uint8 *)pointer_2 + 672) + (*((uint8 *)pointer_2 + 672) >= 0) - 128) / 127.0);
                library_895980(arg_1, 4294967294LL, "lx");
                library_8944d0(arg_1, (double)(*((uint8 *)pointer_4 + 673) + (*((uint8 *)pointer_4 + 673) >= 0) - 128) / 127.0);
                library_895980(arg_1, 4294967294LL, "ly");
                library_8944d0(arg_1, (double)(*((uint8 *)pointer_4 + 674) + (*((uint8 *)pointer_4 + 674) >= 0) - 128) / 127.0);
                library_895980(arg_1, 4294967294LL, "rx");
                library_8944d0(arg_1, (double)(*((uint8 *)pointer_4 + 675) + (*((uint8 *)pointer_4 + 675) >= 0) - 128) / 127.0);
                library_895980(arg_1, 4294967294LL, "ry");
                library_8944d0(arg_1, (double)*((uint8 *)pointer_4 + 676) / 255.0);
                library_895980(arg_1, 4294967294LL, "l2");
                library_8944d0(arg_1, (double)*((uint8 *)pointer_4 + 677) / 255.0);
                library_895980(arg_1, 4294967294LL, "r2");
                pointer_2 = pointer_4;
            }
            if (value_6) {
                library_894cb0(arg_1, 1);
                library_895980(arg_1, 4294967294LL, "focusTaken");
            }
            if (value_12 && AT(uint32, value_1, 456)) {
                library_894cb0(arg_1, 1);
                library_895980(arg_1, 4294967294LL, "inputReset");
                AT(uint32, value_1, 456) = 0;
            }
            if (AT(uint32, value_1, 524) == 2) {
                if ((AT(uint8, value_1, 24861) & 0x20) != 0 && AT(int, value_2, 48) > 0 && !pointer_2[16] && pointer_2[165] - 1 <= 0x27) {
                    amount_2 = *((float *)pointer_2 + 167);
                    if (amount_2 >= 0.0 && amount_2 <= 1.0 && pointer_2[166] <= 1) {
                        library_895430(arg_1, 0, 4);
                        sub_8948F0(arg_1, (char *)plugin_api_data_b4d0fc + plugin_api_data_b4d0fc[pointer_2[165] - 1]);
                        library_895980(arg_1, 4294967294LL, "clip");
                        library_8944d0(arg_1, *((float *)pointer_4 + 167));
                        library_895980(arg_1, 4294967294LL, "progress");
                        library_8944d0(arg_1, 1.0);
                        library_895980(arg_1, 4294967294LL, "rate");
                        library_894cb0(arg_1, pointer_4[166]);
                        library_895980(arg_1, 4294967294LL, "looping");
                        library_895980(arg_1, 4294967294LL, "animation");
                        pointer_2 = pointer_4;
                    }
                }
                library_8944d0(arg_1, (double)AT(int, value_2, 48));
                library_895980(arg_1, 4294967294LL, "health");
                library_8944d0(arg_1, (double)(int)pointer_2[2]);
                library_895980(arg_1, 4294967294LL, "maxHealth");
                if (AT(char, value_1, 24860) < 0) {
                    library_8944d0(arg_1, (double)(int)pointer_2[3]);
                    library_895980(arg_1, 4294967294LL, "wanted");
                    library_8944d0(arg_1, (double)(int)pointer_2[4]);
                    library_895980(arg_1, 4294967294LL, "maxWanted");
                }
                library_8944d0(arg_1, (double)AT(int, value_2, 52));
                library_895980(arg_1, 4294967294LL, "hour");
                library_8944d0(arg_1, (double)(int)pointer_2[5]);
                library_895980(arg_1, 4294967294LL, "minute");
                library_8944d0(arg_1, (double)(int)pointer_2[6]);
                library_895980(arg_1, 4294967294LL, "second");
                value_7 = 0;
                if (pointer_2[18] == 1) {
                    value_7 = 1;
                    if ((AT(uint8, value_1, 460) & 1) != 0)
                        value_7 = *((uint8 *)pointer_4 + 678) == 1;
                }
                library_894cb0(arg_1, value_7);
                library_895980(arg_1, 4294967294LL, "driver");
                value_8 = AT(uint16, value_1, 460);
                if ((value_8 & 1) != 0) {
                    pointer_3 = pointer_4;
                    if (pointer_4[16]) {
                        value_9 = pointer_4[18];
                        if (value_9 <= 1) {
                            value_10 = *((uint8 *)pointer_4 + 678);
                            if ((uint8)(value_10 - 1) <= 0xFu && (value_9 != 1) != (value_10 == 1)) {
                                library_8944d0(arg_1, (double)(value_10 - 1));
                                library_895980(arg_1, 4294967294LL, "seat");
                                value_8 = AT(uint16, value_1, 460);
                            }
                        }
                    }
                } else {
                    pointer_3 = pointer_4;
                }
                if ((value_8 & 2) != 0) {
                    value_11 = *((uint8 *)pointer_3 + 679);
                    if ((uint8)(value_11 - 1) <= 1u) {
                        library_894cb0(arg_1, value_11 == 2);
                        library_895980(arg_1, 4294967294LL, "ragdoll");
                    }
                }
                if (pointer_3[13]) {
                    library_8944d0(arg_1, *((float *)pointer_3 + 10));
                    library_895980(arg_1, 4294967294LL, "waypointX");
                    library_8944d0(arg_1, *((float *)pointer_3 + 11));
                    library_895980(arg_1, 4294967294LL, "waypointY");
                }
            }
        }
        return 1;
    }
    return value_3;
}

// Returns one named game value such as health, heading or waypoint.
int64 lua_query_game_value(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5;
    double amount_1;
    char *text_1;

    value_1 = 1;
    value_2 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_3 = AT(uint64, value_2, 440);
    text_1 = (char *)sub_8973D0(arg_1, 1, 0);
    if (!strcmp(text_1, "valid")) {
        library_894cb0(arg_1, *(uint32 *)(AT(uint64, value_2, 432) + 56LL) != 0);
        return value_1;
    }
    if (!strcmp(text_1, "keys")) {
        value_4 = AT(uint32, value_2, 512);
    LABEL_20:
        sub_894650(arg_1, value_4);
        return value_1;
    }
    if (!strcmp(text_1, "ped")) {
        value_4 = AT(uint32, value_3, 4);
        goto LABEL_20;
    }
    if (!strcmp(text_1, "heading")) {
        amount_1 = AT(float, value_3, 48);
    LABEL_18:
        library_8944d0(arg_1, amount_1);
        return value_1;
    }
    if (!strcmp(text_1, "vehicle")) {
        value_4 = AT(uint32, value_3, 64);
        goto LABEL_20;
    }
    if (!strcmp(text_1, "vehHealth")) {
        value_5 = AT(uint32, value_3, 56);
        goto LABEL_30;
    }
    if (!strcmp(text_1, "vehMax")) {
        value_5 = AT(uint32, value_3, 60);
        goto LABEL_30;
    }
    if (strcmp(text_1, "waypoint")) {
        if (!strcmp(text_1, "maxHealth")) {
            value_5 = AT(uint32, value_3, 8);
        } else if (!strcmp(text_1, "wanted")) {
            value_5 = AT(uint32, value_3, 12);
        } else {
            if (strcmp(text_1, "maxWanted")) {
                if (strcmp(text_1, "time"))
                    sub_897110(arg_1, "unsupported game query");
                amount_1 = (double)*(int *)(AT(uint64, value_2, 432) + 52LL) * 3600.0 + (double)AT(int, value_3, 20) * 60.0 +
                           (double)AT(int, value_3, 24) + (double)AT(int, value_2, 472);
                goto LABEL_18;
            }
            value_5 = AT(uint32, value_3, 16);
        }
    LABEL_30:
        library_894590(arg_1, value_5);
        return value_1;
    }
    if (AT(uint32, value_3, 52)) {
        library_8944d0(arg_1, AT(float, value_3, 40));
        library_8944d0(arg_1, AT(float, value_3, 44));
        return 2;
    } else {
        return 0;
    }
}

// ============================================================================
//  Game Actions
// ============================================================================

// Checks permission and requests a named action such as healing or teleporting.
int64 lua_request_game_action(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_4, value_7, value_8, value_10, value_11, value_12, value_13, value_15, value_16, value_18, value_20, value_21,
        value_22;
    int64 value_23, value_24;
    uint64 value_2, n;
    uint32 value_3;
    int value_5, value_9, plugin_request_id_2, value_14, value_17, value_19, plugin_request_id, value_25;
    char value_6;
    double amount_1, amount_2;
    char *text;
    void *pointer_1;
    uint32 *pointer_2;
    char *text_2;
    char *text_3;
    uint32 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    uint32 *pointer_6;

    // Never set in the original either: leftovers of the registers.
    value_10 = 0;
    value_11 = 0;
    value_12 = 0;
    value_13 = 0;
    value_20 = 0;
    value_21 = 0;
    text = (uint8 *)0x1LL;
    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(vector_1.m128d_f64[0]) + 8LL);
    pointer_1 = (void *)sub_8973D0(arg_1, 1, &n);
    value_2 = n;
    pointer_2 = (uint32 *)(n - 11);
    switch (n) {
    case 0xBuLL:
        text = "Player.heal";
        if (memcmp(pointer_1, "Player.heal", n))
            goto LABEL_26;
        value_3 = 2;
        goto LABEL_16;
    case 0xDuLL:
        text = "World.advance";
        if (memcmp(pointer_1, "World.advance", n))
            goto LABEL_26;
        value_3 = 3;
        value_4 = 4;
        text_2 = "CONFLICT";
        goto LABEL_17;
    case 0xEuLL:
        text = "Vehicle.repair";
        value_5 = (int)pointer_1;
        if (memcmp(pointer_1, "Vehicle.repair", n))
            goto LABEL_26;
        value_3 = 1;
        LOW8(value_5) = 1;
        value_4 = 4;
        text_2 = "BUSY";
        value_6 = 1;
        if (AT(uint32, value_1, 524) != 2)
            goto LABEL_28;
        goto LABEL_18;
    case 0x10uLL:
        text = "World.slowMotion";
        if (memcmp(pointer_1, "World.slowMotion", n))
            goto LABEL_26;
        value_3 = 6;
        goto LABEL_16;
    case 0x11uLL:
        text = "Player.invincible";
        if (memcmp(pointer_1, "Player.invincible", n))
            goto LABEL_26;
        value_4 = 4;
        text_2 = "BUSY";
        value_5 = 0;
        value_6 = 0;
        value_3 = 4;
        if (AT(uint32, value_1, 524) != 2)
            goto LABEL_28;
        goto LABEL_18;
    case 0x16uLL:
        text = "Player.suppressRagdoll";
        if (memcmp(pointer_1, "Player.suppressRagdoll", n))
            goto LABEL_26;
        value_3 = 5;
    LABEL_16:
        value_4 = 4;
        text_2 = "BUSY";
    LABEL_17:
        value_5 = 0;
        value_6 = 0;
        if (AT(uint32, value_1, 524) == 2)
            goto LABEL_18;
        goto LABEL_28;
    case 0x19uLL:
        text = "Player.teleportToWaypoint";
        if (memcmp(pointer_1, "Player.teleportToWaypoint", n))
            goto LABEL_26;
        value_5 = 0;
        value_6 = 1;
        value_4 = 1;
        text_2 = "BUSY";
        value_3 = 0;
        if (AT(uint32, value_1, 524) != 2)
            goto LABEL_28;
    LABEL_18:
        value_2 = value_3;
        pointer_2 = plugin_api_data_b4d1a0;
        if ((plugin_api_data_b4d1a0[value_3] & ~AT(uint32, value_1, 24860)) != 0) {
        LABEL_28:
            ((long (*)())library_894420)(arg_1, value_4, value_2, pointer_2);
            text_3 = "DENIED";
            goto LABEL_39;
        }
        value_7 = AT(uint64, value_1, 432);
        if (!AT(uint32, value_7, 56) || (pointer_2 = *(uint32 **)(value_1 + 440), !pointer_2[19]) || !pointer_2[1] ||
            AT(int, value_7, 48) <= 0) {
        LABEL_38:
            ((long (*)())library_894420)(arg_1, value_4, value_2, pointer_2);
            text_3 = "NOT_READY";
            goto LABEL_39;
        }
        LOW32(amount_2) = value_5;
        value_25 = value_4;
        pointer_6 = pointer_2;
        value_24 = value_7;
        value_23 = value_3;
        if ((uint32)is_effect_slot_held(value_3)) {
            ((long (*)())library_894420)(arg_1, value_4, value_2, pointer_2);
            value_8 = arg_1;
            text_3 = text_2;
        LABEL_40:
            sub_8948F0(value_8, text_3);
            return 2;
        }
        if (!value_6) {
            switch (value_3) {
            case 2u:
                value_9 = pointer_6[2];
                if (value_9 <= 0)
                    goto LABEL_38;
                if (AT(uint32, value_24, 48) < value_9)
                    AT(uint8, value_1, 464) |= 8u;
                goto LABEL_57;
            case 3u:
                vector_1.m128d_f64[0] = library_897520(arg_1, 2);
                if (vector_1.m128d_f64[0] < 1.0 || vector_1.m128d_f64[0] > 86400.0 ||
                    vector_1.m128d_f64[0] != v_roundsd(vector_1, vector_1, 11).m128d_f64[0])
                    goto LABEL_62;
                amount_2 = vector_1.m128d_f64[0];
                plugin_request_id = next_plugin_request_id();
                if (plugin_request_id) {
                    value_22 = (int64)amount_2;
                    AT(uint32, value_1, 476) = plugin_request_id;
                    pointer_5 = pointer_6;
                    AT(uint32, value_1, 480) = 5;
                    AT(uint32, value_1, 484) = pointer_5[1];
                    AT(uint32, value_1, 488) = value_22;
                    AT(uint32, value_1, 508) = 0;
                    goto LABEL_57;
                }
                ((long (*)())library_894420)(arg_1, 2, value_20, value_21);
                text_3 = "CONFLICT";
                goto LABEL_39;
            case 4u:
                AT(uint8, value_1, 464) |= 1u;
                goto LABEL_57;
            case 5u:
                AT(uint8, value_1, 464) |= 2u;
                goto LABEL_57;
            case 6u:
                amount_1 = library_897520(arg_1, 2);
                if (amount_1 < 0.05 || amount_1 > 1.0) {
                LABEL_62:
                    ((long (*)())library_894420)(arg_1, 2, value_12, value_13);
                    text_3 = "INVALID_ARGUMENT";
                    goto LABEL_39;
                }
                value_14 = 0;
                if ((uint32)(int64)(amount_1 * 100.0 + 0.5) < 0x64)
                    value_14 = (int64)(amount_1 * 100.0 + 0.5);
                AT(uint32, value_1, 468) = value_14;
                break;
            }
            goto LABEL_57;
        }
        if (!pointer_6[16]) {
            if (!LOW8(amount_2))
                goto LABEL_43;
            ((long (*)())library_894420)(arg_1, value_4, value_2, pointer_2);
            text_3 = "STALE_HANDLE";
        LABEL_39:
            value_8 = arg_1;
            goto LABEL_40;
        }
        pointer_2 = (uint32 *)LOW32(amount_2);
        if (!pointer_6[18]) {
            ((long (*)())library_894420)(arg_1, value_4, value_2, LOW32(amount_2));
            text_3 = "NOT_OWNED";
            goto LABEL_39;
        }
        if (LOW8(amount_2))
            goto LABEL_46;
    LABEL_43:
        if (!pointer_6[13] || AS_FLOAT(pointer_6[10] & 0x7FFFFFFF) >= 100000.0 || AS_FLOAT(pointer_6[11] & 0x7FFFFFFF) >= 100000.0) {
            ((long (*)())library_894420)(arg_1, value_4, value_2, pointer_2);
            text_3 = "NOT_FOUND";
            goto LABEL_39;
        }
    LABEL_46:
        plugin_request_id_2 = next_plugin_request_id();
        if (!plugin_request_id_2) {
            ((long (*)())library_894420)(arg_1, value_4, value_10, value_11);
            text_3 = "BUSY";
            goto LABEL_39;
        }
        AT(uint32, value_1, 476) = plugin_request_id_2;
        pointer_3 = pointer_6;
        AT(uint32, value_1, 480) = value_25;
        AT(uint32, value_1, 484) = pointer_3[1];
        AT(uint32, value_1, 488) = pointer_3[16];
        AT(uint32, value_1, 508) = 1;
        AT(uint64, value_1, 492) = *((uint64 *)pointer_3 + 5);
    LABEL_57:
        pointer_4 = pointer_6;
        value_15 = value_24;
        value_16 = value_1 + 24748;
        value_17 = (AT(uint32, value_1, 24864) == -1) + AT(uint32, value_1, 24864) + 1;
        value_18 = (uint32)(16 * value_23);
        AT(uint32, value_1, 24864) = value_17;
        value_19 = pointer_4[1];
        LOW32(pointer_4) = pointer_4[16];
        LOW32(value_15) = AT(uint32, value_15, 4);
        AT(uint32, value_16, value_18) = value_17;
        *(uint32 *)(value_16 + value_18 + 4) = value_19;
        *(uint32 *)(value_16 + value_18 + 8) = (uint32)pointer_4;
        *(uint32 *)(value_16 + value_18 + 12) = value_15;
        library_8944d0(arg_1, (double)AT(uint32, value_1, 24864));
        return 1;
    default:
    LABEL_26:
        ((long (*)())library_894420)(arg_1, text, value_2, pointer_2);
        text_3 = "UNSUPPORTED";
        goto LABEL_39;
    }
}

// Returns the state or error code of a script's action handle.
int64 lua_poll_action(int64 arg_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_8, value_10, value_11, value_12, value_13, value_14, value_15,
        value_16;
    int64 value_21, value_24;
    double amount_1;
    bool value_6, value_19;
    uint32 value_9, value_18, value_22, value_23;
    int value_17, value_20, plugin_request_id;
    float amount_2;
    uint32 *pointer_1;
    char *text;
    char *text_2;
    char *text_3;

    value_1 = arg_1;
    value_2 = 1;
    value_3 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    amount_1 = library_897520(arg_1, 1);
    value_5 = 0;
    value_6 = AT(uint32, value_3, 24748) != 0 && amount_1 == (double)AT(uint32, value_3, 24748);
    LOW8(value_7) = 1;
    if (value_6) {
        value_8 = 0;
        LOW8(value_2) = 1;
        value_9 = 0;
    } else {
        value_8 = AT(uint32, value_3, 24764);
        if ((uint32)value_8 && amount_1 == (double)value_8) {
            value_5 = 0;
            value_8 = 0;
            LOW8(value_2) = 1;
            value_9 = 1;
        } else {
            value_10 = AT(uint32, value_3, 24780);
            if ((uint32)value_10 && amount_1 == (double)value_10) {
                value_5 = 0;
                value_9 = 2;
                LOW8(value_8) = 1;
                value_7 = 0;
                LOW8(value_2) = 1;
            } else {
                value_11 = AT(uint32, value_3, 24796);
                if ((uint32)value_11 && amount_1 == (double)value_11) {
                    value_7 = 0;
                    value_9 = 3;
                    LOW8(value_5) = 1;
                    value_8 = 0;
                    LOW8(value_2) = 1;
                } else {
                    value_12 = AT(uint32, value_3, 24812);
                    if ((uint32)value_12 && amount_1 == (double)value_12) {
                        value_5 = 0;
                        value_9 = 4;
                    } else {
                        value_13 = AT(uint32, value_3, 24828);
                        if ((uint32)value_13 && amount_1 == (double)value_13) {
                            value_5 = 0;
                            value_9 = 5;
                        } else {
                            value_14 = AT(uint32, value_3, 24844);
                            if (!(uint32)value_14 || amount_1 != (double)value_14) {
                                ((long (*)())library_894420)(arg_1, 1, value_8, value_14, value_4, 0);
                                text_2 = "STALE_HANDLE";
                            LABEL_68:
                                sub_8948F0(arg_1, text_2);
                                return 2;
                            }
                            value_5 = 0;
                            value_9 = 6;
                        }
                    }
                    value_7 = 0;
                    value_8 = 0;
                    value_2 = 0;
                }
            }
        }
    }
    pointer_1 = *(uint32 **)(value_3 + 432);
    text = "CANCELLED";
    value_15 = value_3 + 24748 + 16 * value_9;
    if (!pointer_1[14])
        goto LABEL_56;
    value_16 = AT(uint64, value_3, 440);
    if (!AT(uint32, value_16, 76))
        goto LABEL_56;
    if (AT(uint32, value_16, 4) != AT(uint32, value_15, 4))
        goto LABEL_56;
    value_17 = pointer_1[12];
    if (value_17 <= 0)
        goto LABEL_56;
    value_24 = value_1;
    value_18 = 0;
    value_4 = AT(uint32, value_15, 12);
    if ((uint32)value_4 == pointer_1[1])
        return value_18;
    if (!(uint8)value_5) {
        if ((uint8)value_7) {
            value_20 = AT(uint32, value_15, 8);
            if (value_20 == AT(uint32, value_16, 64) && (!value_20 || AT(uint32, value_16, 72))) {
                if (AT(uint32, value_16, 28) != AT(uint32, value_3, 476))
                    return value_18;
                value_18 = AT(uint32, value_16, 32);
                if (!value_18)
                    return value_18;
                if (value_18 == 1) {
                    value_1 = value_24;
                    if (AT(uint32, value_3, 480) == 1) {
                        if (!AT(uint32, value_16, 52) || AT(float, value_16, 40) != AT(float, value_3, 492) ||
                            AT(float, value_16, 44) != AT(float, value_3, 496))
                            goto LABEL_56;
                        amount_2 = AT(float, value_16, 36);
                        value_23 = value_9;
                        value_22 = value_5;
                        if (amount_2 <= -10000.0)
                            goto LABEL_73;
                        value_1 = value_24;
                        value_5 = (uint32)value_5;
                        if (amount_2 < 9999.0) {
                            AT(uint32, value_3, 476) = 0;
                            plugin_request_id = next_plugin_request_id();
                            AT(uint32, value_3, 476) = plugin_request_id;
                            if (plugin_request_id) {
                                AT(uint32, value_3, 480) = 2;
                                value_18 = 0;
                                AT(float, value_3, 500) = AT(float, value_16, 36) + 1.0;
                                AT(uint32, value_15, 12) = pointer_1[1];
                                return value_18;
                            }
                            text = "BUSY";
                        LABEL_73:
                            value_1 = value_24;
                            value_5 = value_22;
                            value_9 = value_23;
                        }
                    } else {
                        text = 0;
                    }
                LABEL_56:
                    value_7 = value_9;
                    value_19 = text != 0;
                    switch (value_9) {
                    case 0u:
                    case 1u:
                    case 3u:
                        goto LABEL_57;
                    case 2u:
                        goto LABEL_62;
                    case 4u:
                        goto LABEL_65;
                    case 5u:
                        goto LABEL_63;
                    case 6u:
                        goto LABEL_64;
                    }
                }
                text = "NOT_READY";
                value_1 = value_24;
                if (value_6)
                    text = "NOT_FOUND";
                value_7 = value_9;
                value_19 = text != 0;
                switch (value_9) {
                case 0u:
                case 1u:
                case 3u:
                    goto LABEL_57;
                case 2u:
                LABEL_62:
                    AT(uint8, value_3, 464) &= ~8u;
                    break;
                case 4u:
                LABEL_65:
                    AT(uint8, value_3, 464) &= ~1u;
                    break;
                case 5u:
                LABEL_63:
                    AT(uint8, value_3, 464) &= ~2u;
                    break;
                case 6u:
                LABEL_64:
                    AT(uint32, value_3, 468) = 0;
                    break;
                }
                goto LABEL_66;
            }
        } else {
            if (!(uint8)value_8) {
                value_1 = value_24;
                if (!(uint8)value_2)
                    goto LABEL_69;
                text = 0;
                value_19 = 0;
            LABEL_57:
                AT(uint32, value_3, 508) = 0;
                AT(uint64, value_3, 476) = 0;
                if ((uint8)value_5)
                    AT(uint32, value_3, 488) = 0;
            LABEL_66:
                *(uint128 *)value_15 = 0u;
                if (value_19) {
                    text_3 = text;
                    ((long (*)())library_894420)(value_1, value_2, value_8, value_7, value_4, value_5);
                    arg_1 = value_1;
                    text_2 = text_3;
                    goto LABEL_68;
                }
            LABEL_69:
                value_21 = value_1;
                value_18 = 1;
                library_894cb0(value_21, 1);
                return value_18;
            }
            value_18 = 0;
            if (AT(uint32, value_16, 8) <= 0 || value_17 < AT(uint32, value_16, 8))
                return value_18;
        LABEL_48:
            text = 0;
        }
    LABEL_55:
        value_1 = value_24;
        goto LABEL_56;
    }
    if (AT(uint32, value_16, 28) == AT(uint32, value_3, 476)) {
        value_18 = AT(uint32, value_16, 32);
        switch (value_18) {
        case 0xFFFFFFFC:
            value_7 = value_9;
            text = "TIMEOUT";
            value_1 = value_24;
            value_19 = "TIMEOUT" != 0;
            switch (value_9) {
            case 0u:
            case 1u:
            case 3u:
                goto LABEL_57;
            case 2u:
                goto LABEL_62;
            case 4u:
                goto LABEL_65;
            case 5u:
                goto LABEL_63;
            case 6u:
                goto LABEL_64;
            }
        case 0xFFFFFFFD:
            value_7 = value_9;
            text = "INVALID_ARGUMENT";
            value_1 = value_24;
            value_19 = "INVALID_ARGUMENT" != 0;
            switch (value_9) {
            case 0u:
            case 1u:
            case 3u:
                goto LABEL_57;
            case 2u:
                goto LABEL_62;
            case 4u:
                goto LABEL_65;
            case 5u:
                goto LABEL_63;
            case 6u:
                goto LABEL_64;
            }
        case 0xFFFFFFFE:
            text = "CONFLICT";
            goto LABEL_55;
        case 0u:
            return value_18;
        case 1u:
            goto LABEL_48;
        default:
            value_7 = value_9;
            text = "NOT_READY";
            value_1 = value_24;
            value_19 = "NOT_READY" != 0;
            switch (value_9) {
            case 0u:
            case 1u:
            case 3u:
                goto LABEL_57;
            case 2u:
                goto LABEL_62;
            case 4u:
                goto LABEL_65;
            case 5u:
                goto LABEL_63;
            case 6u:
                goto LABEL_64;
            }
        }
    }
    return value_18;
}

// Releases the action or effect that a script handle stands for.
int64 lua_release_action(int64 arg_1, double amount_1) {
    int64 value_1, value_2, value_4, value_5, value_6, value_7, value_8, value_9, value_10;
    int value_3;
    double amount_2;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    ((long (*)())library_897520)(arg_1, 1, amount_1);
    value_2 = AT(uint32, value_1, 24748);
    if ((uint32)value_2 && amount_1 == (double)value_2) {
        value_3 = 0;
    LABEL_6:
        AT(uint32, value_1, 508) = 0;
        AT(uint64, value_1, 476) = 0;
    LABEL_7:
        value_5 = 1;
        *(uint128 *)(value_1 + 24748 + (uint32)(16 * value_3)) = 0u;
        goto LABEL_8;
    }
    value_4 = AT(uint32, value_1, 24764);
    if ((uint32)value_4) {
        amount_2 = (double)value_4;
        value_3 = 1;
        if (amount_1 == amount_2)
            goto LABEL_6;
    }
    value_6 = AT(uint32, value_1, 24780);
    if ((uint32)value_6 && amount_1 == (double)value_6) {
        AT(uint8, value_1, 464) &= ~8u;
        value_3 = 2;
        goto LABEL_7;
    }
    value_7 = AT(uint32, value_1, 24796);
    if ((uint32)value_7 && amount_1 == (double)value_7) {
        AT(uint32, value_1, 508) = 0;
        AT(uint64, value_1, 476) = 0;
        AT(uint32, value_1, 488) = 0;
        value_3 = 3;
        goto LABEL_7;
    }
    value_8 = AT(uint32, value_1, 24812);
    if ((uint32)value_8 && amount_1 == (double)value_8) {
        AT(uint8, value_1, 464) &= ~1u;
        value_3 = 4;
        goto LABEL_7;
    }
    value_9 = AT(uint32, value_1, 24828);
    if ((uint32)value_9 && amount_1 == (double)value_9) {
        AT(uint8, value_1, 464) &= ~2u;
        value_3 = 5;
        goto LABEL_7;
    }
    value_10 = AT(uint32, value_1, 24844);
    value_5 = 0;
    if ((uint32)value_10 && amount_1 == (double)value_10) {
        AT(uint32, value_1, 468) = 0;
        value_3 = 6;
        goto LABEL_7;
    }
LABEL_8:
    library_894cb0(arg_1, value_5);
    return 1;
}

// Cancels the effect behind a script handle and reports whether it existed.
int64 lua_cancel_action(int64 arg_1, double amount_1) {
    int64 value_1, value_2, value_3, value_4, value_5, value_6, value_7, value_9, value_10;
    int value_8;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    ((long (*)())library_897520)(arg_1, 1, amount_1);
    value_2 = AT(uint32, value_1, 24748);
    value_3 = 0;
    if (!(uint32)value_2 || amount_1 != (double)value_2) {
        value_4 = AT(uint32, value_1, 24764);
        if (!(uint32)value_4 || amount_1 != (double)value_4) {
            value_5 = AT(uint32, value_1, 24780);
            if (!(uint32)value_5 || amount_1 != (double)value_5) {
                value_6 = AT(uint32, value_1, 24796);
                if (!(uint32)value_6 || amount_1 != (double)value_6) {
                    value_7 = AT(uint32, value_1, 24812);
                    if ((uint32)value_7 && amount_1 == (double)value_7) {
                        AT(uint8, value_1, 464) &= ~1u;
                        value_8 = 4;
                    LABEL_18:
                        value_3 = 1;
                        *(uint128 *)(value_1 + 24748 + (uint32)(16 * value_8)) = 0u;
                        goto LABEL_19;
                    }
                    value_9 = AT(uint32, value_1, 24828);
                    if ((uint32)value_9 && amount_1 == (double)value_9) {
                        AT(uint8, value_1, 464) &= ~2u;
                        value_8 = 5;
                        goto LABEL_18;
                    }
                    value_10 = AT(uint32, value_1, 24844);
                    if ((uint32)value_10 && amount_1 == (double)value_10) {
                        AT(uint32, value_1, 468) = 0;
                        value_8 = 6;
                        goto LABEL_18;
                    }
                }
            }
        }
    }
LABEL_19:
    library_894cb0(arg_1, value_3);
    return 1;
}

// Takes, queries or releases a script's input focus.
int64 lua_control_input_focus(int64 arg_1) {
    int64 value_1, value_2, value_5;
    int value_3, value_6;
    int64 value_4;
    uint32 *pointer_1;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_2 = AT(uint64, value_1, 448);
    value_3 = sub_897600(arg_1, 1);
    value_4 = 0;
    if (AT(uint32, value_1, 524) == 2 && value_2 != 0 && (~AT(uint32, value_1, 24860) & 0x10040) == 0) {
        if (value_3 == 2) {
            if (*(uint64 *)value_2 == value_1)
                value_4 = AT(uint64, value_2, 8) == value_1;
        } else if (value_3 == 1) {
            if (!*(uint64 *)value_2) {
                value_5 = AT(uint64, value_2, 8);
                if (!value_5 || value_5 == value_1) {
                    if (*(uint32 *)(AT(uint64, value_1, 432) + 56LL)) {
                        pointer_1 = *(uint32 **)(value_1 + 440);
                        if (pointer_1[19]) {
                            if (pointer_1[1] && (int)pointer_1[17] >= 0) {
                                *(uint64 *)value_2 = value_1;
                                AT(uint32, value_2, 16) = library_893fc0(arg_1, 2);
                                AT(uint32, value_2, 20) = library_893fc0(arg_1, 3);
                                goto LABEL_8;
                            }
                        }
                    }
                }
            }
        } else if (value_3) {
            if ((uint32)(value_3 - 3) <= 3 && *(uint64 *)value_2 == value_1 && AT(uint64, value_2, 8) == value_1) {
                if (AT(uint32, value_2, 20)) {
                    if (!AT(uint32, value_2, 24)) {
                        value_6 = *(uint32 *)(AT(uint64, value_1, 440) + 68LL);
                        if (value_6 >= 0 && (value_6 & plugin_api_data_ab7cf0[value_3 - 3]) != 0) {
                            AT(uint32, value_2, 24) = value_3 - 2;
                            goto LABEL_8;
                        }
                    }
                }
            }
        } else if (*(uint64 *)value_2 == value_1) {
            *(uint64 *)value_2 = 0;
        LABEL_8:
            value_4 = 1;
        }
    }
    library_894cb0(arg_1, value_4);
    return 1;
}

// Applies or clears time scale, healing, invincibility or ragdoll effects.
int64 lua_apply_game_effect(int64 arg_1) {
    int64 value_1, value_3, value_5, value_6, value_8, value_9;
    int value_2, strcmp_2, value_4, value_7, value_10, value_11;
    double amount_1, amount_2;
    char *text_1;

    // Never set in the original either: leftovers of the registers.
    value_3 = 0;
    value_5 = 0;
    value_6 = 0;
    value_8 = 0;
    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    text_1 = (char *)sub_8973D0(arg_1, 1, 0);
    if (!strcmp(text_1, "scale")) {
        amount_1 = library_897520(arg_1, 2);
        if (amount_1 < 0.05 || amount_1 > 1.0)
            ((long (*)())sub_897110)(arg_1, "time scale outside 0.05..1", value_5, value_6);
        value_7 = 0;
        if ((uint32)(int64)(amount_1 * 100.0 + 0.5) < 0x64)
            value_7 = (int64)(amount_1 * 100.0 + 0.5);
        AT(uint32, value_1, 468) = value_7;
    } else if (!strcmp(text_1, "add")) {
        amount_2 = library_897520(arg_1, 2);
        if (amount_2 < 1.0 || (value_10 = AT(uint32, value_1, 472), value_9 = (uint32)(86400 - value_10), (double)(int)value_9 < amount_2))
            ((long (*)())sub_897110)(arg_1, "invalid clock change", value_8, value_9);
        AT(uint32, value_1, 472) = (int)amount_2 + value_10;
    } else if (!strcmp(text_1, "heal")) {
        AT(uint8, value_1, 464) |= 8u;
    } else {
        if (strcmp(text_1, "clear")) {
            value_2 = sub_8975C0(arg_1, 2);
            if (!strcmp(text_1, "invincible")) {
                value_4 = 1;
            } else {
                if (!strcmp(text_1, "ragdoll")) {
                    value_4 = 2;
                    if (!value_2)
                        goto LABEL_21;
                    goto LABEL_23;
                }
                strcmp_2 = strcmp(text_1, "never");
                value_4 = 4;
                if (strcmp_2)
                    ((long (*)())sub_897110)(arg_1, "unsupported game effect", value_3, 4);
            }
            if (value_2) {
            LABEL_21:
                value_11 = AT(uint32, value_1, 464) | value_4;
            LABEL_24:
                AT(uint32, value_1, 464) = value_11;
                return 0;
            }
        LABEL_23:
            value_11 = AT(uint32, value_1, 464) & ~value_4;
            goto LABEL_24;
        }
        AT(uint8, value_1, 464) |= 0x10u;
    }
    return 0;
}

// Marks one game control as taken over by the script.
int64 lua_block_control(int64 arg_1) {
    int64 value_1;
    uint32 value_2;

    value_1 = *(uint64 *)(*(uint64 *)((long (*)())sub_896F90)() + 8LL);
    value_2 = sub_8976A0(arg_1, 1);
    if (value_2 - 1 > 0x3FE || __popcnt(value_2) >= 2)
        sub_897110(arg_1, "unsupported control");
    AT(uint32, value_1, 148) |= value_2;
    return 0;
}

// Queues a ground, teleport, enduro or repair request and returns its number.
int64 lua_request_world_action(int64 arg_1) {
    uint32 value_1, plugin_request_id;
    int64 value_2, value_3, value_7;
    char value_4, value_5;
    int strcmp_2, value_6;
    Vec256 vector_1, vector_2, vector_3, vector_4;
    Vec128 vector_5;
    float amount_1, amount_2;
    Vec128 vector_6, vector_7, vector_8;

    value_1 = 0;
    value_2 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_7 = AT(uint64, value_2, 440);
    value_3 = sub_8973D0(arg_1, 1, 0);
    value_4 = 1;
    if (!(uint32)strcmp(value_3, "ground")) {
        value_6 = 1;
        value_5 = 0;
    } else if (!(uint32)strcmp(value_3, "teleport")) {
        value_6 = 2;
        value_5 = 0;
    } else {
        strcmp_2 = strcmp(value_3, "enduro");
        value_5 = 0;
        if (strcmp_2) {
            if ((uint32)strcmp(value_3, "repair"))
                return 0;
            value_5 = 1;
            value_6 = 4;
        } else {
            value_6 = 3;
        }
        value_4 = 0;
    }
    if (*(uint32 *)(AT(uint64, value_2, 432) + 56LL) && AT(uint32, value_7, 4) && (!value_5 || AT(uint32, value_7, 64))) {
        vector_6 = (Vec128)AS_UINT64(library_897560(arg_1, 2, 0.0));
        vector_8 = (Vec128)AS_UINT64(library_897560(arg_1, 3, 0.0));
        vector_7 = (Vec128)AS_UINT64(library_897560(arg_1, 4, 0.0));
        *(Vec128 *)vector_1.m256d_f64 = v_unpcklpd(vector_6, vector_8);
        *(Vec128 *)&vector_1.m256d_f64[2] = v_unpcklpd(vector_7, (Vec128)AS_UINT64(library_897560(arg_1, 5, 0.0)));
        vector_2.m256d_f64[0] = NAN;
        vector_2.m256d_f64[1] = NAN;
        vector_2.m256d_f64[2] = NAN;
        vector_2.m256d_f64[3] = NAN;
        vector_3 = v256_andpd(vector_1, vector_2);
        vector_4 = v256_cmpltpd(vector_3, (Vec256)plugin_api_block_aeae00);
        vector_5 = v_packssdw(*(Vec128 *)vector_4.m256d_f64, *(Vec128 *)&vector_4.m256d_f64[2]);
        if (v_testpsc(
                (Vec128)v_pblendd(vector_5,
                                  v_pshufhw((Vec128)v_cmplepd(*(Vec128 *)&vector_3.m256d_f64[2], (Vec128)plugin_api_block_ab6ea0), 132), 8),
                (Vec128)v_pcmpeqd(vector_5, vector_5))) {
            if (!value_4 || AT(uint32, value_7, 52) && (amount_1 = vector_6.m128d_f64[0], AT(float, value_7, 40) == amount_1) &&
                                (amount_2 = vector_8.m128d_f64[0], AT(float, value_7, 44) == amount_2)) {
                plugin_request_id = next_plugin_request_id();
                if (plugin_request_id) {
                    AT(uint32, value_2, 476) = plugin_request_id;
                    AT(uint32, value_2, 480) = value_6;
                    AT(uint32, value_2, 484) = AT(uint32, value_7, 4);
                    AT(uint32, value_2, 488) = AT(uint32, value_7, 64);
                    AT(Vec128, value_2, 492) = v_cvtpd2ps(*(Vec128 *)vector_1.m256d_f64);
                    sub_894650(arg_1, plugin_request_id);
                    return 1;
                }
            }
        }
    }
    return value_1;
}

// Returns the status and value of an earlier world request.
int64 lua_get_request_result(int64 arg_1) {
    int64 value_1, value_2, value_4;
    int value_3;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_2 = AT(uint64, value_1, 440);
    value_3 = sub_8976A0(arg_1, 1);
    if (!value_3 || value_3 != AT(uint32, value_1, 476))
        sub_897110(arg_1, "request expired");
    value_4 = 0;
    if (AT(uint32, value_2, 28) == value_3)
        value_4 = AT(uint32, value_2, 32);
    if (!*(uint32 *)(AT(uint64, value_1, 432) + 56LL) || AT(uint32, value_1, 484) != AT(uint32, value_2, 4)) {
        value_4 = 0xFFFFFFFFLL;
    LABEL_11:
        AT(uint64, value_1, 476) = 0;
        goto LABEL_12;
    }
    if ((uint32)value_4)
        goto LABEL_11;
    value_4 = 0xFFFFFFFFLL;
    if ((uint32)library_893fc0(arg_1, 2))
        goto LABEL_11;
    value_4 = 0;
LABEL_12:
    library_894590(arg_1, value_4);
    library_8944d0(arg_1, AT(float, value_2, 36));
    return 2;
}

// ============================================================================
//  Screen And Menu
// ============================================================================

// Checks and queues one HUD drawing item from a script. Careful: this C does not know where the original gets
// xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 lua_draw_hud(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13, amount_14;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18;
    uint8 value_1, value_19, value_22;
    int64 value_2, value_3, value_4, value_5, value_8, value_9, value_10, value_11, value_12, value_13, value_15, value_16, value_24,
        value_26;
    int64 value_27, value_28;
    Vec256 vector_2;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10;
    int value_6, value_17, value_18, value_20, value_21, value_23, value_25, value_29;
    uint32 value_7;
    uint64 value_14, n;
    void *pointer_1;
    void *pointer_2;
    uint8 *pointer_3;
    char *text_2;
    uint8 dest[108];

    // Never set in the original either: leftovers of the registers.
    amount_8 = 0;
    amount_9 = 0;
    amount_10 = 0;
    amount_11 = 0;
    amount_12 = 0;
    amount_13 = 0;
    amount_1 = *(double *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    if (*(uint32 *)(*(uint64 *)&amount_1 + 524LL) == 2 && (*(uint8 *)(*(uint64 *)&amount_1 + 24860LL) & 0x20) == 0) {
        text_2 = "Drawing denied";
        goto LABEL_117;
    }
    if (!*(uint32 *)(*(uint64 *)(*(uint64 *)&amount_1 + 432LL) + 56LL) || *(uint32 *)(*(uint64 *)&amount_1 + 528LL) >= 0x48u) {
        text_2 = "HUD frame unavailable or full";
        goto LABEL_117;
    }
    vector_1.m128d_f64[0] = ((long (*)())library_897520)(arg_1, 1, vector_1.m128d_f64[0]);
    vector_9 = vector_1;
    wide_1 = *(uint128 *)&vector_1 & block_ab5910;
    if (*(double *)&wide_1 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_1 = ((long (*)())library_897520)(arg_1, 2, *(double *)&wide_1);
    wide_17 = wide_1;
    wide_2 = wide_1 & block_ab5910;
    if (*(double *)&wide_2 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_2 = ((long (*)())library_897520)(arg_1, 3, *(double *)&wide_2);
    vector_5 = (Vec128)wide_2;
    wide_3 = wide_2 & block_ab5910;
    if (*(double *)&wide_3 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_3 = ((long (*)())library_897520)(arg_1, 4, *(double *)&wide_3);
    wide_18 = wide_3;
    wide_4 = wide_3 & block_ab5910;
    if (*(double *)&wide_4 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_4 = ((long (*)())library_897520)(arg_1, 5, *(double *)&wide_4);
    wide_16 = wide_4;
    wide_5 = wide_4 & block_ab5910;
    if (*(double *)&wide_5 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_5 = ((long (*)())library_897520)(arg_1, 6, *(double *)&wide_5);
    vector_10 = (Vec128)wide_5;
    wide_6 = wide_5 & block_ab5910;
    if (*(double *)&wide_6 > 16384.0)
        goto LABEL_103;
    *(double *)&wide_6 = ((long (*)())library_897520)(arg_1, 7, *(double *)&wide_6);
    vector_6 = (Vec128)wide_6;
    wide_7 = wide_6 & block_ab5910;
    if (*(double *)&wide_7 > 16384.0 ||
        (*(double *)&wide_7 = ((long (*)())library_897520)(arg_1, 8, *(double *)&wide_7), vector_7 = (Vec128)wide_7,
         wide_8 = wide_7 & block_ab5910, *(double *)&wide_8 > 16384.0) ||
        (*(double *)&wide_8 = ((long (*)())library_897520)(arg_1, 9, *(double *)&wide_8), vector_8 = (Vec128)wide_8,
         wide_9 = wide_8 & block_ab5910, *(double *)&wide_9 > 16384.0) ||
        (*(double *)&wide_9 = ((long (*)())library_897520)(arg_1, 10, *(double *)&wide_9),
         AS_DOUBLE(wide_9 & 0x7FFFFFFFFFFFFFFFLL) > 16384.0)) {
    LABEL_103:
        text_2 = "HUD value out of range";
        goto LABEL_117;
    }
    value_1 = *(uint128 *)&PUT_DOWN(v_cmpeqsd(vector_9, (Vec128)0x4008000000000000uLL)) |
              *(uint128 *)&PUT_DOWN(v_cmpeqsd(vector_9, (Vec128)0x4010000000000000uLL));
    if (vector_9.m128d_f64[0] != 1.0 && vector_9.m128d_f64[0] != 2.0 &&
        (((value_1 ^ 1) & (vector_9.m128d_f64[0] != 5.0)) != 0 || *(uint32 *)(*(uint64 *)&amount_1 + 524LL) != 2)) {
        text_2 = "Invalid HUD primitive";
        goto LABEL_117;
    }
    value_2 = (int64)vector_9.m128d_f64[0];
    amount_2 = *(double *)&wide_17;
    memset(&dest[28], 0, 80);
    *(uint32 *)dest = (int64)vector_9.m128d_f64[0];
    *(Vec128 *)vector_2.m256_f32 = v_unpcklpd((Vec128)wide_17, vector_5);
    *(Vec128 *)&vector_2.m256_f32[4] = v_unpcklpd((Vec128)wide_18, (Vec128)wide_16);
    *(Vec128 *)&dest[8] = v256_cvtpd2ps(vector_2);
    HIGH32(amount_3) = HIGH32(vector_10.m128d_f64[0]);
    *(float *)&amount_3 = vector_10.m128d_f64[0];
    *(uint32 *)&dest[24] = LOW32(amount_3);
    if (vector_6.m128d_f64[0] < 0.0 || vector_6.m128d_f64[0] > 255.0 ||
        vector_6.m128d_f64[0] != v_roundsd(vector_6, vector_6, 11).m128d_f64[0] || vector_7.m128d_f64[0] < 0.0 ||
        vector_7.m128d_f64[0] > 255.0 || vector_7.m128d_f64[0] != v_roundsd(vector_7, vector_7, 11).m128d_f64[0] ||
        vector_8.m128d_f64[0] < 0.0 || vector_8.m128d_f64[0] > 255.0 ||
        vector_8.m128d_f64[0] != v_roundsd(vector_8, vector_8, 11).m128d_f64[0] || *(double *)&wide_9 < 0.0 || *(double *)&wide_9 > 255.0 ||
        (amount_4 = v_roundsd((Vec128)wide_9, (Vec128)wide_9, 11).m128d_f64[0], *(double *)&wide_9 != amount_4)) {
        text_2 = "Invalid HUD color";
        goto LABEL_117;
    }
    vector_9.m128d_f64[0] = amount_1;
    *(uint32 *)&dest[4] =
        ((((uint32)(int64)vector_6.m128d_f64[0] << 16) | ((uint32)(int64)vector_7.m128d_f64[0] << 8) | (uint32)(int64)vector_8.m128d_f64[0])
         << 8) |
        (int64) * (double *)&wide_9;
    if ((uint32)value_2 != 5) {
        if ((value_1 & 1) == 0) {
            if ((uint32)value_2 != 2)
                goto LABEL_102;
            pointer_1 = (void *)sub_8973D0(arg_1, 11, &n);
            value_14 = n;
            if (n <= 0x4F) {
                pointer_2 = pointer_1;
                if (!memchr(pointer_1, 0, n)) {
                    memcpy(&dest[28], pointer_2, value_14);
                    goto LABEL_102;
                }
            }
            text_2 = "Invalid HUD text";
            goto LABEL_117;
        }
        if ((double)(((uint32)value_2 == 4) | 2u) <= *(double *)&wide_17 && *(double *)&wide_17 <= 10.0 &&
            *(double *)&wide_17 == v_roundsd((Vec128)wide_17, (Vec128)wide_17, 11).m128d_f64[0]) {
            if ((uint32)value_2 == 4) {
                amount_6 = 0.0;
                if (*(float *)&amount_3 != 0.0)
                    goto LABEL_113;
            } else {
                if (vector_10.m128d_f64[0] <= 7.006492321624085e-46)
                    goto LABEL_113;
                amount_6 = vector_10.m128d_f64[0];
                if (vector_10.m128d_f64[0] > 256.0000152587891)
                    goto LABEL_113;
            }
            value_25 = ((long (*)())sub_893B40)(arg_1, 11, amount_6);
            vector_4 = (Vec128)wide_17;
            if (value_25 == 6) {
                if ((int)*(double *)&wide_17 <= 0)
                    goto LABEL_102;
                value_26 = 0;
                *(uint64 *)&wide_18 = (uint32)(int)*(double *)&wide_17;
                while (1) {
                    value_27 = value_26 + 1;
                    vector_4.m128d_f64[0] = ((long (*)())sub_895300)(arg_1, 11, (uint32)(value_26 + 1), vector_4.m128d_f64[0], amount_3,
                                                                     amount_4, amount_2, amount_8, amount_9);
                    if ((uint32)((long (*)())sub_893B40)(arg_1, 0xFFFFFFFFLL, vector_4.m128d_f64[0]) != 6)
                        break;
                    vector_4.m128d_f64[0] = library_894fb0(arg_1, 0xFFFFFFFFLL, "x", vector_4.m128d_f64[0], amount_3, amount_4, amount_2,
                                                           amount_10, amount_11, vector_8.m128d_f64[0]);
                    vector_4.m128d_f64[0] = library_894fb0(arg_1, 4294967294LL, "y", vector_4.m128d_f64[0], amount_3, amount_4, amount_2,
                                                           amount_12, amount_13, vector_8.m128d_f64[0]);
                    vector_4.m128d_f64[0] = ((long (*)())library_897520)(arg_1, 4294967294LL, vector_4.m128d_f64[0]);
                    vector_10 = vector_4;
                    vector_4.m128d_f64[0] = ((long (*)())library_897520)(arg_1, 0xFFFFFFFFLL, vector_4.m128d_f64[0]);
                    amount_2 = NAN;
                    amount_4 = 16384.0;
                    if (AS_DOUBLE(*(uint64 *)&vector_10.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL) > 16384.0 ||
                        (*(uint64 *)&amount_3 = *(uint64 *)&vector_4.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL,
                         AS_DOUBLE(*(uint64 *)&vector_4.m128d_f64[0] & 0x7FFFFFFFFFFFFFFFLL) > 16384.0)) {
                        text_2 = "HUD point out of range";
                        goto LABEL_117;
                    }
                    vector_4 = (Vec128)v_cvtpd2ps((Vec128)v_unpcklpd(vector_10, vector_4));
                    *(double *)&dest[8 * value_26 + 28] = vector_4.m128d_f64[0];
                    library_8936a0(arg_1, 4294967292LL);
                    ++value_26;
                    if ((uint64)wide_18 == value_27)
                        goto LABEL_102;
                }
                text_2 = "Missing HUD point";
            LABEL_117:
                sub_897110(arg_1, text_2);
            }
        }
    LABEL_113:
        text_2 = "Invalid HUD path";
        goto LABEL_117;
    }
    if ((uint32)((long (*)())sub_893690)(arg_1, *(double *)&wide_9, *(float *)&amount_3, amount_4, *(double *)&wide_17,
                                         vector_6.m128d_f64[0], vector_7.m128d_f64[0]) != 13 ||
        (uint32)((long (*)())sub_893B40)(arg_1, 11, *(double *)&wide_9) != 5 ||
        (uint32)((long (*)())sub_893B40)(arg_1, 12, *(double *)&wide_9) != 3 ||
        (uint32)((long (*)())sub_893B40)(arg_1, 13, *(double *)&wide_9) != 3 || *(double *)&wide_18 <= 7.006492321624085e-46 ||
        *(double *)&wide_16 <= 7.006492321624085e-46 || (vector_3.m128d_f64[1] = 0.0, vector_10.m128d_f64[0] != 0.0) ||
        (((((uint32)(int64)vector_6.m128d_f64[0] << 16) | ((uint32)(int64)vector_7.m128d_f64[0] << 8) |
           (uint32)(int64)vector_8.m128d_f64[0])
          << 8) |
         (uint32)(int64) * (double *)&wide_9) <= 0xFFFFFEFF) {
        text_2 = "Invalid HUD image";
        goto LABEL_117;
    }
    vector_10.m128d_f64[0] = library_893de0(arg_1, 12, 0);
    vector_3.m128d_f64[0] = library_893de0(arg_1, 13, 0);
    if (vector_10.m128d_f64[0] < 1.0 || vector_10.m128d_f64[0] > 128.0 || vector_3.m128d_f64[0] < 1.0 || vector_3.m128d_f64[0] > 128.0 ||
        vector_10.m128d_f64[0] !=
            v_roundsd((Vec128) * (uint64 *)&vector_10.m128d_f64[0], (Vec128) * (uint64 *)&vector_10.m128d_f64[0], 11).m128d_f64[0] ||
        vector_3.m128d_f64[0] != v_roundsd(vector_3, vector_3, 11).m128d_f64[0]) {
        text_2 = "Invalid HUD texture dimensions";
        goto LABEL_117;
    }
    value_3 = (int64)vector_10.m128d_f64[0];
    value_4 = (int64)vector_3.m128d_f64[0];
    value_5 = sub_8973D0(arg_1, 11, &n);
    value_6 = (int64)vector_3.m128d_f64[0];
    *(uint64 *)&wide_17 = "Invalid HUD texture data";
    if (((128 - (uint32)value_3) | (uint32)(128 - value_6)) > 0x7F)
        goto LABEL_105;
    value_7 = value_3 * value_4;
    if ((uint32)(value_3 * value_4) > 0x1000 || n != 8 * value_7)
        goto LABEL_105;
    amount_5 = vector_9.m128d_f64[0];
    *(uint64 *)&wide_18 = (int64)vector_3.m128d_f64[0];
    value_8 = *(uint32 *)(*(uint64 *)&vector_9.m128d_f64[0] + 8308LL);
    if (!*(uint32 *)(*(uint64 *)&vector_9.m128d_f64[0] + 8308LL))
        goto LABEL_77;
    value_9 = *(uint64 *)&vector_9.m128d_f64[0] + 8316LL;
    LOW32(vector_10.m128d_f64[0]) = 4 * value_7;
    *(uint64 *)&wide_16 = *(uint64 *)&vector_9.m128d_f64[0] + 8364LL;
    value_10 = 0;
    while (1) {
        if (*(uint32 *)(value_9 + 12 * value_10) == (uint32)value_3) {
            value_11 = value_9 + 12 * value_10;
            if (AT(uint32, value_11, 4) == value_6) {
                if (!value_7) {
                    if (!LOW32(vector_10.m128d_f64[0]))
                        break;
                    goto LABEL_59;
                }
                value_12 = 0;
                value_13 = wide_16 + 4LL * AT(uint32, value_11, 8);
                while (*(uint8 *)(value_5 + 2 * value_12) == a0123456789abcd_3[AT(uint8, value_13, value_12) >> 4] &&
                       *(uint8 *)(value_5 + 2 * value_12 + 1) == a0123456789abcd_3[AT(uint8, value_13, value_12) & 0xF]) {
                    if ((4 * value_7 == 0) + 4 * value_7 == ++value_12) {
                        LOW32(value_12) = (4 * value_7 == 0) + 4 * value_7;
                        break;
                    }
                }
                value_6 = wide_18;
                if ((uint32)value_12 == LOW32(vector_10.m128d_f64[0]))
                    break;
            }
        }
    LABEL_59:
        if (++value_10 == value_8) {
            amount_5 = vector_9.m128d_f64[0];
            if ((uint32)value_8 > 3) {
            LABEL_114:
                *(uint64 *)&wide_17 = "HUD texture budget exceeded";
            LABEL_105:
                text_2 = (char *)wide_17;
                goto LABEL_117;
            }
        LABEL_77:
            value_15 = *(uint32 *)(*(uint64 *)&amount_5 + 8312LL);
            if (value_7 <= 4096 - (int)value_15) {
                if (value_7) {
                    value_16 = 0;
                    pointer_3 = (uint8 *)(*(uint64 *)&vector_9.m128d_f64[0] + 4 * value_15 + 8364);
                    while (1) {
                        value_17 = *(uint8 *)(value_5 + 2 * value_16);
                        if ((uint8)(value_17 - 48) > 9u) {
                            value_19 = value_17 - 97;
                            value_18 = value_17 - 87;
                            if (value_19 >= 6u)
                                value_18 = -1;
                        } else {
                            value_18 = value_17 - 48;
                        }
                        value_20 = *(uint8 *)(value_5 + 2 * value_16 + 1);
                        if ((uint8)(value_20 - 48) > 9u) {
                            value_22 = value_20 - 97;
                            value_21 = value_20 - 87;
                            if (value_22 >= 6u)
                                value_21 = -1;
                        } else {
                            value_21 = value_20 - 48;
                        }
                        if (value_18 < 0 || value_21 < 0)
                            break;
                        pointer_3[value_16++] = (16 * value_18) | value_21;
                        if (4 * value_7 == value_16)
                            goto LABEL_91;
                    }
                    memset(pointer_3, 0, (uint32)value_16);
                    goto LABEL_105;
                }
            LABEL_91:
                amount_7 = vector_9.m128d_f64[0];
                value_23 = wide_18;
                *(uint32 *)(*(uint64 *)&vector_9.m128d_f64[0] + 8308LL) = value_8 + 1;
                value_24 = 3 * value_8;
                *(uint32 *)(*(uint64 *)&amount_7 + 4 * value_24 + 8316) = value_3;
                *(uint32 *)(*(uint64 *)&amount_7 + 4 * value_24 + 8320) = value_23;
                *(uint32 *)(*(uint64 *)&amount_7 + 4 * value_24 + 8324) = value_15;
                *(uint32 *)(*(uint64 *)&amount_7 + 8312LL) = value_15 + value_7;
                if ((int)value_8 >= 0)
                    goto LABEL_92;
            LABEL_70:
                if ((uint32)value_8 != -2)
                    goto LABEL_105;
            }
            goto LABEL_114;
        }
    }
    LOW32(value_8) = value_10;
    if ((int)value_10 < 0)
        goto LABEL_70;
LABEL_92:
    *(uint32 *)&dest[28] = value_8;
LABEL_102:
    amount_14 = vector_9.m128d_f64[0];
    value_28 = *(uint32 *)(*(uint64 *)&vector_9.m128d_f64[0] + 528LL);
    value_29 = value_28 + 1;
    value_28 *= 108;
    *(uint32 *)(*(uint64 *)&vector_9.m128d_f64[0] + 528LL) = value_29;
    wide_10 = *(uint128 *)&dest[16];
    wide_12 = *(uint128 *)&dest[48];
    wide_11 = *(uint128 *)&dest[32];
    wide_14 = *(uint128 *)&dest[80];
    wide_13 = *(uint128 *)&dest[64];
    wide_15 = *(uint128 *)&dest[92];
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 608) = *(uint128 *)&dest[76];
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 624) = wide_15;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 596) = wide_13;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 612) = wide_14;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 564) = wide_11;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 580) = wide_12;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 532) = *(uint128 *)dest;
    *(uint128 *)(*(uint64 *)&amount_14 + value_28 + 548) = wide_10;
    return 0;
}

// Places, moves, restyles, polls and removes a script's markers.
int64 lua_manage_map_marker(void *pointer_1, vec_f4 vector_1_in, vec_f4 vector_2_in, vec_f4 vector_3_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3 = {.f4 = vector_3_in};
    int64 value_1, strcmp_2, value_2, value_7, value_8, strcmp_5;
    uint64 value_3, current_plugin_marker_table_2, value_9, value_10, n;
    bool value_4, value_5, value_12, value_13, value_14, value_15;
    int strcmp_3, value_11, strcmp_6, strcmp_7, strcmp_8, strcmp_9, strcmp_10, strcmp_11;
    uint8 value_6, value_16;
    uint32 strcmp_4, strcmp_12, strcmp_13;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20;
    float amount_1, amount_2;
    Vec256 vector_4;
    double amount_3;
    Vec256 *pointer_2;
    char *text;
    float *pointer_3;
    char *text_1;
    char *text_2;
    void *pointer_4;
    char *plugin_marker_table;
    char *current_plugin_marker_table;
    void *pointer_5;
    char *text_3;
    char *text_4;
    uint8 buffer_1[44];

    value_2 = *(uint64 *)(*(uint64 *)sub_896F90(pointer_1) + 8LL);
    if (AT(uint32, value_2, 524) != 2 || (AT(uint8, value_2, 24861) & 0x10) == 0)
        goto LABEL_3;
    pointer_2 = (Vec256 *)0x1LL;
    if ((uint32)sub_893B40(pointer_1, 1) != 5)
        goto LABEL_12;
    pointer_2 = (Vec256 *)0x1LL;
    text_1 = (char *)sub_894030(pointer_1, 1, &n);
    value_3 = n;
    text_2 = text_1;
    if (n - 1 > 6)
        goto LABEL_12;
    pointer_2 = 0;
    LOW8(pointer_3) = memchr(text_1, 0, n) != 0 || text_1 == 0;
    if ((uint8)pointer_3)
        goto LABEL_12;
    pointer_2 = (Vec256 *)(0x1LL + 1);
    if ((uint32)sub_893B40(pointer_1, 2) != 3)
        goto LABEL_12;
    pointer_2 = (Vec256 *)(0x1LL + 1);
    vector_1.m128d_f64[0] =
        ((long (*)())library_893de0)(pointer_1, 2, 0, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64);
    vector_2.m128_u64[0] = 0;
    if (vector_1.m128d_f64[0] < 0.0)
        goto LABEL_12;
    vector_2.m128_u64[0] = 0x41EFFFFFFFE00000LL;
    if (vector_1.m128d_f64[0] > 4294967295.0)
        goto LABEL_12;
    *(double *)vector_2.m128_u64 = v_roundsd(vector_1, vector_1, 11).m128d_f64[0];
    if (vector_1.m128d_f64[0] != *(double *)vector_2.m128_u64)
        goto LABEL_12;
    amount_3 = vector_1.m128d_f64[0];
    strcmp_8 = strcmp(text_2, "place");
    LOW8(strcmp_13) = strcmp_8 == 0;
    strcmp_12 = strcmp(text_2, "track");
    value_16 = strcmp_12 == 0;
    strcmp_11 = strcmp(text_2, "move");
    value_13 = strcmp_11 == 0;
    strcmp_7 = strcmp(text_2, "restyle");
    value_4 = strcmp_7 == 0;
    strcmp_6 = strcmp(text_2, "poll");
    value_14 = strcmp_6 == 0;
    strcmp_9 = strcmp(text_2, "alive");
    value_5 = strcmp_9 == 0;
    pointer_2 = (Vec256 *)"release";
    strcmp_10 = strcmp(text_2, "cancel");
    value_15 = strcmp_10 == 0;
    strcmp_3 = strcmp(text_2, "release");
    value_3 = value_16;
    LOW8(pointer_3) = strcmp_3 == 0;
    LOW8(value_3) = strcmp_13 | value_16;
    value_6 = strcmp_13 | value_16 | (value_13 || value_4);
    value_16 |= strcmp_13;
    if (!((strcmp_3 == 0) | (value_6 | (value_15 || value_14 || value_5)) & 1))
        goto LABEL_97;
    strcmp_2 = strcmp_12;
    if (!strcmp_12) {
        value_1 = (uint32)~AT(uint32, value_2, 24860);
        if ((~AT(uint16, value_2, 24860) & 0x180) != 0) {
        LABEL_3:
            ((long (*)())library_894420)(pointer_1, pointer_2, value_1, strcmp_2, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                         *(double *)vector_3.m128_u64);
            text = "DENIED";
        LABEL_13:
            pointer_4 = pointer_1;
        LABEL_14:
            sub_8948F0(pointer_4, text);
            return 2;
        }
    }
    value_7 = (int64)amount_3;
    strcmp_13 = strcmp_3;
    plugin_marker_table = (char *)get_plugin_marker_table();
    pointer_3 = *(float **)(value_2 + 440);
    current_plugin_marker_table = 0;
    value_8 = 21;
    value_3 = 0;
    pointer_2 = 0;
    current_plugin_marker_table_2 = 0;
    do {
        value_9 = *((uint64 *)plugin_marker_table + 23);
        value_10 = current_plugin_marker_table_2 | value_9;
        if (!(current_plugin_marker_table_2 | value_9))
            current_plugin_marker_table_2 = (uint64)plugin_marker_table;
        if (value_9 == value_2) {
            value_3 = (uint32)(value_3 + 1);
            value_9 = (uint64)&pointer_3[value_8];
            if (*(uint32 *)plugin_marker_table == (uint32)value_7) {
                pointer_2 = (Vec256 *)&pointer_3[value_8];
                current_plugin_marker_table = plugin_marker_table;
            }
        }
        plugin_marker_table += 200;
        value_8 += 3;
    } while (value_8 != 165);
    if (value_16) {
        strcmp_4 = strcmp_12;
        LOW8(pointer_2) = strcmp_8 == 0 && (uint32)value_7 != 0;
        if (((uint8)pointer_2 | (((uint32)value_7 | strcmp_12) == 0)) == 1)
            goto LABEL_12;
        LOW8(value_3) = current_plugin_marker_table_2 == 0 || (uint32)value_3 >= 0x18;
        if ((uint8)value_3 == 1) {
            ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                         *(double *)vector_3.m128_u64);
            text = "LIMIT";
            goto LABEL_13;
        }
    LABEL_60:
        value_3 = AT(uint64, value_2, 432);
        if (!AT(uint32, value_3, 56) || !*((uint32 *)pointer_3 + 19) || (amount_1 = pointer_3[1], amount_1 == 0.0) ||
            AT(int, value_3, 48) <= 0) {
            ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                         *(double *)vector_3.m128_u64);
            text = "NOT_READY";
            goto LABEL_13;
        }
        if (strcmp_4 || *((uint32 *)pointer_3 + 16) == (uint32)value_7) {
            vector_1.m128d_f64[0] = 0.0;
            vector_1.m128d_f64[1] = 0.0;
            wide_20 = 0u;
            memset(buffer_1, 0, sizeof(buffer_1));
            memset(&vector_4, 0, sizeof(vector_4));
            if (strcmp_11 && strcmp_7) {
                amount_2 = 0.0;
                vector_4.m256_f32[2] = amount_1;
                if (!strcmp_12)
                    amount_2 = *(float *)&value_7;
                vector_4.m256_f32[3] = amount_2;
                goto LABEL_73;
            }
            wide_5 = AT(uint128, current_plugin_marker_table_2, 16);
            vector_1 = *(Vec128 *)current_plugin_marker_table_2;
            wide_6 = AT(uint128, current_plugin_marker_table_2, 48);
            vector_2 = AT(Vec128, current_plugin_marker_table_2, 32);
            wide_7 = AT(uint128, current_plugin_marker_table_2, 76);
            vector_3 = AT(Vec128, current_plugin_marker_table_2, 60);
            *(Vec128 *)&buffer_1[28] = vector_3;
            wide_20 = wide_7;
            *(Vec128 *)vector_4.m256_f32 = vector_1;
            *(uint128 *)&vector_4.m256_f32[4] = wide_5;
            *(Vec128 *)buffer_1 = vector_2;
            *(uint128 *)&buffer_1[16] = wide_6;
            if (LOW32(vector_1.m128d_f64[1]) == LOW32(amount_1)) {
            LABEL_73:
                if (strcmp_8 && strcmp_11) {
                    pointer_2 = (Vec256 *)(0x1LL + 2);
                    if ((uint32)sub_893B40(pointer_1, 3) != 3)
                        goto LABEL_12;
                    pointer_2 = (Vec256 *)(0x1LL + 2);
                    vector_1.m128d_f64[0] = ((long (*)())library_893de0)(pointer_1, 3, 0, vector_1.m128d_f64[0],
                                                                         *(double *)vector_2.m128_u64, *(double *)vector_3.m128_u64);
                    vector_2.m128_u64[0] = 0;
                    if (vector_1.m128d_f64[0] != 0.0)
                        goto LABEL_12;
                    pointer_2 = (Vec256 *)(0x1LL + 3);
                    if ((uint32)sub_893B40(pointer_1, 4) != 3)
                        goto LABEL_12;
                    pointer_2 = (Vec256 *)(0x1LL + 3);
                    vector_1.m128d_f64[0] =
                        ((long (*)())library_893de0)(pointer_1, 4, 0, vector_1.m128d_f64[0], 0.0, *(double *)vector_3.m128_u64);
                    vector_2.m128_u64[0] = 0;
                    if (vector_1.m128d_f64[0] != 0.0)
                        goto LABEL_12;
                    pointer_2 = (Vec256 *)(0x1LL + 4);
                    if ((uint32)sub_893B40(pointer_1, 5) != 3)
                        goto LABEL_12;
                    pointer_2 = (Vec256 *)(0x1LL + 4);
                    vector_1.m128d_f64[0] =
                        ((long (*)())library_893de0)(pointer_1, 5, 0, vector_1.m128d_f64[0], 0.0, *(double *)vector_3.m128_u64);
                    vector_2.m128_u64[0] = 0;
                    if (vector_1.m128d_f64[0] != 0.0)
                        goto LABEL_12;
                } else {
                    vector_1.m128d_f64[0] = -100000.0;
                    vector_2.m128_u64[0] = 0x40F86A0000000000LL;
                    pointer_2 = (Vec256 *)(0x1LL + 2);
                    if (!(uint32)read_lua_number_in_range(pointer_1, -100000.0, 100000.0, 3, (int64)&vector_4.m256_f32[6]))
                        goto LABEL_12;
                    vector_1.m128d_f64[0] = -100000.0;
                    vector_2.m128_u64[0] = 0x40F86A0000000000LL;
                    pointer_2 = (Vec256 *)(0x1LL + 3);
                    if (!(uint32)read_lua_number_in_range(pointer_1, -100000.0, 100000.0, 4, (int64)&vector_4.m256_f32[7]))
                        goto LABEL_12;
                    vector_1 = (Vec128)0xC0C3880000000000LL;
                    vector_2.m128_u64[0] = 0x40C3880000000000LL;
                    pointer_2 = (Vec256 *)(0x1LL + 4);
                    if (!(uint32)read_lua_number_in_range(pointer_1, -10000.0, 10000.0, 5, buffer_1))
                        goto LABEL_12;
                    if (!strcmp_11) {
                    LABEL_88:
                        if (value_16) {
                            LOW32(vector_4.m256_f32[0]) = next_free_marker_id();
                            AT(uint128, current_plugin_marker_table_2, 128) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 144) = 0u;
                            *(uint128 *)current_plugin_marker_table_2 = 0u;
                            AT(uint128, current_plugin_marker_table_2, 16) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 32) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 48) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 64) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 80) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 96) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 112) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 152) = 0u;
                            AT(uint128, current_plugin_marker_table_2, 168) = 0u;
                            AT(uint64, current_plugin_marker_table_2, 184) = value_2;
                            AT(uint64, current_plugin_marker_table_2, 192) = 0;
                        }
                        LOW32(vector_4.m256_f32[1]) = next_free_marker_id();
                        wide_8 = *(uint128 *)&buffer_1[16];
                        wide_10 = wide_20;
                        wide_9 = *(uint128 *)&buffer_1[28];
                        AT(uint128, current_plugin_marker_table_2, 32) = *(uint128 *)buffer_1;
                        AT(uint128, current_plugin_marker_table_2, 48) = wide_8;
                        AT(uint128, current_plugin_marker_table_2, 60) = wide_9;
                        AT(uint128, current_plugin_marker_table_2, 76) = wide_10;
                        wide_11 = *(uint128 *)&vector_4.m256_f32[4];
                        *(uint128 *)current_plugin_marker_table_2 = *(uint128 *)vector_4.m256_f32;
                        AT(uint128, current_plugin_marker_table_2, 16) = wide_11;
                        AT(uint32, current_plugin_marker_table_2, 192) = 1;
                        library_8944d0(pointer_1, (double)LOW32(vector_4.m256_f32[0]));
                        return 1;
                    }
                }
                pointer_2 = &vector_4;
                if ((uint32)read_lua_marker_style(pointer_1, &vector_4, AS(vec_f4, vector_1)))
                    goto LABEL_88;
            LABEL_12:
                ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                             *(double *)vector_3.m128_u64);
                text = "INVALID_ARGUMENT";
                goto LABEL_13;
            }
        }
    LABEL_82:
        ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                     *(double *)vector_3.m128_u64);
        text = "STALE_HANDLE";
        goto LABEL_13;
    }
    if (!current_plugin_marker_table) {
        LOW8(pointer_3) = strcmp_10 == 0;
        LOW8(value_3) = strcmp_13 == 0 || strcmp_10 == 0 || strcmp_9 == 0;
        if ((uint8)value_3 != 1)
            goto LABEL_82;
        goto LABEL_42;
    }
    value_3 = strcmp_13;
    value_11 = 0;
    if (LOW32(pointer_2->m256_f32[0]) == (uint32)value_7 && LOW32(pointer_2->m256_f32[1]) == *((uint32 *)current_plugin_marker_table + 1))
        value_11 = LOW32(pointer_2->m256_f32[2]);
    if (!strcmp_13) {
        vector_1.m128d_f64[0] = 0.0;
        *((uint64 *)current_plugin_marker_table + 24) = 0;
        *((uint128 *)current_plugin_marker_table + 10) = 0u;
        *((uint128 *)current_plugin_marker_table + 11) = 0u;
        *((uint128 *)current_plugin_marker_table + 8) = 0u;
        *((uint128 *)current_plugin_marker_table + 9) = 0u;
        *((uint128 *)current_plugin_marker_table + 6) = 0u;
        *((uint128 *)current_plugin_marker_table + 7) = 0u;
        *((uint128 *)current_plugin_marker_table + 4) = 0u;
        *((uint128 *)current_plugin_marker_table + 5) = 0u;
        *((uint128 *)current_plugin_marker_table + 2) = 0u;
        *((uint128 *)current_plugin_marker_table + 3) = 0u;
        *(uint128 *)current_plugin_marker_table = 0u;
        *((uint128 *)current_plugin_marker_table + 1) = 0u;
        goto LABEL_44;
    }
    if (value_11 == -1 || !*((uint32 *)current_plugin_marker_table + 48) && value_11 < 0) {
        value_12 = strcmp_9 == 0;
        vector_1.m128d_f64[0] = 0.0;
        *((uint64 *)current_plugin_marker_table + 24) = 0;
        *((uint128 *)current_plugin_marker_table + 10) = 0u;
        *((uint128 *)current_plugin_marker_table + 11) = 0u;
        *((uint128 *)current_plugin_marker_table + 8) = 0u;
        *((uint128 *)current_plugin_marker_table + 9) = 0u;
        *((uint128 *)current_plugin_marker_table + 6) = 0u;
        *((uint128 *)current_plugin_marker_table + 7) = 0u;
        *((uint128 *)current_plugin_marker_table + 4) = 0u;
        *((uint128 *)current_plugin_marker_table + 5) = 0u;
        *((uint128 *)current_plugin_marker_table + 2) = 0u;
        *((uint128 *)current_plugin_marker_table + 3) = 0u;
        *(uint128 *)current_plugin_marker_table = 0u;
        *((uint128 *)current_plugin_marker_table + 1) = 0u;
        if (!value_12 && strcmp_10)
            goto LABEL_82;
    LABEL_42:
        pointer_5 = pointer_1;
        strcmp_5 = 0;
    LABEL_45:
        ((long (*)())library_894cb0)(pointer_5, strcmp_5, value_3, pointer_3, value_9, value_10, vector_1.m128d_f64[0]);
        return 1;
    }
    strcmp_13 = *((uint32 *)current_plugin_marker_table + 48);
    if (!strcmp_9) {
    LABEL_44:
        pointer_5 = pointer_1;
        strcmp_5 = 1;
        goto LABEL_45;
    }
    if (!strcmp_10) {
        if (strcmp_13) {
            if (*((uint32 *)current_plugin_marker_table + 23)) {
                wide_1 = AT(uint128, current_plugin_marker_table, 108);
                vector_1 = AT(Vec128, current_plugin_marker_table, 92);
                wide_3 = AT(uint128, current_plugin_marker_table, 140);
                wide_2 = AT(uint128, current_plugin_marker_table, 124);
                wide_4 = AT(uint128, current_plugin_marker_table, 168);
                AT(uint128, current_plugin_marker_table, 60) = AT(uint128, current_plugin_marker_table, 152);
                AT(uint128, current_plugin_marker_table, 76) = wide_4;
                *((uint128 *)current_plugin_marker_table + 2) = wide_2;
                *((uint128 *)current_plugin_marker_table + 3) = wide_3;
                *(Vec128 *)current_plugin_marker_table = vector_1;
                *((uint128 *)current_plugin_marker_table + 1) = wide_1;
                *((uint32 *)current_plugin_marker_table + 1) = next_free_marker_id();
                *((uint32 *)current_plugin_marker_table + 48) = 0;
            } else {
                vector_1.m128d_f64[0] = 0.0;
                *((uint64 *)current_plugin_marker_table + 24) = 0;
                *((uint128 *)current_plugin_marker_table + 10) = 0u;
                *((uint128 *)current_plugin_marker_table + 11) = 0u;
                *((uint128 *)current_plugin_marker_table + 8) = 0u;
                *((uint128 *)current_plugin_marker_table + 9) = 0u;
                *((uint128 *)current_plugin_marker_table + 6) = 0u;
                *((uint128 *)current_plugin_marker_table + 7) = 0u;
                *((uint128 *)current_plugin_marker_table + 4) = 0u;
                *((uint128 *)current_plugin_marker_table + 5) = 0u;
                *((uint128 *)current_plugin_marker_table + 2) = 0u;
                *((uint128 *)current_plugin_marker_table + 3) = 0u;
                *(uint128 *)current_plugin_marker_table = 0u;
                *((uint128 *)current_plugin_marker_table + 1) = 0u;
            }
        }
        strcmp_5 = strcmp_13;
        pointer_5 = pointer_1;
        goto LABEL_45;
    }
    if (strcmp_6) {
        if (strcmp_13) {
            ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                         *(double *)vector_3.m128_u64);
            text = "BUSY";
            goto LABEL_13;
        }
        if (strcmp_11) {
            strcmp_4 = strcmp_12;
            current_plugin_marker_table_2 = (uint64)current_plugin_marker_table;
            goto LABEL_60;
        }
        strcmp_4 = strcmp_12;
        current_plugin_marker_table_2 = (uint64)current_plugin_marker_table;
        if (!*((uint32 *)current_plugin_marker_table + 3))
            goto LABEL_60;
    LABEL_97:
        ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                     *(double *)vector_3.m128_u64);
        text = "UNSUPPORTED";
        goto LABEL_13;
    }
    if (value_11 == 1) {
        wide_12 = *((uint128 *)current_plugin_marker_table + 1);
        vector_1 = *(Vec128 *)current_plugin_marker_table;
        wide_14 = *((uint128 *)current_plugin_marker_table + 3);
        wide_13 = *((uint128 *)current_plugin_marker_table + 2);
        wide_15 = AT(uint128, current_plugin_marker_table, 76);
        AT(uint128, current_plugin_marker_table, 152) = AT(uint128, current_plugin_marker_table, 60);
        AT(uint128, current_plugin_marker_table, 168) = wide_15;
        AT(uint128, current_plugin_marker_table, 124) = wide_13;
        AT(uint128, current_plugin_marker_table, 140) = wide_14;
        AT(Vec128, current_plugin_marker_table, 92) = vector_1;
        AT(uint128, current_plugin_marker_table, 108) = wide_12;
        *((uint32 *)current_plugin_marker_table + 48) = 0;
        goto LABEL_44;
    }
    if (value_11) {
        if (*((uint32 *)current_plugin_marker_table + 23)) {
            wide_17 = AT(uint128, current_plugin_marker_table, 108);
            wide_16 = AT(uint128, current_plugin_marker_table, 92);
            wide_18 = AT(uint128, current_plugin_marker_table, 140);
            vector_2 = AT(Vec128, current_plugin_marker_table, 124);
            wide_19 = AT(uint128, current_plugin_marker_table, 168);
            vector_3 = AT(Vec128, current_plugin_marker_table, 152);
            AT(Vec128, current_plugin_marker_table, 60) = vector_3;
            AT(uint128, current_plugin_marker_table, 76) = wide_19;
            *((Vec128 *)current_plugin_marker_table + 2) = vector_2;
            *((uint128 *)current_plugin_marker_table + 3) = wide_18;
            *(uint128 *)current_plugin_marker_table = wide_16;
            *((uint128 *)current_plugin_marker_table + 1) = wide_17;
            *((uint32 *)current_plugin_marker_table + 1) = next_free_marker_id();
            *((uint32 *)current_plugin_marker_table + 48) = 0;
        } else {
            *(uint64 *)&wide_16 = 0;
            *((uint64 *)current_plugin_marker_table + 24) = 0;
            *((uint128 *)current_plugin_marker_table + 10) = 0u;
            *((uint128 *)current_plugin_marker_table + 11) = 0u;
            *((uint128 *)current_plugin_marker_table + 8) = 0u;
            *((uint128 *)current_plugin_marker_table + 9) = 0u;
            *((uint128 *)current_plugin_marker_table + 6) = 0u;
            *((uint128 *)current_plugin_marker_table + 7) = 0u;
            *((uint128 *)current_plugin_marker_table + 4) = 0u;
            *((uint128 *)current_plugin_marker_table + 5) = 0u;
            *((uint128 *)current_plugin_marker_table + 2) = 0u;
            *((uint128 *)current_plugin_marker_table + 3) = 0u;
            *(uint128 *)current_plugin_marker_table = 0u;
            *((uint128 *)current_plugin_marker_table + 1) = 0u;
        }
        text_3 = "INTERNAL";
        text_4 = "NOT_READY";
        if (value_11 == -3)
            text_3 = "LIMIT";
        if (value_11 != -2)
            text_4 = text_3;
        ((long (*)())library_894420)(pointer_1, pointer_2, value_3, text_3, *(double *)&wide_16, *(double *)vector_2.m128_u64,
                                     *(double *)vector_3.m128_u64);
        pointer_4 = pointer_1;
        text = text_4;
        goto LABEL_14;
    }
    ((long (*)())library_894420)(pointer_1, pointer_2, value_3, pointer_3, vector_1.m128d_f64[0], *(double *)vector_2.m128_u64,
                                 *(double *)vector_3.m128_u64);
    return 1;
}

// Defines one of three menu actions of a script and returns whether it is pressed.
int64 lua_set_menu_action(int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    int value_3;
    int64 value_4;
    char *text_1;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_2 = sub_897600(arg_1, 1);
    text_1 = (char *)sub_8973D0(arg_1, 2, 0);
    if (value_2 >= 3)
        sub_897110(arg_1, "too many menu actions");
    value_3 = 1 << value_2;
    snprintf((char *)(value_1 + 24LL * value_2 + 160), 0x18u, "%s", text_1);
    AT(uint32, value_1, 148) |= 128 << value_2;
    if ((uint32)sub_893B40(arg_1, 3) == 1) {
        AT(uint32, value_1, 152) |= value_3;
        if ((uint32)library_893fc0(arg_1, 3))
            AT(uint32, value_1, 156) |= value_3;
        else
            AT(uint32, value_1, 156) &= ~value_3;
    } else {
        AT(uint32, value_1, 152) &= ~value_3;
    }
    if (*(uint32 *)(AT(uint64, value_1, 432) + 56LL))
        value_4 = ((128 << value_2) & AT(uint32, value_1, 512)) != 0;
    else
        value_4 = 0;
    library_894cb0(arg_1, value_4);
    return 1;
}

// Sets one of two menu text fields of a script.
int64 lua_set_menu_text(int64 arg_1) {
    int64 value_1;
    uint32 value_2;
    char *text_1;
    char *text_2;

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(arg_1) + 8LL);
    value_2 = sub_897600(arg_1, 1);
    if (value_2 >= 2)
        sub_897110(arg_1, "too many menu text fields");
    text_1 = (char *)(value_1 + ((uint64)value_2 << 6) + 232);
    text_2 = (char *)sub_8973D0(arg_1, 2, 0);
    snprintf(text_1, 0x40u, "%s", text_2);
    return 0;
}

// Reads a marker's kind, colour and label from the arguments.
int64 read_lua_marker_style(int64 arg_1, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 value_1, value_3, value_4, value_5, value_6;
    uint64 value_2, value_9;
    int value_7, value_8, value_12;
    int64 value_10;
    char value_11;
    double amount_1, amount_2, amount_4, amount_5, amount_6;
    float amount_3;
    uint8 *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint8 *pointer_4;
    uint64 n[6];

    value_1 = 0;
    if ((uint32)((long (*)())sub_893B40)(arg_1, 6, vector_1.m128d_f64[0]) == 5) {
        pointer_1 = (uint8 *)sub_894030(arg_1, 6, n);
        value_2 = n[0];
        pointer_2 = pointer_1;
        if (n[0] - 1 <= 8) {
            value_1 = 0;
            if (memchr(pointer_1, 0, n[0]) == 0 && pointer_1 != 0) {
                if (!(uint32)strcmp(pointer_2, "pin")) {
                    value_8 = 1;
                } else if (!(uint32)strcmp(pointer_2, "car")) {
                    value_8 = 2;
                } else if (!(uint32)strcmp(pointer_2, "character")) {
                    value_8 = 3;
                } else if (!(uint32)strcmp(pointer_2, "shop")) {
                    value_8 = 4;
                } else if (!(uint32)strcmp(pointer_2, "flag")) {
                    value_8 = 5;
                } else if (!(uint32)strcmp(pointer_2, "star")) {
                    value_8 = 6;
                } else if (!(uint32)strcmp(pointer_2, "circle")) {
                    value_8 = 7;
                } else {
                    if (value_2 != 9)
                        return value_1;
                    if (*(uint32 *)pointer_2 ^ 0x70696C62 | pointer_2[4] ^ 0x2E)
                        return value_1;
                    value_3 = pointer_2[5] - 48;
                    if (value_3 > 9)
                        return value_1;
                    value_4 = pointer_2[6] - 48;
                    if (value_4 > 9)
                        return value_1;
                    value_5 = pointer_2[7] - 48;
                    if (value_5 > 9)
                        return value_1;
                    value_6 = pointer_2[8] - 48;
                    if (value_6 > 9)
                        return value_1;
                    value_7 = 5 * (value_5 + 10 * (value_4 + 10 * value_3));
                    if (value_6 + 2 * value_7 - 1610 < 0xFFFFF9B7)
                        return value_1;
                    value_8 = value_6 + 2 * value_7 + 7;
                }
                if ((uint32)((long (*)())sub_893B40)(arg_1, 7, vector_1.m128d_f64[0]) == 5) {
                    value_12 = value_8;
                    pointer_3 = (uint8 *)sub_894030(arg_1, 7, n);
                    value_9 = n[0];
                    pointer_4 = pointer_3;
                    if (n[0] - 1 <= 0x2F) {
                        value_1 = 0;
                        if (memchr(pointer_3, 0, n[0]) == 0 && pointer_3 != 0) {
                            value_1 = 0;
                            value_10 = 0;
                            while (1) {
                                value_11 = pointer_4[value_10];
                                if ((uint8)(value_11 - 32) > 0x5Du || (value_11 & 0xFD) == 0x3C)
                                    break;
                                if (value_9 == ++value_10) {
                                    if ((uint32)((long (*)())sub_893B40)(arg_1, 8, vector_1.m128d_f64[0]) == 3) {
                                        value_1 = 0;
                                        vector_1.m128d_f64[0] = library_893de0(arg_1, 8, 0);
                                        if (vector_1.m128d_f64[0] >= 0.0 && vector_1.m128d_f64[0] <= 255.0 &&
                                            vector_1.m128d_f64[0] == v_roundsd(vector_1, vector_1, 11).m128d_f64[0]) {
                                            amount_4 = vector_1.m128d_f64[0];
                                            if ((uint32)((long (*)())sub_893B40)(arg_1, 9, vector_1.m128d_f64[0]) == 3) {
                                                value_1 = 0;
                                                vector_1.m128d_f64[0] = library_893de0(arg_1, 9, 0);
                                                if (vector_1.m128d_f64[0] >= 0.0 && vector_1.m128d_f64[0] <= 255.0) {
                                                    amount_5 = vector_1.m128d_f64[0];
                                                    if (vector_1.m128d_f64[0] == v_roundsd(vector_1, vector_1, 11).m128d_f64[0] &&
                                                        (uint32)((long (*)())sub_893B40)(arg_1, 10, vector_1.m128d_f64[0]) == 3) {
                                                        value_1 = 0;
                                                        amount_6 = library_893de0(arg_1, 10, 0);
                                                        if (amount_6 >= 0.0 && amount_6 <= 255.0) {
                                                            amount_1 = v_roundsd((Vec128) * (uint64 *)&amount_6,
                                                                                 (Vec128) * (uint64 *)&amount_6, 11)
                                                                           .m128d_f64[0];
                                                            if (amount_6 == amount_1 &&
                                                                (uint32)((long (*)())sub_893B40)(arg_1, 11, amount_1) == 3) {
                                                                value_1 = 0;
                                                                amount_2 = library_893de0(arg_1, 11, 0);
                                                                if (amount_2 >= 0.5 && amount_2 <= 2.0) {
                                                                    amount_3 = amount_2;
                                                                    AT(float, arg_2, 36) = amount_3;
                                                                    AT(uint32, arg_2, 20) = value_12;
                                                                    AT(uint32, arg_2, 16) = (int64)amount_6 |
                                                                                            ((uint32)(int64)amount_4 << 16) |
                                                                                            ((uint32)(int64)amount_5 << 8);
                                                                    AT(uint128, arg_2, 40) = 0u;
                                                                    AT(uint128, arg_2, 56) = 0u;
                                                                    AT(uint128, arg_2, 57) = 0u;
                                                                    AT(uint128, arg_2, 73) = 0u;
                                                                    memcpy((void *)(arg_2 + 40), pointer_4, n[0]);
                                                                    return 1;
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
//  Callbacks And Storage
// ============================================================================

// Registers a script function to run every tick, at most nine.
int64 lua_add_tick_handler(int64 arg_1) {
    int64 value_1, value_3;
    uint64 value_2;

    value_1 = *(uint64 *)((long (*)())sub_896F90)();
    sub_8974A0(arg_1, 1, 7);
    value_2 = AT(uint32, value_1, 232);
    if (value_2 >= 9)
        sub_897110(arg_1, "tick handler limit");
    value_3 = 3 * value_2;
    AT(uint32, value_1, 232) = value_2 + 1;
    *(uint32 *)(value_1 + 8 * value_3 + 24) = library_896e80(arg_1, 1);
    *(uint64 *)(value_1 + 8 * value_3 + 16) = sub_893560(arg_1);
    library_896e80(arg_1, 0xFFFFFFFFLL);
    return 0;
}

// Script function that always returns false.
int64 lua_return_false(int64 arg_1) {
    library_894cb0(arg_1, 0);
    return 1;
}

// Registers the one function called when the script stops.
int64 lua_set_stop_callback(int64 arg_1) {
    int64 value_1;
    char *text;

    value_1 = *(uint64 *)sub_896F90(arg_1);
    sub_8974A0(arg_1, 1, 7);
    if ((uint32)sub_893690(arg_1) != 1) {
        text = "expected one stop callback";
        goto LABEL_6;
    }
    if (AT(uint32, value_1, 316)) {
        text = "stop callback already registered";
    LABEL_6:
        sub_897110(arg_1, text);
    }
    AT(uint32, value_1, 316) = library_896e80(arg_1, 1);
    return 0;
}

// Lists, reads or commits a script's saved values with permission checks.
int64 lua_access_plugin_store(int64 arg_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int64 value_1, value_2, result, value_6, value_7, i, value_8, value_9, value_10;
    int value_3, value_4, value_11;
    uint64 value_5, n;
    void *pointer_1;
    void *pointer_2;
    char *text;
    char *text_2;
    uint64 buffer_1[6];

    value_1 = *(uint64 *)(*(uint64 *)sub_896F90(vector_1.m128d_f64[0]) + 8LL);
    if (!AT(uint64, value_1, 25024) || AT(uint32, value_1, 524) != 2 ||
        (value_2 = sub_8973D0(arg_1, 1, 0), value_3 = strcmp(value_2, "commit"),
         ((((value_3 == 0) << 10) + 1024) & AT(uint32, value_1, 24860)) == 0)) {
        library_894420(arg_1);
        text = "DENIED";
        goto LABEL_9;
    }
    value_4 = value_3;
    if (!(uint32)strcmp(value_2, "keys")) {
        library_895430(arg_1, AT(uint32, value_1, 25004), 0);
        result = 1;
        if (!AT(uint32, value_1, 25004))
            return result;
        value_5 = 0;
        value_6 = 0;
        do {
            sub_8948F0(arg_1, value_6 + AT(uint64, value_1, 25008));
            library_895ae0(arg_1, 4294967294LL, (uint32)++value_5);
            value_6 += 96;
        } while (value_5 < AT(uint32, value_1, 25004));
        return 1;
    }
    pointer_1 = (void *)sub_8973D0(arg_1, 2, &n);
    pointer_2 = pointer_1;
    if (n - 65 < 0xFFFFFFFFFFFFFFC0LL || memchr(pointer_1, 0, n))
        goto LABEL_7;
    if (!value_4) {
        buffer_1[0] = 0;
        if ((uint32)sub_893B40(arg_1, 3)) {
            value_8 = sub_8973D0(arg_1, 3, buffer_1);
            vector_1.m128d_f64[0] = library_897520(arg_1, 4);
            if (vector_1.m128d_f64[0] < 1.0 || vector_1.m128d_f64[0] > 65536.0 ||
                (value_9 = buffer_1[0], vector_1.m128d_f64[0] != v_roundsd(vector_1, vector_1, 11).m128d_f64[0] ||
                                            (uint64)(buffer_1[0] - 131073LL) < 0xFFFFFFFFFFFE0000LL)) {
                library_894420(arg_1);
                text = "LIMIT";
                goto LABEL_9;
            }
            value_10 =
                (int64)vector_1.m128d_f64[0] | ((int64)vector_1.m128d_f64[0] >> 63) & (int64)(vector_1.m128d_f64[0] - 9.223372036854776e18);
        } else {
            value_9 = 0;
            value_10 = 0;
            value_8 = 0;
        }
        value_11 =
            (*(int64(**)(int64, void *, int64, int64, int64))(value_1 + 25024))(value_1 + 24872, pointer_2, value_8, value_9, value_10);
        if (value_11 < 0) {
            text_2 = "IO";
            if (value_11 == -2)
                text_2 = "LIMIT";
            library_894420(arg_1);
            text = text_2;
            goto LABEL_9;
        }
        library_894cb0(arg_1, (uint32)value_11);
        return 1;
    }
    if ((uint32)strcmp(value_2, "get")) {
    LABEL_7:
        library_894420(arg_1);
        text = "INVALID_ARGUMENT";
    LABEL_9:
        sub_8948F0(arg_1, text);
        return 2;
    }
    value_7 = AT(uint32, value_1, 25004);
    result = 0;
    if (AT(uint32, value_1, 25004)) {
        for (i = AT(uint64, value_1, 25008); (uint32)strcmp(i, pointer_2); i += 96) {
            if (!--value_7)
                return 0;
        }
        sub_8947F0(arg_1, AT(uint64, i, 72), AT(uint64, i, 80));
        return 1;
    }
    return result;
}

// Returns how many bytes a string takes when written as escaped JSON.
int64 lua_get_json_string_size(int64 arg_1) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_5, value_6;
    uint64 value_7;
    Vec128 vector_1;
    double amount_1;
    uint64 buffer_1[3];

    value_1 = 1;
    value_2 = sub_8973D0(arg_1, 1, buffer_1);
    if (buffer_1[0]) {
        value_3 = 2;
        value_4 = 0;
        value_5 = 0x400003700LL;
        while (1) {
            value_7 = AT(uint8, value_2, value_4);
            if (value_7 > 0x22)
                goto LABEL_8;
            value_6 = 2;
            if (!_bittest64(&value_5, value_7))
                break;
        LABEL_4:
            value_3 += value_6;
            if (buffer_1[0] == ++value_4) {
                vector_1 = v_subpd((Vec128)v_punpckldq((Vec128)(uint64)value_3, (Vec128)(*(int128 *)0xAB6350LL)), (Vec128)block_ab58e0);
                amount_1 = v_shufpd(vector_1, vector_1, 1).m128d_f64[0] + vector_1.m128d_f64[0];
                goto LABEL_12;
            }
        }
        if (!AT(uint8, value_2, value_4))
            return 0;
    LABEL_8:
        value_6 = 2;
        if ((uint32)value_7 != 92)
            value_6 = 5LL * ((uint8)value_7 < 0x20u) + 1;
        goto LABEL_4;
    }
    amount_1 = 2.0;
LABEL_12:
    library_8944d0(arg_1, amount_1);
    return value_1;
}

// Reads a number argument if it lies within the limits.
int64 read_lua_number_in_range(void *pointer_1, double amount_1, double amount_2, int64 arg_1, int64 arg_2) {
    uint32 value_1;
    double amount_3;
    float amount_4;

    value_1 = 0;
    if ((uint32)((long (*)())sub_893B40)() == 3) {
        value_1 = 0;
        amount_3 = library_893de0(pointer_1, (uint32)arg_1, 0);
        if (amount_3 >= amount_1 && amount_2 >= amount_3) {
            amount_4 = amount_3;
            value_1 = 1;
            *(float *)arg_2 = amount_4;
        }
    }
    return value_1;
}

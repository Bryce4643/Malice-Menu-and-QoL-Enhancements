// ============================================================================
//  Portals
//  The portal gun: placing portals, rendering the view through them and
//  teleporting through.
//
//  In this file:
//    Render Hooks                                 7
//    Portal View                                  19
//    Portal Gun                                   13
//    Drawing Portals                              9
//    Portal Math                                  13
//    Teleporting Through                          10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Render Hooks
// ============================================================================

// Finds the game's queued render job and replaces its function with the portal view job.
int64 hook_portal_draw_job(int64 arg_1) {
    int64 current_portal_draw_job_info, value_1, result, value_4, value_7, current_portal_render_hook_slot, current_portal_view_buffers,
        value_9;
    uint32 value_2;
    int16 value_3;
    int i, value_5, value_8;
    void (*value_6)(void);

    current_portal_draw_job_info = portal_draw_job_info;
    (*(void (**)(void))(portal_draw_job_info + 8))();
    value_1 = (*(uint64 *)GAME_EAB70A0);
    result = is_valid_pointer((*(uint64 *)GAME_EAB70A0));
    if ((uint32)result) {
        if (portal_draw_flags) {
            value_2 = AT(uint32, value_1, 1104);
            if (value_2 <= 0x80) {
                value_3 = 8 * value_2;
                for (i = 0; i != -48; i -= 8) {
                    value_4 = *(uint64 *)(value_1 + ((value_3 + (uint16)i) & 0x3F8) + 80);
                    result = is_valid_pointer(value_4);
                    if ((uint32)result) {
                        result = AT(uint64, value_4, 8);
                        if (result == AT(uint64, current_portal_draw_job_info, 16)) {
                            result = AT(uint64, value_4, 16);
                            if (result == arg_1 && !AT(uint32, value_4, 24)) {
                                value_5 = (*(uint64 *)GAME_EB99614);
                                value_6 = (void (*)(void))portal_render_callback;
                                if (portal_render_hook_slot >= 0 && portal_view_buffers != 0) {
                                    value_7 = 394208LL * portal_render_hook_slot + portal_view_buffers;
                                    if (!AT(uint32, value_7, 12)) {
                                        *(uint64 *)value_7 = AT(uint64, value_7, 20);
                                        if (value_6) {
                                            if ((uint32)(value_5 - int_2d0e30) <= 2)
                                                value_6();
                                        }
                                    }
                                }
                                value_8 = 4;
                                result = (*(uint64 *)GAME_EB99614);
                                while (value_8-- != 0) {
                                    current_portal_render_hook_slot = (uint32)portal_render_hook_slot;
                                    if (portal_render_hook_slot < 0)
                                        break;
                                    current_portal_view_buffers = portal_view_buffers;
                                    *(uint32 *)(portal_view_buffers + 394208LL * (uint32)portal_render_hook_slot + 16) = result;
                                    atomic_increment(
                                        (volatile int32 *)(current_portal_view_buffers + 394208 * current_portal_render_hook_slot + 12));
                                    value_9 = 394208 * current_portal_render_hook_slot + current_portal_view_buffers;
                                    if (portal_render_hook_slot == (uint32)current_portal_render_hook_slot) {
                                        if (AT(uint32, value_9, 4)) {
                                            result = (uint32)(result - AT(uint32, value_9, 8));
                                            if ((uint32)result < 9)
                                                goto LABEL_23;
                                        }
                                        atomic_decrement((volatile int32 *)(value_9 + 12));
                                        break;
                                    }
                                    atomic_decrement((volatile int32 *)(value_9 + 12));
                                }
                                if (!portal_view_phase_pointer)
                                    return result;
                                LOW32(current_portal_render_hook_slot) = -1;
                            LABEL_23:
                                result = (int64)draw_portal_view_job;
                                AT(uint32, value_4, 24) = current_portal_render_hook_slot + 257;
                                AT(uint64, value_4, 8) = draw_portal_view_job;
                                return result;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Resets the game's render globals used by the extra portal view.
int64 reset_portal_view_globals(void) {
    int64 result;

    result = -1;
    (*(uint64 *)GAME_C30C078) = -1;
    (*(uint64 *)GAME_C30C110) = 0;
    (*(uint64 *)GAME_C30C020) = 0;
    (*(uint64 *)GAME_C30C178) = -1;
    (*(uint64 *)GAME_C30C210) = 0;
    (*(uint64 *)GAME_C30C120) = 0;
    (*(uint64 *)GAME_AD1C120) = 3;
    (*(uint64 *)GAME_AD21BF0) = 1065353216;
    (*(uint64 *)GAME_C2D1C70) = 0;
    return result;
}

// Clears portal view buffers and gives the render phase its own table back.
void *remove_portal_view_phase(int64 arg_1) {
    int64 value_1;
    void *result;

    value_1 = GAME_C303ADC;
    AT(uint64, arg_1, 1888) = 0;
    while ((uint64)(value_1 - 4) < GAME_C3041D9) {
        *(uint32 *)(value_1 + 16LL * AT(uint32, arg_1, 12)) = 0;
        value_1 += 896;
    }
    result = *(void **)arg_1;
    if (*(uint8 **)arg_1 == &portals_data_2d0e70)
        *(uint64 *)arg_1 = GAME_A5BAFC0;
    original_portal_phase = 0;
    is_render_shutdown_started = 0;
    return result;
}

// Thin forwarder to a game function, used in the portal render phase table.
int64 forward_portal_phase_step_a(void) {
    return game_289F930();
}

// Second thin forwarder to a game function, used in the portal render phase table.
int64 forward_portal_phase_step_b(void) {
    return game_289ED70();
}

// Hooks or removes the render phase that draws the view through portals.
char install_portal_view_phase(int arg_1) {
    int64 value_1, game_global_pointer, value_2, value_3, current_original_portal_phase, value_4, value_5, value_6, value_7, value_8,
        value_9, i, value_10;
    int64 (*current_draw_portal_view)();
    int64 (*current_draw_portal_view_2)();

    game_global_pointer = read_game_global_pointer(204282984);
    LOW8(value_2) = is_portal_view_phase_installed | (game_global_pointer == 0);
    if (!(is_portal_view_phase_installed & 1 | (game_global_pointer == 0))) {
        value_3 = *(uint64 *)game_global_pointer;
        is_portal_view_phase_installed = 1;
        LOW8(value_2) = value_3;
        if ((uint64)(value_3 - 177799168) <= 0xFFFFFFFFFE9DBFFFLL) {
            LOW32(value_2) = is_valid_pointer(value_3);
            if ((uint32)value_2) {
                if (*(uint64 *)(value_3 - 48) == 0x57454956415452F0LL) {
                    reset_portal_view_globals();
                    remove_portal_view_phase(game_global_pointer);
                    *(uint64 *)game_global_pointer = GAME_A5BAFC0;
                    LOW8(value_2) = write_log_line("portal view: the phase's own table back");
                }
            }
        }
    }
    if (!arg_1 || !portal_override_mode) {
        if (original_portal_phase && !is_render_shutdown_started) {
            finish_render_shutdown();
            LOW8(value_2) = write_log_line("portal view: off, %u of %u pictures live", int_2cd624, int_2cd620);
        }
        return value_2;
    }
    LOW8(value_2) = portal_override_mode;
    current_draw_portal_view = 0;
    current_draw_portal_view_2 = draw_portal_view;
    if (portal_override_mode >= 3)
        current_draw_portal_view = draw_portal_view;
    portal_view_phase_pointer = (int64)current_draw_portal_view;
    current_original_portal_phase = original_portal_phase;
    if (original_portal_phase && !long_2cd940) {
        value_4 = (*(uint64 *)GAME_EAB70A0);
        if ((uint32)is_valid_pointer((*(uint64 *)GAME_EAB70A0)))
            value_5 = AT(uint64, value_4, 1312);
        else
            value_5 = 0;
        value_6 = (*(uint64 *)0x9200000740);
        if (!(uint32)is_valid_pointer((*(uint64 *)0x9200000740)) || *(uint64 *)value_6 != current_original_portal_phase ||
            (LOW32(value_2) = AT(uint32, value_6, 396), (uint32)value_2 != AT(uint32, current_original_portal_phase, 12))) {
            LOW32(value_2) = is_valid_pointer(value_5);
            if (!(uint32)value_2)
                goto LABEL_25;
            value_2 = game_46B700(432);
            if (!value_2)
                goto LABEL_25;
            value_7 = value_2;
            game_3C371C0(value_2, current_original_portal_phase, 41, current_original_portal_phase + 1952,
                         AT(uint32, current_original_portal_phase, 12), &portals_data_2cb808, &portals_data_2cb80c);
            value_1 = value_7;
            AT(uint32, value_7, 400) = AT(uint32, value_5, 172);
            (*(uint64 *)0x9200000740) = value_7;
            LOW8(value_2) = write_log_line("portal view: a pick of its own at %x, list %d", value_7, AT(uint32, value_7, 396));
            value_6 = (*(uint64 *)0x9200000740);
        }
        long_2cd940 = value_6;
    LABEL_25:
        current_original_portal_phase = original_portal_phase;
    }
    if (current_original_portal_phase || portals_int_2cd638)
        return value_2;
    if (!game_global_pointer) {
        portals_int_2cd638 = 1;
        LOW32(value_9) = 0;
        goto LABEL_38;
    }
    if (*(uint64 *)game_global_pointer != GAME_A5BAFC0 || AT(uint8, game_global_pointer, 1873) ||
        AT(uint8, game_global_pointer, 1875) != 1) {
        portals_int_2cd638 = 1;
        value_9 = *(uint64 *)game_global_pointer;
    LABEL_38:
        LOW8(value_2) = write_log_line("portal view: the second view is not as we know it (%x, table %x)", game_global_pointer, value_9);
        return value_2;
    }
    value_8 = 21722612;
    portal_phase_vtable_copy[0] = 0x57454956415452F0LL;
    portals_long_2d0e48 = GAME_A5BAFC0;
    while (value_8 != 21722640) {
        current_draw_portal_view_2 = *(int64(**)())(value_8 * 8);
        portal_phase_vtable_copy[value_8 - 21722610] = *(uint64 *)(value_8 * 8);
        ++value_8;
    }
    for (i = 0; i != 32; i += 8) {
        value_1 = portals_data_2226e0[2 * i];
        value_10 = portal_phase_vtable_copy[value_1 + 6];
        if (value_10 != *(uint64 *)&portals_data_2226e0[2 * i + 8]) {
            portals_int_2cd638 = 2;
            LOW8(value_2) = write_log_line("portal view: function %d is %x", value_1, value_10);
            return value_2;
        }
        current_draw_portal_view_2 = *(int64(**)())((char *)&portals_data_225d30 + i);
        portal_phase_vtable_copy[value_1 + 6] = (int64)current_draw_portal_view_2;
    }
    if (portals_long_2d0ef0 == 4199120 && portals_long_2d0f08 == 4199120 && portals_long_2d0f10 == 4199120) {
        original_portal_phase = game_global_pointer;
        portals_long_2d0ef0 = (int64)inside_4062;
        portals_long_2d0f08 = (int64)forward_portal_phase_step_a;
        portals_long_2d0f10 = (int64)forward_portal_phase_step_b;
        *(uint64 *)game_global_pointer = &portals_data_2d0e70;
        LOW8(value_2) = write_log_line("portal view: on, phase %x", game_global_pointer);
    } else {
        portals_int_2cd638 = 3;
        LOW8(value_2) =
            write_log_line("portal view: the pick's places are taken", value_1, current_draw_portal_view_2, 32, &portals_data_225d30);
    }
    return value_2;
}

// Finds the outline of a portal on the screen and draws what is seen through it.
// draw_portal_view could not be turned into C (1944 bytes). The ELF has it from exact/menu/portals.s.

// ============================================================================
//  Portal View
// ============================================================================

// Hands camera matrices to a render view and sets its flags.
char setup_portal_view_camera(int64 arg_1, int64 arg_2, int64 arg_3) {
    char result;
    int64 buffer_1[4];

    buffer_1[0] = arg_2;
    game_15EBD40(arg_1, arg_2 != 0, buffer_1, 1);
    game_15EB9D0(arg_1, arg_3, 1, 0);
    result = 1;
    *((uint8 *)0x1222CLL + arg_1) = 1;
    *((uint8 *)0x123B2LL + arg_1) |= 0x40u;
    AT(uint8, arg_1, 74020) = 1;
    return result;
}

// Fills a render viewport from the portal camera position and target data.
char prepare_portal_viewport(int64 arg_1, int64 arg_2, int64 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_4, value_5, value_7, value_8, value_12, i, value_16, value_21, value_22, value_23, value_24;
    int64 value_25, j, value_27;
    char value_6, value_9;
    int value_10, value_26;
    uint8 value_11;
    bool value_13;
    uint16 value_14;
    int16 value_15;
    uint32 value_17, value_18, value_19;
    uint64 value_20;
    uint16 *pointer_1;
    uint128 *pointer_2;
    uint32 *pointer_3;
    uint8 buffer_1[72];

    value_27 = arg_1;
    value_25 = arg_4;
    value_1 = arg_3;
    split_position_into_sector(buffer_1, arg_3 + 12);
    game_1D678A0(arg_2, buffer_1);
    AT(uint8, arg_2, 1813) = 0;
    value_2 = GAME_EBBB870;
    value_3 = AT(uint64, value_1, 32);
    if (!value_3)
        goto LABEL_6;
    value_4 = AT(uint64, value_3, 40);
    value_5 = value_27;
    if (value_4) {
        value_6 = (*(uint64 *)GAME_E7F5192);
        value_2 = GAME_E7F5190;
        if ((*(uint64 *)GAME_E7F5192)) {
            value_7 = (*(uint64 *)GAME_E7F5192) >> 2;
            if (*(uint64 *)(value_27 + 8 * value_7 + 64) != value_4) {
                *(uint64 *)(value_27 + 8 * value_7 + 64) = value_4;
                AT(uint64, value_5, 32) |= 1LL << (value_6 & 3);
                value_8 = (uint32)value_7;
                game_D2E0D0(value_27, value_7, 0);
                *(uint16 *)(value_27 + 2 * value_8 + 25088) = 0;
            LABEL_6:
                value_5 = value_27;
            }
        }
    }
    game_15DE090((*(uint64 *)GAME_EBBB868), value_5, *(uint8 *)value_2, 0);
    value_9 = AT(uint8, arg_2, 1740);
    value_10 = AT(uint32, value_1, 8);
    value_11 = (*(uint64 *)GAME_EB691C6);
    if (AT(uint8, value_5, 74268) != (*(uint64 *)GAME_EB691C6)) {
        AT(uint8, value_5, 74268) = (*(uint64 *)GAME_EB691C6);
        AT(uint64, value_5, 74672) =
            ((uint8)(*((uint8 *)0x1228CLL + value_5) != value_11) << 19) | AT(uint64, value_5, 74672) & 0xFFFFFFFFFFF7FFFFLL;
    }
    value_12 = GAME_EB691C4;
    if ((value_10 & 0x10) == 0)
        value_12 = GAME_E792A52;
    value_13 = value_9 == 0;
    pointer_1 = (uint16 *)(4LL * ((value_10 & 0x10) == 0) + GAME_E792A4C);
    if (!value_13)
        pointer_1 = (uint16 *)value_12;
    value_14 = *pointer_1;
    if (AT(uint16, value_5, 74270) != value_14) {
        AT(uint16, value_5, 74270) = value_14;
        AT(uint64, value_5, 74672) =
            ((uint8)(*(uint16 *)((char *)0x1228ELL + value_5) != value_14) << 20) | AT(uint64, value_5, 74672) & 0xFFFFFFFFFFEFFFFFLL;
    }
    value_15 = short_2d0e20[AT(uint32, value_1, 8) & 0xF];
    if (AT(uint16, value_5, 74280) != value_15) {
        AT(uint16, value_5, 74280) = value_15;
        AT(uint64, value_5, 74672) =
            ((uint8)(AT(uint16, value_5, 74392) != (uint16)value_15) << 21) | AT(uint64, value_5, 74672) & 0xFFFFFFFFFFDFFFFFLL;
    }
    for (i = 18544; i != 18548; ++i)
        *(uint32 *)(value_5 + 4 * i) = AT(uint32, value_1, 24);
    AT(uint64, value_5, 74672) |= 0x4000000uLL;
    if (AT(uint64, value_5, 74192) != (*(uint64 *)GAME_EBBB878)) {
        AT(uint64, value_5, 74192) = (*(uint64 *)GAME_EBBB878);
        *((uint8 *)0x123B2LL + value_5) |= 0x80u;
    }
    LOW8(pointer_2) = AT(uint8, value_5, 74285);
    if ((uint8)pointer_2 != 19) {
        AT(uint8, value_5, 74285) = 19;
        pointer_2 = (uint128 *)(((uint8)(AT(uint8, value_5, 74397) != 19) << 18) | AT(uint64, value_5, 74672) & 0xFFFFFFFFFFFBFFFFLL);
        AT(uint64, value_5, 74672) = pointer_2;
    }
    value_16 = value_27;
    value_17 = 0;
    value_26 = 0;
    for (j = value_1;; value_1 = j) {
        value_18 = AT(uint32, value_1, 4);
        if (value_17 >= value_18)
            break;
        value_19 = value_26 + value_18;
        if (value_19 >= 0x800)
            value_19 = 2048;
        value_20 = (uint32)(4 * AT(uint32, value_16, 74000));
        AT(uint32, value_20, GAME_EBBB880) = 1;
        AT(uint32, value_20, GAME_EBBB8B0) = value_19;
        pointer_3 = (uint32 *)(value_20 + GAME_EBBB8E0);
        AT(uint32, value_16, 74688) = 1;
        pointer_2 = (uint128 *)game_4FC310(value_16, value_19, 24, pointer_3);
        if (!pointer_2)
            break;
        memcpy(pointer_2, (char *)(value_25 + 24LL * value_17), 24 * value_19);
        game_474A50(value_16, value_19, 1, *pointer_3);
        ++portals_int_2cd544;
        portals_int_2cd548 += value_19;
        value_21 = AT(uint64, value_16, 75072);
        if (value_21 != 0 && (*(uint64 *)GAME_E7BEDA4) != 0) {
            value_22 = (*(uint64 *)GAME_E7BED98);
            value_23 = 80LL * (uint32)((value_21 - (*(uint64 *)GAME_E7BED90)) / (uint64)(*(uint64 *)GAME_E7BEDA4));
            value_13 = (*(uint32 *)(value_23 + (*(uint64 *)GAME_E7BED98) + 32))-- == 1;
            if (value_13) {
                value_24 = value_22 + value_23;
                AT(uint64, value_24, 64) = 0;
                **(uint64 **)((char *)0x12180LL + value_16) = value_24;
                *(uint64 *)((char *)0x12180LL + value_16) = value_24 + 56;
                ++AT(uint32, value_16, 74120);
            }
        }
        LOW8(pointer_2) = 0;
        AT(uint16, value_16, 75060) &= 0xF000u;
        value_17 += 2048;
        AT(uint64, value_16, 75072) = 0;
        AT(uint64, value_16, 75112) = 0;
        *(uint32 *)((char *)0x12530LL + value_16) = 0;
        AT(uint64, value_16, 74416) = 0;
        *(uint64 *)((char *)0x123C8LL + value_16) = 0;
        value_26 -= 2048;
    }
    AT(uint64, value_16, 75224) = 0;
    return (char)pointer_2;
}

// Copies the camera matrix and clip values out of a viewport structure.
int64 copy_viewport_camera_matrix(int64 arg_1, int64 arg_2) {
    int64 result;

    for (result = -3; result; ++result) {
        *(uint32 *)(arg_2 + 4 * result + 12) = *(uint32 *)(arg_1 + 4 * result + 204);
        *(uint32 *)(arg_2 + 4 * result + 24) = *(uint32 *)(arg_1 + 4 * result + 220);
        *(uint32 *)(arg_2 + 4 * result + 36) = *(uint32 *)(arg_1 + 4 * result + 236);
        *(uint32 *)(arg_2 + 4 * result + 48) = *(uint32 *)(arg_1 + 4 * result + 252);
    }
    AT(uint32, arg_2, 48) = AT(uint32, arg_1, 128);
    AT(uint32, arg_2, 52) = AT(uint32, arg_1, 148);
    return result;
}

// Projects a portal outline and returns its bounding rectangle on screen.
vec_f4 compute_portal_screen_bounds(uint128 *pointer_1, int64 arg_1, int64 arg_2, int arg_3, double amount_1, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int outline_to_screen, outline_to_screen_2, value_1;
    Vec128 screen_points_bounds, screen_points_bounds_2, screen_points_bounds_3, vector_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 i, value_2, value_3, j, value_4;
    float buffer_1[204];
    uint8 buffer_2[24];
    float buffer_3[3];
    uint64 buffer_4[6];

    outline_to_screen = clip_portal_outline_to_screen(pointer_1, arg_2, buffer_1);
    screen_points_bounds = AS(Vec128, get_screen_points_bounds(buffer_1, outline_to_screen));
    wide_2 = pointer_1[1];
    wide_1 = *pointer_1;
    wide_3 = *(uint128 *)((char *)pointer_1 + 40);
    *(uint128 *)&buffer_2[8] = *(uint128 *)((char *)pointer_1 + 24);
    wide_5 = wide_3;
    wide_4 = wide_1;
    *(uint128 *)buffer_2 = wide_2;
    if (arg_3) {
        for (i = 0; i != 3; ++i) {
            *(float *)&buffer_2[4 * i - 16] =
                (float)(*((float *)pointer_1 + i) - *(float *)(arg_1 + 4 * i)) + *(float *)&buffer_2[4 * i - 16];
            *(float *)&buffer_2[4 * i - 4] =
                (float)(*((float *)pointer_1 + i + 3) - *(float *)(arg_1 + 4 * i + 12)) + *(float *)&buffer_2[4 * i - 4];
            *(float *)&buffer_2[4 * i + 8] =
                (float)(*((float *)pointer_1 + i + 6) - *(float *)(arg_1 + 4 * i + 24)) + *(float *)&buffer_2[4 * i + 8];
            *(float *)&buffer_2[4 * i + 20] =
                (float)(*((float *)pointer_1 + i + 9) - *(float *)(arg_1 + 4 * i + 36)) + *(float *)&buffer_2[4 * i + 20];
        }
        vector_2 = vector_1;
        screen_points_bounds_3 = screen_points_bounds;
        outline_to_screen_2 = clip_portal_outline_to_screen(&wide_4, arg_2, buffer_1);
        value_1 = 0;
        value_2 = 0;
        value_3 = outline_to_screen_2 & (uint32) ~(outline_to_screen_2 >> 31);
        while (value_2 != value_3) {
            get_ray_from_screen_point(&wide_4, buffer_3, buffer_1[3 * value_2], buffer_1[3 * value_2 + 1]);
            vector_1 = (Vec128)0x447A0000u;
            for (j = 0; j != 3; ++j)
                buffer_3[j] = (float)(1000.0 * buffer_3[j]) + *(float *)&buffer_2[4 * j + 20];
            if ((uint32)project_point_to_screen(pointer_1, buffer_3, (float *)buffer_4)) {
                value_4 = 3LL * value_1++;
                *(uint64 *)&buffer_1[value_4] = buffer_4[0];
            }
            ++value_2;
        }
        screen_points_bounds_2 = AS(Vec128, get_screen_points_bounds(buffer_1, value_1));
        screen_points_bounds = screen_points_bounds_3;
        if (value_1)
            return AS(vec_f4,
                      v_blendvps(v_movlhps(screen_points_bounds_3, vector_2), v_movlhps(screen_points_bounds_2, vector_1),
                                 v_cmpltps(v_movlhps(screen_points_bounds_2, vector_2), v_movlhps(screen_points_bounds_3, vector_1))));
    }
    return AS(vec_f4, screen_points_bounds);
}

// Carries a camera matrix from one portal's frame to the other's.
int64 transform_matrix_through_portal(int64 arg_1, int64 arg_2, int64 text, int64 text_2) {
    int64 result;

    transform_vector_between_frames((float *)arg_1, arg_2, text, 1, text_2);
    transform_vector_between_frames((float *)arg_1, arg_2, text + 12, 1, text_2 + 12);
    transform_vector_between_frames((float *)arg_1, arg_2, text + 24, 1, text_2 + 24);
    result = transform_vector_between_frames((float *)arg_1, arg_2, text + 36, 0, text_2 + 36);
    AT(uint64, text_2, 48) = AT(uint64, text, 48);
    return result;
}

// Turns a 3x4 camera matrix into a full 4x4 matrix.
int64 expand_matrix_to_4x4(int64 arg_1, uint32 *pointer_1) {
    int64 result;

    for (result = -3; result; ++result) {
        pointer_1[result + 3] = *(uint32 *)(arg_1 + 4 * result + 12);
        pointer_1[result + 7] = *(uint32 *)(arg_1 + 4 * result + 24);
        pointer_1[result + 11] = *(uint32 *)(arg_1 + 4 * result + 36);
        pointer_1[result + 15] = *(uint32 *)(arg_1 + 4 * result + 48);
    }
    pointer_1[11] = 0;
    pointer_1[7] = 0;
    pointer_1[3] = 0;
    pointer_1[15] = 1065353216;
    return result;
}

// Builds a portal's oval outline, clips it and projects it to screen points.
int64 clip_portal_outline_to_screen(int64 arg_1, int64 arg_2, int64 arg_3) {
    if (AT(uint8, arg_2, 84) && AT(float, arg_2, 48) > 0.0 && AT(float, arg_2, 52) > 0.0)
        get_distance_from_camera_plane((float *)arg_2, (float *)(arg_1 + 36));
    return 0;
}

// Returns how far a point lies in front of a view along its axis.
int64 get_distance_from_camera_plane(float *pointer_1, float *pointer_2) {
    int64 result;
    uint64 value_1;
    float amount_1;

    value_1 = v_subps((Vec128) * (uint64 *)pointer_2, (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    amount_1 = pointer_2[2] - pointer_1[2];
    dot_product_3d((float *)&value_1, pointer_1 + 9);
    return result;
}

// Converts a world point into camera coordinates.
void transform_point_to_view_space(int64 arg_1, float *pointer_1, int64 arg_2) {
    uint64 value_1;
    float amount_1;

    value_1 = v_subps((Vec128) * (uint64 *)pointer_1, (Vec128)AT(uint64, arg_1, 36)).m128_u64[0];
    amount_1 = pointer_1[2] - AT(float, arg_1, 44);
    *(float *)arg_2 = dot_product_3d((float *)&value_1, (float *)arg_1);
    AT(float, arg_2, 4) = dot_product_3d((float *)&value_1, (float *)(arg_1 + 12));
    AT(uint32, arg_2, 8) = AS_UINT32(dot_product_3d((float *)&value_1, (float *)(arg_1 + 24))) ^ 0x80000000;
}

// Returns the clamped bounding box of a list of screen points.
vec_f4 get_screen_points_bounds(int64 arg_1, int arg_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5;
    int64 i;

    vector_1.m128_i32[0] = 1065353216;
    vector_1.m128_i32[1] = 1065353216;
    vector_1.m128_i32[2] = 1065353216;
    vector_1.m128_i32[3] = 1065353216;
    vector_2 = AS(Vec128, 0u);
    for (i = 0; 12LL * (arg_2 & (uint32) ~(arg_2 >> 31)) != i; i += 12) {
        vector_3 = (Vec128)AT(uint64, arg_1, i);
        vector_2 = v_maxps(vector_3, vector_2);
        vector_1 = v_minps(vector_3, vector_1);
    }
    vector_4 = v_addps(v_movlhps(vector_1, vector_2), (Vec128)portals_block_2417e0);
    vector_5.m128_u64[0] = v_cmpltps((Vec128)portals_block_240d50, vector_4).m128_u64[0];
    vector_5.m128_u64[1] = v_cmpltps(vector_4, (Vec128)portals_block_240d50).m128_u64[1];
    return AS(vec_f4, v_blendvps((Vec128)portals_block_240d50, vector_4, vector_5));
}

// Turns a screen position into a view direction.
int64 get_ray_from_screen_point(int64 arg_1, int64 arg_2, float amount_1, float amount_2) {
    int64 result;
    float amount_3, amount_4;

    result = 0;
    amount_3 = (float)((float)(amount_1 * 2.0) + -1.0) / AT(float, arg_1, 48);
    amount_4 = (float)((float)(amount_2 * -2.0) + 1.0) / AT(float, arg_1, 52);
    while (result != 3) {
        *(float *)(arg_2 + 4 * result) =
            (float)((float)(amount_3 * *(float *)(arg_1 + 4 * result)) + (float)(amount_4 * *(float *)(arg_1 + 4 * result + 12))) -
            *(float *)(arg_1 + 4 * result + 24);
        ++result;
    }
    return result;
}

// Projects a world point to screen coordinates if it is in front.
int64 project_point_to_screen(int64 arg_1, int64 arg_2, float *pointer_1) {
    float amount_1, amount_2;
    int64 result;
    float buffer_1[2];

    transform_point_to_view_space(arg_1, (float *)arg_2, buffer_1);
    amount_1 = amount_2;
    result = 0;
    if (amount_2 >= 0.000099999997) {
        *pointer_1 = (float)((float)((float)(0.5 * buffer_1[0]) * AT(float, arg_1, 48)) / amount_2) + 0.5;
        pointer_1[1] = 0.5 - (float)((float)((float)(0.5 * buffer_1[1]) * AT(float, arg_1, 52)) / amount_1);
        return 1;
    }
    return result;
}

// Freezes and hides the stored entity when a state turns on and restores it after.
int64 hide_player_for_portal_view(int64 *model_hash, uint32 arg_1) {
    int64 result;

    result = (uint32)portals_byte_2f21d8;
    if (arg_1 != (uint32)result && !is_player_model_hidden) {
        if (arg_1) {
            portal_hidden_player = *model_hash;
            portals_long_2f21d0 = model_hash[1];
        }
        result = get_entity_from_handle(&portal_hidden_player);
        if (result) {
            result = freeze_ped_without_collision(&portal_hidden_player, arg_1);
            if (!arg_1) {
                call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u, portal_hidden_player, portals_long_2f21d0, 1,
                                           0);
                result = call_native_with_arguments(NATIVE_SET_PED_GRAVITY, 3u, portal_hidden_player, portals_long_2f21d0, 1, 0);
            }
        }
        portals_byte_2f21d8 = arg_1;
    }
    return result;
}

// Returns the camera position and direction from the blended view or the live camera.
int64 get_view_position_and_axes(int64 text, int64 text_2, int64 text_3) {
    int64 result;

    if ((uint8)portal_view_blend_flags) {
        AT(uint32, text, 8) = portals_int_2f205c;
        *(uint64 *)text = portal_view_position;
        AT(uint32, text_2, 8) = portals_int_2f2044;
        *(uint64 *)text_2 = portal_view_forward_axis;
        AT(uint32, text_3, 8) = portals_int_2f2050;
        result = portal_view_right_axis;
        *(uint64 *)text_3 = portal_view_right_axis;
    } else {
        result = get_camera_position_rotation(text, text_2);
        *(uint32 *)text_3 = (*(uint64 *)GAME_DC26990);
        AT(uint32, text_3, 4) = (*(uint64 *)GAME_DC26994);
        AT(uint32, text_3, 8) = (*(uint64 *)GAME_DC26998);
    }
    return result;
}

extern Vec256 ymmword_2F20BC;
extern Vec256 ymmword_2F20DC;
extern Vec256 ymmword_2F2118;
extern Vec256 ymmword_2F2138;

// Turns the player's camera and view to match the exit portal.
int64 pass_player_view_through_portal(uint32 arg_1, int64 text) {
    int64 result;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;
    Vec128 vector_1, vector_2;
    double atan2_approx_2;
    uint32 value_1;
    bool value_2;
    char *text_1;
    char *text_2;
    float buffer_1[11];

    ++portals_int_2f21dc;
    mark_portal_used(4u);
    int_2f21e8 = AT(uint32, text, 8);
    result = *(uint64 *)text;
    long_2f21e0 = *(uint64 *)text;
    if (!is_portal_crossing_enabled) {
        text_1 = (char *)&long_2f1ef8 + 92 * arg_1;
        text_2 = (char *)&long_2f1ef8 + 92 * (arg_1 ^ 1);
        map_frame_through_portals(text_1, text_2, &portal_view_frame, &portal_view_frame);
        transform_vector_between_frames((float *)text_1, text_2, &portal_blend_offset, 0, &portal_blend_offset);
        if ((float)((float)((float)(AT(float, text, 8) - *(float *)&int_2f208c) * (float)(AT(float, text, 8) - *(float *)&int_2f208c)) +
                    (float)((float)((float)(*(float *)text - *(float *)&portal_blend_offset) *
                                    (float)(*(float *)text - *(float *)&portal_blend_offset)) +
                            (float)((float)(AT(float, text, 4) - *((float *)&portal_blend_offset + 1)) *
                                    (float)(AT(float, text, 4) - *((float *)&portal_blend_offset + 1))))) > 1.0) {
            int_2f208c = AT(uint32, text, 8);
            portal_blend_offset = *(uint64 *)text;
        }
        store_offset_in_view_frame((float *)&portal_blend_offset);
        wide_1 = *((uint128 *)text_1 + 1);
        wide_2 = AT(uint128, text_1, 60);
        wide_3 = AT(uint128, text_1, 76);
        wide_4 = *((uint128 *)text_1 + 2);
        wide_5 = *((uint128 *)text_1 + 3);
        *(uint128 *)ymmword_2F20BC.m256_f32 = *(uint128 *)text_1;
        *(uint128 *)&ymmword_2F20BC.m256_f32[4] = wide_1;
        wide_6 = *(uint128 *)text_2;
        wide_7 = *((uint128 *)text_2 + 1);
        *(uint128 *)&ymmword_2F20DC.m256_f32[7] = wide_2;
        data_2f2108 = wide_3;
        *(uint128 *)ymmword_2F20DC.m256_f32 = wide_4;
        *(uint128 *)&ymmword_2F20DC.m256_f32[4] = wide_5;
        wide_9 = *((uint128 *)text_2 + 3);
        wide_8 = *((uint128 *)text_2 + 2);
        wide_10 = AT(uint128, text_2, 76);
        vector_1 = AT(Vec128, text_2, 60);
        *(uint128 *)ymmword_2F2118.m256_f32 = wide_6;
        *(uint128 *)&ymmword_2F2118.m256_f32[4] = wide_7;
        *(uint128 *)ymmword_2F2138.m256_f32 = wide_8;
        *(uint128 *)&ymmword_2F2138.m256_f32[4] = wide_9;
        *(Vec128 *)&ymmword_2F2138.m256_f32[7] = vector_1;
        data_2f2164 = wide_10;
        block_2f20a4 = 0u;
        portal_view_blend_flags = 1;
        get_flat_exit_direction(&portal_view_forward_axis, (float *)&portal_view_right_axis, buffer_1);
        vector_2 = (Vec128)0x3F666666u;
        vector_1.m128_i32[0] = -1083808154;
        vector_1.m128_i32[1] = -1083808154;
        vector_1.m128_i32[2] = -1083808154;
        vector_1.m128_i32[3] = -1083808154;
        result = 0;
        vector_2.m128_i32[0] = minf(0.89999998, *(float *)&portals_int_2f2044);
        *(uint64 *)&atan2_approx_2 =
            v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)(uint32)portals_int_2f2044, (Vec128)0xBF666666)).m128_u64[0];
        while (result != 3 && !text_2[85]) {
            value_1 = 0;
            if (result != 2)
                value_1 = *(uint32 *)&text_2[4 * result + 36] ^ 0x80000000;
            LOW32(buffer_1[result++]) = value_1;
        }
        if (!portals_byte_2f23f4) {
            get_heading_from_direction(buffer_1);
            result = call_native_with_arguments(NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING, 3u, LOW32(atan2_approx_2), 0, 1, 0);
        }
        value_2 = text_1[85] == 0;
        portals_byte_2f23f4 = 0;
        if (!value_2 || text_2[85]) {
            *(float *)&atan2_approx_2 = AS(double, ((Vec128 (*)())atan2_approx)(*(float *)&atan2_approx_2)) * 0.30000001;
            result = game_4FCDC50(0, atan2_approx_2, 0.0);
        }
        is_portal_view_passing = 1;
        portal_view_exit_index = arg_1;
    }
    return result;
}

// Expresses the difference from a stored position in local axes.
int64 store_offset_in_view_frame(float *pointer_1) {
    int64 value_1, result;
    uint64 value_2;
    float amount_1;
    float *current_portal_view_frame;

    value_1 = 0;
    current_portal_view_frame = (float *)&portal_view_frame;
    value_2 = v_subps((Vec128)(uint64)portal_view_position, (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    amount_1 = *(float *)&portals_int_2f205c - pointer_1[2];
    while (value_1 != 3) {
        *((float *)&portal_view_frame + value_1++ + 24) = dot_product_3d((float *)&value_2, current_portal_view_frame);
        current_portal_view_frame += 3;
    }
    long_2f209c = 1065353216;
    return result;
}

// Starts the camera blend after a pass if not already running.
int64 start_portal_view_blend(void) {
    int64 result;

    if (!(uint8)portal_view_blend_flags) {
        result = store_offset_in_view_frame((float *)&portal_blend_offset);
        block_2f20a4 = 0u;
        portal_view_blend_flags = 65537;
    }
    return result;
}

extern Vec256 ymmword_2F2138;
extern Vec256 ymmword_2F2118;

// Saves the current camera state once while blending.
int64 capture_view_for_blend(int128 *pointer_1) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    int64 result;

    if ((uint8)portal_view_blend_flags) {
        if (BYTE2(portal_view_blend_flags)) {
            wide_2 = pointer_1[1];
            wide_1 = *pointer_1;
            wide_4 = pointer_1[3];
            wide_3 = pointer_1[2];
            wide_5 = *(int128 *)((char *)pointer_1 + 76);
            *(uint128 *)&ymmword_2F2138.m256_f32[7] = *(int128 *)((char *)pointer_1 + 60);
            data_2f2164 = wide_5;
            *(uint128 *)ymmword_2F2138.m256_f32 = wide_3;
            *(uint128 *)&ymmword_2F2138.m256_f32[4] = wide_4;
            *(uint128 *)ymmword_2F2118.m256_f32 = wide_1;
            *(uint128 *)&ymmword_2F2118.m256_f32[4] = wide_2;
            result = memmove(&portal_blend_start_view, pointer_1, 0x5Cu);
            LOW32(wide_1) = 981668463;
            DWORD1(wide_1) = 981668463;
            BYTE2(portal_view_blend_flags) = 0;
            *(uint64 *)((char *)&block_2f20a4 + 4) = wide_1;
        }
    }
    return result;
}

// Adds a scaled local offset, using the portal's axes, to a point.
int64 offset_point_by_portal_matrix(int64 arg_1, int64 text, float amount_1, float amount_2, float amount_3, float amount_4) {
    int64 result;
    float portal_scale;

    portal_scale = ((long (*)())get_portal_scale)();
    get_entity_coords_2d(arg_1, (float *)text);
    result = 0;
    AT(uint32, text, 8) = AT(uint32, arg_1, 120);
    while (result != 3) {
        *(float *)(text + 4 * result) =
            (float)((float)(portal_scale * (float)((float)(amount_3 * *(float *)(arg_1 + 4 * result + 96)) +
                                                   (float)((float)(amount_1 * *(float *)(arg_1 + 4 * result + 64)) +
                                                           (float)(amount_2 * *(float *)(arg_1 + 4 * result + 80))))) +
                    (float)(amount_4 * *(float *)(arg_1 + 4 * result + 80))) +
            *(float *)(text + 4 * result);
        ++result;
    }
    return result;
}

// ============================================================================
//  Portal Gun
// ============================================================================

extern Vec256 ymmword_2F2118;
extern Vec256 ymmword_2F220C;
extern Vec256 ymmword_2F1FF4;

// Places the two portals, checks their fit and moves things through them.
int64 update_portal_gun() {
    int32 value_1, value_64, value_66, value_89;
    char current_is_second_portal_open, current_is_first_portal_open, value_5, value_20, value_21, value_24,
        current_is_portal_crossing_enabled, value_29, value_34, current_is_portal_crossing_enabled_2, value_37, value_61, value_75,
        value_77;
    char value_78, value_84, value_96;
    int64 value_2;
    bool value_3, value_4, vehicle_ped_is, value_10, value_11, value_12, value_32, value_62, absolute_float_4, value_97;
    int current_teleport_state, value_16, time_microseconds, value_18, value_19, time_microseconds_2, is_entity_vehicle_2, value_35,
        item_table_index, value_40, value_42, value_45, value_53, ii;
    int value_55, value_69, entity_9, value_76, ground_height, value_90, value_91, value_92, value_93, current_portal_blend_source_index_2,
        value_100, value_101, value_102;
    int64 value_6, result, value_7, value_8, value_9, i, value_13, i8, value_14, value_17, entity, entity_2, i9, value_22;
    int64 i10, i11, dot_product_3d_3, value_25, value_26, k, entity_3, entity_4, entity_5, value_30, value_31, entity_6, value_39,
        explosion;
    int64 value_41, i3, value_46, value_48, game_global_pointer, game_global_pointer_2, game_global_pointer_3, value_52, jj, entity_8,
        value_57, value_58, game_global_pointer_4, value_60;
    int64 i4, value_63, value_65, i1, value_71, value_72, value_74, kk, value_79, value_80, value_82, value_83, mm, value_85;
    int64 value_86, value_88, value_94, value_95, i7, value_98, value_99, i6, value_105, text_8, text_9, text_10, entity_11, value_108;
    int64 value_110;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, current_raycast_hit_position_xy, vector_9,
        vector_10, vector_11, vector_12, vector_13;
    Vec128 vector_14, vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24,
        vector_25, vector_26, vector_27;
    Vec128 vector_28, vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_39, vector_40,
        vector_41;
    float amount_1, amount_2, amount_3, amount_4, amount_5, dot_product_3d_2, dot_product_3d_4, amount_8, amount_9, amount_11, amount_12,
        amount_14, amount_15, amount_16;
    float amount_17, amount_18, amount_19, amount_20, amount_21, nn, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27,
        absolute_float_2, amount_28;
    float amount_29, amount_30, amount_31, amount_32, amount_33, dot_product_3d_5, amount_34, amount_35, absolute_float_3, dot_product_3d_6,
        amount_36, extent_toward_exit_normal, dot_product_3d_7, amount_39;
    float amount_40, amount_41, amount_42, amount_43, amount_45, amount_46, amount_47, dot_product_3d_8, amount_48, box_extent_along_axis,
        amount_49, amount_50, amount_51, amount_52;
    float amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60, amount_61, amount_62, amount_63,
        dot_product_3d_9, amount_64;
    double portal_pulse, amount_6, amount_7, amount_10, amount_13, amount_37, amount_38, amount_44;
    uint32 value_15, value_28, value_33, value_49, value_50, n, value_51, value_56, value_70, weapon_allowed, weapon_allowed_2,
        current_portal_blend_source_index;
    uint64 value_23, value_27, i2, value_36, value_38, model_hash, value_43, m, typed_pool_entry, typed_pool_entry_2, value_54, value_67,
        value_81, value_103;
    uint64 value_104, value_106, value_107;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, model_hash_2,
        wide_27;
    uint8 has_model_loaded_2, value_68, value_73, value_109;
    int8 value_44;
    uint32 value_47, value_59, value_87, entity_10;
    int is_inside_portal_ellipse_2, is_inside_portal_ellipse_3;
    Vec256 vector_37, vector_38;
    int64 *pointer_1;
    int128 *pointer_2;
    uint64 *pointer_3;
    float *pointer_4;
    int32 *pointer_5;
    const char *text;
    char *text_2;
    uint8 *text_3;
    uint64 *pointer_6;
    char *text_1;
    int64 *j;
    int *current_portal_exit_local_position;
    float *pointer_7;
    uint128 *entity_7;
    char *text_4;
    float *pointer_8;
    int128 *pointer_9;
    uint64 *pointer_10;
    uint32 *current_portal_effect_slots;
    float *pointer_11;
    int64 *pointer_12;
    float *pointer_13;
    float *pointer_14;
    char *text_5;
    float *pointer_15;
    float *pointer_16;
    char *text_6;
    float *pointer_17;
    int64 *i5;
    float *pointer_18;
    float *pointer_19;
    float *pointer_20;
    char *text_7;
    float buffer_1[3];
    uint64 buffer_2[2];
    float buffer_3[3];
    uint8 job_entity[76];
    uint128 *game_global_pointer_5;
    uint8 buffer_4[2];

    // Never set in the original either: leftovers of the registers.
    value_7 = 0;
    value_8 = 0;
    vector_41 = (Vec128)(*(uint64 *)GAME_EB9961C);
    value_1 = atomic_exchange(&portal_shot_request_bits, 0);
    current_is_second_portal_open = is_second_portal_open;
    current_is_first_portal_open = is_first_portal_open;
    if (is_portal_gun_armed != (((uint8)is_first_portal_open | (uint8)is_second_portal_open) != 0)) {
        is_portal_gun_armed = is_portal_gun_armed == 0;
        set_flag_bits(1, (uint8)is_portal_gun_armed);
        current_is_first_portal_open = is_first_portal_open;
        current_is_second_portal_open = is_second_portal_open;
    }
    if (is_portal_gun_enabled == 0 && current_is_first_portal_open == 0 && current_is_second_portal_open == 0) {
        hide_player_for_portal_view(0, 0);
        release_portal_frozen_entity();
        set_portal_override_mode(0);
        clear_both_portals();
        LOW8(portal_view_blend_flags) = 0;
        return result;
    }
    LOW8(game_global_pointer_5) = 1;
    if (is_portal_gun_enabled && !integrity_block_frame)
        LOW8(game_global_pointer_5) = (game_blocking_state_flags & 0x7C) != 0;
    value_2 = (*(uint64 *)GAME_D05CEC0) != 0;
    value_4 = __OFSUB__(portals_int_2f2174, value_2);
    value_3 = portals_int_2f2174 - value_2 < 0;
    portals_int_2f2174 = (*(uint64 *)GAME_D05CEC0) != 0;
    value_5 = (uint8)game_global_pointer_5 | ((uint8)((value_1 | (4 * (value_3 ^ value_4))) & 4) >> 2);
    if (value_5 == 1 && (current_is_first_portal_open && *(float *)&portals_int_2f1fbc < 0.0 ||
                         current_is_second_portal_open && *(float *)&portals_int_2f1fc0 < 0.0))
        write_log_line("portals shut: on %d undo %d guard %x asked %x mission %d", is_portal_gun_enabled, integrity_block_frame != 0,
                       game_blocking_state_flags, value_1 | (4 * (value_3 ^ value_4)), value_2);
    if ((uint8)game_global_pointer_5) {
        is_portal_view_passing = 0;
        LOW8(portal_view_blend_flags) = 0;
        portals_byte_2f2028 = 0;
    }
    current_teleport_state = teleport_state;
    if (((uint8)game_global_pointer_5 | ((uint32)teleport_state != 0)) == 1 && *(float *)&portal_invincibility_time_left > 0.0) {
        end_portal_invincibility(&portal_hidden_player);
        current_teleport_state = teleport_state;
    }
    if (((uint8)game_global_pointer_5 | (current_teleport_state != 0)) == 1) {
        hide_player_for_portal_view(0, 0);
        release_portal_frozen_entity();
        portals_byte_2f2190 = 0;
    }
    value_6 = (int64)&amount_61;
    result = get_player_position(&model_hash_2, &amount_61);
    if ((uint32)result) {
        if ((uint8)game_global_pointer_5 || is_portal_view_blocking) {
            vehicle_ped_is = 0;
        } else {
            vehicle_ped_is = 1;
            if ((uint32)get_vehicle_ped_is_in(&model_hash_2) && (uint32)get_vehicle_ped_is_in(&model_hash_2) != 1435859023)
                vehicle_ped_is = (uint32)get_vehicle_ped_is_in(&model_hash_2) == -1569615261;
        }
        is_portal_shot_held = vehicle_ped_is;
        vector_1 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpless((Vec128)0x3DCCCCCDu, vector_41)) & 0x3DCCCCCD);
        vector_39 = v_blendvps(vector_1, v_blendvps(vector_1, vector_41, v_cmpltss(vector_41, (Vec128)0x3DCCCCCDu)),
                               v_cmpltss((Vec128)0, vector_41));
        *(float *)&portals_int_2f1fc4 = vector_39.m128_f32[0] + *(float *)&portals_int_2f1fc4;
        if (value_5) {
            reset_negative_portal_timer(0, &amount_61, value_7);
            reset_negative_portal_timer(1u, &amount_61, value_8);
        }
        if ((uint8)game_global_pointer_5) {
        LABEL_27:
            value_9 = 0;
            pointer_1 = &long_2f1ef8;
            value_109 = (uint8)game_global_pointer_5 ^ 1;
            while (value_9 != 2) {
                if (*((uint8 *)pointer_1 + 84)) {
                    vector_2 = vector_39;
                    vector_2.m128_f32[0] = vector_39.m128_f32[0] + *((float *)pointer_1 + 20);
                    *((uint32 *)pointer_1 + 20) = vector_2.m128_i32[0];
                    if (portals_int_2f21f8 && vector_2.m128_f32[0] > (float)portals_int_2f21f8) {
                        reset_negative_portal_timer(value_9, value_6, value_7);
                        vector_2 = (Vec128) * ((uint32 *)pointer_1 + 20);
                    }
                    amount_1 = *((float *)&long_2f1ef8 + value_9 + 49);
                    if (amount_1 >= 0.0) {
                        vector_2 = (Vec128) * ((uint32 *)&long_2f1ef8 + value_9 + 49);
                        vector_2.m128_f32[0] = amount_1 + vector_39.m128_f32[0];
                        vector_41.m128_f32[0] = amount_1 + vector_39.m128_f32[0];
                        *((float *)&long_2f1ef8 + value_9 + 49) = amount_1 + vector_39.m128_f32[0];
                        *(double *)vector_2.m128_u64 = compute_portal_pulse(AS(vec_f4, vector_2.m128_f32[0]));
                        value_10 = vector_41.m128_f32[0] < 0.18000001;
                        *((uint8 *)pointer_1 + 84) = vector_41.m128_f32[0] < 0.18000001;
                    } else {
                        vector_2.m128_f32[0] = ease_out_with_overshoot(AS(vec_f4, vector_2.m128_f32[0]));
                        value_10 = *((uint8 *)pointer_1 + 84) != 0;
                    }
                    vector_3.m128_i32[0] = vector_2.m128_i32[0];
                    vector_3.m128_i32[1] = vector_2.m128_i32[0];
                    vector_3.m128_i32[2] = vector_2.m128_i32[0];
                    vector_3.m128_i32[3] = vector_2.m128_i32[0];
                    pointer_1[6] = v_mulps(vector_3, (Vec128)(uint64)pointer_1[7]).m128_u64[0];
                    vector_4 = (Vec128)0x3F800000u;
                    vector_4.m128_i32[0] = minf(1.0, vector_2.m128_f32[0]);
                    *((uint32 *)pointer_1 + 16) = v_andnps(v_cmpltss(vector_2, (Vec128)0), vector_4).m128_u32[0];
                    if (vector_2.m128_f32[0] > 0.02 && value_10) {
                        value_6 = (int64)pointer_1;
                        draw_portal(value_9, pointer_1);
                    }
                }
                ++value_9;
                pointer_1 = (int64 *)((char *)pointer_1 + 92);
            }
            if (portals_byte_2f2028) {
                *(uint128 *)&job_entity[60] = *(uint128 *)&ymmword_2F1FF4.m256_f32[7];
                wide_26 = data_2f2020;
                *(Vec256 *)&job_entity[32] = portals_block_2f1ff4;
                *(Vec256 *)job_entity = portals_block_2f1fd4;
                value_11 = (float)(vector_39.m128_f32[0] + *(float *)&portal_toggle_timer) > 0.5;
                value_12 = (float)(vector_39.m128_f32[0] + *(float *)&portal_toggle_timer) == 0.5;
                *(float *)&portal_toggle_timer = vector_39.m128_f32[0] + *(float *)&portal_toggle_timer;
                vector_40.m128_i32[0] = portal_toggle_timer;
                DWORD1(wide_26) = portal_toggle_timer;
                portals_byte_2f2028 = !value_11 && !value_12;
                vector_41.m128_i32[0] = ease_out_with_overshoot(AS(vec_f4, vector_40.m128_f32[0] + vector_40.m128_f32[0]));
                portal_pulse =
                    compute_portal_pulse(AS(vec_f4, (float)((float)(vector_40.m128_f32[0] + -0.31999999) * 0.18000001) / 0.18000001));
                vector_5.m128_f32[0] = *(float *)&portal_pulse * vector_41.m128_f32[0];
                vector_5.m128_f32[1] = *(float *)&portal_pulse * vector_41.m128_f32[0];
                vector_5.m128_f32[2] = *(float *)&portal_pulse * vector_41.m128_f32[0];
                vector_5.m128_f32[3] = *(float *)&portal_pulse * vector_41.m128_f32[0];
                *(uint64 *)&job_entity[48] = v_mulps((Vec128) * (uint64 *)&job_entity[56], vector_5).m128_u64[0];
                if ((float)(*(float *)&portal_pulse * vector_41.m128_f32[0]) > 0.050000001)
                    draw_portal(2u, job_entity);
            }
            if (is_first_portal_open && is_second_portal_open) {
                for (i = 0; i != 3; ++i)
                    *(float *)&job_entity[4 * i] = *((float *)&long_2f1ef8 + i) - *((float *)&long_2f1ef8 + i + 23);
                current_is_portal_crossing_enabled =
                    (float)((float)(*(float *)&job_entity[8] * *(float *)&job_entity[8]) +
                            (float)((float)(*(float *)job_entity * *(float *)job_entity) +
                                    (float)(*(float *)&job_entity[4] * *(float *)&job_entity[4]))) > 32400.0;
                is_portal_crossing_enabled = current_is_portal_crossing_enabled;
                value_27 = 0;
                for (j = &long_2f1ef8; value_27 <= 1 && current_is_portal_crossing_enabled; j = (int64 *)((char *)j + 92)) {
                    value_28 = 300;
                    if (!is_frame_rate_high)
                        value_28 = 150;
                    if (menu_frame_counter - portals_int_2f21fc <= value_28)
                        break;
                    for (k = 0; k != 3; ++k)
                        vector_38.m256_f32[k] = *((float *)j + k) - *(&amount_61 + k);
                    if ((float)((float)(vector_38.m256_f32[2] * vector_38.m256_f32[2]) +
                                (float)((float)(vector_38.m256_f32[0] * vector_38.m256_f32[0]) +
                                        (float)(vector_38.m256_f32[1] * vector_38.m256_f32[1]))) < 400.0) {
                        portals_int_2f21fc = menu_frame_counter;
                        call_native_with_arguments(NATIVE_ADD_PREFETCH_AREA, 3u, *((uint32 *)&long_2f1ef8 + 23 * (value_27 ^ 1)),
                                                   *((uint32 *)&long_2f1ef8 + 23 * (value_27 ^ 1) + 1), 1106247680, 0);
                        current_is_portal_crossing_enabled = is_portal_crossing_enabled;
                    }
                    ++value_27;
                }
            }
            if ((uint8)game_global_pointer_5)
                goto LABEL_155;
            entity_11 = get_entity_from_handle(&model_hash_2);
            LOW32(value_103) = 2;
            if (!portals_byte_2f1fb0 || (uint32)teleport_state)
                goto LABEL_155;
            if (!get_ped_vehicle(&model_hash_2, &text_10) || (entity_3 = get_entity_from_handle(&text_10)) == 0) {
                release_portal_frozen_entity();
                value_110 = 0;
                goto LABEL_154;
            }
            entity_4 = entity_3;
            is_entity_vehicle_2 = is_entity_vehicle(entity_3);
            value_110 = entity_4;
            if (!is_entity_vehicle_2) {
            LABEL_154:
                if (!is_portal_crossing_enabled && portals_int_2f2200) {
                    for (m = 0; m != 3; m = vector_41.m128_u64[0] + 1) {
                        vector_41.m128_u64[0] = m;
                        value_48 = 2 * m;
                        game_global_pointer = read_game_global_pointer(portals_data_2226a0[2 * m]);
                        game_global_pointer_2 = game_global_pointer;
                        if (game_global_pointer)
                            value_49 = AT(uint32, game_global_pointer, 12);
                        else
                            value_49 = 0;
                        pointer_10 = &portals_data_2226a0[value_48];
                        value_50 = *((uint8 *)pointer_10 + 9);
                        value_108 = (int64)pointer_10;
                        vector_40.m128_i32[0] = value_49 / value_50;
                        if (value_49 - 1 <= 0x1FFFE) {
                            ++vector_40.m128_i32[0];
                            for (n = 0; n < vector_40.m128_i32[0]; ++n) {
                                game_global_pointer_3 = game_global_pointer_2;
                                value_51 = (portals_data_2f22b8[vector_41.m128_u64[0]] + 1) % value_49;
                                value_52 = value_108;
                                portals_data_2f22b8[vector_41.m128_u64[0]] = value_51;
                                typed_pool_entry = get_typed_pool_entry(game_global_pointer_2, value_51, AT(uint8, value_52, 8));
                                if (typed_pool_entry) {
                                    typed_pool_entry_2 = typed_pool_entry;
                                    if (typed_pool_entry != value_110 && typed_pool_entry != entity_11 &&
                                        (uint32)is_entity_portal_candidate(typed_pool_entry, 7.0)) {
                                        value_53 = AT(uint32, typed_pool_entry_2, 156);
                                        current_portal_effect_slots = portal_effect_slots;
                                        value_54 = 0;
                                        for (ii = -1; value_54 <= 0x17 && ii != -2; ii = value_55) {
                                            value_55 = value_54;
                                            if (*current_portal_effect_slots | ~ii)
                                                value_55 = ii;
                                            if (*current_portal_effect_slots == value_53)
                                                value_55 = -2;
                                            ++value_54;
                                            ++current_portal_effect_slots;
                                        }
                                        if (ii >= 0)
                                            portal_effect_slots[ii] = value_53;
                                    }
                                }
                                game_global_pointer_2 = game_global_pointer_3;
                            }
                        }
                    }
                    for (jj = 0; jj != 24; ++jj) {
                        value_56 = portal_effect_slots[jj];
                        if (value_56 && (entity_8 = get_entity_by_script_index(value_56)) != 0 &&
                            (value_57 = entity_8, entity_8 != value_110) && (uint32)is_entity_portal_candidate(entity_8, 9.0)) {
                            if (AT(uint8, value_57, 48) != 3 ||
                                (uint32)get_entity_handle_limited(value_57, job_entity, (int *)&value_103) &&
                                    !get_ped_vehicle((int128 *)job_entity, &vector_38))
                                teleport_entity_through_portal(value_57, 0, &value_103, vector_39.m128_f32[0]);
                        } else {
                            portal_effect_slots[jj] = 0;
                        }
                    }
                }
                goto LABEL_155;
            }
            if (is_portal_crossing_enabled) {
                if (teleport_entity_through_portal(entity_4, 1, &value_103, vector_39.m128_f32[0])) {
                LABEL_155:
                    set_portal_override_mode(value_109 & (portals_int_2cb34c != 0 && is_first_portal_open != 0 &&
                                                          is_second_portal_open != 0 && is_portal_crossing_enabled == 0));
                    if ((uint8)game_global_pointer_5)
                        goto LABEL_173;
                    amount_60 = 0.0;
                    value_107 = 0;
                    amount_58 = 0.0;
                    text_8 = 0x3F80000000000000LL;
                    *(uint128 *)vector_38.m256_f32 = model_hash_2;
                    *(uint64 *)&vector_38.m256_f32[4] = 0;
                    memset(job_entity, 0, 32);
                    entity_5 = get_entity_from_handle(&model_hash_2);
                    value_29 = portals_byte_2f1fb0;
                    value_30 = -184;
                    value_31 = 0;
                    while (value_30) {
                        value_32 = value_29 && *((float *)&long_2f1ef8 + value_31 + 49) < 0.0 &&
                                   *(float *)((char *)&long_2f1ef8 + value_30 + 264) >= 0.25;
                        buffer_4[value_31++] = value_32;
                        value_30 += 92;
                    }
                    if (value_29 == 0 || entity_5 == 0 || is_portal_view_blocking | (uint32)teleport_state || is_map_switch_streaming) {
                        hide_player_for_portal_view((int64 *)&model_hash_2, 0);
                        portals_byte_2f2190 = 0;
                        goto LABEL_167;
                    }
                    call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &vector_38, 3u, job_entity);
                    amount_18 = *(float *)&portal_invincibility_time_left;
                    *(uint128 *)vector_37.m256_f32 = *(uint128 *)job_entity;
                    if (*(float *)&portal_invincibility_time_left > 0.0) {
                        *(float *)&portal_invincibility_time_left = *(float *)&portal_invincibility_time_left - vector_39.m128_f32[0];
                        *(float *)&portals_int_2f21f0 = (float)(vector_39.m128_f32[0] * -9.8100004) + *(float *)&portals_int_2f21f0;
                        if ((float)(amount_18 - vector_39.m128_f32[0]) <= 0.0 ||
                            (vector_41.m128_f32[0] = amount_63,
                             (uint32)get_ground_height_at((int64)&wide_27, AS_DOUBLE((uint64)LOW32(amount_61)),
                                                          AS_DOUBLE((uint64)LOW32(amount_62)), amount_63 + 0.2)) &&
                                (float)((float)(vector_41.m128_f32[0] + -1.0) - *(float *)&wide_27) < 0.15000001) {
                            end_portal_invincibility(&model_hash_2);
                        } else if (vector_37.m256_f32[2] > (float)(*(float *)&portals_int_2f21f0 + 1.0)) {
                            set_entity_velocity_14ed36(&model_hash_2, *(float *)&portal_exit_velocity_x, *(float *)&portal_exit_velocity_y,
                                                       *(float *)&portals_int_2f21f0);
                        }
                    }
                    get_view_position_and_axes(buffer_1, buffer_2, &value_103);
                    text_8 = AT(uint64, entity_5, 80);
                    amount_58 = 0.0;
                    *(float *)&value_66 = sqrtf((float)(*(float *)buffer_2 * *(float *)buffer_2) +
                                                AS_FLOAT(v_mulps((Vec128)*buffer_2, (Vec128)*buffer_2).m128_i32[1]));
                    if (*(float *)&value_66 > 0.050000001) {
                        *(float *)&value_67 = (float)((uint8)left_stick_x - 128) / 127.0;
                        vector_21.m128_f32[0] = (float)(128 - (uint8)left_stick_y) / 127.0;
                        vector_21.m128_f32[1] = vector_21.m128_f32[0];
                        vector_21.m128_f32[2] = vector_21.m128_f32[0];
                        vector_21.m128_f32[3] = vector_21.m128_f32[0];
                        *((float *)&value_67 + 1) = -*(float *)&value_67;
                        vector_22.m128_i32[0] = value_66;
                        vector_22.m128_i32[1] = value_66;
                        vector_22.m128_i32[2] = value_66;
                        vector_22.m128_i32[3] = value_66;
                        value_107 =
                            v_divps(v_fmadd213ps(vector_21, (Vec128)buffer_2[0],
                                                 v_mulps(v_shufps((Vec128)buffer_2[0], (Vec128)buffer_2[0], 225), (Vec128)value_67)),
                                    vector_22)
                                .m128_u64[0];
                    }
                    value_68 = portals_byte_2f2190;
                    if (is_portal_teleport_forced == 0 && portals_byte_2f2190 == 0)
                        buffer_4[1] = 0;
                    portals_int_2f21bc = 1057803469;
                    value_69 = 0;
                    if (are_both_portals_placed())
                        value_69 = 1056964608;
                    portals_int_2f21c0 = value_69;
                    if ((uint8)portal_view_blend_flags) {
                        if (!BYTE2(portal_view_blend_flags)) {
                            value_70 = 0;
                            if (*((float *)&block_2f20a4 + 2) > 0.0 && *((float *)&block_2f20a4 + 1) <= 0.0) {
                                to_portal_local_coordinates(ymmword_2F2118.m256_f32, &amount_61, (float *)&wide_27);
                                if (byte_2f216d || (value_70 = 1076258406, *((float *)&wide_27 + 2) >= 2.5999999)) {
                                    get_flat_exit_direction(&portal_view_forward_axis, (float *)&portal_view_right_axis, &text_10);
                                    get_heading_from_direction((float *)&text_10);
                                    call_native_with_arguments(NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING, 3u, value_70, 0, 1, 0);
                                    portal_view_roll_amount = 0;
                                    vector_23.m128_i32[0] = 981668463;
                                    vector_23.m128_i32[1] = 981668463;
                                    vector_23.m128_i32[2] = 981668463;
                                    vector_23.m128_i32[3] = 981668463;
                                    value_68 = portals_byte_2f2190;
                                    DWORD1(block_2f20a4) = v_blendvps(vector_23, (Vec128)DWORD1(block_2f20a4),
                                                                      v_cmpltss((Vec128)0, (Vec128)DWORD1(block_2f20a4)))
                                                               .m128_u32[0];
                                }
                            }
                        }
                    }
                    if (value_68) {
                        value_71 = (uint32)value_68 - 1;
                        if (buffer_4[value_71] && buffer_4[(uint32)value_71 ^ 1LL]) {
                            vector_41.m128_u64[0] = (uint32)value_71 ^ 1LL;
                            value_72 = -3;
                            amount_27 = vector_39.m128_f32[0];
                            while (value_72) {
                                *((float *)&portal_view_spring_state + value_72 + 10) =
                                    (float)(amount_27 * *((float *)&portal_view_spring_state + value_72 + 13)) +
                                    *((float *)&portal_view_spring_state + value_72 + 10);
                                ++value_72;
                            }
                            if (portals_byte_2f2192)
                                *(float *)&portal_fall_speed = (float)(vector_39.m128_f32[0] * -9.8100004) + *(float *)&portal_fall_speed;
                            pointer_14 = (float *)&long_2f1ef8 + 23 * value_71;
                            to_portal_local_coordinates(pointer_14, (float *)&portal_exit_local_position, (float *)&text_10);
                            amount_30 = *((float *)&text_10 + 1);
                            amount_31 = *(float *)&text_10;
                            amount_32 = sqrtf((float)((float)(amount_31 / pointer_14[14]) * (float)(amount_31 / pointer_14[14])) +
                                              (float)((float)(amount_30 / pointer_14[15]) * (float)(amount_30 / pointer_14[15])));
                            if (amount_32 > 0.94999999) {
                                for (kk = 0; kk != 3; ++kk)
                                    *((float *)&portal_view_spring_state + kk + 7) =
                                        (float)((float)-(float)(1.0 - (float)(0.94999999 / amount_32)) *
                                                (float)((float)(amount_31 * pointer_14[kk + 3]) +
                                                        (float)(amount_30 * pointer_14[kk + 6]))) +
                                        *((float *)&portal_view_spring_state + kk + 7);
                            }
                            value_77 = *((uint8 *)pointer_14 + 85);
                            amount_33 = 0.0;
                            if (!value_77 && !*((uint8 *)&long_2f1ef8 + 92 * vector_41.m128_u64[0] + 85))
                                amount_33 = *(float *)&portals_int_2f21c0;
                            value_78 = portals_byte_2f2191;
                            vector_40.m128_f32[0] = amount_33;
                            if (portals_byte_2f2191 || amount_33 < dot_product_3d_9) {
                                entity_9 = 3;
                            } else {
                                LOW8(value_110) = value_77 != 0;
                                value_79 = 0;
                                text_5 = (char *)&long_2f1ef8 + 92 * vector_41.m128_u64[0];
                                entity_11 = 92 * vector_41.m128_u64[0];
                                transform_vector_between_frames((float *)&long_2f1ef8 + 23 * value_71, text_5, &portal_exit_local_position,
                                                                0, &portal_exit_local_position);
                                value_108 = (int64)text_5;
                                transform_vector_between_frames((float *)&long_2f1ef8 + 23 * value_71, text_5, &portal_exit_velocity_x, 1,
                                                                &portal_exit_velocity_x);
                                portals_byte_2f2193 = value_71;
                                portals_byte_2f2190 = vector_41.m128_i8[0] + 1;
                                portals_byte_2f2191 = 1;
                                pointer_15 = (float *)((char *)&long_2f1ef8 + entity_11 + 36);
                                value_80 = *((uint8 *)&long_2f1ef8 + entity_11 + 85);
                                value_81 = 12 * vector_41.m128_u64[0];
                                portals_byte_2f2192 |= value_110 | (value_80 != 0);
                                *((uint8 *)&portal_view_spring_state + value_81) = value_80;
                                *(uint64 *)((char *)&portal_view_spring_state + value_81 + 1) = 0;
                                *(uint32 *)((char *)&portal_view_spring_state + value_81 + 8) = 0;
                                dot_product_3d_5 = dot_product_3d((float *)&portal_exit_velocity_x, pointer_15);
                                while (value_79 != 3) {
                                    amount_34 = portals_data_27b988[value_80];
                                    if (amount_34 <= dot_product_3d_5)
                                        break;
                                    *((float *)&portal_view_spring_state + value_79 + 10) =
                                        (float)((float)(amount_34 - dot_product_3d_5) * pointer_15[value_79]) +
                                        *((float *)&portal_view_spring_state + value_79 + 10);
                                    ++value_79;
                                }
                                value_83 = value_108;
                                transform_vector_between_frames(pointer_14, value_108, &text_8, 1, &wide_27);
                                transform_vector_between_frames(pointer_14, value_83, &portals_data_27b994, 1, &text_9);
                                get_flat_exit_direction(&wide_27, (float *)&text_9, portal_exit_flat_direction);
                                to_portal_local_coordinates((float *)value_83, (float *)&portal_exit_local_position, (float *)&text_10);
                                if ((uint8)value_80 == 1) {
                                    LOW32(value_110) = dot_product_3d(portal_exit_flat_direction, (float *)(value_83 + 12));
                                    LOW32(entity_11) = dot_product_3d(portal_exit_flat_direction, (float *)(value_83 + 24));
                                    LOW32(wide_23) = AT(uint32, value_83, 56);
                                    vector_36.m128_i32[0] = absolute_float_16da5d(*(float *)&value_110);
                                    LOW32(value_108) = AT(uint32, value_83, 60);
                                    absolute_float_3 = absolute_float_16da5d(*(float *)&entity_11);
                                    vector_29 = (Vec128)0xC19CF5C3;
                                    vector_30 = (Vec128)0x49742400u;
                                    vector_29.m128_f32[0] =
                                        (float)(*(float *)&portal_fall_speed * *(float *)&portal_fall_speed) + -19.620001;
                                    vector_30.m128_i32[0] = sqrtf(minf(1000000.0, vector_29.m128_f32[0]));
                                    *(float *)&value_108 =
                                        (float)((float)((float)((float)((float)(vector_36.m128_f32[0] * *(float *)&wide_23) +
                                                                        (float)(absolute_float_3 * *(float *)&value_108)) -
                                                                (float)(*(float *)&value_110 * *(float *)&text_10)) -
                                                        (float)(*(float *)&entity_11 * *((float *)&text_10 + 1))) +
                                                0.5) /
                                        (float)((float)(*(float *)&portal_fall_speed +
                                                        v_andnps(v_cmpltss(vector_29, (Vec128)0), vector_30).m128_f32[0]) /
                                                9.8100004);
                                    dot_product_3d_6 = dot_product_3d((float *)&portal_exit_velocity_x, portal_exit_flat_direction);
                                    amount_36 = *(float *)&value_108 - dot_product_3d_6;
                                    if ((float)(*(float *)&value_108 - dot_product_3d_6) > 0.0) {
                                        for (mm = 0; mm != 2; ++mm)
                                            *((float *)&portal_view_spring_state + mm + 10) =
                                                (float)(amount_36 * *((float *)&portal_view_spring_state + mm + 13)) +
                                                *((float *)&portal_view_spring_state + mm + 10);
                                    }
                                }
                                entity_9 = 7;
                                value_78 = portals_byte_2f2191;
                                LOW32(value_71) = vector_41.m128_i32[0];
                            }
                            if ((uint8)value_78 < 3u ||
                                (vector_41.m128_f32[0] = dot_product_3d_9,
                                 extent_toward_exit_normal = get_extent_toward_exit_normal(
                                     &portals_data_27b97c, (char *)&long_2f1ef8 + 92 * (uint32)value_71 + 36, AS(vec_f4, -1.0)),
                                 vector_41.m128_f32[0] < (float)(extent_toward_exit_normal + 0.039999999)) &&
                                    (float)(-0.30000001 - vector_40.m128_f32[0]) <= vector_41.m128_f32[0]) {
                                portals_byte_2f2191 = ((uint8)(value_78 - 1) < 0xC7u) + value_78;
                            LABEL_418:
                                value_73 = portals_byte_2f2193;
                                if ((entity_9 & 4) == 0)
                                    goto LABEL_419;
                                vector_41.m128_u64[0] = (uint8)portals_byte_2f2193;
                                LOW32(wide_27) = -915135488;
                                pointer_17 = (float *)&long_2f1ef8 + 23 * ((uint8)portals_byte_2f2193 ^ 1LL);
                                vector_40.m128_i32[0] = dot_product_3d((float *)&portal_exit_velocity_x, pointer_17 + 9);
                                *(uint64 *)&amount_37 = *((uint32 *)pointer_17 + 9);
                                *(uint64 *)&amount_38 = *((uint32 *)pointer_17 + 10);
                                *(float *)&amount_37 = (float)(0.89999998 * *(float *)&amount_37) + *(float *)&portal_exit_local_position;
                                *(float *)&amount_38 = (float)(0.89999998 * *(float *)&amount_38) + *(float *)&portals_int_2f2198;
                                ground_height =
                                    get_ground_height_at(&wide_27, amount_37, amount_38, *(float *)&portals_int_2f219c + 0.40000001);
                                amount_39 = vector_40.m128_f32[0];
                                if (ground_height != 2)
                                    goto LABEL_434;
                                amount_40 = *(float *)&portals_int_2f219c;
                                if ((float)(*(float *)&wide_27 + 1.0) > *(float *)&portals_int_2f219c && !*((uint8 *)pointer_17 + 85)) {
                                    amount_40 = *(float *)&wide_27 + 1.0;
                                    *(float *)&portals_int_2f219c = *(float *)&wide_27 + 1.0;
                                }
                                amount_41 = (float)(amount_40 + -1.0) - *(float *)&wide_27;
                                if (amount_41 > 0.44999999) {
                                LABEL_434:
                                    amount_41 = 1.5;
                                    value_88 = 0;
                                    portals_byte_2f2192 = 1;
                                    portal_invincibility_time_left = 1086324736;
                                    amount_42 = 1.5 - vector_40.m128_f32[0];
                                    while (value_88 != 3 && !*((uint8 *)pointer_17 + 85) && amount_39 < 1.5) {
                                        *((float *)&portal_view_spring_state + value_88 + 10) =
                                            (float)(amount_42 * pointer_17[value_88 + 9]) +
                                            *((float *)&portal_view_spring_state + value_88 + 10);
                                        ++value_88;
                                    }
                                }
                                LOW8(amount_64) = value_73;
                                LOW32(entity_11) = entity_9;
                                get_heading_from_direction(portal_exit_flat_direction);
                                call_native_int(NATIVE_SET_ENTITY_HEADING, &model_hash_2, 3, LOW32(amount_41), 0, 0);
                                get_heading_from_direction(portal_exit_flat_direction);
                                call_native_int(NATIVE_SET_PED_DESIRED_HEADING, &model_hash_2, 3, LOW32(amount_41), 0, 0);
                                value_89 = vector_41.m128_i32[0];
                                pass_player_view_through_portal(vector_41.m128_u32[0], &portal_exit_local_position);
                                LOW32(wide_23) = portals_int_2f21dc;
                                value_90 = (int)(float)(100.0 * amount_62);
                                value_91 = (int)(float)(100.0 * amount_63);
                                vector_36.m128_i32[0] = (int)(float)(100.0 * amount_61);
                                vector_40.m128_u64[0] = (uint32)(int)(float)(100.0 * *(float *)&portal_exit_local_position);
                                value_108 = (uint32)(int)(float)(100.0 * *(float *)&portals_int_2f2198);
                                amount_43 = 100.0 * *(float *)&portal_fall_speed;
                                value_110 = (uint32)(int)(float)(100.0 * *(float *)&portals_int_2f219c);
                                value_105 = (uint32)(int)(float)(100.0 * *(float *)&portal_exit_velocity_x);
                                value_92 = (int)(float)(100.0 * *(float *)&portal_exit_velocity_y);
                                value_93 = (int)(float)(100.0 * *(float *)&portal_fall_speed);
                                get_heading_from_direction(portal_exit_flat_direction);
                                write_log_line("portal: %d in at %d, %d %d %d cm; stands at %d %d %d cm with %d %d %d cm/s, faces %d",
                                               (uint32)wide_23, value_89, vector_36.m128_i32[0], value_90, value_91, vector_40.m128_i32[0],
                                               value_108, value_110, value_105, value_92, value_93, (int)(float)(amount_43 * 57.299999));
                                if (!is_portal_crossing_enabled) {
                                    entity_9 = entity_11;
                                    value_73 = LOW8(amount_64);
                                    value_84 = 1;
                                    goto LABEL_420;
                                }
                                hide_player_for_portal_view((int64 *)&model_hash_2, 0);
                                portals_byte_2f2190 = 0;
                                vector_41.m128_i32[0] = portal_exit_local_position;
                                vector_39.m128_i32[0] = portals_int_2f2198;
                                *(uint64 *)&amount_44 = (uint32)portals_int_2f219c;
                                vector_40.m128_i32[0] = portals_int_2f219c;
                                get_heading_from_direction(portal_exit_flat_direction);
                                teleport_player_to_coords(AS_DOUBLE((uint64)vector_41.m128_u32[0]),
                                                          AS_DOUBLE((uint64)vector_39.m128_u32[0]),
                                                          AS_DOUBLE((uint64)vector_40.m128_u32[0]), amount_44);
                                goto LABEL_167;
                            }
                            portals_byte_2f2190 = 0;
                            portals_int_2f21b8 = 0;
                            value_102 = 9;
                        } else {
                            portals_byte_2f2190 = 0;
                            value_102 = 8;
                        }
                        entity_9 = value_102;
                        goto LABEL_346;
                    }
                    wide_19 = 0xC0C00000;
                    value_74 = 0;
                    pointer_11 = (float *)&portals_data_2f2180;
                    pointer_12 = &long_2f1ef8;
                    entity_9 = 0;
                    vector_24 = vector_39;
                    vector_24.m128_f32[0] = vector_39.m128_f32[0] * 6.0;
                    *(float *)&wide_19 = (float)(vector_39.m128_f32[0] * -6.0) + *(float *)&portals_int_2f21b8;
                    vector_25 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_24, (Vec128)(uint32)portals_int_2f21b8)) & wide_19);
                    portals_int_2f21b8 = vector_25.m128_i32[0];
                    vector_36 = vector_25;
                    amount_53 = vector_39.m128_f32[0] * 0.34999999;
                    vector_24.m128_i32[0] = 0x80000000;
                    vector_24.m128_i32[1] = 0x80000000;
                    vector_24.m128_i32[2] = 0x80000000;
                    vector_24.m128_i32[3] = 0x80000000;
                    amount_54 = *(float *)&portals_int_2f21bc;
                    vector_35 = vector_24;
                    while (1) {
                        if (value_74 == 2)
                            goto LABEL_418;
                        if (buffer_4[value_74]) {
                            LOW32(entity_11) = entity_9;
                            pointer_13 = (float *)pointer_12 + 9;
                            vector_25.m128_f32[0] = dot_product_3d(vector_37.m256_f32, (float *)pointer_12 + 9);
                            vector_41 = vector_25;
                            to_portal_local_coordinates((float *)pointer_12, &amount_61, (float *)&text_10);
                            amount_64 = dot_product_3d_9;
                            absolute_float_2 = absolute_float_16da5d(dot_product_3d_9);
                            value_110 = value_74;
                            if (absolute_float_2 < 2.0 && AS_FLOAT(vector_41.m128_i32[0] ^ vector_35.m128_i32[0]) > vector_36.m128_f32[0]) {
                                portals_int_2f21b8 = vector_41.m128_i32[0] ^ vector_35.m128_i32[0];
                                vector_36 = (Vec128)(*(uint128 *)&vector_41 ^ *(uint128 *)&vector_35);
                            }
                            wide_23 = *(uint128 *)&vector_41 ^ *(uint128 *)&vector_35;
                            LOW32(value_105) = dot_product_3d((float *)&value_107, (float *)pointer_12 + 9);
                            LOW32(value_108) =
                                get_extent_toward_exit_normal(&portals_data_27b97c, (char *)pointer_12 + 36, AS(vec_f4, -1.0));
                            to_portal_local_coordinates((float *)pointer_12, &amount_61, (float *)&wide_27);
                            value_75 = *((uint8 *)pointer_12 + 85);
                            vector_40 = (Vec128)DWORD2(wide_27);
                            if (value_75) {
                                is_inside_portal_ellipse_2 = is_inside_portal_ellipse(pointer_12, (float *)&wide_27, 0.85000002);
                                vector_26 = vector_40;
                                if (!is_inside_portal_ellipse_2 || (float)(*(float *)&value_108 + 1.5) <= vector_40.m128_f32[0] ||
                                    vector_40.m128_f32[0] <= -0.5)
                                    goto LABEL_368;
                            } else {
                                is_inside_portal_ellipse_3 = is_inside_portal_ellipse(pointer_12, (float *)&wide_27, 0.94999999);
                                vector_26 = vector_40;
                                if (!is_inside_portal_ellipse_3 || vector_40.m128_f32[0] >= 1.3 || vector_40.m128_f32[0] <= -0.60000002) {
                                LABEL_368:
                                    value_74 = value_110;
                                    value_76 = 0;
                                    vector_25 = v_unpcklps((Vec128)0, vector_26);
                                    *(uint64 *)(pointer_11 - 1) = vector_25.m128_u64[0];
                                    *((uint8 *)pointer_11 - 8) = 0;
                                LABEL_369:
                                    entity_9 = value_76 | entity_11;
                                    goto LABEL_370;
                                }
                            }
                            vector_25 = vector_26;
                            vector_25.m128_f32[0] = absolute_float_16da5d(vector_26.m128_f32[0] - *pointer_11);
                            amount_28 = 0.0;
                            if (amount_53 > vector_25.m128_f32[0]) {
                                vector_25 = vector_39;
                                amount_28 = vector_39.m128_f32[0] + *(pointer_11 - 1);
                            }
                            amount_29 = vector_40.m128_f32[0];
                            vector_27 = vector_40;
                            wide_20 = wide_23;
                            vector_28 = (Vec128)(uint32)value_108;
                            *(pointer_11 - 1) = amount_28;
                            value_74 = value_110;
                            *pointer_11 = vector_27.m128_f32[0];
                            if (*((uint8 *)pointer_11 - 8)) {
                                if (value_75) {
                                    vector_25 = vector_28;
                                    value_76 = 1;
                                    if (amount_29 <= (float)(vector_28.m128_f32[0] + 0.69999999))
                                        goto LABEL_369;
                                    vector_25.m128_i32[1] = 0;
                                    vector_25.m128_u64[1] = 0;
                                    if (vector_41.m128_f32[0] >= 0.0)
                                        goto LABEL_369;
                                } else {
                                    value_76 = 1;
                                    if (amount_29 <= 0.89999998)
                                        goto LABEL_369;
                                }
                                *((uint8 *)pointer_11 - 8) = 0;
                            }
                            wide_21 = wide_20;
                            *(float *)&wide_21 = *(float *)&wide_20 * vector_39.m128_f32[0];
                            vector_25 = (Vec128)(*(uint128 *)&PUT_DOWN(v_cmpltss(vector_41, (Vec128)0)) & wide_21);
                            if (value_75) {
                                value_76 = 0;
                                if ((float)(vector_25.m128_f32[0] + (float)(vector_28.m128_f32[0] + 0.079999998)) > amount_29) {
                                    vector_25 = (Vec128)0x3F000000u;
                                    if (vector_41.m128_f32[0] < 0.5) {
                                        absolute_float_4 = 1;
                                        portals_byte_2f2190 = value_74 + 1;
                                        portals_byte_2f2191 = 0;
                                        goto LABEL_450;
                                    }
                                }
                                goto LABEL_369;
                            }
                            if ((float)(vector_25.m128_f32[0] + 0.14) > amount_29 && vector_41.m128_f32[0] < -0.1 ||
                                *(float *)&value_105 < -0.40000001 && amount_29 < 0.75 && amount_28 > 0.1 ||
                                (vector_25 = (Vec128)0xBF000000, vector_41.m128_f32[0] < -0.5) &&
                                    (vector_25 = vector_39,
                                     (float)((float)(*(float *)&wide_20 * vector_39.m128_f32[0]) + amount_54) > amount_64) &&
                                    (vector_25 = (Vec128)0x3F666666u,
                                     is_inside_portal_ellipse(pointer_12, (float *)&text_10, 0.89999998)) &&
                                    (vector_25 = (Vec128)0xBE99999A, *(float *)&value_105 < -0.30000001)) {
                                portals_byte_2f2190 = value_74 + 1;
                                portals_byte_2f2191 = 0;
                                absolute_float_4 = absolute_float_16da5d(vector_37.m256_f32[2]) > 1.0;
                            LABEL_450:
                                vector_32 = (Vec128)0x42700000u;
                                vector_33.m128_i32[0] = 1067030938;
                                vector_33.m128_i32[1] = 1067030938;
                                vector_33.m128_i32[2] = 1067030938;
                                vector_33.m128_i32[3] = 1067030938;
                                value_95 = 0;
                                portals_byte_2f2192 = absolute_float_4;
                                vector_32.m128_i32[0] = minf(60.0, vector_36.m128_f32[0]);
                                LOW32(amount_45) =
                                    AS_UINT32(v_blendvps(vector_32, vector_33, v_cmpltss(vector_36, (Vec128)0x3F99999Au)).m128_f32[0] +
                                              vector_41.m128_f32[0]) ^
                                    vector_35.m128_i32[0];
                                while (value_95 != 3) {
                                    amount_46 = *pointer_13++;
                                    amount_47 = (float)(amount_45 * amount_46) + vector_37.m256_f32[value_95];
                                    *((float *)&portal_view_spring_state + value_95 + 7) = *(&amount_61 + value_95);
                                    *((float *)&portal_view_spring_state + value_95++ + 10) = amount_47;
                                }
                                entity_9 = 3;
                                if (!absolute_float_4)
                                    portal_fall_speed = 0;
                            LABEL_346:
                                value_73 = portals_byte_2f2193;
                            LABEL_419:
                                value_84 = 0;
                            LABEL_420:
                                if ((entity_9 & 2) != 0) {
                                    if (!((portals_byte_2f2191 != 0) | (uint8)value_84) && (portals_byte_2f23f4 & 1) == 0) {
                                        value_85 = (uint8)portals_byte_2f2190 - 1LL;
                                        pointer_16 = (float *)&long_2f1ef8 + 23 * value_85;
                                        to_portal_local_coordinates(pointer_16, (float *)&portal_exit_local_position, buffer_3);
                                        if ((portals_int_2c9048 & 1) != 0 && !*((uint8 *)pointer_16 + 85)) {
                                            text_6 = (char *)&long_2f1ef8 + 92 * (int)(value_85 ^ 1);
                                            if (!((uint8)text_6[85] | (uint8)is_portal_crossing_enabled)) {
                                                vector_41.m128_f32[0] = buffer_3[2];
                                                dot_product_3d_7 = dot_product_3d((float *)&portal_exit_velocity_x, pointer_16 + 9);
                                                if (*(float *)&portals_int_2f21c0 >=
                                                    (float)((float)((float)(dot_product_3d_7 * vector_39.m128_f32[0]) * 1.1) +
                                                            vector_41.m128_f32[0])) {
                                                    value_86 = AT(uint64, text_6, 36);
                                                    LOW8(amount_64) = value_73;
                                                    LOW32(entity_11) = entity_9;
                                                    value_106 = value_86 ^ 0x8000000080000000LL;
                                                    amount_57 = 0.0;
                                                    transform_vector_between_frames(pointer_16, text_6, &portal_view_forward_axis, 1,
                                                                                    &wide_27);
                                                    transform_vector_between_frames(pointer_16, text_6, &portal_view_right_axis, 1,
                                                                                    &text_10);
                                                    get_flat_exit_direction(&wide_27, (float *)&text_10, &text_9);
                                                    get_heading_from_direction((float *)&text_9);
                                                    vector_41.m128_i32[0] = value_86 ^ 0x80000000;
                                                    get_heading_from_direction((float *)&value_106);
                                                    vector_31 = (Vec128)vector_41.m128_u32[0];
                                                    vector_31.m128_f32[0] = vector_41.m128_f32[0] - AS_FLOAT(value_86 ^ 0x80000000);
                                                    vector_41 = vector_31;
                                                    call_native_with_arguments(NATIVE_CAM_SET_GAMEPLAY_WORLD_HEADING, 3u,
                                                                               (uint32)value_86 ^ 0x80000000, 0, 1, 0);
                                                    if (vector_41.m128_f32[0] <= 3.1415927) {
                                                        vector_34 = vector_41;
                                                        vector_34.m128_f32[0] = vector_41.m128_f32[0] + 6.2831855;
                                                        value_87 =
                                                            v_blendvps(vector_41, vector_34, v_cmpltss(vector_41, (Vec128)0xC0490FDB))
                                                                .m128_u32[0];
                                                    } else {
                                                        *(float *)&value_87 = vector_41.m128_f32[0] + -6.2831855;
                                                    }
                                                    portal_view_roll_amount = value_87;
                                                    portals_byte_2f23f4 = 1;
                                                    entity_9 = entity_11;
                                                    value_73 = LOW8(amount_64);
                                                }
                                            }
                                        }
                                    }
                                    start_portal_view_blend();
                                    hide_player_for_portal_view((int64 *)&model_hash_2, 1u);
                                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &model_hash_2, 8,
                                                              (int64 *)&portal_exit_local_position, 1, 0);
                                }
                                if ((entity_9 & 8) != 0) {
                                    hide_player_for_portal_view((int64 *)&model_hash_2, 0);
                                    capture_view_for_blend((int128 *)((char *)&long_2f1ef8 + 92 * value_73));
                                    if (*(float *)&portal_invincibility_time_left > 0.0) {
                                        portals_int_2f21f0 = portal_fall_speed;
                                        if (!is_player_control_blocked) {
                                            set_player_invincible(&model_hash_2, 1u);
                                            is_portal_invincibility_on = 1;
                                        }
                                    }
                                }
                                if ((entity_9 & 0xA) != 0) {
                                    set_entity_velocity_14ed36(&model_hash_2, *(float *)&portal_exit_velocity_x,
                                                               *(float *)&portal_exit_velocity_y, *(float *)&portal_fall_speed);
                                    goto LABEL_502;
                                }
                                if (entity_9)
                                LABEL_502:
                                    call_native_int(NATIVE_SET_PED_CAPSULE, &model_hash_2, 4, 1036831949, 0, 0);
                            LABEL_167:
                                if (portals_int_2f2200) {
                                    if (portals_byte_2f1fb0) {
                                        if (!is_portal_crossing_enabled && !is_portal_shot_held &&
                                            menu_frame_counter - portals_int_2f23fc >= 3 * (uint32)(is_frame_rate_high != 0) + 3) {
                                            value_33 = 0;
                                            if ((call_native_int(NATIVE_IS_PED_SHOOTING, &model_hash_2, 2, 0, 0, 0) & 1) != 0) {
                                                get_view_position_and_axes(&vector_37, &wide_27, &text_10);
                                                vector_20.m128_i32[0] = 0x80000000;
                                                vector_20.m128_i32[1] = 0x80000000;
                                                vector_20.m128_i32[2] = 0x80000000;
                                                vector_20.m128_i32[3] = 0x80000000;
                                                vector_39 = vector_20;
                                                for (nn = -1.0; value_33 <= 1 && nn < 0.0; value_33 += nn < 0.0) {
                                                    if (value_33) {
                                                        nn = -1.0;
                                                        if (!is_portal_teleport_forced)
                                                            continue;
                                                    }
                                                    vector_41.m128_i32[0] =
                                                        dot_product_3d((float *)&wide_27, (float *)&long_2f1ef8 + 23 * value_33 + 9);
                                                    to_portal_local_coordinates((float *)&long_2f1ef8 + 23 * value_33, vector_37.m256_f32,
                                                                                (float *)job_entity);
                                                    nn = -1.0;
                                                    if (vector_41.m128_f32[0] <= -0.001) {
                                                        value_65 = 0;
                                                        amount_22 = AS_FLOAT(*(uint32 *)&job_entity[8] ^ vector_39.m128_i32[0]) /
                                                                    vector_41.m128_f32[0];
                                                        while (value_65 != 3) {
                                                            vector_38.m256_f32[value_65] =
                                                                (float)(amount_22 * *((float *)&wide_27 + value_65)) +
                                                                vector_37.m256_f32[value_65];
                                                            ++value_65;
                                                        }
                                                        vector_41.m128_f32[0] = amount_22;
                                                        to_portal_local_coordinates((float *)&long_2f1ef8 + 23 * value_33,
                                                                                    vector_38.m256_f32, (float *)job_entity);
                                                        nn = -1.0;
                                                        if (is_inside_portal_ellipse((int64)&long_2f1ef8 + 92 * value_33,
                                                                                     (float *)job_entity, 0.97000003))
                                                            nn = vector_41.m128_f32[0];
                                                    }
                                                }
                                                if (nn >= 0.0 && nn <= 300.0) {
                                                    amount_23 = nn + -0.1;
                                                    for (i1 = 0; i1 != 3; ++i1) {
                                                        amount_24 = *((float *)&wide_27 + i1);
                                                        amount_25 = (float)(amount_24 * 0.5) + vector_37.m256_f32[i1];
                                                        amount_26 = (float)(amount_23 * amount_24) + vector_37.m256_f32[i1];
                                                        vector_38.m256_f32[i1] = amount_25;
                                                        *((float *)&text_9 + i1) = amount_26;
                                                    }
                                                    weapon_allowed = get_weapon_allowed_for_effect(&model_hash_2, 400.0);
                                                    if (weapon_allowed) {
                                                        weapon_allowed_2 = weapon_allowed;
                                                        if (!(uint32)cast_ray((int)&vector_38, (int)&text_9, 31, (int)&model_hash_2,
                                                                              (int)job_entity, 0)) {
                                                            value_82 = 0;
                                                            transform_vector_between_frames((float *)&long_2f1ef8 + 23 * value_33,
                                                                                            (int64)&long_2f1ef8 + 92 * (value_33 ^ 1),
                                                                                            &text_9, 0, &vector_38);
                                                            transform_vector_between_frames((float *)&long_2f1ef8 + 23 * value_33,
                                                                                            (int64)&long_2f1ef8 + 92 * (value_33 ^ 1),
                                                                                            &wide_27, 1, &wide_27);
                                                            while (value_82 != 3) {
                                                                wide_22 = *((uint32 *)&wide_27 + value_82);
                                                                amount_35 =
                                                                    (float)(*(float *)&wide_22 * 0.34999999) + vector_38.m256_f32[value_82];
                                                                vector_38.m256_f32[value_82] = amount_35;
                                                                *((float *)&text_9 + value_82++) =
                                                                    (float)(*(float *)&wide_22 * 250.0) + amount_35;
                                                            }
                                                            shoot_bullet_between_points(&model_hash_2, (int64 *)&vector_38, &text_9,
                                                                                        weapon_allowed_2, 0x32u);
                                                            portals_int_2f23fc = menu_frame_counter;
                                                            write_log_line("portal: a shot into %d", value_33);
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            LABEL_173:
                                current_portal_exit_local_position = &portal_exit_local_position;
                                if (!portals_byte_2f2190)
                                    current_portal_exit_local_position = (int *)&amount_61;
                                vector_39.m128_u64[0] = (uint64)current_portal_exit_local_position;
                                entity_6 = get_entity_from_handle(&model_hash_2);
                                value_34 = portals_byte_2f1fb0;
                                pointer_7 = (float *)&long_2f1ef8;
                                vector_40.m128_u64[0] = entity_6;
                                value_35 = -1;
                                amount_11 = 36.0;
                                current_is_portal_crossing_enabled_2 = is_portal_crossing_enabled;
                                for (i2 = 0; !((uint8)game_global_pointer_5 | (i2 >= 2)) && value_34 &&
                                             !current_is_portal_crossing_enabled_2 && !is_portal_view_blocking;
                                     ++i2) {
                                    vector_41.m128_f32[0] = amount_11;
                                    to_portal_local_coordinates(pointer_7, (float *)vector_39.m128_u64[0], (float *)&text_10);
                                    amount_12 = (float)(dot_product_3d_9 * dot_product_3d_9) +
                                                (float)((float)(*(float *)&text_10 * *(float *)&text_10) +
                                                        (float)(*((float *)&text_10 + 1) * *((float *)&text_10 + 1)));
                                    amount_11 = minf(amount_12, vector_41.m128_f32[0]);
                                    if (vector_41.m128_f32[0] > amount_12)
                                        value_35 = i2;
                                    pointer_7 += 23;
                                }
                                portals_int_2f2400 = (value_35 >> 31) & (portals_int_2f2400 + 1);
                                int_2cd9b0 = 0;
                                if ((((uint32)portals_int_2f2400 < 0x97) & (vector_40.m128_u64[0] != 0) & value_109) != 1) {
                                    clear_both_portals();
                                    goto LABEL_237;
                                }
                                value_36 = 0;
                                LOW32(value_108) = value_35 >> 31;
                                while (2) {
                                    if (value_36 >= 76) {
                                        value_41 = value_35 & (uint32) ~(uint32)value_108;
                                        wide_8 = *(uint128 *)((char *)&long_2f1ef8 + 92 * value_41 + 32);
                                        wide_9 = *(uint128 *)((char *)&long_2f1ef8 + 92 * value_41 + 16);
                                        wide_10 = *(uint128 *)((char *)&long_2f1ef8 + 92 * value_41);
                                        pointer_8 = (float *)&long_2f1ef8 + 23 * value_41;
                                        game_global_pointer_5 =
                                            (uint128 *)((char *)&long_2f1ef8 + 92 * (value_35 & ~(uint32)value_108 ^ 1u));
                                        *(uint128 *)&job_entity[32] = wide_8;
                                        *(uint128 *)job_entity = wide_10;
                                        *(uint128 *)&job_entity[16] = wide_9;
                                        to_portal_local_coordinates(pointer_8, (float *)vector_39.m128_u64[0], (float *)&text_10);
                                        LOW32(wide_10) = LOW32(dot_product_3d_9) & 0x7FFFFFFF;
                                        if (AS_FLOAT(LOW32(dot_product_3d_9) & 0x7FFFFFFF) < 0.80000001 &&
                                            (LOW32(wide_10) = 1066192077,
                                             is_inside_portal_ellipse((int64)&long_2f1ef8 + 92 * value_41, (float *)&text_10, 1.1)) &&
                                            (*(float *)&wide_10 = pointer_8[16], *(float *)&wide_10 > 0.89999998)) {
                                            LOW32(wide_10) = *((uint32 *)game_global_pointer_5 + 16);
                                            LOW8(value_42) = *(float *)&wide_10 > 0.89999998;
                                        } else {
                                            value_42 = 0;
                                        }
                                        for (i3 = 3; i3 != 6; ++i3) {
                                            job_entity[4 * i3 + 3] ^= 0x80u;
                                            job_entity[4 * i3 + 27] ^= 0x80u;
                                        }
                                        LOW32(value_110) = value_42;
                                        vector_40.m128_u64[0] += 80LL;
                                        value_43 = 0;
                                        vector_41.m128_u64[0] = (uint8)value_42;
                                        value_108 = 152 * value_41;
                                        while (value_43 != 304) {
                                            if (LOW8(portal_records[value_43 / 4 + 1]) == 2) {
                                                pointer_9 = game_global_pointer_5;
                                                if (value_108 == value_43)
                                                    pointer_9 = (int128 *)job_entity;
                                                transform_vector_between_frames(pointer_8, pointer_9, vector_39.m128_i64[0], 0, &vector_38);
                                                transform_vector_between_frames(pointer_8, pointer_9, vector_40.m128_i64[0], 1, &vector_37);
                                                transform_vector_between_frames(pointer_8, pointer_9, &data_27e408, 1, &wide_27);
                                                get_flat_exit_direction(&vector_37, (float *)&wide_27, &vector_37);
                                                call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET,
                                                                          (int128 *)&portal_records[value_43 / 4 + 2], 8,
                                                                          (int64 *)&vector_38, 1, 0);
                                                get_heading_from_direction(vector_37.m256_f32);
                                                call_native_int(NATIVE_SET_ENTITY_HEADING, (int128 *)&portal_records[value_43 / 4 + 2], 3,
                                                                (uint32)wide_10, 0, 0);
                                                if ((uint32)try_lock_spinlock(&portal_pair_state)) {
                                                    wide_11 = *((uint128 *)pointer_8 + 2);
                                                    wide_12 = *((uint128 *)pointer_8 + 1);
                                                    wide_10 = *(uint128 *)pointer_8;
                                                    wide_14 = pointer_9[1];
                                                    wide_13 = *pointer_9;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 18] = wide_12;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 22] = wide_11;
                                                    wide_16 = pointer_9[2];
                                                    wide_15 = pointer_9[1];
                                                    *(uint128 *)&portal_records[value_43 / 4 + 14] = wide_10;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 18] = wide_12;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 26] = wide_13;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 30] = wide_14;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 30] = wide_15;
                                                    *(uint128 *)&portal_records[value_43 / 4 + 34] = wide_16;
                                                    portal_pair_state = 0;
                                                }
                                                if (vector_41.m128_i32[0] != SBYTE1(portal_records[value_43 / 4 + 1])) {
                                                    value_44 = vector_41.m128_i8[0];
                                                    call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)&portal_records[value_43 / 4 + 2],
                                                                    3, vector_41.m128_i64[0], 0, 0);
                                                    BYTE1(portal_records[value_43 / 4 + 1]) = value_44;
                                                }
                                            }
                                            value_43 += 152LL;
                                        }
                                        value_45 = 0;
                                        if ((uint8)value_110) {
                                            if (are_both_portals_placed())
                                                value_45 = 0;
                                            else
                                                value_45 = 1058642330;
                                        }
                                        int_2cd9b0 = value_45;
                                    LABEL_237:
                                        LOW32(wide_17) = 0x80000000;
                                        DWORD1(wide_17) = 0x80000000;
                                        DWORD2(wide_17) = 0x80000000;
                                        HIGH32(wide_17) = 0x80000000;
                                        vector_13.m128_i32[0] = -1082130432;
                                        vector_13.m128_i32[1] = -1082130432;
                                        vector_13.m128_i32[2] = -1082130432;
                                        vector_13.m128_i32[3] = -1082130432;
                                        value_46 = 0;
                                        value_47 = 0;
                                        amount_15 = 0.0;
                                        while (value_46 != 184) {
                                            wide_18 = *(uint32 *)((char *)&long_2f1ef8 + value_46);
                                            *(float *)&wide_18 = *(float *)((char *)&long_2f1ef8 + value_46) - amount_61;
                                            vector_14 = (Vec128) * (uint32 *)((char *)&long_2f1ef8 + value_46 + 4);
                                            vector_14.m128_f32[0] = *(float *)((char *)&long_2f1ef8 + value_46 + 4) - amount_62;
                                            vector_15 = vector_14;
                                            amount_16 =
                                                sqrtf((float)((float)(*(float *)((char *)&long_2f1ef8 + value_46 + 8) - amount_63) *
                                                              (float)(*(float *)((char *)&long_2f1ef8 + value_46 + 8) - amount_63)) +
                                                      (float)((float)(*(float *)&wide_18 * *(float *)&wide_18) +
                                                              (float)(vector_14.m128_f32[0] * vector_14.m128_f32[0])));
                                            vector_15.m128_f32[0] = amount_16;
                                            if (*((uint8 *)&long_2f1ef8 + value_46 + 84)) {
                                                vector_16 = vector_15;
                                                vector_17 = (Vec128)0x3F800000u;
                                                vector_16.m128_f32[0] = (float)(amount_16 / -7.0) + 1.0;
                                                vector_17.m128_i32[0] = minf(1.0, vector_16.m128_f32[0]);
                                                vector_17.m128_f32[0] = v_andnps(v_cmpltss(vector_16, (Vec128)0LL), vector_17).m128_f32[0] *
                                                                        *(float *)((char *)&long_2f1ef8 + value_46 + 64);
                                                amount_17 = vector_17.m128_f32[0] * vector_17.m128_f32[0];
                                            } else {
                                                amount_17 = 0.0;
                                            }
                                            if (amount_17 > amount_15) {
                                                *(float *)&wide_18 =
                                                    (float)(AS_FLOAT(HIGH32(portal_view_forward_axis) ^ 0x80000000) * *(float *)&wide_18) +
                                                    (float)(vector_14.m128_f32[0] * *(float *)&portal_view_forward_axis);
                                                vector_18 = (Vec128)(wide_18 ^ wide_17);
                                                vector_18.m128_f32[0] = AS_FLOAT(wide_18 ^ 0x80000000) / (float)(amount_16 + 0.5);
                                                vector_19 = (Vec128)0x3F800000u;
                                                vector_19.m128_i32[0] = minf(1.0, vector_18.m128_f32[0]);
                                                value_47 =
                                                    v_blendvps(vector_19, vector_13, v_cmpltss(vector_18, (Vec128)0xBF800000)).m128_u32[0];
                                                amount_15 = amount_17;
                                            }
                                            value_46 += 92;
                                        }
                                        portal_hum_volume = LOW32(amount_15);
                                        int_2d8ecc = value_47;
                                        ++portals_int_2f1fb8;
                                        portals_byte_2f1fb0 = is_first_portal_open != 0 && is_second_portal_open != 0;
                                        portals_byte_2f1fb2 = is_portal_teleport_forced != 0;
                                        ++int_2d0f38;
                                        copy_memory(&data_2d0f3c, &long_2f1ef8, 0xC4u);
                                        return (uint32)++int_2d0f38;
                                    }
                                    if (LOW8(portal_records[value_36 + 1]) == 2 && !get_entity_from_handle(&portal_records[value_36 + 2])) {
                                        LOW16(portal_records[value_36 + 1]) = 0;
                                        portal_records[value_36] = 0;
                                    }
                                    if (value_35 >= 0) {
                                        value_37 = portal_records[value_36 + 1];
                                        if (value_37 <= 1) {
                                            amount_13 = *(double *)&model_hash_2;
                                            vector_41.m128_u64[0] = (uint64)&portal_records[value_36];
                                            memset(job_entity, 0, 32);
                                            memset(&vector_38, 0, sizeof(vector_38));
                                            *(uint128 *)vector_37.m256_f32 = model_hash_2;
                                            *(uint64 *)&vector_37.m256_f32[4] = 0;
                                            if (value_37 == 1) {
                                                entity_7 = (uint128 *)get_entity_from_handle(&model_hash_2);
                                                value_38 = *(uint64 *)&portal_records[value_36 + 6];
                                                game_global_pointer_5 = entity_7;
                                                item_table_index = find_item_table_index(value_38);
                                                value_39 = (uint32)portal_records[value_36 + 12];
                                                *(uint64 *)vector_37.m256_f32 = *(uint64 *)&portal_records[value_36 + 10];
                                                *(uint64 *)&vector_37.m256_f32[2] = value_39;
                                                call_native_guarded(NATIVE_HAS_OUTFIT_REQUEST_LOADED, &vector_37, 2u, &vector_38);
                                                if ((LOW8(vector_38.m256_f32[0]) & 1) != 0) {
                                                    has_model_loaded_2 = call_native_one_argument(NATIVE_HAS_MODEL_LOADED,
                                                                                                  *(uint64 *)&portal_records[value_36 + 6]);
                                                    if (((item_table_index != 0) & has_model_loaded_2 & (game_global_pointer_5 != 0)) ==
                                                        1) {
                                                        if ((uint32)has_free_script_handle_slots()) {
                                                            *(uint64 *)&wide_27 = long_2f1ef8;
                                                            HIGH32(amount_13) = 0;
                                                            *(float *)&amount_13 = *(float *)&portals_int_2f1f00 + -6.0;
                                                            *((float *)&wide_27 + 2) = *(float *)&portals_int_2f1f00 + -6.0;
                                                            explosion = create_explosion(item_table_index, &wide_27, game_global_pointer_5,
                                                                                         (int64)&portal_records[value_36 + 10]);
                                                            goto LABEL_207;
                                                        }
                                                    }
                                                }
                                                if ((uint32)(menu_frame_counter - portal_records[value_36 + 9]) >= 0x12C) {
                                                    explosion = 0;
                                                LABEL_207:
                                                    release_portal_native_handle(vector_41.m128_i64[0]);
                                                    LOW8(portal_records[value_36 + 1]) = 0;
                                                    text_4 = "ready";
                                                    if (!explosion)
                                                        text_4 = "did not come";
                                                    write_log_line("portal: double %d %s after %u frames", value_36 >= 38, text_4,
                                                                   (uint32)(menu_frame_counter - portal_records[value_36 + 9]), amount_13,
                                                                   0.0);
                                                    portal_records[value_36 + 9] = menu_frame_counter | 1;
                                                    if (explosion) {
                                                        get_entity_script_handle(explosion, (int64)&portal_records[value_36 + 2]);
                                                        LOW8(portal_records[value_36 + 1]) = 2;
                                                        call_native_int(NATIVE_SET_ENTITY_VISIBLE, (int128 *)&portal_records[value_36 + 2],
                                                                        3, 0, 0, 0);
                                                        call_native_int(NATIVE_SET_ENTITY_INVINCIBLE,
                                                                        (int128 *)&portal_records[value_36 + 2], 3, 1, 0, 0);
                                                        call_native_int(NATIVE_SET_BLOCKING_OF_NON_TEMPORARY_EVENTS,
                                                                        (int128 *)&portal_records[value_36 + 2], 3, 1, 0, 0);
                                                        call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u,
                                                                                   *(uint64 *)&portal_records[value_36 + 2],
                                                                                   *(uint64 *)&portal_records[value_36 + 4], 0, 0);
                                                        call_native_with_arguments(NATIVE_SET_PED_GRAVITY, 3u,
                                                                                   *(uint64 *)&portal_records[value_36 + 2],
                                                                                   *(uint64 *)&portal_records[value_36 + 4], 0, 0);
                                                        set_ped_hostile_flags(&portal_records[value_36 + 2]);
                                                        portal_records[value_36] = AT(uint32, explosion, 156);
                                                        ++int_2d0db0[0];
                                                    }
                                                }
                                            } else {
                                                value_40 = portal_records[value_36 + 9];
                                                if (!value_40 || (uint32)(menu_frame_counter - value_40) >= 0x3C) {
                                                    portal_records[value_36 + 9] = menu_frame_counter | 1;
                                                    model_hash = get_model_hash_by_handle(&model_hash_2);
                                                    *(uint64 *)&portal_records[value_36 + 6] = model_hash;
                                                    if (model_hash) {
                                                        if (!(uint32)is_model_allowed(model_hash)) {
                                                            call_native_guarded(NATIVE_REQUEST_OUTFIT_COLLECTION, 0, 0, &vector_38);
                                                            amount_14 = vector_38.m256_f32[0];
                                                            portal_records[value_36 + 8] = LOW32(vector_38.m256_f32[0]);
                                                            if (LOW16(amount_14) != 0xFFFF) {
                                                                *(uint64 *)vector_38.m256_f32 = 0;
                                                                BYTE2(portal_records[value_36 + 1]) = 1;
                                                                *(uint64 *)&vector_37.m256_f32[4] = LOW32(amount_14);
                                                                call_native_guarded(NATIVE_COPY_PED_OUTFIT_TO_COLLECTION, &vector_37, 3u,
                                                                                    &vector_38);
                                                                if ((LOW8(vector_38.m256_f32[0]) & 1) != 0 &&
                                                                    (capture_and_repair_outfit(&model_hash_2, portal_records[value_36 + 8]),
                                                                     (LOW8(vector_38.m256_f32[0]) & 1) != 0) &&
                                                                    (uint8)game_6048470(portal_records[value_36 + 8], 6,
                                                                                        *(double *)job_entity)) {
                                                                    *(uint128 *)&portal_records[value_36 + 10] =
                                                                        *(uint128 *)(((uint16)portal_records[value_36 + 8] << 7) +
                                                                                     0xB506570LL);
                                                                    LOW8(portal_records[value_36 + 1]) = 1;
                                                                } else {
                                                                    release_portal_native_handle((int64)&portal_records[value_36]);
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                    value_36 += 38LL;
                                    continue;
                                }
                            }
                            entity_9 = 1;
                        }
                    LABEL_370:
                        ++value_74;
                        pointer_12 = (int64 *)((char *)pointer_12 + 92);
                        pointer_11 += 3;
                    }
                }
                goto LABEL_154;
            }
            value_58 = -3;
            value_59 = 8;
            LOW32(buffer_2[0]) = 1;
            memset(&vector_37, 0, 24);
            memset(&vector_38, 0, sizeof(vector_38));
            game_global_pointer_4 = read_game_global_pointer(GAME_E0DBCB0);
            value_60 = -46;
            value_61 = portal_frozen_stage[0];
            for (i4 = 0; i4 != 2; ++i4) {
                value_62 = *((float *)&long_2f1ef8 + i4 + 49) < 0.0 && *((float *)&long_2f1ef8 + value_60 + 66) >= 0.25 &&
                           (is_portal_teleport_forced != 0 || value_61 != 0 || i4 == 0);
                *((uint8 *)buffer_3 + i4) = value_62;
                value_60 += 23;
            }
            if (!game_global_pointer_4 || !get_entity_bounding_box(entity_4, job_entity, &value_106) ||
                !(uint32)get_entity_handle_limited(entity_4, &wide_27, (int *)buffer_2)) {
                release_portal_frozen_entity();
                goto LABEL_154;
            }
            *(uint128 *)vector_37.m256_f32 = wide_27;
            call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &vector_37, 3u, &vector_38);
            if (!portal_frozen_stage[0]) {
                value_94 = 0;
                for (i5 = &long_2f1ef8;; i5 = (int64 *)((char *)i5 + 92)) {
                    if (value_94 == 2)
                        goto LABEL_154;
                    if (*((uint8 *)buffer_3 + value_94) &&
                        (uint32)is_entity_entering_portal(i5, job_entity, &vector_38, vector_39.m128_f32[0]))
                        break;
                    ++value_94;
                }
                portal_frozen_stage[0] = value_94 + 1;
                portals_byte_2f2209 = 0;
                portals_block_2f220c = *(Vec256 *)job_entity;
                *(uint128 *)&ymmword_2F220C.m256_f32[7] = *(uint128 *)&job_entity[28];
                data_2f2238 = *(uint128 *)&job_entity[44];
                portals_long_2f2248 = *(uint64 *)vector_38.m256_f32;
                portals_int_2f2250 = LOW32(vector_38.m256_f32[2]);
                value_59 = 2;
                goto LABEL_479;
            }
            value_63 = (uint32)(uint8)portal_frozen_stage[0] - 1;
            if (!*((uint8 *)buffer_3 + value_63) || !*((uint8 *)buffer_3 + ((uint32)value_63 ^ 1LL))) {
                portal_frozen_stage[0] = 0;
            LABEL_480:
                if ((value_59 & 2) != 0) {
                    if (!is_portal_entity_frozen) {
                        portal_frozen_entity = wide_27;
                        is_portal_entity_frozen = 1;
                        call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u, wide_27, *((int64 *)&wide_27 + 1), 0,
                                                   0);
                    }
                    amount_50 = *(float *)&value_106;
                    amount_51 = *((float *)&value_106 + 1);
                    amount_52 = amount_57;
                    for (i6 = 0; i6 != 3; ++i6)
                        *((float *)&value_107 + i6) = (float)((float)(*(float *)&portal_frozen_stage[4 * i6 + 52] -
                                                                      (float)(amount_50 * *(float *)&portal_frozen_stage[4 * i6 + 4])) -
                                                              (float)(amount_51 * *(float *)&portal_frozen_stage[4 * i6 + 16])) -
                                                      (float)(amount_52 * *(float *)&portal_frozen_stage[4 * i6 + 28]);
                    get_rotation_from_axes(&portals_block_2f220c, &text_8);
                    start_portal_view_blend();
                    call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &wide_27, 8, (int64 *)&value_107, 1, 0);
                    call_native_with_position(NATIVE_SET_ENTITY_ROTATION, &wide_27, 6, &text_8, 2, 1);
                }
                if (value_59 >= 8) {
                    vector_40.m128_i32[0] = get_box_extent_along_axis((float *)job_entity, portals_data_27b958);
                    release_portal_frozen_entity();
                    capture_view_for_blend((int128 *)((char *)&long_2f1ef8 + 92 * (uint8)portal_blend_source_index));
                    vector_41.m128_i32[0] = *(uint32 *)&job_entity[56];
                    if ((uint32)get_ground_height_at((int64)buffer_1, AS_DOUBLE((uint64) * (uint32 *)&job_entity[48]),
                                                     AS_DOUBLE((uint64) * (uint32 *)&job_entity[52]),
                                                     *(float *)&job_entity[56] + 0.5) == 2 &&
                        (float)(vector_40.m128_f32[0] + buffer_1[0]) > vector_41.m128_f32[0]) {
                        vector_40.m128_f32[0] = vector_40.m128_f32[0] + buffer_1[0];
                        get_world_position(entity_4 + 112, &value_107);
                        amount_60 = (float)((float)(vector_40.m128_f32[0] + 0.02) - vector_41.m128_f32[0]) + amount_60;
                        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &wide_27, 8, (int64 *)&value_107, 1, 0);
                    }
                }
                set_entity_velocity(&wide_27, 1, *(float *)&portals_long_2f2248, *((float *)&portals_long_2f2248 + 1),
                                    *(float *)&portals_int_2f2250);
                goto LABEL_155;
            }
            amount_19 = vector_38.m256_f32[0];
            amount_20 = vector_38.m256_f32[1];
            value_64 = LOW32(vector_38.m256_f32[2]);
            amount_21 = vector_39.m128_f32[0];
            value_108 = game_global_pointer_4;
            while (value_58) {
                *(float *)&portal_frozen_stage[4 * value_58 + 64] = (float)(amount_21 * *(float *)&portal_frozen_stage[4 * value_58 + 76]) +
                                                                    *(float *)&portal_frozen_stage[4 * value_58 + 64];
                ++value_58;
            }
            value_96 = portals_byte_2f2209;
            *(float *)&wide_23 = amount_19;
            vector_36.m128_i32[0] = value_64;
            *(float *)&value_105 = amount_20;
            vector_40.m128_u64[0] = (uint32)value_63 ^ 1LL;
            entity_11 = value_63;
            value_12 = *((uint8 *)&long_2f1ef8 + 92 * value_63 + 85) == 0;
            vector_41.m128_u64[0] = (uint64)&long_2f1ef8 + 92 * value_63;
            if (!value_12)
                goto LABEL_457;
            if (portals_byte_2f2209) {
                if (*((uint8 *)&long_2f1ef8 + 92 * (uint8)portal_blend_source_index + 85))
                LABEL_457:
                    *(float *)&portals_int_2f2250 = (float)(vector_39.m128_f32[0] * -9.8100004) + *(float *)&portals_int_2f2250;
            } else {
                value_96 = 0;
            }
            to_portal_local_coordinates((float *)vector_41.m128_u64[0], portals_data_2f223c, (float *)&text_9);
            value_97 = value_96 == 0 && amount_59 <= 0.0;
            if (value_97) {
                LOW8(amount_64) = 1;
                pointer_18 = (float *)&long_2f1ef8 + 23 * vector_40.m128_u64[0];
                for (i7 = 4; i7 != 40; i7 += 12)
                    transform_vector_between_frames((float *)vector_41.m128_u64[0], pointer_18, (int64)&portal_frozen_stage[i7], 1,
                                                    (int64)&portal_frozen_stage[i7]);
                pointer_19 = (float *)vector_41.m128_u64[0];
                value_98 = 0;
                transform_vector_between_frames((float *)vector_41.m128_u64[0], pointer_18, portals_data_2f223c, 0, portals_data_2f223c);
                transform_vector_between_frames(pointer_19, pointer_18, &portals_long_2f2248, 1, &portals_long_2f2248);
                portal_blend_source_index = entity_11;
                portal_frozen_stage[0] = vector_40.m128_i8[0] + 1;
                portals_byte_2f2209 = 1;
                dot_product_3d_8 = dot_product_3d((float *)&portals_long_2f2248, pointer_18 + 9);
                while (value_98 != 3) {
                    amount_48 = portals_data_27b964[*((uint8 *)pointer_18 + 85)];
                    if (amount_48 <= dot_product_3d_8)
                        break;
                    *(float *)&portal_frozen_stage[4 * value_98 + 64] =
                        (float)((float)(amount_48 - dot_product_3d_8) * pointer_18[value_98 + 9]) +
                        *(float *)&portal_frozen_stage[4 * value_98 + 64];
                    ++value_98;
                }
                to_portal_local_coordinates(pointer_18, portals_data_2f223c, (float *)&text_9);
                value_96 = 1;
                vector_41.m128_i32[0] = 6;
                value_59 = 8;
                entity_10 = vector_40.m128_i32[0];
                value_97 = LOW8(amount_64);
            } else {
                entity_10 = entity_11;
                vector_41.m128_i32[0] = 2;
            }
            value_99 = value_108;
            if (value_97 || value_96 == 0 ||
                (vector_40.m128_f32[0] = amount_59,
                 box_extent_along_axis = get_box_extent_along_axis(ymmword_2F220C.m256_f32, (float *)&long_2f1ef8 + 23 * entity_10 + 9),
                 vector_40.m128_f32[0] >= -0.5) &&
                    vector_40.m128_f32[0] < (float)(box_extent_along_axis + 0.050000001)) {
                if (value_97) {
                    current_portal_blend_source_index = (uint8)portal_blend_source_index;
                    pointer_20 = (float *)&long_2f1ef8 + 23 * (uint8)portal_blend_source_index;
                    text_7 = (char *)&long_2f1ef8 + 92 * ((uint8)portal_blend_source_index ^ 1LL);
                    get_world_position(value_99 + 112, &text_9);
                    transform_vector_between_frames(pointer_20, text_7, &text_9, 0, &text_9);
                    pass_player_view_through_portal(current_portal_blend_source_index, &text_9);
                    current_portal_blend_source_index_2 = (uint8)portal_blend_source_index;
                    value_100 = (int)(float)(sqrtf((float)(vector_36.m128_f32[0] * vector_36.m128_f32[0]) +
                                                   (float)((float)(*(float *)&wide_23 * *(float *)&wide_23) +
                                                           (float)(*(float *)&value_105 * *(float *)&value_105))) *
                                             100.0);
                    amount_49 = sqrtf(dot_product_3d((float *)&portals_long_2f2248, (float *)&portals_long_2f2248)) * 100.0;
                    write_log_line("portal: his car in at %d with %d cm/s, out with %d", current_portal_blend_source_index_2, value_100,
                                   (int)amount_49);
                }
                value_59 = vector_41.m128_i32[0];
            } else {
                portal_frozen_stage[0] = 0;
            }
        LABEL_479:
            entity_4 = value_110;
            goto LABEL_480;
        }
        value_13 = 0;
        LOW32(entity_11) = value_1;
        while (1) {
            if (value_13 == 2)
                goto LABEL_27;
            if (_bittest(&value_1, value_13))
                break;
        LABEL_114:
            ++value_13;
        }
        value_6 = (int64)buffer_2;
        get_view_position_and_axes(buffer_1, buffer_2, &value_103);
        amount_2 = 0.0;
        for (i8 = 0; i8 != 3; ++i8)
            amount_2 = (float)((float)(*(&amount_61 + i8) - buffer_1[i8]) * *((float *)buffer_2 + i8)) + amount_2;
        value_14 = 0;
        amount_3 = maxf(amount_2, 0.0);
        while (value_14 != 3) {
            buffer_3[value_14] = (float)(amount_3 * *((float *)buffer_2 + value_14)) + buffer_1[value_14];
            ++value_14;
        }
        wide_26 = 0u;
        memset(job_entity, 0, 68);
        *(uint64 *)&job_entity[68] = v_blendvps((Vec128)0x3EA3D70A3F800000uLL, (Vec128)portals_block_241dc0,
                                                (Vec128)v_pslld(v_pbroadcastb((Vec128)(value_13 == 0)), 31))
                                         .m128_u64[0];
        LOW32(wide_26) = portals_data_242d70[value_13 == 0];
        wide_27 = 0u;
        value_15 = portals_int_2cb350;
        value_16 = portals_int_2cb350;
        value_106 = value_103;
        amount_57 = amount_55;
        time_microseconds = get_time_microseconds_16d229();
        portal_raycast_count = 0;
        LOW32(value_108) = time_microseconds;
        value_17 = 0;
        portals_byte_2f2274 = 1;
        while (value_17 != 3) {
            *((float *)&text_9 + value_17) = (float)(*((float *)buffer_2 + value_17) * (float)portals_int_2cb354) + buffer_3[value_17];
            ++value_17;
        }
        vector_6 = (Vec128)value_15;
        vector_6.m128_i32[1] = value_16;
        vector_41 = v_mulps(v_cvtdq2ps(vector_6), (Vec128)portals_block_240e30);
        value_18 = 1;
        if ((uint32)has_free_script_handle_slots()) {
            value_19 = 31;
            if (!portals_int_2f2278)
                value_19 = 17;
            value_6 = (int64)&text_9;
            value_18 = 1;
            if ((uint32)cast_ray((int)buffer_3, (int)&text_9, value_19, (int)&model_hash_2, (int)&text_10, (int)&wide_27)) {
                vector_7.m128_i32[0] = 1008981770;
                vector_7.m128_i32[1] = 1008981770;
                vector_7.m128_i32[2] = 1008981770;
                vector_7.m128_i32[3] = 1008981770;
                vector_41 = v_mulps(vector_7, vector_41);
                entity = get_entity_from_handle(&wide_27);
                entity_2 = entity;
                if (entity && (value_20 = AT(uint8, entity, 48), (value_20 & 0xFE) == 2)) {
                    value_6 = (int64)&value_107;
                    get_world_position(entity + 112, &value_107);
                    if (value_20 == 2) {
                        value_6 = (int64)&vector_38;
                        if (get_entity_bounding_box(entity_2, &vector_38, &vector_37)) {
                            vector_8.m128_i32[0] = 1053609165;
                            vector_8.m128_i32[1] = 1053609165;
                            vector_8.m128_i32[2] = 1053609165;
                            vector_8.m128_i32[3] = 1053609165;
                            value_106 = *(uint64 *)&vector_38.m256_f32[3];
                            amount_57 = vector_38.m256_f32[5];
                            value_107 = value_104;
                            vector_41 = v_maxps(vector_41, v_addps((Vec128) * (uint64 *)((char *)&wide_25 + 4), vector_8));
                            amount_60 = amount_56;
                        }
                    }
                    for (i9 = 0; i9 != 3; ++i9) {
                        amount_4 = 8.0;
                        if (i9 != 2)
                            amount_4 = 0.0;
                        *((float *)&text_9 + i9) = *((float *)&value_107 + i9) - amount_4;
                    }
                    if (v_movshdup(vector_41).m128_f32[0] <= 7.0) {
                        value_6 = (int64)&text_9;
                        if ((uint32)cast_ray((int)&value_107, (int)&text_9, 17, (int)&wide_27, (int)&text_10, 0)) {
                            current_raycast_hit_position_xy.m128_u64[0] = raycast_hit_position_xy;
                            amount_5 = *(float *)&raycast_hit_position_z;
                            value_110 = entity_2;
                            pointer_2 = &wide_27;
                        LABEL_80:
                            *(uint64 *)&job_entity[36] = current_raycast_hit_position_xy.m128_u64[0];
                            portals_long_2f2280 = (int64)pointer_2;
                            *(float *)&job_entity[44] = amount_5;
                            normalize_vector_16d80d((int64)&job_entity[36]);
                            pointer_3 = &value_106;
                            value_21 = 2 * (*(float *)&job_entity[44] < -0.70709997);
                            if (*(float *)&job_entity[44] > 0.70709997)
                                value_21 = 1;
                            BYTE9(wide_26) = value_21;
                            if (!value_21)
                                pointer_3 = (uint64 *)&portals_data_27b830;
                            value_22 = 0;
                            *(uint64 *)vector_38.m256_f32 = pointer_3;
                            *(uint64 *)&vector_38.m256_f32[2] = buffer_2;
                            *(uint64 *)&vector_38.m256_f32[4] = &data_27d2b8;
                            *(uint64 *)&vector_38.m256_f32[6] = &portals_data_27b830;
                            while (value_22 != 4) {
                                pointer_4 = *(float **)&vector_38.m256_f32[2 * value_22];
                                dot_product_3d_2 = dot_product_3d(pointer_4, (float *)&job_entity[36]);
                                for (i10 = 0; i10 != 3; ++i10)
                                    *(float *)&job_entity[4 * i10 + 24] =
                                        (float)(AS_FLOAT(LOW32(dot_product_3d_2) ^ 0x80000000) * *(float *)&job_entity[4 * i10 + 36]) +
                                        pointer_4[i10];
                                if ((float)((float)(*(float *)&job_entity[32] * *(float *)&job_entity[32]) +
                                            (float)((float)(*(float *)&job_entity[24] * *(float *)&job_entity[24]) +
                                                    (float)(*(float *)&job_entity[28] * *(float *)&job_entity[28]))) > 0.000099999997 &&
                                    (uint32)normalize_vector_16d80d((int64)&job_entity[24])) {
                                    break;
                                }
                                ++value_22;
                            }
                            cross_product_16d853((int64)&job_entity[24], (int64)&job_entity[36], (int64)&job_entity[12]);
                            for (i11 = 0; i11 != 3; ++i11)
                                *(float *)&job_entity[4 * i11] =
                                    (float)(0.02 * *(float *)&job_entity[4 * i11 + 36]) + *((float *)&text_10 + i11);
                            value_23 = 0;
                            pointer_5 = (int32 *)&portals_data_241960;
                            LOW32(dot_product_3d_3) = 0;
                            wide_25 = *(uint128 *)&job_entity[32];
                            vector_38 = *(Vec256 *)job_entity;
                            vector_40 = AS(Vec128, 0u);
                            while (1) {
                                if (value_23 > 3 || (uint32)dot_product_3d_3)
                                    goto LABEL_102;
                                vector_10.m128_i32[0] = *pointer_5;
                                vector_10.m128_i32[1] = *pointer_5;
                                vector_10.m128_i32[2] = *pointer_5;
                                vector_10.m128_i32[3] = *pointer_5;
                                vector_11 = v_mulps(vector_10, vector_41);
                                *(uint128 *)&job_entity[32] = wide_25;
                                *(Vec256 *)job_entity = vector_38;
                                LOW32(amount_6) = vector_11.m128_i32[1];
                                HIGH32(amount_6) = vector_11.m128_i32[1];
                                vector_40 = vector_11;
                                LOW32(dot_product_3d_3) =
                                    fit_portal_on_surface(job_entity, *(double *)vector_11.m128_u64, AS(vec_f4, amount_6),
                                                          portals_data_242878[BYTE9(wide_26) == 0], *(double *)vector_38.m256_f32);
                                if (pointer_2 != &model_hash_2 && !(uint32)dot_product_3d_3)
                                    break;
                                ++value_23;
                                ++pointer_5;
                            }
                            *(uint128 *)&job_entity[32] = wide_25;
                            *(Vec256 *)job_entity = vector_38;
                            dot_product_3d_3 = dot_product_3d((float *)&job_entity[36], portals_data_27b824) > 0.80000001;
                        LABEL_102:
                            time_microseconds_2 = get_time_microseconds_16d229() - value_108;
                            text = "hit";
                            portals_int_2f1fd0 = time_microseconds_2;
                            if (pointer_2 != &model_hash_2) {
                                text = "under somebody";
                                if (AT(uint8, value_110, 48) == 2)
                                    text = "under a car";
                            }
                            value_6 = (uint32)value_13;
                            HIGH32(amount_7) = 0;
                            *(float *)&amount_7 = 100.0 * *(float *)&job_entity[36];
                            vector_41.m128_u64[0] = (uint32)(int)(float)(100.0 * *(float *)&job_entity[36]);
                            value_108 = (uint32)(int)(float)(100.0 * *(float *)&job_entity[40]);
                            value_110 = (uint32)(int)(float)(100.0 * *(float *)&job_entity[44]);
                            value_101 = value_23;
                            value_24 = BYTE9(wide_26);
                            write_log_line("portal %d: %s at %d %d %d cm, normal %d %d %d, flat %d, fit %d size %d, %u rays %u us",
                                           value_13, text, (int)(float)(100.0 * *(float *)&text_10),
                                           (int)(float)(100.0 * *((float *)&text_10 + 1)), (int)(float)(100.0 * dot_product_3d_9),
                                           (int)(float)(100.0 * *(float *)&job_entity[36]), (int)(float)(100.0 * *(float *)&job_entity[40]),
                                           (int)(float)(100.0 * *(float *)&job_entity[44]), BYTE9(wide_26), dot_product_3d_3, value_101,
                                           portal_raycast_count, time_microseconds_2);
                            if ((uint32)dot_product_3d_3) {
                                if (pointer_2 == &model_hash_2 && !value_24) {
                                    pointer_6 = (uint64 *)((char *)&long_2f1ef8 + 92 * ((uint32)value_13 ^ 1LL));
                                    if (*((uint8 *)pointer_6 + 84)) {
                                        if (!*((uint8 *)pointer_6 + 85)) {
                                            text_1 = (char *)pointer_6 + 36;
                                            value_6 = (int64)pointer_6 + 36;
                                            if (dot_product_3d((float *)&job_entity[36], (float *)pointer_6 + 9) > 0.99989998) {
                                                value_107 = v_subps((Vec128) * (uint64 *)job_entity, (Vec128)*pointer_6).m128_u64[0];
                                                vector_12 = (Vec128) * (uint32 *)&job_entity[8];
                                                amount_60 = *(float *)&job_entity[8] - *((float *)pointer_6 + 2);
                                                vector_12.m128_f32[0] = dot_product_3d((float *)&value_107, (float *)pointer_6 + 6);
                                                value_6 = (int64)pointer_6 + 36;
                                                vector_41 = vector_12;
                                                dot_product_3d_4 = dot_product_3d((float *)&value_107, (float *)pointer_6 + 9);
                                                wide_6 = *((uint128 *)pointer_6 + 2);
                                                amount_8 = vector_41.m128_f32[0];
                                                wide_7 = *(uint128 *)pointer_6;
                                                value_26 = 0;
                                                *(uint128 *)&vector_37.m256_f32[4] = *((uint128 *)pointer_6 + 1);
                                                wide_24 = wide_6;
                                                *(uint128 *)vector_37.m256_f32 = wide_7;
                                                LOW32(amount_9) = vector_41.m128_i32[0] ^ 0x80000000;
                                                while (value_26 != 3) {
                                                    *(uint64 *)&amount_7 = *(uint32 *)&text_1[4 * value_26 - 12];
                                                    *(float *)&amount_7 = (float)(AS_FLOAT(LOW32(dot_product_3d_4) ^ 0x80000000) *
                                                                                  *(float *)&text_1[4 * value_26]) +
                                                                          (float)((float)(amount_9 * *(float *)&amount_7) +
                                                                                  *(float *)&job_entity[4 * value_26]);
                                                    vector_37.m256_f32[value_26] = *(float *)&amount_7;
                                                    *((uint32 *)&text_8 + value_26++) = LOW32(amount_7);
                                                }
                                                if ((float)(amount_8 * amount_8) < 0.0625 &&
                                                    (float)(dot_product_3d_4 * dot_product_3d_4) < 0.00039999999) {
                                                    value_6 = 0;
                                                    LOW32(amount_10) = vector_40.m128_i32[1];
                                                    HIGH32(amount_10) = vector_40.m128_i32[1];
                                                    if ((uint32)fit_portal_on_surface(&vector_37, *(double *)vector_40.m128_u64,
                                                                                      AS(vec_f4, amount_10), 0.050000001, amount_7)) {
                                                        if (vector_37.m256_f32[0] == *(float *)&text_8 &&
                                                            vector_37.m256_f32[1] == *((float *)&text_8 + 1) &&
                                                            vector_37.m256_f32[2] == amount_58) {
                                                            *(uint128 *)&job_entity[32] = wide_24;
                                                            *(Vec256 *)job_entity = vector_37;
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                                value_1 = entity_11;
                                value_18 = 0;
                                ++portals_int_2f1fc8;
                                *(uint64 *)&job_entity[56] = vector_40.m128_u64[0];
                                BYTE8(wide_26) = 1;
                                HIGH32(wide_26) = portals_int_2f1fc8;
                                value_25 = 92 * value_13;
                                wide_1 = *(uint128 *)&job_entity[48];
                                wide_3 = *(uint128 *)&job_entity[16];
                                wide_2 = *(uint128 *)job_entity;
                                wide_5 = wide_26;
                                wide_4 = *(uint128 *)&job_entity[60];
                                *(uint128 *)((char *)&long_2f1ef8 + value_25 + 32) = *(uint128 *)&job_entity[32];
                                *(uint128 *)((char *)&long_2f1ef8 + 92 * value_13 + 48) = wide_1;
                                *(uint128 *)((char *)&long_2f1ef8 + value_25) = wide_2;
                                *(uint128 *)((char *)&long_2f1ef8 + 92 * value_13 + 16) = wide_3;
                                *(uint128 *)((char *)&long_2f1ef8 + value_25 + 60) = wide_4;
                                *(uint128 *)((char *)&long_2f1ef8 + 92 * value_13 + 76) = wide_5;
                                *((uint32 *)&long_2f1ef8 + value_13 + 49) = -1082130432;
                            } else {
                                *(uint128 *)&job_entity[32] = wide_25;
                                *(Vec256 *)job_entity = vector_38;
                                *(uint64 *)&job_entity[56] = 0x3E99999A3E99999ALL;
                                BYTE8(wide_26) = 1;
                                *(uint128 *)ymmword_2F1FF4.m256_f32 = wide_25;
                                *(uint128 *)&ymmword_2F1FF4.m256_f32[4] = *(uint128 *)&job_entity[48];
                                portals_block_2f1fd4 = vector_38;
                                *(uint128 *)&ymmword_2F1FF4.m256_f32[7] = *(uint128 *)&job_entity[60];
                                data_2f2020 = wide_26;
                                value_18 = 2;
                                value_1 = entity_11;
                            }
                            goto LABEL_110;
                        }
                    }
                    value_18 = 2;
                } else {
                    current_raycast_hit_position_xy = (Vec128)(uint64)raycast_hit_position_xy;
                    value_110 = entity;
                    pointer_2 = &model_hash_2;
                    vector_9 = v_mulps(current_raycast_hit_position_xy, current_raycast_hit_position_xy);
                    amount_5 = *(float *)&raycast_hit_position_z;
                    value_18 = 2;
                    if ((float)((float)(amount_5 * amount_5) +
                                (float)((float)(current_raycast_hit_position_xy.m128_f32[0] * current_raycast_hit_position_xy.m128_f32[0]) +
                                        vector_9.m128_f32[1])) >= 0.5)
                        goto LABEL_80;
                }
            }
        }
    LABEL_110:
        mark_portal_used(value_13 + 2 * (value_18 != 0));
        if (value_18) {
            text_2 = "No room for a portal here";
            if (value_18 == 1)
                text_2 = "Nothing in range";
            text_3 = translate_text(text_2);
            show_refusal_message(text_3);
        }
        goto LABEL_114;
    }
    return result;
}

// Unfreezes a stored entity and clears two portal flags.
int64 release_portal_frozen_entity(void) {
    int64 result;

    if (is_portal_entity_frozen && get_entity_from_handle(&portal_frozen_entity))
        call_native_with_arguments(NATIVE_SET_ENTITY_COMPLETELY_DISABLE_COLLISION, 4u, portal_frozen_entity, portals_long_2f2260, 1, 0);
    result = 0;
    is_portal_entity_frozen = 0;
    portal_frozen_stage[0] = 0;
    return result;
}

// Sets a mode word to 3 or 0 when the switch changes.
int64 set_portal_override_mode(int arg_1) {
    int64 result;

    result = (uint8)portals_byte_2f2270;
    if (arg_1 != (uint8)portals_byte_2f2270) {
        portals_byte_2f2270 = arg_1;
        result = 3 * (uint32)(arg_1 != 0);
        portal_override_mode = 3 * (arg_1 != 0);
    }
    return result;
}

// Removes both portal records, their sounds and attached objects.
void clear_both_portals() {
    uint64 i;
    int lock_spinlock;

    for (i = 0; i < 76; i += 38LL) {
        if (LOW8(portal_records[i + 1])) {
            lock_spinlock = try_lock_spinlock(&portal_pair_state);
            BYTE1(portal_records[i + 1]) = 0;
            portal_records[i] = 0;
            if (lock_spinlock)
                portal_pair_state = 0;
            if (LOW8(portal_records[i + 1]) == 2) {
                if (get_entity_from_handle(&portal_records[i + 2]))
                    delete_entity_by_handle((int128 *)&portal_records[i + 2]);
            }
            release_portal_native_handle((int64)&portal_records[i]);
            *(uint128 *)&portal_records[i + 2] = 0u;
            LOW8(portal_records[i + 1]) = 0;
        }
    }
}

// Turns off the temporary invincibility given by the portals.
int64 end_portal_invincibility(int64 arg_1) {
    int64 result;

    if (is_portal_invincibility_on && !is_player_control_blocked)
        result = set_player_invincible(arg_1, 0);
    portal_invincibility_time_left = 0;
    is_portal_invincibility_on = 0;
    return result;
}

// Zeroes a portal's timer when it has gone negative.
int64 reset_negative_portal_timer(uint32 arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = arg_1;
    if (*((uint8 *)&long_2f1ef8 + 92 * arg_1 + 84)) {
        if (*((float *)&long_2f1ef8 + arg_1 + 49) < 0.0)
            *((uint32 *)&long_2f1ef8 + arg_1 + 49) = 0;
    }
    return result;
}

// Releases a portal record's native handle if one is held.
int64 release_portal_native_handle(int64 arg_1) {
    int64 result, text;
    Vec256 vector_1;

    result = AT(uint32, arg_1, 32);
    memset(&vector_1, 0, sizeof(vector_1));
    text = result;
    if (AT(uint8, arg_1, 6))
        result = call_native_guarded(NATIVE_RELEASE_OUTFIT_COLLECTION, &text, 1u, &vector_1);
    AT(uint8, arg_1, 6) = 0;
    return result;
}

// Stores the current frame for a portal.
int64 mark_portal_used(uint32 arg_1) {
    int64 result;

    result = arg_1;
    data_2f2290[arg_1] = menu_frame_counter | 1;
    return result;
}

// Probes around a hit point to find a flat spot large enough for a portal.
int64 fit_portal_on_surface(int64 *pointer_1, int arg_1, vec_f4 vector_1_in, float amount_1, float amount_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_2, raycast_portal_surface_2, value_9, value_12, value_13;
    Vec128 vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_11, vector_12, vector_13, vector_14;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, dot_product_3d_2, amount_11, amount_12,
        amount_13, amount_14, amount_15;
    float amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 i, value_3, value_4, value_7, result, value_8, value_11;
    int32 value_5;
    bool value_6;
    Vec128 vector_10;
    uint64 value_10, value_14;
    float buffer_1[3];
    float buffer_2[3];
    float buffer_3[3];
    uint32 buffer_4[3];
    uint64 buffer_5[6];

    value_1 = *((uint32 *)pointer_1 + 2);
    value_12 = arg_1;
    value_9 = value_1;
    value_8 = *pointer_1;
    amount_17 = amount_2 + 0.050000001;
    value_2 = 0;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] + 0.045000002;
    amount_3 = amount_1 + 0.045000002;
    vector_1.m128_f32[1] = amount_1;
    vector_3.m128_i32[0] = 1058642330;
    vector_3.m128_i32[1] = 1058642330;
    vector_3.m128_i32[2] = 1058642330;
    vector_3.m128_i32[3] = 1058642330;
    amount_22 = portals_data_243f18[arg_1 == 0];
    amount_18 = amount_3;
    wide_1 = 0x40000000u;
    vector_13 = vector_2;
    *(float *)&wide_1 = (float)(amount_2 * 2.0) + 0.1;
    LOW32(wide_2) = 0x80000000;
    DWORD1(wide_2) = 0x80000000;
    DWORD2(wide_2) = 0x80000000;
    HIGH32(wide_2) = 0x80000000;
    vector_4 = v_addps(vector_1, vector_3);
    vector_12 = v_mulps(vector_4, vector_4);
    vector_14 = AS(Vec128, 0u);
    LOW32(amount_4) = wide_1 ^ 0x80000000;
    wide_9 = *(uint128 *)&vector_2 ^ wide_2;
    wide_11 = wide_1 ^ wide_2;
    while (2) {
        if (value_2 == 16)
            return 0;
        LOW32(amount_5) = v_movshdup(vector_14).m128_u32[0];
        value_14 = 0;
        buffer_5[0] = 0;
        value_13 = value_2;
        for (i = 0; i != 3; ++i) {
            amount_6 = amount_17;
            amount_7 = (float)(amount_5 * *((float *)pointer_1 + i + 6)) +
                       (float)((float)(vector_14.m128_f32[0] * *((float *)pointer_1 + i + 3)) + *((float *)&value_8 + i));
            *((float *)pointer_1 + i) = amount_7;
            *(float *)&buffer_4[i] = (float)(amount_6 * *((float *)pointer_1 + i + 9)) + amount_7;
        }
        value_3 = 0;
        value_11 = 0;
        amount_19 = *(float *)buffer_4;
        amount_20 = *(float *)&buffer_4[1];
        amount_21 = *(float *)&buffer_4[2];
        while (value_3 != 12) {
            vector_5 = (Vec128)data_27b840[value_3];
            LOW32(wide_4) = vector_5.m128_i32[1];
            DWORD1(wide_4) = HIGH32(data_27b840[value_3]);
            DWORD2(wide_4) = vector_5.m128_i32[3];
            HIGH32(wide_4) = vector_5.m128_i32[3];
            wide_3 = wide_4;
            wide_5 = wide_4;
            *(float *)&wide_5 = vector_5.m128_f32[1] * -0.12;
            if ((uint32)(value_3 - 7) >= 5)
                wide_5 = 0u;
            if (value_12)
                wide_5 = 0u;
            wide_6 = wide_5;
            *(float *)&wide_6 = *(float *)&wide_5 + amount_18;
            amount_8 = vector_5.m128_f32[0] * vector_13.m128_f32[0];
            value_4 = 0;
            amount_9 = vector_5.m128_f32[1] * *(float *)&wide_6;
            while (value_4 != 3) {
                amount_10 = (float)(amount_9 * *((float *)pointer_1 + value_4 + 6)) +
                            (float)((float)(amount_8 * *((float *)pointer_1 + value_4 + 3)) + *(float *)&buffer_4[value_4]);
                buffer_2[value_4] = amount_10;
                buffer_3[value_4] = (float)(amount_4 * *((float *)pointer_1 + value_4 + 9)) + amount_10;
                ++value_4;
            }
            wide_8 = wide_6;
            vector_11 = vector_5;
            LOW32(wide_3) = sqrtf((float)(vector_5.m128_f32[0] * (float)(amount_8 * vector_13.m128_f32[0])) +
                                  (float)(vector_5.m128_f32[1] * (float)(*(float *)&wide_6 * amount_9)));
            wide_10 = wide_3;
            if ((uint32)raycast_portal_surface(buffer_4, buffer_2, &amount_14, buffer_1)) {
                value_5 = wide_10;
                amount_4 = *(float *)&wide_11;
                vector_6.m128_f32[0] =
                    (float)(*(float *)&wide_10 - sqrtf((float)((float)(amount_16 - amount_21) * (float)(amount_16 - amount_21)) +
                                                       (float)((float)((float)(amount_14 - amount_19) * (float)(amount_14 - amount_19)) +
                                                               (float)((float)(amount_15 - amount_20) * (float)(amount_15 - amount_20))))) +
                    0.02;
                if (vector_6.m128_f32[0] <= 0.0)
                    goto LABEL_24;
            LABEL_20:
                LOW32(wide_7) = 0x80000000;
                DWORD1(wide_7) = 0x80000000;
                DWORD2(wide_7) = 0x80000000;
                HIGH32(wide_7) = 0x80000000;
                vector_6.m128_i32[1] = vector_6.m128_i32[0];
                vector_6.m128_i32[2] = vector_6.m128_i32[0];
                vector_6.m128_i32[3] = vector_6.m128_i32[0];
                value_7 = 0;
                vector_7.m128_i32[0] = value_5;
                vector_7.m128_i32[1] = value_5;
                vector_7.m128_i32[2] = value_5;
                vector_7.m128_i32[3] = value_5;
                value_10 = v_mulps(v_divps(v_mulps(v_unpcklps((Vec128)wide_9, (Vec128)(wide_7 ^ wide_8)), vector_11), vector_7), vector_6)
                               .m128_u64[0];
                while (value_7 != 2) {
                    amount_11 = *((float *)&value_10 + value_7);
                    amount_12 = minf(amount_11, *((float *)&buffer_5[-1] + value_7));
                    amount_13 = maxf(amount_11, *((float *)buffer_5 + value_7));
                    *((float *)&buffer_5[-1] + value_7) = amount_12;
                    *((float *)buffer_5 + value_7++) = amount_13;
                }
                value_11 = 1;
                goto LABEL_24;
            }
            raycast_portal_surface_2 = raycast_portal_surface(buffer_2, buffer_3, &amount_14, buffer_1);
            vector_6.m128_i32[0] = 1041194025;
            amount_4 = *(float *)&wide_11;
            value_5 = wide_10;
            if (!raycast_portal_surface_2)
                goto LABEL_20;
            dot_product_3d_2 = dot_product_3d(buffer_1, (float *)pointer_1 + 9);
            value_5 = wide_10;
            amount_4 = *(float *)&wide_11;
            value_6 = amount_22 <= dot_product_3d_2;
            vector_6.m128_i32[0] = 1041194025;
            if (!value_6)
                goto LABEL_20;
        LABEL_24:
            ++value_3;
        }
        if (!(uint32)value_11)
            return 1;
        result = 0;
        vector_8 = v_addps((Vec128)value_14, (Vec128)buffer_5[0]);
        if ((float)((float)(vector_8.m128_f32[0] * vector_8.m128_f32[0]) + AS_FLOAT(v_mulps(vector_8, vector_8).m128_i32[1])) >=
            0.0000099999997) {
            vector_14 = v_addps(vector_14, vector_8);
            vector_9 = v_cmpltps(vector_12, v_mulps(vector_14, vector_14));
            vector_10 = (Vec128)v_shufps(vector_9, vector_9, 80);
            if (v_testpdz(vector_10, vector_10)) {
                value_2 = value_13 + 1;
                continue;
            }
        }
        return result;
    }
}

// Raycasts and returns the hit point and surface normal.
int64 raycast_portal_surface(int64 text, int64 model_hash, int64 arg_1, int64 arg_2) {
    uint32 value_1;
    int value_2;
    int64 text_2;

    ++portal_raycast_count;
    value_1 = 0;
    value_2 = 17;
    if (!portals_byte_2f2274)
        value_2 = 0;
    if ((uint32)cast_ray(text, model_hash, value_2, portals_long_2f2280, (int)&text_2, 0)) {
        *(uint64 *)arg_1 = text_2;
        AT(uint32, arg_2, 8) = raycast_hit_position_z;
        *(uint64 *)arg_2 = raycast_hit_position_xy;
        return 1;
    }
    return value_1;
}

// Checks both portal records are in the placed state.
int64 are_both_portals_placed(void) {
    return ((uint8)portals_byte_2d1024 ^ 2 | (uint8)portals_byte_2d10bc ^ 2) == 0;
}

// Probably: creates the indexed portal object at a raised position if it does not exist yet.
int64 ensure_portal_object(uint32 arg_1, int arg_2, int64 text) {
    int64 value_1, value_3, value_4, value_5, text_2;
    uint32 value_2;
    float amount_1;
    int128 *pointer_1;

    value_1 = arg_1;
    pointer_1 = &preview_object_handles[value_1];
    if (arg_2) {
        if (get_entity_from_handle(&preview_object_handles[value_1])) {
            return 1;
        } else {
            *pointer_1 = 0u;
            value_3 = *(uint64 *)text;
            text_2 = *(uint64 *)text;
            amount_1 = AT(float, text, 8) + 100.0;
            if (!portal_object_index) {
                value_4 = 16 * (uint32)portals_data_2403c4[arg_1];
                value_5 = *(uint64 *)((char *)&data_279520 + value_4);
                if (!(menu_frame_counter % 0xFu)) {
                    if ((uint32)queue_object_spawn(*(uint64 *)((char *)&data_279520 + value_4), (int64)&text_2, 0, 0,
                                                   &data_2792d0[*(uint16 *)((char *)&data_279520 + value_4 + 8)])) {
                        portal_object_index = arg_1 + 1;
                        long_2f4a28 = value_5;
                        portal_object_slot_cursor = spooner_slot_cursor;
                        int_2f4a34 = 0;
                        portal_object_position = value_3;
                    }
                }
            }
            return 0;
        }
    } else {
        value_2 = 0;
        if (*pointer_1 != 0)
            delete_preview_object(arg_1);
    }
    return value_2;
}

// Positions one of the two portals at a mirrored offset and heading from the player.
int64 place_portal_beside_player(uint32 arg_1, float amount_1, float amount_2, float amount_3, float amount_4) {
    float amount_5, amount_6, amount_7, amount_8, amount_9;
    int value_1;
    double atan2_approx_2;

    if (byte_2cb5da) {
        amount_5 = (float)(*(float *)&portal_forward_vector * amount_3) - (float)(*((float *)&portal_forward_vector + 1) * amount_4);
        amount_6 = (float)(amount_4 * *(float *)&portal_forward_vector) + (float)(amount_3 * *((float *)&portal_forward_vector + 1));
        value_1 = 1070141402;
    } else {
        amount_5 = (float)(*(float *)&portal_forward_vector * amount_4) + (float)(amount_3 * *((float *)&portal_forward_vector + 1));
        amount_6 = (float)(amount_4 * *((float *)&portal_forward_vector + 1)) - (float)(amount_3 * *(float *)&portal_forward_vector);
        value_1 = 0;
    }
    amount_8 = amount_5;
    amount_9 = *(float *)&value_1;
    atan2_approx_2 = AS(double, atan2_approx(AS(vec_f4, AS_DOUBLE(*(uint64 *)&amount_3 ^ 0x8000000080000000LL)), AS(vec_f4, amount_4)));
    *((float *)&portal_placement_data + arg_1) = amount_1;
    *((float *)&portal_placement_data + arg_1 + 2) = amount_2;
    amount_7 = *(float *)&portal_base_height;
    *((uint32 *)&portal_placement_data + arg_1 + 4) = portal_base_height;
    *((float *)&portal_placement_data + arg_1 + 6) = amount_3;
    *((float *)&portal_placement_data + arg_1 + 8) = amount_4;
    *((uint8 *)&portal_placement_data + arg_1 + 64) = 1;
    return set_entity_position(&preview_object_handles[arg_1], amount_1 - amount_8, amount_2 - amount_6, amount_7 - *(float *)&int_2cb5c8,
                               *(float *)&atan2_approx_2 + amount_9);
}

// ============================================================================
//  Drawing Portals
// ============================================================================

// Draw job that sets up and renders the extra view through one of up to four portals.
int64 draw_portal_view_job(int64 arg_1, uint8 arg_2, int64 arg_3, int64 arg_4) {
    uint64 value_1, value_19;
    int64 value_2, value_3, value_4, current_portal_draw_job_info, value_5, value_6, value_7, value_8, value_10, value_11, value_12,
        value_13, value_14, value_15;
    int64 value_17, value_18, value_20, value_24, value_28, current_portal_draw_job_info_2, value_29, value_30, value_31,
        current_portal_view_phase_pointer;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    double amount_1, amount_2;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    bool value_9;
    uint32 i;
    uint8 value_21, value_34;
    uint16 value_22, value_23, value_32, value_33;
    int32 value_25, value_26;
    int value_27;
    Vec256 vector_1;
    char *text_1;
    uint32 (*value_16)(int64, uint64, Vec256 *, double);
    uint32 *pointer_1;
    uint32 buffer_1[3];

    value_1 = __readfsqword(0);
    value_2 = 0;
    value_3 = arg_1;
    value_4 = (uint32)arg_2 - 1;
    if ((uint32)value_4 < 4)
        value_2 = portal_view_buffers + 394208 * value_4;
    value_30 = portal_view_buffers + 394208 * value_4;
    value_31 = value_2;
    current_portal_draw_job_info = portal_draw_job_info;
    value_5 = 1840LL * *(uint8 *)(value_1 - 324);
    value_6 = arg_1 + AT(int, portal_draw_job_info, 44);
    wide_1 = *(uint128 *)(value_5 + value_6 + 192);
    wide_2 = *(uint128 *)(value_5 + value_6 + 224);
    value_7 = value_6 + value_5;
    *(uint128 *)&vector_1.m256_f32[4] = *(uint128 *)(value_5 + value_6 + 208);
    wide_6 = wide_2;
    *(uint128 *)vector_1.m256_f32 = wide_1;
    *(uint64 *)&amount_1 = *(uint32 *)(value_5 + value_6 + 128);
    *(uint64 *)&amount_2 = *(uint32 *)(value_5 + value_6 + 148);
    value_8 = 4;
    while (value_8 != 16) {
        amount_3 = *((float *)&current_portal_draw_job_info_2 + value_8 + 1);
        amount_4 = *((float *)&current_portal_draw_job_info_2 + value_8);
        amount_5 = *((float *)&value_29 + value_8);
        value_9 = 0;
        amount_6 = (float)((float)(amount_5 * amount_5) + (float)((float)(amount_4 * amount_4) + (float)(amount_3 * amount_3))) + -1.0;
        if ((float)(amount_6 * amount_6) < 0.000099999997) {
            arg_3 = 0;
            if (value_8 != 12)
                arg_3 = value_8;
            value_8 += 4;
            amount_7 = (float)(amount_5 * vector_1.m256_f32[arg_3 + 2]) +
                       (float)((float)(amount_4 * vector_1.m256_f32[arg_3]) + (float)(amount_3 * vector_1.m256_f32[arg_3 + 1]));
            if ((float)(amount_7 * amount_7) < 0.000099999997)
                continue;
        }
        goto LABEL_15;
    }
    value_9 = 0;
    if (*(float *)&amount_1 > 0.1 && *(float *)&amount_1 < 200.0 && *(float *)&amount_2 > 0.1 && *(float *)&amount_2 < 200.0)
        value_9 = AT(uint8, value_7, 1812) == 1;
LABEL_15:
    portals_int_2cd550 += !value_9;
    if (portal_view_phase_pointer | value_31) {
        if (value_9 && portal_draw_flags != 0) {
            value_29 = value_4;
            value_10 = AT(uint32, portal_draw_job_info, 32);
            value_11 = AT(uint32, portal_draw_job_info, 40);
            current_portal_view_phase_pointer = portal_view_phase_pointer;
            game_15F6070(arg_1, value_10, value_11, amount_2, amount_1);
            game_15E6BB0(value_7);
            value_12 = *(uint64 *)(value_1 - 40);
            value_13 = AT(uint32, current_portal_draw_job_info, 36);
            current_portal_draw_job_info_2 = current_portal_draw_job_info;
            game_15F5120(value_12, value_13);
            game_15EBC30(0);
            value_14 = *(uint64 *)(value_1 - 40);
            value_15 = *(uint64 *)(value_1 - 32);
            if (value_14 && value_15 == value_7) {
                text_1 = (char *)0x121E8LL + value_14;
                if ((uint32)memcmp((char *)0x121E8LL + value_14, (uint64 *)(value_15 + 1816), 0x18u)) {
                    *((uint64 *)text_1 + 2) = AT(uint64, value_15, 1832);
                    *(uint128 *)text_1 = AT(uint128, value_15, 1816);
                    AT(uint64, value_14, 74672) =
                        ((uint8)((uint32)memcmp((char *)0x121E8LL + value_14, (uint64 *)(value_14 + 74328), 0x18u) != 0) << 27) |
                        AT(uint64, value_14, 74672) & 0xFFFFFFFFF7FFFFFFLL;
                }
                value_34 = AT(uint8, value_14, 74268);
                value_33 = AT(uint16, value_14, 74270);
                wide_3 = AT(uint128, value_14, 74176);
                value_32 = AT(uint16, value_14, 74280);
                value_16 = (uint32 (*)(int64, uint64, Vec256 *, double))current_portal_view_phase_pointer;
                wide_4 = wide_3;
                if (current_portal_view_phase_pointer) {
                    for (i = 0; i != 8; ++i) {
                        *(uint64 *)&wide_6 = 0;
                        memset(&vector_1, 0, sizeof(vector_1));
                        if (!value_16(value_15, i, &vector_1, 0.0))
                            break;
                        amount_8 = vector_1.m256_f32[2];
                        if (LOW_INT32(vector_1.m256_f32[2]) >= 4) {
                            amount_9 = vector_1.m256_f32[3];
                            if ((LOW8(vector_1.m256_f32[3]) & 0x20) != 0) {
                                value_17 = wide_6;
                                if ((uint16)(AT(uint16, wide_6, 18) - 1) < (*(uint64 *)GAME_EBBBC50)) {
                                    AT(uint8, value_14, 74020) = 1;
                                    game_63F890(value_14, 0, value_17, 0xFFFFFFFFFFFFLL, 131);
                                }
                                setup_portal_view_camera(value_14, (*(uint64 *)GAME_DAFABE0), (*(uint64 *)GAME_C31A428));
                                amount_8 = vector_1.m256_f32[2];
                                amount_9 = vector_1.m256_f32[3];
                            }
                            buffer_1[0] = 0;
                            *(float *)&buffer_1[1] = amount_8;
                            *(float *)&buffer_1[2] = amount_9;
                            wide_5 = *(uint128 *)&vector_1.m256_f32[4];
                            value_27 = 0;
                            value_28 = wide_6;
                            prepare_portal_viewport(value_14, value_15, buffer_1, *(int64 *)vector_1.m256_f32);
                            if ((LOW8(vector_1.m256_f32[3]) & 0x20) != 0)
                                game_15EBC30(0);
                        }
                        value_16 = (uint32 (*)(int64, uint64, Vec256 *, double))current_portal_view_phase_pointer;
                    }
                }
                value_18 = value_15;
                current_portal_view_phase_pointer = value_3;
                if (value_31) {
                    value_19 = 0;
                    pointer_1 = (uint32 *)(value_31 + 32);
                    value_20 = value_30 + 992;
                    while (value_19 < AT(uint32, value_30, 4) && value_19 < 0x18) {
                        prepare_portal_viewport(value_14, value_18, pointer_1, value_20 + 24LL * *pointer_1);
                        ++value_19;
                        pointer_1 += 10;
                    }
                }
                value_21 = value_34;
                if (AT(uint8, value_14, 74268) != value_34) {
                    AT(uint8, value_14, 74268) = value_34;
                    AT(uint64, value_14, 74672) =
                        ((uint8)(*((uint8 *)0x1228CLL + value_14) != value_21) << 19) | AT(uint64, value_14, 74672) & 0xFFFFFFFFFFF7FFFFLL;
                }
                value_22 = value_33;
                value_23 = value_32;
                value_3 = current_portal_view_phase_pointer;
                if (AT(uint16, value_14, 74270) != value_33) {
                    AT(uint16, value_14, 74270) = value_33;
                    AT(uint64, value_14, 74672) = ((uint8)(*(uint16 *)((char *)0x1228ELL + value_14) != value_22) << 20) |
                                                  AT(uint64, value_14, 74672) & 0xFFFFFFFFFFEFFFFFLL;
                }
                if (AT(uint16, value_14, 74280) != value_23) {
                    AT(uint16, value_14, 74280) = value_23;
                    AT(uint64, value_14, 74672) =
                        ((uint8)(AT(uint16, value_14, 74392) != value_23) << 21) | AT(uint64, value_14, 74672) & 0xFFFFFFFFFFDFFFFFLL;
                }
                amount_2 = *(double *)&wide_4;
                AT(uint128, value_14, 74176) = wide_3;
                AT(uint64, value_14, 74672) |= 0x4000000uLL;
                split_position_into_sector(&vector_1, &portals_data_2469b8);
                game_1D678A0(value_18, &vector_1);
                AT(uint8, value_18, 1813) = 1;
                if (*((uint8 *)0x1222CLL + value_14) == 1)
                    *((uint8 *)0x1222CLL + value_14) = 0;
            }
            ++portals_int_2cd540;
            portals_int_2cd54c = (*(uint64 *)GAME_EB99614);
            current_portal_draw_job_info = current_portal_draw_job_info_2;
            value_4 = value_29;
        }
        if (value_31) {
            value_24 = 394208LL * (int)value_4;
            value_25 = *(uint32 *)(portal_view_buffers + value_24 + 12);
            do {
                if (!value_25)
                    break;
                arg_3 = portal_view_buffers;
                value_4 = (uint32)(value_25 - 1);
                value_26 = value_25;
                value_25 = atomic_compare_exchange((volatile int32 *)(portal_view_buffers + value_24 + 12), value_4, value_25);
            } while (value_26 != value_25);
        }
    }
    return (*(int64(**)(int64, int64, int64, double, double))(current_portal_draw_job_info + 16))(value_3, value_4, arg_3, amount_2,
                                                                                                  amount_1);
}

// Returns a short decaying curve value from elapsed time.
float compute_portal_pulse(vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2;
    float amount_1;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] / 0.18000001;
    vector_2 = (Vec128)0x3F800000u;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    amount_1 = v_andnps(v_cmpltss(vector_1, (Vec128)0), vector_2).m128_f32[0];
    vector_1.m128_f32[0] = (float)(1.0 - amount_1) * (float)((float)(amount_1 * 0.60000002) + 1.0);
    return vector_1.m128_f32[0];
}

// Draws one portal's surface, rim and light.
int64 draw_portal(uint32 arg_1, uint128 *pointer_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_21, vector_22;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    int64 result, i, value_2, value_3, value_5, value_10, value_11, value_12, value_15, value_16, value_17, value_18, value_19, value_20;
    int64 value_21, value_23, current_portal_draw_data;
    float amount_1, amount_2, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    float amount_17, amount_18, amount_19, amount_20, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27, amount_28,
        amount_29, amount_30, amount_31;
    float amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41, amount_42,
        amount_43, amount_44, amount_45;
    float amount_46, amount_47, amount_48, amount_49;
    int value_1, value_4, value_7, value_8, value_9, value_22;
    double amount_3, amount_4, amount_21;
    uint64 value_6, value_13, value_14, value_24;
    Vec256 vector_20;
    uint32 value_25;
    float *pointer_2;
    char *text_1;
    uint64 *pointer_3;
    uint8 buffer_1[28];
    uint32 buffer_2[3];
    float buffer_3[3];
    uint32 buffer_4[2];
    uint128 *pointer_4;

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    wide_2 = pointer_1[1];
    wide_1 = *pointer_1;
    wide_4 = pointer_1[3];
    wide_3 = pointer_1[2];
    wide_6 = *(uint128 *)((char *)pointer_1 + 76);
    wide_5 = *(uint128 *)((char *)pointer_1 + 60);
    result = portal_draw_data;
    pointer_4 = pointer_1;
    current_portal_draw_data = portal_draw_data;
    *(uint128 *)&buffer_1[12] = wide_5;
    wide_10 = wide_6;
    wide_9 = wide_3;
    *(uint128 *)buffer_1 = wide_4;
    *(uint128 *)vector_20.m256_f32 = wide_1;
    *(uint128 *)&vector_20.m256_f32[4] = wide_2;
    if (portal_draw_data) {
        get_world_position(GAME_DC269A0, buffer_3);
        pointer_2 = (float *)pointer_4;
        for (i = 0; i != 3; ++i) {
            amount_1 = buffer_3[i] - pointer_2[i];
            vector_20.m256_f32[i] = 0.0;
            buffer_3[i] = amount_1;
        }
        vector_2.m128_f32[0] = pointer_2[20];
        vector_2.m128_i32[1] = vector_2.m128_i32[0];
        vector_2.m128_i32[2] = vector_2.m128_i32[0];
        vector_2.m128_i32[3] = vector_2.m128_i32[0];
        value_1 = 0;
        amount_2 = 0.0;
        value_25 = arg_1;
        value_20 = arg_1;
        text_1 = (char *)&portals_data_27b8b0 + 36 * arg_1;
        wide_11 = *(uint32 *)buffer_1;
        value_23 = current_portal_draw_data + 12;
        amount_40 = (float)(vector_2.m128_f32[0] * 0.16) + 0.60000002;
        value_13 = v_mulps(vector_2, (Vec128)portals_block_241600).m128_u64[0];
        vector_3 = (Vec128)0x3FA66666u;
        amount_41 = (float)((float)(vector_2.m128_f32[0] * -0.23) + 6.2831855) + 2.0999999;
        vector_4.m128_i32[0] = 1050253722;
        vector_4.m128_i32[1] = 1050253722;
        vector_4.m128_i32[2] = 1050253722;
        vector_4.m128_i32[3] = 1050253722;
        amount_44 = (float)((float)portals_int_2c9040 * 0.0099999998) + -1.0;
        amount_42 = *(float *)&buffer_1[4];
        vector_5 = (Vec128) * (uint32 *)buffer_1;
        vector_5.m128_f32[0] = *(float *)buffer_1 / 0.94999999;
        vector_3.m128_i32[0] = minf(1.3, *(float *)buffer_1 / 0.94999999);
        vector_5.m128_i32[0] = v_blendvps(vector_3, vector_4, v_cmpltss(vector_5, (Vec128)0x3E99999Au)).m128_u32[0];
        amount_3 = 0.0;
        amount_36 = vector_5.m128_f32[0];
        *(uint64 *)&amount_4 = 1065353216;
        LOW32(amount_37) = *(uint32 *)buffer_1 ^ 0x80000000;
        while (LOW32(amount_2) != 65) {
            vector_22.m128_i32[0] = LOW32(amount_3);
            pointer_3 = &value_14;
            value_2 = 0;
            amount_49 = *(float *)&amount_4;
            *(float *)buffer_4 = amount_40;
            *(float *)&buffer_4[1] = amount_41;
            value_24 = value_13;
            while (value_2 != 4) {
                vector_6 = (Vec128)(uint32)buffer_4[value_2];
                vector_7 = vector_6;
                vector_7.m128_f32[0] = vector_6.m128_f32[0] / 6.2831855;
                *(float *)&buffer_4[value_2] = vector_6.m128_f32[0] - (float)(6.2831855 * v_roundss(vector_7, vector_7, 9).m128_f32[0]);
                ((void (*)())compute_sine_cosine)(pointer_3, (char *)pointer_3 + 4);
                ++value_2;
                ++pointer_3;
            }
            amount_5 = 0.0;
            if (LOW32(amount_2) != 64)
                amount_5 = vector_22.m128_f32[0];
            wide_7 = 0x3F800000u;
            if (LOW32(amount_2) != 64)
                wide_7 = LOW32(amount_49);
            wide_8 = wide_7;
            value_3 = 0;
            amount_45 = amount_5;
            amount_46 = *(float *)&wide_7;
            amount_6 = (float)(*(float *)&wide_7 * *(float *)&wide_7) - (float)(amount_5 * amount_5);
            amount_7 = amount_5 * (float)(*(float *)&wide_8 + *(float *)&wide_8);
            amount_8 = (float)(amount_6 * *(float *)&wide_7) - (float)(amount_5 * amount_7);
            amount_9 = (float)(amount_7 * *(float *)&wide_7) + (float)(amount_5 * amount_6);
            amount_10 = amount_5 * amount_42;
            amount_11 = *(float *)&wide_8 * amount_42;
            amount_12 =
                (float)((float)((float)((float)((float)(amount_8 * (float)((float)(amount_6 * amount_6) - (float)(amount_7 * amount_7))) -
                                                (float)((float)(amount_7 * (float)(amount_6 + amount_6)) * amount_9)) *
                                        *(float *)&value_16) +
                                (float)((float)((float)((float)(amount_7 * (float)(amount_6 + amount_6)) * amount_8) +
                                                (float)(amount_9 * (float)((float)(amount_6 * amount_6) - (float)(amount_7 * amount_7)))) *
                                        *((float *)&value_16 + 1))) *
                        0.017999999) +
                (float)((float)((float)((float)(amount_8 * *(float *)&value_15) + (float)(amount_9 * *((float *)&value_15 + 1))) *
                                0.050000001) +
                        (float)((float)((float)((float)(amount_6 * amount_38) - (float)(amount_7 * amount_39)) * 0.13) +
                                (float)((float)(0.23999999 * (float)((float)(*(float *)&wide_8 * *(float *)&value_14) +
                                                                     (float)(amount_5 * *((float *)&value_14 + 1)))) +
                                        1.0)));
            amount_13 = *(float *)&wide_8 * *(float *)&wide_11;
            amount_43 = (float)(amount_12 * 0.07) * amount_36;
            amount_14 = amount_43 * 0.60000002;
            while (value_3 != 3) {
                amount_15 = vector_20.m256_f32[value_3 + 3];
                amount_16 = vector_20.m256_f32[value_3 + 6];
                amount_17 = (float)(amount_14 * *(float *)&buffer_1[value_3 * 4 - 12]) +
                            (float)((float)(amount_10 * amount_16) + (float)((float)(amount_13 * amount_15) + vector_20.m256_f32[value_3]));
                amount_18 = (float)((float)(amount_5 * amount_37) * amount_15) + (float)(amount_11 * amount_16);
                amount_19 = buffer_3[value_3];
                *(float *)&buffer_4[value_3] = amount_18;
                *(float *)((char *)&value_14 + value_3 * 4) = amount_17;
                *(float *)&buffer_2[value_3++] = amount_19 - amount_17;
            }
            amount_48 = amount_2;
            amount_47 = (float)(amount_12 * 0.1) + 0.89999998;
            normalize_vector_16d80d(buffer_4);
            cross_product_16d853(buffer_4, buffer_2, &value_21);
            if (!(uint32)normalize_vector_16d80d(&value_21)) {
                value_22 = HIGH32(wide_9);
                value_21 = *(uint64 *)((char *)&wide_9 + 4);
            }
            cross_product_16d853(&value_21, buffer_4, buffer_2);
            amount_20 = amount_48;
            value_4 = 0;
            value_5 = value_23 + 24LL * value_1;
            while (value_4 != 9) {
                vector_8 = vector_1;
                vector_8.m128_f32[0] = (float)((float)((float)value_4 + (float)value_4) * 0.125) + -1.0;
                vector_8.m128_f32[0] =
                    vector_8.m128_f32[0] * (float)((float)(vector_8.m128_f32[0] * (float)(vector_8.m128_f32[0] * -0.5)) + 1.5);
                vector_9 = (Vec128)0x3F800000u;
                vector_10 = vector_8;
                amount_49 = vector_8.m128_f32[0];
                vector_10.m128_f32[0] = 1.0 - (float)(vector_8.m128_f32[0] * vector_8.m128_f32[0]);
                vector_9.m128_i32[0] = sqrtf(minf(1.0, vector_10.m128_f32[0]));
                vector_22 = v_andnps(v_cmpltss(vector_10, (Vec128)0), vector_9);
                vector_8.m128_f32[0] = absolute_float_16da5d(vector_8.m128_f32[0]);
                vector_11 = vector_8;
                vector_11.m128_f32[0] = vector_8.m128_f32[0] + -0.5;
                vector_21 = vector_8;
                *(uint64 *)&amount_21 = v_blendvps(vector_11, vector_8, v_cmpltss(vector_8, (Vec128)0x3F000000u)).m128_u64[0];
                *(float *)&amount_21 = *(float *)&amount_21 + *(float *)&amount_21;
                smoothstep_clamped(AS(vec_f4, amount_21));
                amount_22 = vector_21.m128_f32[0];
                amount_23 = amount_43;
                amount_24 = amount_47;
                value_6 = 0;
                amount_25 = (float)((float)(1.0 - vector_21.m128_f32[0]) * (float)((float)(1.0 - vector_21.m128_f32[0]) * amount_44)) + 1.0;
                while (value_6 != 12) {
                    *(float *)(value_5 + value_6 - 12) =
                        (float)(amount_23 * (float)((float)(amount_49 * *(float *)((char *)&value_21 + value_6)) +
                                                    (float)(vector_22.m128_f32[0] * *(float *)&buffer_2[value_6 / 4]))) +
                        *(float *)((char *)&value_14 + value_6);
                    amount_26 = *(float *)&text_1[value_6 + 12];
                    if (amount_22 >= 0.5) {
                        amount_28 = (float)(*(float *)&amount_21 * (float)(*(float *)&text_1[value_6 + 24] - amount_26)) + amount_26;
                    } else {
                        amount_27 =
                            (float)((float)((float)(*(float *)&text_1[value_6] - amount_26) * 0.0099999998) * (float)portals_int_2c9034) +
                            amount_26;
                        amount_28 = (float)(*(float *)&amount_21 * (float)(amount_26 - amount_27)) + amount_27;
                    }
                    AT(float, value_5, value_6) = amount_24 * (float)(amount_25 * amount_28);
                    value_6 += 4LL;
                }
                ++value_4;
                ++value_1;
                value_5 += 24;
            }
            *(uint64 *)&amount_3 = LOW32(amount_46);
            LOW32(amount_2) = LOW32(amount_20) + 1;
            *(uint64 *)&amount_4 = LOW32(amount_45);
            *(float *)&amount_4 = (float)(amount_46 * 0.99518472) + (float)(amount_45 * -0.098017097);
            *(float *)&amount_3 = (float)(0.99518472 * amount_45) + (float)(amount_46 * 0.098017097);
        }
        result = ((int64 (*)())submit_portal_geometry)(pointer_4, current_portal_draw_data, 512, get_quad_indices_row_eight, 1.0, 1.4,
                                                       amount_3, amount_4);
        if (value_25 < 2) {
            if (!is_portal_seen_recently(value_25)) {
                value_7 = 0;
                amount_47 = *((float *)pointer_4 + 20);
                amount_29 = 1.0;
                *(float *)&value_8 = 0.0;
                while (value_8 != 7) {
                    value_9 = 0;
                    amount_46 = *(float *)&value_8;
                    value_10 = value_23 + 24LL * value_7;
                    vector_21.m128_f32[0] = (float)value_8 / 6.0;
                    amount_30 = 0.0;
                    amount_45 = vector_21.m128_f32[0] *
                                (float)(vector_21.m128_f32[0] *
                                        (float)(vector_21.m128_f32[0] *
                                                (float)(vector_21.m128_f32[0] * (float)(vector_21.m128_f32[0] * 0.44999999))));
                    amount_31 = 1.0;
                    while (value_9 != 33) {
                        amount_32 = 0.0;
                        if (value_9 != 32) {
                            amount_32 = amount_30;
                            amount_29 = amount_31;
                        }
                        amount_44 = amount_29;
                        amount_43 = amount_32;
                        amount_49 = vector_21.m128_f32[0] * amount_29;
                        vector_22.m128_f32[0] = vector_21.m128_f32[0] * amount_32;
                        vector_12 = vector_1;
                        vector_12.m128_f32[0] = (float)(amount_47 * -0.11) +
                                                (float)((float)(vector_21.m128_f32[0] * 0.89999998) + (float)((float)value_9 * 0.03125));
                        compute_triangle_wave(AS(vec_f4, vector_12));
                        amount_48 = vector_12.m128_f32[0];
                        vector_13 = (Vec128)vector_22.m128_u32[0];
                        vector_13.m128_f32[0] = (float)(amount_47 * 0.07) +
                                                (float)((float)(amount_49 * 0.55000001) + (float)(vector_22.m128_f32[0] * 0.34999999));
                        compute_triangle_wave(AS(vec_f4, vector_13));
                        amount_48 = (float)(amount_48 * vector_21.m128_f32[0]) + (float)(vector_13.m128_f32[0] * 0.60000002);
                        vector_14 = (Vec128)LOW32(amount_49);
                        vector_14.m128_f32[0] = (float)(amount_47 * -0.050000001) +
                                                (float)((float)(vector_22.m128_f32[0] * 0.80000001) + (float)(amount_49 * -0.30000001));
                        compute_triangle_wave(AS(vec_f4, vector_14));
                        amount_29 = 1.0;
                        value_11 = -3;
                        vector_14.m128_f32[0] = (float)(vector_14.m128_f32[0] * 0.40000001) + amount_48;
                        amount_33 = vector_22.m128_f32[0] * amount_42;
                        vector_15 = vector_14;
                        vector_15.m128_f32[0] = (float)(vector_21.m128_f32[0] * amount_45) +
                                                (float)((float)(vector_14.m128_f32[0] * (float)(vector_14.m128_f32[0] * 0.2)) + 0.1);
                        amount_34 = amount_49 * *(float *)&wide_11;
                        while (value_11) {
                            *(float *)(value_10 + 4 * value_11) =
                                (float)(amount_33 * *(float *)&buffer_1[4 * value_11 - 12]) +
                                (float)((float)(amount_34 * vector_20.m256_f32[value_11 + 6]) + vector_20.m256_f32[value_11 + 3]);
                            vector_16 = vector_15;
                            vector_16.m128_f32[0] = vector_15.m128_f32[0] * (float)((float)(0.25 * *(float *)&text_1[4 * value_11 + 24]) +
                                                                                    (float)(0.75 * *(float *)&text_1[4 * value_11 + 36]));
                            vector_17 = (Vec128)0x3F800000u;
                            vector_17.m128_i32[0] = minf(1.0, vector_16.m128_f32[0]);
                            *(uint32 *)(value_10 + 4 * value_11++ + 12) =
                                v_andnps(v_cmpltss(vector_16, (Vec128)0LL), vector_17).m128_u32[0];
                        }
                        *(uint64 *)&amount_4 = LOW32(amount_43);
                        *(uint64 *)&amount_3 = 1065030847;
                        ++value_9;
                        ++value_7;
                        value_10 += 24;
                        amount_31 = (float)(amount_44 * 0.98078531) + (float)(amount_43 * -0.19509029);
                        amount_30 = (float)(0.98078531 * amount_43) + (float)(amount_44 * 0.19509029);
                    }
                    value_8 = LOW32(amount_46) + 1;
                }
                ((int64 (*)())submit_portal_geometry)(pointer_4, current_portal_draw_data, 192, get_quad_indices_row_32, 0.22, 1.0,
                                                      amount_3, amount_4);
            }
            vector_18.m128_i32[0] = 1060320051;
            vector_18.m128_i32[1] = 1060320051;
            vector_18.m128_i32[2] = 1060320051;
            vector_18.m128_i32[3] = 1060320051;
            value_12 = portals_data_27b8a0[3 * value_20 + 2];
            value_15 = portals_data_27b8a0[3 * value_20];
            value_16 = 110;
            value_17 = value_12;
            value_18 = 1085276160;
            value_19 = AS_UINT32(*((float *)pointer_4 + 16) * 5.0);
            amount_35 = (float)((float)(*((float *)pointer_4 + 13) * -0.40000001) * *((float *)pointer_4 + 8)) +
                        (float)((float)(*((float *)pointer_4 + 11) * 0.69999999) + *((float *)pointer_4 + 2));
            vector_19.m128_f32[0] = *((float *)pointer_4 + 13) * -0.40000001;
            vector_19.m128_f32[1] = vector_19.m128_f32[0];
            vector_19.m128_f32[2] = vector_19.m128_f32[0];
            vector_19.m128_f32[3] = vector_19.m128_f32[0];
            value_14 = v_fmadd213ps(vector_19, (Vec128) * ((uint64 *)pointer_4 + 3),
                                    v_fmadd213ps(vector_18, (Vec128) * (uint64 *)((char *)pointer_4 + 36), (Vec128) * (uint64 *)pointer_4))
                           .m128_u64[0];
            amount_38 = amount_35;
            amount_39 = 0.0;
            return call_native_no_result_buffer(NATIVE_DRAW_LIGHT_WITH_RANGE, &value_14, 7);
        }
    }
    return result;
}

// Fills a vertex batch from a callback and adds it to the draw list.
int64 submit_portal_geometry(float *pointer_1, int64 arg_1, uint32 arg_2, void (*pointer_2)(uint64, uint32 *), float amount_1,
                             float amount_2) {
    uint32 value_1;
    int64 result, value_2, value_3, value_4;
    float amount_3, amount_4, amount_5;
    int value_5, value_6, value_7;
    float *pointer_3;
    uint32 buffer_1[5];

    amount_5 = amount_2;
    value_1 = 0;
    result = allocate_vertex_batch(
        (uint32 *)((portal_view_buffers + 394208LL * portal_geometry_buffer_index) & ~((int64)portal_geometry_buffer_index >> 63)),
        4 * arg_2, pointer_1, 0, 0x10u,
        v_blendvps((Vec128)0x3F800000u,
                   v_blendvps((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164),
                              v_cmpltss((Vec128)(*(uint64 *)GAME_DB9B164), (Vec128)0x43480000u)),
                   v_cmpltss((Vec128)0x3F800000u, (Vec128)(*(uint64 *)GAME_DB9B164)))
                .m128_f32[0] *
            (float)(amount_2 * (float)(amount_1 * (float)((float)portals_int_2c9044 * 0.001))));
    value_2 = result;
    while (value_2 && value_1 < arg_2) {
        pointer_2(value_1, buffer_1);
        amount_3 = amount_5;
        result = 0;
        while (result != 4) {
            value_3 = 0;
            value_4 = arg_1 + 24LL * (int)buffer_1[result];
            pointer_3 = (float *)(value_4 + 12);
            value_5 = -16777216;
            while (value_3 != 24) {
                amount_4 = *pointer_3++;
                value_6 = (int64)minf(255.0, (float)(255.0 * (float)(amount_4 / amount_3)) + 0.5) << value_3;
                value_3 += 8;
                value_5 |= value_6;
            }
            value_7 = AT(uint32, value_4, 8);
            ++result;
            *(uint64 *)value_2 = *(uint64 *)value_4;
            AT(uint32, value_2, 8) = value_7;
            AT(uint32, value_2, 12) = value_5;
            AT(uint64, value_2, 16) = 0;
            value_2 += 24;
        }
        ++value_1;
    }
    return result;
}

// Returns the four vertex indices of a grid cell with rows of eight.
int64 get_quad_indices_row_eight(int arg_1, uint32 *pointer_1) {
    int64 result;

    *pointer_1 = arg_1 / 8 + arg_1;
    pointer_1[1] = arg_1 / 8 + arg_1 + 1;
    result = (uint32)(arg_1 / 8 + arg_1 + 9);
    pointer_1[2] = arg_1 / 8 + arg_1 + 10;
    pointer_1[3] = result;
    return result;
}

// Returns the four vertex indices of a grid cell with rows of 32.
int64 get_quad_indices_row_32(int arg_1, uint32 *pointer_1) {
    int64 result;

    *pointer_1 = arg_1 / 32 + arg_1;
    pointer_1[1] = arg_1 / 32 + arg_1 + 1;
    result = (uint32)(arg_1 / 32 + arg_1 + 33);
    pointer_1[2] = arg_1 / 32 + arg_1 + 34;
    pointer_1[3] = result;
    return result;
}

// Draws the effect for a type 2 object using the portal drawing callback.
int64 draw_portal_effect(int64 arg_1) {
    int64 result;
    uint8 buffer_1[28];

    if (AT(uint8, portal_effect_entity, 48) == 2) {
        offset_point_by_portal_matrix(portal_effect_entity, buffer_1, 0.0, 0.0, 0.0, 0.0);
        return draw_effect_at_object(arg_1, buffer_1, draw_portal_geometry, AS(vec_f4, 1.0));
    }
    return result;
}

// Computes a point of the portal ring from a table of radius and angle.
int64 get_portal_ring_point(int arg_1, int64 arg_2, int64 arg_3, int64 arg_4, int64 arg_5) {
    int64 value_1, result;
    float amount_1, amount_2, amount_3;

    value_1 = 32LL * arg_1;
    amount_1 = *(float *)((char *)&data_27d740 + value_1 + 12);
    amount_2 = *(float *)((char *)&data_27d740 + value_1 + 8);
    result = 0;
    amount_3 = sqrtf(1.0 - (float)(amount_1 * amount_1));
    while (result != 3) {
        *(float *)(arg_5 + 4 * result) = (float)(amount_2 * (float)((float)(amount_3 * *(float *)(arg_2 + 4 * result)) +
                                                                    (float)(amount_1 * *(float *)(arg_3 + 4 * result)))) +
                                         *(float *)(arg_4 + 4 * result);
        ++result;
    }
    if (arg_1 == 5) {
        *(uint64 *)arg_5 = 0;
        AT(uint32, arg_5, 8) = LOW32(amount_2) ^ 0x80000000;
    }
    return result;
}

extern Vec256 ymmword_2F50F0;

// Builds the animated glowing geometry of a portal from rings, beams and discs.
int64 draw_portal_geometry(int64 arg_1, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int value_1, value_4, value_10;
    int64 value_2, result, value_5, value_6, value_7, i, value_11, value_12, value_13, value_15, value_16;
    Vec128 vector_2, vector_3, vector_4;
    uint64 value_3, value_9, value_14;
    float amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, flicker_factor, amount_10, amount_11,
        amount_12, amount_13;
    int128 wide_1;
    uint32 value_8;
    float *pointer_1;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    float *pointer_6;
    uint8 buffer_1[12];
    float buffer_2[3];
    int *pointer_7;
    float *pointer_8;
    float entity_position[3];
    float *pointer_9;

    value_1 = portal_effect_color_choice[0];
    value_15 = arg_1;
    pointer_1 = (float *)(portal_effect_entity + 80);
    value_2 = portal_effect_entity + 96;
    pointer_2 = (float *)((char *)&portals_data_27d820 + 12 * portal_effect_color_choice[0]);
    *(double *)vector_1.m128_u64 = AS(double, get_portal_scale(*(double *)vector_1.m128_u64));
    vector_2.m128_i32[0] = 1048576000;
    vector_2.m128_i32[1] = 1048576000;
    vector_2.m128_i32[2] = 1048576000;
    vector_2.m128_i32[3] = 1048576000;
    amount_11 = vector_1.m128_f32[0];
    pointer_8 = pointer_1;
    vector_3 = (Vec128)0x3FC00000u;
    vector_3.m128_i32[0] = minf(1.5, vector_1.m128_f32[0]);
    LOW32(amount_10) = v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0x3E800000u)).m128_u32[0];
    get_portal_ring_point(value_1, pointer_1, value_2, &portal_effect_normal, buffer_1);
    pointer_3 = pointer_2;
    pointer_4 = &ymmword_2F50F0.m256_f32[2];
    value_3 = 0;
    pointer_9 = pointer_2;
    while (1) {
        result = (uint32)portal_effect_line_style;
        if (value_3 > 1 || portal_effect_line_style >= 2)
            break;
        amount_1 = *(float *)&portal_effect_half_height;
        amount_2 = amount_11;
        value_4 = portal_effect_color_choice[8 * value_3 + 11];
        pointer_7 = &portal_effect_color_choice[8 * value_3 + 10];
        amount_3 = data_243ea0[value_3 == 0];
        amount_4 = *((float *)&portal_effect_center + value_3 + 4);
        value_5 = 0;
        amount_13 = *(float *)&value_4;
        amount_5 = *(float *)&portal_effect_radius;
        while (value_5 != 3) {
            wide_1 = *(uint32 *)(value_2 + value_5 * 4 - 16);
            amount_6 = amount_2 * (float)((float)(amount_1 * *(float *)(value_2 + value_5 * 4)) +
                                          (float)((float)(amount_3 * (float)(amount_5 * *(float *)(value_2 + value_5 * 4 - 32))) +
                                                  (float)(*(float *)&wide_1 * amount_4)));
            amount_7 = pointer_4[value_5];
            *(float *)((char *)&value_16 + value_5 * 4) = amount_6;
            amount_8 = amount_7 - *(float *)(arg_2 + value_5 * 4);
            entity_position[value_5] = (float)(*(float *)&wide_1 * 0.039999999) + amount_6;
            buffer_2[value_5++] = amount_8;
        }
        value_6 = value_15;
        value_14 = value_3;
        value_7 = (int64)pointer_3;
        value_8 = 4 * (AT(uint32, value_15, 16) == 0);
        draw_glow_line(value_15, entity_position, pointer_3, amount_10 * *(float *)((char *)&portals_data_242ed8 + value_8),
                       *(float *)((char *)&data_242ee0 + value_8));
        if (portal_effect_line_style) {
            draw_glow_line_layers(value_6, &value_16, buffer_1, value_7);
            pointer_3 = (float *)value_7;
            value_9 = value_14;
        } else {
            amount_9 = 180.0;
            value_10 = *pointer_7;
            if (*pointer_7)
                LOW32(amount_9) = AS(Vec128, clip_length_at_plane((float *)&value_16, pointer_8, buffer_2, (int64)(pointer_7 + 5),
                                                                  AS(vec_f4, (Vec128)LOW32(amount_13))))
                                      .m128_u32[0];
            pointer_5 = pointer_8;
            value_9 = value_14;
            for (i = 0; i != 3; ++i)
                entity_position[i] = (float)(amount_9 * pointer_5[i]) + *((float *)&value_16 + i);
            amount_13 = amount_9;
            draw_beam_between_points(value_15, (float *)&value_16, entity_position, value_10, pointer_9);
            pointer_3 = pointer_9;
            if (*pointer_7) {
                value_11 = (int64)(pointer_7 + 5);
                amount_13 = (float)(amount_13 * 0.02) + 1.0;
                flicker_factor = get_flicker_factor(value_9);
                draw_beam_impact(value_15, entity_position, value_11, pointer_9, amount_13, flicker_factor);
                pointer_3 = pointer_9;
            }
        }
        value_3 = value_9 + 1;
        pointer_4 += 8;
    }
    value_12 = value_15;
    if (portal_effect_line_style == 2) {
        value_16 = 0;
        amount_12 = amount_11 * *(float *)&portal_effect_vertical_offset;
        draw_glow_line_layers(value_15, &value_16, buffer_1, pointer_3);
        result = (uint32)portal_effect_line_style;
    }
    if ((uint32)result) {
        if ((uint32)is_glow_line_override_on) {
            value_13 = 0;
            LOW32(value_14) = portal_effect_animation_phase;
            while (value_13 != 3) {
                *((float *)&value_16 + value_13) =
                    (float)(0.059999999 * *(float *)&portal_effect_color_choice[value_13 + 32]) +
                    (float)(*(float *)&portal_effect_color_choice[value_13 + 29] - *(float *)(arg_2 + 4 * value_13));
                ++value_13;
            }
            build_perpendicular_axes(&data_2f5148, entity_position, buffer_2);
            pointer_6 = pointer_9;
            result = draw_glow_ring(value_12, (float *)&value_16, entity_position, buffer_2, pointer_9, 1.5,
                                    portals_data_243de0[AT(uint32, value_12, 16) == 0], 1.0);
            if (!AT(uint32, value_12, 16)) {
                vector_4 = (Vec128)(uint32)value_14;
                vector_4.m128_f32[0] = *(float *)&value_14 * 0.89999998;
                vector_4.m128_f32[0] = (float)(*(float *)&value_14 * 0.89999998) - v_roundss(vector_4, vector_4, 9).m128_f32[0];
                draw_glow_ring(value_12, (float *)&value_16, entity_position, buffer_2, pointer_6,
                               (float)(vector_4.m128_f32[0] * -1.3) + 1.5, 0.12,
                               (float)((float)(vector_4.m128_f32[0] * 0.69999999) * (float)(1.0 - vector_4.m128_f32[0])) * 4.0);
                return draw_glow_disc(value_12, &value_16, entity_position, buffer_2, pointer_6, 1.4, 0.15000001);
            }
        }
    }
    return result;
}

// ============================================================================
//  Portal Math
// ============================================================================

// Builds a matrix with the position split into 32 m sector and offset.
int64 split_position_into_sector(int64 arg_1, int64 arg_2) {
    int64 i, result;
    int128 wide_1;
    int16 value_1;
    uint32 value_2;

    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    AT(uint128, arg_1, 4) = 0u;
    AT(uint128, arg_1, 20) = 0u;
    AT(uint32, arg_1, 40) = 1065353216;
    AT(uint32, arg_1, 20) = 1065353216;
    *(uint32 *)arg_1 = 1065353216;
    for (i = 0; i != 2; ++i) {
        wide_1 = *(uint32 *)(arg_2 + 4 * i);
        value_1 = (int)(float)(*(float *)&wide_1 * 0.03125);
        *((uint16 *)&value_2 + i) = value_1;
        *(float *)(arg_1 + 4 * i + 48) = (float)((float)value_1 * -32.0) + *(float *)&wide_1;
    }
    AT(uint32, arg_1, 56) = AT(uint32, arg_2, 8);
    result = value_2;
    AT(uint32, arg_1, 60) = value_2;
    return result;
}

// Probably: tests whether two portals face the same way and lie in one plane.
int64 are_portals_on_same_plane(int64 arg_1, int64 arg_2) {
    int64 i, value_1, value_2, value_3;
    float dot_product_3d_2, amount_1, amount_2, amount_3, dot_product_3d_3;
    float buffer_1[3];

    for (i = 0; i != 3; ++i) {
        buffer_1[i] = *(float *)(arg_2 + 4 * i) - *(float *)(arg_1 + 4 * i);
        *(&amount_1 + i) = (float)(*(float *)(arg_1 + 4 * i + 24) + *(float *)(arg_2 + 4 * i + 24)) * 0.5;
    }
    value_3 = value_2;
    amount_2 = amount_1;
    amount_3 = (float)(*((float *)&value_2 + 1) * buffer_1[2]) +
               (float)((float)(amount_1 * buffer_1[0]) + (float)(*(float *)&value_2 * buffer_1[1]));
    dot_product_3d_2 = dot_product_3d(buffer_1, (float *)(arg_1 + 36));
    LOW32(value_1) = 0;
    if (AT(uint8, arg_1, 84)) {
        if (AT(uint8, arg_2, 84)) {
            dot_product_3d_3 = dot_product_3d_2;
            if (dot_product_3d((float *)(arg_1 + 36), (float *)(arg_2 + 36)) > 0.99998999 &&
                (float)((float)((float)(*((float *)&value_3 + 1) * *((float *)&value_3 + 1)) +
                                (float)((float)(amount_2 * amount_2) + (float)(*(float *)&value_3 * *(float *)&value_3))) *
                        0.00089999998) > (float)(amount_3 * amount_3)) {
                return (float)(dot_product_3d_3 * dot_product_3d_3) < 0.00089999998;
            }
        }
    }
    return (uint32)value_1;
}

// Renders the portal pass, hiding the player body and setting the second camera.
int64 execute_portal_render_pass(int64 arg_1, double amount_1, double amount_2) {
    int64 value_1, value_4, value_5;
    uint64 value_2;
    int value_3;

    value_1 = (*(uint64 *)GAME_C30C260);
    value_2 = __readfsqword(0);
    value_3 = *((uint32 *)&data_2cd650 + 94 * ((*(uint64 *)GAME_EAB6FEC) & 1) + 93);
    if (value_3) {
        (*(uint64 *)GAME_DB9C100) = 0;
        ++portals_int_2cd628;
    }
    game_15F6070(arg_1, 43, 1, amount_1, amount_2);
    game_15F5120(*(uint64 *)(value_2 - 40), 61);
    value_4 = AT(uint64, arg_1, 1888);
    if (value_4 && AT(uint8, arg_1, 1877) == 1)
        game_15E2EE0(value_4);
    value_5 = *(uint64 *)(value_2 - 40);
    if (value_3 != 0 && value_5 != 0 && value_1 != 0) {
        setup_portal_view_camera(value_5, 0, value_1);
        game_26EDB90(value_5, 0, &portals_data_2469d0, 1, 1, 7, 0.0);
        if (*((uint8 *)0x1222CLL + value_5) == 1)
            *((uint8 *)0x1222CLL + value_5) = 0;
    }
    return game_6859850(arg_1);
}

// Expresses a point or direction of one frame in another frame.
int64 transform_vector_between_frames(float *pointer_1, int64 arg_1, int64 text, int arg_2, int64 text_2) {
    int128 dot_product_3d_2, wide_1, dot_product_3d_3, wide_2, wide_3;
    int64 i, result;
    float amount_1, amount_2, dot_product_3d_4, amount_3, dot_product_3d_5;
    float buffer_1[3];

    for (i = 0; i != 3; ++i) {
        amount_1 = 0.0;
        if (!arg_2)
            amount_1 = pointer_1[i];
        amount_2 = *(float *)(text + 4 * i) - amount_1;
        dot_product_3d_2 = *(uint32 *)(text + 4 * i);
        buffer_1[i] = amount_2;
    }
    *(float *)&dot_product_3d_2 = dot_product_3d(buffer_1, pointer_1 + 3);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    wide_2 = dot_product_3d_2 ^ wide_1;
    dot_product_3d_3 = dot_product_3d_2 ^ wide_1;
    dot_product_3d_5 = dot_product_3d(buffer_1, pointer_1 + 6);
    *(float *)&dot_product_3d_3 = dot_product_3d(buffer_1, pointer_1 + 9);
    LOW32(wide_1) = 0x80000000;
    DWORD1(wide_1) = 0x80000000;
    DWORD2(wide_1) = 0x80000000;
    HIGH32(wide_1) = 0x80000000;
    dot_product_3d_4 = dot_product_3d_5;
    result = 0;
    wide_3 = dot_product_3d_3 ^ wide_1;
    while (result != 3) {
        amount_3 = 0.0;
        if (!arg_2)
            amount_3 = *(float *)(arg_1 + 4 * result);
        *(float *)(text_2 + 4 * result) = (float)(*(float *)&wide_3 * *(float *)(arg_1 + 4 * result + 36)) +
                                          (float)((float)(dot_product_3d_4 * *(float *)(arg_1 + 4 * result + 24)) +
                                                  (float)((float)(*(float *)&wide_2 * *(float *)(arg_1 + 4 * result + 12)) + amount_3));
        ++result;
    }
    return result;
}

// Sets or clears bits in a global flag word.
int64 set_flag_bits(int arg_1, int arg_2) {
    int value_1;
    int64 result;

    value_1 = portal_draw_flags & ~arg_1;
    result = arg_1 | (uint32)portal_draw_flags;
    if (arg_2)
        value_1 = arg_1 | portal_draw_flags;
    portal_draw_flags = value_1;
    return result;
}

// Checks a portal was touched within the last four frames.
int64 is_portal_seen_recently(int arg_1) {
    return portals_data_2f22b0[arg_1] && (uint32)((*(uint64 *)GAME_EB99614) - portals_data_2f22b0[arg_1]) < 4;
}

// Projects a box's half sizes onto a direction.
float get_box_extent_along_axis(float *pointer_1, float *pointer_2) {
    float result, dot_product_3d_2, amount_1, amount_2;
    int64 value_1;
    float *pointer_3;

    result = 0.0;
    value_1 = 0;
    pointer_3 = pointer_1;
    while (value_1 != 3) {
        amount_2 = result;
        dot_product_3d_2 = dot_product_3d(pointer_3, pointer_2);
        pointer_3 += 3;
        amount_1 = (float)(absolute_float_16da5d(dot_product_3d_2) * pointer_1[value_1++ + 9]) + amount_2;
        result = amount_1;
    }
    return result;
}

// Converts orientation axes to pitch, roll and yaw angles.
void get_rotation_from_axes(int64 arg_1, int64 text) {
    Vec128 vector_1, vector_2, vector_3;
    double amount_1;
    float amount_2, amount_3;

    vector_1 = (Vec128)AT(uint32, arg_1, 20);
    vector_2.m128_i32[0] = -1082130432;
    vector_2.m128_i32[1] = -1082130432;
    vector_2.m128_i32[2] = -1082130432;
    vector_2.m128_i32[3] = -1082130432;
    vector_3 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    vector_1.m128_u64[0] = v_blendvps(vector_3, vector_2, v_cmpltss(vector_1, (Vec128)0xBF800000)).m128_u64[0];
    amount_3 = sqrtf(1.0 - (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]));
    *(float *)text = AS(float, compute_atan2_fast(*(double *)vector_1.m128_u64, amount_3));
    if (amount_3 <= 0.001) {
        AT(uint32, text, 4) = 0;
        amount_2 = *(float *)arg_1;
        *(uint64 *)&amount_1 = AT(uint32, arg_1, 4);
    } else {
        AT(float, text, 4) = AS(float, compute_atan2_fast(AS_DOUBLE(AT(uint32, arg_1, 8) ^ 0x8000000080000000LL), AT(float, arg_1, 32)));
        *(uint64 *)&amount_1 = AT(uint32, arg_1, 12) ^ 0x8000000080000000LL;
        amount_2 = AT(float, arg_1, 16);
    }
    AT(float, text, 8) = AS(float, compute_atan2_fast(amount_1, amount_2));
}

// Expresses a world point in a portal's axes.
void to_portal_local_coordinates(float *pointer_1, float *pointer_2, float *pointer_3) {
    uint64 value_1;
    float amount_1;

    value_1 = v_subps((Vec128) * (uint64 *)pointer_2, (Vec128) * (uint64 *)pointer_1).m128_u64[0];
    amount_1 = pointer_2[2] - pointer_1[2];
    *pointer_3 = dot_product_3d((float *)&value_1, pointer_1 + 3);
    pointer_3[1] = dot_product_3d((float *)&value_1, pointer_1 + 6);
    pointer_3[2] = dot_product_3d((float *)&value_1, pointer_1 + 9);
}

// Checks a local point lies within the portal's oval.
int64 is_inside_portal_ellipse(int64 arg_1, float *pointer_1, float amount_1) {
    float amount_2, amount_3;

    amount_2 = *pointer_1 / (float)(amount_1 * AT(float, arg_1, 56));
    amount_3 = pointer_1[1] / (float)(amount_1 * AT(float, arg_1, 60));
    return (float)((float)(amount_2 * amount_2) + (float)(amount_3 * amount_3)) < 1.0;
}

// Probably: gathers entities around the player within a height limit into a list.
int64 collect_nearby_portal_entities(float *pointer_1, int64 arg_1, int arg_2, float amount_1) {
    int64 game_global_pointer, value_1, game_global_pointer_2, value_3, ped, value_8, value_9, game_global_pointer_3;
    int value_2, value_4, value_10;
    uint32 value_5;
    uint64 value_6, value_7;
    int128 wide_1, wide_2, wide_3, wide_4;
    float amount_2, amount_3, amount_4;
    uint64 buffer_1[4];
    uint128 buffer_2[2];
    int128 buffer_3[2];
    float *pointer_2;

    pointer_2 = pointer_1;
    value_10 = arg_2;
    value_9 = arg_1;
    amount_4 = amount_1;
    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    game_global_pointer_3 = read_game_global_pointer(GAME_DC27180);
    value_1 = 0;
    wide_4 = 0u;
    memset(buffer_2, 0, sizeof(buffer_2));
    call_native_guarded(NATIVE_GET_PARTNER_PED, 0, 0, buffer_2);
    while (!value_1) {
        if (!game_global_pointer)
            goto LABEL_9;
        get_entity_script_handle(game_global_pointer, buffer_3);
    LABEL_8:
        get_ped_vehicle(buffer_3, buffer_1);
        *((uint64 *)&wide_4 + value_1) = get_entity_from_handle(buffer_1);
    LABEL_9:
        ++value_1;
    }
    if (value_1 != 2) {
        if (!get_entity_from_handle(buffer_2))
            goto LABEL_9;
        buffer_3[0] = buffer_2[0];
        goto LABEL_8;
    }
    game_global_pointer_2 = game_global_pointer_3;
    value_2 = 0;
    if (!game_global_pointer_3) {
        value_4 = value_10;
        goto LABEL_16;
    }
    value_3 = AT(uint64, game_global_pointer_3, 32);
    value_4 = value_10;
    if (!value_3) {
    LABEL_16:
        value_3 = 0;
        value_6 = 0;
        goto LABEL_17;
    }
    value_5 = AT(uint32, game_global_pointer_3, 12);
    value_6 = 700;
    if (value_5 < 0x2BC)
        value_6 = value_5;
LABEL_17:
    LOW32(wide_1) = 0x7FFFFFFF;
    DWORD1(wide_1) = 0x7FFFFFFF;
    DWORD2(wide_1) = 0x7FFFFFFF;
    HIGH32(wide_1) = 0x7FFFFFFF;
    value_7 = 0;
    wide_3 = wide_4;
    wide_2 = wide_1;
    while (value_7 < value_6 && value_2 < value_4) {
        if ((~*(uint32 *)(value_3 + 4 * value_7) & 0x1FFFF) == 0) {
            ped = *(uint64 *)game_global_pointer_2 + value_7 * AT(uint32, game_global_pointer_2, 8);
            if (AT(uint8, ped, 48) == 2 && ped != (uint64)wide_3 && ped != *((uint64 *)&wide_3 + 1)) {
                if (!(uint32)is_entity_vehicle(*(uint64 *)game_global_pointer_2 + value_7 * AT(uint32, game_global_pointer_2, 8)) ||
                    is_entity_type_state_three(ped) || is_known_vehicle_model(ped) ||
                    (get_entity_coords_2d(ped, &amount_2),
                     amount_4 < (float)((float)((float)(amount_2 - *pointer_2) * (float)(amount_2 - *pointer_2)) +
                                        (float)((float)(amount_3 - pointer_2[1]) * (float)(amount_3 - pointer_2[1]))))) {
                    value_4 = value_10;
                } else {
                    value_4 = value_10;
                    if (AS_FLOAT(AS_UINT32(AT(float, ped, 120) - pointer_2[2]) & wide_2) <= 15.0) {
                        value_8 = value_2++;
                        *(uint64 *)(value_9 + 8 * value_8) = ped;
                    }
                }
                game_global_pointer_2 = game_global_pointer_3;
            }
        }
        ++value_7;
    }
    return (uint32)value_2;
}

// Saves the alpha of two entities and sets them fully visible for a few frames.
int64 force_portal_entities_opaque(int128 *model_hash, int128 *pointer_1) {
    int64 value_1, result, value_2;
    uint32 *pointer_2;
    int128 *pointer_3;

    value_1 = is_player_control_blocked != 0;
    result = 24 * value_1;
    pointer_2 = (uint32 *)((char *)&portals_data_2f4e20 + 24 * value_1 + 20);
    while (value_1 != 2) {
        pointer_3 = pointer_1;
        if (!value_1)
            pointer_3 = model_hash;
        value_2 = *(uint64 *)pointer_3;
        if (!*pointer_2)
            goto LABEL_10;
        if (*(uint64 *)(pointer_2 - 5) != value_2 || *(uint64 *)(pointer_2 - 3) != *((uint64 *)pointer_3 + 1)) {
            restore_entity_alpha(value_1);
            if (!*pointer_2) {
                value_2 = *(uint64 *)pointer_3;
            LABEL_10:
                *(uint64 *)(pointer_2 - 5) = value_2;
                *(uint64 *)(pointer_2 - 3) = *((uint64 *)pointer_3 + 1);
                *(pointer_2 - 1) = call_native_int(NATIVE_GET_ENTITY_PROOFS, pointer_3, 2, 0, 0, 0);
                call_native_int(NATIVE_SET_ENTITY_PROOFS, pointer_3, 4, 255, 0, 0);
            }
        }
        ++value_1;
        result = menu_frame_counter | 1u;
        *pointer_2 = result;
        pointer_2 += 6;
    }
    return result;
}

// Returns a clamped size factor derived from a value in the portal record.
vec_f4 get_portal_scale(int64 arg_1) {
    Vec128 vector_1;

    vector_1 = (Vec128)0x3F800000u;
    vector_1.m128_f32[0] = AT(float, arg_1, 92) + 1.0;
    return AS(vec_f4, v_blendvps((Vec128)0x3F800000u, v_blendvps((Vec128)0x3F800000u, vector_1, v_cmpltss(vector_1, (Vec128)0x42480000u)),
                                 v_cmpltss((Vec128)0x3CA3D70Au, vector_1)));
}

// ============================================================================
//  Teleporting Through
// ============================================================================

// Moves an entity that enters one portal out of the other, keeping speed, and logs it. Careful: this C does not
// know where the original gets xmm4_8, xmm5_8 from; the ELF uses the exact code.
int64 teleport_entity_through_portal(int64 entity, int arg_1, int64 text, float amount_1) {
    double amount_2, extent_toward_exit_normal, amount_14, amount_15, amount_16, extent_toward_exit_normal_2, amount_22, amount_23,
        amount_24;
    char value_1, value_10, value_11, value_22, value_32;
    int value_2, is_entity_entering_portal_2, value_12, value_18, current_menu_frame_counter, value_23, value_25, value_29;
    uint64 value_3, value_28;
    int64 i, game_global_pointer, value_5, value_6, value_7, value_8, value_9, value_13, k, value_14, value_15, value_16, value_17,
        value_19;
    int64 j, value_20, value_21, m, value_24, text_4, value_26, value_27, text_5, value_30, text_6, value_31;
    float box_extent_along_axis, amount_3, amount_4, box_extent_along_axis_2, amount_5, amount_6, box_extent_along_axis_3, amount_7,
        box_extent_along_axis_4, dot_product_3d_2, amount_8, amount_9, amount_10, box_extent_along_axis_5;
    float amount_11, amount_12, amount_13, amount_17, amount_18, amount_19, amount_20, amount_21, amount_25, amount_26, amount_27,
        amount_28, amount_29, absolute_float_2;
    float atan2, amount_30, amount_31;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_20, vector_21, vector_22;
    int value_4;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, tracked_entity_slot, wide_7, wide_8;
    Vec256 vector_19;
    float *pointer_1;
    float *pointer_2;
    float *pointer_3;
    float *pointer_4;
    float *pointer_5;
    char *text_2;
    char *text_3;
    uint8 buffer_1[12];
    float buffer_2[3];
    float buffer_3[3];
    uint32 buffer_4[3];
    float buffer_5[3];
    float buffer_6[3];
    float buffer_7[8];
    float buffer_8[2];
    float *pointer_6;

    // Never set in the original either: leftovers of the registers.
    amount_15 = 0;
    amount_16 = 0;
    vector_22.m128_f32[0] = amount_1;
    memset(&vector_19, 0, sizeof(vector_19));
    value_1 = AT(uint8, entity, 48);
    value_30 = AT(uint32, entity, 156);
    if (value_1 == 3) {
        get_world_position(entity + 112, buffer_8);
        memset(&buffer_7[1], 0, 28);
        buffer_7[4] = 1.0;
        buffer_7[0] = 1.0;
        wide_7 = portals_block_242610;
    } else if (!get_entity_bounding_box(entity, buffer_7, buffer_4)) {
        return 0;
    }
    if (((uint32)is_box_crossing_portal((float *)&long_2f1ef8, buffer_7) ||
         (uint32)is_box_crossing_portal(portals_data_2f1f54, buffer_7)) &&
        (uint32)get_entity_handle_limited(entity, &tracked_entity_slot, (int *)text)) {
        pointer_6 = (float *)entity;
        value_29 = arg_1;
        value_32 = value_1;
        wide_5 = tracked_entity_slot;
        value_24 = 0;
        call_native_guarded(NATIVE_GET_ENTITY_SPEED_VECTOR, &wide_5, 3u, &vector_19);
        value_2 = value_30;
        value_3 = 0;
        wide_8 = *(uint128 *)vector_19.m256_f32;
        while (value_3 != 2) {
            if (*((float *)&long_2f1ef8 + value_3 + 49) < 0.0) {
                pointer_1 = (float *)&long_2f1ef8 + 23 * value_3;
                if (pointer_1[20] >= 0.25 && (!value_3 || is_portal_teleport_forced)) {
                    for (i = 0; i != 192; i += 12) {
                        if (*(uint32 *)((char *)&portal_crossing_entities + i) == value_2 &&
                            value_3 == *(uint32 *)((char *)&portal_crossing_entities + i + 8)) {
                            to_portal_local_coordinates(pointer_1, buffer_8, (float *)&value_28);
                            if ((uint32)(menu_frame_counter - *(uint32 *)((char *)&portal_crossing_entities + i + 4)) <= 0x12B &&
                                is_inside_portal_ellipse(pointer_1, (float *)&value_28, 1.3)) {
                                *(float *)&value_31 = atan2;
                                box_extent_along_axis = get_box_extent_along_axis(buffer_7, pointer_1 + 9);
                                if ((float)(*(float *)&value_31 - box_extent_along_axis) < 0.69999999) {
                                    value_2 = value_30;
                                    goto LABEL_23;
                                }
                            }
                            *(uint32 *)((char *)&portal_crossing_entities + i) = 0;
                            value_2 = value_30;
                        }
                    }
                    vector_1 = (Vec128)vector_22.m128_u32[0];
                    is_entity_entering_portal_2 = is_entity_entering_portal(pointer_1, buffer_7, &vector_19, vector_22.m128_f32[0]);
                    value_2 = value_30;
                    if (!is_entity_entering_portal_2)
                        goto LABEL_23;
                    value_26 = (uint32)value_3 ^ 1;
                    value_31 = (int64)&long_2f1ef8 + 92 * value_26;
                    if (value_29)
                        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
                    else
                        game_global_pointer = 0;
                    pointer_2 = pointer_6;
                    get_world_position((int64)(pointer_6 + 28), buffer_3);
                    if (!game_global_pointer)
                        game_global_pointer = (int64)pointer_2;
                    get_world_position(game_global_pointer + 112, buffer_5);
                    value_5 = value_31;
                    transform_vector_between_frames(pointer_1, value_31, buffer_3, 0, buffer_3);
                    transform_vector_between_frames(pointer_1, value_5, buffer_5, 0, buffer_5);
                    if (value_32 == 3) {
                        text_4 = *((uint64 *)pointer_6 + 10);
                        value_25 = 0;
                        transform_vector_between_frames(pointer_1, value_5, buffer_8, 0, &value_28);
                        to_portal_local_coordinates((float *)value_5, (float *)&value_28, &amount_26);
                        amount_3 = AT(float, value_5, 56);
                        wide_1 = AT(uint32, value_5, 60);
                        pointer_6 = (float *)(value_5 + 24);
                        amount_29 = amount_3;
                        vector_22.m128_i32[0] = wide_1;
                        vector_21.m128_f32[0] = amount_3 + -0.34;
                        vector_2 = (Vec128)0xBF800000;
                        *(double *)vector_2.m128_u64 = ((float (*)())get_extent_toward_exit_normal)(&portals_data_27b91c, -1.0);
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] - vector_22.m128_f32[0];
                        value_27 = AT(uint8, value_5, 85);
                        if (value_27)
                            amount_4 = 0.0;
                        else
                            amount_4 = 0.34999999;
                        vector_2.m128_f32[0] = vector_2.m128_f32[0] - amount_4;
                        vector_20 = vector_2;
                        extent_toward_exit_normal = ((float (*)())get_extent_toward_exit_normal)(&portals_data_27b91c, 1.0);
                        LOW32(wide_2) = 0x80000000;
                        DWORD1(wide_2) = 0x80000000;
                        DWORD2(wide_2) = 0x80000000;
                        HIGH32(wide_2) = 0x80000000;
                        amount_6 = vector_22.m128_f32[0] - *(float *)&extent_toward_exit_normal;
                        vector_3 = (Vec128)vector_22.m128_u32[0];
                        vector_4 = (Vec128)vector_21.m128_u32[0];
                        vector_4.m128_i32[0] = maxf(vector_21.m128_f32[0], 0.0);
                        vector_5 = (Vec128)(*(uint128 *)&vector_4 ^ wide_2);
                        vector_4.m128_i32[0] = minf(vector_4.m128_f32[0], amount_26);
                        vector_21 = v_blendvps(vector_4, vector_5, v_cmpltss((Vec128)LOW32(amount_26), vector_5));
                        if (amount_6 <= vector_20.m128_f32[0]) {
                            vector_3.m128_f32[0] = (float)(amount_6 + vector_20.m128_f32[0]) * 0.5;
                        } else {
                            vector_3.m128_i32[0] = minf(amount_6, amount_27);
                            vector_3 = v_blendvps(vector_3, vector_20, v_cmpltss((Vec128)LOW32(amount_27), vector_20));
                        }
                        vector_20 = vector_3;
                        value_14 = value_31;
                        pointer_4 = (float *)(value_31 + 36);
                        extent_toward_exit_normal_2 = ((float (*)())get_extent_toward_exit_normal)(&portals_data_27b91c, -1.0);
                        amount_17 = vector_21.m128_f32[0];
                        amount_14 = *(double *)vector_20.m128_u64;
                        value_15 = value_31;
                        *(uint64 *)&wide_6 = value_14 + 12;
                        value_16 = 0;
                        amount_18 = maxf(amount_28, *(float *)&extent_toward_exit_normal_2 + 0.029999999);
                        vector_16 = (Vec128)LOW32(amount_28);
                        while (value_16 != 3) {
                            *((float *)&text_5 + value_16) =
                                (float)(amount_18 * *(float *)(value_15 + 4 * value_16 + 36)) +
                                (float)((float)(*(float *)&amount_14 * *(float *)(value_15 + 4 * value_16 + 24)) +
                                        (float)((float)(amount_17 * *(float *)(value_15 + 4 * value_16 + 12)) +
                                                *(float *)(value_15 + 4 * value_16)));
                            ++value_16;
                        }
                        value_17 = value_31;
                        transform_vector_between_frames(pointer_1, value_31, &text_4, 1, buffer_1);
                        transform_vector_between_frames(pointer_1, value_17, &portals_data_27b934, 1, buffer_2);
                        get_flat_exit_direction(buffer_1, buffer_2, buffer_6);
                        transform_vector_between_frames(pointer_1, value_17, &wide_8, 1, &text_6);
                        vector_16.m128_f32[0] = dot_product_3d((float *)&text_6, pointer_4);
                        value_18 = value_27;
                        value_12 = value_26;
                        vector_17 = (Vec128)portals_data_27b940[value_27];
                        value_19 = 0;
                        vector_18 = vector_17;
                        vector_18.m128_f32[0] = vector_17.m128_f32[0] - vector_16.m128_f32[0];
                        wide_4 = *(uint128 *)&PUT_DOWN(v_cmpltss(vector_16, vector_17)) & *(uint128 *)&vector_18;
                        while (value_19 != 3) {
                            *((float *)&text_6 + value_19) =
                                (float)(*(float *)&wide_4 * pointer_4[value_19]) + *((float *)&text_6 + value_19);
                            ++value_19;
                        }
                        if (value_18 == 1) {
                            pointer_5 = (float *)wide_6;
                            LOW32(value_27) = vector_16.m128_i32[0];
                            wide_6 = wide_4;
                            LOW32(value_31) = dot_product_3d(buffer_6, pointer_5);
                            LOW32(pointer_6) = dot_product_3d(buffer_6, pointer_6);
                            absolute_float_2 = absolute_float_16da5d(*(float *)&value_31);
                            amount_19 = (float)((float)((float)(absolute_float_2 * amount_29) +
                                                        (float)(absolute_float_16da5d(*(float *)&pointer_6) * vector_22.m128_f32[0])) -
                                                (float)(*(float *)&value_31 * vector_21.m128_f32[0])) -
                                        (float)(vector_20.m128_f32[0] * *(float *)&pointer_6);
                            vector_16.m128_f32[0] =
                                (float)(amount_31 * buffer_6[2]) +
                                (float)((float)(*(float *)&text_6 * buffer_6[0]) + (float)(*((float *)&text_6 + 1) * buffer_6[1]));
                            amount_20 =
                                (float)((float)(amount_19 + 0.5) * 9.8100004) / (float)((float)(*(float *)&wide_6 + *(float *)&value_27) +
                                                                                        (float)(*(float *)&wide_6 + *(float *)&value_27));
                            if (amount_20 > vector_16.m128_f32[0]) {
                                amount_21 = amount_20 - vector_16.m128_f32[0];
                                vector_16.m128_f32[0] = amount_20 - vector_16.m128_f32[0];
                                for (j = 0; j != 2; ++j)
                                    *((float *)&text_6 + j) = (float)(amount_21 * buffer_6[j]) + *((float *)&text_6 + j);
                            }
                        }
                        call_native_with_position(NATIVE_SET_ENTITY_COORDS_NO_OFFSET, &tracked_entity_slot, 8, &text_5, 1, 0);
                        get_heading_from_direction(buffer_6);
                        call_native_int(NATIVE_SET_ENTITY_HEADING, &tracked_entity_slot, 3, vector_16.m128_u32[0], 0, 0);
                    } else {
                        value_6 = 0;
                        amount_31 = *((float *)&wide_8 + 2);
                        text_6 = wide_8;
                        while (value_6 != 9) {
                            transform_vector_between_frames(pointer_1, value_31, (int64)&buffer_7[value_6], 1, (int64)&buffer_7[value_6]);
                            value_6 += 3;
                        }
                        value_7 = value_31;
                        value_8 = 0;
                        transform_vector_between_frames(pointer_1, value_31, buffer_8, 0, buffer_8);
                        transform_vector_between_frames(pointer_1, value_7, &text_6, 1, &text_6);
                        to_portal_local_coordinates((float *)value_7, buffer_8, (float *)&value_28);
                        vector_1.m128_f32[0] = get_box_extent_along_axis(buffer_7, (float *)(value_7 + 12));
                        vector_22 = vector_1;
                        box_extent_along_axis_2 = get_box_extent_along_axis(buffer_7, (float *)(value_7 + 24));
                        value_9 = AT(uint8, value_7, 85);
                        if ((uint32)value_9)
                            amount_5 = 0.0;
                        else
                            amount_5 = 0.34999999;
                        box_extent_along_axis_3 = box_extent_along_axis_2;
                        vector_6 = vector_22;
                        vector_6.m128_f32[1] = box_extent_along_axis_3;
                        vector_7 = v_maxps(v_subps((Vec128)AT(uint64, value_31, 56), vector_6), (Vec128)0);
                        LOW32(wide_3) = 0x80000000;
                        DWORD1(wide_3) = 0x80000000;
                        DWORD2(wide_3) = 0x80000000;
                        HIGH32(wide_3) = 0x80000000;
                        vector_8 = v_cmpltps(vector_7, (Vec128)value_28);
                        value_10 = mm_movemask_pd((Vec128)v_shufps(vector_8, vector_8, 80));
                        vector_9 = vector_7;
                        vector_10 = (Vec128)(*(uint128 *)&vector_7 ^ wide_3);
                        if ((value_10 & 1) == 0)
                            vector_9 = (Vec128)value_28;
                        vector_12.m128_i32[0] = vector_7.m128_i32[1];
                        *(uint64 *)((char *)vector_12.m128_u64 + 4) = JOIN64(vector_7.m128_u32[3], vector_7.m128_u32[1]);
                        vector_12.m128_i32[3] = vector_7.m128_i32[3];
                        vector_11 = vector_12;
                        vector_13 = (Vec128)(*(uint128 *)&vector_12 ^ wide_3);
                        amount_7 = vector_13.m128_f32[0] - amount_5;
                        vector_14 = vector_13;
                        vector_14.m128_f32[0] = amount_7;
                        vector_15.m128_i32[0] = HIGH32(value_28);
                        vector_15.m128_i32[1] = HIGH32(value_28);
                        vector_15.m128_i32[2] = (uint128)value_28 >> 96;
                        vector_15.m128_i32[3] = vector_15.m128_i32[2];
                        vector_21 = v_blendvps(vector_9, vector_10, v_cmpltss((Vec128)value_28, vector_10));
                        if ((value_10 & 2) == 0)
                            vector_11 = vector_15;
                        vector_22 = v_blendvps(vector_11, vector_14, v_cmpltss(vector_15, vector_14));
                        pointer_3 = (float *)(value_31 + 36);
                        box_extent_along_axis_4 = get_box_extent_along_axis(buffer_7, (float *)(value_31 + 36));
                        LOW32(pointer_6) = maxf(atan2, box_extent_along_axis_4 + 0.1);
                        dot_product_3d_2 = dot_product_3d((float *)&text_6, pointer_3);
                        amount_8 = vector_21.m128_f32[0];
                        amount_2 = *(double *)vector_22.m128_u64;
                        value_11 = value_9;
                        amount_9 = portals_data_27b94c[value_9];
                        value_12 = value_26;
                        value_13 = value_31;
                        while (value_8 != 3) {
                            amount_10 = *(float *)(value_13 + 4 * value_8 + 36);
                            buffer_8[value_8] = (float)(amount_10 * *(float *)&pointer_6) +
                                                (float)((float)(*(float *)&amount_2 * *(float *)(value_13 + 4 * value_8 + 24)) +
                                                        (float)((float)(amount_8 * *(float *)(value_13 + 4 * value_8 + 12)) +
                                                                *(float *)(value_13 + 4 * value_8)));
                            if (amount_9 > dot_product_3d_2)
                                *((float *)&text_6 + value_8) =
                                    (float)((float)(amount_9 - dot_product_3d_2) * amount_10) + *((float *)&text_6 + value_8);
                            ++value_8;
                        }
                        box_extent_along_axis_5 = get_box_extent_along_axis(buffer_7, portals_data_27b928);
                        if (value_11 != 2) {
                            *(float *)&value_31 = box_extent_along_axis_5;
                            vector_22.m128_f32[0] = amount_25;
                            if ((uint32)get_ground_height_at((int64)&amount_26, AS_DOUBLE((uint64)LOW32(buffer_8[0])),
                                                             AS_DOUBLE((uint64)LOW32(buffer_8[1])), amount_25 + 0.5) == 2 &&
                                (float)((float)(*(float *)&value_31 + amount_26) + 0.050000001) > vector_22.m128_f32[0]) {
                                amount_25 = (float)(*(float *)&value_31 + amount_26) + 0.050000001;
                            }
                        }
                        amount_11 = *(float *)buffer_4;
                        amount_12 = *(float *)&buffer_4[1];
                        amount_13 = *(float *)&buffer_4[2];
                        for (k = 0; k != 3; ++k)
                            *((float *)&text_5 + k) =
                                (float)((float)(buffer_8[k] - (float)(amount_11 * buffer_7[k])) - (float)(amount_12 * buffer_7[k + 3])) -
                                (float)(amount_13 * buffer_7[k + 6]);
                        get_rotation_from_axes(buffer_7, &value_28);
                        *(uint64 *)&amount_14 = LOW32(atan2);
                        if (is_portal_crossing_enabled) {
                            teleport_player_to_coords(AS_DOUBLE((uint64)(uint32)text_5), AS_DOUBLE((uint64)HIGH32(text_5)),
                                                      AS_DOUBLE((uint64)LOW32(amount_30)), AS_DOUBLE((uint64)LOW32(atan2)));
                        } else {
                            set_entity_position(&tracked_entity_slot, *(float *)&text_5, *((float *)&text_5 + 1), amount_30, atan2);
                            call_native_with_position(NATIVE_SET_ENTITY_ROTATION, &tracked_entity_slot, 6, (int64 *)&value_28, 2, 1);
                        }
                    }
                    value_20 = value_30;
                    if (!is_portal_crossing_enabled) {
                        set_entity_velocity(&tracked_entity_slot, value_32 != 3, *(float *)&text_6, *((float *)&text_6 + 1), amount_31);
                        value_20 = value_30;
                    }
                    value_21 = portals_int_2f23f0++ & 0xF;
                    value_21 *= 12;
                    current_menu_frame_counter = menu_frame_counter;
                    *(uint32 *)((char *)&portal_crossing_entities + value_21) = value_20;
                    *(uint32 *)((char *)&portal_crossing_entities + value_21 + 4) = current_menu_frame_counter;
                    *(uint32 *)((char *)&portal_crossing_entities + value_21 + 8) = value_12;
                    value_22 = value_32;
                    value_23 = value_29;
                    for (m = 0; m != 3; ++m)
                        buffer_5[m] = (float)(*((float *)&text_5 + m) - buffer_3[m]) + buffer_5[m];
                    if (value_23) {
                        pass_player_view_through_portal(value_3, buffer_5);
                        value_20 = value_30;
                        text_2 = "his car";
                    } else {
                        text_2 = "a car";
                    }
                    HIGH32(amount_22) = 0;
                    text_3 = "a thing";
                    value_4 = value_3 < 2;
                    HIGH32(amount_23) = 0;
                    HIGH32(amount_24) = 0;
                    if (value_22 == 3)
                        text_3 = "somebody";
                    if (value_22 == 2)
                        text_3 = text_2;
                    *(float *)&amount_22 = 100.0 * *((float *)&wide_8 + 2);
                    *(float *)&amount_23 = 100.0 * *(float *)&wide_8;
                    *(float *)&amount_24 = 100.0 * *((float *)&wide_8 + 1);
                    write_log_line("portal: %s %x in at %d with %d %d %d cm/s, out at %d %d %d", text_3, value_20, (uint32)value_3,
                                   (uint32)(int)(float)(100.0 * *(float *)&wide_8), (uint32)(int)(float)(100.0 * *((float *)&wide_8 + 1)),
                                   amount_22, amount_23, amount_24, amount_14, amount_15, amount_16, amount_2,
                                   (uint32)(int)*(float *)&amount_22, (uint32)(int)*(float *)&text_5, (uint32)(int)*((float *)&text_5 + 1),
                                   (uint32)(int)amount_30);
                    return value_4;
                }
            }
        LABEL_23:
            ++value_3;
        }
    }
    return 0;
}

// Checks an entity is close enough and of a kind that may use portals.
int64 is_entity_portal_candidate(int64 ped, float amount_1) {
    int value_1, value_4;
    float amount_2, amount_3, amount_4, amount_5, amount_6, amount_7;
    int64 value_2;
    uint32 value_3;
    float buffer_1[3];

    amount_7 = amount_1;
    get_world_position(ped + 112, buffer_1);
    value_1 = AT(uint8, ped, 48);
    if (value_1 == 2)
        amount_2 = 30.0;
    else
        amount_2 = amount_7;
    amount_3 = amount_2 * amount_2;
    value_2 = 8;
    value_3 = 0;
    do {
        if (value_2 == 192)
            return value_3;
        amount_4 = buffer_1[1] - *(float *)((char *)&long_2f1ef8 + value_2 - 4);
        amount_5 = buffer_1[0] - *(float *)((char *)&long_2f1ef8 + value_2 - 8);
        amount_6 = buffer_1[2] - *(float *)((char *)&long_2f1ef8 + value_2);
        value_2 += 92;
    } while (amount_3 <= (float)((float)(amount_6 * amount_6) + (float)((float)(amount_5 * amount_5) + (float)(amount_4 * amount_4))));
    if (is_entity_type_state_three(ped))
        return value_3;
    value_4 = AT(uint32, ped, 156);
    if (value_4) {
        if (value_4 == portal_records || value_4 == portals_int_2d10b8)
            return value_3;
    }
    if (value_1 == 3) {
        if ((uint32)is_ped_safe_to_use(ped))
            return (uint32)is_entity_owned_by_online(ped) ^ 1;
        return value_3;
    }
    if (value_1 == 2) {
        if (!(uint32)is_entity_vehicle(ped) || is_known_vehicle_model(ped))
            return value_3;
        return (uint32)is_entity_owned_by_online(ped) ^ 1;
    }
    return can_control_entity(ped);
}

// Checks whether an entity box reaches through a portal's opening.
int64 is_box_crossing_portal(float *pointer_1, int64 arg_1) {
    float box_extent_along_axis, amount_1;
    int64 result;
    float buffer_1[3];

    to_portal_local_coordinates(pointer_1, (float *)(arg_1 + 48), buffer_1);
    amount_1 = buffer_1[2];
    box_extent_along_axis = get_box_extent_along_axis((float *)arg_1, pointer_1 + 9);
    result = 0;
    if (amount_1 > AS_FLOAT(AT(uint32, arg_1, 40) ^ 0x80000000) && (float)(amount_1 - box_extent_along_axis) < 2.5)
        return is_inside_portal_ellipse(pointer_1, buffer_1, 1.0);
    return result;
}

// Checks an entity's speed and position will carry it into a portal.
int64 is_entity_entering_portal(int64 arg_1, int64 text, int64 text_2, float amount_1) {
    float box_extent_along_axis, box_extent_along_axis_2, dot_product_3d_2, amount_2, dot_product_3d_3, absolute_float_2, dot_product_3d_4,
        dot_product_3d_5, amount_3, absolute_float_3, dot_product_3d_6, box_extent_along_axis_3, amount_4;
    uint32 value_1;
    Vec128 vector_1, vector_2;
    int64 value_2;
    char value_3;
    float buffer_1[3];
    float buffer_2[3];
    float *pointer_1;

    amount_4 = amount_1;
    dot_product_3d_6 = dot_product_3d((float *)text_2, (float *)(arg_1 + 36));
    to_portal_local_coordinates((float *)arg_1, (float *)(text + 48), buffer_1);
    box_extent_along_axis_3 = buffer_1[2];
    box_extent_along_axis = get_box_extent_along_axis((float *)text, (float *)(arg_1 + 36));
    value_1 = 0;
    if (AS_FLOAT(AT(uint32, text, 40) ^ 0x80000000) <= box_extent_along_axis_3) {
        vector_1 = (Vec128)LOW32(dot_product_3d_6);
        vector_1.m128_f32[0] = (float)((float)(dot_product_3d_6 * amount_4) * -1.5) + 0.12;
        vector_2.m128_i32[0] = 1039516303;
        vector_2.m128_i32[1] = 1039516303;
        vector_2.m128_i32[2] = 1039516303;
        vector_2.m128_i32[3] = 1039516303;
        if ((float)(box_extent_along_axis_3 - box_extent_along_axis) <=
            v_blendvps(vector_2, vector_1, v_cmpltss((Vec128)LOW32(dot_product_3d_6), (Vec128)0)).m128_f32[0]) {
            box_extent_along_axis_3 = get_box_extent_along_axis((float *)text, (float *)(arg_1 + 12));
            box_extent_along_axis_2 = get_box_extent_along_axis((float *)text, (float *)(arg_1 + 24));
            value_3 = AT(uint8, arg_1, 85);
            if (!value_3) {
                dot_product_3d_2 = dot_product_3d((float *)text, (float *)(arg_1 + 12));
                box_extent_along_axis_3 = absolute_float_16da5d(dot_product_3d_2);
                amount_2 = AT(float, text, 36);
                pointer_1 = (float *)(text + 24);
                amount_4 = amount_2;
                dot_product_3d_3 = dot_product_3d((float *)(text + 24), (float *)(arg_1 + 12));
                absolute_float_2 = absolute_float_16da5d(dot_product_3d_3);
                amount_3 = AT(float, text, 44);
                box_extent_along_axis_3 = (float)(box_extent_along_axis_3 * amount_4) + (float)(absolute_float_2 * amount_3);
                dot_product_3d_4 = dot_product_3d((float *)text, (float *)(arg_1 + 24));
                absolute_float_3 = absolute_float_16da5d(dot_product_3d_4);
                dot_product_3d_5 = dot_product_3d(pointer_1, (float *)(arg_1 + 24));
                box_extent_along_axis_2 =
                    (float)(absolute_float_3 * amount_4) + (float)(absolute_float_16da5d(dot_product_3d_5) * amount_3);
            }
            amount_4 = box_extent_along_axis_2;
            to_portal_local_coordinates((float *)arg_1, (float *)(text + 48), buffer_2);
            if ((float)(AT(float, arg_1, 56) * 1.35) > box_extent_along_axis_3 && (float)(AT(float, arg_1, 60) * 1.05) > amount_4 &&
                is_inside_portal_ellipse(arg_1, buffer_2, 0.85000002)) {
                value_2 = dot_product_3d_6 < -0.40000001;
                if (value_3 == 1)
                    LOW8(value_2) = dot_product_3d_6 < 1.0;
                return value_2;
            }
        }
    }
    return value_1;
}

// Probably: blends a half size and height by the exit normal's tilt.
float get_extent_toward_exit_normal(int64 arg_1, int64 arg_2, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2, vector_3;
    float amount_1;

    vector_1.m128_f32[0] = vector_1.m128_f32[0] * AT(float, arg_2, 8);
    vector_2 = (Vec128)0x3F800000u;
    vector_3.m128_i32[0] = -1082130432;
    vector_3.m128_i32[1] = -1082130432;
    vector_3.m128_i32[2] = -1082130432;
    vector_3.m128_i32[3] = -1082130432;
    vector_2.m128_i32[0] = minf(1.0, vector_1.m128_f32[0]);
    vector_1.m128_f32[0] = v_blendvps(vector_2, vector_3, v_cmpltss(vector_1, (Vec128)0xBF800000)).m128_f32[0];
    if (vector_1.m128_f32[0] <= 0.0)
        LOW32(amount_1) = AT(uint32, arg_1, 8) ^ 0x80000000;
    else
        amount_1 = AT(float, arg_1, 4);
    return (float)(*(float *)arg_1 * sqrtf(1.0 - (float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]))) +
           (float)(vector_1.m128_f32[0] * amount_1);
}

// Projects a direction onto the ground for the exit heading.
int64 get_flat_exit_direction(int64 text, float *pointer_1, int64 text_2) {
    float amount_1, amount_2;
    int64 result;

    amount_1 = pointer_1[2] + 1.0;
    amount_2 = 0.0;
    if (amount_1 > 0.02)
        amount_2 = AS_FLOAT(AT(uint32, text, 8) ^ 0x80000000) / amount_1;
    *(float *)text_2 = (float)(amount_2 * *pointer_1) + *(float *)text;
    AT(float, text_2, 4) = (float)(amount_2 * pointer_1[1]) + AT(float, text, 4);
    AT(uint32, text_2, 8) = 0;
    result = normalize_vector_16d80d(text_2);
    if (!(uint32)result)
        *(uint64 *)text_2 = 0x3F80000000000000LL;
    return result;
}

// Transforms three axes and a position from one portal to the other.
uint128 *map_frame_through_portals(int64 arg_1, int64 arg_2, int64 arg_3, uint128 *pointer_1) {
    int64 value_1;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    uint128 *result;
    uint128 *pointer_2;

    value_1 = 0;
    pointer_2 = pointer_1;
    while (value_1 != 36) {
        transform_vector_between_frames((float *)arg_1, arg_2, arg_3 + value_1, 1, (int64)&wide_4 + value_1);
        value_1 += 12;
    }
    transform_vector_between_frames((float *)arg_1, arg_2, arg_3 + 36, 0, (int64)&wide_6 + 4);
    wide_2 = wide_5;
    wide_1 = wide_4;
    wide_3 = wide_6;
    result = pointer_2;
    pointer_2[1] = wide_5;
    result[2] = wide_3;
    *result = wide_1;
    result[1] = wide_2;
    return result;
}

// Reads an entity's velocity and re-aims it along the exit direction.
int64 transform_velocity_through_portal(int128 *pointer_1, uint64 *pointer_2, int arg_1, double amount_1) {
    Vec128 vector_1, vector_2, vector_3;
    float amount_2;
    int128 wide_1, wide_2, wide_3;
    Vec256 vector_4;
    int value_1;

    vector_1 = AS(Vec128, 0u);
    wide_2 = *pointer_1;
    wide_3 = 0u;
    memset(&vector_4, 0, sizeof(vector_4));
    if (arg_1) {
        value_1 = LOW32(amount_1);
        call_native_with_result(NATIVE_GET_ENTITY_ROTATION_VELOCITY, &wide_2, 2, (char *)&vector_4);
        LOW32(amount_1) = value_1;
        vector_1 = (Vec128) * (uint64 *)vector_4.m256_f32;
        amount_2 = vector_4.m256_f32[2];
    } else {
        amount_2 = 0.0;
    }
    vector_2 = (Vec128)*pointer_2;
    wide_1 = *((uint32 *)pointer_2 + 2);
    vector_3.m128_f32[0] =
        *(float *)&amount_1 - (float)((float)(amount_2 * *(float *)&wide_1) + (float)((float)(vector_1.m128_f32[0] * vector_2.m128_f32[0]) +
                                                                                      AS_FLOAT(v_mulps(vector_1, vector_2).m128_i32[1])));
    vector_3.m128_i32[1] = vector_3.m128_i32[0];
    vector_3.m128_i32[2] = vector_3.m128_i32[0];
    vector_3.m128_i32[3] = vector_3.m128_i32[0];
    *(uint64 *)&wide_3 = v_fmadd213ps(vector_3, vector_2, vector_1).m128_u64[0];
    *((float *)&wide_3 + 2) = (float)(*(float *)&wide_1 * vector_3.m128_f32[0]) + amount_2;
    HIGH32(wide_3) = 0;
    return call_native_with_result(NATIVE_SET_ENTITY_ANGULAR_VELOCITY, &wide_2, 4, 0);
}

// Computes the exit point in front of a portal, shifted sideways by which side was chosen.
void get_portal_exit_position(uint64 *pointer_1, int arg_1, int64 text, double amount_1) {
    int64 value_1;

    value_1 = *pointer_1;
    if (arg_1) {
        offset_point_by_portal_matrix(value_1, text, (float)arg_1 * *(float *)&portal_effect_radius,
                                      *((float *)&portal_effect_center + (arg_1 > 0) + 4), *(float *)&portal_effect_half_height,
                                      *(float *)&amount_1);
    } else {
        offset_point_by_portal_matrix(value_1, text, 0.0, 0.0, 0.0, 0.0);
        AT(float, text, 8) =
            (float)(AS(float, get_portal_scale(*pointer_1)) * *(float *)&portal_effect_vertical_offset) + AT(float, text, 8);
    }
}

// Restores the saved transparency of one of two entities.
int64 restore_entity_alpha(uint32 arg_1) {
    int64 result;
    int128 *tracked_entity_slot;

    tracked_entity_slot = (int128 *)((char *)&portals_data_2f4e20 + 24 * arg_1);
    result = get_entity_from_handle(tracked_entity_slot);
    if (result) {
        result = call_native_int(NATIVE_GET_ENTITY_PROOFS, tracked_entity_slot, 2, 0, 0, 0);
        if ((uint8)result == 0xFF)
            result = call_native_int(NATIVE_SET_ENTITY_PROOFS, tracked_entity_slot, 4, *((int *)tracked_entity_slot + 4), 0, 0);
    }
    *((uint32 *)tracked_entity_slot + 5) = 0;
    return result;
}

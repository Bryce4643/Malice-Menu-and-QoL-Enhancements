// ============================================================================
//  Scripthook
//  The interface of ScriptHook VI.
//
//  In this file:
//    Scripthook                                   24
// ============================================================================

#include "functions.h"

// ============================================================================
//  Scripthook
// ============================================================================

// Probably: stores a block of game functions after a stack check.
int64 set_scripthook_game_functions(int64 arg_1) {
    return memcpy_import();
}

// Creates a model at a position with a heading, loading it if needed, and logs it.
int64 spawn_model_with_heading(uint64 arg_1, int64 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int frame_count;
    char vehicle_object;
    uint8 vehicle_object_2;
    uint32 vehicle_object_3;
    Vec128 vector_3;
    int128 wide_1;
    float amount_2;

    amount_2 = amount_1;
    vector_3 = mm_movelh_ps(vector_1, vector_2);
    wide_1 = 0;
    frame_count = get_frame_count();
    vehicle_object = create_vehicle_object(arg_1, &vector_3, &wide_1, amount_1);
    vehicle_object_2 = 1;
    if (!vehicle_object) {
        if (load_model_before_spawn(arg_1))
            vehicle_object_2 = create_vehicle_object(arg_1, &vector_3, &wide_1, amount_2);
        else
            vehicle_object_2 = 0;
    }
    vehicle_object_3 = vehicle_object_2;
    log_spawn_result(1, arg_1, &wide_1, arg_2, vehicle_object_2, frame_count);
    return vehicle_object_3;
}

// Requests an unloaded model by hand and waits for it.
char load_model_before_spawn(int64 object_creation) {
    int value_1, value_5, value_6, value_7;
    int64 value_2, value_3;
    uint64 value_4;
    int128 wide_1;
    int128 *run_prepared_native_handler_2;
    int128 *run_prepared_native_handler_3;
    int128 *run_prepared_native_handler_4;

    get_spawn_diagnostics(&wide_1);
    if (value_7 != 6)
        return 0;
    begin_native_call_context(0x622A2E49ED7C4747LL);
    add_native_call_argument(object_creation);
    run_prepared_native_handler_2 = run_prepared_native_handler();
    if (run_prepared_native_handler_2) {
        if (*(uint32 *)run_prepared_native_handler_2)
            return 0;
    }
    begin_native_call_context(0x8E930071290C4928LL);
    add_native_call_argument(object_creation);
    run_prepared_native_handler_3 = run_prepared_native_handler();
    if (!run_prepared_native_handler_3 || !*(uint32 *)run_prepared_native_handler_3) {
        note_missing_part_id(object_creation);
        return 0;
    }
    value_1 = scripthook_int_226030;
    if (scripthook_int_226030 > 0) {
        value_2 = 31;
        if ((uint32)(scripthook_int_226030 - 1) < 0x1FuLL)
            value_2 = (uint32)(scripthook_int_226030 - 1);
        value_3 = 8 * value_2 + 8;
        value_4 = 0;
        while (scripthook_data_225f30[value_4 / 8] != object_creation) {
            value_4 += 8LL;
            if (value_3 == value_4)
                goto LABEL_12;
        }
        return 0;
    }
LABEL_12:
    ++scripthook_int_226030;
    value_5 = value_1 + 31;
    if (value_1 >= 0)
        value_5 = value_1;
    scripthook_data_225f30[value_1 - (value_5 & 0xFFFFFFE0)] = object_creation;
    begin_native_call_context(0x9DB903CF05D701C5LL);
    add_native_call_argument(object_creation);
    add_native_call_argument(0);
    run_prepared_native_handler();
    value_6 = 90;
    while (1) {
        begin_native_call_context(0x622A2E49ED7C4747LL);
        add_native_call_argument(object_creation);
        run_prepared_native_handler_4 = run_prepared_native_handler();
        if (run_prepared_native_handler_4) {
            if (*(uint32 *)run_prepared_native_handler_4)
                break;
        }
        if (!(uint8)yield_script_routine_frame())
            return 0;
        if (!--value_6) {
            write_log_line(aSpawnAskedForB);
            return 0;
        }
    }
    write_log_line(aSpawnLoadedByH);
    return 1;
}

// Creates a second kind of object at a position, retrying after loading the model.
int64 spawn_model_without_heading(uint64 arg_1, int64 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int frame_count;
    char world_object;
    uint8 world_object_2;
    uint32 world_object_3;
    Vec128 vector_3;
    uint128 buffer_1[3];

    vector_3 = mm_movelh_ps(vector_1, vector_2);
    buffer_1[0] = 0;
    frame_count = get_frame_count();
    world_object = create_world_object(arg_1, &vector_3, buffer_1);
    world_object_2 = 1;
    if (!world_object) {
        if (load_model_before_spawn(arg_1))
            world_object_2 = create_world_object(arg_1, &vector_3, buffer_1);
        else
            world_object_2 = 0;
    }
    world_object_3 = world_object_2;
    log_spawn_result(2, arg_1, buffer_1, arg_2, world_object_2, frame_count);
    return world_object_3;
}

// Creates a third kind of object at a position with heading and logs the result.
int64 spawn_third_model_kind(int64 arg_1, int64 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in, float amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int frame_count;
    char ped;
    uint8 ped_directly;
    uint32 ped_directly_2;
    Vec128 vector_3;
    float amount_2;
    int64 buffer_1[3];

    amount_2 = amount_1;
    vector_3 = mm_movelh_ps(vector_1, vector_2);
    *(uint128 *)buffer_1 = 0;
    frame_count = get_frame_count();
    ped = create_ped_in_steps(arg_1, vector_3.m128_f32, buffer_1, amount_1);
    ped_directly = 1;
    if (!ped) {
        if (load_model_before_spawn(arg_1))
            ped_directly = create_ped_directly(arg_1, &vector_3, buffer_1, AS_DOUBLE((uint64)LOW32(amount_2)));
        else
            ped_directly = 0;
    }
    ped_directly_2 = ped_directly;
    log_spawn_result(3, arg_1, buffer_1, arg_2, ped_directly, frame_count);
    return ped_directly_2;
}

// Exported wrapper that draws a shape with four coordinates.
int64 export_draw_rectangle(double amount_1, double amount_2, double amount_3, double amount_4, int64 arg_1) {
    return queue_rectangle_draw(*(float *)&amount_1, *(float *)&amount_2, *(float *)&amount_3, *(float *)&amount_4, 0.0, arg_1);
}

extern _UNKNOWN inside_1ea6a;

// Returns early without a name, else draws the named picture. Careful: it goes on inside of another function,
// and this C does not show what it hands over; the ELF uses the exact code.
int64 export_draw_texture_by_name(int64 arg_1) {
    uint32 value_1, value_2;
    float amount_1, amount_2, amount_3;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    amount_1 = 0;
    amount_2 = 0;
    amount_3 = 0;
    if (!arg_1)
        continue_at(inside_1ea6a);
    return draw_named_picture(arg_1, value_2, value_1, amount_1, amount_2, amount_3);
}

// Finds a picture by name in two ways and draws it at a position and size.
int64 draw_named_picture(int64 arg_1, uint32 arg_2, uint32 arg_3, float amount_1, float amount_2, float amount_3) {
    int64 rewrite_key_prompts, result;
    float amount_4, fmaxf_2, amount_5;
    uint8 buffer_1[268];

    rewrite_key_prompts = arg_1;
    amount_5 = amount_1;
    fmaxf_2 = amount_2;
    amount_4 = amount_3;
    if (is_single_utf8_character((char *)arg_1) && record_key_hint_area((char *)arg_1, amount_5, fmaxf_2, amount_4) ||
        (rewrite_key_prompts = (int64)rewrite_key_prompts_in_text((uint8 *)arg_1, buffer_1, 0x100u, 0)) != 0)
        strlen();
    else
        rewrite_key_prompts = 0;
    queue_text_draw(rewrite_key_prompts, arg_2, arg_3, 0, amount_5, fmaxf_2, amount_4);
    return result;
}

// Probably: exported wrapper that forwards to a world routine.
int64 export_world_query_wrapper(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3) {
    int64 result;

    draw_filled_polygon((float *)arg_1, arg_2, arg_3, amount_1, amount_2, amount_3);
    return result;
}

// Probably: exported wrapper that forwards six values to another routine.
int64 export_screen_query_wrapper(int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5,
                                  double amount_6) {
    {
        ((void (*)())draw_filled_quad)(arg_1, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6);
        return 0;
    }
}

extern _UNKNOWN inside_1eacb;

// Checks the list and count before requesting textures. Careful: it goes on inside of another function, and this
// C does not show what it hands over; the ELF uses the exact code.
int64 export_request_textures(int64 arg_1, int arg_2) {
    if (!arg_1 || arg_2 <= 0)
        continue_at(inside_1eacb);
    return request_texture_id_list(arg_1, arg_2);
}

// Returns the texture index for a path or -1.
int64 export_find_texture(int64 arg_1) {
    uint32 loadable_texture_file;

    if (!arg_1)
        return 0xFFFFFFFFLL;
    loadable_texture_file = find_loadable_texture_file(arg_1);
    strlen();
    return loadable_texture_file;
}

// Probably: exported wrapper that forwards to a texture routine.
int64 export_texture_size_wrapper(int64 arg_1, double amount_1, double amount_2, double amount_3, double amount_4, double amount_5) {
    return queue_full_texture_draw(arg_1, amount_1, amount_2, amount_3, amount_4, AS(vec_f4, amount_5));
}

// Blocks mouse, keyboard or controller input according to flag bits.
int64 export_block_game_input(int64 arg_1) {
    int64 result;

    if ((arg_1 & 1) != 0)
        result = note_mouse_block_time();
    if ((arg_1 & 0xC) != 0)
        result = note_menu_open_time();
    if ((arg_1 & 2) != 0) {
        note_keyboard_block_time();
        block_keys_for_frames(61536);
    }
    return result;
}

// Exported function that does nothing.
int64 export_empty_setter(int64 arg_1) {
    int64 result;

    set_key_event_sender(arg_1);
    return result;
}

// Exported function with no effect.
int64 export_empty_reset(void) {
    int64 result;

    set_key_event_sender(0);
    return result;
}

// Always returns 0.
int64 export_return_zero(void) {
    return 0;
}

// Returns the fixed number 9472.
int64 export_get_game_version(void) {
    return 9472;
}

// Probably: fills a given record with fixed data and returns success.
int64 export_fill_info_record(int64 arg_1) {
    if (!arg_1)
        return 0;
    read_new_button_presses();
    memcpy_import();
    return 1;
}

// Queues a mod script for starting, up to 32.
int64 register_mod_script(int64 arg_1, int64 arg_2, int arg_3, int arg_4, int arg_5, int arg_6) {
    int64 value_1;
    char value_2;
    uint32 skipped_wait_time;
    char *text;

    text = aNoRoomForAnoth;
    if (scripthook_int_3602a0 - scripthook_int_3602a4 != 32) {
        value_1 = arg_2;
        arg_2 = 0;
        if ((uint8)forward_two_argument_call(inside_6b58c, 0)) {
            value_2 = scripthook_int_3602a0++;
            scripthook_data_3602b0[value_2 & 0x1F] = value_1;
            flag_module_at_address();
            text = aScriptRegister;
            if ((uint32)get_skipped_wait_time()) {
                skipped_wait_time = get_skipped_wait_time();
                arg_2 = skipped_wait_time;
                write_log_line_cc1cc("start: %u ms of waiting saved", skipped_wait_time);
            }
        }
    }
    return write_log_line_cc1cc(text, arg_2, *(uint64 *)&arg_3, *(uint64 *)&arg_4, *(uint64 *)&arg_5, *(uint64 *)&arg_6);
}

// Takes the next queued script and runs it on a thread block. Careful: this C does not know where the original
// gets eax from; the ELF uses the exact code.
int64 run_registered_script() {
    int value_1, current_caller_mod;
    int64 main_thread_block;
    void (*value_2)(void);
    int buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    scripthook_int_3602a4 = value_1 + 1;
    value_2 = (void (*)(void))scripthook_data_3602b0[value_1 & 0x1F];
    current_caller_mod = find_current_caller_mod();
    enter_mod_context(buffer_1, current_caller_mod, 1);
    main_thread_block = get_main_thread_block();
    if ((uint8)switch_thread_block_start(main_thread_block))
        value_2();
    return leave_mod_context(buffer_1);
}

// Does nothing.
void ignore_script_call(void) {
    ;
}

// Gives up the script's turn for a time.
int64 wait_for_script(int64 arg_1) {
    return give_mods_frame_turn(arg_1);
}

// Returns -1.
int64 return_minus_one_stub(void) {
    return 0xFFFFFFFFLL;
}

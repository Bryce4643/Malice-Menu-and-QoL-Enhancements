// ============================================================================
//  Sdl
//  SDL, as far as mods use it: controllers above all.
//
//  In this file:
//    Sdl                                          41
// ============================================================================

#include "functions.h"

// ============================================================================
//  Sdl
// ============================================================================

// Returns the table of SDL functions.
char ***get_sdl_export_table(void) {
    return &sdl_pointer_1ea198;
}

// Resets the SDL error text to empty.
char SDL_ClearError(void) {
    sdl_pointer_1ea6a0 = &data_15b0c2;
    return 1;
}

// Accepts the supported subsystems and sets an error for others.
bool SDL_Init(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    if ((arg_4 & 0xFFFF9DFF) != 0)
        sdl_pointer_1ea6a0 = aThatOperationI;
    return (arg_4 & 0xFFFF9DFF) == 0;
}

// Always reports a gamepad.
char SDL_HasGamepad(void) {
    return 1;
}

// True for gamepad id 1.
bool SDL_IsGamepad(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    return arg_4 == 1;
}

// Returns Sony's vendor number for id 1.
int16 SDL_GetGamepadVendorForID(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int16 result;

    result = 1356;
    if (arg_4 != 1) {
        sdl_pointer_1ea6a0 = aJoystickNotFou;
        return 0;
    }
    return result;
}

// Returns the DualSense product number for id 1.
int16 SDL_GetGamepadProductForID(int64 arg_1, int64 arg_2, int64 arg_3, int arg_4) {
    int16 result;

    result = 3302;
    if (arg_4 != 1) {
        sdl_pointer_1ea6a0 = aJoystickNotFou;
        return 0;
    }
    return result;
}

// Returns Sony's vendor number for the one gamepad.
int16 SDL_GetGamepadVendor(int64 arg_1, int64 arg_2, int64 arg_3, void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 1356;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0;
}

// Returns the DualSense product number for the one gamepad.
int16 SDL_GetGamepadProduct(int64 arg_1, int64 arg_2, int64 arg_3, void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 3302;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0;
}

// True for the one gamepad handle.
bool SDL_GamepadConnected(int64 arg_1, int64 arg_2, int64 arg_3, void *pointer_1) {
    if (pointer_1 != &sdl_data_319c34)
        sdl_pointer_1ea6a0 = aParameterGamep;
    return pointer_1 == &sdl_data_319c34;
}

// Tells whether the gamepad has the given button.
bool SDL_GamepadHasButton(int64 arg_1, int64 arg_2, uint32 arg_3, void *pointer_1) {
    bool result;

    if (pointer_1 == &sdl_data_319c34) {
        result = 1;
        if (arg_3 >= 0xF)
            return arg_3 == 20;
    } else {
        sdl_pointer_1ea6a0 = aParameterGamep;
        return 0;
    }
    return result;
}

// Reads the pad and tells whether a button is pressed.
bool PC_CALL SDL_GetGamepadButton(int64 arg_1, int64 arg_2) {
    int value_1, value_3;
    int64 value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = arg_2;
    if ((uint32)arg_2 > 0x14)
        return 0;
    value_3 = 0;
    value_2 = 0;
    export_fill_info_record(&value_2);
    return (uint16)(sdl_data_19e430[value_1] & value_2) != 0;
}

// True for axes 0 to 5.
bool SDL_GamepadHasAxis(int64 arg_1, int64 arg_2, uint32 arg_3, void *pointer_1) {
    if (pointer_1 != &sdl_data_319c34)
        sdl_pointer_1ea6a0 = aParameterGamep;
    return pointer_1 == &sdl_data_319c34 && arg_3 < 6;
}

// Returns the value of a gamepad axis.
int64 PC_CALL SDL_GetGamepadAxis(int64 arg_1, int64 arg_2) {
    return read_gamepad_axis_value((void *)arg_1, arg_2);
}

// Returns an axis value, stretching the triggers to the joystick range.
uint64 PC_CALL SDL_GetJoystickAxis(int64 arg_1, int64 arg_2) {
    int value_1, value_3;
    uint64 result;
    bool value_2;

    value_1 = arg_2;
    result = read_gamepad_axis_value((void *)arg_1, arg_2);
    if (value_1 >= 4) {
        if ((uint8 *)arg_1 == &sdl_data_319c34) {
            if ((uint32)value_1 <= 5) {
                value_2 = (uint16)result == 0;
                value_3 = 2 * result;
                LOW16(value_3) = value_3 - value_2;
                return (uint32)(value_3 - 0x7FFF);
            }
        } else {
            sdl_pointer_1ea6a0 = aParameterGamep;
        }
    }
    return result;
}

// Reads the pad and tells whether a joystick button is pressed.
bool PC_CALL SDL_GetJoystickButton(int64 arg_1, int64 arg_2) {
    int64 value_1, value_2;
    int value_3;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_1 = (uint32)arg_2;
    if ((uint32)arg_2 > 0xB)
        return 0;
    if ((uint32)arg_2 == 11)
        value_1 = 20;
    value_3 = 0;
    value_2 = 0;
    export_fill_info_record(&value_2);
    return (uint16)(sdl_data_19e430[value_1] & value_2) != 0;
}

// Rearranges the direction bits into SDL hat bits. Careful: this C does not know where the original gets eax
// from; the ELF uses the exact code.
int64 combine_hat_direction_bits() {
    uint32 value_1;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    return (value_1 & 1 | (value_1 >> 2) & 2) + 2 * (value_1 & 6);
}

// Reads the pad and returns the direction pad as a hat value.
int64 PC_CALL SDL_GetJoystickHat() {
    int64 value_1;
    int value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10;

    value_2 = 0;
    value_1 = 0;
    export_fill_info_record(&value_1);
    return combine_hat_direction_bits();
}

// Probably: returns the address of a fixed SDL data block.
void *get_static_sdl_state_array(void) {
    return 0x2DCE90LL;
}

// Returns the current error text.
void *SDL_GetError(void) {
    return sdl_pointer_1ea6a0;
}

// Returns which of the supported subsystems are started.
int64 SDL_WasInit(int arg_1) {
    int64 result;

    result = arg_1 & 0x6200;
    if (!arg_1)
        return 25088;
    return result;
}

// Does nothing.
void ignore_sdl_call(void) {
    ;
}

// Returns a list holding gamepad id 1.
uint64 *SDL_GetGamepads(uint32 *pointer_1) {
    uint64 *result;

    result = (uint64 *)malloc_a8935(8);
    if (pointer_1)
        *pointer_1 = result != 0;
    if (result)
        *result = 1;
    return result;
}

// Returns the DualSense name for id 1.
char *SDL_GetGamepadNameForID(int arg_1) {
    if (arg_1 == 1)
        return aDualsenseWirel;
    sdl_pointer_1ea6a0 = aJoystickNotFou;
    return 0;
}

// Returns player 0 for id 1, else -1.
int64 SDL_GetGamepadPlayerIndexForID(int arg_1) {
    if (arg_1 != 1)
        sdl_pointer_1ea6a0 = aJoystickNotFou;
    return (uint32) - (arg_1 != 1);
}

// Returns the PS5 gamepad type for id 1.
int64 SDL_GetGamepadTypeForID(int arg_1) {
    int64 result;

    result = 6;
    if (arg_1 != 1) {
        sdl_pointer_1ea6a0 = aJoystickNotFou;
        return 0;
    }
    return result;
}

// True for id 1, else sets an error.
int64 check_joystick_id_exists(int arg_1) {
    if (arg_1 != 1)
        sdl_pointer_1ea6a0 = aJoystickNotFou;
    return arg_1 == 1;
}

// Returns the gamepad handle for id 1.
void *SDL_OpenGamepad(int arg_1) {
    if (arg_1 == 1)
        return &sdl_data_319c34;
    sdl_pointer_1ea6a0 = aJoystickNotFou;
    return 0;
}

// Returns the gamepad handle for player 0.
void *SDL_GetGamepadFromPlayerIndex(int arg_1) {
    if (!arg_1)
        return &sdl_data_319c34;
    sdl_pointer_1ea6a0 = aJoystickNotFou;
    return 0;
}

// Returns the same handle for the valid gamepad.
void *SDL_GetGamepadJoystick(void *pointer_1) {
    void *result;

    result = &sdl_data_319c34;
    if (pointer_1 != &sdl_data_319c34) {
        sdl_pointer_1ea6a0 = aParameterGamep;
        return 0;
    }
    return result;
}

// True for the valid gamepad handle.
int64 SDL_JoystickConnected(void *pointer_1) {
    if (pointer_1 != &sdl_data_319c34)
        sdl_pointer_1ea6a0 = aParameterGamep;
    return pointer_1 == &sdl_data_319c34;
}

// Returns the DualSense name for the valid handle.
char *SDL_GetGamepadName(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return aDualsenseWirel;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0;
}

// Returns player 0 for the valid handle, else -1.
int64 SDL_GetGamepadPlayerIndex(void *pointer_1) {
    if (pointer_1 != &sdl_data_319c34)
        sdl_pointer_1ea6a0 = aParameterGamep;
    return (uint32) - (pointer_1 != &sdl_data_319c34);
}

// Returns id 1 for the valid handle.
int64 SDL_GetGamepadID(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 1;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0xFFFFFFFFLL;
}

// Returns the PS5 type for the valid handle.
int64 SDL_GetGamepadType(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 6;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0;
}

// Returns true for the valid handle, else sets an error.
int64 check_gamepad_handle_call(void *pointer_1) {
    if (pointer_1 != &sdl_data_319c34)
        sdl_pointer_1ea6a0 = aParameterGamep;
    return pointer_1 == &sdl_data_319c34;
}

// Reads the pad and returns a stick or trigger value.
uint64 read_gamepad_axis_value(void *pointer_1, uint32 arg_1) {
    int64 value_1;
    uint64 value_2;
    int value_3;

    if (pointer_1 != &sdl_data_319c34) {
        sdl_pointer_1ea6a0 = aParameterGamep;
    LABEL_4:
        LOW32(value_1) = 0;
        return (uint32)value_1;
    }
    if (arg_1 > 5)
        goto LABEL_4;
    value_3 = 0;
    value_2 = 0;
    export_fill_info_record(&value_2);
    if (arg_1 < 4) {
        LOW32(value_1) = -(arg_1 & 1);
        LOW16(value_1) = *((uint16 *)&value_2 + arg_1 + 2) ^ value_1;
    } else {
        return (16843010 * (uint64)(0x7FFF * (uint32)(uint8)(value_2 >> ((8 * (arg_1 != 4)) | 0x10u)))) >> 32;
    }
    return (uint32)value_1;
}

// Returns 6 for the valid handle.
int64 SDL_GetNumJoystickAxes(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 6;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0xFFFFFFFFLL;
}

// Returns 12 for the valid handle.
int64 SDL_GetNumJoystickButtons(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 12;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0xFFFFFFFFLL;
}

// Returns 1 for the valid handle.
int64 SDL_GetNumJoystickHats(void *pointer_1) {
    if (pointer_1 == &sdl_data_319c34)
        return 1;
    sdl_pointer_1ea6a0 = aParameterGamep;
    return 0xFFFFFFFFLL;
}

// Sets the not supported error and returns zero.
int64 report_unsupported_sdl_operation(void) {
    sdl_pointer_1ea6a0 = aThatOperationI;
    return 0;
}

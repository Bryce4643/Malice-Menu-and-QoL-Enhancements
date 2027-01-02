// ============================================================================
//  Phone Browser
//  The menu's pages inside the in-game phone browser.
//
//  In this file:
//    Browser Control                              6
//    Building Pages                               10
// ============================================================================

#include "functions.h"

// ============================================================================
//  Browser Control
// ============================================================================

// Records history and asks for a URL, or shows that a page is loading.
// LEOSTRIP: removed (phone web browser).
int64 open_browser_page(uint8 *pointer_1, int64 arg_1, int arg_2) {
    return 0;
}

// Returns the browser block in shared memory if its magic matches.
int64 get_browser_shared_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -65344) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 65344LL) == 826431304)
            return (*(uint64 *)0x9200000800) + 65344LL;
    }
    return result;
}

// Checks the browser buffer exists and no request is pending.
int64 is_browser_ready(void) {
    int64 browser_shared_block;
    int64 result;

    browser_shared_block = get_browser_shared_block();
    result = 0;
    if (browser_page_memory && !is_browser_page_loading && browser_page_built_number == browser_page_request_number)
        return !browser_shared_block || AT(uint32, browser_shared_block, 8) == AT(uint32, browser_shared_block, 12);
    return result;
}

// Copies the address into the request buffer.
uint64 copy_requested_url(int64 arg_1) {
    uint64 result;
    char value_1;

    for (result = 0;; ++result) {
        value_1 = AT(uint8, arg_1, result);
        if (!value_1 || result > 0x3FE)
            break;
        *((uint8 *)&browser_page_memory + result + 44) = value_1;
    }
    *((uint8 *)&browser_page_memory + result + 44) = 0;
    return result;
}

// Finds the phone interface app and logs its state changes.
int64 get_cellphone_ui_state() {
    int64 value_1, value_2, value_3, value_6, value_9, value_10, value_12, value_14, value_15, value_16;
    uint32 value_4, value_5, value_7, value_13;
    uint64 value_8;
    int64 *pointer_1;
    int64 (*value_11)(int64 *);

    value_1 = (*(uint64 *)GAME_EB6F518);
    LOW32(value_2) = -1;
    if ((uint32)is_valid_pointer((*(uint64 *)GAME_EB6F518))) {
        value_3 = AT(uint64, value_1, 32);
        pointer_1 = 0;
        if ((uint32)is_valid_pointer(value_3)) {
            value_4 = AT(uint16, value_1, 40);
            value_5 = 0;
            while (value_4 <= 0x400 && value_5 < value_4) {
                value_6 = 16LL * ((value_5 + value_4) >> 1);
                value_7 = AT(uint32, value_6, value_3);
                if (value_7 == -1001778985) {
                    pointer_1 = *(int64 **)(value_6 + value_3 + 8);
                    break;
                }
                if (value_7 < 0xC44A10D7)
                    value_5 = ((value_5 + value_4) >> 1) + 1;
                else
                    value_4 = (value_5 + value_4) >> 1;
            }
            if ((uint32)is_valid_pointer(pointer_1))
                value_10 = *pointer_1;
            else
                value_10 = 0;
            if ((uint32)is_valid_pointer(value_10) &&
                (value_11 = *(int64(**)(int64 *))(value_10 + 56), (uint64)value_11 - 0x400000 <= GAME_8F6BFFF))
                value_9 = value_11(pointer_1);
            else
                value_9 = 0;
            value_8 = 0;
            if ((uint32)is_valid_pointer(value_9)) {
                value_12 = AT(uint64, value_9, 8);
                if ((uint32)is_valid_pointer(value_12)) {
                    value_13 = AT(uint32, value_12, 4) - 1;
                    if (value_13 <= 0x3E) {
                        value_14 = AT(uint64, value_12, 8);
                        if ((uint32)is_valid_pointer(value_14)) {
                            value_15 = *(uint64 *)(value_14 + 8LL * value_13);
                            if ((uint32)is_valid_pointer(value_15))
                                value_8 = AT(uint32, value_15, 8);
                        }
                    }
                }
                LOW32(value_2) = 0;
                if (AT(uint8, value_9, 34) == 2 && !AT(uint16, value_9, 32))
                    value_2 = (uint32)value_8 != -554930531;
                value_8 <<= 32;
            }
        } else {
            value_8 = 0;
            value_9 = 0;
        }
    } else {
        value_8 = 0;
        value_9 = 0;
        LOW32(pointer_1) = 0;
    }
    value_16 = (uint32)(value_2 + 2);
    if ((uint32)is_valid_pointer(value_9))
        value_16 |= (16 * (uint32)AT(uint8, value_9, 34)) | value_8 | (AT(uint16, value_9, 32) << 12);
    if (value_16 != phone_browser_long_2f46f8) {
        phone_browser_long_2f46f8 = value_16;
        write_log_line("phone: ui app cellphone %d (app %x base %x state %x)", value_2, (uint32)pointer_1, value_9, value_16);
    }
    return (uint32)value_2;
}

// Drives the phone browser tile and filters its input.
// LEOSTRIP: removed (phone web browser).
void update_phone_browser_input(int64 arg_1, int arg_2) {
}

// ============================================================================
//  Building Pages
// ============================================================================

extern _UNKNOWN __SET_PAIR__;

// Finds the in-game phone's screen and draws the menu's content into it.
// LEOSTRIP: removed (phone web browser).
char draw_phone_browser_overlay(int64 arg_1) {
    return 0;
}

// Builds an error, about or demo page in the page buffer.
int64 build_local_browser_page(int64 text_2, uint32 arg_1) {
    int64 current_browser_page_memory, value_1, i, result;
    int value_2;
    char value_3, value_4;
    uint32 *pointer_1;
    char *text_3;
    uint8 *text_4;
    char *text_5;
    uint8 *text_6;
    uint8 *text_7;
    uint8 *text_8;
    uint8 *text_9;
    uint8 *text_10;
    uint8 *text_11;
    uint8 *text_12;
    uint8 *text_13;
    uint8 *text_14;
    uint8 *text_15;
    uint8 *text_16;
    uint8 *text_17;
    uint8 *text_18;
    uint8 *text_19;
    uint8 *text_20;
    uint8 *text_21;
    uint8 *text_22;
    const char *text_23;
    uint8 *text_24;
    uint8 *text_25;
    uint8 *text_26;
    uint8 *text_27;
    const char *text_28;
    uint8 *text_29;
    uint8 *text_30;
    uint8 *utf8_string;
    uint8 *text_31;
    uint32 *current_browser_page_memory_2;
    uint8 buffer_1[1040];
    uint64 buffer_2[6];

    current_browser_page_memory = browser_page_memory;
    value_1 = 528;
    pointer_1 = (uint32 *)(browser_page_memory + 1048584);
    while (value_1) {
        *pointer_1++ = 0;
        --value_1;
    }
    AT(uint64, current_browser_page_memory, 0x100000) = 0x1434F4457LL;
    AT(uint32, current_browser_page_memory, 1048604) = 96;
    AT(uint32, current_browser_page_memory, 1048612) = 2016;
    AT(uint64, current_browser_page_memory, 1048620) = 0x84800000840LL;
    *(uint32 *)((char *)0x100040LL + current_browser_page_memory) = -1;
    AT(uint64, current_browser_page_memory, 1048632) = -1;
    append_page_string(data_265828, 1);
    if (arg_1) {
        text_3 = "This site can't be reached";
        if (arg_1 == -100)
            text_3 = "No connection";
        text_4 = translate_text(text_3);
        add_page_element(2, 0, text_4, 0);
        add_page_element(1, 1, (void *)text_2, 0);
        if (arg_1 == -100) {
            text_5 = "The browser needs the Leonida loader's helper: start the game with the Leonida loader.";
        } else if (arg_1 < 0xFFFFFFF6) {
            text_5 = "Something went wrong.";
        } else {
            text_5 = (char *)phone_browser_data_27c840 + phone_browser_data_27c840[~arg_1];
        }
        text_30 = translate_text(text_5);
        add_page_element(1, 0, text_30, 0);
        if (arg_1 == -5) {
            utf8_string = copy_utf8_string(buffer_1, buffer_2, "insecure:");
            copy_utf8_string(utf8_string, buffer_2, text_2);
            text_31 = translate_text("Open anyway (not secure)");
            add_page_element(1, 0, text_31, buffer_1);
        }
        value_3 = 1;
        value_4 = 16;
        text_29 = translate_text("Square: try again. Circle: back. L1: start page.");
        text_28 = 0;
        goto LABEL_26;
    }
    if (AT(uint8, text_2, 6) != 100) {
        add_page_element(11, 0, 0, 0);
        add_page_element(2, 0, "Web Broweser", 0);
        text_24 = translate_text("Triangle: type an address or search. Cross: open the selected link. Circle: back. Square: reload. L1: "
                                 "this page. R1: readable mode.");
        add_page_element(1, 0, text_24, 0);
        text_25 = translate_text("Bookmarks");
        add_page_element(3, 0, text_25, 0);
        for (i = 1; i != 13; i += 2)
            add_page_element(5, 0, phone_browser_pointer_225320[i - 1], (int64)phone_browser_pointer_225320[i]);
        text_27 = translate_text("Demo page (offline)");
        text_28 = "about:demo";
        value_3 = 5;
        value_4 = 0;
        text_29 = text_27;
    LABEL_26:
        add_page_element(value_3, value_4, text_29, text_28);
        goto LABEL_27;
    }
    buffer_2[0] = text_2;
    text_6 = translate_text("Demo page");
    value_2 = 0;
    add_page_element(2, 0, text_6, 0);
    add_page_element(11, 0, 0, "about:home");
    text_7 = translate_text("Plain text, ");
    add_page_element(1, 0, text_7, 0);
    text_8 = translate_text("bold");
    add_page_element(0, 1, text_8, 0);
    add_page_element(0, 0, ", ", 0);
    text_9 = translate_text("italic");
    add_page_element(0, 2, text_9, 0);
    add_page_element(0, 0, ", ", 0);
    text_10 = translate_text("underlined");
    add_page_element(0, 4, text_10, 0);
    add_page_element(0, 0, ", ", 0);
    add_page_element(0, 8, "code()", 0);
    text_11 = translate_text(" and ");
    add_page_element(0, 0, text_11, 0);
    text_12 = translate_text("a link back to the start page");
    add_page_element(0, 0, text_12, "about:home");
    text_13 = translate_text(" inside a sentence.");
    add_page_element(0, 0, text_13, 0);
    text_14 = translate_text("Lists");
    add_page_element(3, 0, text_14, 0);
    text_15 = translate_text("A bullet item");
    add_page_element(5, 0, text_15, 0);
    text_16 = translate_text("Linked item: example.com");
    add_page_element(5, 0, text_16, "http://example.com/");
    text_17 = translate_text("1. A numbered item");
    add_page_element(6, 0, text_17, 0);
    text_18 = translate_text("2. Another one");
    add_page_element(6, 0, text_18, 0);
    text_19 = translate_text("Pre-formatted and quote");
    add_page_element(4, 0, text_19, 0);
    add_page_element(7, 0, "int main(void) {", 0);
    add_page_element(10, 0, "    return 0;", 0);
    add_page_element(10, 0, "}", 0);
    text_20 = translate_text("A quoted paragraph, drawn in grey.");
    add_page_element(8, 0, text_20, 0);
    add_page_element(9, 0, 0, 0);
    while (value_2 != 12) {
        text_21 = translate_text("Leonida Web draws the page as styled text, pictures and links in the phone. ");
        add_page_element(1, 0, text_21, 0);
        text_22 = translate_text("Up and Down go from link to link, Left and Right turn a page, the left stick scrolls. ");
        add_page_element(0, 0, text_22, 0);
        text_23 = "about:demo";
        if ((value_2 & 1) == 0)
            text_23 = "about:home";
        add_page_element(0, 0, "Link", text_23);
        ++value_2;
    }
    text_26 = translate_text("End of the demo page.");
    add_page_element(1, 16, text_26, 0);
    text_2 = buffer_2[0];
LABEL_27:
    current_browser_page_memory_2 = (uint32 *)browser_page_memory;
    current_browser_page_memory_2[262148] = append_page_string((char *)text_2, 1);
    current_browser_page_memory_2[262146] = current_browser_page_memory_2[262157] + 2120;
    result = is_page_data_valid((uint32 *)(browser_page_memory + 0x100000), 0x2000u);
    if (!(uint32)result)
        result = write_log_line("phone: own page invalid");
    is_local_page_built = 1;
    ++browser_page_request_number;
    return result;
}

// Appends a text or link element to the page being built.
uint64 add_page_element(char arg_1, char arg_2, void *pointer_1, int64 text) {
    int64 current_browser_page_memory, current_browser_page_memory_2, value_1;
    uint64 result;
    int append_page_string_2;
    char *text_1;
    char *text_2;

    current_browser_page_memory = browser_page_memory;
    result = AT(uint32, browser_page_memory, 1048600);
    if (result <= 0x77) {
        current_browser_page_memory_2 = browser_page_memory;
        text_1 = (char *)0x100060LL + 16 * result + browser_page_memory;
        AT(uint32, browser_page_memory, 1048600) = result + 1;
        text_1[14] = arg_1;
        text_1[15] = arg_2;
        *((uint32 *)text_1 + 2) = -1;
        if (text) {
            current_browser_page_memory_2 = current_browser_page_memory;
            if (*(uint32 *)((char *)0x100020LL + current_browser_page_memory) <= 0x17u) {
                append_page_string_2 = append_page_string((char *)text, 1);
                value_1 = *(uint32 *)((char *)0x100020LL + current_browser_page_memory);
                current_browser_page_memory_2 = browser_page_memory;
                *(uint32 *)((char *)0x100020LL + current_browser_page_memory) = value_1 + 1;
                *(uint32 *)(current_browser_page_memory_2 + 4 * value_1 + 1050592) = append_page_string_2;
                *((uint16 *)text_1 + 6) = *(uint16 *)((char *)0x100020LL + current_browser_page_memory);
            }
        }
        if (arg_1 == 11) {
            result = -4286578560LL;
            *(uint64 *)((char *)0x100840LL + current_browser_page_memory_2) = -4286578560LL;
            *(uint32 *)text_1 = 0;
            AT(uint32, current_browser_page_memory, 1048616) = 1;
        } else {
            text_2 = (char *)&data_265828;
            if (pointer_1)
                text_2 = (char *)pointer_1;
            result = append_page_string(text_2, 0);
            *(uint32 *)text_1 = result;
            *((uint32 *)text_1 + 1) = AT(uint32, current_browser_page_memory, 1048628) - result;
        }
    }
    return result;
}

// Appends a string to the page's text pool and returns its offset.
int64 append_page_string(char *text, int arg_1) {
    int64 current_browser_page_memory, result, value_3;
    uint32 value_1;
    char value_2;

    current_browser_page_memory = browser_page_memory;
    result = AT(uint32, browser_page_memory, 1048628);
    value_1 = AT(uint32, browser_page_memory, 1048628);
    while (1) {
        value_2 = *text;
        value_3 = value_1;
        if (!*text || value_1 + 2120 > 0x1FFD)
            break;
        ++value_1;
        ++text;
        AT(uint32, current_browser_page_memory, 1048628) = value_1;
        *(uint8 *)(current_browser_page_memory + value_3 + 1050696) = value_2;
    }
    if (arg_1) {
        AT(uint32, current_browser_page_memory, 1048628) = value_1 + 1;
        *(uint8 *)(current_browser_page_memory + value_1 + 1050696) = 0;
    }
    return result;
}

// Validates the header and offsets of a page buffer.
int64 is_page_data_valid(uint32 *pointer_1, uint32 arg_1) {
    int64 result;
    uint64 value_1, value_2, value_3, value_4, value_5, value_6, j;
    int64 value_7, value_8, value_9, value_10, i, value_12, value_13, value_15, value_16;
    char value_11;
    int value_14;
    char *text_1;
    char *text_2;
    char *text_3;

    result = 0;
    if (arg_1 >= 0x48 && *pointer_1 == 1129268311 && pointer_1[1] == 1) {
        value_1 = (uint32)pointer_1[2];
        if ((uint32)value_1 <= arg_1 && (uint32)value_1 >= 0x48) {
            value_2 = (uint32)pointer_1[6];
            if (value_2 <= 0x1770) {
                value_3 = (uint32)pointer_1[8];
                if (value_3 <= 0x258) {
                    value_4 = (uint32)pointer_1[10];
                    if (value_4 <= 8) {
                        value_5 = (uint32)pointer_1[13];
                        value_6 = value_5 + (uint32)pointer_1[12];
                        if (value_6 <= value_1) {
                            value_7 = (uint32)pointer_1[7];
                            if ((value_7 & 3) == 0) {
                                value_8 = (uint32)pointer_1[9];
                                if ((value_8 & 3) == 0) {
                                    value_9 = (uint32)pointer_1[11];
                                    if ((value_9 & 3) == 0) {
                                        value_10 = 16 * value_2;
                                        if (value_7 + value_10 <= value_1 && value_8 + 4 * value_3 <= value_1 &&
                                            value_9 + 8 * value_4 <= value_1 && pointer_1[4] < (uint32)value_5 &&
                                            pointer_1[5] < (uint32)value_5 && !*((uint8 *)pointer_1 + value_6 - 1)) {
                                            text_1 = (char *)pointer_1 + value_7 + 14;
                                            for (i = 0; value_10 != i; i += 16) {
                                                value_11 = text_1[i];
                                                result = 0;
                                                if ((uint8)value_11 > 0xBu || *(uint16 *)&text_1[i - 2] > (uint16)value_3)
                                                    return result;
                                                value_12 = *(uint32 *)&text_1[i - 14];
                                                if (value_11 == 11) {
                                                    if ((uint32)value_12 >= (uint32)value_4)
                                                        return result;
                                                } else if (value_12 + (uint64) * (uint32 *)&text_1[i - 10] > value_5) {
                                                    return result;
                                                }
                                            }
                                            text_2 = (char *)pointer_1 + value_8;
                                            value_13 = 0;
                                            while (value_3 != value_13) {
                                                if (*(uint32 *)&text_2[4 * value_13++] >= (uint32)value_5)
                                                    return 0;
                                            }
                                            text_3 = (char *)pointer_1 + value_9 + 4;
                                            for (j = 0; value_4 != j; ++j) {
                                                value_14 = *(uint16 *)((char *)&pointer_1[2 * j] + value_9);
                                                if (!*(uint16 *)((char *)&pointer_1[2 * j] + value_9))
                                                    break;
                                                if ((uint16)value_14 > 0x200u)
                                                    break;
                                                value_15 = *(uint16 *)&text_3[8 * j - 2];
                                                if ((uint16)(value_15 - 513) < 0xFE00u)
                                                    break;
                                                value_16 = *(uint32 *)&text_3[8 * j];
                                                if (value_16 != 0xFFFFFFFFLL &&
                                                    ((value_16 & 3) != 0 || value_16 + value_15 * (uint64)(uint32)(4 * value_14) > value_1))
                                                    break;
                                            }
                                            return j >= value_4;
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Returns the current page buffer and its size.
int64 get_page_buffer(int *pointer_1) {
    int value_1;

    value_1 = 0x2000;
    if (!is_local_page_built)
        value_1 = 0x100000;
    *pointer_1 = value_1;
    if (browser_page_memory)
        return ((uint8)(is_local_page_built != 0) << 20) + browser_page_memory;
    else
        return 0;
}

// Probably: builds HTML and styled text for a delivered page with fonts and links.
int64 build_text_overlay_window(int64 arg_1, int64 arg_2) {
    int128 wide_1;
    int current_browser_page_request_number, value_2, value_3, value_4, value_5, value_8, value_10, value_11, value_12, value_13, value_19,
        value_20, value_22, value_28;
    int value_29, value_32, value_38, value_39, i;
    int64 result, row_alpha, value_21, value_26, value_27, row_label_object, value_30, row_label_object_2, value_31, text_7,
        row_label_object_3, value_35, value_36, value_37;
    int64 row_alpha_2, effect_shape_layer, value_40, effect_shape_layer_2, row_alpha_3, effect_shape_layer_3, shifted_accent_color_2,
        value_41, value_42, row_label_object_4, row_label_object_5, value_44, value_45, value_46;
    int64 value_47, row_label_object_6, value_48, text_11, value_51, value_52, value_53, value_54, value_55, value_56, row_alpha_4;
    uint32 value_1, shifted_accent_color, value_16, value_23, value_33, value_49, value_50, current_browser_page_request_number_2;
    Vec128 vector_1, vector_2, vector_3;
    uint64 value_6, value_7, value_9, value_43, value_57;
    char value_14, value_15, value_17, value_18;
    uint16 value_24;
    bool value_25;
    double flash_number_member, flash_number_member_2, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9,
        amount_11, amount_12, amount_13, amount_14;
    double amount_15;
    float amount_1, amount_10;
    int16 value_34;
    uint32 *pointer_1;
    char *text_1;
    char *text_2;
    char *text_3;
    char *text;
    char *text_4;
    char *text_5;
    uint32 *pointer_2;
    char *text_6;
    uint8 *append_string_2;
    uint8 *append_number_2;
    char *text_8;
    double buffer_1[6];
    uint8 *text_9;
    char *text_10;
    char *text_12;
    uint32 *pointer_3;

    value_56 = arg_2;
    current_browser_page_request_number = browser_page_request_number;
    result = get_page_buffer((int *)&value_49);
    HIGH32(browser_text_overlay_state) = current_browser_page_request_number;
    browser_overlay_item_count = 0;
    phone_browser_int_31d730 = -1;
    browser_overlay_text_offset = 0;
    if (!result ||
        (pointer_3 = (uint32 *)result, result = is_page_data_valid((uint32 *)result, value_49), pointer_1 = pointer_3, !(uint32)result)) {
        browser_page_built_number = current_browser_page_request_number;
        return result;
    }
    value_1 = pointer_3[14];
    value_2 = pointer_3[15];
    value_3 = pointer_3[16];
    current_browser_page_request_number_2 = current_browser_page_request_number;
    shifted_accent_color = 0xFFFFFF;
    value_4 = 2105636;
    row_alpha_4 = arg_1;
    if (value_1 != -1)
        shifted_accent_color = value_1;
    if (value_2 != -1)
        value_4 = value_2;
    value_5 = 1707435;
    if (value_3 != -1)
        value_5 = value_3;
    value_50 = value_4;
    phone_browser_int_31d71c = value_5;
    if (shifted_accent_color != phone_browser_int_31d718) {
        row_alpha_2 = row_alpha_4;
        phone_browser_int_31d718 = shifted_accent_color;
        amount_4 = 0.0;
        effect_shape_layer = value_56 + 408;
        invoke_flash_method(row_alpha_4, value_56 + 408, "clear", 0, 0);
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 0.0, 176.0, 864.0, 1200.0, 0.0, shifted_accent_color);
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 0.0, 0.0, 864.0, 176.0, 0.0, 0xFFFFFF);
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 24.0, 64.0, 816.0, 96.0, 48.0, 15856628);
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 0.0, 174.0, 864.0, 2.0, 0.0, 14343392);
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 0.0, 1376.0, 864.0, 160.0, 0.0, 15856628);
        amount_14 = *(double *)&effect_shape_layer;
        draw_filled_round_rect(row_alpha_2, effect_shape_layer, 1.0, 0.0, 1376.0, 864.0, 2.0, 0.0, 14343392);
        pointer_1 = pointer_3;
        for (i = 124;; i += 216) {
            if (i == 988)
                goto LABEL_10;
            buffer_1[0] = (double)(i - 16);
            buffer_1[1] = 1411.0;
            buffer_1[2] = (double)i;
            amount_11 = buffer_1[0];
            buffer_1[3] = 1438.0;
            value_53 = 0x4096280000000000LL;
            buffer_1[4] = (double)(i - 32);
            buffer_1[5] = 1438.0;
            amount_12 = (double)(i - 6);
            value_54 = 0x4096680000000000LL;
            amount_13 = (double)(i - 26);
            value_55 = 0x4096680000000000LL;
            if (LOW32(amount_4) == 2)
                break;
            if (LOW32(amount_4) == 1) {
                amount_5 = 1411.0;
                amount_6 = 44.0;
                amount_7 = 30.0;
                amount_8 = 8.0;
                row_alpha_3 = row_alpha_4;
                effect_shape_layer_3 = *(uint64 *)&amount_14;
                shifted_accent_color_2 = 6251368;
                amount_9 = (double)(i - 38);
            LABEL_87:
                draw_filled_round_rect(row_alpha_3, effect_shape_layer_3, 1.0, amount_9, amount_5, amount_6, amount_7, amount_8,
                                       shifted_accent_color_2);
                goto LABEL_89;
            }
            value_40 = row_alpha_4;
            effect_shape_layer_2 = *(uint64 *)&amount_14;
            if (LOW32(amount_4)) {
                amount_15 = amount_4;
                fill_polygon(row_alpha_4, *(int64 *)&amount_14, 1.0, 6251368, buffer_1, 3u);
                LOW32(amount_4) = LOW32(amount_15);
                fill_polygon(value_40, effect_shape_layer_2, 1.0, 15856628, &amount_11, 3u);
            } else {
                amount_15 = (double)(i - 16);
                draw_overlay_circle(row_alpha_4, *(int64 *)&amount_14, 1.0, amount_15, 1426.0, 16.0, 6251368);
                draw_overlay_circle(value_40, effect_shape_layer_2, 1.0, amount_15, 1426.0, 11.0, 15856628);
            }
        LABEL_89:
            pointer_1 = pointer_3;
            *(uint64 *)&amount_4 = (uint32)(LOW32(amount_4) + 1);
        }
        value_41 = row_alpha_4;
        value_42 = *(uint64 *)&amount_14;
        draw_filled_round_rect(row_alpha_4, *(int64 *)&amount_14, 1.0, (double)(i - 30), 1412.0, 28.0, 28.0, 2.0, 6251368);
        amount_6 = 18.0;
        amount_5 = 1417.0;
        row_alpha_3 = value_41;
        effect_shape_layer_3 = value_42;
        shifted_accent_color_2 = 15856628;
        amount_9 = (double)(i - 25);
        amount_7 = 18.0;
        amount_8 = 1.0;
        goto LABEL_87;
    }
LABEL_10:
    vector_1 = (Vec128)0x4030000000000000uLL;
    text_1 = (char *)pointer_1 + pointer_1[7];
    text_2 = (char *)pointer_1 + pointer_1[11];
    value_44 = browser_page_memory + 1089472;
    value_52 = browser_page_memory + 1105920;
    text_9 = (uint8 *)(browser_page_memory + 1056768);
    value_45 = value_56 + 1176;
    row_label_object_6 = value_56 + 840;
    value_46 = value_56 + 1608;
    value_47 = (uint32)(uint16)(16 * current_browser_page_request_number_2) + 1938000000;
    value_6 = 9;
    row_alpha = row_alpha_4;
    value_7 = 0;
    value_57 = 0;
    value_48 = 9;
    text_12 = text_1;
    text_10 = text_2;
    while (value_7 != 9) {
        value_8 = 0;
        amount_11 = *(double *)&text_9;
        value_53 = value_44;
        amount_12 = 0.0;
        value_9 = (uint32)value_57;
        LOW32(amount_15) = -1;
        value_10 = 1;
        vector_3 = vector_1;
        amount_14 = *(double *)&value_7;
        while (value_9 < pointer_1[6]) {
            value_11 = (uint8)text_1[16 * value_9 + 14];
            if (value_7 < 8 && value_11 == 11)
                break;
            if (value_11 == 11) {
                value_12 = value_8;
                value_11 = value_10;
                goto LABEL_63;
            }
            text_3 = &text_1[16 * value_9];
            if (text_3[14]) {
                text = "<br>";
                value_13 = 1;
                if (value_11 != 10) {
                    if ((uint8)(value_11 - 5) >= 2u && HIGH32(amount_12) &&
                        (value_11 != 7 || text_12[16 * (uint32)(value_9 - 1) + 14] != 7)) {
                        start_html_paragraph(&amount_11);
                        append_to_bounded_buffer(&amount_11, "<font size=\"10\"> </font>");
                        ++LOW32(amount_12);
                    }
                    start_html_paragraph(&amount_11);
                    value_14 = text_3[14];
                    if (value_14 == 5) {
                        append_to_bounded_buffer(&amount_11, aFontFaceFont15_2);
                        LOW32(amount_12) += 5;
                        value_14 = text_3[14];
                    }
                    value_8 = 0;
                    text = "<font face=\"$font15\" size=\"20\" color=\"#DADCE0\">________________________________________</font>";
                    value_13 = 40;
                    value_10 = value_11;
                    value_7 = *(uint64 *)&amount_14;
                    LOW32(amount_15) = -1;
                    if (value_14 != 9)
                        goto LABEL_29;
                }
                append_to_bounded_buffer(&amount_11, text);
                value_7 = *(uint64 *)&amount_14;
                LOW32(amount_12) += value_13;
                value_8 = 0;
                LOW32(amount_15) = -1;
            }
            value_11 = value_10;
        LABEL_29:
            if (*((uint32 *)text_3 + 1)) {
                value_15 = text_3[15];
                text_4 = "<font face=\"$font15\"";
                value_57 = value_9;
                LOW32(value_51) = value_8;
                if ((uint32)(value_11 - 2) < 3)
                    text_4 = "<font face=\"$font14\"";
                if ((value_15 & 1) != 0)
                    text_4 = "<font face=\"$font14\"";
                if (*((uint16 *)text_3 + 6)) {
                    value_16 = phone_browser_int_31d71c;
                } else {
                    value_16 = *((uint32 *)text_3 + 2);
                    if (value_16 == -1) {
                        value_16 = 6251368;
                        if (value_11 != 8 && (value_15 & 2) == 0)
                            value_16 = value_50;
                    }
                }
                value_17 = ((uint8)(value_15 & 8) >> 3) | (value_11 == 7);
                if ((value_15 & 8) != 0 || value_11 == 7)
                    text_4 = "<font face=\"$font17\"";
                append_to_bounded_buffer(&amount_11, text_4);
                append_to_bounded_buffer(&amount_11, " size=\"");
                value_18 = text_3[15];
                value_19 = 0;
                if (value_17 & 1 | ((value_18 & 0x10) != 0)) {
                    LOW8(value_19) = (value_18 & 0x10) == 0;
                    value_20 = 2 * value_19 + 24;
                } else {
                    value_20 = phone_browser_data_2c5c98[value_11];
                }
                amount_11 = AS_DOUBLE(append_number(*(uint8 **)&amount_11, value_20));
                append_to_bounded_buffer(&amount_11, "\" color=\"");
                text_11 = 35;
                value_21 = 1;
                value_22 = 20;
                while (value_21 != 7) {
                    value_23 = value_16 >> value_22;
                    value_22 -= 4;
                    *((uint8 *)&text_11 + value_21++) = a0123456789abcd_1[value_23 & 0xF];
                }
                HIGH8(text_11) = 0;
                append_to_bounded_buffer(&amount_11, (char *)&text_11);
                text_5 = "\"><u>";
                if ((text_3[15] & 4) == 0) {
                    text_5 = "\"><u>";
                    if (!*((uint16 *)text_3 + 6))
                        text_5 = "\">";
                }
                append_to_bounded_buffer(&amount_11, text_5);
                value_24 = *((uint16 *)text_3 + 6);
                value_12 = value_24;
                if ((uint32)value_51 == value_24) {
                    pointer_2 = pointer_3;
                    value_25 = LOW_INT32(amount_15) >= 0;
                } else {
                    pointer_2 = pointer_3;
                    if ((uint32)browser_overlay_item_count < 0x384 && value_24 != 0) {
                        LOW32(amount_15) = browser_overlay_item_count;
                        value_26 = value_52;
                        value_25 = 1;
                        value_27 = 20LL * (uint32)browser_overlay_item_count++;
                        value_28 = LOW32(amount_12);
                        AT(uint16, value_52, value_27) = LOW16(amount_14);
                        *(uint16 *)(value_26 + value_27 + 2) = value_24;
                        *(uint32 *)(value_26 + value_27 + 4) = value_28;
                        *(uint32 *)(value_26 + value_27 + 8) = value_28;
                        *(uint64 *)(value_26 + value_27 + 12) = 0xBF800000BF800000LL;
                        value_12 = *((uint16 *)text_3 + 6);
                    } else {
                        value_25 = 0;
                        LOW32(amount_15) = -1;
                    }
                }
                append_escaped_html(&amount_11, (int64)pointer_2 + pointer_2[12] + *(uint32 *)text_3, *((uint32 *)text_3 + 1));
                if (value_25)
                    *(uint32 *)(value_52 + 20LL * LOW32(amount_15) + 8) = LOW32(amount_12);
                value_9 = value_57;
                text_6 = "</u></font>";
                if ((text_3[15] & 4) == 0) {
                    text_6 = "</u></font>";
                    if (!*((uint16 *)text_3 + 6))
                        text_6 = "</font>";
                }
                append_to_bounded_buffer(&amount_11, text_6);
                pointer_1 = pointer_3;
                text_1 = text_12;
                value_7 = *(uint64 *)&amount_14;
            } else {
                pointer_1 = pointer_3;
                text_1 = text_12;
                value_12 = value_8;
            }
        LABEL_63:
            ++value_9;
            value_8 = value_12;
            value_10 = value_11;
        }
        value_57 = value_9;
        if (HIGH32(amount_12)) {
            append_to_bounded_buffer(&amount_11, "</p>");
            value_7 = *(uint64 *)&amount_14;
            value_29 = HIGH32(amount_12);
        } else {
            value_29 = 0;
        }
        row_alpha = row_alpha_4;
        row_label_object = value_45 + 48 * value_7;
        **(uint8 **)&amount_11 = 0;
        set_caption_member(row_alpha, row_label_object, "htmlText", 6, text_9);
        if (value_29)
            flash_number_member = read_flash_number_member(row_alpha, row_label_object, "textHeight", (*(uint64 *)0x9200000800) + 16664LL);
        else
            flash_number_member = 0.0;
        amount_15 = flash_number_member;
        set_caption_number(row_alpha, row_label_object, "y", vector_3.m128d_f64[0]);
        set_caption_number(row_alpha, row_label_object, "height", amount_15 + 8.0);
        set_caption_member(row_alpha, row_label_object, "visible", 2, value_29);
        if ((uint32)phone_browser_int_31d720 <= 2) {
            flash_number_member_2 = read_flash_number_member(row_alpha, row_label_object, "length", (*(uint64 *)0x9200000800) + 16664LL);
            write_log_line("phone: field %u chars %u ours %u, height %d", LOW32(amount_14), flash_number_member_2, LOW32(amount_12),
                           (int)amount_15);
        }
        vector_1 = vector_3;
        value_30 = *(uint64 *)&amount_14;
        amount_1 = vector_3.m128d_f64[0];
        *((float *)&browser_text_overlay_state + *(uint64 *)&amount_14 + 11) = amount_1;
        amount_2 = 0.0;
        if (value_29)
            amount_2 = amount_15 + 12.0;
        vector_1.m128d_f64[0] = vector_1.m128d_f64[0] + amount_2;
        if (pointer_3[6] <= (uint32)value_57) {
            value_6 = (uint32)(value_30 + 1);
            value_48 = (uint32)value_30;
            break;
        }
        row_label_object_2 = value_46 + 48 * value_7;
        *(uint64 *)&amount_15 = value_30 + 1;
        vector_3 = vector_1;
        value_31 = 16LL * (uint32)value_57;
        value_32 = *(uint16 *)&text_10[8 * *(uint32 *)&text_12[value_31]];
        value_33 = *(uint32 *)&text_12[value_31];
        value_51 = value_33;
        amount_14 = min_double(800.0 / (double)value_32, 2.0);
        append_string_2 = append_string(buffer_1, "img://0/");
        append_number_2 = append_number(append_string_2, (uint32)value_47 + value_33);
        append_string(append_number_2, data_265828);
        text_7 = row_label_object_6;
        set_caption_member(row_alpha, row_label_object_6, "url", 6, buffer_1);
        invoke_flash_method(row_alpha, row_label_object_2, "unload", 0, 0);
        invoke_flash_method(row_alpha, row_label_object_2, "load", text_7, 1u);
        set_caption_number(row_alpha, row_label_object_2, "x", 8.0);
        set_caption_number(row_alpha, row_label_object_2, "y", vector_3.m128d_f64[0]);
        set_caption_number(row_alpha, row_label_object_2, "scaleX", amount_14);
        set_caption_number(row_alpha, row_label_object_2, "scaleY", amount_14);
        row_label_object_3 = row_label_object_2;
        text_8 = text_10;
        set_caption_member(row_alpha, row_label_object_3, "visible", 2, 1);
        value_34 = *(uint16 *)&text_12[value_31 + 12];
        amount_3 = amount_14;
        vector_1 = vector_3;
        value_35 = value_51;
        if (value_34 != 0 && (uint32)browser_overlay_item_count < 0x384) {
            value_36 = value_52;
            value_37 = 20LL * (uint32)browser_overlay_item_count++;
            value_38 = *(uint16 *)&text_8[8 * value_51 + 2];
            AT(uint16, value_52, value_37) = -1;
            *(uint16 *)(value_36 + value_37 + 2) = value_34;
            *(uint64 *)(value_36 + value_37 + 4) = 0;
            vector_2.m128d_f64[1] = *((double *)&wide_1 + 1);
            vector_2.m128d_f64[0] = amount_3 * (double)value_38 + vector_1.m128d_f64[0];
            *(uint64 *)(value_36 + value_37 + 12) = v_cvtpd2ps((Vec128)v_unpcklpd(vector_1, vector_2)).m128_u64[0];
        }
        value_39 = *(uint16 *)&text_8[8 * value_35 + 2];
        ++value_57;
        value_7 = *(uint64 *)&amount_15;
        pointer_1 = pointer_3;
        vector_1.m128d_f64[0] = vector_1.m128d_f64[0] + (double)value_39 * amount_3 + 12.0;
        value_6 = 9;
        text_1 = text_12;
    }
    row_label_object_4 = 48 * value_6 + value_56 + 1176;
    vector_3 = vector_1;
    while (value_6 < 9) {
        set_caption_member(row_alpha, row_label_object_4, "visible", 2, 0);
        vector_1.m128d_f64[0] = vector_3.m128d_f64[0];
        ++value_6;
        row_label_object_4 += 48;
    }
    value_43 = value_48;
    row_label_object_5 = 48 * value_48 + value_56 + 1608;
    while (value_43 < 8) {
        set_caption_member(row_alpha, row_label_object_5, "visible", 2, 0);
        vector_1.m128d_f64[0] = vector_3.m128d_f64[0];
        ++value_43;
        row_label_object_5 += 48;
    }
    result = current_browser_page_request_number_2;
    amount_10 = vector_1.m128d_f64[0] + 24.0;
    *(float *)&browser_overlay_text_offset = amount_10;
    ++phone_browser_int_31d720;
    browser_page_built_number = current_browser_page_request_number_2;
    return result;
}

// Closes the current paragraph and opens a new one.
char start_html_paragraph(int64 text) {
    char result;

    if (AT(uint32, text, 20)) {
        append_to_bounded_buffer(text, "</p>");
        ++AT(uint32, text, 16);
    }
    result = append_to_bounded_buffer(text, "<p>");
    AT(uint32, text, 20) = 1;
    return result;
}

// Probably: finds the top and bottom of a recorded item's lines in a text field.
int64 measure_item_text_span(int64 arg_1, int64 arg_2, int arg_3) {
    int64 result, value_1, row_label_object, value_5;
    double flash_number_member, flash_number_member_2, flash_number_member_3, flash_number_member_4, amount_3;
    int value_2, call_flash_int_method_2, call_flash_int_method_3, value_6;
    uint32 value_3, value_4;
    float amount_1, amount_2;
    uint16 *pointer_1;
    uint8 buffer_1[48];

    result = browser_page_memory;
    value_1 = 20LL * arg_3;
    if (*(float *)((char *)0x10E00CLL + browser_page_memory + value_1) < 0.0) {
        pointer_1 = (uint16 *)(browser_page_memory + value_1 + 1105920);
        result = *pointer_1;
        if ((uint64)result <= 8) {
            row_label_object = arg_2 + 48 * result + 1176;
            flash_number_member = read_flash_number_member(arg_1, row_label_object, "textHeight", (*(uint64 *)0x9200000800) + 16664LL);
            value_2 = *((uint32 *)pointer_1 + 1);
            flash_number_member_4 = flash_number_member;
            set_flash_number(buffer_1, (double)((uint32)((uint32)(value_2 + 1) < *((uint32 *)pointer_1 + 2)) + value_2));
            call_flash_int_method_2 = call_flash_int_method(arg_1, row_label_object, "getLineIndexOfChar", buffer_1, 1u);
            value_3 = *((uint32 *)pointer_1 + 1);
            value_4 = *((uint32 *)pointer_1 + 2);
            value_5 = value_4 - 2;
            if (value_4 <= value_3 + 1)
                value_5 = value_3;
            set_flash_number(buffer_1, (double)value_5);
            call_flash_int_method_3 = call_flash_int_method(arg_1, row_label_object, "getLineIndexOfChar", buffer_1, 1u);
            value_6 = call_flash_int_method_2 & ~(call_flash_int_method_2 >> 31);
            if (call_flash_int_method_3 <= value_6)
                call_flash_int_method_3 = call_flash_int_method_2 & ~(call_flash_int_method_2 >> 31);
            amount_3 = *((float *)&browser_text_overlay_state + *pointer_1 + 11);
            flash_number_member_2 = flash_number_member_4;
            find_line_top_position(arg_1, row_label_object, value_6, flash_number_member_4);
            *(float *)&flash_number_member_2 = flash_number_member_2 + amount_3;
            *((uint32 *)pointer_1 + 3) = LOW32(flash_number_member_2);
            amount_3 = *((float *)&browser_text_overlay_state + *pointer_1 + 11);
            flash_number_member_3 = flash_number_member_4;
            result = find_line_top_position(arg_1, row_label_object, call_flash_int_method_3 + 1, flash_number_member_4);
            amount_1 = flash_number_member_3 + amount_3;
            *((float *)pointer_1 + 4) = amount_1;
            amount_2 = *((float *)pointer_1 + 3);
            if (amount_2 >= amount_1)
                *((float *)pointer_1 + 4) = amount_2 + 40.0;
        }
    }
    return result;
}

// Binary searches the vertical position where a given text line starts.
int64 find_line_top_position(int64 arg_1, int64 row_label_object, int arg_2, double flash_number_member) {
    int64 result, text;
    double amount_1, amount_2, amount_3, amount_4, amount_5;
    uint32 i;
    int value_1;
    uint8 buffer_1[48];

    if (arg_2 > 0) {
        amount_1 = flash_number_member + 4.0;
        amount_2 = 0.0;
        for (i = 0; i <= 0xF && amount_1 - amount_2 > 1.5; ++i) {
            amount_3 = amount_1;
            amount_4 = amount_2;
            amount_5 = (amount_2 + amount_1) * 0.5;
            set_flash_number(buffer_1, 40.0);
            set_flash_number(&text, amount_5);
            result = call_flash_int_method(arg_1, row_label_object, "getLineIndexAtPoint", buffer_1, 2u);
            value_1 = 0x7FFF;
            amount_1 = amount_5;
            if (amount_5 < 4.0)
                value_1 = 0;
            if ((int)result >= 0)
                value_1 = result;
            if (value_1 < arg_2) {
                amount_2 = amount_5;
                amount_1 = amount_3;
            } else {
                amount_2 = amount_4;
            }
        }
    }
    return result;
}

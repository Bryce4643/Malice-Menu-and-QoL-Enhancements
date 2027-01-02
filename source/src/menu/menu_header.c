// ============================================================================
//  Menu Header
//  The menu's header: title, theme artwork, header pictures and theme videos.
//
//  In this file:
//    Title And Text                               8
//    Theme Artwork                                15
//    Video And Pictures                           16
// ============================================================================

#include "functions.h"

// ============================================================================
//  Title And Text
// ============================================================================

// Appends the name of a game font to a text.
int64 append_font_name(int64 text, int arg_1) {
    int64 result;
    char *text_2;
    uint8 *text_3;
    uint8 *append_string_2;

    switch (arg_1) {
    case 7:
        text_2 = "Art Deco Gamer Bold";
        goto LABEL_21;
    case 12:
        text_2 = "Art Deco Regular";
        goto LABEL_21;
    case 13:
        text_2 = "Art Deco Bold";
        goto LABEL_21;
    case 14:
        text_2 = "Robin Pro Bold";
        goto LABEL_21;
    case 15:
        text_2 = "Robin Pro Regular";
        goto LABEL_21;
    case 16:
        text_2 = "Art Deco Heavy";
        goto LABEL_21;
    case 17:
        text_2 = "Art Deco Mono";
        goto LABEL_21;
    case 18:
        text_2 = "Art Deco Mono Bold";
        goto LABEL_21;
    case 19:
        text_2 = "Pricedown";
        goto LABEL_21;
    case 21:
        text_2 = "Futura Book";
        goto LABEL_21;
    case 22:
        text_2 = "Machine Pro";
        goto LABEL_21;
    case 23:
        text_2 = "GTA Subtract";
        goto LABEL_21;
    case 24:
        text_2 = "Art Deco Currency";
        goto LABEL_21;
    case 25:
        text_2 = "Pricedown Italic";
        goto LABEL_21;
    case 26:
        text_2 = "Rage Italic";
        goto LABEL_21;
    case 27:
        text_2 = "Art Deco Regular II";
        goto LABEL_21;
    case 28:
        text_2 = "Art Deco Regular III";
        goto LABEL_21;
    case 29:
        text_2 = "Art Deco Bold II";
        goto LABEL_21;
    case 30:
        text_2 = "Art Deco Condensed Bold";
    LABEL_21:
        result = (int64)append_string((uint8 *)text, text_2);
        break;
    default:
        text_3 = translate_text("Game font ");
        append_string_2 = append_string((uint8 *)text, text_3);
        result = (int64)append_number(append_string_2, arg_1);
        break;
    }
    return result;
}

// Returns the translated title of a page.
char *get_page_title(uint32 history_page) {
    int64 value_1, current_selected_media_folder, current_open_submenu_kind, current_weapon_editor_data, value_2, radio_station_list,
        station, value_4;
    uint32 current_open_theme_part_index, station_name_hash;
    int value_3, current_open_picture_setting_index;
    char *result;
    char *text;
    char *text_2;
    int16 *pointer_1;
    char *current_page_title_buffer;
    char **pointer_2;
    char *item_category_name;
    uint8 *text_3;
    const char *text_4;
    char *text_5;
    uint8 *text_6;
    uint8 *text_7;
    uint8 *utf8_string;
    char *text_8;
    uint8 *or_queue_cached_entry;
    char *text_9;
    uint8 *skip_to_nth_string_2;
    uint8 *text_10;
    uint8 *utf8_string_2;
    uint8 *text_11;

    switch (history_page) {
    case 9u:
        return (char *)data_23bfd0[3 * open_vehicle_list_id + 1];
    case 0xAu:
    case 0xBu:
    case 0xCu:
    case 0xEu:
    case 0x10u:
    case 0x11u:
    case 0x13u:
    case 0x15u:
    case 0x18u:
    case 0x1Au:
    case 0x1Bu:
    case 0x1Cu:
    case 0x1Du:
    case 0x1Eu:
    case 0x20u:
    case 0x21u:
    case 0x22u:
    case 0x24u:
    case 0x25u:
    case 0x26u:
    case 0x28u:
    case 0x2Au:
    case 0x2Du:
    case 0x2Eu:
    case 0x2Fu:
    case 0x31u:
    case 0x32u:
    case 0x33u:
    case 0x3Du:
    case 0x3Eu:
    case 0x3Fu:
    case 0x40u:
    case 0x41u:
    case 0x42u:
    case 0x43u:
    case 0x45u:
    case 0x4Eu:
    case 0x4Fu:
    case 0x50u:
    case 0x51u:
    case 0x52u:
    case 0x53u:
    case 0x54u:
    case 0x55u:
    case 0x56u:
    case 0x57u:
    case 0x58u:
    case 0x59u:
    case 0x5Au:
    case 0x5Bu:
    case 0x5Cu:
    case 0x5Du:
    case 0x5Eu:
    case 0x60u:
    case 0x61u:
    case 0x63u:
    case 0x66u:
    case 0x67u:
    case 0x68u:
    case 0x6Au:
    LABEL_26:
        if (history_page <= 0xFF) {
            text = (char *)*(&pointer_2381d0 + 3 * history_page + 2);
            if (text)
                return translate_text(text);
        }
        return translate_text("Main Menu");
    case 0xDu:
        return translate_text(&data_27f670[data_27fd30[selected_first_table_list]]);
    case 0xFu:
        text = &data_27f670[data_27fda0[selected_second_table_list]];
        return translate_text(text);
    case 0x12u:
        return translate_text(&data_27f670[data_280940[option_list_page_id]]);
    case 0x14u:
        text_4 = "Their ready outfits";
        text_5 = "Game Ready Outfits";
        if (!model_list_kind)
            text_4 = "Ready outfits";
        if (model_list_kind != 3)
            text_5 = (char *)text_4;
        text_6 = translate_text(text_5);
        current_open_theme_part_index = open_theme_part_index;
        goto LABEL_87;
    case 0x16u:
        text_2 = "Wardrobe Menu";
    LABEL_57:
        text_3 = translate_text(text_2);
        return get_bodyguard_page_title(text_3);
    case 0x17u:
        item_category_name = get_item_category_name(item_info_records + 20LL * (uint32)open_submenu_index);
        goto LABEL_86;
    case 0x19u:
        current_open_submenu_kind = open_submenu_kind;
        return translate_text(&aHair[data_280850[current_open_submenu_kind]]);
    case 0x1Fu:
    LABEL_21:
        pointer_1 = (int16 *)(item_name_offsets + 2LL * selected_item_group);
        if (history_page == 31)
            pointer_1 = (int16 *)(brand_group_name_ids + 2LL * selected_brand_group);
        value_1 = *pointer_1;
        if (value_1 >= 0 && item_name_strings) {
            current_page_title_buffer = (char *)&menu_header_data_2f6ad0;
            copy_text_escaping_markup(&menu_header_data_2f6ad0, 64, (uint8 *)(value_1 + item_name_strings));
            return current_page_title_buffer;
        }
        return translate_text("Other");
    case 0x23u:
        text = (char *)*(&pointer_23c930 + 3 * label_group_id + 2);
        return translate_text(text);
    case 0x27u:
        return translate_text(&data_26eb50[data_267d60[3 * selected_vehicle_category + 1]]);
    case 0x29u:
        if (open_menu_page_id <= -2)
            return translate_text("Paint");
        if (open_menu_page_id < 0)
            return translate_text("Styles");
        return (char *)get_rim_category_name(open_menu_page_id);
    case 0x2Bu:
        text = (char *)data_23e820[2 * vehicle_part_page_id + 1];
        return translate_text(text);
    case 0x2Cu:
        return (char *)get_rim_category_name(open_menu_page_id);
    case 0x30u:
        if (open_item_category > 13)
            return translate_text("Hidden weapons");
        else
            return translate_text(&data_27c1a0[*(uint32 *)&data_2729b0[6 * open_item_category + 2]]);
    case 0x34u:
        text = "Settings Menu";
        return translate_text(text);
    case 0x35u:
        text = "Theme";
        return translate_text(text);
    case 0x36u:
        text = "Colors";
        return translate_text(text);
    case 0x37u:
        text_9 = "Header";
        current_open_picture_setting_index = (get_theme_traits() - (char *)&data_27f5d0) / 3;
    LABEL_111:
        skip_to_nth_string_2 = skip_to_nth_string(text_9, current_open_picture_setting_index);
        return translate_text(skip_to_nth_string_2);
    case 0x38u:
        text = "Palette";
        return translate_text(text);
    case 0x39u:
        text = "Copy from";
        return translate_text(text);
    case 0x3Au:
        text = "Fonts";
        return translate_text(text);
    case 0x3Bu:
        text = "Presets";
        return translate_text(text);
    case 0x3Cu:
        text = "Layout";
        return translate_text(text);
    case 0x44u:
        item_category_name = "Other";
    LABEL_86:
        text_6 = translate_text(item_category_name);
        current_open_theme_part_index = aMf[selected_item_category];
    LABEL_87:
        format_title_with_suffix(text_6, current_open_theme_part_index);
        return (char *)&title_suffix_buffer;
    case 0x46u:
    case 0x47u:
        if (history_page == 70 && menu_page_subgroup >= 0) {
            if (menu_page_subgroup == 5)
                return translate_text("Paired animations");
            else
                return translate_text((uint8 *)&menu_header_data_281fa0 + *((int *)&menu_header_data_281fa0 + (uint32)menu_page_subgroup));
        } else {
            if (history_page == 71)
                return (char *)&data_2c9c80;
            if (has_custom_page_title)
                return &has_custom_page_title;
            return translate_text("Animations");
        }
    case 0x48u:
        text = "All objects";
        return translate_text(text);
    case 0x49u:
        if ((uint32)current_menu_page != 2 || selected_catalog_category < 0)
            return translate_text("Objects");
        current_page_title_buffer = (char *)&menu_header_block_2f6b20;
        value_4 = 32LL * (uint32)selected_catalog_category;
        menu_header_block_2f6b20 = *(uint128 *)(spooner_catalog_categories + value_4 + 8);
        menu_header_long_2f6b30 = *(uint64 *)(spooner_catalog_categories + value_4 + 24);
        menu_header_byte_2f6b38 = 0;
        return current_page_title_buffer;
    case 0x4Au:
        text = "Peds & animals";
        return translate_text(text);
    case 0x4Bu:
        return get_weapon_name(*(uint32 *)&text_26ea10[12 * edited_weapon_index]);
    case 0x4Cu:
        text = "Manage Entity Database";
        return translate_text(text);
    case 0x4Du:
        text = "Edit entity";
        return translate_text(text);
    case 0x5Fu:
        text = "Manual Placement";
        return translate_text(text);
    case 0x62u:
        text = "Attachment";
        return translate_text(text);
    case 0x64u:
        if (!weapon_editor_target_kind)
            goto LABEL_71;
        if (weapon_editor_target_kind == 1)
            return translate_text("Spooner ped");
        if (weapon_editor_player_choice) {
            text_10 = translate_text("Bodyguard ");
            current_page_title_buffer = (char *)&page_title_buffer;
            utf8_string_2 = copy_utf8_string(&page_title_buffer, &menu_header_data_2f6b64, text_10);
            append_number(utf8_string_2, weapon_editor_player_choice);
            return current_page_title_buffer;
        }
        text = "ALL BODYGUARDS";
        return translate_text(text);
    case 0x65u:
    LABEL_71:
        if (history_page != 101 || selected_list_owner_id < 0)
            return translate_text("Weapon Editor");
        current_weapon_editor_data = weapon_editor_data;
        if (selected_list_owner_id >= AT(uint32, weapon_editor_data, 48))
            return translate_text("Weapon Editor");
        value_2 = 32LL * (uint32)selected_list_owner_id;
        text_7 = translate_text(*(uint8 **)(weapon_editor_data + value_2 + 72));
        current_page_title_buffer = (char *)&page_title_buffer;
        utf8_string = copy_utf8_string(&page_title_buffer, &menu_header_data_2f6b68, text_7);
        value_3 = *(uint8 *)(current_weapon_editor_data + value_2 + 82);
        if (value_3 == 1) {
            text_8 = " colour";
            goto LABEL_137;
        }
        if (value_3 == 2) {
            text_8 = " finish";
        LABEL_137:
            text_11 = translate_text(text_8);
            goto LABEL_139;
        }
        text_11 = &data_265828;
    LABEL_139:
        copy_utf8_string(utf8_string, &menu_header_data_2f6b68, text_11);
        return current_page_title_buffer;
    case 0x69u:
        text = "Radio Menu";
        return translate_text(text);
    case 0x6Bu:
        pointer_2 = pointer_23d2d0;
        current_selected_media_folder = open_entry_type % 3;
        return translate_text(pointer_2[current_selected_media_folder]);
    case 0x6Cu:
        text = "Stations";
        return translate_text(text);
    case 0x6Du:
        radio_station_list = get_radio_station_list();
        station = get_station_by_index(radio_station_list, radio_list_cache_id);
        station_name_hash = get_station_name_hash(station);
        or_queue_cached_entry = (uint8 *)find_or_queue_cached_entry(station_name_hash);
        if (or_queue_cached_entry) {
            current_page_title_buffer = menu_header_data_2f6b70;
            append_string(menu_header_data_2f6b70, or_queue_cached_entry);
            return current_page_title_buffer;
        }
        return translate_text("Songs");
    default:
        switch (history_page) {
        case 0xC1u:
            LOW32(current_selected_media_folder) = get_theme_tab_index();
            if ((int)current_selected_media_folder >= 0) {
                current_selected_media_folder = (uint32)current_selected_media_folder;
                pointer_2 = pointer_23d950;
                return translate_text(pointer_2[current_selected_media_folder]);
            }
            return translate_text("GUI");
        case 0xC2u:
        case 0xC3u:
        case 0xC4u:
        case 0xC5u:
        case 0xCDu:
        case 0xCEu:
        case 0xCFu:
        case 0xD0u:
        case 0xD1u:
        case 0xD2u:
        case 0xD3u:
        case 0xD4u:
        case 0xD5u:
        case 0xDAu:
        case 0xDBu:
        case 0xDCu:
        case 0xDDu:
        case 0xDEu:
        case 0xDFu:
            goto LABEL_26;
        case 0xC6u:
            text = "TV Menu";
            return translate_text(text);
        case 0xC7u:
        LABEL_12:
            if (history_page != 188 && selected_list_entry >= 0) {
                current_page_title_buffer = (char *)&menu_header_data_2f6ba0;
                get_channel_category_color(selected_list_entry, &menu_header_data_2f6ba0);
                return current_page_title_buffer;
            }
            if (history_page == 188) {
                if (channel_filter_kind)
                    result = translate_text("Custom videos (experimental)");
                else
                    result = translate_text("M3U channels");
            } else if (channel_filter_kind) {
                result = translate_text("All videos");
            } else {
                result = translate_text("All channels");
            }
            break;
        case 0xC8u:
        case 0xC9u:
        case 0xCAu:
        case 0xCBu:
        case 0xCCu:
            text = (char *)*(&pointer_23d310 + history_page - 200);
            return translate_text(text);
        case 0xD6u:
            current_open_submenu_kind = first_person_group_id;
            return translate_text(&aHair[data_280850[current_open_submenu_kind]]);
        case 0xD7u:
        case 0xD8u:
        case 0xD9u:
            return (char *)get_mission_page_title(history_page);
        case 0xE0u:
            text = "Save & load";
            return translate_text(text);
        default:
            switch (history_page) {
            case 0x7Bu:
                result = (char *)get_vehicle_class_name(open_vehicle_class);
                break;
            case 0x7Cu:
            case 0x7Eu:
            case 0x7Fu:
                goto LABEL_26;
            case 0x7Du:
            case 0x81u:
                text = (&pointer_23be60)[3 * open_model_list_id];
                return translate_text(text);
            case 0x80u:
                result = (char *)get_costume_category_name(open_costume_category);
                break;
            default:
                switch (history_page) {
                case 0xFCu:
                    text_2 = "Outfit presets";
                    goto LABEL_57;
                case 0xFDu:
                    text = "All hidden map sets";
                    return translate_text(text);
                case 0xFEu:
                    current_selected_media_folder = (uint32)selected_media_folder;
                    if ((uint32)selected_media_folder <= 0xAuLL) {
                        pointer_2 = pointer_23cfe0;
                        return translate_text(pointer_2[current_selected_media_folder]);
                    }
                    return translate_text("Hidden map sets");
                case 0xFFu:
                    goto LABEL_21;
                default:
                    switch (history_page) {
                    case 2u:
                        if ((uint32)open_picture_setting_index <= 4) {
                            current_open_picture_setting_index = open_picture_setting_index;
                            text_9 = "Title font";
                            goto LABEL_111;
                        }
                        return translate_text("Font");
                    case 0x8Eu:
                        if (title_page_variant)
                            return translate_text("Footer picture");
                        else
                            return translate_text("Header picture");
                    case 0xA8u:
                        text = "100 % list";
                        if (collectibles_data && collectibles_category_index < AT(uint16, collectibles_data, 12)) {
                            skip_to_nth_string_2 = (uint8 *)get_asset_data_entry(
                                collectibles_data, *(uint32 *)(collectibles_data + 20LL * collectibles_category_index + 28));
                            return translate_text(skip_to_nth_string_2);
                        }
                        return translate_text(text);
                    case 0xB0u:
                        if (is_contracts_page_context())
                            return translate_text("Contracts");
                        else
                            return translate_text("Storm Chaser");
                    }
                    if (history_page != 188)
                        goto LABEL_26;
                    break;
                }
                goto LABEL_12;
            }
            return result;
        }
        return result;
    }
}

// Builds a title from text and a number suffix.
int64 format_title_with_suffix(int64 text, uint32 arg_1) {
    copy_utf8_string(&title_suffix_buffer, &menu_header_data_2f6c48, text);
    return append_gender_tag(&title_suffix_buffer, arg_1);
}

// Draws a text with shadow or outline, shrinking it until it fits the width.
void draw_fitted_title_text(int64 row_alpha, int arg_1, int64 text, uint32 arg_2, int arg_3, uint32 arg_4, double amount_1, double amount_2,
                            double amount_3) {
    int value_1, value_3;
    uint32 light_accent_color, shifted_accent_color, light_accent_color_2, theme_settings_block, shifted_accent_color_2;
    int64 value_2, text_2, value_4, row_alpha_2;
    double flash_number_member, amount_4, i, amount_5, amount_6;
    char *row_label_object;
    char *format_hex_color_2;
    char buffer_1[888];
    char buffer_2[24];
    int64 *pointer_1;

    row_alpha_2 = row_alpha;
    amount_6 = amount_3;
    amount_5 = amount_2;
    amount_4 = amount_1;
    text_2 = text;
    shifted_accent_color_2 = get_shifted_accent_color(arg_4);
    if ((uint32)get_selected_theme_id() != 55 || is_menu_in_alternate_style)
        goto LABEL_8;
    if (!arg_1) {
        light_accent_color_2 = get_light_accent_color();
        value_1 = 48;
        shifted_accent_color = shifted_accent_color_2;
        light_accent_color = light_accent_color_2;
        goto LABEL_7;
    }
    if (arg_1 != 15 && arg_4 != 25) {
        value_1 = 22;
        light_accent_color = shifted_accent_color_2;
        shifted_accent_color = 0;
    LABEL_7:
        shifted_accent_color_2 = mix_colors(light_accent_color, shifted_accent_color, value_1);
    }
LABEL_8:
    value_4 = arg_2;
    value_2 = arg_1;
    value_3 = 0;
    row_label_object = (char *)&picture_flash_values + 48 * value_2 + 1824;
    pointer_1 = &overlay_atlas_textures[3 * value_2 + 26];
    amount_6 = amount_6 + -40.0;
    for (i = amount_5 + -6.0; value_3 != 2; arg_3 = (int)(i * (double)arg_3 / flash_number_member)) {
        theme_settings_block = get_theme_settings_block()[value_4 + 2];
        format_hex_color_2 = format_hex_color_1b9a5a(shifted_accent_color_2);
        build_html_text(buffer_1, buffer_2, text_2, theme_settings_block, arg_3, format_hex_color_2);
        update_cached_text_field(row_alpha_2, row_label_object, pointer_1, buffer_1, amount_4, amount_5, amount_6, 80.0);
        flash_number_member = 0.0;
        if (!value_3)
            flash_number_member = read_flash_number_member(row_alpha_2, row_label_object, "textWidth", 0x92000010A8LL);
        if (i >= flash_number_member)
            break;
        ++value_3;
    }
}

// Returns the title word shown for a theme.
char *get_theme_brand_name(int active_theme_id, int arg_1) {
    char *result;

    if (!arg_1 && ((1LL << active_theme_id) & 0x3FDFFFFFFFFFF88DLL) == 0)
        return 0;
    switch (active_theme_id) {
    case 12:
    LABEL_14:
        result = (char *)&data_265828;
        break;
    case 13:
        result = "<i>LEONIDA</i>";
        break;
    case 14:
    case 15:
    case 16:
    case 17:
    case 18:
    case 20:
    LABEL_15:
        result = "Leonida";
        break;
    case 19:
    case 21:
        result = "LEONIDA";
        break;
    default:
        switch (active_theme_id) {
        case '3':
            return "Velora";
        case '4':
            return "Expulsion";
        case '5':
            return 0;
        case '6':
            goto LABEL_14;
        default:
            switch (active_theme_id) {
            case 33:
                result = "Semjase's";
                break;
            case 5:
                result = "Console Trainer V";
                break;
            case 27:
                result = "Lugia";
                break;
            case 1:
                result = "Serendipity";
                break;
            default:
                goto LABEL_15;
            }
            break;
        }
        break;
    }
    return result;
}

// Probably: draws gradient filled letter polygons for the title logo.
int64 draw_header_wordmark(int64 arg_1, int64 effect_shape_layer, int arg_2, int arg_3, double amount_1, double amount_2) {
    int128 wide_1, wide_2;
    Vec128 vector_1;
    Vec256 vector_2, vector_3;
    int value_1, value_2, value_5;
    Vec256 vector_4, vector_6;
    int64 result, i, value_6, value_7, value_8, j, sample_theme_gradient_4, value_9;
    double amount_3, amount_4, amount_5, amount_6, amount_7, theme_opacity, min, min_2, amount_8, amount_9, amount_10, amount_11, amount_12,
        amount_13;
    double amount_14, amount_15, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23;
    uint32 value_3, value_4, sample_theme_gradient_2, sample_theme_gradient_3;
    Vec128 vector_5;
    char value_10;
    double *pointer_1;
    uint64 buffer_1[2];
    double buffer_2[2];

    vector_1 = (Vec128)0x4024000000000000uLL;
    vector_2.m256d_f64[0] = 0.5;
    vector_2.m256d_f64[1] = 0.5;
    vector_2.m256d_f64[2] = 0.5;
    vector_2.m256d_f64[3] = 0.5;
    value_1 = 0;
    *(double *)vector_1.m128_u64 = amount_2 / 144.0 * 10.0 + 0.5;
    amount_18 = amount_2 / 144.0;
    amount_17 = amount_2 / 144.0 * 12.7;
    *(uint64 *)&amount_19 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)));
    vector_3.m256d_f64[0] = amount_2 / 144.0;
    vector_3.m256d_f64[1] = amount_2 / 144.0;
    vector_3.m256d_f64[2] = amount_2 / 144.0;
    vector_3.m256d_f64[3] = amount_2 / 144.0;
    vector_5 = v_cvtdq2pd((Vec128)v_cvttpd2dq(
        (Vec128)v_fmadd213pd((Vec128)menu_header_block_2424a0, *(Vec128 *)vector_3.m256d_f64, *(Vec128 *)vector_2.m256d_f64)));
    vector_4 = (Vec256)v256_cvtdq2pd(v256_cvttpd2dq((Vec256)v256_fmadd231pd(vector_2, vector_3, (Vec256)(*(Vec256 *)0x245560LL))));
    vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
    amount_15 = (double)(2 * (int)(amount_17 * 0.5 + 1.0));
    load_gradient_colors(0);
    *(double *)vector_1.m128_u64 = get_theme_opacity(0);
    amount_16 = v_andnpd(v_cmpltsd((Vec128)vector_1, (Vec128)0x3FF0000000000000uLL), (Vec128)0x4000000000000000uLL).m128d_f64[0];
    amount_13 = 0.0;
    draw_header_gradient_piece(arg_1, effect_shape_layer, amount_15 - amount_16, 0.0, (amount_15 - amount_16) * -2.0 + amount_1, amount_19,
                               amount_1, amount_2);
    *(double *)vector_1.m128_u64 = *(double *)v_permilpd(*(Vec128 *)vector_4.m256_f32, 1).m128i_i64 - amount_16;
    draw_header_gradient_piece(arg_1, effect_shape_layer, *(double *)vector_1.m128_u64, v_shufpd(vector_5, vector_5, 1).m128d_f64[0],
                               *(double *)vector_1.m128_u64 * -2.0 + amount_1, v_hsubpd(vector_5, vector_5).m128d_f64[0], amount_1,
                               amount_2);
    *(uint128 *)vector_2.m256d_f64 = *(uint128 *)vector_4.m256_f32;
    result = draw_header_gradient_piece(arg_1, effect_shape_layer, amount_15 - amount_16, *(double *)vector_4.m256_f32,
                                        (amount_15 - amount_16) * -2.0 + amount_1, amount_2 - vector_2.m256d_f64[0], amount_1, amount_2);
    while (value_1 != 2) {
        value_2 = 0;
        amount_3 = 0.0;
        if (value_1)
            amount_3 = amount_1;
        LOW8(value_2) = value_1 == 0;
        amount_4 = (double)(2 * value_2 - 1);
        buffer_2[0] = amount_4 * amount_15 + amount_3;
        buffer_2[1] = 0.0;
        value_3 = 1;
        pointer_1 = (double *)&value_10;
        for (i = 0; i != 5; ++i) {
            ++value_3;
            *pointer_1 = amount_17 * (amount_4 * menu_header_data_2c55e0[2 * i]) + amount_3;
            amount_5 = menu_header_data_2c55e0[2 * i + 1];
            pointer_1[1] = amount_17 * amount_5;
            pointer_1 += 2;
        }
        value_4 = 8;
        value_5 = 4;
        while (value_5 >= 0) {
            value_6 = value_4;
            --value_5;
            value_4 -= 2;
            ++value_3;
            amount_6 = amount_2 - amount_17 * menu_header_data_2c55e0[value_6 + 1];
            *pointer_1 = amount_17 * (amount_4 * menu_header_data_2c55e0[value_6]) + amount_3;
            pointer_1[1] = amount_6;
            pointer_1 += 2;
        }
        value_7 = 0;
        amount_20 = (double)(2 * (int)(amount_17 * 0.5 + 1.0));
        *(double *)buffer_1 = amount_2;
        *(double *)&buffer_1[1] = amount_20;
        vector_6 = vector_4;
        amount_21 = amount_19;
        amount_22 = amount_20;
        amount_23 = amount_19;
        while (value_7 != 10) {
            wide_2 = (uint64)buffer_1[value_7];
            ++value_3;
            pointer_1[value_7] = amount_4 * *(double *)&buffer_1[value_7 - 1] + amount_3;
            *(uint64 *)&pointer_1[value_7 + 1] = wide_2;
            value_7 += 2;
        }
        amount_7 = amount_13;
        if ((get_theme_settings_block()[10] & 1) != 0)
            amount_7 = 0.5;
        sample_theme_gradient_2 = sample_theme_gradient(AS(vec_f4, amount_7));
        theme_opacity = get_theme_opacity(0);
        result = fill_polygon(arg_1, effect_shape_layer, theme_opacity, sample_theme_gradient_2, buffer_2, value_3);
        ++value_1;
        amount_13 = amount_13 + 1.0;
    }
    if (arg_2) {
        min = min_of_two_ratios(AS(vec_f4, (Vec128) * (uint64 *)&amount_1), AS(vec_f4, (Vec128) * (uint64 *)&amount_2));
        if (arg_3) {
            min_2 = min;
            amount_8 = 0.4007;
            amount_9 = amount_1;
            amount_10 = amount_18;
        } else {
            amount_10 = amount_18;
            amount_9 = amount_1;
            min_2 = min_double((amount_18 * -64.0 + amount_1) / 414.0, amount_18);
            amount_8 = 0.5;
        }
        amount_14 = amount_9 * amount_8 + min_2 * -270.9;
        if ((get_theme_settings_block()[10] & 1) != 0)
            amount_11 = 0.5;
        else
            amount_11 = (274.0 * min_2 + amount_14) / amount_1;
        sample_theme_gradient_3 = sample_theme_gradient(AS(vec_f4, amount_11));
        result = load_gradient_colors(12);
        value_8 = menu_header_long_2d17a0;
        for (j = 0;; ++j) {
            amount_12 = amount_14;
            sample_theme_gradient_4 = sample_theme_gradient_3;
            if (j != 3) {
                if (j == 6)
                    return result;
                amount_12 = amount_14;
                sample_theme_gradient_4 = (uint32)sample_theme_gradient(AS(vec_f4, (double)(int)j / 5.0));
            }
            value_9 = menu_header_data_2c5608[j];
            result = fill_scaled_polygon(arg_1, effect_shape_layer, sample_theme_gradient_4, value_8, value_9, AS(vec_f4, amount_12),
                                         AS(vec_f4, (amount_10 - min_2) * 71.05), AS(vec_f4, min_2));
            value_8 += 4 * value_9;
        }
    }
    return result;
}

// Draws a gold pixel icon beside the title.
int64 draw_title_star(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2) {
    double amount_3;

    amount_3 = min_double(*((double *)&menu_content_width + 1) * 0.064, amount_2 * 0.044);
    begin_shape_fill(row_alpha, effect_shape_layer, 0xFFEBD4u, 1.0);
    draw_round_pixel_icon(row_alpha, effect_shape_layer,
                          *((double *)&menu_content_width + 1) * -1.22 + amount_1 - *(double *)&menu_side_padding, amount_2 * 0.5,
                          amount_3);
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Draws the emblem beside the title for particular themes.
void draw_theme_title_emblem(int64 arg_1, int64 effect_shape_layer, uint32 arg_2, vec_f4 vector_1_in, vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    int128 wide_1, wide_2, wide_3;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_12, vector_14, vector_16, vector_17, vector_18,
        vector_19, vector_20;
    Vec128 vector_21, vector_22;
    double amount_1, amount_2, amount_3, amount_4, amount_5, row_alpha, sine, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11,
        amount_12;
    double amount_13, amount_14, amount_15, sine_2, sine_3, amount_16, amount_17, amount_18, amount_19, amount_20, amount_21, amount_22,
        sine_4, sine_5;
    double amount_23, amount_24, amount_25, amount_26;
    int64 effect_shape_layer_2, shifted_accent_color, shifted_accent_color_2, value_7, value_8, value_11, value_13, value_15,
        effect_shape_layer_3;
    int value_1, value_2, value_5, value_6, value_12, value_14;
    uint8 value_3;
    char value_4;
    Vec256 vector_10;
    Vec256 vector_11, vector_13;
    bool value_9;
    uint32 value_10;
    Vec256 vector_15;
    char *text_1;
    double *pointer_1;
    double buffer_1[6];

    *((uint64 *)&wide_1 + 1) = vector_2.m128_u64[1];
    *(uint64 *)&wide_1 = min_double(*(double *)vector_2.m128_u64 * 0.3, *((double *)&menu_content_width + 1) * 0.45);
    wide_3 = wide_1;
    if (*(double *)&wide_1 > 0.0) {
        *(uint64 *)&vector_3.m128d_f64[1] = vector_1.m128_u64[1];
        vector_3.m128d_f64[0] = *((double *)&menu_content_width + 1) * -1.27 + *(double *)vector_1.m128_u64 - *(double *)&menu_side_padding;
        if (*(double *)&wide_3 <= vector_3.m128d_f64[0]) {
            *(uint64 *)&vector_4.m128d_f64[1] = vector_2.m128_u64[1];
            vector_4.m128d_f64[0] = *(double *)vector_2.m128_u64 * 0.5;
            *(uint64 *)&amount_1 = arg_2;
            effect_shape_layer_2 = effect_shape_layer;
            vector_22 = vector_3;
            vector_21 = vector_4;
            if (arg_2 == 40) {
                draw_filled_circle(arg_1, effect_shape_layer, 1.0, vector_3.m128d_f64[0],
                                   *(double *)&wide_3 * -0.18 + vector_4.m128d_f64[0], *(double *)&wide_3 * 0.78, 15389603);
                draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, vector_22.m128d_f64[0],
                                    *(double *)&wide_3 * 0.55 + vector_21.m128d_f64[0], *(double *)&wide_3 * 0.95, *(double *)&wide_3 * 0.9,
                                    15389603);
                amount_2 = vector_21.m128d_f64[0];
                vector_20.m128d_f64[0] = *(double *)&wide_3 * -0.04 + vector_21.m128d_f64[0];
                amount_25 = *(double *)&wide_3 * 0.22;
                *(double *)&effect_shape_layer_3 = *(double *)&wide_3 * 0.85 + vector_21.m128d_f64[0];
                amount_24 = *(double *)&wide_3 * 0.09;
                vector_19.m128d_f64[0] = *(double *)&wide_3 * 0.3;
                value_1 = -1;
                amount_3 = -1.0;
                while (value_1 < 2) {
                    draw_filled_circle(arg_1, effect_shape_layer, 1.0, amount_3 * 0.32 * *(double *)&wide_3 + vector_22.m128d_f64[0],
                                       vector_20.m128d_f64[0], amount_25, 3676425);
                    draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, 0.16 * amount_3 * *(double *)&wide_3 + vector_22.m128d_f64[0],
                                        *(double *)&effect_shape_layer_3, amount_24, vector_19.m128d_f64[0], 3676425);
                    amount_2 = vector_21.m128d_f64[0];
                    value_1 += 2;
                    amount_3 = amount_3 + 2.0;
                }
                row_alpha = vector_22.m128d_f64[0];
                shifted_accent_color = 3676425;
                sine = *(double *)&wide_3 * 0.32 + amount_2;
                amount_6 = *(double *)&wide_3 * 0.12;
            LABEL_11:
                draw_filled_circle(arg_1, effect_shape_layer, 1.0, row_alpha, sine, amount_6, shifted_accent_color);
            } else {
                amount_4 = *(double *)&wide_3;
                switch (arg_2) {
                case '$':
                    vector_20.m128d_f64[0] = *(double *)&wide_3 * 0.62;
                    amount_25 = *(double *)&wide_3 * 0.42;
                    value_6 = -1;
                    amount_10 = -1.0;
                    while (value_6 != 2) {
                        amount_11 = amount_10 * 0.8;
                        amount_26 = amount_10;
                        amount_12 = amount_10 * -0.54;
                        amount_13 = -0.26;
                        if (value_6)
                            amount_13 = amount_12;
                        draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, *(double *)&wide_3 * amount_11 + vector_3.m128d_f64[0],
                                            *(double *)&wide_3 * amount_13 + vector_4.m128d_f64[0], vector_20.m128d_f64[0], amount_25,
                                            16763102);
                        vector_4.m128d_f64[0] = vector_21.m128d_f64[0];
                        vector_3.m128d_f64[0] = vector_22.m128d_f64[0];
                        ++value_6;
                        amount_10 = amount_26 + 1.0;
                    }
                    break;
                case ')':
                case ',':
                    if (arg_2 == 41)
                        *(uint64 *)&amount_5 = wide_3 ^ 0x8000000000000000LL;
                    else
                        amount_5 = *(double *)&wide_3;
                    vector_14.m128d_f64[0] = *(double *)&wide_3 * -0.71 + vector_3.m128d_f64[0];
                    vector_14.m128d_f64[1] = amount_5 * 0.06 + vector_4.m128d_f64[0];
                    *(double *)vector_15.m256_f32 =
                        *((double *)&menu_content_width + 1) * -1.27 + *(double *)vector_1.m128_u64 - *(double *)&menu_side_padding;
                    *(double *)&vector_15.m256_f32[2] = amount_5 * -1.1 + vector_4.m128d_f64[0];
                    *(double *)&vector_15.m256_f32[4] = *(double *)&wide_3 * 0.71 + vector_3.m128d_f64[0];
                    *(double *)&vector_15.m256_f32[6] = vector_14.m128d_f64[1];
                    draw_filled_circle(arg_1, effect_shape_layer, 1.0, vector_3.m128d_f64[0], amount_5 * 0.22 + vector_4.m128d_f64[0],
                                       *(double *)&wide_3 * 0.74, 16775657);
                    fill_polygon(arg_1, effect_shape_layer, 1.0, 16775657, &vector_14, 3u);
                    if (LOW32(amount_1) == 41) {
                        draw_filled_circle(arg_1, effect_shape_layer, 1.0, vector_22.m128d_f64[0],
                                           *(double *)&wide_3 * -0.21 + vector_21.m128d_f64[0], *(double *)&wide_3 * 0.62, 15537474);
                        buffer_1[0] = *(double *)&wide_3 * -0.57 + vector_22.m128d_f64[0];
                        buffer_1[1] = vector_21.m128d_f64[0];
                        buffer_1[2] = vector_22.m128d_f64[0];
                        buffer_1[3] = *(double *)&wide_3 * 0.9 + vector_21.m128d_f64[0];
                        buffer_1[4] = *(double *)&wide_3 * 0.57 + vector_22.m128d_f64[0];
                        buffer_1[5] = vector_21.m128d_f64[0];
                        fill_polygon(arg_1, effect_shape_layer, 1.0, 15537474, buffer_1, 3u);
                        vector_20.m128d_f64[0] = *(double *)&wide_3 * 0.08;
                        value_5 = -1;
                        amount_9 = -1.0;
                        while (value_5 != 2) {
                            amount_26 = amount_9;
                            draw_filled_circle(arg_1, effect_shape_layer, 1.0,
                                               *(double *)&wide_3 * (0.3 * amount_9) + vector_22.m128d_f64[0],
                                               *(double *)&wide_3 * menu_header_data_241030[value_5++ == 0] + vector_21.m128d_f64[0],
                                               vector_20.m128d_f64[0], 16771507);
                            amount_9 = amount_26 + 1.0;
                        }
                        draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, vector_22.m128d_f64[0],
                                            *(double *)&wide_3 * -0.78 + vector_21.m128d_f64[0], *(double *)&wide_3 * 1.04,
                                            *(double *)&wide_3 * 0.42, 9293658);
                    }
                    break;
                case '+':
                case '-':
                    shifted_accent_color_2 = 16775657;
                    amount_24 = amount_1;
                    effect_shape_layer_3 = effect_shape_layer;
                    if (LOW32(amount_1) == 43)
                        shifted_accent_color_2 = 16761968;
                    draw_filled_circle(arg_1, effect_shape_layer, 1.0, vector_3.m128d_f64[0], vector_4.m128d_f64[0], *(double *)&wide_3,
                                       shifted_accent_color_2);
                    amount_7 = vector_21.m128d_f64[0];
                    amount_8 = vector_22.m128d_f64[0];
                    wide_2 = 0u;
                    *(uint64 *)&vector_5.m128d_f64[0] = wide_3;
                    *(uint64 *)&vector_5.m128d_f64[1] = wide_3;
                    amount_23 = *(double *)&wide_3 * 0.16;
                    vector_19 = vector_5;
                    vector_18 = v_unpcklpd(vector_22, vector_21);
                    vector_17 = v_unpcklpd(vector_21, vector_22);
                    value_2 = 8;
                    vector_6.m128d_f64[0] = 0.14;
                    vector_6.m128d_f64[1] = 0.14;
                    value_3 = 0;
                    value_4 = 0;
                    vector_16 = vector_6;
                    while (value_2-- != 0) {
                        vector_7.m128d_f64[1] = *((double *)&wide_2 + 1);
                        amount_26 = *(double *)&wide_2;
                        amount_25 = *(double *)&wide_2 * 0.78539816;
                        vector_7.m128d_f64[0] = compute_sine(*(double *)&wide_2 * 0.78539816 + 1.570796327);
                        vector_20 = vector_7;
                        vector_8 = (Vec128) * (uint64 *)&amount_25;
                        vector_8.m128d_f64[0] = compute_sine(amount_25);
                        vector_9 = v_mulpd(v_unpcklpd(vector_20, vector_8), vector_19);
                        *(Vec128 *)vector_10.m256i_i8 = vector_9;
                        vector_10.m256i_i64[2] = 0;
                        vector_10.m256i_i64[3] = 0;
                        if (LOW32(amount_24) == 43) {
                            amount_8 = vector_22.m128d_f64[0];
                            amount_7 = vector_21.m128d_f64[0];
                            if (value_4 + 3 * (value_3 / 3u)) {
                                draw_filled_circle(arg_1, effect_shape_layer_3, 1.0, vector_9.m128d_f64[0] * 0.68 + vector_22.m128d_f64[0],
                                                   0.68 * v_shufpd(vector_9, vector_9, 1).m128d_f64[0] + vector_21.m128d_f64[0], amount_23,
                                                   6564118);
                                amount_7 = vector_21.m128d_f64[0];
                                amount_8 = vector_22.m128d_f64[0];
                            }
                        } else {
                            vector_11 = (Vec256)v256_permpd(vector_10, 17);
                            vector_12 = v_fmadd213pd(vector_16, *(Vec128 *)vector_11.m256d_f64, vector_17);
                            vector_14 = v_shufpd(vector_12, vector_12, 1);
                            vector_12.m128d_f64[0] = 0.72;
                            vector_12.m128d_f64[1] = 0.72;
                            *(Vec128 *)vector_13.m256d_f64 = v_fmadd213pd(vector_12, vector_9, vector_18);
                            *(uint128 *)&vector_13.m256d_f64[2] = *(uint128 *)vector_13.m256d_f64;
                            vector_15 = (Vec256)v256_fmadd231pd(vector_13, vector_11, (Vec256)(*(Vec256 *)0x245500LL));
                            fill_polygon(arg_1, effect_shape_layer_3, 1.0, 16742144, &vector_14, 3u);
                            amount_8 = vector_22.m128d_f64[0];
                            amount_7 = vector_21.m128d_f64[0];
                        }
                        wide_2 = *(uint64 *)&amount_26;
                        --value_4;
                        ++value_3;
                        *(double *)&wide_2 = amount_26 + 1.0;
                    }
                    effect_shape_layer = effect_shape_layer_3;
                    if (LOW32(amount_24) == 43) {
                        shifted_accent_color = 6564118;
                        amount_6 = *(double *)&wide_3 * 0.2;
                        row_alpha = *(double *)&wide_3 * -0.19 + amount_8;
                        sine = *(double *)&wide_3 * 0.09 + amount_7;
                        goto LABEL_11;
                    }
                    break;
                default:
                    *(uint64 *)&amount_14 = (arg_2 == 42) ^ 5u;
                    if (arg_2 == 39)
                        *(uint64 *)&amount_14 = 6;
                    vector_19.m128d_f64[0] = amount_14;
                    vector_18.m128d_f64[0] = (double)LOW_INT32(amount_14);
                    if (arg_2 <= 0x27 && (value_7 = 0xA800000000LL, value_8 = 6, _bittest64(&value_7, LOW32(amount_1)))) {
                        effect_shape_layer_3 = effect_shape_layer_2;
                        amount_24 = amount_1;
                        value_9 = LOW32(amount_1) == 39;
                        text_1 = (char *)&menu_header_data_2c5910;
                        if (value_9) {
                            text_1 = (char *)&menu_header_data_2c5920;
                            value_8 = 12;
                        }
                        value_10 = 16769768;
                        amount_15 = 0.0;
                        if (value_9)
                            value_10 = 0xFFFFFF;
                        value_11 = (uint32)(2 * value_8);
                        value_12 = 0;
                        *(uint64 *)&vector_17.m128d_f64[0] = value_8;
                        while (value_12 != LOW32(vector_19.m128d_f64[0])) {
                            amount_26 = amount_15;
                            vector_20.m128d_f64[0] = amount_15 * 6.28318531 / vector_18.m128d_f64[0];
                            sine_2 = compute_sine(vector_20.m128d_f64[0] + 1.570796327);
                            amount_25 = sine_2 * *(double *)&wide_3 * 0.01;
                            sine_3 = compute_sine(vector_20.m128d_f64[0]);
                            amount_16 = amount_25;
                            amount_17 = vector_22.m128d_f64[0];
                            amount_18 = vector_21.m128d_f64[0];
                            value_13 = 0;
                            amount_19 = sine_3 * *(double *)&wide_3 * 0.01;
                            while (value_11 != value_13) {
                                amount_20 = (double)text_1[value_13];
                                amount_21 = (double)text_1[value_13 + 1];
                                vector_14.m128d_f64[value_13] = amount_21 * amount_19 + amount_20 * amount_16 + amount_17;
                                vector_14.m128d_f64[value_13 + 1] = amount_19 * amount_20 + amount_18 - amount_16 * amount_21;
                                value_13 += 2;
                            }
                            fill_polygon(arg_1, effect_shape_layer_3, 1.0, value_10, &vector_14, LOW32(vector_17.m128d_f64[0]));
                            ++value_12;
                            amount_15 = amount_26 + 1.0;
                        }
                        row_alpha = vector_22.m128d_f64[0];
                        sine = vector_21.m128d_f64[0];
                        effect_shape_layer = effect_shape_layer_3;
                        if (LOW32(amount_24) == 35 || LOW32(amount_24) == 37) {
                            shifted_accent_color = 16755277;
                            amount_6 = *(double *)&wide_3 * 0.21;
                            goto LABEL_11;
                        }
                    } else {
                        value_14 = LOW32(amount_1);
                        pointer_1 = &vector_14.m128d_f64[1];
                        value_15 = 0;
                        *(uint64 *)&vector_19.m128d_f64[0] = (uint32)(2 * LOW32(vector_19.m128d_f64[0]));
                        amount_25 = *(double *)&wide_3 * 0.35;
                        while (*(uint64 *)&vector_19.m128d_f64[0] != value_15) {
                            amount_22 = (double)(int)value_15 * 3.14159265;
                            if ((value_15 & 1) != 0)
                                amount_4 = amount_25;
                            amount_26 = amount_4;
                            vector_20.m128d_f64[0] = amount_22 / vector_18.m128d_f64[0];
                            sine_4 = compute_sine(amount_22 / vector_18.m128d_f64[0]);
                            *(pointer_1 - 1) = amount_26 * sine_4 + vector_22.m128d_f64[0];
                            sine_5 = compute_sine(vector_20.m128d_f64[0] + 1.570796327);
                            ++value_15;
                            amount_4 = *(double *)&wide_3;
                            *pointer_1 = vector_21.m128d_f64[0] - amount_26 * sine_5;
                            pointer_1 += 2;
                        }
                        fill_polygon(arg_1, effect_shape_layer_2, 1.0, 16775657, &vector_14, LOW32(vector_19.m128d_f64[0]));
                        if (value_14 == 38)
                            draw_filled_circle(arg_1, effect_shape_layer_2, 1.0, vector_22.m128d_f64[0], vector_21.m128d_f64[0],
                                               *(double *)&wide_3 * 0.16, 35984);
                    }
                    break;
                }
            }
        }
    }
}

// ============================================================================
//  Theme Artwork
// ============================================================================

// Draws the header background as several colour gradient bands.
void *draw_header_gradient_bands(int64 row_alpha, void *effect_shape_layer, vec_f4 vector_1_in, double amount_1) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    uint32 shifted_accent_color, shifted_accent_color_2;
    int shift_color_hue_2, shift_color_hue_3, value_1;
    char value_2;
    double amount_2, amount_3;
    Vec128 vector_2;

    shifted_accent_color = get_shifted_accent_color(7);
    if ((uint32)get_theme_color_173f76(6) == 1677858934 && (uint32)get_theme_color_173f76(7) == 1677886718) {
        shift_color_hue_2 = shift_color_hue_30(89841, (uint32)theme_accent_setting);
    } else {
        shifted_accent_color_2 = get_shifted_accent_color(6);
        shift_color_hue_2 = blend_colors(shifted_accent_color_2, shifted_accent_color, 0.6444444444444444);
    }
    shift_color_hue_3 = shift_color_hue_2;
    value_1 = (int)(vector_1.m128d_f64[0] * 0.09) + 1;
    value_2 = byte_30fefc | (value_1 == 0);
    accent_color_primary = get_shifted_accent_color(6);
    accent_color_secondary = blend_colors(accent_color_primary, 0, 0.14);
    amount_3 = 0.0;
    if ((value_2 & 1) == 0) {
        amount_3 = (double)value_1;
        draw_gradient_box(row_alpha, effect_shape_layer, 0, (double)~(int)(vector_1.m128d_f64[0] * 0.09), 0.0, (double)value_1, amount_1,
                          1.0, 0.0, 1.0);
    }
    vector_1.m128d_f64[1] = vector_1.m128d_f64[0];
    vector_2 = (Vec128)v_cvtdq2pd((Vec128)v_cvttpd2dq((Vec128)v_mulpd(vector_1, (Vec128)menu_header_block_241b00)));
    load_gradient_colors(6);
    accent_color_primary = shift_color_hue_3;
    amount_2 = *(double *)v_permilpd(vector_2, 1).m128i_i64;
    draw_gradient_box(row_alpha, effect_shape_layer, 0, 0.0, 0.0, amount_2, amount_1, 1.0, 0.0, 1.0);
    accent_color_secondary = shift_color_hue_3;
    accent_color_primary = shifted_accent_color;
    draw_gradient_box(row_alpha, effect_shape_layer, 0, amount_2, 0.0, *(double *)vector_2.m128i_i64 - amount_2, amount_1, 1.0, 0.0, 1.0);
    accent_color_secondary = shifted_accent_color;
    return draw_gradient_box(row_alpha, effect_shape_layer, 0, *(double *)vector_2.m128i_i64, 0.0,
                             vector_1.m128d_f64[0] - *(double *)vector_2.m128i_i64 + amount_3, amount_1, 1.0, 0.0, 1.0);
}

// Probably: paints small shapes into one of two header bitmaps.
char paint_header_bitmap_shapes(int arg_1, uint32 arg_2, double amount_1, double row_top_position, double amount_2, double amount_3) {
    uint32 value_1, value_3, value_6, value_7;
    int64 value_2, value_4, value_5, round_3, value_10, round_4, value_11, value_12;
    double amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14, amount_15,
        amount_16, amount_17;
    double amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, amount_26, amount_27, amount_28;
    int current_header_bitmap_height, round_2, scale, value_8, value_9, scale_2;
    int round;

    LOW8(value_1) = long_31c4e8;
    if (long_31c4e8) {
        value_2 = long_31c4e8 + 4608;
        if (arg_1)
            value_2 = long_31c4e8;
        value_10 = value_2;
        amount_4 = amount_2 * *(double *)&menu_bitmap_scale;
        amount_5 = amount_1 * *(double *)&menu_bitmap_scale;
        amount_6 = amount_2 * *(double *)&menu_bitmap_scale * 0.71;
        value_3 = 96;
        if (arg_1) {
            amount_8 = amount_5 * 0.84;
            amount_7 = 0.611;
            *(double *)&value_12 = 0.112;
            value_4 = 0x4047666666666666LL;
            value_9 = 2;
        } else {
            value_3 = 40;
            amount_7 = 0.5;
            amount_8 = amount_5 - *(double *)&menu_bitmap_scale * amount_3 - amount_6 * 0.5;
            *(double *)&value_12 = 0.0;
            value_4 = 0x4034000000000000LL;
            value_9 = 17;
        }
        amount_26 = *(double *)&value_4;
        amount_9 = amount_6;
        if (arg_1)
            amount_9 = amount_5 * 0.415;
        amount_10 = amount_6;
        if (arg_1)
            amount_10 = amount_4 * 1.63;
        amount_11 = amount_4 * amount_7;
        amount_12 = (double)(int)value_3;
        amount_25 = amount_8;
        if (arg_1)
            amount_13 = amount_5 * 0.62;
        else
            amount_13 = amount_6 * -0.5 + amount_8;
        current_header_bitmap_height = header_bitmap_height;
        amount_22 = row_top_position * *(double *)&menu_bitmap_scale + amount_11;
        amount_27 = amount_12 / amount_9;
        amount_23 = amount_12 / amount_10;
        round = round_and_clamp(header_bitmap_height, amount_13);
        round_2 = round_and_clamp(current_header_bitmap_height, amount_5);
        scale = scale_and_clip_row(&menu_bitmap_target, row_top_position);
        scale_2 = scale_and_clip_row(&menu_bitmap_target, row_top_position + amount_2);
        mark_dirty_tiles(&menu_bitmap_target, round, round_2, (uint32)scale, scale_2);
        amount_14 = *(double *)&value_12;
        amount_15 = amount_27;
        amount_16 = amount_8;
        amount_17 = amount_26;
        round_4 = round;
        LOW8(value_1) = 4 * round;
        value_11 = 4LL * round;
        amount_24 = (double)(value_3 >> 1);
        *(uint64 *)&amount_18 = value_12 ^ 0x8000000000000000LL;
        while (scale < scale_2) {
            value_5 = value_11;
            round_3 = round_4;
            amount_19 = ((double)scale + 0.5 - amount_22) * amount_23;
            amount_20 = amount_19 + amount_24;
            amount_28 = amount_19 + amount_24;
            while (round_3 < round_2) {
                amount_21 = amount_15 * ((double)(int)round_3 + 0.5 - amount_16);
                value_1 = (int)(amount_14 * amount_19 + amount_17 + amount_21);
                if (value_3 > value_1) {
                    value_6 = (int)(amount_18 * amount_21 + amount_20);
                    if (value_3 > value_6) {
                        value_7 = value_1 + value_3 * value_6;
                        LOW8(value_1) = ~(4 * value_1) & 4;
                        value_8 = value_9 * ((*(uint8 *)(value_10 + (value_7 >> 1)) >> value_1) & 0xF);
                        if (arg_1) {
                            value_1 = (uint8)value_8 / 5u;
                            value_8 += value_1;
                        }
                        if (value_8) {
                            LOW8(value_1) =
                                blend_pixel_over(value_5 + menu_bitmap_target + (uint32)(scale * int_30e840), arg_2, value_8, value_8);
                            amount_20 = amount_28;
                            amount_19 = ((double)scale + 0.5 - amount_22) * amount_23;
                            *(uint64 *)&amount_18 = value_12 ^ 0x8000000000000000LL;
                            amount_15 = amount_27;
                            amount_17 = amount_26;
                            amount_14 = *(double *)&value_12;
                            amount_16 = amount_25;
                        }
                    }
                }
                ++round_3;
                value_5 += 4;
            }
            ++scale;
        }
    }
    return value_1;
}

// Sizes, clears and places one of the drawing bitmaps.
int64 prepare_header_bitmap(int64 arg_1, uint32 arg_2, double amount_1, double amount_2, double amount_3, vec_f4 vector_1_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    int128 wide_1;
    int64 result, value_2, picture_slot_buffer;
    int value_1, value_3;
    double amount_4, amount_5;
    Vec128 vector_2, vector_3, vector_4;
    Vec256 *pointer_1;
    double *pointer_2;

    result = 112LL * arg_2;
    pointer_1 = *(Vec256 **)((char *)&gradient_bitmap_cache + result);
    if (pointer_1 != 0 && amount_3 > 0.0) {
        pointer_2 = (double *)((char *)&gradient_bitmap_cache + result);
        value_1 = data_2bf2e0[2 * arg_2 + 8];
        value_2 = arg_2 + 4LL;
        pointer_2[8] = amount_1;
        pointer_2[9] = amount_2;
        pointer_2[10] = amount_3;
        pointer_2[11] = vector_1.m128d_f64[0];
        amount_4 = (double)value_1;
        if ((arg_2 == 5 || arg_2 == 2) && amount_4 > amount_3)
            amount_5 = 1.0;
        else
            amount_5 = amount_4 / amount_3;
        value_3 = data_2bf2e0[2 * value_2 + 1];
        pointer_2[12] = amount_5;
        vector_2.m128d_f64[0] = 1.0;
        vector_2.m128d_f64[1] = 1.0;
        pointer_2[13] = 1.0;
        *((uint32 *)pointer_2 + 4) = 0;
        vector_3.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_3.m128d_f64[0] = (double)value_3;
        *((uint32 *)pointer_2 + 5) = value_3;
        vector_4.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_4.m128d_f64[0] = (double)value_3 / vector_1.m128d_f64[0];
        *((uint64 *)pointer_2 + 3) = *(uint128 *)&PUT_DOWN(v_blendvpd(vector_2, vector_4, v_cmpltsd(vector_3, vector_1)));
        memset(pointer_1, 0, (uint32)(*((uint32 *)pointer_2 + 2) * value_3));
        picture_slot_buffer = get_picture_slot_buffer(value_2);
        return set_object_placement(arg_1, picture_slot_buffer, amount_1, amount_2, 1.0 / pointer_2[12], 1.0 / pointer_2[3]);
    }
    return result;
}

// Draws the shading strip over the header using fixed alpha curves.
int64 draw_header_shade(int64 arg_1, int64 arg_2, double amount_1, double amount_2) {
    int64 result;
    double theme_opacity;
    uint32 *theme_settings_block;

    load_gradient_colors(0);
    theme_opacity = get_theme_opacity(0);
    theme_settings_block = get_theme_settings_block();
    draw_soft_shadow_edge(arg_1, (void *)arg_2, theme_settings_block[10] & 1, &menu_header_data_2c55a0, &menu_header_data_2c55c0, 0.0,
                          amount_1, amount_2, theme_opacity);
    return result;
}

// Probably: draws layered polygons forming a decorative header picture.
int64 draw_header_scene_logo(int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, double amount_2, double amount_3) {
    int value_1, value_2;
    double amount_4, amount_5, scale_to_screen_pixels_2, scale_to_screen_pixels_3, amount_6, amount_7, amount_8, amount_9,
        scale_to_screen_pixels_4, amount_10, amount_11, amount_12;
    int64 result;

    value_1 = 0;
    amount_4 = 0.0;
    amount_9 = amount_1 * 0.5;
    amount_8 = *(double *)&menu_row_height;
    amount_6 = *(double *)&menu_row_height * 0.72;
    amount_7 = *(double *)&menu_stage_scale;
    while (value_1 != 11) {
        draw_quad(arg_1, arg_2, 13625576, 0, menu_header_data_241c00[(value_1 & 1) == 0], amount_9, 0.0,
                  amount_1 * (amount_4 * 0.22 + -1.1), amount_1 * (0.03 * (double)(value_1 & 2) + 0.06), 0.0, amount_6);
        ++value_1;
        amount_4 = amount_4 + 1.0;
    }
    amount_5 = 0.0;
    value_2 = 8;
    while (value_2-- != 0) {
        draw_quad(arg_1, arg_2, 8376528, 0, 0.07000000000000001, amount_9 - amount_1 * (-0.045 * amount_5 + 0.45),
                  amount_8 * (amount_5 * 0.06 + 0.3), amount_1 * (-0.045 * amount_5 + 0.45) - amount_1 * (amount_5 * -0.03 + 0.3),
                  amount_1 * (amount_5 * -0.03 + 0.3) + amount_1 * (amount_5 * -0.03 + 0.3),
                  amount_1 * (-0.045 * amount_5 + 0.45) + amount_1 * (-0.045 * amount_5 + 0.45), amount_8 * (-0.06 * amount_5 + 0.7));
        amount_5 = amount_5 + 1.0;
    }
    draw_header_sparkles(arg_1, arg_2, 6, 0.0, 0.0, amount_1, amount_8 * 0.5);
    scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(5.0));
    draw_quad(arg_1, arg_2, 16119285, 0, 1.0, 0.0, amount_8 - scale_to_screen_pixels_2, 0.0, amount_1, amount_1, scale_to_screen_pixels_2);
    scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(4.0));
    result = draw_quad(arg_1, arg_3, 0xFFFFFF, 0, 1.0, 0.0, amount_2, 0.0, amount_1, amount_1, scale_to_screen_pixels_3);
    if (amount_3 > 0.0) {
        amount_11 = amount_7 * 0.6;
        amount_12 = amount_7 * 0.6 * 0.26;
        amount_10 = amount_7 * 0.6 * -0.3 + amount_3;
        scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(2.0)) + amount_7 * 0.2 + amount_2;
        draw_quad(arg_1, arg_3, 9945211, 0, 1.0, amount_10, scale_to_screen_pixels_4, amount_11 * 0.2, amount_12, amount_12, amount_11);
        return draw_quad(arg_1, arg_3, 5542573, 0, 1.0, amount_10, amount_11 + scale_to_screen_pixels_4 - amount_12, amount_12 * 0.2,
                         amount_11 * 0.6, amount_11 * 0.6, amount_12);
    }
    return result;
}

// Draws a piece of a gradient with offsets matching the whole.
int64 draw_header_gradient_piece(int64 arg_1, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3, double amount_4,
                                 double amount_5, double amount_6) {
    int theme_settings_block, value_1;
    double theme_opacity, amount_7, amount_8, amount_9, amount_10, amount_11;

    theme_settings_block = get_theme_settings_block()[10];
    theme_opacity = get_theme_opacity(0);
    value_1 = theme_settings_block & 1;
    if (value_1) {
        amount_7 = amount_6;
        amount_8 = amount_1;
        amount_9 = amount_5;
        amount_10 = amount_2 / amount_6;
    } else {
        amount_9 = amount_5;
        amount_8 = amount_1;
        amount_7 = amount_6;
        amount_10 = amount_1 / amount_5;
    }
    if (value_1)
        amount_11 = (amount_2 + amount_4) / amount_7;
    else
        amount_11 = (amount_8 + amount_3) / amount_9;
    return draw_gradient_fallback(arg_1, effect_shape_layer, value_1, amount_8, amount_2, amount_3, amount_4, theme_opacity, amount_10,
                                  amount_11);
}

// Draws the header artwork of specific theme kinds.
int64 draw_theme_header_art(int64 row_alpha, int64 effect_shape_layer, int arg_1, uint32 arg_2) {
    int64 effect_shape_layer_2, value_4, value_9, value_12, k, value_13, value_14, value_15, value_16, result;
    uint32 shifted_accent_color, shifted_accent_color_2, shifted_accent_color_3, shifted_accent_color_4, shift_color_hue_2, value_8,
        value_10, value_11, blend_colors_2, shifted_accent_color_5, blend_colors_3, blend_colors_4, blend_colors_5, blend_colors_6;
    uint32 value_21, shifted_accent_color_6, shifted_accent_color_7, shifted_accent_color_8, shifted_accent_color_9;
    double amount_1, amount_2, scale_to_screen_pixels_2, scale_to_screen_pixels_3, scale_to_screen_pixels_4, scale_to_screen_pixels_5,
        amount_3, theme_opacity, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9;
    double amount_10, amount_11, amount_12, amount_13, scale_to_screen_pixels_6, scale_to_screen_pixels_7, amount_14, amount_15,
        theme_opacity_2, amount_16, amount_17, amount_18, amount_19, amount_20;
    double amount_21, scale_to_screen_pixels_8, scale_to_screen_pixels_9, row_alpha_2, amount_22, amount_23, scale_to_screen_pixels_10,
        theme_opacity_3, amount_24, theme_opacity_4, amount_25, amount_26, row_alpha_3, amount_27;
    double amount_28, scale_to_screen_pixels_11, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36,
        amount_37, amount_38, amount_39, amount_40;
    double amount_41, amount_42, amount_43, amount_44, amount_45, sine, amount_46, amount_47, amount_48, amount_49, row_alpha_4,
        scale_to_screen_pixels_12, row_top_position, amount_50;
    double amount_51, amount_52, amount_53, amount_54, amount_55, amount_56, amount_57, amount_58, amount_59, amount_60, amount_61,
        scale_to_screen_pixels_13, row_alpha_5, amount_62;
    double amount_63, amount_64, row_alpha_6, amount_65, row_alpha_7, amount_66, amount_67, amount_68, amount_69, amount_70, amount_71,
        amount_72, amount_73, amount_74;
    double amount_75, amount_76, amount_77, amount_78, amount_79, amount_80, amount_81;
    bool value_1, value_3, is_theme_effect_enabled_2;
    int value_2, value_7, i, j, value_17, value_18, value_19, m, value_20, value_22, value_23;
    int128 current_screen_stage_width, current_menu_header_height, wide_1, wide_2, wide_3, wide_4, current_screen_stage_width_2, wide_5,
        current_screen_stage_width_3, current_screen_stage_width_4, current_screen_stage_width_5, wide_6;
    uint8 value_5;
    char value_6;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_6, vector_8;
    Vec256 vector_5, vector_7;
    Vec256 vector_9;
    char *text_1;

    effect_shape_layer_2 = effect_shape_layer;
    row_top_position = get_row_top_position(arg_2);
    amount_60 = *(double *)&screen_stage_height;
    current_screen_stage_width_2 = screen_stage_width;
    amount_33 = *((double *)&screen_stage_width + 1);
    theme_opacity_3 = get_theme_opacity(14);
    shifted_accent_color = get_shifted_accent_color(14);
    shifted_accent_color_9 = get_shifted_accent_color(15);
    if ((*(uint64 *)0x9200000888))
        is_theme_effect_enabled_2 = (uint32)is_theme_effect_enabled(0) == 0 && theme_opacity_3 > 0.0;
    else
        is_theme_effect_enabled_2 = 0;
    shifted_accent_color_8 = shifted_accent_color;
    value_23 = arg_1;
    if (arg_1 == 57) {
        row_alpha_2 = *(double *)&current_screen_stage_width_2 + amount_60;
        amount_25 = *(double *)&menu_row_height;
        amount_43 = min_double(amount_60 * 0.052, *(double *)&menu_row_height * 0.25);
        amount_61 = *(double *)&menu_stage_scale;
        amount_56 = *(double *)&menu_stage_scale * 0.5;
        shifted_accent_color_2 = get_shifted_accent_color(12);
        if (is_theme_effect_enabled_2) {
            *(double *)&current_screen_stage_width_3 = amount_60 * 0.5 + *(double *)&current_screen_stage_width_2;
            *((double *)&current_screen_stage_width_3 + 1) = amount_33;
            amount_66 = row_alpha_2 - amount_43;
            amount_67 = amount_33;
            *(double *)vector_9.m256_f32 = *(double *)&current_screen_stage_width_2 + amount_60;
            *(double *)&vector_9.m256_f32[2] = amount_33 + amount_43;
            *(double *)&vector_9.m256_f32[4] = *(double *)&current_screen_stage_width_2 + amount_60;
            *(double *)&vector_9.m256_f32[6] = amount_33 + amount_25;
            amount_68 = amount_60 * 0.39 + *(double *)&current_screen_stage_width_2;
            amount_69 = amount_33 + amount_25;
            fill_polygon(row_alpha, effect_shape_layer, theme_opacity_3 * 0.87, shifted_accent_color_9, &current_screen_stage_width_3, 5u);
            amount_29 = min_double(amount_60 * 0.091, amount_25 * 0.44);
            amount_41 = amount_60 * -0.07199999999999999 + row_alpha_2;
            amount_53 = amount_25 * 0.5 + amount_33;
            set_line_style(row_alpha, effect_shape_layer, amount_29 * 0.035, theme_opacity_3 * 0.38, shifted_accent_color_2);
            add_round_rect_to_shape(row_alpha, effect_shape_layer, amount_41 - amount_29 * 0.5, amount_53 - amount_29 * 0.5, amount_29,
                                    amount_29, 0.0);
            set_line_style(row_alpha, effect_shape_layer, amount_29 * 0.075, theme_opacity_3, shifted_accent_color_2);
            add_circle_to_shape(row_alpha, effect_shape_layer, amount_41 - amount_29 * 0.065, amount_53 - amount_29 * 0.065,
                                amount_29 * 0.145);
            draw_line(row_alpha, effect_shape_layer, amount_29 * 0.04 + amount_41, amount_29 * 0.04 + amount_53,
                      amount_29 * 0.22 + amount_41, amount_29 * 0.22 + amount_53);
            set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
        }
        amount_1 = amount_61 + row_top_position;
        amount_2 = min_double(amount_60 * 0.052, amount_56);
        amount_42 = amount_61 + row_top_position;
        if (!menu_page_number && is_theme_header_art_shown) {
            scale_to_screen_pixels_13 = AS(double, scale_to_screen_pixels(51.0)) + *(double *)&current_screen_stage_width_2;
            amount_50 = *(double *)&menu_header_height * 0.47 + *(double *)&menu_top_position;
            amount_57 = *(double *)&menu_header_height * 0.13;
            amount_54 = *(double *)&menu_header_height * 0.13 * 0.35;
            shifted_accent_color_3 = get_shifted_accent_color(37);
            set_line_style(row_alpha, effect_shape_layer, amount_54, 1.0, shifted_accent_color_3);
            add_circle_to_shape(row_alpha, effect_shape_layer, scale_to_screen_pixels_13, amount_50, amount_57);
            draw_line(row_alpha, effect_shape_layer, amount_57 * 0.7 + scale_to_screen_pixels_13, amount_57 * 0.7 + amount_50,
                      amount_57 * 1.72 + scale_to_screen_pixels_13, amount_57 * 1.72 + amount_50);
            set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
            amount_1 = amount_42;
        }
        current_screen_stage_width_3 = current_screen_stage_width_2;
        row_alpha_5 = row_alpha_2 - amount_43;
        amount_66 = row_alpha_2 - amount_43;
        amount_67 = amount_33;
        *(double *)vector_9.m256_f32 = *(double *)&current_screen_stage_width_2 + amount_60;
        *(double *)&vector_9.m256_f32[2] = amount_33 + amount_43;
        amount_44 = amount_33 + amount_43;
        *(double *)&vector_9.m256_f32[4] = *(double *)&current_screen_stage_width_2 + amount_60;
        *(double *)&vector_9.m256_f32[6] = amount_1;
        amount_68 = *(double *)&current_screen_stage_width_2 + amount_2;
        amount_69 = amount_1;
        amount_70 = *(double *)&current_screen_stage_width_2;
        amount_71 = amount_1 - amount_2;
        current_screen_stage_width_4 = current_screen_stage_width_2;
        scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(2.5));
        set_line_style(row_alpha, effect_shape_layer, scale_to_screen_pixels_2, theme_opacity_3 * 0.36, shifted_accent_color);
        trace_polygon(row_alpha, effect_shape_layer, &current_screen_stage_width_3, 7);
        scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(2.5));
        set_line_style(row_alpha, effect_shape_layer, scale_to_screen_pixels_3, 0.14, shifted_accent_color_2);
        amount_26 = amount_33 + amount_25;
        draw_line(row_alpha, effect_shape_layer, *(double *)&current_screen_stage_width_2, amount_26, row_alpha_2, amount_26);
        if (*(double *)&menu_stage_scale > 0.0)
            draw_line(row_alpha, effect_shape_layer, *(double *)&current_screen_stage_width_2, row_top_position, row_alpha_2,
                      row_top_position);
        scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(4.0));
        set_line_style(row_alpha, effect_shape_layer, scale_to_screen_pixels_4, theme_opacity_3, shifted_accent_color);
        draw_line(row_alpha, effect_shape_layer, *(double *)&current_screen_stage_width_2, amount_26,
                  amount_60 * 0.396 + *(double *)&current_screen_stage_width_2, amount_26);
        draw_line(row_alpha, effect_shape_layer, row_alpha_5, amount_33, row_alpha_2, amount_44);
        arg_1 = value_23;
        if (amount_2 > 0.0)
            draw_line(row_alpha, effect_shape_layer, *(double *)&current_screen_stage_width_2, amount_1 - amount_2,
                      *(double *)&current_screen_stage_width_2 + amount_2, amount_42);
        value_1 = 0;
        set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
    } else {
        if ((arg_1 & 0xFFFFFFFE) == 0x3A) {
            amount_30 = theme_opacity_3 * 0.15;
            amount_45 = theme_opacity_3 * menu_header_data_241950[arg_1 == 58];
            amount_62 = row_top_position + *(double *)&menu_stage_scale - amount_33;
            value_2 = 3;
            while (value_2 >= 0) {
                scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(3.0));
                amount_3 = (double)value_2;
                theme_opacity = amount_45;
                value_3 = value_2-- == 0;
                amount_4 = scale_to_screen_pixels_5 * amount_3;
                if (!value_3) {
                    scale_to_screen_pixels_5 = amount_4 + amount_4;
                    theme_opacity = amount_30 / amount_3;
                }
                set_line_style(row_alpha, effect_shape_layer, scale_to_screen_pixels_5, theme_opacity, shifted_accent_color);
                add_round_rect_to_shape(row_alpha, effect_shape_layer, *(double *)&current_screen_stage_width_2 - amount_4,
                                        amount_33 - amount_4, amount_4 * 2.0 + amount_60, amount_4 * 2.0 + amount_62,
                                        amount_4 + *(double *)&menu_content_width + amount_4 + *(double *)&menu_content_width);
            }
            set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
            if (arg_1 == 58 && is_theme_effect_enabled_2) {
                current_screen_stage_width = screen_stage_width;
                amount_63 = *(double *)&screen_stage_height;
                amount_34 = *(double *)&menu_row_height;
                amount_51 = min_double(*(double *)&screen_stage_height * 0.077, *(double *)&menu_row_height * 0.37);
                shifted_accent_color_4 = get_shifted_accent_color(12);
                begin_shape_fill(row_alpha, effect_shape_layer, shifted_accent_color_4, theme_opacity_3 * 0.48);
                value_4 = 1;
                value_5 = 0;
                value_6 = 0;
                while (value_4 != 43) {
                    add_circle_to_shape(
                        row_alpha, effect_shape_layer,
                        0.01 * ((double)menu_header_data_2c56b0[value_4 - 1] * amount_63) + *(double *)&current_screen_stage_width,
                        0.01 * ((double)menu_header_data_2c56b0[value_4] * amount_34) + *((double *)&current_screen_stage_width + 1),
                        amount_51 * menu_header_data_241fc0[value_6 + 3 * (value_5 / 3u) == 0]);
                    value_4 += 2;
                    --value_6;
                    ++value_5;
                }
                effect_shape_layer_2 = effect_shape_layer;
                invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
                draw_cloud_shape(row_alpha, effect_shape_layer, 0.123 * amount_63 + *(double *)&current_screen_stage_width,
                                 amount_34 * 0.263 + *((double *)&current_screen_stage_width + 1), amount_51, theme_opacity_3,
                                 shifted_accent_color_8);
                draw_cloud_shape(row_alpha, effect_shape_layer, 0.904 * amount_63 + *(double *)&current_screen_stage_width,
                                 amount_34 * 0.89 + *((double *)&current_screen_stage_width + 1), amount_51 * 0.72, theme_opacity_3,
                                 shifted_accent_color_9);
                row_alpha_3 = amount_63 * 0.87 + *(double *)&current_screen_stage_width;
                sine = amount_34 * 0.315 + *((double *)&current_screen_stage_width + 1);
                amount_5 = amount_51 * 0.55;
                amount_35 = amount_51 * 0.55;
                shift_color_hue_2 = shift_color_hue_30(shifted_accent_color_8, 23);
                value_7 = 3;
                for (i = 3;; value_7 = i) {
                    value_3 = i-- == 0;
                    if (value_3)
                        break;
                    draw_filled_circle(row_alpha, effect_shape_layer, amount_30 / (double)value_7, row_alpha_3, sine,
                                       (0.19 * (double)value_7 + 1.0) * amount_5, shift_color_hue_2);
                }
                draw_filled_circle(row_alpha, effect_shape_layer, theme_opacity_3, row_alpha_3, sine, amount_5, shifted_accent_color_9);
                value_8 = 0;
                amount_31 = sine - amount_5;
                amount_6 = 0.0;
                value_9 = 16;
                while ((uint32)value_9) {
                    value_10 = value_9 - 1;
                    value_11 = value_8 + 1;
                    value_12 = (uint32)(value_9 - 1);
                    if (value_8 < 8) {
                        value_9 = value_8;
                        value_12 = value_11;
                    }
                    amount_7 = 0.125 * (amount_6 * amount_35) + amount_31;
                    amount_8 = amount_7;
                    if (value_8)
                        amount_8 = 0.045 * -(amount_51 * 0.55) + amount_7;
                    amount_9 = amount_35 * menu_header_data_2c56e0[value_9];
                    amount_10 = amount_35 * menu_header_data_2c56e0[value_12];
                    *(double *)&current_screen_stage_width_3 = row_alpha_3 - amount_9;
                    *((double *)&current_screen_stage_width_3 + 1) = amount_8;
                    amount_66 = row_alpha_3 + amount_9;
                    amount_67 = amount_8;
                    *(double *)vector_9.m256_f32 = row_alpha_3 + amount_10;
                    *(double *)&vector_9.m256_f32[2] = amount_35 * 0.125 + amount_7;
                    *(double *)&vector_9.m256_f32[4] = row_alpha_3 - amount_10;
                    *(double *)&vector_9.m256_f32[6] = *(double *)&vector_9.m256_f32[2];
                    blend_colors_2 = blend_colors(shift_color_hue_2, shifted_accent_color_9, amount_6 / 15.0);
                    fill_polygon(row_alpha, effect_shape_layer, theme_opacity_3, blend_colors_2, &current_screen_stage_width_3, 4u);
                    amount_6 = amount_6 + 1.0;
                    value_9 = value_10;
                    effect_shape_layer_2 = effect_shape_layer;
                    value_8 = value_11;
                }
            }
            arg_1 = value_23;
            if (value_23 == 58) {
                shifted_accent_color = shifted_accent_color_8;
                value_1 = 0;
                goto LABEL_73;
            }
            amount_32 = *(double *)&screen_stage_width;
            current_menu_header_height = (uint64)menu_header_height;
            amount_36 = *(double *)&menu_header_height * 0.5 + *(double *)&menu_top_position;
            amount_64 = *(double *)&screen_stage_height;
            amount_46 = min_double(*(double *)&menu_header_height * 0.27, *(double *)&screen_stage_height * 0.022);
            set_line_style(row_alpha, effect_shape_layer_2, amount_46 * 0.23, theme_opacity_3 * 0.52, shifted_accent_color_9);
            amount_11 = -1.0;
            amount_52 = amount_36 - amount_46;
            amount_58 = amount_36 + amount_46;
            *(uint64 *)&wide_1 = *(uint64 *)&amount_46 ^ 0x8000000000000000LL;
            *((uint64 *)&wide_1 + 1) = *((uint64 *)&current_menu_header_height + 1) ^ 0x8000000000000000LL;
            wide_6 = wide_1;
            amount_55 = amount_46 * 0.7;
            for (j = -1; j < 2; j += 2) {
                if (j >= 0 || (*(uint64 *)0x9200000890)) {
                    amount_12 = amount_64 * (amount_11 * 0.438 + 0.5) + amount_32;
                    row_alpha_7 = amount_12 - amount_46;
                    row_alpha_6 = amount_46 + amount_12;
                    draw_line(row_alpha, effect_shape_layer, amount_12 - amount_46, amount_52, amount_46 + amount_12, amount_58);
                    draw_line(row_alpha, effect_shape_layer, row_alpha_7, amount_58, row_alpha_6, amount_52);
                    amount_65 = amount_64 * (0.35 * amount_11 + 0.5) + amount_32;
                    add_circle_to_shape(row_alpha, effect_shape_layer, 0.5 * *(double *)&wide_6 + amount_65, amount_36, amount_55);
                    add_circle_to_shape(row_alpha, effect_shape_layer, 0.5 * amount_46 + amount_65, amount_36, amount_55);
                    amount_13 = amount_64 * (0.266 * amount_11 + 0.5) + amount_32;
                    *(double *)&current_screen_stage_width_3 = amount_13 - amount_46;
                    *((double *)&current_screen_stage_width_3 + 1) = amount_36;
                    amount_66 = amount_13;
                    amount_67 = amount_36 - amount_46;
                    *(double *)vector_9.m256_f32 = amount_46 + amount_13;
                    *(double *)&vector_9.m256_f32[2] = amount_36;
                    *(double *)&vector_9.m256_f32[4] = amount_13;
                    *(double *)&vector_9.m256_f32[6] = amount_36 + amount_46;
                    amount_68 = amount_13 - amount_46;
                    amount_69 = amount_36;
                    trace_polygon(row_alpha, effect_shape_layer, &current_screen_stage_width_3, 5);
                }
                amount_11 = amount_11 + 2.0;
            }
            effect_shape_layer_2 = effect_shape_layer;
            set_line_style(row_alpha, effect_shape_layer, 0.0, 0.0, 0);
            shifted_accent_color = shifted_accent_color_8;
            if (row_top_position - *(double *)&menu_first_row_position > 0.0)
                draw_emblem_polygons(
                    row_alpha, effect_shape_layer, shifted_accent_color_8, amount_64 * 0.5 + amount_32,
                    (row_top_position - *(double *)&menu_first_row_position) * 0.5 + *(double *)&menu_first_row_position,
                    min_double(amount_64 * 0.009299999999999999, (row_top_position - *(double *)&menu_first_row_position) * 0.0097),
                    theme_opacity_3 * 0.165);
            arg_1 = value_23;
            if (*(double *)&menu_stage_scale > 0.0 && !(uint32)is_theme_effect_enabled(1)) {
                scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(2.5));
                draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_8, theme_opacity_3 * 0.36,
                                 amount_64 * 0.043 + amount_32, row_top_position, amount_64 * 0.914, scale_to_screen_pixels_6);
                scale_to_screen_pixels_7 = AS(double, scale_to_screen_pixels(52.0));
                draw_emblem_polygons(
                    row_alpha, effect_shape_layer, shifted_accent_color_8, amount_64 + amount_32 - scale_to_screen_pixels_7,
                    *(double *)&menu_stage_scale * 0.51 + row_top_position, *(double *)&menu_stage_scale * 0.007, theme_opacity_3);
            }
        }
        if (arg_1 == 60) {
            if ((uint32)is_plain_header_color()) {
                vector_1 = v_divpd(v_mulpd(v_unpcklpd((Vec128)(uint64)screen_stage_height, (Vec128)(uint64)menu_row_height),
                                           (Vec128)menu_header_block_241490),
                                   (Vec128)menu_header_block_241d80);
                amount_14 = min_double(vector_1.m128d_f64[0], v_shufpd(vector_1, vector_1, 1).m128d_f64[0]);
                amount_37 = (amount_14 * -106.0 + *(double *)&screen_stage_height) * 0.5 + *(double *)&screen_stage_width;
                if ((*(uint64 *)0x920000088C))
                    amount_15 = 0.34;
                else
                    amount_15 = menu_header_data_240c10[(*(uint64 *)0x9200000890) == 0];
                amount_47 = amount_14 * -5.5 + *(double *)&menu_row_height * amount_15 + *((double *)&screen_stage_width + 1);
                shifted_accent_color_5 = get_shifted_accent_color(12);
                begin_shape_fill(row_alpha, effect_shape_layer_2, shifted_accent_color_5, 1.0);
                for (k = 0; k != 10; ++k) {
                    value_13 = 1;
                    value_14 = 0;
                    value_15 = menu_header_data_2c5730[28 * k];
                    text_1 = &menu_header_data_2c5730[28 * k];
                    while ((((uint32)value_15 + 1) & ~(((int)value_15 + 1) >> 31)) != value_14) {
                        value_16 = value_13;
                        if (value_15 == value_14)
                            value_16 = 1;
                        ++value_14;
                        value_17 = text_1[value_16];
                        value_18 = text_1[value_16 + 1];
                        *(&row_alpha_7 + value_13) = amount_14 * (double)value_17 + amount_37;
                        *((double *)&current_screen_stage_width_3 + value_13) = amount_14 * (double)value_18 + amount_47;
                        value_13 += 2;
                    }
                    trace_polygon(row_alpha, effect_shape_layer, &current_screen_stage_width_3, value_15 + 1);
                }
                effect_shape_layer_2 = effect_shape_layer;
                invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
                shifted_accent_color = shifted_accent_color_8;
                arg_1 = value_23;
            }
            if (row_top_position > *(double *)&menu_first_row_position)
                draw_emblem_polygons(row_alpha, effect_shape_layer_2, shifted_accent_color_9,
                                     amount_60 * 0.5 + *(double *)&current_screen_stage_width_2,
                                     (row_top_position + *(double *)&menu_first_row_position) * 0.5,
                                     min_double(amount_60, row_top_position - *(double *)&menu_first_row_position) * 0.008999999999999999,
                                     theme_opacity_3 * 0.05);
        }
        value_1 = arg_1 == 61;
        if (arg_1 == 61 && is_theme_effect_enabled_2) {
            value_1 = 1;
            if ((*(uint64 *)0x9200000890)) {
                value_19 = 3;
                vector_2 = v_divpd(v_unpcklpd((Vec128)(uint64)menu_row_height, (Vec128)(uint64)screen_stage_height),
                                   (Vec128)menu_header_block_241770);
                vector_8 = v_fmadd213pd((Vec128)menu_header_block_241e70,
                                        v_unpcklpd((Vec128)(uint64)screen_stage_height, (Vec128)(uint64)menu_row_height),
                                        (Vec128)screen_stage_width);
                amount_27 = min_double(vector_2.m128d_f64[0], v_shufpd(vector_2, vector_2, 1).m128d_f64[0]);
                theme_opacity_2 = theme_opacity_3;
                blend_colors_3 = blend_colors(shifted_accent_color, shifted_accent_color_9, 0.48);
                *(uint64 *)&amount_59 = v_permilpd((Vec128)vector_8, 1).m128i_u64[0];
                for (m = 3;; value_19 = m) {
                    value_3 = m-- == 0;
                    if (value_3)
                        break;
                    fill_table_polygon(row_alpha, effect_shape_layer, blend_colors_3, (int64)&menu_header_data_2c58b0, 7u,
                                       theme_opacity_3 * 0.12 / (double)value_19, vector_8.m128d_f64[0], amount_27 * 2.0 + amount_59,
                                       ((double)value_19 * 0.11 + 1.0) * amount_27, 1.0);
                    theme_opacity_2 = theme_opacity_3;
                }
                fill_table_polygon(row_alpha, effect_shape_layer, blend_colors_3, &menu_header_data_2c58b0, 7u, theme_opacity_2,
                                   vector_8.m128d_f64[0], amount_59, amount_27, 1.0);
                vector_3.m128d_f64[0] = amount_27;
                vector_3.m128d_f64[1] = amount_27;
                *(double *)&wide_2 = amount_27;
                *((double *)&wide_2 + 1) = amount_27;
                amount_16 = 0.0;
                value_20 = 8;
                *(uint64 *)&wide_3 = 0x8000000000000000LL;
                *((uint64 *)&wide_3 + 1) = 0x8000000000000000LL;
                wide_5 = wide_3;
                while (1) {
                    value_3 = value_20-- == 0;
                    if (value_3)
                        break;
                    amount_17 = amount_16 * 0.125;
                    amount_38 = amount_16;
                    wide_4 = 0x403E000000000000uLL;
                    vector_4 = (Vec128)0x4046800000000000uLL;
                    *(double *)&wide_4 = amount_17 * 30.0 + 5.0;
                    vector_4.m128d_f64[0] = amount_17 * 45.0 + -34.0;
                    *(Vec128 *)vector_5.m256d_f64 = vector_3;
                    *(uint128 *)&vector_5.m256d_f64[2] = wide_2;
                    vector_6 = v_fmadd213pd(v_unpcklpd((Vec128)(wide_4 ^ wide_5), vector_4), vector_3, vector_8);
                    *(Vec128 *)vector_7.m256d_f64 = vector_6;
                    *(Vec128 *)&vector_7.m256d_f64[2] = vector_6;
                    current_screen_stage_width_3 = (int128)AS(long, vector_6);
                    amount_66 = amount_27 * 22.0 + vector_6.m128d_f64[0];
                    amount_67 = vector_6.m128d_f64[1];
                    vector_9 = (Vec256)v256_fmadd231pd(vector_7, vector_5, (Vec256)(*(Vec256 *)0x245340LL));
                    blend_colors_4 = blend_colors(shifted_accent_color_8, blend_colors_3, amount_17);
                    fill_polygon(row_alpha, effect_shape_layer, theme_opacity_3, blend_colors_4, &current_screen_stage_width_3, 4u);
                    amount_74 = amount_27 * (amount_17 * 62.0 + -20.0) + vector_8.m128d_f64[0];
                    amount_75 = amount_27 * 11.0 + amount_59;
                    amount_76 = amount_27 * 7.86 + amount_74;
                    amount_77 = amount_75;
                    amount_78 = amount_27 * -7.14 + amount_74;
                    amount_79 = amount_27 * 21.0 + amount_75;
                    amount_80 = amount_27 * -15.0 + amount_74;
                    amount_81 = amount_79;
                    blend_colors_5 = blend_colors(blend_colors_3, shifted_accent_color_9, amount_17);
                    fill_polygon(row_alpha, effect_shape_layer, theme_opacity_3, blend_colors_5, &amount_74, 4u);
                    amount_16 = amount_38 + 1.0;
                }
                blend_colors_6 = blend_colors(blend_colors_3, shifted_accent_color_9, 0.7);
                effect_shape_layer_2 = effect_shape_layer;
                fill_table_polygon(row_alpha, effect_shape_layer, blend_colors_6, &menu_header_data_2c58f0, 4u, theme_opacity_3,
                                   vector_8.m128d_f64[0], amount_59, amount_27, 1.0);
                shifted_accent_color = shifted_accent_color_8;
                arg_1 = value_23;
                value_1 = 1;
            }
        }
    }
LABEL_73:
    result = 0x9200000890LL;
    if ((*(uint64 *)0x9200000890)) {
        result = (uint32)(arg_1 - 57);
        if ((uint32)result <= 1) {
            result = is_theme_effect_enabled(1);
            if (!(uint32)result) {
                value_21 = 8 * (arg_1 == 57);
                amount_28 = *(double *)&menu_stage_scale * 0.5 + row_top_position;
                amount_24 = 0.5 * *(double *)&screen_stage_height + *(double *)&screen_stage_width;
                amount_22 = *(double *)&menu_stage_scale * 0.25 * *(double *)((char *)&menu_header_data_2419e0 + value_21);
                amount_48 = *(double *)&menu_stage_scale * 0.25;
                amount_39 = *(double *)&menu_stage_scale * 0.25 * *(double *)((char *)&menu_header_data_2424b0 + value_21);
                shifted_accent_color_6 = get_shifted_accent_color(22);
                set_line_style(row_alpha, effect_shape_layer_2, amount_39, 0.9399999999999999, shifted_accent_color_6);
                value_22 = -1;
                amount_18 = -1.0;
                while (value_22 <= 1) {
                    *(double *)&current_screen_stage_width_3 = amount_24 - amount_22;
                    *((double *)&current_screen_stage_width_3 + 1) = amount_18 * amount_48 * 0.25 + amount_28;
                    amount_66 = amount_24;
                    amount_67 = amount_18 * amount_48 * 0.88 + amount_28;
                    *(double *)vector_9.m256_f32 = amount_22 + amount_24;
                    *(double *)&vector_9.m256_f32[2] = *((double *)&current_screen_stage_width_3 + 1);
                    trace_polygon(row_alpha, effect_shape_layer_2, &current_screen_stage_width_3, 3);
                    value_22 += 2;
                    amount_18 = amount_18 + 2.0;
                }
                result = set_line_style(row_alpha, effect_shape_layer_2, 0.0, 0.0, 0);
                shifted_accent_color = shifted_accent_color_8;
                arg_1 = value_23;
            }
        }
        if ((arg_1 | 4) == 0x3D) {
            amount_23 = row_top_position + *(double *)&menu_stage_scale;
            amount_49 = *(double *)&screen_stage_width;
            scale_to_screen_pixels_10 = AS(double, scale_to_screen_pixels(14.0)) + amount_23;
            amount_40 = *(double *)&screen_stage_height;
            scale_to_screen_pixels_11 = AS(double, scale_to_screen_pixels(80.0));
            theme_opacity_4 = get_theme_opacity(27);
            shifted_accent_color_7 = get_shifted_accent_color(27);
            if (value_1)
                amount_19 = scale_to_screen_pixels_11 * 0.46;
            else
                amount_19 = 0.0;
            draw_filled_round_rect(row_alpha, effect_shape_layer_2, theme_opacity_4, amount_49, scale_to_screen_pixels_10, amount_40,
                                   scale_to_screen_pixels_11, amount_19, shifted_accent_color_7);
            if (value_1) {
                *(double *)&current_screen_stage_width_3 = AS(double, scale_to_screen_pixels(36.0)) + amount_49;
                amount_20 = scale_to_screen_pixels_11 * 0.5 + scale_to_screen_pixels_10;
                row_alpha_4 = *(double *)&current_screen_stage_width_3;
                amount_21 = scale_to_screen_pixels_11 * 0.205;
                *((double *)&current_screen_stage_width_3 + 1) = amount_20 - scale_to_screen_pixels_11 * 0.205;
                amount_66 = scale_to_screen_pixels_11 * 0.205 * 0.83 + *(double *)&current_screen_stage_width_3;
                amount_67 = scale_to_screen_pixels_11 * 0.205 * -0.68 + amount_20;
                *(double *)vector_9.m256_f32 = amount_66;
                *(double *)&vector_9.m256_f32[2] = scale_to_screen_pixels_11 * 0.205 * 0.23 + amount_20;
                *(double *)&vector_9.m256_f32[4] = scale_to_screen_pixels_11 * 0.205 * 0.64 + *(double *)&current_screen_stage_width_3;
                *(double *)&vector_9.m256_f32[6] = scale_to_screen_pixels_11 * 0.205 * 0.58 + amount_20;
                amount_68 = *(double *)&current_screen_stage_width_3;
                amount_69 = scale_to_screen_pixels_11 * 0.205 + amount_20;
                amount_70 = *(double *)&current_screen_stage_width_3 - scale_to_screen_pixels_11 * 0.205 * 0.64;
                amount_71 = *(double *)&vector_9.m256_f32[6];
                *(double *)&current_screen_stage_width_4 =
                    *(double *)&current_screen_stage_width_3 - scale_to_screen_pixels_11 * 0.205 * 0.83;
                *((double *)&current_screen_stage_width_4 + 1) = *(double *)&vector_9.m256_f32[2];
                amount_72 = *(double *)&current_screen_stage_width_4;
                amount_73 = amount_67;
                current_screen_stage_width_5 = current_screen_stage_width_3;
                set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_11 * 0.205 * 0.15, theme_opacity_4,
                               shifted_accent_color);
                trace_polygon(row_alpha, effect_shape_layer_2, &current_screen_stage_width_3, 9);
                draw_line(row_alpha, effect_shape_layer_2, row_alpha_4, amount_21 * -0.13 + amount_20, row_alpha_4,
                          amount_21 * 0.42 + amount_20);
                set_line_style(row_alpha, effect_shape_layer_2, 0.0, 0.0, 0);
                return draw_filled_circle(row_alpha, effect_shape_layer_2, theme_opacity_4, row_alpha_4, amount_21 * -0.45 + amount_20,
                                          amount_21 * 0.105, shifted_accent_color);
            } else {
                scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(2.0));
                set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_8, theme_opacity_4 * 0.38, shifted_accent_color);
                add_round_rect_to_shape(row_alpha, effect_shape_layer_2, amount_49, scale_to_screen_pixels_10, amount_40,
                                        scale_to_screen_pixels_11, 0.0);
                set_line_style(row_alpha, effect_shape_layer_2, 0.0, 0.0, 0);
                scale_to_screen_pixels_12 = AS(double, scale_to_screen_pixels(19.0)) + amount_49;
                scale_to_screen_pixels_9 = AS(double, scale_to_screen_pixels(4.0));
                return draw_filled_rect(row_alpha, effect_shape_layer_2, shifted_accent_color, theme_opacity_4, scale_to_screen_pixels_12,
                                        scale_to_screen_pixels_11 * 0.23 + scale_to_screen_pixels_10, scale_to_screen_pixels_9,
                                        scale_to_screen_pixels_11 * 0.54);
            }
        }
    }
    return result;
}

extern Vec256 ymmword_2DF5C0;
extern Vec256 ymmword_2F6790;

// Probably: draws a side column with a highlighted square and labels.
int64 draw_tab_icon_rail(int64 row_alpha, int64 effect_shape_layer, uint32 arg_1) {
    double side_margin_width, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10,
        amount_11, amount_12, row_text_size;
    double row_text_size_2, amount_13, row_top_position, amount_14, scale_to_screen_pixels_2, amount_15, amount_16, amount_17,
        theme_opacity, amount_18, row_height;
    int active_theme_id, value_1, active_theme_id_2, value_5;
    uint32 shifted_accent_color, shifted_accent_color_2, value_3, shifted_accent_color_3, shifted_accent_color_4, shifted_accent_color_5,
        shifted_accent_color_6, shifted_accent_color_7, value_4, shifted_accent_color_8, shifted_accent_color_10, shifted_accent_color_11;
    bool value_2;
    Vec128 vector_1;
    int64 shifted_accent_color_9, row_value_object, result;
    Vec128 vector_2;
    int value_6;
    uint8 buffer_1[200];
    uint8 buffer_2[48];

    theme_opacity = *(double *)&menu_content_width;
    row_height = *(double *)&screen_stage_width;
    side_margin_width = get_side_margin_width();
    amount_1 = row_height + *(double *)&screen_stage_height;
    amount_2 = row_height - side_margin_width;
    row_height = *((double *)&screen_stage_width + 1);
    amount_14 = amount_2;
    amount_18 = amount_1;
    *(uint64 *)&vector_2.m128d_f64[0] = menu_top_position;
    if ((uint32)get_active_theme_id() == 48) {
        amount_16 = *((double *)&menu_row_height + 1);
    } else {
        active_theme_id = get_active_theme_id();
        amount_16 = *(double *)&menu_header_height;
        if (active_theme_id == 51)
            amount_16 = amount_16 - AS(Vec128, scale_to_screen_pixels(2.0)).m128d_f64[0];
    }
    value_6 = arg_1;
    amount_18 = amount_18 - amount_14;
    row_top_position = get_row_top_position(arg_1);
    amount_15 = row_top_position + *(double *)&menu_stage_scale - row_height;
    scale_to_screen_pixels_2 = AS(Vec128, scale_to_screen_pixels(7.0)).m128d_f64[0];
    *(uint64 *)&amount_13 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(8.0));
    amount_17 = scale_to_screen_pixels_2 / 3.0;
    value_1 = 6;
    while (value_1 >= 0) {
        shifted_accent_color = get_shifted_accent_color(10);
        amount_3 = amount_17;
        amount_4 = (double)value_1;
        value_2 = value_1-- == 0;
        if (!value_2)
            amount_3 = amount_4 * scale_to_screen_pixels_2;
        amount_5 = amount_4 * -0.04 + 0.3;
        amount_6 = 0.95;
        if (!value_2)
            amount_6 = amount_5;
        draw_filled_round_rect(row_alpha, effect_shape_layer, amount_6, amount_14 - amount_3, row_height - amount_3,
                               amount_3 * 2.0 + amount_18, amount_3 * 2.0 + amount_15, amount_3 + theme_opacity, shifted_accent_color);
    }
    amount_16 = amount_16 + vector_2.m128d_f64[0];
    shifted_accent_color_2 = get_shifted_accent_color(4);
    draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, amount_14, row_height, amount_18, amount_15, theme_opacity,
                           shifted_accent_color_2);
    value_3 = 0;
    shifted_accent_color_3 = get_shifted_accent_color(0);
    draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, amount_14, row_height, amount_18,
                           theme_opacity * 2.0 + amount_16 - row_height, theme_opacity, shifted_accent_color_3);
    vector_2.m128d_f64[0] = amount_16 - amount_17;
    theme_opacity = row_top_position - amount_16;
    amount_15 = (row_top_position - amount_16) / 40.0 + 1.0;
    amount_7 = 0.0;
    while (value_3 != 42) {
        row_height = amount_7;
        if (value_3 > 0x27) {
            shifted_accent_color_6 = get_shifted_accent_color(8);
            if (value_3 == 40)
                amount_9 = *(double *)&menu_top_position;
            else
                amount_9 = vector_2.m128d_f64[0];
            amount_8 = amount_17;
        } else {
            shifted_accent_color_4 = get_shifted_accent_color(27);
            shifted_accent_color_5 = get_shifted_accent_color(4);
            shifted_accent_color_6 = blend_colors(shifted_accent_color_4, shifted_accent_color_5, (row_height + 0.5) / 40.0);
            amount_8 = amount_15;
            amount_9 = row_height * theme_opacity / 40.0 + amount_16;
        }
        draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, amount_14, amount_9, amount_18, amount_8, 0.0, shifted_accent_color_6);
        ++value_3;
        amount_7 = row_height + 1.0;
    }
    get_flash_number_member(row_alpha, 0x9200001590LL, "textWidth");
    row_height = scale_to_screen_pixels_2 * 4.0 + amount_7;
    shifted_accent_color_7 = get_shifted_accent_color(29);
    amount_18 = (*(double *)&screen_stage_height - row_height) * 0.5 + *(double *)&screen_stage_width;
    amount_17 = scale_to_screen_pixels_2 + *(double *)&menu_top_position;
    if ((uint32)get_active_theme_id() == 48) {
        amount_10 = *((double *)&menu_row_height + 1);
    } else {
        active_theme_id_2 = get_active_theme_id();
        amount_10 = *(double *)&menu_header_height;
        if (active_theme_id_2 == 51) {
            theme_opacity = *(double *)&menu_header_height;
            amount_10 = theme_opacity - AS(Vec128, scale_to_screen_pixels(2.0)).m128d_f64[0];
        }
    }
    draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, amount_18, amount_17, row_height,
                           scale_to_screen_pixels_2 * -2.0 + amount_10, scale_to_screen_pixels_2, shifted_accent_color_7);
    vector_1 = (Vec128) * (uint64 *)&amount_13;
    value_4 = 0;
    *(double *)vector_1.m128_u64 = amount_13 * 0.5;
    vector_2 = v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1));
    value_5 = value_6 & ~(value_6 >> 31);
    row_top_position = (double)(2 * (int)(amount_13 * 0.5));
    value_6 = value_5;
    row_height = 0.0;
    while (value_5 != value_4) {
        if ((uint32)get_menu_row((char **)(uint32)menu_page_number, value_4 + menu_scroll_top_index, buffer_2, buffer_1)) {
            if (buffer_2[0] != 6) {
                amount_18 = *((double *)&menu_row_height + 1);
                amount_17 = *((double *)&menu_row_height + 1) * row_height + *(double *)&menu_first_row_position;
                amount_17 = amount_17 - get_style_offset(value_4) + *(double *)&list_scroll_animation_offset + vector_2.m128d_f64[0];
                amount_18 = amount_18 - row_top_position;
                shifted_accent_color_8 = get_shifted_accent_color(28);
                theme_opacity = get_theme_opacity(28);
                amount_15 = amount_13 + *(double *)&screen_stage_width;
                amount_16 = amount_13 * -2.0 + *(double *)&screen_stage_height;
                *(uint64 *)&amount_11 = *(uint128 *)&PUT_DOWN(scale_to_screen_pixels(16.0));
                shifted_accent_color_9 = shifted_accent_color_8;
                value_5 = value_6;
                draw_filled_round_rect(row_alpha, effect_shape_layer, theme_opacity, amount_15, amount_17, amount_16, amount_18, amount_11,
                                       shifted_accent_color_9);
                amount_12 = *(double *)&menu_right_edge;
                theme_opacity = *(double *)&menu_right_edge;
                amount_15 = *((double *)&menu_scale_factors + 1);
                row_value_object = get_row_value_object(value_4);
                get_flash_number_member(row_alpha, row_value_object, "textWidth");
                if (buffer_2[0] == 4) {
                    theme_opacity = -2.0 * scale_to_screen_pixels_2 + amount_15 * -212.0 + theme_opacity - amount_12;
                    shifted_accent_color_10 = get_shifted_accent_color(11);
                    draw_filled_round_rect(row_alpha, effect_shape_layer, 0.75, theme_opacity, scale_to_screen_pixels_2 + amount_17,
                                           scale_to_screen_pixels_2 + *(double *)&menu_right_edge - theme_opacity,
                                           scale_to_screen_pixels_2 * -2.0 + amount_18, scale_to_screen_pixels_2, shifted_accent_color_10);
                }
            }
        }
        ++value_4;
        row_height = row_height + 1.0;
    }
    row_height = get_row_height();
    row_text_size = get_row_text_size();
    row_text_size_2 = row_height * 0.95;
    if (row_height * 0.95 > row_text_size * 1.4)
        row_text_size_2 = get_row_text_size() * 1.4;
    amount_18 = row_text_size_2;
    result = is_new_menu_style_active();
    if (!(uint32)result && menu_tab_depth && !LOW32(ymmword_2DF5C0.m256_f32[0]) && *(double *)&screen_stage_width > amount_14) {
        amount_17 = *(double *)&screen_stage_width;
        shifted_accent_color_11 = get_shifted_accent_color(29);
        return draw_filled_round_rect(row_alpha, effect_shape_layer, 1.0, amount_14 + (amount_17 - amount_14 - amount_18) * 0.5,
                                      row_height * ((double)LOW_INT32(ymmword_2F6790.m256_f32[0]) + 0.5) + *(double *)&menu_top_position -
                                          amount_18 * 0.5,
                                      amount_18, amount_18, amount_18 / 5.0, shifted_accent_color_11);
    }
    return result;
}

// Draws theme decorations beside the list at the selected row.
int64 draw_side_rail_decoration(int64 row_alpha, int64 effect_shape_layer, uint32 arg_1) {
    int selected_theme_id, selected_theme_id_2, value_1, selected_theme_id_3, value_2, active_theme_id, value_5, is_new_menu_style_active_2;
    double scale_to_screen_pixels_2, amount_1, amount_2, amount_3, amount_4, amount_5, scale_to_screen_pixels_3, row_top_position,
        row_top_position_2, amount_6, amount_7, amount_8, amount_9, scale_to_screen_pixels_4;
    double scale_to_screen_pixels_5, scale_to_screen_pixels_6, amount_10, scale_to_screen_pixels_7, scale_to_screen_pixels_8,
        scale_to_screen_pixels_9, scale_to_screen_pixels_10, scale_to_screen_pixels_11, amount_11, scale_to_screen_pixels_12, amount_12,
        amount_13, amount_14, amount_15;
    double row_top_position_3, amount_16, amount_17, amount_18, scale_to_screen_pixels_13, scale_to_screen_pixels_14,
        scale_to_screen_pixels_15, drawn_row_count, scale_to_screen_pixels_16;
    uint32 blend_colors_2, value_3, shifted_accent_color, shifted_accent_color_2, shifted_accent_color_3;
    int64 result;
    char value_4;
    char *text;
    char *text_1;
    uint8 buffer_1[200];
    uint32 *pointer_1;

    scale_to_screen_pixels_14 = *(double *)&menu_row_height;
    amount_14 = *((double *)&screen_stage_width + 1);
    scale_to_screen_pixels_16 = *(double *)&screen_stage_width;
    amount_17 = *(double *)&screen_stage_width + *(double *)&screen_stage_height;
    row_top_position_3 = get_row_top_position(arg_1) + *(double *)&menu_stage_scale;
    scale_to_screen_pixels_13 = AS(double, scale_to_screen_pixels(27.0));
    scale_to_screen_pixels_12 = AS(double, scale_to_screen_pixels(33.5));
    amount_18 = amount_14 - scale_to_screen_pixels_12;
    scale_to_screen_pixels_15 = scale_to_screen_pixels_12 + row_top_position_3;
    is_new_menu_style_active_2 = is_new_menu_style_active();
    value_5 = arg_1;
    if (is_new_menu_style_active_2) {
        selected_theme_id = get_selected_theme_id();
        scale_to_screen_pixels_16 = scale_to_screen_pixels_16 - AS(double, scale_to_screen_pixels(data_242090[selected_theme_id == 55]));
        selected_theme_id_2 = get_selected_theme_id();
        scale_to_screen_pixels_2 = scale_to_screen_pixels_16 - AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_2 == 55]));
    } else {
        scale_to_screen_pixels_2 = scale_to_screen_pixels_16;
    }
    value_1 = 0;
    amount_15 = scale_to_screen_pixels_14 / 266.0;
    amount_11 = scale_to_screen_pixels_15 - amount_18;
    amount_13 = scale_to_screen_pixels_2 - scale_to_screen_pixels_13;
    amount_12 = scale_to_screen_pixels_13 * 2.0 + amount_17 - scale_to_screen_pixels_2;
    scale_to_screen_pixels_15 = 0.0;
    while (value_1 != 8) {
        amount_1 = (scale_to_screen_pixels_15 + 0.5) * 0.125;
        scale_to_screen_pixels_14 = amount_1 * 0.1 + 0.8;
        blend_colors_2 = blend_colors(0x141419u, 0x8A8A8Au, amount_1 * 0.5);
        scale_to_screen_pixels_16 = max_double(amount_14, amount_18 + amount_11 * scale_to_screen_pixels_15 * 0.125);
        drawn_row_count = min_double(row_top_position_3, amount_18 + amount_11 * (double)(value_1 + 1) * 0.125) - scale_to_screen_pixels_16;
        draw_filled_rect(row_alpha, effect_shape_layer, blend_colors_2, scale_to_screen_pixels_14, amount_13, scale_to_screen_pixels_16,
                         scale_to_screen_pixels_13, drawn_row_count);
        scale_to_screen_pixels_15 = scale_to_screen_pixels_15 + 1.0;
        if (is_new_menu_style_active_2) {
            amount_16 = *(double *)&screen_stage_width;
            amount_2 = 402.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_2 = 420.0;
            scale_to_screen_pixels_9 = AS(double, scale_to_screen_pixels(amount_2));
            amount_3 = 19.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_3 = 20.0;
            scale_to_screen_pixels_10 = AS(double, scale_to_screen_pixels(amount_3));
            amount_4 = 402.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_4 = 420.0;
            scale_to_screen_pixels_11 = AS(double, scale_to_screen_pixels(amount_4));
            amount_5 = 19.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_5 = 20.0;
            amount_16 = amount_16 - scale_to_screen_pixels_9 - scale_to_screen_pixels_10 + scale_to_screen_pixels_11;
            scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(amount_5));
            draw_filled_rect(row_alpha, effect_shape_layer, blend_colors_2, scale_to_screen_pixels_14, amount_16, scale_to_screen_pixels_16,
                             scale_to_screen_pixels_3, drawn_row_count);
        }
        draw_filled_rect(row_alpha, effect_shape_layer, blend_colors_2, scale_to_screen_pixels_14, amount_17, scale_to_screen_pixels_16,
                         scale_to_screen_pixels_13, drawn_row_count);
        if (!value_1 || value_1 == 7) {
            row_top_position = amount_18;
            if (value_1)
                row_top_position = row_top_position_3;
            draw_filled_rect(row_alpha, effect_shape_layer, blend_colors_2, scale_to_screen_pixels_14, amount_13, row_top_position,
                             amount_12, scale_to_screen_pixels_12);
        }
        ++value_1;
    }
    scale_to_screen_pixels_14 = *(double *)&screen_stage_width;
    scale_to_screen_pixels_15 = *(double *)&screen_stage_height;
    row_top_position_2 = get_row_top_position(value_5);
    draw_console_bezel(row_alpha, effect_shape_layer, scale_to_screen_pixels_14, AS(vec_f4, scale_to_screen_pixels_15),
                       AS(vec_f4, amount_15), row_top_position_2);
    if (is_new_menu_style_active_2) {
        scale_to_screen_pixels_14 = *(double *)&screen_stage_width;
        amount_6 = 402.0;
        if ((uint32)get_selected_theme_id() != 55)
            amount_6 = 420.0;
        scale_to_screen_pixels_16 = AS(double, scale_to_screen_pixels(amount_6));
        selected_theme_id_3 = get_selected_theme_id();
        scale_to_screen_pixels_15 = AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_3 == 55]));
        amount_7 = 402.0;
        if ((uint32)get_selected_theme_id() != 55)
            amount_7 = 420.0;
        scale_to_screen_pixels_16 = scale_to_screen_pixels_14 - scale_to_screen_pixels_16;
        scale_to_screen_pixels_14 = AS(double, scale_to_screen_pixels(amount_7));
        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                drawn_row_count = *((double *)&screen_stage_width + 1);
                if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                    scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(137.0));
                else
                    scale_to_screen_pixels_8 = *(double *)&menu_row_height;
                amount_10 = scale_to_screen_pixels_8 + drawn_row_count;
            } else {
                amount_10 = *(double *)&menu_top_position;
            }
            drawn_row_count = amount_10;
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
                scale_to_screen_pixels_7 = AS(double, scale_to_screen_pixels(61.0));
            } else if ((uint32)get_active_theme_id() == 48) {
                scale_to_screen_pixels_7 = *((double *)&menu_row_height + 1);
            } else {
                active_theme_id = get_active_theme_id();
                scale_to_screen_pixels_7 = *(double *)&menu_header_height;
                if (active_theme_id == 51) {
                    scale_to_screen_pixels_13 = scale_to_screen_pixels_7 - AS(double, scale_to_screen_pixels(2.0));
                    scale_to_screen_pixels_7 = scale_to_screen_pixels_13;
                }
            }
            amount_8 = scale_to_screen_pixels_7 + drawn_row_count;
        } else {
            amount_8 = *(double *)&menu_first_row_position;
        }
        scale_to_screen_pixels_15 = scale_to_screen_pixels_16 - scale_to_screen_pixels_15;
        scale_to_screen_pixels_16 = amount_15 * 0.72;
        drawn_row_count = (double)(int)get_drawn_row_count() * *((double *)&menu_row_height + 1) + amount_8;
        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
            amount_9 = 0.0;
        else
            amount_9 = *(double *)&menu_row_top_offset;
        draw_console_bezel(row_alpha, effect_shape_layer, scale_to_screen_pixels_15, AS(vec_f4, scale_to_screen_pixels_14),
                           AS(vec_f4, scale_to_screen_pixels_16), amount_9 + drawn_row_count);
    }
    text = &value_4;
    result = (uint32)(value_5 >> 31);
    scale_to_screen_pixels_14 = 0.0;
    value_2 = value_5 & ~(uint32)result;
    value_3 = 0;
    LOW32(amount_18) = value_2;
    while (value_2 != value_3) {
        result = get_menu_row((char **)(uint32)menu_page_number, value_3 + menu_scroll_top_index, text, buffer_1);
        if ((uint32)result && value_4 == 2) {
            scale_to_screen_pixels_16 = *((double *)&menu_row_height + 1);
            scale_to_screen_pixels_15 = *((double *)&menu_row_height + 1) * scale_to_screen_pixels_14 + *(double *)&menu_first_row_position;
            scale_to_screen_pixels_15 = 0.5 * scale_to_screen_pixels_16 + scale_to_screen_pixels_15 - get_style_offset(value_3) +
                                        *(double *)&list_scroll_animation_offset;
            scale_to_screen_pixels_16 = min_double(scale_to_screen_pixels_16 * 0.86, AS(double, scale_to_screen_pixels(54.0)));
            text_1 = text;
            shifted_accent_color = get_shifted_accent_color(32);
            drawn_row_count = amount_17 - AS(double, scale_to_screen_pixels(222.7));
            scale_to_screen_pixels_13 = scale_to_screen_pixels_15 - 0.5 * scale_to_screen_pixels_16;
            scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(188.2));
            draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color, 1.0, drawn_row_count, scale_to_screen_pixels_13,
                             scale_to_screen_pixels_4, scale_to_screen_pixels_16);
            shifted_accent_color_2 = get_shifted_accent_color(33);
            scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(menu_header_data_240df0[*pointer_1 == 0]));
            drawn_row_count = amount_17 - scale_to_screen_pixels_5;
            scale_to_screen_pixels_15 = scale_to_screen_pixels_16 * -0.4 + scale_to_screen_pixels_15;
            scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(84.5));
            shifted_accent_color_3 = shifted_accent_color_2;
            text = text_1;
            value_2 = LOW32(amount_18);
            result = draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_3, 1.0, drawn_row_count,
                                      scale_to_screen_pixels_15, scale_to_screen_pixels_6, scale_to_screen_pixels_16 * 0.8);
        }
        ++value_3;
        scale_to_screen_pixels_14 = scale_to_screen_pixels_14 + 1.0;
    }
    return result;
}

// Draws an emblem from two fixed point tables.
int64 draw_emblem_polygons(int64 arg_1, int64 effect_shape_layer, int64 shifted_accent_color, double row_alpha, double amount_1,
                           double amount_2, double theme_opacity) {
    uint32 shifted_accent_color_2;

    shifted_accent_color_2 = shifted_accent_color;
    fill_table_polygon(arg_1, effect_shape_layer, shifted_accent_color, &menu_header_data_2c5850, 8u, theme_opacity, row_alpha, amount_1,
                       amount_2, 1.0);
    return fill_table_polygon(arg_1, effect_shape_layer, shifted_accent_color_2, &menu_header_data_2c5890, 4u, theme_opacity, row_alpha,
                              amount_1, amount_2, 1.0);
}

// Draws a cloud from three circles and a rounded base.
int64 draw_cloud_shape(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2, double amount_3, double theme_opacity,
                       int64 shifted_accent_color) {
    uint32 shifted_accent_color_2;

    shifted_accent_color_2 = shifted_accent_color;
    draw_pill(theme_opacity * 0.17, amount_3 * -1.05 + amount_1, amount_3 * -0.12 + amount_2, amount_3 * 2.1, amount_3 * 0.42, row_alpha,
              effect_shape_layer, shifted_accent_color);
    draw_filled_circle(row_alpha, effect_shape_layer, theme_opacity, amount_3 * -0.57 + amount_1, amount_3 * -0.02 + amount_2,
                       amount_3 * 0.25, shifted_accent_color_2);
    draw_filled_circle(row_alpha, effect_shape_layer, theme_opacity, amount_3 * -0.12 + amount_1, amount_3 * -0.17 + amount_2,
                       amount_3 * 0.43, shifted_accent_color_2);
    draw_filled_circle(row_alpha, effect_shape_layer, theme_opacity, amount_3 * 0.46 + amount_1, amount_3 * -0.095 + amount_2,
                       amount_3 * 0.34, shifted_accent_color_2);
    return draw_filled_round_rect(row_alpha, effect_shape_layer, theme_opacity, amount_1 - amount_3, amount_3 * -0.08 + amount_2,
                                  amount_3 + amount_3, amount_3 * 0.34, amount_3 * 0.17, shifted_accent_color_2);
}

// Probably: draws the row of tab marks near the header.
void draw_tab_strip(int64 arg_1) {
    double amount_1, scale_to_screen_pixels_2, scale_to_screen_pixels_3, scale_to_screen_pixels_4, amount_2, scale_to_screen_pixels_5,
        amount_3, scale_to_screen_pixels_6, scale_to_screen_pixels_7, scale_to_screen_pixels_8, amount_4;
    int active_theme_id, value_1, selected_theme_id, selected_theme_id_2, selected_theme_id_3;
    uint32 shifted_accent_color;
    double buffer_1[7];

    if ((*(uint64 *)0x92000027F8) && *(double *)&tab_strip_offset != 0.0 && (uint32)is_tab_bar_page()) {
        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
            amount_4 = *((double *)&screen_stage_width + 1);
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(137.0));
            else
                scale_to_screen_pixels_3 = *(double *)&menu_row_height;
            amount_1 = scale_to_screen_pixels_3 + amount_4;
        } else {
            amount_1 = *(double *)&menu_top_position;
        }
        amount_4 = amount_1;
        if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style) {
            scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(61.0));
        } else if ((uint32)get_active_theme_id() == 48) {
            scale_to_screen_pixels_2 = *((double *)&menu_row_height + 1);
        } else {
            active_theme_id = get_active_theme_id();
            scale_to_screen_pixels_2 = *(double *)&menu_header_height;
            if (active_theme_id == 51) {
                scale_to_screen_pixels_8 = scale_to_screen_pixels_2 - AS(double, scale_to_screen_pixels(2.0));
                scale_to_screen_pixels_2 = scale_to_screen_pixels_8;
            }
        }
        amount_3 = scale_to_screen_pixels_2 * 0.5 + amount_4;
        value_1 = 0;
        scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(8.0));
        while (value_1 != 2) {
            amount_4 = *(double *)&screen_stage_width;
            selected_theme_id = get_selected_theme_id();
            scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(data_242090[selected_theme_id == 55]));
            selected_theme_id_2 = get_selected_theme_id();
            scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_2 == 55]));
            if (value_1) {
                selected_theme_id_3 = get_selected_theme_id();
                scale_to_screen_pixels_7 =
                    AS(double, scale_to_screen_pixels(data_242090[selected_theme_id_3 == 55])) - *(double *)&tab_strip_offset;
                *(uint64 *)&scale_to_screen_pixels_4 = AS_UINT64(scale_to_screen_pixels(6.0)) ^ 0x8000000000000000LL;
            } else {
                scale_to_screen_pixels_7 = *(double *)&tab_strip_offset;
                scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(6.0));
            }
            amount_2 = amount_4 - scale_to_screen_pixels_8 - scale_to_screen_pixels_5 + scale_to_screen_pixels_7;
            buffer_1[0] = amount_2 - scale_to_screen_pixels_6;
            buffer_1[1] = amount_3 + scale_to_screen_pixels_4;
            buffer_1[2] = amount_2;
            buffer_1[3] = amount_3 - scale_to_screen_pixels_4;
            buffer_1[4] = scale_to_screen_pixels_6 + amount_2;
            buffer_1[5] = amount_3 + scale_to_screen_pixels_4;
            shifted_accent_color = get_shifted_accent_color(20);
            fill_polygon(arg_1, 0x92000027E0LL, 1.0, shifted_accent_color, buffer_1, 3u);
            ++value_1;
        }
    }
}

// Draws layered rectangles forming a device style frame.
int64 draw_console_bezel(int64 row_alpha, int64 effect_shape_layer, double amount_1, vec_f4 vector_1_in, vec_f4 vector_2_in,
                         double amount_2) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    Vec128 vector_3, vector_4;
    uint32 shifted_accent_color, shifted_accent_color_2;
    double theme_opacity, scale_to_screen_pixels_2, scale_to_screen_pixels_3, amount_3, amount_4, amount_5, amount_6,
        scale_to_screen_pixels_4, amount_7, amount_8, amount_9, scale_to_screen_pixels_5;
    int64 i;

    vector_3.m128d_f64[1] = vector_2.m128d_f64[1];
    vector_3.m128d_f64[0] = vector_2.m128d_f64[0] * 580.0;
    vector_4.m128d_f64[1] = vector_1.m128d_f64[1];
    vector_4.m128d_f64[0] = vector_1.m128d_f64[0] / 580.0;
    amount_3 = v_blendvpd(vector_2, vector_4, v_cmpltsd(vector_1, vector_3)).m128d_f64[0];
    amount_5 = *(double *)&menu_row_height / 266.0;
    amount_7 = amount_1 + vector_1.m128d_f64[0] * 0.5;
    amount_9 = *((double *)&screen_stage_width + 1);
    shifted_accent_color = get_shifted_accent_color(6);
    theme_opacity = get_theme_opacity(6);
    draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color, theme_opacity, amount_3 * -255.3 + amount_7,
                     amount_5 * 78.8 + amount_9, amount_3 * 495.4, amount_5 * 97.2);
    for (i = 0; i != 64; i += 16)
        draw_filled_rect(row_alpha, effect_shape_layer, 0xE4E4E4u, 1.0,
                         amount_3 * *(float *)((char *)&menu_header_data_2c5970 + i) + amount_7,
                         amount_5 * *(float *)((char *)&menu_header_data_2c5970 + i + 4) + amount_9,
                         amount_3 * *(float *)((char *)&menu_header_data_2c5970 + i + 8),
                         amount_5 * *(float *)((char *)&menu_header_data_2c5970 + i + 12));
    shifted_accent_color_2 = get_shifted_accent_color(8);
    draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_2, 1.0, amount_3 * -163.1 + amount_7, amount_5 * 190.9 + amount_9,
                     amount_3 * 311.0, amount_5 * 2.7);
    scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(1.9));
    amount_8 = *(double *)&menu_top_position;
    amount_6 = amount_8 - AS(double, scale_to_screen_pixels(1.1));
    scale_to_screen_pixels_2 = AS(double, scale_to_screen_pixels(2.2));
    draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_2, 1.0, scale_to_screen_pixels_5 + amount_1, amount_6,
                     -2.0 * scale_to_screen_pixels_5 + vector_1.m128d_f64[0], scale_to_screen_pixels_2);
    scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(1.9));
    amount_4 = amount_2 - AS(double, scale_to_screen_pixels(1.1));
    scale_to_screen_pixels_3 = AS(double, scale_to_screen_pixels(2.2));
    return draw_filled_rect(row_alpha, effect_shape_layer, shifted_accent_color_2, 1.0, scale_to_screen_pixels_4 + amount_1, amount_4,
                            scale_to_screen_pixels_4 * -2.0 + vector_1.m128d_f64[0], scale_to_screen_pixels_3);
}

// Draws a line of fifteen alternating gold pixel icons.
int64 draw_pixel_icon_row(int64 row_alpha, int64 effect_shape_layer, double amount_1, double amount_2) {
    int i;
    double amount_3, amount_4, amount_5;

    amount_5 = min_double(amount_2 * 0.004, *(double *)&menu_row_height * 0.015);
    begin_shape_fill(row_alpha, effect_shape_layer, 0xFFEBD4u, 0.96);
    for (i = 1; i != 16; ++i) {
        amount_3 = 0.132 * *(double *)&menu_row_height + *((double *)&screen_stage_width + 1);
        amount_4 = (double)i * amount_2 * 0.0625 + amount_1;
        if ((((uint8)i - 1) & 1) != 0)
            draw_small_pixel_icon(row_alpha, effect_shape_layer, amount_4, amount_3, amount_5);
        else
            draw_round_pixel_icon(row_alpha, effect_shape_layer, amount_4, amount_3, amount_5);
    }
    return invoke_flash_method(row_alpha, effect_shape_layer, "endFill", 0, 0);
}

// Probably: draws a small figure from polygons, ellipses and a circle.
int64 draw_header_mascot(int64 arg_1, int64 effect_shape_layer, double row_alpha, double amount_1, double amount_2) {
    double sine;

    fill_table_polygon(arg_1, effect_shape_layer, 10358558, &menu_header_data_2c5b00, 4u, 1.0, row_alpha, amount_1, amount_2, 1.0);
    fill_table_polygon(arg_1, effect_shape_layer, 10358558, &menu_header_data_2c5b00, 4u, 1.0, row_alpha, amount_1, amount_2, -1.0);
    sine = amount_2 * -5.0 + amount_1;
    draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, amount_2 * -11.0 + row_alpha, amount_2 * -5.0 + amount_1, amount_2 * 22.0,
                        amount_2 * 14.0, 14163504);
    draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, amount_2 * 11.0 + row_alpha, sine, amount_2 * 22.0, amount_2 * 14.0, 14163504);
    draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, amount_2 * -10.0 + row_alpha, sine, amount_2 * 10.0, amount_2 * 5.0, 9046808);
    draw_filled_ellipse(arg_1, effect_shape_layer, 1.0, amount_2 * 10.0 + row_alpha, sine, amount_2 * 10.0, amount_2 * 5.0, 9046808);
    return draw_filled_circle(arg_1, effect_shape_layer, 1.0, row_alpha, amount_2 * -4.0 + amount_1, amount_2 * 5.0, 15217215);
}

// ============================================================================
//  Video And Pictures
// ============================================================================

// Checks that the header picture for a slot exists and has an acceptable size.
int64 is_header_picture_usable(uint32 arg_1) {
    int64 value_1, value_4;
    bool value_2, value_5;
    int value_3, theme_picture_id, is_theme_video_wanted_2, theme_picture_id_2, value_6;

    if (picture_loader_shared)
        value_1 = picture_loader_shared + 28LL * arg_1 + 4120;
    else
        value_1 = 0;
    if (is_menu_in_alternate_style) {
        value_2 = arg_1 == 0;
        value_3 = 1212336161;
        theme_picture_id = 609500599;
    } else {
        if (header_picture_index)
            is_theme_video_wanted_2 = is_theme_video_wanted(arg_1);
        else
            is_theme_video_wanted_2 = is_current_theme_video_ready(arg_1);
        if (!is_theme_video_wanted_2) {
            theme_picture_id = get_theme_picture_id(arg_1, is_menu_in_alternate_style);
            goto LABEL_13;
        }
        value_2 = arg_1 == 0;
        value_3 = -609068393;
        theme_picture_id = -557141567;
    }
    if (value_2)
        theme_picture_id = value_3;
LABEL_13:
    LOW32(value_4) = 0;
    theme_picture_id_2 = 0;
    if (header_picture_override == is_menu_in_alternate_style)
        goto LABEL_20;
    if (header_picture_override) {
        value_5 = arg_1 == 0;
        value_6 = 1212336161;
        theme_picture_id_2 = 609500599;
    } else {
        if (!(uint32)is_theme_video_wanted(arg_1)) {
            theme_picture_id_2 = get_theme_picture_id(arg_1, header_picture_override);
            goto LABEL_20;
        }
        value_5 = arg_1 == 0;
        value_6 = -609068393;
        theme_picture_id_2 = -557141567;
    }
    if (value_5)
        theme_picture_id_2 = value_6;
LABEL_20:
    if (!value_1)
        return (uint32)value_4;
    if (theme_picture_id) {
        if (AT(uint32, value_1, 8) == theme_picture_id)
            goto LABEL_27;
    LABEL_25:
        if (!theme_picture_id_2 || AT(uint32, value_1, 8) != theme_picture_id_2)
            return (uint32)value_4;
        goto LABEL_27;
    }
    if (header_picture_load_states[arg_1] != 2)
        goto LABEL_25;
LABEL_27:
    if (AT(uint32, picture_loader_shared, 4096) == 1398032464 && *(uint32 *)value_1 == 2 && AT(uint32, value_1, 12) &&
        AT(uint16, value_1, 16) && AT(uint16, value_1, 18) && AT(uint16, value_1, 16) <= 0x800u && AT(uint16, value_1, 18) <= 0x800u) {
        return 4 * AT(uint16, value_1, 16) * (uint32)AT(uint16, value_1, 18) <= (((arg_1 == 0) << 19) | 0x50000u);
    }
    return (uint32)value_4;
}

// Probably: checks whether the video header applies for the theme and slot.
int64 is_theme_video_wanted(uint32 arg_1) {
    int64 value_1, value_3;
    uint32 value_2;
    int selected_theme_id;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_3 = 0;
    value_2 = 0;
    if (header_picture_override)
        return value_2;
    selected_theme_id = header_picture_index ? header_picture_index - 1 : get_selected_theme_id();
    if (!(uint32)is_video_theme_index(selected_theme_id) || header_picture_load_states[arg_1])
        return value_2;
    if (header_picture_index)
        return 1;
    return has_enough_video_frames(arg_1, value_1, value_3);
}

// Checks that the current theme uses video and the video is ready for the slot.
int64 is_current_theme_video_ready(int64 arg_1) {
    int64 value_1, result, value_2;
    int selected_theme_id;

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    value_2 = 0;
    result = !is_menu_in_alternate_style &&
             (selected_theme_id = get_selected_theme_id(), (uint32)is_video_theme_index(selected_theme_id)) &&
             !header_picture_load_states[(uint32)arg_1] && has_enough_video_frames(arg_1, value_1, value_2);
    return result;
}

// Checks the shared memory counters to see the header video can be shown.
int64 has_enough_video_frames(int arg_1, int64 arg_2, int64 arg_3) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000888) && (*(uint64 *)0x9200000890)) {
        if (arg_1) {
            return 1;
        } else if ((*(uint64 *)0x920000088C)) {
            return 6 * (*(uint64 *)0x920000087C) >= (*(uint64 *)0x9200000868);
        }
    }
    return result;
}

// Validates the shared header video's size and format.
int64 is_shared_video_frame_valid(uint32 arg_1) {
    int64 result;
    int value_1, value_2, value_3;
    uint64 value_4;

    result = 0;
    if (picture_loader_shared) {
        value_1 = *(uint16 *)(picture_loader_shared + 2LL * arg_1 + 6160);
        value_2 = *(uint16 *)(picture_loader_shared + 2LL * arg_1 + 6164);
        if (AT(uint32, picture_loader_shared, 6144) == 1145656904 && AT(uint32, picture_loader_shared, 6148) >= 3u &&
            AT(uint32, picture_loader_shared, 6148) <= 8u) {
            if (*(uint32 *)(picture_loader_shared + 4LL * arg_1 + 6176)) {
                if ((uint16)value_1) {
                    if ((uint16)value_2) {
                        if ((value_1 & 1) == 0 && (value_2 & 1) == 0 &&
                            JOIN32(value_2, value_1) == *(uint32 *)(picture_loader_shared + 28LL * arg_1 + 4136)) {
                            value_3 = value_1 * value_2;
                            if (*(uint32 *)(picture_loader_shared + 4LL * arg_1 + 6168) >= (uint32)(3 * value_3) >> 1) {
                                value_4 = ((arg_1 == 0) << 19) | 0x50000u;
                                if (*(uint32 *)(picture_loader_shared + 4LL * arg_1 + 6168) *
                                        (uint64)AT(uint32, picture_loader_shared, 6148) <=
                                    value_4)
                                    return 4 * value_3 <= (uint32)value_4;
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Picks the frame to show from the elapsed time.
int64 select_video_frame(void) {
    int64 current_picture_loader_shared, value_2, result, value_4;
    uint32 frame, value_1, frame_2;
    int value_3;
    uint64 cpu_timestamp;

    current_picture_loader_shared = picture_loader_shared;
    frame = 0;
    value_1 = AT(uint32, picture_loader_shared, 72);
    value_2 = picture_loader_shared + 6144;
    value_3 = (value_1 >> 1) + 1;
    if ((value_1 & 1) != 0)
        frame = get_frame_from_ticks(long_2fe5d8, AT(uint64, picture_loader_shared, 64), AT(uint64, picture_loader_shared, 6152));
    result = find_newest_ready_buffer(value_2, value_3, frame);
    if ((value_1 & 1) != 0 && (int)result < 0) {
        value_4 = picture_loader_shared + 6144;
        cpu_timestamp = read_cpu_timestamp();
        frame_2 =
            get_frame_from_ticks(cpu_timestamp, AT(uint64, current_picture_loader_shared, 64), AT(uint64, picture_loader_shared, 6152));
        return find_newest_ready_buffer(value_4, value_3, frame_2);
    }
    return result;
}

// Returns the hue shift to apply to a header picture.
int64 get_header_hue_shift(int arg_1) {
    int64 result;

    result = 0;
    if (!is_menu_in_alternate_style && arg_1 != 609500599 && arg_1 != 1212336161)
        return (uint32)theme_accent_setting;
    return result;
}

// Converts a planar video frame into RGBA pixels with hue shift.
char convert_video_frame_to_rgba(uint32 arg_1, int select_video_frame_2, int64 arg_2, uint32 arg_3, int64 arg_4) {
    int64 value_1, value_2, value_3, value_6, value_7, value_9, value_10, value_11, value_12, value_13, value_14, value_17, value_27,
        value_28;
    int64 value_29, value_30, value_31, value_32, value_33, value_34, value_35, value_36, value_37;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int128 wide_29, wide_30, wide_31, wide_32, wide_33, wide_34, wide_35, wide_36, wide_37, wide_38, wide_39, wide_40, wide_41, wide_42;
    int128 wide_43, wide_44, wide_45, wide_46, wide_47, wide_48, wide_49, wide_50, wide_51, wide_52;
    uint64 value_4, value_15, value_16, value_38;
    uint32 value_5, value_26;
    bool value_8;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec256 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec256 vector_29, vector_30, vector_31, vector_32, vector_33, vector_35, vector_38, vector_39, vector_40, vector_41, vector_42,
        vector_43, vector_44, vector_45;
    Vec256 vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56,
        vector_57, vector_58, vector_59;
    Vec256 vector_60, vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_68, vector_69, vector_70,
        vector_71, vector_72, vector_73;
    Vec256 vector_74, vector_75, vector_76, vector_77, vector_78, vector_79, vector_80, vector_81, vector_82, vector_83, vector_84,
        vector_85, vector_86, vector_87;
    Vec256 vector_88, vector_89, vector_90, vector_91, vector_92, vector_93, vector_94, vector_96, vector_99, vector_100, vector_101,
        vector_102, vector_103, vector_104;
    Vec256 vector_105, vector_106, vector_107, vector_108, vector_109, vector_110, vector_111, vector_112, vector_113, vector_114,
        vector_115, vector_116, vector_117, vector_118;
    Vec256 vector_119, vector_120, vector_121, vector_122;
    Vec256 vector_34, vector_36, vector_37, vector_95, vector_97, vector_98, vector_123, vector_124, vector_125, vector_126, vector_127,
        vector_128, vector_129, vector_130;
    Vec256 vector_131, vector_132, vector_133, vector_134, vector_135, vector_136, vector_137, vector_138, vector_139;
    int value_18, value_19, value_20, value_21, value_22, value_23, value_24, value_25, value_39;
    uint64 *pointer_1;

    value_1 = arg_3;
    value_2 = arg_2 + 32;
    LOW32(wide_1) = arg_4;
    DWORD1(wide_1) = arg_4;
    DWORD2(wide_1) = arg_4;
    HIGH32(wide_1) = arg_4;
    LOW32(wide_2) = arg_4;
    DWORD1(wide_2) = arg_4;
    DWORD2(wide_2) = arg_4;
    HIGH32(wide_2) = arg_4;
    value_3 = (uint32)(*(uint32 *)(picture_loader_shared + 4LL * arg_1 + 6168) * select_video_frame_2);
    value_4 = *(uint16 *)(picture_loader_shared + 2LL * arg_1 + 6160);
    value_5 = *(uint16 *)(picture_loader_shared + 2LL * arg_1 + 6160);
    value_6 = value_3 + 868352;
    value_7 = value_3 + 0x4000;
    value_8 = arg_1 == 0;
    value_9 = *(uint16 *)(picture_loader_shared + 2LL * arg_1 + 6164);
    vector_139 = (Vec256)v256_pbroadcastw(*(Vec128 *)&menu_header_short_244924);
    vector_138 = (Vec256)v256_pbroadcastw(*(Vec128 *)&menu_header_short_244926);
    LOW32(wide_3) = 30081322;
    DWORD1(wide_3) = 30081322;
    DWORD2(wide_3) = 30081322;
    HIGH32(wide_3) = 30081322;
    LOW32(wide_4) = 30081322;
    DWORD1(wide_4) = 30081322;
    DWORD2(wide_4) = 30081322;
    HIGH32(wide_4) = 30081322;
    LOW32(wide_5) = 128;
    DWORD1(wide_5) = 128;
    DWORD2(wide_5) = 128;
    HIGH32(wide_5) = 128;
    LOW32(wide_6) = 128;
    DWORD1(wide_6) = 128;
    DWORD2(wide_6) = 128;
    HIGH32(wide_6) = 128;
    value_39 = arg_4;
    *(uint128 *)vector_131.m256_f32 = wide_1;
    *(uint128 *)&vector_131.m256_f32[4] = wide_2;
    value_28 = arg_2;
    value_36 = arg_3;
    if (!value_8)
        value_7 = value_6;
    LOW8(value_10) = (uint32)value_4 >= 0x10;
    value_11 = value_7 + picture_loader_shared;
    value_27 = value_5 >> 1;
    value_34 = value_7 + picture_loader_shared;
    value_37 = value_9;
    value_12 = (uint32)(value_4 * value_9);
    *(uint128 *)vector_137.m256_f32 = wide_3;
    *(uint128 *)&vector_137.m256_f32[4] = wide_4;
    *(uint128 *)vector_136.m256_f32 = wide_5;
    *(uint128 *)&vector_136.m256_f32[4] = wide_6;
    LOW32(wide_7) = -8912598;
    DWORD1(wide_7) = -8912598;
    DWORD2(wide_7) = -8912598;
    HIGH32(wide_7) = -8912598;
    LOW32(wide_8) = -8912598;
    DWORD1(wide_8) = -8912598;
    DWORD2(wide_8) = -8912598;
    HIGH32(wide_8) = -8912598;
    LOW32(wide_9) = -3604480;
    DWORD1(wide_9) = -3604480;
    DWORD2(wide_9) = -3604480;
    HIGH32(wide_9) = -3604480;
    LOW32(wide_10) = -3604480;
    DWORD1(wide_10) = -3604480;
    DWORD2(wide_10) = -3604480;
    HIGH32(wide_10) = -3604480;
    value_13 = value_7 + picture_loader_shared + value_12;
    value_32 = (uint32)value_27 * ((uint32)value_9 >> 1);
    value_14 = value_7 + value_12 + picture_loader_shared;
    value_15 = 0;
    value_33 = value_13;
    value_31 = value_13 + value_32;
    value_35 = value_14;
    value_26 = arg_4 - 1;
    *(uint128 *)vector_135.m256_f32 = wide_7;
    *(uint128 *)&vector_135.m256_f32[4] = wide_8;
    *(uint128 *)vector_134.m256_f32 = wide_9;
    *(uint128 *)&vector_134.m256_f32[4] = wide_10;
    LOW32(wide_7) = 35455274;
    DWORD1(wide_7) = 35455274;
    DWORD2(wide_7) = 35455274;
    HIGH32(wide_7) = 35455274;
    LOW32(wide_8) = 35455274;
    DWORD1(wide_8) = 35455274;
    DWORD2(wide_8) = 35455274;
    HIGH32(wide_8) = 35455274;
    *(uint128 *)vector_133.m256_f32 = wide_7;
    *(uint128 *)&vector_133.m256_f32[4] = wide_8;
    vector_132 = (Vec256)v256_pbroadcastw(*(Vec128 *)&menu_header_short_244928);
    while (value_15 != value_37) {
        value_16 = 0;
        value_38 = value_15;
        value_17 = value_27 * ((uint32)value_15 >> 1);
        pointer_1 = (uint64 *)(value_35 + value_27 * (value_15 >> 1));
        value_29 = value_17 + value_33;
        value_10 = arg_2 + value_1 * value_15;
        value_30 = value_31 + value_17;
        while (value_16 + 16 <= value_4) {
            vector_1 = (Vec256)vector_136;
            vector_2 = v256_paddw(v256_pmovzxbw(AT(Vec128, value_11, value_16)), (Vec256)vector_139);
            vector_3 = v256_paddw(v256_pmovzxbw(v_punpcklbw((Vec128) * (uint64 *)((char *)pointer_1 + value_32),
                                                            (Vec128) * (uint64 *)((char *)pointer_1 + value_32))),
                                  (Vec256)vector_138);
            vector_4 = v256_paddw(v256_pmovzxbw(v_punpcklbw((Vec128)*pointer_1, (Vec128)*pointer_1)), (Vec256)vector_138);
            vector_5 = v256_punpcklwd(vector_2, vector_3);
            vector_6 = v256_punpckhwd(vector_2, vector_3);
            vector_7 = v256_punpcklwd(vector_2, vector_4);
            vector_8 = v256_punpckhwd(vector_2, vector_4);
            vector_9 = v256_packssdw(v256_psrad(v256_paddd(v256_pmaddwd(vector_5, (Vec256)vector_137), vector_1), 8),
                                     v256_psrad(v256_paddd(v256_pmaddwd(vector_6, (Vec256)vector_137), vector_1), 8));
            vector_10 = v256_packuswb(v256_packssdw(v256_psrad(v256_paddd(v256_paddd(v256_pmaddwd(vector_5, (Vec256)vector_135),
                                                                                     v256_pmaddwd((Vec256)vector_134, vector_7)),
                                                                          vector_1),
                                                               8),
                                                    v256_psrad(v256_paddd(v256_paddd(v256_pmaddwd(vector_6, (Vec256)vector_135),
                                                                                     v256_pmaddwd((Vec256)vector_134, vector_8)),
                                                                          vector_1),
                                                               8)),
                                      (Vec256)vector_132);
            vector_11 = v256_pmaddwd(vector_7, (Vec256)vector_133);
            vector_7.m256i_i64[0] = 0xF070E060D050C04LL;
            vector_7.m256i_i64[1] = 0xF070E060D050C04LL;
            vector_7.m256i_i64[2] = 0xF070E060D050C04LL;
            vector_7.m256i_i64[3] = 0xF070E060D050C04LL;
            vector_12 = v256_packssdw(v256_psrad(v256_paddd(vector_11, vector_1), 8),
                                      v256_psrad(v256_paddd(v256_pmaddwd(vector_8, (Vec256)vector_133), vector_1), 8));
            vector_11.m256i_i64[0] = 0xB030A0209010800LL;
            vector_11.m256i_i64[1] = 0xB030A0209010800LL;
            vector_11.m256i_i64[2] = 0xB030A0209010800LL;
            vector_11.m256i_i64[3] = 0xB030A0209010800LL;
            vector_13 = v256_packuswb(vector_9, vector_12);
            vector_14 = v256_punpcklbw(v256_pshufb(vector_13, vector_11), v256_pshufb(vector_10, vector_11));
            vector_15 = v256_punpcklbw(v256_pshufb(vector_13, vector_7), v256_pshufb(vector_10, vector_7));
            vector_16 = v256_perm2i128(vector_14, vector_15, 49);
            *(uint128 *)vector_17.m256i_i8 = *(uint128 *)vector_14.m256i_i8;
            *(uint128 *)&vector_17.m256i_u64[2] = *(uint128 *)vector_15.m256i_i8;
            if (value_26 <= 0x166) {
                vector_127 = (Vec256)vector_16;
                *(uint128 *)vector_18.m256i_i8 = *(uint128 *)vector_14.m256i_i8 & JOIN128(0xFF000000FFLL, 0xFF000000FFLL);
                *(uint128 *)&vector_18.m256i_u64[2] = *(uint128 *)vector_15.m256i_i8 & JOIN128(0xFF000000FFLL, 0xFF000000FFLL);
                vector_19 = v256_pshufb(vector_17, (Vec256)block_244f40);
                vector_20 = v256_pshufb(vector_17, (Vec256)block_244de0);
                vector_21 = v256_pmaxud(v256_pmaxud(vector_18, vector_19), vector_20);
                vector_22 = v256_pminud(v256_pminud(vector_18, vector_19), vector_20);
                vector_23 = v256_psubd(vector_21, vector_22);
                vector_129 = (Vec256)vector_22;
                vector_24 = v256_paddd(vector_23, vector_23);
                vector_25 = v256_pslld(vector_23, 2);
                *(uint64 *)&wide_11 = vector_16.m256i_i64[0] & 0xFF000000FFLL;
                *((uint64 *)&wide_11 + 1) = vector_16.m256i_i64[1] & 0xFF000000FFLL;
                *(uint64 *)&wide_12 = vector_16.m256i_i64[2] & 0xFF000000FFLL;
                *((uint64 *)&wide_12 + 1) = vector_16.m256i_i64[3] & 0xFF000000FFLL;
                *(uint128 *)vector_26.m256i_i8 = wide_11;
                *(uint128 *)&vector_26.m256i_u64[2] = wide_12;
                vector_27 = v256_pshufb(vector_16, (Vec256)block_244de0);
                vector_28 = v256_pshufb(vector_16, (Vec256)block_244f40);
                vector_123 = v256_blendvps(v256_blendvps((Vec256)v256_paddd(v256_psubd(vector_18, vector_19), vector_25),
                                                         (Vec256)v256_paddd(v256_psubd(vector_20, vector_18), vector_24),
                                                         (Vec256)v256_pcmpeqd(vector_21, vector_19)),
                                           (Vec256)v256_psubd(vector_19, vector_20), (Vec256)v256_pcmpeqd(vector_21, vector_18));
                vector_29 = v256_pmaxud(v256_pmaxud(vector_26, vector_28), vector_27);
                vector_30 = v256_pminud(v256_pminud(vector_26, vector_28), vector_27);
                vector_31 = v256_psubd(vector_29, vector_30);
                vector_32 = v256_pslld(vector_31, 2);
                vector_33 = v256_paddd(vector_31, vector_31);
                vector_34 = (Vec256)v256_paddd(v256_psubd(vector_26, vector_28), vector_32);
                vector_125 = (Vec256)vector_32;
                vector_35 = vector_17;
                vector_36 = v256_blendvps(vector_34, (Vec256)v256_paddd(v256_psubd(vector_27, vector_26), vector_33),
                                          (Vec256)v256_pcmpeqd(vector_29, vector_28));
                vector_37 = (Vec256)v256_psubd(vector_28, vector_27);
                vector_27.m256i_i32[0] = 30;
                vector_27.m256i_i32[1] = 30;
                vector_27.m256i_i32[2] = 30;
                vector_27.m256i_i32[3] = 30;
                vector_27.m256i_i32[4] = 30;
                vector_27.m256i_i32[5] = 30;
                vector_27.m256i_i32[6] = 30;
                vector_27.m256i_i32[7] = 30;
                vector_28.m256i_i32[0] = 6;
                vector_28.m256i_i32[1] = 6;
                vector_28.m256i_i32[2] = 6;
                vector_28.m256i_i32[3] = 6;
                vector_28.m256i_i32[4] = 6;
                vector_28.m256i_i32[5] = 6;
                vector_28.m256i_i32[6] = 6;
                vector_28.m256i_i32[7] = 6;
                vector_38 = (Vec256)v256_blendvps(vector_36, vector_37, (Vec256)v256_pcmpeqd(vector_29, vector_26));
                vector_29.m256i_i32[0] = 34953;
                vector_29.m256i_i32[1] = 34953;
                vector_29.m256i_i32[2] = 34953;
                vector_29.m256i_i32[3] = 34953;
                vector_29.m256i_i32[4] = 34953;
                vector_29.m256i_i32[5] = 34953;
                vector_29.m256i_i32[6] = 34953;
                vector_29.m256i_i32[7] = 34953;
                vector_39 = v256_pmaddwd(vector_28, vector_23);
                vector_40 = v256_paddd(
                    v256_psrld(v256_pmulld(v256_psrld(v256_paddd(v256_pmulld(vector_23, (Vec256)vector_131), vector_27), 2), vector_29),
                               19),
                    (Vec256)vector_123);
                vector_41 = v256_psrad(vector_40, 31);
                *(uint64 *)&wide_13 = vector_41.m256i_i64[0] & vector_39.m256i_i64[0];
                *((uint64 *)&wide_13 + 1) = vector_41.m256i_i64[1] & vector_39.m256i_i64[1];
                *(uint64 *)&wide_14 = vector_41.m256i_i64[2] & vector_39.m256i_i64[2];
                *((uint64 *)&wide_14 + 1) = vector_41.m256i_i64[3] & vector_39.m256i_i64[3];
                *(uint128 *)vector_41.m256i_i8 = wide_13;
                *(uint128 *)&vector_41.m256i_u64[2] = wide_14;
                vector_42 = v256_paddd(vector_41, vector_40);
                vector_43 = v256_psubd(vector_42, v256_pandn(v256_pcmpgtd(vector_39, vector_42), vector_39));
                vector_39.m256i_i32[0] = 65533;
                vector_39.m256i_i32[1] = 65533;
                vector_39.m256i_i32[2] = 65533;
                vector_39.m256i_i32[3] = 65533;
                vector_39.m256i_i32[4] = 65533;
                vector_39.m256i_i32[5] = 65533;
                vector_39.m256i_i32[6] = 65533;
                vector_39.m256i_i32[7] = 65533;
                vector_44 = v256_psubd(vector_24, v256_pabsd(v256_psubd(vector_43, vector_25)));
                vector_45 = v256_paddd(v256_pmaddwd(vector_39, vector_23), vector_43);
                vector_46 = v256_psubd(vector_24, v256_pabsd(v256_psubd(vector_43, vector_24)));
                vector_47 = v256_pabsd(vector_45);
                *(uint128 *)vector_45.m256i_i8 = 0u;
                vector_45.m256i_i64[2] = 0;
                vector_45.m256i_i64[3] = 0;
                vector_48 = v256_paddd(v256_pminsd(v256_pmaxsd(vector_44, vector_45), vector_23), (Vec256)vector_129);
                vector_49 = v256_paddd(v256_pminsd(v256_pmaxsd(vector_46, vector_45), vector_23), (Vec256)vector_129);
                vector_50 =
                    v256_paddd(v256_pminsd(v256_pmaxsd(v256_psubd(vector_47, vector_23), vector_45), vector_23), (Vec256)vector_129);
                vector_47.m256i_i32[0] = -16777216;
                vector_47.m256i_i32[1] = -16777216;
                vector_47.m256i_i32[2] = -16777216;
                vector_47.m256i_i32[3] = -16777216;
                vector_47.m256i_i32[4] = -16777216;
                vector_47.m256i_i32[5] = -16777216;
                vector_47.m256i_i32[6] = -16777216;
                vector_47.m256i_i32[7] = -16777216;
                vector_51 = v256_pslld(vector_48, 16);
                *(uint64 *)&wide_17 = vector_35.m256i_i64[0] & vector_47.m256i_i64[0];
                *((uint64 *)&wide_17 + 1) = vector_35.m256i_i64[1] & vector_47.m256i_i64[1];
                *(uint64 *)&wide_18 = vector_35.m256i_i64[2] & vector_47.m256i_i64[2];
                *((uint64 *)&wide_18 + 1) = vector_35.m256i_i64[3] & vector_47.m256i_i64[3];
                wide_15 = wide_17;
                wide_16 = wide_18;
                *(uint64 *)&wide_19 = vector_47.m256i_i64[0] & *(uint64 *)vector_127.m256_f32;
                *((uint64 *)&wide_19 + 1) = vector_47.m256i_i64[1] & *(uint64 *)&vector_127.m256_f32[2];
                *(uint64 *)&wide_20 = vector_47.m256i_i64[2] & *(uint64 *)&vector_127.m256_f32[4];
                *((uint64 *)&wide_20 + 1) = vector_47.m256i_i64[3] & *(uint64 *)&vector_127.m256_f32[6];
                *(uint128 *)vector_35.m256i_i8 = wide_19;
                *(uint128 *)&vector_35.m256i_u64[2] = wide_20;
                *(uint64 *)&wide_21 = wide_17 | vector_50.m256i_i64[0];
                *((uint64 *)&wide_21 + 1) = *((uint64 *)&wide_15 + 1) | vector_50.m256i_i64[1];
                *(uint64 *)&wide_22 = wide_18 | vector_50.m256i_i64[2];
                *((uint64 *)&wide_22 + 1) = *((uint64 *)&wide_16 + 1) | vector_50.m256i_i64[3];
                *(uint128 *)vector_50.m256i_i8 = wide_21;
                *(uint128 *)&vector_50.m256i_u64[2] = wide_22;
                vector_52 = v256_pslld(vector_49, 8);
                *(uint64 *)&wide_23 = vector_52.m256i_i64[0] | vector_51.m256i_i64[0];
                *((uint64 *)&wide_23 + 1) = vector_52.m256i_i64[1] | vector_51.m256i_i64[1];
                *(uint64 *)&wide_24 = vector_52.m256i_i64[2] | vector_51.m256i_i64[2];
                *((uint64 *)&wide_24 + 1) = vector_52.m256i_i64[3] | vector_51.m256i_i64[3];
                *(uint128 *)vector_51.m256i_i8 = wide_23;
                *(uint128 *)&vector_51.m256i_u64[2] = wide_24;
                *(uint128 *)vector_17.m256i_i8 = JOIN128(vector_50.m256i_u64[1], wide_21) | JOIN128(vector_51.m256i_u64[1], wide_23);
                *(uint128 *)&vector_17.m256i_u64[2] = JOIN128(vector_50.m256i_u64[3], wide_22) | JOIN128(vector_51.m256i_u64[3], wide_24);
                vector_53 = v256_pmaddwd(vector_28, vector_31);
                vector_54 = v256_paddd(
                    vector_38,
                    v256_psrld(v256_pmulld(v256_psrld(v256_paddd(vector_27, v256_pmulld(vector_31, (Vec256)vector_131)), 2), vector_29),
                               19));
                vector_55 = v256_psrad(vector_54, 31);
                *(uint64 *)&wide_25 = vector_55.m256i_i64[0] & vector_53.m256i_i64[0];
                *((uint64 *)&wide_25 + 1) = vector_55.m256i_i64[1] & vector_53.m256i_i64[1];
                *(uint64 *)&wide_26 = vector_55.m256i_i64[2] & vector_53.m256i_i64[2];
                *((uint64 *)&wide_26 + 1) = vector_55.m256i_i64[3] & vector_53.m256i_i64[3];
                *(uint128 *)vector_55.m256i_i8 = wide_25;
                *(uint128 *)&vector_55.m256i_u64[2] = wide_26;
                vector_56 = v256_paddd(vector_55, vector_54);
                vector_57 = v256_psubd(vector_56, v256_pandn(v256_pcmpgtd(vector_53, vector_56), vector_53));
                vector_58 = v256_psubd(vector_57, (Vec256)vector_125);
                vector_59 = v256_paddd(
                    vector_30,
                    v256_pminsd(v256_pmaxsd(v256_psubd(v256_pabsd(v256_paddd(vector_57, v256_pmaddwd(vector_39, vector_31))), vector_31),
                                            vector_45),
                                vector_31));
                vector_60 = v256_pslld(
                    v256_paddd(vector_30,
                               v256_pminsd(v256_pmaxsd(v256_psubd(vector_33, v256_pabsd(v256_psubd(vector_57, vector_33))), vector_45),
                                           vector_31)),
                    8);
                *(uint64 *)&wide_27 = vector_47.m256i_i64[0] & *(uint64 *)vector_127.m256_f32 | vector_59.m256i_i64[0];
                *((uint64 *)&wide_27 + 1) = vector_35.m256i_i64[1] | vector_59.m256i_i64[1];
                *(uint64 *)&wide_28 = vector_47.m256i_i64[2] & *(uint64 *)&vector_127.m256_f32[4] | vector_59.m256i_i64[2];
                *((uint64 *)&wide_28 + 1) = vector_35.m256i_i64[3] | vector_59.m256i_i64[3];
                *(uint128 *)vector_35.m256i_i8 = wide_27;
                *(uint128 *)&vector_35.m256i_u64[2] = wide_28;
                vector_61 = v256_pslld(
                    v256_paddd(vector_30, v256_pminsd(v256_pmaxsd(v256_psubd(vector_33, v256_pabsd(vector_58)), vector_45), vector_31)),
                    16);
                *(uint64 *)&wide_29 = vector_60.m256i_i64[0] | vector_61.m256i_i64[0];
                *((uint64 *)&wide_29 + 1) = vector_60.m256i_i64[1] | vector_61.m256i_i64[1];
                *(uint64 *)&wide_30 = vector_60.m256i_i64[2] | vector_61.m256i_i64[2];
                *((uint64 *)&wide_30 + 1) = vector_60.m256i_i64[3] | vector_61.m256i_i64[3];
                *(uint128 *)vector_60.m256i_i8 = wide_29;
                *(uint128 *)&vector_60.m256i_u64[2] = wide_30;
                *(uint64 *)&wide_31 = wide_27 | wide_29;
                *((uint64 *)&wide_31 + 1) = vector_35.m256i_i64[1] | vector_60.m256i_i64[1];
                *(uint128 *)vector_16.m256i_i8 = wide_31;
                *(uint128 *)&vector_16.m256i_u64[2] = JOIN128(vector_35.m256i_u64[3], wide_28) | JOIN128(vector_60.m256i_u64[3], wide_30);
            }
            *(Vec256 *)(value_2 + 4 * value_16 - 32) = vector_17;
            *(Vec256 *)(value_2 + 4 * value_16) = vector_16;
            ++pointer_1;
            value_16 += 16LL;
        }
        if ((uint32)value_4 >= 0x10 && (value_4 & 1) == 0 && (uint32)value_4 > (uint32)value_16) {
            vector_62 = (Vec256)vector_136;
            vector_63 = v256_paddw(v256_pmovzxbw(*(Vec128 *)(value_34 + value_4 * value_15 + value_4 - 16)), (Vec256)vector_139);
            vector_64 = v256_paddw(
                v256_pmovzxbw(v_punpcklbw((Vec128) * (uint64 *)(value_30 + value_27 - 8), (Vec128) * (uint64 *)(value_30 + value_27 - 8))),
                (Vec256)vector_138);
            vector_65 = v256_paddw(
                v256_pmovzxbw(v_punpcklbw((Vec128) * (uint64 *)(value_29 + value_27 - 8), (Vec128) * (uint64 *)(value_29 + value_27 - 8))),
                (Vec256)vector_138);
            vector_66 = v256_punpcklwd(vector_63, vector_64);
            vector_67 = v256_punpckhwd(vector_63, vector_64);
            vector_68 = v256_punpcklwd(vector_63, vector_65);
            vector_69 = v256_punpckhwd(vector_63, vector_65);
            vector_70 = v256_packssdw(v256_psrad(v256_paddd(v256_pmaddwd(vector_66, (Vec256)vector_137), vector_62), 8),
                                      v256_psrad(v256_paddd(v256_pmaddwd(vector_67, (Vec256)vector_137), vector_62), 8));
            vector_71 = v256_packuswb(v256_packssdw(v256_psrad(v256_paddd(v256_paddd(v256_pmaddwd(vector_66, (Vec256)vector_135),
                                                                                     v256_pmaddwd((Vec256)vector_134, vector_68)),
                                                                          vector_62),
                                                               8),
                                                    v256_psrad(v256_paddd(v256_paddd(v256_pmaddwd(vector_67, (Vec256)vector_135),
                                                                                     v256_pmaddwd((Vec256)vector_134, vector_69)),
                                                                          vector_62),
                                                               8)),
                                      (Vec256)vector_132);
            vector_72 = v256_pmaddwd(vector_68, (Vec256)vector_133);
            vector_68.m256i_i64[0] = 0xF070E060D050C04LL;
            vector_68.m256i_i64[1] = 0xF070E060D050C04LL;
            vector_68.m256i_i64[2] = 0xF070E060D050C04LL;
            vector_68.m256i_i64[3] = 0xF070E060D050C04LL;
            vector_73 = v256_packssdw(v256_psrad(v256_paddd(vector_72, vector_62), 8),
                                      v256_psrad(v256_paddd(v256_pmaddwd(vector_69, (Vec256)vector_133), vector_62), 8));
            vector_72.m256i_i64[0] = 0xB030A0209010800LL;
            vector_72.m256i_i64[1] = 0xB030A0209010800LL;
            vector_72.m256i_i64[2] = 0xB030A0209010800LL;
            vector_72.m256i_i64[3] = 0xB030A0209010800LL;
            vector_74 = v256_packuswb(vector_70, vector_73);
            vector_75 = v256_punpcklbw(v256_pshufb(vector_74, vector_72), v256_pshufb(vector_71, vector_72));
            vector_76 = v256_punpcklbw(v256_pshufb(vector_74, vector_68), v256_pshufb(vector_71, vector_68));
            vector_77 = v256_perm2i128(vector_75, vector_76, 49);
            *(uint128 *)vector_78.m256i_i8 = *(uint128 *)vector_75.m256i_i8;
            *(uint128 *)&vector_78.m256i_u64[2] = *(uint128 *)vector_76.m256i_i8;
            if (value_26 <= 0x166) {
                vector_128 = (Vec256)vector_77;
                *(uint128 *)vector_79.m256i_i8 = *(uint128 *)vector_75.m256i_i8 & JOIN128(0xFF000000FFLL, 0xFF000000FFLL);
                *(uint128 *)&vector_79.m256i_u64[2] = *(uint128 *)vector_76.m256i_i8 & JOIN128(0xFF000000FFLL, 0xFF000000FFLL);
                vector_80 = v256_pshufb(vector_78, (Vec256)block_244f40);
                vector_81 = v256_pshufb(vector_78, (Vec256)block_244de0);
                vector_82 = v256_pmaxud(v256_pmaxud(vector_79, vector_80), vector_81);
                vector_83 = v256_pminud(v256_pminud(vector_79, vector_80), vector_81);
                vector_84 = v256_psubd(vector_82, vector_83);
                vector_130 = (Vec256)vector_83;
                vector_85 = v256_paddd(vector_84, vector_84);
                vector_86 = v256_pslld(vector_84, 2);
                *(uint64 *)&wide_32 = vector_77.m256i_i64[0] & 0xFF000000FFLL;
                *((uint64 *)&wide_32 + 1) = vector_77.m256i_i64[1] & 0xFF000000FFLL;
                *(uint64 *)&wide_33 = vector_77.m256i_i64[2] & 0xFF000000FFLL;
                *((uint64 *)&wide_33 + 1) = vector_77.m256i_i64[3] & 0xFF000000FFLL;
                *(uint128 *)vector_87.m256i_i8 = wide_32;
                *(uint128 *)&vector_87.m256i_u64[2] = wide_33;
                vector_88 = v256_pshufb(vector_77, (Vec256)block_244de0);
                vector_89 = v256_pshufb(vector_77, (Vec256)block_244f40);
                vector_124 = v256_blendvps(v256_blendvps((Vec256)v256_paddd(v256_psubd(vector_79, vector_80), vector_86),
                                                         (Vec256)v256_paddd(v256_psubd(vector_81, vector_79), vector_85),
                                                         (Vec256)v256_pcmpeqd(vector_82, vector_80)),
                                           (Vec256)v256_psubd(vector_80, vector_81), (Vec256)v256_pcmpeqd(vector_82, vector_79));
                vector_90 = v256_pmaxud(v256_pmaxud(vector_87, vector_89), vector_88);
                vector_91 = v256_pminud(v256_pminud(vector_87, vector_89), vector_88);
                vector_92 = v256_psubd(vector_90, vector_91);
                vector_93 = v256_pslld(vector_92, 2);
                vector_94 = v256_paddd(vector_92, vector_92);
                vector_95 = (Vec256)v256_paddd(v256_psubd(vector_87, vector_89), vector_93);
                vector_126 = (Vec256)vector_93;
                vector_96 = vector_78;
                vector_97 = v256_blendvps(vector_95, (Vec256)v256_paddd(v256_psubd(vector_88, vector_87), vector_94),
                                          (Vec256)v256_pcmpeqd(vector_90, vector_89));
                vector_98 = (Vec256)v256_psubd(vector_89, vector_88);
                vector_88.m256i_i32[0] = 30;
                vector_88.m256i_i32[1] = 30;
                vector_88.m256i_i32[2] = 30;
                vector_88.m256i_i32[3] = 30;
                vector_88.m256i_i32[4] = 30;
                vector_88.m256i_i32[5] = 30;
                vector_88.m256i_i32[6] = 30;
                vector_88.m256i_i32[7] = 30;
                vector_89.m256i_i32[0] = 6;
                vector_89.m256i_i32[1] = 6;
                vector_89.m256i_i32[2] = 6;
                vector_89.m256i_i32[3] = 6;
                vector_89.m256i_i32[4] = 6;
                vector_89.m256i_i32[5] = 6;
                vector_89.m256i_i32[6] = 6;
                vector_89.m256i_i32[7] = 6;
                vector_99 = (Vec256)v256_blendvps(vector_97, vector_98, (Vec256)v256_pcmpeqd(vector_90, vector_87));
                vector_90.m256i_i32[0] = 34953;
                vector_90.m256i_i32[1] = 34953;
                vector_90.m256i_i32[2] = 34953;
                vector_90.m256i_i32[3] = 34953;
                vector_90.m256i_i32[4] = 34953;
                vector_90.m256i_i32[5] = 34953;
                vector_90.m256i_i32[6] = 34953;
                vector_90.m256i_i32[7] = 34953;
                vector_100 = v256_pmaddwd(vector_89, vector_84);
                vector_101 = v256_paddd(
                    v256_psrld(v256_pmulld(v256_psrld(v256_paddd(v256_pmulld(vector_84, (Vec256)vector_131), vector_88), 2), vector_90),
                               19),
                    (Vec256)vector_124);
                vector_102 = v256_psrad(vector_101, 31);
                *(uint64 *)&wide_34 = vector_102.m256i_i64[0] & vector_100.m256i_i64[0];
                *((uint64 *)&wide_34 + 1) = vector_102.m256i_i64[1] & vector_100.m256i_i64[1];
                *(uint64 *)&wide_35 = vector_102.m256i_i64[2] & vector_100.m256i_i64[2];
                *((uint64 *)&wide_35 + 1) = vector_102.m256i_i64[3] & vector_100.m256i_i64[3];
                *(uint128 *)vector_102.m256i_i8 = wide_34;
                *(uint128 *)&vector_102.m256i_u64[2] = wide_35;
                vector_103 = v256_paddd(vector_102, vector_101);
                vector_104 = v256_psubd(vector_103, v256_pandn(v256_pcmpgtd(vector_100, vector_103), vector_100));
                vector_100.m256i_i32[0] = 65533;
                vector_100.m256i_i32[1] = 65533;
                vector_100.m256i_i32[2] = 65533;
                vector_100.m256i_i32[3] = 65533;
                vector_100.m256i_i32[4] = 65533;
                vector_100.m256i_i32[5] = 65533;
                vector_100.m256i_i32[6] = 65533;
                vector_100.m256i_i32[7] = 65533;
                vector_105 = v256_psubd(vector_85, v256_pabsd(v256_psubd(vector_104, vector_86)));
                vector_106 = v256_paddd(v256_pmaddwd(vector_100, vector_84), vector_104);
                vector_107 = v256_psubd(vector_85, v256_pabsd(v256_psubd(vector_104, vector_85)));
                vector_108 = v256_pabsd(vector_106);
                *(uint128 *)vector_106.m256i_i8 = 0u;
                vector_106.m256i_i64[2] = 0;
                vector_106.m256i_i64[3] = 0;
                vector_109 = v256_paddd(v256_pminsd(v256_pmaxsd(vector_105, vector_106), vector_84), (Vec256)vector_130);
                vector_110 = v256_paddd(v256_pminsd(v256_pmaxsd(vector_107, vector_106), vector_84), (Vec256)vector_130);
                vector_111 =
                    v256_paddd(v256_pminsd(v256_pmaxsd(v256_psubd(vector_108, vector_84), vector_106), vector_84), (Vec256)vector_130);
                vector_108.m256i_i32[0] = -16777216;
                vector_108.m256i_i32[1] = -16777216;
                vector_108.m256i_i32[2] = -16777216;
                vector_108.m256i_i32[3] = -16777216;
                vector_108.m256i_i32[4] = -16777216;
                vector_108.m256i_i32[5] = -16777216;
                vector_108.m256i_i32[6] = -16777216;
                vector_108.m256i_i32[7] = -16777216;
                vector_112 = v256_pslld(vector_109, 16);
                *(uint64 *)&wide_38 = vector_96.m256i_i64[0] & vector_108.m256i_i64[0];
                *((uint64 *)&wide_38 + 1) = vector_96.m256i_i64[1] & vector_108.m256i_i64[1];
                *(uint64 *)&wide_39 = vector_96.m256i_i64[2] & vector_108.m256i_i64[2];
                *((uint64 *)&wide_39 + 1) = vector_96.m256i_i64[3] & vector_108.m256i_i64[3];
                wide_36 = wide_38;
                wide_37 = wide_39;
                *(uint64 *)&wide_40 = vector_108.m256i_i64[0] & *(uint64 *)vector_128.m256_f32;
                *((uint64 *)&wide_40 + 1) = vector_108.m256i_i64[1] & *(uint64 *)&vector_128.m256_f32[2];
                *(uint64 *)&wide_41 = vector_108.m256i_i64[2] & *(uint64 *)&vector_128.m256_f32[4];
                *((uint64 *)&wide_41 + 1) = vector_108.m256i_i64[3] & *(uint64 *)&vector_128.m256_f32[6];
                *(uint128 *)vector_96.m256i_i8 = wide_40;
                *(uint128 *)&vector_96.m256i_u64[2] = wide_41;
                *(uint64 *)&wide_42 = wide_38 | vector_111.m256i_i64[0];
                *((uint64 *)&wide_42 + 1) = *((uint64 *)&wide_36 + 1) | vector_111.m256i_i64[1];
                *(uint64 *)&wide_43 = wide_39 | vector_111.m256i_i64[2];
                *((uint64 *)&wide_43 + 1) = *((uint64 *)&wide_37 + 1) | vector_111.m256i_i64[3];
                *(uint128 *)vector_111.m256i_i8 = wide_42;
                *(uint128 *)&vector_111.m256i_u64[2] = wide_43;
                vector_113 = v256_pslld(vector_110, 8);
                *(uint64 *)&wide_44 = vector_113.m256i_i64[0] | vector_112.m256i_i64[0];
                *((uint64 *)&wide_44 + 1) = vector_113.m256i_i64[1] | vector_112.m256i_i64[1];
                *(uint64 *)&wide_45 = vector_113.m256i_i64[2] | vector_112.m256i_i64[2];
                *((uint64 *)&wide_45 + 1) = vector_113.m256i_i64[3] | vector_112.m256i_i64[3];
                *(uint128 *)vector_112.m256i_i8 = wide_44;
                *(uint128 *)&vector_112.m256i_u64[2] = wide_45;
                *(uint128 *)vector_78.m256i_i8 = JOIN128(vector_111.m256i_u64[1], wide_42) | JOIN128(vector_112.m256i_u64[1], wide_44);
                *(uint128 *)&vector_78.m256i_u64[2] = JOIN128(vector_111.m256i_u64[3], wide_43) | JOIN128(vector_112.m256i_u64[3], wide_45);
                vector_114 = v256_pmaddwd(vector_89, vector_92);
                vector_115 = v256_paddd(
                    vector_99,
                    v256_psrld(v256_pmulld(v256_psrld(v256_paddd(vector_88, v256_pmulld(vector_92, (Vec256)vector_131)), 2), vector_90),
                               19));
                vector_116 = v256_psrad(vector_115, 31);
                *(uint64 *)&wide_46 = vector_116.m256i_i64[0] & vector_114.m256i_i64[0];
                *((uint64 *)&wide_46 + 1) = vector_116.m256i_i64[1] & vector_114.m256i_i64[1];
                *(uint64 *)&wide_47 = vector_116.m256i_i64[2] & vector_114.m256i_i64[2];
                *((uint64 *)&wide_47 + 1) = vector_116.m256i_i64[3] & vector_114.m256i_i64[3];
                *(uint128 *)vector_116.m256i_i8 = wide_46;
                *(uint128 *)&vector_116.m256i_u64[2] = wide_47;
                vector_117 = v256_paddd(vector_116, vector_115);
                vector_118 = v256_psubd(vector_117, v256_pandn(v256_pcmpgtd(vector_114, vector_117), vector_114));
                vector_119 = v256_psubd(vector_118, (Vec256)vector_126);
                vector_120 = v256_paddd(
                    vector_91,
                    v256_pminsd(v256_pmaxsd(v256_psubd(v256_pabsd(v256_paddd(vector_118, v256_pmaddwd(vector_100, vector_92))), vector_92),
                                            vector_106),
                                vector_92));
                vector_121 = v256_pslld(
                    v256_paddd(vector_91,
                               v256_pminsd(v256_pmaxsd(v256_psubd(vector_94, v256_pabsd(v256_psubd(vector_118, vector_94))), vector_106),
                                           vector_92)),
                    8);
                *(uint64 *)&wide_48 = vector_108.m256i_i64[0] & *(uint64 *)vector_128.m256_f32 | vector_120.m256i_i64[0];
                *((uint64 *)&wide_48 + 1) = vector_96.m256i_i64[1] | vector_120.m256i_i64[1];
                *(uint64 *)&wide_49 = vector_108.m256i_i64[2] & *(uint64 *)&vector_128.m256_f32[4] | vector_120.m256i_i64[2];
                *((uint64 *)&wide_49 + 1) = vector_96.m256i_i64[3] | vector_120.m256i_i64[3];
                *(uint128 *)vector_96.m256i_i8 = wide_48;
                *(uint128 *)&vector_96.m256i_u64[2] = wide_49;
                vector_122 = v256_pslld(
                    v256_paddd(vector_91, v256_pminsd(v256_pmaxsd(v256_psubd(vector_94, v256_pabsd(vector_119)), vector_106), vector_92)),
                    16);
                *(uint64 *)&wide_50 = vector_121.m256i_i64[0] | vector_122.m256i_i64[0];
                *((uint64 *)&wide_50 + 1) = vector_121.m256i_i64[1] | vector_122.m256i_i64[1];
                *(uint64 *)&wide_51 = vector_121.m256i_i64[2] | vector_122.m256i_i64[2];
                *((uint64 *)&wide_51 + 1) = vector_121.m256i_i64[3] | vector_122.m256i_i64[3];
                *(uint128 *)vector_121.m256i_i8 = wide_50;
                *(uint128 *)&vector_121.m256i_u64[2] = wide_51;
                *(uint64 *)&wide_52 = wide_48 | wide_50;
                *((uint64 *)&wide_52 + 1) = vector_96.m256i_i64[1] | vector_121.m256i_i64[1];
                *(uint128 *)vector_77.m256i_i8 = wide_52;
                *(uint128 *)&vector_77.m256i_u64[2] = JOIN128(vector_96.m256i_u64[3], wide_49) | JOIN128(vector_121.m256i_u64[3], wide_51);
            }
            value_16 = value_4;
            *(Vec256 *)(value_10 + 4 * value_4 - 64) = vector_78;
            *(Vec256 *)(value_10 + 4 * value_4 - 32) = vector_77;
        }
        while (value_16 < value_4) {
            value_18 = 298 * AT(uint8, value_11, value_16);
            value_19 = *(uint8 *)(value_30 + (value_16 >> 1)) - 128;
            value_20 = *(uint8 *)(value_29 + (value_16 >> 1)) - 128;
            value_21 = ((459 * value_19 + value_18 - 4640) >> 8) & ~((459 * value_19 + value_18 - 4640) >> 31);
            if (value_21 >= 255)
                value_21 = 255;
            value_22 = -55 * value_20 + value_18 - 4640 - 136 * value_19;
            value_23 = (value_22 >> 8) & ~(value_22 >> 31);
            if (value_23 >= 255)
                value_23 = 255;
            value_24 = value_21 | (value_23 << 8);
            value_25 = ((541 * value_20 + value_18 - 4640) >> 8) & ~((541 * value_20 + value_18 - 4640) >> 31);
            if (value_25 >= 255)
                value_25 = 255;
            LOW32(value_10) = shift_pixel_hue((value_25 << 16) + value_24 - 0x1000000, value_39);
            *(uint32 *)(value_28 + 4 * value_16++) = value_10;
        }
        value_1 = value_36;
        value_11 += value_4;
        value_28 += value_36;
        value_15 = value_38 + 1;
        value_2 += value_36;
    }
    return value_10;
}

// Scales the header or footer picture into its texture.
int64 render_header_picture(uint32 arg_1, int64 arg_2, int64 arg_3, uint32 arg_4, uint32 arg_5, int arg_6) {
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    int128 wide_15, wide_16, wide_17, wide_18, wide_19, wide_20, wide_21, wide_22, wide_23, wide_24, wide_25, wide_26, wide_27, wide_28;
    int64 value_1, current_picture_loader_shared, value_3, value_4, value_6, result, value_12, value_19, value_21, value_23, i, value_30,
        value_32, value_33;
    int64 value_35, value_36, value_37, value_39, value_40, value_41, value_42, value_43, value_44;
    int theme, value_2, value_5, value_9, value_10, value_11, clamp_to_index_2, value_14, value_17, clamp_to_index_3, clamp_to_index_4,
        value_24, value_26, value_28;
    int value_29, value_31, value_38, value_45;
    Vec128 vector_1;
    double amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_10, amount_11, amount_12, amount_13,
        amount_14;
    int value_7, value_15;
    uint8 value_8;
    uint32 value_13, value_16, value_18, value_20, value_22, value_34;
    float amount_9;
    uint64 value_25, j;
    int64 value_27;
    Vec256 vector_2, vector_3, vector_4, vector_9, vector_10, vector_13, vector_14, vector_15, vector_16, vector_17, vector_18, vector_19,
        vector_28, vector_29;
    Vec256 vector_30, vector_31;
    Vec256 vector_5, vector_6, vector_7, vector_8, vector_11, vector_12, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27;
    uint8 *pointer_1;
    char *text_1;
    uint8 *pointer_2;
    Vec256 buffer_1[10];

    value_1 = 868352;
    current_picture_loader_shared = picture_loader_shared;
    if (!arg_1)
        value_1 = 0x4000;
    if ((uint32)is_theme_picture_override_on())
        theme = find_theme_of_picture(arg_1, arg_6);
    else
        theme = 0;
    if (header_picture_index < 2)
        value_2 = (*(uint64 *)0x9200000868);
    else
        value_2 = data_2c0380[18 * header_picture_index - 35];
    value_3 = current_picture_loader_shared + value_1;
    value_35 = current_picture_loader_shared + value_1;
    if (theme) {
        value_4 = 0;
        vector_1.m128_u64[1] = *((uint64 *)&wide_1 + 1);
        pointer_1 = (uint8 *)&menu_header_data_2c0310 + 10 * theme + 5 * arg_1 - 10;
        *(double *)vector_1.m128_u64 = (double)(int)(420 * arg_4) / (double)value_2 + 0.5;
        value_5 = (int)*(double *)vector_1.m128_u64;
        amount_1 = 100.0 / (double)*pointer_1;
        amount_2 = (double)(int)(arg_4 * pointer_1[1]) / 1000.0;
        *(uint64 *)&amount_3 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)));
        value_6 = value_3;
        value_41 = (uint16)arg_4 / 5u;
        amount_10 = amount_1;
        amount_13 = amount_2;
        value_38 = value_5;
        pointer_2 = pointer_1;
        value_28 = 2 * (8 * value_5 / 100) + 2;
        value_34 = 2 * value_41;
        value_37 = value_5;
        value_7 = value_5 + 2;
        if ((int)arg_4 < value_5 + 2)
            value_7 = arg_4;
        amount_4 = fabs(amount_1 * (amount_3 * 0.5) + amount_2 - (double)(int)arg_4 * 0.5);
        value_44 = value_7 & (uint32) ~(value_7 >> 31);
        result = arg_5;
        amount_11 = (double)(int)arg_5;
        amount_12 = (double)(int)arg_4 - amount_2;
        amount_14 = amount_1 * 0.25;
        while (value_4 != arg_5) {
            value_8 = pointer_1[2];
            if (value_8)
                amount_5 = ((double)(int)value_4 + 0.5) * amount_10;
            else
                amount_5 = amount_11 - ((double)(int)(arg_5 - value_4) + -0.5) * amount_10;
            amount_6 = amount_5;
            if (value_8)
                amount_6 = amount_11 - amount_5;
            value_9 = pointer_1[3];
            value_10 = 0;
            amount_7 = amount_6 * 100.0 / amount_11;
            if ((double)value_9 < amount_7) {
                value_11 = pointer_1[4];
                value_10 = 256;
                if (amount_7 < (double)value_11)
                    value_10 = (int)((amount_7 - (double)value_9) * 256.0 / (double)(value_11 - value_9));
            }
            value_31 = value_10;
            value_36 = value_4;
            value_30 = arg_2 + arg_3 * value_4;
            value_42 = value_3 + 8 * value_41 + 4 * arg_4 * value_4;
            value_40 = value_6 + 4 * arg_4 * (int64)(int)clamp_to_index(arg_5, amount_5 - amount_14);
            clamp_to_index_2 = clamp_to_index(arg_5, amount_5 + amount_14);
            value_12 = 0;
            result = value_6 + 4 * arg_4 * (int64)clamp_to_index_2;
            value_39 = result;
            while (value_12 != value_44) {
                value_13 = (uint32)value_12 % value_34;
                value_14 = value_5 - 2 * value_12;
                if (value_14 < 0)
                    value_14 = 2 * value_12 - value_5;
                value_15 = value_34 + ~value_13;
                if (value_13 < (uint32)value_41)
                    value_15 = (uint32)value_12 % value_34;
                value_16 = *(uint32 *)(value_42 + 4LL * value_15);
                value_17 = value_31;
                if (amount_4 >= 2.0) {
                    value_17 = value_31;
                    if (value_14 < value_28)
                        value_17 = value_31 * value_14 / value_28;
                }
                value_43 = value_12;
                if (value_17) {
                    if (2 * value_12 >= value_37)
                        amount_8 = amount_12 - ((double)(value_5 - (int)value_12) + -0.5) * amount_10;
                    else
                        amount_8 = ((double)(int)value_12 + 0.5) * amount_10 + amount_13;
                    clamp_to_index_3 = clamp_to_index(arg_4, amount_8 - amount_14);
                    clamp_to_index_4 = clamp_to_index(arg_4, amount_8 + amount_14);
                    value_6 = value_35;
                    vector_31.m256_f32[0] = *(float *)(value_40 + 4LL * clamp_to_index_3);
                    vector_31.m256_f32[1] = *(float *)(value_40 + 4LL * clamp_to_index_4);
                    vector_31.m256_f32[2] = *(float *)(value_39 + 4LL * clamp_to_index_3);
                    value_18 = 131074;
                    value_19 = 0;
                    vector_31.m256_f32[3] = *(float *)(value_39 + 4LL * clamp_to_index_4);
                    value_20 = 131074;
                    while (value_19 != 4) {
                        amount_9 = vector_31.m256_f32[value_19++];
                        value_20 += LOW32(amount_9) & 0xFF00FF;
                        value_18 += (LOW32(amount_9) >> 8) & 0xFF00FF;
                    }
                    value_5 = value_38;
                    value_16 = (((256 - value_17) * (value_16 & 0xFF00FF) + value_17 * ((value_20 >> 2) & 0xFF00FF)) >> 8) & 0xFF00FF |
                               ((256 - value_17) * ((value_16 >> 8) & 0xFF00FF) + value_17 * ((value_18 >> 2) & 0xFF00FF)) & 0xFF00FF00;
                }
                result = shift_pixel_hue(value_16, value_45);
                *(uint32 *)(value_30 + 4 * value_43) = result;
                value_12 = value_43 + 1;
            }
            pointer_1 = pointer_2;
            value_4 = value_36 + 1;
        }
    } else {
        LOW32(wide_2) = 1;
        DWORD1(wide_2) = 1;
        DWORD2(wide_2) = 1;
        HIGH32(wide_2) = 1;
        LOW32(wide_3) = 1;
        DWORD1(wide_3) = 1;
        DWORD2(wide_3) = 1;
        HIGH32(wide_3) = 1;
        LOW32(wide_4) = 255;
        DWORD1(wide_4) = 255;
        DWORD2(wide_4) = 255;
        HIGH32(wide_4) = 255;
        LOW32(wide_5) = 255;
        DWORD1(wide_5) = 255;
        DWORD2(wide_5) = 255;
        HIGH32(wide_5) = 255;
        LOW32(wide_6) = -16777216;
        DWORD1(wide_6) = -16777216;
        DWORD2(wide_6) = -16777216;
        HIGH32(wide_6) = -16777216;
        LOW32(wide_7) = -16777216;
        DWORD1(wide_7) = -16777216;
        DWORD2(wide_7) = -16777216;
        HIGH32(wide_7) = -16777216;
        value_21 = 0;
        value_29 = 0;
        result = value_1 + current_picture_loader_shared + 3;
        value_33 = result;
        *(uint128 *)vector_28.m256_f32 = wide_6;
        *(uint128 *)&vector_28.m256_f32[4] = wide_7;
        *(uint128 *)vector_29.m256_f32 = wide_2;
        *(uint128 *)&vector_29.m256_f32[4] = wide_3;
        *(uint128 *)vector_30.m256_f32 = wide_4;
        *(uint128 *)&vector_30.m256_f32[4] = wide_5;
        while (value_21 != arg_5) {
            value_22 = 0;
            value_32 = value_21;
            value_23 = arg_2 + value_21 * arg_3;
            value_24 = value_21 * arg_4;
            while (1) {
                value_25 = arg_4 - value_22;
                if (arg_4 <= value_22)
                    break;
                text_1 = (char *)(value_3 + 4 * (value_22 + value_24));
                if ((uint32)value_25 >= 0x40)
                    value_25 = 64;
                value_26 = 0;
                for (i = 0; value_25 != i; ++i) {
                    value_27 = *(uint8 *)(value_33 + 4 * (value_22 + value_29) + 4 * i) != 0xFF;
                    value_26 |= value_27;
                }
                if (value_26) {
                    copy_row_with_hue_shift(&vector_31, text_1, value_25, value_45);
                    vector_2.m256_f32[0] = 255.0;
                    vector_2.m256_f32[1] = 255.0;
                    vector_2.m256_f32[2] = 255.0;
                    vector_2.m256_f32[3] = 255.0;
                    vector_2.m256_f32[4] = 255.0;
                    vector_2.m256_f32[5] = 255.0;
                    vector_2.m256_f32[6] = 255.0;
                    vector_2.m256_f32[7] = 255.0;
                    vector_3 = vector_30;
                    vector_4.m256_f32[0] = 0.5;
                    vector_4.m256_f32[1] = 0.5;
                    vector_4.m256_f32[2] = 0.5;
                    vector_4.m256_f32[3] = 0.5;
                    vector_4.m256_f32[4] = 0.5;
                    vector_4.m256_f32[5] = 0.5;
                    vector_4.m256_f32[6] = 0.5;
                    vector_4.m256_f32[7] = 0.5;
                    for (j = 0; j < value_25; j += 16LL) {
                        vector_5 = *(Vec256 *)((char *)&vector_31 + 4 * j);
                        vector_6 = (Vec256)buffer_1[j / 8];
                        vector_7 = v256_psrld(vector_5, 24);
                        vector_8 = v256_psrld(vector_6, 24);
                        vector_9 = v256_divps(vector_2, v256_cvtdq2ps(v256_pmaxud(vector_7, (Vec256)vector_29)));
                        vector_10 = v256_divps(vector_2, v256_cvtdq2ps(v256_pmaxud(vector_8, (Vec256)vector_29)));
                        *(uint64 *)&wide_8 = *(uint64 *)vector_30.m256_f32 & vector_5.m256i_i64[0];
                        *((uint64 *)&wide_8 + 1) = *(uint64 *)&vector_3.m256_f32[2] & vector_5.m256i_i64[1];
                        *(uint64 *)&wide_9 = *(uint64 *)&vector_30.m256_f32[4] & vector_5.m256i_i64[2];
                        *((uint64 *)&wide_9 + 1) = *(uint64 *)&vector_3.m256_f32[6] & vector_5.m256i_i64[3];
                        *(uint128 *)vector_11.m256i_i8 = wide_8;
                        *(uint128 *)&vector_11.m256i_u64[2] = wide_9;
                        *(uint64 *)&wide_10 = *(uint64 *)vector_30.m256_f32 & vector_6.m256i_i64[0];
                        *((uint64 *)&wide_10 + 1) = *(uint64 *)&vector_3.m256_f32[2] & vector_6.m256i_i64[1];
                        *(uint64 *)&wide_11 = *(uint64 *)&vector_30.m256_f32[4] & vector_6.m256i_i64[2];
                        *((uint64 *)&wide_11 + 1) = *(uint64 *)&vector_3.m256_f32[6] & vector_6.m256i_i64[3];
                        *(uint128 *)vector_12.m256i_i8 = wide_10;
                        *(uint128 *)&vector_12.m256i_u64[2] = wide_11;
                        vector_13 = v256_fmadd213ps(v256_cvtdq2ps(vector_11), vector_9, vector_4);
                        vector_14 = v256_fmadd213ps(v256_cvtdq2ps(vector_12), vector_10, vector_4);
                        vector_15 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_5, (Vec256)block_244f40)), vector_9, vector_4);
                        vector_16 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_5, (Vec256)block_244de0)), vector_9, vector_4);
                        vector_17 = vector_28;
                        vector_18 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_6, (Vec256)block_244f40)), vector_10, vector_4);
                        vector_19 = v256_fmadd213ps(v256_cvtdq2ps(v256_pshufb(vector_6, (Vec256)block_244de0)), vector_10, vector_4);
                        *(uint64 *)&wide_12 = *(uint64 *)vector_28.m256_f32 & vector_5.m256i_i64[0];
                        *((uint64 *)&wide_12 + 1) = *(uint64 *)&vector_17.m256_f32[2] & vector_5.m256i_i64[1];
                        *(uint128 *)vector_5.m256i_i8 = wide_12;
                        *(uint128 *)&vector_5.m256i_u64[2] &= JOIN128(*(uint64 *)&vector_17.m256_f32[6], *(uint64 *)&vector_28.m256_f32[4]);
                        *(uint128 *)vector_6.m256i_i8 &= JOIN128(*(uint64 *)&vector_17.m256_f32[2], *(uint64 *)vector_28.m256_f32);
                        *(uint128 *)&vector_6.m256i_u64[2] &= JOIN128(*(uint64 *)&vector_17.m256_f32[6], *(uint64 *)&vector_28.m256_f32[4]);
                        vector_20 = v256_pminsd(v256_cvttps2dq(vector_13), (Vec256)vector_30);
                        vector_21 = v256_pminsd(v256_cvttps2dq(vector_14), (Vec256)vector_30);
                        *(uint64 *)&wide_13 = vector_20.m256i_i64[0] | wide_12;
                        *((uint64 *)&wide_13 + 1) = vector_20.m256i_i64[1] | vector_5.m256i_i64[1];
                        *(uint64 *)&wide_14 = vector_20.m256i_i64[2] | vector_5.m256i_i64[2];
                        *((uint64 *)&wide_14 + 1) = vector_20.m256i_i64[3] | vector_5.m256i_i64[3];
                        *(uint128 *)vector_5.m256i_i8 = wide_13;
                        *(uint128 *)&vector_5.m256i_u64[2] = wide_14;
                        *(uint64 *)&wide_15 = vector_21.m256i_i64[0] | vector_6.m256i_i64[0];
                        *((uint64 *)&wide_15 + 1) = vector_21.m256i_i64[1] | vector_6.m256i_i64[1];
                        *(uint64 *)&wide_16 = vector_21.m256i_i64[2] | vector_6.m256i_i64[2];
                        *((uint64 *)&wide_16 + 1) = vector_21.m256i_i64[3] | vector_6.m256i_i64[3];
                        *(uint128 *)vector_6.m256i_i8 = wide_15;
                        *(uint128 *)&vector_6.m256i_u64[2] = wide_16;
                        vector_22 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_15), (Vec256)vector_30), 8);
                        vector_23 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_18), (Vec256)vector_30), 8);
                        *(uint64 *)&wide_17 = wide_13 | vector_22.m256i_i64[0];
                        *((uint64 *)&wide_17 + 1) = vector_5.m256i_i64[1] | vector_22.m256i_i64[1];
                        *(uint64 *)&wide_18 = wide_14 | vector_22.m256i_i64[2];
                        *((uint64 *)&wide_18 + 1) = vector_5.m256i_i64[3] | vector_22.m256i_i64[3];
                        *(uint128 *)vector_5.m256i_i8 = wide_17;
                        *(uint128 *)&vector_5.m256i_u64[2] = wide_18;
                        *(uint64 *)&wide_19 = wide_15 | vector_23.m256i_i64[0];
                        *((uint64 *)&wide_19 + 1) = vector_6.m256i_i64[1] | vector_23.m256i_i64[1];
                        *(uint64 *)&wide_20 = wide_16 | vector_23.m256i_i64[2];
                        *((uint64 *)&wide_20 + 1) = vector_6.m256i_i64[3] | vector_23.m256i_i64[3];
                        *(uint128 *)vector_6.m256i_i8 = wide_19;
                        *(uint128 *)&vector_6.m256i_u64[2] = wide_20;
                        vector_24 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_16), (Vec256)vector_30), 16);
                        vector_25 = v256_pslld(v256_pminsd(v256_cvttps2dq(vector_19), (Vec256)vector_30), 16);
                        *(uint64 *)&wide_21 = wide_17 | vector_24.m256i_i64[0];
                        *((uint64 *)&wide_21 + 1) = vector_5.m256i_i64[1] | vector_24.m256i_i64[1];
                        *(uint64 *)&wide_22 = wide_18 | vector_24.m256i_i64[2];
                        *((uint64 *)&wide_22 + 1) = vector_5.m256i_i64[3] | vector_24.m256i_i64[3];
                        *(uint128 *)vector_5.m256i_i8 = wide_21;
                        *(uint128 *)&vector_5.m256i_u64[2] = wide_22;
                        *(uint128 *)vector_24.m256i_i8 = 0u;
                        vector_24.m256i_i64[2] = 0;
                        vector_24.m256i_i64[3] = 0;
                        *(uint64 *)&wide_23 = wide_19 | vector_25.m256i_i64[0];
                        *((uint64 *)&wide_23 + 1) = vector_6.m256i_i64[1] | vector_25.m256i_i64[1];
                        *(uint64 *)&wide_24 = wide_20 | vector_25.m256i_i64[2];
                        *((uint64 *)&wide_24 + 1) = vector_6.m256i_i64[3] | vector_25.m256i_i64[3];
                        *(uint128 *)vector_6.m256i_i8 = wide_23;
                        *(uint128 *)&vector_6.m256i_u64[2] = wide_24;
                        vector_26 = v256_pcmpgtd(vector_8, vector_24);
                        vector_27 = v256_pcmpgtd(vector_7, vector_24);
                        *(uint64 *)&wide_25 = vector_26.m256i_i64[0] & (wide_19 | vector_25.m256i_i64[0]);
                        *((uint64 *)&wide_25 + 1) = vector_26.m256i_i64[1] & vector_6.m256i_i64[1];
                        *(uint64 *)&wide_26 = vector_26.m256i_i64[2] & (wide_20 | vector_25.m256i_i64[2]);
                        *((uint64 *)&wide_26 + 1) = vector_26.m256i_i64[3] & vector_6.m256i_i64[3];
                        *(uint64 *)&wide_27 = vector_27.m256i_i64[0] & wide_21;
                        *((uint64 *)&wide_27 + 1) = vector_27.m256i_i64[1] & vector_5.m256i_i64[1];
                        *(uint64 *)&wide_28 = vector_27.m256i_i64[2] & wide_22;
                        *((uint64 *)&wide_28 + 1) = vector_27.m256i_i64[3] & vector_5.m256i_i64[3];
                        *(uint128 *)&vector_31.m256_f32[j] = wide_27;
                        *(uint128 *)&vector_31.m256_f32[j + 4] = wide_28;
                        *(uint128 *)buffer_1[j / 8].m256_f32 = wide_25;
                        *(uint128 *)&buffer_1[j / 8].m256_f32[4] = wide_26;
                    }
                    memcpy((uint128 *)(value_23 + 4LL * value_22), (char *)&vector_31, (uint32)(4 * value_25));
                } else {
                    copy_row_with_hue_shift((uint128 *)(value_23 + 4LL * value_22), text_1, value_25, value_45);
                }
                value_3 = value_35;
                value_22 += value_25;
            }
            result = arg_4 + value_29;
            value_21 = value_32 + 1;
            value_29 += arg_4;
        }
    }
    return result;
}

// Picks the newest complete buffer of a given generation.
int64 find_newest_ready_buffer(int64 arg_1, int arg_2, uint32 frame) {
    int64 result;
    uint64 i;
    uint32 *pointer_1;

    pointer_1 = (uint32 *)(arg_1 + 48);
    result = -1;
    for (i = 0; i < AT(uint32, arg_1, 4) && i < 8; ++i) {
        if (!((*(pointer_1 - 2) == 0) | *(pointer_1 - 2) & 1) && *(pointer_1 - 1) == arg_2 && *pointer_1 <= frame &&
            ((int)result < 0 || *pointer_1 > *(uint32 *)(arg_1 + 40 + 16LL * (uint32)result + 8))) {
            result = (uint32)i;
        }
        pointer_1 += 4;
    }
    return result;
}

// Converts elapsed ticks to a frame number at 30 per second.
uint64 get_frame_from_ticks(uint64 arg_1, uint64 arg_2, uint64 arg_3) {
    bool value_1;
    uint64 value_2, result;

    value_1 = arg_1 < arg_2;
    value_2 = arg_1 - arg_2;
    result = 0;
    if (arg_3 != 0 && !value_1 && value_2 != 0)
        return 30 * value_2 / arg_3;
    return result;
}

// Applies the hue shift to one pixel, keeping alpha.
int64 shift_pixel_hue(uint32 arg_1, int arg_2) {
    uint32 value_1;

    value_1 = arg_1;
    if ((uint32)(arg_2 - 360) >= 0xFFFFFE99)
        return (swap_bytes32(shift_color_hue_30(swap_bytes32(arg_1) >> 8, *(int64 *)&arg_2)) >> 8) | arg_1 & 0xFF000000;
    return value_1;
}

// Checks whether a custom picture may replace the theme's one.
int64 is_theme_picture_override_on() {
    int64 value_1;
    int theme_settings_block;

    LOW32(value_1) = 0;
    if ((*(uint64 *)0x92000008A8)) {
        if (header_picture_index)
            theme_settings_block = header_picture_index - 1;
        else
            theme_settings_block = get_theme_settings_block()[9];
        if (theme_settings_block != 56 && get_theme_settings_block()[9] != 32) {
            if (header_picture_index)
                LOW32(value_1) = 1;
            else
                return get_theme_settings_block()[9] != 55;
        }
    }
    return (uint32)value_1;
}

extern Vec256 ymmword_2449C0;

// Copies a pixel row, shifting the hue when needed.
int64 copy_row_with_hue_shift(uint128 *pointer_1, char *text_1, uint32 arg_1, int arg_2) {
    int64 result, value_3, value_5, value_6;
    Vec256 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_15,
        vector_16, vector_17;
    Vec256 vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26;
    uint32 value_1, value_2;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11;
    Vec256 vector_12, vector_13, vector_14, vector_27;
    uint64 value_4, value_7;

    if ((uint32)(arg_2 - 360) < 0xFFFFFE99)
        return (int64)memcpy(pointer_1, text_1, 4 * arg_1);
    vector_1.m256i_i32[0] = 30;
    vector_1.m256i_i32[1] = 30;
    vector_1.m256i_i32[2] = 30;
    vector_1.m256i_i32[3] = 30;
    vector_1.m256i_i32[4] = 30;
    vector_1.m256i_i32[5] = 30;
    vector_1.m256i_i32[6] = 30;
    vector_1.m256i_i32[7] = 30;
    vector_2.m256i_i32[0] = 34953;
    vector_2.m256i_i32[1] = 34953;
    vector_2.m256i_i32[2] = 34953;
    vector_2.m256i_i32[3] = 34953;
    vector_2.m256i_i32[4] = 34953;
    vector_2.m256i_i32[5] = 34953;
    vector_2.m256i_i32[6] = 34953;
    vector_2.m256i_i32[7] = 34953;
    value_1 = 0;
    *(uint128 *)vector_3.m256i_i8 = 0u;
    vector_3.m256i_i64[2] = 0;
    vector_3.m256i_i64[3] = 0;
    LOW32(wide_1) = arg_2;
    DWORD1(wide_1) = arg_2;
    DWORD2(wide_1) = arg_2;
    HIGH32(wide_1) = arg_2;
    LOW32(wide_2) = arg_2;
    DWORD1(wide_2) = arg_2;
    DWORD2(wide_2) = arg_2;
    HIGH32(wide_2) = arg_2;
    *(uint128 *)vector_27.m256_f32 = wide_1;
    *(uint128 *)&vector_27.m256_f32[4] = wide_2;
    value_7 = arg_1;
    result = 0;
    while (1) {
        value_2 = value_1 + 8;
        if (value_1 + 8 > arg_1)
            break;
        value_3 = (uint32)result;
        result = (uint32)(result + 32);
        vector_4 = *(Vec256 *)&text_1[value_3];
        vector_5 = v256_pshufb(vector_4, (Vec256)block_244f40);
        vector_6 = v256_pshufb(vector_4, (Vec256)block_244de0);
        *(uint64 *)&wide_3 = vector_4.m256i_i64[0] & 0xFF000000FFLL;
        *((uint64 *)&wide_3 + 1) = vector_4.m256i_i64[1] & 0xFF000000FFLL;
        *(uint64 *)&wide_4 = vector_4.m256i_i64[2] & 0xFF000000FFLL;
        *((uint64 *)&wide_4 + 1) = vector_4.m256i_i64[3] & 0xFF000000FFLL;
        *(uint128 *)vector_7.m256i_i8 = wide_3;
        *(uint128 *)&vector_7.m256i_u64[2] = wide_4;
        vector_8 = v256_psubd(vector_7, vector_5);
        vector_9 = v256_psubd(vector_6, vector_7);
        vector_10 = v256_pmaxud(v256_pmaxud(vector_7, vector_5), vector_6);
        vector_11 = v256_pminud(v256_pminud(vector_7, vector_5), vector_6);
        vector_12 = (Vec256)v256_pcmpeqd(vector_10, vector_5);
        vector_13 = (Vec256)v256_psubd(vector_5, vector_6);
        vector_14 = (Vec256)v256_pcmpeqd(vector_7, vector_10);
        vector_15 = v256_psubd(vector_10, vector_11);
        *(uint128 *)vector_10.m256i_i8 = *(uint128 *)vector_4.m256i_i8 & *(uint128 *)ymmword_2449C0.m256_f32;
        *(uint128 *)&vector_10.m256i_u64[2] = *(uint128 *)&vector_4.m256i_u64[2] & *(uint128 *)&ymmword_2449C0.m256_f32[4];
        vector_16 = v256_paddd(vector_15, vector_15);
        vector_17 = v256_pslld(vector_15, 2);
        vector_18 = (Vec256)v256_blendvps(
            v256_blendvps((Vec256)v256_paddd(vector_8, vector_17), (Vec256)v256_paddd(vector_9, vector_16), vector_12), vector_13,
            vector_14);
        vector_19 = v256_pmaddwd(vector_15, (Vec256)menu_header_block_244bc0);
        vector_20 = v256_paddd(
            v256_psrld(v256_pmulld(v256_psrld(v256_paddd(v256_pmulld(vector_15, (Vec256)vector_27), vector_1), 2), vector_2), 19),
            vector_18);
        vector_21 = v256_psrad(vector_20, 31);
        *(uint64 *)&wide_5 = vector_21.m256i_i64[0] & vector_19.m256i_i64[0];
        *((uint64 *)&wide_5 + 1) = vector_21.m256i_i64[1] & vector_19.m256i_i64[1];
        *(uint64 *)&wide_6 = vector_21.m256i_i64[2] & vector_19.m256i_i64[2];
        *((uint64 *)&wide_6 + 1) = vector_21.m256i_i64[3] & vector_19.m256i_i64[3];
        *(uint128 *)vector_21.m256i_i8 = wide_5;
        *(uint128 *)&vector_21.m256i_u64[2] = wide_6;
        vector_22 = v256_paddd(vector_21, vector_20);
        vector_23 = v256_psubd(vector_22, v256_pandn(v256_pcmpgtd(vector_19, vector_22), vector_19));
        vector_24 = v256_pslld(
            v256_paddd(vector_11,
                       v256_pminsd(v256_pmaxsd(v256_psubd(vector_16, v256_pabsd(v256_psubd(vector_23, vector_17))), vector_3), vector_15)),
            16);
        vector_25 = v256_paddd(
            vector_11,
            v256_pminsd(v256_pmaxsd(v256_psubd(v256_pabsd(v256_paddd(vector_23, v256_pmaddwd(vector_15, (Vec256)menu_header_block_245400))),
                                               vector_15),
                                    vector_3),
                        vector_15));
        vector_26 = v256_pslld(
            v256_paddd(vector_11,
                       v256_pminsd(v256_pmaxsd(v256_psubd(vector_16, v256_pabsd(v256_psubd(vector_23, vector_16))), vector_3), vector_15)),
            8);
        *(uint64 *)&wide_7 = vector_4.m256i_i64[0] & 0xFF000000FF000000LL | vector_25.m256i_i64[0];
        *((uint64 *)&wide_7 + 1) = vector_10.m256i_i64[1] | vector_25.m256i_i64[1];
        *(uint64 *)&wide_8 = vector_4.m256i_i64[2] & 0xFF000000FF000000LL | vector_25.m256i_i64[2];
        *((uint64 *)&wide_8 + 1) = vector_10.m256i_i64[3] | vector_25.m256i_i64[3];
        *(uint128 *)vector_25.m256i_i8 = wide_7;
        *(uint128 *)&vector_25.m256i_u64[2] = wide_8;
        *(uint64 *)&wide_9 = vector_26.m256i_i64[0] | vector_24.m256i_i64[0];
        *((uint64 *)&wide_9 + 1) = vector_26.m256i_i64[1] | vector_24.m256i_i64[1];
        *(uint64 *)&wide_10 = vector_26.m256i_i64[2] | vector_24.m256i_i64[2];
        *((uint64 *)&wide_10 + 1) = vector_26.m256i_i64[3] | vector_24.m256i_i64[3];
        *(uint128 *)vector_26.m256i_i8 = wide_9;
        *(uint128 *)&vector_26.m256i_u64[2] = wide_10;
        *(uint64 *)&wide_11 = wide_7 | wide_9;
        *((uint64 *)&wide_11 + 1) = vector_25.m256i_i64[1] | vector_26.m256i_i64[1];
        *(uint128 *)((char *)pointer_1 + value_3) = wide_11;
        *(uint128 *)((char *)pointer_1 + value_3 + 16) = JOIN128(vector_25.m256i_u64[3], wide_8) | JOIN128(vector_26.m256i_u64[3], wide_10);
        value_1 = value_2;
    }
    value_4 = value_1;
    value_5 = 4LL * value_1;
    while (value_4 < value_7) {
        value_6 = (uint32)value_5 & 0xFFFFFFFC;
        result = shift_pixel_hue(*(uint32 *)&text_1[value_6], arg_2);
        ++value_4;
        value_5 += 4;
        *(uint32 *)((char *)pointer_1 + value_6) = result;
    }
    return result;
}

// Checks the video header is ready and enabled for a slot.
int64 is_video_header_enabled(int64 arg_1) {
    if ((uint32)is_current_theme_video_ready(arg_1))
        return is_picture_feature_enabled(arg_1);
    else
        return 0;
}

// Draws the header art, frame and theme decorations of the menu.
void draw_header_and_frame(Vec256 *row_alpha, uint32 arg_1, int64 arg_2, int64 arg_3) {
    int128 wide_1, current_screen_stage_width, current_screen_stage_width_2, wide_2, wide_3, current_screen_stage_width_3,
        current_screen_stage_width_4, current_screen_stage_width_5, wide_4;
    int visible_row_height_count, value_22, value_24;
    bool value_1, is_theme_33_or_2, value_3, value_7, value_10, value_12, value_45, value_64, value_66, value_72;
    int value_2, selected_theme_id, selected_theme_id_2, active_theme_id, value_8, current_tab_index, value_14, value_15, value_16,
        value_17, active_theme_id_2, value_18, value_19, value_20;
    int value_21, value_25, value_26, active_theme_id_3, active_theme_id_4, visible_row_height_count_2, selected_theme_id_4,
        visible_row_height_count_3, is_new_menu_style_active_2, selected_theme_id_5, selected_theme_id_6, value_30, value_36, value_37;
    int j, value_39, flash_member, value_40, k, value_43, value_44, m, value_47, value_48, value_49, value_50, value_51, value_52;
    int value_53, value_54, n, value_55, value_56, is_new_menu_style_active_3, value_60, value_62, value_65, active_theme_id_5,
        visible_row_height_count_4, is_new_menu_style_active_4, value_67;
    int64 value_4, value_5, value_6, kind_need_layer, value_11, effect_shape_layer_2, effect_shape_layer_3, value_27, value_29,
        effect_shape_layer_4, value_41, value_42, shifted_accent_color_2, effect_shape_layer_5;
    int64 scrollbar_objects, scrollbar_objects_2, value_58, current_screen_stage_height, effect_shape_layer_6, effect_shape_layer_8,
        value_69, value_70, value_71;
    uint32 selected_theme_id_3, shifted_accent_color, value_9, value_23, value_28, value_33, value_46, value_59, shifted_accent_color_3,
        shifted_accent_color_4, value_61, blend_colors_2, value_63, shifted_accent_color_5;
    double theme_opacity, row_top_position, amount_1, row_top_position_2, scale_to_screen_pixels_2, scale_to_screen_pixels_3, amount_2,
        amount_3, amount_4, row_top_position_3, amount_5, scale_to_screen_pixels_4, amount_6, amount_7;
    double scale_to_screen_pixels_5, amount_8, amount_9, scale_to_screen_pixels_6, scale_to_screen_pixels_7, scale_to_screen_pixels_8,
        scale_to_screen_pixels_9, scale_to_screen_pixels_10, scale_to_screen_pixels_11, scale_to_screen_pixels_12,
        scale_to_screen_pixels_13, amount_10, row_top_position_4, amount_11;
    double amount_12, amount_13, amount_14, amount_15, amount_16, amount_17, amount_18, i, amount_19, scale_to_screen_pixels_14,
        scale_to_screen_pixels_15, scale_to_screen_pixels_16, amount_20, scale_to_screen_pixels_17;
    double scale_to_screen_pixels_18, amount_21, wave_offset, scale_to_screen_pixels_19, amount_22, amount_23, amount_24, amount_25,
        amount_26, amount_27, amount_28, amount_29, scale_to_screen_pixels_20, scale_to_screen_pixels_21;
    double scale_to_screen_pixels_22, scale_to_screen_pixels_23, amount_30, row_top_position_5, sine, amount_31, amount_32, amount_33,
        scale_to_screen_pixels_24, scale_to_screen_pixels_25, amount_34, amount_35, scale_to_screen_pixels_26, scale_to_screen_pixels_27;
    double row_top_position_6, row_top_position_7, amount_36, amount_37, amount_38, amount_39, amount_40, amount_41, amount_42, amount_43,
        amount_44, amount_45, amount_46, amount_47;
    double amount_48, amount_49, scale_to_screen_pixels_28, row_top_position_8, amount_50, row_alpha_5, amount_51, amount_52, row_alpha_6,
        row_alpha_7, amount_53, row_alpha_8, amount_54, amount_55;
    double amount_56, amount_57, amount_58, amount_59, scale_to_screen_pixels_29, amount_60, amount_61, amount_62,
        scale_to_screen_pixels_30, amount_63, amount_64, amount_65, row_top_position_9, scale_to_screen_pixels_31;
    double amount_66, row_top_position_10, scale_to_screen_pixels_32, amount_67, amount_68, amount_69, amount_70, amount_71, amount_72,
        scale_to_screen_pixels_33, scale_to_screen_pixels_34, amount_73, scale_to_screen_pixels_35, amount_74;
    double amount_75, amount_76, scale_to_screen_pixels_36, amount_77, row_alpha_9, amount_78, width_scale, amount_79, row_alpha_10,
        amount_80, amount_81, amount_82, amount_83, amount_84;
    double sine_2, amount_85, amount_86, amount_87, amount_88, amount_89, amount_90, amount_91, amount_92, amount_93, amount_94, amount_95,
        sine_3, amount_96;
    double scale_to_screen_pixels_37, amount_97, amount_98, amount_99, amount_100, amount_101, scale_to_screen_pixels_38, row_alpha_11,
        amount_102, amount_103, scale_to_screen_pixels_39, amount_104, amount_105, amount_106;
    double amount_107, sine_4, amount_108, row_alpha_12, amount_109, amount_110, amount_111, scale_to_screen_pixels_40, style_offset,
        amount_112, row_alpha_13, amount_113, amount_114, row_alpha_14;
    double row_top_position_11, row_top_position_12, sine_5, style_offset_2, amount_115, sine_6, amount_116, amount_117, style_offset_3,
        amount_118, scale_to_screen_pixels_41, wave_offset_2, amount_119, amount_120;
    double scale_to_screen_pixels_42, scale_to_screen_pixels_43, scale_to_screen_pixels_44, amount_121, amount_122,
        scale_to_screen_pixels_45, amount_123, amount_124, amount_125, row_top_position_13, amount_126, scale_to_screen_pixels_46,
        amount_127, amount_128;
    double amount_129, amount_130, amount_131, amount_132, scale_to_screen_pixels_47, scale_to_screen_pixels_48, amount_133, amount_134,
        amount_135, amount_136, amount_137, amount_138;
    char value_13, value_31, value_32, value_34, value_35, value_57, value_68;
    Vec128 vector_1;
    int is_every_fifth_row_2, is_every_fifth_row_3, is_default_accent_color_2;
    Vec128 vector_2, vector_3, vector_4, vector_9, vector_10, vector_11, vector_12, vector_13;
    Vec256 vector_5, vector_6, vector_7, vector_8;
    uint8 value_38;
    Vec256 vector_14, vector_15, vector_16, vector_17;
    Vec256 *row_alpha_2;
    uint64 *effect_shape_layer;
    Vec256 *current_menu_effect_objects;
    uint64 *pointer_1;
    uint64 *pointer_2;
    Vec256 *row_alpha_3;
    char *text;
    Vec256 *row_alpha_4;
    double *pointer_3;
    double *pointer_4;
    uint64 *effect_shape_layer_7;
    uint8 buffer_1[48];
    uint8 buffer_2[48];
    uint8 buffer_3[48];
    uint8 buffer_4[48];
    uint64 buffer_5[6];
    char buffer_6[48];
    char buffer_7[56];
    char buffer_8[16];
    uint32 *pointer_5;

    row_alpha_2 = row_alpha;
    active_theme_id_5 = get_active_theme_id();
    visible_row_height_count = get_visible_row_height_count((uint32)menu_page_number);
    value_66 = (active_theme_id_5 & 0xFFFFFFFE) == 16 && arg_1 != 0;
    if (!value_66) {
        value_2 = menu_header_int_31c8c8;
        menu_header_int_31c8c8 = int_30d580;
        if ((active_theme_id_5 & 0xFFFFFFFE) == 0x10) {
            value_1 = 1;
            if (value_2 == int_30d580)
                goto LABEL_10;
        }
        menu_header_long_31c8a0 = 0;
        goto LABEL_9;
    }
    if (menu_header_int_31c8c0 != menu_layout_generation) {
    LABEL_9:
        value_1 = 0;
        goto LABEL_10;
    }
    value_1 = 0;
    if (*(double *)&menu_header_long_31c8a0 == *(double *)&menu_layout_revision_value && menu_header_int_31c8b8 == visible_row_height_count)
        value_1 = menu_header_int_31c8bc == ((*(uint64 *)0x92000008A4) != 0);
LABEL_10:
    if (menu_header_int_31c8c4) {
        selected_theme_id = get_selected_theme_id();
        is_theme_33_or_2 = is_theme_33_or_34(selected_theme_id);
    } else {
        is_theme_33_or_2 = 0;
    }
    value_3 = is_theme_33_or_2 || value_1;
    selected_theme_id_2 = get_selected_theme_id();
    menu_header_int_31c8c4 = is_theme_33_or_34(selected_theme_id_2);
    if (value_3)
        effect_shape_layer = 0;
    else
        effect_shape_layer = get_effect_shape_layer(row_alpha, 0);
    active_theme_id = active_theme_id_5;
    value_72 = arg_1 != 0 && effect_shape_layer != 0;
    value_64 = value_72 && active_theme_id_5 == 48;
    if (value_64)
        effect_shape_layer_7 = get_effect_shape_layer(row_alpha, 1u);
    else
        effect_shape_layer_7 = 0;
    visible_row_height_count_4 = visible_row_height_count;
    effect_shape_layer_6 = (int64)effect_shape_layer;
    if ((*(uint64 *)0x9200000800)) {
        value_4 = (*(uint64 *)0x9200000800) + 32448LL;
        value_69 = (*(uint64 *)0x9200000800) + 31744LL;
        if ((*(uint64 *)0x9200000800) == -31744) {
            value_69 = 0;
            value_68 = 1;
        } else {
            value_5 = 2;
            value_6 = (*(uint64 *)0x9200000800) + 32448LL;
            value_70 = (*(uint64 *)0x9200000800) + 32448LL;
            while (1) {
                value_7 = value_5-- == 0;
                if (value_7)
                    break;
                if (AT(uint32, value_6, 24)) {
                    if (arg_1) {
                        selected_theme_id_3 = get_selected_theme_id();
                        kind_need_layer = (uint32)does_page_kind_need_layer(selected_theme_id_3);
                    } else {
                        kind_need_layer = 0;
                    }
                    set_flash_property(row_alpha, value_6, "visible", 2u, kind_need_layer);
                }
                value_6 += 48;
            }
            row_alpha_2 = row_alpha;
            visible_row_height_count = visible_row_height_count_4;
            active_theme_id = active_theme_id_5;
            value_4 = value_70;
            value_68 = 0;
        }
    } else {
        value_69 = 0;
        value_68 = 1;
        value_4 = 704;
    }
    value_71 = value_4;
    if (value_72 && is_grid_page_kind(active_theme_id) && !(uint32)is_new_menu_style_active())
        draw_theme_header_art(row_alpha_2, effect_shape_layer, active_theme_id, visible_row_height_count);
    draw_status_badges(row_alpha_2, arg_1);
    if (value_72 && active_theme_id == 56) {
        amount_36 = *(double *)&screen_stage_width;
        scale_to_screen_pixels_34 = AS(double, scale_to_screen_pixels(4.0)) + amount_36;
        amount_37 = *(double *)&screen_stage_height;
        amount_59 = amount_37 - AS(double, scale_to_screen_pixels(8.0));
        scale_to_screen_pixels_39 = AS(double, scale_to_screen_pixels(2.0));
        value_8 = 1;
        amount_38 = 1.0;
        while (value_8 < visible_row_height_count) {
            shifted_accent_color = get_shifted_accent_color(8);
            theme_opacity = get_theme_opacity(8);
            draw_filled_rect(row_alpha_2, effect_shape_layer_6, shifted_accent_color, theme_opacity, scale_to_screen_pixels_34,
                             amount_38 * *((double *)&menu_row_height + 1) + *(double *)&menu_first_row_position -
                                 scale_to_screen_pixels_39,
                             amount_59, scale_to_screen_pixels_39);
            ++value_8;
            amount_38 = amount_38 + 1.0;
        }
    }
    value_9 = arg_1;
    current_menu_effect_objects = (Vec256 *)menu_effect_objects;
    value_10 = arg_1 != 0;
    if (!menu_effect_objects)
        goto LABEL_78;
    pointer_1 = *(uint64 **)(menu_effect_objects + 8);
    value_11 = (*(uint64 *)0x9200001008);
    if (pointer_1) {
        if (*pointer_1 == (*(uint64 *)0x9200001008)) {
            hide_object_range(row_alpha, (int64)(pointer_1 + 1), 0, 16);
            value_9 = arg_1;
            hide_object_range(row_alpha, current_menu_effect_objects->m256i_i64[1] + 776, 0, 10);
            value_11 = (*(uint64 *)0x9200001008);
        }
        current_menu_effect_objects->m256i_i64[1] = 0;
    }
    pointer_2 = (uint64 *)current_menu_effect_objects[134].m256i_i64[3];
    if (pointer_2) {
        if (*pointer_2 == value_11) {
            hide_object_range(row_alpha, (int64)(pointer_2 + 2), 0, 23);
            hide_object_range(row_alpha, current_menu_effect_objects[134].m256i_i64[3] + 1120, 0, 19);
            hide_object_range(row_alpha, current_menu_effect_objects[134].m256i_i64[3] + 4000, 0, 1);
            value_9 = arg_1;
            hide_object_range(row_alpha, current_menu_effect_objects[134].m256i_i64[3] + 3856, 0, 1);
            if (current_menu_effect_objects[144].m256i_i32[6])
                hide_object_range(row_alpha, current_menu_effect_objects[134].m256i_i64[3] + 4320, 0, 1);
        }
        current_menu_effect_objects[134].m256i_i64[3] = 0;
        value_11 = (*(uint64 *)0x9200001008);
    }
    value_12 = active_theme_id_5 == 50 && value_10;
    if (current_menu_effect_objects->m256i_i64[0] != value_11) {
        if (current_menu_effect_objects[145].m256i_i64[0] == 0x32464C434658474CLL && current_menu_effect_objects[148].m256i_i64[2])
            call_object_method_24(current_menu_effect_objects[148].m256i_i64[2]);
        memset(current_menu_effect_objects, 0, 0x12B8u);
        current_menu_effect_objects->m256i_i64[0] = (*(uint64 *)0x9200001008);
    }
    current_tab_index = -1;
    if (effect_shape_layer_6 != 0 && value_12) {
        current_screen_stage_width = screen_stage_width;
        amount_73 = *(double *)&screen_stage_height;
        row_top_position = get_row_top_position(visible_row_height_count_4);
        draw_panel_frame((int64)row_alpha, effect_shape_layer_6, *(double *)&menu_stage_scale > 0.0, *(double *)&current_screen_stage_width,
                         *((double *)&current_screen_stage_width + 1), amount_73,
                         row_top_position + *(double *)&menu_stage_scale - *((double *)&current_screen_stage_width + 1));
    } else if (!value_9) {
    LABEL_65:
        value_13 = 0;
    LABEL_66:
        is_header_frame_drawn = 1;
        menu_header_int_31c8cc = current_tab_index;
        value_14 = current_menu_effect_objects[132].m256i_i32[6];
        value_15 = current_menu_effect_objects[132].m256i_i32[7];
        value_16 = current_menu_effect_objects[133].m256i_i32[0];
        current_menu_effect_objects[133].m256i_i32[0] = 0;
        current_menu_effect_objects[132].m256i_i64[3] = 0;
        wide_4 = 0u;
        memset(&vector_16, 0, sizeof(vector_16));
        memset(&vector_15, 0, sizeof(vector_15));
        if (value_13) {
            draw_menu_chrome(row_alpha, current_menu_effect_objects, &vector_15);
            if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
                draw_tab_strip(row_alpha);
        } else {
            hide_object_range(row_alpha, (int64)current_menu_effect_objects[135].m256i_i64, 0, 1);
        }
        value_17 = current_menu_effect_objects[132].m256i_i32[6];
        if (!value_17)
            current_menu_effect_objects[133].m256i_i32[2] = 0;
        if (current_menu_effect_objects[121].m256i_i32[2]) {
            set_flash_property(row_alpha, (int64)&current_menu_effect_objects[120].m256i_i64[2], "visible", 2u, value_17 > 0);
            value_17 = current_menu_effect_objects[132].m256i_i32[6];
        }
        if (current_menu_effect_objects[125].m256i_i32[6]) {
            set_flash_property(row_alpha, (int64)current_menu_effect_objects[125].m256i_i64, "visible", 2u, value_17 > 0);
            value_17 = current_menu_effect_objects[132].m256i_i32[6];
        }
        hide_object_range(row_alpha, (int64)&current_menu_effect_objects->m256i_i64[2], value_17, value_14);
        hide_object_range(row_alpha, (int64)current_menu_effect_objects[29].m256i_i64, current_menu_effect_objects[133].m256i_i32[0],
                          value_16);
        hide_object_range(row_alpha, (int64)current_menu_effect_objects[35].m256i_i64, current_menu_effect_objects[132].m256i_i32[7],
                          value_15);
        hide_unused_button_glyphs(row_alpha, 103, &vector_15);
        goto LABEL_78;
    }
    if (!(uint32)is_new_menu_style_active())
        goto LABEL_65;
    current_tab_index = get_current_tab_index();
    value_13 = 1;
    if (is_header_frame_drawn != 1 || !current_menu_effect_objects[132].m256i_i32[6] || current_tab_index != menu_header_int_31c8cc)
        goto LABEL_66;
    if ((uint32)get_selected_theme_id() == 55 && !is_menu_in_alternate_style)
        draw_tab_strip(row_alpha);
LABEL_78:
    effect_shape_layer_2 = effect_shape_layer_6;
    if (value_64) {
        effect_shape_layer_3 = (int64)effect_shape_layer_7;
        *(uint64 *)vector_15.m256_f32 = arg_2;
        *(uint64 *)&vector_15.m256_f32[2] = arg_3;
        if (!effect_shape_layer_7)
            effect_shape_layer_3 = effect_shape_layer_6;
        scale_to_screen_pixels_35 = AS(double, scale_to_screen_pixels(2.0));
        scale_to_screen_pixels_29 = AS(double, scale_to_screen_pixels(28.0));
        amount_97 = *(double *)&screen_stage_height;
        amount_39 = *(double *)&screen_stage_width;
        amount_104 = *(double *)&screen_stage_width + *(double *)&screen_stage_height;
        row_top_position_13 = get_row_top_position(visible_row_height_count_4) - *(double *)&menu_row_top_offset;
        scale_to_screen_pixels_43 = AS(double, scale_to_screen_pixels(8.0));
        is_default_accent_color_2 = is_default_accent_color();
        draw_accent_bar(row_alpha, effect_shape_layer_3, amount_39, *(double *)&menu_top_position - scale_to_screen_pixels_35, amount_97,
                        scale_to_screen_pixels_35);
        amount_98 = *(double *)&screen_stage_width;
        amount_117 = *(double *)&menu_top_position;
        if ((uint32)get_active_theme_id() == 48) {
            amount_1 = *((double *)&menu_row_height + 1);
        } else {
            active_theme_id_2 = get_active_theme_id();
            amount_1 = *(double *)&menu_header_height;
            if (active_theme_id_2 == 51) {
                amount_132 = *(double *)&menu_header_height;
                amount_1 = amount_132 - AS(double, scale_to_screen_pixels(2.0));
            }
        }
        amount_135 = scale_to_screen_pixels_29 + amount_39;
        amount_122 = amount_104 - scale_to_screen_pixels_29;
        draw_accent_bar(row_alpha, effect_shape_layer_3, amount_98, amount_117 + amount_1 - scale_to_screen_pixels_35,
                        *(double *)&screen_stage_height, scale_to_screen_pixels_35);
        if (*(double *)&menu_stage_scale > 0.0) {
            amount_40 = *(double *)&screen_stage_width;
            row_top_position_2 = get_row_top_position(visible_row_height_count_4);
            draw_accent_bar(row_alpha, effect_shape_layer_3, amount_40, row_top_position_2, *(double *)&screen_stage_height,
                            scale_to_screen_pixels_35);
        }
        effect_shape_layer_8 = effect_shape_layer_3;
        value_18 = -(*(double *)&list_scroll_animation_offset > 0.0);
        value_19 = visible_row_height_count_4 + (*(double *)&list_scroll_animation_offset < 0.0);
        vector_1 = (Vec128) * (uint64 *)&scale_to_screen_pixels_35;
        *(double *)vector_1.m128_u64 = scale_to_screen_pixels_35 * 0.5;
        *(uint64 *)&amount_105 = *(uint128 *)&PUT_DOWN(v_cvtdq2pd((Vec128)v_cvttpd2dq(vector_1)));
        while (value_18 < value_19) {
            value_20 = arg_2;
            value_21 = value_18;
            value_22 = value_18 + 1;
            value_18 = value_22;
            if (!_bittest(&value_20, value_22)) {
                value_23 = value_21 + 2;
                value_24 = value_22;
                while (1) {
                    if ((int)(value_23 - 1) >= value_19) {
                        value_18 = value_19;
                        goto LABEL_97;
                    }
                    value_25 = arg_2;
                    if (_bittest(&value_25, value_23))
                        break;
                    value_18 = value_24;
                    is_every_fifth_row_2 = is_every_fifth_row(&vector_15, value_23++ - 1);
                    value_24 = value_18 + 1;
                    if (is_every_fifth_row_2)
                        goto LABEL_97;
                }
                value_18 = value_23 - 1;
            LABEL_97:
                amount_41 = *(double *)&menu_first_row_position;
                amount_60 = *((double *)&menu_row_height + 1);
                style_offset_3 = get_style_offset((uint32)value_21);
                amount_99 = *(double *)&list_scroll_animation_offset;
                scale_to_screen_pixels_2 = 0.0;
                if (is_every_fifth_row(&vector_15, value_21))
                    scale_to_screen_pixels_2 = scale_to_screen_pixels_43;
                scale_to_screen_pixels_47 = scale_to_screen_pixels_2;
                style_offset_2 = get_style_offset((uint32)value_18);
                is_every_fifth_row_3 = is_every_fifth_row(&vector_15, value_18);
                scale_to_screen_pixels_3 = 0.0;
                if (is_every_fifth_row_3)
                    scale_to_screen_pixels_3 = scale_to_screen_pixels_43;
                amount_2 = amount_60;
                amount_61 = max_double(amount_41,
                                       amount_60 * (double)value_21 + amount_41 - style_offset_3 + amount_99 + scale_to_screen_pixels_47);
                amount_100 = min_double(row_top_position_13,
                                        amount_99 + amount_2 * (double)value_18 + amount_41 - style_offset_2 - scale_to_screen_pixels_3);
                if (amount_61 < amount_100) {
                    if (is_default_accent_color_2) {
                        vector_2 = (Vec128)0x4032000000000000uLL;
                        vector_2.m128d_f64[0] = AS(double, scale_to_screen_pixels(18.0));
                        draw_filled_round_rect((int64)row_alpha, effect_shape_layer_6, 1.0, amount_135, amount_61, amount_122 - amount_135,
                                               amount_100 - amount_61,
                                               v_blendvpd(vector_2, (Vec128)AS_UINT64((amount_100 - amount_61) * 0.5),
                                                          v_cmpltsd((Vec128)AS_UINT64(amount_100 - amount_61),
                                                                    (Vec128)AS_UINT64(vector_2.m128d_f64[0] + vector_2.m128d_f64[0])))
                                                   .m128d_f64[0],
                                               0xFFFFFF);
                    }
                    while (value_22 < value_18) {
                        amount_42 = (double)value_22 * *((double *)&menu_row_height + 1) + *(double *)&menu_first_row_position;
                        amount_3 = amount_42 - get_style_offset((uint32)value_22) + *(double *)&list_scroll_animation_offset - amount_105;
                        if (amount_61 < amount_3 && scale_to_screen_pixels_35 + amount_3 < amount_100) {
                            value_26 = HIGH32(arg_2);
                            amount_4 = *(double *)&screen_stage_width + *(double *)&menu_side_padding;
                            if (_bittest(&value_26, (uint8)(value_22 + 1))) {
                                amount_118 = *(double *)&screen_stage_width + *(double *)&menu_side_padding;
                                scale_to_screen_pixels_48 = AS(double, scale_to_screen_pixels(44.0));
                                amount_4 = amount_118 + AS(double, scale_to_screen_pixels(14.0)) + scale_to_screen_pixels_48;
                            }
                            draw_accent_bar(row_alpha, effect_shape_layer_8, amount_4, amount_3, amount_122 - amount_4,
                                            scale_to_screen_pixels_35);
                        }
                        ++value_22;
                    }
                }
            }
        }
        effect_shape_layer_2 = effect_shape_layer_6;
    }
    active_theme_id_3 = active_theme_id_5;
    row_alpha_3 = row_alpha;
    value_27 = value_71;
    if (value_72 && active_theme_id_5 == 51) {
        current_screen_stage_width_2 = screen_stage_width;
        amount_74 = *(double *)&screen_stage_height;
        row_top_position_3 = get_row_top_position(visible_row_height_count_4);
        amount_106 = *(double *)&menu_row_height;
        amount_62 = row_top_position_3 + *(double *)&menu_stage_scale - *((double *)&current_screen_stage_width_2 + 1);
        if ((uint32)get_active_theme_id() == 48) {
            amount_5 = *((double *)&menu_row_height + 1);
        } else {
            active_theme_id_4 = get_active_theme_id();
            amount_5 = *(double *)&menu_header_height;
            if (active_theme_id_4 == 51) {
                amount_93 = *(double *)&menu_header_height;
                amount_5 = amount_93 - AS(double, scale_to_screen_pixels(2.0));
            }
        }
        draw_bracket_frame(row_alpha, effect_shape_layer_2, *(double *)&current_screen_stage_width_2,
                           *((double *)&current_screen_stage_width_2 + 1), amount_74, amount_62, amount_106, amount_106 + amount_5);
        if (is_start_panel_shown()) {
            amount_43 = *(double *)&screen_stage_width;
            visible_row_height_count_2 = get_visible_row_height_count((uint32)menu_page_number);
            row_top_position_10 = get_row_top_position(visible_row_height_count_2) + *(double *)&menu_stage_scale;
            scale_to_screen_pixels_32 = AS(double, scale_to_screen_pixels(8.300000000000001)) + row_top_position_10;
            amount_75 = *(double *)&screen_stage_height;
            scale_to_screen_pixels_30 = AS(double, scale_to_screen_pixels(80.0));
            scale_to_screen_pixels_4 = 0.0;
            if (is_start_panel_shown() && (*(uint64 *)0x9200000890))
                scale_to_screen_pixels_4 = AS(double, scale_to_screen_pixels(43.0));
            draw_key_box(row_alpha, effect_shape_layer_2, amount_43, scale_to_screen_pixels_32, amount_75,
                         scale_to_screen_pixels_4 + scale_to_screen_pixels_30);
        }
        goto LABEL_233;
    }
    if (value_72 && active_theme_id_5 == 19) {
        draw_tab_icon_rail(row_alpha, effect_shape_layer_2, visible_row_height_count_4);
        goto LABEL_233;
    }
    if (value_72 && active_theme_id_5 == 13) {
        draw_side_rail_decoration(row_alpha, effect_shape_layer_2, visible_row_height_count_4);
        goto LABEL_233;
    }
    if ((active_theme_id_5 & 0xFFFFFFFE) != 16 || !value_72)
        goto LABEL_233;
    if ((uint32)get_active_theme_id() == 16) {
        draw_pixel_icon_row(row_alpha, effect_shape_layer_2, *(double *)&screen_stage_width, *(double *)&screen_stage_height);
        if ((uint32)is_new_menu_style_active()) {
            amount_44 = *(double *)&screen_stage_width;
            amount_6 = 402.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_6 = 420.0;
            amount_45 = amount_44 - AS(double, scale_to_screen_pixels(amount_6));
            selected_theme_id_4 = get_selected_theme_id();
            amount_46 = amount_45 - AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_4 == 55]));
            amount_7 = 402.0;
            if ((uint32)get_selected_theme_id() != 55)
                amount_7 = 420.0;
            scale_to_screen_pixels_5 = AS(double, scale_to_screen_pixels(amount_7));
            draw_pixel_icon_row(row_alpha, effect_shape_layer_2, amount_46, scale_to_screen_pixels_5);
        }
        visible_row_height_count_3 = visible_row_height_count_4;
        draw_footer_button_icons(row_alpha, visible_row_height_count_4);
        goto LABEL_232;
    }
    is_new_menu_style_active_2 = is_new_menu_style_active();
    amount_8 = *(double *)&screen_stage_width;
    is_new_menu_style_active_4 = is_new_menu_style_active_2;
    amount_9 = *(double *)&screen_stage_width;
    if (is_new_menu_style_active_2) {
        selected_theme_id_5 = get_selected_theme_id();
        amount_76 = amount_8 - AS(double, scale_to_screen_pixels(*((double *)&data_242090 + (selected_theme_id_5 == 55))));
        selected_theme_id_6 = get_selected_theme_id();
        amount_9 = amount_76 - AS(double, scale_to_screen_pixels(data_240f30[selected_theme_id_6 == 55]));
    }
    amount_112 = amount_9;
    amount_63 = amount_8 + *(double *)&screen_stage_height - amount_9;
    amount_113 = amount_9 + amount_63;
    amount_115 = *((double *)&screen_stage_width + 1);
    row_top_position_11 = get_row_top_position(visible_row_height_count_4) + *(double *)&menu_stage_scale;
    scale_to_screen_pixels_46 = AS(double, scale_to_screen_pixels(1.7));
    *(uint64 *)&amount_130 = *(uint128 *)&PUT_DOWN(get_width_scale());
    amount_47 = *(double *)&menu_content_width + *(double *)&menu_content_width;
    scale_to_screen_pixels_44 = AS(double, scale_to_screen_pixels(7.0));
    scale_to_screen_pixels_36 = AS(double, scale_to_screen_pixels(8.0));
    scale_to_screen_pixels_6 = AS(double, scale_to_screen_pixels(14.0));
    set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_6, 1.0, 1444105);
    set_flash_number(&vector_15, amount_112 - scale_to_screen_pixels_44);
    set_flash_number(&vector_16, amount_115 - scale_to_screen_pixels_44);
    set_flash_number(buffer_1, 2.0 * scale_to_screen_pixels_44 + amount_63);
    set_flash_number(buffer_2, 2.0 * scale_to_screen_pixels_44 + row_top_position_11 - amount_115);
    set_flash_number(buffer_3, 2.0 * scale_to_screen_pixels_44 + amount_47);
    set_flash_number(buffer_4, 2.0 * scale_to_screen_pixels_44 + amount_47);
    invoke_flash_method(row_alpha, effect_shape_layer_2, "drawRoundRect", &vector_15, 6u);
    set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_36, 1.0, 16775408);
    invoke_flash_method(row_alpha, effect_shape_layer_2, "drawRoundRect", &vector_15, 6u);
    scale_to_screen_pixels_7 = AS(double, scale_to_screen_pixels(2.0));
    set_line_style(row_alpha, effect_shape_layer_2, scale_to_screen_pixels_7, 1.0, 14857534);
    scale_to_screen_pixels_8 = AS(double, scale_to_screen_pixels(1.5));
    set_flash_number(&vector_15, amount_112 - scale_to_screen_pixels_8);
    scale_to_screen_pixels_9 = AS(double, scale_to_screen_pixels(1.5));
    set_flash_number(&vector_16, amount_115 - scale_to_screen_pixels_9);
    scale_to_screen_pixels_10 = AS(double, scale_to_screen_pixels(3.0));
    set_flash_number(buffer_1, scale_to_screen_pixels_10 + amount_63);
    scale_to_screen_pixels_11 = AS(double, scale_to_screen_pixels(3.0));
    set_flash_number(buffer_2, scale_to_screen_pixels_11 + row_top_position_11 - amount_115);
    scale_to_screen_pixels_12 = AS(double, scale_to_screen_pixels(3.0));
    set_flash_number(buffer_3, scale_to_screen_pixels_12 + amount_47);
    scale_to_screen_pixels_13 = AS(double, scale_to_screen_pixels(3.0));
    set_flash_number(buffer_4, scale_to_screen_pixels_13 + amount_47);
    invoke_flash_method(row_alpha, effect_shape_layer_2, "drawRoundRect", &vector_15, 6u);
    set_line_style(row_alpha, effect_shape_layer_2, 0.0, 0.0, 0);
    begin_shape_fill(row_alpha, effect_shape_layer_2, 0xD81E30u, 1.0);
    scale_to_screen_pixels_45 = AS(double, scale_to_screen_pixels(24.0));
    scale_to_screen_pixels_41 = AS(double, scale_to_screen_pixels(9.0));
    value_28 = 0;
    *((uint64 *)&wide_2 + 1) = 0;
    *(double *)&wide_2 = scale_to_screen_pixels_36 * 0.9;
    amount_128 = scale_to_screen_pixels_36 * 0.5;
    amount_124 = scale_to_screen_pixels_36 * 0.9;
    while (value_28 != 4) {
        amount_10 = amount_112;
        if ((value_28 & 1) != 0)
            amount_10 = amount_115;
        row_top_position_4 = amount_113;
        if ((value_28 & 1) != 0)
            row_top_position_4 = row_top_position_11;
        amount_11 = amount_115 - scale_to_screen_pixels_44;
        if (value_28) {
            amount_11 = scale_to_screen_pixels_44 + row_top_position_11;
            if (value_28 != 2) {
                amount_11 = scale_to_screen_pixels_44 + amount_113;
                if (value_28 != 1)
                    amount_11 = amount_112 - scale_to_screen_pixels_44;
            }
        }
        value_63 = value_28;
        LOW8(value_28) = (value_28 & 1) == 0;
        amount_12 = scale_to_screen_pixels_44 + amount_10 + *(double *)&menu_content_width;
        amount_101 = row_top_position_4 - *(double *)&menu_content_width - scale_to_screen_pixels_44;
        amount_13 = amount_128 + amount_11;
        amount_107 = amount_11 - amount_128;
        vector_13 = (Vec128)AS_UINT64(amount_128 + amount_11);
        vector_14 = (Vec256)v256_pmovsxdq(v_pslld(v_pbroadcastb((Vec128)value_28), 31));
        while (1) {
            amount_14 = amount_12 + scale_to_screen_pixels_41;
            vector_3.m128d_f64[1] = *((double *)&wide_2 + 1);
            vector_3.m128d_f64[0] = *(double *)&wide_2 + amount_12 + scale_to_screen_pixels_41;
            if (amount_101 <= vector_3.m128d_f64[0])
                break;
            amount_15 = amount_12;
            if ((value_63 & 1) != 0) {
                amount_15 = amount_107;
                amount_13 = amount_12;
            }
            amount_16 = *(double *)&wide_2 + amount_12;
            amount_77 = amount_12;
            if ((value_63 & 1) != 0) {
                vector_4 = vector_13;
                amount_17 = amount_107;
                amount_18 = vector_13.m128d_f64[0];
            } else {
                amount_17 = amount_107;
                vector_4 = vector_13;
                amount_18 = amount_16;
                amount_16 = amount_107;
            }
            *(Vec128 *)vector_5.m256d_f64 = v_unpcklpd(vector_4, vector_3);
            vector_5.m256d_f64[2] = 0.0;
            vector_5.m256d_f64[3] = 0.0;
            vector_6.m256d_f64[0] = amount_17;
            vector_6.m256d_f64[1] = amount_17;
            vector_6.m256d_f64[2] = amount_17;
            vector_6.m256d_f64[3] = amount_17;
            vector_7.m256d_f64[0] = amount_14;
            vector_7.m256d_f64[1] = amount_14;
            vector_7.m256d_f64[2] = amount_14;
            vector_7.m256d_f64[3] = amount_14;
            value_29 = 0;
            amount_137 = amount_15;
            amount_138 = amount_13;
            vector_8 = v256_blendpd(v256_blendpd(vector_5, vector_6, 4), vector_7, 8);
            vector_17 =
                (Vec256)v256_permpd((Vec256)v256_blendvpd((Vec256)v256_permpd((Vec256)vector_8, 147), vector_8, (Vec256)vector_14), 147);
            *(double *)buffer_5 = amount_18;
            *(double *)&buffer_5[1] = amount_16;
            while (value_29 != 64) {
                set_flash_number(&vector_15, *(double *)((char *)&amount_137 + value_29));
                set_flash_number(&vector_16, *(double *)((char *)&amount_138 + value_29));
                text = "lineTo";
                if (!value_29)
                    text = "moveTo";
                invoke_flash_method(row_alpha, effect_shape_layer_6, text, &vector_15, 2u);
                value_29 += 16;
            }
            wide_2 = *(uint64 *)&amount_124;
            amount_13 = vector_13.m128d_f64[0];
            row_alpha_3 = row_alpha;
            amount_12 = amount_77 + scale_to_screen_pixels_45;
        }
        value_28 = value_63 + 1;
    }
    effect_shape_layer_4 = effect_shape_layer_6;
    value_30 = 0;
    invoke_flash_method(row_alpha_3, effect_shape_layer_6, "endFill", 0, 0);
    value_31 = 16;
    for (i = 0.0;; i = amount_48 + 1.0) {
        value_32 = (uint8)value_30 / 3u;
        if (value_30 == 9)
            break;
        amount_48 = i;
        value_33 = 15660287;
        value_34 = value_31 - 21 * value_32;
        value_35 = -3 * value_32;
        amount_19 = (i + 0.5) * amount_63;
        if ((value_30 & 1) == 0)
            value_33 = 0xFFFFFF;
        row_alpha_9 = amount_19 / 9.0 + amount_112;
        scale_to_screen_pixels_14 = AS(double, scale_to_screen_pixels(2.0));
        value_36 = (char)(value_30 + value_35);
        effect_shape_layer_4 = effect_shape_layer_6;
        sine_4 = scale_to_screen_pixels_14 * (double)value_36 + scale_to_screen_pixels_14 + scale_to_screen_pixels_44 + row_top_position_11;
        scale_to_screen_pixels_15 = AS(double, scale_to_screen_pixels((double)value_34));
        draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, row_alpha_9, sine_4, amount_63 / 9.0 * 1.7, scale_to_screen_pixels_15,
                            value_33);
        ++value_30;
        value_31 += 7;
    }
    amount_49 = *(double *)&menu_content_width;
    amount_78 = *(double *)&menu_content_width * 0.6 + amount_112;
    amount_108 = amount_115 - AS(double, scale_to_screen_pixels(4.0));
    scale_to_screen_pixels_16 = AS(double, scale_to_screen_pixels(9.0));
    row_alpha_4 = row_alpha;
    draw_filled_rect(row_alpha, effect_shape_layer_4, 0xFFFFFFu, 0.97, amount_78, amount_108, amount_49 * -1.2 + amount_63,
                     scale_to_screen_pixels_16);
    amount_20 = 0.0;
    value_37 = 0;
    value_38 = 0;
    while (value_37 != 56) {
        amount_94 = -2.0 * *(double *)&menu_content_width + amount_63;
        row_alpha_12 = *(double *)&menu_content_width + amount_112 + (amount_20 + 0.5) * amount_94 / 14.0;
        scale_to_screen_pixels_38 = AS(double, scale_to_screen_pixels(4.0)) + amount_115;
        scale_to_screen_pixels_28 = AS(double, scale_to_screen_pixels(2.0)) * (double)(value_38 % 3u) + scale_to_screen_pixels_38;
        scale_to_screen_pixels_17 = AS(double, scale_to_screen_pixels((double)((value_37 & 4) + 12)));
        draw_filled_ellipse(row_alpha, effect_shape_layer_6, 0.97, row_alpha_12, scale_to_screen_pixels_28, amount_94 / 14.0 * 1.25,
                            scale_to_screen_pixels_17, 0xFFFFFF);
        ++value_38;
        value_37 += 4;
        amount_20 = amount_20 + 1.0;
    }
    scale_to_screen_pixels_18 = AS(double, scale_to_screen_pixels(2.0));
    set_line_style(row_alpha, effect_shape_layer_6, scale_to_screen_pixels_18, 1.0, 1060892);
    for (j = 0;; ++j) {
        if (!j) {
            width_scale = AS(Vec128, get_width_scale()).m128d_f64[0];
            amount_50 = *(double *)&menu_top_position;
            amount_109 = amount_50 - AS(double, scale_to_screen_pixels(22.0)) * width_scale;
            goto LABEL_174;
        }
        if (j == 2)
            break;
        row_top_position_8 = get_row_top_position(visible_row_height_count_4);
        amount_109 = row_top_position_8 - AS(double, scale_to_screen_pixels(4.0));
        width_scale = 1.0;
    LABEL_174:
        value_39 = 1;
        amount_95 = 0.0;
        while (value_39 != 49) {
            amount_21 = amount_63 * amount_95 / 48.0;
            amount_95 = amount_95 + 1.0;
            row_alpha_11 = amount_112 + amount_21;
            row_alpha_5 = amount_112 + amount_63 * (double)value_39 / 48.0;
            wave_offset_2 = compute_wave_offset(AS(vec_f4, amount_112 + amount_21), amount_112, amount_63, amount_109, width_scale);
            wave_offset = compute_wave_offset(AS(vec_f4, row_alpha_5), amount_112, amount_63, amount_109, width_scale);
            draw_line(row_alpha, effect_shape_layer_6, row_alpha_11, wave_offset_2, row_alpha_5, wave_offset);
            ++value_39;
        }
    }
    set_line_style(row_alpha, effect_shape_layer_6, 0.0, 0.0, 0);
    amount_119 = amount_130 * scale_to_screen_pixels_46;
    if (is_new_menu_style_active_4) {
        wide_3 = *((uint64 *)&data_242090 + ((uint32)get_selected_theme_id() == 55));
        scale_to_screen_pixels_19 = AS(double, scale_to_screen_pixels(*(double *)&wide_3));
        vector_9.m128d_f64[1] = *((double *)&wide_3 + 1);
        vector_9.m128d_f64[0] = scale_to_screen_pixels_19 * 0.5;
        amount_22 = 1.15;
        *(uint64 *)&amount_23 = *(uint128 *)&PUT_DOWN(
            v_blendvpd(vector_9, (Vec128)(uint64)menu_chrome_height, v_cmpltsd((Vec128)0, (Vec128)(uint64)menu_chrome_height)));
    } else {
        current_screen_stage_height = screen_stage_height;
        amount_24 = *(double *)&screen_stage_height * 0.5;
        amount_79 = *(double *)&screen_stage_height * 0.5;
        flash_member = get_flash_member(row_alpha, 0x92000010D8LL, "textWidth", 0x92000010A8LL);
        amount_22 = 1.55;
        if (flash_member && (*(uint64 *)0x92000010C0) == 5) {
            amount_25 = (*(uint64 *)0x92000010C8);
            if (((uint8) * (uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)0, (Vec128)(*(uint64 *)0x92000010C8))) &
                 (uint8) * (uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)(*(uint64 *)0x92000010C8), (Vec128)(uint64)screen_stage_height)) & 1) ==
                0)
                amount_25 = amount_24;
            scale_to_screen_pixels_19 = *(double *)&current_screen_stage_height;
            amount_23 = amount_25;
        } else {
            scale_to_screen_pixels_19 = *(double *)&current_screen_stage_height;
            amount_23 = amount_79;
        }
    }
    amount_51 = *(double *)&menu_row_height * 0.17 + amount_115;
    row_alpha_10 = amount_23 * 0.06 + (scale_to_screen_pixels_19 - amount_23) * 0.5 + amount_112;
    amount_110 = amount_22 * (*(double *)&menu_row_height / 170.0);
    fill_table_polygon(row_alpha, effect_shape_layer_6, 14163504, &menu_header_data_2c59b0, 6u, 1.0, row_alpha_10, amount_51, amount_110,
                       1.0);
    fill_table_polygon(row_alpha, effect_shape_layer_6, 10489888, &menu_header_data_2c59e0, 4u, 1.0, row_alpha_10, amount_51, amount_110,
                       1.0);
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, row_alpha_10, amount_110 * 10.0 + amount_51, amount_110 * 64.0,
                        amount_110 * 14.0, 0xFFFFFF);
    draw_filled_circle(row_alpha, effect_shape_layer_6, 1.0, amount_110 * 31.0 + row_alpha_10, amount_110 * -6.0 + amount_51,
                       amount_110 * 7.0, 0xFFFFFF);
    value_40 = 0;
    amount_111 = amount_112 + 0.5 * amount_63;
    amount_26 = amount_112;
    while (value_40 != 2) {
        pointer_3 = &amount_138;
        value_41 = 0;
        amount_64 = amount_119 * menu_header_data_242520[value_40 == 0];
        while (value_41 != 10) {
            amount_27 = amount_64;
            if ((value_41 & 1) != 0)
                amount_27 = amount_64 * 0.42;
            amount_52 = amount_27;
            amount_80 = (double)(int)value_41 * 0.6283185 + -1.5707963;
            *(pointer_3 - 1) = amount_27 * compute_sine(amount_80 + 1.570796327) + amount_111;
            ++value_41;
            *pointer_3 = amount_52 * compute_sine(amount_80) + -10.0 * amount_119 + amount_115;
            pointer_3 += 2;
        }
        row_alpha_4 = row_alpha;
        value_42 = 16774064;
        if (!value_40)
            value_42 = 16041282;
        fill_polygon(row_alpha, effect_shape_layer_6, 1.0, value_42, &amount_137, 0xAu);
        amount_26 = amount_112;
        ++value_40;
    }
    row_alpha_6 = amount_119 * 4.0 + amount_26;
    amount_81 = amount_119 * 26.0 + amount_115;
    fill_table_polygon(row_alpha_4, effect_shape_layer_6, 14262811, &menu_header_data_2c5a00, 9u, 1.0, row_alpha_6, amount_81, amount_119,
                       1.0);
    fill_table_polygon(row_alpha_4, effect_shape_layer_6, 16769162, &menu_header_data_2c5a50, 4u, 0.85, row_alpha_6, amount_81, amount_119,
                       1.0);
    draw_filled_ellipse(row_alpha_4, effect_shape_layer_6, 1.0, row_alpha_6, amount_119 * 20.0 + amount_81, amount_119 * 50.0,
                        amount_119 * 8.0, 9067018);
    draw_filled_circle(row_alpha_4, effect_shape_layer_6, 1.0, row_alpha_6, amount_119 * 26.0 + amount_81, amount_119 * 6.0, 6964232);
    draw_header_mascot(row_alpha_4, effect_shape_layer_6, row_alpha_6, amount_119 * -26.0 + amount_81, amount_119);
    amount_82 = amount_119 * 27.0;
    row_alpha_7 = amount_119 * -4.0 + amount_113;
    sine_6 = amount_119 * 30.0 + amount_115;
    draw_filled_circle(row_alpha_4, effect_shape_layer_6, 1.0, row_alpha_7, sine_6, amount_119 * 27.0, 2001978);
    for (k = -20; k != 30; k += 10) {
        amount_28 = (double)k * amount_119;
        vector_10.m128d_f64[1] = *((double *)&wide_1 + 1);
        vector_10.m128d_f64[0] = amount_82 * amount_82 - amount_28 * amount_28;
        amount_29 = sqrt(vector_10.m128d_f64[0]);
        draw_filled_ellipse((int64)row_alpha_4, effect_shape_layer_6, 1.0, row_alpha_7, amount_28 + sine_6,
                            AS_DOUBLE(*(uint128 *)&PUT_DOWN(v_cmpltsd((Vec128)0, vector_10)) & AS_UINT64((amount_29 + amount_29) * 0.96)),
                            amount_119 * 4.5, 6081354);
    }
    draw_filled_circle(row_alpha_4, effect_shape_layer_6, 0.55, amount_119 * -9.0 + row_alpha_7, amount_119 * -10.0 + sine_6,
                       amount_119 * 5.0, 0xFFFFFF);
    amount_83 = sine_6 - amount_82;
    draw_filled_rect(row_alpha_4, effect_shape_layer_6, 0xE2B53Eu, 1.0, amount_119 * -7.0 + row_alpha_7, amount_119 * -6.0 + amount_83,
                     amount_119 * 14.0, amount_119 * 8.0);
    draw_header_mascot(row_alpha_4, effect_shape_layer_6, row_alpha_7, amount_119 * -12.0 + amount_83, amount_119);
    scale_to_screen_pixels_20 = AS(double, scale_to_screen_pixels(1.7));
    scale_to_screen_pixels_21 = scale_to_screen_pixels_20;
    if (*(double *)&menu_stage_scale == 0.0) {
        amount_72 = scale_to_screen_pixels_20 * 0.55;
        scale_to_screen_pixels_22 = AS(double, scale_to_screen_pixels(20.0));
        amount_112 = amount_112 - scale_to_screen_pixels_22;
        amount_114 = amount_113 + scale_to_screen_pixels_22;
        scale_to_screen_pixels_23 = AS(double, scale_to_screen_pixels(12.0));
        amount_30 = amount_114;
        scale_to_screen_pixels_21 = amount_72;
        row_top_position_5 = row_top_position_11 + scale_to_screen_pixels_23;
    } else {
        amount_30 = amount_113;
        row_top_position_5 = row_top_position_11;
    }
    value_43 = 0;
    amount_136 = scale_to_screen_pixels_21 * 6.0 + amount_30;
    amount_131 = scale_to_screen_pixels_21 * -6.0 + amount_112;
    amount_126 = scale_to_screen_pixels_21 * 5.0 + row_top_position_5;
    amount_127 = scale_to_screen_pixels_21 * 2.2;
    amount_121 = scale_to_screen_pixels_21 * 20.0;
    vector_11.m128d_f64[0] = 1.0;
    vector_11.m128d_f64[1] = 1.0;
    row_top_position_12 = row_top_position_5;
    scale_to_screen_pixels_33 = scale_to_screen_pixels_21;
    while (value_43 != 2) {
        value_44 = 0;
        shifted_accent_color_2 = 1993522;
        value_67 = value_43;
        amount_116 = amount_131;
        value_45 = value_43 == 0;
        if (value_45)
            shifted_accent_color_2 = 1728044;
        else
            amount_116 = amount_136;
        LOW8(value_44) = value_45;
        amount_129 = (double)(2 * value_44 - 1);
        set_line_style(row_alpha, effect_shape_layer_6, amount_127, 1.0, shifted_accent_color_2);
        for (m = 0; m != 2; ++m) {
            value_46 = 8 * (m == 0);
            amount_53 = *(double *)((char *)&menu_header_data_240ec0 + value_46);
            sine_3 = compute_sine(amount_53 + 1.570796327) * amount_129;
            sine = compute_sine(amount_53);
            vector_12.m128d_f64[0] = 0.45;
            vector_12.m128d_f64[1] = 0.45;
            amount_31 = scale_to_screen_pixels_33 * *(double *)((char *)&menu_header_data_2418b0 + value_46);
            value_47 = 12;
            amount_32 = amount_31 * v_blendvpd(vector_12, vector_11, v_cmpneqsd((Vec128)0, (Vec128)(uint64)menu_stage_scale)).m128d_f64[0];
            amount_133 = sine * amount_32;
            amount_120 = sine_3 * amount_32;
            amount_125 = sine * 0.5 + sine_3 * 0.86;
            amount_102 = 0.5 * sine - sine_3 * 0.86;
            amount_33 = 1.0;
            amount_123 = sine_3 * 0.5 + sine * 0.86 * amount_129 * AS_DOUBLE(*(uint64 *)&amount_129 ^ 0x8000000000000000LL);
            amount_96 = 0.5 * sine_3 + sine * 0.86;
            while (1) {
                value_7 = value_47-- == 0;
                if (value_7)
                    break;
                amount_84 = (amount_33 / -14.0 + 1.1) * amount_121;
                draw_line((int64)row_alpha, effect_shape_layer_6, amount_33 * amount_120 / 12.0 + amount_116,
                          amount_33 * amount_133 / 12.0 + amount_126, amount_84 * amount_123 + amount_33 * amount_120 / 12.0 + amount_116,
                          amount_84 * amount_125 + amount_33 * amount_133 / 12.0 + amount_126);
                draw_line((int64)row_alpha, effect_shape_layer_6, amount_33 * amount_120 / 12.0 + amount_116,
                          amount_33 * amount_133 / 12.0 + amount_126, amount_84 * amount_96 + amount_33 * amount_120 / 12.0 + amount_116,
                          amount_84 * amount_102 + amount_33 * amount_133 / 12.0 + amount_126);
                amount_33 = amount_33 + 1.0;
            }
        }
        set_line_style(row_alpha, effect_shape_layer_6, 0.0, 0.0, 0);
        row_top_position_5 = row_top_position_12;
        scale_to_screen_pixels_21 = scale_to_screen_pixels_33;
        value_43 = value_67 + 1;
    }
    row_alpha_3 = row_alpha;
    effect_shape_layer_5 = effect_shape_layer_6;
    amount_134 = scale_to_screen_pixels_21 * 18.0;
    row_alpha_8 = scale_to_screen_pixels_21 * -2.0 + amount_112;
    sine_2 = scale_to_screen_pixels_21 * -22.0 + row_top_position_5;
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, row_alpha_8, scale_to_screen_pixels_21 + sine_2,
                        scale_to_screen_pixels_21 * 62.0, scale_to_screen_pixels_21 * 18.0, 9061650);
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, row_alpha_8, sine_2, scale_to_screen_pixels_33 * 60.0,
                        scale_to_screen_pixels_33 * 15.0, 11887901);
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, scale_to_screen_pixels_33 * -10.0 + row_alpha_8,
                        scale_to_screen_pixels_33 * 26.0 + sine_2, scale_to_screen_pixels_33 * 15.0, scale_to_screen_pixels_33 * 36.0,
                        11887901);
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, scale_to_screen_pixels_33 * 10.0 + row_alpha_8,
                        scale_to_screen_pixels_33 * 26.0 + sine_2, scale_to_screen_pixels_33 * 15.0, scale_to_screen_pixels_33 * 36.0,
                        11887901);
    draw_filled_ellipse(row_alpha, effect_shape_layer_6, 1.0, row_alpha_8, scale_to_screen_pixels_33 * 6.0 + sine_2,
                        scale_to_screen_pixels_33 * 32.0, scale_to_screen_pixels_33 * 40.0, 11887901);
    draw_filled_circle(row_alpha, effect_shape_layer_6, 1.0, row_alpha_8, scale_to_screen_pixels_33 * -22.0 + sine_2,
                       scale_to_screen_pixels_33 * 15.0, 11887901);
    draw_filled_circle(row_alpha, effect_shape_layer_6, 0.55, scale_to_screen_pixels_33 * -5.0 + row_alpha_8,
                       scale_to_screen_pixels_33 * -26.0 + sine_2, scale_to_screen_pixels_33 * 6.0, 14124346);
    set_line_style(row_alpha, effect_shape_layer_6, amount_127, 1.0, 0xFFFFFF);
    value_48 = -1;
    value_49 = -25;
    value_50 = -3;
    value_51 = -22;
    while (value_48 <= 1) {
        scale_to_screen_pixels_24 = scale_to_screen_pixels_33;
        value_52 = 0;
        value_53 = value_49;
        value_65 = value_51;
        value_62 = value_49;
        while (value_52 != 3) {
            draw_line((int64)row_alpha, effect_shape_layer_6, scale_to_screen_pixels_24 * (double)value_51 + row_alpha_8,
                      sine_2 - (double)(8 * (value_52 & 1) - 4) * scale_to_screen_pixels_33,
                      (double)value_53 * scale_to_screen_pixels_33 + row_alpha_8,
                      (double)(8 * (value_52 & 1) - 4) * scale_to_screen_pixels_33 + sine_2);
            scale_to_screen_pixels_24 = scale_to_screen_pixels_33;
            ++value_52;
            value_53 += value_50;
            value_51 += value_50;
        }
        row_alpha_3 = row_alpha;
        effect_shape_layer_5 = effect_shape_layer_6;
        draw_line(row_alpha, effect_shape_layer_6, scale_to_screen_pixels_24 * (double)(6 * value_48) + row_alpha_8,
                  scale_to_screen_pixels_33 * 40.0 + sine_2, scale_to_screen_pixels_24 * (double)(14 * value_48) + row_alpha_8,
                  scale_to_screen_pixels_33 * 40.0 + sine_2);
        value_48 += 2;
        value_50 += 6;
        value_49 = value_62 + 50;
        value_51 = value_65 + 44;
    }
    draw_line(row_alpha_3, effect_shape_layer_5, scale_to_screen_pixels_33 * -6.0 + row_alpha_8, scale_to_screen_pixels_33 * -17.0 + sine_2,
              row_alpha_8, scale_to_screen_pixels_33 * -14.0 + sine_2);
    draw_line(row_alpha_3, effect_shape_layer_5, row_alpha_8, scale_to_screen_pixels_33 * -14.0 + sine_2,
              6.0 * scale_to_screen_pixels_33 + row_alpha_8, scale_to_screen_pixels_33 * -17.0 + sine_2);
    value_54 = 0;
    set_line_style(row_alpha_3, effect_shape_layer_5, 0.0, 0.0, 0);
    begin_shape_fill(row_alpha_3, effect_shape_layer_5, 0xFFFFFFu, 1.0);
    amount_65 = scale_to_screen_pixels_33 * 2.6;
    while (value_54 != 27) {
        add_circle_to_shape(row_alpha_3, effect_shape_layer_5, row_alpha_8,
                            (double)value_54 * scale_to_screen_pixels_33 + scale_to_screen_pixels_33 * 2.0 + sine_2, amount_65);
        value_54 += 9;
    }
    invoke_flash_method(row_alpha_3, effect_shape_layer_5, "endFill", 0, 0);
    begin_shape_fill(row_alpha_3, effect_shape_layer_5, 0x2A1408u, 1.0);
    add_circle_to_shape(row_alpha_3, effect_shape_layer_5, scale_to_screen_pixels_33 * -5.0 + row_alpha_8,
                        scale_to_screen_pixels_33 * -25.0 + sine_2, scale_to_screen_pixels_33 * 2.4);
    add_circle_to_shape(row_alpha_3, effect_shape_layer_5, scale_to_screen_pixels_33 * 5.0 + row_alpha_8,
                        scale_to_screen_pixels_33 * -25.0 + sine_2, scale_to_screen_pixels_33 * 2.4);
    invoke_flash_method(row_alpha_3, effect_shape_layer_5, "endFill", 0, 0);
    amount_85 = scale_to_screen_pixels_33 * -8.0 + sine_2;
    fill_table_polygon(row_alpha_3, effect_shape_layer_6, 14163504, &menu_header_data_2c5a70, 3u, 1.0, row_alpha_8, amount_85,
                       scale_to_screen_pixels_33, 1.0);
    fill_table_polygon(row_alpha_3, effect_shape_layer_6, 14163504, &menu_header_data_2c5a70, 3u, 1.0, row_alpha_8, amount_85,
                       scale_to_screen_pixels_33, -1.0);
    row_alpha_13 = scale_to_screen_pixels_33 * 40.0 + amount_112;
    amount_54 = scale_to_screen_pixels_33 * 2.0 + row_top_position_12;
    fill_table_polygon(row_alpha_3, effect_shape_layer_6, 1337646, &menu_header_data_2c5a90, 0xAu, 1.0, row_alpha_13, amount_54,
                       scale_to_screen_pixels_33, 1.0);
    fill_table_polygon(row_alpha_3, effect_shape_layer_6, 1801528, &menu_header_data_2c5a90, 0xAu, 1.0, row_alpha_13, amount_54,
                       scale_to_screen_pixels_33, -1.0);
    for (n = -7; n != 14; n += 7) {
        value_55 = 1;
        if (!n)
            value_55 = 7;
        draw_filled_circle(row_alpha_3, effect_shape_layer_6, 1.0, scale_to_screen_pixels_33 * (double)n + row_alpha_13,
                           amount_54 - scale_to_screen_pixels_33 * (double)value_55, scale_to_screen_pixels_33 * 6.0, 14163504);
    }
    draw_filled_circle(row_alpha_3, effect_shape_layer_6, 0.6, scale_to_screen_pixels_33 * -9.0 + row_alpha_13,
                       scale_to_screen_pixels_33 * -4.0 + amount_54, scale_to_screen_pixels_33 * 1.8, 0xFFFFFF);
    row_alpha_14 = scale_to_screen_pixels_33 * -2.0 + amount_30;
    sine_5 = scale_to_screen_pixels_33 * -4.0 + row_top_position_12;
    scale_to_screen_pixels_25 = AS(double, scale_to_screen_pixels(3.0));
    set_line_style(row_alpha_3, effect_shape_layer_6, scale_to_screen_pixels_25, 1.0, 5913114);
    draw_line(row_alpha_3, effect_shape_layer_6, scale_to_screen_pixels_33 * -20.0 + row_alpha_14,
              scale_to_screen_pixels_33 * -30.0 + sine_5, scale_to_screen_pixels_33 * -44.0 + row_alpha_14,
              scale_to_screen_pixels_33 * -48.0 + sine_5);
    amount_55 = scale_to_screen_pixels_33 * -46.0 + sine_5;
    draw_line(row_alpha_3, effect_shape_layer_6, scale_to_screen_pixels_33 * 20.0 + row_alpha_14,
              scale_to_screen_pixels_33 * -30.0 + sine_5, scale_to_screen_pixels_33 * 44.0 + row_alpha_14, amount_55);
    value_56 = 0;
    set_line_style(row_alpha_3, effect_shape_layer_6, 0.0, 0.0, 0);
    draw_filled_circle(row_alpha_3, effect_shape_layer_6, 1.0, row_alpha_14, sine_5, scale_to_screen_pixels_33 * 28.0, 16054527);
    draw_filled_circle(row_alpha_3, effect_shape_layer_6, 1.0, row_alpha_14, scale_to_screen_pixels_33 * -42.0 + sine_5,
                       scale_to_screen_pixels_33 * 19.0, 16054527);
    draw_filled_circle(row_alpha_3, effect_shape_layer_6, 0.6, scale_to_screen_pixels_33 * 10.0 + row_alpha_14,
                       scale_to_screen_pixels_33 * 8.0 + sine_5, scale_to_screen_pixels_33 * 14.0, 13227754);
    begin_shape_fill(row_alpha_3, effect_shape_layer_6, 0x111111u, 1.0);
    add_circle_to_shape(row_alpha_3, effect_shape_layer_6, scale_to_screen_pixels_33 * -6.0 + row_alpha_14, amount_55, amount_65);
    add_circle_to_shape(row_alpha_3, effect_shape_layer_6, scale_to_screen_pixels_33 * 6.0 + row_alpha_14, amount_55, amount_65);
    value_27 = value_71;
    while (value_56 != 30) {
        add_circle_to_shape(row_alpha_3, effect_shape_layer_6, row_alpha_14,
                            (double)value_56 * scale_to_screen_pixels_33 + scale_to_screen_pixels_33 * -12.0 + sine_5, amount_65);
        value_56 += 10;
    }
    invoke_flash_method(row_alpha_3, effect_shape_layer_6, "endFill", 0, 0);
    fill_table_polygon(row_alpha_3, effect_shape_layer_6, 15763996, &menu_header_data_2c5ae0, 3u, 1.0,
                       scale_to_screen_pixels_33 + row_alpha_14, scale_to_screen_pixels_33 * -40.0 + sine_5, scale_to_screen_pixels_33,
                       1.0);
    draw_filled_rect(row_alpha_3, effect_shape_layer_6, 0xC8142Au, 1.0, scale_to_screen_pixels_33 * -18.0 + row_alpha_14,
                     scale_to_screen_pixels_33 * -26.0 + sine_5, scale_to_screen_pixels_33 * 36.0, scale_to_screen_pixels_33 * 7.0);
    draw_filled_rect(row_alpha_3, effect_shape_layer_6, 0xA01020u, 1.0, scale_to_screen_pixels_33 * 8.0 + row_alpha_14,
                     scale_to_screen_pixels_33 * -22.0 + sine_5, scale_to_screen_pixels_33 * 7.0, amount_134);
    visible_row_height_count_3 = visible_row_height_count_4;
LABEL_232:
    menu_header_int_31c8b8 = visible_row_height_count_3;
    menu_header_long_31c8a0 = menu_layout_revision_value;
    active_theme_id_3 = active_theme_id_5;
    menu_header_int_31c8bc = (*(uint64 *)0x92000008A4) != 0;
    menu_header_long_31c8a8 = screen_stage_width;
    menu_header_int_31c8c0 = menu_layout_generation;
LABEL_233:
    if (!value_68 && *(uint64 *)value_69 == 0x52554C4258464748LL && AT(uint32, value_69, 728)) {
        if (value_66) {
            value_57 =
                *(uint128 *)&PUT_DOWN(v_cmpeqsd((Vec128)(uint64)menu_header_long_31c8a0, (Vec128)(uint64)menu_layout_revision_value)) & 1;
            amount_34 = *(double *)&screen_stage_width - *(double *)&menu_header_long_31c8a8;
            if (*(double *)&menu_header_long_31c8a0 != *(double *)&menu_layout_revision_value)
                amount_34 = 0.0;
        } else {
            value_57 = 0;
            amount_34 = 0.0;
        }
        set_flash_property(row_alpha_3, value_27, "x", 5u, *(int64 *)&amount_34);
        amount_35 = 0.0;
        if (value_57)
            amount_35 = *((double *)&screen_stage_width + 1) - *((double *)&menu_header_long_31c8a8 + 1);
        set_flash_property(row_alpha_3, value_27, "y", 5u, *(int64 *)&amount_35);
        active_theme_id_3 = active_theme_id_5;
    }
    scrollbar_objects = get_scrollbar_objects();
    scrollbar_objects_2 = scrollbar_objects;
    if (scrollbar_objects && AT(uint32, scrollbar_objects, 224))
        set_flash_property(row_alpha_3, scrollbar_objects + 200, "visible", 2u, (arg_1 != 0) & (uint8)(active_theme_id_3 == 11));
    if (arg_1 && (*(uint64 *)0x92000027F8)) {
        if (active_theme_id_3 == 12) {
            current_screen_stage_width_3 = screen_stage_width;
            amount_86 = *(double *)&screen_stage_height;
            row_top_position_9 = get_row_top_position(visible_row_height_count_4) + *(double *)&menu_stage_scale -
                                 *((double *)&current_screen_stage_width_3 + 1);
            is_new_menu_style_active_3 = is_new_menu_style_active();
            draw_dashed_outline(row_alpha, 0x92000027E0LL, is_new_menu_style_active_3 ^ 1, *(double *)&current_screen_stage_width_3,
                                *((double *)&current_screen_stage_width_3 + 1), amount_86, row_top_position_9);
        } else if (active_theme_id_3 == 11) {
            draw_header_sparkles((int64)row_alpha, 0x92000027E0LL, 3 * visible_row_height_count_4, *(double *)&screen_stage_width,
                                 *(double *)&menu_first_row_position, *(double *)&screen_stage_height, *((double *)&menu_row_height + 1));
            if (scrollbar_objects_2 && (pointer_4 = (double *)(scrollbar_objects_2 + 200), value_58 = scrollbar_objects_2 + 248,
                                        (uint32)ensure_shape_layer(row_alpha, pointer_4, value_58, 0x92000027B0LL)))
                invoke_flash_method(row_alpha, value_58, "clear", 0, 0);
            else
                value_58 = 0x92000027E0LL;
            shifted_accent_color_5 = get_shifted_accent_color(37);
            scale_to_screen_pixels_37 = AS(double, scale_to_screen_pixels(34.0));
            amount_57 = *(double *)&screen_stage_width + *(double *)&screen_stage_height;
            amount_103 = amount_57 - AS(double, scale_to_screen_pixels(4.0)) - scale_to_screen_pixels_37;
            scale_to_screen_pixels_42 = AS(double, scale_to_screen_pixels(10.0));
            value_61 = 0;
            amount_58 = 0.0;
            while ((visible_row_height_count_4 & ~(visible_row_height_count_4 >> 31)) != value_61) {
                amount_90 = *(double *)&menu_first_row_position;
                amount_70 = *((double *)&menu_row_height + 1);
                style_offset = get_style_offset(value_61);
                amount_66 = *(double *)&list_scroll_animation_offset;
                if ((uint32)get_menu_row((char **)(uint32)menu_page_number, value_61 + menu_scroll_top_index, &amount_137, &vector_15) &&
                    LOW8(amount_137) == 1) {
                    amount_71 = amount_70 * 0.5 + amount_70 * amount_58 + amount_90 - style_offset + amount_66;
                    draw_quad(row_alpha, value_58, shifted_accent_color_5, 1, 1.0, amount_71, amount_103,
                              AS_DOUBLE(*(uint64 *)&scale_to_screen_pixels_42 ^ 0x8000000000000000LL),
                              scale_to_screen_pixels_42 + scale_to_screen_pixels_42, 0.0, scale_to_screen_pixels_37);
                    blend_colors_2 = blend_colors(shifted_accent_color_5, 0xA2A30u, 0.55);
                    draw_quad(row_alpha, value_58, blend_colors_2, 1, 1.0, amount_71, amount_103, 0.0, scale_to_screen_pixels_42, 0.0,
                              scale_to_screen_pixels_37);
                }
                ++value_61;
                amount_58 = amount_58 + 1.0;
            }
        } else if (active_theme_id_3 != 18 || menu_bitmap_target) {
            switch (active_theme_id_5) {
            case 1:
                current_screen_stage_width_5 = screen_stage_width;
                amount_92 = *(double *)&screen_stage_height;
                row_top_position_7 = get_row_top_position(visible_row_height_count_4);
                draw_side_bars(row_alpha, 0x92000027E0LL, *(double *)&current_screen_stage_width_5,
                               *((double *)&current_screen_stage_width_5 + 1), amount_92, row_top_position_7);
                break;
            case 14:
                current_screen_stage_width_4 = screen_stage_width;
                amount_91 = *(double *)&screen_stage_height;
                row_top_position_6 = get_row_top_position(visible_row_height_count_4);
                draw_divider_lines(row_alpha, 0x92000027E0LL, *(double *)&current_screen_stage_width_4,
                                   *((double *)&current_screen_stage_width_4 + 1), amount_91, row_top_position_6);
                break;
            case 54:
                draw_alternate_side_panel(row_alpha, 0x92000027E0LL, visible_row_height_count_4);
                break;
            case 52:
                draw_side_scroll_indicator(row_alpha, 0x92000027E0LL, visible_row_height_count_4);
                break;
            }
        } else {
            value_59 = 0;
            amount_56 = 0.0;
            value_60 = visible_row_height_count_4 & ~(visible_row_height_count_4 >> 31);
            while (value_60 != value_59) {
                if ((uint32)get_menu_row((char **)(uint32)menu_page_number, value_59 + menu_scroll_top_index, buffer_8, &vector_15) &&
                    buffer_8[0] == 2) {
                    amount_67 = *((double *)&menu_row_height + 1);
                    amount_87 = *((double *)&menu_row_height + 1) * amount_56 + *(double *)&menu_first_row_position;
                    amount_88 = amount_67 * 0.5 + amount_87 - get_style_offset(value_59) + *(double *)&list_scroll_animation_offset;
                    amount_68 = *(double *)&menu_right_edge;
                    amount_69 = amount_68 - AS(double, scale_to_screen_pixels(56.5));
                    scale_to_screen_pixels_40 = AS(double, scale_to_screen_pixels(42.0));
                    amount_89 = amount_88 - AS(double, scale_to_screen_pixels(16.5));
                    scale_to_screen_pixels_31 = AS(double, scale_to_screen_pixels(33.0));
                    scale_to_screen_pixels_26 = AS(double, scale_to_screen_pixels(3.0));
                    set_flash_number(&amount_137, scale_to_screen_pixels_26);
                    shifted_accent_color_3 = get_shifted_accent_color(35);
                    set_flash_number(buffer_5, (double)shifted_accent_color_3);
                    set_flash_number(buffer_6, 0.78);
                    invoke_flash_method(row_alpha, 0x92000027E0LL, "lineStyle", &amount_137, 3u);
                    set_flash_number(&amount_137, amount_69);
                    set_flash_number(buffer_5, amount_89);
                    set_flash_number(buffer_6, scale_to_screen_pixels_40);
                    set_flash_number(buffer_7, scale_to_screen_pixels_31);
                    invoke_flash_method(row_alpha, 0x92000027E0LL, "drawRect", &amount_137, 4u);
                    if (*pointer_5) {
                        scale_to_screen_pixels_27 = AS(double, scale_to_screen_pixels(4.0));
                        set_flash_number(&amount_137, scale_to_screen_pixels_27);
                        shifted_accent_color_4 = get_shifted_accent_color(34);
                        set_flash_number(buffer_5, (double)shifted_accent_color_4);
                        set_flash_number(buffer_6, 0.78);
                        invoke_flash_method(row_alpha, 0x92000027E0LL, "lineStyle", &amount_137, 3u);
                        set_flash_number(&amount_137, 0.2 * scale_to_screen_pixels_40 + amount_69);
                        set_flash_number(buffer_5, scale_to_screen_pixels_31 * 0.52 + amount_89);
                        invoke_flash_method(row_alpha, 0x92000027E0LL, "moveTo", &amount_137, 2u);
                        set_flash_number(&amount_137, scale_to_screen_pixels_40 * 0.42 + amount_69);
                        set_flash_number(buffer_5, scale_to_screen_pixels_31 * 0.78 + amount_89);
                        invoke_flash_method(row_alpha, 0x92000027E0LL, "lineTo", &amount_137, 2u);
                        set_flash_number(&amount_137, scale_to_screen_pixels_40 * 0.82 + amount_69);
                        set_flash_number(buffer_5, scale_to_screen_pixels_31 * 0.2 + amount_89);
                        invoke_flash_method(row_alpha, 0x92000027E0LL, "lineTo", &amount_137, 2u);
                    }
                    invoke_flash_method(row_alpha, 0x92000027E0LL, "lineStyle", 0, 0);
                    value_60 = visible_row_height_count_4 & ~(visible_row_height_count_4 >> 31);
                }
                ++value_59;
                amount_56 = amount_56 + 1.0;
            }
        }
    }
}

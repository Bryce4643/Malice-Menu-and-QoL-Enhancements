// ============================================================================
//  Television
//  The in-game television: taking it over, the media screen and its audio.
//
//  In this file:
//    Takeover And Commands                        5
//    Screen And Media                             14
//    Audio And Movies                             5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Takeover And Commands
// ============================================================================

// Writes a command to the AirPlay mailbox and logs the outcome. Careful: this C does not know where the original
// gets rax from; the ELF uses the exact code.
int64 send_airplay_command(int64 arg_1) {
    int64 helper_shared_block, value_1;
    const char *text;
    int32 buffer_1[16];

    helper_shared_block = get_helper_shared_block();
    if (helper_shared_block) {
        AT(uint32, helper_shared_block, 80) = arg_1;
        atomic_or(buffer_1, 0);
        ++AT(uint32, helper_shared_block, 76);
        text = "sent";
        if ((media_player_feature_bits & 2) == 0)
            text = "nobody listening";
    } else {
        text = "no box";
    }
    return write_log_line("airplay: command %d -> %s", arg_1, text);
}

// Gives all TVs back to the game.
int64 stop_tv_takeover() {
    int64 current_movie_audio_context, value_1;
    uint32 buffer_1[3];

    current_movie_audio_context = movie_audio_context;
    if (is_tv_takeover_pending || is_tv_takeover_active == 2)
        write_log_line("tvt: off, %u TV(s) back to the game", is_tv_takeover_pending);
    is_tv_takeover_active = (uint32)update_tv_takeover(0, buffer_1, &value_1) != 0;
    hook_movie_audio(current_movie_audio_context, 0);
    is_screen_video_wanted = 0;
    return free_unused_tv_views();
}

extern _UNKNOWN loc_7;

// Takes over or gives back in game TVs to show the menu's picture.
// LEOSTRIP: removed (TV: took over the game's TVs to show Leonida M3U / movies).
int64 update_tv_takeover(int arg_1, uint32 *pointer_1, uint64 *pointer_2) {
    return 0;
}

// Releases TV texture views after they have been idle.
int64 free_unused_tv_views(void) {
    int64 result, i, value_1;
    uint64 **current_tv_texture_views;
    uint64 *pointer_1;

    result = (uint32)(menu_frame_counter - television_int_302660);
    if ((uint32)result >= 0x78) {
        result = (int64)find_tv_record(0);
        if (!result) {
            current_tv_texture_views = (uint64 **)&tv_texture_views;
            for (i = 0; i != 3; ++i) {
                pointer_1 = *current_tv_texture_views;
                if (*current_tv_texture_views) {
                    value_1 = pointer_1[1];
                    *current_tv_texture_views = 0;
                    if ((uint32)is_valid_pointer(value_1))
                        game_1087990(value_1);
                    pointer_1[1] = 0;
                    (*(void (**)(uint64 *))(*pointer_1 + 8LL))(pointer_1);
                    result = write_log_line("tvt: view %d %x freed", i, (uint32)pointer_1);
                }
                ++current_tv_texture_views;
            }
        }
    }
    return result;
}

// Finds the menu's record, or a free one, in a game table.
uint32 *find_tv_record(int arg_1) {
    int64 value_1;
    uint32 *value_2;
    uint32 *result;

    if ((*(uint64 *)GAME_C31593C) != 10)
        return 0;
    value_1 = 0;
    value_2 = 0;
    while (value_1 != 1440) {
        result = (uint32 *)(value_1 + GAME_C315940);
        if (AT(uint32, value_1, GAME_C315940) == 1279610708)
            return result;
        if (!value_2) {
            if (*result || AT(uint16, value_1, 204560708) != 0xFFFF || AT(uint16, value_1, 204560821) || AT(uint64, value_1, 204560776)) {
                value_2 = 0;
            } else {
                if (AT(uint64, value_1, 204560792))
                    result = 0;
                value_2 = result;
            }
        }
        value_1 += 144;
    }
    if (!arg_1)
        return 0;
    return value_2;
}

// ============================================================================
//  Screen And Media
// ============================================================================

// Returns the television block in shared memory if its magic matches.
int64 get_television_shared_block(void) {
    int64 result;

    result = 0;
    if ((*(uint64 *)0x9200000800) && (*(uint64 *)0x9200000800) != -65408) {
        result = 0;
        if (*(uint32 *)((*(uint64 *)0x9200000800) + 65408LL) == 827151956)
            return (*(uint64 *)0x9200000800) + 65408LL;
    }
    return result;
}

// Checks the magic, version and size limits of a shared header.
int64 is_media_header_valid(int64 arg_1) {
    int64 result;

    result = 0;
    if (*(uint32 *)arg_1 == 1397577300 && AT(uint32, arg_1, 4) == 2 && (AT(uint8, arg_1, 24) & 1) == 0 && AT(uint32, arg_1, 28) <= 0x800u)
        return AT(uint32, arg_1, 32) < 0x41u;
    return result;
}

// Returns an entry's count from the television block if below 64.
int64 get_screen_entry_count(uint32 arg_1) {
    uint16 value_1;

    value_1 = 0;
    if (*(uint16 *)(television_shared_data + ((uint64)arg_1 << 6) + 10292) < 0x40u)
        return *(uint16 *)(television_shared_data + ((uint64)arg_1 << 6) + 10292);
    return value_1;
}

// Checks the television block was updated in the last three seconds.
int64 is_television_feed_alive(void) {
    int64 result;

    result = 0;
    if (television_shared_data) {
        if (AT(uint32, television_shared_data, 4096) == 1397577300)
            return (uint32)(menu_frame_counter - int_2f2ed4) < 0xB4;
    }
    return result;
}

// Returns the instruction text for using a TV.
const char *get_television_hint(void) {
    const char *text;
    const char *result;

    if (is_screen_video_wanted && !are_screen_buffers_ready())
        return "Keep the menu open a moment";
    text = 0;
    if (!is_tv_takeover_active)
        text = "Stand near a TV that is on";
    result = "L2 at TV, right after Weazel";
    if (is_tv_takeover_active != 1)
        return text;
    return result;
}

// Checks all three screen textures can be found.
int64 are_screen_buffers_ready(void) {
    int value_1;
    uint32 value_2;
    int64 screen_texture_buffer, value_3;
    uint32 buffer_1[7];

    value_1 = 0;
    do {
        value_2 = value_1;
        if (value_1 == 3)
            break;
        screen_texture_buffer = get_screen_texture_buffer(value_1, &value_3, buffer_1);
        value_1 = value_2 + 1;
    } while (screen_texture_buffer);
    return value_2 >= 3;
}

// Validates a screen texture and returns its data pointer and pitch.
int64 get_screen_texture_buffer(int arg_1, uint64 *pointer_1, uint32 *pointer_2) {
    int64 value_1, value_2, value_4, value_6;
    uint32 value_3, value_5, value_7;
    uint64 *pointer_3;
    int64 *pointer_4;

    value_1 = screen_texture_buffers[arg_1];
    if (value_1)
        pointer_3 = *(uint64 **)(value_1 + 16);
    else
        pointer_3 = 0;
    if (!(uint32)is_valid_pointer(pointer_3))
        return 0;
    if (*pointer_3 != GAME_A7E5C50)
        return 0;
    pointer_4 = (int64 *)pointer_3[12];
    if (!(uint32)is_valid_pointer(pointer_4))
        return 0;
    value_2 = *pointer_4;
    if (!(uint32)is_valid_pointer(value_2) || *(uint64 *)value_2 != GAME_A798C50)
        return 0;
    value_3 = AT(uint32, value_2, 84);
    value_4 = 0;
    value_5 = value_3 / 0x168;
    value_6 = AT(uint64, value_2, 24);
    if (AT(uint16, value_2, 56) == 640) {
        if (AT(uint16, value_2, 58) != 360 || AT(uint8, value_2, 63) != 28)
            return 0;
        value_4 = 0;
        if (AT(uint8, value_2, 66) == 1 && value_3 >= 0xE1000) {
            value_7 = AT(uint32, value_2, 84) / 0x168u;
            if (360 * value_5 == value_3 && (value_5 & 3) == 0) {
                if ((uint32)is_valid_pointer(AT(uint64, value_2, 24))) {
                    value_4 = value_6;
                    *pointer_1 = value_2;
                    *pointer_2 = value_7;
                    return value_4;
                }
                return 0;
            }
        }
    }
    return value_4;
}

// Probably: counts rows of pages 253 and 254 from the loaded channel list.
int64 count_media_list_rows(int arg_1) {
    int64 result;
    int value_1;

    if (arg_1 == 254) {
        result = 1;
        if ((uint32)current_media_page_state == 2 && selected_media_folder >= 0 && selected_media_folder < int_2ebca8) {
            value_1 = *(uint32 *)(media_list_table + 32LL * (uint32)selected_media_folder + 4);
            result = 1001;
            if (value_1 < 1001)
                return (uint32)value_1;
        }
    } else {
        result = 0;
        if (arg_1 == 253) {
            result = 2;
            if ((uint32)current_media_page_state == 2)
                return (uint32)(int_2ebca8 + 1);
        }
    }
    return result;
}

// Probably: returns the nth of 64 slots passing the favorites filter, or the count.
int64 get_nth_filtered_slot(int arg_1) {
    uint64 value_1;
    uint32 value_2, value_3, value_4;
    int64 result;

    value_1 = 0;
    value_2 = 64;
    value_3 = 0;
    while (1) {
        if (value_1 == 64) {
            value_4 = value_3;
            goto LABEL_10;
        }
        if (*((uint16 *)&television_shared_data + value_1 + 15) && (((uint64)long_2f2f60 >> value_1) & 1) == channel_filter_kind)
            break;
    LABEL_7:
        ++value_1;
    }
    value_4 = value_3 + 1;
    if (value_3 != arg_1) {
        ++value_3;
        goto LABEL_7;
    }
    value_2 = value_1;
LABEL_10:
    result = -1;
    if (arg_1 < 0)
        result = value_4;
    if (value_1 < 0x40)
        return value_2;
    return result;
}

// Returns the number of slots on the chosen side of the filter.
int64 count_filtered_slots(void) {
    uint32 station_count, station_count_2;
    int64 result;

    station_count = get_station_count_1b5bcd();
    station_count_2 = int_2f2f68;
    if (int_2f2f68 >= station_count)
        station_count_2 = station_count;
    result = station_count - station_count_2;
    if (!channel_filter_kind)
        return station_count_2;
    return result;
}

// Probably: finds an entry by name in a second sorted table.
int64 find_media_entry_by_name(int64 arg_1) {
    int cached_item_index;
    int64 cached_item_index_2, result;

    if (*(uint32 *)get_thread_text_buffer())
        cached_item_index = get_cached_item_index(data_2c9a60, selected_media_folder, arg_1);
    else
        cached_item_index = find_or_note_missing_key(data_2c9a60, (uint32)selected_media_folder, arg_1);
    cached_item_index_2 = cached_item_index;
    result = 0;
    if ((int)cached_item_index_2 >= 0)
        return long_2ebce0 + (cached_item_index_2 << 6);
    return result;
}

// Reads a channel group name and picks a color by keywords.
int64 get_channel_category_color(uint32 arg_1, int64 text) {
    int64 station_data;
    int value_1, value_3, value_4, value_5, value_7, value_8, value_9;
    uint32 value_2;
    char value_6;
    uint64 i;
    int64 j;
    char *text_1;
    char *text_2;
    const char *text_3;
    const char *text_4;
    char *text_5;
    char buffer_1[80];

    if (arg_1 > 0x3F) {
        text_1 = buffer_1;
        LOW8(station_data) = 0;
    } else {
        station_data = (uint32)read_station_data(buffer_1, 32 * arg_1, 0x20u, television_station_index) != 0;
        text_1 = &buffer_1[32 * station_data];
    }
    *text_1 = 0;
    if (copy_printable_utf8((char *)text, 0x28u, buffer_1) == (char *)text) {
        if (station_data)
            text_2 = translate_text("Other");
        else
            text_2 = "...";
        copy_utf8_string(text, text + 40, text_2);
    }
    text_3 = "news wiadom inform|sport|musi muzy|kid child dzie anim bajk|famil rodzin|movie film seri cinema kino|entertain rozryw comed "
             "komed show|docu doku cultur k"
             "ultur educ eduk scien nauk|travel podr|cook kulin food|auto moto|shop zakup";
    value_1 = 1;
    value_2 = 0x7FFF;
    value_3 = 0;
    while (1) {
        value_4 = *(uint8 *)text_3;
        if (value_4 == 32)
            goto LABEL_29;
        if (value_4 == 124) {
            ++value_1;
            goto LABEL_29;
        }
        if (!*text_3)
            break;
        text_4 = text_3 - 2;
        value_5 = 0;
        do {
            value_6 = text_4[2];
            value_7 = value_5;
            ++text_4;
            if (value_6 < 33)
                break;
            ++value_5;
        } while (value_6 != 124);
        text_5 = buffer_1;
        for (i = 0; buffer_1[i] && i < value_2; ++i) {
            value_8 = value_7;
            for (j = 0;; ++j) {
                if (value_7 == j) {
                    value_3 = value_1;
                    value_2 = i;
                    goto LABEL_26;
                }
                if (((uint8)text_5[j] | 0x20) != text_3[j])
                    break;
                --value_8;
            }
            if (!value_8) {
                value_3 = value_1;
                value_2 = i;
            }
        LABEL_26:
            ++text_5;
        }
        text_3 = text_4;
    LABEL_29:
        ++text_3;
    }
    value_9 = 0;
    if (value_3 < 13)
        value_9 = value_3;
    return television_data_281a50[value_9];
}

// Returns the size field and data of a media or picture block.
int64 get_media_frame_info(int arg_1, uint64 *pointer_1) {
    int64 result, value_1, media_mailbox, media_mailbox_2;
    int value_2;
    uint32 value_3;
    uint32 *media_track_block;

    *pointer_1 = 0;
    if (arg_1 < 2) {
        if (arg_1)
            media_mailbox = get_media_mailbox();
        else
            media_mailbox = get_helper_shared_block();
        media_mailbox_2 = media_mailbox;
        result = 0;
        if (media_mailbox_2) {
            value_2 = 826428496;
            if (!arg_1)
                value_2 = 826429523;
            if (*(uint32 *)media_mailbox_2 == value_2) {
                value_3 = AT(uint32, media_mailbox_2, 60);
                if (value_3) {
                    result = value_3;
                    *pointer_1 = AT(uint64, media_mailbox_2, 108);
                }
            }
        }
    } else {
        media_track_block = (uint32 *)get_media_track_block();
        result = 0;
        if (media_track_block) {
            if (*media_track_block == 826430293) {
                value_1 = (uint32)(arg_1 - 2);
                *pointer_1 = *(uint64 *)&media_track_block[2 * value_1 + 4];
                return (uint32)media_track_block[18 * value_1 + 37];
            }
        }
    }
    return result;
}

// Fills a 640 by 360 buffer with opaque black.
int64 fill_black_screen_buffer(int64 screen_texture_buffer, int64 arg_1) {
    int64 result, i;

    for (result = 0; result != 360; ++result) {
        for (i = 0; i != 640; ++i)
            *(uint32 *)(screen_texture_buffer + 4 * i) = -16777216;
        screen_texture_buffer += arg_1;
    }
    return result;
}

// ============================================================================
//  Audio And Movies
// ============================================================================

// Checks television audio data is present and enabled.
int64 is_tv_audio_playable(void) {
    int64 media_mailbox;
    int64 result;

    media_mailbox = get_media_mailbox();
    result = 0;
    if (media_mailbox && (second_custom_station_id || media_selected_item) && (media_player_state_bits & 2) != 0 &&
        AT(uint32, media_mailbox, 100)) {
        if (AT(uint64, media_mailbox, 88))
            return AT(uint32, media_mailbox, 84) != 0;
    }
    return result;
}

// Logs that the pause was returned while the map or pause menu is open.
int64 hand_back_game_pause(uint64 *pointer_1, int arg_1) {
    int64 result, value_1;
    char *text;
    const char *text_2;

    if (*pointer_1) {
        game_3E8EC10(pointer_1);
        result = (uint32)television_int_3025a8;
        value_1 = (uint32)++television_int_3025a8;
        if ((result & 0xF) == 0) {
            text = "screen";
            text_2 = "pause menu";
            if (arg_1 == -2042186616)
                text = "map";
            if (arg_1 != 29649618)
                text_2 = text;
            return write_log_line("rv: %s open, its pause handed back (%u)", text_2, value_1, text);
        }
    }
    return result;
}

// Hooks the game's movie audio to play the TV sound.
// LEOSTRIP: removed (TV: TV sound).
void hook_movie_audio(int64 arg_1, int64 arg_2) {
}

// Returns the game's movie entry with an id.
int64 find_movie_entry_by_id(int arg_1) {
    int value_1, value_4;
    int64 value_2, result, value_3;

    if (arg_1) {
        value_1 = (*(uint64 *)GAME_D14CEE0) & ~((int)(*(uint64 *)GAME_D14CEE0) >> 31);
        value_2 = 64;
        if (value_1 < 64)
            value_2 = (uint32)value_1;
        result = GAME_D12AB48;
        value_3 = value_2 + 1;
        while (--value_3) {
            value_4 = AT(uint32, result, 3600);
            result += 2376;
            if (value_4 == arg_1)
                return result;
        }
    }
    return 0;
}

// Replaces the movie audio buffer with the menu's TV sound.
// LEOSTRIP: removed (TV: TV sound).
int64 fill_tv_audio_frames(int64 arg_1) {
    return 0;
}

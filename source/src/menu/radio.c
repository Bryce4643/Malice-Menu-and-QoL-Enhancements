// ============================================================================
//  Radio
//  Radio stations, their tracks and names, custom stations and menu audio.
//
//  In this file:
//    Updates And Commands                         9
//    Stations                                     20
//    Tracks                                       6
//    Track Names                                  6
//    Audio Playback                               7
// ============================================================================

#include "functions.h"

// ============================================================================
//  Updates And Commands
// ============================================================================

extern Vec256 ymmword_2F2830;
extern Vec256 ymmword_2F2B70;
extern Vec256 ymmword_2F2BE0;
extern Vec256 ymmword_2F2CF0;
extern Vec256 ymmword_2F2C50;
extern Vec256 ymmword_2F2C90;
extern Vec256 ymmword_2F2BC0;
extern Vec256 ymmword_2F2B50;

// Runs custom radio stations, shop and club music and the player box.
int64 update_radio_stations() {
    uint64 value_1, value_5, custom_track_count, n, custom_track_count_2, value_41, ii, value_62, value_84, current_custom_station_id_2,
        value_93, value_94, value_119, value_145;
    uint64 value_147, value_150;
    int64 radio_station_list, replacement_station, value_2, station_settings, station_settings_2, value_4, value_6, value_7, audio_metadata,
        i, value_10, player_ped, station_2, station_3;
    int64 value_12, value_13, j, station_4, value_21, value_22, value_26, radio_station_list_2, station_5, result, radio_station_list_3,
        radio_station_list_4, station_6, station_7;
    int64 radio_station_list_5, station_track_list, radio_station_list_6, replacement_station_2, entity, value_48, helper_shared_block,
        value_50, value_51, value_52, media_track_block, helper_shared_block_2, value_59, value_60;
    int64 value_61, station_8, station_9, station_10, radio_station_object, station_11, radio_station_object_2, radio_station_object_3,
        station_track_list_2, station_track_list_3, pointer_checked_3, station_12, value_73, current_station_value_4;
    int64 radio_station_object_4, station_data, audio_metadata_2, current_radio_shared_block, value_79, entity_2, value_81,
        pointer_checked_4, current_media_item_table, value_89, current_media_info_table, value_90, helper_shared_block_3,
        replacement_station_3;
    int64 radio_station_list_7, station_14, media_mailbox_3, media_mailbox_4, station_16, station_17, value_108, station_18, value_112,
        value_113, value_114, value_115, value_120, entity_3;
    int64 value_122, pointer_checked_5, value_123, station_name_hash_13, value_125, value_127, station_track_list_4, pointer_checked_6,
        current_current_radio_track_id, current_radio_shared_block_2, value_133, station_19, station_name_hash_14, station_track_4;
    int64 current_current_radio_track_id_2, collect_station_tracks_4, value_135, request_station_track_list_2, jj, value_137, station_20,
        station_21, value_138, value_139, current_station_value_5, station_22, value_142, station_23;
    int64 value_144, value_146, request_station_track_list_3, value_148, value_149, current_menu_page_number_3, station_24,
        custom_track_count_8, replacement_station_4, current_station_value_6, radio_station_list_8;
    int is_station_selectable_2, value_9, current_station_value, station_name_hash, value_14, value_16, value_19, value_20,
        station_lock_state, value_25, value_27, value_28, value_29, value_31;
    int value_34, value_37, value_42, station_index_2, player_position, current_radio_station_heard_mask, value_44,
        current_radio_change_seen_at, value_46, value_53, value_54, station_name_hash_4, station_name_hash_5, station_track;
    int value_55, value_56, current_custom_station_id, value_57, value_63, value_64, station_index_4, station_name_hash_7,
        current_current_station_track_hash, current_station_request_retry_count, current_station_request_retry_count_2,
        current_previous_station_track_hash, value_68, value_70;
    int station_track_2, custom_track_count_3, value_72, value_74, value_75, value_76, value_77, value_78, station_lock_state_2,
        current_second_custom_station_id, value_80, venue_station_slot_2, station_lock_state_3, value_82;
    int value_87, value_88, is_station_heard_recently_3, current_menu_page_number, value_91, station_index_7, station_name_hash_10,
        station_kind_flags_3, value_96, value_97, current_menu_page_number_2, current_is_radio_paused_custom, custom_track_count_4,
        value_101;
    int value_102, custom_track_count_5, value_103, station_name_hash_11, station_track_3, custom_track_count_6, value_106, value_111,
        collect_station_tracks_2, current_radio_buffer_toggle, station_name_hash_12, value_128, value_129, value_130;
    int kk, value_132, custom_track_count_7, collect_station_tracks_3, station_track_5, station_name_hash_15, collect_station_tracks_5,
        value_143, is_station_heard_recently_4;
    uint32 value_3, value_8, station_index, value_18, k, station_name_hash_2, station_name_hash_3, m, value_32,
        current_current_station_name_hash, value_35, value_43, station_kind_flags, station_kind_flags_2;
    uint32 current_station_value_2, station_index_3, station_count, station_count_2, station_index_5, current_current_station_track_hash_2,
        value_65, station_index_6, value_69, value_71, station_13, station_name_hash_8, station_name_hash_9, value_83;
    uint32 value_85, value_86, value_99, value_107, value_110, value_118, value_124, value_131, value_134, value_136,
        collect_station_tracks_6, station_name_hash_16, value_151, value_152;
    uint16 value_11;
    int value_15, value_17, value_30, value_33, value_40;
    int64 venue_station_slot, value_23;
    bool pointer_checked, value_36, value_38, value_45, pointer_checked_2, value_58, station_name_hash_6, value_67,
        is_station_heard_recently_2, value_92, station_15, value_98, value_105, value_116;
    bool value_117, value_141;
    char value_24, value_39, value_47, value_49, value_66, current_current_radio_station_index, value_95, current_media_player_state_bits,
        value_104, value_109, value_121, value_126;
    float amount_1, float_native, amount_2, amount_3, amount_4, amount_5, amount_6;
    Vec256 vector_1, vector_2, vector_3;
    int128 wide_1, current_received_radio_track_offset, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11,
        job_entity, wide_12;
    int128 job_entity_2, wide_13, current_current_station_track_hash_3;
    int value_100, value_140;
    Vec256 vector_4, vector_5, vector_6, vector_7;
    const char *text_2;
    const char *text_3;
    char *text_4;
    uint32 *current_venue_station_slots;
    int *pointer_1;
    int *current_venue_station_slots_2;
    int *pointer_2;
    char *text_1;
    int *pointer_3;
    const char *text_5;
    uint32 *media_mailbox;
    uint32 *pointer_4;
    void *pointer_5;
    const char *text_6;
    const char *text_7;
    uint32 *media_track_block_2;
    const char *text_8;
    uint32 *pointer_6;
    const char *text_9;
    int *current_station_value_3;
    const char *text_10;
    const char *text_11;
    uint32 *media_mailbox_2;
    const char *text_12;
    char *text_13;
    const char *text_14;
    uint32 *helper_shared_block_4;
    char *text_15;
    char *text_16;
    char *text_17;
    const char *text_18;
    char *text_19;
    Vec256 *current_media_title_text;
    const char *text_20;
    Vec256 *current_media_artist_text;
    char *text_21;
    char *text_22;
    int *station_index_8;
    const char *text_23;
    const char *text_24;
    char *text_25;
    uint32 *helper_shared_block_5;
    const char *text_26;
    char *text_27;
    int64 *pointer_7;
    int64 *pointer_8;
    const char *text_28;
    const char *text_29;
    const char *text_30;
    uint64 *pointer_9;
    char *text_31;
    char *text_32;
    char *text_33;
    int32 buffer_1[16];
    uint128 buffer_2[3];
    uint128 buffer_3[3];
    uint32 buffer_4[3];
    uint32 *helper_shared_block_6;
    int *pointer_10;

    if (integrity_block_frame) {
        radio_boost_setting = 0;
        radio_menu_switch_one = 0;
        radio_page_option_value = 0;
        is_custom_radio_enabled = 0;
        radio_player_switch = 0;
        radio_vehicle_switch = 0;
        radio_shared_state_switch = 0;
    }
    if (!(menu_frame_counter % 0xFu) && !integrity_block_frame) {
        wide_12 = 0u;
        if (radio_player_switch && get_player_ped(&job_entity)) {
            get_ped_vehicle(&job_entity, &wide_12);
            value_5 = wide_12;
        } else {
            value_5 = 0;
        }
        if (JOIN128(*((uint64 *)&wide_12 + 1), value_5) == radio_last_vehicle && radio_player_switch == radio_int_2f2ab0) {
            current_radio_change_seen_at = radio_change_seen_at;
            if (!radio_change_seen_at)
                goto LABEL_5;
        } else {
            *(uint64 *)&radio_last_vehicle = value_5;
            *((uint64 *)&radio_last_vehicle + 1) = *((uint64 *)&wide_12 + 1);
            radio_int_2f2ab0 = radio_player_switch;
            radio_apply_started_at = 0;
            radio_int_2f2abc = 0;
            current_radio_change_seen_at = menu_frame_counter | 1;
            radio_change_seen_at = menu_frame_counter | 1;
        }
        if (value_5 | *((uint64 *)&wide_12 + 1) &&
            (!radio_apply_started_at || (uint32)(menu_frame_counter - radio_apply_started_at) >= 0x2D)) {
            value_46 = menu_frame_counter - current_radio_change_seen_at;
            radio_station_list_6 = get_radio_station_list();
            replacement_station_2 = pick_replacement_station(radio_station_list_6, radio_player_switch, &vector_4);
            entity = get_entity_from_handle(&wide_12);
            if (entity) {
                value_47 = 0;
                value_48 = game_6C8510(entity, 1, 0);
                if (value_48) {
                    pointer_checked = AT(uint8, value_48, 983) == 0;
                    radio_station_list_8 = value_48;
                    if (!pointer_checked) {
                        pointer_checked = read_pointer_checked(value_48 + 448) == replacement_station_2;
                        value_47 = 1;
                        value_49 = 1;
                        pointer_checked_2 = pointer_checked;
                        goto LABEL_225;
                    }
                    value_49 = 1;
                    value_47 = 0;
                LABEL_224:
                    pointer_checked_2 = 0;
                LABEL_225:
                    value_54 = radio_int_2f2abc;
                    if (replacement_station_2 == 0 || pointer_checked_2 || radio_int_2f2abc >= 3 || value_46 >= 361) {
                        station_name_hash_4 = get_station_name_hash(replacement_station_2);
                        text_6 = "not tuned: gave up";
                        text_7 = "tuned";
                        if (!replacement_station_2)
                            text_6 = "not on the wheel: skipped";
                        if (!pointer_checked_2)
                            text_7 = text_6;
                        write_log_line("radio: every car: %x %s (choice %d, radio %x, %d requests, %d s)", station_name_hash_4, text_7,
                                       radio_player_switch, radio_station_list_8, value_54, value_46 / 30);
                        radio_change_seen_at = 0;
                    } else if (((uint8)((value_46 >= 151) | value_47) & (uint8)value_49) == 1) {
                        station_name_hash_5 = get_station_name_hash(replacement_station_2);
                        station_track = query_station_track(radio_station_list_8, replacement_station_2, 1);
                        write_log_line("radio: every car: tune to %x -> %d", station_name_hash_5, station_track);
                        ++radio_int_2f2abc;
                        radio_apply_started_at = menu_frame_counter | 1;
                    }
                    goto LABEL_5;
                }
            } else {
                value_47 = 0;
            }
            radio_station_list_8 = 0;
            value_49 = 0;
            goto LABEL_224;
        }
    }
LABEL_5:
    value_1 = 0;
    if (!(menu_frame_counter % 0xFu) || integrity_block_frame && radio_int_2f2ac0) {
        radio_station_list = get_radio_station_list();
        if (integrity_block_frame || (value_1 = (uint32)radio_vehicle_switch, radio_station_list == 0 || radio_vehicle_switch == 0))
            replacement_station = 0;
        else
            replacement_station = pick_replacement_station(radio_station_list, radio_vehicle_switch, buffer_4);
        value_150 = value_1;
        LOW32(helper_shared_block_6) = get_station_name_hash(replacement_station);
        value_2 = 0;
        radio_station_list_8 = radio_station_list;
        replacement_station_4 = replacement_station;
        current_station_value_6 = 0;
        if (replacement_station) {
            is_station_selectable_2 = is_station_selectable(replacement_station);
            current_station_value_6 = 0;
            if (is_station_selectable_2) {
                station_settings = get_station_settings(replacement_station);
                station_settings_2 = station_settings;
                if (station_settings) {
                    value_3 = AT(uint32, station_settings, 60);
                    value_4 = 128;
                    if (value_3 < 0x80)
                        value_4 = value_3;
                } else {
                    value_4 = 0;
                }
                value_6 = 12 * value_4;
                value_7 = 0;
                current_station_value_6 = 0;
                while (value_6 != value_7) {
                    value_8 = *(uint32 *)(station_settings_2 + value_7 + 64);
                    audio_metadata = find_audio_metadata_of_type(value_8, 17);
                    if (audio_metadata && (uint32)get_current_station_value(AT(uint32, audio_metadata, 8)) == 736373377) {
                        current_station_value_6 = get_current_station_value(value_8);
                        break;
                    }
                    value_7 += 12;
                }
                radio_station_list = radio_station_list_8;
                replacement_station = replacement_station_4;
            }
        }
        memset(&vector_4, 0, 28);
        job_entity = 0u;
        buffer_2[0] = 0u;
        is_radio_pad_blocked = replacement_station != 0;
        while (value_2 != 28) {
            *(uint32 *)((char *)&buffer_3[-1] + value_2) = atomic_exchange((volatile int32 *)((char *)&data_2f2ae0 + value_2), 0);
            value_2 += 4;
        }
        pointer_10 = (int *)(uint32)helper_shared_block_6;
        if ((uint32)current_station_value_6 != radio_int_2f2ac0) {
            value_9 = radio_int_2f2ad0;
            if (radio_int_2f2ad0 == 0 || radio_station_list != 0) {
                for (i = 0; i < value_9; ++i) {
                    value_10 = *(uint32 *)(radio_emitter_handles + 4 * i);
                    value_148 = 0;
                    call_native_with_arguments(NATIVE_FLUSH_RADIO_STATION_TRACK_LIST, 1u, value_10, 0, 0, 0);
                    value_9 = radio_int_2f2ad0;
                }
                current_station_value = current_station_value_6;
                write_log_line("radio: shop & club: track list %x -> %x (station %x, %d stations back)", radio_int_2f2ac0,
                               current_station_value_6, (uint32)pointer_10, value_9);
                radio_int_2f2ad0 = 0;
                radio_station_list = radio_station_list_8;
                radio_int_2f2ac0 = current_station_value;
            }
        }
        value_152 = 0;
        if (replacement_station) {
            player_ped = get_player_ped(&job_entity_2);
            value_152 = 0;
            if (player_ped) {
                *(uint64 *)&wide_13 = 1;
                current_current_station_track_hash_3 = 0u;
                call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED, &wide_13, 1u, &current_current_station_track_hash_3);
                station_index = 0;
                if ((current_current_station_track_hash_3 & 1) != 0) {
                    *(uint64 *)&current_current_station_track_hash_3 = 0;
                    call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_INDEX, 0, 0, &current_current_station_track_hash_3);
                    station_24 = get_station_by_index(radio_station_list, current_current_station_track_hash_3);
                } else {
                    station_24 = 0;
                }
                LOW32(custom_track_count_8) = get_station_count(radio_station_list);
                value_152 = 0;
                while (station_index != (uint32)custom_track_count_8) {
                    station_2 = get_station_by_index(radio_station_list, station_index);
                    if (station_2) {
                        value_11 = AT(uint16, station_2, 8);
                        station_3 = station_2;
                        station_name_hash = get_station_name_hash(station_2);
                        if (station_3 != station_24 && value_11 < 0xCDu &&
                            (value_12 = value_11, value_13 = value_11 >> 5, value_14 = *((uint32 *)&buffer_3[-1] + value_13),
                             _bittest(&value_14, value_12)) &&
                            (current_menu_page_number_3 = value_12,
                             (uint32)get_station_kind_flags(station_3) >= 2 && station_name_hash != 0)) {
                            value_15 = 1;
                            if (station_name_hash == 1213500454)
                                goto LABEL_54;
                            value_15 = 1;
                            if (station_name_hash != current_station_name_hash)
                                value_15 = station_name_hash == custom_station_id;
                            LOW32(venue_station_slot) = 1;
                            if (station_name_hash != 944027424) {
                            LABEL_54:
                                if (station_name_hash == second_custom_station_id || station_name_hash == third_custom_station_id)
                                    LOW32(venue_station_slot) = 1;
                                else
                                    venue_station_slot = (uint32)find_venue_station_slot(station_name_hash) != 0;
                            }
                            value_16 = venue_station_slot || value_15;
                            for (j = 0; j != 128; j += 16) {
                                value_17 = station_name_hash == *(uint32 *)((char *)&data_266790 + j);
                                value_16 |= value_17;
                            }
                            if (!value_16) {
                                LOW32(vector_4.m256_f32[value_13]) |= 1 << current_menu_page_number_3;
                                ++value_152;
                                *((uint32 *)&buffer_2[-1] + (station_index >> 5)) |= 1 << station_index;
                            }
                            radio_station_list = radio_station_list_8;
                        } else {
                            radio_station_list = radio_station_list_8;
                        }
                    }
                    ++station_index;
                }
            }
        }
        value_18 = radio_int_2f2ac0;
        value_19 = radio_int_2f2ad0;
        for (k = 0; value_18 && value_19 <= 127 && k < 0x100; ++k) {
            value_20 = *((uint32 *)&buffer_2[-1] + (k >> 5));
            if (_bittest(&value_20, k)) {
                station_4 = get_station_by_index(radio_station_list_8, k);
                station_name_hash_2 = get_station_name_hash(station_4);
                value_21 = 0;
                while ((value_19 & ~(value_19 >> 31)) != value_21) {
                    pointer_checked = *(uint32 *)(radio_emitter_handles + 4 * value_21++) == station_name_hash_2;
                    if (pointer_checked)
                        goto LABEL_76;
                }
                if (station_name_hash_2) {
                    value_148 = 0;
                    call_native_with_arguments(NATIVE_ADD_RADIO_STATION_TRACK_LIST, 4u, station_name_hash_2, value_18, 1, 1);
                    value_22 = radio_int_2f2ad0++;
                    *(uint32 *)(radio_emitter_handles + 4 * value_22) = station_name_hash_2;
                    write_log_line("radio: shop & club: station %x plays %x's songs (track list %x)", station_name_hash_2,
                                   (uint32)pointer_10, radio_int_2f2ac0);
                    value_18 = radio_int_2f2ac0;
                    value_19 = radio_int_2f2ad0;
                }
            }
        LABEL_76:;
        }
        LOW32(value_23) = 0;
        value_24 = 1;
        station_lock_state = -1;
        if (replacement_station_4 && !(uint32)is_station_selectable(replacement_station_4)) {
            value_25 = (int)helper_shared_block_6;
            if ((uint32)helper_shared_block_6 != custom_station_id)
                station_lock_state = get_station_lock_state((uint32)helper_shared_block_6);
            value_23 = value_25 != custom_station_id;
            value_24 = 0;
        }
        radio_int_2f2b08 = value_23;
        radio_int_2cb36c = station_lock_state;
        value_26 = 0;
        radio_station_list_2 = radio_station_list_8;
        while (value_26 != 7) {
            amount_1 = 0.0;
            if (!value_24)
                amount_1 = vector_4.m256_f32[value_26];
            *(float *)((char *)&radio_channel_volumes + value_26 * 4) = amount_1;
            ++value_26;
        }
        station_name_hash_3 = 0;
        for (m = 0; m <= 0xFF && !station_name_hash_3; ++m) {
            value_27 = *((uint32 *)&buffer_2[-1] + (m >> 5));
            if (_bittest(&value_27, m)) {
                station_5 = get_station_by_index(radio_station_list_2, m);
                station_name_hash_3 = get_station_name_hash(station_5);
            } else {
                station_name_hash_3 = 0;
            }
        }
        value_28 = value_150;
        if ((uint32)value_150 != radio_int_2f2ac4 || value_152 != radio_int_2f2ac8 || station_name_hash_3 != radio_int_2f2acc) {
            text_2 = "track list";
            value_29 = value_152;
            if (!(uint32)current_station_value_6)
                text_2 = "no music list";
            text_3 = "our ring";
            if (value_24)
                text_3 = text_2;
            text_4 = "off";
            if (replacement_station_4)
                text_4 = (char *)text_3;
            write_log_line("radio: shop & club: choice %d (%x, %s), %d venue stations heard (first %x)", (uint32)value_150, pointer_10,
                           text_4, value_152, station_name_hash_3, 0.0);
            radio_int_2f2ac4 = value_28;
            radio_int_2f2ac8 = value_29;
            radio_int_2f2acc = station_name_hash_3;
        }
    }
    current_station_value_6 = (uint32)radio_action_request;
    if (radio_boost_setting)
        value_152 = integrity_block_frame == 0;
    else
        value_152 = 0;
    if (int_2f27e4 || (value_30 = 0, is_menu_open) &&
                          ((uint32)(menu_page_number - 105) <= 4 && (value_31 = 25, _bittest(&value_31, menu_page_number - 105)) ||
                           (uint32)(menu_page_number - 200) <= 4)) {
        value_32 = 2;
        if (!is_radio_station_list_needed)
            value_32 = 15;
        value_30 = menu_frame_counter % value_32 == 0;
    }
    current_current_station_name_hash = 0;
    if (radio_menu_switch_one && !integrity_block_frame)
        current_current_station_name_hash = current_station_name_hash;
    current_menu_page_number_3 = (uint32)menu_page_number;
    if (current_current_station_name_hash == custom_station_id) {
        if (current_current_station_name_hash)
            value_33 = menu_frame_counter % 0xFu == 0;
        else
            value_33 = 0;
    } else {
        value_33 = 1;
    }
    value_34 = value_30 || value_33;
    if (radio_page_option_value) {
        value_35 = 944027424;
        if (integrity_block_frame)
            value_35 = 0;
        value_36 = value_35 != second_custom_station_id;
        if (value_35 == second_custom_station_id && integrity_block_frame == 0)
            value_36 = menu_frame_counter % 0xFu == 0;
    } else {
        value_36 = second_custom_station_id != 0;
        value_35 = 0;
    }
    value_37 = value_36 | value_34;
    custom_track_count = (uint32)get_custom_track_count();
    current_venue_station_slots = venue_station_slots;
    for (n = 0; n != 8; ++n) {
        value_38 = *current_venue_station_slots != 0;
        value_39 = (n < custom_track_count) & ((uint32) ~(uint8)radio_station_heard_mask >> n);
        ++current_venue_station_slots;
        value_37 |= (uint8)(value_38 ^ value_39);
    }
    if (is_custom_radio_enabled)
        value_37 |= menu_frame_counter % 0xFu == 0;
    vector_1 = (Vec256)radio_block_2f2800;
    *(uint64 *)&wide_1 = *(uint64 *)ymmword_2F2830.m256_f32;
    vector_2 = v256_perm2i128((Vec256)radio_block_2f2800, (Vec256)radio_block_2f2830, 49);
    *(uint128 *)&vector_1.m256i_u64[2] = *(uint128 *)ymmword_2F2830.m256_f32;
    vector_3 = v256_pblendd(vector_1, vector_2, 204);
    if (v256_ptestz(vector_3, vector_3))
        value_40 = 0;
    else
        value_40 = menu_frame_counter % 0xFu == 0;
    custom_track_count_8 = custom_track_count;
    if (!(menu_frame_counter % 0xFu) && !integrity_block_frame && !game_blocking_state_flags && value_152 == radio_last_seen_value &&
        (uint32)(menu_frame_counter - radio_last_change_frame) >= 0x3D) {
        radio_station_list_5 = get_radio_station_list();
        if (radio_station_list_5) {
            station_track_list = find_station_track_list(radio_station_list_5);
            value_45 = station_track_list && AT(uint8, station_track_list, 983) != 0;
            value_131 = value_45;
            if (value_152 != value_45) {
                radio_last_seen_value = value_45;
                radio_boost_setting = value_45;
                text_27 = "off";
                ++game_native_call_count;
                if (value_45)
                    text_27 = "on";
                write_log_line("radio: own radio %s by the game, row follows", text_27, *(double *)vector_3.m256i_i64, *(double *)&wide_1,
                               *(double *)vector_2.m256i_i64);
                value_152 = value_131;
            }
        }
    }
    if (!(uint32)current_station_value_6 && !(value_40 | value_37) && !current_station_track_hash && !previous_station_track_hash) {
        result = value_152;
        if (value_152 == radio_last_seen_value)
            return result;
    }
    radio_station_list_3 = get_radio_station_list();
    radio_action_request = 0;
    radio_station_list_8 = radio_station_list_3;
    if (radio_station_list_3) {
        if (custom_station_id && current_current_station_name_hash != custom_station_id &&
            (uint32)get_player_position(&job_entity_2, buffer_4))
            retune_after_custom_station_off(radio_station_list_8, custom_station_id);
        set_custom_station_state(radio_station_list_8, current_current_station_name_hash, (uint32 *)&custom_station_id, &radio_data_2cb364,
                                 &radio_data_2f2928, 99000);
        if (second_custom_station_id && value_35 != second_custom_station_id && (uint32)get_player_position(&job_entity_2, buffer_4))
            retune_after_custom_station_off(radio_station_list_8, second_custom_station_id);
        set_custom_station_state(radio_station_list_8, value_35, (uint32 *)&second_custom_station_id, &radio_data_2cb368,
                                 &radio_data_2f2934, 99001);
        custom_track_count_2 = custom_track_count_8;
        pointer_1 = (int *)&data_266790;
        current_venue_station_slots_2 = venue_station_slots;
        pointer_2 = (int *)&data_2f2940;
        text_1 = (char *)&radio_data_2f2960;
        value_41 = 0;
        while (1) {
            if (value_41 == 8)
                goto LABEL_176;
            pointer_10 = pointer_2;
            station_24 = (int64)pointer_1;
            if (value_41 >= custom_track_count_2)
                break;
            value_42 = *pointer_1;
            if (*current_venue_station_slots_2)
                goto LABEL_158;
            radio_station_list_4 = radio_station_list_8;
            station_index_2 = find_station_index_by_hash(radio_station_list_8, value_42);
            station_6 = get_station_by_index(radio_station_list_4, station_index_2);
            custom_track_count_2 = custom_track_count_8;
            station_7 = station_6;
        LABEL_159:
            if (value_41 >= custom_track_count_2) {
                if (*current_venue_station_slots_2) {
                    player_position = get_player_position(&job_entity_2, buffer_4);
                    custom_track_count_2 = custom_track_count_8;
                    if (player_position) {
                        retune_after_custom_station_off(radio_station_list_8, *current_venue_station_slots_2);
                        custom_track_count_2 = custom_track_count_8;
                    }
                }
            }
            if (value_41 >= custom_track_count_2 || *current_venue_station_slots_2 ||
                station_7 &&
                    (station_kind_flags = get_station_kind_flags(station_7), custom_track_count_2 = custom_track_count_8,
                     station_kind_flags >= 2) &&
                    AT(uint16, station_7, 8) < 0xCDu) {
                value_43 = value_42;
                pointer_3 = pointer_10;
                set_custom_station_state(radio_station_list_8, value_43, (uint32 *)current_venue_station_slots_2, pointer_10, text_1,
                                         value_41 + 99002);
                custom_track_count_2 = custom_track_count_8;
            } else {
                current_radio_station_heard_mask = (uint8)radio_station_heard_mask;
                if (!_bittest(&current_radio_station_heard_mask, value_41)) {
                    text_5 = "not in the game";
                    if (station_7) {
                        station_kind_flags_2 = get_station_kind_flags(station_7);
                        text_5 = "no clock";
                        if (station_kind_flags_2 < 2)
                            text_5 = "not hidden";
                    }
                    write_log_line("stations: slot %d: carrier %x cannot be used (%s)", value_41, value_42, text_5);
                    LOW8(current_radio_station_heard_mask) = radio_station_heard_mask;
                    custom_track_count_2 = custom_track_count_8;
                }
                pointer_3 = pointer_10;
                radio_station_heard_mask = current_radio_station_heard_mask | (1 << value_41);
            }
            ++value_41;
            ++current_venue_station_slots_2;
            pointer_2 = pointer_3 + 1;
            text_1 += 12;
            pointer_1 = (int *)(station_24 + 16);
        }
        value_42 = 0;
    LABEL_158:
        station_7 = 0;
        goto LABEL_159;
    }
LABEL_176:
    if (!is_custom_radio_enabled)
        radio_station_heard_mask = 0;
    if (second_custom_station_id) {
        value_44 = 1;
    } else if (is_custom_radio_enabled) {
        value_44 = integrity_block_frame == 0;
    } else {
        value_44 = 0;
    }
    current_station_value_2 = current_station_value_6;
    helper_shared_block = get_helper_shared_block();
    media_mailbox = (uint32 *)get_media_mailbox();
    if (!((uint8)value_44 | (media_mailbox == 0)))
        media_mailbox[17] = 0;
    if (value_44 != 0 && helper_shared_block != 0 && media_mailbox == 0) {
        value_50 = game_9D0100(66048, 16);
        if (!value_50) {
            write_log_line("player: box alloc FAILED", *(double *)vector_3.m256i_i64, *(double *)&wide_1, *(double *)vector_2.m256i_i64);
            goto LABEL_250;
        }
        media_mailbox = (uint32 *)value_50;
        value_51 = 16512;
        pointer_4 = (uint32 *)value_50;
        while (value_51) {
            *pointer_4++ = 0;
            --value_51;
        }
        AT(uint64, value_50, 88) = value_50 + 512;
        AT(uint32, value_50, 84) = 0x10000;
        AT(uint32, helper_shared_block, 120) = HIGH32(value_50);
        atomic_or(buffer_1, 0);
        AT(uint32, helper_shared_block, 116) = value_50;
        write_log_line("player: box %x, ring %x", value_50, AT(uint64, value_50, 88));
    }
    if (value_44 != 0 && media_mailbox != 0) {
        if (!AT(uint64, media_mailbox, 27)) {
            value_52 = game_9D0100(0x10000, 16);
            media_mailbox[28] = HIGH32(value_52);
            atomic_or(buffer_1, 0);
            media_mailbox[27] = value_52;
            write_log_line("player: cover buffer %x", value_52);
        }
        if (is_custom_radio_enabled && !*((uint64 *)media_mailbox + 15)) {
            pointer_5 = (void *)game_9D0100(656, 16);
            if (pointer_5) {
                value_53 = (int)pointer_5;
                memset(pointer_5, 0, 0x290u);
                media_mailbox[31] = HIGH32(pointer_5);
                atomic_or(buffer_1, 0);
                media_mailbox[30] = (uint32)pointer_5;
            } else {
                value_53 = 0;
            }
            write_log_line("stations: box %x", value_53);
        }
        goto LABEL_235;
    }
    if (value_44) {
    LABEL_235:
        if (is_custom_radio_enabled) {
            media_track_block = get_media_track_block();
            if (media_track_block) {
                media_track_block_2 = (uint32 *)media_track_block;
                for (ii = 0; *media_track_block_2 == 826430293 && ii < (uint32)media_track_block_2[2] && ii < 8; ++ii) {
                    if (!*(uint64 *)&media_track_block_2[2 * ii + 4])
                        *(uint64 *)&media_track_block_2[2 * ii + 4] = game_9D0100(0x10000, 16);
                }
            }
        }
    }
    current_station_value_2 = current_station_value_6;
    if (media_mailbox && value_44 != media_mailbox[25]) {
        if (value_44) {
            text_8 = "out";
            media_mailbox[24] = media_mailbox[13];
            ++media_mailbox[26];
        } else {
            text_8 = "back";
        }
        atomic_or(buffer_1, 0);
        media_mailbox[25] = value_44;
        write_log_line("player: ring %s, gen %d", text_8, media_mailbox[26]);
    }
LABEL_250:
    if (!second_custom_station_id && !is_custom_radio_enabled)
        LOW32(is_radio_paused_custom) = 0;
    if (current_station_value_2 == 13) {
        ++radio_byte_2f29c0;
    LABEL_257:
        current_station_value_2 = 0;
        goto LABEL_258;
    }
    if (current_station_value_2 - 7 <= 2) {
        send_player_command(current_station_value_2 - 6);
        goto LABEL_257;
    }
LABEL_258:
    if ((uint32)is_radio_paused_custom) {
        if (current_station_value_2 <= 0xA) {
            value_55 = 1058;
            if (_bittest(&value_55, current_station_value_2)) {
                send_player_command((uint32)(current_station_value_2 != 1) + 1);
                current_station_value_2 = 0;
            }
        }
    }
    if ((uint32)is_radio_paused_custom != 0 && current_station_value_2 - 11 < 2) {
        if (int_2f29c4 <= 0)
            value_56 = 2560;
        else
            value_56 = int_2f29c4 << 8;
        send_player_command((current_station_value_2 == 11) ^ 7 | (uint32)value_56);
        current_station_value_2 = 0;
        int_2f29c4 = 0;
    }
    current_custom_station_id = custom_station_id;
    value_57 = 0;
    value_58 = custom_station_id != 0;
    helper_shared_block_2 = get_helper_shared_block();
    if (value_58 || helper_shared_block_2 == 0) {
        if (!helper_shared_block_2)
            goto LABEL_284;
    } else {
        AT(uint32, helper_shared_block_2, 68) = 0;
    }
    LOW8(value_57) = value_58;
    if (AT(uint32, helper_shared_block_2, 100) != value_57) {
        if (current_custom_station_id) {
            if (!AT(uint64, helper_shared_block_2, 88)) {
                value_59 = game_9D0100(0x10000, 16);
                if (!value_59) {
                    write_log_line("airplay: ring alloc %d FAILED", 0x10000);
                    goto LABEL_284;
                }
                value_60 = 0x4000;
                pointer_6 = (uint32 *)value_59;
                while (value_60) {
                    *pointer_6++ = 0;
                    --value_60;
                }
                AT(uint32, helper_shared_block_2, 84) = 0;
                AT(uint64, helper_shared_block_2, 88) = value_59;
                AT(uint32, helper_shared_block_2, 84) = 0x10000;
            }
            if (!AT(uint64, helper_shared_block_2, 108)) {
                value_61 = game_9D0100(0x10000, 16);
                AT(uint32, helper_shared_block_2, 112) = HIGH32(value_61);
                atomic_or(buffer_1, 0);
                AT(uint32, helper_shared_block_2, 108) = value_61;
                write_log_line("airplay: cover buffer %x", value_61);
            }
            text_9 = "out";
            AT(uint32, helper_shared_block_2, 96) = AT(uint32, helper_shared_block_2, 52);
            ++AT(uint32, helper_shared_block_2, 104);
        } else {
            text_9 = "back";
        }
        atomic_or(buffer_1, 0);
        AT(uint32, helper_shared_block_2, 100) = value_57;
        write_log_line("airplay: ring %x (%d B) %s, gen %d", AT(uint64, helper_shared_block_2, 88), AT(uint32, helper_shared_block_2, 84),
                       text_9, AT(uint32, helper_shared_block_2, 104));
    }
LABEL_284:
    if (!custom_station_id) {
        HIGH32(is_radio_paused_custom) = 0;
        if (!second_custom_station_id && !is_custom_radio_enabled)
            update_now_playing_labels(0, 0, 0);
    }
    if (current_station_value_2 == 6) {
        radio_int_2f29c8 = 0;
        if (get_helper_shared_block())
            value_62 = ((*(uint32 *)(get_helper_shared_block() + 16) | 0x500000000uLL) - 1) >> 32;
        else
            value_62 = 4;
        send_airplay_command(value_62);
        current_station_value_2 = 0;
    }
    if (HIGH32(is_radio_paused_custom)) {
        if (current_station_value_2 <= 0xA) {
            value_63 = 1058;
            if (_bittest(&value_63, current_station_value_2)) {
                send_airplay_command((uint32)(current_station_value_2 != 1) + 1);
                current_station_value_2 = 0;
            }
        }
    }
    result = current_station_value_2 - 11;
    current_station_value_3 = 0;
    if ((uint32)result >= 2)
        current_station_value_3 = (int *)current_station_value_2;
    if (!HIGH32(is_radio_paused_custom))
        current_station_value_3 = (int *)current_station_value_2;
    if (!radio_station_list_8)
        return result;
    result = get_player_position(&job_entity_2, buffer_4);
    if (!(uint32)result)
        return result;
    pointer_10 = current_station_value_3;
    *(uint64 *)&current_received_radio_track_offset = 0;
    station_index_3 = 0;
    current_current_station_track_hash_3 = 0u;
    wide_13 = 0u;
    call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_INDEX, 0, 0, &wide_13);
    value_64 = wide_13;
    station_count = get_station_count(radio_station_list_8);
    *(uint64 *)&wide_13 = 0;
    station_count_2 = station_count;
    *(uint64 *)&current_current_station_track_hash_3 = 1;
    LOW32(current_station_value_6) = 1;
    call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED, &current_current_station_track_hash_3, 1u, &wide_13);
    station_index_4 = value_64;
    station_8 = 0;
    if ((wide_13 & 1) != 0)
        station_8 = get_station_by_index(radio_station_list_8, station_index_4);
    value_151 = 4;
    station_name_hash_6 = locked_station_name_hash != 0;
    while (station_name_hash_6 && station_index_3 < station_count_2) {
        station_9 = get_station_by_index(radio_station_list_8, station_index_3);
        station_name_hash_6 = (uint32)get_station_name_hash(station_9) != locked_station_name_hash;
        if (!station_name_hash_6) {
            station_8 = station_9;
            station_index_4 = station_index_3;
        }
        ++station_index_3;
    }
    *(uint64 *)&current_current_station_track_hash_3 = 0;
    LOW32(custom_track_count_8) = station_index_4;
    station_name_hash_7 = get_station_name_hash(station_8);
    current_current_station_track_hash = current_station_track_hash;
    LOW32(station_24) = station_name_hash_7;
    replacement_station_4 = station_8;
    if (current_station_track_hash) {
        station_index_5 = 0;
        station_10 = 0;
        while (station_index_5 < station_count_2 && !station_10) {
            station_10 = get_station_by_index(radio_station_list_8, station_index_5);
            if ((uint32)get_station_name_hash(station_10) != current_current_station_track_hash)
                station_10 = 0;
            ++station_index_5;
        }
        radio_station_object = get_radio_station_object(station_10);
        current_station_request_retry_count = station_request_retry_count;
        if (station_10) {
            station_8 = replacement_station_4;
            --station_request_retry_count;
            if (current_station_request_retry_count == 1) {
            LABEL_326:
                *(uint64 *)&current_current_station_track_hash_3 = (uint32)current_station_track_hash;
                call_native_guarded(NATIVE_UNFREEZE_RADIO_STATION, &current_current_station_track_hash_3, 1u, &wide_13);
                text_10 = "song started";
                if (!station_request_retry_count)
                    text_10 = "timeout";
                write_log_line("radio: station %x runs again (%s)", (uint32)current_station_track_hash, text_10);
                current_current_station_track_hash_2 = current_station_track_hash;
                if (current_station_track_hash == custom_station_id || current_station_track_hash == second_custom_station_id) {
                    if (station_request_retry_count) {
                        radio_int_2f29cc = 0;
                    } else if (!locked_station_name_hash) {
                        value_65 = radio_int_2f29cc + 1;
                        radio_int_2f29cc = value_65;
                        value_66 = 5;
                        if (value_65 < 5)
                            value_66 = value_65;
                        radio_retry_at = menu_frame_counter + 30 * (15 << value_66) - 30;
                        write_log_line("airplay: carrier did not start (%d in a row): next try in %d s", value_65, 15 << value_66);
                        current_current_station_track_hash_2 = current_station_track_hash;
                    }
                }
                current_station_request_retry_count_2 = station_request_retry_count;
                if (received_radio_track_index == current_current_station_track_hash_2) {
                    if (station_request_retry_count) {
                        *(uint64 *)&current_received_radio_track_offset = (uint32)received_radio_track_offset;
                        if (*(float *)&received_radio_track_offset > 0.5) {
                            *(uint64 *)&wide_13 = 0;
                            *(uint64 *)&current_current_station_track_hash_3 = current_current_station_track_hash_2;
                            *((uint64 *)&current_current_station_track_hash_3 + 1) = (uint32)received_radio_track_offset;
                            LOW32(current_station_value_6) = received_radio_track_offset;
                            call_native_guarded(NATIVE_SKIP_RADIO_STATION_FORWARD, &current_current_station_track_hash_3, 2u, &wide_13);
                            write_log_line("radio: back 10 s: on %d s -> %d", (int)*(float *)&current_station_value_6, (uint32)wide_13);
                            current_station_request_retry_count_2 = station_request_retry_count;
                        }
                    }
                }
                if (!current_station_request_retry_count_2 && station_10) {
                    radio_data_wait_frames = 90;
                    previous_station_track_hash = current_station_track_hash;
                    radio_long_2eb850 = requested_station_track_list;
                    if (received_radio_track_index == current_station_track_hash)
                        *(uint64 *)&current_received_radio_track_offset = (uint32)received_radio_track_offset;
                    else
                        *(uint64 *)&current_received_radio_track_offset = 0;
                    radio_int_2eb85c = current_received_radio_track_offset;
                }
                received_radio_track_index = 0;
                current_station_track_hash = 0;
                goto LABEL_347;
            }
            if (!radio_station_object || read_pointer_checked(radio_station_object + 760) != requested_station_track_list)
                goto LABEL_347;
        } else {
            station_8 = replacement_station_4;
            LOW32(current_station_value_6) = station_request_retry_count;
        }
        if (radio_station_object != 0 && (uint32)current_station_value_6 != 0)
            AT(uint8, radio_station_object, 938) = 0;
        goto LABEL_326;
    }
LABEL_347:
    current_previous_station_track_hash = previous_station_track_hash;
    if (previous_station_track_hash && !current_station_track_hash) {
        station_index_6 = 0;
        station_11 = 0;
        while (station_index_6 < station_count_2 && !station_11) {
            station_11 = get_station_by_index(radio_station_list_8, station_index_6);
            if ((uint32)get_station_name_hash(station_11) != current_previous_station_track_hash)
                station_11 = 0;
            ++station_index_6;
        }
        radio_station_object_2 = get_radio_station_object(station_11);
        radio_station_object_3 = radio_station_object_2;
        value_67 = radio_station_object_2 && read_pointer_checked(radio_station_object_2 + 760) == radio_long_2eb850;
        station_8 = replacement_station_4;
        if (value_67 || station_11 == 0 || (--radio_data_wait_frames, !radio_data_wait_frames)) {
            if (radio_station_object_3)
                AT(uint8, radio_station_object_3, 938) = 0;
            *(uint64 *)&current_received_radio_track_offset = (uint32)radio_int_2eb85c;
            if (value_67 && *(float *)&radio_int_2eb85c > 0.5) {
                *(uint64 *)&wide_13 = 0;
                *(uint64 *)&current_current_station_track_hash_3 = (uint32)previous_station_track_hash;
                *((uint64 *)&current_current_station_track_hash_3 + 1) = (uint32)radio_int_2eb85c;
                call_native_guarded(NATIVE_SKIP_RADIO_STATION_FORWARD, &current_current_station_track_hash_3, 2u, &wide_13);
                *(uint64 *)&current_received_radio_track_offset = (uint32)radio_int_2eb85c;
            }
            text_11 = "song never came";
            if (value_67)
                text_11 = "song started";
            value_68 = 0;
            write_log_line("radio: station %x after the unfreeze: %s (seek %d s)", (uint32)previous_station_track_hash, text_11,
                           (uint32)(int)*(float *)&current_received_radio_track_offset);
            if (previous_station_track_hash == custom_station_id || previous_station_track_hash == second_custom_station_id) {
                value_69 = radio_int_2f29cc + 1;
                if (!value_67)
                    value_68 = radio_int_2f29cc + 1;
                radio_int_2f29cc = value_68;
                if (!value_67) {
                    if (value_69 >= 5)
                        LOW8(value_69) = 5;
                    radio_retry_at = 30 * (15 << value_69) + menu_frame_counter - 30;
                }
            }
            previous_station_track_hash = 0;
            station_8 = replacement_station_4;
        }
    }
    if (value_152 != radio_last_seen_value) {
        station_track_list_2 = find_station_track_list(radio_station_list_8);
        station_track_list_3 = station_track_list_2;
        if (station_track_list_2)
            pointer_checked_3 = read_pointer_checked(station_track_list_2 + 448);
        else
            pointer_checked_3 = 0;
        if (value_152) {
            station_12 = station_8;
            if (!station_8) {
                station_12 = pointer_checked_3;
                if (!pointer_checked_3)
                    station_12 = get_station_by_index(radio_station_list_8, 0);
            }
        } else {
            station_12 = 0;
        }
        value_70 = value_152;
        station_track_2 = query_station_track(station_track_list_3, station_12, value_152);
        write_log_line("radio: on foot %d radio %x -> %d", value_70, station_track_list_3, station_track_2);
        radio_last_seen_value = value_70;
        radio_last_change_frame = menu_frame_counter;
    }
    value_71 = (uint32)pointer_10;
    custom_track_count_3 = custom_track_count_8;
    station_13 = station_24;
    if ((uint32)pointer_10) {
        if ((uint32)pointer_10 <= 0xC && (value_72 = 6178, _bittest(&value_72, (uint32)pointer_10)))
            value_73 = 0;
        else
            value_73 = game_21AF710(radio_station_list_8, 1);
        current_station_value_6 = station_13;
        if (value_71 <= 0xB) {
            value_74 = 2082;
            if (_bittest(&value_74, value_71)) {
                float_native = read_float_native(NATIVE_GET_CURRENT_TRACK_TIME_REMAINING, station_13);
                if (int_2f29c4 <= 0)
                    amount_2 = 10.0;
                else
                    amount_2 = (float)int_2f29c4;
                amount_3 = float_native + -0.25;
                current_station_value_4 = current_station_value_6;
                amount_4 = float_native + -0.25;
                if (value_71 != 1)
                    amount_4 = 30.0;
                value_75 = 0;
                if (value_71 == 11)
                    amount_4 = minf(amount_3, amount_2);
                else
                    value_75 = int_2f29c4;
                *(uint64 *)&wide_1 = 0;
                int_2f29c4 = value_75;
                LOW32(pointer_10) = maxf(amount_4, 0.0);
                radio_station_object_4 = get_radio_station_object(station_8);
                if (radio_station_object_4)
                    AT(uint8, radio_station_object_4, 938) = 0;
                *(uint64 *)&current_received_radio_track_offset = (uint32)pointer_10;
                *(uint64 *)&current_current_station_track_hash_3 = current_station_value_4;
                *((uint64 *)&current_current_station_track_hash_3 + 1) = (uint32)pointer_10;
                if (station_8)
                    call_native_guarded(NATIVE_SKIP_RADIO_STATION_FORWARD, &current_current_station_track_hash_3, 2u, &wide_13);
                write_log_line("radio: skip %d s on %x -> %d", (uint32)(int)*(float *)&pointer_10, current_station_value_4,
                               station_8 == 0 ? -1 : (uint32)wide_13);
                goto LABEL_404;
            }
        }
        if ((value_71 & 0xFFFFFFFE) == 2) {
            current_station_value_6 = value_73;
            custom_track_count_4 = custom_track_count_3;
            value_99 = value_71;
            value_100 = (station_count_2 == 0) + station_count_2;
            value_101 = value_71 == 2;
            value_102 = 1;
            if (value_99 != 2)
                value_102 = station_count_2 - 1;
            custom_track_count_5 = -value_101;
            if (custom_track_count_4 < (int)station_count_2)
                custom_track_count_5 = custom_track_count_4;
            value_103 = station_count_2 + 1;
            do {
                --value_103;
                custom_track_count_5 = (value_102 + custom_track_count_5) % value_100;
                if (value_103 < 2)
                    break;
                station_16 = get_station_by_index(radio_station_list_8, custom_track_count_5);
            } while ((uint32)get_station_kind_flags(station_16));
            station_17 = get_station_by_index(radio_station_list_8, custom_track_count_5);
            station_name_hash_11 = get_station_name_hash(station_17);
            station_track_3 = query_station_track(current_station_value_6, station_17, 1);
            write_log_line("radio: station %d -> %d (%x) -> %d", custom_track_count_8, custom_track_count_5, station_name_hash_11,
                           station_track_3);
            goto LABEL_573;
        }
        if (value_71 == 4) {
            value_127 = value_73;
            station_track_list_4 = find_station_track_list(radio_station_list_8);
            if (value_127)
                pointer_checked_6 = read_pointer_checked(value_127 + 448);
            else
                pointer_checked_6 = 0;
            if (station_8) {
                if (station_track_list_4) {
                    text_28 = "off";
                    if (AT(uint8, station_track_list_4, 983)) {
                        station_13 = station_24;
                    LABEL_758:
                        radio_boost_setting = station_8 == 0;
                        radio_last_seen_value = station_8 != 0;
                        ++game_native_call_count;
                        write_log_line("radio: %s -> own radio", text_28);
                        goto LABEL_404;
                    }
                    station_13 = station_24;
                    pointer_checked_6 = 0;
                    text_29 = "off";
                } else {
                    station_13 = station_24;
                    text_29 = "off";
                    pointer_checked_6 = 0;
                }
            } else {
                station_13 = station_24;
                text_28 = "on";
                if (!value_127 || !is_portal_view_blocking)
                    goto LABEL_758;
                if (!pointer_checked_6) {
                    custom_track_count_7 = 0;
                    if (custom_track_count_3 < (int)station_count_2)
                        custom_track_count_7 = custom_track_count_3;
                    pointer_checked_6 = get_station_by_index(radio_station_list_8, custom_track_count_7);
                }
                text_29 = "on";
            }
            station_track_5 = query_station_track(value_127, pointer_checked_6, station_8 == 0);
            write_log_line("radio: %s -> %d", text_29, station_track_5);
            goto LABEL_404;
        }
        if (value_71 == 12 && station_8) {
            current_current_radio_track_id = current_radio_track_id;
            *(float *)&current_received_radio_track_offset = read_float_native(NATIVE_GET_CURRENT_TRACK_TIME, station_13);
            if (int_2f29c4 <= 0)
                amount_5 = 10.0;
            else
                amount_5 = (float)int_2f29c4;
            amount_6 = *(float *)&current_received_radio_track_offset - amount_5;
            DWORD1(wide_1) = DWORD1(current_received_radio_track_offset);
            *(float *)&wide_1 = *(float *)&current_received_radio_track_offset - amount_5;
            int_2f29c4 = 0;
            if (current_current_radio_track_id) {
                *(float *)&pointer_10 = amount_6;
                collect_station_tracks_3 = collect_station_tracks(station_8, 200);
                *(uint64 *)&wide_1 = (uint32)pointer_10;
                collect_station_tracks_4 = collect_station_tracks_3;
            } else {
                collect_station_tracks_4 = 0;
            }
            DWORD1(current_received_radio_track_offset) = DWORD1(wide_1);
            LOW32(current_received_radio_track_offset) = maxf(*(float *)&wide_1, 0.0);
            LOW32(pointer_10) = current_received_radio_track_offset;
            value_135 = 8;
            request_station_track_list_2 = 0;
            for (jj = 0; !request_station_track_list_2 && jj < collect_station_tracks_4; ++jj) {
                if (AT(uint64, station_track_table, value_135) == current_current_radio_track_id &&
                    (request_station_track_list_2 =
                         request_station_track_list(station_8, *(uint64 *)(station_track_table + value_135 - 8))) != 0) {
                    *(uint64 *)&current_received_radio_track_offset = (uint32)pointer_10;
                    received_radio_track_index = station_24;
                    received_radio_track_offset = (int)pointer_10;
                    AT(uint32, radio_shared_block, 264) = 1;
                } else {
                    request_station_track_list_2 = 0;
                }
                value_135 += 16;
            }
            text_30 = (const char *)&data_265828;
            radio_list_cache_id = -2;
            if (!request_station_track_list_2)
                text_30 = " FAILED (no song info)";
            write_log_line("radio: back to %d s on %x%s", (uint32)(int)*(float *)&pointer_10, current_station_value_6, text_30);
            goto LABEL_573;
        }
        if (value_71 == 10 && station_8) {
            current_radio_shared_block_2 = radio_shared_block;
            pointer_7 = 0;
            for (kk = AT(uint32, radio_shared_block, 260) - 1; kk != -1 && !pointer_7; --kk) {
                AT(uint32, current_radio_shared_block_2, 260) = kk;
                value_132 = AT(uint32, current_radio_shared_block_2, 256) - 1;
                AT(uint32, current_radio_shared_block_2, 256) = value_132;
                value_133 = 16 * (value_132 & 0xFu);
                if ((uint32)custom_track_count_8 == *(uint8 *)(current_radio_shared_block_2 + value_133 + 8)) {
                    pointer_8 = (int64 *)(current_radio_shared_block_2 + value_133);
                    pointer_7 = 0;
                    if (*pointer_8 != current_radio_track_id)
                        pointer_7 = pointer_8;
                } else {
                    pointer_7 = 0;
                }
            }
            if (pointer_7)
                current_current_radio_track_id_2 = *pointer_7;
            else
                current_current_radio_track_id_2 = current_radio_track_id;
            collect_station_tracks_5 = collect_station_tracks(station_8, 200);
            collect_station_tracks_6 = collect_station_tracks_5;
            pointer_9 = (uint64 *)(station_track_table + 8);
            value_139 = 0;
            value_140 = -1;
            while (value_139 < collect_station_tracks_5 && value_140 < 0) {
                value_140 = -1;
                if (*pointer_9 == current_current_radio_track_id_2)
                    value_140 = value_139;
                ++value_139;
                pointer_9 += 2;
            }
            value_141 = pointer_7 == 0 && collect_station_tracks_5 >= 2;
            if (value_141 && value_140 >= 0) {
                value_140 = (collect_station_tracks_6 + value_140 - 1) % collect_station_tracks_6;
                current_station_value_5 = current_station_value_6;
            } else {
                current_station_value_5 = current_station_value_6;
                if (value_141)
                    value_140 = 0;
                if (value_140 < 0) {
                    text_31 = " FAILED";
                LABEL_807:
                    text_32 = "-";
                    radio_list_cache_id = -2;
                    if (current_current_radio_track_id_2)
                        text_32 = (char *)(current_current_radio_track_id_2 + 12);
                    write_log_line("radio: previous song %s on %x%s", text_32, current_station_value_5, text_31);
                    goto LABEL_404;
                }
            }
            station_22 = station_8;
            value_142 = 16LL * (uint32)value_140;
            if (request_station_track_list(station_22, AT(uint64, station_track_table, value_142))) {
                text_31 = (char *)&data_265828;
                current_current_radio_track_id_2 = *(uint64 *)(station_track_table + value_142 + 8);
                if (current_current_radio_track_id_2 != current_radio_track_id)
                    AT(uint32, radio_shared_block, 264) = 1;
            } else {
                text_31 = " FAILED";
            }
            station_8 = replacement_station_4;
            goto LABEL_807;
        }
        if ((value_71 & 0xFFFFFF00) == 0x100) {
            current_station_value_6 = value_73;
            value_134 = value_71 - 256;
            station_19 = get_station_by_index(radio_station_list_8, value_71 - 256);
            station_name_hash_14 = (uint32)get_station_name_hash(station_19);
            station_track_4 = -1;
            if (station_19)
                station_track_4 = (uint32)query_station_track(current_station_value_6, station_19, 1);
            write_log_line("radio: tune to %d (%x) -> %d", value_134, station_name_hash_14, station_track_4);
        } else {
            if ((int)value_71 < 512)
                goto LABEL_404;
            value_136 = value_71 - 512;
            if ((int)(value_71 - 512) >= radio_station_count || radio_list_page_id != 2) {
                if (value_71 < 0x1000)
                    goto LABEL_404;
                value_143 = value_71 - 4096;
                if (value_143 >= radio_track_count)
                    goto LABEL_404;
                station_23 = station_8;
                current_station_value_6 = value_73;
                value_144 = 16LL * (uint32)value_143;
                value_145 = AT(uint64, station_track_table, value_144);
                value_146 = *(uint64 *)(station_track_table + value_144 + 8);
                if (!station_8)
                    station_23 = get_station_by_index(radio_station_list_8, radio_list_cache_id);
                value_147 = HIGH32(value_145);
                pointer_10 = (int *)(uint32)value_145;
                request_station_track_list_3 = request_station_track_list(station_23, value_145);
                if (station_8 == 0 && request_station_track_list_3 != 0)
                    query_station_track(current_station_value_6, station_23, 1);
                station_name_hash_16 = get_station_name_hash(station_23);
                station_8 = replacement_station_4;
                text_33 = " + tune in";
                if (replacement_station_4)
                    text_33 = (char *)&data_265828;
                if (!request_station_track_list_3)
                    text_33 = " FAILED";
                if (!station_23)
                    text_33 = " FAILED";
                write_log_line("radio: play %s (track %x cat %x) on %x%s", value_146 + 12, pointer_10, value_147, station_name_hash_16,
                               text_33, value_148);
            LABEL_573:
                station_13 = station_24;
                goto LABEL_404;
            }
            value_137 = value_136;
            station_20 = get_station_by_index(radio_station_list_8, radio_station_order[value_136]);
            station_21 = station_20;
            if (station_20) {
                current_station_name_hash = get_station_name_hash(station_20);
                value_138 = *(uint64 *)(radio_station_names + 8 * value_137);
                sorted_list_page_id = -1;
                radio_long_2f2a88 = value_138;
                ++game_native_call_count;
            }
            station_name_hash_15 = get_station_name_hash(station_21);
            write_log_line("radio: custom station source = %x", station_name_hash_15);
            station_8 = replacement_station_4;
        }
    }
LABEL_404:
    station_data = get_station_data(station_8);
    value_76 = 0;
    if (station_data && *(uint8 *)station_data == 15)
        audio_metadata_2 = find_audio_metadata_of_type(AT(uint32, station_data, 16), 12);
    else
        audio_metadata_2 = 0;
    if (station_8) {
        value_76 = (int)(float)(read_float_native(NATIVE_GET_CURRENT_TRACK_TIME, station_13) * 1000.0);
        *(float *)&current_received_radio_track_offset = read_float_native(NATIVE_GET_CURRENT_TRACK_DURATION, station_13) * 1000.0;
        value_77 = (int)*(float *)&current_received_radio_track_offset;
    } else {
        LOW32(custom_track_count_8) = 255;
        value_77 = 0;
    }
    if (audio_metadata_2 != current_radio_track_id && current_radio_track_id && (uint32)current_radio_station_index <= 0xFE &&
        !is_radio_paused_custom) {
        current_radio_shared_block = radio_shared_block;
        if (!AT(uint32, radio_shared_block, 264)) {
            value_78 = AT(uint32, radio_shared_block, 256);
            AT(uint32, radio_shared_block, 256) = value_78 + 1;
            value_79 = 16 * (value_78 & 0xFu);
            current_current_radio_station_index = current_radio_station_index;
            AT(uint64, current_radio_shared_block, value_79) = current_radio_track_id;
            *(uint8 *)(current_radio_shared_block + value_79 + 8) = current_current_radio_station_index;
            *(uint32 *)(current_radio_shared_block + value_79 + 9) = 0;
            *(uint32 *)(current_radio_shared_block + value_79 + 12) = 0;
            AT(uint32, current_radio_shared_block, 260) += AT(uint32, current_radio_shared_block, 260) < 16;
        }
        AT(uint32, current_radio_shared_block, 264) = 0;
    }
    if ((uint32)custom_track_count_8 != current_radio_station_index || audio_metadata_2 != current_radio_track_id ||
        ((uint32)current_menu_page_number_3 == 204 || (uint32)current_menu_page_number_3 == 105) &&
            value_76 / 1000 != radio_track_position_ms / 1000)
        ++game_native_call_count;
    current_radio_track_id = audio_metadata_2;
    radio_track_position_ms = value_76;
    radio_int_2cb378 = value_77;
    current_radio_station_index = custom_track_count_8;
    radio_int_2cb388 = (*(uint64 *)GAME_EB99610);
    media_mailbox_2 = (uint32 *)get_media_mailbox();
    station_name_hash_8 = get_station_name_hash(station_8);
    station_lock_state_2 = get_station_lock_state(station_name_hash_8);
    if (locked_station_name_hash) {
        if (station_lock_state_2 <= 0) {
            current_second_custom_station_id = 0;
            if (!station_lock_state_2)
                current_second_custom_station_id = second_custom_station_id;
        } else {
            current_second_custom_station_id = venue_station_slots[station_lock_state_2 - 1];
        }
        third_custom_station_id = current_second_custom_station_id;
    }
    if (!(uint32)find_venue_station_slot(third_custom_station_id) &&
        (!third_custom_station_id || third_custom_station_id != second_custom_station_id))
        third_custom_station_id = 0;
    if (station_lock_state_2 < 0) {
        if (second_custom_station_id || is_custom_radio_enabled) {
            if (!(menu_frame_counter % 0xFu)) {
                *(uint64 *)&current_received_radio_track_offset = 0;
                job_entity = 0u;
                call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &job_entity);
                entity_2 = get_entity_from_handle(&job_entity);
                station_lock_state_3 = -1;
                if (entity_2) {
                    value_81 = game_6C8510(entity_2, 1, 0);
                    if (value_81) {
                        if (AT(uint8, value_81, 983)) {
                            pointer_checked_4 = read_pointer_checked(value_81 + 448);
                            station_name_hash_9 = get_station_name_hash(pointer_checked_4);
                            station_lock_state_3 = get_station_lock_state(station_name_hash_9);
                        }
                    }
                }
                radio_int_2cb394 = station_lock_state_3;
            }
        } else {
            radio_int_2cb394 = -1;
        }
        venue_station_slot_2 = -1;
        value_80 = 0;
        if (third_custom_station_id) {
            if ((uint32)(menu_frame_counter - int_2f2c2c) <= 0x1D) {
                value_80 = 3;
                venue_station_slot_2 = 0;
                if (third_custom_station_id != second_custom_station_id)
                    venue_station_slot_2 = find_venue_station_slot(third_custom_station_id);
            }
        }
    } else {
        radio_int_2cb394 = -1;
        value_80 = 1;
        venue_station_slot_2 = station_lock_state_2;
    }
    if (radio_int_2cb394 >= 0 && venue_station_slot_2 < 0) {
        value_80 = 2;
        venue_station_slot_2 = radio_int_2cb394;
    }
    if (venue_station_slot_2 < 0) {
        if (radio_int_2cb36c < 0 || !is_station_heard_recently(1) ||
            (venue_station_slot_2 = radio_int_2cb36c, value_80 = 3, radio_int_2cb36c < 0)) {
            if (second_custom_station_id && !media_selected_item) {
                pointer_checked = !is_station_heard_recently(1);
                value_82 = 3;
                if (pointer_checked)
                    value_82 = value_80;
                else
                    venue_station_slot_2 = 0;
                value_80 = value_82;
            }
        }
    }
    if (value_80 != radio_int_2f2b40 || venue_station_slot_2 != radio_int_2cb398) {
        if ((uint32)(value_80 - 1) > 2)
            text_12 = "nobody";
        else
            text_12 = (char *)radio_data_2c73e4 + radio_data_2c73e4[value_80 - 1];
        write_log_line("player: source %d (0 the Player, k folder station k) heard by %s", venue_station_slot_2, text_12);
        radio_int_2f2b40 = value_80;
        radio_int_2cb398 = venue_station_slot_2;
    }
    value_83 = ~station_lock_state_2;
    if (venue_station_slot_2 >= 0 && venue_station_slot_2 != media_selected_item) {
        media_selected_item = venue_station_slot_2;
        radio_byte_2f2b44 = 1;
        radio_byte_2f2b45 = 1;
        value_84 = (uint64)(uint32)venue_station_slot_2 << 6;
        ++game_native_call_count;
        wide_2 = *(uint128 *)(media_item_table + value_84 + 16);
        wide_3 = *(uint128 *)(media_item_table + value_84 + 32);
        wide_4 = *(uint128 *)(media_item_table + value_84 + 48);
        *(uint128 *)ymmword_2F2B50.m256_f32 = AT(uint128, media_item_table, value_84);
        *(uint128 *)&ymmword_2F2B50.m256_f32[4] = wide_2;
        *(uint128 *)ymmword_2F2B70.m256_f32 = wide_3;
        *(uint128 *)&ymmword_2F2B70.m256_f32[4] = wide_4;
        wide_5 = *(uint128 *)(media_info_table + value_84 + 16);
        current_received_radio_track_offset = AT(uint128, media_info_table, value_84);
        wide_6 = *(uint128 *)(media_info_table + value_84 + 48);
        wide_1 = *(uint128 *)(media_info_table + value_84 + 32);
        HIGH8(ymmword_2F2B70.m256_f32[7]) = 0;
        *(uint128 *)ymmword_2F2BE0.m256_f32 = wide_1;
        *(uint128 *)&ymmword_2F2BE0.m256_f32[4] = wide_6;
        *(uint128 *)ymmword_2F2BC0.m256_f32 = current_received_radio_track_offset;
        *(uint128 *)&ymmword_2F2BC0.m256_f32[4] = wide_5;
        HIGH8(ymmword_2F2BE0.m256_f32[7]) = 0;
    }
    value_85 = value_83 >> 31;
    if (media_mailbox_2) {
        media_mailbox_2[17] = value_80 != 0;
        media_mailbox_2[16] = menu_frame_counter;
        media_mailbox_2[29] =
            ((int_2f2c28 != 0) + 2 * (radio_shared_state_switch != 0)) | (media_selected_item << 8) | ((uint8)radio_byte_2f29c0 << 16);
        if (media_mailbox_2[1] != radio_int_2f2b34) {
            radio_int_2f2b34 = media_mailbox_2[1];
            radio_int_2f2b38 = menu_frame_counter;
        }
        value_86 = 0;
        if (*media_mailbox_2 == 826428496 && (uint32)(menu_frame_counter - radio_int_2f2b38) <= 0x77)
            value_86 = 2 * (media_mailbox_2[3] & 1) + 1;
        value_87 = media_mailbox_2[7];
        value_88 = media_mailbox_2[11];
        if ((value_87 & 1) == 0 && value_87 != radio_int_2cb390 &&
            ((value_88 & 0xFF000000) != 0x5C000000 || (uint8)value_88 == media_selected_item)) {
            copy_safe_label_text(&job_entity, (int64)(media_mailbox_2 + 32), 96);
            copy_safe_label_text(&wide_12, (int64)(media_mailbox_2 + 64), 96);
            if (media_mailbox_2[7] == value_87) {
                wide_7 = job_entity;
                wide_8 = buffer_2[0];
                wide_9 = *(uint128 *)((char *)&buffer_2[1] + 15);
                radio_int_2cb390 = value_87;
                now_playing_text_two = *(Vec256 *)&buffer_2[1];
                radio_block_2f2b90 = vector_6;
                *(uint128 *)ymmword_2F2B50.m256_f32 = job_entity;
                *(uint128 *)&ymmword_2F2B50.m256_f32[4] = buffer_2[0];
                radio_block_2f2be0 = *(Vec256 *)&buffer_3[1];
                radio_block_2f2c00 = vector_7;
                *(uint128 *)ymmword_2F2BC0.m256_f32 = wide_12;
                *(uint128 *)&ymmword_2F2BC0.m256_f32[4] = buffer_3[0];
                ++game_native_call_count;
                current_media_item_table = media_item_table;
                value_89 = (int64)media_selected_item << 6;
                *(uint128 *)(media_item_table + value_89 + 31) = *(uint128 *)((char *)buffer_2 + 15);
                *(uint128 *)(current_media_item_table + value_89 + 47) = wide_9;
                AT(uint128, current_media_item_table, value_89) = wide_7;
                *(uint128 *)(current_media_item_table + value_89 + 16) = wide_8;
                current_media_info_table = media_info_table;
                wide_10 = buffer_3[0];
                current_received_radio_track_offset = wide_12;
                wide_11 = *(uint128 *)((char *)&buffer_3[1] + 15);
                *(uint64 *)&wide_1 = *(uint64 *)((char *)buffer_3 + 15);
                value_90 = (int64)media_selected_item << 6;
                *(uint128 *)(media_info_table + value_90 + 31) = *(uint128 *)((char *)buffer_3 + 15);
                *(uint128 *)(current_media_info_table + value_90 + 47) = wide_11;
                AT(uint128, current_media_info_table, value_90) = current_received_radio_track_offset;
                *(uint128 *)(current_media_info_table + value_90 + 16) = wide_10;
                write_log_line("player: now playing \"%s\" / \"%s\"", (const char *)&now_playing_text_one,
                               (const char *)&now_playing_text_three);
            }
        }
    } else {
        value_86 = 0;
    }
    if ((uint32)is_radio_paused_custom != value_85 || value_86 != media_player_state_bits) {
        text_13 = "not running";
        text_14 = "alive";
        if (!media_mailbox_2)
            text_13 = "no box";
        if ((value_86 & 1) == 0)
            text_14 = text_13;
        write_log_line("player: tuned %d, helper %s, songs %d", value_85, text_14, value_86 >> 1,
                       *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
        ++game_native_call_count;
    }
    LOW32(is_radio_paused_custom) = value_85;
    media_player_state_bits = value_86;
    helper_shared_block_3 = get_helper_shared_block();
    current_custom_station_id_2 = (uint32)custom_station_id;
    helper_shared_block_4 = (uint32 *)helper_shared_block_3;
    if (!custom_station_id) {
        replacement_station_3 = replacement_station_4;
        value_86 = 0;
        goto LABEL_486;
    }
    replacement_station_3 = replacement_station_4;
    if ((uint32)get_station_name_hash(replacement_station_4) == (uint32)current_custom_station_id_2) {
        LOW8(value_86) = 1;
    LABEL_486:
        is_station_heard_recently_2 = 0;
        goto LABEL_488;
    }
    value_86 = 0;
    is_station_heard_recently_2 = is_station_heard_recently(0);
LABEL_488:
    is_station_heard_recently_3 = is_station_heard_recently_2;
    if (radio_int_2f2c38 != is_station_heard_recently_2) {
        text_15 = "no longer heard by";
        if (is_station_heard_recently_2)
            text_15 = "heard by";
        write_log_line("airplay: station %x %s a world emitter (house / club radio)", current_custom_station_id_2, text_15,
                       *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
        radio_int_2f2c38 = is_station_heard_recently_3;
    }
    LOW32(custom_track_count_8) = value_86;
    is_station_heard_recently_4 = is_station_heard_recently_3;
    if (helper_shared_block_4) {
        helper_shared_block_4[17] = is_station_heard_recently_3 | (uint8)value_86;
        helper_shared_block_4[16] = menu_frame_counter;
        if (helper_shared_block_4[1] != radio_int_2f2c3c) {
            radio_int_2f2c3c = helper_shared_block_4[1];
            radio_int_2f2c40 = menu_frame_counter;
        }
        current_menu_page_number = 0;
        if (*helper_shared_block_4 == 826429523 && (uint32)(menu_frame_counter - radio_int_2f2c40) <= 0x77)
            current_menu_page_number = 2 * (helper_shared_block_4[3] & 1) + 1;
        value_91 = helper_shared_block_4[7];
        if ((value_91 & 1) != 0 || value_91 == radio_int_2cb39c) {
            replacement_station_3 = replacement_station_4;
        } else {
            LOW32(current_menu_page_number_3) = current_menu_page_number;
            copy_safe_label_text(&job_entity, (int64)(helper_shared_block_4 + 32), 96);
            copy_safe_label_text(&wide_12, (int64)(helper_shared_block_4 + 64), 96);
            copy_safe_label_text(&vector_4, (int64)(helper_shared_block_4 + 96), 64);
            if (helper_shared_block_4[7] == value_91) {
                *(uint64 *)&current_received_radio_track_offset = *(uint64 *)vector_4.m256_f32;
                *(uint64 *)&wide_1 = *(uint64 *)vector_5.m256_f32;
                value_92 = 1;
                value_93 = 0;
                radio_block_2f2c70 = vector_5;
                radio_block_2f2c50 = vector_4;
                while (value_92) {
                    value_94 = value_93;
                    if (value_93 >= 0x60)
                        break;
                    value_95 = *((uint8 *)&buffer_2[-1] + value_93);
                    value_92 = value_95 == *((uint8 *)ymmword_2F2C90.m256_f32 + value_94) &&
                               *((uint8 *)&buffer_3[-1] + value_94) == *((uint8 *)ymmword_2F2CF0.m256_f32 + value_94);
                    if (!value_95) {
                        value_93 = 97;
                        if (!*((uint8 *)&buffer_3[-1] + value_94))
                            continue;
                    }
                    value_93 = value_94 + 1;
                }
                radio_int_2cb39c = value_91;
                if (!value_92) {
                    radio_block_2f2cb0 = *(Vec256 *)&buffer_2[1];
                    *(uint128 *)ymmword_2F2C90.m256_f32 = job_entity;
                    *(uint128 *)&ymmword_2F2C90.m256_f32[4] = buffer_2[0];
                    *(uint64 *)&current_received_radio_track_offset = wide_12;
                    *(uint64 *)&wide_1 = *(uint64 *)&buffer_3[1];
                    radio_block_2f2cd0 = vector_6;
                    radio_block_2f2d30 = vector_7;
                    *(uint128 *)ymmword_2F2CF0.m256_f32 = wide_12;
                    *(uint128 *)&ymmword_2F2CF0.m256_f32[4] = buffer_3[0];
                    radio_block_2f2d10 = *(Vec256 *)&buffer_3[1];
                    ++game_native_call_count;
                    write_log_line("airplay: now playing \"%s\" / \"%s\"", (const char *)&media_artist_text,
                                   (const char *)&media_title_text);
                }
            }
            replacement_station_3 = replacement_station_4;
            current_menu_page_number = current_menu_page_number_3;
        }
    } else {
        current_menu_page_number = 0;
    }
    LOW32(current_menu_page_number_3) = current_menu_page_number;
    if (HIGH32(is_radio_paused_custom) != (uint8)value_86 || current_menu_page_number != media_player_feature_bits) {
        text_16 = "no box";
        text_17 = "connected";
        if (helper_shared_block_4)
            text_16 = "not running";
        pointer_checked = (current_menu_page_number & 1) == 0;
        text_18 = "alive";
        if (pointer_checked)
            text_18 = text_16;
        if ((current_menu_page_number_3 & 2) == 0)
            text_17 = "not connected";
        write_log_line("airplay: tuned %d (station %x), receiver %s, Mac %s", (uint8)value_86, current_custom_station_id_2, text_18,
                       text_17, *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
        ++game_native_call_count;
    }
    if (current_custom_station_id_2) {
        radio_station_list_7 = radio_station_list_8;
        station_index_7 = find_station_index_by_hash(radio_station_list_8, current_custom_station_id_2);
        station_14 = get_station_by_index(radio_station_list_7, station_index_7);
    } else {
        station_14 = 0;
    }
    if (!(uint8)value_86 && replacement_station_3 && HIGH32(is_radio_paused_custom)) {
        station_name_hash_10 = get_station_name_hash(replacement_station_3);
        station_kind_flags_3 = get_station_kind_flags(station_14);
        value_96 = -1;
        value_97 = -1;
        if (station_14)
            value_97 = AT(uint8, station_14, 1624);
        if (helper_shared_block_4)
            value_96 = helper_shared_block_4[9];
        write_log_line("airplay: radio left our station for %x: ours hidden/locked %d, frozen %d, carrier pending %d, carrier fails %d, "
                       "ring fill %d ms",
                       station_name_hash_10, station_kind_flags_3, value_97, current_station_track_hash == current_custom_station_id_2,
                       radio_int_2f29cc, value_96);
    }
    current_menu_page_number_2 = current_menu_page_number_3;
    if (station_14 && AT(uint8, station_14, 1624) && current_station_track_hash != (uint32)current_custom_station_id_2 &&
        (uint32)(menu_frame_counter - radio_int_2f2d50) >= 0x385) {
        *(uint64 *)&current_received_radio_track_offset = 0;
        job_entity = current_custom_station_id_2;
        wide_12 = 0u;
        call_native_guarded(NATIVE_UNFREEZE_RADIO_STATION, &job_entity, 1u, &wide_12);
        radio_int_2f2d50 = menu_frame_counter;
        write_log_line("airplay: our station %x was left frozen: unfrozen (tuned %d)", current_custom_station_id_2, (uint8)value_86);
        current_menu_page_number_2 = current_menu_page_number_3;
    }
    value_150 = current_custom_station_id_2;
    HIGH32(is_radio_paused_custom) = (uint8)value_86;
    media_player_feature_bits = current_menu_page_number_2;
    current_is_radio_paused_custom = is_radio_paused_custom;
    station_15 = (uint32)is_radio_paused_custom != 0;
    value_98 = 0;
    if (helper_shared_block_4 && (current_menu_page_number_2 & 0xFFFFFFFE) != 0)
        value_98 = helper_shared_block_4[4] != 0;
    text_19 = "AirPlay";
    current_media_title_text = &media_title_text;
    text_20 = "LeonidaVI";
    value_149 = (uint8)value_86;
    helper_shared_block_6 = helper_shared_block_4;
    if (LOW8(ymmword_2F2C50.m256_f32[0]))
        text_19 = (char *)&radio_block_2f2c50;
    if (!LOW8(ymmword_2F2C90.m256_f32[0]))
        current_media_title_text = (Vec256 *)text_19;
    if (value_98)
        text_20 = (const char *)current_media_title_text;
    if (value_98 && LOW8(ymmword_2F2C90.m256_f32[0]) != 0) {
        current_media_artist_text = &media_artist_text;
    } else {
        text_21 = "Waiting for AirPlay";
        if (value_98)
            text_21 = "Now playing";
        current_media_artist_text = (Vec256 *)translate_text(text_21);
    }
    if (current_is_radio_paused_custom) {
        LOW8(station_24) = station_15;
        media_mailbox_3 = get_media_mailbox();
        current_media_player_state_bits = media_player_state_bits;
        media_mailbox_4 = media_mailbox_3;
        if ((media_player_state_bits & 2) != 0 && LOW8(ymmword_2F2BC0.m256_f32[0])) {
            text_20 = (const char *)&now_playing_text_three;
        } else if (media_selected_item) {
            text_20 = radio_data_2f2d60;
            get_track_title(media_selected_item - 1, radio_data_2f2d60);
        } else {
            text_20 = "Leonida Player";
        }
        pointer_checked = (current_media_player_state_bits & 1) == 0;
        text_22 = "No songs";
        value_104 = ~current_media_player_state_bits;
        if (pointer_checked)
            text_22 = "Helper not running";
        if ((value_104 & 3) == 0) {
            current_media_artist_text = &now_playing_text_one;
            if (!media_mailbox_4 || AT(uint32, media_mailbox_4, 16))
                goto LABEL_583;
            text_22 = "Paused";
        }
        current_media_artist_text = (Vec256 *)translate_text(text_22);
    LABEL_583:
        station_15 = station_24;
    }
    custom_track_count_6 = custom_track_count_8;
    LOW8(custom_track_count_6) = station_15 | custom_track_count_8;
    LOW32(custom_track_count_8) = custom_track_count_6;
    if (radio_byte_2f2b45 == 1) {
        radio_int_2f2e60 = 0;
        radio_byte_2f2b45 = 0;
        radio_label_text_two[0] = 0;
        radio_label_text_one[0] = 0;
    }
    value_152 = (uint8)custom_track_count_8;
    value_105 = current_is_radio_paused_custom && (media_player_state_bits & 2) != 0 && LOW8(ymmword_2F2B50.m256_f32[0]) == 0;
    if (!value_152) {
        value_106 = 0;
        radio_label_text_two[0] = 0;
        radio_label_text_one[0] = 0;
    LABEL_606:
        radio_int_2f2e60 = value_106;
        goto LABEL_607;
    }
    value_106 = 0;
    if (value_105 || are_titles_equal(text_20, radio_label_text_one) && are_titles_equal(current_media_artist_text, radio_label_text_two))
        goto LABEL_606;
    if (!radio_label_text_one[0]) {
    LABEL_597:
        value_107 = 0;
        while (value_107 < 0x60) {
            value_108 = value_107;
            if (value_107 == 95)
                value_109 = 0;
            else
                value_109 = text_20[value_107];
            pointer_checked = text_20[value_108] == 0;
            radio_label_text_one[value_108] = value_109;
            value_107 = value_108 + 1;
            if (pointer_checked)
                value_107 = 97;
        }
        value_124 = 0;
        while (value_124 < 0x60) {
            value_125 = value_124;
            if (value_124 == 95)
                value_126 = 0;
            else
                value_126 = *((uint8 *)current_media_artist_text->m256_f32 + value_124);
            radio_label_text_two[value_125] = value_126;
            value_124 = value_125 + 1;
            if (!*((uint8 *)current_media_artist_text->m256_f32 + value_125))
                value_124 = 97;
        }
        radio_byte_2f2e64 = 1;
        value_106 = 0;
        goto LABEL_606;
    }
    if (!radio_int_2f2e60) {
        value_106 = menu_frame_counter | 1;
        goto LABEL_606;
    }
    if ((uint32)(menu_frame_counter - radio_int_2f2e60) >= 0x1E)
        goto LABEL_597;
LABEL_607:
    value_110 = value_152;
    update_now_playing_labels(value_152, radio_label_text_one, radio_label_text_two);
    if (value_110 && !radio_byte_2f2eb8) {
        radio_byte_2f2eb8 = 1;
        station_index_8 = 0;
        LOW32(current_station_value_6) = get_station_count(radio_station_list_8);
        while ((uint32)station_index_8 != (uint32)current_station_value_6 && (!radio_long_2f2e78 || !radio_long_2f2e88)) {
            pointer_10 = station_index_8;
            station_18 = get_station_by_index(radio_station_list_8, (int)station_index_8);
            collect_station_tracks_2 = collect_station_tracks(station_18, 200);
            value_112 = 0;
            custom_track_count_8 = collect_station_tracks_2 & (uint32) ~(collect_station_tracks_2 >> 31);
            station_24 = station_track_table;
            while (value_112 != custom_track_count_8) {
                text_23 = "LUCRETIA_MY_REFLECTION";
                value_113 = 0;
                value_114 = station_24 + 16 * value_112;
                while (value_113 != 32) {
                    if (!*(uint64 *)((char *)&radio_data_2f2e70 + value_113 + 8) &&
                        !(uint32)compare_strings_63(AT(uint64, value_114, 8) + 12LL, text_23)) {
                        current_received_radio_track_offset = *(uint128 *)value_114;
                        *(uint128 *)((char *)&radio_data_2f2e70 + value_113) = *(uint128 *)value_114;
                    }
                    value_113 += 16;
                    text_23 += 32;
                }
                ++value_112;
            }
            station_index_8 = (int *)(uint32)((uint32)pointer_10 + 1);
        }
        text_24 = "LUCRETIA_MY_REFLECTION";
        value_115 = 0;
        radio_list_cache_id = -2;
        while (value_115 != 32) {
            text_25 = "found";
            if (!*(uint64 *)((char *)&radio_data_2f2e70 + value_115 + 8))
                text_25 = "NOT FOUND";
            write_log_line("airplay: carrier %s %s (track %x cat %x)", text_24, text_25,
                           *(uint32 *)((char *)&radio_data_2f2e70 + value_115), *(uint32 *)((char *)&radio_data_2f2e70 + value_115 + 4),
                           *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
            text_24 += 32;
            value_115 += 16;
        }
    }
    if (current_radio_track_id && current_radio_track_id == radio_long_2f2e78) {
        value_111 = 0;
    } else if (current_radio_track_id) {
        value_111 = 2 * (current_radio_track_id == radio_long_2f2e88) - 1;
    } else {
        value_111 = -1;
    }
    value_116 = *((uint64 *)&radio_data_2f2e70 + 2 * (uint32)(value_111 == 0) + 1) == 0;
    if ((*(uint64 *)0x9200000EC4) && (*(uint64 *)0x9200000EF0) != radio_int_2f2e94)
        radio_queue_sent_at = menu_frame_counter | 1;
    radio_int_2f2e94 = (*(uint64 *)0x9200000EF0);
    if (is_radio_station_list_needed && !radio_int_2f2ea0)
        radio_int_2f2e98 = menu_frame_counter;
    radio_int_2f2ea0 = is_radio_station_list_needed;
    if (radio_queue_sent_at)
        value_117 = (uint32)(menu_frame_counter - radio_queue_sent_at) < 0x5A;
    else
        value_117 = 0;
    if (value_152) {
        value_118 = value_116 ^ (value_111 == 0);
        if ((value_117 & (uint8)(radio_byte_2f2e64 | (is_texture_update_pending != 0)) & 1) != 0) {
            if ((radio_byte_2f2e64 & 1) == 0)
                write_log_line("airplay: text labels flipped again (tile texture changed, wheel open)",
                               *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
            radio_byte_2f2e64 = 0;
            current_radio_buffer_toggle = radio_buffer_toggle ^ 1;
            radio_buffer_toggle ^= 1u;
        } else {
            current_radio_buffer_toggle = radio_buffer_toggle;
        }
        is_texture_update_pending = 0;
        (*(uint64 *)0x9200000EC4) = *(uint32 *)&aLucretiaMyRefl[32 * current_radio_buffer_toggle + 24];
        (*(uint64 *)0x9200000EAC) = *(uint32 *)&aLucretiaMyRefl[32 * radio_buffer_toggle + 28];
        value_123 = 16 * value_118;
        if (!value_117 && *(uint64 *)((char *)&radio_data_2f2e70 + value_123 + 8) != 0 && is_radio_station_list_needed &&
            (uint32)(menu_frame_counter - radio_int_2f2e98) >= 0x1F && (value_111 < 0 || radio_byte_2f2e64 == 1 && radio_int_2cb3a0) &&
            menu_frame_counter - radio_retry_at >= 31 &&
            request_station_track_list(replacement_station_4, *(uint64 *)((char *)&radio_data_2f2e70 + value_123))) {
            station_name_hash_13 = (uint32)get_station_name_hash(replacement_station_4);
            text_26 = "new Mac song";
            if (value_111 < 0)
                text_26 = "was another song";
            write_log_line("airplay: carrier %d on %x (%s)", value_118, station_name_hash_13, text_26,
                           *(double *)&current_received_radio_track_offset, *(double *)&wide_1);
            radio_byte_2f2e64 = 0;
            radio_retry_at = menu_frame_counter;
        }
    } else {
        is_texture_update_pending = 0;
        (*(uint64 *)0x9200000EC4) = 0;
        (*(uint64 *)0x9200000EAC) = 0;
    }
    station_name_hash_12 = is_station_heard_recently_4 | value_149;
    value_119 = value_150;
    helper_shared_block_5 = helper_shared_block_6;
    if (value_150 && !(uint8)station_name_hash_12) {
        if (!radio_menu_option_value) {
            station_name_hash_12 = 0;
            goto LABEL_696;
        }
        value_120 = 0;
        job_entity = 0u;
        call_native_guarded(NATIVE_GET_LAST_DRIVEN_VEHICLE, 0, 0, &job_entity);
        entity_3 = get_entity_from_handle(&job_entity);
        value_121 = 1;
        if (entity_3) {
            station_name_hash_12 = 0;
            value_122 = game_6C8510(entity_3, 1, 0);
            if (!value_122) {
                value_120 = 0;
                goto LABEL_690;
            }
            value_120 = value_122;
            if (AT(uint8, value_122, 983)) {
                pointer_checked_5 = read_pointer_checked(value_122 + 448);
                station_name_hash_12 = get_station_name_hash(pointer_checked_5) == value_119;
                value_121 = 0;
            LABEL_690:
                if (value_120 != radio_long_2f2eb0 || station_name_hash_12 != radio_int_2cb3ac) {
                    if (value_121)
                        value_128 = -1;
                    else
                        value_128 = AT(uint8, value_120, 983);
                    write_log_line("airplay: left car radio %x on %d ours %d", value_120, value_128, station_name_hash_12);
                    radio_long_2f2eb0 = value_120;
                    radio_int_2cb3ac = station_name_hash_12;
                }
                goto LABEL_696;
            }
            value_121 = 0;
        }
        station_name_hash_12 = 0;
        goto LABEL_690;
    }
LABEL_696:
    if (!radio_menu_option_value)
        radio_int_2f29c8 = 0;
    result = (uint32)last_station_announced;
    if (last_station_announced < 0 || station_name_hash_12 == last_station_announced || value_119 && current_station_track_hash) {
        radio_int_2f2ea8 = 0;
        if (last_station_announced >= 0)
            station_name_hash_12 = last_station_announced;
        last_station_announced = station_name_hash_12;
    } else {
        result = (uint32)radio_int_2f2ea8;
        if (!radio_int_2f2ea8) {
            result = menu_frame_counter | 1u;
            radio_int_2f2ea8 = menu_frame_counter | 1;
        }
        if (!value_119)
            goto LABEL_714;
        value_129 = menu_frame_counter - result;
        result = 90;
        value_130 = 30;
        if (!station_name_hash_12)
            value_130 = 90;
        if (value_129 >= value_130) {
        LABEL_714:
            last_station_announced = station_name_hash_12;
            radio_int_2f2ea8 = 0;
            if (radio_menu_option_value) {
                result = (uint32)integrity_block_frame;
                if (helper_shared_block_5) {
                    if (!integrity_block_frame) {
                        if (station_name_hash_12) {
                            result = (uint32)radio_int_2f29c8;
                            if (!radio_int_2f29c8 || (uint32)(menu_frame_counter - radio_int_2f29c8) >= 0xD2F0)
                                return result;
                        } else {
                            if ((current_menu_page_number_3 & 2) == 0)
                                return result;
                            pointer_checked = helper_shared_block_5[4] == 0;
                            result = 5;
                            value_151 = 5;
                            if (pointer_checked)
                                return result;
                        }
                        send_airplay_command(value_151);
                        result = 0;
                        if (!station_name_hash_12)
                            result = menu_frame_counter | 1u;
                        radio_int_2f29c8 = result;
                    }
                }
            }
        }
    }
    return result;
}

// Switches the chosen custom station on or off when it changed.
// LEOSTRIP: removed (custom radio station).
int64 apply_custom_radio_station(int64 radio_station_list, int64 arg_1) {
    return 0;
}

// Unlocks and reorders a custom radio station and restores the old one.
// LEOSTRIP: removed (custom radio station).
int64 set_custom_station_state(int64 radio_station_list, uint32 arg_1, uint32 *pointer_1, int *pointer_2, int64 arg_2, int arg_3) {
    return 0;
}

// Tunes to another station when the custom one is switched off while playing.
int64 retune_after_custom_station_off(int64 radio_station_list, int arg_1) {
    int64 station_2, station_3, result, value_1, station_4, station_5, station_6, station_7;
    int value_2, i, station_name_hash, station_name_hash_2, station_track;
    int128 wide_1;
    int buffer_1[16];

    wide_1 = block_241a70;
    *(uint128 *)buffer_1 = 0u;
    call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_INDEX, 0, 0, buffer_1);
    station_2 = get_station_by_index(radio_station_list, buffer_1[0]);
    *(uint64 *)buffer_1 = 0;
    station_3 = station_2;
    result = call_native_guarded(NATIVE_GET_PLAYER_RADIO_STATION_HAS_STARTED, &wide_1, 1u, buffer_1);
    if ((buffer_1[0] & 1) != 0) {
        result = get_station_name_hash(station_3);
        if ((uint32)result == arg_1) {
            value_1 = game_21AF710(radio_station_list, 1);
            result = get_station_count(radio_station_list);
            value_2 = result;
            for (i = 0; value_2 != i; ++i) {
                station_4 = get_station_by_index(radio_station_list, i);
                result = get_station_kind_flags(station_4);
                if (!(uint32)result) {
                    result = get_station_name_hash(station_4);
                    if ((uint32)result != custom_station_id) {
                        station_5 = get_station_by_index(radio_station_list, i);
                        result = get_station_name_hash(station_5);
                        if ((uint32)result != second_custom_station_id) {
                            station_6 = get_station_by_index(radio_station_list, i);
                            station_name_hash = get_station_name_hash(station_6);
                            result = find_venue_station_slot(station_name_hash);
                            if (!(uint32)result) {
                                station_7 = get_station_by_index(radio_station_list, i);
                                station_name_hash_2 = get_station_name_hash(station_7);
                                station_track = query_station_track(value_1, station_7, 1);
                                return write_log_line("radio: custom station off while heard: tune to %d (%x) -> %d", i,
                                                      station_name_hash_2, station_track);
                            }
                        }
                    }
                }
            }
        }
    }
    return result;
}

// Writes a command to the helper's player mailbox and logs the outcome. Careful: this C does not know where the
// original gets rax from; the ELF uses the exact code.
int64 send_player_command(int64 arg_1) {
    int64 media_mailbox, value_1;
    const char *text;
    int32 buffer_1[16];

    media_mailbox = get_media_mailbox();
    if (media_mailbox) {
        AT(uint32, media_mailbox, 80) = arg_1;
        atomic_or(buffer_1, 0);
        ++AT(uint32, media_mailbox, 76);
        text = "sent";
        if ((media_player_state_bits & 1) == 0)
            text = "helper not running";
    } else {
        text = "no box";
    }
    return write_log_line("player: command %d -> %s", arg_1, text);
}

// Sets or restores the four game text labels used for the custom track.
int64 update_now_playing_labels(int arg_1, int64 arg_2, int64 arg_3) {
    int64 i, value_1, value_2, result;
    Vec256 *pointer_1;

    pointer_1 = &radio_block_2f2800;
    for (i = 0; i != 4; ++i) {
        if (arg_1 || *(uint64 *)pointer_1->m256_f32) {
            value_1 = arg_3;
            value_2 = 0;
            if ((i & 1) == 0)
                value_1 = arg_2;
            if (arg_1)
                value_2 = value_1;
            LOW8(result) = override_game_text_label(i, *(uint32 *)&aLucretiaMyRefl[32 * ((uint32)i >> 1) + 24 + 4 * (i & 1)], value_2);
        }
        pointer_1 = (Vec256 *)((char *)pointer_1 + 24);
    }
    return result;
}

// Chooses the station to tune to from the usable ones.
int64 pick_replacement_station(int64 radio_station_list, int arg_1, uint32 *pointer_1) {
    int station_index, value_1, is_station_selectable_2, value_9, value_11, value_12;
    int64 value_2, station, station_2, station_3, value_10;
    uint32 value_3, station_index_2, value_4, value_5, value_8, i, value_13, station_count;
    bool value_6, value_7;
    int *current_second_custom_station_id;

    station_index = 0;
    value_1 = 0;
    value_2 = 0;
    station_count = get_station_count(radio_station_list);
    value_12 = arg_1;
    while (station_index != station_count) {
        value_13 = station_index;
        station = get_station_by_index(radio_station_list, station_index);
        if ((uint32)is_station_selectable(station)) {
            value_11 = value_1;
            value_10 = value_2;
            value_3 = *(uint32 *)(get_station_settings(station) + 12);
            station_index_2 = 0;
            value_4 = 1;
            while (station_count != station_index_2) {
                station_2 = get_station_by_index(radio_station_list, station_index_2);
                is_station_selectable_2 = is_station_selectable(station_2);
                value_5 = -1;
                if (is_station_selectable_2)
                    value_5 = *(uint32 *)(get_station_settings(station_2) + 12);
                station_index = value_13;
                value_6 = station_index_2++ < value_13;
                value_4 += value_5 < value_3 || value_5 == value_3 && value_6;
            }
            value_2 = value_10;
            value_1 = (value_4 < 0x19) + value_11;
            if (value_4 >= 0x19)
                station = value_10;
            value_7 = value_4 == value_12;
            arg_1 = value_12;
            if (value_7)
                value_2 = station;
        }
        ++station_index;
    }
    *pointer_1 = value_1;
    value_8 = ~value_1 + arg_1;
    if (value_8 < 0xA) {
        if (value_8) {
            if (value_8 == 1)
                current_second_custom_station_id = &second_custom_station_id;
            else
                current_second_custom_station_id = (int *)((char *)&venue_station_slots + 4 * value_8 - 8);
        } else {
            current_second_custom_station_id = &custom_station_id;
        }
        value_9 = *current_second_custom_station_id;
        for (i = 0; value_9 && i < station_count; ++i) {
            station_3 = get_station_by_index(radio_station_list, i);
            if ((uint32)get_station_name_hash(station_3) == value_9)
                value_2 = station_3;
        }
    }
    return value_2;
}

// Replaces a game text label with our own text or restores it.
char override_game_text_label(int arg_1, int arg_2, int64 arg_3) {
    int64 value_1, value_4, value_5, i, value_9;
    char value_2, value_6, result;
    uint64 value_3, value_7;
    int value_8;
    uint128 *pointer_1;
    int64 *pointer_2;
    const char *text;
    uint128 *pointer_3;
    uint128 *pointer_4;
    uint128 *pointer_5;

    value_9 = arg_3;
    if (!arg_3 || *((uint64 *)&radio_data_2f27f0 + 3 * arg_1 + 2)) {
        value_7 = 0xFFFFFFFF00000000LL;
    LABEL_4:
        pointer_5 = 0;
        pointer_1 = 0;
        goto LABEL_5;
    }
    pointer_4 = (uint128 *)game_9D0100(128, 16);
    value_7 = 0xFFFFFFFF00000000LL;
    if (!pointer_4)
        goto LABEL_4;
    pointer_1 = pointer_4;
    pointer_4[6] = 0u;
    pointer_4[7] = 0u;
    pointer_4[4] = 0u;
    pointer_4[5] = 0u;
    pointer_4[2] = 0u;
    pointer_4[3] = 0u;
    *pointer_4 = 0u;
    pointer_4[1] = 0u;
    LOW8(pointer_4) = 1;
    pointer_5 = pointer_4;
LABEL_5:
    game_401050(GAME_EB6B330);
    value_8 = arg_2;
    value_1 = game_236B340(&value_7, arg_2, 0, 0);
    value_2 = 1;
    value_3 = value_1 - 0x10000;
    pointer_2 = (int64 *)((char *)&radio_data_2f27f0 + 24 * arg_1);
    value_4 = pointer_2[2];
    if (value_4) {
        if (value_3 >= 0x7FFFFFFF0000LL || value_1 != *pointer_2 || AT(uint64, value_1, 8) != value_4) {
            pointer_2[2] = 0;
            text = "lost: package reloaded";
            value_4 = 0;
            pointer_3 = pointer_1;
            goto LABEL_12;
        }
        if (!value_9) {
            value_5 = 0;
            text = "restored";
            pointer_3 = (uint128 *)pointer_2[2];
            AT(uint64, value_1, 8) = pointer_2[1];
            pointer_2[2] = 0;
            goto LABEL_26;
        }
        pointer_3 = pointer_1;
        value_2 = 0;
    } else {
        value_4 = 0;
        pointer_3 = pointer_1;
    }
    text = 0;
LABEL_12:
    value_5 = value_9;
    if (value_3 >= 0x7FFFFFFF0000LL || value_9 == 0 || (uint64)(AT(uint64, value_1, 8) - 0x10000LL) >= 0x7FFFFFFF0000LL)
        goto LABEL_26;
    if (((value_4 == 0) & (uint8) ~(uint8)pointer_5) != 0)
        goto LABEL_25;
    if (!value_4)
        value_4 = (int64)pointer_3;
    for (i = 0; i != 127; ++i) {
        value_6 = AT(uint8, value_5, i);
        if (!value_6)
            break;
        AT(uint8, value_4, i) = value_6;
    }
    AT(uint8, value_4, i) = 0;
    if (value_2) {
        *pointer_2 = value_1;
        text = "shows ours";
        pointer_2[1] = AT(uint64, value_1, 8);
        pointer_2[2] = value_4;
        AT(uint64, value_1, 8) = value_4;
    LABEL_25:
        pointer_3 = 0;
    }
LABEL_26:
    game_401000(GAME_EB6B330);
    if (pointer_3)
        game_7A4CA0(pointer_3);
    if (!text) {
        result = value_3 < 0x7FFFFFFF0000LL;
        if (value_3 < 0x7FFFFFFF0000LL || value_5 == 0)
            return result;
        text = "not loaded";
    }
    return write_log_line("airplay: label %x %s", value_8, text);
}

extern Vec256 ymmword_2D8064;

// Audio hook that mixes the menu's sounds and media into the game's voices.
int64 mix_menu_audio(int64 arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29, vector_30, vector_31, vector_32, vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39,
        vector_40, vector_41, vector_42;
    Vec128 vector_43, vector_44, vector_45, vector_46, vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53,
        vector_54, vector_55, vector_56;
    Vec128 vector_57, vector_58, vector_59, vector_60;
    int64 value_1, value_3, value_8, value_9, value_10, value_12, media_mailbox, media_mailbox_2, value_20, value_29, value_31, value_34,
        value_35, value_36;
    int64 value_39, value_50, value_52, value_54, value_55, value_63, value_64, n, value_66, value_67, value_68, ii, i, value_74;
    int64 value_87, value_91, j, k, m, value_97, is_valid_2, value_100, value_101;
    uint16 value_2;
    char value_4, value_19, value_47, value_76;
    int value_5, value_6, value_11, value_15, value_16, value_17, value_18, value_21, value_22, value_23, value_24, value_25, value_26,
        value_28;
    int value_37, value_45, value_48, value_49, value_51, value_56, value_57, value_58, value_65, value_70, value_71, value_72, value_75,
        value_77;
    int value_80, value_81, value_82, value_83, value_84, value_89, value_90, value_92, value_94, value_95, value_96,
        current_radio_channel_volumes_3, value_99;
    int32 is_audio_voice_marked_2, is_audio_voice_marked_3, is_valid, value_27, value_60, value_69, value_86;
    bool value_7, value_85;
    uint32 value_13, value_14, resampled_audio_block, value_38, value_42, value_62, value_78, value_79, value_102;
    float dot_product_2, amount_1, amount_2, amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11,
        amount_12, amount_13;
    float amount_14, amount_15, amount_16, fast_sine_wave_2, amount_17, amount_18, amount_20, amount_21, amount_22, amount_23, amount_24,
        amount_25, amount_26, amount_27;
    float amount_28, amount_29, amount_30, amount_31, amount_32, amount_33, amount_34, amount_35, amount_36, amount_37, amount_38,
        fast_sine_wave_3;
    uint64 value_30, value_32, value_33, current_emote_table, value_40, value_41, value_43, value_44, value_98;
    uint8 value_46, current_radio_channel_volumes_2, value_73, value_103;
    int64 value_53, value_59, value_93;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5;
    double decay_envelope, decay_envelope_2, amount_19, decay_envelope_3;
    uint32 value_61;
    int16 value_88;
    uint32 *current_radio_channel_volumes;
    volatile int32 *current_station_heard_counter;
    char *text_1;
    int *pointer_1;
    uint16 *pointer_2;
    uint16 *pointer_3;
    uint16 *pointer_4;
    int16 *pointer_5;
    uint8 *pointer_6;
    uint16 *pointer_7;
    float *pointer_8;
    int32 buffer_1[16];
    uint16 buffer_2[520];
    uint16 *pointer_9;
    uint16 buffer_3[8];

    // Never set in the original either: leftovers of the registers.
    memset_zero(vector_1);
    value_1 = game_A049F0(arg_1);
    LOW32(current_radio_channel_volumes) = menu_audio_right_level;
    value_2 = AT(uint16, arg_1, 52);
    value_3 = value_1;
    value_4 = 1;
    value_100 = arg_1;
    value_5 = value_2;
    if (menu_audio_right_level != value_2 || menu_audio_right_level < 0) {
        if (menu_audio_left_level < 0) {
            if (value_2 > 0xCCu)
                goto LABEL_12;
        } else if (menu_audio_left_level == value_2 || value_2 >= 0xCDu) {
        LABEL_9:
            if (menu_audio_left_level == value_2 && menu_audio_left_level >= 0) {
                LOW32(current_radio_channel_volumes) = 0;
                goto LABEL_11;
            }
        LABEL_12:
            is_audio_voice_marked_3 = is_audio_voice_marked(value_2);
            LOW8(is_audio_voice_marked_3) = is_audio_voice_marked_3 != 0;
            LOW32(current_radio_channel_volumes) = 0;
            value_4 = is_audio_voice_marked_3;
            is_audio_voice_marked_2 = is_audio_voice_marked_3;
            goto LABEL_13;
        }
        current_radio_channel_volumes = radio_channel_volumes;
        value_6 = radio_channel_volumes[value_2 >> 5];
        if (_bittest(&value_6, value_2)) {
            LOW8(current_radio_channel_volumes) = radio_int_2f2b08 != 0;
        LABEL_11:
            is_audio_voice_marked_2 = 0;
            goto LABEL_13;
        }
        goto LABEL_9;
    }
    is_audio_voice_marked_2 = 0;
    LOW8(current_radio_channel_volumes) = 1;
LABEL_13:
    vector_58.m128_u64[0] = menu_audio_source_state;
    value_7 = (uint8)menu_audio_source_state == value_5 + 1;
    if (((uint8)(value_7 | value_4) & ((uint8)value_3 != 0)) != 1)
        return value_3;
    vector_57.m128_i32[0] = is_audio_voice_marked_2;
    current_radio_channel_volumes_3 = (int)current_radio_channel_volumes;
    value_101 = value_3;
    atomic_increment(&int_3020cc);
    value_8 = (*(uint64 *)GAME_E142B98);
    value_9 = (*(uint64 *)GAME_EBBB860);
    is_valid_2 = (uint32)is_valid_pointer((*(uint64 *)GAME_E142B98)) ? AT(uint64, value_8, 40) : 0LL;
    value_10 = AT(uint16, value_100, 120);
    is_valid = (uint32)is_valid_pointer(value_9) ? AT(uint32, value_9, 5448) : station_heard_counter + 1;
    value_3 = value_101;
    if (!(uint32)is_valid_pointer(is_valid_2) || (uint16)(value_10 - 5) < 0xFFFCu)
        return value_3;
    value_103 = value_7 & ~value_4;
    if (!value_103) {
        value_11 = 0;
        if (vector_57.m128_i8[0]) {
        LABEL_137:
            value_12 = value_100;
            goto LABEL_138;
        }
        current_station_heard_counter = &station_heard_counter;
        if ((uint8)current_radio_channel_volumes_3)
            current_station_heard_counter = &int_2f2c30;
        value_12 = value_100;
        if (atomic_exchange(current_station_heard_counter, is_valid) == is_valid)
            goto LABEL_138;
        if ((uint8)current_radio_channel_volumes_3) {
            if (is_tv_audio_playable()) {
                media_mailbox = get_media_mailbox();
                if (is_tv_audio_playable()) {
                    value_19 = radio_byte_2f2b44;
                    radio_byte_2f2b44 = 0;
                    if (value_19) {
                        AT(uint32, media_mailbox, 96) = AT(uint32, media_mailbox, 52);
                        radio_byte_302594 = 0;
                    }
                    text_1 = &radio_byte_302594;
                    media_mailbox_2 = media_mailbox;
                LABEL_46:
                    resampled_audio_block = read_resampled_audio_block(media_mailbox_2, text_1, buffer_2);
                    atomic_add(&int_3020d0, resampled_audio_block);
                    value_11 = 256;
                    value_3 = value_101;
                    if (resampled_audio_block > 0xFF)
                        goto LABEL_138;
                LABEL_92:
                    atomic_increment(&int_3020d4);
                    value_11 = resampled_audio_block;
                    goto LABEL_138;
                }
                goto LABEL_91;
            }
        } else if (is_radio_audio_playable()) {
            if (is_radio_audio_playable()) {
                text_1 = (char *)&radio_data_302595;
                media_mailbox_2 = get_helper_shared_block();
                goto LABEL_46;
            }
        LABEL_91:
            atomic_or(buffer_1, 0);
            value_3 = value_101;
            resampled_audio_block = 0;
            goto LABEL_92;
        }
        atomic_increment(&int_3020d8);
        goto LABEL_138;
    }
    value_11 = 0;
    value_12 = value_100;
    value_13 = is_valid - atomic_exchange(&radio_int_3022f0, is_valid);
    if (!value_13)
        goto LABEL_138;
    value_14 = HIGH8(vector_58.m128_i32[0]);
    if (!HIGH8(vector_58.m128_i32[0])) {
        radio_int_3022f4 = 0;
        goto LABEL_138;
    }
    if (value_14 == 253) {
        radio_int_3022f4 = 0;
        value_20 = 0;
        value_21 = -1;
        pointer_1 = (int *)&data_2f2290;
        value_22 = 0;
        while (value_20 != 5) {
            value_23 = *pointer_1;
            if (*pointer_1) {
                value_24 = value_20;
                if (value_21 >= 0 && value_23 - value_22 <= 0) {
                    value_24 = value_21;
                    value_23 = value_22;
                }
                value_21 = value_24;
                value_22 = value_23;
            }
            ++value_20;
            ++pointer_1;
        }
        if (value_21 < 0 || value_22 == radio_int_302588) {
            value_26 = radio_int_30258c;
        } else {
            radio_int_302588 = value_22;
            value_25 = radio_data_2c1388[value_21];
            ++radio_int_302590;
            value_26 = (16 * radio_int_302590) | value_25;
            radio_int_30258c = value_26;
        }
        if (value_26 && (uint32)(menu_frame_counter - value_22) >= 0x5B)
            radio_int_30256c = value_26;
        value_45 = -1640531527;
        wide_5 = (uint32)int_2d8ecc;
        value_46 = v_cmpltss((Vec128)0x3A83126Fu, (Vec128)(uint32)portal_hum_volume).m128_u8[0];
        amount_11 = (float)int_2ca11c;
        amount_37 = *(float *)&portal_hum_volume;
        if (radio_int_302570)
            value_45 = radio_int_302570;
        radio_int_302570 = value_45;
        value_99 = radio_int_302578;
        value_47 = value_46 | v_cmpltss((Vec128)0x3A03126Fu, (Vec128)(uint32)radio_int_302578).m128_u8[0];
        if (value_26 != radio_int_30256c) {
            radio_int_30256c = value_26;
            value_48 = value_26 & 0xF;
            if ((uint32)(value_48 - 5) >= 0xFFFFFFFC) {
                value_49 = radio_int_302574++ & 3;
                value_50 = (uint32)(32 * value_49);
                amount_12 = radio_data_2c1390[value_48];
                *(uint32 *)((char *)&audio_voice_timers + value_50) = 0;
                *(uint32 *)((char *)&audio_voice_timers + value_50 + 4) = (int)(float)(amount_12 * 48000.0);
                *(uint32 *)((char *)&audio_voice_timers + value_50 + 8) = value_48;
                *(uint32 *)((char *)&audio_voice_timers + value_50 + 28) = 0;
                *(uint128 *)((char *)&audio_voice_timers + value_50 + 12) = 0u;
            }
        }
        value_51 = value_47 & 1;
        value_52 = 0;
        amount_38 = amount_11 * 0.0099999998;
        while (value_52 != 128) {
            value_53 = *(uint32 *)((char *)&audio_voice_timers + value_52) < *(uint32 *)((char *)&audio_voice_timers + value_52 + 4);
            value_52 += 32;
            value_51 |= value_53;
        }
        if (!value_51) {
            value_11 = 0;
            goto LABEL_136;
        }
        LOW32(wide_1) = 0x80000000;
        DWORD1(wide_1) = 0x80000000;
        DWORD2(wide_1) = 0x80000000;
        HIGH32(wide_1) = 0x80000000;
        pointer_3 = buffer_2;
        value_54 = 0;
        vector_53 = (Vec128)(uint64)radio_long_30257c;
        value_102 = radio_int_302584;
        wide_4 = wide_1 ^ wide_5;
        while (value_54 != 256) {
            amount_13 = 0.0;
            value_55 = 0;
            value_97 = value_54;
            pointer_9 = pointer_3;
            while (value_55 != 128) {
                value_56 = *(uint32 *)((char *)&audio_voice_timers + value_55);
                value_57 = *(uint32 *)((char *)&audio_voice_timers + value_55 + 4);
                if (value_56 < value_57) {
                    vector_15 = vector_1;
                    vector_15.m128_f32[0] = (float)value_56;
                    vector_55.m128_f32[0] = amount_13;
                    vector_16 = vector_15;
                    vector_16.m128_f32[0] = (float)value_56 / 48000.0;
                    amount_14 = (float)value_57 / 48000.0;
                    value_45 ^= (value_45 << 13) ^ ((value_45 ^ (uint32)(value_45 << 13)) >> 17) ^
                                (32 * (value_45 ^ (value_45 << 13) ^ ((value_45 ^ (uint32)(value_45 << 13)) >> 17)));
                    radio_int_302570 = value_45;
                    *(uint32 *)((char *)&audio_voice_timers + value_55) = value_56 + 1;
                    amount_15 = (float)(int16)value_45 * 0.000030517578;
                    value_58 = *(uint32 *)((char *)&audio_voice_timers + value_55 + 8);
                    vector_58 = vector_16;
                    vector_57.m128_f32[0] = amount_14;
                    if (value_58 > 2) {
                        if (value_58 == 3) {
                            vector_29 = (Vec128)0xC3820000;
                            vector_30 = (Vec128) * (uint64 *)((char *)&audio_voice_timers + value_55 + 12);
                            vector_60.m128_f32[0] = (float)(int16)value_45 * 0.000030517578;
                            vector_29.m128_f32[0] = (float)((float)(vector_16.m128_f32[0] * -260.0) + 210.0) / 48000.0;
                            vector_31 = v_addps(v_blendps(vector_29, (Vec128)(*(int128 *)0x242490LL), 14), vector_30);
                            vector_56 = vector_31;
                            *(uint64 *)((char *)&audio_voice_timers + value_55 + 12) = vector_31.m128_u64[0];
                            vector_59.m128_i32[0] = fast_sine_wave(AS(vec_f4, vector_31));
                            vector_32 = vector_56;
                            vector_32.m128_f32[0] = vector_56.m128_f32[0] * 3.0;
                            vector_59.m128_f32[0] = (float)(fast_sine_wave(AS(vec_f4, vector_32)) * 0.5) + vector_59.m128_f32[0];
                            vector_33 = vector_56;
                            vector_33.m128_f32[0] = vector_56.m128_f32[0] * 5.0;
                            vector_33.m128_f32[0] = fast_sine_wave(AS(vec_f4, vector_33));
                            amount_18 = vector_60.m128_f32[0];
                            *(uint64 *)&amount_19 = vector_60.m128_u32[0];
                            *(float *)&amount_19 =
                                (float)(0.25 * (float)(vector_60.m128_f32[0] - *(float *)((char *)&audio_voice_timers + value_55 + 24))) +
                                *(float *)((char *)&audio_voice_timers + value_55 + 24);
                            vector_60.m128_f32[0] = (float)((float)(vector_33.m128_f32[0] * 0.30000001) + vector_59.m128_f32[0]) * 0.34;
                            vector_34 = v_movshdup(vector_56);
                            vector_59.m128_i32[0] = LOW32(amount_19);
                            *(uint32 *)((char *)&audio_voice_timers + value_55 + 24) = LOW32(amount_19);
                            vector_60.m128_f32[0] =
                                (float)((float)((float)(fast_sine_wave(AS(vec_f4, vector_34)) * 0.40000001) + 0.60000002) *
                                        vector_60.m128_f32[0]) +
                                (float)(vector_59.m128_f32[0] * 0.25);
                            *(double *)vector_33.m128_u64 =
                                AS(double,
                                   ((vec_f4 (*)())get_decay_envelope)(vector_58.m128_f32[0], vector_57.m128_f32[0], amount_18, amount_19));
                            amount_16 = vector_33.m128_f32[0] * vector_60.m128_f32[0];
                            vector_35 = (Vec128)vector_57.m128_u32[0];
                            vector_36 = vector_58;
                            amount_20 = vector_55.m128_f32[0];
                        } else {
                            vector_37 = vector_16;
                            vector_37.m128_f32[0] = vector_16.m128_f32[0] / amount_14;
                            if ((float)(vector_16.m128_f32[0] / amount_14) >= 0.34999999) {
                                vector_60.m128_f32[0] = (float)(int16)value_45 * 0.000030517578;
                                vector_56 = vector_37;
                                decay_envelope_3 =
                                    AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_37.m128_f32[0] + -0.34999999, 0.64999998,
                                                                                  amount_15, AS_DOUBLE(1045220557)));
                                vector_37 = vector_56;
                                amount_15 = vector_60.m128_f32[0];
                                amount_21 = *(float *)&decay_envelope_3;
                            } else {
                                amount_21 = vector_37.m128_f32[0] / 0.34999999;
                            }
                            vector_38 = (Vec128)0x3F4CCCCDu;
                            vector_60.m128_f32[0] = amount_21;
                            vector_38.m128_f32[0] = 0.80000001 - vector_37.m128_f32[0];
                            value_61 = v_blendvps(vector_38, vector_37, v_cmpltss(vector_37, (Vec128)0x3ECCCCCDu)).m128_u32[0];
                            vector_39 = vector_37;
                            vector_39.m128_i32[1] = value_61;
                            vector_40.m128_i32[0] = 1195081728;
                            vector_40.m128_i32[1] = 1195081728;
                            vector_40.m128_i32[2] = 1195081728;
                            vector_40.m128_i32[3] = 1195081728;
                            vector_41 = v_addps(
                                v_divps(v_fmadd132ps(vector_39, (Vec128)0x43A5000042C00000uLL, (Vec128)(*(int128 *)0x2422E0LL)), vector_40),
                                (Vec128) * (uint64 *)((char *)&audio_voice_timers + value_55 + 12));
                            *(uint64 *)((char *)&audio_voice_timers + value_55 + 12) = vector_41.m128_u64[0];
                            vector_52 = vector_41;
                            amount_22 = (float)((float)(amount_15 - *(float *)((char *)&audio_voice_timers + value_55 + 24)) *
                                                (float)((float)(amount_21 * 0.22) + 0.029999999)) +
                                        *(float *)((char *)&audio_voice_timers + value_55 + 24);
                            *(float *)((char *)&audio_voice_timers + value_55 + 24) = amount_22;
                            vector_59.m128_f32[0] = amount_22;
                            *(float *)&value_62 =
                                (float)((float)(amount_22 - *(float *)((char *)&audio_voice_timers + value_55 + 28)) * 0.012) +
                                *(float *)((char *)&audio_voice_timers + value_55 + 28);
                            fast_sine_wave_3 = *(float *)&value_62;
                            *(float *)((char *)&audio_voice_timers + value_55 + 28) = *(float *)&value_62;
                            vector_56.m128_f32[0] = fast_sine_wave(AS(vec_f4, vector_41)) * 0.5;
                            *(double *)vector_39.m128_u64 =
                                AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_58.m128_f32[0], vector_57.m128_f32[0], amount_15,
                                                                              AS_DOUBLE(value_62)));
                            vector_54.m128_i32[0] = vector_39.m128_i32[0];
                            vector_59.m128_f32[0] = vector_59.m128_f32[0] - fast_sine_wave_3;
                            vector_39.m128_f32[0] = fast_sine_wave(AS(vec_f4, v_movshdup(vector_52)));
                            vector_35 = (Vec128)vector_57.m128_u32[0];
                            vector_36 = vector_58;
                            amount_20 = vector_55.m128_f32[0];
                            amount_16 = (float)(vector_54.m128_f32[0] * vector_56.m128_f32[0]) +
                                        (float)((float)((float)(vector_59.m128_f32[0] * 1.5) + (float)(vector_39.m128_f32[0] * 0.1)) *
                                                vector_60.m128_f32[0]);
                        }
                    } else {
                        vector_17.m128_i32[0] = vector_16.m128_i32[0];
                        vector_17.m128_i32[1] = vector_16.m128_i32[0];
                        vector_17.m128_i32[2] = vector_16.m128_i32[0];
                        vector_17.m128_i32[3] = vector_16.m128_i32[0];
                        vector_60.m128_f32[0] = (float)(int16)value_45 * 0.000030517578;
                        value_59 = value_58 == 1;
                        vector_18 = (Vec128)0x3E23D70Au;
                        vector_18.m128_f32[1] = amount_14 + -0.13;
                        vector_19 = v_blendvps((Vec128)0x3F800000u, v_divps(v_addps(vector_17, (Vec128)radio_block_2412d0), vector_18),
                                               v_cmpltps(v_blendps(vector_17, (Vec128)(*(int128 *)0x241E50LL), 14),
                                                         v_blendps((Vec128)0x3E23D70Au, vector_17, 2)));
                        vector_20 = (Vec128)0x40000000u;
                        vector_56 = vector_19;
                        vector_20.m128_f32[0] = 2.0 - vector_19.m128_f32[0];
                        vector_59 = vector_20;
                        vector_54 = v_mulps(vector_19, (Vec128)radio_block_240bf0);
                        vector_20.m128_u64[1] = vector_16.m128_u64[1];
                        *(double *)vector_20.m128_u64 =
                            AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_16.m128_f32[0], 0.2, 1.0, AS_DOUBLE(1045220557)));
                        vector_21.m128_i32[0] = vector_59.m128_i32[0];
                        vector_21.m128_i32[1] = 1129447424;
                        vector_21.m128_i32[2] = 1129709568;
                        vector_19.m128_i32[3] = 0x80000000;
                        vector_19.m128_i32[2] = *(uint64 *)((char *)&audio_voice_timers + value_55 + 20);
                        vector_18.m128_i32[0] = *(uint32 *)((char *)&audio_voice_timers + value_55 + 24);
                        vector_19.m128_u64[0] = *(uint64 *)((char *)&audio_voice_timers + value_55 + 12);
                        vector_21.m128_f32[3] = (float)(vector_20.m128_f32[0] * 0.34999999) + 0.1;
                        vector_20.m128_f32[0] =
                            (float)((float)(vector_60.m128_f32[0] - vector_18.m128_f32[0]) * vector_21.m128_f32[3]) + vector_18.m128_f32[0];
                        vector_22 = vector_20;
                        vector_59 = vector_20;
                        vector_23 = vector_54;
                        vector_23.m128_f32[3] = vector_60.m128_f32[0] - vector_18.m128_f32[0];
                        value_60 = vector_18.m128_i32[0];
                        vector_24 = (Vec128)radio_block_240c00;
                        vector_24.m128_i32[3] = value_60;
                        vector_25.m128_i32[0] = 1065353216;
                        vector_25.m128_i32[1] = 1065353216;
                        vector_25.m128_i32[3] = 1065353216;
                        vector_25.m128_i32[2] = radio_data_244040[value_59];
                        vector_26 = v_addps(
                            v_divps(v_mulps(v_mulps(v_fmadd231ps(vector_24, v_shufps(vector_23, vector_23, 212), vector_21), vector_25),
                                            v_shufps((Vec128)vector_25.m128_u32[2], (Vec128)(*(int128 *)0x242220LL), 224)),
                                    (Vec128)radio_block_2410f0),
                            vector_19);
                        *(Vec128 *)((char *)&audio_voice_timers + value_55 + 12) = vector_26;
                        vector_60 = vector_26;
                        vector_24.m128_i32[0] = *(uint32 *)((char *)&audio_voice_timers + value_55 + 28);
                        vector_54.m128_f32[0] =
                            (float)((float)(vector_22.m128_f32[0] - vector_24.m128_f32[0]) * 0.039999999) + vector_24.m128_f32[0];
                        *(float *)((char *)&audio_voice_timers + value_55 + 28) = vector_54.m128_f32[0];
                        fast_sine_wave_3 = fast_sine_wave(AS(vec_f4, vector_26));
                        vector_27 = vector_60;
                        vector_27.m128_f32[0] = vector_60.m128_f32[0] * 2.01;
                        fast_sine_wave_3 = (float)(fast_sine_wave_3 * 0.55000001) + (float)(fast_sine_wave(AS(vec_f4, vector_27)) * 0.2);
                        *(double *)vector_27.m128_u64 =
                            AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_58.m128_f32[0], 0.19, vector_24.m128_f32[0],
                                                                          *(double *)vector_25.m128_u64));
                        vector_52.m128_i32[0] = vector_27.m128_i32[0];
                        vector_54.m128_f32[0] = vector_59.m128_f32[0] - vector_54.m128_f32[0];
                        vector_59.m128_f32[0] = vector_54.m128_f32[0] * 0.89999998;
                        decay_envelope =
                            AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_58.m128_f32[0], 0.23999999, vector_24.m128_f32[0],
                                                                          *(double *)vector_25.m128_u64));
                        vector_28 = v_movshdup(vector_56);
                        amount_16 =
                            (float)(vector_52.m128_f32[0] * fast_sine_wave_3) + (float)(*(float *)&decay_envelope * vector_59.m128_f32[0]);
                        if (vector_28.m128_f32[0] <= 0.0) {
                            amount_20 = vector_55.m128_f32[0];
                            vector_36 = vector_58;
                            vector_35 = (Vec128)vector_57.m128_u32[0];
                        } else {
                            vector_56.m128_f32[0] = (float)(vector_52.m128_f32[0] * fast_sine_wave_3) +
                                                    (float)(*(float *)&decay_envelope * vector_59.m128_f32[0]);
                            vector_59 = vector_28;
                            fast_sine_wave_3 = fast_sine_wave(AS(vec_f4, v_movshdup(vector_60)));
                            fast_sine_wave_2 = fast_sine_wave(AS(vec_f4, (Vec128)v_permilpd((Vec128)vector_60, 1)));
                            amount_17 = (float)(vector_54.m128_f32[0] * 0.5) +
                                        (float)((float)(fast_sine_wave_3 * 0.34) + (float)(fast_sine_wave_2 * 0.2));
                            if (vector_59.m128_f32[0] >= 0.25) {
                                vector_60.m128_f32[0] = (float)(vector_54.m128_f32[0] * 0.5) +
                                                        (float)((float)(fast_sine_wave_3 * 0.34) + (float)(fast_sine_wave_2 * 0.2));
                                decay_envelope_2 = AS(double, ((vec_f4 (*)())get_decay_envelope)(vector_59.m128_f32[0] + -0.25, 0.75,
                                                                                                 amount_17, AS_DOUBLE(1045220557)));
                                amount_17 = vector_60.m128_f32[0];
                            } else {
                                *(float *)&decay_envelope_2 = vector_59.m128_f32[0] * 4.0;
                            }
                            amount_20 = vector_55.m128_f32[0];
                            vector_36 = vector_58;
                            vector_35 = (Vec128)vector_57.m128_u32[0];
                            amount_16 = (float)(amount_17 * *(float *)&decay_envelope_2) + vector_56.m128_f32[0];
                        }
                    }
                    vector_42 = vector_35;
                    vector_42.m128_f32[0] = vector_35.m128_f32[0] - vector_36.m128_f32[0];
                    amount_23 = (float)(vector_35.m128_f32[0] - vector_36.m128_f32[0]) / 0.02;
                    vector_43 = vector_42;
                    vector_43.m128_f32[0] = amount_23;
                    vector_42.m128_i32[0] =
                        v_blendvps((Vec128)0x3F800000u, vector_43, v_cmpltss(vector_42, (Vec128)0x3CA3D70Au)).m128_u32[0];
                    vector_44 = vector_36;
                    vector_44.m128_f32[0] = vector_36.m128_f32[0] / 0.0040000002;
                    amount_13 =
                        amount_20 +
                        (float)(maxf(0.0, vector_42.m128_f32[0]) *
                                (float)(v_blendvps((Vec128)0x3F800000u, vector_44, v_cmpltss(vector_36, (Vec128)0x3B83126Fu)).m128_f32[0] *
                                        amount_16));
                }
                value_55 += 32;
            }
            vector_55.m128_f32[0] = amount_13;
            vector_45 = (Vec128)value_102;
            vector_45.m128_f32[0] = *(float *)&value_102 + 0.0000064583332;
            vector_58.m128_f32[0] = (float)((float)(amount_37 - *(float *)&value_99) * 0.00025000001) + *(float *)&value_99;
            vector_46 = v_addps((Vec128)0x3B287B6D3ADFEA28uLL, vector_53);
            vector_47 = v_subps(vector_46, v_cvtdq2ps(v_cvttps2dq(vector_46)));
            vector_48.m128_i32[0] = vector_47.m128_i32[1];
            *(uint64 *)((char *)vector_48.m128_u64 + 4) = JOIN64(vector_47.m128_u32[3], vector_47.m128_u32[1]);
            vector_48.m128_i32[3] = vector_47.m128_i32[3];
            vector_53 = vector_47;
            vector_57 = vector_48;
            *(float *)&value_102 = (float)(*(float *)&value_102 + 0.0000064583332) - v_cvtdq2ps(v_cvttps2dq(vector_45)).m128_f32[0];
            vector_60.m128_i32[0] = fast_sine_wave(AS(vec_f4, vector_47));
            vector_57.m128_f32[0] = (float)(vector_60.m128_f32[0] * 0.5) + (float)(fast_sine_wave(AS(vec_f4, vector_57)) * 0.30000001);
            vector_49 = vector_53;
            vector_49.m128_f32[0] = vector_53.m128_f32[0] * 3.0;
            vector_57.m128_f32[0] =
                (float)((float)(fast_sine_wave(AS(vec_f4, vector_49)) * 0.12) + vector_57.m128_f32[0]) * vector_58.m128_f32[0];
            vector_49.m128_f32[0] = fast_sine_wave(AS(vec_f4, (Vec128)value_102));
            amount_24 = vector_55.m128_f32[0];
            pointer_4 = pointer_9;
            value_63 = value_97;
            value_64 = 0;
            amount_25 = (float)((float)((float)(0.2 * vector_49.m128_f32[0]) + 0.80000001) * vector_57.m128_f32[0]) * 0.16;
            while (value_64 != 2) {
                amount_26 = *(float *)&wide_4;
                if (value_64)
                    amount_26 = *(float *)&wide_5;
                LOW16(value_65) = -32111;
                amount_27 = (float)((float)(amount_24 * 0.62) + (float)(amount_25 * (float)((float)(amount_26 * 0.5) + 1.0))) * amount_38;
                if (amount_27 >= -0.98000002)
                    value_65 = (int)(float)(minf(0.98000002, amount_27) * 32767.0);
                pointer_4[value_64++] = value_65;
            }
            value_54 = value_63 + 1;
            pointer_3 = pointer_4 + 2;
            value_99 = vector_58.m128_i32[0];
        }
        radio_int_302578 = value_99;
        radio_long_30257c = vector_53.m128_u64[0];
        radio_int_302584 = value_102;
    LABEL_135:
        value_11 = 256;
    LABEL_136:
        value_3 = value_101;
        goto LABEL_137;
    }
    if (value_14 == 254) {
        radio_int_3022f4 = 0;
        value_27 = 0;
        if (drone_physics_parameters)
            value_27 = AT(uint32, drone_physics_parameters, 116);
        vector_58.m128_i32[0] = value_27;
        wide_3 = *(uint128 *)&ymmword_2D8064.m256_f32[3];
        dot_product_2 = dot_product_18378e((float *)&drone_velocity_xy, (float *)&drone_velocity_xy);
        amount_1 = vector_58.m128_f32[0];
        value_28 = int_2ca118;
        value_29 = 0;
        value_30 = (uint64)&radio_data_2415b0;
        vector_60.m128_i32[0] = 0;
        while (value_29 != 8) {
            amount_2 = *(float *)((char *)&wide_3 + value_29 * 2);
            vector_2 = AS(Vec128, 0u);
            if (amount_1 > 0.0) {
                vector_3 = (Vec128) * (uint32 *)((char *)&wide_3 + value_29 * 2);
                vector_3.m128_f32[0] = amount_2 / amount_1;
                vector_4 = (Vec128)0x3FA66666u;
                vector_4.m128_i32[0] = minf(1.3, amount_2 / amount_1);
                vector_2 = v_andnps(v_cmpltss(vector_3, (Vec128)0LL), vector_4);
            }
            amount_3 = vector_60.m128_f32[0];
            *(float *)&buffer_3[value_29] = (float)(amount_2 / 60.0) * *(float *)((char *)&radio_data_2415b0 + value_29 * 2);
            vector_5 = vector_2;
            vector_5.m128_f32[0] = vector_2.m128_f32[0] * 3.0;
            vector_60.m128_f32[0] = (float)((float)(vector_2.m128_f32[0] * vector_2.m128_f32[0]) * 0.050000001) + amount_3;
            vector_6 = (Vec128)0x3F800000u;
            vector_6.m128_i32[0] = minf(1.0, vector_2.m128_f32[0] * 3.0);
            *(float *)&buffer_2[value_29 + 512] =
                (float)((float)(vector_2.m128_f32[0] * (float)(vector_2.m128_f32[0] * 0.66000003)) + 0.34) *
                v_andnps(v_cmpltss(vector_5, (Vec128)0LL), vector_6).m128_f32[0];
            value_29 += 2;
        }
        amount_4 = sqrtf(dot_product_2);
        value_31 = 625341585;
        pointer_2 = buffer_2;
        amount_5 = (float)value_28 / 100.0;
        if (radio_int_3024e8)
            value_31 = (uint32)radio_int_3024e8;
        value_32 = 0;
        *(float *)&wide_4 = amount_5;
        vector_60.m128_f32[0] = (float)(minf(1.0, (float)(amount_4 * amount_4) / 1600.0) * 0.16) + vector_60.m128_f32[0];
        while (value_32 != 256) {
            vector_7 = AS(Vec128, 0u);
            value_33 = 0;
            vector_59.m128_u64[0] = value_32;
            vector_56.m128_i32[0] = value_31;
            *(uint64 *)&wide_5 = pointer_2;
            while (value_33 != 4) {
                vector_55 = vector_7;
                vector_8 = (Vec128) * (uint32 *)&buffer_3[2 * value_33];
                amount_6 = *((float *)&audio_voice_filter_state + value_33 + 8);
                value_34 = 0;
                vector_8.m128_f32[0] =
                    (float)(3.0 *
                            (float)((float)(vector_8.m128_f32[0] - *((float *)&audio_voice_filter_state + value_33 + 4)) * 0.00390625)) +
                    *((float *)&audio_voice_filter_state + value_33 + 4);
                amount_7 = *(float *)&buffer_2[2 * value_33 + 512];
                *((uint32 *)&audio_voice_filter_state + value_33 + 4) = vector_8.m128_i32[0];
                amount_8 = (float)(3.0 * (float)((float)(amount_7 - amount_6) * 0.00390625)) + amount_6;
                *((float *)&audio_voice_filter_state + value_33 + 8) = amount_8;
                amount_38 = amount_8;
                vector_8.m128_f32[0] = (float)(vector_8.m128_f32[0] / 48000.0) + *((float *)&audio_voice_filter_state + value_33);
                amount_9 = 0.0;
                vector_57.m128_f32[0] = vector_8.m128_f32[0] - AS_FLOAT(v_cmpless((Vec128)0x3F800000u, vector_8).m128_u32[0] & 0x3F800000);
                *((uint32 *)&audio_voice_filter_state + value_33) = vector_57.m128_i32[0];
                while (value_34 != 5) {
                    vector_9 = (Vec128)vector_57.m128_u32[0];
                    vector_58.m128_f32[0] = amount_9;
                    vector_9.m128_f32[0] = vector_57.m128_f32[0] * radio_data_2c1360[2 * value_34];
                    vector_9.m128_f32[0] = vector_9.m128_f32[0] - v_cvtdq2ps(v_cvttps2dq(vector_9)).m128_f32[0];
                    vector_10 = vector_9;
                    vector_10.m128_f32[0] = vector_9.m128_f32[0] + -1.0;
                    vector_9.m128_f32[0] = ((float (*)())sine_approximation)(
                        value_31, pointer_2, value_30,
                        v_blendvps(vector_9, vector_10, v_cmpltss((Vec128)0x3F000000u, vector_9)).m128_f32[0] * 6.2831855);
                    amount_9 = (float)(vector_9.m128_f32[0] * radio_data_2c1360[2 * value_34++ + 1]) + vector_58.m128_f32[0];
                }
                LOW8(value_32) = value_33++ < 2;
                vector_11.m128_f32[0] = (float)(amount_38 * 0.14) * amount_9;
                vector_11.m128_f32[1] = vector_11.m128_f32[0];
                vector_11.m128_f32[2] = vector_11.m128_f32[0];
                vector_11.m128_f32[3] = vector_11.m128_f32[0];
                vector_7 = v_fmadd231ps(vector_55,
                                        v_blendvps((Vec128)0x3F59999A3F933333uLL, (Vec128)radio_block_241100,
                                                   (Vec128)v_pslld(v_pbroadcastb((Vec128)(uint32)value_32), 31)),
                                        vector_11);
            }
            value_98 = vector_7.m128_u64[0];
            value_35 = wide_5;
            amount_10 = (float)((float)(vector_60.m128_f32[0] - *(float *)&audio_output_filter_level) * 0.00390625) +
                        *(float *)&audio_output_filter_level;
            value_36 = 0;
            value_31 = vector_56.m128_i32[0] ^ (vector_56.m128_i32[0] << 13) ^
                       ((uint32)(vector_56.m128_i32[0] ^ (vector_56.m128_i32[0] << 13)) >> 17) ^
                       (32 * (vector_56.m128_i32[0] ^ (vector_56.m128_i32[0] << 13) ^
                              ((uint32)(vector_56.m128_i32[0] ^ (vector_56.m128_i32[0] << 13)) >> 17)));
            value_37 = 0;
            *(float *)&audio_output_filter_level = amount_10;
            while (value_36 != 2) {
                value_38 = (uint32)value_31 >> value_37;
                vector_12.m128_i32[0] = -956637358;
                vector_12.m128_i32[1] = -956637358;
                vector_12.m128_i32[2] = -956637358;
                vector_12.m128_i32[3] = -956637358;
                value_37 += 16;
                vector_13 = vector_1;
                vector_13.m128_f32[0] = (float)((float)((float)((float)(int16)value_38 * 0.000030517578) -
                                                        *((float *)&audio_voice_filter_state + value_36 + 13)) *
                                                0.34999999) +
                                        *((float *)&audio_voice_filter_state + value_36 + 13);
                vector_14 = (Vec128)0x3F7AE148u;
                *((uint32 *)&audio_voice_filter_state + value_36 + 13) = vector_13.m128_i32[0];
                vector_13.m128_f32[0] =
                    (float)((float)(amount_10 * vector_13.m128_f32[0]) + *(float *)&buffer_3[2 * value_36 - 4]) * *(float *)&wide_4;
                vector_14.m128_f32[0] = minf(0.98000002, vector_13.m128_f32[0]) * 32767.0;
                *(uint32 *)&buffer_3[2 * value_36 - 4] = vector_13.m128_i32[0];
                value_30 = (uint32)(int)v_blendvps(vector_14, vector_12, v_cmpltss(vector_13, (Vec128)0xBF7AE148)).m128_f32[0];
                *(uint16 *)(value_35 + 2 * value_36++) = value_30;
            }
            pointer_2 = (uint16 *)(value_35 + 4);
            value_32 = vector_59.m128_u64[0] + 1;
        }
        radio_int_3024e8 = value_31;
        goto LABEL_135;
    }
    if (value_14 != 255) {
        current_emote_table = emote_table;
        if (!emote_table || (uint32)vector_58.m128_u8[1] >= AT(uint32, emote_table, 12))
            goto LABEL_138;
        LOW32(amount_38) = HIGH8(vector_58.m128_i32[0]);
        value_39 = emote_table + (vector_58.m128_u8[1] << 7) + 16;
        if (radio_int_3022f4 != (vector_58.m128_i32[0] & 0xFFFFFF) ||
            (value_40 = audio_stream_position, 24 * HIGH32(vector_58.m128_u64[0]) > (uint64)(audio_stream_position + 2400) ||
                                                   (uint64)audio_stream_position > 24 * HIGH32(vector_58.m128_u64[0]) + 2400)) {
            radio_long_3020e8 = 0;
            value_40 = 24 * HIGH32(vector_58.m128_u64[0]);
            audio_stream_position = value_40;
            radio_int_3022f4 = vector_58.m128_i32[0] & 0xFFFFFF;
        }
        value_41 = *(uint32 *)(emote_table + (vector_58.m128_u8[1] << 7) + 132);
        value_42 = *(uint32 *)(emote_table + (vector_58.m128_u8[1] << 7) + 132);
        if ((*(uint8 *)(emote_table + (vector_58.m128_u8[1] << 7) + 88) & 1) != 0)
            value_42 = *(uint32 *)(emote_table + (vector_58.m128_u8[1] << 7) + 136);
        value_43 = value_42;
        if (value_40 >= value_41) {
            if ((uint32)value_41 <= value_42)
                goto LABEL_138;
            value_44 = value_42 + (value_40 - value_42) % ((uint32)value_41 - value_42);
        } else {
            value_44 = value_40;
        }
        audio_stream_position = value_40 + 128;
        value_69 = 0;
        ++radio_int_3024a8;
        vector_57.m128_u64[0] = (uint64)buffer_2;
        vector_60.m128_u64[0] = emote_table;
        *(uint64 *)&wide_5 = emote_table + (vector_58.m128_u8[1] << 7) + 16;
        vector_56.m128_u64[0] = value_41;
        vector_59.m128_u64[0] = value_42;
        vector_55.m128_i32[0] = *(uint32 *)(emote_table + (vector_58.m128_u8[1] << 7) + 132);
        *(uint64 *)&wide_4 = radio_long_3020e8;
        while (value_69 != 129) {
            vector_58.m128_i32[0] = value_69;
            value_70 = 0;
            if (vector_55.m128_i32[0] > (uint32)value_44) {
                pointer_5 = (int16 *)(current_emote_table + AT(uint32, value_39, 112));
                if ((AT(uint8, value_39, 72) & 0x20) != 0) {
                    pointer_6 = (uint8 *)&pointer_5[66 * ((uint32)value_44 >> 8)];
                    if ((uint8 *)wide_4 != pointer_6) {
                        value_72 = *pointer_6 | (int16)(pointer_6[1] << 8);
                        value_73 = pointer_6[2];
                        if (value_73 >= 0x58u)
                            value_73 = 88;
                        value_74 = 0;
                        radio_short_3020f0 = *(uint16 *)pointer_6;
                        value_75 = value_73;
                        value_76 = 0;
                        while (value_74 != 255) {
                            value_77 = radio_text_2c13b0[value_75];
                            value_78 = pointer_6[((uint32)value_74 >> 1) + 4];
                            value_79 = value_78 >> (value_76 & 4);
                            value_80 = (value_77 >> 3) + (-_bittest((const int *)&value_78, value_76 & 4) & (value_77 >> 2)) +
                                       (((int)(value_79 << 30) >> 31) & (value_77 >> 1)) + (value_77 & ((int)(value_79 << 29) >> 31));
                            value_81 = -value_80;
                            if ((value_79 & 8) == 0)
                                value_81 = value_80;
                            value_82 = value_72 + value_81;
                            if (value_82 < -32767)
                                value_82 = -32768;
                            if (value_82 >= 0x7FFF)
                                value_82 = 0x7FFF;
                            value_83 = value_75 + radio_data_2430c8[value_79 & 7];
                            value_75 = value_83 & ~(value_83 >> 31);
                            value_72 = value_82;
                            if (value_75 >= 88)
                                value_75 = 88;
                            value_76 += 4;
                            *((uint16 *)&radio_long_3020e8 + value_74 + 5) = value_82;
                            value_3 = value_101;
                            ++value_74;
                        }
                        current_emote_table = vector_60.m128_u64[0];
                        value_39 = wide_5;
                        value_41 = vector_56.m128_u64[0];
                        value_43 = vector_59.m128_u64[0];
                        radio_long_3020e8 = (int64)pointer_6;
                        *(uint64 *)&wide_4 = pointer_6;
                    }
                    value_71 = (uint8)value_44;
                    pointer_5 = &radio_short_3020f0;
                } else {
                    value_71 = value_44;
                }
                value_70 = LOW32(amount_38) * pointer_5[value_71];
            }
            value_84 = value_70 / 100;
            if (++value_44 >= value_41)
                value_44 = value_43;
            if (value_70 >= 3276800)
                LOW16(value_84) = 0x7FFF;
            value_85 = value_70 < -3276899;
            value_86 = vector_58.m128_i32[0];
            if (value_85)
                LOW16(value_84) = 0x8000;
            value_87 = vector_58.m128_i8[0] & 1;
            buffer_3[value_87] = value_84;
            if (value_86) {
                pointer_7 = (uint16 *)vector_57.m128_u64[0];
                value_88 = buffer_3[(uint32)value_87 ^ 1];
                value_89 = buffer_3[0];
                *(uint16 *)(vector_57.m128_u64[0] + 2) = value_88;
                *pointer_7 = value_88;
                value_90 = (value_89 + buffer_3[1]) / 2;
                pointer_7[3] = value_90;
                pointer_7[2] = value_90;
                vector_57.m128_u64[0] = (uint64)(pointer_7 + 4);
            }
            value_69 = value_86 + 1;
        }
        goto LABEL_221;
    }
    if (value_13 > 1 || radio_int_3022f4) {
        for (i = 4; i != 420; i += 104)
            *(uint32 *)((char *)&tone_voice_slots + i - 4) = *(uint32 *)((char *)&tone_voice_slots + i);
    }
    radio_int_3022f4 = 0;
    if (radio_int_3024a0 != vector_58.m128_i32[1]) {
        radio_int_3024a0 = vector_58.m128_i32[1];
        switch (vector_58.m128_i8[4] & 0xF) {
        case 1:
            start_tone_voice(784, 390, 0, 6200);
            start_tone_voice(988, 380, 88, 5500);
            value_15 = 1175;
            value_16 = 395;
            value_17 = 176;
            value_18 = 5200;
            goto LABEL_200;
        case 2:
            start_tone_voice(988, 200, 0, 4600);
            value_17 = 77;
            value_15 = 784;
            value_16 = 210;
            value_18 = 5400;
            goto LABEL_200;
        case 3:
            value_15 = 1319;
            value_16 = 180;
            value_18 = 3350;
            if ((vector_58.m128_i8[4] & 0x10) == 0)
                value_15 = 1175;
            value_17 = 0;
            goto LABEL_200;
        case 4:
            start_tone_voice(988, 305, 0, 5200);
            value_17 = 68;
            value_15 = 1568;
            value_16 = 320;
            value_18 = 3900;
            goto LABEL_200;
        case 5:
            value_15 = 880;
            value_16 = 305;
            value_17 = 0;
            value_18 = 4700;
            goto LABEL_200;
        case 6:
            value_16 = 218;
            value_17 = 0;
            value_18 = 4050;
            value_15 = ((uint8)(vector_58.m128_i8[4] & 0x10) >> 4 << 7) | 0x417;
            goto LABEL_200;
        case 7:
            start_tone_voice(659, 135, 0, 5200);
            value_17 = 73;
            value_15 = 494;
            value_16 = 150;
            value_18 = 4800;
        LABEL_200:
            start_tone_voice(value_15, value_16, value_17, value_18);
            break;
        default:
            break;
        }
    }
    value_91 = 4;
    value_92 = 0;
    while (value_91 != 420) {
        value_93 = *(uint32 *)((char *)&tone_voice_slots + value_91 - 4) < *(uint32 *)((char *)&tone_voice_slots + value_91);
        value_91 += 104;
        value_92 |= value_93;
    }
    if (value_92) {
        for (j = 0; j != 256; ++j) {
            amount_33 = 0.0;
            pointer_8 = (float *)&radio_data_302350;
            for (k = 0; k != 4; ++k) {
                value_94 = *((uint32 *)&tone_voice_slots + 26 * k);
                value_95 = *((uint32 *)&tone_voice_slots + 26 * k + 1);
                if (value_94 < value_95) {
                    *((uint32 *)&tone_voice_slots + 26 * k) = value_94 + 1;
                    if (value_94 >= 0) {
                        amount_34 = 0.0;
                        for (m = -6; m; ++m) {
                            vector_50 = (Vec128)LOW32(pointer_8[m - 12]);
                            amount_35 = pointer_8[m];
                            vector_50.m128_f32[0] = vector_50.m128_f32[0] + pointer_8[m - 6];
                            vector_51 = vector_50;
                            vector_51.m128_f32[0] = vector_50.m128_f32[0] + -1.0;
                            vector_50.m128_f32[0] = v_blendvps(vector_50, vector_51, v_cmpless((Vec128)0x3F800000u, vector_50)).m128_f32[0];
                            pointer_8[m - 12] = vector_50.m128_f32[0];
                            vector_50.m128_f32[0] = (float)((float)((float)(vector_50.m128_f32[0] * 2.0) + -1.0) * 4.0) *
                                                    (float)(1.0 - maxf(-(float)((float)(vector_50.m128_f32[0] * 2.0) + -1.0),
                                                                       (float)(vector_50.m128_f32[0] * 2.0) + -1.0));
                            amount_34 = (float)((float)(amount_35 * vector_50.m128_f32[0]) *
                                                (float)((float)(0.22499999 *
                                                                maxf(AS_FLOAT(vector_50.m128_i32[0] ^ 0x80000000), vector_50.m128_f32[0])) +
                                                        0.77499998)) +
                                        amount_34;
                            pointer_8[m] = amount_35 * pointer_8[m + 6];
                        }
                        value_96 = value_95 - (value_94 + 1);
                        if (value_94 < 71)
                            value_96 = value_94 + 1;
                        amount_36 = (float)value_96 / 72.0;
                        if (value_96 >= 72)
                            amount_36 = 1.0;
                        amount_33 = (float)(amount_34 * amount_36) + amount_33;
                    }
                }
                pointer_8 += 26;
            }
            buffer_2[2 * j + 1] = (int)amount_33;
            buffer_2[2 * j] = (int)amount_33;
        }
    LABEL_221:
        value_11 = 256;
        goto LABEL_138;
    }
    value_11 = 0;
LABEL_138:
    for (n = (uint32)(2 * value_11); n != 512; ++n)
        buffer_2[n] = 0;
    current_radio_channel_volumes_2 = current_radio_channel_volumes_3;
    amount_28 = 0.0;
    value_66 = 0;
    amount_29 = 0.0;
    while (value_66 != value_10) {
        value_67 = *(uint16 *)(value_12 + 2 * value_66 + 8);
        if (value_67 != 0xFFFF) {
            value_68 = is_valid_2 + (uint32)((uint32)value_67 << 10);
            for (ii = 0; ii != 256; ++ii) {
                if ((uint32)value_10 == 1)
                    amount_30 = (float)((int16)buffer_2[2 * ii] + (int16)buffer_2[2 * ii + 1]) * 0.5;
                else
                    amount_30 = (float)(int16)buffer_2[2 * ii + (value_66 & 1)];
                wide_2 = *(uint32 *)(value_68 + 4 * ii);
                amount_31 = amount_30 * 0.000030517578;
                *(float *)(value_68 + 4 * ii) = amount_31;
                amount_28 = (float)(amount_31 * amount_31) + amount_28;
                amount_29 = (float)(*(float *)&wide_2 * *(float *)&wide_2) + amount_29;
            }
            current_radio_channel_volumes_2 = current_radio_channel_volumes_3;
        }
        ++value_66;
    }
    if (!((value_11 == 0) | (value_103 | current_radio_channel_volumes_2) & 1)) {
        amount_32 = 1000000.0 / (float)(uint16)((uint16)value_10 << 8);
        atomic_add(&int_3020dc, (int64)(float)(amount_32 * amount_29));
        atomic_add(&int_3020e0, (int64)(float)(amount_32 * amount_28));
        atomic_increment(&int_3020e4);
    }
    return value_3;
}

// ============================================================================
//  Stations
// ============================================================================

// Returns the game's radio station manager.
int64 get_radio_station_list(void) {
    return read_game_global_pointer(GAME_E0EC6C0);
}

// Returns the position of a station hash in a list of eight.
int64 find_venue_station_slot(int station_name_hash) {
    uint32 value_1;
    int64 result, i;

    if (!station_name_hash)
        return 0;
    value_1 = 1;
    result = 0;
    for (i = 0; i != 32; i += 4) {
        if (*(uint32 *)((char *)&venue_station_slots + i) == station_name_hash)
            return value_1;
        ++value_1;
    }
    return result;
}

// Returns the station at an index of the list.
int64 get_station_by_index(int64 radio_station_list, int station_index) {
    if (station_index < 0 || station_index >= (uint32)get_station_count(radio_station_list))
        return 0;
    else
        return read_pointer_checked(radio_station_list + 8LL * (uint32)station_index + 64);
}

// Returns the index of the station with a given hash.
int64 find_station_index_by_hash(int64 radio_station_list, int arg_1) {
    int station_count, station_count_2;
    uint32 value_1, i;
    int64 station;

    station_count = get_station_count(radio_station_list);
    value_1 = -1;
    if (arg_1) {
        station_count_2 = station_count;
        for (i = 0; station_count_2 != i; ++i) {
            station = get_station_by_index(radio_station_list, i);
            if ((uint32)get_station_name_hash(station) == arg_1)
                return i;
        }
    }
    return value_1;
}

// Returns a category number from a station's flags.
int64 get_station_kind_flags(int64 station) {
    int64 station_settings;
    int value_1;

    station_settings = get_station_settings(station);
    if (station_settings)
        value_1 = AT(uint32, station_settings, 1);
    else
        LOW8(value_1) = 16;
    return ((value_1 & 0xC) == 4) + 2 * (uint32)((value_1 & 0x30) == 16);
}

// Returns the data record of a station.
int64 get_station_settings(int64 station) {
    if (station)
        return read_pointer_checked(station + 872);
    else
        return 0;
}

// Returns the number of stations, at most 255.
int64 get_station_count(int64 radio_station_list) {
    int value_1;
    int64 result;

    if (!radio_station_list)
        return 0;
    value_1 = AT(uint32, radio_station_list, 2112) & ~(AT(int, radio_station_list, 2112) >> 31);
    result = 255;
    if (value_1 < 255)
        return (uint32)value_1;
    return result;
}

// Probably: walks a counted list and returns the item with a given id.
int64 find_radio_station_by_id(int64 radio_station_list, int arg_1) {
    int station_count, value_1;
    int64 result, station;

    station_count = get_station_count(radio_station_list);
    result = 0;
    if (arg_1) {
        value_1 = 0;
        while (station_count != value_1) {
            station = get_station_by_index(radio_station_list, value_1++);
            if ((uint32)get_station_name_hash(station) == arg_1)
                return station;
        }
        return 0;
    }
    return result;
}

// Returns the data pointer of a radio station object.
int64 get_station_data(int64 pointer_checked) {
    int64 radio_station_object;

    radio_station_object = get_radio_station_object(pointer_checked);
    if (radio_station_object)
        return read_pointer_checked(radio_station_object + 760);
    else
        return 0;
}

// Looks up an audio data entry by hash and checks its type byte.
int64 find_audio_metadata_of_type(int64 arg_1, int arg_2) {
    int64 audio_bank_entry, game_global_pointer, game_global_pointer_2, pointer_checked, pointer_checked_2, value_3, value_4,
        pointer_checked_3, value_5, pointer_checked_4, result, value_7;
    uint32 value_1;
    uint16 value_2;
    int value_6;

    audio_bank_entry = get_audio_bank_entry(arg_1);
    if (!audio_bank_entry)
        return 0;
    value_1 = AT(uint32, audio_bank_entry, 4);
    value_2 = AT(uint16, audio_bank_entry, 8);
    if (value_1 + 2 < 3 || value_2 >= 0xAu)
        return 0;
    game_global_pointer = read_game_global_pointer(8LL * value_2 + GAME_E0F41C0);
    if (!game_global_pointer)
        return 0;
    game_global_pointer_2 = game_global_pointer;
    pointer_checked = read_pointer_checked(game_global_pointer + 88);
    if (!pointer_checked)
        return 0;
    pointer_checked_2 = pointer_checked;
    value_3 = HIGH8(value_1);
    if ((uint32)value_3 >= AT(uint16, game_global_pointer_2, 96))
        return 0;
    value_4 = 248 * value_3;
    pointer_checked_3 = read_pointer_checked(pointer_checked_2 + 248 * value_3 + 16);
    if (*(uint8 *)(pointer_checked_2 + value_4 + 241) != 1 || pointer_checked_3 == 0)
        return 0;
    value_5 = value_1 & 0xFFFFFF;
    if ((uint32)value_5 >= *(uint32 *)(value_4 + pointer_checked_2 + 24))
        return 0;
    value_6 = AT(uint8, pointer_checked_3, value_5);
    pointer_checked_4 = pointer_checked_3;
    result = 0;
    value_7 = value_5 + pointer_checked_4;
    if (arg_2 == value_6)
        return value_7;
    return result;
}

// Returns a validated station object from a game lookup.
int64 get_radio_station_object(int64 station) {
    int64 value_1, value_2;

    if (station)
        value_1 = game_1F482B0(station);
    else
        value_1 = 0;
    value_2 = 0;
    if ((uint64)(value_1 - 0x10000) >> 16 < 0x7FFFFFFF)
        return value_1;
    return value_2;
}

// Returns the data of an id in one of ten game audio tables.
int64 get_audio_bank_entry(uint32 arg_1) {
    uint32 value_1;
    int64 game_global_pointer, pointer_checked, value_2, value_3, value_4;

    if ((arg_1 & 0x80000) != 0)
        return 0;
    value_1 = (arg_1 >> 20) & 0xF;
    game_global_pointer = read_game_global_pointer(8 * value_1 + GAME_E0F41C0);
    if (game_global_pointer != 0 && value_1 < 0xA && (pointer_checked = read_pointer_checked(game_global_pointer + 88)) != 0 &&
        (value_2 = pointer_checked, HIGH8(arg_1) < AT(uint16, game_global_pointer, 96)) &&
        (value_3 = 248LL * HIGH8(arg_1), value_4 = read_pointer_checked(pointer_checked + value_3 + 152),
         *(uint8 *)(value_2 + value_3 + 241) == 1 && value_4 != 0) &&
        (arg_1 & 0x7FFFF) < *(uint32 *)(value_3 + value_2 + 148)) {
        return 10 * (arg_1 & 0x7FFFF) + value_4;
    } else {
        return 0;
    }
}

// Checks a station is visible, not custom and unlocked.
int64 is_station_selectable(int64 station) {
    int station_name_hash, station_name_hash_2;
    uint32 value_1;
    int venue_station_slot;

    station_name_hash = get_station_name_hash(station);
    station_name_hash_2 = station_name_hash;
    value_1 = 0;
    venue_station_slot = 0;
    if (station_name_hash != custom_station_id && station_name_hash != second_custom_station_id)
        venue_station_slot = find_venue_station_slot(station_name_hash) == 0;
    if (station_name_hash_2) {
        value_1 = 0;
        if ((uint32)get_station_kind_flags(station) < 2)
            return venue_station_slot;
    }
    return value_1;
}

// Returns whether a station is hidden or is the second custom one.
int64 get_station_lock_state(int64 station_name_hash) {
    int64 result;

    result = find_venue_station_slot(station_name_hash);
    if (!(uint32)result) {
        if ((uint32)station_name_hash)
            return (uint32) - ((uint32)station_name_hash != second_custom_station_id);
        else
            return -1;
    }
    return result;
}

// Probably: returns the first value of the current radio object, or zero.
int64 get_current_station_value(int64 arg_1) {
    uint32 *audio_bank_entry;

    audio_bank_entry = (uint32 *)get_audio_bank_entry(arg_1);
    if (audio_bank_entry)
        return *audio_bank_entry;
    else
        return 0;
}

// Checks a custom station was audible within the last 94 ticks.
int64 is_station_heard_recently(int arg_1) {
    int64 value_1;
    int value_2;
    char is_valid;
    int64 result;
    int *current_station_heard_counter;

    value_1 = (*(uint64 *)GAME_EBBB860);
    current_station_heard_counter = &int_2f2c30;
    if (!arg_1)
        current_station_heard_counter = &station_heard_counter;
    value_2 = *current_station_heard_counter;
    is_valid = is_valid_pointer((*(uint64 *)GAME_EBBB860)) & (value_2 != 0);
    result = 0;
    if (is_valid == 1)
        return (uint32)(AT(uint32, value_1, 5448) - value_2) < 0x5E;
    return result;
}

// Returns the channel count when the list is ready.
int64 get_station_count_1b5bcd(void) {
    int64 result;

    result = is_station_list_ready();
    if ((uint32)result)
        return (uint32)television_station_count;
    return result;
}

// Checks the channel list state is loaded.
int64 is_station_list_ready(void) {
    return byte_2f2edc == 2;
}

// Checks the shared station list from the helper is valid.
int64 is_helper_station_list_ready(void) {
    int64 result;

    result = 0;
    if (picture_loader_shared && AT(uint32, picture_loader_shared, 4096) == 1398032464 &&
        (AT(uint32, picture_loader_shared, 4108) & 1) == 0)
        return AT(uint32, picture_loader_shared, 4112) < 0x81u;
    return result;
}

// Copies bytes from the shared channel list if it did not change.
int64 read_station_data(int64 arg_1, uint32 arg_2, uint32 arg_3, int arg_4) {
    int64 current_television_shared_data;
    uint32 value_1;

    current_television_shared_data = television_shared_data;
    value_1 = 0;
    if ((uint32)get_station_count_1b5bcd() && arg_4 == television_station_index &&
        is_media_header_valid(current_television_shared_data + 4096) && AT(uint32, current_television_shared_data, 4120) == arg_4) {
        memcpy((uint128 *)arg_1, (char *)(current_television_shared_data + arg_2 + 0x2000), arg_3);
        return AT(uint32, current_television_shared_data, 4120) == arg_4;
    }
    return value_1;
}

// ============================================================================
//  Tracks
// ============================================================================

// Finds the track list of a radio station in the game's data.
int64 find_station_track_list(int64 radio_station_list) {
    int64 game_global_pointer, pointer_checked, pointer_checked_2, value_1, value_4, value_5, pointer_checked_3;
    uint32 value_2, value_3;
    char *i;

    game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
    if (game_global_pointer)
        pointer_checked = read_pointer_checked(game_global_pointer + 32);
    else
        pointer_checked = 0;
    pointer_checked_2 = read_pointer_checked(radio_station_list + 4016);
    if (pointer_checked)
        value_1 = AT(uint64, pointer_checked, 96);
    else
        value_1 = 0;
    value_2 = 64;
    if (AT(uint32, radio_station_list, 4008) < 0x40u)
        value_2 = AT(uint32, radio_station_list, 4008);
    if (!value_1)
        return 0;
    value_3 = 0;
    value_4 = pointer_checked_2 + 24;
LABEL_11:
    if (!pointer_checked_2 || value_3 >= value_2)
        return 0;
    value_5 = 16;
    pointer_checked_3 = value_4;
    for (i = (char *)pointer_checked_2;; ++i) {
        if (value_5-- == 0) {
            ++value_3;
            pointer_checked_2 += 272;
            value_4 += 272;
            goto LABEL_11;
        }
        if (*i >= 0 && *(uint64 *)(pointer_checked_3 - 8) == value_1)
            break;
        pointer_checked_3 += 16;
    }
    return read_pointer_checked(pointer_checked_3);
}

// Calls a game function on a station with a prepared request.
int64 query_station_track(int64 arg_1, int64 station, int arg_2) {
    int64 value_1, station_2, value_2, value_3, value_5, value_6;
    int128 wide_1;
    uint64 value_4;

    station_2 = station;
    value_1 = 0x100000001LL;
    wide_1 = 0u;
    value_2 = 0;
    if (!arg_2)
        value_1 = 0x200000002LL;
    value_3 = value_1;
    value_4 = 0xFFFFFFFF00000004LL;
    value_5 = -1;
    value_6 = 89;
    if (arg_1)
        return game_1B3A420(arg_1, &station_2, arg_2, 0xFFFFFFFF00000004LL) & 1;
    else
        return -1;
}

// Returns a hash from a station's type 15 data when enabled.
int64 get_station_track_list_hash(int64 pointer_checked) {
    int64 station_data, station_data_2, audio_metadata;
    uint32 value_1;

    station_data = get_station_data(pointer_checked);
    value_1 = 0;
    if (station_data) {
        station_data_2 = station_data;
        if (*(uint8 *)station_data == 15) {
            audio_metadata = find_audio_metadata_of_type(AT(uint32, station_data, 16), 12);
            if (audio_metadata) {
                if (AT(uint8, audio_metadata, 12))
                    return AT(uint32, station_data_2, 8);
            }
        }
    }
    return value_1;
}

// Walks a station's track lists and collects up to N tracks.
int64 collect_station_tracks(int64 station, int arg_1) {
    int value_1, value_14;
    uint32 value_2;
    int64 value_3, j, pointer_checked, pointer_checked_2, pointer_checked_3, value_4, value_5, value_6, value_7, pointer_checked_4,
        pointer_checked_5, audio_metadata, value_9, audio_metadata_2;
    int64 audio_metadata_3, current_station_track_table, value_12, value_13, value_15, pointer_checked_6, value_18, pointer_checked_7;
    uint64 i, value_8, value_10, k, value_16, value_17, value_19, value_20;
    bool value_11;
    uint64 *pointer_1;

    value_1 = 0;
    if (station && (pointer_checked_7 = read_pointer_checked(station + 960)) != 0) {
        value_2 = AT(uint32, station, 968);
        value_3 = 1024;
        if (value_2 < 0x400)
            value_3 = value_2;
        value_20 = value_3;
    } else {
        pointer_checked_7 = 0;
        value_20 = 0;
    }
    for (i = 0; i < value_20 && value_1 < arg_1; i = value_17 + 1) {
        value_17 = i;
        for (j = pointer_checked_7 + 8 * i;; j = pointer_checked_2 + 16) {
            pointer_checked = read_pointer_checked(j);
            if (!pointer_checked || value_1 >= arg_1)
                break;
            pointer_checked_2 = pointer_checked;
            pointer_checked_3 = read_pointer_checked(pointer_checked + 8);
            if (pointer_checked_3 && (value_4 = pointer_checked_3, (value_5 = read_pointer_checked(pointer_checked_3 + 8)) != 0)) {
                value_6 = AT(uint32, value_4, 4);
                if ((uint32)value_6 >= 0x40)
                    value_6 = 64;
                value_7 = value_5;
                value_19 = value_6;
            } else {
                value_7 = 0;
                value_19 = 0;
            }
            value_8 = 0;
            pointer_checked_6 = pointer_checked_2;
            value_18 = value_7;
            while (value_8 < value_19 && value_1 < arg_1) {
                value_16 = value_8;
                pointer_checked_4 = read_pointer_checked(value_7 + 16 * value_8);
                if (pointer_checked_4) {
                    pointer_checked_5 = pointer_checked_4;
                    if (*(uint8 *)pointer_checked_4 == 17) {
                        audio_metadata = find_audio_metadata_of_type(AT(uint32, pointer_checked_4, 68), 2);
                        if (*(uint8 *)pointer_checked_5 == 17) {
                            value_9 = pointer_checked_5 + 76;
                            if (audio_metadata) {
                                value_9 = audio_metadata + 12;
                                value_10 = AT(uint32, audio_metadata, 8);
                            } else {
                                value_10 = AT(uint16, pointer_checked_5, 72);
                            }
                            if ((uint32)value_10 >= 0x200)
                                value_10 = 512;
                            for (k = 0; k < value_10 && value_1 < arg_1; ++k) {
                                audio_metadata_2 = find_audio_metadata_of_type(*(uint32 *)(value_9 + 4 * k), 15);
                                if (audio_metadata_2 &&
                                    (audio_metadata_3 = find_audio_metadata_of_type(AT(uint32, audio_metadata_2, 16), 12)) != 0) {
                                    value_11 = AT(uint8, audio_metadata_3, 12) != 0;
                                } else {
                                    audio_metadata_3 = 0;
                                    value_11 = 0;
                                }
                                current_station_track_table = station_track_table;
                                value_12 = value_1;
                                value_13 = 0;
                                pointer_1 = (uint64 *)(station_track_table + 8);
                                while (value_13 < value_1 && value_11) {
                                    value_11 = *pointer_1 != audio_metadata_3;
                                    ++value_13;
                                    pointer_1 += 2;
                                }
                                if (value_11) {
                                    value_14 = AT(uint32, pointer_checked_5, 8);
                                    ++value_1;
                                    value_15 = 16 * value_12;
                                    AT(uint32, station_track_table, value_15) = *(uint32 *)(value_9 + 4 * k);
                                    *(uint32 *)(current_station_track_table + value_15 + 4) = value_14;
                                    *(uint64 *)(current_station_track_table + value_15 + 8) = audio_metadata_3;
                                }
                            }
                            pointer_checked_2 = pointer_checked_6;
                            value_7 = value_18;
                        }
                    }
                }
                value_8 = value_16 + 1;
            }
        }
    }
    return (uint32)value_1;
}

// Asks the game to set a track list on a station and remembers the request.
int64 request_station_track_list(int64 station, int64 arg_1) {
    int64 audio_metadata, result;
    int value_1;
    int128 wide_1;
    uint64 buffer_1[6];

    audio_metadata = find_audio_metadata_of_type((uint32)arg_1, 15);
    buffer_1[0] = (uint32)get_station_name_hash(station);
    buffer_1[1] = 0;
    result = 0;
    wide_1 = 0u;
    if (station && audio_metadata && !current_station_track_hash) {
        radio_block_2eb870 = 0u;
        *(int128 *)((char *)&radio_block_2eb870 + 12) = 0u;
        BYTE4(radio_block_2eb870) = -86;
        LOW32(radio_block_2eb870) = -1431655918;
        DWORD2(radio_block_2eb870) = arg_1;
        HIGH32(radio_block_2eb870) = -1;
        radio_int_2eb880 = HIGH32(arg_1);
        call_native_guarded(NATIVE_FREEZE_RADIO_STATION, buffer_1, 1u, &wide_1);
        game_491B530(station, &radio_block_2eb870, 0);
        current_station_track_hash = buffer_1[0];
        value_1 = 3;
        if (!locked_station_name_hash)
            value_1 = 120;
        result = audio_metadata;
        requested_station_track_list = audio_metadata;
        station_request_retry_count = value_1;
    }
    return result;
}

// Returns the number of tracks in the media block, at most eight.
int64 get_custom_track_count(void) {
    int64 result;
    uint32 value_1;
    uint32 *media_track_block;

    if (!is_custom_radio_enabled)
        return 0;
    if (integrity_block_frame)
        return 0;
    media_track_block = (uint32 *)get_media_track_block();
    if (!media_track_block || *media_track_block != 826430293)
        return 0;
    value_1 = media_track_block[2];
    result = 8;
    if (value_1 < 8)
        return value_1;
    return result;
}

// ============================================================================
//  Track Names
// ============================================================================

// Returns the hash of a radio station.
int64 get_station_name_hash(int64 station) {
    int64 station_settings;

    station_settings = get_station_settings(station);
    if (station_settings)
        return AT(uint32, station_settings, 8);
    else
        return 0;
}

// Copies a title, replacing control and markup characters with spaces.
int64 copy_safe_label_text(int64 text, int64 arg_1, int arg_2) {
    int64 value_1, i, result;
    uint8 value_2;
    char value_3;
    bool value_4;

    value_1 = (uint32)(arg_2 - 1);
    for (i = 0; value_1 != i; ++i) {
        value_2 = AT(uint8, arg_1, i);
        if (!value_2) {
            value_1 = i;
            goto LABEL_14;
        }
        value_3 = AT(uint8, arg_1, i);
        if (value_2 < 0x21u)
            value_3 = 32;
        if ((value_2 & 0xFD) == 0x3C)
            value_3 = 32;
        if (value_2 == 38)
            value_3 = 32;
        if (value_2 == 126)
            value_3 = 32;
        AT(uint8, text, i) = value_3;
    }
    do {
    LABEL_14:
        result = value_1;
        value_4 = value_1-- == 0;
    } while (!value_4 && AT(char, arg_1, result) < -64);
    AT(uint8, text, result) = 0;
    return result;
}

// Returns the safe title of a track by index.
uint8 *get_track_title(int arg_1, uint8 *text) {
    uint32 *media_track_block;

    media_track_block = (uint32 *)get_media_track_block();
    *text = 0;
    if (media_track_block && *media_track_block == 826430293)
        copy_safe_label_text(text, (int64)&media_track_block[18 * arg_1 + 20], 64);
    return text;
}

// Returns a radio station's name, with fallbacks for hidden ones.
int64 format_station_name(int64 text, int64 arg_1, int64 station, int64 arg_2) {
    uint32 station_name_hash;
    int64 or_queue_cached_entry;
    int venue_station_slot;
    uint8 *text_2;
    uint8 *utf8_string;
    uint8 *sanitize_label_text_2;
    uint8 *text_3;
    uint8 *utf8_string_2;

    station_name_hash = get_station_name_hash(station);
    or_queue_cached_entry = find_or_queue_cached_entry(station_name_hash);
    if ((uint32)find_venue_station_slot(station_name_hash)) {
        venue_station_slot = find_venue_station_slot(station_name_hash);
        get_track_title(venue_station_slot - 1, (uint8 *)text);
    } else {
        if (or_queue_cached_entry)
            return or_queue_cached_entry;
        if (arg_2) {
            text_2 = translate_text("Hidden: ");
            utf8_string = copy_utf8_string(text, arg_1 - 44, text_2);
            sanitize_label_text_2 = (uint8 *)sanitize_label_text(utf8_string, arg_2 + 12, 40);
            append_string(sanitize_label_text_2, "...");
        } else {
            text_3 = translate_text("Station ");
            utf8_string_2 = copy_utf8_string(text, arg_1 - 11, text_3);
            append_hex_number(utf8_string_2, station_name_hash);
        }
    }
    return text;
}

// Appends up to six names separated by commas while they fit.
int64 append_track_names(uint8 *pointer_1, int64 arg_1, int arg_2) {
    int64 result, value_1, i, value_3;
    int value_2;
    uint8 *append_string_2;
    uint8 *pointer_2;

    *pointer_1 = 0;
    append_string_2 = pointer_1;
    pointer_2 = &pointer_1[arg_2];
    result = AT(uint32, arg_1, 96);
    value_1 = 6;
    if ((uint32)result < 6)
        value_1 = (uint32)result;
    for (i = 0; value_1 != i; ++i) {
        value_2 = (uint32)pointer_2 - (uint32)append_string_2;
        if (pointer_2 - append_string_2 <= 12)
            break;
        result = find_audio_metadata_of_type(*(uint32 *)(arg_1 + 4 * i + 100), 7);
        if (result) {
            value_3 = result;
            if (i)
                append_string_2 = append_string(append_string_2, ", ");
            result = sanitize_label_text(append_string_2, value_3 + 5, value_2 - 2);
            append_string_2 = (uint8 *)result;
        }
    }
    return result;
}

// Copies a station name from the helper's list without markup characters.
int64 read_helper_station_name(uint32 arg_1, int64 text) {
    bool value_1;
    int64 result, value_3, value_4;
    int value_2, value_5;
    int128 wide_1, wide_2, wide_3;
    char value_6;
    Vec256 vector_1, vector_2;

    value_1 = !is_helper_station_list_ready();
    result = 0;
    if (!value_1 && arg_1 <= 0x7F) {
        value_2 = AT(uint32, picture_loader_shared, 4108);
        if ((value_2 & 1) == 0 && arg_1 < AT(uint32, picture_loader_shared, 4112)) {
            value_3 = arg_1 << 6;
            wide_2 = *(uint128 *)(picture_loader_shared + value_3 + 8208);
            wide_1 = *(uint128 *)(picture_loader_shared + value_3 + 0x2000);
            wide_3 = *(uint128 *)(picture_loader_shared + value_3 + 8240);
            *(uint128 *)vector_2.m256_f32 = *(uint128 *)(picture_loader_shared + value_3 + 8224);
            *(uint128 *)&vector_2.m256_f32[4] = wide_3;
            *(uint128 *)vector_1.m256_f32 = wide_1;
            *(uint128 *)&vector_1.m256_f32[4] = wide_2;
            if (AT(uint32, picture_loader_shared, 4108) == value_2) {
                value_4 = 0;
                HIGH8(vector_2.m256_f32[6]) = 0;
                while (1) {
                    value_5 = *((uint8 *)vector_1.m256_f32 + value_4);
                    value_6 = 32;
                    if (value_5 != 38 && value_5 != 60 && value_5 != 62 && value_5 != 126) {
                        if (!*((uint8 *)vector_1.m256_f32 + value_4)) {
                            AT(uint8, text, value_4) = 0;
                            return LOW32(vector_2.m256_f32[7]);
                        }
                        value_6 = *((uint8 *)vector_1.m256_f32 + value_4);
                        if ((uint8)value_5 < 0x21u)
                            value_6 = 32;
                    }
                    *(uint8 *)(text + value_4++) = value_6;
                }
            }
        }
    }
    return result;
}

// ============================================================================
//  Audio Playback
// ============================================================================

// Returns the track list pointer of the media block.
int64 get_media_track_block(void) {
    int64 media_mailbox, value_1, result;

    media_mailbox = get_media_mailbox();
    if (media_mailbox)
        value_1 = AT(uint64, media_mailbox, 120);
    else
        value_1 = 0;
    result = 0;
    if ((value_1 & 7) == 0)
        return value_1;
    return result;
}

// Returns the media player mailbox from the shared block.
int64 get_media_mailbox(void) {
    int64 helper_shared_block, value_1, result;

    helper_shared_block = get_helper_shared_block();
    if (helper_shared_block)
        value_1 = AT(uint64, helper_shared_block, 116);
    else
        value_1 = 0;
    result = 0;
    if ((value_1 & 7) == 0)
        return value_1;
    return result;
}

// Returns the current position and length of the playing media.
int64 get_media_playback_position(int64 arg_1, int *pointer_1) {
    int value_1, value_2;
    int64 helper_shared_block, result;

    if ((uint32)arg_1) {
        value_1 = radio_int_2cb378;
        value_2 = (*(uint64 *)GAME_EB99610) + radio_track_position_ms - radio_int_2cb388;
    } else {
        value_1 = 0;
        value_2 = 0;
    }
    if (is_radio_track_timer_on && (media_player_feature_bits & 2) != 0)
        helper_shared_block = get_helper_shared_block();
    else
        helper_shared_block = 0;
    if (is_radio_paused_custom) {
        if ((media_player_state_bits & 2) != 0)
            helper_shared_block = get_media_mailbox();
        else
            helper_shared_block = 0;
    }
    if ((uint32)arg_1 && (is_radio_track_timer_on || is_radio_paused_custom)) {
        if (helper_shared_block) {
            value_2 = AT(uint32, helper_shared_block, 24);
            value_1 = AT(uint32, helper_shared_block, 20);
        } else {
            value_1 = 0;
            value_2 = 0;
        }
    }
    *pointer_1 = value_1;
    if (value_2 < value_1)
        value_1 = value_2;
    result = 0;
    if (value_2 >= 0)
        return (uint32)value_1;
    return result;
}

// Tests a bit for a voice id.
int64 is_audio_voice_marked(uint32 arg_1) {
    int64 result;

    result = 0;
    if (arg_1 <= 0xCC)
        return (data_3020b0[arg_1 >> 5] >> arg_1) & 1;
    return result;
}

// Checks radio audio data is present and enabled.
int64 is_radio_audio_playable(void) {
    int64 helper_shared_block;
    int64 result;

    helper_shared_block = get_helper_shared_block();
    result = 0;
    if (helper_shared_block && custom_station_id && (media_player_feature_bits & 2) != 0 && AT(uint32, helper_shared_block, 100)) {
        if (AT(uint64, helper_shared_block, 88))
            return AT(uint32, helper_shared_block, 84) != 0;
    }
    return result;
}

// Computes a squared falloff that stops at zero.
vec_f4 get_decay_envelope(float amount_1, float amount_2) {
    Vec128 vector_1, vector_2;
    float amount_3;

    amount_3 = 1.0 - (float)(amount_1 / amount_2);
    vector_1 = (Vec128)0x3F800000u;
    vector_1.m128_f32[0] = amount_3;
    vector_2 = vector_1;
    vector_2.m128_f32[0] = vector_1.m128_f32[0] * vector_1.m128_f32[0];
    return AS(vec_f4, v_andnps(v_cmpless(vector_1, (Vec128)0), vector_2));
}

// Reads and interpolates stereo samples from a shared ring.
int64 read_resampled_audio_block(int64 arg_1, uint8 *pointer_1, int64 arg_2) {
    int64 value_1, result, j, value_11, value_13, value_14, value_15, i;
    uint32 value_2, value_4, value_6, value_8, value_9, value_10, value_12, value_16;
    int value_3, value_5;
    bool value_7;

    value_1 = AT(uint64, arg_1, 88);
    value_2 = AT(uint32, arg_1, 84);
    value_3 = AT(uint32, arg_1, 96);
    value_4 = AT(uint32, arg_1, 52) - value_3;
    result = 0;
    if (((AT(uint8, arg_1, 52) - (uint8)value_3) & 3) != 0 || value_4 > value_2) {
        value_4 = 0;
        value_3 = AT(uint32, arg_1, 52);
    }
    value_5 = AT(uint32, arg_1, 52) - 28800;
    value_6 = value_4 >> 2;
    value_7 = value_4 < 0xE104;
    value_8 = 7200;
    if (value_7) {
        value_8 = value_6;
        value_5 = value_3;
    }
    if (*pointer_1 || value_8 >= 0x1C20) {
        value_9 = 258;
        if (value_8 < 0x2581)
            value_9 = 2 * (value_8 >= 0x1680) + 254;
        if (value_8 <= value_9) {
            result = 256;
            *pointer_1 = 0;
            if (value_8 < 0x100)
                result = value_8;
            value_16 = value_2 - 1;
            for (i = 0; 4 * (uint32)result != i; i += 4)
                AT(uint32, arg_2, i) = *(uint32 *)(value_1 + (value_16 & (value_5 + (uint32)i)));
            value_5 += 4 * result;
        } else {
            *pointer_1 = 1;
            value_10 = value_2 - 1;
            for (j = 0; j != 256; ++j) {
                value_11 = 0;
                value_12 = value_5 + 4 * (((value_9 * (uint32)j) >> 8) & 0x1FF);
                value_13 = value_10 & (value_12 + 4);
                value_14 = value_1 + (value_10 & value_12);
                value_15 = value_1 + value_13;
                while (value_11 != 2) {
                    *(uint16 *)(arg_2 + 2 * value_11) = *(uint16 *)(value_14 + 2 * value_11) +
                                                        ((((((uint16)value_9 * (uint16)j) << 7) & 0x7F00u) *
                                                          (*(int16 *)(value_15 + 2 * value_11) - *(int16 *)(value_14 + 2 * value_11))) >>
                                                         15);
                    ++value_11;
                }
                arg_2 += 4;
            }
            value_5 += 4 * value_9;
            result = 256;
        }
    }
    AT(uint32, arg_1, 96) = value_5;
    return result;
}

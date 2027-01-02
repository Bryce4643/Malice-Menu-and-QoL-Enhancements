// ============================================================================
//  Esp
//  The ESP overlay: collecting targets, drawing skeletons and labels, and
//  outlining entities in color.
//
//  In this file:
//    Collecting Targets                           4
//    Drawing The Overlay                          4
//    Outlines And Colors                          5
// ============================================================================

#include "functions.h"

// ============================================================================
//  Collecting Targets
// ============================================================================

// Finds the record of an entity in a 24 entry table.
int64 find_esp_record(int64 arg_1) {
    int64 result, i;

    result = 0;
    for (i = 0; i != 2688; i += 112) {
        if (AT(uint64, esp_record_list, i) == arg_1 && *(uint32 *)(esp_record_list + i + 24) == AT(uint32, arg_1, 156))
            return i + esp_record_list;
    }
    return result;
}

extern Vec256 ymmword_2E3870;

// Probably: fills position, colour and style for a label over an entity.
int64 fill_entity_label_data(int128 *pointer_1, int arg_1, int64 arg_2) {
    uint32 value_1;
    int64 value_2, entity, value_3, value_4, value_5, i, value_6, value_7;
    float amount_1, amount_2;
    Vec128 vector_1;
    int current_accent_color_secondary, value_8;
    int128 wide_1;
    float *pointer_2;
    uint64 buffer_1[4];

    value_1 = 0;
    if (*pointer_1 != 0 && get_entity_from_handle(pointer_1)) {
        wide_1 = *pointer_1;
        value_6 = 1;
        memset(buffer_1, 0, sizeof(buffer_1));
        call_native_guarded(NATIVE_GET_ENTITY_COORDS, &wide_1, 3u, buffer_1);
        AT(uint32, arg_2, 108) = 0;
        AT(uint128, arg_2, 76) = 0u;
        AT(uint128, arg_2, 92) = 0u;
        AT(uint128, arg_2, 44) = 0u;
        AT(uint128, arg_2, 60) = 0u;
        AT(uint128, arg_2, 12) = 0u;
        AT(uint128, arg_2, 28) = 0u;
        AT(uint32, arg_2, 8) = buffer_1[1];
        *(uint64 *)arg_2 = buffer_1[0];
        value_2 = 0;
        if (arg_1 == 2) {
            amount_1 = 1.4;
        } else {
            LOW8(value_2) = arg_1 == 4;
            amount_1 = esp_data_2435f8[value_2];
        }
        AT(float, arg_2, 8) = amount_1 + AT(float, arg_2, 8);
        entity = get_entity_from_handle(pointer_1);
        value_3 = AT(uint64, entity, 56);
        if (value_3)
            value_4 = AT(uint64, value_3, 8);
        else
            value_4 = 0;
        value_5 = *(uint64 *)&ymmword_2E3870.m256_f32[6];
        if (!*(uint64 *)&ymmword_2E3870.m256_f32[6])
            value_5 = value_4;
        if (value_4 != long_2e39f0)
            value_5 = value_4;
        if (value_5) {
            pointer_2 = *(float **)(value_5 + 32);
            if (pointer_2) {
                if ((uint32)is_valid_pointer(AT(uint64, value_5, 32))) {
                    value_8 = buffer_1[1];
                    value_7 = buffer_1[0];
                    for (i = 0;; ++i) {
                        amount_2 = pointer_2[18];
                        if (i == 3)
                            break;
                        *(float *)(arg_2 + 4 * i) =
                            (float)(amount_2 * *(float *)(entity + 4 * i + 96)) +
                            (float)((float)(*(float *)(entity + 4 * i + 80) * pointer_2[17]) +
                                    (float)((float)(pointer_2[16] * *(float *)(entity + 4 * i + 64)) + *((float *)&value_7 + i)));
                    }
                    vector_1 = (Vec128)AT(uint32, entity, 104);
                    vector_1.m128_i32[0] = sqrtf((float)(vector_1.m128_f32[0] * vector_1.m128_f32[0]) +
                                                 (float)((float)(AT(float, entity, 96) * AT(float, entity, 96)) +
                                                         (float)(AT(float, entity, 100) * AT(float, entity, 100))));
                    AT(float, arg_2, 8) =
                        (float)((float)((float)(pointer_2[10] - amount_2) *
                                        v_blendvps((Vec128)0x3F800000u,
                                                   v_blendvps((Vec128)0x3F800000u, vector_1, v_cmpltss(vector_1, (Vec128)0x42C80000u)),
                                                   v_cmpltss((Vec128)0x3C23D70Au, vector_1))
                                            .m128_f32[0]) +
                                0.5) +
                        AT(float, arg_2, 8);
                }
            }
        }
        AT(float, arg_2, 32) = (float)esp_int_2cb3fc * 0.017453292;
        AT(uint32, arg_2, 56) = 1055286886;
        AT(uint64, arg_2, 48) = 0x3EE666663EE66666LL;
        current_accent_color_secondary = accent_color_secondary;
        AT(uint32, arg_2, 80) = 207306805;
        AT(uint32, arg_2, 84) = ((uint8)current_accent_color_secondary << 16) +
                                (BYTE2(current_accent_color_secondary) | current_accent_color_secondary & 0xFF00) - 436207616;
        AT(uint64, arg_2, 96) = 0xFFFFFFFF003FFFFFLL;
        AT(uint16, arg_2, 104) = 257;
        return 1;
    }
    return value_1;
}

// Gathers entities and their bones for the ESP each frame.
int64 collect_esp_targets(int arg_1) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25,
        vector_26, vector_27, vector_28;
    Vec128 vector_29;
    uint32 value_1, value_3, value_8, vehicle_seat_occupant, value_13, value_53, value_61, value_66, value_80;
    int64 result, current_esp_shared_data, value_4, game_global_pointer, game_global_pointer_2, ped_2, value_10, skeleton_bone_positions,
        skeleton_bone_positions_2, current_esp_shared_data_2, value_11, value_14, value_15, value_17;
    int64 value_20, value_22, value_24, value_26, value_27, current_esp_shared_data_3, value_28, current_esp_shared_data_4, i, value_29,
        value_32, value_33, j, m;
    int64 value_34, value_35, value_36, current_esp_shared_data_5, n, value_49, value_50, value_51, value_52, value_57, ii,
        game_global_pointer_3, game_global_pointer_4, render_resource;
    int64 value_62, value_63, value_64, value_65, value_77, value_78, current_esp_shared_data_7;
    int value_2, value_5, value_6, value_7, value_9, classify_esp_ped_2, esp_color_choice_2, value_16, contains_substring_2,
        contains_substring_3, contains_substring_4, contains_substring_5, value_21, value_25;
    int value_30, value_31, value_37, value_39, value_40, value_41, value_42, value_43, value_44, value_48, value_54, value_55, value_56,
        value_58;
    int value_59, value_60, esp_draw_flags, value_67, value_68, value_69, value_70, value_73, classify_esp_ped_3, value_75, value_76,
        value_79;
    float amount_1, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13, amount_14,
        amount_15, amount_16;
    float amount_17, amount_18, amount_19, amount_20, amount_21, amount_22, amount_23, amount_24, amount_25, current_esp_distance_limit_2;
    uint64 ped, value_12, value_19, k, value_38, value_45, value_46, value_47;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7;
    double amount_2, amount_3;
    bool value_18;
    uint8 value_23;
    int16 value_71, value_72, value_74;
    char *hash_table_entry;
    float *pointer_1;
    uint8 *pointer_2;
    uint8 *pointer_3;
    uint32 *pointer_4;
    uint32 *pointer_5;
    char *text_1;
    float *pointer_6;
    uint32 *pointer_7;
    float *current_esp_shared_data_6;
    float buffer_1[13];
    float *pointer_8;
    uint64 *pointer_9;
    uint32 *pointer_10;
    uint32 *current_esp_distance_limit;
    char *text_2;
    uint32 *pointer_11;
    float *current_esp_shared_data_8;

    value_1 = 0;
    result = arg_1 | (uint32)esp_int_2f3a8c;
    if (arg_1 | esp_int_2f3a8c) {
        if (arg_1) {
            get_bone_buffer(&wide_4);
            if (value_63) {
                hash_table_entry = find_hash_table_entry(0x72F68459u);
                if (hash_table_entry)
                    value_2 = *((uint32 *)hash_table_entry + 1);
                else
                    value_2 = 0;
                is_draw_overridden = value_2;
                esp_box_style = get_free_draw_slots();
                esp_collect_phase = ((uint8)esp_collect_phase + 1) & 3;
            }
        } else {
            value_63 = 0;
            wide_4 = 0u;
        }
        LOW8(value_1) = arg_1 != 0;
        current_esp_shared_data = esp_shared_data;
        value_3 = (*(uint64 *)GAME_EAB6FE8);
        value_79 = arg_1;
        value_66 = value_1;
        value_4 = 52236LL * (uint32)esp_target_write_index;
        value_64 = esp_int_2cb404;
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        game_global_pointer_2 = read_game_global_pointer(GAME_E0ECE80);
        *(uint32 *)(current_esp_shared_data + value_4 + 46092) = menu_frame_counter;
        value_5 = value_79;
        *(uint32 *)(current_esp_shared_data + value_4 + 46096) = 0;
        *(uint32 *)(current_esp_shared_data + value_4 + 46100) = value_5;
        value_6 = value_79;
        value_7 = 0;
        if (arg_1 != 0 && game_global_pointer != 0 && game_global_pointer_2 != 0 && value_3 < 2) {
            pointer_11 = (uint32 *)(current_esp_shared_data + value_4 + 46092);
            get_camera_view_matrix(buffer_1, value_3, 0.0);
            game_global_pointer_4 = read_game_global_pointer(GAME_B4F6398);
            render_resource = find_render_resource();
            esp_draw_flags = get_esp_draw_flags();
            *(float *)&current_esp_distance_limit = (float)esp_distance_limit;
            game_global_pointer_3 = game_global_pointer;
            current_esp_distance_limit_2 = (float)esp_distance_limit;
            transform_bound_vertex(game_global_pointer, &amount_21, 0.0, 0.0, 0.0);
            box_world_position_z = 0;
            box_world_position_xy = 0;
            value_8 = AT(uint32, game_global_pointer_2, 12);
            value_9 = 40;
            if (value_6 == 2)
                value_9 = 158;
            value_67 = value_9;
            if (value_8 <= 0xFFF) {
                vehicle_seat_occupant = 0;
                value_76 = 0;
                amount_1 = current_esp_distance_limit_2 * *(float *)&current_esp_distance_limit;
                value_62 = current_esp_shared_data + 46092 + 52236 * value_64;
                pointer_10 = (uint32 *)(value_62 + 12);
                current_esp_distance_limit = pointer_11 + 3;
                current_esp_distance_limit_2 = amount_1;
                while (1) {
                    if (vehicle_seat_occupant == value_8 || (int)pointer_11[1] >= 96)
                        goto LABEL_154;
                    ped = get_ped_by_pool_index(vehicle_seat_occupant);
                    if (ped) {
                        ped_2 = ped;
                        if (ped != game_global_pointer_3 && AT(uint8, ped, 48) == 3 && (uint32)is_ped_safe_to_use(ped) &&
                            !(uint32)is_entity_owned_by_online(ped_2) && !(uint32)is_ped_spawned_by_menu(ped_2) &&
                            (!game_global_pointer_4 || *(uint8 *)(game_global_pointer_4 + (AT(uint32, ped_2, 156) & 0x1FFFF)) <= 4u)) {
                            value_65 = AT(uint32, ped_2, 156);
                            value_80 = value_8;
                            pointer_1 = (float *)&current_esp_distance_limit[136 * pointer_11[1] + 4];
                            value_77 = 544LL * (int)pointer_11[1];
                            transform_bound_vertex(ped_2, pointer_1, 0.0, 0.0, 0.0);
                            if (current_esp_distance_limit_2 <
                                (float)((float)((float)(pointer_1[2] - amount_23) * (float)(pointer_1[2] - amount_23)) +
                                        (float)((float)((float)(*pointer_1 - amount_21) * (float)(*pointer_1 - amount_21)) +
                                                (float)((float)(pointer_1[1] - amount_22) * (float)(pointer_1[1] - amount_22)))))
                                goto LABEL_79;
                            pointer_8 = pointer_1;
                            if (!(uint32)project_world_to_screen(buffer_1, pointer_1, &amount_24, &amount_25))
                                goto LABEL_79;
                            wide_1 = 0x44870000u;
                            value_8 = value_80;
                            *(float *)&wide_1 = 1080.0 * amount_20;
                            wide_2 = wide_1;
                            *(float *)&wide_2 = (float)(1080.0 * amount_20) / *(float *)&projected_point_depth;
                            if (*(float *)&wide_2 > 1.0 && *(float *)&wide_2 < 3000.0 &&
                                (float)(amount_24 * 3840.0) > (float)(*(float *)&wide_2 * -1.6)) {
                                HIGH32(amount_2) = 0;
                                *(float *)&amount_2 = *(float *)&wide_2 * 1.6;
                                if ((float)(*(float *)&wide_2 * 1.6) > (float)((float)(amount_24 + -1.0) * 3840.0) &&
                                    (float)(amount_25 * 2160.0) > (float)(*(float *)&wide_2 * -1.6)) {
                                    *(uint64 *)&amount_3 = LOW32(amount_25);
                                    *(float *)&amount_3 = (float)(amount_25 + -1.0) * 2160.0;
                                    if (*(float *)&amount_2 > *(float *)&amount_3) {
                                        wide_5 = LOW32(amount_25);
                                        wide_7 = LOW32(amount_24);
                                        wide_6 = wide_2;
                                        classify_esp_ped_2 = classify_esp_ped(ped_2, render_resource);
                                        if ((classify_esp_ped_2 & esp_draw_flags) != 0) {
                                            classify_esp_ped_3 = classify_esp_ped_2;
                                            value_77 += (int64)current_esp_distance_limit;
                                            *(uint32 *)value_77 = value_65;
                                            esp_color_choice_2 = resolve_esp_color_choice(classify_esp_ped_2);
                                            value_10 = value_77;
                                            AT(uint32, value_77, 4) = esp_data_27cd80[esp_color_choice_2];
                                            AT(uint32, value_10, 12) = 0;
                                            pointer_9 = (uint64 *)(value_10 + 28);
                                            current_esp_shared_data_7 = esp_shared_data;
                                            skeleton_bone_positions =
                                                compute_skeleton_bone_positions((int64 *)ped_2, buffer_1, esp_shared_data + 205744,
                                                                                esp_shared_data + 206064, &value_70, amount_3, amount_2);
                                            current_esp_shared_data_8 = (float *)current_esp_shared_data;
                                            if (skeleton_bone_positions) {
                                                skeleton_bone_positions_2 = skeleton_bone_positions;
                                                value_78 = AT(int16, skeleton_bone_positions, 18);
                                                if (value_78 >= 3) {
                                                    current_esp_shared_data_2 = current_esp_shared_data_7;
                                                    vector_2.m128_i32[0] = wide_6;
                                                    vector_2.m128_i32[1] = wide_6;
                                                    vector_2.m128_i32[2] = wide_6;
                                                    vector_2.m128_i32[3] = wide_6;
                                                    value_11 = 205104;
                                                    text_2 = (char *)0x32130LL + current_esp_shared_data_7;
                                                    vector_29 = vector_2;
                                                    value_12 = 0;
                                                    value_13 = 4 * ((classify_esp_ped_3 & 8) == 0);
                                                    value_68 = *(uint32 *)((char *)&esp_data_2428c8 + value_13);
                                                    value_75 = *(uint32 *)((char *)&esp_data_2426f0 + value_13);
                                                    value_69 = *(uint32 *)((char *)&esp_data_244268 + value_13);
                                                    vector_3 = (Vec128)wide_7;
                                                    vector_3.m128_i32[1] = wide_5;
                                                    *(uint64 *)&wide_5 = skeleton_bone_positions_2;
                                                    vector_28 = vector_3;
                                                    while (value_78 != value_12) {
                                                        *(uint32 *)(current_esp_shared_data_2 + value_11 + 8) = 0;
                                                        if (*(uint8 *)(current_esp_shared_data_2 + value_12 + 206064)) {
                                                            value_14 = *(uint16 *)(skeleton_bone_positions_2 + 2 * value_12 + 22);
                                                            value_15 = AT(uint64, skeleton_bone_positions_2, 8);
                                                            value_16 = 0;
                                                            *(uint64 *)&wide_7 = value_11;
                                                            value_17 = 80 * value_14;
                                                            pointer_2 = *(uint8 **)(value_15 + value_17 + 48);
                                                            if (pointer_2) {
                                                                pointer_3 = *(uint8 **)(value_15 + value_17 + 48);
                                                                value_16 = 0;
                                                                if (!(uint32)contains_substring(pointer_2, "ROOT")) {
                                                                    contains_substring_2 = contains_substring(pointer_2, "Head");
                                                                    value_16 = value_68;
                                                                    if (!contains_substring_2) {
                                                                        contains_substring_3 = contains_substring(pointer_3, "Spine");
                                                                        value_16 = value_75;
                                                                        if (!contains_substring_3) {
                                                                            contains_substring_4 = contains_substring(pointer_3, "Pelvis");
                                                                            value_16 = value_75;
                                                                            if (!contains_substring_4) {
                                                                                value_16 = 1036966167;
                                                                                if (!(uint32)contains_substring(pointer_3, "Thigh")) {
                                                                                    value_16 = 1034416030;
                                                                                    if (!(uint32)contains_substring(pointer_3,
                                                                                                                    "UpperArm")) {
                                                                                        value_16 = 1034416030;
                                                                                        if (!(uint32)contains_substring(pointer_3,
                                                                                                                        "Clavicle")) {
                                                                                            value_16 = 1033879159;
                                                                                            if (!(uint32)contains_substring(pointer_3,
                                                                                                                            "Neck")) {
                                                                                                value_16 = 1032536982;
                                                                                                if (!(uint32)contains_substring(pointer_3,
                                                                                                                                "Foot")) {
                                                                                                    contains_substring_5 =
                                                                                                        contains_substring(pointer_3,
                                                                                                                           "Calf");
                                                                                                    value_16 = value_69;
                                                                                                    if (contains_substring_5)
                                                                                                        value_16 = 1032536982;
                                                                                                    current_esp_shared_data_2 =
                                                                                                        current_esp_shared_data_7;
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
                                                            value_11 = wide_7;
                                                            skeleton_bone_positions_2 = wide_5;
                                                            value_18 = (classify_esp_ped_3 & 8) == 0;
                                                            *(uint32 *)(current_esp_shared_data_2 + wide_7 + 8) = value_16;
                                                            vector_4 =
                                                                v_divps(v_mulps(v_subps((Vec128) * (uint64 *)(current_esp_shared_data_2 +
                                                                                                              8 * value_12 + 205744),
                                                                                        vector_28),
                                                                                (Vec128)block_241dd0),
                                                                        vector_29);
                                                            AT(uint64, current_esp_shared_data_2, value_11) = vector_4.m128_u64[0];
                                                            value_19 = *(char *)(skeleton_bone_positions_2 + value_12 + 102);
                                                            *(uint32 *)(current_esp_shared_data_2 + value_11 + 12) = value_19;
                                                            if (value_18 && value_12 == AT(int16, skeleton_bone_positions_2, 20) &&
                                                                value_12 > value_19) {
                                                                value_20 = 16LL * (uint32)value_19;
                                                                if (*(float *)&text_2[value_20 + 8] > 0.0) {
                                                                    vector_5 = v_subps(vector_4, (Vec128) * (uint64 *)&text_2[value_20]);
                                                                    amount_4 = sqrtf((float)(vector_5.m128_f32[0] * vector_5.m128_f32[0]) +
                                                                                     AS_FLOAT(v_mulps(vector_5, vector_5).m128_i32[1]));
                                                                    vector_6.m128_f32[0] = amount_4;
                                                                    if (amount_4 > 0.0080000004) {
                                                                        vector_7.m128_i32[0] = 1035087118;
                                                                        vector_7.m128_i32[1] = 1035087118;
                                                                        vector_7.m128_i32[2] = 1035087118;
                                                                        vector_7.m128_i32[3] = 1035087118;
                                                                        vector_6.m128_f32[1] = amount_4;
                                                                        vector_6.m128_f32[2] = amount_4;
                                                                        vector_6.m128_f32[3] = amount_4;
                                                                        AT(uint64, current_esp_shared_data_2, value_11) =
                                                                            v_addps(vector_4,
                                                                                    v_divps(v_mulps(vector_5, vector_7), vector_6))
                                                                                .m128_u64[0];
                                                                    }
                                                                }
                                                            }
                                                        }
                                                        ++value_12;
                                                        value_11 += 16;
                                                    }
                                                    vector_8.m128_i32[0] = 1092616192;
                                                    vector_8.m128_i32[1] = 1092616192;
                                                    vector_8.m128_i32[2] = 1092616192;
                                                    vector_8.m128_i32[3] = 1092616192;
                                                    vector_9.m128_i32[0] = -1054867456;
                                                    vector_9.m128_i32[1] = -1054867456;
                                                    vector_9.m128_i32[2] = -1054867456;
                                                    vector_9.m128_i32[3] = -1054867456;
                                                    current_esp_shared_data = (int64)current_esp_shared_data_8;
                                                    value_6 = value_79;
                                                    value_8 = value_80;
                                                    value_21 = 0;
                                                    value_22 = 0;
                                                    AT(uint32, value_77, 540) = 0;
                                                    while (16 * value_78 != value_22) {
                                                        vector_10.m128_i32[0] = *(uint32 *)(current_esp_shared_data_7 + value_22 + 205112);
                                                        if (vector_10.m128_f32[0] != 0.0) {
                                                            if (vector_10.m128_f32[0] <= 0.0)
                                                                goto LABEL_68;
                                                            if (vector_10.m128_f32[0] > 1.0)
                                                                goto LABEL_68;
                                                            LOW32(wide_3) = 0x7FFFFFFF;
                                                            DWORD1(wide_3) = 0x7FFFFFFF;
                                                            DWORD2(wide_3) = 0x7FFFFFFF;
                                                            HIGH32(wide_3) = 0x7FFFFFFF;
                                                            vector_11.m128_i32[0] = 1084227584;
                                                            vector_11.m128_i32[1] = 1084227584;
                                                            vector_11.m128_i32[2] = 1084227584;
                                                            vector_11.m128_i32[3] = 1084227584;
                                                            vector_12 = (Vec128) * (uint64 *)((char *)0x32130LL +
                                                                                              current_esp_shared_data_7 + value_22);
                                                            vector_13 = v_cmpleps((Vec128)(*(uint128 *)&vector_12 & wide_3), vector_11);
                                                            value_23 = mm_movemask_pd((Vec128)v_shufps(vector_13, vector_13, 80));
                                                            if ((value_23 & 1) == 0 || !(value_23 >> 1))
                                                                goto LABEL_68;
                                                            vector_10.m128_i32[1] =
                                                                *(uint32 *)(current_esp_shared_data_7 + value_22 + 205112);
                                                            vector_10.m128_i32[2] = vector_10.m128_i32[1];
                                                            vector_10.m128_i32[3] = vector_10.m128_i32[1];
                                                            ++value_21;
                                                            vector_8 = v_minps(v_subps(vector_12, vector_10), vector_8);
                                                            vector_9 = v_maxps(v_addps(vector_12, vector_10), vector_9);
                                                        }
                                                        value_22 += 16;
                                                    }
                                                    if (value_21 >= 3) {
                                                        vector_14 = v_subps(vector_9, vector_8);
                                                        amount_5 = maxf(vector_14.m128_f32[0], vector_14.m128_f32[1]);
                                                        vector_14.m128_f32[0] = amount_5;
                                                        if (amount_5 > 0.14 && amount_5 < 5.0) {
                                                            vector_15 = vector_14;
                                                            vector_15.m128_f32[0] = amount_5 / 85.0;
                                                            vector_16.m128_i32[0] = -1063256064;
                                                            vector_16.m128_i32[1] = -1063256064;
                                                            vector_16.m128_i32[2] = -1063256064;
                                                            vector_16.m128_i32[3] = -1063256064;
                                                            vector_17.m128_i32[0] = 1111359488;
                                                            vector_17.m128_i32[1] = 1111359488;
                                                            vector_17.m128_i32[2] = 1111359488;
                                                            vector_17.m128_i32[3] = 1111359488;
                                                            current_esp_shared_data_3 = current_esp_shared_data_7;
                                                            value_28 = 9216;
                                                            current_esp_shared_data_4 = current_esp_shared_data_7;
                                                            vector_18.m128_f32[0] = amount_5 / 85.0;
                                                            vector_18.m128_f32[1] = amount_5 / 85.0;
                                                            vector_18.m128_f32[2] = amount_5 / 85.0;
                                                            vector_18.m128_f32[3] = amount_5 / 85.0;
                                                            AT(float, current_esp_shared_data_7, 46080) = amount_5 / 85.0;
                                                            vector_19 = v_fmadd231ps(vector_8, vector_18, vector_16);
                                                            AT(uint64, current_esp_shared_data_4, 46084) =
                                                                v_fmadd213ps(vector_17, vector_18, vector_19).m128_u64[0];
                                                            while (value_28) {
                                                                *(uint32 *)current_esp_shared_data_4 = 0;
                                                                current_esp_shared_data_4 += 4;
                                                                --value_28;
                                                            }
                                                            for (i = 0; i != value_78; ++i) {
                                                                if (*(float *)&text_2[16 * i + 8] != 0.0) {
                                                                    text_1 = &text_2[16 * i];
                                                                    value_29 = *((uint32 *)text_1 + 3);
                                                                    if ((uint32)value_29 >= (uint32)value_78 ||
                                                                        *(float *)&text_2[16 * value_29 + 8] == 0.0)
                                                                        value_29 = i;
                                                                    pointer_6 = (float *)&text_2[16 * value_29];
                                                                    value_30 = 0;
                                                                    amount_6 = (float)(pointer_6[1] - *((float *)text_1 + 1)) /
                                                                               vector_15.m128_f32[0];
                                                                    amount_7 =
                                                                        (float)(*pointer_6 - *(float *)text_1) / vector_15.m128_f32[0];
                                                                    value_31 = (int)sqrtf((float)(amount_7 * amount_7) +
                                                                                          (float)(amount_6 * amount_6)) +
                                                                               1;
                                                                    while (value_30 <= value_31) {
                                                                        amount_8 = (float)value_30 / (float)value_31;
                                                                        amount_9 = (float)(amount_6 * amount_8) +
                                                                                   (float)((float)(*((float *)text_1 + 1) -
                                                                                                   vector_19.m128_f32[1]) /
                                                                                           vector_15.m128_f32[0]);
                                                                        amount_10 = maxf(
                                                                            1.1,
                                                                            (float)((float)(amount_8 * (float)(pointer_6[2] -
                                                                                                               *((float *)text_1 + 2))) +
                                                                                    *((float *)text_1 + 2)) /
                                                                                vector_15.m128_f32[0]);
                                                                        amount_11 =
                                                                            (float)(amount_8 * amount_7) +
                                                                            (float)((float)(*(float *)text_1 - vector_19.m128_f32[0]) /
                                                                                    vector_15.m128_f32[0]);
                                                                        value_32 =
                                                                            (uint32)(int)(float)((float)(amount_11 - amount_10) + -4.0);
                                                                        value_33 =
                                                                            (uint32)(int)(float)((float)(amount_9 - amount_10) + -4.0);
                                                                        if ((int)value_33 < 2)
                                                                            value_33 = 1;
                                                                        if ((int)value_32 < 2)
                                                                            value_32 = 1;
                                                                        for (j = current_esp_shared_data_3 + 384 * value_33;; j += 384) {
                                                                            if (value_33 < 0) {
                                                                                amount_13 = (float)(((uint64)value_33 >> 1) | value_33 & 1);
                                                                                amount_12 = amount_13 + amount_13;
                                                                            } else {
                                                                                amount_12 = (float)value_33;
                                                                            }
                                                                            if ((float)((float)(amount_9 + amount_10) + 4.0) < amount_12 ||
                                                                                (uint64)value_33 > 0x5E)
                                                                                break;
                                                                            for (k = value_32;; ++k) {
                                                                                vector_1 = vector_15;
                                                                                vector_1.m128_f32[0] = (float)(int)k;
                                                                                if ((float)((float)(amount_11 + amount_10) + 4.0) <
                                                                                        (float)(int)k ||
                                                                                    k >= 0x5F)
                                                                                    break;
                                                                                amount_14 =
                                                                                    (float)((float)(0.5 / amount_10) *
                                                                                            (float)((float)((float)-(float)(amount_9 -
                                                                                                                            amount_12) *
                                                                                                            (float)(amount_9 - amount_12)) +
                                                                                                    (float)((float)(amount_10 * amount_10) -
                                                                                                            (float)((float)(amount_11 -
                                                                                                                            vector_1
                                                                                                                                .m128_f32
                                                                                                                                    [0]) *
                                                                                                                    (float)(amount_11 -
                                                                                                                            vector_1.m128_f32
                                                                                                                                [0]))))) +
                                                                                    8.0;
                                                                                if (amount_14 > *(float *)(j + 4 * k))
                                                                                    *(float *)(j + 4 * k) = amount_14;
                                                                            }
                                                                            ++value_33;
                                                                        }
                                                                        ++value_30;
                                                                    }
                                                                }
                                                            }
                                                            current_esp_shared_data = (int64)current_esp_shared_data_8;
                                                            value_6 = value_79;
                                                            value_8 = value_80;
                                                            for (m = 0; m != 9216; ++m) {
                                                                if (*(float *)(current_esp_shared_data_7 + 4 * m) > 8.0) {
                                                                    value_34 = 0;
                                                                    value_35 = 4;
                                                                    value_36 = 1;
                                                                    value_37 = 0;
                                                                    LOW32(value_78) = m;
                                                                    while (1) {
                                                                        current_esp_shared_data = (int64)current_esp_shared_data_8;
                                                                        value_6 = value_79;
                                                                        value_8 = value_80;
                                                                        *(uint64 *)&wide_7 = value_36;
                                                                        if (value_34 == 1152)
                                                                            goto LABEL_68;
                                                                        value_38 = value_35;
                                                                        current_esp_shared_data_5 = current_esp_shared_data_7;
                                                                        value_39 = esp_data_240d10[value_37];
                                                                        value_40 = esp_data_242530[value_37];
                                                                        value_41 = value_40 - 96 * value_39;
                                                                        value_42 = value_41 + value_78;
                                                                        value_43 = value_39 + 96 * value_40;
                                                                        amount_15 = (float)(*(float *)(current_esp_shared_data_7 +
                                                                                                       4LL * (int)value_78) +
                                                                                            -8.0) /
                                                                                    (float)(*(float *)(current_esp_shared_data_7 +
                                                                                                       4LL * (int)value_78) -
                                                                                            *(float *)(current_esp_shared_data_7 +
                                                                                                       4LL * (value_41 + (int)value_78)));
                                                                        value_44 = value_43 + value_78;
                                                                        vector_20 = vector_1;
                                                                        vector_20.m128_f32[0] = (float)(amount_15 * (float)value_40) +
                                                                                                (float)((int)value_78 % 96);
                                                                        amount_16 = (float)((int)value_78 / 96) -
                                                                                    (float)(amount_15 * (float)value_39);
                                                                        vector_21 = vector_20;
                                                                        vector_21.m128_f32[1] = amount_16;
                                                                        *(uint64 *)(current_esp_shared_data_7 + 8 * value_34 + 36864) =
                                                                            v_fmadd213ps(vector_21, vector_18, vector_19).m128_u64[0];
                                                                        if (*(float *)(current_esp_shared_data_5 + 4LL * value_44) <= 8.0) {
                                                                            value_37 = ((uint8)value_37 + 1) & 3;
                                                                        } else if (*(float *)(current_esp_shared_data_7 +
                                                                                              4LL * (value_44 + value_41)) <= 8.0) {
                                                                            LOW32(value_78) = value_44;
                                                                        } else {
                                                                            value_37 = ((uint8)value_37 - 1) & 3;
                                                                            LOW32(value_78) = value_43 + value_42;
                                                                        }
                                                                        ++value_34;
                                                                        value_36 = wide_7 + 1;
                                                                        value_35 = value_38 + 1;
                                                                        if (!(value_37 | (uint32)value_78 ^ (uint32)m)) {
                                                                            current_esp_shared_data = (int64)current_esp_shared_data_8;
                                                                            value_6 = value_79;
                                                                            value_8 = value_80;
                                                                            if ((uint64)(value_34 - 1) < 0xB)
                                                                                goto LABEL_68;
                                                                            value_45 = (uint32)(value_34 + 3) >> 2;
                                                                            if ((uint32)value_45 >= 0x40)
                                                                                value_45 = 64;
                                                                            value_46 = value_38 >> 2;
                                                                            if (value_46 >= 0x40)
                                                                                value_46 = 64;
                                                                            value_47 = 0;
                                                                            for (n = 0; value_46 != n; ++n) {
                                                                                vector_22.m128_i32[0] = 0x40000000;
                                                                                vector_22.m128_i32[1] = 0x40000000;
                                                                                vector_22.m128_i32[2] = 0x40000000;
                                                                                vector_22.m128_i32[3] = 0x40000000;
                                                                                value_48 = value_34 - 1;
                                                                                value_49 = (uint32)value_47 / (uint32)value_45;
                                                                                if (value_47 >= value_45)
                                                                                    value_48 = value_49 - 1;
                                                                                value_47 += wide_7;
                                                                                vector_23 = v_fmadd213ps(
                                                                                    (Vec128) * (uint64 *)(current_esp_shared_data_7 +
                                                                                                          8 * value_49 + 36864),
                                                                                    vector_22,
                                                                                    (Vec128) * (uint64 *)(current_esp_shared_data_7 +
                                                                                                          8LL * value_48 + 36864));
                                                                                vector_24.m128_i32[0] = 1048576000;
                                                                                vector_24.m128_i32[1] = 1048576000;
                                                                                vector_24.m128_i32[2] = 1048576000;
                                                                                vector_24.m128_i32[3] = 1048576000;
                                                                                pointer_9[n] =
                                                                                    v_mulps(
                                                                                        v_addps(vector_23,
                                                                                                (Vec128) *
                                                                                                    (uint64 *)(current_esp_shared_data_7 +
                                                                                                               8LL * (((int)value_49 + 1) %
                                                                                                                      (uint32)value_34) +
                                                                                                               36864)),
                                                                                        vector_24)
                                                                                        .m128_u64[0];
                                                                            }
                                                                            value_50 = value_77;
                                                                            pointer_7 = pointer_11;
                                                                            AT(uint32, value_77, 540) = value_45;
                                                                            AT(uint32, value_50, 8) = *pointer_7;
                                                                            value_51 = value_63;
                                                                            if (value_63 && is_draw_overridden && esp_box_style > 0 &&
                                                                                value_76 <= 27 &&
                                                                                (uint32)set_world_draw_origin(pointer_8, 0.0, 0.0)) {
                                                                                current_esp_shared_data_6 = current_esp_shared_data_8;
                                                                                vector_25.m128_i32[0] = 1067198710;
                                                                                vector_25.m128_i32[1] = 1067198710;
                                                                                vector_25.m128_i32[2] = 1067198710;
                                                                                vector_25.m128_i32[3] = 1067198710;
                                                                                value_52 = 0;
                                                                                value_53 = 0;
                                                                                value_54 = value_76 % 8;
                                                                                amount_17 = current_esp_shared_data_8[11520];
                                                                                value_55 = value_76 / 8 + 4 * esp_collect_phase;
                                                                                value_56 = DWORD2(wide_4);
                                                                                value_57 = wide_4 +
                                                                                           (uint32)(96 * DWORD2(wide_4) * value_55) +
                                                                                           (int64)(384 * (value_76 % 8));
                                                                                vector_26 = (Vec128)0x4059999Au;
                                                                                vector_26.m128_f32[0] =
                                                                                    3.4000001 / (float)(amount_17 * *(float *)&wide_6);
                                                                                vector_27 = (Vec128)0x40466666u;
                                                                                vector_27.m128_f32[0] =
                                                                                    minf(3.0999999, vector_26.m128_f32[0]) + 0.5;
                                                                                LOW32(amount_18) =
                                                                                    v_blendvps(vector_27, vector_25,
                                                                                               v_cmpltss(vector_26, (Vec128)0x3F3851ECu))
                                                                                        .m128_u32[0];
                                                                                while (value_52 != 96) {
                                                                                    value_58 = value_67;
                                                                                    for (ii = 0; ii != 96; ++ii) {
                                                                                        value_59 = 0;
                                                                                        amount_19 =
                                                                                            amount_18 -
                                                                                            fabs(current_esp_shared_data_6[ii] + -8.0);
                                                                                        if ((float)(current_esp_shared_data_6[ii] + -8.0) >
                                                                                            0.0)
                                                                                            value_59 = value_58;
                                                                                        if (amount_19 <= 0.0) {
                                                                                            value_60 = value_59;
                                                                                        } else {
                                                                                            value_60 = 255;
                                                                                            if (amount_19 < 1.0)
                                                                                                value_60 = value_59 +
                                                                                                           (int64)(float)(amount_19 *
                                                                                                                          (float)(value_59 ^
                                                                                                                                  0xFF));
                                                                                        }
                                                                                        *(uint32 *)(value_57 + value_53 + 4 * ii) =
                                                                                            (value_60 << 24) | 0xFFFFFF;
                                                                                    }
                                                                                    ++value_52;
                                                                                    current_esp_shared_data_6 += 96;
                                                                                    value_53 += value_56;
                                                                                }
                                                                                LOW16(value_70) = (uint16)value_54 << 6;
                                                                                HIGH16(value_70) = 16 * value_55;
                                                                                value_71 = ((uint16)value_54 << 6) + 64;
                                                                                value_72 = 16 * value_55 + 16;
                                                                                value_73 = 0;
                                                                                value_74 = 0;
                                                                                value_61 = *(uint32 *)draw_command_buffer;
                                                                                draw_glyph_quad(
                                                                                    value_51, (uint16 *)&value_70, AT(uint32, value_77, 4),
                                                                                    0xFFu,
                                                                                    (float)(*(float *)&wide_6 *
                                                                                            current_esp_shared_data_8[11521]) /
                                                                                        3840.0,
                                                                                    (float)(*(float *)&wide_6 *
                                                                                            current_esp_shared_data_8[11522]) /
                                                                                        2160.0,
                                                                                    (float)(*(float *)&wide_6 * (float)(amount_17 * 96.0)) /
                                                                                        3840.0,
                                                                                    (float)(*(float *)&wide_6 * (float)(amount_17 * 96.0)) /
                                                                                        2160.0);
                                                                                selection_box_color_index = -1;
                                                                                if (*(uint32 *)draw_command_buffer > value_61) {
                                                                                    ++value_76;
                                                                                    AT(uint32, value_77, 12) = 1;
                                                                                }
                                                                            }
                                                                            goto LABEL_77;
                                                                        }
                                                                    }
                                                                }
                                                            }
                                                        }
                                                    }
                                                }
                                            }
                                        LABEL_68:
                                            if ((int)value_64 >= 0)
                                                break;
                                        }
                                    }
                                }
                            }
                        }
                    }
                LABEL_80:
                    ++vehicle_seat_occupant;
                }
                pointer_4 = pointer_10;
                value_24 = 0;
                value_25 = AT(uint32, value_62, 4);
                value_26 = value_25 & (uint32) ~(value_25 >> 31);
                while (value_26 != value_24) {
                    if (*pointer_4 == (uint32)value_65) {
                        LOW32(value_26) = value_24;
                        break;
                    }
                    ++value_24;
                    pointer_4 += 136;
                }
                if ((uint32)value_26 != value_25) {
                    value_27 = 136LL * (uint32)value_26;
                    if ((uint32)(*pointer_11 - pointer_10[value_27 + 2]) <= 3) {
                        pointer_5 = &pointer_10[value_27];
                        copy_memory(pointer_9, pointer_5 + 7, 0x204u);
                        AT(uint32, value_77, 8) = pointer_5[2];
                    LABEL_77:
                        ++pointer_11[1];
                    }
                }
                current_esp_shared_data = (int64)current_esp_shared_data_8;
                value_6 = value_79;
            LABEL_79:
                value_8 = value_80;
                goto LABEL_80;
            }
        LABEL_154:
            value_7 = pointer_11[1];
        }
        esp_int_2cecf0 = value_7;
        int_2cecf4 = value_6;
        result = value_66;
        esp_int_2f3a8c = value_66;
        esp_int_2cb404 = value_6 == 0 ? -1 : esp_target_write_index;
        esp_target_write_index = atomic_exchange(&int_2cb408, esp_target_write_index | 4) & 3;
    }
    return result;
}

// Returns a category bit for a ped, by type and relationship.
int64 classify_esp_ped(int64 ped, int64 render_resource) {
    int64 value_1, valid_model_data, value_2, result, value_4;
    int is_valid, value_7;
    uint64 value_3;
    uint32 value_5;
    bool value_6;
    int value_8;

    value_1 = AT(uint64, ped, 32);
    valid_model_data = get_valid_model_data(GAME_82DE50, ped);
    if (!value_1)
        return 0;
    if (AT(uint32, value_1, 612) != -156825994)
        return 8;
    if (valid_model_data) {
        value_2 = AT(uint64, valid_model_data, 80);
        if (!value_2)
            value_2 = AT(uint64, valid_model_data, 64);
    } else {
        value_2 = 0;
    }
    is_valid = is_valid_pointer(value_2);
    result = 1;
    if (render_resource && is_valid) {
        value_3 = AT(uint16, render_resource, 326);
        value_4 = AT(uint16, value_2, 326);
        value_5 = 0;
        if (value_3 <= 0x12B)
            value_5 = *(uint8 *)(value_2 + value_3 + 20);
        value_6 = (uint16)value_4 <= 0x12Bu && (uint8)(*(uint8 *)(render_resource + value_4 + 20) - 1) < 2u;
        result = 16;
        if (value_2 != render_resource && value_5 - 1 >= 2 && !value_6) {
            value_7 = AT(uint32, value_2, 16);
            value_8 = 0;
            if (value_7 != -1533126372 && value_7 != -1384412141)
                value_8 = value_5 < 4;
            return value_8 | (4 * (value_7 == -1533126372 || value_7 == -1384412141) + 2 * (uint32)(value_5 >= 4));
        }
    }
    return result;
}

// ============================================================================
//  Drawing The Overlay
// ============================================================================

// Probably: reads a ped's skeleton and records bone positions and the head index.
int64 compute_skeleton_bone_positions(int64 *pointer_1, float *pointer_2, int64 arg_1, int64 arg_2, uint32 *pointer_3, double amount_1,
                                      double amount_2) {
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12,
        vector_13, vector_14;
    Vec128 vector_15, vector_16, vector_17, vector_18, vector_19;
    int64 value_1, value_2, value_3, value_4, drawable_bounds_cache_2, drawable_bounds_cache_3, value_9, value_10, value_11, value_12, i,
        value_13, value_18, value_19;
    int64 j, value_20, value_21, value_23, value_24, value_25, value_28, value_29;
    uint32 value_5, value_6, value_7, value_8, value_15, value_26, value_27;
    char value_14, project_world_to_screen_2;
    int16 value_16;
    int value_17;
    float amount_3, amount_4, amount_5, amount_6, amount_7, amount_8, amount_9, amount_10, amount_11, amount_12, amount_13;
    int32 value_22;
    float *pointer_4;
    float *pointer_5;

    if ((pointer_1[22] & 0x10) != 0) {
        value_1 = *pointer_1;
        value_28 = arg_2;
        value_2 = (*(int64(**)(double, double))(value_1 + 176))(amount_1, amount_2);
        if (value_2) {
            value_3 = *(uint64 *)value_2;
            value_4 = AT(uint64, value_2, 24);
            value_5 = AT(uint32, value_2, 472);
            value_6 = AT(uint32, value_2, 464);
            value_29 = AT(uint32, value_2, 468);
        } else {
            value_4 = 0;
            value_3 = 0;
            value_5 = 0;
            value_29 = 0;
            value_6 = 0;
        }
        if (value_3 != 0 && value_4 != 0 && value_5 - 1 < 0xFFF) {
            value_27 = value_5;
            value_26 = value_6;
            drawable_bounds_cache_2 = get_drawable_bounds_cache(value_4);
            if (drawable_bounds_cache_2) {
                value_7 = value_5;
                drawable_bounds_cache_3 = drawable_bounds_cache_2;
                value_8 = value_26;
                if (value_26 >= AT(uint16, drawable_bounds_cache_2, 16)) {
                    value_9 = value_28;
                    if ((uint32)value_29 >= value_26 && (uint32)value_29 < 0x1000) {
                        value_10 = AT(uint64, value_4, 48);
                    LABEL_14:
                        value_11 = value_3 + 96 * value_5 + 48;
                        pointer_4 = &amount_11;
                        value_25 = value_11;
                        value_12 = value_3 + 48 * value_27;
                        for (i = 0;; ++i) {
                            if (i >= AT(int16, drawable_bounds_cache_3, 18))
                                return drawable_bounds_cache_3;
                            value_13 = *(uint16 *)(drawable_bounds_cache_3 + 2 * i + 22);
                            value_14 = 0;
                            value_15 = *(int16 *)(value_11 + 2 * value_13);
                            if (value_10) {
                                if (value_8 > (uint32)value_13) {
                                    value_16 = *(uint16 *)(value_11 + 2LL * (uint32)(value_13 + value_29));
                                    if (value_16 >= 0 && value_8 > value_16) {
                                        value_17 = *(int16 *)(value_11 + 2LL * (uint32)value_16);
                                        value_14 = 0;
                                        if (value_17 >= 0 && value_7 > value_17) {
                                            value_18 = (uint32)((uint32)value_13 << 6);
                                            amount_3 = *(float *)(value_10 + value_18 + 48);
                                            amount_4 = *(float *)(value_10 + value_18 + 52);
                                            amount_5 = *(float *)(value_10 + value_18 + 56);
                                            value_19 = value_10 + 8 + value_18;
                                            for (j = 0; j != 12; j += 4)
                                                *(float *)((char *)&amount_11 + j) =
                                                    -(float)((float)(amount_5 * *(float *)(value_19 + 4 * j)) +
                                                             (float)((float)(amount_3 * *(float *)(value_19 + 4 * j - 8)) +
                                                                     (float)(amount_4 * *(float *)(value_19 + 4 * j - 4))));
                                            vector_2 = (Vec128)LOW32(amount_12);
                                            value_20 = (uint32)(16 * value_16);
                                            amount_6 = 0.0;
                                            vector_3 = AS(Vec128, 0u);
                                            value_21 = 48LL * (uint32)value_17;
                                            if (esp_int_2cb3f4) {
                                                vector_3 = (Vec128)LOW32(amount_12);
                                                vector_3.m128_f32[0] =
                                                    (float)((float)((float)(amount_13 * *(float *)(value_10 + 4 * value_20 + 32)) +
                                                                    (float)((float)(amount_11 * *(float *)(value_10 + 4 * value_20)) +
                                                                            (float)(amount_12 *
                                                                                    *(float *)(value_10 + 4 * value_20 + 16)))) +
                                                            *(float *)(value_10 + 4 * value_20 + 48)) *
                                                    *(float *)(value_12 + value_21 + 80);
                                                amount_6 =
                                                    (float)((float)((float)(amount_13 * *(float *)(value_10 + 4 * value_20 + 36)) +
                                                                    (float)((float)(amount_11 * *(float *)(value_10 + 4 * value_20 + 4)) +
                                                                            (float)(amount_12 *
                                                                                    *(float *)(value_10 + 4 * value_20 + 20)))) +
                                                            *(float *)(value_10 + 4 * value_20 + 52)) *
                                                    *(float *)(value_12 + value_21 + 84);
                                                vector_2.m128_f32[0] =
                                                    (float)(amount_13 * *(float *)(value_10 + 4 * value_20 + 40)) +
                                                    (float)((float)(amount_11 * *(float *)(value_10 + 4 * value_20 + 8)) +
                                                            (float)(amount_12 * *(float *)(value_10 + 4 * value_20 + 24)));
                                                vector_4 = vector_2;
                                                vector_4.m128_f32[0] =
                                                    (float)(vector_2.m128_f32[0] + *(float *)(value_10 + 4 * value_20 + 56)) *
                                                    *(float *)(value_12 + value_21 + 88);
                                            } else {
                                                vector_4 = AS(Vec128, 0u);
                                            }
                                            vector_5 = (Vec128) * (uint64 *)(value_12 + value_21 + 48);
                                            vector_6 = (Vec128) * (uint64 *)(value_12 + value_21 + 52);
                                            vector_7 = vector_3;
                                            vector_7.m128_f32[1] = amount_6;
                                            value_22 = vector_3.m128_i32[0];
                                            vector_8 = vector_4;
                                            vector_8.m128_i32[1] = value_22;
                                            amount_7 = amount_6;
                                            vector_9 = vector_4;
                                            vector_9.m128_f32[1] = amount_7;
                                            amount_8 = vector_4.m128_f32[0] + *(float *)(value_12 + value_21 + 72);
                                            vector_10 = vector_5;
                                            vector_10.m128_i32[1] = HIGH32(*(uint64 *)(value_12 + value_21 + 52));
                                            vector_11 = v_shufps(vector_10, vector_10, 225);
                                            vector_12 = v_fmsub231ps(v_mulps(vector_5, vector_8), vector_11, vector_7);
                                            vector_13 =
                                                v_fmsub213ps(v_shufps(vector_9, vector_9, 225), vector_5, v_mulps(vector_6, vector_7));
                                            vector_14 = v_addps(vector_7, (Vec128) * (uint64 *)(value_12 + value_21 + 64));
                                            vector_15.m128_i32[0] = *(uint32 *)(value_12 + value_21 + 60);
                                            vector_15.m128_i32[1] = vector_15.m128_i32[0];
                                            vector_15.m128_i32[2] = vector_15.m128_i32[0];
                                            vector_15.m128_i32[3] = vector_15.m128_i32[0];
                                            value_14 = 1;
                                            vector_16 = v_addps(vector_12, vector_12);
                                            vector_17 = v_addps(vector_13, vector_13);
                                            vector_18 = v_blendps(vector_16, vector_17, 2);
                                            vector_1 = v_fnmadd231ps(
                                                v_fmadd231ps(v_fmadd213ps(v_shufps(vector_18, vector_18, 225), vector_15, vector_14),
                                                             vector_17, vector_6),
                                                vector_16, vector_11);
                                            amount_10 =
                                                (float)((float)(vector_5.m128_f32[0] * vector_16.m128_f32[0]) +
                                                        (float)((float)(vector_15.m128_f32[0] * vector_16.m128_f32[1]) + amount_8)) -
                                                (float)(vector_5.m128_f32[1] * vector_17.m128_f32[1]);
                                        }
                                    }
                                }
                            }
                            AT(uint8, value_9, i) = 0;
                            if ((value_15 & 0x8000u) != 0 || value_7 <= value_15) {
                                if (!value_14)
                                    continue;
                                vector_19 = vector_1;
                                pointer_5 = pointer_4;
                                transform_bound_vertex(pointer_1, pointer_4, vector_1.m128_f32[0], vector_1.m128_f32[1], amount_10);
                                ++esp_int_2cec88;
                            } else {
                                vector_19 = vector_1;
                                value_23 = 48LL * value_15;
                                if (value_14) {
                                    amount_9 = *(float *)(value_12 + value_23 + 64);
                                    if (esp_int_2cb3f4) {
                                        value_24 = 0;
                                        if ((float)((float)((float)(amount_10 - *(float *)(value_12 + value_23 + 72)) *
                                                            (float)(amount_10 - *(float *)(value_12 + value_23 + 72))) +
                                                    (float)((float)((float)(vector_1.m128_f32[0] - amount_9) *
                                                                    (float)(vector_1.m128_f32[0] - amount_9)) +
                                                            (float)((float)(vector_1.m128_f32[1] - *(float *)(value_12 + value_23 + 68)) *
                                                                    (float)(vector_1.m128_f32[1] -
                                                                            *(float *)(value_12 + value_23 + 68))))) < 0.00039999999)
                                            value_24 = 1000;
                                        esp_int_2cec84 += (value_24 - (uint32)esp_int_2cec84) / 16;
                                    }
                                } else {
                                    amount_9 = *(float *)(value_12 + value_23 + 64);
                                }
                                pointer_5 = pointer_4;
                                transform_bound_vertex(pointer_1, pointer_4, amount_9, *(float *)(value_12 + value_23 + 68),
                                                       *(float *)(value_12 + value_23 + 72));
                            }
                            project_world_to_screen_2 =
                                project_world_to_screen(pointer_2, pointer_5, (float *)(arg_1 + 8 * i), (float *)(arg_1 + 8 * i + 4));
                            value_9 = value_28;
                            vector_1 = vector_19;
                            pointer_4 = pointer_5;
                            value_8 = value_26;
                            value_7 = value_27;
                            value_11 = value_25;
                            AT(uint8, value_28, i) = project_world_to_screen_2;
                            if (i == AT(int16, drawable_bounds_cache_3, 20))
                                *pointer_3 = projected_point_depth;
                        }
                    }
                } else {
                    value_9 = value_28;
                }
                value_10 = 0;
                goto LABEL_14;
            }
        }
    }
    return 0;
}

// Draws outlines and markers for the collected ESP targets.
int64 render_esp_overlay(uint32 arg_1) {
    int64 value_1, result, game_global_pointer, game_global_pointer_2, render_resource, value_5, vehicle_seat_occupant, ped_2, value_9, i,
        current_esp_shared_data, value_10, current_esp_shared_data_2, value_11;
    int64 value_12, j, value_17, value_20, value_21, value_22, value_23, value_25, value_26, game_global_pointer_3, value_27,
        render_resource_2, value_28, value_32;
    int current_esp_outline_color_index, outline_color_index, value_4, value_6, value_8, current_esp_outline_color_index_2, value_13,
        value_24, value_29, value_30, value_31, esp_draw_flags, value_34;
    uint32 value_2, value_3, value_14, value_15, esp_color_choice_2, value_19, value_33;
    float amount_1, current_esp_distance_limit, current_esp_distance_limit_2, current_esp_distance_limit_3, amount_2, amount_4,
        current_esp_distance_limit_4, amount_5, amount_6, amount_7, amount_8, amount_9, current_esp_distance_limit_5;
    bool value_7, value_35;
    uint64 ped, k;
    char is_entity_occluded, value_18;
    uint8 value_16, value_36;
    double amount_3;
    Vec256 vector_1, vector_2, vector_3;
    int128 tracked_entity_slot;
    uint32 *pointer_1;
    char *text_1;
    float buffer_1[3];

    // Never set in the original either: leftovers of the registers.
    value_1 = 0;
    esp_outline_color_index = pick_outline_color_index(esp_int_2f3aac, esp_color_choice);
    current_esp_outline_color_index = esp_outline_color_index;
    outline_color_index = pick_outline_color_index(esp_int_2f3ab4, esp_color_choice);
    value_2 = 0;
    esp_int_2f3ab8 = outline_color_index;
    value_3 = -16722689;
    amount_1 = 0.0;
    if (outline_color_index != 8)
        value_2 = arg_1;
    if (current_esp_outline_color_index != 8) {
        value_2 = arg_1;
        if (current_esp_outline_color_index != outline_color_index && outline_color_index != 8) {
            amount_1 = 1.0;
            value_3 = esp_data_244a00[current_esp_outline_color_index] | 0xFF000000;
        }
    }
    result = apply_entity_outline_effect(0, value_2, value_3, amount_1);
    value_4 = result;
    if ((uint32)result | esp_int_2f3abc) {
        game_global_pointer = read_game_global_pointer(GAME_E0DBCB0);
        game_global_pointer_2 = read_game_global_pointer(GAME_E0ECE80);
        render_resource = find_render_resource();
        result = read_game_global_pointer(GAME_B4F6398);
        memset(&vector_3, 0, sizeof(vector_3));
        memset(&vector_2, 0, sizeof(vector_2));
        memset(&vector_1, 0, sizeof(vector_1));
        if (game_global_pointer_2) {
            if (AT(uint32, game_global_pointer_2, 12) <= 0xFFFu) {
                value_28 = result;
                render_resource_2 = render_resource;
                esp_draw_flags = get_esp_draw_flags();
                amount_5 = 0.0;
                value_26 = 0;
                value_29 = 2;
                value_5 = esp_int_2f3abc;
                current_esp_distance_limit = (float)esp_distance_limit;
                current_esp_distance_limit_2 = (float)esp_distance_limit;
                if (game_global_pointer) {
                    current_esp_distance_limit_5 = (float)esp_distance_limit;
                    buffer_1[0] = (float)esp_distance_limit;
                    transform_bound_vertex(game_global_pointer, (float *)&value_26, 0.0, 0.0, 0.0);
                    current_esp_distance_limit_2 = buffer_1[0];
                    current_esp_distance_limit = current_esp_distance_limit_5;
                    amount_8 = *((float *)&value_26 + 1);
                    amount_9 = *(float *)&value_26;
                    amount_7 = amount_5;
                } else {
                    amount_7 = 0.0;
                    amount_8 = 0.0;
                    amount_9 = 0.0;
                }
                value_6 = AT(uint32, game_global_pointer_2, 12);
                value_31 = value_4;
                game_global_pointer_3 = game_global_pointer;
                value_7 = value_4 == 0;
                vehicle_seat_occupant = 0;
                amount_6 = current_esp_distance_limit * current_esp_distance_limit_2;
                value_35 = game_global_pointer == 0 || value_7;
                value_33 = 0;
                value_34 = value_6;
                while (1) {
                    if ((uint32)vehicle_seat_occupant == value_6) {
                        value_20 = esp_shared_data + 202800;
                        value_4 = value_31;
                        value_21 = 0;
                        value_22 = esp_shared_data + 202800;
                        value_23 = esp_int_2f3abc & (uint32) ~(esp_int_2f3abc >> 31);
                        value_24 = 0;
                        while (value_23 != value_21) {
                            if (*(uint64 *)value_22 && (value_21 >= value_5 || *((uint8 *)vector_1.m256_f32 + value_21))) {
                                value_25 = value_24++;
                                value_25 *= 24;
                                *(uint64 *)(value_20 + value_25 + 16) = AT(uint64, value_22, 16);
                                AT(uint128, value_20, value_25) = *(uint128 *)value_22;
                            }
                            ++value_21;
                            value_22 += 24;
                        }
                        result = value_33;
                        esp_int_2f3abc = value_24;
                        esp_int_2cecf0 = value_33;
                        goto LABEL_82;
                    }
                    ped = get_ped_by_pool_index(vehicle_seat_occupant);
                    if (ped) {
                        ped_2 = ped;
                        if (AT(uint8, ped, 48) == 3)
                            break;
                    }
                LABEL_73:
                    vehicle_seat_occupant = (uint32)(vehicle_seat_occupant + 1);
                }
                *(uint64 *)buffer_1 = vehicle_seat_occupant;
                value_8 = AT(uint32, ped, 156);
                LOW32(value_9) = -1;
                pointer_1 = (uint32 *)(esp_shared_data + 202808);
                for (i = 0; i < value_5 && (int)value_9 < 0; ++i) {
                    LOW32(value_9) = -1;
                    if (*((uint64 *)pointer_1 - 1) == ped_2) {
                        LOW32(value_9) = -1;
                        if (*pointer_1 == value_8)
                            LOW32(value_9) = i;
                    }
                    pointer_1 += 6;
                }
                current_esp_distance_limit_3 = 0.0;
                if (!value_35 && ped_2 != game_global_pointer_3) {
                    if ((uint32)is_ped_spawned_by_menu(ped_2)) {
                        current_esp_distance_limit_3 = 0.0;
                    } else {
                        current_esp_distance_limit_3 = 0.0;
                        if ((uint32)is_ped_safe_to_use(ped_2)) {
                            transform_bound_vertex(ped_2, (float *)&tracked_entity_slot, 0.0, 0.0, 0.0);
                            current_esp_distance_limit_5 = (float)((float)(*((float *)&tracked_entity_slot + 2) - amount_7) *
                                                                   (float)(*((float *)&tracked_entity_slot + 2) - amount_7)) +
                                                           (float)((float)((float)(*(float *)&tracked_entity_slot - amount_9) *
                                                                           (float)(*(float *)&tracked_entity_slot - amount_9)) +
                                                                   (float)((float)(*((float *)&tracked_entity_slot + 1) - amount_8) *
                                                                           (float)(*((float *)&tracked_entity_slot + 1) - amount_8)));
                            LOW32(amount_2) = classify_esp_ped(ped_2, render_resource_2);
                            current_esp_distance_limit_3 = 0.0;
                            if (current_esp_distance_limit_5 <= 22500.0) {
                                current_esp_distance_limit_3 = NAN;
                                if (amount_6 >= current_esp_distance_limit_5) {
                                    current_esp_distance_limit_3 = NAN;
                                    if ((esp_draw_flags & LOW32(amount_2)) != 0) {
                                        if (!value_28 ||
                                            (current_esp_distance_limit_3 = NAN, *(uint8 *)(value_28 + (value_8 & 0x1FFFF)) <= 4u))
                                            current_esp_distance_limit_3 = amount_2;
                                    }
                                }
                            }
                        }
                    }
                }
                if ((int)value_9 < 0) {
                    LOW32(value_9) = esp_int_2f3abc;
                    if (LOW32(current_esp_distance_limit_3) == 0 || esp_int_2f3abc >= 96 ||
                        (current_esp_distance_limit_5 = current_esp_distance_limit_3,
                         (value_10 = find_component_of_type_nine(ped_2)) == 0)) {
                    LABEL_72:
                        value_6 = value_34;
                        *(float *)&vehicle_seat_occupant = buffer_1[0];
                        goto LABEL_73;
                    }
                    value_9 = (int)value_9;
                    esp_int_2f3abc = value_9 + 1;
                    current_esp_shared_data_2 = esp_shared_data;
                    value_11 = 24LL * (int)value_9;
                    *(uint64 *)(esp_shared_data + value_11 + 202800) = ped_2;
                    *(uint32 *)(current_esp_shared_data_2 + value_11 + 202808) = value_8;
                    *(uint32 *)((char *)0x3183CLL + current_esp_shared_data_2 + value_11) = AT(uint32, value_10, 44);
                    *(uint16 *)(current_esp_shared_data_2 + value_11 + 202816) = AT(uint16, value_10, 28);
                    current_esp_distance_limit_3 = current_esp_distance_limit_5;
                    *(uint8 *)(current_esp_shared_data_2 + value_11 + 202818) = AT(uint8, value_10, 34);
                    *((uint8 *)0x31843LL + current_esp_shared_data_2 + value_11) = 0;
                } else {
                    value_9 = (uint32)value_9;
                }
                current_esp_outline_color_index_2 = esp_outline_color_index;
                *((uint8 *)vector_1.m256_f32 + value_9) = 1;
                if (LOW_INT32(current_esp_distance_limit_3) > 0 && current_esp_outline_color_index_2 == 8) {
                    if (((LOW8(buffer_1[0]) + (uint8)menu_frame_counter) & 3) != 0) {
                        current_esp_shared_data = esp_shared_data;
                        current_esp_outline_color_index_2 = 8;
                    } else {
                        current_esp_distance_limit_5 = current_esp_distance_limit_3;
                        if ((uint32)get_entity_handle_limited(ped_2, &tracked_entity_slot, &value_29))
                            is_entity_occluded = call_native_int(NATIVE_IS_ENTITY_OCCLUDED, &tracked_entity_slot, 2, 0, 0, 0) & 1;
                        else
                            is_entity_occluded = 0;
                        current_esp_shared_data = esp_shared_data;
                        current_esp_distance_limit_3 = current_esp_distance_limit_5;
                        *((uint8 *)0x31843LL + 24 * value_9 + esp_shared_data) = is_entity_occluded;
                        current_esp_outline_color_index_2 = esp_outline_color_index;
                    }
                    LOW32(current_esp_distance_limit_3) |= -(*((uint8 *)0x31843LL + 24 * value_9 + current_esp_shared_data) == 0);
                } else {
                    current_esp_shared_data = esp_shared_data;
                    *((uint8 *)0x31843LL + 24 * value_9 + esp_shared_data) = 0;
                }
                value_12 = 24 * value_9;
                value_13 = esp_int_2f3ab8;
                current_esp_distance_limit_5 = current_esp_distance_limit_3;
                value_14 = *(uint32 *)((char *)0x3183CLL + 24 * value_9 + current_esp_shared_data);
                value_15 = *(uint16 *)(current_esp_shared_data + value_12 + 202816);
                value_16 = *(uint8 *)(current_esp_shared_data + value_12 + 202818);
                value_27 = value_12;
                if (esp_int_2f3ab8 != 8)
                    current_esp_outline_color_index_2 = esp_int_2f3ab8;
                value_32 = 0x3F8000003F800000LL;
                esp_color_choice_2 = current_esp_outline_color_index_2 - 1;
                tracked_entity_slot = esp_block_27cda0;
                if (esp_color_choice_2 >= 7) {
                    value_36 = value_16;
                    value_30 = esp_int_2f3ab8;
                    esp_color_choice_2 = resolve_esp_color_choice(LOW_INT32(current_esp_distance_limit_5));
                    value_13 = value_30;
                    value_16 = value_36;
                    current_esp_distance_limit_3 = current_esp_distance_limit_5;
                }
                *(uint64 *)&amount_3 = 1120403456;
                text_1 = (char *)&esp_data_27cdc0 + 4 * esp_color_choice_2;
                for (j = 0; j != 4; ++j)
                    *((float *)&tracked_entity_slot + j) = (float)(uint8)text_1[j] / 100.0;
                if (current_esp_distance_limit_3 < 0.0) {
                    value_32 = 0;
                    tracked_entity_slot = 0u;
                    value_17 = 0;
                } else {
                    value_17 = 0;
                    if (value_13 != 8)
                        value_17 = 1056964608;
                    if (current_esp_distance_limit_3 == 0.0) {
                        value_18 = -32;
                        for (k = 0; k != 6; ++k) {
                            value_19 = value_15 >> value_18;
                            if (k < 4)
                                LOW8(value_19) = value_14 >> value_18;
                            amount_4 = 0.0;
                            if ((uint8)value_19)
                                amount_4 = (float)((float)(uint8)value_19 + 0.5) / 255.0;
                            *((float *)&tracked_entity_slot + k) = amount_4;
                            value_18 += 8;
                        }
                        HIGH32(amount_3) = HIGH32(value_1);
                        *(float *)&amount_3 = (float)((float)value_16 + 0.5) / 255.0;
                        value_17 = 0;
                        if (value_16)
                            value_17 = *(uint64 *)&amount_3;
                    }
                }
                game_2243A40(ped_2, &tracked_entity_slot, 1, *(double *)&value_17, amount_3);
                current_esp_distance_limit_4 = current_esp_distance_limit_5;
                if (current_esp_distance_limit_5 == 0.0)
                    *(uint64 *)(esp_shared_data + value_27 + 202800) = 0;
                value_33 += LOW_INT32(current_esp_distance_limit_4) > 0;
                goto LABEL_72;
            }
        }
    }
LABEL_82:
    esp_int_2ced00 = value_4;
    return result;
}

// Fetches the data buffer and its size for skeleton drawing.
int64 get_bone_buffer(int64 arg_1) {
    int64 value_1, texture_data_buffer;

    value_1 = long_2f3aa0;
    AT(uint64, arg_1, 16) = 0;
    *(uint128 *)arg_1 = 0u;
    if (value_1) {
        texture_data_buffer = get_texture_data_buffer(value_1, 768, 0x600u, (uint32 *)(arg_1 + 8));
        *(uint64 *)arg_1 = texture_data_buffer;
        if (texture_data_buffer) {
            if (AT(uint32, arg_1, 8) <= 0x1800u)
                AT(uint64, arg_1, 16) = find_texture_by_size(value_1, 768, 1536);
        }
    }
    return arg_1;
}

// Returns the flags for the chosen ESP style.
int64 get_esp_draw_flags(void) {
    int value_1;

    value_1 = 0;
    if ((uint32)esp_int_2cb418 < 4)
        value_1 = esp_int_2cb418;
    return esp_data_2414a0[value_1] | (8 * (uint32)(esp_int_2f3aa8 != 0));
}

// ============================================================================
//  Outlines And Colors
// ============================================================================

// Finds a resource by hash in a game list and validates it.
int64 find_render_resource(void) {
    int64 game_global_pointer, value_2, value_5;
    uint16 value_1;
    uint64 value_3, value_4;
    int is_valid;
    int64 *pointer_1;

    game_global_pointer = read_game_global_pointer(GAME_B570508);
    value_1 = 300;
    if ((*(uint64 *)GAME_B570510) < 0x12Cu)
        value_1 = (*(uint64 *)GAME_B570510);
    value_2 = 0;
    value_3 = 0;
    value_4 = value_1;
    pointer_1 = (int64 *)(game_global_pointer + 8);
    while (game_global_pointer) {
        if (value_3 >= value_4 || value_2)
            goto LABEL_12;
        if (*((uint32 *)pointer_1 - 2) == 1862763509)
            value_2 = *pointer_1;
        else
            value_2 = 0;
        ++value_3;
        pointer_1 += 2;
    }
    value_2 = 0;
LABEL_12:
    is_valid = is_valid_pointer(value_2);
    value_5 = 0;
    if (is_valid)
        return value_2;
    return value_5;
}

// Returns the chosen colour index, or one derived from flags.
int64 resolve_esp_color_choice(int arg_1) {
    int64 result;

    result = (uint32)(esp_color_choice - 1);
    if ((uint32)result >= 7) {
        if ((arg_1 & 4) != 0)
            return 2;
        if ((arg_1 & 2) == 0)
            return (arg_1 << 28 >> 31) & 3;
        return 1;
    }
    return result;
}

// Chooses between a set colour index and the default.
int64 pick_outline_color_index(uint32 arg_1, uint32 arg_2) {
    int64 result;

    result = 0;
    if (arg_2 - 1 < 7)
        result = arg_2;
    if (arg_1 - 1 < 8)
        return arg_1;
    return result;
}

// Turns the game's outline effect on or off with a colour and strength.
int64 apply_entity_outline_effect(int arg_1, int arg_2, int arg_3, float amount_1) {
    int64 value_1, current_outline_effect_settings, current_outline_effect_settings_2, outline_effect_constants, outline_effect_constants_2,
        value_4, current_outline_effect_settings_3, i, value_7, value_8, value_11;
    int value_2, value_5, value_9;
    bool value_3;
    char is_animpostfx_stackhash_playing, value_10;
    int64 value_6;
    float amount_2;

    LOW32(value_1) = 0;
    value_2 = arg_2;
    if (outline_effect_settings && esp_int_2f3adc != arg_1)
        return (uint32)value_1;
    if (arg_1 != 0 && arg_2 != 0) {
        if (int_2f3a84 || (value_2 = 1, amount_2 = amount_1,
                           (call_native_with_arguments(NATIVE_IS_ANIMPOSTFX_STACKHASH_PLAYING, 1u, 214677083, 0, 0, 0) & 1) != 0))
            value_2 = 0;
    }
    current_outline_effect_settings = outline_effect_settings;
    if (outline_effect_settings != 0 && value_2 == 0) {
        amount_2 = amount_1;
        call_native_with_arguments(NATIVE_FORCE_FINISH_ANIMPOSTFX_STACKHASH, 1u, 2096560251, 0, 0, 0);
        if (esp_int_2f3ad8)
            call_native_with_arguments(NATIVE_DISABLE_ENTITYMASK, 0, 0, 0, 0, 0);
        current_outline_effect_settings_2 = outline_effect_settings;
        value_11 = 0;
        outline_effect_constants = find_outline_effect_constants(&value_11);
        amount_1 = amount_2;
        if (current_outline_effect_settings_2 == outline_effect_constants && outline_effect_color_block == value_11) {
            if (AT(uint32, outline_effect_color_block, 16) == outline_color_applied)
                AT(uint32, outline_effect_color_block, 16) = -16722689;
            current_outline_effect_settings_3 = outline_effect_settings;
            if (AT(float, outline_effect_settings, 1060) == *(float *)&outline_width_applied)
                AT(uint32, outline_effect_settings, 1060) = 1065353216;
            for (i = 0; i != 8; ++i) {
                value_7 = esp_data_243360[i] << 7;
                if (*(float *)(current_outline_effect_settings_3 + value_7 + 36) == 0.0)
                    *(float *)(current_outline_effect_settings_3 + value_7 + 36) = data_242ac8[i == 2];
            }
        }
        outline_effect_settings = 0;
        current_outline_effect_settings = 0;
    }
    value_3 = value_2 != 0 && current_outline_effect_settings == 0;
    if (!value_3)
        goto LABEL_43;
    if (!esp_shared_data || arg_1 && (*(uint64 *)GAME_C2D1F82))
        return (uint32)value_1;
    amount_2 = amount_1;
    outline_effect_constants_2 = find_outline_effect_constants(&outline_effect_color_block);
    if (!outline_effect_constants_2)
        return (uint32)value_1;
    current_outline_effect_settings = outline_effect_constants_2;
    if (*(uint32 *)outline_effect_color_block)
        return (uint32)value_1;
    if (AT(uint32, outline_effect_color_block, 4))
        return (uint32)value_1;
    if (AT(uint32, outline_effect_color_block, 12) != 256)
        return (uint32)value_1;
    if (AT(uint32, outline_effect_color_block, 16) != -16722689)
        return (uint32)value_1;
    if (AT(float, outline_effect_constants_2, 1060) != 1.0)
        return (uint32)value_1;
    LOW32(value_1) = 0;
    is_animpostfx_stackhash_playing = call_native_with_arguments(NATIVE_IS_ANIMPOSTFX_STACKHASH_PLAYING, 1u, 2096560251, 0, 0, 0);
    amount_1 = amount_2;
    if ((is_animpostfx_stackhash_playing & 1) != 0)
        return (uint32)value_1;
    value_4 = 0;
    while (value_4 != 8) {
        value_5 = esp_data_243360[value_4];
        value_6 = value_4++ == 2;
        if (*(float *)(current_outline_effect_settings + (uint32)(value_5 << 7) + 36) != data_242ac8[value_6]) {
            LOW32(value_1) = 0;
            return (uint32)value_1;
        }
    }
    value_8 = 0;
    esp_int_2f3adc = arg_1;
    outline_effect_settings = current_outline_effect_settings;
    outline_color_applied = -16722689;
    while (value_8 != 8) {
        value_9 = esp_data_243360[value_8++];
        *(uint32 *)(current_outline_effect_settings + (uint32)(value_9 << 7) + 36) = 0;
    }
    esp_int_2f3ad8 = (*(uint64 *)GAME_C2D1F82) == 0;
    value_10 = 1;
    if (!(*(uint64 *)GAME_C2D1F82)) {
        call_native_with_arguments(NATIVE_ENABLE_ENTITYMASK, 0, 0, 0, 0, 0);
        amount_1 = amount_2;
        current_outline_effect_settings = outline_effect_settings;
    LABEL_43:
        value_10 = value_3;
        LOW32(value_1) = 0;
        if (!current_outline_effect_settings)
            return (uint32)value_1;
    }
    LOW32(value_1) = 1;
    if (arg_3 == outline_color_applied && ((amount_1 == *(float *)&outline_width_applied) & (uint8)~value_10) != 0) {
    LABEL_51:
        if (value_10) {
            call_native_with_arguments(NATIVE_PLAY_ANIMPOSTFX_STACKHASH, 1u, 2096560251, 0, 0, 0);
            return outline_effect_settings != 0;
        }
        return (uint32)value_1;
    }
    if (AT(uint32, outline_effect_color_block, 16) == outline_color_applied) {
        outline_color_applied = arg_3;
        AT(uint32, outline_effect_color_block, 16) = arg_3;
    }
    if (value_10 || AT(float, current_outline_effect_settings, 1060) == *(float *)&outline_width_applied) {
        outline_width_applied = LOW32(amount_1);
        AT(float, current_outline_effect_settings, 1060) = amount_1;
        goto LABEL_51;
    }
    return (uint32)value_1;
}

// Finds the shader constant block of the outline effect.
int64 find_outline_effect_constants(uint64 *pointer_1) {
    int64 game_global_pointer, game_global_pointer_2, value_2, value_3, value_4, value_5, value_6;
    uint16 value_1;
    uint32 *pointer_2;

    game_global_pointer = read_game_global_pointer(GAME_DC26A88);
    value_1 = (*(uint64 *)GAME_DC26A90);
    game_global_pointer_2 = game_global_pointer;
    if ((uint32)is_valid_pointer(game_global_pointer) == 0 || value_1 >= 0x401u)
        return 0;
    value_2 = value_1;
    value_3 = 0;
    value_4 = 0;
    value_5 = 48 * value_2;
    while (value_5 != value_4) {
        value_6 = AT(uint64, game_global_pointer_2, value_4);
        if ((uint32)is_valid_pointer(value_6) && *(uint32 *)value_6 == 2096560251) {
            if (AT(uint32, value_6, 284) == 13 && AT(uint32, value_6, 44) == 7) {
                value_3 = AT(uint64, value_6, 288);
                pointer_2 = *(uint32 **)(value_6 + 48);
                if ((uint32)is_valid_pointer(value_3)) {
                    if ((uint32)is_valid_pointer(pointer_2) && pointer_2[28] == 455927124 && pointer_2[42] == 179841731 &&
                        pointer_2[58] == 7) {
                        *pointer_1 = pointer_2 + 56;
                        return value_3;
                    }
                }
            }
            return 0;
        }
        value_4 += 48;
    }
    return value_3;
}

// ============================================================================
//  Luau Plugins
//  Runs Luau script plugins on their own thread, with time and memory limits
//  and saved values.
//
//  In this file:
//    Plugin Thread                                4
//    Running Scripts                              6
//    Script Limits                                2
//    Saved Values                                 9
//    Ids And Messages                             6
// ============================================================================

#include "functions.h"

// ============================================================================
//  Plugin Thread
// ============================================================================

extern Vec256 ymmword_52FBA08;
extern Vec256 ymmword_52FB9E8;

// Starts the plugin thread once and hands it the latest game state.
int64 publish_snapshot_to_plugins(int128 *pointer_1, const void *pointer_2, int64 (*pointer_3)(uint64)) {
    int64 result;
    int128 wide_1, wide_2, wide_3;
    int value_1, value_2, value_3, value_4;
    uint8 buffer_1[40];

    if (is_plugin_thread_started)
        goto LABEL_2;
    value_1 = pthread_attr_init(buffer_1);
    if (value_1)
        return (uint32)-value_1;
    plugin_log_function = pointer_3;
    value_2 = pthread_attr_setstacksize(buffer_1, 0x400000u);
    if (value_2) {
        value_3 = value_2;
        pthread_attr_destroy(buffer_1);
        value_1 = value_3;
        return (uint32)-value_1;
    }
    value_4 = pthread_create(&plugin_thread, buffer_1, (void *(*)(void *))luau_plugin_thread, 0);
    pthread_attr_destroy(buffer_1);
    if (value_4) {
        value_1 = value_4;
        return (uint32)-value_1;
    }
    is_plugin_thread_started = 1;
LABEL_2:
    result = 4294967280LL;
    if (!plugin_output_state) {
        wide_2 = pointer_1[1];
        wide_1 = *pointer_1;
        wide_3 = pointer_1[3];
        *(uint128 *)ymmword_52FBA08.m256_f32 = pointer_1[2];
        *(uint128 *)&ymmword_52FBA08.m256_f32[4] = wide_3;
        *(uint128 *)ymmword_52FB9E8.m256_f32 = wide_1;
        *(uint128 *)&ymmword_52FB9E8.m256_f32[4] = wide_2;
        memcpy(&luau_plugins_data_52fba28, pointer_2, 0x2A8u);
        result = 0;
        plugin_output_state = 1;
    }
    return result;
}

extern Vec256 ymmword_52F9080;
extern Vec256 ymmword_52F9060;
extern Vec256 ymmword_52F9040;
extern Vec256 ymmword_52F9020;
extern Vec256 ymmword_52F9000;
extern Vec256 ymmword_52F8FE0;
extern Vec256 ymmword_52F8FC0;
extern Vec256 ymmword_52F8FA0;
extern Vec256 ymmword_52F90D0;
extern Vec256 ymmword_52FBA08;
extern Vec256 ymmword_52FB9E8;

// Thread that scans the plugin folder, runs the scripts and builds their output.
void *luau_plugin_thread() {
    uint64 value_1, value_9, value_14, value_31, value_51, value_60, value_63, value_70, value_76, value_128,
        current_plugin_draw_item_count, value_162;
    Vec128 vector_1, vector_2, vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_14, vector_15, vector_16,
        vector_17, vector_18;
    Vec128 vector_19, vector_20, vector_21, vector_22, vector_23, vector_24, vector_25, vector_26, vector_27, vector_28, vector_29,
        vector_30, vector_31, vector_32;
    Vec128 vector_33, vector_34, vector_35, vector_36, vector_37, vector_38, vector_39, vector_40, vector_41, vector_42, vector_43,
        vector_44, vector_45, vector_46;
    Vec128 vector_47, vector_48, vector_49, vector_50, vector_51, vector_52, vector_53, vector_54, vector_55, vector_56, vector_57,
        vector_58, vector_59, vector_60;
    Vec128 vector_61, vector_62, vector_63, vector_64, vector_65, vector_66, vector_67, vector_71;
    uint32 value_3, value_5, value_6, current_loaded_plugin_count_2, value_27, current_loaded_plugin_count_3, value_59, value_61, value_69;
    int current_plugin_output_state, strcmp_2, value_10, value_12, value_17, plugin_config_dir, plugin_config_dir_2, sys_unlinkat_2,
        value_21, plugin_config_dir_3, current_plugin_output_state_2, run_plugin_tick_2, value_37, value_38;
    int value_39, value_48, value_53, value_55, value_64, value_71, value_72, value_73, value_75, value_89, value_100, value_109, value_110;
    int16 value_4, value_57;
    int64 value_7, value_8, current_loaded_plugin_count, value_11, value_13, value_15, value_16, value_18, value_20, value_22, value_23,
        value_24, value_26, value_28;
    int64 value_29, value_30, current_running_plugin_script, value_33, value_34, current_loaded_plugin_count_4, value_35, value_40,
        value_41, value_42, value_43, value_44, value_45, value_46;
    int64 value_47, value_49, value_50, value_54, value_56, current_plugin_draw_usage, value_62, value_65, value_66, value_67, value_74,
        value_77, value_79, value_80;
    int64 value_81, value_82, value_83, value_84, value_85, value_86, value_87, value_90, value_92, value_93, value_94, value_95, value_96,
        value_97;
    int64 value_98, value_99, value_101, value_102, value_103, value_104, value_105, value_106, value_107, value_108, value_111, value_112,
        value_113, value_114;
    int64 value_115, value_116, value_117, value_118, value_119, value_120, value_121, value_122, value_123, value_124, value_125,
        value_126, value_127, value_160;
    int64 value_161;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9;
    uint32 value_19, value_36, value_78, value_91;
    Vec256 vector_10, vector_11, vector_12, vector_13;
    char value_25, value_58, value_88, s;
    BOOL check_plugin_file_hash_2;
    bool value_52, value_68;
    Vec256 vector_68, vector_69, vector_70;
    uint8 value_129, value_130, value_131, value_132, value_133, value_134, value_135, value_136, value_137, value_138, value_139,
        value_140, value_141, value_142;
    uint8 value_143, value_144, value_145, value_146, value_147, value_148, value_149, value_150, value_151, value_152, value_153,
        value_154, value_155, value_156;
    uint8 value_157, value_158, value_159;
    uint64 (**value_2)(char *);
    DIR *pointer_1;
    DIR *pointer_2;
    char *text_1;
    char *text_2;
    int *pointer_3;
    char *text_3;
    char *text_4;
    char *text_5;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text;
    char *text_9;
    char *text_10;
    char *text_11;
    uint64 *pointer_4;
    char *text_12;
    uint64 (**value_32)(char *);
    DIR *pointer_5;
    uint32 *pointer_6;
    uint32 *pointer_7;
    char dest[8];
    char s2[64];
    char s1[64];
    char buffer_1[56];
    char *text_13;
    DIR *dirp;

    if (!is_plugin_thread_stopping) {
        vector_1.m128i_i32[0] = 1;
        vector_1.m128i_i32[1] = 1;
        vector_1.m128i_i32[2] = 1;
        vector_1.m128i_i32[3] = 1;
        value_2 = 0x56C4FC8LL;
        value_128 = 0;
        current_plugin_draw_item_count = 0;
        vector_71 = vector_1;
        while (1) {
            current_plugin_output_state = plugin_output_state;
            if (plugin_output_state != 1)
                goto LABEL_109;
            plugin_snapshot_values = published_snapshot_values;
            plugin_snapshot_header = published_snapshot_header;
            memcpy(&plugin_snapshot_data, &luau_plugins_data_52fba28, 0x2A8u);
            switch (LOW32(ymmword_52FB9E8.m256_f32[3])) {
            case 1:
                LOW32(value_162) = 1;
                mkdir("/data/leonida/plugins", 0x1FFu);
                mkdir("/data/leonida/plugins/lua4u", 0x1FFu);
                pointer_1 = (DIR *)opendir("/data/leonida/plugins/lua4u");
                if (pointer_1) {
                    pointer_2 = pointer_1;
                    *__error() = 0;
                    text_1 = (char *)readdir(pointer_2);
                    if (text_1) {
                        text_2 = text_1;
                        value_161 = 0;
                        LOW32(value_160) = 0;
                        dirp = pointer_2;
                        while (1) {
                            text_3 = text_2 + 8;
                            text_4 = strrchr(text_2 + 8, 46);
                            if (text_2[8] == 46)
                                goto LABEL_15;
                            text_5 = text_2 + 8;
                            text_6 = text_4;
                            if (((uint64 (*)(char *))value_2)(text_5) > 0x3F || strpbrk(text_3, "/\\~<>&\r\n\t")) {
                                LOW32(value_160) = value_160 + 1;
                                goto LABEL_15;
                            }
                            snprintf(&s, 0x5Du, "/data/leonida/plugins/lua4u/%s", text_3);
                            if (lstat(&s, &vector_69))
                                goto LABEL_15;
                            value_4 = LOW16(vector_69.m256_f32[2]);
                            if ((LOW16(vector_69.m256_f32[2]) & 0xF000) == 0x4000) {
                                if (snprintf(s1, 0x40u, "%s/init.luau", text_3) >= 64)
                                    goto LABEL_32;
                                snprintf(&s, 0x5Du, "/data/leonida/plugins/lua4u/%s", s1);
                                if (lstat(&s, &vector_69))
                                    goto LABEL_15;
                                value_4 = LOW16(vector_69.m256_f32[2]);
                                text_3 = s1;
                            } else if (!text_6 || strcasecmp(text_6, ".lua") && strcasecmp(text_6, ".luau")) {
                                goto LABEL_15;
                            }
                            if (value_4 >= -28672) {
                            LABEL_32:
                                LOW32(value_160) = value_160 + 1;
                                goto LABEL_15;
                            }
                            if ((uint32)value_161 != 32) {
                                if ((uint32)value_161) {
                                    value_5 = value_161;
                                    value_161 = (uint32)(value_161 + 1);
                                LABEL_35:
                                    value_6 = value_5;
                                    text_7 = &dest[64 * (uint64)value_5];
                                    while (1) {
                                        value_7 = value_6 - 1;
                                        text_8 = &dest[64 * value_7];
                                        if ((int)strcmp(text_3, text_8) >= 0)
                                            break;
                                        wide_2 = *((uint128 *)text_8 + 1);
                                        wide_1 = *(uint128 *)text_8;
                                        wide_3 = *((uint128 *)text_8 + 3);
                                        --value_6;
                                        *((uint128 *)text_7 + 2) = *((uint128 *)text_8 + 2);
                                        *((uint128 *)text_7 + 3) = wide_3;
                                        *(uint128 *)text_7 = wide_1;
                                        *((uint128 *)text_7 + 1) = wide_2;
                                        text_7 -= 64;
                                        if (!value_7) {
                                            value_6 = 0;
                                            break;
                                        }
                                    }
                                    value_8 = value_6;
                                    value_2 = 0x56C4FC8LL;
                                } else {
                                    value_161 = 1;
                                    value_8 = 0;
                                }
                                strcpy(&dest[64 * value_8], text_3);
                                goto LABEL_15;
                            }
                            LOW32(value_160) = value_160 + 1;
                            strcmp_2 = strcmp(text_3, s2);
                            value_5 = 31;
                            value_161 = 32;
                            if (strcmp_2 < 0)
                                goto LABEL_35;
                        LABEL_15:
                            pointer_3 = __error();
                            pointer_2 = dirp;
                            *pointer_3 = 0;
                            text_2 = (char *)readdir(pointer_2);
                            if (!text_2)
                                goto LABEL_72;
                        }
                    }
                    LOW32(value_160) = 0;
                    value_161 = 0;
                LABEL_72:
                    value_21 = *__error();
                    closedir(pointer_2);
                    if (value_21) {
                        current_plugin_output_state = value_162;
                        value_10 = -value_21;
                    } else {
                        value_22 = (uint32)value_161;
                        current_plugin_output_state = value_162;
                        value_23 = 0;
                        *(uint128 *)ymmword_52F9080.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F9080.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F9060.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F9060.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F9040.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F9040.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F9020.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F9020.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F9000.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F9000.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F8FE0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F8FE0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F8FC0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F8FC0.m256_f32[4] = 0u;
                        *(uint128 *)ymmword_52F8FA0.m256_f32 = 0u;
                        *(uint128 *)&ymmword_52F8FA0.m256_f32[4] = 0u;
                        do {
                            if (*((uint8 *)&plugin_runtime_table + 25064 * value_23)) {
                                text_9 = (char *)&plugin_runtime_table + 25064 * value_23;
                                if ((uint32)value_161) {
                                    text_10 = dest;
                                    value_24 = 0;
                                    while ((uint32)strcmp(text_10, (char *)&plugin_runtime_table + 25064 * value_23)) {
                                        ++value_24;
                                        text_10 += 64;
                                        if (value_22 == value_24) {
                                            value_25 = 0;
                                            value_24 = value_22;
                                            if (*((uint32 *)text_9 + 36) == 4)
                                                goto LABEL_86;
                                            goto LABEL_87;
                                        }
                                    }
                                    value_25 = 1;
                                    if (*((uint32 *)text_9 + 36) == 4)
                                        goto LABEL_86;
                                } else {
                                    value_24 = 0;
                                    value_25 = 0;
                                    if (*((uint32 *)text_9 + 36) == 4)
                                    LABEL_86:
                                        stop_plugin_script((int64)&plugin_runtime_table + 25064 * value_23, 0);
                                }
                            LABEL_87:
                                if (value_25) {
                                    *((uint64 *)&plugin_runtime_table + value_24 + 100256) = text_9;
                                } else {
                                    stop_plugin_script((int64)&plugin_runtime_table + 25064 * value_23, 0);
                                    memset((char *)&plugin_runtime_table + 25064 * value_23, 0, 0x61E8u);
                                }
                                current_plugin_output_state = value_162;
                            }
                            ++value_23;
                        } while (value_23 != 32);
                        if ((uint32)value_161) {
                            value_26 = 0;
                            value_27 = 0;
                            do {
                                if (!*((uint64 *)&plugin_runtime_table + value_26 + 100256)) {
                                    do
                                        value_28 = value_27++;
                                    while (*((uint8 *)&plugin_runtime_table + 25064 * value_28));
                                    text_11 = (char *)&plugin_runtime_table + 25064 * value_28;
                                    *((uint64 *)&plugin_runtime_table + value_26 + 100256) = text_11;
                                    strcpy(text_11, &dest[64 * value_26]);
                                    pointer_4 = (uint64 *)*((uint64 *)&plugin_runtime_table + value_26 + 100256);
                                    --value_27;
                                    pointer_4[54] = &plugin_snapshot_header;
                                    pointer_4[55] = &plugin_snapshot_data;
                                    pointer_4[56] = &running_plugin_script;
                                }
                                ++value_26;
                            } while (value_26 != value_22);
                            plugin_config_dir_3 = open_plugin_config_dir();
                            value_29 = 0;
                            do {
                                check_plugin_file_hash_2 =
                                    check_plugin_file_hash(plugin_config_dir_3, *((char **)&plugin_runtime_table + value_29 + 100256), 0);
                                value_30 = *((uint64 *)&plugin_runtime_table + value_29++ + 100256);
                                AT(uint32, value_30, 400) = check_plugin_file_hash_2;
                            } while (value_22 != value_29);
                            current_plugin_output_state = value_162;
                            if (plugin_config_dir_3 >= 0)
                                close(plugin_config_dir_3);
                        }
                        ++plugin_load_generation;
                        value_2 = 0x56C4FC8LL;
                        value_10 = 0;
                        loaded_plugin_count = value_161;
                        luau_plugins_int_52f90a8 = value_160;
                    }
                } else {
                    value_10 = -*__error();
                    current_plugin_output_state = value_162;
                }
                goto LABEL_102;
            case 5:
                value_10 = 0;
                if (LOW32(ymmword_52FBA08.m256_f32[6])) {
                    current_loaded_plugin_count = (uint32)loaded_plugin_count;
                    if (loaded_plugin_count) {
                        value_11 = 0;
                        value_12 = plugin_snapshot_data & 0x7F;
                        do {
                            value_13 = *((uint64 *)&plugin_runtime_table + value_11++ + 100256);
                            AT(uint32, value_13, 512) = value_12 & AT(uint32, value_13, 148);
                        } while (current_loaded_plugin_count != value_11);
                    }
                }
                goto LABEL_102;
            case 6:
                if (loaded_plugin_count) {
                    value_9 = 0;
                    do
                        stop_plugin_script(*((uint64 *)&plugin_runtime_table + value_9++ + 100256), 0);
                    while (value_9 < (uint32)loaded_plugin_count);
                }
                has_plugin_toast_been_muted = 0;
                value_10 = 0;
                goto LABEL_102;
            case 7:
                current_loaded_plugin_count_2 = loaded_plugin_count;
                value_10 = 0;
                if (loaded_plugin_count) {
                    value_14 = 0;
                    do {
                        value_15 = *((uint64 *)&plugin_runtime_table + value_14 + 100256);
                        if (AT(uint32, value_15, 520)) {
                            stop_plugin_script(value_15, 0);
                            current_loaded_plugin_count_2 = loaded_plugin_count;
                        }
                        ++value_14;
                    } while (value_14 < current_loaded_plugin_count_2);
                }
                goto LABEL_102;
            default:
                value_10 = -35;
                if (LOW32(ymmword_52FB9E8.m256_f32[6]) >= loaded_plugin_count)
                    goto LABEL_102;
                value_16 = *((uint64 *)&plugin_runtime_table + LOW32(ymmword_52FB9E8.m256_f32[6]) + 100256);
                if (LOW32(ymmword_52FB9E8.m256_f32[3]) == 8) {
                    if (LOW32(ymmword_52FBA08.m256_f32[6])) {
                        if (AT(uint32, value_16, 144) == 4) {
                            value_17 = AT(uint32, value_16, 392);
                            if (value_17) {
                                if (value_17 == LOW32(ymmword_52FB9E8.m256_f32[7])) {
                                    if ((uint32)loaded_plugin_count < 4) {
                                        value_18 = 0;
                                        value_19 = 0;
                                        goto LABEL_267;
                                    }
                                    if ((uint32)loaded_plugin_count >= 0x10) {
                                        vector_42 = AS(Vec128, 0u);
                                        value_92 = 0;
                                        vector_43 = AS(Vec128, 0u);
                                        vector_44 = AS(Vec128, 0u);
                                        vector_45 = AS(Vec128, 0u);
                                        value_18 = loaded_plugin_count & 0xFFFFFFF0;
                                        do {
                                            vector_46.m128i_i32[0] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802048) + 144LL);
                                            vector_46.m128i_i32[1] =
                                                *(uint32 *)(*(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + value_92) +
                                                            144LL);
                                            vector_46.m128i_i32[2] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802064) + 144LL);
                                            vector_46.m128i_i32[3] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802072) + 144LL);
                                            vector_47.m128i_i32[0] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802080) + 144LL);
                                            vector_47.m128i_i32[1] =
                                                *(uint32 *)(*(uint64 *)((char *)0xC3D28LL + (uint64)&plugin_runtime_table + value_92) +
                                                            144LL);
                                            vector_47.m128i_i32[2] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802096) + 144LL);
                                            vector_42 = v_psubd(vector_42, v_pcmpeqd(vector_71, vector_46));
                                            vector_47.m128i_i32[3] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802104) + 144LL);
                                            vector_48.m128i_i32[0] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802112) + 144LL);
                                            vector_48.m128i_i32[1] =
                                                *(uint32 *)(*(uint64 *)((char *)0xC3D48LL + (uint64)&plugin_runtime_table + value_92) +
                                                            144LL);
                                            vector_48.m128i_i32[2] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802128) + 144LL);
                                            vector_43 = v_psubd(vector_43, v_pcmpeqd(vector_71, vector_47));
                                            vector_48.m128i_i32[3] =
                                                *(uint32 *)(*(uint64 *)((char *)0xC3D58LL + (uint64)&plugin_runtime_table + value_92) +
                                                            144LL);
                                            vector_49.m128i_i32[0] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802144) + 144LL);
                                            value_93 = *(uint64 *)((char *)0xC3D70LL + (uint64)&plugin_runtime_table + value_92);
                                            vector_49.m128i_i32[1] =
                                                *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_92 + 802152) + 144LL);
                                            value_94 = *(uint64 *)((char *)&plugin_runtime_table + value_92 + 802168);
                                            value_92 += 128;
                                            vector_49.m128i_i32[2] = AT(uint32, value_93, 144);
                                            vector_44 = v_psubd(vector_44, v_pcmpeqd(vector_71, vector_48));
                                            vector_49.m128i_i32[3] = AT(uint32, value_94, 144);
                                            vector_45 = v_psubd(vector_45, v_pcmpeqd(vector_71, vector_49));
                                        } while ((uint64)((uint32)loaded_plugin_count >> 4) << 7 != value_92);
                                        vector_50 = v_paddd(v_paddd(vector_45, vector_44), v_paddd(vector_43, vector_42));
                                        vector_51 = v_paddd(vector_50, v_pshufd(vector_50, 238));
                                        value_19 = v_paddd(vector_51, v_pshufd(vector_51, 85)).m128i_u32[0];
                                        if ((uint32)value_18 != loaded_plugin_count) {
                                            if ((loaded_plugin_count & 0xC) == 0)
                                                goto LABEL_267;
                                            goto LABEL_264;
                                        }
                                    } else {
                                        value_18 = 0;
                                        value_19 = 0;
                                    LABEL_264:
                                        vector_52 = (Vec128)value_19;
                                        value_95 = value_18;
                                        value_18 = loaded_plugin_count & 0xFFFFFFFC;
                                        do {
                                            value_96 = *((uint64 *)&plugin_runtime_table + value_95 + 100256);
                                            value_97 = *(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + 8 * value_95);
                                            value_98 = *((uint64 *)&plugin_runtime_table + value_95 + 100258);
                                            value_99 = *((uint64 *)&plugin_runtime_table + value_95 + 100259);
                                            value_95 += 4;
                                            vector_53.m128i_i32[0] = AT(uint32, value_96, 144);
                                            vector_53.m128i_i32[1] = AT(uint32, value_97, 144);
                                            vector_53.m128i_i32[2] = AT(uint32, value_98, 144);
                                            vector_53.m128i_i32[3] = AT(uint32, value_99, 144);
                                            vector_52 = v_psubd(vector_52, v_pcmpeqd(vector_71, vector_53));
                                        } while (value_18 != value_95);
                                        vector_54 = v_paddd(vector_52, v_pshufd(vector_52, 238));
                                        value_19 = v_paddd(vector_54, v_pshufd(vector_54, 85)).m128i_u32[0];
                                        if ((uint32)value_18 != loaded_plugin_count) {
                                            do {
                                            LABEL_267:
                                                value_100 =
                                                    *(uint32 *)(*((uint64 *)&plugin_runtime_table + value_18++ + 100256) + 144LL) == 1;
                                                value_19 += value_100;
                                            } while (loaded_plugin_count != value_18);
                                        }
                                    }
                                    value_10 = -16;
                                    if (value_19 <= 0xF) {
                                        load_plugin_script((char *)value_16, 1);
                                        value_10 = 0;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (LOW32(ymmword_52FB9E8.m256_f32[7]) != plugin_load_generation)
                        goto LABEL_102;
                    if (LOW32(ymmword_52FB9E8.m256_f32[3]) == 9) {
                        LOW32(value_162) = 1;
                        text = (char *)value_16;
                        stop_plugin_script(value_16, 0);
                        value_20 = ((uint64 (*)(char *))value_2)(text);
                        *(uint64 *)dest = 0;
                        value_110 = 0;
                        text_13 = text;
                        vector_68 = block_ae98e0;
                        sha256_update(dest, text, value_20);
                        ((int64 (*)())sha256_final)(dest, &s, -1.56712498683446e-22);
                        dirp = (DIR *)value_144;
                        value_160 = value_145;
                        value_161 = value_146;
                        value_111 = value_147;
                        value_112 = value_148;
                        value_113 = value_149;
                        value_114 = value_150;
                        value_115 = value_151;
                        value_116 = value_152;
                        value_117 = value_153;
                        value_118 = value_154;
                        value_119 = value_155;
                        vector_2 = v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)a0123456789abcd[value_144 >> 4],
                                                                                        (Vec128)(uint8)a0123456789abcd[value_145 >> 4], 1),
                                                                               (Vec128)(uint8)a0123456789abcd[value_146 >> 4], 2),
                                                                      (Vec128)(uint8)a0123456789abcd[value_147 >> 4], 3),
                                                             (Vec128)(uint8)a0123456789abcd[value_148 >> 4], 4),
                                                    (Vec128)(uint8)a0123456789abcd[value_149 >> 4], 5),
                                                (Vec128)(uint8)a0123456789abcd[value_150 >> 4], 6),
                                            (Vec128)(uint8)a0123456789abcd[value_151 >> 4], 7),
                                        (Vec128)(uint8)a0123456789abcd[value_152 >> 4], 8),
                                    (Vec128)(uint8)a0123456789abcd[value_153 >> 4], 9),
                                (Vec128)(uint8)a0123456789abcd[value_154 >> 4], 10),
                            (Vec128)(uint8)a0123456789abcd[value_155 >> 4], 11);
                        value_120 = value_156;
                        vector_3 = v_pinsrb(vector_2, (Vec128)(uint8)a0123456789abcd[value_156 >> 4], 12);
                        value_121 = value_157;
                        vector_4 = v_pinsrb(vector_3, (Vec128)(uint8)a0123456789abcd[value_157 >> 4], 13);
                        value_122 = value_158;
                        vector_5 = v_pinsrb(vector_4, (Vec128)(uint8)a0123456789abcd[value_158 >> 4], 14);
                        value_123 = value_159;
                        vector_6 = v_pinsrb(vector_5, (Vec128)(uint8)a0123456789abcd[value_159 >> 4], 15);
                        value_124 = (uint8)s;
                        vector_7 = (Vec128)(uint8)a0123456789abcd[(uint8)s >> 4];
                        value_125 = value_129;
                        vector_8 = v_pinsrb(vector_7, (Vec128)(uint8)a0123456789abcd[value_129 >> 4], 1);
                        value_126 = value_130;
                        vector_9 = v_pinsrb(vector_8, (Vec128)(uint8)a0123456789abcd[value_130 >> 4], 2);
                        value_127 = value_131;
                        *(Vec128 *)vector_10.m256i_i8 = v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(
                                                        v_pinsrb(
                                                            v_pinsrb(
                                                                v_pinsrb(
                                                                    v_pinsrb(v_pinsrb(vector_9,
                                                                                      (Vec128)(uint8)a0123456789abcd[value_131 >> 4], 3),
                                                                             (Vec128)(uint8)a0123456789abcd[value_132 >> 4], 4),
                                                                    (Vec128)(uint8)a0123456789abcd[value_133 >> 4], 5),
                                                                (Vec128)(uint8)a0123456789abcd[value_134 >> 4], 6),
                                                            (Vec128)(uint8)a0123456789abcd[value_135 >> 4], 7),
                                                        (Vec128)(uint8)a0123456789abcd[value_136 >> 4], 8),
                                                    (Vec128)(uint8)a0123456789abcd[value_137 >> 4], 9),
                                                (Vec128)(uint8)a0123456789abcd[value_138 >> 4], 10),
                                            (Vec128)(uint8)a0123456789abcd[value_139 >> 4], 11),
                                        (Vec128)(uint8)a0123456789abcd[value_140 >> 4], 12),
                                    (Vec128)(uint8)a0123456789abcd[value_141 >> 4], 13),
                                (Vec128)(uint8)a0123456789abcd[value_142 >> 4], 14),
                            (Vec128)(uint8)a0123456789abcd[value_143 >> 4], 15);
                        *(Vec128 *)&vector_10.m256i_u64[2] = vector_6;
                        *(Vec128 *)vector_11.m256i_i8 = v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(
                                                        v_pinsrb(
                                                            v_pinsrb(
                                                                v_pinsrb(
                                                                    v_pinsrb(
                                                                        v_pinsrb(
                                                                            v_pinsrb(
                                                                                v_pinsrb((Vec128)(uint8)a0123456789abcd[s & 0xF],
                                                                                         (Vec128)(uint8)a0123456789abcd[value_129 & 0xF],
                                                                                         1),
                                                                                (Vec128)(uint8)a0123456789abcd[value_130 & 0xF], 2),
                                                                            (Vec128)(uint8)a0123456789abcd[value_131 & 0xF], 3),
                                                                        (Vec128)(uint8)a0123456789abcd[value_132 & 0xF], 4),
                                                                    (Vec128)(uint8)a0123456789abcd[value_133 & 0xF], 5),
                                                                (Vec128)(uint8)a0123456789abcd[value_134 & 0xF], 6),
                                                            (Vec128)(uint8)a0123456789abcd[value_135 & 0xF], 7),
                                                        (Vec128)(uint8)a0123456789abcd[value_136 & 0xF], 8),
                                                    (Vec128)(uint8)a0123456789abcd[value_137 & 0xF], 9),
                                                (Vec128)(uint8)a0123456789abcd[value_138 & 0xF], 10),
                                            (Vec128)(uint8)a0123456789abcd[value_139 & 0xF], 11),
                                        (Vec128)(uint8)a0123456789abcd[value_140 & 0xF], 12),
                                    (Vec128)(uint8)a0123456789abcd[value_141 & 0xF], 13),
                                (Vec128)(uint8)a0123456789abcd[value_142 & 0xF], 14),
                            (Vec128)(uint8)a0123456789abcd[value_143 & 0xF], 15);
                        *(Vec128 *)&vector_11.m256i_u64[2] = v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(
                                                        v_pinsrb(
                                                            v_pinsrb(
                                                                v_pinsrb(
                                                                    v_pinsrb(
                                                                        v_pinsrb(
                                                                            v_pinsrb(
                                                                                v_pinsrb((Vec128)(uint8)a0123456789abcd[value_144 & 0xF],
                                                                                         (Vec128)(uint8)a0123456789abcd[value_145 & 0xF],
                                                                                         1),
                                                                                (Vec128)(uint8)a0123456789abcd[value_146 & 0xF], 2),
                                                                            (Vec128)(uint8)a0123456789abcd[value_147 & 0xF], 3),
                                                                        (Vec128)(uint8)a0123456789abcd[value_148 & 0xF], 4),
                                                                    (Vec128)(uint8)a0123456789abcd[value_149 & 0xF], 5),
                                                                (Vec128)(uint8)a0123456789abcd[value_150 & 0xF], 6),
                                                            (Vec128)(uint8)a0123456789abcd[value_151 & 0xF], 7),
                                                        (Vec128)(uint8)a0123456789abcd[value_152 & 0xF], 8),
                                                    (Vec128)(uint8)a0123456789abcd[value_153 & 0xF], 9),
                                                (Vec128)(uint8)a0123456789abcd[value_154 & 0xF], 10),
                                            (Vec128)(uint8)a0123456789abcd[value_155 & 0xF], 11),
                                        (Vec128)(uint8)a0123456789abcd[value_156 & 0xF], 12),
                                    (Vec128)(uint8)a0123456789abcd[value_157 & 0xF], 13),
                                (Vec128)(uint8)a0123456789abcd[value_158 & 0xF], 14),
                            (Vec128)(uint8)a0123456789abcd[value_159 & 0xF], 15);
                        vector_12 = v256_punpckhbw(vector_10, vector_11);
                        vector_13 = v256_punpcklbw(vector_10, vector_11);
                        vector_70 = (Vec256)v256_perm2i128(vector_13, vector_12, 49);
                        vector_69 = (Vec256)v256_perm2i128(vector_13, vector_12, 32);
                        strcpy(buffer_1, ".allow");
                        plugin_config_dir = open_plugin_config_dir();
                        if (plugin_config_dir < 0) {
                            value_2 = 0x56C4FC8LL;
                            current_plugin_output_state = value_162;
                            value_10 = -5;
                            goto LABEL_102;
                        }
                        plugin_config_dir_2 = plugin_config_dir;
                        sys_unlinkat_2 = sys_unlinkat();
                        if (sys_unlinkat_2 > 0) {
                            value_2 = 0x56C4FC8LL;
                            *__error() = sys_unlinkat_2;
                            goto LABEL_257;
                        }
                        value_2 = 0x56C4FC8LL;
                        if (sys_unlinkat_2) {
                        LABEL_257:
                            value_10 = -5;
                            if (*__error() == 2)
                                goto LABEL_258;
                        } else {
                        LABEL_258:
                            *((uint32 *)text_13 + 100) = 0;
                            fsync(plugin_config_dir_2);
                            value_10 = 0;
                        }
                        close(plugin_config_dir_2);
                        current_plugin_output_state = value_162;
                        goto LABEL_102;
                    }
                    value_88 = LOW8(ymmword_52FB9E8.m256_f32[3]) - 16;
                    if ((uint32)(LOW32(ymmword_52FB9E8.m256_f32[3]) - 16) <= 9) {
                        value_10 = -22;
                        if (AT(uint32, value_16, 144) == 1 && ((1 << value_88) & AT(uint32, value_16, 148)) != 0) {
                            value_10 = -35;
                            if (LOW32(ymmword_52FBA08.m256_f32[6])) {
                                value_10 = -16;
                                if (!AT(uint32, value_16, 476)) {
                                    AT(uint32, value_16, 512) = 1 << value_88;
                                    value_10 = 0;
                                }
                            }
                        }
                        goto LABEL_102;
                    }
                    if (LOW32(ymmword_52FB9E8.m256_f32[3]) != 2 && LOW32(ymmword_52FB9E8.m256_f32[3]) != 4) {
                        value_10 = -22;
                        if (LOW32(ymmword_52FB9E8.m256_f32[3]) == 3) {
                            value_10 = 0;
                            stop_plugin_script(value_16, 0);
                        }
                        goto LABEL_102;
                    }
                    value_89 = AT(uint32, value_16, 144);
                    if (LOW32(ymmword_52FB9E8.m256_f32[3]) != 2 || (value_10 = 0, value_89 != 1)) {
                        if (value_89 != 1) {
                            if ((uint32)loaded_plugin_count < 4) {
                                value_90 = 0;
                                value_91 = 0;
                                goto LABEL_279;
                            }
                            if ((uint32)loaded_plugin_count >= 0x10) {
                                vector_55 = AS(Vec128, 0u);
                                value_101 = 0;
                                vector_56 = AS(Vec128, 0u);
                                vector_57 = AS(Vec128, 0u);
                                vector_58 = AS(Vec128, 0u);
                                value_90 = loaded_plugin_count & 0xFFFFFFF0;
                                do {
                                    vector_59.m128i_i32[0] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802048) + 144LL);
                                    vector_59.m128i_i32[1] =
                                        *(uint32 *)(*(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + value_101) + 144LL);
                                    vector_59.m128i_i32[2] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802064) + 144LL);
                                    vector_59.m128i_i32[3] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802072) + 144LL);
                                    vector_60.m128i_i32[0] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802080) + 144LL);
                                    vector_60.m128i_i32[1] =
                                        *(uint32 *)(*(uint64 *)((char *)0xC3D28LL + (uint64)&plugin_runtime_table + value_101) + 144LL);
                                    vector_60.m128i_i32[2] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802096) + 144LL);
                                    vector_55 = v_psubd(vector_55, v_pcmpeqd(vector_71, vector_59));
                                    vector_60.m128i_i32[3] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802104) + 144LL);
                                    vector_61.m128i_i32[0] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802112) + 144LL);
                                    vector_61.m128i_i32[1] =
                                        *(uint32 *)(*(uint64 *)((char *)0xC3D48LL + (uint64)&plugin_runtime_table + value_101) + 144LL);
                                    vector_61.m128i_i32[2] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802128) + 144LL);
                                    vector_56 = v_psubd(vector_56, v_pcmpeqd(vector_71, vector_60));
                                    vector_61.m128i_i32[3] =
                                        *(uint32 *)(*(uint64 *)((char *)0xC3D58LL + (uint64)&plugin_runtime_table + value_101) + 144LL);
                                    vector_62.m128i_i32[0] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802144) + 144LL);
                                    value_102 = *(uint64 *)((char *)0xC3D70LL + (uint64)&plugin_runtime_table + value_101);
                                    vector_62.m128i_i32[1] =
                                        *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_101 + 802152) + 144LL);
                                    value_103 = *(uint64 *)((char *)&plugin_runtime_table + value_101 + 802168);
                                    value_101 += 128;
                                    vector_62.m128i_i32[2] = AT(uint32, value_102, 144);
                                    vector_57 = v_psubd(vector_57, v_pcmpeqd(vector_71, vector_61));
                                    vector_62.m128i_i32[3] = AT(uint32, value_103, 144);
                                    vector_58 = v_psubd(vector_58, v_pcmpeqd(vector_71, vector_62));
                                } while ((uint64)((uint32)loaded_plugin_count >> 4) << 7 != value_101);
                                vector_63 = v_paddd(v_paddd(vector_58, vector_57), v_paddd(vector_56, vector_55));
                                vector_64 = v_paddd(vector_63, v_pshufd(vector_63, 238));
                                value_91 = v_paddd(vector_64, v_pshufd(vector_64, 85)).m128i_u32[0];
                                if ((uint32)value_90 != loaded_plugin_count) {
                                    if ((loaded_plugin_count & 0xC) == 0)
                                        goto LABEL_279;
                                    goto LABEL_276;
                                }
                            } else {
                                value_90 = 0;
                                value_91 = 0;
                            LABEL_276:
                                vector_65 = (Vec128)value_91;
                                value_104 = value_90;
                                value_90 = loaded_plugin_count & 0xFFFFFFFC;
                                do {
                                    value_105 = *((uint64 *)&plugin_runtime_table + value_104 + 100256);
                                    value_106 = *(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + 8 * value_104);
                                    value_107 = *((uint64 *)&plugin_runtime_table + value_104 + 100258);
                                    value_108 = *((uint64 *)&plugin_runtime_table + value_104 + 100259);
                                    value_104 += 4;
                                    vector_66.m128i_i32[0] = AT(uint32, value_105, 144);
                                    vector_66.m128i_i32[1] = AT(uint32, value_106, 144);
                                    vector_66.m128i_i32[2] = AT(uint32, value_107, 144);
                                    vector_66.m128i_i32[3] = AT(uint32, value_108, 144);
                                    vector_65 = v_psubd(vector_65, v_pcmpeqd(vector_71, vector_66));
                                } while (value_90 != value_104);
                                vector_67 = v_paddd(vector_65, v_pshufd(vector_65, 238));
                                value_91 = v_paddd(vector_67, v_pshufd(vector_67, 85)).m128i_u32[0];
                                if ((uint32)value_90 != loaded_plugin_count) {
                                    do {
                                    LABEL_279:
                                        value_109 = *(uint32 *)(*((uint64 *)&plugin_runtime_table + value_90++ + 100256) + 144LL) == 1;
                                        value_91 += value_109;
                                    } while (loaded_plugin_count != value_90);
                                }
                            }
                            value_10 = -16;
                            if (value_91 > 0xF)
                                goto LABEL_102;
                        }
                        value_10 = 0;
                        load_plugin_script((char *)value_16, 0);
                    }
                }
            LABEL_102:
                luau_plugins_int_52fbfb8 = value_10;
                if (LOW32(ymmword_52F90D0.m256_f32[6]) && luau_plugins_int_52f913c && luau_plugins_int_52f90f4 &&
                    luau_plugins_int_52f9134 >= 0) {
                    current_running_plugin_script = running_plugin_script;
                } else {
                    current_running_plugin_script = 0;
                    running_plugin_script = 0;
                }
                luau_plugins_long_52f93a0 = current_running_plugin_script;
                luau_plugins_int_52f93b0 = 0;
            LABEL_109:
                text_12 = dest;
                clock_gettime(4, dest);
                value_31 = 1000LL * *(uint64 *)dest + *(uint64 *)vector_68.m256_f32 / 1000000LL;
                if (current_plugin_output_state != 1 && value_31 < value_128) {
                    vector_14 = vector_71;
                    goto LABEL_222;
                }
                vector_14 = vector_71;
                value_162 = 1000LL * *(uint64 *)dest + *(uint64 *)vector_68.m256_f32 / 1000000LL;
                if (loaded_plugin_count) {
                    value_32 = value_2;
                    current_plugin_output_state_2 = current_plugin_output_state;
                    value_33 = 0;
                    while (1) {
                        value_34 = *((uint64 *)&plugin_runtime_table + value_33 + 100256);
                        if (AT(uint32, value_34, 144) == 1) {
                            if (luau_plugins_int_52f9140 && !LOW32(ymmword_52F90D0.m256_f32[6]) &&
                                (AT(uint32, value_34, 24860) & 0x101F) == 0x1000) {
                                AT(uint32, value_34, 456) = 1;
                                text_12 = 0;
                                memset((void *)(value_34 + 528), 0, 0x5E9Cu);
                            } else {
                                AT(uint64, value_34, 416) = value_162;
                                if (AT(uint32, value_34, 516))
                                    run_plugin_tick_2 = sub_92CBB0(value_34, text_12, value_31);
                                else
                                    run_plugin_tick_2 = run_plugin_tick(value_34);
                                vector_14 = vector_71;
                                AT(uint32, value_34, 512) = 0;
                                if (!run_plugin_tick_2)
                                    goto LABEL_116;
                                text_12 = (char *)((run_plugin_tick_2 > 0) ^ 3u);
                                stop_plugin_script(value_34, (uint32)text_12);
                            }
                            vector_14 = vector_71;
                        }
                    LABEL_116:
                        current_loaded_plugin_count_3 = loaded_plugin_count;
                        if (++value_33 >= (uint64)(uint32)loaded_plugin_count) {
                            current_plugin_output_state = current_plugin_output_state_2;
                            value_2 = value_32;
                            goto LABEL_128;
                        }
                    }
                }
                current_loaded_plugin_count_3 = 0;
            LABEL_128:
                value_128 = value_162 + 16;
                if (current_plugin_output_state != 1) {
                    value_31 = value_162;
                    goto LABEL_222;
                }
                luau_plugins_int_52fbfa8 = plugin_load_generation;
                luau_plugins_int_52fbfac = current_loaded_plugin_count_3;
                luau_plugins_int_52fbfb4 = luau_plugins_int_52f90a8;
                if (!current_loaded_plugin_count_3) {
                    plugin_output_value = 0;
                    plugin_pass_state = 0;
                    memset(&plugin_draw_block, 0, 0x5EA4u);
                    strcpy(luau_plugins_byte_52fbfbc, &has_plugin_toast_been_muted);
                    has_plugin_toast_been_muted = 0;
                    vector_70.m256_f32[0] = 0.0;
                    plugin_output_block = 827675468;
                    memset(&vector_69, 0, sizeof(vector_69));
                    memset(&luau_plugins_data_52fbcd8, 0, 0x208u);
                    vector_14 = vector_71;
                    pointer_5 = 0;
                    value_37 = 0;
                    value_38 = 0;
                    value_39 = 0;
                    goto LABEL_205;
                }
                current_loaded_plugin_count_4 = current_loaded_plugin_count_3;
                if (current_loaded_plugin_count_3 < 4) {
                    value_35 = 0;
                    value_36 = 0;
                    do {
                    LABEL_143:
                        value_48 = *(uint32 *)(*((uint64 *)&plugin_runtime_table + value_35++ + 100256) + 144LL) == 1;
                        value_36 += value_48;
                    } while (current_loaded_plugin_count_4 != value_35);
                    goto LABEL_144;
                }
                if (current_loaded_plugin_count_3 >= 0x10) {
                    vector_15 = AS(Vec128, 0u);
                    value_40 = 0;
                    vector_16 = AS(Vec128, 0u);
                    vector_17 = AS(Vec128, 0u);
                    vector_18 = AS(Vec128, 0u);
                    value_35 = current_loaded_plugin_count_3 & 0xFFFFFFF0;
                    do {
                        vector_19.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802048) + 144LL);
                        vector_19.m128i_i32[1] =
                            *(uint32 *)(*(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + value_40) + 144LL);
                        vector_19.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802064) + 144LL);
                        vector_19.m128i_i32[3] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802072) + 144LL);
                        vector_20.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802080) + 144LL);
                        vector_20.m128i_i32[1] =
                            *(uint32 *)(*(uint64 *)((char *)0xC3D28LL + (uint64)&plugin_runtime_table + value_40) + 144LL);
                        vector_20.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802096) + 144LL);
                        vector_15 = v_psubd(vector_15, v_pcmpeqd(vector_14, vector_19));
                        vector_20.m128i_i32[3] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802104) + 144LL);
                        vector_21.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802112) + 144LL);
                        vector_21.m128i_i32[1] =
                            *(uint32 *)(*(uint64 *)((char *)0xC3D48LL + (uint64)&plugin_runtime_table + value_40) + 144LL);
                        vector_21.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802128) + 144LL);
                        vector_16 = v_psubd(vector_16, v_pcmpeqd(vector_14, vector_20));
                        vector_21.m128i_i32[3] =
                            *(uint32 *)(*(uint64 *)((char *)0xC3D58LL + (uint64)&plugin_runtime_table + value_40) + 144LL);
                        vector_22.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802144) + 144LL);
                        value_41 = *(uint64 *)((char *)0xC3D70LL + (uint64)&plugin_runtime_table + value_40);
                        vector_22.m128i_i32[1] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_40 + 802152) + 144LL);
                        value_42 = *(uint64 *)((char *)&plugin_runtime_table + value_40 + 802168);
                        value_40 += 128;
                        vector_22.m128i_i32[2] = AT(uint32, value_41, 144);
                        vector_17 = v_psubd(vector_17, v_pcmpeqd(vector_14, vector_21));
                        vector_22.m128i_i32[3] = AT(uint32, value_42, 144);
                        vector_18 = v_psubd(vector_18, v_pcmpeqd(vector_14, vector_22));
                    } while ((uint64)((uint32)current_loaded_plugin_count_4 >> 4) << 7 != value_40);
                    vector_23 = v_paddd(v_paddd(vector_18, vector_17), v_paddd(vector_16, vector_15));
                    vector_24 = v_paddd(vector_23, v_pshufd(vector_23, 238));
                    value_36 = v_paddd(vector_24, v_pshufd(vector_24, 85)).m128i_u32[0];
                    if ((uint32)value_35 == (uint32)current_loaded_plugin_count_4)
                        goto LABEL_144;
                    if ((current_loaded_plugin_count_4 & 0xC) == 0)
                        goto LABEL_143;
                } else {
                    value_35 = 0;
                    value_36 = 0;
                }
                vector_25 = (Vec128)value_36;
                value_43 = value_35;
                value_35 = (uint32)current_loaded_plugin_count_4 & 0xFFFFFFFC;
                do {
                    value_44 = *((uint64 *)&plugin_runtime_table + value_43 + 100256);
                    value_45 = *(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + 8 * value_43);
                    value_46 = *((uint64 *)&plugin_runtime_table + value_43 + 100258);
                    value_47 = *((uint64 *)&plugin_runtime_table + value_43 + 100259);
                    value_43 += 4;
                    vector_26.m128i_i32[0] = AT(uint32, value_44, 144);
                    vector_26.m128i_i32[1] = AT(uint32, value_45, 144);
                    vector_26.m128i_i32[2] = AT(uint32, value_46, 144);
                    vector_26.m128i_i32[3] = AT(uint32, value_47, 144);
                    vector_25 = v_psubd(vector_25, v_pcmpeqd(vector_14, vector_26));
                } while (value_35 != value_43);
                vector_27 = v_paddd(vector_25, v_pshufd(vector_25, 238));
                value_36 = v_paddd(vector_27, v_pshufd(vector_27, 85)).m128i_u32[0];
                if ((uint32)value_35 != (uint32)current_loaded_plugin_count_4)
                    goto LABEL_143;
            LABEL_144:
                plugin_output_value = value_36;
                plugin_pass_state = 0;
                memset(&plugin_draw_block, 0, 0x5EA4u);
                strcpy(luau_plugins_byte_52fbfbc, &has_plugin_toast_been_muted);
                has_plugin_toast_been_muted = 0;
                vector_70.m256_f32[0] = 0.0;
                value_49 = 0;
                memset(&vector_69, 0, sizeof(vector_69));
                while (1) {
                    value_50 = *((uint64 *)&plugin_runtime_table + value_49 + 100256);
                    if (AT(uint32, value_50, 476))
                        break;
                    if (current_loaded_plugin_count_4 == ++value_49)
                        goto LABEL_149;
                }
                vector_70.m256_f32[0] = AT(float, value_50, 508);
                wide_4 = AT(uint128, value_50, 492);
                *(uint128 *)vector_69.m256_f32 = AT(uint128, value_50, 476);
                *(uint128 *)&vector_69.m256_f32[4] = wide_4;
            LABEL_149:
                plugin_output_block = 827675468;
                value_39 = 0;
                memset(&luau_plugins_int_52fbcd4, 0, 0x20Cu);
                value_51 = 0;
                value_38 = 0;
                value_37 = 0;
                pointer_5 = 0;
                do {
                    value_54 = *((uint64 *)&plugin_runtime_table + value_51 + 100256);
                    dirp = (DIR *)((char *)pointer_5 + AT(uint64, value_54, 25040));
                    memcpy((char *)&((int64 *)&plugin_thread)[45 * value_51 + 201] + 4, (void *)value_54, 0x168u);
                    *((uint32 *)&((int64 *)&plugin_thread)[130] + value_51) = AT(uint32, value_54, 392);
                    *((uint32 *)&((int64 *)&plugin_thread)[146] + value_51) = AT(uint32, value_54, 396);
                    if (AT(uint32, value_54, 400))
                        luau_plugins_int_52fbddc |= 1 << value_51;
                    LOW32(((int64 *)&plugin_thread)[value_51 + 97]) =
                        v_pshufb(v_psrlq(v_paddq((Vec128)luau_plugins_block_ab8b80, AT(Vec128, value_54, 25040)), 10),
                                 (Vec128)luau_plugins_block_ab6390)
                            .m128i_u32[0];
                    value_55 = AT(uint32, value_54, 524);
                    if (!value_55 || AT(uint32, value_54, 144) != 1)
                        goto LABEL_154;
                    ++plugin_draw_block;
                    if (value_55 == 2) {
                        ++luau_plugins_int_52fed20;
                        if ((AT(uint8, value_54, 24861) & 0x20) != 0)
                            LOW16(plugin_pass_state) = plugin_pass_state + 1;
                        HIGH16(plugin_pass_state) |= AT(uint16, value_54, 460);
                    }
                    if (!LOW32(ymmword_52FBA08.m256_f32[6]))
                        goto LABEL_189;
                    value_56 = AT(uint32, value_54, 528);
                    BYTE4(((int64 *)&plugin_thread)[value_51 + 97]) = value_56;
                    if ((uint32)value_56 <= 72 - plugin_draw_item_count && AT(uint32, value_54, 8308) <= (uint32)(4 - plugin_draw_usage) &&
                        AT(uint32, value_54, 8312) <= (uint32)(4096 - HIGH32(plugin_draw_usage))) {
                        current_plugin_draw_item_count = (uint32)plugin_draw_item_count;
                        value_160 = 108LL * (uint32)plugin_draw_item_count;
                        memcpy((char *)&((int64 *)&plugin_thread)[1643] + value_160, (void *)(value_54 + 532), 108 * value_56);
                        if (AT(uint32, value_54, 8308)) {
                            value_59 = AT(uint32, value_54, 528);
                            current_plugin_draw_usage = (uint32)plugin_draw_usage;
                            if (value_59) {
                                value_60 = 0;
                                pointer_6 = (uint32 *)((char *)&((int64 *)&plugin_thread)[1646] + value_160 + 4);
                                do {
                                    if (*(pointer_6 - 7) == 5) {
                                        *pointer_6 += current_plugin_draw_usage;
                                        value_59 = AT(uint32, value_54, 528);
                                    }
                                    ++value_60;
                                    pointer_6 += 27;
                                } while (value_60 < value_59);
                                value_61 = HIGH32(plugin_draw_usage);
                                if (!AT(uint32, value_54, 8308)) {
                                LABEL_187:
                                    value_67 = AT(uint32, value_54, 8312);
                                    LOW32(value_160) = value_61;
                                    value_161 = current_plugin_draw_usage;
                                    memcpy((char *)&((int64 *)&plugin_thread)[2622] + 4 * value_61, (void *)(value_54 + 8364),
                                           4 * value_67);
                                    vector_28 = (Vec128)(uint32)value_161;
                                    vector_28.m128i_i32[1] = value_160;
                                    plugin_draw_usage = v_paddd((Vec128)AT(uint64, value_54, 8308), vector_28).m128i_u64[0];
                                    goto LABEL_188;
                                }
                            } else {
                                value_61 = HIGH32(plugin_draw_usage);
                            }
                            value_62 = value_54 + 8316;
                            value_63 = 0;
                            do {
                                value_64 = AT(uint32, value_62, 8);
                                value_65 = (uint32)(current_plugin_draw_usage + value_63++);
                                value_65 *= 3;
                                *((uint32 *)&((int64 *)&plugin_thread)[2617] + value_65) = value_64;
                                value_66 = *(uint64 *)value_62;
                                value_62 += 12;
                                *(int64 *)((char *)&((int64 *)&plugin_thread)[2616] + 4 * value_65) = value_66;
                                *((uint32 *)&((int64 *)&plugin_thread)[2617] + value_65) = value_61 + value_64;
                            } while (value_63 < AT(uint32, value_54, 8308));
                            goto LABEL_187;
                        }
                    LABEL_188:
                        plugin_draw_item_count = AT(uint32, value_54, 528) + current_plugin_draw_item_count;
                    LABEL_189:
                        BYTE5(((int64 *)&plugin_thread)[value_51 + 97]) = 0;
                        goto LABEL_190;
                    }
                    BYTE5(((int64 *)&plugin_thread)[value_51 + 97]) = 1;
                    if (running_plugin_script != value_54 ||
                        (running_plugin_script = 0, snprintf(dest, 0x80u, "lua4u [%s] HUD full: focus released", (char *)value_54),
                         plugin_log_function(dest), BYTE5(((int64 *)&plugin_thread)[value_51 + 97]))) {
                        value_57 = AT(uint16, value_54, 25060);
                        if (value_57 != -1)
                            AT(uint16, value_54, 25060) = value_57 + 1;
                        value_58 = 0;
                        goto LABEL_191;
                    }
                LABEL_190:
                    value_58 = 1;
                LABEL_191:
                    value_68 = luau_plugins_long_52f93a0 == value_54;
                    HIGH16(((int64 *)&plugin_thread)[value_51 + 97]) = AT(uint16, value_54, 25060);
                    if (value_68 && LOW32(ymmword_52FBA08.m256_f32[6]) != 0) {
                        if (value_58) {
                            value_52 = running_plugin_script == value_54 && AT(uint32, value_54, 528) && luau_plugins_int_52f93a8 != 0;
                            luau_plugins_byte_52fbdd8 = value_52;
                            luau_plugins_byte_52fbdd9 = luau_plugins_int_52f93b0;
                        LABEL_153:
                            AT(uint32, value_54, 25056) = 0;
                            goto LABEL_154;
                        }
                    } else if (LOW32(ymmword_52FBA08.m256_f32[6])) {
                        if (value_58)
                            goto LABEL_153;
                    } else if (value_58) {
                        goto LABEL_154;
                    }
                    if (!AT(uint32, value_54, 25056)) {
                        value_69 = AT(uint32, value_54, 528);
                        if (value_69 <= 72 - plugin_draw_item_count)
                            snprintf(dest, 0xB4u, "lua4u [%s] HUD full: textures %u+%u/%u, pixels %u+%u/%u", (char *)value_54,
                                     plugin_draw_usage, AT(uint32, value_54, 8308), 4, HIGH32(plugin_draw_usage),
                                     AT(uint32, value_54, 8312), 4096);
                        else
                            snprintf(dest, 0xB4u, "lua4u [%s] HUD full: %u used, %u requested, %u maximum", (char *)value_54,
                                     plugin_draw_item_count, value_69, 72);
                        plugin_log_function(dest);
                        AT(uint32, value_54, 25056) = 1;
                    }
                LABEL_154:
                    value_53 = AT(uint32, value_54, 464);
                    value_38 |= value_53;
                    if (AT(uint32, value_54, 468) - 1 < (uint32)(value_39 - 1))
                        value_39 = AT(uint32, value_54, 468);
                    value_37 += AT(uint32, value_54, 472);
                    pointer_5 = dirp;
                    ++value_51;
                    AT(uint32, value_54, 464) = value_53 & 0xFFFFFFE7;
                    AT(uint32, value_54, 472) = 0;
                } while (value_51 < (uint32)loaded_plugin_count);
                vector_14 = vector_71;
                if (value_37 >= 86400)
                    value_37 = 86400;
            LABEL_205:
                value_70 = (uint64)pointer_5 + 1023;
                dirp = pointer_5;
                value_71 = 0;
                pointer_7 = &luau_plugins_data_52f9478;
                luau_plugins_int_52fbcd4 = value_70 >> 10;
                luau_plugins_int_52fbf78 = value_38;
                luau_plugins_int_52fbf7c = value_39;
                luau_plugins_int_52fbf80 = value_37;
                value_72 = 0;
                value_73 = 0;
                luau_plugins_int_52fbfa4 = LOW32(vector_70.m256_f32[0]);
                value_74 = 0;
                luau_plugins_block_52fbf84 = vector_69;
                do {
                    wide_6 = *((uint128 *)pointer_7 - 11);
                    wide_5 = *((uint128 *)pointer_7 - 12);
                    wide_7 = *(uint128 *)(pointer_7 - 29);
                    wide_9 = *((uint128 *)pointer_7 - 9);
                    wide_8 = *((uint128 *)pointer_7 - 10);
                    value_68 = *((uint64 *)pointer_7 - 1) == 0;
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4677] + value_74 + 4) = *(uint128 *)(pointer_7 - 33);
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4679] + value_74 + 4) = wide_7;
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4674] + value_74) = wide_8;
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4676] + value_74) = wide_9;
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4670] + value_74) = wide_5;
                    *(uint128 *)((char *)&((int64 *)&plugin_thread)[4672] + value_74) = wide_6;
                    if (!value_68) {
                        ++value_73;
                        value_72 -= (*pointer_7 == 0) - 1;
                        value_71 -= (*(pointer_7 - 45) == 0) - 1;
                    }
                    pointer_7 += 50;
                    value_74 += 92;
                } while (value_74 != 4416);
                if ((plugin_selected_script != value_73 || luau_plugins_int_52fb93c != value_72 || luau_plugins_int_52fb940 != value_71) &&
                    (!value_73 || !plugin_selected_script || value_162 >= luau_plugins_long_52fb948)) {
                    snprintf(dest, 0x70u, "lua4u map=%u/%u tracked=%u pending=%u", value_73, 48, value_71, value_72);
                    plugin_log_function(dest);
                    vector_14 = vector_71;
                    plugin_selected_script = value_73;
                    luau_plugins_int_52fb940 = value_71;
                    luau_plugins_int_52fb93c = value_72;
                    luau_plugins_long_52fb948 = value_162 + 250;
                }
                if (LOW32(ymmword_52FB9E8.m256_f32[3]) <= 9) {
                    value_75 = 860;
                    if (_bittest(&value_75, LOW32(ymmword_52FB9E8.m256_f32[3]))) {
                        snprintf(dest, 0x80u, "lua4u active=%u/%u VM bytes=%zu HUD=%u/%u", plugin_output_value, 16, (size_t)dirp,
                                 plugin_draw_item_count, 72);
                        plugin_log_function(dest);
                        vector_14 = vector_71;
                    }
                }
                value_31 = value_162;
                value_2 = 0x56C4FC8LL;
                value_76 = 0;
                if (luau_plugins_byte_52fbdd8)
                    value_76 = value_162 + 250;
                current_plugin_draw_item_count = value_76;
                plugin_output_state = 2;
            LABEL_222:
                value_3 = 2000;
                if (value_31 >= current_plugin_draw_item_count) {
                    if (!loaded_plugin_count)
                        goto LABEL_7;
                    if ((uint32)loaded_plugin_count < 4) {
                        value_77 = 0;
                        value_78 = 0;
                        goto LABEL_235;
                    }
                    if ((uint32)loaded_plugin_count >= 0x10) {
                        vector_29 = AS(Vec128, 0u);
                        value_79 = 0;
                        vector_30 = AS(Vec128, 0u);
                        vector_31 = AS(Vec128, 0u);
                        vector_32 = AS(Vec128, 0u);
                        value_77 = loaded_plugin_count & 0xFFFFFFF0;
                        do {
                            vector_33.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802048) + 144LL);
                            vector_33.m128i_i32[1] =
                                *(uint32 *)(*(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + value_79) + 144LL);
                            vector_33.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802064) + 144LL);
                            vector_33.m128i_i32[3] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802072) + 144LL);
                            vector_34.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802080) + 144LL);
                            vector_34.m128i_i32[1] =
                                *(uint32 *)(*(uint64 *)((char *)0xC3D28LL + (uint64)&plugin_runtime_table + value_79) + 144LL);
                            vector_34.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802096) + 144LL);
                            vector_29 = v_psubd(vector_29, v_pcmpeqd(vector_14, vector_33));
                            vector_34.m128i_i32[3] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802104) + 144LL);
                            vector_35.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802112) + 144LL);
                            vector_35.m128i_i32[1] =
                                *(uint32 *)(*(uint64 *)((char *)0xC3D48LL + (uint64)&plugin_runtime_table + value_79) + 144LL);
                            vector_35.m128i_i32[2] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802128) + 144LL);
                            vector_30 = v_psubd(vector_30, v_pcmpeqd(vector_14, vector_34));
                            vector_35.m128i_i32[3] =
                                *(uint32 *)(*(uint64 *)((char *)0xC3D58LL + (uint64)&plugin_runtime_table + value_79) + 144LL);
                            vector_36.m128i_i32[0] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802144) + 144LL);
                            value_80 = *(uint64 *)((char *)0xC3D70LL + (uint64)&plugin_runtime_table + value_79);
                            vector_36.m128i_i32[1] = *(uint32 *)(*(uint64 *)((char *)&plugin_runtime_table + value_79 + 802152) + 144LL);
                            value_81 = *(uint64 *)((char *)&plugin_runtime_table + value_79 + 802168);
                            value_79 += 128;
                            vector_36.m128i_i32[2] = AT(uint32, value_80, 144);
                            vector_31 = v_psubd(vector_31, v_pcmpeqd(vector_14, vector_35));
                            vector_36.m128i_i32[3] = AT(uint32, value_81, 144);
                            vector_32 = v_psubd(vector_32, v_pcmpeqd(vector_14, vector_36));
                        } while ((uint64)((uint32)loaded_plugin_count >> 4) << 7 != value_79);
                        vector_37 = v_paddd(v_paddd(vector_32, vector_31), v_paddd(vector_30, vector_29));
                        vector_38 = v_paddd(vector_37, v_pshufd(vector_37, 238));
                        value_78 = v_paddd(vector_38, v_pshufd(vector_38, 85)).m128i_u32[0];
                        if ((uint32)value_77 != loaded_plugin_count) {
                            if ((loaded_plugin_count & 0xC) == 0)
                                goto LABEL_235;
                            goto LABEL_232;
                        }
                    } else {
                        value_77 = 0;
                        value_78 = 0;
                    LABEL_232:
                        vector_39 = (Vec128)value_78;
                        value_82 = value_77;
                        value_77 = loaded_plugin_count & 0xFFFFFFFC;
                        do {
                            value_83 = *((uint64 *)&plugin_runtime_table + value_82 + 100256);
                            value_84 = *(uint64 *)((char *)0xC3D08LL + (uint64)&plugin_runtime_table + 8 * value_82);
                            value_85 = *((uint64 *)&plugin_runtime_table + value_82 + 100258);
                            value_86 = *((uint64 *)&plugin_runtime_table + value_82 + 100259);
                            value_82 += 4;
                            vector_40.m128i_i32[0] = AT(uint32, value_83, 144);
                            vector_40.m128i_i32[1] = AT(uint32, value_84, 144);
                            vector_40.m128i_i32[2] = AT(uint32, value_85, 144);
                            vector_40.m128i_i32[3] = AT(uint32, value_86, 144);
                            vector_39 = v_psubd(vector_39, v_pcmpeqd(vector_14, vector_40));
                        } while (value_77 != value_82);
                        vector_41 = v_paddd(vector_39, v_pshufd(vector_39, 238));
                        value_78 = v_paddd(vector_41, v_pshufd(vector_41, 85)).m128i_u32[0];
                        if ((uint32)value_77 != loaded_plugin_count) {
                            do {
                            LABEL_235:
                                value_87 = *((uint64 *)&plugin_runtime_table + value_77++ + 100256);
                                value_78 += AT(uint32, value_87, 144) == 1;
                            } while (loaded_plugin_count != value_77);
                        }
                    }
                    value_3 = 16000;
                    if (!value_78)
                    LABEL_7:
                        value_3 = 40000;
                }
                usleep(value_3);
                if (is_plugin_thread_stopping)
                    goto LABEL_2;
                break;
            }
        }
    }
LABEL_2:
    if (loaded_plugin_count) {
        value_1 = 0;
        do
            stop_plugin_script(*((uint64 *)&plugin_runtime_table + value_1++ + 100256), 0);
        while (value_1 < (uint32)loaded_plugin_count);
    }
    has_plugin_toast_been_muted = 0;
    return 0;
}

// Copies the finished plugin output block if one is ready.
int64 take_plugin_output(void *pointer_1) {
    int64 result;

    result = 0;
    if (plugin_output_state == 2) {
        memcpy(pointer_1, &plugin_output_block, 0xA034u);
        result = 1;
        plugin_output_state = 0;
    }
    return result;
}

// Stops the plugin thread and clears its state.
void *stop_plugin_thread(void) {
    void *result;

    if (is_plugin_thread_started) {
        is_plugin_thread_stopping = 1;
        pthread_join(plugin_thread, 0);
        memset(&plugin_runtime_table, 0, 0xC6728u);
        return memset(&plugin_thread, 0, 0xA338u);
    }
    return result;
}

// ============================================================================
//  Running Scripts
// ============================================================================

// Stops one script, releases what it holds and logs the reason.
int64 stop_plugin_script(int64 arg_1, uint32 arg_2) {
    int64 value_1, value_2, result;
    char value_3;
    char *text;
    char *text_1;
    char *text_2;
    char s[224];

    if (AT(uint64, arg_1, 408)) {
        value_1 = AT(uint64, arg_1, 25040);
        if (AT(uint32, arg_1, 516))
            sub_92CD00(arg_1);
        else
            run_plugin_stop_callback(arg_1);
        text = (char *)&luau_plugins_data_aa974a;
        if (!AT(uint32, arg_1, 516))
            text = "Luau";
        snprintf(s, 0xB4u, "lua4u [%s] %s stopped: used=%zu peak=%zu after=%zu bytes", arg_1, text, value_1, AT(uint64, arg_1, 25048),
                 AT(uint64, arg_1, 25040));
        plugin_log_function(s);
    }
    if (running_plugin_script == arg_1)
        running_plugin_script = 0;
    value_2 = 0;
    AT(uint32, arg_1, 456) = 0;
    AT(uint16, arg_1, 460) = 0;
    do {
        if (*(uint64 *)((char *)&plugin_runtime_table + value_2 + 803280) == arg_1) {
            text_1 = (char *)&plugin_runtime_table + value_2 + 803096;
            *((uint128 *)text_1 + 10) = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803272) = 0u;
            *((uint128 *)text_1 + 8) = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803240) = 0u;
            *((uint128 *)text_1 + 6) = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803208) = 0u;
            *((uint128 *)text_1 + 4) = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803176) = 0u;
            *((uint128 *)text_1 + 2) = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803144) = 0u;
            *(uint128 *)text_1 = 0u;
            *(uint128 *)((char *)&plugin_runtime_table + value_2 + 803112) = 0u;
            *((uint64 *)text_1 + 24) = 0;
        }
        value_2 += 200;
    } while (value_2 != 9600);
    free_thunk(AT(uint64, arg_1, 25016));
    free_thunk(AT(uint64, arg_1, 25008));
    AT(uint128, arg_1, 25000) = 0u;
    AT(uint128, arg_1, 25016) = 0u;
    AT(uint128, arg_1, 24968) = 0u;
    AT(uint128, arg_1, 24984) = 0u;
    AT(uint128, arg_1, 24936) = 0u;
    AT(uint128, arg_1, 24952) = 0u;
    AT(uint128, arg_1, 24904) = 0u;
    AT(uint128, arg_1, 24920) = 0u;
    AT(uint128, arg_1, 24872) = 0u;
    AT(uint128, arg_1, 24888) = 0u;
    AT(uint32, arg_1, 25056) = 0;
    AT(uint64, arg_1, 25040) = 0;
    if (arg_2 != 3)
        AT(uint64, arg_1, 25048) = 0;
    AT(uint16, arg_1, 25060) = 0;
    AT(uint64, arg_1, 392) = 0;
    AT(uint32, arg_1, 144) = arg_2;
    AT(uint64, arg_1, 520) = 0;
    AT(uint32, arg_1, 512) = 0;
    AT(uint128, arg_1, 308) = 0u;
    AT(uint128, arg_1, 324) = 0u;
    AT(uint128, arg_1, 148) = 0u;
    AT(uint128, arg_1, 164) = 0u;
    AT(uint128, arg_1, 180) = 0u;
    AT(uint128, arg_1, 196) = 0u;
    AT(uint128, arg_1, 212) = 0u;
    AT(uint128, arg_1, 228) = 0u;
    AT(uint128, arg_1, 244) = 0u;
    AT(uint128, arg_1, 260) = 0u;
    AT(uint128, arg_1, 276) = 0u;
    AT(uint128, arg_1, 292) = 0u;
    AT(uint128, arg_1, 328) = 0u;
    AT(uint128, arg_1, 344) = 0u;
    memset((void *)(arg_1 + 528), 0, 0x5F14u);
    result = arg_2;
    AT(uint128, arg_1, 464) = 0u;
    AT(uint128, arg_1, 480) = 0u;
    AT(uint128, arg_1, 480) = 0u;
    AT(uint128, arg_1, 496) = 0u;
    switch (arg_2) {
    case 0u:
        AT(uint8, arg_1, 64) = 0;
        goto LABEL_18;
    case 1u:
    LABEL_18:
        if (plugin_toast_owner == arg_1)
            goto LABEL_19;
        return result;
    case 2u:
        return result;
    case 3u:
        value_3 = AT(uint8, arg_1, 64);
        if (!value_3) {
            value_3 = 79;
            strcpy((char *)(arg_1 + 64), "Out of memory");
        }
        text_2 = (char *)(arg_1 + 65);
        do {
            if ((uint8)value_3 < 0x20u || memchr("~<>&", value_3, 5u))
                *(text_2 - 1) = 32;
            value_3 = *text_2++;
        } while (value_3);
        snprintf(s, 0xB4u, "lua4u [%s] %s", (char *)arg_1, (char *)(arg_1 + 64));
        result = plugin_log_function(s);
        if (plugin_toast_owner == arg_1)
        LABEL_19:
            has_plugin_toast_been_muted = 0;
        return result;
    }
}

extern Vec256 ymmword_52F90B0;
extern Vec256 ymmword_AEA880;

// Reads a plugin's source and manifest, applies permissions and starts it.
void load_plugin_script(char *s, int arg_1) {
    int64 value_2, value_10, malloc_thunk_2, value_12, value_21, value_25, current_loaded_plugin_count, value_33, value_34, value_35,
        value_38, value_40, value_41, value_42;
    int64 value_43, value_44, value_45, value_46, value_47, value_48, value_49, value_50, value_51, value_52, value_53, value_54, value_55,
        value_56;
    int64 value_57, value_61;
    int value_3, value_4, openat_2, value_5, value_7, value_9, value_14, value_15, value_18, value_19, plugin_config_dir,
        check_plugin_file_hash_2, value_20, current_plugin_script_id;
    int value_23, value_24, value_27, value_30, plugin_vm, value_37, value_39, value_58, value_59, value_60, value_63;
    uint64 value_6, value_8, value_11, value_13, value_17, value_26, value_62;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6;
    Vec256 vector_1, vector_2, vector_13, vector_15, vector_16, vector_17, vector_18, vector_19;
    bool value_16, value_31;
    Vec128 vector_3, vector_4, vector_5, vector_6, vector_7, vector_8, vector_9, vector_10, vector_11, vector_12, vector_14;
    uint8 value_22, value_64, value_65, value_66, value_67, value_68, value_69, value_70, value_71, value_72, value_73, value_74, value_75,
        value_76;
    uint8 value_77, value_78, value_79, value_80, value_81, value_82, value_83, value_84, value_85, value_86, value_87, value_88, value_89,
        value_90;
    uint8 value_91, value_92, value_93, value_94, value_95;
    char value_28, value_29, value_32, value_36;
    Vec256 vector_20;
    char *text_1;
    char *text_2;
    char *text_3;
    int *pointer_1;
    char *text_4;
    char *text;
    char *text_5;
    char *malloc_thunk_3;
    char *text_6;
    char *text_7;
    char *text_8;
    char *text_9;
    char *text_10;
    char *text_11;
    char *text_12;
    char *text_13;
    char *text_14;
    char *text_15;
    char *text_16;
    char *text_17;
    char *text_18;
    void *pointer_2;
    char *text_19;
    char *text_20;
    char *text_21;
    char *text_22;
    char *text_23;
    char *text_24;
    void *pointer_3;
    char *text_25;
    char *text_26;
    uint32 *pointer_4;
    uint64 buffer_1[13];
    uint8 dest[64];
    char buffer_2[8];
    uint8 tp[28];
    char *s1;
    char *text_27;
    char *sa;
    void *ptr_;
    char *text_28;

    text_1 = s;
    stop_plugin_script(s, 0);
    *(uint128 *)tp = 0u;
    clock_gettime(4, tp);
    value_2 = plugin_load_serial + 1;
    if (1000000LL * *(uint64 *)tp + *(uint64 *)&tp[8] / 1000LL > (uint64)plugin_load_serial)
        value_2 = 1000000LL * *(uint64 *)tp + *(uint64 *)&tp[8] / 1000LL;
    plugin_load_serial = value_2;
    *((uint64 *)s + 3129) = value_2;
    text_2 = strchr(s, 47);
    sa = s;
    LOW32(value_61) = arg_1;
    if (!text_2) {
        text_3 = 0;
        snprintf((char *)buffer_1, 0x5Du, "/data/leonida/plugins/lua4u/%s", s);
        value_7 = open((char *)buffer_1, 260);
        if (value_7 < 0) {
            value_5 = -*__error();
            value_6 = 0;
            goto LABEL_58;
        }
        openat_2 = value_7;
    LABEL_9:
        text_3 = 0;
        value_5 = -22;
        if (fstat(openat_2, dest) || *(int16 *)&dest[8] > -28673) {
            value_6 = 0;
        } else {
            value_8 = value_38;
            if (value_38 <= 0x100000) {
                malloc_thunk_2 = malloc_thunk(value_38 + 1);
                if (malloc_thunk_2) {
                    text_28 = (char *)value_8;
                    malloc_thunk_3 = (char *)malloc_thunk_2;
                    value_11 = 0;
                    while ((uint64)text_28 > value_11) {
                        text_6 = &malloc_thunk_3[value_11];
                        value_12 = read(openat_2, &malloc_thunk_3[value_11], (uint64)&text_28[-value_11]);
                        value_11 += value_12;
                        if (value_12 <= 0) {
                            *text_6 = 0;
                            value_5 = -5;
                            text_3 = malloc_thunk_3;
                            goto LABEL_56;
                        }
                    }
                    value_17 = value_11;
                    malloc_thunk_3[value_11] = 0;
                    text_3 = malloc_thunk_3;
                    if (!memchr(malloc_thunk_3, 0, value_17) && *malloc_thunk_3 != 27)
                        value_5 = 0;
                LABEL_56:
                    value_6 = (uint64)text_28;
                    goto LABEL_57;
                }
                value_5 = -12;
            } else {
                value_5 = -27;
            }
            text_3 = 0;
            value_6 = 0;
        }
    LABEL_57:
        close(openat_2);
    LABEL_58:
        text_1 = sa;
        if (value_5)
            goto LABEL_59;
        goto LABEL_15;
    }
    snprintf((char *)buffer_1, 0x5Du, "/data/leonida/plugins/lua4u/%.*s", (uint32)text_2 - (uint32)s, s);
    value_3 = open((char *)buffer_1, 131328);
    if (value_3 >= 0) {
        value_4 = value_3;
        openat_2 = openat(value_3, "init.luau", 260);
        value_5 = -*__error();
        close(value_4);
        if (openat_2 < 0) {
            value_6 = 0;
            text_3 = 0;
            goto LABEL_58;
        }
        goto LABEL_9;
    }
    pointer_1 = __error();
    value_5 = -*pointer_1;
    value_6 = 0;
    text_3 = 0;
    if (*pointer_1) {
    LABEL_59:
        text_15 = strerror(-value_5);
        snprintf(text_1 + 64, 0x50u, "Cannot read source: %s", text_15);
        free_thunk(text_3);
    LABEL_60:
        value_10 = (int64)text_1;
        goto LABEL_61;
    }
LABEL_15:
    clock_gettime(4, dest);
    *((uint64 *)text_1 + 52) = 1000LL * *(uint64 *)dest + *(uint64 *)&dest[8] / 1000000LL;
    *((uint64 *)text_1 + 53) = 0;
    if (value_6 < 3 || *(uint16 *)text_3 ^ 0xBBEF | (uint8)text_3[2] ^ 0xBF) {
        text_4 = text_3;
    } else {
        text_4 = text_3 + 3;
        value_6 -= 3LL;
    }
    value_9 = 2;
    if (strncmp(text_4, "-- LeonidaSDK Story v1\n", 0x17u) && strncmp(text_4, "-- LeonidaSDK Canvas v2\n", 0x18u))
        value_9 = strncmp(text_4, "-- LeonidaSDK HUD v1\n", 0x15u) == 0;
    text = "Permission check failed";
    if (LOW32(ymmword_52F90B0.m256_f32[0]) != 1161909580)
        goto LABEL_23;
    value_63 = value_9;
    *(uint64 *)dest = 0;
    value_39 = 0;
    *(Vec256 *)&dest[8] = block_ae98e0;
    sha256_update(dest, "abc", 3);
    ((int64 (*)())sha256_final)(dest, buffer_1, -1.56712498683446e-22);
    wide_1 = *(uint128 *)buffer_1;
    wide_2 = *(uint128 *)&buffer_1[2];
    *(uint128 *)vector_1.m256i_i8 = JOIN128(*((uint64 *)&wide_1 + 1), buffer_1[0]) ^ *(uint128 *)ymmword_AEA880.m256_f32;
    *(uint128 *)&vector_1.m256i_u64[2] = JOIN128(*((uint64 *)&wide_2 + 1), buffer_1[2]) ^ *(uint128 *)&ymmword_AEA880.m256_f32[4];
    if (!v256_ptestz(vector_1, vector_1))
        goto LABEL_23;
    if (!value_63) {
        if (!strncmp(text_4, "-- LeonidaSDK ", 0xEu)) {
            text = "Unknown SDK format";
            goto LABEL_23;
        }
        value_15 = 0x100000;
        s1 = text_4;
        goto LABEL_65;
    }
    s1 = text_4;
    if (value_63 != 2) {
        value_15 = 32;
    LABEL_65:
        LOW32(text_27) = 0;
        goto LABEL_66;
    }
    text_7 = strstr(text_4, "\nlocal config={[\"registry\"]=");
    text = "Invalid SDK permissions";
    if (!text_7)
        goto LABEL_23;
    text_8 = text_7 + 1;
    text_9 = text_7;
    if (strstr(text_7 + 1, "\nlocal config={[\"registry\"]="))
        goto LABEL_23;
    text_10 = strchr(text_8, 10);
    if (!text_10)
        text_10 = (char *)&text_9[strlen(text_9)];
    text_11 = strstr(text_9, ",[\"grants\"]=");
    if (!text_11)
        goto LABEL_23;
    text_28 = text_10;
    ptr_ = text_11;
    text_12 = strstr(text_11, ",[\"manifest\"]={");
    if (!text_12)
        goto LABEL_23;
    value_13 = (uint64)text_12;
    text_13 = strstr(text_12, "[\"permissions\"]=");
    if (text_13 == 0 || text_13 >= text_28)
        goto LABEL_23;
    text_27 = text_13;
    if (!is_flat_json_object((uint8 *)ptr_ + 12, value_13, &value_59))
        goto LABEL_23;
    if (!is_flat_json_object(text_27 + 16, text_28, (int *)dest))
        goto LABEL_23;
    value_14 = *(uint32 *)dest;
    if (*(uint32 *)dest != value_59 || (value_59 & 0x10040) == 0x10000 || (dest[0] & 0x20) == 0 && (*(uint32 *)dest & 0xC0000) != 0)
        goto LABEL_23;
    text_14 = strstr(text_9, "[\"World.advance\"]=");
    value_15 = value_14 | 0x20000;
    if (text_14 >= ptr_)
        value_15 = value_14;
    value_16 = text_14 == 0;
    LOW8(text_14) = 1;
    if (value_16)
        value_15 = value_14;
    LOW32(text_27) = (uint32)text_14;
    if ((value_14 & 0x10) == 0)
        value_15 = value_14;
LABEL_66:
    *(uint64 *)&wide_3 = 0xBB67AE856A09E667LL;
    buffer_1[0] = 0;
    value_37 = 0;
    ptr_ = text_3;
    value_60 = value_15;
    text_16 = &s1[value_6 - (uint64)text_3];
    value_18 = value_15 | 0x200000;
    value_58 = value_15 | 0x200000;
    *(Vec256 *)&buffer_1[1] = block_ae98e0;
    sha256_update(buffer_1, "Lua4u v14", 10);
    text_17 = sa;
    value_62 = strlen(sa);
    sha256_update(buffer_1, sa, value_62 + 1);
    sha256_update(buffer_1, &value_58, 4);
    sha256_update(buffer_1, ptr_, text_16);
    ((int64 (*)())sha256_final)(buffer_1, &vector_20, -1.56712498683446e-22);
    if ((uint32)value_61) {
        wide_4 = AT(uint128, text_17, 360);
        wide_5 = AT(uint128, text_17, 376);
        *(uint128 *)vector_2.m256i_i8 = JOIN128(*((uint64 *)&wide_4 + 1), *((uint64 *)text_17 + 45)) ^ *(uint128 *)vector_20.m256_f32;
        *(uint128 *)&vector_2.m256i_u64[2] =
            JOIN128(*((uint64 *)&wide_5 + 1), *((uint64 *)text_17 + 47)) ^ *(uint128 *)&vector_20.m256_f32[4];
        if (!v256_ptestz(vector_2, vector_2)) {
            text_3 = (char *)ptr_;
            text = "Script changed. Start again";
        LABEL_23:
            free_thunk(text_3);
            text_5 = sa;
            snprintf(sa + 64, 0x50u, "%s", text);
            value_10 = (int64)text_5;
        LABEL_61:
            stop_plugin_script(value_10, 3u);
            return;
        }
        *(uint64 *)dest = 0;
        value_39 = 0;
        text_28 = (char *)value_6;
        *(Vec256 *)&dest[8] = block_ae98e0;
        sha256_update(dest, text_17, value_62);
        ((int64 (*)())sha256_final)(dest, &value_64, -1.56712498683446e-22);
        value_61 = value_81;
        value_40 = value_83;
        value_41 = value_84;
        value_42 = value_85;
        value_43 = value_86;
        value_44 = value_87;
        value_45 = value_88;
        value_46 = value_89;
        value_47 = value_90;
        value_62 = value_82;
        vector_3 = v_pinsrb(
            v_pinsrb(
                v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)a0123456789abcd[value_80 >> 4],
                                                                                        (Vec128)(uint8)a0123456789abcd[value_81 >> 4], 1),
                                                                               (Vec128)(uint8)a0123456789abcd[value_82 >> 4], 2),
                                                                      (Vec128)(uint8)a0123456789abcd[value_83 >> 4], 3),
                                                             (Vec128)(uint8)a0123456789abcd[value_84 >> 4], 4),
                                                    (Vec128)(uint8)a0123456789abcd[value_85 >> 4], 5),
                                           (Vec128)(uint8)a0123456789abcd[value_86 >> 4], 6),
                                  (Vec128)(uint8)a0123456789abcd[value_87 >> 4], 7),
                         (Vec128)(uint8)a0123456789abcd[value_88 >> 4], 8),
                (Vec128)(uint8)a0123456789abcd[value_89 >> 4], 9),
            (Vec128)(uint8)a0123456789abcd[value_90 >> 4], 10);
        value_48 = value_91;
        vector_4 = v_pinsrb(vector_3, (Vec128)(uint8)a0123456789abcd[value_91 >> 4], 11);
        value_49 = value_92;
        vector_5 = v_pinsrb(vector_4, (Vec128)(uint8)a0123456789abcd[value_92 >> 4], 12);
        value_50 = value_93;
        vector_6 = v_pinsrb(vector_5, (Vec128)(uint8)a0123456789abcd[value_93 >> 4], 13);
        value_51 = value_94;
        vector_7 = v_pinsrb(vector_6, (Vec128)(uint8)a0123456789abcd[value_94 >> 4], 14);
        value_52 = value_95;
        vector_8 = v_pinsrb(vector_7, (Vec128)(uint8)a0123456789abcd[value_95 >> 4], 15);
        value_53 = value_64;
        vector_9 = (Vec128)(uint8)a0123456789abcd[value_64 >> 4];
        value_54 = value_65;
        vector_10 = v_pinsrb(vector_9, (Vec128)(uint8)a0123456789abcd[value_65 >> 4], 1);
        value_55 = value_66;
        vector_11 = v_pinsrb(vector_10, (Vec128)(uint8)a0123456789abcd[value_66 >> 4], 2);
        value_56 = value_67;
        vector_12 = v_pinsrb(vector_11, (Vec128)(uint8)a0123456789abcd[value_67 >> 4], 3);
        value_57 = value_68;
        *(Vec128 *)vector_13.m256i_i8 = v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb(vector_12,
                                                                                      (Vec128)(uint8)a0123456789abcd[value_68 >> 4], 4),
                                                                             (Vec128)(uint8)a0123456789abcd[value_69 >> 4], 5),
                                                                    (Vec128)(uint8)a0123456789abcd[value_70 >> 4], 6),
                                                           (Vec128)(uint8)a0123456789abcd[value_71 >> 4], 7),
                                                  (Vec128)(uint8)a0123456789abcd[value_72 >> 4], 8),
                                         (Vec128)(uint8)a0123456789abcd[value_73 >> 4], 9),
                                (Vec128)(uint8)a0123456789abcd[value_74 >> 4], 10),
                            (Vec128)(uint8)a0123456789abcd[value_75 >> 4], 11),
                        (Vec128)(uint8)a0123456789abcd[value_76 >> 4], 12),
                    (Vec128)(uint8)a0123456789abcd[value_77 >> 4], 13),
                (Vec128)(uint8)a0123456789abcd[value_78 >> 4], 14),
            (Vec128)(uint8)a0123456789abcd[value_79 >> 4], 15);
        *(Vec128 *)&vector_13.m256i_u64[2] = vector_8;
        vector_14 = v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)a0123456789abcd[value_64 & 0xF],
                                                                                        (Vec128)(uint8)a0123456789abcd[value_65 & 0xF], 1),
                                                                               (Vec128)(uint8)a0123456789abcd[value_66 & 0xF], 2),
                                                                      (Vec128)(uint8)a0123456789abcd[value_67 & 0xF], 3),
                                                             (Vec128)(uint8)a0123456789abcd[value_68 & 0xF], 4),
                                                    (Vec128)(uint8)a0123456789abcd[value_69 & 0xF], 5),
                                                (Vec128)(uint8)a0123456789abcd[value_70 & 0xF], 6),
                                            (Vec128)(uint8)a0123456789abcd[value_71 & 0xF], 7),
                                        (Vec128)(uint8)a0123456789abcd[value_72 & 0xF], 8),
                                    (Vec128)(uint8)a0123456789abcd[value_73 & 0xF], 9),
                                (Vec128)(uint8)a0123456789abcd[value_74 & 0xF], 10),
                            (Vec128)(uint8)a0123456789abcd[value_75 & 0xF], 11),
                        (Vec128)(uint8)a0123456789abcd[value_76 & 0xF], 12),
                    (Vec128)(uint8)a0123456789abcd[value_77 & 0xF], 13),
                (Vec128)(uint8)a0123456789abcd[value_78 & 0xF], 14),
            (Vec128)(uint8)a0123456789abcd[value_79 & 0xF], 15);
        *(Vec128 *)vector_15.m256i_i8 = vector_14;
        *(Vec128 *)&vector_15.m256i_u64[2] = v_pinsrb(
            v_pinsrb(
                v_pinsrb(
                    v_pinsrb(
                        v_pinsrb(
                            v_pinsrb(
                                v_pinsrb(
                                    v_pinsrb(
                                        v_pinsrb(
                                            v_pinsrb(
                                                v_pinsrb(
                                                    v_pinsrb(v_pinsrb(v_pinsrb(v_pinsrb((Vec128)(uint8)a0123456789abcd[value_80 & 0xF],
                                                                                        (Vec128)(uint8)a0123456789abcd[value_81 & 0xF], 1),
                                                                               (Vec128)(uint8)a0123456789abcd[value_82 & 0xF], 2),
                                                                      (Vec128)(uint8)a0123456789abcd[value_83 & 0xF], 3),
                                                             (Vec128)(uint8)a0123456789abcd[value_84 & 0xF], 4),
                                                    (Vec128)(uint8)a0123456789abcd[value_85 & 0xF], 5),
                                                (Vec128)(uint8)a0123456789abcd[value_86 & 0xF], 6),
                                            (Vec128)(uint8)a0123456789abcd[value_87 & 0xF], 7),
                                        (Vec128)(uint8)a0123456789abcd[value_88 & 0xF], 8),
                                    (Vec128)(uint8)a0123456789abcd[value_89 & 0xF], 9),
                                (Vec128)(uint8)a0123456789abcd[value_90 & 0xF], 10),
                            (Vec128)(uint8)a0123456789abcd[value_91 & 0xF], 11),
                        (Vec128)(uint8)a0123456789abcd[value_92 & 0xF], 12),
                    (Vec128)(uint8)a0123456789abcd[value_93 & 0xF], 13),
                (Vec128)(uint8)a0123456789abcd[value_94 & 0xF], 14),
            (Vec128)(uint8)a0123456789abcd[value_95 & 0xF], 15);
        vector_16 = v256_punpckhbw(vector_13, vector_15);
        vector_17 = v256_punpcklbw(vector_13, vector_15);
        vector_18 = v256_perm2i128(vector_17, vector_16, 32);
        vector_19 = v256_perm2i128(vector_17, vector_16, 49);
        wide_3 = *(uint128 *)vector_19.m256i_i8;
        *(Vec256 *)&dest[32] = vector_19;
        *(Vec256 *)dest = vector_18;
        strcpy(buffer_2, ".allow");
        if ((uint32)((int64 (*)())write_plugin_file_atomically)(dest, 0, &vector_20, 32, *(double *)vector_19.m256i_i64,
                                                                *(double *)vector_18.m256i_i64, *(double *)vector_16.m256i_i64,
                                                                *(double *)vector_14.m128i_i64)) {
            text_3 = (char *)ptr_;
            text = "Cannot save permissions";
            goto LABEL_23;
        }
        text_19 = sa;
        pointer_2 = ptr_;
        value_6 = (uint64)text_28;
        text_20 = s1;
        value_22 = (uint8)text_27;
        value_20 = 1;
        value_21 = 400;
    } else {
        value_19 = value_18;
        plugin_config_dir = open_plugin_config_dir();
        check_plugin_file_hash_2 = check_plugin_file_hash((uint32)plugin_config_dir, text_17, &vector_20);
        if (plugin_config_dir >= 0)
            close(plugin_config_dir);
        text_18 = s1;
        if (check_plugin_file_hash_2) {
            pointer_2 = ptr_;
            text_19 = sa;
            value_20 = 1;
            value_21 = 400;
        } else {
            wide_6 = *(uint128 *)&vector_20.m256_f32[4];
            *(uint64 *)&wide_3 = *(uint64 *)vector_20.m256_f32;
            text_19 = sa;
            pointer_2 = ptr_;
            value_21 = 144;
            plugin_script_id += (plugin_script_id == -1) + 1;
            current_plugin_script_id = plugin_script_id;
            AT(uint128, sa, 360) = *(uint128 *)vector_20.m256_f32;
            AT(uint128, text_19, 376) = wide_6;
            *((uint32 *)text_19 + 98) = current_plugin_script_id;
            *((uint32 *)text_19 + 99) = value_19;
            value_20 = 4;
        }
        value_22 = (uint8)text_27;
        text_20 = text_18;
    }
    *(uint32 *)&text_19[value_21] = value_20;
    value_23 = *((uint32 *)text_19 + 36);
    if ((value_23 == 4) | value_22 ^ 1) {
        if (value_23 == 4) {
            free_thunk(pointer_2);
            return;
        }
    } else {
        *((uint32 *)text_19 + 6215) = value_60 & 0x3FFFF;
    }
    value_24 = value_63;
    *((uint32 *)text_19 + 131) = value_63;
    if (value_24 == 2) {
        value_25 = (int64)text_19;
        if ((text_19[24861] & 0xC) == 0) {
        LABEL_115:
            value_36 = 0;
            AT(uint32, value_25, 520) = 1;
            goto LABEL_117;
        }
        if (strncmp(text_20, "-- LeonidaSDK Canvas v2\n-- Settings v1 ", 0x27u)) {
            text_21 = "Missing settings identity";
        LABEL_105:
            free_thunk(pointer_2);
            strcpy((char *)(value_25 + 64), text_21);
            value_10 = value_25;
            goto LABEL_61;
        }
        text_22 = text_20 + 39;
        text_23 = strchr(text_20 + 39, 10);
        if (!text_23)
            goto LABEL_104;
        s1 = text_20;
        value_26 = text_23 - text_22;
        if (text_23 == text_22 || text_23 <= text_22 || value_26 >= 0x81)
            goto LABEL_104;
        value_27 = 0;
        text_24 = text_22;
        value_28 = 0;
        do {
            value_32 = *text_24;
            if ((((uint8)(*text_24 - 97) >= 0x1Au) & (uint8)~value_28) != 0)
                goto LABEL_104;
            if (value_32 == 46) {
                value_29 = *(text_24 - 1);
                value_30 = 0;
                value_16 = value_29 == 45;
                value_31 = value_29 != 45;
                if (value_16)
                    goto LABEL_104;
                LOW8(value_30) = value_31;
                value_27 += value_30;
            } else if ((uint8)(*text_24 - 97) >= 0x1Au && (uint8)(value_32 - 48) >= 0xAu && value_32 != 45) {
                goto LABEL_104;
            }
            value_28 = value_32 != 46;
            ++text_24;
        } while (text_24 != text_23);
        if (value_32 == 46 || (text_28 = (char *)value_6, value_27 < 2)) {
        LABEL_104:
            text_21 = "Invalid settings identity";
            goto LABEL_105;
        }
        pointer_3 = text_22;
        text_21 = "Invalid settings identity";
        if (*(text_23 - 1) == 45)
            goto LABEL_105;
        memcpy(dest, pointer_3, value_26);
        current_loaded_plugin_count = (uint32)loaded_plugin_count;
        dest[value_26] = 0;
        if (current_loaded_plugin_count) {
            value_33 = 0;
            text_21 = "Settings identity already active";
            while (1) {
                value_34 = *((uint64 *)&plugin_runtime_table + value_33 + 100256);
                if (value_34 != value_25 && !strcmp((char *)(value_34 + 24872), dest))
                    break;
                if (current_loaded_plugin_count == ++value_33)
                    goto LABEL_110;
            }
            value_35 = value_25;
            goto LABEL_112;
        }
    LABEL_110:
        value_35 = value_25;
        if ((uint32)open_plugin_store((void *)(value_25 + 24872), dest)) {
            text_21 = "Settings IO error";
        LABEL_112:
            value_25 = value_35;
            pointer_2 = ptr_;
            goto LABEL_105;
        }
        value_24 = AT(uint32, value_25, 524);
        value_6 = (uint64)text_28;
        text_20 = s1;
        text_19 = (char *)value_25;
    }
    value_25 = (int64)text_19;
    if (value_24)
        goto LABEL_115;
    value_36 = 1;
LABEL_117:
    text_25 = strrchr((char *)value_25, 46);
    if (!strcasecmp(text_25, ".lua")) {
        if (value_36) {
            text_26 = strstr(text_20, "vise.");
            AT(uint32, value_25, 516) = text_26 == 0;
            if (text_26)
                goto LABEL_119;
            pointer_4 = (uint32 *)(value_25 + 516);
        } else {
            pointer_4 = (uint32 *)(value_25 + 516);
            AT(uint32, value_25, 516) = 1;
        }
        plugin_vm = sub_92C300(value_25, text_20, value_6, *(double *)&wide_3);
        if (plugin_vm != 1 || AT(uint32, value_25, 524)) {
            if (*pointer_4)
                goto LABEL_120;
            goto LABEL_119;
        }
        sub_92CD00(value_25);
        AT(uint8, value_25, 64) = 0;
    }
    AT(uint32, value_25, 516) = 0;
LABEL_119:
    plugin_vm = create_plugin_vm(value_25, text_20, value_6);
LABEL_120:
    free_thunk(ptr_);
    text_1 = (char *)value_25;
    if (plugin_vm)
        goto LABEL_60;
    AT(uint32, value_25, 144) = 1;
}

// Creates a Luau state for a script, compiles it and prepares its first run.
int64 create_plugin_vm(int64 arg_1, int64 arg_2, int64 arg_3) {
    uint32 value_1;
    int64 value_2, value_3, value_4, value_6;
    int value_5;
    int64 *pointer_1;
    int64 *pointer_2;
    char *text;

    pointer_1 = (int64 *)calloc(1u, 0x148u);
    value_1 = -1;
    AT(uint64, arg_1, 408) = pointer_1;
    if (pointer_1) {
        pointer_2 = pointer_1;
        pointer_1[1] = arg_1;
        value_2 = sub_8A6C20(limited_luau_allocator, pointer_1);
        *pointer_2 = value_2;
        if (value_2) {
            *(uint64 *)sub_896F90(value_2) = pointer_2;
            if (AT(uint32, arg_1, 524) || (value_3 = sub_8C58E0(pointer_2 + 38), (pointer_2[37] = value_3) != 0)) {
                value_4 = sub_8C58B0(arg_2, arg_3, pointer_2 + 35);
                pointer_2[36] = value_4;
                if (value_4) {
                    value_5 = sub_895FE0(*pointer_2, setup_plugin_environment, 0);
                    free_thunk(pointer_2[36]);
                    pointer_2[36] = 0;
                    if (value_5) {
                        value_6 = *pointer_2;
                        value_1 = -1;
                        if ((uint32)sub_893B40(value_6, 0xFFFFFFFFLL) == 5)
                            text = (char *)sub_894030(value_6, 0xFFFFFFFFLL, 0);
                        else
                            text = "script error";
                        snprintf((char *)(arg_1 + 64), 0x50u, "%s", text);
                    } else {
                        if (AT(uint32, arg_1, 524)) {
                            library_896450(*pointer_2, 7, 150);
                            library_896450(*pointer_2, 8, 250);
                        }
                        value_1 = 0;
                        *(uint64 *)(sub_896F90(*pointer_2) + 8) = check_script_time_limit;
                        pointer_2[33] = AT(uint64, arg_1, 416);
                    }
                }
            }
        }
    }
    return value_1;
}

// Resumes a script's tick handlers that are due, within a time budget.
int64 run_plugin_tick(int64 arg_1) {
    int64 value_1, value_2, value_5, result, value_6, value_7, value_8, value_10, value_11, value_13, tp, tp_8, value_15;
    uint64 value_3;
    int value_4, value_9, value_12, value_14;
    Vec128 vector_1, vector_2;
    double amount_1;
    uint64 *pointer_1;
    char *text;

    value_1 = AT(uint64, arg_1, 416);
    value_2 = AT(uint64, arg_1, 408);
    value_15 = arg_1;
    value_3 = value_1 - AT(uint64, value_2, 264);
    AT(uint64, value_2, 264) = value_1;
    AT(uint64, value_2, 248) = get_monotonic_ms();
    value_4 = clock_gettime(14, &tp);
    value_5 = -1;
    if (!value_4)
        value_5 = tp_8 + 1000000000 * tp;
    AT(uint64, value_2, 256) = value_5;
    result = 0;
    value_6 = AT(uint32, value_2, 232);
    if (AT(uint32, value_2, 232)) {
        value_7 = AT(uint64, value_2, 16);
        if (value_7) {
            if (AT(uint64, value_15, 416) >= AT(uint64, value_2, 32)) {
                value_8 = AT(uint64, value_2, 16);
                AT(uint32, value_2, 236) = 0;
                value_9 = sub_899B90(value_8, 0, 0);
                if (value_9 != 1) {
                    if (value_9) {
                    LABEL_25:
                        if ((uint32)sub_893B40(value_7, 0xFFFFFFFFLL) == 5)
                            text = (char *)sub_894030(value_7, 0xFFFFFFFFLL, 0);
                        else
                            text = "script error";
                        snprintf((char *)(value_15 + 64), 0x50u, "%s", text);
                        return 0xFFFFFFFFLL;
                    }
                    library_8936a0(value_7, 0);
                    AT(uint64, value_2, 16) = 0;
                }
            }
        }
        if ((uint32)value_6 != 1) {
            vector_1 = (Vec128)v_punpckldq((Vec128)value_3, (Vec128)(*(int128 *)0xAB6350LL));
            pointer_1 = (uint64 *)(value_2 + 56);
            value_10 = 1;
            vector_2 = v_subpd(vector_1, (Vec128)block_ab58e0);
            amount_1 = (v_shufpd(vector_2, vector_2, 1).m128d_f64[0] + vector_2.m128d_f64[0]) / 1000.0;
            do {
                value_7 = *(pointer_1 - 2);
                if (value_7 && AT(uint64, value_15, 416) >= *pointer_1) {
                    value_11 = *(pointer_1 - 2);
                    AT(uint32, value_2, 236) = value_10;
                    value_12 = ((long (*)())sub_896280)(value_11);
                    value_13 = 0;
                    if (!value_12) {
                        sub_895300(value_7, 4294957296LL, *((uint32 *)pointer_1 - 2));
                        library_8944d0(value_7, amount_1);
                        value_13 = 1;
                    }
                    value_14 = sub_899B90(value_7, 0, value_13);
                    if (value_14) {
                        if (value_14 != 1) {
                            if (value_14 != 2 || (uint32)sub_893B40(value_7, 0xFFFFFFFFLL) != 2 ||
                                (uint8 *)sub_894260(value_7, 0xFFFFFFFFLL) != &data_5305d18)
                                goto LABEL_25;
                            sub_8A6B60(value_7);
                        }
                    } else {
                        library_8936a0(value_7, 0);
                    }
                }
                ++value_10;
                pointer_1 += 3;
            } while (value_6 != value_10);
        }
        result = 0;
        if (AT(uint32, value_2, 232) == 1)
            return AT(uint64, value_2, 16) == 0;
    }
    return result;
}

// Runs a script's stop callback and releases its callback state.
void run_plugin_stop_callback(int64 arg_1) {
    int value_1;
    int64 value_2;
    uint64 *pointer_1;
    uint64 tp[4];

    pointer_1 = *(uint64 **)(arg_1 + 408);
    if (pointer_1) {
        if (*pointer_1) {
            if (*((uint32 *)pointer_1 + 79) && AT(uint32, arg_1, 144) == 1 &&
                (!AT(uint32, arg_1, 524) || pointer_1[2] && (uint32)sub_896280() == 1)) {
                pointer_1[31] = get_monotonic_ms();
                value_1 = clock_gettime(14, tp);
                value_2 = -1;
                if (!value_1)
                    value_2 = tp[1] + 1000000000LL * tp[0];
                pointer_1[32] = value_2;
                sub_895300(*pointer_1, 4294957296LL, *((uint32 *)pointer_1 + 79));
                if ((uint32)sub_895E30(*pointer_1, 0, 0, 0))
                    log_plugin_message((void *)arg_1, "error in stop callback");
            }
            sub_8A6F80(*pointer_1);
        }
        free_thunk((void *)pointer_1[37]);
    }
    free_thunk(pointer_1);
    AT(uint64, arg_1, 408) = 0;
}

// Returns the plugin record of the running Luau state.
int64 get_current_plugin_vm(void) {
    return *(uint64 *)((long (*)())sub_896F90)();
}

// ============================================================================
//  Script Limits
// ============================================================================

// Allocator that counts a script's memory and refuses above 16 MB.
void *limited_luau_allocator(void *pointer_1, int64 arg_1, int64 arg_2, int64 arg_3) {
    uint64 value_1, value_3;
    int64 value_2, value_4;
    void *result;

    if (!arg_1)
        arg_2 = 0;
    value_1 = *((uint64 *)pointer_1 + 34) - arg_2;
    if (!arg_3) {
        free_thunk(arg_1);
        *((uint64 *)pointer_1 + 34) = value_1;
        value_4 = *((uint64 *)pointer_1 + 1);
        AT(uint64, value_4, 25040) = value_1;
        if (AT(uint64, value_4, 25048) < value_1)
            AT(uint64, value_4, 25048) = value_1;
        return 0;
    }
    if (arg_3 > 0x1000000 - value_1)
        return 0;
    result = realloc_thunk((void *)arg_1, arg_3);
    if (!result)
        return 0;
    value_2 = *((uint64 *)pointer_1 + 1);
    value_3 = arg_3 + value_1;
    *((uint64 *)pointer_1 + 34) = value_3;
    AT(uint64, value_2, 25040) = value_3;
    if (AT(uint64, value_2, 25048) < value_3)
        AT(uint64, value_2, 25048) = value_3;
    return result;
}

// Interrupt that aborts a script that ran too long.
uint64 check_script_time_limit(int64 arg_1, int arg_2) {
    uint64 result, value_2;
    int64 value_1;
    bool value_3;
    char *text;
    uint64 tp[5];

    result = sub_896F90(arg_1);
    if (arg_2 < 0) {
        value_1 = *(uint64 *)result;
        result = (uint32)(*(uint32 *)(*(uint64 *)result + 240LL) + 1);
        AT(uint32, value_1, 240) = result;
        if ((result & 0x7F) == 0) {
            result = get_monotonic_ms() - AT(uint64, value_1, 248);
            if (result >= 8) {
                if (result > 0x1F) {
                    text = "wall";
                } else {
                    text = "clock fallback";
                    if (AT(uint64, value_1, 256) != -1 && !clock_gettime(14, tp)) {
                        value_2 = tp[1] + 1000000000LL * tp[0];
                        if (value_2 != -1) {
                            value_3 = value_2 < AT(uint64, value_1, 256);
                            result = value_2 - AT(uint64, value_1, 256);
                            if (!value_3) {
                                if (result < 0x7A1200)
                                    return result;
                                text = "cpu";
                            }
                        }
                    }
                }
                ((long (*)())sub_897110)(arg_1, "time limit exceeded (%s)", text);
            }
        }
    }
    return result;
}

// ============================================================================
//  Saved Values
// ============================================================================

// Opens or creates the config/lua4u folder under /data/leonida.
int64 open_plugin_config_dir(void) {
    int value_1, openat_3, sys_mkdirat_2, sys_mkdirat_3;
    uint32 openat_2;

    value_1 = open("/data/leonida", 131328);
    openat_2 = value_1;
    if (value_1 < 0)
        return openat_2;
    openat_3 = openat((uint32)value_1, "config", 131328);
    if (openat_3 < 0 && *__error() == 2) {
        sys_mkdirat_2 = sys_mkdirat();
        if (sys_mkdirat_2 <= 0) {
            if (!sys_mkdirat_2) {
            LABEL_8:
                openat_3 = openat(openat_2, "config", 131328);
                goto LABEL_9;
            }
        } else {
            *__error() = sys_mkdirat_2;
        }
        if (*__error() == 17)
            goto LABEL_8;
    }
LABEL_9:
    close(openat_2);
    if (openat_3 >= 0) {
        openat_2 = openat((uint32)openat_3, "lua4u", 131328);
        if ((openat_2 & 0x80000000) == 0 || *__error() != 2)
            goto LABEL_18;
        sys_mkdirat_3 = sys_mkdirat();
        if (sys_mkdirat_3 <= 0) {
            if (!sys_mkdirat_3)
                goto LABEL_17;
        } else {
            *__error() = sys_mkdirat_3;
        }
        if (*__error() != 17) {
        LABEL_18:
            close(openat_3);
            return openat_2;
        }
    LABEL_17:
        openat_2 = openat((uint32)openat_3, "lua4u", 131328);
        goto LABEL_18;
    }
    return (uint32)openat_3;
}

// Frees and clears a plugin's saved data structure.
void free_plugin_store(int64 arg_1) {
    free_thunk(*(void **)(arg_1 + 144));
    free_thunk(*(void **)(arg_1 + 136));
    AT(uint128, arg_1, 128) = 0u;
    AT(uint128, arg_1, 144) = 0u;
    AT(uint128, arg_1, 96) = 0u;
    AT(uint128, arg_1, 112) = 0u;
    AT(uint128, arg_1, 64) = 0u;
    AT(uint128, arg_1, 80) = 0u;
    AT(uint128, arg_1, 32) = 0u;
    AT(uint128, arg_1, 48) = 0u;
    *(uint128 *)arg_1 = 0u;
    AT(uint128, arg_1, 16) = 0u;
}

// Writes a temporary file, syncs it and renames it over the target.
int64 write_plugin_file_atomically(char *text_1, void *pointer_1, int64 arg_1, uint64 arg_2) {
    int value_1, openat_2, openat_3, fd;
    bool value_2;
    uint32 value_3;
    int64 value_4, value_6, value_7;
    uint64 value_5;
    int *pointer_2;
    char s[168];
    void *s2;
    char *file;

    file = text_1;
    fd = open_plugin_config_dir();
    if (fd < 0) {
        return (uint32)-1;
    } else {
        value_7 = arg_1;
        s2 = pointer_1;
        value_1 = 15;
        while (1) {
            snprintf(s, 0xA0u, ".%s.%u.tmp", file, ++luau_plugins_int_5305d14);
            openat_2 = openat((uint32)fd, s, 2817, 384);
            if (openat_2 >= 0)
                break;
            pointer_2 = __error();
            value_2 = value_1-- == 0;
            value_3 = -1;
            if (*pointer_2 != 17 || value_2)
                goto LABEL_17;
        }
        value_4 = value_7;
        openat_3 = openat_2;
        value_5 = 0;
        do {
            while (1) {
                value_6 = write(openat_3, (void *)(value_4 + value_5), arg_2 - value_5);
                if (value_6 >= 0)
                    break;
                if (*__error() != 4)
                    goto LABEL_15;
                if (value_5 >= arg_2)
                    goto LABEL_14;
            }
            if (!value_6)
                goto LABEL_15;
            value_5 += value_6;
        } while (value_5 < arg_2);
    LABEL_14:
        if (fsync(openat_3)) {
        LABEL_15:
            close(openat_3);
        LABEL_16:
            sys_unlinkat();
            value_3 = -1;
            goto LABEL_17;
        }
        if (close(openat_3) || s2 && (uint32)((int64 (*)())verify_plugin_store_file)(fd, file, s2) ||
            (uint32)sys_renameat((uint32)fd, s, (uint32)fd, file)) {
            goto LABEL_16;
        }
        fsync(fd);
        value_3 = 0;
    LABEL_17:
        close(fd);
    }
    return value_3;
}

// Checks a saved file's kind, size and content before it is replaced or used.
int64 verify_plugin_store_file(int64 fd, char *file, uint64 *s2, int arg_1) {
    int sys_fstatat_2, openat_2, openat_3, plugin_store, value_10;
    int64 value_1, value_3;
    uint32 value_2;
    uint64 value_4, value_5, value_6, value_7, value_12;
    int64 value_8, value_9;
    bool value_11;
    void *malloc_thunk_2;
    uint8 *pointer_1;
    uint8 s1[4096];
    uint64 buf[24];
    uint64 size[6];

    sys_fstatat_2 = sys_fstatat(fd, file, (int64)&buf[15], 512);
    if (sys_fstatat_2 > 0) {
        *__error() = sys_fstatat_2;
        goto LABEL_4;
    }
    if (sys_fstatat_2) {
    LABEL_4:
        value_2 = -1;
        if (*__error() == 2)
            return (uint32) - (s2[18] != 0);
        return value_2;
    }
    value_2 = -1;
    LOW8(value_1) = LOW_INT16(buf[16]) >= 0x9000 || WORD1(buf[16]) != 1;
    if (!((uint8)value_1 | (value_12 - 2172078 < 0xFFFFFFFFFFDEDB7FLL)) &&
        (!arg_1 || (value_3 = s2[18]) != 0 && value_12 == AT(uint32, value_3, 4))) {
        size[0] = value_12;
        openat_2 = openat((uint32)fd, file, 260, value_1);
        if (openat_2 >= 0) {
            openat_3 = openat_2;
            plugin_store = -1;
            if (!fstat(openat_2, buf) && LOW_INT16(buf[1]) <= -28673 && WORD1(buf[1]) == 1 && LOW32(buf[0]) == LOW32(buf[15]) &&
                HIGH32(buf[0]) == HIGH32(buf[15]) && buf[9] == value_12) {
                if (arg_1 || (malloc_thunk_2 = malloc_thunk(size[0]), (s2[18] = malloc_thunk_2) != 0)) {
                    value_4 = size[0];
                    value_5 = 0;
                    do {
                        value_6 = value_4 - value_5;
                        value_7 = 4096;
                        pointer_1 = s1;
                        if (value_6 < 0x1000)
                            value_7 = value_6;
                        if (!arg_1) {
                            value_7 = value_6;
                            pointer_1 = (uint8 *)(value_5 + s2[18]);
                        }
                        value_8 = read(openat_3, pointer_1, value_7);
                        if (value_8 < 0) {
                            if (*__error() != 4)
                                goto LABEL_33;
                        } else {
                            if (!value_8 || (value_9 = value_8, arg_1) && memcmp(s1, (void *)(value_5 + s2[18]), value_8)) {
                            LABEL_33:
                                plugin_store = -1;
                                return plugin_store | (uint32) - (close(openat_3) != 0);
                            }
                            value_5 += value_9;
                        }
                        value_4 = size[0];
                    } while (value_5 < size[0]);
                    value_10 = 0;
                    value_11 = read(openat_3, s1, 1u) != 0;
                    if (value_11 || arg_1 != 0) {
                        LOW8(value_10) = value_11;
                        plugin_store = -value_10;
                    } else {
                        plugin_store = ((int64 (*)())parse_plugin_store)(s2);
                    }
                }
            }
            return plugin_store | (uint32) - (close(openat_3) != 0);
        }
    }
    return value_2;
}

// Validates the header and checksum of a saved plugin store and reads its entries.
int64 parse_plugin_store(const char *s2, uint64 arg_1) {
    int64 value_1, result, value_6, value_7, value_8, value_11, value_14, value_15, value_16, value_17, value_18, value_19;
    uint64 value_2, value_4, value_5, value_9, value_10, value_12, n, value_20;
    int value_3;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    bool value_13;
    Vec256 vector_2;
    void *pointer_1;
    uint8 *pointer_2;
    char *text_1;
    char *text_2;

    value_1 = *((uint64 *)s2 + 18);
    value_2 = strlen(s2);
    result = 0xFFFFFFFFLL;
    if (arg_1 >= value_2 + 45 && *(uint32 *)value_1 == 827536460 && arg_1 == AT(uint32, value_1, 4) && value_2 == AT(uint8, value_1, 12)) {
        value_3 = memcmp((void *)(value_1 + 13), s2, value_2);
        result = 0xFFFFFFFFLL;
        if (!value_3) {
            sha256_hash(value_1, arg_1 - 32, &vector_2);
            wide_1 = *(uint128 *)(arg_1 + value_1 - 32);
            wide_2 = *(uint128 *)(arg_1 + value_1 - 32 + 16);
            result = 0xFFFFFFFFLL;
            *(uint128 *)vector_1.m256i_i8 =
                JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)(arg_1 + value_1 - 32)) ^ *(uint128 *)vector_2.m256_f32;
            *(uint128 *)&vector_1.m256i_u64[2] =
                JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)(arg_1 + value_1 - 32 + 16)) ^ *(uint128 *)&vector_2.m256_f32[4];
            if (v256_ptestz(vector_1, vector_1)) {
                value_4 = AT(uint32, value_1, 8);
                *((uint32 *)s2 + 33) = value_4;
                if (value_4 <= 0x400) {
                    value_5 = arg_1 + value_1 - 32;
                    if (value_4) {
                        value_20 = arg_1 + value_1 - 32;
                        pointer_1 = calloc(value_4, 0x60u);
                        *((uint64 *)s2 + 17) = pointer_1;
                        if (pointer_1) {
                            value_5 = value_20;
                            pointer_2 = (uint8 *)(value_1 + value_2 + 13);
                            value_6 = 88;
                            value_7 = 0;
                            result = 0xFFFFFFFFLL;
                            while ((int64)(value_5 - (uint64)pointer_2) >= 9) {
                                value_8 = *((uint64 *)s2 + 17);
                                value_9 = AT(uint32, pointer_2, 1);
                                value_10 = *pointer_2;
                                value_17 = value_6;
                                *(uint64 *)(value_8 + value_6 - 8) = value_9;
                                value_11 = AT(uint32, pointer_2, 5);
                                text_1 = (char *)(pointer_2 + 9);
                                AT(uint64, value_8, value_6) = value_11;
                                value_12 = value_5 - (uint64)text_1 - value_10;
                                if (value_5 - (uint64)text_1 < value_10)
                                    break;
                                value_19 = value_8;
                                value_18 = value_7;
                                n = value_10;
                                if (!(uint32)is_valid_store_key(text_1, value_10))
                                    return 0xFFFFFFFFLL;
                                value_13 = value_12 < value_9;
                                value_14 = value_18;
                                if (value_13)
                                    return 0xFFFFFFFFLL;
                                value_15 = value_17;
                                memcpy((void *)(value_19 + value_17 - 88), text_1, n);
                                text_2 = &text_1[n];
                                value_16 = value_19;
                                value_5 = value_20;
                                value_7 = value_14 + 1;
                                *(uint64 *)(value_19 + value_15 - 16) = text_2;
                                pointer_2 = (uint8 *)&text_2[*(uint64 *)(value_16 + value_15 - 8)];
                                value_6 = value_15 + 96;
                                result = 0xFFFFFFFFLL;
                                if (value_14 + 1 >= (uint64) * ((uint32 *)s2 + 33))
                                    goto LABEL_18;
                            }
                        } else {
                            return 0xFFFFFFFFLL;
                        }
                    } else {
                        pointer_2 = (uint8 *)(value_1 + value_2 + 13);
                    LABEL_18:
                        if (pointer_2 == (uint8 *)value_5)
                            return (uint32) - (get_plugin_store_size(s2) != arg_1);
                    }
                }
            }
        }
    }
    return result;
}

// Checks a key of at most 64 letters, digits and allowed marks.
int64 is_valid_store_key(int64 arg_1, int64 arg_2) {
    int64 result, value_1, value_2;
    uint8 value_3;
    int value_4;
    uint64 value_5;

    result = 0;
    if ((uint64)(arg_2 - 65) >= 0xFFFFFFFFFFFFFFC0LL) {
        value_1 = 0;
        value_2 = 0x4000000000003LL;
        while (1) {
            value_3 = AT(uint8, arg_1, value_1);
            if ((uint8)(value_3 - 58) <= 0xF5u && (uint8)((value_3 & 0xDF) - 91) <= 0xE5u) {
                value_4 = value_3;
                result = 0;
                value_5 = (uint32)(value_4 - 45);
                if ((uint32)value_5 > 0x32 || !_bittest64(&value_2, value_5))
                    break;
            }
            if (arg_2 == ++value_1)
                return 1;
        }
    }
    return result;
}

// Computes the file size the store's entries need, or zero if too large.
int64 get_plugin_store_size(int64 arg_1) {
    uint32 value_1, value_5, value_13, value_18;
    int64 value_2, value_3, value_7, value_9, value_10, value_14, value_15, value_19;
    uint64 value_4, value_6, value_8, value_12, value_16, value_17;
    uint8 value_11;
    int value_20;

    value_1 = AT(uint32, arg_1, 132);
    if (value_1 <= 0x400) {
        value_2 = strlen((char *)arg_1) + 45;
        if (!value_1)
            return value_2;
        value_3 = AT(uint64, arg_1, 136);
        value_4 = 2;
        value_5 = 0;
        value_6 = 0;
        value_20 = AT(uint32, arg_1, 132);
        value_19 = value_3;
    LABEL_6:
        value_17 = value_6;
        value_18 = value_5;
        value_7 = value_19 + 96LL * value_5;
        value_8 = strlen((char *)value_7);
        if (value_8 - 65 >= 0xFFFFFFFFFFFFFFC0LL) {
            value_9 = 0;
            value_10 = 0x4000000000003LL;
            while (1) {
                value_11 = AT(uint8, value_3, value_9);
                if ((uint8)(value_11 - 58) <= 0xF5u && (uint8)((value_11 & 0xDF) - 91) <= 0xE5u) {
                    value_12 = (uint32)value_11 - 45;
                    if ((uint32)value_12 > 0x32 || !_bittest64(&value_10, value_12))
                        break;
                }
                if (value_8 == ++value_9) {
                    value_13 = value_18;
                    if (value_18) {
                        value_13 = value_18;
                        if ((int)strcmp(value_19 + 96LL * (value_18 - 1), value_7) >= 0)
                            return 0;
                    }
                    value_14 = AT(uint64, value_7, 80);
                    if ((uint64)(value_14 - 131073) < 0xFFFFFFFFFFFE0000LL)
                        return 0;
                    value_15 = AT(uint64, value_7, 88);
                    if ((uint64)(value_15 - 65537) < 0xFFFFFFFFFFFF0000LL)
                        return 0;
                    value_2 += value_14 + value_8 + 9;
                    value_16 = value_4 - ((value_13 == 0) - 1LL);
                    value_6 = value_14 + value_17;
                    value_5 = value_13 + 1;
                    value_3 += 96;
                    value_4 = value_15 + value_8 + value_16 + 3;
                    if (value_5 != value_20)
                        goto LABEL_6;
                    if (value_4 >= 0x100001)
                        value_2 = 0;
                    if (value_6 >= 0x200001)
                        return 0;
                    return value_2;
                }
            }
        }
    }
    return 0;
}

extern Vec256 ymmword_AEA880;

// Validates a plugin name and loads its .bin data store.
int64 open_plugin_store(char *s2, char *src) {
    int64 result, value_3;
    char value_1, value_4;
    uint32 value_2;
    bool value_5;
    uint64 value_6;
    int128 wide_1, wide_2;
    Vec256 vector_1;
    int plugin_config_dir, verify_plugin_store_file_2, value_7;
    Vec256 vector_2, vector_3;
    char *text_1;
    char s[8];

    result = 0xFFFFFFFFLL;
    if ((uint8)(*src - 97) <= 0x19u) {
        value_1 = src[1];
        if (value_1) {
            value_2 = 0;
            value_3 = 0;
            while (value_3 != 127) {
                if ((uint8)(value_1 - 97) >= 0x1Au) {
                    value_4 = src[value_3];
                    if (value_4 == 46)
                        return result;
                    if (value_1 != 46 || value_4 == 45) {
                        if ((uint8)(value_1 - 48) >= 0xAu && value_1 != 45)
                            return result;
                    } else {
                        ++value_2;
                    }
                }
                value_1 = src[value_3++ + 2];
                if (!value_1) {
                    text_1 = s2;
                    value_5 = value_2 < 2;
                    goto LABEL_14;
                }
            }
        } else {
            text_1 = s2;
            value_5 = 1;
        LABEL_14:
            value_6 = strlen(src);
            if (value_5)
                return 0xFFFFFFFFLL;
            if ((uint8)(src[value_6 - 1] - 45) < 2u)
                return 0xFFFFFFFFLL;
            *(uint64 *)s = 0;
            value_7 = 0;
            vector_2 = block_ae98e0;
            sha256_update(s, "abc", 3);
            ((int64 (*)())sha256_final)(s, &vector_3, -1.56712498683446e-22);
            wide_1 = *(uint128 *)vector_3.m256_f32;
            wide_2 = *(uint128 *)&vector_3.m256_f32[4];
            *(uint128 *)vector_1.m256i_i8 =
                JOIN128(*((uint64 *)&wide_1 + 1), *(uint64 *)vector_3.m256_f32) ^ *(uint128 *)ymmword_AEA880.m256_f32;
            *(uint128 *)&vector_1.m256i_u64[2] =
                JOIN128(*((uint64 *)&wide_2 + 1), *(uint64 *)&vector_3.m256_f32[4]) ^ *(uint128 *)&ymmword_AEA880.m256_f32[4];
            if (v256_ptestz(vector_1, vector_1)) {
                plugin_config_dir = open_plugin_config_dir();
                result = 0xFFFFFFFFLL;
                if (plugin_config_dir >= 0) {
                    snprintf(s, 0x88u, "%s.bin", src);
                    strcpy(text_1, src);
                    verify_plugin_store_file_2 = ((int64 (*)())verify_plugin_store_file)(plugin_config_dir, s, text_1);
                    close(plugin_config_dir);
                    if (verify_plugin_store_file_2) {
                        free_thunk(*((uint64 *)text_1 + 18));
                        free_thunk(*((uint64 *)text_1 + 17));
                        result = 0xFFFFFFFFLL;
                        *((uint128 *)text_1 + 8) = 0u;
                        *((uint128 *)text_1 + 9) = 0u;
                        *((uint128 *)text_1 + 6) = 0u;
                        *((uint128 *)text_1 + 7) = 0u;
                        *((uint128 *)text_1 + 4) = 0u;
                        *((uint128 *)text_1 + 5) = 0u;
                        *((uint128 *)text_1 + 2) = 0u;
                        *((uint128 *)text_1 + 3) = 0u;
                        *(uint128 *)text_1 = 0u;
                        *((uint128 *)text_1 + 1) = 0u;
                    } else {
                        *((uint64 *)text_1 + 19) = set_plugin_store_value;
                        return 0;
                    }
                }
            } else {
                return 0xFFFFFFFFLL;
            }
        }
    }
    return result;
}

// Puts a key and value into a plugin's store and saves the .bin file.
int64 set_plugin_store_value(char *src, char *text_1, int64 arg_1, int64 arg_2, int64 arg_3, double amount_1, vec_f4 vector_1_in,
                             vec_f4 vector_2_in) {
    Vec128 vector_1 = {.f4 = vector_1_in};
    Vec128 vector_2 = {.f4 = vector_2_in};
    uint32 value_1, value_16, value_18;
    uint64 value_2, value_6, value_14, value_25, value_28;
    int64 value_3, value_4, value_7, value_8, value_10, value_12, value_13, value_15, value_17, value_19, value_20, value_21, value_22,
        value_23;
    int64 value_24, plugin_store_size, current_plugin_store_size, malloc_thunk_2, malloc_thunk_3, value_26, value_27, value_29, value_30,
        value_32, value_33, value_34, text;
    uint8 value_5, value_11;
    int value_9, value_31;
    int128 wide_1, wide_2, wide_3, wide_4, wide_5, wide_6, wide_7, wide_8, wide_9, wide_10, wide_11, wide_12, wide_13, wide_14;
    Vec256 vector_3, srca, vector_4, vector_5, vector_6;
    char *text_2;
    char *text_3;
    void *pointer_1;
    char *text_4;
    char s[8];
    char *text_5;

    value_1 = -1;
    if (*((uint64 *)src + 19) != 0 && text_1 != 0) {
        text_2 = src;
        text = *((uint64 *)src + 19);
        value_34 = arg_1;
        value_2 = strlen(text_1);
        if (value_2 - 65 >= 0xFFFFFFFFFFFFFFC0LL) {
            value_3 = 0;
            value_4 = 0x4000000000003LL;
            while (1) {
                value_5 = text_1[value_3];
                if ((uint8)(value_5 - 58) <= 0xF5u && (uint8)((value_5 & 0xDF) - 91) <= 0xE5u) {
                    value_6 = (uint32)value_5 - 45;
                    if ((uint32)value_6 > 0x32 || !_bittest64(&value_4, value_6))
                        break;
                }
                if (value_2 == ++value_3) {
                    value_33 = arg_2;
                    value_7 = *((uint32 *)src + 33);
                    value_1 = 0;
                    value_32 = arg_3;
                    if (value_7) {
                        text_5 = src;
                        text_3 = (char *)*((uint64 *)src + 17);
                        value_8 = 0;
                        while (strcmp(text_3, text_1) < 0) {
                            ++value_8;
                            text_3 += 96;
                            if (value_7 == value_8) {
                                value_9 = 0;
                                LOW32(value_8) = value_7;
                                goto LABEL_17;
                            }
                        }
                        LOW8(value_9) = strcmp(text_3, text_1) == 0;
                    LABEL_17:
                        text_2 = text_5;
                        value_1 = 0;
                    } else {
                        LOW32(value_8) = 0;
                        value_9 = 0;
                    }
                    if (value_34 || (uint8)value_9) {
                        value_1 = -2;
                        vector_6.m256_f32[0] = 0.0;
                        *(uint128 *)&vector_6.m256_f32[2] = 0u;
                        wide_13 = 0u;
                        wide_14 = 0u;
                        memset(&vector_5, 0, sizeof(vector_5));
                        memset(&vector_4, 0, sizeof(vector_4));
                        memset(&srca, 0, sizeof(srca));
                        LOW32(vector_6.m256_f32[1]) = value_7 - ((value_34 == 0) - 1) - (uint8)value_9;
                        *(uint64 *)&vector_6.m256_f32[6] = text;
                        if (LOW32(vector_6.m256_f32[1]) <= 0x400) {
                            LOW32(text) = value_9;
                            strcpy((char *)&srca, text_2);
                            if (LOW32(vector_6.m256_f32[1])) {
                                *(uint64 *)&vector_6.m256_f32[2] = calloc(LOW32(vector_6.m256_f32[1]), 0x60u);
                                if (!*(uint64 *)&vector_6.m256_f32[2])
                                    return (uint32)-1;
                                value_10 = value_34;
                                value_11 = text;
                                value_12 = (uint32)value_8;
                                value_13 = 0;
                                value_14 = 0;
                                text_5 = text_2;
                                value_15 = 96 * value_12;
                                value_16 = 0;
                                do {
                                    value_20 = *(uint64 *)&vector_6.m256_f32[2];
                                    value_18 = value_16 + (value_11 & (value_15 == value_13));
                                    if (value_10 && value_15 == value_13) {
                                        value_21 = value_15;
                                        strcpy((char *)(value_15 + *(uint64 *)&vector_6.m256_f32[2]), text_1);
                                        value_10 = value_34;
                                        value_22 = *(uint64 *)&vector_6.m256_f32[2];
                                        value_23 = value_33;
                                        value_24 = value_32;
                                        value_11 = text;
                                        value_15 = value_21;
                                        *(uint64 *)(*(uint64 *)&vector_6.m256_f32[2] + value_21 + 72) = value_34;
                                        *(uint64 *)(value_22 + value_21 + 80) = value_23;
                                        *(uint64 *)(value_22 + value_21 + 88) = value_24;
                                    } else {
                                        value_17 = value_18++;
                                        value_17 *= 96;
                                        value_19 = *((uint64 *)text_5 + 17);
                                        wide_2 = *(uint128 *)(value_19 + value_17 + 16);
                                        wide_1 = AT(uint128, value_19, value_17);
                                        wide_3 = *(uint128 *)(value_19 + value_17 + 48);
                                        vector_1 = *(Vec128 *)(value_19 + value_17 + 32);
                                        wide_4 = *(uint128 *)(value_19 + value_17 + 80);
                                        vector_2 = *(Vec128 *)(value_19 + value_17 + 64);
                                        *(Vec128 *)(*(uint64 *)&vector_6.m256_f32[2] + value_13 + 64) = vector_2;
                                        *(uint128 *)(value_20 + value_13 + 80) = wide_4;
                                        *(Vec128 *)(value_20 + value_13 + 32) = vector_1;
                                        *(uint128 *)(value_20 + value_13 + 48) = wide_3;
                                        AT(uint128, value_20, value_13) = wide_1;
                                        *(uint128 *)(value_20 + value_13 + 16) = wide_2;
                                    }
                                    *(float *)&text_2 = vector_6.m256_f32[1];
                                    ++value_14;
                                    value_13 += 96;
                                    value_16 = value_18;
                                } while (value_14 < LOW32(vector_6.m256_f32[1]));
                                value_1 = -2;
                            } else {
                                text_5 = text_2;
                                LOW32(text_2) = 0;
                            }
                            plugin_store_size = get_plugin_store_size(&srca);
                            if (plugin_store_size) {
                                current_plugin_store_size = plugin_store_size;
                                malloc_thunk_2 = malloc_thunk(plugin_store_size);
                                *(uint64 *)&vector_6.m256_f32[4] = malloc_thunk_2;
                                if (malloc_thunk_2) {
                                    malloc_thunk_3 = malloc_thunk_2;
                                    value_25 = strlen((char *)&srca);
                                    *(uint32 *)malloc_thunk_3 = 827536460;
                                    AT(uint32, malloc_thunk_3, 4) = current_plugin_store_size;
                                    AT(uint32, malloc_thunk_3, 8) = (uint32)text_2;
                                    value_34 = current_plugin_store_size;
                                    AT(uint8, malloc_thunk_3, 12) = value_25;
                                    memcpy((void *)(malloc_thunk_3 + 13), &srca, value_25);
                                    value_26 = malloc_thunk_3 + value_25 + 13;
                                    text = malloc_thunk_3;
                                    if ((uint32)text_2) {
                                        value_27 = *(uint64 *)&vector_6.m256_f32[2];
                                        text_2 = (char *)(uint32)text_2;
                                        do {
                                            value_28 = strlen((char *)value_27);
                                            *(uint8 *)value_26 = value_28;
                                            AT(uint32, value_26, 1) = AT(uint32, value_27, 80);
                                            AT(uint32, value_26, 5) = AT(uint32, value_27, 88);
                                            memcpy((void *)(value_26 + 9), (void *)value_27, value_28);
                                            pointer_1 = (void *)(value_26 + value_28 + 9);
                                            memcpy(pointer_1, *(void **)(value_27 + 72), AT(uint64, value_27, 80));
                                            AT(uint64, value_27, 72) = pointer_1;
                                            value_26 = (int64)pointer_1 + AT(uint64, value_27, 80);
                                            value_27 += 96;
                                            --text_2;
                                        } while (text_2);
                                    }
                                    value_29 = value_34;
                                    value_30 = text;
                                    *(uint64 *)s = 0;
                                    value_31 = 0;
                                    vector_3 = block_ae98e0;
                                    sha256_update(s, text, value_34 - 32);
                                    ((int64 (*)())sha256_final)(s, value_26, -1.56712498683446e-22, *(double *)vector_1.m128_u64,
                                                                *(double *)vector_2.m128_u64);
                                    text_4 = text_5;
                                    snprintf(s, 0x88u, "%s.bin", text_5);
                                    if ((uint32)write_plugin_file_atomically(s, text_4, value_30, value_29)) {
                                        free_thunk(*(uint64 *)&vector_6.m256_f32[4]);
                                        free_thunk(*(uint64 *)&vector_6.m256_f32[2]);
                                        return (uint32)-1;
                                    } else {
                                        free_plugin_store(text_4);
                                        wide_5 = *(uint128 *)&vector_6.m256_f32[4];
                                        value_1 = 1;
                                        *((uint128 *)text_4 + 8) = *(uint128 *)vector_6.m256_f32;
                                        *((uint128 *)text_4 + 9) = wide_5;
                                        wide_7 = *(uint128 *)&srca.m256_f32[4];
                                        wide_6 = *(uint128 *)srca.m256_f32;
                                        wide_9 = *(uint128 *)&vector_4.m256_f32[4];
                                        wide_8 = *(uint128 *)vector_4.m256_f32;
                                        wide_11 = *(uint128 *)&vector_5.m256_f32[4];
                                        wide_10 = *(uint128 *)vector_5.m256_f32;
                                        wide_12 = wide_14;
                                        *((uint128 *)text_4 + 6) = wide_13;
                                        *((uint128 *)text_4 + 7) = wide_12;
                                        *((uint128 *)text_4 + 4) = wide_10;
                                        *((uint128 *)text_4 + 5) = wide_11;
                                        *((uint128 *)text_4 + 2) = wide_8;
                                        *((uint128 *)text_4 + 3) = wide_9;
                                        *(uint128 *)text_4 = wide_6;
                                        *((uint128 *)text_4 + 1) = wide_7;
                                    }
                                } else {
                                    free_thunk(*(uint64 *)&vector_6.m256_f32[2]);
                                    return (uint32)-1;
                                }
                            } else {
                                free_thunk(*(uint64 *)&vector_6.m256_f32[4]);
                                free_thunk(*(uint64 *)&vector_6.m256_f32[2]);
                            }
                        }
                    }
                    return value_1;
                }
            }
        }
    }
    return value_1;
}

// ============================================================================
//  Ids And Messages
// ============================================================================

// Probably: returns the address of a static plugin data block.
void *get_plugin_marker_table(void) {
    return &luau_plugins_data_52f93b8;
}

// Returns a new nonzero handle not used by any of the 48 marker entries.
int64 next_free_marker_id(void) {
    int64 result, i;

    LOW32(result) = luau_plugins_int_52fb9c8;
LABEL_2:
    result = ((uint32)result == -1) + (uint32)result + 1;
    for (i = 0; i != 9600; i += 200) {
        if (*(uint64 *)((char *)&plugin_runtime_table + i + 803280) &&
            (*(uint32 *)((char *)&plugin_runtime_table + i + 803096) == (uint32)result ||
             *(uint32 *)((char *)&plugin_runtime_table + i + 803100) == (uint32)result ||
             *(uint32 *)((char *)&plugin_runtime_table + i + 803192) == (uint32)result)) {
            goto LABEL_2;
        }
    }
    luau_plugins_int_52fb9c8 = result;
    return result;
}

// Returns a new request number unless some plugin still has one pending.
int64 next_plugin_request_id(void) {
    int64 result, value_1;

    if (loaded_plugin_count) {
        result = 0;
        value_1 = 0;
        while (!*(uint32 *)(*((uint64 *)&plugin_runtime_table + value_1 + 100256) + 476LL)) {
            if (loaded_plugin_count == ++value_1)
                goto LABEL_5;
        }
    } else {
    LABEL_5:
        result = (uint32)(plugin_request_serial == -1) + plugin_request_serial + 1;
        plugin_request_serial += (plugin_request_serial == -1) + 1;
    }
    return result;
}

// Tells whether any plugin holds the given effect slot.
int64 is_effect_slot_held(uint32 arg_1) {
    int64 result, value_1;

    result = 1;
    if (arg_1 <= 6) {
        if (loaded_plugin_count) {
            value_1 = 0;
            while (!*(uint32 *)(*((uint64 *)&plugin_runtime_table + value_1 + 100256) + 16LL * arg_1 + 24748)) {
                if (loaded_plugin_count == ++value_1)
                    return 0;
            }
        } else {
            return 0;
        }
    }
    return result;
}

// Keeps a plugin's last message and logs it at a limited rate.
uint64 log_plugin_message(void *pointer_1, int64 arg_1) {
    uint64 result;
    uint8 value_1;
    char *text_1;
    char s[224];

    if (*((uint32 *)pointer_1 + 128) || (result = *((uint64 *)pointer_1 + 52), result >= *((uint64 *)pointer_1 + 53))) {
        snprintf((char *)pointer_1 + 64, 0x50u, "%s", (char *)arg_1);
        value_1 = *((uint8 *)pointer_1 + 64);
        if (value_1) {
            text_1 = (char *)pointer_1 + 65;
            do {
                if (value_1 < 0x20u || memchr("~<>&", (char)value_1, 5u))
                    *(text_1 - 1) = 32;
                value_1 = *text_1++;
            } while (value_1);
        }
        result = *((uint64 *)pointer_1 + 52);
        if (result >= *((uint64 *)pointer_1 + 53)) {
            *((uint64 *)pointer_1 + 53) = result + 250;
            snprintf(s, 0xB4u, "lua4u [%s] %s", (char *)pointer_1, (char *)pointer_1 + 64);
            return plugin_log_function(s);
        }
    }
    return result;
}

// Stores a cleaned plugin message for on screen display at a limited rate.
uint64 show_plugin_toast(void *pointer_1, int64 arg_1) {
    uint64 result;
    uint8 *pointer_2;

    result = *((uint64 *)pointer_1 + 52);
    if (result >= luau_plugins_long_52fb9b8 && !has_plugin_toast_been_muted) {
        luau_plugins_long_52fb9b8 = result + 500;
        plugin_toast_owner = (int64)pointer_1;
        snprintf(&has_plugin_toast_been_muted, 0x60u, "%s", (char *)arg_1);
        result = (uint8)has_plugin_toast_been_muted;
        if (has_plugin_toast_been_muted) {
            pointer_2 = (uint8 *)&luau_plugins_data_52fb951;
            do {
                if ((uint8)result < 0x20u || memchr("~<>&", (char)result, 5u))
                    *(pointer_2 - 1) = 32;
                result = *pointer_2++;
            } while ((uint8)result);
        }
    }
    return result;
}
